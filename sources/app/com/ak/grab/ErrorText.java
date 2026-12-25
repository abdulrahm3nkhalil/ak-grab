package com.ak.grab;

import java.util.Locale;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Regex;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: ErrorText.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0010\b\n\u0002\b\u0006\bÆ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u000e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0004J\u0016\u0010\u0006\u001a\u00020\u00042\u0006\u0010\u0007\u001a\u00020\u00042\u0006\u0010\b\u001a\u00020\tJ\u000e\u0010\n\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0004J\u000e\u0010\u000b\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0004J\u000e\u0010\f\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0004J\u000e\u0010\r\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0004J\u0012\u0010\u000e\u001a\u0004\u0018\u00010\u00042\u0006\u0010\u0005\u001a\u00020\u0004H\u0002¨\u0006\u000f"}, d2 = {"Lcom/ak/grab/ErrorText;", "", "()V", "appUpdate", "", "raw", "clip", "text", "max", "", "engineStart", "engineUpdate", "mp3", "of", "usableReason", "app_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class ErrorText {
    public static final ErrorText INSTANCE = new ErrorText();

    private ErrorText() {
    }

    private final String usableReason(String raw) {
        String strOf = of(raw);
        if (StringsKt.endsWith$default(strOf, ".", false, 2, (Object) null) && strOf.length() <= 90) {
            String str = strOf;
            if (!StringsKt.contains((CharSequence) str, (CharSequence) "Exception", true) && !StringsKt.startsWith$default(strOf, "The engine could not finish", false, 2, (Object) null) && !StringsKt.startsWith$default(strOf, "Download failed", false, 2, (Object) null) && !StringsKt.contains((CharSequence) str, (CharSequence) "link", true) && !StringsKt.contains((CharSequence) str, (CharSequence) "page", true)) {
                return strOf;
            }
        }
        return null;
    }

    public final String appUpdate(String raw) {
        Intrinsics.checkNotNullParameter(raw, "raw");
        String strUsableReason = usableReason(raw);
        if (strUsableReason == null) {
            strUsableReason = "Try again in a minute.";
        }
        return "The update download failed. " + strUsableReason;
    }

    public final String clip(String text, int max) {
        Intrinsics.checkNotNullParameter(text, "text");
        String string = StringsKt.trim((CharSequence) text).toString();
        if (string.length() <= max || max < 8) {
            return string;
        }
        String strTake = StringsKt.take(string, max - 1);
        int iLastIndexOf$default = StringsKt.lastIndexOf$default((CharSequence) strTake, ' ', 0, false, 6, (Object) null);
        if (iLastIndexOf$default >= max / 2) {
            strTake = StringsKt.take(strTake, iLastIndexOf$default);
        }
        return StringsKt.trimEnd((CharSequence) strTake).toString() + "…";
    }

    public final String engineStart(String raw) {
        Intrinsics.checkNotNullParameter(raw, "raw");
        String strUsableReason = usableReason(raw);
        if (strUsableReason == null) {
            strUsableReason = "Update the engine from OPTIONS and try again.";
        }
        return "The engine did not start. " + strUsableReason;
    }

    public final String engineUpdate(String raw) {
        Intrinsics.checkNotNullParameter(raw, "raw");
        String strUsableReason = usableReason(raw);
        if (strUsableReason == null) {
            strUsableReason = "Try again in a minute.";
        }
        return "The engine update failed. " + strUsableReason;
    }

    public final String mp3(String raw) {
        Intrinsics.checkNotNullParameter(raw, "raw");
        String strUsableReason = usableReason(raw);
        return strUsableReason != null ? "Could not convert that file. " + strUsableReason + " Your file still plays: use Share or Open." : "Could not convert that file. Your file still plays: use Share or Open.";
    }

    public final String of(String raw) {
        Intrinsics.checkNotNullParameter(raw, "raw");
        String str = raw;
        String lowerCase = new Regex("(?i)\\[[a-z0-9_]+\\]\\s*(?:[A-Za-z0-9_-]+:\\s*)?").replace(new Regex("(?i)^\\s*ERROR:\\s*").replace(str, ""), "").toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String str2 = lowerCase;
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "sign in to confirm", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "not a bot", false, 2, (Object) null)) {
            return "YouTube wants a sign-in before it serves this one. Sign in from OPTIONS and try again.";
        }
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "requested format is not available", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "requested format not available", false, 2, (Object) null)) {
            return "That quality is not offered for this link any more. Pick another quality and try again.";
        }
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "members-only", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "members only", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "join this channel", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "channel members", false, 2, (Object) null)) {
            return "This video is for channel members. Sign in from OPTIONS and try again.";
        }
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "will begin in", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "premiere", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "live event", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "this live event", false, 2, (Object) null)) {
            return "This video has not started yet. Try again once it is live.";
        }
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "only available to music premium", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "music premium", false, 2, (Object) null)) {
            return "This track is for YouTube Music Premium members.";
        }
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "requires payment", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "pay to watch", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "rental", false, 2, (Object) null)) {
            return "This one is paid content. The app cannot fetch it.";
        }
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "confirm your age", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "age-restricted", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "age restricted", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "inappropriate for some users", false, 2, (Object) null)) {
            return "This video is age-restricted. Sign in from OPTIONS and try again.";
        }
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "po token", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "missing_pot", false, 2, (Object) null)) {
            return "YouTube needed a fresh token. Tap DOWNLOAD again.";
        }
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "unsupported url", false, 2, (Object) null)) {
            return "This link is not supported.";
        }
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "private video", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "login required", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "sign in", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "requires authentication", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "cookies", false, 2, (Object) null)) {
            return "This content needs a sign-in. Sign in from OPTIONS and try again.";
        }
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "not available in your country", false, 2, (Object) null) || (StringsKt.contains$default((CharSequence) str2, (CharSequence) "geo", false, 2, (Object) null) && StringsKt.contains$default((CharSequence) str2, (CharSequence) "blocked", false, 2, (Object) null))) {
            return "This video is not available in this region.";
        }
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "video unavailable", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "this video is not available", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "has been removed", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "no longer available", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "http error 410", false, 2, (Object) null)) {
            return "This video is gone or unavailable.";
        }
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "http error 429", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "too many requests", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "rate limit", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "rate-limit", false, 2, (Object) null)) {
            return "The site is rate-limiting. Wait a minute and try again.";
        }
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "http error 5", false, 2, (Object) null)) {
            return "The site is having trouble right now. Try again in a minute.";
        }
        if (!StringsKt.contains$default((CharSequence) str2, (CharSequence) "no address associated", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "name or service not known", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "name resolution", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "getaddrinfo", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "urlopen error", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "network is unreachable", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "connection refused", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "connection reset", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "unable to resolve host", false, 2, (Object) null)) {
            if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "unparseable date", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "parse error", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "unable to extract", false, 2, (Object) null)) {
                return "The page could not be read. Update the engine and try again.";
            }
            if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "http error 404", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "not found", false, 2, (Object) null)) {
                return "This page is gone.";
            }
            if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "unable to download", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "http error 403", false, 2, (Object) null)) {
                return "The server refused the download. Update the engine and try again.";
            }
            if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "no space", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "enospc", false, 2, (Object) null)) {
                return "The phone is out of space. Free some up and try again.";
            }
            if (!StringsKt.contains$default((CharSequence) str2, (CharSequence) "unable to resolve host", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "network", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "timed out", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "connection", false, 2, (Object) null)) {
                if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "ssl", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "certificate", false, 2, (Object) null)) {
                    return "A secure connection failed. Try again.";
                }
                if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "ffmpeg", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "merge", false, 2, (Object) null)) {
                    return "The video and audio could not be joined. Try again, or pick a quality that comes as one file.";
                }
                if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "conversion failed", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "postprocessing", false, 2, (Object) null)) {
                    return "The file could not be converted on the phone. Try again, or save it as it comes.";
                }
                if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "file not found", false, 2, (Object) null)) {
                    return "The download finished but the file was not found.";
                }
                if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "permission denied", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "eacces", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "read-only file system", false, 2, (Object) null)) {
                    return "The app could not save into Downloads. Check the storage permission and try again.";
                }
                if (StringsKt.isBlank(str)) {
                    return "Download failed for an unknown reason.";
                }
                if (StringsKt.contains$default((CharSequence) str, (CharSequence) "Exception", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "Error:", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "Traceback", false, 2, (Object) null)) {
                    return "The engine could not finish this link. Try again.";
                }
                return StringsKt.take(StringsKt.trim((CharSequence) new Regex("(?i)^\\[[a-z0-9_]+\\]\\s*(?:[A-Za-z0-9_-]+:\\s*)?").replace(new Regex("(?i)^\\s*ERROR:\\s*").replace(str, ""), "")).toString(), 200);
            }
        }
        return "Network problem. Check the connection and try again.";
    }
}
