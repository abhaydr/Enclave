// ILoadIconCallback.aidl
package app.abhaydr.enclave.services;

import android.graphics.Bitmap;

interface ILoadIconCallback {
    void callback(in Bitmap icon);
}
