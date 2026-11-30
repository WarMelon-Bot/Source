package com.zeq2lite;

import android.Manifest;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.provider.Settings;
import android.util.Log;

/**
 * Gates the native engine on external storage access.
 *
 * Zeq2-Lite reads loose files from /storage/emulated/0/Download/Zeq2.  On
 * Android 11+ that requires MANAGE_EXTERNAL_STORAGE, which has to be enabled
 * by the user in Settings before the engine starts.
 */
public final class Zeq2Storage {
    private static final String TAG = "Zeq2Storage";
    public static final int REQUEST_CODE_STORAGE = 4200;

    private static boolean askedThisProcess = false;
    private static boolean forcedContinue = false;

    private Zeq2Storage() {
    }

    public static boolean hasAccess(Activity activity) {
        if (forcedContinue) {
            return true;
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            return Environment.isExternalStorageManager();
        }
        boolean read = activity.checkSelfPermission(Manifest.permission.READ_EXTERNAL_STORAGE)
                == PackageManager.PERMISSION_GRANTED;
        boolean write = activity.checkSelfPermission(Manifest.permission.WRITE_EXTERNAL_STORAGE)
                == PackageManager.PERMISSION_GRANTED;
        return read && write;
    }

    public static void requestAccess(final Activity activity) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.R) {
            activity.requestPermissions(new String[]{
                    Manifest.permission.READ_EXTERNAL_STORAGE,
                    Manifest.permission.WRITE_EXTERNAL_STORAGE
            }, REQUEST_CODE_STORAGE);
            return;
        }

        if (askedThisProcess) {
            return;
        }
        askedThisProcess = true;

        new AlertDialog.Builder(activity)
                .setTitle("Storage access required")
                .setMessage("Zeq2-Lite loads game data from /storage/emulated/0/Download/Zeq2. "
                        + "Please allow \"All files access\" for Zeq2-Lite in Settings, then "
                        + "return to the game.")
                .setCancelable(false)
                .setPositiveButton("Open Settings", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        try {
                            Intent intent = new Intent(
                                    Settings.ACTION_MANAGE_APP_ALL_FILES_ACCESS_PERMISSION);
                            intent.setData(Uri.parse("package:" + activity.getPackageName()));
                            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                            activity.startActivity(intent);
                        } catch (Exception e) {
                            Log.w(TAG, "Could not open all-files-access settings: " + e);
                            Intent fallback = new Intent(Settings.ACTION_MANAGE_ALL_FILES_ACCESS_PERMISSION);
                            fallback.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                            activity.startActivity(fallback);
                        }
                    }
                })
                .setNegativeButton("Continue anyway", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        Log.w(TAG, "Continuing without all-files-access; loose assets may not load");
                        forcedContinue = true;
                    }
                })
                .show();
    }
}
