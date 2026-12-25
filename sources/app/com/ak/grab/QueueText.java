package com.ak.grab;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: QueueText.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\bÆ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u000e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0004J\u001e\u0010\u0006\u001a\u00020\u00042\u0006\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\b2\u0006\u0010\n\u001a\u00020\u000b¨\u0006\f"}, d2 = {"Lcom/ak/grab/QueueText;", "", "()V", "row", "", "state", "summary", "done", "", "failed", "canceled", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class QueueText {
    public static final QueueText INSTANCE = new QueueText();

    private QueueText() {
    }

    public final String row(String state) {
        Intrinsics.checkNotNullParameter(state, "state");
        return Intrinsics.areEqual(state, "canceled") ? "stopped" : state;
    }

    public final String summary(int done, int failed, boolean canceled) {
        if (canceled) {
            return done > 0 ? "Stopped - " + done + " saved" : "Stopped";
        }
        return done + " done, " + failed + " failed";
    }
}
