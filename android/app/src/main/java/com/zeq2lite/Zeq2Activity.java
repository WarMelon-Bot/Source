package com.zeq2lite;

import android.Manifest;
import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import android.widget.RelativeLayout;
import android.widget.Toast;

import org.libsdl.app.SDLActivity;

/**
 * Zeq2-Lite entry point.  SDLActivity does the native library loading and
 * SDL_main bridge; this subclass only installs the mobile touch overlay and
 * keeps the activity immersive/landscape (see AndroidManifest.xml).
 * Also handles storage permission gating for /storage/emulated/0/Download/Zeq2.
 */
public class Zeq2Activity extends SDLActivity {
    private Zeq2TouchControls touchControls;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);

        // Check storage access before starting the native engine.
        // On Android 11+, MANAGE_EXTERNAL_STORAGE is required to read from
        // /storage/emulated/0/Download/Zeq2.  On older versions, READ/WRITE
        // External Storage suffices.
        if (!Zeq2Storage.hasAccess(this)) {
            Zeq2Storage.requestAccess(this);
            // If the user chooses "Continue anyway", the native engine will
            // start but loose assets may not load.  We still proceed so the
            // user can see the "continue anywhere" path.
            return;
        }

        attachTouchControls();
    }

    @Override
    protected void onResume() {
        super.onResume();
        attachTouchControls();
    }

    @Override
    public void onWindowFocusChanged(boolean hasFocus) {
        super.onWindowFocusChanged(hasFocus);
        if (hasFocus) {
            getWindow().getDecorView().setSystemUiVisibility(
                    View.SYSTEM_UI_FLAG_LAYOUT_STABLE
                            | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION
                            | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
                            | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION
                            | View.SYSTEM_UI_FLAG_FULLSCREEN
                            | View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY);
        }
    }

    private void attachTouchControls() {
        if (mLayout == null || touchControls != null) {
            return;
        }
        touchControls = new Zeq2TouchControls(this);
        RelativeLayout.LayoutParams params = new RelativeLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
        params.addRule(RelativeLayout.ALIGN_PARENT_BOTTOM);
        mLayout.addView(touchControls, params);
    }
}
