package com.example.arcore_plugin

import android.app.Activity
import android.app.Application
import android.content.Context
import android.graphics.BitmapFactory
import android.os.Bundle
import android.os.Handler
import android.util.Log
import android.view.GestureDetector
import android.view.MotionEvent
import android.view.View
import android.widget.Toast
import com.google.ar.core.*
import com.google.ar.core.exceptions.CameraNotAvailableException
import com.google.ar.core.exceptions.UnavailableException
import com.google.ar.core.exceptions.UnavailableUserDeclinedInstallationException
import com.google.ar.sceneform.*
import com.google.ar.sceneform.rendering.ModelRenderable
import com.google.ar.sceneform.rendering.Texture
import com.google.ar.sceneform.ux.AugmentedFaceNode
import io.flutter.app.FlutterApplication
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.platform.PlatformView

import android.graphics.Bitmap
import android.os.Environment
import android.view.PixelCopy
import android.os.HandlerThread
import android.content.ContextWrapper
import com.example.arcore_plugin.flutter_models.FlutterArCoreHitTestResult
import com.example.arcore_plugin.flutter_models.FlutterArCoreNode
import com.example.arcore_plugin.flutter_models.FlutterArCorePose
import com.example.arcore_plugin.models.RotatingNode
import com.example.arcore_plugin.utils.ArCoreUtils
import java.io.FileOutputStream
import java.io.File
import java.io.IOException
import java.time.LocalDateTime
import java.time.format.DateTimeFormatter

class ArCoreView(
    val activity: Activity,
    context: Context,
    messenger: BinaryMessenger,
    id: Int,
    private val isAugmentedFaces: Boolean,
    private val debug: Boolean
) : PlatformView, MethodChannel.MethodCallHandler {

    private val methodChannel: MethodChannel = MethodChannel(messenger, "arcore_plugin_$id")
    private lateinit var activityLifecycleCallbacks: Application.ActivityLifecycleCallbacks
    private var installRequested: Boolean = false
    private var mUserRequestedInstall = true
    private val TAG: String = ArCoreView::class.java.name

    // Use nullable types and initialize safely
    private var arSceneView: ArSceneView? = null
    private var gestureDetector: GestureDetector?=null
    private val RC_PERMISSIONS = 0x123
    private var sceneUpdateListener: Scene.OnUpdateListener? = null
    private var faceSceneUpdateListener: Scene.OnUpdateListener? = null

    // AUGMENTED FACE - Initialize as nullable
    private var faceRegionsRenderable: ModelRenderable? = null
    private var faceMeshTexture: Texture? = null
    private val faceNodeMap = HashMap<AugmentedFace, AugmentedFaceNode>()

    // Track initialization state
    private var isInitialized = false
    private var isDisposed = false

    init {
        try {
            methodChannel.setMethodCallHandler(this)
            initializeArSceneView(context)
            initializeGestureDetector(context)
            initializeUpdateListeners()

            // Request camera permissions
            ArCoreUtils.requestCameraPermission(activity, RC_PERMISSIONS)
            setupLifeCycle(context)

            isInitialized = true
            debugLog("ArCoreView initialized successfully")
        } catch (e: Exception) {
            Log.e(TAG, "Failed to initialize ArCoreView", e)
            // Don't rethrow, but mark as not initialized
            isInitialized = false
        }
    }

    private fun initializeArSceneView(context: Context) {
        try {
            arSceneView = ArSceneView(context)
            debugLog("ArSceneView created successfully")
        } catch (e: Exception) {
            Log.e(TAG, "Failed to create ArSceneView", e)
            arSceneView = null
        }
    }

    private fun initializeGestureDetector(context: Context) {
        gestureDetector = GestureDetector(
            context,
            object : GestureDetector.SimpleOnGestureListener() {
                override fun onSingleTapUp(e: MotionEvent): Boolean {
                    onSingleTap(e)
                    return true
                }

                override fun onDown(e: MotionEvent): Boolean {
                    return true
                }
            }
        )
    }

    private fun initializeUpdateListeners() {
        sceneUpdateListener = Scene.OnUpdateListener { frameTime ->
            try {
                val frame = arSceneView?.arFrame ?: return@OnUpdateListener
                val camera = frame.camera ?: return@OnUpdateListener

                if (camera.trackingState != TrackingState.TRACKING) {
                    return@OnUpdateListener
                }

                for (plane in frame.getUpdatedTrackables(Plane::class.java)) {
                    if (plane.trackingState == TrackingState.TRACKING) {
                        val pose = plane.centerPose
                        val map: HashMap<String, Any> = HashMap<String, Any>()
                        map["type"] = plane.type.ordinal
                        map["centerPose"] = FlutterArCorePose(pose.translation, pose.rotationQuaternion).toHashMap()
                        map["extentX"] = plane.extentX
                        map["extentZ"] = plane.extentZ

                        methodChannel.invokeMethod("onPlaneDetected", map)
                    }
                }
            } catch (e: Exception) {
                Log.e(TAG, "Error in scene update listener", e)
            }
        }

        faceSceneUpdateListener = Scene.OnUpdateListener { frameTime ->
            try {
                if (faceMeshTexture == null) {
                    return@OnUpdateListener
                }

                val session = arSceneView?.session ?: return@OnUpdateListener
                val faceList = session.getAllTrackables(AugmentedFace::class.java)

                faceList?.let { faces ->
                    // Make new AugmentedFaceNodes for any new faces
                    for (face in faces) {
                        if (!faceNodeMap.containsKey(face)) {
                            val faceNode = AugmentedFaceNode(face)
                            faceNode.setParent(arSceneView?.scene)
                            faceNode.faceRegionsRenderable = faceRegionsRenderable
                            faceNode.faceMeshTexture = faceMeshTexture
                            faceNodeMap[face] = faceNode
                        }
                    }

                    // Remove any AugmentedFaceNodes associated with stopped faces
                    val iter = faceNodeMap.iterator()
                    while (iter.hasNext()) {
                        val entry = iter.next()
                        val face = entry.key
                        if (face.trackingState == TrackingState.STOPPED) {
                            val faceNode = entry.value
                            faceNode.setParent(null)
                            iter.remove()
                        }
                    }
                }
            } catch (e: Exception) {
                Log.e(TAG, "Error in face scene update listener", e)
            }
        }
    }

    fun debugLog(message: String) {
        if (debug) {
            Log.i(TAG, message)
        }
    }

    fun loadMesh(textureBytes: ByteArray?) {
        if (textureBytes == null || textureBytes.isEmpty()) {
            Log.w(TAG, "Invalid texture bytes provided")
            return
        }

        try {
            val bitmap = BitmapFactory.decodeByteArray(textureBytes, 0, textureBytes.size)
            if (bitmap == null) {
                Log.e(TAG, "Failed to decode texture bytes")
                return
            }

            Texture.builder()
                .setSource(bitmap)
                .build()
                .thenAccept { texture ->
                    faceMeshTexture = texture
                    debugLog("Face mesh texture loaded successfully")
                }
                .exceptionally { throwable ->
                    Log.e(TAG, "Failed to load face mesh texture", throwable)
                    null
                }
        } catch (e: Exception) {
            Log.e(TAG, "Error loading mesh texture", e)
        }
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        if (isDisposed) {
            result.error("DISPOSED", "ArCoreView has been disposed", null)
            return
        }

        if (!isInitialized) {
            result.error("NOT_INITIALIZED", "ArCoreView is not properly initialized", null)
            return
        }

        try {
            when (call.method) {
                "init" -> {
                    arScenViewInit(call, result, activity)
                }
                "addArCoreNode" -> {
                    debugLog("addArCoreNode")
                    val map = call.arguments as? HashMap<String, Any>
                    if (map != null) {
                        val flutterNode = FlutterArCoreNode(map)
                        onAddNode(flutterNode, result)
                    } else {
                        result.error("INVALID_ARGUMENTS", "Invalid arguments for addArCoreNode", null)
                    }
                }
                "addArCoreNodeWithAnchor" -> {
                    debugLog("addArCoreNodeWithAnchor")
                    val map = call.arguments as? HashMap<String, Any>
                    if (map != null) {
                        val flutterNode = FlutterArCoreNode(map)
                        addNodeWithAnchor(flutterNode, result)
                    } else {
                        result.error("INVALID_ARGUMENTS", "Invalid arguments for addArCoreNodeWithAnchor", null)
                    }
                }
                "removeARCoreNode" -> {
                    debugLog("removeARCoreNode")
                    val map = call.arguments as? HashMap<String, Any>
                    val nodeName = map?.get("nodeName") as? String
                    if (nodeName != null) {
                        removeNode(nodeName, result)
                    } else {
                        result.error("INVALID_ARGUMENTS", "Node name is required", null)
                    }
                }
                "positionChanged" -> {
                    debugLog("positionChanged")
                    result.success(null)
                }
                "rotationChanged" -> {
                    debugLog("rotationChanged")
                    updateRotation(call, result)
                }
                "updateMaterials" -> {
                    debugLog("updateMaterials")
                    updateMaterials(call, result)
                }
                "takeScreenshot" -> {
                    debugLog("takeScreenshot")
                    takeScreenshot(call, result)
                }
                "loadMesh" -> {
                    val map = call.arguments as? HashMap<String, Any>
                    val textureBytes = map?.get("textureBytes") as? ByteArray
                    loadMesh(textureBytes)
                    result.success(null)
                }
                "dispose" -> {
                    debugLog("Disposing ARCore now")
                    dispose()
                    result.success(null)
                }
                "resume" -> {
                    debugLog("Resuming ARCore now")
                    onResume()
                    result.success(null)
                }
                "getTrackingState" -> {
                    debugLog("Requested tracking state")
                    val trackingState = arSceneView?.arFrame?.camera?.trackingState
                    val stateString = trackingState?.toString() ?: "UNKNOWN"
                    debugLog("Tracking state is $stateString")
                    methodChannel.invokeMethod("getTrackingState", stateString)
                    result.success(null)
                }
                "togglePlaneRenderer" -> {
                    debugLog("Toggle planeRenderer visibility")
                    arSceneView?.let { sceneView ->
                        sceneView.planeRenderer.isVisible = !sceneView.planeRenderer.isVisible
                    }
                    result.success(null)
                }
                else -> {
                    result.notImplemented()
                }
            }
        } catch (e: Exception) {
            Log.e(TAG, "Error handling method call: ${call.method}", e)
            result.error("METHOD_CALL_ERROR", "Error executing ${call.method}: ${e.message}", null)
        }
    }

    private fun setupLifeCycle(context: Context) {
        activityLifecycleCallbacks = object : Application.ActivityLifecycleCallbacks {
            override fun onActivityCreated(activity: Activity, savedInstanceState: Bundle?) {
                debugLog("onActivityCreated")
            }

            override fun onActivityStarted(activity: Activity) {
                debugLog("onActivityStarted")
            }

            override fun onActivityResumed(activity: Activity) {
                debugLog("onActivityResumed")
                if (!isDisposed) {
                    onResume()
                }
            }

            override fun onActivityPaused(activity: Activity) {
                debugLog("onActivityPaused")
                if (!isDisposed) {
                    onPause()
                }
            }

            override fun onActivityStopped(activity: Activity) {
                debugLog("onActivityStopped")
            }

            override fun onActivitySaveInstanceState(activity: Activity, outState: Bundle) {}

            override fun onActivityDestroyed(activity: Activity) {
                debugLog("onActivityDestroyed")
            }
        }

        activity.application.registerActivityLifecycleCallbacks(this.activityLifecycleCallbacks)
    }

    private fun onSingleTap(tap: MotionEvent?) {
        if (tap == null || isDisposed) return

        debugLog("onSingleTap")

        try {
            val frame = arSceneView?.arFrame ?: return
            val camera = frame.camera ?: return

            if (camera.trackingState == TrackingState.TRACKING) {
                val hitList = frame.hitTest(tap)
                val list = ArrayList<HashMap<String, Any>>()

                for (hit in hitList) {
                    val trackable = hit.trackable
                    if (trackable is Plane && trackable.isPoseInPolygon(hit.hitPose)) {
                        val distance: Float = hit.distance
                        val translation = hit.hitPose.translation
                        val rotation = hit.hitPose.rotationQuaternion
                        val flutterArCoreHitTestResult = FlutterArCoreHitTestResult(distance, translation, rotation)
                        val arguments = flutterArCoreHitTestResult.toHashMap()
                        list.add(arguments)
                    }
                }
                methodChannel.invokeMethod("onPlaneTap", list)
            }
        } catch (e: Exception) {
            Log.e(TAG, "Error in onSingleTap", e)
        }
    }

    private fun takeScreenshot(call: MethodCall, result: MethodChannel.Result) {
        val sceneView = arSceneView
        if (sceneView == null || isDisposed) {
            result.error("SCREENSHOT_ERROR", "ArSceneView is not available", null)
            return
        }

        try {
            val bitmap: Bitmap = Bitmap.createBitmap(
                sceneView.width,
                sceneView.height,
                Bitmap.Config.ARGB_8888
            )

            val handlerThread = HandlerThread("PixelCopier")
            handlerThread.start()

            PixelCopy.request(sceneView, bitmap, { copyResult ->
                if (copyResult == PixelCopy.SUCCESS) {
                    try {
                        val savedPath = saveBitmapToDisk(bitmap)
                        result.success(savedPath)
                    } catch (e: IOException) {
                        Log.e(TAG, "Failed to save bitmap", e)
                        result.error("SAVE_ERROR", "Failed to save screenshot", null)
                    }
                } else {
                    result.error("COPY_ERROR", "Failed to copy pixels", null)
                }
                handlerThread.quitSafely()
            }, Handler(handlerThread.looper))

        } catch (e: Exception) {
            Log.e(TAG, "Error taking screenshot", e)
            result.error("SCREENSHOT_ERROR", "Error taking screenshot: ${e.message}", null)
        }
    }

    @Throws(IOException::class)
    fun saveBitmapToDisk(bitmap: Bitmap): String {
        val filename = "arcore_screenshot_${System.currentTimeMillis()}.jpg"
        val mPath = "${Environment.getExternalStorageDirectory()}/DCIM/$filename"
        val mediaFile = File(mPath)

        debugLog("Saving screenshot to: $mediaFile")

        FileOutputStream(mediaFile).use { fileOutputStream ->
            bitmap.compress(Bitmap.CompressFormat.JPEG, 90, fileOutputStream)
            fileOutputStream.flush()
        }

        return mPath
    }

    private fun arScenViewInit(call: MethodCall, result: MethodChannel.Result, context: Context) {
        debugLog("arScenViewInit")

        val sceneView = arSceneView
        if (sceneView == null) {
            result.error("INIT_ERROR", "ArSceneView is not available", null)
            return
        }

        try {
            val enableTapRecognizer: Boolean? = call.argument("enableTapRecognizer")
            if (enableTapRecognizer == true) {
                sceneView.scene?.setOnTouchListener { hitTestResult: HitTestResult, event: MotionEvent ->
                    if (hitTestResult.node != null) {
                        val nodeName = hitTestResult.node?.name
                        debugLog("onNodeTap $nodeName")
                        debugLog("Local position: ${hitTestResult.node?.localPosition}")
                        debugLog("World position: ${hitTestResult.node?.worldPosition}")
                        methodChannel.invokeMethod("onNodeTap", nodeName)
                        return@setOnTouchListener true
                    }
                    return@setOnTouchListener gestureDetector!!.onTouchEvent(event)
                }
            }

            val enableUpdateListener: Boolean? = call.argument("enableUpdateListener")
            if (enableUpdateListener == true) {
                sceneUpdateListener?.let { listener ->
                    sceneView.scene?.addOnUpdateListener(listener)
                }
            }

            val enablePlaneRenderer: Boolean? = call.argument("enablePlaneRenderer")
            if (enablePlaneRenderer == false) {
                debugLog("Disabling plane renderer")
                sceneView.planeRenderer.isVisible = false
            }

            result.success(null)
        } catch (e: Exception) {
            Log.e(TAG, "Error in arScenViewInit", e)
            result.error("INIT_ERROR", "Failed to initialize ArSceneView: ${e.message}", null)
        }
    }

    fun addNodeWithAnchor(flutterArCoreNode: FlutterArCoreNode, result: MethodChannel.Result) {
        val sceneView = arSceneView
        val session = sceneView?.session

        if (sceneView == null || session == null || isDisposed) {
            result.error("ADD_NODE_ERROR", "ArSceneView or session is not available", null)
            return
        }

        try {
            RenderableCustomFactory.makeRenderable(activity.applicationContext, flutterArCoreNode) { renderable, t ->
                if (t != null) {
                    result.error("RENDERABLE_ERROR", t.localizedMessage, null)
                    return@makeRenderable
                }

                try {
                    val pose = Pose(flutterArCoreNode.getPosition(), flutterArCoreNode.getRotation())
                    val myAnchor = session.createAnchor(pose)

                    val anchorNode = AnchorNode(myAnchor)
                    anchorNode.name = flutterArCoreNode.name
                    anchorNode.renderable = renderable

                    debugLog("addNodeWithAnchor inserted ${anchorNode.name}")
                    attachNodeToParent(anchorNode, flutterArCoreNode.parentNodeName)

                    for (node in flutterArCoreNode.children) {
                        node.parentNodeName = flutterArCoreNode.name
                        onAddNode(node, null)
                    }

                    result.success(null)
                } catch (e: Exception) {
                    Log.e(TAG, "Error creating anchor node", e)
                    result.error("ANCHOR_ERROR", "Failed to create anchor node: ${e.message}", null)
                }
            }
        } catch (e: Exception) {
            Log.e(TAG, "Error in addNodeWithAnchor", e)
            result.error("ADD_NODE_ERROR", "Error adding node with anchor: ${e.message}", null)
        }
    }

    fun onAddNode(flutterArCoreNode: FlutterArCoreNode, result: MethodChannel.Result?) {
        if (isDisposed) {
            result?.error("DISPOSED", "ArCoreView has been disposed", null)
            return
        }

        debugLog(flutterArCoreNode.toString())

        try {
            NodeFactory.makeNode(activity.applicationContext, flutterArCoreNode, debug) { node, throwable ->
                if (throwable != null) {
                    Log.e(TAG, "Error creating node", throwable)
                    result?.error("NODE_CREATION_ERROR", throwable.localizedMessage, null)
                    return@makeNode
                }

                debugLog("onAddNode inserted ${node?.name}")

                if (node != null) {
                    attachNodeToParent(node, flutterArCoreNode.parentNodeName)

                    for (childNode in flutterArCoreNode.children) {
                        childNode.parentNodeName = flutterArCoreNode.name
                        onAddNode(childNode, null)
                    }
                }

                result?.success(null)
            }
        } catch (e: Exception) {
            Log.e(TAG, "Error in onAddNode", e)
            result?.error("ADD_NODE_ERROR", "Error adding node: ${e.message}", null)
        }
    }

    fun attachNodeToParent(node: Node?, parentNodeName: String?) {
        if (node == null) return

        val sceneView = arSceneView
        if (sceneView == null || isDisposed) return

        try {
            if (parentNodeName != null) {
                debugLog("Attaching to parent: $parentNodeName")
                val parentNode: Node? = sceneView.scene?.findByName(parentNodeName)
                if (parentNode != null) {
                    parentNode.addChild(node)
                } else {
                    Log.w(TAG, "Parent node '$parentNodeName' not found, adding to scene root")
                    sceneView.scene?.addChild(node)
                }
            } else {
                debugLog("Adding to scene root (no parent)")
                sceneView.scene?.addChild(node)
            }
        } catch (e: Exception) {
            Log.e(TAG, "Error attaching node to parent", e)
        }
    }

    fun removeNode(name: String, result: MethodChannel.Result) {
        val sceneView = arSceneView
        if (sceneView == null || isDisposed) {
            result.error("REMOVE_NODE_ERROR", "ArSceneView is not available", null)
            return
        }

        try {
            val node = sceneView.scene?.findByName(name)
            if (node != null) {
                sceneView.scene?.removeChild(node)
                debugLog("Removed node: ${node.name}")
                result.success(null)
            } else {
                Log.w(TAG, "Node '$name' not found for removal")
                result.success(null) // Don't treat as error
            }
        } catch (e: Exception) {
            Log.e(TAG, "Error removing node", e)
            result.error("REMOVE_NODE_ERROR", "Error removing node: ${e.message}", null)
        }
    }

    fun updateRotation(call: MethodCall, result: MethodChannel.Result) {
        val name = call.argument<String>("name")
        val degreesPerSecond = call.argument<Double?>("degreesPerSecond")

        if (name == null) {
            result.error("INVALID_ARGUMENTS", "Node name is required", null)
            return
        }

        val sceneView = arSceneView
        if (sceneView == null || isDisposed) {
            result.error("UPDATE_ROTATION_ERROR", "ArSceneView is not available", null)
            return
        }

        try {
            val node = sceneView.scene?.findByName(name) as? RotatingNode
            if (node != null && degreesPerSecond != null) {
                debugLog("Updating rotation for node: $name to $degreesPerSecond degrees/sec")
                node.degreesPerSecond = degreesPerSecond.toFloat()
                result.success(null)
            } else {
                val errorMsg = when {
                    node == null -> "Node '$name' not found or not a RotatingNode"
                    degreesPerSecond == null -> "degreesPerSecond parameter is required"
                    else -> "Unknown error"
                }
                result.error("UPDATE_ROTATION_ERROR", errorMsg, null)
            }
        } catch (e: Exception) {
            Log.e(TAG, "Error updating rotation", e)
            result.error("UPDATE_ROTATION_ERROR", "Error updating rotation: ${e.message}", null)
        }
    }

    fun updateMaterials(call: MethodCall, result: MethodChannel.Result) {
        val name = call.argument<String>("name")
        val materials = call.argument<ArrayList<HashMap<String, *>>>("materials")

        if (name == null || materials == null || materials.isEmpty()) {
            result.error("INVALID_ARGUMENTS", "Node name and materials are required", null)
            return
        }

        val sceneView = arSceneView
        if (sceneView == null || isDisposed) {
            result.error("UPDATE_MATERIALS_ERROR", "ArSceneView is not available", null)
            return
        }

        try {
            val node = sceneView.scene?.findByName(name)
            val renderable = node?.renderable
            val oldMaterial = renderable?.material

            if (oldMaterial != null) {
                val material = MaterialCustomFactory.updateMaterial(oldMaterial.makeCopy(), materials[0])
                renderable.material = material
                debugLog("Updated materials for node: $name")
                result.success(null)
            } else {
                result.error("UPDATE_MATERIALS_ERROR", "Node '$name' not found or has no material", null)
            }
        } catch (e: Exception) {
            Log.e(TAG, "Error updating materials", e)
            result.error("UPDATE_MATERIALS_ERROR", "Error updating materials: ${e.message}", null)
        }
    }

    override fun getView(): View? {
        return arSceneView
    }

    override fun dispose() {
        if (isDisposed) return

        debugLog("Disposing ArCoreView")
        isDisposed = true

        try {
            onPause()
            onDestroy()

            // Unregister lifecycle callbacks
            if (::activityLifecycleCallbacks.isInitialized) {
                activity.application.unregisterActivityLifecycleCallbacks(activityLifecycleCallbacks)
            }
        } catch (e: Exception) {
            Log.e(TAG, "Error during dispose", e)
        }
    }

    fun onResume() {
        debugLog("onResume()")

        val sceneView = arSceneView
        if (sceneView == null || isDisposed) {
            debugLog("Cannot resume - ArSceneView is null or disposed")
            return
        }

        // Request camera permission if not already granted
        if (!ArCoreUtils.hasCameraPermission(activity)) {
            ArCoreUtils.requestCameraPermission(activity, RC_PERMISSIONS)
            return
        }

        if (sceneView.session == null) {
            debugLog("Creating new AR session")
            try {
                val session = ArCoreUtils.createArSession(activity, mUserRequestedInstall, isAugmentedFaces)
                if (session == null) {
                    mUserRequestedInstall = false
                    debugLog("Failed to create AR session")
                    return
                }

                val config = Config(session)
                if (isAugmentedFaces) {
                    config.augmentedFaceMode = Config.AugmentedFaceMode.MESH3D
                }
                config.updateMode = Config.UpdateMode.LATEST_CAMERA_IMAGE
                config.focusMode = Config.FocusMode.AUTO
                session.configure(config)
                sceneView.setupSession(session)

                debugLog("AR session created and configured successfully")
            } catch (ex: UnavailableUserDeclinedInstallationException) {
                Toast.makeText(activity, "AR Core installation required", Toast.LENGTH_LONG).show()
                return
            } catch (e: UnavailableException) {
                ArCoreUtils.handleSessionException(activity, e)
                return
            } catch (e: Exception) {
                Log.e(TAG, "Unexpected error creating AR session", e)
                return
            }
        }

        try {
            sceneView.resume()
            debugLog("ArSceneView resumed successfully")
        } catch (ex: CameraNotAvailableException) {
            ArCoreUtils.displayError(activity, "Unable to get camera", ex)
            activity.finish()
        } catch (e: Exception) {
            Log.e(TAG, "Error resuming ArSceneView", e)
        }
    }

    fun onPause() {
        debugLog("onPause()")
        try {
            arSceneView?.pause()
        } catch (e: Exception) {
            Log.e(TAG, "Error pausing ArSceneView", e)
        }
    }

    fun onDestroy() {
        debugLog("onDestroy()")

        val sceneView = arSceneView
        if (sceneView != null) {
            try {
                // Remove listeners safely
                sceneUpdateListener?.let { listener ->
                    sceneView.scene?.removeOnUpdateListener(listener)
                }
                faceSceneUpdateListener?.let { listener ->
                    sceneView.scene?.removeOnUpdateListener(listener)
                }

                // Clear face node map
                faceNodeMap.clear()

                // Destroy the scene view
                sceneView.destroy()
                arSceneView = null

                debugLog("ArSceneView destroyed successfully")
            } catch (e: Exception) {
            }
        }
    }
}