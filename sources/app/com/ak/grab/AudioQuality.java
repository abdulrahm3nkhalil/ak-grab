package com.ak.grab;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: AudioQuality.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\bÆ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u000e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006J\u0016\u0010\u0007\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\b\u001a\u00020\u0006¨\u0006\t"}, d2 = {"Lcom/ak/grab/AudioQuality;", "", "()V", "kbps", "", "bitrate", "", "option", "format", "app_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class AudioQuality {
    public static final AudioQuality INSTANCE = new AudioQuality();

    private AudioQuality() {
    }

    public final int kbps(String bitrate) {
        Intrinsics.checkNotNullParameter(bitrate, "bitrate");
        Integer intOrNull = StringsKt.toIntOrNull(StringsKt.trim((CharSequence) bitrate).toString());
        if (intOrNull == null) {
            return 192;
        }
        int iIntValue = intOrNull.intValue();
        if (iIntValue <= 0) {
            return 320;
        }
        return RangesKt.coerceIn(iIntValue, 96, 320);
    }

    public final String option(String bitrate, String format) {
        Intrinsics.checkNotNullParameter(bitrate, "bitrate");
        Intrinsics.checkNotNullParameter(format, "format");
        if (Intrinsics.areEqual(format, "m4a")) {
            return "0";
        }
        Integer intOrNull = StringsKt.toIntOrNull(StringsKt.trim((CharSequence) bitrate).toString());
        if (intOrNull == null) {
            return "192K";
        }
        int iIntValue = intOrNull.intValue();
        if (iIntValue <= 0) {
            return "0";
        }
        return RangesKt.coerceIn(iIntValue, 96, 320) + "K";
    }
}
