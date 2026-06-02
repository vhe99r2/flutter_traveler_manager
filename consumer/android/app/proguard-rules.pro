# Stripe Push Provisioning
-dontwarn com.stripe.android.pushProvisioning.PushProvisioningActivity$g
-dontwarn com.stripe.android.pushProvisioning.PushProvisioningActivityStarter$Args
-dontwarn com.stripe.android.pushProvisioning.PushProvisioningActivityStarter$Error
-dontwarn com.stripe.android.pushProvisioning.PushProvisioningActivityStarter
-dontwarn com.stripe.android.pushProvisioning.PushProvisioningEphemeralKeyProvider

# ================================
# ARCore and Sceneform Keep Rules
# ================================

# Sceneform and ARCore
-keep class com.google.ar.sceneform.** { *; }
-dontwarn com.google.ar.sceneform.**

-keep class com.google.ar.core.** { *; }
-dontwarn com.google.ar.core.**

-keep class com.google.ar.sceneform.animation.** { *; }
-dontwarn com.google.ar.sceneform.animation.**

# Google Play Services (AR depends on it)
-keep class com.google.android.gms.** { *; }
-dontwarn com.google.android.gms.**

# Desugar runtime (used in Android builds)
-keep class com.google.devtools.build.android.desugar.runtime.** { *; }
-dontwarn com.google.devtools.build.android.desugar.runtime.**

# Parcelable model classes
-keepclassmembers class * implements android.os.Parcelable {
    public static final android.os.Parcelable$Creator *;
}

# Retain custom annotations
-keep @interface com.google.ar.sceneform.**

# ================================
# Flutter & JNI Related Rules
# ================================

# Keep Flutter plugin and JNI classes
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.embedding.engine.** { *; }
-keep class io.flutter.embedding.android.FlutterActivity { *; }
-keep class io.flutter.app.** { *; }
-keep class io.flutter.** { *; }

# Needed for JNI reflection
-keep class * extends io.flutter.embedding.engine.FlutterEngine

# Prevent native method stripping
-keepclassmembers class * {
    native <methods>;
}

# Needed to prevent issues with reflection (e.g., for ARCoreApk)
-keep class com.google.ar.core.ArCoreApk { *; }

# ================================
# Optional Debug Rules (only for development)
# ================================
# Uncomment during debugging to see logs
# -keep class android.util.Log { *; }

# Play Core SplitInstallManager and tasks
-keep class com.google.android.play.** { *; }
-dontwarn com.google.android.play.**
