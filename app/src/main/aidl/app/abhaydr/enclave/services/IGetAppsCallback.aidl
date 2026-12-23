// IGetAppsCallback.aidl
package app.abhaydr.enclave.services;

import app.abhaydr.enclave.util.ApplicationInfoWrapper;

interface IGetAppsCallback {
    void callback(in List<ApplicationInfoWrapper> apps);
}
