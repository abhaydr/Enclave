// IFileShuttleServiceCallback.aidl
package app.abhaydr.enclave.services;

import app.abhaydr.enclave.services.IFileShuttleService;

interface IFileShuttleServiceCallback {
    void callback(in IFileShuttleService service);
}
