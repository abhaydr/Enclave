package app.abhaydr.enclave;

import android.app.Application;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;

import app.abhaydr.enclave.services.FileShuttleService;
import app.abhaydr.enclave.services.HavenService;
import app.abhaydr.enclave.util.LocalStorageManager;
import app.abhaydr.enclave.util.SettingsManager;
import app.abhaydr.enclave.util.Utility;

public class HavenApplication extends Application {
    private ServiceConnection mHavenServiceConnection = null;
    private ServiceConnection mFileShuttleServiceConnection = null;

    @Override
    public void onCreate() {
        super.onCreate();
        LocalStorageManager.initialize(this);
        SettingsManager.initialize(this);
        if (Utility.isProfileOwner(this)) {
            Utility.hideMainActivityInManagedProfile(this);
        }
    }

    public void bindHavenService(ServiceConnection conn, boolean foreground) {
        unbindHavenService();
        Intent intent = new Intent(getApplicationContext(), HavenService.class);
        intent.putExtra("foreground", foreground);
        bindService(intent, conn, Context.BIND_AUTO_CREATE);
        mHavenServiceConnection = conn;
    }

    public void bindFileShuttleService(ServiceConnection conn) {
        unbindFileShuttleService();;
        Intent intent = new Intent(getApplicationContext(), FileShuttleService.class);
        bindService(intent, conn, Context.BIND_AUTO_CREATE);
        mFileShuttleServiceConnection = conn;
    }

    public void unbindHavenService() {
        if (mHavenServiceConnection != null) {
            try {
                unbindService(mHavenServiceConnection);
            } catch (Exception e) {
                // This method call might fail if the service is already unbound
                // just ignore anything that might happen.
                // We will be stopping already if this would ever happen.
            }
        }

        mHavenServiceConnection = null;
    }

    public void unbindFileShuttleService() {
        if (mFileShuttleServiceConnection != null) {
            try {
                unbindService(mFileShuttleServiceConnection);
            } catch (Exception e) {
                // ...
            }
        }

        mFileShuttleServiceConnection = null;
    }
}
