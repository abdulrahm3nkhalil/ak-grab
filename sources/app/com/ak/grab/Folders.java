package com.ak.grab;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: Folders.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0006\bÆ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u000e\u0010\b\u001a\u00020\u00042\u0006\u0010\t\u001a\u00020\u0004R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000¨\u0006\n"}, d2 = {"Lcom/ak/grab/Folders;", "", "()V", "APP", "", "DOWNLOADS", "MOVIES", "MUSIC", "relativeFor", "mime", "app_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class Folders {
    public static final String APP = "AK Grab";
    public static final String DOWNLOADS = "Download";
    public static final Folders INSTANCE = new Folders();
    public static final String MOVIES = "Movies";
    public static final String MUSIC = "Music";

    private Folders() {
    }

    public final String relativeFor(String mime) {
        Intrinsics.checkNotNullParameter(mime, "mime");
        if (StringsKt.startsWith$default(mime, "video/", false, 2, (Object) null)) {
            return "Movies/AK Grab";
        }
        return StringsKt.startsWith$default(mime, "audio/", false, 2, (Object) null) ? "Music/AK Grab" : "Download/AK Grab";
    }
}
