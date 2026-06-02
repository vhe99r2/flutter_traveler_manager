package com.tlgt.flutter_google_street_view;
import com.google.android.gms.maps.StreetViewPanorama;
import com.google.android.gms.maps.model.StreetViewPanoramaLocation;

/**
 * Wrapper so we can accept null location from the SDK (e.g. when no panorama is available).
 * The Kotlin interface requires non-null, but the SDK may pass null; Java allows null here.
 */
public class StreetViewPanoramaChangeListenerWrapper implements StreetViewPanorama.OnStreetViewPanoramaChangeListener {
    private final FlutterGoogleStreetView target;

    public StreetViewPanoramaChangeListenerWrapper(FlutterGoogleStreetView target) {
        this.target = target;
    }

    @Override
    public void onStreetViewPanoramaChange(StreetViewPanoramaLocation location) {
        target.onStreetViewPanoramaChangeNullable(location);
    }
}