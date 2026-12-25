package com.ak.grab;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.webkit.CookieManager;
import androidx.webkit.CookieManagerCompat;
import androidx.webkit.WebViewFeature;
import java.io.File;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.io.FilesKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.text.StringsKt;
import org.apache.commons.compress.archivers.ArchiveStreamFactory;

/* JADX INFO: compiled from: CookieStore.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000>\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0003\bÆ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\b\u0010\u0006\u001a\u00020\u0007H\u0002J\u000e\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bJ\u000e\u0010\f\u001a\u00020\r2\u0006\u0010\n\u001a\u00020\u000bJ\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\u0006\u0010\n\u001a\u00020\u000bJ\u000e\u0010\u0010\u001a\u00020\u000f2\u0006\u0010\n\u001a\u00020\u000bJ\u0016\u0010\u0011\u001a\u00020\u00072\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u0012\u001a\u00020\u0005J\u0016\u0010\u0013\u001a\u00020\t2\f\u0010\u0014\u001a\b\u0012\u0004\u0012\u00020\t0\u0015H\u0002J\u0016\u0010\u0016\u001a\b\u0012\u0004\u0012\u00020\u00050\u00042\u0006\u0010\u0012\u001a\u00020\u0005H\u0002J\u0016\u0010\u0017\u001a\u00020\u00072\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u0012\u001a\u00020\u0005R\u0014\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0018"}, d2 = {"Lcom/ak/grab/CookieStore;", "", "()V", "SITES", "", "", "canReadAll", "", "clear", "", "ctx", "Landroid/content/Context;", ArchiveStreamFactory.DUMP, "", "dumpIfAny", "Ljava/io/File;", "file", "hasSession", "site", "onMain", "block", "Lkotlin/Function0;", "rawCookies", "signedIn", "app_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class CookieStore {
    public static final CookieStore INSTANCE = new CookieStore();
    private static final List<String> SITES = CollectionsKt.listOf((Object[]) new String[]{"https://www.instagram.com", "https://www.youtube.com", "https://www.facebook.com", "https://www.tiktok.com", "https://x.com"});

    private CookieStore() {
    }

    private final boolean canReadAll() {
        return WebViewFeature.isFeatureSupported("GET_COOKIE_INFO");
    }

    private final void onMain(final Function0<Unit> block) throws InterruptedException {
        if (Intrinsics.areEqual(Looper.myLooper(), Looper.getMainLooper())) {
            block.invoke();
            return;
        }
        final CountDownLatch countDownLatch = new CountDownLatch(1);
        new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: com.ak.grab.CookieStore$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                CookieStore.onMain$lambda$1(block, countDownLatch);
            }
        });
        countDownLatch.await(3L, TimeUnit.SECONDS);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onMain$lambda$1(Function0 block, CountDownLatch latch) {
        Intrinsics.checkNotNullParameter(block, "$block");
        Intrinsics.checkNotNullParameter(latch, "$latch");
        try {
            block.invoke();
        } finally {
            latch.countDown();
        }
    }

    /* JADX WARN: Type inference failed for: r1v0, types: [T, java.util.List] */
    private final List<String> rawCookies(final String site) throws InterruptedException {
        if (!canReadAll()) {
            return CollectionsKt.emptyList();
        }
        final Ref.ObjectRef objectRef = new Ref.ObjectRef();
        objectRef.element = CollectionsKt.emptyList();
        onMain(new Function0<Unit>() { // from class: com.ak.grab.CookieStore.rawCookies.1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(0);
            }

            @Override // kotlin.jvm.functions.Function0
            public /* bridge */ /* synthetic */ Unit invoke() {
                invoke2();
                return Unit.INSTANCE;
            }

            /* JADX WARN: Multi-variable type inference failed */
            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final void invoke2() {
                T tEmptyList;
                Ref.ObjectRef<List<String>> objectRef2 = objectRef;
                try {
                    List<String> cookieInfo = CookieManagerCompat.getCookieInfo(CookieManager.getInstance(), site);
                    tEmptyList = cookieInfo;
                    if (cookieInfo == null) {
                        tEmptyList = CollectionsKt.emptyList();
                    }
                } catch (Throwable unused) {
                    tEmptyList = CollectionsKt.emptyList();
                }
                objectRef2.element = tEmptyList;
            }
        });
        return (List) objectRef.element;
    }

    public final void clear(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        try {
            Result.Companion companion = Result.INSTANCE;
            CookieStore cookieStore = this;
            CookieManager.getInstance().removeAllCookies(null);
            Result.m49constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m49constructorimpl(ResultKt.createFailure(th));
        }
        try {
            Result.Companion companion3 = Result.INSTANCE;
            CookieStore cookieStore2 = this;
            Result.m49constructorimpl(Boolean.valueOf(file(ctx).delete()));
        } catch (Throwable th2) {
            Result.Companion companion4 = Result.INSTANCE;
            Result.m49constructorimpl(ResultKt.createFailure(th2));
        }
    }

    /* JADX WARN: Code duplicated, block: B:59:0x01ef A[PHI: r3 r6 r9
      0x01ef: PHI (r3v8 java.util.Iterator<java.lang.String>) = 
      (r3v7 java.util.Iterator<java.lang.String>)
      (r3v6 java.util.Iterator<java.lang.String>)
      (r3v6 java.util.Iterator<java.lang.String>)
      (r3v6 java.util.Iterator<java.lang.String>)
     binds: [B:81:0x01ef, B:12:0x006e, B:14:0x009a, B:17:0x00a8] A[DONT_GENERATE, DONT_INLINE]
      0x01ef: PHI (r6v6 java.lang.String) = (r6v5 java.lang.String), (r6v4 java.lang.String), (r6v4 java.lang.String), (r6v4 java.lang.String) binds: [B:81:0x01ef, B:12:0x006e, B:14:0x009a, B:17:0x00a8] A[DONT_GENERATE, DONT_INLINE]
      0x01ef: PHI (r9v4 java.util.Iterator<java.lang.String>) = 
      (r9v3 java.util.Iterator<java.lang.String>)
      (r9v2 java.util.Iterator<java.lang.String>)
      (r9v2 java.util.Iterator<java.lang.String>)
      (r9v2 java.util.Iterator<java.lang.String>)
     binds: [B:81:0x01ef, B:12:0x006e, B:14:0x009a, B:17:0x00a8] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Multi-variable type inference failed */
    public final int dump(Context ctx) throws InterruptedException {
        Iterator<String> it;
        String str;
        Iterator<String> it2;
        List list;
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        StringBuilder sb = new StringBuilder("# Netscape HTTP Cookie File\n");
        Iterator<String> it3 = SITES.iterator();
        int i = 0;
        int i2 = 0;
        while (true) {
            int i3 = 2;
            if (!it3.hasNext()) {
                File file = file(ctx);
                String string = sb.toString();
                Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
                FilesKt.writeText$default(file, string, null, 2, null);
                return i2;
            }
            final String next = it3.next();
            List<String> listRawCookies = rawCookies(next);
            int i4 = 1;
            if (!listRawCookies.isEmpty()) {
                String strRemovePrefix = StringsKt.removePrefix(next, (CharSequence) "https://");
                Iterator<String> it4 = listRawCookies.iterator();
                while (it4.hasNext()) {
                    try {
                        String next2 = it4.next();
                        String[] strArr = new String[i4];
                        strArr[i] = ";";
                        List listSplit$default = StringsKt.split$default((CharSequence) next2, strArr, false, 0, 6, (Object) null);
                        if (listSplit$default.isEmpty()) {
                            it = it3;
                            str = strRemovePrefix;
                            it2 = it4;
                        } else {
                            String string2 = StringsKt.trim((CharSequence) listSplit$default.get(i)).toString();
                            String[] strArr2 = new String[i4];
                            strArr2[i] = "=";
                            List listSplit$default2 = StringsKt.split$default((CharSequence) string2, strArr2, false, 2, 2, (Object) null);
                            if (listSplit$default2.size() != i3 || StringsKt.isBlank((CharSequence) listSplit$default2.get(i))) {
                                it = it3;
                            } else {
                                String str2 = "/";
                                int size = listSplit$default.size();
                                String str3 = strRemovePrefix;
                                long jLongValue = 2147483647L;
                                int i5 = 1;
                                boolean z = false;
                                while (i5 < size) {
                                    String string3 = StringsKt.trim((CharSequence) listSplit$default.get(i5)).toString();
                                    String lowerCase = string3.toLowerCase(Locale.ROOT);
                                    it = it3;
                                    try {
                                        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                                        int i6 = size;
                                        str = strRemovePrefix;
                                        it2 = it4;
                                        try {
                                            if (StringsKt.startsWith$default(lowerCase, "path=", false, 2, (Object) null)) {
                                                String strSubstring = string3.substring(5);
                                                Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                                                str2 = strSubstring;
                                                list = listSplit$default;
                                            } else {
                                                list = listSplit$default;
                                                if (StringsKt.startsWith$default(lowerCase, "domain=", false, 2, (Object) null)) {
                                                    String strSubstring2 = string3.substring(7);
                                                    Intrinsics.checkNotNullExpressionValue(strSubstring2, "substring(...)");
                                                    str3 = strSubstring2;
                                                } else if (Intrinsics.areEqual(lowerCase, "secure")) {
                                                    z = true;
                                                } else if (StringsKt.startsWith$default(lowerCase, "max-age=", false, 2, (Object) null)) {
                                                    String strSubstring3 = string3.substring(8);
                                                    Intrinsics.checkNotNullExpressionValue(strSubstring3, "substring(...)");
                                                    Long longOrNull = StringsKt.toLongOrNull(strSubstring3);
                                                    if (longOrNull != null && longOrNull.longValue() > 0) {
                                                        jLongValue = (System.currentTimeMillis() / ((long) 1000)) + longOrNull.longValue();
                                                    }
                                                } else if (StringsKt.startsWith$default(lowerCase, "expires=", false, 2, (Object) null)) {
                                                    CookieDates cookieDates = CookieDates.INSTANCE;
                                                    String strSubstring4 = string3.substring(8);
                                                    Intrinsics.checkNotNullExpressionValue(strSubstring4, "substring(...)");
                                                    Long lEpochSeconds = cookieDates.epochSeconds(strSubstring4);
                                                    if (lEpochSeconds != null) {
                                                        jLongValue = lEpochSeconds.longValue();
                                                    }
                                                }
                                            }
                                            i5++;
                                            it3 = it;
                                            size = i6;
                                            strRemovePrefix = str;
                                            it4 = it2;
                                            listSplit$default = list;
                                            i3 = 2;
                                        } catch (Throwable unused) {
                                        }
                                    } catch (Throwable unused2) {
                                        str = strRemovePrefix;
                                        it2 = it4;
                                    }
                                }
                                it = it3;
                                str = strRemovePrefix;
                                it2 = it4;
                                String str4 = str3;
                                String str5 = "TRUE";
                                StringBuilder sbAppend = sb.append(str4).append('\t').append(StringsKt.startsWith$default(str4, ".", false, i3, (Object) null) ? "TRUE" : "FALSE").append('\t').append(str2).append('\t');
                                if (!z) {
                                    str5 = "FALSE";
                                }
                                sbAppend.append(str5).append('\t').append(jLongValue).append('\t').append((String) listSplit$default2.get(0)).append('\t').append((String) listSplit$default2.get(1)).append('\n');
                                i2++;
                            }
                            str = strRemovePrefix;
                            it2 = it4;
                        }
                    } catch (Throwable unused3) {
                    }
                    it3 = it;
                    strRemovePrefix = str;
                    it4 = it2;
                    i = 0;
                    i3 = 2;
                    i4 = 1;
                }
            } else {
                Iterator<String> it5 = it3;
                final Ref.ObjectRef objectRef = new Ref.ObjectRef();
                onMain(new Function0<Unit>() { // from class: com.ak.grab.CookieStore.dump.2
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(0);
                    }

                    @Override // kotlin.jvm.functions.Function0
                    public /* bridge */ /* synthetic */ Unit invoke() {
                        invoke2();
                        return Unit.INSTANCE;
                    }

                    /* JADX WARN: Multi-variable type inference failed */
                    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                    public final void invoke2() {
                        T cookie;
                        Ref.ObjectRef<String> objectRef2 = objectRef;
                        try {
                            cookie = CookieManager.getInstance().getCookie(next);
                        } catch (Throwable unused4) {
                            cookie = 0;
                        }
                        objectRef2.element = cookie;
                    }
                });
                String str6 = (String) objectRef.element;
                if (str6 != null) {
                    String strRemovePrefix2 = StringsKt.removePrefix(next, (CharSequence) "https://");
                    Iterator it6 = StringsKt.split$default((CharSequence) str6, new String[]{";"}, false, 0, 6, (Object) null).iterator();
                    while (it6.hasNext()) {
                        List listSplit$default3 = StringsKt.split$default((CharSequence) StringsKt.trim((CharSequence) it6.next()).toString(), new String[]{"="}, false, 2, 2, (Object) null);
                        if (listSplit$default3.size() == 2 && !StringsKt.isBlank((CharSequence) listSplit$default3.get(0))) {
                            sb.append(".").append(strRemovePrefix2).append("\tTRUE\t/\tTRUE\t2147483647\t").append((String) listSplit$default3.get(0)).append('\t').append((String) listSplit$default3.get(1)).append('\n');
                            i2++;
                        }
                    }
                }
                it3 = it5;
                i = 0;
            }
        }
    }

    public final File dumpIfAny(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        try {
            File file = file(ctx);
            if ((!file.exists() || file.length() <= 64) && dump(ctx) <= 0) {
                return null;
            }
            return file;
        } catch (Throwable th) {
            Log.w("AKCookies", "cookie dump failed: " + th, th);
            return null;
        }
    }

    public final File file(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        File file = new File(ctx.getFilesDir(), "cookies");
        file.mkdirs();
        return new File(file, "cookies.txt");
    }

    public final boolean hasSession(Context ctx, String site) throws InterruptedException {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(site, "site");
        List<String> listRawCookies = rawCookies(site);
        if ((listRawCookies instanceof Collection) && listRawCookies.isEmpty()) {
            return false;
        }
        for (String str : listRawCookies) {
            if (!StringsKt.startsWith$default(str, "sessionid=", false, 2, (Object) null) && !StringsKt.startsWith$default(str, "SID=", false, 2, (Object) null) && !StringsKt.startsWith$default(str, "c_user=", false, 2, (Object) null)) {
                String str2 = str;
                if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "; sessionid=", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "; SID=", false, 2, (Object) null)) {
                }
            }
            return true;
        }
        return false;
    }

    public final boolean signedIn(Context ctx, String site) throws InterruptedException {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(site, "site");
        if (!canReadAll()) {
            return false;
        }
        List<String> listRawCookies = rawCookies(site);
        if ((listRawCookies instanceof Collection) && listRawCookies.isEmpty()) {
            return false;
        }
        Iterator<T> it = listRawCookies.iterator();
        while (it.hasNext()) {
            String lowerCase = ((String) it.next()).toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            String str = lowerCase;
            if (StringsKt.contains$default((CharSequence) str, (CharSequence) "sessionid", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "sid=", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "sapisid", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "auth_token", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "c_user", false, 2, (Object) null)) {
                return true;
            }
        }
        return false;
    }
}
