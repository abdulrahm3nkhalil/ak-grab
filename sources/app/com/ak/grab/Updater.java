package com.ak.grab;

import android.app.DownloadManager;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.net.Uri;
import android.os.Build;
import androidx.core.app.NotificationCompat;
import androidx.core.content.FileProvider;
import androidx.core.os.EnvironmentCompat;
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.Reader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLConnection;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.io.CloseableKt;
import kotlin.io.FilesKt;
import kotlin.io.TextStreamsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.jvm.internal.StringCompanionObject;
import kotlin.text.Charsets;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: Updater.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000T\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0017\bÆ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u001a\u0010\u0017\u001a\u00020\u00132\u0012\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\u0012\u0012\u0004\u0012\u00020\u00130\u0011J\u0010\u0010\u0019\u001a\u00020\u00132\u0006\u0010\u001a\u001a\u00020\u001bH\u0002J\u0006\u0010\u001c\u001a\u00020\u0013J8\u0010\u001d\u001a\u0004\u0018\u00010\u001e2\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001f\u001a\u00020\u00042\u001e\u0010\u0018\u001a\u001a\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u00130 J\u0016\u0010!\u001a\u00020\"2\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010#\u001a\u00020\u001eJ\u000e\u0010$\u001a\u00020\"2\u0006\u0010\u001a\u001a\u00020\u001bJ\u000e\u0010%\u001a\u00020\u00042\u0006\u0010\u001a\u001a\u00020\u001bJ\u0016\u0010&\u001a\u00020\"2\u0006\u0010'\u001a\u00020\u00042\u0006\u0010(\u001a\u00020\u0004J\u0010\u0010)\u001a\u0004\u0018\u00010\u00122\u0006\u0010\u001a\u001a\u00020\u001bJ\u000e\u0010*\u001a\u00020\"2\u0006\u0010\u001a\u001a\u00020\u001bJ\u000e\u0010+\u001a\u00020\u00042\u0006\u0010\u0016\u001a\u00020\u0004J\u0010\u0010,\u001a\u00020\u00132\u0006\u0010-\u001a\u00020\u0012H\u0002J\u0010\u0010.\u001a\u00020\u00042\u0006\u0010\u001f\u001a\u00020\u0004H\u0002J\u0016\u0010/\u001a\u00020\"2\u0006\u00100\u001a\u00020\u00042\u0006\u00101\u001a\u00020\u0004J\u0010\u00102\u001a\u00020\u00042\u0006\u00103\u001a\u00020\u001eH\u0002J\u0006\u00104\u001a\u00020\u0012J\u001e\u00105\u001a\u00020\u00132\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001f\u001a\u00020\u00042\u0006\u00106\u001a\u00020\u0004J\u0014\u00107\u001a\u0004\u0018\u00010\u00042\b\u00103\u001a\u0004\u0018\u00010\u001eH\u0002J8\u00108\u001a\u00020\u001e2\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001f\u001a\u00020\u00042\u001e\u0010\u0018\u001a\u001a\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u00130 H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0007\u001a\u0004\u0018\u00010\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u000b\u001a\u0004\u0018\u00010\fX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u001c\u0010\u0010\u001a\u0010\u0012\u0004\u0012\u00020\u0012\u0012\u0004\u0012\u00020\u0013\u0018\u00010\u0011X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000¨\u00069"}, d2 = {"Lcom/ak/grab/Updater;", "", "()V", "API_LIST", "", "RELEASE_PAGE", "apkPath", "error", "expectSha", "expectSize", "", "job", "Ljava/lang/Thread;", "pct", "", "read", "sink", "Lkotlin/Function1;", "Lorg/json/JSONObject;", "", "state", "total", "version", "attach", "emit", "clearOld", "ctx", "Landroid/content/Context;", "detach", "download", "Ljava/io/File;", "url", "Lkotlin/Function3;", "install", "", "apk", "installReady", "installedVersion", "isNewer", "candidate", "current", "latest", "openReleasePage", "partName", "push", "o", "resolve", "sameVersion", "stored", "wanted", "sha256", "f", "snapshot", "start", "versionName", "verify", "viaDownloadManager", "app_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class Updater {
    private static final String API_LIST = "https://api.github.com/repos/abdulrahm3nkhalil/ak-grab/releases?per_page=20";
    public static final String RELEASE_PAGE = "https://github.com/abdulrahm3nkhalil/ak-grab/releases";
    private static volatile String error;
    private static volatile long expectSize;
    private static Thread job;
    private static volatile long read;
    private static volatile Function1<? super JSONObject, Unit> sink;
    private static volatile long total;
    public static final Updater INSTANCE = new Updater();
    private static volatile String state = "idle";
    private static volatile int pct = -1;
    private static volatile String version = "";
    private static volatile String apkPath = "";
    private static volatile String expectSha = "";

    private Updater() {
    }

    private final void clearOld(Context ctx) {
        Unit unit;
        try {
            Result.Companion companion = Result.INSTANCE;
            Updater updater = this;
            File externalFilesDir = ctx.getExternalFilesDir(null);
            if (externalFilesDir == null) {
                externalFilesDir = ctx.getFilesDir();
            }
            File[] fileArrListFiles = new File(externalFilesDir, "updates").listFiles();
            if (fileArrListFiles != null) {
                Intrinsics.checkNotNull(fileArrListFiles);
                for (File file : fileArrListFiles) {
                    file.delete();
                }
                unit = Unit.INSTANCE;
            } else {
                unit = null;
            }
            Result.m49constructorimpl(unit);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m49constructorimpl(ResultKt.createFailure(th));
        }
        try {
            Result.Companion companion3 = Result.INSTANCE;
            Updater updater2 = this;
            File file2 = new File(apkPath);
            if (!file2.exists()) {
                file2 = null;
            }
            Result.m49constructorimpl(file2 != null ? Boolean.valueOf(file2.delete()) : null);
        } catch (Throwable th2) {
            Result.Companion companion4 = Result.INSTANCE;
            Result.m49constructorimpl(ResultKt.createFailure(th2));
        }
    }

    private static final List<Integer> isNewer$parts(String str) {
        String lowerCase = StringsKt.trim((CharSequence) str).toString().toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        List listSplit$default = StringsKt.split$default((CharSequence) StringsKt.removePrefix(lowerCase, (CharSequence) "v"), new String[]{".", "-", "_", "+", " "}, false, 0, 6, (Object) null);
        ArrayList arrayList = new ArrayList();
        Iterator it = listSplit$default.iterator();
        while (it.hasNext()) {
            Integer intOrNull = StringsKt.toIntOrNull((String) it.next());
            if (intOrNull != null) {
                arrayList.add(intOrNull);
            }
        }
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void push(JSONObject o) {
        Unit unit;
        try {
            Result.Companion companion = Result.INSTANCE;
            Updater updater = this;
            Function1<? super JSONObject, Unit> function1 = sink;
            if (function1 != null) {
                function1.invoke(o);
                unit = Unit.INSTANCE;
            } else {
                unit = null;
            }
            Result.m49constructorimpl(unit);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m49constructorimpl(ResultKt.createFailure(th));
        }
    }

    private final String resolve(String url) throws IOException {
        String str;
        int i = 0;
        while (i < 6) {
            URLConnection uRLConnectionOpenConnection = new URL(url).openConnection();
            Intrinsics.checkNotNull(uRLConnectionOpenConnection, "null cannot be cast to non-null type java.net.HttpURLConnection");
            HttpURLConnection httpURLConnection = (HttpURLConnection) uRLConnectionOpenConnection;
            httpURLConnection.setInstanceFollowRedirects(false);
            httpURLConnection.setConnectTimeout(15000);
            httpURLConnection.setReadTimeout(15000);
            httpURLConnection.setRequestMethod("GET");
            httpURLConnection.setRequestProperty("User-Agent", "AK-Grab");
            httpURLConnection.setRequestProperty("Accept", "*/*");
            try {
                int responseCode = httpURLConnection.getResponseCode();
                String headerField = httpURLConnection.getHeaderField("Location");
                if (300 <= responseCode && responseCode < 400 && (str = headerField) != null && !StringsKt.isBlank(str)) {
                    url = new URL(new URL(url), headerField).toString();
                    Intrinsics.checkNotNullExpressionValue(url, "toString(...)");
                    i++;
                    try {
                        Result.Companion companion = Result.INSTANCE;
                        Updater updater = this;
                        httpURLConnection.disconnect();
                        Result.m49constructorimpl(Unit.INSTANCE);
                    } catch (Throwable th) {
                        Result.Companion companion2 = Result.INSTANCE;
                        Result.m49constructorimpl(ResultKt.createFailure(th));
                    }
                }
                if (200 > responseCode || responseCode >= 300) {
                    throw new IllegalStateException("HTTP " + responseCode + " on the update file");
                }
                try {
                    Result.Companion companion3 = Result.INSTANCE;
                    Updater updater2 = this;
                    httpURLConnection.disconnect();
                    Result.m49constructorimpl(Unit.INSTANCE);
                } catch (Throwable th2) {
                    Result.Companion companion4 = Result.INSTANCE;
                    Result.m49constructorimpl(ResultKt.createFailure(th2));
                }
                return url;
            } catch (Throwable th3) {
                try {
                    Result.Companion companion5 = Result.INSTANCE;
                    httpURLConnection.disconnect();
                    Result.m49constructorimpl(Unit.INSTANCE);
                } catch (Throwable th4) {
                    Result.Companion companion6 = Result.INSTANCE;
                    Result.m49constructorimpl(ResultKt.createFailure(th4));
                }
                throw th3;
            }
        }
        throw new IllegalStateException("Too many redirects on the update file");
    }

    /* JADX WARN: Code duplicated, block: B:22:0x0066  */
    private final String sha256(File f) {
        Object objM49constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            Updater updater = this;
            MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
            FileInputStream fileInputStream = new FileInputStream(f);
            try {
                FileInputStream fileInputStream2 = fileInputStream;
                byte[] bArr = new byte[131072];
                while (true) {
                    int i = fileInputStream2.read(bArr);
                    if (i <= 0) {
                        break;
                    }
                    messageDigest.update(bArr, 0, i);
                    Result.Companion companion2 = Result.INSTANCE;
                    objM49constructorimpl = Result.m49constructorimpl(ResultKt.createFailure(th));
                    return (String) (Result.m55isFailureimpl(objM49constructorimpl) ? "" : objM49constructorimpl);
                }
                Unit unit = Unit.INSTANCE;
                CloseableKt.closeFinally(fileInputStream, null);
                byte[] bArrDigest = messageDigest.digest();
                Intrinsics.checkNotNullExpressionValue(bArrDigest, "digest(...)");
                objM49constructorimpl = Result.m49constructorimpl(ArraysKt.joinToString$default(bArrDigest, (CharSequence) "", (CharSequence) null, (CharSequence) null, 0, (CharSequence) null, (Function1) new Function1<Byte, CharSequence>() { // from class: com.ak.grab.Updater$sha256$1$2
                    public final CharSequence invoke(byte b) {
                        StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
                        String str = String.format("%02x", Arrays.copyOf(new Object[]{Byte.valueOf(b)}, 1));
                        Intrinsics.checkNotNullExpressionValue(str, "format(...)");
                        return str;
                    }

                    @Override // kotlin.jvm.functions.Function1
                    public /* bridge */ /* synthetic */ CharSequence invoke(Byte b) {
                        return invoke(b.byteValue());
                    }
                }, 30, (Object) null));
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(fileInputStream, th);
                    throw th2;
                }
            }
        } catch (Throwable th3) {
            Result.Companion companion3 = Result.INSTANCE;
            objM49constructorimpl = Result.m49constructorimpl(ResultKt.createFailure(th3));
        }
        return (String) (Result.m55isFailureimpl(objM49constructorimpl) ? "" : objM49constructorimpl);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void start$lambda$9(Context context, String url) throws JSONException {
        Intrinsics.checkNotNullParameter(url, "$url");
        try {
            Updater updater = INSTANCE;
            Intrinsics.checkNotNull(context);
            updater.clearOld(context);
            String strResolve = updater.resolve(url);
            Updater$start$2$progress$1 updater$start$2$progress$1 = new Function3<Integer, Long, Long, Unit>() { // from class: com.ak.grab.Updater$start$2$progress$1
                @Override // kotlin.jvm.functions.Function3
                public /* bridge */ /* synthetic */ Unit invoke(Integer num, Long l, Long l2) throws JSONException {
                    invoke(num.intValue(), l.longValue(), l2.longValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(int i, long j, long j2) throws JSONException {
                    Updater updater2 = Updater.INSTANCE;
                    Updater.pct = i;
                    Updater updater3 = Updater.INSTANCE;
                    Updater.read = j;
                    Updater updater4 = Updater.INSTANCE;
                    Updater.total = j2;
                    Updater updater5 = Updater.INSTANCE;
                    JSONObject jSONObjectPut = new JSONObject().put("kind", "update_progress").put(NotificationCompat.CATEGORY_PROGRESS, i).put("data", new JSONObject().put("read", j).put("total", j2));
                    Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
                    updater5.push(jSONObjectPut);
                }
            };
            File fileViaDownloadManager = updater.viaDownloadManager(context, strResolve, updater$start$2$progress$1);
            String strVerify = updater.verify(fileViaDownloadManager);
            if (strVerify != null) {
                JSONObject jSONObjectPut = new JSONObject().put("kind", "update_check").put(NotificationCompat.CATEGORY_MESSAGE, "System downloader: " + strVerify + " - fetching again");
                Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
                updater.push(jSONObjectPut);
                updater.clearOld(context);
                fileViaDownloadManager = updater.viaDownloadManager(context, strResolve, updater$start$2$progress$1);
                strVerify = updater.verify(fileViaDownloadManager);
            }
            if (strVerify != null) {
                JSONObject jSONObjectPut2 = new JSONObject().put("kind", "update_check").put(NotificationCompat.CATEGORY_MESSAGE, "System downloader: " + strVerify + " - downloading directly");
                Intrinsics.checkNotNullExpressionValue(jSONObjectPut2, "put(...)");
                updater.push(jSONObjectPut2);
                updater.clearOld(context);
                fileViaDownloadManager = updater.download(context, strResolve, updater$start$2$progress$1);
                strVerify = updater.verify(fileViaDownloadManager);
            }
            File file = fileViaDownloadManager;
            if (strVerify != null || file == null) {
                state = "error";
                if (strVerify == null) {
                    strVerify = "nothing arrived";
                }
                error = "The update file came down wrong (" + strVerify + "). Open the release page and install it from there.";
                JSONObject jSONObjectPut3 = new JSONObject().put("kind", "update_error").put(NotificationCompat.CATEGORY_MESSAGE, error);
                Intrinsics.checkNotNullExpressionValue(jSONObjectPut3, "put(...)");
                updater.push(jSONObjectPut3);
                return;
            }
            File file2 = new File(context.getFilesDir(), "install");
            file2.mkdirs();
            File file3 = new File(file2, "ak-grab-" + version + ".apk");
            file3.delete();
            FilesKt.copyTo$default(file, file3, true, 0, 4, null);
            String strVerify2 = updater.verify(file3);
            if (strVerify2 != null) {
                file3.delete();
                state = "error";
                error = "The copy of the update was damaged (" + strVerify2 + "). Open the release page and install it from there.";
                JSONObject jSONObjectPut4 = new JSONObject().put("kind", "update_error").put(NotificationCompat.CATEGORY_MESSAGE, error);
                Intrinsics.checkNotNullExpressionValue(jSONObjectPut4, "put(...)");
                updater.push(jSONObjectPut4);
                return;
            }
            String absolutePath = file3.getAbsolutePath();
            Intrinsics.checkNotNullExpressionValue(absolutePath, "getAbsolutePath(...)");
            apkPath = absolutePath;
            state = "ready";
            JSONObject jSONObjectPut5 = new JSONObject().put("kind", "update_check").put(NotificationCompat.CATEGORY_MESSAGE, file3.length() + " bytes, sha256 ok");
            Intrinsics.checkNotNullExpressionValue(jSONObjectPut5, "put(...)");
            updater.push(jSONObjectPut5);
            JSONObject jSONObjectPut6 = new JSONObject().put("kind", "update_downloaded").put(NotificationCompat.CATEGORY_MESSAGE, "Update ready to install");
            Intrinsics.checkNotNullExpressionValue(jSONObjectPut6, "put(...)");
            updater.push(jSONObjectPut6);
        } catch (Throwable th) {
            Updater updater2 = INSTANCE;
            state = "error";
            ErrorText errorText = ErrorText.INSTANCE;
            String message = th.getMessage();
            if (message == null) {
                message = th.getClass().getSimpleName();
            }
            Intrinsics.checkNotNull(message);
            error = errorText.appUpdate(message);
            JSONObject jSONObjectPut7 = new JSONObject().put("kind", "update_error").put(NotificationCompat.CATEGORY_MESSAGE, error);
            Intrinsics.checkNotNullExpressionValue(jSONObjectPut7, "put(...)");
            updater2.push(jSONObjectPut7);
        }
    }

    private final String verify(File f) {
        if (f == null || !f.isFile()) {
            return "nothing arrived";
        }
        if (f.length() == 0) {
            return "the file is empty";
        }
        if (expectSize > 0 && f.length() != expectSize) {
            return "size " + f.length() + " instead of " + expectSize;
        }
        if (expectSha.length() > 0) {
            String strSha256 = sha256(f);
            if (!StringsKt.equals(strSha256, expectSha, true)) {
                return "sha256 " + StringsKt.take(strSha256, 12) + "... instead of " + StringsKt.take(expectSha, 12) + "...";
            }
        }
        byte[] bArr = new byte[4];
        try {
            Result.Companion companion = Result.INSTANCE;
            Updater updater = this;
            FileInputStream fileInputStream = new FileInputStream(f);
            try {
                int i = fileInputStream.read(bArr);
                CloseableKt.closeFinally(fileInputStream, null);
                Result.m49constructorimpl(Integer.valueOf(i));
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(fileInputStream, th);
                    throw th2;
                }
            }
        } catch (Throwable th3) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m49constructorimpl(ResultKt.createFailure(th3));
        }
        if (bArr[0] == 80 && bArr[1] == 75) {
            return null;
        }
        return "not an APK";
    }

    private final File viaDownloadManager(Context ctx, String url, Function3<? super Integer, ? super Long, ? super Long, Unit> emit) throws InterruptedException {
        Object systemService = ctx.getSystemService("download");
        Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.app.DownloadManager");
        DownloadManager downloadManager = (DownloadManager) systemService;
        File externalFilesDir = ctx.getExternalFilesDir(null);
        if (externalFilesDir == null) {
            externalFilesDir = ctx.getFilesDir();
        }
        File file = new File(externalFilesDir, "updates/ak-grab-update.apk");
        File parentFile = file.getParentFile();
        if (parentFile != null) {
            parentFile.mkdirs();
        }
        if (file.exists()) {
            file.delete();
        }
        DownloadManager.Request request = new DownloadManager.Request(Uri.parse(url));
        request.setTitle("AK Grab update");
        request.setDescription("Downloading the update");
        request.setMimeType("application/vnd.android.package-archive");
        int i = 1;
        request.setNotificationVisibility(1);
        request.setDestinationInExternalFilesDir(ctx, null, "updates/ak-grab-update.apk");
        request.setAllowedOverMetered(true);
        request.setAllowedOverRoaming(true);
        long jEnqueue = downloadManager.enqueue(request);
        long jCurrentTimeMillis = System.currentTimeMillis() + 900000;
        while (System.currentTimeMillis() < jCurrentTimeMillis) {
            Thread.sleep(400L);
            DownloadManager.Query query = new DownloadManager.Query();
            long[] jArr = new long[i];
            jArr[0] = jEnqueue;
            Cursor cursorQuery = downloadManager.query(query.setFilterById(jArr));
            if (cursorQuery != null) {
                if (cursorQuery.moveToFirst()) {
                    int i2 = cursorQuery.getInt(cursorQuery.getColumnIndexOrThrow(NotificationCompat.CATEGORY_STATUS));
                    long j = cursorQuery.getLong(cursorQuery.getColumnIndexOrThrow("bytes_so_far"));
                    long j2 = cursorQuery.getLong(cursorQuery.getColumnIndexOrThrow("total_size"));
                    int i3 = cursorQuery.getInt(cursorQuery.getColumnIndexOrThrow("reason"));
                    cursorQuery.close();
                    emit.invoke(Integer.valueOf(j2 > 0 ? (int) ((((long) 100) * j) / j2) : -1), Long.valueOf(j), Long.valueOf(j2));
                    if (i2 == 8) {
                        if (!file.exists() || file.length() <= 0) {
                            throw new IllegalStateException("Download finished but the file is missing");
                        }
                        return file;
                    }
                    if (i2 == 16) {
                        throw new IllegalStateException("DownloadManager failed (reason " + i3 + ")");
                    }
                    jCurrentTimeMillis = jCurrentTimeMillis;
                    i = 1;
                } else {
                    cursorQuery.close();
                }
            }
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            Updater updater = this;
            Result.m49constructorimpl(Integer.valueOf(downloadManager.remove(jEnqueue)));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m49constructorimpl(ResultKt.createFailure(th));
        }
        throw new IllegalStateException("The download took too long and was stopped");
    }

    public final void attach(Function1<? super JSONObject, Unit> emit) {
        Intrinsics.checkNotNullParameter(emit, "emit");
        sink = emit;
    }

    public final void detach() {
        sink = null;
    }

    public final File download(Context ctx, String url, Function3<? super Integer, ? super Long, ? super Long, Unit> emit) throws IOException {
        File file;
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(emit, "emit");
        File file2 = new File(ctx.getFilesDir(), "updates");
        file2.mkdirs();
        File file3 = new File(file2, partName(version));
        File[] fileArrListFiles = file2.listFiles();
        int i = 0;
        boolean z = true;
        if (fileArrListFiles != null) {
            ArrayList<File> arrayList = new ArrayList();
            for (File file4 : fileArrListFiles) {
                if (!Intrinsics.areEqual(file4.getName(), file3.getName())) {
                    arrayList.add(file4);
                }
            }
            for (File file5 : arrayList) {
                try {
                    Result.Companion companion = Result.INSTANCE;
                    Result.m49constructorimpl(Boolean.valueOf(file5.delete()));
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    Result.m49constructorimpl(ResultKt.createFailure(th));
                }
            }
        }
        long length = file3.exists() ? file3.length() : 0L;
        URLConnection uRLConnectionOpenConnection = new URL(url).openConnection();
        Intrinsics.checkNotNull(uRLConnectionOpenConnection, "null cannot be cast to non-null type java.net.HttpURLConnection");
        HttpURLConnection httpURLConnection = (HttpURLConnection) uRLConnectionOpenConnection;
        httpURLConnection.setConnectTimeout(AccessibilityNodeInfoCompat.EXTRA_DATA_TEXT_CHARACTER_LOCATION_ARG_MAX_LENGTH);
        httpURLConnection.setReadTimeout(30000);
        httpURLConnection.setInstanceFollowRedirects(true);
        httpURLConnection.setRequestProperty("User-Agent", "AK-Grab");
        if (length > 0) {
            httpURLConnection.setRequestProperty("Range", "bytes=" + length + "-");
        }
        try {
            int responseCode = httpURLConnection.getResponseCode();
            if (200 > responseCode || responseCode >= 300) {
                try {
                    Result.Companion companion3 = Result.INSTANCE;
                    Updater updater = this;
                    httpURLConnection.disconnect();
                    Result.m49constructorimpl(Unit.INSTANCE);
                    return null;
                } catch (Throwable th2) {
                    Result.Companion companion4 = Result.INSTANCE;
                    Result.m49constructorimpl(ResultKt.createFailure(th2));
                    return null;
                }
            }
            if (responseCode != 206 || length <= 0) {
                z = false;
            }
            if (!z && file3.exists()) {
                file3.delete();
            }
            long j = z ? length : 0L;
            long contentLengthLong = z ? length + httpURLConnection.getContentLengthLong() : httpURLConnection.getContentLengthLong();
            InputStream inputStream = httpURLConnection.getInputStream();
            try {
                InputStream inputStream2 = inputStream;
                FileOutputStream fileOutputStream = new FileOutputStream(file3, z);
                try {
                    FileOutputStream fileOutputStream2 = fileOutputStream;
                    byte[] bArr = new byte[65536];
                    while (true) {
                        int i2 = inputStream2.read(bArr);
                        if (i2 <= 0) {
                            break;
                        }
                        fileOutputStream2.write(bArr, i, i2);
                        j += (long) i2;
                        emit.invoke(Integer.valueOf(contentLengthLong > 0 ? (int) ((((long) 100) * j) / contentLengthLong) : -1), Long.valueOf(j), Long.valueOf(contentLengthLong));
                        i = 0;
                        try {
                            throw th;
                        } catch (Throwable th3) {
                            CloseableKt.closeFinally(inputStream, th);
                            throw th3;
                        }
                    }
                    Unit unit = Unit.INSTANCE;
                    file = null;
                    CloseableKt.closeFinally(fileOutputStream, null);
                    Unit unit2 = Unit.INSTANCE;
                    try {
                        CloseableKt.closeFinally(inputStream, null);
                        if (file3.length() <= 0) {
                            file3 = null;
                        }
                        try {
                            Result.Companion companion5 = Result.INSTANCE;
                            Updater updater2 = this;
                            httpURLConnection.disconnect();
                            Result.m49constructorimpl(Unit.INSTANCE);
                        } catch (Throwable th4) {
                            Result.Companion companion6 = Result.INSTANCE;
                            Result.m49constructorimpl(ResultKt.createFailure(th4));
                        }
                        return file3;
                    } catch (Throwable unused) {
                    }
                } catch (Throwable th5) {
                    try {
                        throw th5;
                    } catch (Throwable th6) {
                        CloseableKt.closeFinally(fileOutputStream, th5);
                        throw th6;
                    }
                }
            } catch (Throwable th7) {
                throw th7;
            }
        } catch (Throwable unused2) {
            file = null;
        }
        try {
            Result.Companion companion7 = Result.INSTANCE;
            httpURLConnection.disconnect();
            Result.m49constructorimpl(Unit.INSTANCE);
        } catch (Throwable th8) {
            Result.Companion companion8 = Result.INSTANCE;
            Result.m49constructorimpl(ResultKt.createFailure(th8));
        }
        return file;
    }

    public final boolean install(Context ctx, File apk) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(apk, "apk");
        try {
            Uri uriForFile = FileProvider.getUriForFile(ctx, ctx.getPackageName() + ".files", apk);
            Intrinsics.checkNotNullExpressionValue(uriForFile, "getUriForFile(...)");
            Intent intent = new Intent("android.intent.action.VIEW");
            intent.setDataAndType(uriForFile, "application/vnd.android.package-archive");
            intent.addFlags(268435457);
            ctx.startActivity(intent);
            return true;
        } catch (Throwable unused) {
            return false;
        }
    }

    public final boolean installReady(Context ctx) throws JSONException {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        File file = new File(apkPath);
        if (StringsKt.isBlank(apkPath) || !file.exists()) {
            error = "The update file is gone. Download it again or open the release page.";
            return false;
        }
        String strVerify = verify(file);
        if (strVerify != null) {
            error = "The update file is damaged (" + strVerify + "). Open the release page and install it from there.";
            return false;
        }
        JSONObject jSONObjectPut = new JSONObject().put("kind", "update_check").put(NotificationCompat.CATEGORY_MESSAGE, "Opening the installer with " + file.getName());
        Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
        push(jSONObjectPut);
        boolean zInstall = install(ctx, file);
        if (!zInstall) {
            error = "The installer did not open. Open the release page and install it from there.";
        }
        return zInstall;
    }

    public final String installedVersion(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        try {
            String str = ctx.getPackageManager().getPackageInfo(ctx.getPackageName(), 0).versionName;
            return str == null ? "0" : str;
        } catch (Throwable unused) {
            return "0";
        }
    }

    public final boolean isNewer(String candidate, String current) {
        Intrinsics.checkNotNullParameter(candidate, "candidate");
        Intrinsics.checkNotNullParameter(current, "current");
        List<Integer> listIsNewer$parts = isNewer$parts(candidate);
        List<Integer> listIsNewer$parts2 = isNewer$parts(current);
        int iMax = Math.max(listIsNewer$parts.size(), listIsNewer$parts2.size());
        int i = 0;
        while (i < iMax) {
            int iIntValue = ((i < 0 || i > CollectionsKt.getLastIndex(listIsNewer$parts)) ? 0 : listIsNewer$parts.get(i)).intValue();
            int iIntValue2 = ((i < 0 || i > CollectionsKt.getLastIndex(listIsNewer$parts2)) ? 0 : listIsNewer$parts2.get(i)).intValue();
            if (iIntValue != iIntValue2) {
                return iIntValue > iIntValue2;
            }
            i++;
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:27:0x00b7  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r7v27, types: [T, java.lang.String] */
    public final JSONObject latest(Context ctx) throws IOException {
        Context context;
        JSONArray jSONArray;
        JSONObject jSONObject;
        int i;
        JSONArray jSONArray2;
        int i2;
        String str;
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        URLConnection uRLConnectionOpenConnection = new URL(API_LIST).openConnection();
        Intrinsics.checkNotNull(uRLConnectionOpenConnection, "null cannot be cast to non-null type java.net.HttpURLConnection");
        HttpURLConnection httpURLConnection = (HttpURLConnection) uRLConnectionOpenConnection;
        httpURLConnection.setConnectTimeout(15000);
        httpURLConnection.setReadTimeout(15000);
        httpURLConnection.setRequestProperty("Accept", "application/vnd.github+json");
        httpURLConnection.setRequestProperty("User-Agent", "AK-Grab");
        try {
            if (httpURLConnection.getResponseCode() != 200) {
                try {
                    Result.Companion companion = Result.INSTANCE;
                    Updater updater = this;
                    httpURLConnection.disconnect();
                    Result.m49constructorimpl(Unit.INSTANCE);
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    Result.m49constructorimpl(ResultKt.createFailure(th));
                }
                return null;
            }
            InputStream inputStream = httpURLConnection.getInputStream();
            Intrinsics.checkNotNullExpressionValue(inputStream, "getInputStream(...)");
            Reader inputStreamReader = new InputStreamReader(inputStream, Charsets.UTF_8);
            BufferedReader bufferedReader = inputStreamReader instanceof BufferedReader ? (BufferedReader) inputStreamReader : new BufferedReader(inputStreamReader, 8192);
            try {
                String text = TextStreamsKt.readText(bufferedReader);
                CloseableKt.closeFinally(bufferedReader, null);
                JSONArray jSONArray3 = new JSONArray(text);
                String[] SUPPORTED_64_BIT_ABIS = Build.SUPPORTED_64_BIT_ABIS;
                Intrinsics.checkNotNullExpressionValue(SUPPORTED_64_BIT_ABIS, "SUPPORTED_64_BIT_ABIS");
                boolean z = SUPPORTED_64_BIT_ABIS.length != 0;
                Ref.ObjectRef objectRef = new Ref.ObjectRef();
                objectRef.element = "";
                int length = jSONArray3.length();
                JSONObject jSONObject2 = null;
                JSONObject jSONObject3 = null;
                int i3 = 0;
                while (true) {
                    String str2 = "optString(...)";
                    if (i3 >= length) {
                        break;
                    }
                    JSONObject jSONObjectOptJSONObject = jSONArray3.optJSONObject(i3);
                    if (jSONObjectOptJSONObject == null || jSONObjectOptJSONObject.optBoolean("draft")) {
                        z = z;
                        jSONArray = jSONArray3;
                        i = length;
                    } else {
                        String strOptString = jSONObjectOptJSONObject.optString("tag_name");
                        Intrinsics.checkNotNullExpressionValue(strOptString, "optString(...)");
                        ?? RemovePrefix = StringsKt.removePrefix(StringsKt.removePrefix(StringsKt.trim((CharSequence) strOptString).toString(), (CharSequence) "v"), (CharSequence) "V");
                        if (StringsKt.isBlank((CharSequence) RemovePrefix) || !(jSONObject2 == null || isNewer(RemovePrefix, (String) objectRef.element))) {
                            z = z;
                            jSONArray = jSONArray3;
                            i = length;
                        } else {
                            JSONArray jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("assets");
                            if (jSONArrayOptJSONArray == null) {
                                jSONArrayOptJSONArray = new JSONArray();
                            }
                            int length2 = jSONArrayOptJSONArray.length();
                            jSONArray = jSONArray3;
                            int i4 = 0;
                            JSONObject jSONObject4 = null;
                            while (true) {
                                if (i4 >= length2) {
                                    z = z;
                                    jSONObject = jSONObjectOptJSONObject;
                                    i = length;
                                    break;
                                }
                                jSONObject = jSONObjectOptJSONObject;
                                JSONObject jSONObjectOptJSONObject2 = jSONArrayOptJSONArray.optJSONObject(i4);
                                if (jSONObjectOptJSONObject2 == null) {
                                    i = length;
                                    jSONArray2 = jSONArrayOptJSONArray;
                                    i2 = length2;
                                } else {
                                    i = length;
                                    String strOptString2 = jSONObjectOptJSONObject2.optString("name");
                                    Intrinsics.checkNotNullExpressionValue(strOptString2, str2);
                                    String lowerCase = strOptString2.toLowerCase(Locale.ROOT);
                                    Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                                    jSONArray2 = jSONArrayOptJSONArray;
                                    i2 = length2;
                                    if (StringsKt.endsWith$default(lowerCase, ".apk", false, 2, (Object) null)) {
                                        if (jSONObject4 == null) {
                                            jSONObject4 = jSONObjectOptJSONObject2;
                                        }
                                        String str3 = z ? "arm64" : "v7a";
                                        z = z;
                                        str = str2;
                                        if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "universal", false, 2, (Object) null)) {
                                            jSONObject4 = jSONObjectOptJSONObject2;
                                            break;
                                        }
                                        if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) str3, false, 2, (Object) null)) {
                                            jSONObject4 = jSONObjectOptJSONObject2;
                                        }
                                    }
                                    i4++;
                                    jSONObjectOptJSONObject = jSONObject;
                                    length = i;
                                    jSONArrayOptJSONArray = jSONArray2;
                                    length2 = i2;
                                    z = z;
                                    str2 = str;
                                }
                                str = str2;
                                i4++;
                                jSONObjectOptJSONObject = jSONObject;
                                length = i;
                                jSONArrayOptJSONArray = jSONArray2;
                                length2 = i2;
                                z = z;
                                str2 = str;
                            }
                            if (jSONObject4 != null) {
                                objectRef.element = RemovePrefix;
                                jSONObject3 = jSONObject4;
                                jSONObject2 = jSONObject;
                            }
                        }
                    }
                    i3++;
                    jSONArray3 = jSONArray;
                    length = i;
                    z = z;
                }
                if (jSONObject2 == null) {
                    try {
                        Result.Companion companion3 = Result.INSTANCE;
                        Updater updater2 = this;
                        httpURLConnection.disconnect();
                        Result.m49constructorimpl(Unit.INSTANCE);
                        return null;
                    } catch (Throwable th2) {
                        Result.Companion companion4 = Result.INSTANCE;
                        Result.m49constructorimpl(ResultKt.createFailure(th2));
                        return null;
                    }
                }
                if (jSONObject3 == null) {
                    try {
                        Result.Companion companion5 = Result.INSTANCE;
                        Updater updater3 = this;
                        httpURLConnection.disconnect();
                        Result.m49constructorimpl(Unit.INSTANCE);
                        return null;
                    } catch (Throwable th3) {
                        Result.Companion companion6 = Result.INSTANCE;
                        Result.m49constructorimpl(ResultKt.createFailure(th3));
                        return null;
                    }
                }
                long jOptLong = jSONObject3.optLong("size");
                String strOptString3 = jSONObject3.optString("digest");
                Intrinsics.checkNotNullExpressionValue(strOptString3, "optString(...)");
                String strRemovePrefix = StringsKt.removePrefix(strOptString3, (CharSequence) "sha256:");
                expectSize = jOptLong;
                expectSha = strRemovePrefix;
                try {
                    Result.Companion companion7 = Result.INSTANCE;
                    Updater updater4 = this;
                    context = ctx;
                    try {
                        context.getSharedPreferences("akgrab", 0).edit().putLong("updateSize", jOptLong).putString("updateSha", strRemovePrefix).putString("updateFor", StringsKt.removePrefix(StringsKt.removePrefix(StringsKt.trim((CharSequence) objectRef.element).toString(), (CharSequence) "v"), (CharSequence) "V")).apply();
                        Result.m49constructorimpl(Unit.INSTANCE);
                    } catch (Throwable th4) {
                        th = th4;
                        Result.Companion companion8 = Result.INSTANCE;
                        Result.m49constructorimpl(ResultKt.createFailure(th));
                    }
                } catch (Throwable th5) {
                    th = th5;
                    context = ctx;
                }
                if (!isNewer((String) objectRef.element, installedVersion(ctx))) {
                    try {
                        Result.Companion companion9 = Result.INSTANCE;
                        Updater updater5 = this;
                        httpURLConnection.disconnect();
                        Result.m49constructorimpl(Unit.INSTANCE);
                        return null;
                    } catch (Throwable th6) {
                        Result.Companion companion10 = Result.INSTANCE;
                        Result.m49constructorimpl(ResultKt.createFailure(th6));
                        return null;
                    }
                }
                JSONObject jSONObject5 = new JSONObject();
                jSONObject5.put("version", objectRef.element);
                jSONObject5.put("installed", INSTANCE.installedVersion(context));
                jSONObject5.put("url", jSONObject3.optString("browser_download_url"));
                jSONObject5.put("size", jOptLong);
                String strOptString4 = jSONObject2.optString("body");
                Intrinsics.checkNotNullExpressionValue(strOptString4, "optString(...)");
                jSONObject5.put("notes", StringsKt.take(strOptString4, 700));
                try {
                    Result.Companion companion11 = Result.INSTANCE;
                    Updater updater6 = this;
                    httpURLConnection.disconnect();
                    Result.m49constructorimpl(Unit.INSTANCE);
                } catch (Throwable th7) {
                    Result.Companion companion12 = Result.INSTANCE;
                    Result.m49constructorimpl(ResultKt.createFailure(th7));
                }
                return jSONObject5;
            } catch (Throwable th8) {
                try {
                    throw th8;
                } catch (Throwable th9) {
                    CloseableKt.closeFinally(bufferedReader, th8);
                    throw th9;
                }
            }
        } catch (Throwable th10) {
            try {
                Result.Companion companion13 = Result.INSTANCE;
                httpURLConnection.disconnect();
                Result.m49constructorimpl(Unit.INSTANCE);
                throw th10;
            } catch (Throwable th11) {
                Result.Companion companion14 = Result.INSTANCE;
                Result.m49constructorimpl(ResultKt.createFailure(th11));
                throw th10;
            }
        }
    }

    public final boolean openReleasePage(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        try {
            Intent intent = new Intent("android.intent.action.VIEW", Uri.parse(RELEASE_PAGE));
            intent.addFlags(268435456);
            ctx.startActivity(intent);
            return true;
        } catch (Throwable unused) {
            return false;
        }
    }

    public final String partName(String version2) {
        Intrinsics.checkNotNullParameter(version2, "version");
        String strTake = StringsKt.take(new Regex("[^0-9A-Za-z._-]").replace(StringsKt.trim((CharSequence) version2).toString(), "_"), 32);
        if (StringsKt.isBlank(strTake)) {
            strTake = EnvironmentCompat.MEDIA_UNKNOWN;
        }
        return "ak-grab-update-" + ((Object) strTake) + ".apk";
    }

    public final boolean sameVersion(String stored, String wanted) {
        Intrinsics.checkNotNullParameter(stored, "stored");
        Intrinsics.checkNotNullParameter(wanted, "wanted");
        String strRemovePrefix = StringsKt.removePrefix(StringsKt.removePrefix(StringsKt.trim((CharSequence) stored).toString(), (CharSequence) "v"), (CharSequence) "V");
        return strRemovePrefix.length() > 0 && Intrinsics.areEqual(strRemovePrefix, StringsKt.removePrefix(StringsKt.removePrefix(StringsKt.trim((CharSequence) wanted).toString(), (CharSequence) "v"), (CharSequence) "V"));
    }

    public final JSONObject snapshot() throws JSONException {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("state", state);
        jSONObject.put(NotificationCompat.CATEGORY_PROGRESS, pct);
        jSONObject.put("read", read);
        jSONObject.put("total", total);
        jSONObject.put("version", version);
        jSONObject.put("path", apkPath);
        String str = error;
        if (str == null) {
            str = "";
        }
        jSONObject.put(NotificationCompat.CATEGORY_MESSAGE, str);
        return jSONObject;
    }

    public final void start(Context ctx, final String url, String versionName) throws JSONException {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(versionName, "versionName");
        if (Intrinsics.areEqual(state, "downloading")) {
            return;
        }
        state = "downloading";
        pct = -1;
        read = 0L;
        total = 0L;
        error = null;
        String str = "";
        apkPath = "";
        version = versionName;
        final Context applicationContext = ctx.getApplicationContext();
        if (expectSize == 0 || expectSha.length() == 0) {
            try {
                Result.Companion companion = Result.INSTANCE;
                Updater updater = this;
                SharedPreferences sharedPreferences = ctx.getSharedPreferences("akgrab", 0);
                String string = sharedPreferences.getString("updateFor", "");
                if (string == null) {
                    string = "";
                }
                Intrinsics.checkNotNull(string);
                if (sameVersion(string, versionName)) {
                    if (expectSize == 0) {
                        expectSize = sharedPreferences.getLong("updateSize", 0L);
                    }
                    if (expectSha.length() == 0) {
                        String string2 = sharedPreferences.getString("updateSha", "");
                        if (string2 != null) {
                            Intrinsics.checkNotNull(string2);
                            str = string2;
                        }
                        expectSha = str;
                    }
                }
                Result.m49constructorimpl(Unit.INSTANCE);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                Result.m49constructorimpl(ResultKt.createFailure(th));
            }
        }
        JSONObject jSONObjectPut = new JSONObject().put("kind", "update_progress").put(NotificationCompat.CATEGORY_MESSAGE, "Downloading the update");
        Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
        push(jSONObjectPut);
        Thread thread = new Thread(new Runnable() { // from class: com.ak.grab.Updater$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() throws JSONException {
                Updater.start$lambda$9(applicationContext, url);
            }
        }, "ak-update");
        thread.setDaemon(true);
        thread.start();
        job = thread;
    }
}
