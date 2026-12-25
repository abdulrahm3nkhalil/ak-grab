package com.ak.grab;

import java.text.ParsePosition;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: CookieDates.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\bÆ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u0017\u0010\u0006\u001a\u0004\u0018\u00010\u00072\b\u0010\b\u001a\u0004\u0018\u00010\u0005¢\u0006\u0002\u0010\tJ\u0012\u0010\n\u001a\u0004\u0018\u00010\u000b2\b\u0010\b\u001a\u0004\u0018\u00010\u0005R\u0014\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\f"}, d2 = {"Lcom/ak/grab/CookieDates;", "", "()V", "PATTERNS", "", "", "epochSeconds", "", "raw", "(Ljava/lang/String;)Ljava/lang/Long;", "parse", "Ljava/util/Date;", "app_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class CookieDates {
    public static final CookieDates INSTANCE = new CookieDates();
    private static final List<String> PATTERNS = CollectionsKt.listOf((Object[]) new String[]{"EEE, dd MMM yyyy HH:mm:ss zzz", "EEE, dd-MMM-yyyy HH:mm:ss zzz", "EEE, dd MMM yyyy HH:mm:ss z", "EEE dd MMM yyyy HH:mm:ss zzz", "EEEE, dd-MMM-yy HH:mm:ss zzz", "EEE MMM d HH:mm:ss yyyy", "EEE, dd MMM yyyy HH:mm:ss Z", "yyyy-MM-dd'T'HH:mm:ss'Z'"});

    private CookieDates() {
    }

    public final Long epochSeconds(String raw) {
        Date date = parse(raw);
        if (date != null) {
            return Long.valueOf(date.getTime() / 1000);
        }
        return null;
    }

    public final Date parse(String raw) {
        String string = raw != null ? StringsKt.trim((CharSequence) raw).toString() : null;
        if (string == null) {
            string = "";
        }
        if (string.length() == 0) {
            return null;
        }
        Iterator<String> it = PATTERNS.iterator();
        while (it.hasNext()) {
            try {
                SimpleDateFormat simpleDateFormat = new SimpleDateFormat(it.next(), Locale.US);
                simpleDateFormat.setLenient(true);
                ParsePosition parsePosition = new ParsePosition(0);
                Date date = simpleDateFormat.parse(string, parsePosition);
                if (date != null && parsePosition.getIndex() == string.length()) {
                    return date;
                }
            } catch (Throwable unused) {
            }
        }
        return null;
    }
}
