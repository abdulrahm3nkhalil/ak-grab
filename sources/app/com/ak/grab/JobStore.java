package com.ak.grab;

import android.content.Context;
import android.content.SharedPreferences;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.collections.CollectionsKt;
import kotlin.collections.IntIterator;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.IntRange;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: compiled from: JobStore.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\bÆ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u000e\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\tJ\u0014\u0010\n\u001a\b\u0012\u0004\u0012\u00020\f0\u000b2\u0006\u0010\b\u001a\u00020\tJ\u0018\u0010\r\u001a\n \u000f*\u0004\u0018\u00010\u000e0\u000e2\u0006\u0010\b\u001a\u00020\tH\u0002J\u0016\u0010\u0010\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\u0011\u001a\u00020\u0004J\u0016\u0010\u0012\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\u0013\u001a\u00020\fR\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000¨\u0006\u0014"}, d2 = {"Lcom/ak/grab/JobStore;", "", "()V", "KEY", "", "PREFS", "clear", "", "ctx", "Landroid/content/Context;", "loadAll", "", "Lorg/json/JSONObject;", "prefs", "Landroid/content/SharedPreferences;", "kotlin.jvm.PlatformType", "remove", "jobId", "save", "spec", "app_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class JobStore {
    public static final JobStore INSTANCE = new JobStore();
    private static final String KEY = "pending";
    private static final String PREFS = "akgrab.job";

    private JobStore() {
    }

    private final SharedPreferences prefs(Context ctx) {
        return ctx.getApplicationContext().getSharedPreferences(PREFS, 0);
    }

    public final void clear(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        prefs(ctx).edit().remove(KEY).apply();
    }

    /* JADX WARN: Code duplicated, block: B:20:0x0071  */
    public final List<JSONObject> loadAll(Context ctx) {
        Object objM49constructorimpl;
        List listEmptyList;
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        String string = prefs(ctx).getString(KEY, null);
        if (string == null) {
            return CollectionsKt.emptyList();
        }
        try {
            try {
                JSONArray jSONArray = new JSONArray(string);
                IntRange intRangeUntil = RangesKt.until(0, jSONArray.length());
                ArrayList arrayList = new ArrayList();
                Iterator<Integer> it = intRangeUntil.iterator();
                while (it.hasNext()) {
                    JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(((IntIterator) it).nextInt());
                    if (jSONObjectOptJSONObject != null) {
                        arrayList.add(jSONObjectOptJSONObject);
                    }
                }
                return arrayList;
            } catch (Throwable th) {
                Result.Companion companion = Result.INSTANCE;
                objM49constructorimpl = Result.m49constructorimpl(ResultKt.createFailure(th));
                listEmptyList = CollectionsKt.emptyList();
                if (Result.m55isFailureimpl(objM49constructorimpl)) {
                    objM49constructorimpl = listEmptyList;
                }
                return (List) objM49constructorimpl;
            }
        } catch (Throwable unused) {
            Result.Companion companion2 = Result.INSTANCE;
            objM49constructorimpl = Result.m49constructorimpl(CollectionsKt.listOf(new JSONObject(string)));
            listEmptyList = CollectionsKt.emptyList();
            if (Result.m55isFailureimpl(objM49constructorimpl)) {
                objM49constructorimpl = listEmptyList;
            }
            return (List) objM49constructorimpl;
        }
    }

    public final synchronized void remove(Context ctx, String jobId) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(jobId, "jobId");
        if (StringsKt.isBlank(jobId)) {
            return;
        }
        List<JSONObject> listLoadAll = loadAll(ctx);
        ArrayList arrayList = new ArrayList();
        for (Object obj : listLoadAll) {
            if (!Intrinsics.areEqual(((JSONObject) obj).optString("jobId"), jobId)) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = arrayList;
        if (arrayList2.isEmpty()) {
            prefs(ctx).edit().remove(KEY).apply();
            return;
        }
        JSONArray jSONArray = new JSONArray();
        Iterator it = arrayList2.iterator();
        while (it.hasNext()) {
            jSONArray.put((JSONObject) it.next());
        }
        prefs(ctx).edit().putString(KEY, jSONArray.toString()).apply();
    }

    public final synchronized void save(Context ctx, JSONObject spec) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(spec, "spec");
        List<JSONObject> listLoadAll = loadAll(ctx);
        ArrayList arrayList = new ArrayList();
        for (Object obj : listLoadAll) {
            if (!Intrinsics.areEqual(((JSONObject) obj).optString("jobId"), spec.optString("jobId"))) {
                arrayList.add(obj);
            }
        }
        JSONArray jSONArray = new JSONArray();
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            jSONArray.put((JSONObject) it.next());
        }
        jSONArray.put(spec);
        prefs(ctx).edit().putString(KEY, jSONArray.toString()).apply();
    }
}
