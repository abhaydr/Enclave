// IUriOpener.aidl
package app.abhaydr.enclave.util;

import android.os.ParcelFileDescriptor;

interface IUriOpener {
    ParcelFileDescriptor openFile(in String mode);
}
