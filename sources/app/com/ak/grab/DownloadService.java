package com.ak.grab;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import android.os.IBinder;
import androidx.core.app.NotificationCompat;
import com.fasterxml.jackson.databind.annotation.JsonPOJOBuilder;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: DownloadService.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\b\u0018\u0000 \u001b2\u00020\u0001:\u0001\u001bB\u0005¢\u0006\u0002\u0010\u0002J\u0010\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\bH\u0002J\b\u0010\t\u001a\u00020\nH\u0002J\u0010\u0010\u000b\u001a\u00020\n2\u0006\u0010\f\u001a\u00020\u0004H\u0002J\u0014\u0010\r\u001a\u0004\u0018\u00010\u000e2\b\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0016J\b\u0010\u0011\u001a\u00020\nH\u0016J\b\u0010\u0012\u001a\u00020\nH\u0016J\"\u0010\u0013\u001a\u00020\u00142\b\u0010\u000f\u001a\u0004\u0018\u00010\u00102\u0006\u0010\u0015\u001a\u00020\u00142\u0006\u0010\u0016\u001a\u00020\u0014H\u0016J\u0010\u0010\u0017\u001a\u00020\n2\u0006\u0010\u0007\u001a\u00020\bH\u0002J\u0018\u0010\u0018\u001a\u00020\n2\u0006\u0010\u0019\u001a\u00020\u00042\u0006\u0010\u001a\u001a\u00020\u0004H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u001c"}, d2 = {"Lcom/ak/grab/DownloadService;", "Landroid/app/Service;", "()V", "lastKey", "", JsonPOJOBuilder.DEFAULT_BUILD_METHOD, "Landroid/app/Notification;", "summary", "Lorg/json/JSONObject;", "clear", "", "failed", NotificationCompat.CATEGORY_MESSAGE, "onBind", "Landroid/os/IBinder;", "intent", "Landroid/content/Intent;", "onCreate", "onDestroy", "onStartCommand", "", "flags", "startId", "publish", "saved", "name", "folder", "Companion", "app_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class DownloadService extends Service {
    private static final String ACTION_STOP = "com.ak.grab.STOP";
    private static final String CHANNEL = "ak_downloads";

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private static final int FAILED_ID = 43;
    private static final int NOTIF_ID = 41;
    private static final int SAVED_ID = 42;
    private String lastKey = "";

    /* JADX INFO: compiled from: DownloadService.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u000e\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\rJ\u000e\u0010\u000e\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\rR\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000¨\u0006\u000f"}, d2 = {"Lcom/ak/grab/DownloadService$Companion;", "", "()V", "ACTION_STOP", "", "CHANNEL", "FAILED_ID", "", "NOTIF_ID", "SAVED_ID", "start", "", "ctx", "Landroid/content/Context;", "stop", "app_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        public final void start(Context ctx) {
            Intrinsics.checkNotNullParameter(ctx, "ctx");
            Intent intent = new Intent(ctx, (Class<?>) DownloadService.class);
            try {
                Result.Companion companion = Result.INSTANCE;
                Companion companion2 = this;
                Result.m49constructorimpl(Build.VERSION.SDK_INT >= 26 ? ctx.startForegroundService(intent) : ctx.startService(intent));
            } catch (Throwable th) {
                Result.Companion companion3 = Result.INSTANCE;
                Result.m49constructorimpl(ResultKt.createFailure(th));
            }
        }

        public final void stop(Context ctx) {
            Intrinsics.checkNotNullParameter(ctx, "ctx");
            try {
                Result.Companion companion = Result.INSTANCE;
                Companion companion2 = this;
                Result.m49constructorimpl(ctx.startService(new Intent(ctx, (Class<?>) DownloadService.class).setAction(DownloadService.ACTION_STOP)));
            } catch (Throwable th) {
                Result.Companion companion3 = Result.INSTANCE;
                Result.m49constructorimpl(ResultKt.createFailure(th));
            }
            try {
                Result.Companion companion4 = Result.INSTANCE;
                Companion companion5 = this;
                Result.m49constructorimpl(Boolean.valueOf(ctx.stopService(new Intent(ctx, (Class<?>) DownloadService.class))));
            } catch (Throwable th2) {
                Result.Companion companion6 = Result.INSTANCE;
                Result.m49constructorimpl(ResultKt.createFailure(th2));
            }
        }
    }

    private final Notification build(JSONObject summary) {
        String strTake;
        Notification.Builder builder = Build.VERSION.SDK_INT >= 26 ? new Notification.Builder(this, CHANNEL) : new Notification.Builder(this);
        JSONArray jSONArrayOptJSONArray = summary.optJSONArray("jobs");
        int length = jSONArrayOptJSONArray != null ? jSONArrayOptJSONArray.length() : 0;
        int iOptInt = summary.optInt("pct", 0);
        String str = length <= 1 ? Folders.APP : "AK Grab - " + length + " downloads";
        if (length <= 1) {
            JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray != null ? jSONArrayOptJSONArray.optJSONObject(0) : null;
            String strOptString = jSONObjectOptJSONObject != null ? jSONObjectOptJSONObject.optString("title") : null;
            if (strOptString == null) {
                strOptString = "Downloading";
            }
            strTake = StringsKt.take(strOptString, 60);
        } else {
            strTake = length + " downloading at once";
        }
        Notification.BigTextStyle bigTextStyle = new Notification.BigTextStyle();
        if (length <= 1 || jSONArrayOptJSONArray == null) {
            builder.setStyle(bigTextStyle);
        } else {
            Notification.InboxStyle summaryText = new Notification.InboxStyle().setBigContentTitle(str).setSummaryText(length + " at once");
            for (int i = 0; i < length; i++) {
                JSONObject jSONObjectOptJSONObject2 = jSONArrayOptJSONArray.optJSONObject(i);
                if (jSONObjectOptJSONObject2 != null) {
                    String strOptString2 = jSONObjectOptJSONObject2.optString("title");
                    if (StringsKt.isBlank(strOptString2)) {
                        strOptString2 = Folders.DOWNLOADS;
                    }
                    Intrinsics.checkNotNullExpressionValue(strOptString2, "ifBlank(...)");
                    summaryText.addLine(StringsKt.take(strOptString2, 34) + "  " + jSONObjectOptJSONObject2.optInt("pct") + "%");
                }
            }
            builder.setStyle(summaryText);
        }
        DownloadService downloadService = this;
        builder.setSmallIcon(android.R.drawable.stat_sys_download).setContentIntent(PendingIntent.getActivity(downloadService, 0, new Intent(downloadService, (Class<?>) MainActivity.class), 201326592)).setContentTitle(str).setContentText(strTake).setOngoing(true).setOnlyAlertOnce(true).setShowWhen(false).addAction(android.R.drawable.ic_menu_close_clear_cancel, "Cancel", PendingIntent.getBroadcast(downloadService, 1, new Intent(downloadService, (Class<?>) CancelReceiver.class).setAction(CancelReceiver.ACTION), 201326592)).setProgress(100, RangesKt.coerceIn(iOptInt, 0, 100), false);
        Notification notificationBuild = builder.build();
        Intrinsics.checkNotNullExpressionValue(notificationBuild, "build(...)");
        return notificationBuild;
    }

    private final void clear() {
        Object systemService = getSystemService("notification");
        Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.app.NotificationManager");
        NotificationManager notificationManager = (NotificationManager) systemService;
        try {
            Result.Companion companion = Result.INSTANCE;
            DownloadService downloadService = this;
            stopForeground(1);
            Result.m49constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m49constructorimpl(ResultKt.createFailure(th));
        }
        try {
            Result.Companion companion3 = Result.INSTANCE;
            DownloadService downloadService2 = this;
            notificationManager.cancel(41);
            Result.m49constructorimpl(Unit.INSTANCE);
        } catch (Throwable th2) {
            Result.Companion companion4 = Result.INSTANCE;
            Result.m49constructorimpl(ResultKt.createFailure(th2));
        }
        this.lastKey = "";
        try {
            Result.Companion companion5 = Result.INSTANCE;
            DownloadService downloadService3 = this;
            stopSelf();
            Result.m49constructorimpl(Unit.INSTANCE);
        } catch (Throwable th3) {
            Result.Companion companion6 = Result.INSTANCE;
            Result.m49constructorimpl(ResultKt.createFailure(th3));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void failed(String msg) {
        Object systemService = getSystemService("notification");
        Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.app.NotificationManager");
        NotificationManager notificationManager = (NotificationManager) systemService;
        try {
            Result.Companion companion = Result.INSTANCE;
            DownloadService downloadService = this;
            notificationManager.cancel(41);
            Result.m49constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m49constructorimpl(ResultKt.createFailure(th));
        }
        DownloadService downloadService2 = this;
        PendingIntent activity = PendingIntent.getActivity(downloadService2, 4, new Intent(downloadService2, (Class<?>) MainActivity.class), 201326592);
        Notification.Builder builder = Build.VERSION.SDK_INT >= 26 ? new Notification.Builder(downloadService2, CHANNEL) : new Notification.Builder(downloadService2);
        Notification.Builder contentTitle = builder.setSmallIcon(android.R.drawable.stat_notify_error).setContentIntent(activity).setContentTitle("Download failed");
        ErrorText errorText = ErrorText.INSTANCE;
        String str = msg;
        if (StringsKt.isBlank(str)) {
            str = "The link could not be downloaded.";
        }
        contentTitle.setContentText(errorText.clip(str, 90)).setAutoCancel(true).setOnlyAlertOnce(true);
        try {
            Result.Companion companion3 = Result.INSTANCE;
            DownloadService downloadService3 = this;
            notificationManager.notify(43, builder.build());
            Result.m49constructorimpl(Unit.INSTANCE);
        } catch (Throwable th2) {
            Result.Companion companion4 = Result.INSTANCE;
            Result.m49constructorimpl(ResultKt.createFailure(th2));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void publish(JSONObject summary) {
        Object systemService = getSystemService("notification");
        Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.app.NotificationManager");
        NotificationManager notificationManager = (NotificationManager) systemService;
        int i = 0;
        int iOptInt = summary.optInt("total", 0);
        JSONArray jSONArrayOptJSONArray = summary.optJSONArray("jobs");
        if (jSONArrayOptJSONArray != null) {
            int length = jSONArrayOptJSONArray.length();
            int i2 = 0;
            while (i < length) {
                JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
                if (Intrinsics.areEqual(jSONObjectOptJSONObject != null ? jSONObjectOptJSONObject.optString("state") : null, "running")) {
                    i2++;
                }
                i++;
            }
            i = i2;
        }
        if (iOptInt <= 0 || i == 0) {
            clear();
            return;
        }
        String string = summary.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        if (Intrinsics.areEqual(string, this.lastKey)) {
            return;
        }
        this.lastKey = string;
        try {
            Result.Companion companion = Result.INSTANCE;
            DownloadService downloadService = this;
            notificationManager.notify(41, build(summary));
            Result.m49constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m49constructorimpl(ResultKt.createFailure(th));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void saved(String name, String folder) {
        Object systemService = getSystemService("notification");
        Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.app.NotificationManager");
        NotificationManager notificationManager = (NotificationManager) systemService;
        DownloadService downloadService = this;
        PendingIntent activity = PendingIntent.getActivity(downloadService, 2, new Intent(downloadService, (Class<?>) MainActivity.class).putExtra(MainActivity.EXTRA_FILE, name).setData(Uri.parse("akgrab://library?file=" + Uri.encode(name))), 201326592);
        Notification.Builder builder = Build.VERSION.SDK_INT >= 26 ? new Notification.Builder(downloadService, CHANNEL) : new Notification.Builder(downloadService);
        Notification.Builder contentTitle = builder.setSmallIcon(android.R.drawable.stat_sys_download_done).setContentIntent(activity).setContentTitle(StringsKt.isBlank(folder) ^ true ? "Saved to " + folder : "Saved");
        ErrorText errorText = ErrorText.INSTANCE;
        if (StringsKt.isBlank(name)) {
            name = "File saved";
        }
        contentTitle.setContentText(errorText.clip(name, 60)).setAutoCancel(true).setOnlyAlertOnce(true);
        try {
            Result.Companion companion = Result.INSTANCE;
            DownloadService downloadService2 = this;
            notificationManager.notify(42, builder.build());
            Result.m49constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m49constructorimpl(ResultKt.createFailure(th));
        }
    }

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        return null;
    }

    @Override // android.app.Service
    public void onCreate() {
        super.onCreate();
        Object systemService = getSystemService("notification");
        Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.app.NotificationManager");
        NotificationManager notificationManager = (NotificationManager) systemService;
        if (Build.VERSION.SDK_INT >= 26 && notificationManager.getNotificationChannel(CHANNEL) == null) {
            NotificationChannel notificationChannel = new NotificationChannel(CHANNEL, "Downloads", 2);
            notificationChannel.setDescription("Progress of AK Grab downloads");
            notificationChannel.setShowBadge(false);
            notificationManager.createNotificationChannel(notificationChannel);
        }
        Engine.INSTANCE.setNotify(new Function1<JSONObject, Unit>() { // from class: com.ak.grab.DownloadService.onCreate.1
            {
                super(1);
            }

            @Override // kotlin.jvm.functions.Function1
            public /* bridge */ /* synthetic */ Unit invoke(JSONObject jSONObject) {
                invoke2(jSONObject);
                return Unit.INSTANCE;
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final void invoke2(JSONObject summary) {
                Intrinsics.checkNotNullParameter(summary, "summary");
                DownloadService.this.publish(summary);
            }
        });
        Engine.INSTANCE.setOnSaved(new Function2<String, String, Unit>() { // from class: com.ak.grab.DownloadService.onCreate.2
            {
                super(2);
            }

            @Override // kotlin.jvm.functions.Function2
            public /* bridge */ /* synthetic */ Unit invoke(String str, String str2) {
                invoke2(str, str2);
                return Unit.INSTANCE;
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final void invoke2(String name, String folder) {
                Intrinsics.checkNotNullParameter(name, "name");
                Intrinsics.checkNotNullParameter(folder, "folder");
                DownloadService.this.saved(name, folder);
            }
        });
        Engine.INSTANCE.setOnFailed(new Function1<String, Unit>() { // from class: com.ak.grab.DownloadService.onCreate.3
            {
                super(1);
            }

            @Override // kotlin.jvm.functions.Function1
            public /* bridge */ /* synthetic */ Unit invoke(String str) {
                invoke2(str);
                return Unit.INSTANCE;
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final void invoke2(String msg) {
                Intrinsics.checkNotNullParameter(msg, "msg");
                DownloadService.this.failed(msg);
            }
        });
    }

    @Override // android.app.Service
    public void onDestroy() {
        Engine.INSTANCE.setNotify(null);
        Engine.INSTANCE.setOnSaved(null);
        Engine.INSTANCE.setOnFailed(null);
        clear();
        super.onDestroy();
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int flags, int startId) throws JSONException {
        if (Intrinsics.areEqual(intent != null ? intent.getAction() : null, ACTION_STOP)) {
            clear();
            return 2;
        }
        JSONObject jSONObjectPut = new JSONObject().put("active", 1).put("total", 1).put("pct", 0);
        Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
        startForeground(41, build(jSONObjectPut));
        if (intent == null && !Engine.INSTANCE.getBusy()) {
            Engine.INSTANCE.resumeIfPending(this);
        }
        return 1;
    }
}
