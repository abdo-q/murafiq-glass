(()=>{const c=(n,a)=>JSON.parse(AndroidBridge.call(n,JSON.stringify(a||{})));
const f=n=>async a=>c(n,a);const P={},L={};
['update','status','openSettings','getApps'].forEach(n=>P[n]=f(n));
['checkPermissions','checkExactNotificationSetting','changeExactNotificationSetting','createChannel','getPending','cancel'].forEach(n=>L[n]=f(n));
L.schedule=async a=>c('schedule',{notifications:a.notifications.map(x=>Object.assign({},x,{at:+x.schedule.at}))});
L.requestPermissions=()=>new Promise(res=>{window.__perm=()=>res(c('checkPermissions'));c('requestPermissions')});
window.Capacitor={isNativePlatform:()=>true,Plugins:{PrayerLock:P,LocalNotifications:L}};})();
