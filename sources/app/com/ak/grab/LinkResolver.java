package com.ak.grab;

import androidx.webkit.ProxyConfig;
import java.net.URL;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Regex;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: LinkResolver.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\bÆ\u0002\u0018\u00002\u00020\u0001:\u0001\u0013B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J \u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00062\b\b\u0002\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bJ\u000e\u0010\f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u0006J\u000e\u0010\u000f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u0006J$\u0010\u0010\u001a\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0006\u0012\u0004\u0018\u00010\u00060\u00112\u0006\u0010\u0012\u001a\u00020\u00062\u0006\u0010\n\u001a\u00020\u000bR\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0014"}, d2 = {"Lcom/ak/grab/LinkResolver;", "", "()V", "SHORT", "Lkotlin/text/Regex;", "follow", "", "start", "maxHops", "", "hop", "Lcom/ak/grab/LinkResolver$Hop;", "isBareHome", "", "u", "isShortLink", "resolve", "Lkotlin/Pair;", "raw", "Hop", "app_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class LinkResolver {
    public static final LinkResolver INSTANCE = new LinkResolver();
    private static final Regex SHORT = new Regex("(?i)^https?://(pin\\.it|www\\.pin\\.it|bit\\.ly|t\\.co|tinyurl\\.com|goo\\.gl)/");

    /* JADX INFO: compiled from: LinkResolver.kt */
    @Metadata(d1 = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\b\n\u0002\u0010\u000e\n\u0002\b\u0002\bæ\u0080\u0001\u0018\u00002\u00020\u0001J\u001e\u0010\u0002\u001a\u0010\u0012\u0004\u0012\u00020\u0004\u0012\u0006\u0012\u0004\u0018\u00010\u00050\u00032\u0006\u0010\u0006\u001a\u00020\u0005H&¨\u0006\u0007"}, d2 = {"Lcom/ak/grab/LinkResolver$Hop;", "", "open", "Lkotlin/Pair;", "", "", "url", "app_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
    public interface Hop {
        Pair<Integer, String> open(String url);
    }

    private LinkResolver() {
    }

    public static /* synthetic */ String follow$default(LinkResolver linkResolver, String str, int i, Hop hop, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            i = 6;
        }
        return linkResolver.follow(str, i, hop);
    }

    public final String follow(String start, int maxHops, Hop hop) {
        String str;
        Intrinsics.checkNotNullParameter(start, "start");
        Intrinsics.checkNotNullParameter(hop, "hop");
        String string = StringsKt.trim((CharSequence) start).toString();
        for (int i = 0; i < maxHops; i++) {
            try {
                Pair<Integer, String> pairOpen = hop.open(string);
                int iIntValue = pairOpen.getFirst().intValue();
                String second = pairOpen.getSecond();
                if (300 > iIntValue || iIntValue >= 400 || (str = second) == null || StringsKt.isBlank(str)) {
                    return string;
                }
                if (StringsKt.startsWith$default(second, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                    string = second;
                } else {
                    string = new URL(new URL(string), second).toString();
                    Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
                }
            } catch (Throwable unused) {
            }
        }
        return string;
    }

    public final boolean isBareHome(String u) {
        Intrinsics.checkNotNullParameter(u, "u");
        return new Regex("^https?://[^/]+/?$").matches(StringsKt.trim((CharSequence) u).toString());
    }

    public final boolean isShortLink(String u) {
        Intrinsics.checkNotNullParameter(u, "u");
        return SHORT.containsMatchIn(StringsKt.trim((CharSequence) u).toString());
    }

    public final Pair<String, String> resolve(String raw, Hop hop) {
        Intrinsics.checkNotNullParameter(raw, "raw");
        Intrinsics.checkNotNullParameter(hop, "hop");
        String string = StringsKt.trim((CharSequence) raw).toString();
        String str = null;
        if (!isShortLink(string)) {
            return isBareHome(string) ? TuplesKt.to(string, "This link only opens the site's home page, not a post. Share the post itself.") : TuplesKt.to(string, null);
        }
        String strFollow = follow(string, 6, hop);
        if (isBareHome(strFollow)) {
            str = "That short link no longer points at a post. Share the post itself.";
        } else if (isShortLink(strFollow)) {
            str = "That short link could not be opened. Share the post itself.";
        }
        return TuplesKt.to(strFollow, str);
    }
}
