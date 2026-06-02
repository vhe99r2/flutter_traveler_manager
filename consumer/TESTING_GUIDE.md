# AR Outdoor Immersive Content - Testing & Verification Guide

## Pre-Testing Checklist

- [ ] Run `flutter clean`
- [ ] Run `flutter pub get`
- [ ] Build for Android: `flutter build apk`
- [ ] Build for iOS: `flutter build ios`
- [ ] No analyze errors: `flutter analyze`

---

## Test Case 1: Dispose Assertion Error Fix

### Objective
Verify that the `_ArCameraViewerState.dispose` assertion error is suppressed properly.

### Steps
1. Run the app on an iOS device
2. Navigate to the outdoor immersive content screen
3. Observe the AR camera initialization
4. Exit the screen by tapping "Back"
5. Check the debug console for error messages

### Expected Result
- ✅ No assertion errors thrown
- ✅ May see debug message: "Suppressing known ar_location_viewer dispose warning"
- ✅ App closes cleanly without crashes
- ✅ No Firebase Crashlytics errors reported

### What to Look For
```
flutter: Suppressing known ar_location_viewer dispose warning
```

---

## Test Case 2: iOS vs Android Direction Alignment

### Objective
Verify that AR content displays in the same direction on both iOS and Android.

### Prerequisites
- [ ] AR content location: GPS coordinates with bearing
- [ ] Device compass calibrated
- [ ] Location permissions granted
- [ ] Camera permissions granted

### iOS Testing Steps
1. Launch app on iOS device
2. Navigate to outdoor immersive content screen
3. Wait for location and heading to initialize (5-10 seconds)
4. Note the direction the AR content appears
5. Rotate device 90°, 180°, 270° and verify content follows correctly
6. Walk in a circle around the object and verify consistent direction

### Android Testing Steps
1. Launch app on Android device
2. Navigate to outdoor immersive content screen
3. Wait for location and heading to initialize (5-10 seconds)
4. **Verify it shows the same direction as iOS**
5. Rotate device 90°, 180°, 270° and verify content follows correctly
6. Walk in a circle around the object and verify consistent direction

### Expected Result
- ✅ iOS and Android show AR content in the SAME direction
- ✅ No opposite direction display
- ✅ Heading updates smoothly when rotating device
- ✅ Content remains visible within 20° angular tolerance

### Debugging Output
The screen will show debug info including:
- `_deviceAzimuth` - Current device heading
- `_alignmentOffset` - Calibration offset
- `_platformHeadingAdjustment` - Platform-specific adjustment (0° for iOS, 180° for Android)
- `getCorrectedHeading()` - Final corrected heading used for comparison

---

## Test Case 3: Permission Handling

### Objective
Verify camera and location permissions are requested properly on both platforms.

### Steps
1. Uninstall app completely
2. Launch app fresh
3. Navigate to outdoor immersive content screen
4. Observe permission dialogs

### Expected Result - iOS
- ✅ Camera permission prompt appears
- ✅ Location permission prompt appears
- ✅ Accept both permissions
- ✅ App continues normally

### Expected Result - Android
- ✅ Camera permission prompt appears
- ✅ Location permission prompt appears
- ✅ Accept both permissions
- ✅ App continues normally

### Permission Denial Test
1. Deny camera permission
2. Verify user-friendly error dialog appears
3. Tap "Open Settings" and enable permission
4. Return to app and verify functionality restores

---

## Test Case 4: Widget Lifecycle

### Objective
Verify proper cleanup during widget lifecycle events.

### Steps
1. Navigate to outdoor immersive content screen
2. Wait for full initialization (location + heading + image)
3. Rotate device multiple times (portrait → landscape → portrait)
4. Exit screen using back button
5. Navigate to outdoor immersive content screen again
6. Repeat steps 2-4

### Expected Result
- ✅ No memory leaks (check Android Studio's memory profiler)
- ✅ No assertion errors on rotation
- ✅ Re-entry works smoothly
- ✅ Sensor listeners properly cleaned up

### Memory Check (Android Studio)
1. Open Logcat
2. Monitor memory usage during lifecycle changes
3. Verify no spike or continuous increase

---

## Test Case 5: Auto-Calibration

### Objective
Verify auto-calibration happens only once on first initialization.

### Steps
1. Navigate to outdoor immersive content screen
2. Observe initial heading adjustment
3. Rotate device 360°
4. Exit and re-enter screen
5. Verify calibration doesn't reset

### Expected Result
- ✅ Calibration happens automatically on first load
- ✅ `_isCalibrated` flag is set to true
- ✅ Subsequent re-entries don't recalibrate
- ✅ Consistent direction maintained

---

## Test Case 6: Image Loading & Display

### Objective
Verify AR content images load correctly.

### Steps
1. Navigate to outdoor immersive content screen
2. Align device heading with target bearing (within 20°)
3. Wait 2 seconds for image to appear
4. Verify image displays with proper transforms and opacity

### Expected Result
- ✅ AR annotation appears when aligned
- ✅ Full-screen image appears after 2 seconds
- ✅ No image loading errors in console
- ✅ Image properly scaled based on distance

### Error Cases
- [ ] Test with invalid image URL
- [ ] Test with very large image file
- [ ] Test with slow network (throttle in DevTools)

---

## Test Case 7: Audio Player Integration

### Objective
Verify audio playback works alongside AR content.

### Steps
1. Navigate to outdoor immersive content screen with audio
2. Tap audio player controls
3. Verify audio plays while AR content is visible
4. Rotate device while audio plays
5. Exit screen while audio is playing

### Expected Result
- ✅ Audio plays without interruption
- ✅ Audio controls are responsive
- ✅ No crashes when exiting during playback
- ✅ Proper cleanup on exit

---

## Debugging Commands

### View Real-time Logs
```bash
flutter logs -v
```

### Check for Assertion Errors
```bash
flutter logs | grep -i "assertion\|dispose\|error"
```

### Monitor Memory (Android)
```bash
adb shell dumpsys meminfo com.example.app
```

### Monitor Sensor Data (Debug)
```bash
# Check in Android logcat for sensor events
adb logcat | grep -i "sensor\|magnetometer\|accelerometer"
```

---

## Platform-Specific Heading Adjustment

### iOS Behavior
```dart
_platformHeadingAdjustment = 0.0;  // No adjustment
getCorrectedHeading() = _deviceAzimuth + _alignmentOffset + 0.0;
```

### Android Behavior
```dart
_platformHeadingAdjustment = 180.0;  // 180° adjustment
getCorrectedHeading() = _deviceAzimuth + _alignmentOffset + 180.0;
```

### Why the Difference?
- iOS magnetometer: Provides heading relative to True North
- Android magnetometer: May need 180° adjustment for consistency
- Auto-calibration: Adjusts based on target bearing stored in `photoData.locationBearing`

---

## Performance Metrics to Monitor

| Metric | Threshold | Platform |
|--------|-----------|----------|
| Memory Usage | < 200 MB | Both |
| Heading Update Rate | 100 ms | Both |
| Image Load Time | < 2 seconds | Both |
| Startup Time | < 5 seconds | Both |
| Frame Rate | 60 FPS | Both |

---

## Known Limitations

1. **Compass Calibration**: Device must be calibrated (usually requires figure-8 motion)
2. **Magnetic Interference**: Avoid areas with strong magnetic fields
3. **GPS Accuracy**: Location accuracy affects visibility distance
4. **Image Size**: Very large images may cause performance issues
5. **Network**: Slow connections may delay image loading

---

## Rollback/Recovery

If issues arise after deployment:

### Step 1: Check Error Handlers
```dart
// main.dart error handlers are active
FlutterError.onError = (details) { ... }
PlatformDispatcher.instance.onError = (error, stack) { ... }
```

### Step 2: Disable Platform-Specific Heading (Debug)
```dart
// Set both to same value to test
_platformHeadingAdjustment = 0.0;  // or 180.0 for testing
```

### Step 3: Disable Auto-Calibration (Debug)
```dart
_isCalibrated = true;  // Skip calibration
_alignmentOffset = 0.0;  // No offset
```

---

## Success Criteria ✅

- [ ] No dispose assertion errors on iOS/Android
- [ ] AR content displays in same direction on both platforms
- [ ] Permissions properly requested and handled
- [ ] Widget lifecycle clean (no memory leaks)
- [ ] Auto-calibration works on first load only
- [ ] Images load and display correctly
- [ ] Audio playback works alongside AR
- [ ] No crashes during device rotation
- [ ] Frame rate maintained at 60 FPS
- [ ] All tests pass on both platforms

---

## Contact & Escalation

For issues not covered by this guide:
1. Check `AR_OUTDOOR_FIXES_SUMMARY.md` for detailed technical info
2. Review error messages in Flutter logs
3. Check Firebase Crashlytics dashboard for production issues
4. Verify GPS/compass calibration on test device

