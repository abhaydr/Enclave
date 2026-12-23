// IHavenService.aidl
package app.abhaydr.enclave.services;

import android.content.pm.ApplicationInfo;
import android.os.Bundle;

import app.abhaydr.enclave.services.IAppInstallCallback;
import app.abhaydr.enclave.services.IGetAppsCallback;
import app.abhaydr.enclave.services.ILoadIconCallback;
import app.abhaydr.enclave.services.IStartActivityProxy;
import app.abhaydr.enclave.util.ApplicationInfoWrapper;
import app.abhaydr.enclave.util.UriForwardProxy;

interface IHavenService {
    void ping();
    void stopHavenService(boolean kill);
    void getApps(IGetAppsCallback callback, boolean showAll);
    void loadIcon(in ApplicationInfoWrapper info, ILoadIconCallback callback);
    void installApp(in ApplicationInfoWrapper app, IAppInstallCallback callback);
    void installApk(in UriForwardProxy uri, IAppInstallCallback callback);
    void uninstallApp(in ApplicationInfoWrapper app, IAppInstallCallback callback);
    void freezeApp(in ApplicationInfoWrapper app);
    void unfreezeApp(in ApplicationInfoWrapper app);
    boolean hasUsageStatsPermission();
    boolean hasSystemAlertPermission();
    boolean hasAllFileAccessPermission();
    List<String> getCrossProfileWidgetProviders();
    boolean setCrossProfileWidgetProviderEnabled(String pkgName, boolean enabled);
    void setStartActivityProxy(in IStartActivityProxy proxy);
    List<String> getCrossProfilePackages();
    void setCrossProfilePackages(in List<String> packages);
    Bundle getManagedApplicationRestrictions(String packageName);
    void setManagedApplicationRestrictions(String packageName, in Bundle restrictions);
}
