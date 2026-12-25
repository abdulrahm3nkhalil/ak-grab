package com.ak.grab;

import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.media.MediaScannerConnection;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.provider.MediaStore;
import android.util.Log;
import androidx.core.app.NotificationCompat;
import androidx.vectordrawable.graphics.drawable.PathInterpolatorCompat;
import androidx.webkit.ProxyConfig;
import com.yausername.ffmpeg.FFmpeg;
import com.yausername.youtubedl_android.YoutubeDL;
import com.yausername.youtubedl_android.YoutubeDLRequest;
import java.io.BufferedInputStream;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.io.PrintWriter;
import java.io.Reader;
import java.io.StringWriter;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLConnection;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Semaphore;
import java.util.concurrent.ThreadFactory;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.IntIterator;
import kotlin.comparisons.ComparisonsKt;
import kotlin.io.ByteStreamsKt;
import kotlin.io.CloseableKt;
import kotlin.io.FilesKt;
import kotlin.io.TextStreamsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.jvm.internal.StringCompanionObject;
import kotlin.random.Random;
import kotlin.ranges.IntRange;
import kotlin.ranges.RangesKt;
import kotlin.sequences.SequencesKt;
import kotlin.text.CharsKt;
import kotlin.text.Charsets;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import kotlinx.coroutines.DebugKt;
import org.apache.commons.compress.archivers.ArchiveStreamFactory;
import org.apache.commons.compress.utils.CharsetNames;
import org.apache.commons.io.FilenameUtils;
import org.apache.commons.io.IOUtils;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: Engine.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000æ\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010#\n\u0002\u0010\"\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0010 \n\u0002\b\u0002\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0010$\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0010\u0006\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u000e\n\u0002\u0018\u0002\n\u0002\b\u0015\n\u0002\u0018\u0002\n\u0002\b\u0011\n\u0002\u0010\u0003\n\u0002\b\u0007\bÆ\u0002\u0018\u00002\u00020\u0001:\bÈ\u0001É\u0001Ê\u0001Ë\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u000e\u0010G\u001a\u00020!2\u0006\u0010H\u001a\u00020IJ\u000e\u0010J\u001a\u00020!2\u0006\u0010H\u001a\u00020IJ\u0010\u0010K\u001a\u00020L2\u0006\u0010M\u001a\u00020 H\u0002J\u008c\u0001\u0010N\u001a\u00020O2\u0006\u0010P\u001a\u00020I2\u0006\u0010Q\u001a\u00020\u00042\u0006\u0010R\u001a\u00020\u00042\u0006\u0010S\u001a\u00020\u00042\u0006\u0010T\u001a\u00020\u00042\u0006\u0010U\u001a\u00020\u00042\u0006\u0010V\u001a\u00020\f2\b\u0010W\u001a\u0004\u0018\u00010\u00042\u0006\u0010X\u001a\u00020\f2\b\u0010Y\u001a\u0004\u0018\u00010\u00042\b\u0010Z\u001a\u0004\u0018\u00010\u00042\b\u0010[\u001a\u0004\u0018\u00010\u00042\u0006\u0010\\\u001a\u00020]2\u0006\u0010^\u001a\u00020\f2\n\b\u0002\u0010_\u001a\u0004\u0018\u00010\u0004H\u0002J\u0006\u0010`\u001a\u00020!J\u000e\u0010a\u001a\u00020!2\u0006\u0010b\u001a\u00020\u0004J\u0006\u0010c\u001a\u00020!J\u0010\u0010d\u001a\u00020!2\u0006\u0010e\u001a\u00020]H\u0002J(\u0010f\u001a\b\u0012\u0004\u0012\u00020]0g2\u0006\u0010\\\u001a\u00020]2\b\u0010h\u001a\u0004\u0018\u00010\u00042\u0006\u0010i\u001a\u00020jH\u0002J\u0010\u0010k\u001a\u00020l2\u0006\u0010m\u001a\u00020\u0004H\u0002J\u0016\u0010n\u001a\u00020\f2\u0006\u0010H\u001a\u00020I2\u0006\u0010o\u001a\u00020\u0004Jn\u0010p\u001a\u00020\u00042\u0006\u0010H\u001a\u00020I2\u0006\u0010q\u001a\u00020\u00042\u0006\u0010R\u001a\u00020\u00042\u0006\u0010S\u001a\u00020\u00042\b\b\u0002\u0010T\u001a\u00020\u00042\b\b\u0002\u0010U\u001a\u00020\u00042\b\b\u0002\u0010V\u001a\u00020\f2\n\b\u0002\u0010_\u001a\u0004\u0018\u00010\u00042\b\b\u0002\u0010^\u001a\u00020\f2\u0012\u0010r\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!0\u001fJn\u0010s\u001a\u00020!2\u0006\u0010H\u001a\u00020I2\u0006\u0010b\u001a\u00020\u00042\u0006\u0010q\u001a\u00020\u00042\u0006\u0010R\u001a\u00020\u00042\u0006\u0010S\u001a\u00020\u00042\u0006\u0010T\u001a\u00020\u00042\u0006\u0010U\u001a\u00020\u00042\u0006\u0010V\u001a\u00020\f2\b\u0010_\u001a\u0004\u0018\u00010\u00042\u0006\u0010^\u001a\u00020\f2\u0012\u0010r\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!0\u001fH\u0002Jv\u0010t\u001a\u00020!2\u0006\u0010H\u001a\u00020I2\f\u0010u\u001a\b\u0012\u0004\u0012\u00020\u00040g2\u0006\u0010R\u001a\u00020\u00042\u0006\u0010S\u001a\u00020\u00042\u0006\u0010T\u001a\u00020\u00042\u0006\u0010U\u001a\u00020\u00042\u0006\u0010V\u001a\u00020\f2\u0006\u0010^\u001a\u00020\f2\u0012\u0010r\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!0\u001f2\u0014\b\u0002\u0010v\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u001d0wJ.\u0010x\u001a\u0004\u0018\u00010]2\u0006\u0010y\u001a\u00020]2\u0006\u0010z\u001a\u00020\u00042\u0012\u0010{\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!0\u001fH\u0002J=\u0010|\u001a\u00020}2\u0006\u0010P\u001a\u00020I2\u0006\u0010~\u001a\u00020]2\u0006\u0010\u007f\u001a\u00020\u00062\u0007\u0010\u0080\u0001\u001a\u00020\u00062\u0012\u0010{\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!0\u001fH\u0002J\u0013\u0010\u0081\u0001\u001a\u0004\u0018\u00010]2\u0006\u0010P\u001a\u00020IH\u0002JA\u0010\u0082\u0001\u001a\u00020 2\u0007\u0010\u0083\u0001\u001a\u00020\u00042\t\b\u0002\u0010\u0084\u0001\u001a\u00020\u00042\n\b\u0002\u0010\u0085\u0001\u001a\u00030\u0086\u00012\t\b\u0002\u0010\u0087\u0001\u001a\u00020j2\u000b\b\u0002\u0010\u0088\u0001\u001a\u0004\u0018\u00010 H\u0002J3\u0010\u0089\u0001\u001a\u00020!2\u0006\u0010H\u001a\u00020I2\u0006\u0010o\u001a\u00020\u00042\u0006\u0010U\u001a\u00020\u00042\u0012\u0010r\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!0\u001fJ\u001d\u0010\u008a\u0001\u001a\u0004\u0018\u00010]2\u0006\u0010P\u001a\u00020I2\b\u0010\u008b\u0001\u001a\u00030\u008c\u0001H\u0002J+\u0010\u008d\u0001\u001a\u00030\u008e\u00012\u0007\u0010\u008f\u0001\u001a\u00020\u00152\r\u0010\u0090\u0001\u001a\b\u0012\u0004\u0012\u00020\u00040g2\u0007\u0010\u0091\u0001\u001a\u00020]H\u0002J\u0013\u0010\u0092\u0001\u001a\u0004\u0018\u00010\u00152\u0006\u0010P\u001a\u00020IH\u0002J\t\u0010\u0093\u0001\u001a\u0004\u0018\u00010\u0004J\u0012\u0010\u0094\u0001\u001a\u00020!2\u0007\u0010\u0095\u0001\u001a\u00020]H\u0002J\u0011\u0010\u0096\u0001\u001a\u00020\u00042\u0006\u0010m\u001a\u00020\u0004H\u0002J\u0012\u0010\u0097\u0001\u001a\u00020\u00042\u0007\u0010\u0098\u0001\u001a\u00020\u0004H\u0002J\u0012\u0010\u0099\u0001\u001a\u00020\u00042\u0007\u0010\u009a\u0001\u001a\u00020\u0004H\u0002J\u0011\u0010\u009b\u0001\u001a\u00020\f2\u0006\u0010~\u001a\u00020]H\u0002J \u0010\u009c\u0001\u001a\u0011\u0012\u0004\u0012\u00020\u0006\u0012\u0006\u0012\u0004\u0018\u00010\u00040\u009d\u00012\u0006\u0010Q\u001a\u00020\u0004H\u0002J\u0013\u0010\u009e\u0001\u001a\u0004\u0018\u00010\u00042\u0006\u0010z\u001a\u00020\u0004H\u0002J\u001c\u0010\u009e\u0001\u001a\u0004\u0018\u00010\u00042\u0006\u0010Q\u001a\u00020\u00042\u0007\u0010\u009f\u0001\u001a\u00020\u0004H\u0002J\u000f\u0010 \u0001\u001a\u00020\f2\u0006\u0010H\u001a\u00020IJ\u0011\u0010¡\u0001\u001a\u00020\f2\u0006\u0010b\u001a\u00020\u0004H\u0002J\u0012\u0010¢\u0001\u001a\u00020\f2\u0007\u0010\u009a\u0001\u001a\u00020\u0004H\u0002J\u0007\u0010£\u0001\u001a\u00020LJ\u000f\u0010¤\u0001\u001a\u00020L2\u0006\u0010H\u001a\u00020IJ#\u0010¥\u0001\u001a\u00020!2\u0006\u0010H\u001a\u00020I2\u0012\u0010r\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!0\u001fJ\u001b\u0010¦\u0001\u001a\u0004\u0018\u00010]2\u0006\u0010H\u001a\u00020I2\u0006\u0010o\u001a\u00020\u0004H\u0002J\u001c\u0010§\u0001\u001a\u00030\u0086\u00012\u0007\u0010¨\u0001\u001a\u00020\u00152\u0007\u0010©\u0001\u001a\u00020]H\u0002J\u0012\u0010ª\u0001\u001a\u00020\u00042\u0007\u0010«\u0001\u001a\u00020\u0004H\u0002J\u000f\u0010¬\u0001\u001a\u00020\f2\u0006\u0010H\u001a\u00020IJ\u000f\u0010\u00ad\u0001\u001a\u00020\u00042\u0006\u0010H\u001a\u00020IJ\u0014\u0010®\u0001\u001a\u0004\u0018\u00010\u00042\u0007\u0010¯\u0001\u001a\u00020\u0004H\u0002J6\u0010°\u0001\u001a\u00020!2\u0006\u0010H\u001a\u00020I2\u0006\u0010q\u001a\u00020\u00042\t\b\u0002\u0010±\u0001\u001a\u00020\f2\u0012\u0010r\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!0\u001fJ\u0018\u0010²\u0001\u001a\u00030³\u00012\u0006\u0010H\u001a\u00020I2\u0006\u0010~\u001a\u00020]J!\u0010´\u0001\u001a\t\u0012\u0005\u0012\u00030³\u00010g2\u0006\u0010H\u001a\u00020I2\u0007\u0010µ\u0001\u001a\u00020lH\u0002J\u0014\u0010¶\u0001\u001a\u0005\u0018\u00010\u008c\u00012\u0006\u0010Q\u001a\u00020\u0004H\u0002J\u001d\u0010·\u0001\u001a\u0004\u0018\u00010]2\u0006\u0010\\\u001a\u00020]2\b\u0010h\u001a\u0004\u0018\u00010\u0004H\u0002J!\u0010¸\u0001\u001a\u0011\u0012\u0004\u0012\u00020\u0004\u0012\u0006\u0012\u0004\u0018\u00010\u00040\u009d\u00012\u0007\u0010\u0098\u0001\u001a\u00020\u0004H\u0002J\u000f\u0010¹\u0001\u001a\u00020!2\u0006\u0010H\u001a\u00020IJ\u0012\u0010º\u0001\u001a\u00020\u00042\u0007\u0010«\u0001\u001a\u00020\u0004H\u0002J'\u0010»\u0001\u001a\u00020!2\u0006\u0010Q\u001a\u00020\u00042\u0006\u0010S\u001a\u00020\u00042\u0006\u0010_\u001a\u00020\u00042\u0006\u0010R\u001a\u00020\u0004J\u0012\u0010¼\u0001\u001a\u00020j2\u0007\u0010¯\u0001\u001a\u00020\u0004H\u0002J3\u0010½\u0001\u001a\u00020!2\u0006\u0010H\u001a\u00020I2\u0006\u0010q\u001a\u00020\u00042\u0006\u0010_\u001a\u00020\u00042\u0012\u0010r\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!0\u001fJ\u0011\u0010¾\u0001\u001a\u00020L2\u0006\u0010M\u001a\u00020 H\u0002J\u0007\u0010¿\u0001\u001a\u00020 J;\u0010À\u0001\u001a\b\u0012\u0004\u0012\u00020]0g2\u0006\u0010Q\u001a\u00020\u00042\u0006\u0010R\u001a\u00020\u00042\u0006\u0010\\\u001a\u00020]2\u0012\u0010{\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!0\u001fH\u0002J\u0013\u0010Á\u0001\u001a\u00030\u0086\u00012\u0007\u0010¯\u0001\u001a\u00020\u0004H\u0002J\u0011\u0010Â\u0001\u001a\u00020\u00042\u0006\u0010Q\u001a\u00020\u0004H\u0002J\u0013\u0010Ã\u0001\u001a\u00020\u00042\b\u0010Ä\u0001\u001a\u00030Å\u0001H\u0002J#\u0010Æ\u0001\u001a\u00020!2\u0006\u0010H\u001a\u00020I2\u0012\u0010r\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!0\u001fJ\u0013\u0010Ç\u0001\u001a\u0004\u0018\u00010\u00042\u0006\u0010Q\u001a\u00020\u0004H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u0011\u0010\u000b\u001a\u00020\f8F¢\u0006\u0006\u001a\u0004\b\r\u0010\u000eR\u000e\u0010\u000f\u001a\u00020\fX\u0082\u000e¢\u0006\u0002\n\u0000R\"\u0010\u0011\u001a\u0004\u0018\u00010\u00042\b\u0010\u0010\u001a\u0004\u0018\u00010\u0004@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u0010\u0010\u0014\u001a\u0004\u0018\u00010\u0015X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\fX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0017\u001a\u0004\u0018\u00010\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\fX\u0082\u000e¢\u0006\u0002\n\u0000R\u001a\u0010\u0019\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u001b0\u001aX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u001c\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u001d0\u001aX\u0082\u0004¢\u0006\u0002\n\u0000R(\u0010\u001e\u001a\u0010\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!\u0018\u00010\u001fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\"\u0010#\"\u0004\b$\u0010%R(\u0010&\u001a\u0010\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020!\u0018\u00010\u001fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b'\u0010#\"\u0004\b(\u0010%R.\u0010)\u001a\u0016\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020!\u0018\u00010*X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b+\u0010,\"\u0004\b-\u0010.R\u0016\u0010/\u001a\n 1*\u0004\u0018\u00010000X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u00102\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020 0\u001aX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u00103\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u001aX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u00104\u001a\u00020\fX\u0082\u000e¢\u0006\u0002\n\u0000R\u001e\u00105\u001a\u00020\f2\u0006\u0010\u0010\u001a\u00020\f@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b6\u0010\u000eR(\u00107\u001a\u0010\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!\u0018\u00010\u001fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b8\u0010#\"\u0004\b9\u0010%R\u000e\u0010:\u001a\u00020;X\u0082\u0004¢\u0006\u0002\n\u0000R2\u0010<\u001a&\u0012\f\u0012\n 1*\u0004\u0018\u00010\u00040\u0004 1*\u0012\u0012\f\u0012\n 1*\u0004\u0018\u00010\u00040\u0004\u0018\u00010>0=X\u0082\u0004¢\u0006\u0002\n\u0000R(\u0010?\u001a\u0010\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!\u0018\u00010\u001fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b@\u0010#\"\u0004\bA\u0010%R\u001e\u0010B\u001a\u00020\f2\u0006\u0010\u0010\u001a\u00020\f@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\bC\u0010\u000eR\u001e\u0010D\u001a\u00020\u00042\u0006\u0010\u0010\u001a\u00020\u0004@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\bE\u0010\u0013R\u0016\u0010F\u001a\n 1*\u0004\u0018\u00010000X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006Ì\u0001"}, d2 = {"Lcom/ak/grab/Engine;", "", "()V", "FOLDER", "", "MAX_PARALLEL", "", "SITE_NAME", "Lkotlin/text/Regex;", "SPEED", "TAG", "busy", "", "getBusy", "()Z", "canceled", "<set-?>", "error", "getError", "()Ljava/lang/String;", "ffCache", "Lcom/ak/grab/Engine$Ffmpeg;", "ffProbeDone", "ffProbeError", "inQueue", "jobs", "Ljava/util/concurrent/ConcurrentHashMap;", "Lcom/ak/grab/Job;", "livePicks", "Lcom/ak/grab/Engine$QueuePick;", "notify", "Lkotlin/Function1;", "Lorg/json/JSONObject;", "", "getNotify", "()Lkotlin/jvm/functions/Function1;", "setNotify", "(Lkotlin/jvm/functions/Function1;)V", "onFailed", "getOnFailed", "setOnFailed", "onSaved", "Lkotlin/Function2;", "getOnSaved", "()Lkotlin/jvm/functions/Function2;", "setOnSaved", "(Lkotlin/jvm/functions/Function2;)V", "pool", "Ljava/util/concurrent/ExecutorService;", "kotlin.jvm.PlatformType", "probeCache", "procs", "queueCanceled", "ready", "getReady", "sink", "getSink", "setSink", "slots", "Ljava/util/concurrent/Semaphore;", "stopped", "", "", "ui", "getUi", "setUi", "updating", "getUpdating", "version", "getVersion", "worker", "autoUpdate", "ctx", "Landroid/content/Context;", "boot", "buildFormats", "Lorg/json/JSONArray;", "info", "buildRequest", "Lcom/yausername/youtubedl_android/YoutubeDLRequest;", "app", "url", "mode", "quality", "audioFormat", "bitrate", "playlist", "client", "usePot", "visitor", "gvsPot", "playerPot", "outDir", "Ljava/io/File;", "verbose", "formatId", "cancel", "cancelJob", "jobId", "cancelQueue", "cleanupFragments", "dir", "collectNew", "", "dest", "startedAt", "", "collectionFor", "Landroid/net/Uri;", "mime", "deleteSaved", "uri", "download", "rawUrl", "emit", "downloadNow", "downloadQueue", "urls", "picks", "", "downloadTo", "target", "link", "out", "enforceCut", "Lcom/ak/grab/Engine$Cut;", "file", "from", "to", "ensureFfLibs", "ev", "kind", NotificationCompat.CATEGORY_MESSAGE, "p", "", "eta", "extra", "extractAudio", "fetchDirect", "d", "Lcom/ak/grab/Engine$Direct;", "ffRun", "Ljava/lang/ProcessBuilder;", "f", "args", "work", "ffmpeg", "ffmpegProbeError", "fixSymlinks", "root", "folderFor", "friendly", "raw", "fullUrl", "u", "hasAudio", "hop", "Lkotlin/Pair;", "httpGet", "agent", "init", "isStopped", "isTikTok", "jobsJson", "listSaved", "listSites", "localFileOf", "mediaSeconds", "ff", "input", "mimeOf", "name", "mp3Ready", "mp3Why", "parseDest", "line", "probe", "early", "publish", "Lcom/ak/grab/SavedFile;", "querySaved", "base", "resolveDirect", "resolveFile", "resolveLink", "resumeIfPending", "sanitizeName", "setQueuePick", "speedOf", "streamUrl", "subTracks", "summary", "tikwm", "timeSeconds", "titleOf", "trace", "t", "", "update", "videoIdOf", "Cut", "Direct", "Ffmpeg", "QueuePick", "app_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class Engine {
    private static final String FOLDER = "AK Grab";
    public static final int MAX_PARALLEL = 3;
    private static final String TAG = "AKEngine";
    private static volatile boolean canceled;
    private static volatile String error;
    private static volatile Ffmpeg ffCache;
    private static volatile boolean ffProbeDone;
    private static volatile String ffProbeError;
    private static volatile boolean inQueue;
    private static volatile Function1<? super JSONObject, Unit> notify;
    private static volatile Function1<? super String, Unit> onFailed;
    private static volatile Function2<? super String, ? super String, Unit> onSaved;
    private static volatile boolean queueCanceled;
    private static volatile boolean ready;
    private static volatile Function1<? super JSONObject, Unit> sink;
    private static volatile Function1<? super JSONObject, Unit> ui;
    private static volatile boolean updating;
    public static final Engine INSTANCE = new Engine();
    private static final ExecutorService worker = Executors.newSingleThreadExecutor(new ThreadFactory() { // from class: com.ak.grab.Engine$$ExternalSyntheticLambda9
        @Override // java.util.concurrent.ThreadFactory
        public final Thread newThread(Runnable runnable) {
            return Engine.worker$lambda$1(runnable);
        }
    });
    private static final ConcurrentHashMap<String, JSONObject> probeCache = new ConcurrentHashMap<>();
    private static final ExecutorService pool = Executors.newFixedThreadPool(3, new ThreadFactory() { // from class: com.ak.grab.Engine$$ExternalSyntheticLambda10
        @Override // java.util.concurrent.ThreadFactory
        public final Thread newThread(Runnable runnable) {
            return Engine.pool$lambda$3(runnable);
        }
    });
    private static final Semaphore slots = new Semaphore(3);
    private static final ConcurrentHashMap<String, Job> jobs = new ConcurrentHashMap<>();
    private static final ConcurrentHashMap<String, String> procs = new ConcurrentHashMap<>();
    private static volatile String version = "-";
    private static final Set<String> stopped = Collections.newSetFromMap(new ConcurrentHashMap());
    private static final ConcurrentHashMap<String, QueuePick> livePicks = new ConcurrentHashMap<>();
    private static final Regex SITE_NAME = new Regex("^[A-Za-z0-9_.:-]+$");
    private static final Regex SPEED = new Regex("at\\s+([0-9.]+)\\s*([KMGT]?i?B)/s");

    /* JADX INFO: compiled from: Engine.kt */
    @Metadata(d1 = {"\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u000b\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0002\u0010\u0006J\t\u0010\u000b\u001a\u00020\u0003HÆ\u0003J\t\u0010\f\u001a\u00020\u0005HÆ\u0003J\u001d\u0010\r\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u000e\u001a\u00020\u00052\b\u0010\u000f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0010\u001a\u00020\u0011HÖ\u0001J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\n¨\u0006\u0014"}, d2 = {"Lcom/ak/grab/Engine$Cut;", "", "file", "Ljava/io/File;", "trimmed", "", "(Ljava/io/File;Z)V", "getFile", "()Ljava/io/File;", "getTrimmed", "()Z", "component1", "component2", "copy", "equals", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
    private static final /* data */ class Cut {
        private final File file;
        private final boolean trimmed;

        public Cut(File file, boolean z) {
            Intrinsics.checkNotNullParameter(file, "file");
            this.file = file;
            this.trimmed = z;
        }

        public static /* synthetic */ Cut copy$default(Cut cut, File file, boolean z, int i, Object obj) {
            if ((i & 1) != 0) {
                file = cut.file;
            }
            if ((i & 2) != 0) {
                z = cut.trimmed;
            }
            return cut.copy(file, z);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final File getFile() {
            return this.file;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final boolean getTrimmed() {
            return this.trimmed;
        }

        public final Cut copy(File file, boolean trimmed) {
            Intrinsics.checkNotNullParameter(file, "file");
            return new Cut(file, trimmed);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof Cut)) {
                return false;
            }
            Cut cut = (Cut) other;
            return Intrinsics.areEqual(this.file, cut.file) && this.trimmed == cut.trimmed;
        }

        public final File getFile() {
            return this.file;
        }

        public final boolean getTrimmed() {
            return this.trimmed;
        }

        public int hashCode() {
            return (this.file.hashCode() * 31) + Boolean.hashCode(this.trimmed);
        }

        public String toString() {
            return "Cut(file=" + this.file + ", trimmed=" + this.trimmed + ")";
        }
    }

    /* JADX INFO: compiled from: Engine.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\f\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006¢\u0006\u0002\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000e\u001a\u00020\u0006HÆ\u0003J'\u0010\u000f\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0006HÆ\u0001J\u0013\u0010\u0010\u001a\u00020\u00062\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\bR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\n¨\u0006\u0015"}, d2 = {"Lcom/ak/grab/Engine$Direct;", "", "url", "", "title", "isVideo", "", "(Ljava/lang/String;Ljava/lang/String;Z)V", "()Z", "getTitle", "()Ljava/lang/String;", "getUrl", "component1", "component2", "component3", "copy", "equals", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
    private static final /* data */ class Direct {
        private final boolean isVideo;
        private final String title;
        private final String url;

        public Direct(String url, String title, boolean z) {
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(title, "title");
            this.url = url;
            this.title = title;
            this.isVideo = z;
        }

        public static /* synthetic */ Direct copy$default(Direct direct, String str, String str2, boolean z, int i, Object obj) {
            if ((i & 1) != 0) {
                str = direct.url;
            }
            if ((i & 2) != 0) {
                str2 = direct.title;
            }
            if ((i & 4) != 0) {
                z = direct.isVideo;
            }
            return direct.copy(str, str2, z);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getUrl() {
            return this.url;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final boolean getIsVideo() {
            return this.isVideo;
        }

        public final Direct copy(String url, String title, boolean isVideo) {
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(title, "title");
            return new Direct(url, title, isVideo);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof Direct)) {
                return false;
            }
            Direct direct = (Direct) other;
            return Intrinsics.areEqual(this.url, direct.url) && Intrinsics.areEqual(this.title, direct.title) && this.isVideo == direct.isVideo;
        }

        public final String getTitle() {
            return this.title;
        }

        public final String getUrl() {
            return this.url;
        }

        public int hashCode() {
            return (((this.url.hashCode() * 31) + this.title.hashCode()) * 31) + Boolean.hashCode(this.isVideo);
        }

        public final boolean isVideo() {
            return this.isVideo;
        }

        public String toString() {
            return "Direct(url=" + this.url + ", title=" + this.title + ", isVideo=" + this.isVideo + ")";
        }
    }

    /* JADX INFO: compiled from: Engine.kt */
    @Metadata(d1 = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\b\u0002\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0005R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\u0007¨\u0006\t"}, d2 = {"Lcom/ak/grab/Engine$Ffmpeg;", "", "exe", "Ljava/io/File;", "libDir", "(Ljava/io/File;Ljava/io/File;)V", "getExe", "()Ljava/io/File;", "getLibDir", "app_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
    private static final class Ffmpeg {
        private final File exe;
        private final File libDir;

        public Ffmpeg(File exe, File file) {
            Intrinsics.checkNotNullParameter(exe, "exe");
            this.exe = exe;
            this.libDir = file;
        }

        public final File getExe() {
            return this.exe;
        }

        public final File getLibDir() {
            return this.libDir;
        }
    }

    /* JADX INFO: compiled from: Engine.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003¢\u0006\u0002\u0010\u0006J\t\u0010\u000b\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\f\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0003HÆ\u0003J)\u0010\u000e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\bR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\b¨\u0006\u0015"}, d2 = {"Lcom/ak/grab/Engine$QueuePick;", "", "quality", "", "formatId", "mode", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getFormatId", "()Ljava/lang/String;", "getMode", "getQuality", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
    public static final /* data */ class QueuePick {
        private final String formatId;
        private final String mode;
        private final String quality;

        public QueuePick(String quality, String str, String mode) {
            Intrinsics.checkNotNullParameter(quality, "quality");
            Intrinsics.checkNotNullParameter(mode, "mode");
            this.quality = quality;
            this.formatId = str;
            this.mode = mode;
        }

        public static /* synthetic */ QueuePick copy$default(QueuePick queuePick, String str, String str2, String str3, int i, Object obj) {
            if ((i & 1) != 0) {
                str = queuePick.quality;
            }
            if ((i & 2) != 0) {
                str2 = queuePick.formatId;
            }
            if ((i & 4) != 0) {
                str3 = queuePick.mode;
            }
            return queuePick.copy(str, str2, str3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getQuality() {
            return this.quality;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getFormatId() {
            return this.formatId;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getMode() {
            return this.mode;
        }

        public final QueuePick copy(String quality, String formatId, String mode) {
            Intrinsics.checkNotNullParameter(quality, "quality");
            Intrinsics.checkNotNullParameter(mode, "mode");
            return new QueuePick(quality, formatId, mode);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof QueuePick)) {
                return false;
            }
            QueuePick queuePick = (QueuePick) other;
            return Intrinsics.areEqual(this.quality, queuePick.quality) && Intrinsics.areEqual(this.formatId, queuePick.formatId) && Intrinsics.areEqual(this.mode, queuePick.mode);
        }

        public final String getFormatId() {
            return this.formatId;
        }

        public final String getMode() {
            return this.mode;
        }

        public final String getQuality() {
            return this.quality;
        }

        public int hashCode() {
            int iHashCode = this.quality.hashCode() * 31;
            String str = this.formatId;
            return ((iHashCode + (str == null ? 0 : str.hashCode())) * 31) + this.mode.hashCode();
        }

        public String toString() {
            return "QueuePick(quality=" + this.quality + ", formatId=" + this.formatId + ", mode=" + this.mode + ")";
        }
    }

    private Engine() {
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void autoUpdate$lambda$11(Context ctx) {
        String strVersion;
        Intrinsics.checkNotNullParameter(ctx, "$ctx");
        try {
            if (INSTANCE.init(ctx)) {
                SharedPreferences sharedPreferences = ctx.getSharedPreferences("akgrab", 0);
                if (System.currentTimeMillis() - sharedPreferences.getLong("lastEngineUpdate", 0L) < 86400000) {
                    return;
                }
                Log.i(TAG, "auto updating yt-dlp");
                YoutubeDL youtubeDL = YoutubeDL.getInstance();
                Context applicationContext = ctx.getApplicationContext();
                Intrinsics.checkNotNullExpressionValue(applicationContext, "getApplicationContext(...)");
                youtubeDL.updateYoutubeDL(applicationContext, YoutubeDL.UpdateChannel.STABLE.INSTANCE);
                try {
                    strVersion = YoutubeDL.getInstance().version(ctx.getApplicationContext());
                    if (strVersion == null) {
                        strVersion = version;
                    }
                } catch (Throwable unused) {
                    strVersion = version;
                }
                version = strVersion;
                sharedPreferences.edit().putLong("lastEngineUpdate", System.currentTimeMillis()).apply();
                Log.i(TAG, "engine now " + version);
            }
        } catch (Throwable th) {
            Log.w(TAG, "auto update failed", th);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void boot$lambda$4(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "$ctx");
        INSTANCE.init(ctx);
    }

    /* JADX WARN: Code duplicated, block: B:54:0x0128  */
    /* JADX WARN: Code duplicated, block: B:63:0x018e  */
    /* JADX WARN: Code duplicated, block: B:75:0x01f3  */
    private final JSONArray buildFormats(JSONObject info) throws JSONException {
        String str;
        String str2;
        String str3;
        String str4;
        String str5;
        JSONArray jSONArray;
        JSONArray jSONArray2;
        int i;
        int i2;
        long j;
        String str6;
        boolean z;
        JSONArray jSONArray3 = new JSONArray();
        JSONArray jSONArrayOptJSONArray = info.optJSONArray("formats");
        if (jSONArrayOptJSONArray == null) {
            return jSONArray3;
        }
        double dOptDouble = info.optDouble("duration", 0.0d);
        int length = jSONArrayOptJSONArray.length();
        int i3 = 0;
        long j2 = 0;
        while (true) {
            str = "filesize_approx";
            str2 = "filesize";
            str3 = "vcodec";
            str4 = "acodec";
            str5 = "none";
            if (i3 >= length) {
                break;
            }
            JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i3);
            if (jSONObjectOptJSONObject != null) {
                String strOptString = jSONObjectOptJSONObject.optString("acodec", "none");
                if (!Intrinsics.areEqual(strOptString, "none")) {
                    Intrinsics.checkNotNull(strOptString);
                    if (strOptString.length() != 0 && Intrinsics.areEqual(jSONObjectOptJSONObject.optString("vcodec", "none"), "none")) {
                        long jOptLong = jSONObjectOptJSONObject.optLong("filesize", 0L);
                        if (jOptLong <= 0) {
                            jOptLong = jSONObjectOptJSONObject.optLong("filesize_approx", 0L);
                        }
                        if (jOptLong <= 0) {
                            double dOptDouble2 = jSONObjectOptJSONObject.optDouble("tbr", 0.0d);
                            if (dOptDouble2 > 0.0d && dOptDouble > 0.0d) {
                                jOptLong = (long) (((dOptDouble2 * ((double) 1000)) / ((double) 8)) * dOptDouble);
                            }
                        }
                        if (jOptLong > j2) {
                            j2 = jOptLong;
                        }
                    }
                }
            }
            i3++;
        }
        HashMap map = new HashMap();
        int length2 = jSONArrayOptJSONArray.length();
        int i4 = 0;
        while (i4 < length2) {
            JSONObject jSONObjectOptJSONObject2 = jSONArrayOptJSONArray.optJSONObject(i4);
            if (jSONObjectOptJSONObject2 == null) {
                jSONArray2 = jSONArray3;
                jSONArray = jSONArrayOptJSONArray;
                str = str;
                str5 = str5;
                dOptDouble = dOptDouble;
                i = length2;
                i2 = i4;
                j = j2;
                str2 = str2;
                map = map;
                str4 = str4;
                str6 = str3;
            } else {
                jSONArray = jSONArrayOptJSONArray;
                String strOptString2 = jSONObjectOptJSONObject2.optString(str3, str5);
                if (Intrinsics.areEqual(strOptString2, str5)) {
                    jSONArray2 = jSONArray3;
                    i = length2;
                    i2 = i4;
                    j = j2;
                    str2 = str2;
                    str6 = str3;
                    str4 = str4;
                } else {
                    Intrinsics.checkNotNull(strOptString2);
                    if (strOptString2.length() == 0) {
                        jSONArray2 = jSONArray3;
                        i = length2;
                        i2 = i4;
                    } else {
                        i = length2;
                        jSONArray2 = jSONArray3;
                        i2 = i4;
                        int iOptInt = jSONObjectOptJSONObject2.optInt("height", 0);
                        if (iOptInt > 0) {
                            HashMap map2 = map;
                            String str7 = str3;
                            String strOptString3 = jSONObjectOptJSONObject2.optString("ext", "");
                            String strOptString4 = jSONObjectOptJSONObject2.optString(str4, str5);
                            j = j2;
                            long jOptLong2 = jSONObjectOptJSONObject2.optLong(str2, 0L);
                            if (jOptLong2 <= 0) {
                                jOptLong2 = jSONObjectOptJSONObject2.optLong(str, 0L);
                            }
                            long j3 = jOptLong2;
                            if (j3 <= 0) {
                                double dOptDouble3 = jSONObjectOptJSONObject2.optDouble("tbr", 0.0d);
                                if (dOptDouble3 > 0.0d && dOptDouble > 0.0d) {
                                    j3 = (long) (((dOptDouble3 * ((double) 1000)) / ((double) 8)) * dOptDouble);
                                }
                            }
                            String strOptString5 = jSONObjectOptJSONObject2.optString("format_id", "");
                            Intrinsics.checkNotNull(strOptString5);
                            if (strOptString5.length() == 0) {
                                str5 = str5;
                                dOptDouble = dOptDouble;
                                map = map2;
                                str6 = str7;
                            } else {
                                int iOptInt2 = jSONObjectOptJSONObject2.optInt("fps", 0);
                                String str8 = iOptInt + "|" + strOptString3 + "|" + StringsKt.take(strOptString2, 4);
                                if (Intrinsics.areEqual(strOptString4, str5)) {
                                    z = false;
                                } else {
                                    Intrinsics.checkNotNull(strOptString4);
                                    if (strOptString4.length() > 0) {
                                        z = true;
                                    } else {
                                        z = false;
                                    }
                                }
                                if (!z && j > 0) {
                                    j3 += j;
                                }
                                dOptDouble = dOptDouble;
                                String str9 = str5;
                                long j4 = j3;
                                JSONObject jSONObject = new JSONObject();
                                str5 = str9;
                                jSONObject.put("id", strOptString5);
                                jSONObject.put("height", iOptInt);
                                jSONObject.put("ext", strOptString3);
                                str6 = str7;
                                jSONObject.put(str6, strOptString2);
                                jSONObject.put(str4, strOptString4);
                                jSONObject.put("fps", iOptInt2);
                                jSONObject.put("size", j4);
                                jSONObject.put("muxed", z);
                                jSONObject.put("merges", !z);
                                map = map2;
                                JSONObject jSONObject2 = (JSONObject) map.get(str8);
                                if (jSONObject2 == null || jSONObject.optLong("size") > jSONObject2.optLong("size")) {
                                    map.put(str8, jSONObject);
                                }
                            }
                        }
                    }
                    j = j2;
                    str2 = str2;
                    str6 = str3;
                    str4 = str4;
                }
            }
            i4 = i2 + 1;
            str3 = str6;
            map = map;
            str4 = str4;
            str = str;
            str2 = str2;
            jSONArrayOptJSONArray = jSONArray;
            length2 = i;
            jSONArray3 = jSONArray2;
            j2 = j;
            str5 = str5;
            dOptDouble = dOptDouble;
        }
        JSONArray jSONArray4 = jSONArray3;
        Collection collectionValues = map.values();
        Intrinsics.checkNotNullExpressionValue(collectionValues, "<get-values>(...)");
        final Comparator comparator = new Comparator() { // from class: com.ak.grab.Engine$buildFormats$$inlined$compareByDescending$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                return ComparisonsKt.compareValues(Integer.valueOf(((JSONObject) t2).optInt("height")), Integer.valueOf(((JSONObject) t).optInt("height")));
            }
        };
        Iterator it = CollectionsKt.sortedWith(collectionValues, new Comparator() { // from class: com.ak.grab.Engine$buildFormats$$inlined$thenByDescending$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                int iCompare = comparator.compare(t, t2);
                return iCompare != 0 ? iCompare : ComparisonsKt.compareValues(Long.valueOf(((JSONObject) t2).optLong("size")), Long.valueOf(((JSONObject) t).optLong("size")));
            }
        }).iterator();
        while (it.hasNext()) {
            jSONArray4.put((JSONObject) it.next());
        }
        return jSONArray4;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final YoutubeDLRequest buildRequest(Context app, String url, String mode, String quality, String audioFormat, String bitrate, boolean playlist, String client, boolean usePot, String visitor, String gvsPot, String playerPot, File outDir, boolean verbose, String formatId) {
        File file;
        String str;
        YoutubeDLRequest youtubeDLRequest = new YoutubeDLRequest(url);
        String string = StringsKt.trim((CharSequence) Settings.INSTANCE.nameTemplate(app)).toString();
        String str2 = string;
        if (str2.length() != 0) {
            if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "%(", false, 2, (Object) null)) {
                string = StringsKt.take(StringsKt.trimStart(StringsKt.replace$default(string, "..", "", false, 4, (Object) null), '/', IOUtils.DIR_SEPARATOR_WINDOWS), 160);
            } else {
                string = StringsKt.take(StringsKt.replace$default(string, "/", "-", false, 4, (Object) null), 120) + ".%(ext)s";
            }
        }
        boolean z = string.length() > 0;
        if (z && playlist) {
            file = new File(outDir, "%(playlist_title,playlist_id|playlist).80B/" + string);
        } else if (z) {
            file = new File(outDir, string);
        } else {
            file = playlist ? new File(outDir, "%(playlist_title,playlist_id|playlist).80B/%(playlist_index)02d - %(title).100B [%(id)s].%(ext)s") : new File(outDir, "%(title).120B [%(id)s].%(ext)s");
        }
        String absolutePath = file.getAbsolutePath();
        Intrinsics.checkNotNullExpressionValue(absolutePath, "getAbsolutePath(...)");
        youtubeDLRequest.addOption("-o", absolutePath);
        youtubeDLRequest.addOption("--no-mtime");
        if (playlist) {
            youtubeDLRequest.addOption("--yes-playlist");
            youtubeDLRequest.addOption("--ignore-errors");
            int iPlaylistStart = Settings.INSTANCE.playlistStart(app);
            int iPlaylistEnd = Settings.INSTANCE.playlistEnd(app);
            if (iPlaylistStart > 0) {
                youtubeDLRequest.addOption("--playlist-start", String.valueOf(iPlaylistStart));
            }
            if (iPlaylistEnd > 0) {
                youtubeDLRequest.addOption("--playlist-end", String.valueOf(iPlaylistEnd));
            }
        } else {
            youtubeDLRequest.addOption("--no-playlist");
        }
        youtubeDLRequest.addOption("--newline");
        youtubeDLRequest.addOption("--retries", "5");
        youtubeDLRequest.addOption("--fragment-retries", "5");
        youtubeDLRequest.addOption("--socket-timeout", "20");
        youtubeDLRequest.addOption("--continue");
        youtubeDLRequest.addOption("-N", "4");
        int iTrimStart = Settings.INSTANCE.trimStart(app);
        int iTrimEnd = Settings.INSTANCE.trimEnd(app);
        if (iTrimStart > 0 || iTrimEnd > 0) {
            youtubeDLRequest.addOption("--download-sections", ProxyConfig.MATCH_ALL_SCHEMES + (iTrimStart > 0 ? String.valueOf(iTrimStart) : "0") + "-" + (iTrimEnd > 0 ? String.valueOf(iTrimEnd) : "inf"));
            youtubeDLRequest.addOption("--force-keyframes-at-cuts");
        }
        if (Intrinsics.areEqual(mode, "audio")) {
            if (formatId != null) {
                youtubeDLRequest.addOption("-f", formatId);
            }
            String str3 = Intrinsics.areEqual(audioFormat, "m4a") ? "m4a" : "mp3";
            youtubeDLRequest.addOption("-x");
            youtubeDLRequest.addOption("--audio-format", str3);
            youtubeDLRequest.addOption("--audio-quality", AudioQuality.INSTANCE.option(bitrate, str3));
            youtubeDLRequest.addOption("--embed-thumbnail");
            youtubeDLRequest.addOption("--add-metadata");
            youtubeDLRequest.addOption("--convert-thumbnails", "jpg");
        } else {
            Integer intOrNull = StringsKt.toIntOrNull(quality);
            if (formatId != null) {
                str = formatId + "+ba/" + formatId + "/b";
            } else {
                str = (intOrNull == null || intOrNull.intValue() <= 0) ? "bv*+ba/b" : "bv*[height<=" + intOrNull + "]+ba/b[height<=" + intOrNull + "]/bv*+ba/b";
            }
            youtubeDLRequest.addOption("-f", str);
            youtubeDLRequest.addOption("-S", (intOrNull == null || intOrNull.intValue() <= 0) ? "acodec:aac,ext:mp4:m4a" : "res:" + intOrNull + ",acodec:aac,ext:mp4:m4a");
            youtubeDLRequest.addOption("--merge-output-format", "mp4");
            youtubeDLRequest.addOption("--keep-video");
        }
        if (!Intrinsics.areEqual(mode, "audio") && Settings.INSTANCE.sponsorBlock(app)) {
            youtubeDLRequest.addOption("--sponsorblock-remove", "sponsor,selfpromo,interaction");
        }
        String string2 = StringsKt.trim((CharSequence) Settings.INSTANCE.subsLang(app)).toString();
        if (!Intrinsics.areEqual(mode, "audio") && string2.length() > 0) {
            youtubeDLRequest.addOption("--write-subs");
            youtubeDLRequest.addOption("--write-auto-subs");
            youtubeDLRequest.addOption("--sub-langs", string2 + ".*," + string2);
            youtubeDLRequest.addOption("--sub-format", "srt/vtt/best");
            youtubeDLRequest.addOption("--convert-subs", "srt");
        }
        if (client != null) {
            StringBuilder sbAppend = new StringBuilder("youtube:player_client=").append(client);
            if (usePot) {
                ArrayList arrayList = new ArrayList();
                if (gvsPot != null) {
                    arrayList.add(client + ".gvs+" + gvsPot);
                }
                if (playerPot != null) {
                    arrayList.add(client + ".player+" + playerPot);
                }
                if (!arrayList.isEmpty()) {
                    sbAppend.append(";po_token=").append(CollectionsKt.joinToString$default(arrayList, ",", null, null, 0, null, null, 62, null));
                }
                if (visitor != null) {
                    sbAppend.append(";visitor_data=").append(visitor);
                }
            }
            String string3 = sbAppend.toString();
            Intrinsics.checkNotNullExpressionValue(string3, "toString(...)");
            youtubeDLRequest.addOption("--extractor-args", string3);
            if (verbose) {
                youtubeDLRequest.addOption("-v");
            }
        }
        File fileDumpIfAny = CookieStore.INSTANCE.dumpIfAny(app);
        if (fileDumpIfAny != null && fileDumpIfAny.exists() && fileDumpIfAny.length() > 0) {
            String absolutePath2 = fileDumpIfAny.getAbsolutePath();
            Intrinsics.checkNotNullExpressionValue(absolutePath2, "getAbsolutePath(...)");
            youtubeDLRequest.addOption("--cookies", absolutePath2);
        }
        return youtubeDLRequest;
    }

    private final void cleanupFragments(File dir) {
        Unit unit;
        try {
            Result.Companion companion = Result.INSTANCE;
            Engine engine = this;
            File[] fileArrListFiles = dir.listFiles();
            if (fileArrListFiles != null) {
                Intrinsics.checkNotNull(fileArrListFiles);
                for (File file : fileArrListFiles) {
                    if (file.isFile()) {
                        Regex regex = new Regex("\\.f[0-9]+\\.");
                        String name = file.getName();
                        Intrinsics.checkNotNullExpressionValue(name, "getName(...)");
                        if (regex.containsMatchIn(name)) {
                            file.delete();
                        }
                    }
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
    }

    private final List<File> collectNew(File outDir, String dest, long startedAt) {
        if (dest != null) {
            File file = new File(dest);
            if (file.exists() && file.isFile() && file.length() > 0) {
                return CollectionsKt.listOf(file);
            }
        }
        final long j = startedAt - ((long) PathInterpolatorCompat.MAX_NUM_POINTS);
        ArrayList arrayList = new ArrayList();
        Iterator it = SequencesKt.filter(SequencesKt.filter(FilesKt.walkTopDown(outDir), new Function1<File, Boolean>() { // from class: com.ak.grab.Engine.collectNew.1
            @Override // kotlin.jvm.functions.Function1
            public final Boolean invoke(File it2) {
                Intrinsics.checkNotNullParameter(it2, "it");
                boolean z = false;
                if (it2.isFile() && it2.length() > 0) {
                    String name = it2.getName();
                    Intrinsics.checkNotNullExpressionValue(name, "getName(...)");
                    if (!StringsKt.endsWith$default(name, ".part", false, 2, (Object) null)) {
                        String name2 = it2.getName();
                        Intrinsics.checkNotNullExpressionValue(name2, "getName(...)");
                        if (!StringsKt.endsWith$default(name2, ".ytdl", false, 2, (Object) null)) {
                            z = true;
                        }
                    }
                }
                return Boolean.valueOf(z);
            }
        }), new Function1<File, Boolean>() { // from class: com.ak.grab.Engine.collectNew.2
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(1);
            }

            @Override // kotlin.jvm.functions.Function1
            public final Boolean invoke(File it2) {
                Intrinsics.checkNotNullParameter(it2, "it");
                return Boolean.valueOf(it2.lastModified() >= j);
            }
        }).iterator();
        while (it.hasNext()) {
            arrayList.add((File) it.next());
        }
        if (arrayList.isEmpty() && dest != null) {
            File file2 = new File(dest);
            if (file2.exists() && file2.isFile() && file2.length() > 0) {
                arrayList.add(file2);
            }
        }
        return CollectionsKt.sortedWith(arrayList, new Comparator() { // from class: com.ak.grab.Engine$collectNew$$inlined$sortedBy$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                return ComparisonsKt.compareValues(Long.valueOf(((File) t).lastModified()), Long.valueOf(((File) t2).lastModified()));
            }
        });
    }

    private final Uri collectionFor(String mime) {
        if (StringsKt.startsWith$default(mime, "video/", false, 2, (Object) null)) {
            Uri EXTERNAL_CONTENT_URI = MediaStore.Video.Media.EXTERNAL_CONTENT_URI;
            Intrinsics.checkNotNullExpressionValue(EXTERNAL_CONTENT_URI, "EXTERNAL_CONTENT_URI");
            return EXTERNAL_CONTENT_URI;
        }
        if (StringsKt.startsWith$default(mime, "audio/", false, 2, (Object) null)) {
            Uri EXTERNAL_CONTENT_URI2 = MediaStore.Audio.Media.EXTERNAL_CONTENT_URI;
            Intrinsics.checkNotNullExpressionValue(EXTERNAL_CONTENT_URI2, "EXTERNAL_CONTENT_URI");
            return EXTERNAL_CONTENT_URI2;
        }
        Uri EXTERNAL_CONTENT_URI3 = MediaStore.Downloads.EXTERNAL_CONTENT_URI;
        Intrinsics.checkNotNullExpressionValue(EXTERNAL_CONTENT_URI3, "EXTERNAL_CONTENT_URI");
        return EXTERNAL_CONTENT_URI3;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void download$lambda$17(String id, Context ctx, String rawUrl, String mode, String quality, String audioFormat, String bitrate, boolean z, String str, boolean z2, Function1 emit) throws JSONException {
        Intrinsics.checkNotNullParameter(id, "$id");
        Intrinsics.checkNotNullParameter(ctx, "$ctx");
        Intrinsics.checkNotNullParameter(rawUrl, "$rawUrl");
        Intrinsics.checkNotNullParameter(mode, "$mode");
        Intrinsics.checkNotNullParameter(quality, "$quality");
        Intrinsics.checkNotNullParameter(audioFormat, "$audioFormat");
        Intrinsics.checkNotNullParameter(bitrate, "$bitrate");
        Intrinsics.checkNotNullParameter(emit, "$emit");
        try {
            Semaphore semaphore = slots;
            semaphore.acquire();
            Engine engine = INSTANCE;
            canceled = false;
            stopped.clear();
            Unit unit = null;
            try {
                try {
                    engine.downloadNow(ctx, id, rawUrl, mode, quality, audioFormat, bitrate, z, str, z2, emit);
                    jobs.remove(id);
                    procs.remove(id);
                    JobStore.INSTANCE.remove(ctx, id);
                    semaphore.release();
                    JSONObject jSONObjectSummary = engine.summary();
                    emit.invoke(ev$default(engine, "jobs", null, 0.0d, 0L, jSONObjectSummary, 14, null));
                    Result.Companion companion = Result.INSTANCE;
                    Function1<? super JSONObject, Unit> function1 = notify;
                    if (function1 != null) {
                        function1.invoke(jSONObjectSummary);
                        unit = Unit.INSTANCE;
                    }
                    Result.m49constructorimpl(unit);
                } catch (Throwable th) {
                    try {
                        Engine engine2 = INSTANCE;
                        String message = th.getMessage();
                        if (message == null) {
                            message = th.toString();
                        }
                        JSONObject jSONObjectPut = ev$default(engine2, "error", engine2.friendly(message), 0.0d, 0L, null, 28, null).put("jobId", id);
                        Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
                        emit.invoke(jSONObjectPut);
                        jobs.remove(id);
                        procs.remove(id);
                        JobStore.INSTANCE.remove(ctx, id);
                        slots.release();
                        JSONObject jSONObjectSummary2 = engine2.summary();
                        emit.invoke(ev$default(engine2, "jobs", null, 0.0d, 0L, jSONObjectSummary2, 14, null));
                        Result.Companion companion2 = Result.INSTANCE;
                        Function1<? super JSONObject, Unit> function2 = notify;
                        if (function2 != null) {
                            function2.invoke(jSONObjectSummary2);
                            unit = Unit.INSTANCE;
                        }
                        Result.m49constructorimpl(unit);
                    } catch (Throwable th2) {
                        jobs.remove(id);
                        procs.remove(id);
                        JobStore.INSTANCE.remove(ctx, id);
                        slots.release();
                        Engine engine3 = INSTANCE;
                        JSONObject jSONObjectSummary3 = engine3.summary();
                        emit.invoke(ev$default(engine3, "jobs", null, 0.0d, 0L, jSONObjectSummary3, 14, null));
                        try {
                            Result.Companion companion3 = Result.INSTANCE;
                            Function1<? super JSONObject, Unit> function3 = notify;
                            if (function3 != null) {
                                function3.invoke(jSONObjectSummary3);
                                unit = Unit.INSTANCE;
                            }
                            Result.m49constructorimpl(unit);
                            throw th2;
                        } catch (Throwable th3) {
                            Result.Companion companion4 = Result.INSTANCE;
                            Result.m49constructorimpl(ResultKt.createFailure(th3));
                            throw th2;
                        }
                    }
                }
            } catch (Throwable th4) {
                Result.Companion companion5 = Result.INSTANCE;
                Result.m49constructorimpl(ResultKt.createFailure(th4));
            }
        } catch (InterruptedException unused) {
            jobs.remove(id);
        }
    }

    /* JADX WARN: Unreachable blocks removed: 2, instructions: 2 */
    /*  JADX ERROR: Type inference failed
        jadx.core.utils.exceptions.JadxOverflowException: Type inference error: updates count limit reached with updateSeq = 35601. Try increasing type updates limit count.
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:79)
        */
    private final void downloadNow(android.content.Context r67, java.lang.String r68, java.lang.String r69, java.lang.String r70, java.lang.String r71, java.lang.String r72, java.lang.String r73, boolean r74, java.lang.String r75, boolean r76, kotlin.jvm.functions.Function1<? super org.json.JSONObject, kotlin.Unit> r77) {
        /*
            Method dump skipped, instruction units count: 3560
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.ak.grab.Engine.downloadNow(android.content.Context, java.lang.String, java.lang.String, java.lang.String, java.lang.String, java.lang.String, java.lang.String, boolean, java.lang.String, boolean, kotlin.jvm.functions.Function1):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:17:0x0091  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r11v3, types: [T, java.lang.String] */
    /* JADX WARN: Type inference failed for: r12v2 */
    /* JADX WARN: Type inference failed for: r12v5, types: [java.lang.String] */
    public static final void downloadNow$lambda$20(Function1 out, Context context, String str, Ref.ObjectRef visitor, Ref.ObjectRef gvsPot, Ref.ObjectRef playerPot, CountDownLatch potReady) {
        String str2;
        Intrinsics.checkNotNullParameter(out, "$out");
        Intrinsics.checkNotNullParameter(visitor, "$visitor");
        Intrinsics.checkNotNullParameter(gvsPot, "$gvsPot");
        Intrinsics.checkNotNullParameter(playerPot, "$playerPot");
        Intrinsics.checkNotNullParameter(potReady, "$potReady");
        try {
            Engine engine = INSTANCE;
            out.invoke(ev$default(engine, "log", "Preparing YouTube PO token in the background…", 0.0d, 0L, null, 28, null));
            PoTokenMinter.Companion companion = PoTokenMinter.INSTANCE;
            Intrinsics.checkNotNull(context);
            PoTokenMinter poTokenMinter = companion.get(context);
            ?? Visitor = poTokenMinter.visitor();
            T tMint = Visitor != 0 ? poTokenMinter.mint(Visitor) : 0;
            T tMint2 = str != null ? poTokenMinter.mint(str) : 0;
            visitor.element = Visitor;
            gvsPot.element = tMint;
            playerPot.element = tMint2;
            String str3 = tMint != 0 ? "ready" : "unavailable";
            String lastError = poTokenMinter.getLastError();
            if (lastError != null) {
                str2 = " (" + StringsKt.take(lastError, 140) + ")";
                if (str2 == null) {
                    str2 = "";
                }
            } else {
                str2 = "";
            }
            out.invoke(ev$default(engine, "log", "PO token: " + str3 + str2, 0.0d, 0L, null, 28, null));
        } catch (Throwable th) {
            try {
                Engine engine2 = INSTANCE;
                String message = th.getMessage();
                if (message == null) {
                    message = th.toString();
                }
                out.invoke(ev$default(engine2, "log", "PO token failed: " + StringsKt.take(message, 200), 0.0d, 0L, null, 28, null));
            } finally {
                potReady.countDown();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:79:0x028f A[Catch: all -> 0x029c, TryCatch #5 {all -> 0x029c, blocks: (B:77:0x0289, B:79:0x028f, B:80:0x0298), top: B:97:0x0289 }] */
    /* JADX WARN: Multi-variable type inference failed */
    public static final void downloadQueue$lambda$34(String str, List urls, Context context, Function1 function1, Map map, String mode, String str2, String audioFormat, String bitrate, boolean z, boolean z2) throws Throwable {
        String str3;
        Context context2;
        Throwable th;
        Engine engine;
        Function1<? super JSONObject, Unit> function2;
        Function1 function3;
        String mode2;
        String quality;
        Object obj;
        String id = str;
        Context ctx = context;
        final Function1 emit = function1;
        Map picks = map;
        Intrinsics.checkNotNullParameter(id, "$id");
        Intrinsics.checkNotNullParameter(urls, "$urls");
        Intrinsics.checkNotNullParameter(ctx, "$ctx");
        Intrinsics.checkNotNullParameter(emit, "$emit");
        Intrinsics.checkNotNullParameter(picks, "$picks");
        Intrinsics.checkNotNullParameter(mode, "$mode");
        String quality2 = str2;
        Intrinsics.checkNotNullParameter(quality2, "$quality");
        Intrinsics.checkNotNullParameter(audioFormat, "$audioFormat");
        Intrinsics.checkNotNullParameter(bitrate, "$bitrate");
        try {
            slots.acquire();
            inQueue = true;
            queueCanceled = false;
            canceled = false;
            stopped.clear();
            Unit unit = null;
            try {
                int i = 0;
                int i2 = 0;
                int i3 = 0;
                for (Object obj2 : urls) {
                    try {
                        int i4 = i3 + 1;
                        if (i3 < 0) {
                            try {
                                CollectionsKt.throwIndexOverflow();
                            } catch (Throwable th2) {
                                th = th2;
                                str3 = id;
                                context2 = ctx;
                                engine = INSTANCE;
                                inQueue = false;
                                jobs.remove(str3);
                                JobStore.INSTANCE.remove(context2, str3);
                                slots.release();
                                try {
                                    Result.Companion companion = Result.INSTANCE;
                                    function2 = notify;
                                    if (function2 != null) {
                                        function2.invoke(engine.summary());
                                        unit = Unit.INSTANCE;
                                    }
                                    Result.m49constructorimpl(unit);
                                    throw th;
                                } catch (Throwable th3) {
                                    Result.Companion companion2 = Result.INSTANCE;
                                    Result.m49constructorimpl(ResultKt.createFailure(th3));
                                    throw th;
                                }
                            }
                        }
                        String str4 = (String) obj2;
                        if (queueCanceled) {
                            try {
                                emit.invoke(ev$default(INSTANCE, "queue", "Stopped", 0.0d, 0L, new JSONObject().put("index", i3).put("state", "canceled").put("total", urls.size()), 12, null));
                                function3 = emit;
                            } catch (Throwable th4) {
                                context2 = context;
                                th = th4;
                                str3 = id;
                                engine = INSTANCE;
                                inQueue = false;
                                jobs.remove(str3);
                                JobStore.INSTANCE.remove(context2, str3);
                                slots.release();
                                Result.Companion companion3 = Result.INSTANCE;
                                function2 = notify;
                                if (function2 != null) {
                                    function2.invoke(engine.summary());
                                    unit = Unit.INSTANCE;
                                }
                                Result.m49constructorimpl(unit);
                                throw th;
                            }
                        } else {
                            Job job = jobs.get(id);
                            if (job != null) {
                                job.setPct((i3 * 100) / urls.size());
                                job.setTitle(INSTANCE.titleOf(str4));
                            }
                            Engine engine2 = INSTANCE;
                            emit.invoke(ev$default(engine2, "queue", str4, 0.0d, 0L, new JSONObject().put("index", i3).put("state", "running").put("total", urls.size()), 12, null));
                            final Ref.BooleanRef booleanRef = new Ref.BooleanRef();
                            final Ref.ObjectRef objectRef = new Ref.ObjectRef();
                            objectRef.element = "";
                            QueuePick queuePick = livePicks.get(str4);
                            if (queuePick == null) {
                                queuePick = (QueuePick) picks.get(str4);
                            }
                            if (queuePick == null || (mode2 = queuePick.getMode()) == null) {
                                mode2 = mode;
                            }
                            if (queuePick == null || (quality = queuePick.getQuality()) == null) {
                                quality = quality2;
                            }
                            int i5 = i;
                            int i6 = i2;
                            int i7 = i3;
                            engine2.downloadNow(context, str, str4, mode2, quality, audioFormat, bitrate, z, queuePick != null ? queuePick.getFormatId() : null, z2, new Function1<JSONObject, Unit>() { // from class: com.ak.grab.Engine$downloadQueue$1$1$2
                                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                /* JADX WARN: Multi-variable type inference failed */
                                {
                                    super(1);
                                }

                                @Override // kotlin.jvm.functions.Function1
                                public /* bridge */ /* synthetic */ Unit invoke(JSONObject jSONObject) {
                                    invoke2(jSONObject);
                                    return Unit.INSTANCE;
                                }

                                /* JADX WARN: Type inference failed for: r5v1, types: [T, java.lang.Object, java.lang.String] */
                                /* JADX WARN: Type inference failed for: r5v2, types: [T, java.lang.Object, java.lang.String] */
                                /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                                public final void invoke2(JSONObject o) {
                                    Intrinsics.checkNotNullParameter(o, "o");
                                    String strOptString = o.optString("kind");
                                    if (Intrinsics.areEqual(strOptString, "done")) {
                                        booleanRef.element = true;
                                        Ref.ObjectRef<String> objectRef2 = objectRef;
                                        ?? OptString = o.optString(NotificationCompat.CATEGORY_MESSAGE);
                                        Intrinsics.checkNotNullExpressionValue(OptString, "optString(...)");
                                        objectRef2.element = OptString;
                                        return;
                                    }
                                    if (!Intrinsics.areEqual(strOptString, "error")) {
                                        emit.invoke(o);
                                        return;
                                    }
                                    Ref.ObjectRef<String> objectRef3 = objectRef;
                                    ?? OptString2 = o.optString(NotificationCompat.CATEGORY_MESSAGE);
                                    Intrinsics.checkNotNullExpressionValue(OptString2, "optString(...)");
                                    objectRef3.element = OptString2;
                                }
                            });
                            if (booleanRef.element) {
                                i = i5;
                                obj = "done";
                            } else if (queueCanceled || canceled) {
                                i = i5;
                                obj = "canceled";
                            } else {
                                i = i5 + 1;
                                obj = "failed";
                            }
                            i2 = booleanRef.element ? i6 + 1 : i6;
                            function3 = function1;
                            function3.invoke(ev$default(engine2, "queue", (String) objectRef.element, 0.0d, 0L, new JSONObject().put("index", i7).put("state", obj).put("total", urls.size()).put("done", i2).put("failed", i), 12, null));
                        }
                        id = str;
                        ctx = context;
                        picks = map;
                        quality2 = str2;
                        emit = function3;
                        i3 = i4;
                    } catch (Throwable th5) {
                        th = th5;
                        str3 = str;
                        context2 = context;
                        th = th;
                        engine = INSTANCE;
                        inQueue = false;
                        jobs.remove(str3);
                        JobStore.INSTANCE.remove(context2, str3);
                        slots.release();
                        Result.Companion companion4 = Result.INSTANCE;
                        function2 = notify;
                        if (function2 != null) {
                            function2.invoke(engine.summary());
                            unit = Unit.INSTANCE;
                        }
                        Result.m49constructorimpl(unit);
                        throw th;
                    }
                }
                int i8 = i;
                int i9 = i2;
                Function1 function4 = emit;
                Engine engine3 = INSTANCE;
                inQueue = false;
                jobs.remove(str);
                JobStore.INSTANCE.remove(context, str);
                slots.release();
                try {
                    Result.Companion companion5 = Result.INSTANCE;
                    Function1<? super JSONObject, Unit> function5 = notify;
                    if (function5 != null) {
                        function5.invoke(engine3.summary());
                        unit = Unit.INSTANCE;
                    }
                    Result.m49constructorimpl(unit);
                } catch (Throwable th6) {
                    Result.Companion companion6 = Result.INSTANCE;
                    Result.m49constructorimpl(ResultKt.createFailure(th6));
                }
                function4.invoke(ev$default(INSTANCE, "queue_done", QueueText.INSTANCE.summary(i9, i8, queueCanceled), 0.0d, 0L, new JSONObject().put("done", i9).put("failed", i8).put("canceled", queueCanceled), 12, null));
            } catch (Throwable th7) {
                th = th7;
                str3 = id;
                context2 = ctx;
            }
        } catch (InterruptedException unused) {
            jobs.remove(id);
        }
    }

    private final File downloadTo(File target, String link, Function1<? super JSONObject, Unit> out) throws IOException {
        File file;
        FileOutputStream fileOutputStream;
        byte[] bArr;
        long j;
        URLConnection uRLConnectionOpenConnection = new URL(link).openConnection();
        Intrinsics.checkNotNull(uRLConnectionOpenConnection, "null cannot be cast to non-null type java.net.HttpURLConnection");
        HttpURLConnection httpURLConnection = (HttpURLConnection) uRLConnectionOpenConnection;
        httpURLConnection.setConnectTimeout(15000);
        httpURLConnection.setReadTimeout(30000);
        httpURLConnection.setRequestProperty("User-Agent", "Mozilla/5.0 (Linux; Android 13) AKGrab");
        try {
            int responseCode = httpURLConnection.getResponseCode();
            if (200 > responseCode || responseCode >= 300) {
                out.invoke(ev$default(this, "log", "tiktok api: media answered " + httpURLConnection.getResponseCode(), 0.0d, 0L, null, 28, null));
                httpURLConnection.disconnect();
                return null;
            }
            long contentLengthLong = httpURLConnection.getContentLengthLong();
            InputStream inputStream = httpURLConnection.getInputStream();
            try {
                InputStream inputStream2 = inputStream;
                FileOutputStream fileOutputStream2 = new FileOutputStream(target);
                try {
                    FileOutputStream fileOutputStream3 = fileOutputStream2;
                    byte[] bArr2 = new byte[65536];
                    double d = -1.0d;
                    long j2 = 0;
                    while (true) {
                        int i = inputStream2.read(bArr2);
                        if (i <= 0) {
                            break;
                        }
                        fileOutputStream3.write(bArr2, 0, i);
                        long j3 = ((long) i) + j2;
                        if (contentLengthLong > 0) {
                            fileOutputStream = fileOutputStream3;
                            bArr = bArr2;
                            j = j3;
                            double d2 = (j3 * 100.0d) / contentLengthLong;
                            if (d2 - d >= 2.0d) {
                                out.invoke(ev$default(INSTANCE, NotificationCompat.CATEGORY_PROGRESS, "Downloading", d2, 0L, null, 24, null));
                                d = d2;
                                bArr2 = bArr;
                                j2 = j;
                                fileOutputStream3 = fileOutputStream;
                            }
                        } else {
                            fileOutputStream = fileOutputStream3;
                            bArr = bArr2;
                            j = j3;
                        }
                        fileOutputStream3 = fileOutputStream;
                        bArr2 = bArr;
                        j2 = j;
                        try {
                            throw th;
                        } catch (Throwable th) {
                            CloseableKt.closeFinally(inputStream, th);
                            throw th;
                        }
                    }
                    Unit unit = Unit.INSTANCE;
                    CloseableKt.closeFinally(fileOutputStream2, null);
                    Unit unit2 = Unit.INSTANCE;
                    CloseableKt.closeFinally(inputStream, null);
                    if (target.length() > 0) {
                        file = target;
                    } else {
                        target.delete();
                        file = null;
                    }
                    httpURLConnection.disconnect();
                    return file;
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        CloseableKt.closeFinally(fileOutputStream2, th2);
                        throw th3;
                    }
                }
            } catch (Throwable th4) {
                throw th4;
            }
        } catch (Throwable th5) {
            try {
                String message = th5.getMessage();
                if (message == null) {
                    message = th5.toString();
                }
                out.invoke(ev$default(this, "log", "tiktok api download failed: " + message, 0.0d, 0L, null, 28, null));
                try {
                    Result.Companion companion = Result.INSTANCE;
                    Result.m49constructorimpl(Boolean.valueOf(target.delete()));
                } catch (Throwable th6) {
                    Result.Companion companion2 = Result.INSTANCE;
                    Result.m49constructorimpl(ResultKt.createFailure(th6));
                }
                httpURLConnection.disconnect();
                return null;
            } catch (Throwable th7) {
                httpURLConnection.disconnect();
                throw th7;
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:113:0x031e  */
    /* JADX WARN: Code duplicated, block: B:160:0x02ab A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:44:0x0163  */
    /* JADX WARN: Code duplicated, block: B:49:0x0171  */
    /* JADX WARN: Code duplicated, block: B:99:0x02a4  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r15v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r15v10 */
    /* JADX WARN: Type inference failed for: r15v11 */
    /* JADX WARN: Type inference failed for: r15v2 */
    /* JADX WARN: Type inference failed for: r15v3, types: [boolean] */
    /* JADX WARN: Type inference failed for: r15v4 */
    /* JADX WARN: Type inference failed for: r15v5 */
    /* JADX WARN: Type inference failed for: r15v6 */
    /* JADX WARN: Type inference failed for: r15v7 */
    /* JADX WARN: Type inference failed for: r15v9 */
    private final Cut enforceCut(Context app, File file, int from, int to, Function1<? super JSONObject, Unit> out) {
        String str;
        String str2;
        File file2;
        File file3;
        File file4;
        double d;
        boolean zEnforceCut$run;
        File file5;
        Ffmpeg ffmpeg;
        double dMediaSeconds;
        double d2;
        File file6;
        boolean z;
        ?? r15 = "format(...)";
        if (from <= 0 && to <= 0) {
            return new Cut(file, false);
        }
        if (!file.exists() || file.length() == 0) {
            return new Cut(file, false);
        }
        Ffmpeg ffmpeg2 = ffmpeg(app);
        if (ffmpeg2 == null) {
            out.invoke(ev$default(this, "log", "cut: the converter did not start, keeping the full file", 0.0d, 0L, null, 28, null));
            return new Cut(file, false);
        }
        double d3 = to > from ? to - from : 0.0d;
        double dMediaSeconds2 = mediaSeconds(ffmpeg2, file);
        if (d3 > 0.0d && dMediaSeconds2 > 0.0d && dMediaSeconds2 <= d3 + 2.0d) {
            out.invoke(ev$default(this, "log", "cut: file is already " + ((int) dMediaSeconds2) + "s, nothing to trim", 0.0d, 0L, null, 28, null));
            return new Cut(file, false);
        }
        String extension = FilesKt.getExtension(file);
        if (extension.length() <= 0) {
            extension = null;
        }
        String str3 = extension;
        try {
            try {
                try {
                    if (str3 != null) {
                        str = "cut: copy gave ";
                        str2 = "." + str3;
                        if (str2 == null) {
                        }
                        String str4 = str2;
                        file2 = new File(file.getParentFile(), FilesKt.getNameWithoutExtension(file) + ".cut" + str4);
                        d = d3;
                        String str5 = str;
                        out.invoke(ev$default(this, "log", "cut: trimming " + ((int) dMediaSeconds2) + "s to " + ((int) d3) + "s with ffmpeg", 0.0d, 0L, null, 28, null));
                        zEnforceCut$run = enforceCut$run(ffmpeg2, from, file, d, file2, app, true);
                        if (zEnforceCut$run) {
                            file5 = file2;
                            ffmpeg = ffmpeg2;
                            try {
                                dMediaSeconds = mediaSeconds(ffmpeg, file5);
                            } catch (Throwable th) {
                                th = th;
                                file3 = file5;
                                file4 = file;
                                r15 = 0;
                                Log.w(TAG, "cut failed", th);
                                Result.Companion companion = Result.INSTANCE;
                                Result.m49constructorimpl(Boolean.valueOf(file3.delete()));
                                return new Cut(file4, r15);
                            }
                        } else {
                            file5 = file2;
                            ffmpeg = ffmpeg2;
                            dMediaSeconds = 0.0d;
                        }
                        if (zEnforceCut$run || d3 <= 0.0d || dMediaSeconds <= 0.0d) {
                            d2 = dMediaSeconds;
                            file6 = file5;
                            z = zEnforceCut$run;
                        } else {
                            try {
                                if (Math.abs(dMediaSeconds - d) > 0.75d) {
                                    d2 = dMediaSeconds;
                                    File file7 = file5;
                                    Ffmpeg ffmpeg3 = ffmpeg;
                                    try {
                                        out.invoke(ev$default(this, "log", str5 + ((int) dMediaSeconds) + "s, re-cutting exactly", 0.0d, 0L, null, 28, null));
                                        File file8 = new File(file.getParentFile(), FilesKt.getNameWithoutExtension(file) + ".cutkeep" + str4);
                                        try {
                                            Result.Companion companion2 = Result.INSTANCE;
                                            Engine engine = this;
                                            file8.delete();
                                            Result.m49constructorimpl(FilesKt.copyTo$default(file7, file8, false, 0, 6, null));
                                        } catch (Throwable th2) {
                                            Result.Companion companion3 = Result.INSTANCE;
                                            Result.m49constructorimpl(ResultKt.createFailure(th2));
                                        }
                                        if (enforceCut$run(ffmpeg3, from, file, d, file7, app, false)) {
                                            try {
                                                double dMediaSeconds3 = mediaSeconds(ffmpeg3, file7);
                                                try {
                                                    Result.Companion companion4 = Result.INSTANCE;
                                                    Engine engine2 = this;
                                                    Result.m49constructorimpl(Boolean.valueOf(file8.delete()));
                                                } catch (Throwable th3) {
                                                    Result.Companion companion5 = Result.INSTANCE;
                                                    Result.m49constructorimpl(ResultKt.createFailure(th3));
                                                }
                                                d2 = dMediaSeconds3;
                                                file6 = file7;
                                            } catch (Throwable th4) {
                                                th = th4;
                                                file3 = file7;
                                                file4 = file;
                                                r15 = 0;
                                            }
                                        } else {
                                            try {
                                                if (!file8.exists() || file8.length() <= 0) {
                                                    file6 = file7;
                                                    z = false;
                                                } else {
                                                    try {
                                                        Result.Companion companion6 = Result.INSTANCE;
                                                        Engine engine3 = this;
                                                        file7.delete();
                                                        Result.m49constructorimpl(Boolean.valueOf(file8.renameTo(file7)));
                                                    } catch (Throwable th5) {
                                                        Result.Companion companion7 = Result.INSTANCE;
                                                        Result.m49constructorimpl(ResultKt.createFailure(th5));
                                                    }
                                                    file6 = file7;
                                                    try {
                                                        out.invoke(ev$default(this, "log", "cut: exact re-cut failed, keeping the copy result", 0.0d, 0L, null, 28, null));
                                                    } catch (Throwable th6) {
                                                        th = th6;
                                                        file4 = file;
                                                        file3 = file6;
                                                        r15 = 0;
                                                    }
                                                }
                                            } catch (Throwable th7) {
                                                th = th7;
                                                file6 = file7;
                                                file4 = file;
                                                file3 = file6;
                                                r15 = 0;
                                                Log.w(TAG, "cut failed", th);
                                                Result.Companion companion8 = Result.INSTANCE;
                                                Result.m49constructorimpl(Boolean.valueOf(file3.delete()));
                                                return new Cut(file4, r15);
                                            }
                                        }
                                    } catch (Throwable th8) {
                                        th = th8;
                                        file6 = file7;
                                        file4 = file;
                                        file3 = file6;
                                        r15 = 0;
                                        Log.w(TAG, "cut failed", th);
                                        Result.Companion companion9 = Result.INSTANCE;
                                        Result.m49constructorimpl(Boolean.valueOf(file3.delete()));
                                        return new Cut(file4, r15);
                                    }
                                } else {
                                    d2 = dMediaSeconds;
                                    file6 = file5;
                                }
                                z = zEnforceCut$run;
                            } catch (Throwable th9) {
                                th = th9;
                                file6 = file5;
                            }
                        }
                        if (!z) {
                            try {
                                StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
                                Object[] objArr = new Object[1];
                                try {
                                    objArr[0] = Double.valueOf(d2);
                                    String str6 = String.format("%.1f", Arrays.copyOf(objArr, 1));
                                    Intrinsics.checkNotNullExpressionValue(str6, "format(...)");
                                    StringCompanionObject stringCompanionObject2 = StringCompanionObject.INSTANCE;
                                    String str7 = String.format("%.1f", Arrays.copyOf(new Object[]{Double.valueOf(d)}, 1));
                                    Intrinsics.checkNotNullExpressionValue(str7, "format(...)");
                                    out.invoke(ev$default(this, "log", "cut: result is " + str6 + "s of " + str7 + "s", 0.0d, 0L, null, 28, null));
                                    file.delete();
                                    return new Cut(file6, true);
                                } catch (Throwable th10) {
                                    th = th10;
                                    r15 = 0;
                                    file4 = file;
                                    file3 = file6;
                                    Log.w(TAG, "cut failed", th);
                                    Result.Companion companion10 = Result.INSTANCE;
                                    Result.m49constructorimpl(Boolean.valueOf(file3.delete()));
                                    return new Cut(file4, r15);
                                }
                            } catch (Throwable th11) {
                                th = th11;
                                r15 = 0;
                            }
                        } else {
                            r15 = 0;
                            r15 = 0;
                            r15 = 0;
                            try {
                                Result.Companion companion11 = Result.INSTANCE;
                                Engine engine4 = this;
                                Result.m49constructorimpl(Boolean.valueOf(file6.delete()));
                            } catch (Throwable th12) {
                                Result.Companion companion12 = Result.INSTANCE;
                                Result.m49constructorimpl(ResultKt.createFailure(th12));
                            }
                            out.invoke(ev$default(this, "log", "cut: ffmpeg could not trim, keeping the full file", 0.0d, 0L, null, 28, null));
                            file4 = file;
                            file3 = file6;
                            try {
                                return new Cut(file4, false);
                            } catch (Throwable th13) {
                                th = th13;
                            }
                        }
                    } else {
                        str = "cut: copy gave ";
                    }
                    if (!z) {
                        r15 = 0;
                        r15 = 0;
                        r15 = 0;
                        Result.Companion companion13 = Result.INSTANCE;
                        Engine engine5 = this;
                        Result.m49constructorimpl(Boolean.valueOf(file6.delete()));
                        out.invoke(ev$default(this, "log", "cut: ffmpeg could not trim, keeping the full file", 0.0d, 0L, null, 28, null));
                        file4 = file;
                        file3 = file6;
                        return new Cut(file4, false);
                    }
                    StringCompanionObject stringCompanionObject3 = StringCompanionObject.INSTANCE;
                    Object[] objArr2 = new Object[1];
                    objArr2[0] = Double.valueOf(d2);
                    String str8 = String.format("%.1f", Arrays.copyOf(objArr2, 1));
                    Intrinsics.checkNotNullExpressionValue(str8, "format(...)");
                    StringCompanionObject stringCompanionObject4 = StringCompanionObject.INSTANCE;
                    String str9 = String.format("%.1f", Arrays.copyOf(new Object[]{Double.valueOf(d)}, 1));
                    Intrinsics.checkNotNullExpressionValue(str9, "format(...)");
                    out.invoke(ev$default(this, "log", "cut: result is " + str8 + "s of " + str9 + "s", 0.0d, 0L, null, 28, null));
                    file.delete();
                    return new Cut(file6, true);
                } catch (Throwable th14) {
                    th = th14;
                    file4 = file;
                    file3 = file6;
                }
                out.invoke(ev$default(this, "log", "cut: trimming " + ((int) dMediaSeconds2) + "s to " + ((int) d3) + "s with ffmpeg", 0.0d, 0L, null, 28, null));
                zEnforceCut$run = enforceCut$run(ffmpeg2, from, file, d, file2, app, true);
                if (zEnforceCut$run) {
                    file5 = file2;
                    ffmpeg = ffmpeg2;
                    dMediaSeconds = mediaSeconds(ffmpeg, file5);
                } else {
                    file5 = file2;
                    ffmpeg = ffmpeg2;
                    dMediaSeconds = 0.0d;
                }
                if (zEnforceCut$run) {
                    d2 = dMediaSeconds;
                    file6 = file5;
                    z = zEnforceCut$run;
                } else {
                    d2 = dMediaSeconds;
                    file6 = file5;
                    z = zEnforceCut$run;
                }
            } catch (Throwable th15) {
                th = th15;
                file3 = file2;
            }
            d = d3;
            String str10 = str;
        } catch (Throwable th16) {
            th = th16;
            file3 = file2;
        }
        str2 = "";
        String str11 = str2;
        file2 = new File(file.getParentFile(), FilesKt.getNameWithoutExtension(file) + ".cut" + str11);
        Log.w(TAG, "cut failed", th);
        try {
            Result.Companion companion14 = Result.INSTANCE;
            Result.m49constructorimpl(Boolean.valueOf(file3.delete()));
        } catch (Throwable th17) {
            Result.Companion companion15 = Result.INSTANCE;
            Result.m49constructorimpl(ResultKt.createFailure(th17));
        }
        return new Cut(file4, r15);
    }

    private static final boolean enforceCut$run(Ffmpeg ffmpeg, int i, File file, double d, File file2, Context context, boolean z) throws IOException {
        try {
            Result.Companion companion = Result.INSTANCE;
            Result.m49constructorimpl(Boolean.valueOf(file2.delete()));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m49constructorimpl(ResultKt.createFailure(th));
        }
        ArrayList arrayList = new ArrayList();
        arrayList.add(ffmpeg.getExe().getAbsolutePath());
        arrayList.add("-y");
        if (i > 0) {
            arrayList.add("-ss");
            arrayList.add(String.valueOf(i));
        }
        arrayList.add("-i");
        arrayList.add(file.getAbsolutePath());
        if (d > 0.0d) {
            arrayList.add("-t");
            arrayList.add(String.valueOf((int) d));
        }
        if (z) {
            arrayList.add("-c");
            arrayList.add("copy");
            arrayList.add("-avoid_negative_ts");
            arrayList.add("make_zero");
        } else {
            arrayList.add("-c:v");
            arrayList.add("libx264");
            arrayList.add("-preset");
            arrayList.add("veryfast");
            arrayList.add("-crf");
            arrayList.add("23");
            arrayList.add("-c:a");
            arrayList.add("aac");
            arrayList.add("-b:a");
            arrayList.add("160k");
        }
        arrayList.add(file2.getAbsolutePath());
        Engine engine = INSTANCE;
        List<String> listDrop = CollectionsKt.drop(arrayList, 1);
        File cacheDir = context.getCacheDir();
        Intrinsics.checkNotNullExpressionValue(cacheDir, "getCacheDir(...)");
        Process processStart = engine.ffRun(ffmpeg, listDrop, cacheDir).start();
        InputStream inputStream = processStart.getInputStream();
        Intrinsics.checkNotNullExpressionValue(inputStream, "getInputStream(...)");
        Reader inputStreamReader = new InputStreamReader(inputStream, Charsets.UTF_8);
        BufferedReader bufferedReader = inputStreamReader instanceof BufferedReader ? (BufferedReader) inputStreamReader : new BufferedReader(inputStreamReader, 8192);
        try {
            TextStreamsKt.readText(bufferedReader);
            CloseableKt.closeFinally(bufferedReader, null);
            return processStart.waitFor() == 0 && file2.exists() && file2.length() > 0;
        } catch (Throwable th2) {
            try {
                throw th2;
            } catch (Throwable th3) {
                CloseableKt.closeFinally(bufferedReader, th2);
                throw th3;
            }
        }
    }

    private final File ensureFfLibs(Context app) {
        Object obj;
        File next;
        Object objM49constructorimpl;
        String[] list;
        Iterator<File> it = FilesKt.walkTopDown(new File(app.getNoBackupFilesDir(), YoutubeDL.baseName)).iterator();
        loop0: while (true) {
            obj = null;
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
            File file = next;
            if (file.isDirectory() && Intrinsics.areEqual(file.getName(), "lib")) {
                File parentFile = file.getParentFile();
                if (Intrinsics.areEqual(parentFile != null ? parentFile.getName() : null, "usr") && (list = file.list()) != null) {
                    Intrinsics.checkNotNull(list);
                    for (String str : list) {
                        Intrinsics.checkNotNull(str);
                        if (StringsKt.startsWith$default(str, "libavcodec", false, 2, (Object) null)) {
                            break loop0;
                        }
                    }
                }
            }
        }
        File file2 = next;
        if (file2 != null) {
            return file2;
        }
        File file3 = new File(app.getApplicationInfo().nativeLibraryDir, "libffmpeg.zip.so");
        if (!file3.isFile()) {
            return null;
        }
        File file4 = new File(app.getFilesDir(), "fflibs");
        try {
            Result.Companion companion = Result.INSTANCE;
            Engine engine = this;
            file4.mkdirs();
            ZipInputStream zipInputStream = new ZipInputStream(new BufferedInputStream(new FileInputStream(file3)));
            try {
                ZipInputStream zipInputStream2 = zipInputStream;
                for (ZipEntry nextEntry = zipInputStream2.getNextEntry(); nextEntry != null; nextEntry = zipInputStream2.getNextEntry()) {
                    File file5 = new File(file4, nextEntry.getName());
                    if (nextEntry.isDirectory()) {
                        file5.mkdirs();
                    } else {
                        File parentFile2 = file5.getParentFile();
                        if (parentFile2 != null) {
                            parentFile2.mkdirs();
                        }
                        FileOutputStream fileOutputStream = new FileOutputStream(file5);
                        try {
                            ByteStreamsKt.copyTo$default(zipInputStream2, fileOutputStream, 0, 2, null);
                            CloseableKt.closeFinally(fileOutputStream, null);
                        } catch (Throwable th) {
                            try {
                                throw th;
                            } catch (Throwable th2) {
                                CloseableKt.closeFinally(fileOutputStream, th);
                                throw th2;
                            }
                        }
                    }
                }
                Unit unit = Unit.INSTANCE;
                CloseableKt.closeFinally(zipInputStream, null);
                fixSymlinks(file4);
                File file6 = new File(file4, "usr/lib");
                if (!file6.isDirectory()) {
                    file6 = null;
                }
                objM49constructorimpl = Result.m49constructorimpl(file6);
                Throwable thM52exceptionOrNullimpl = Result.m52exceptionOrNullimpl(objM49constructorimpl);
                if (thM52exceptionOrNullimpl == null) {
                    obj = objM49constructorimpl;
                } else {
                    Log.w(TAG, "ffmpeg: could not unpack the codec libraries", thM52exceptionOrNullimpl);
                }
                return (File) obj;
            } catch (Throwable th3) {
                try {
                    throw th3;
                } catch (Throwable th4) {
                    CloseableKt.closeFinally(zipInputStream, th3);
                    throw th4;
                }
            }
        } catch (Throwable th5) {
            Result.Companion companion2 = Result.INSTANCE;
            objM49constructorimpl = Result.m49constructorimpl(ResultKt.createFailure(th5));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final JSONObject ev(String kind, String msg, double p, long eta, JSONObject extra) throws JSONException {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("kind", kind);
        if (msg.length() > 0) {
            jSONObject.put(NotificationCompat.CATEGORY_MESSAGE, msg);
        }
        if (p >= 0.0d) {
            jSONObject.put(NotificationCompat.CATEGORY_PROGRESS, p);
        }
        if (eta >= 0) {
            jSONObject.put("eta", eta);
        }
        if (extra != null) {
            jSONObject.put("data", extra);
        }
        return jSONObject;
    }

    static /* synthetic */ JSONObject ev$default(Engine engine, String str, String str2, double d, long j, JSONObject jSONObject, int i, Object obj) throws JSONException {
        return engine.ev(str, (i & 2) != 0 ? "" : str2, (i & 4) != 0 ? -1.0d : d, (i & 8) != 0 ? -1L : j, (i & 16) != 0 ? null : jSONObject);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void extractAudio$lambda$89(Context ctx, Function1 emit, String uri, String bitrate) {
        Object objM49constructorimpl;
        String name;
        String name2;
        String string;
        Intrinsics.checkNotNullParameter(ctx, "$ctx");
        Intrinsics.checkNotNullParameter(emit, "$emit");
        Intrinsics.checkNotNullParameter(uri, "$uri");
        Intrinsics.checkNotNullParameter(bitrate, "$bitrate");
        try {
            Engine engine = INSTANCE;
            if (!engine.init(ctx)) {
                emit.invoke(ev$default(engine, "mp3_error", "The engine did not start. Try again.", 0.0d, 0L, null, 28, null));
                return;
            }
            Context applicationContext = ctx.getApplicationContext();
            File fileLocalFileOf = engine.localFileOf(ctx, uri);
            if (fileLocalFileOf != null && fileLocalFileOf.exists() && fileLocalFileOf.length() != 0) {
                Intrinsics.checkNotNull(applicationContext);
                Ffmpeg ffmpeg = engine.ffmpeg(applicationContext);
                if (ffmpeg == null) {
                    String str = ffProbeError;
                    if (str == null) {
                        str = "the converter is not in this build";
                    }
                    emit.invoke(ev$default(engine, "mp3_error", "MP3 needs the converter, and " + str + ". Your file still plays: use Share or Open.", 0.0d, 0L, new JSONObject().put("why", str).put("fallback", true), 12, null));
                    return;
                }
                Object obj = null;
                File externalFilesDir = applicationContext.getExternalFilesDir(null);
                if (externalFilesDir == null) {
                    externalFilesDir = applicationContext.getFilesDir();
                }
                File file = new File(externalFilesDir, "dl");
                file.mkdirs();
                String strTake = StringsKt.take(FilesKt.getNameWithoutExtension(fileLocalFileOf), 90);
                if (StringsKt.isBlank(strTake)) {
                    strTake = "audio";
                }
                String str2 = strTake;
                File file2 = new File(file, str2 + ".mp3");
                int i = 2;
                while (file2.exists()) {
                    file2 = new File(file, str2 + " (" + i + ").mp3");
                    i++;
                }
                Engine engine2 = INSTANCE;
                String name3 = fileLocalFileOf.getName();
                Intrinsics.checkNotNullExpressionValue(name3, "getName(...)");
                emit.invoke(ev$default(engine2, "mp3_start", name3, 0.0d, 0L, new JSONObject().put("name", file2.getName()), 12, null));
                List listListOf = CollectionsKt.listOf((Object[]) new String[]{ffmpeg.getExe().getAbsolutePath(), "-y", "-i", fileLocalFileOf.getAbsolutePath(), "-vn", "-acodec", "libmp3lame", "-b:a", AudioQuality.INSTANCE.kbps(bitrate) + "k", "-id3v2_version", "3", file2.getAbsolutePath()});
                double dMediaSeconds = engine2.mediaSeconds(ffmpeg, fileLocalFileOf);
                Process processStart = engine2.ffRun(ffmpeg, CollectionsKt.drop(listListOf, 1), file).start();
                InputStream inputStream = processStart.getInputStream();
                Intrinsics.checkNotNullExpressionValue(inputStream, "getInputStream(...)");
                Reader inputStreamReader = new InputStreamReader(inputStream, Charsets.UTF_8);
                BufferedReader bufferedReader = inputStreamReader instanceof BufferedReader ? (BufferedReader) inputStreamReader : new BufferedReader(inputStreamReader, 8192);
                try {
                    BufferedReader bufferedReader2 = bufferedReader;
                    for (String line = bufferedReader2.readLine(); line != null; line = bufferedReader2.readLine()) {
                        Engine engine3 = INSTANCE;
                        double dTimeSeconds = engine3.timeSeconds(line);
                        if (dTimeSeconds > 0.0d && dMediaSeconds > 0.0d) {
                            emit.invoke(ev$default(engine3, "mp3_progress", "Converting", RangesKt.coerceIn((dTimeSeconds * 100.0d) / dMediaSeconds, 0.0d, 99.0d), 0L, null, 24, null));
                        }
                    }
                    Unit unit = Unit.INSTANCE;
                    CloseableKt.closeFinally(bufferedReader, null);
                    int iWaitFor = processStart.waitFor();
                    if (iWaitFor != 0 || !file2.exists() || file2.length() <= 0) {
                        file2.delete();
                        emit.invoke(ev$default(INSTANCE, "mp3_error", "Could not convert that file. It is still saved and plays: use Share or Open.", 0.0d, 0L, new JSONObject().put("fallback", true).put("code", iWaitFor), 12, null));
                        return;
                    }
                    Engine engine4 = INSTANCE;
                    try {
                        Result.Companion companion = Result.INSTANCE;
                        objM49constructorimpl = Result.m49constructorimpl(engine4.publish(applicationContext, file2));
                    } catch (Throwable th) {
                        Result.Companion companion2 = Result.INSTANCE;
                        objM49constructorimpl = Result.m49constructorimpl(ResultKt.createFailure(th));
                    }
                    if (!Result.m55isFailureimpl(objM49constructorimpl)) {
                        obj = objM49constructorimpl;
                    }
                    SavedFile savedFile = (SavedFile) obj;
                    Engine engine5 = INSTANCE;
                    if (savedFile == null || (name = savedFile.getName()) == null) {
                        name = file2.getName();
                    }
                    String str3 = name;
                    Intrinsics.checkNotNull(str3);
                    JSONObject jSONObject = new JSONObject();
                    if (savedFile == null || (name2 = savedFile.getName()) == null) {
                        name2 = file2.getName();
                    }
                    jSONObject.put("name", name2);
                    if (savedFile == null || (string = savedFile.getUri()) == null) {
                        string = Uri.fromFile(file2).toString();
                        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
                    }
                    jSONObject.put("uri", string);
                    jSONObject.put("size", savedFile != null ? savedFile.getSize() : file2.length());
                    Unit unit2 = Unit.INSTANCE;
                    emit.invoke(ev$default(engine5, "mp3_done", str3, 0.0d, 0L, jSONObject, 12, null));
                    return;
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        CloseableKt.closeFinally(bufferedReader, th2);
                        throw th3;
                    }
                }
            }
            emit.invoke(ev$default(engine, "mp3_error", "That file is no longer on the phone", 0.0d, 0L, null, 28, null));
        } catch (Throwable th4) {
            Log.w(TAG, "mp3 extraction failed", th4);
            Engine engine6 = INSTANCE;
            ErrorText errorText = ErrorText.INSTANCE;
            String message = th4.getMessage();
            if (message == null) {
                message = th4.toString();
            }
            emit.invoke(ev$default(engine6, "mp3_error", errorText.mp3(message), 0.0d, 0L, new JSONObject().put("fallback", true), 12, null));
        }
    }

    private final File fetchDirect(Context app, Direct d) {
        String str = ".mp4";
        try {
            File externalFilesDir = app.getExternalFilesDir(null);
            if (externalFilesDir == null) {
                externalFilesDir = app.getFilesDir();
            }
            File file = new File(externalFilesDir, "dl");
            file.mkdirs();
            String string = StringsKt.trim((CharSequence) new Regex("[^A-Za-z0-9 ._-]").replace(d.getTitle(), "_")).toString();
            if (StringsKt.isBlank(string)) {
                string = "pin";
            }
            String strTake = StringsKt.take(string, 60);
            if (!StringsKt.contains$default((CharSequence) d.getUrl(), (CharSequence) ".mp4", false, 2, (Object) null)) {
                str = ".jpg";
            }
            File file2 = new File(file, strTake + str);
            URLConnection uRLConnectionOpenConnection = new URL(d.getUrl()).openConnection();
            Intrinsics.checkNotNull(uRLConnectionOpenConnection, "null cannot be cast to non-null type java.net.HttpURLConnection");
            HttpURLConnection httpURLConnection = (HttpURLConnection) uRLConnectionOpenConnection;
            httpURLConnection.setInstanceFollowRedirects(true);
            httpURLConnection.setConnectTimeout(12000);
            httpURLConnection.setReadTimeout(30000);
            httpURLConnection.setRequestProperty("User-Agent", "Mozilla/5.0 (Linux; Android 13)");
            InputStream inputStream = httpURLConnection.getInputStream();
            try {
                InputStream inputStream2 = inputStream;
                FileOutputStream fileOutputStream = new FileOutputStream(file2);
                try {
                    Intrinsics.checkNotNull(inputStream2);
                    ByteStreamsKt.copyTo$default(inputStream2, fileOutputStream, 0, 2, null);
                    CloseableKt.closeFinally(fileOutputStream, null);
                    CloseableKt.closeFinally(inputStream, null);
                    httpURLConnection.disconnect();
                    if (file2.length() > 0) {
                        return file2;
                    }
                    return null;
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(fileOutputStream, th);
                        throw th2;
                    }
                }
            } catch (Throwable th3) {
                try {
                    throw th3;
                } catch (Throwable th4) {
                    CloseableKt.closeFinally(inputStream, th3);
                    throw th4;
                }
            }
        } catch (Throwable th5) {
            Log.w(TAG, "direct fetch failed", th5);
            return null;
        }
    }

    private final ProcessBuilder ffRun(Ffmpeg f, List<String> args, File work) {
        ArrayList arrayList = new ArrayList(args.size() + 1);
        arrayList.add(f.getExe().getAbsolutePath());
        arrayList.addAll(args);
        ProcessBuilder processBuilderRedirectErrorStream = new ProcessBuilder(arrayList).redirectErrorStream(true);
        Map<String, String> mapEnvironment = processBuilderRedirectErrorStream.environment();
        File libDir = f.getLibDir();
        if (libDir != null) {
            Intrinsics.checkNotNull(mapEnvironment);
            mapEnvironment.put("LD_LIBRARY_PATH", libDir.getAbsolutePath());
        }
        Intrinsics.checkNotNull(mapEnvironment);
        mapEnvironment.put("TMPDIR", work.getAbsolutePath());
        processBuilderRedirectErrorStream.directory(work);
        Intrinsics.checkNotNull(processBuilderRedirectErrorStream);
        return processBuilderRedirectErrorStream;
    }

    private final Ffmpeg ffmpeg(Context app) {
        Object next;
        Object objM49constructorimpl;
        File next2;
        Ffmpeg ffmpeg = ffCache;
        if (ffmpeg != null && ffmpeg.getExe().exists()) {
            return ffmpeg;
        }
        if (ffProbeDone) {
            return ffCache;
        }
        synchronized (this) {
            if (ffProbeDone) {
                return ffCache;
            }
            boolean z = true;
            ffProbeDone = true;
            File file = new File(app.getApplicationInfo().nativeLibraryDir);
            Iterator it = CollectionsKt.listOf((Object[]) new File[]{new File(file, "libffmpeg.so"), new File(file, "ffmpeg")}).iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!((File) next).isFile());
            File file2 = (File) next;
            if (file2 == null) {
                Iterator<File> it2 = FilesKt.walkTopDown(new File(app.getNoBackupFilesDir(), YoutubeDL.baseName)).iterator();
                while (true) {
                    if (!it2.hasNext()) {
                        next2 = null;
                        break;
                    }
                    next2 = it2.next();
                    File file3 = next2;
                    if (file3.isFile() && Intrinsics.areEqual(file3.getName(), "ffmpeg")) {
                        break;
                    }
                }
                file2 = next2;
            }
            if (file2 == null) {
                ffProbeError = "the converter is not in this build";
                Log.w(TAG, "ffmpeg: no binary in " + file.getAbsolutePath());
                return null;
            }
            Engine engine = INSTANCE;
            File fileEnsureFfLibs = engine.ensureFfLibs(app);
            Ffmpeg ffmpeg2 = new Ffmpeg(file2, fileEnsureFfLibs);
            try {
                Result.Companion companion = Result.INSTANCE;
                List<String> listListOf = CollectionsKt.listOf("-version");
                File cacheDir = app.getCacheDir();
                Intrinsics.checkNotNullExpressionValue(cacheDir, "getCacheDir(...)");
                Process processStart = engine.ffRun(ffmpeg2, listListOf, cacheDir).start();
                InputStream inputStream = processStart.getInputStream();
                Intrinsics.checkNotNullExpressionValue(inputStream, "getInputStream(...)");
                Reader inputStreamReader = new InputStreamReader(inputStream, Charsets.UTF_8);
                BufferedReader bufferedReader = inputStreamReader instanceof BufferedReader ? (BufferedReader) inputStreamReader : new BufferedReader(inputStreamReader, 8192);
                try {
                    String text = TextStreamsKt.readText(bufferedReader);
                    CloseableKt.closeFinally(bufferedReader, null);
                    if (processStart.waitFor() != 0 || !StringsKt.contains$default((CharSequence) text, (CharSequence) "ffmpeg version", false, 2, (Object) null)) {
                        z = false;
                    }
                    objM49constructorimpl = Result.m49constructorimpl(Boolean.valueOf(z));
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(bufferedReader, th);
                        throw th2;
                    }
                }
            } catch (Throwable th3) {
                Result.Companion companion2 = Result.INSTANCE;
                objM49constructorimpl = Result.m49constructorimpl(ResultKt.createFailure(th3));
            }
            if (Result.m55isFailureimpl(objM49constructorimpl)) {
                objM49constructorimpl = false;
            }
            if (((Boolean) objM49constructorimpl).booleanValue()) {
                ffProbeError = null;
                ffCache = ffmpeg2;
                return ffmpeg2;
            }
            ffProbeError = "the converter did not start on this phone";
            String absolutePath = file2.getAbsolutePath();
            String absolutePath2 = fileEnsureFfLibs != null ? fileEnsureFfLibs.getAbsolutePath() : null;
            if (absolutePath2 == null) {
                absolutePath2 = "none";
            } else {
                Intrinsics.checkNotNull(absolutePath2);
            }
            Log.w(TAG, "ffmpeg: did not run from " + absolutePath + " libs=" + absolutePath2);
            return null;
        }
    }

    private final void fixSymlinks(File root) {
        Object objM49constructorimpl;
        Object objM49constructorimpl2;
        for (File file : FilesKt.walkTopDown(root)) {
            if (file.isFile() && file.length() <= 256) {
                boolean z = true;
                try {
                    Result.Companion companion = Result.INSTANCE;
                    objM49constructorimpl = Result.m49constructorimpl(StringsKt.trim((CharSequence) FilesKt.readText$default(file, null, 1, null)).toString());
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    objM49constructorimpl = Result.m49constructorimpl(ResultKt.createFailure(th));
                }
                if (Result.m55isFailureimpl(objM49constructorimpl)) {
                    objM49constructorimpl = null;
                }
                String str = (String) objM49constructorimpl;
                if (str != null) {
                    String str2 = str;
                    if (str2.length() != 0 && !StringsKt.contains$default((CharSequence) str2, '\n', false, 2, (Object) null)) {
                        File file2 = new File(file.getParentFile(), str);
                        if (file2.isFile() && !Intrinsics.areEqual(file2.getAbsolutePath(), file.getAbsolutePath())) {
                            String name = file.getName();
                            try {
                                Result.Companion companion3 = Result.INSTANCE;
                                file.delete();
                                if (new ProcessBuilder("ln", "-s", str, name).directory(file.getParentFile()).start().waitFor() != 0 || !file.exists()) {
                                    z = false;
                                }
                                objM49constructorimpl2 = Result.m49constructorimpl(Boolean.valueOf(z));
                            } catch (Throwable th2) {
                                Result.Companion companion4 = Result.INSTANCE;
                                objM49constructorimpl2 = Result.m49constructorimpl(ResultKt.createFailure(th2));
                            }
                            if (Result.m55isFailureimpl(objM49constructorimpl2)) {
                                objM49constructorimpl2 = false;
                            }
                            if (!((Boolean) objM49constructorimpl2).booleanValue()) {
                                try {
                                    Result.Companion companion5 = Result.INSTANCE;
                                    file.delete();
                                    Result.m49constructorimpl(FilesKt.copyTo$default(file2, file, false, 0, 6, null));
                                } catch (Throwable th3) {
                                    Result.Companion companion6 = Result.INSTANCE;
                                    Result.m49constructorimpl(ResultKt.createFailure(th3));
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    private final String folderFor(String mime) {
        return Folders.INSTANCE.relativeFor(mime);
    }

    private final String friendly(String raw) {
        return ErrorText.INSTANCE.of(raw);
    }

    private final String fullUrl(String u) {
        return StringsKt.startsWith$default(u, ProxyConfig.MATCH_HTTP, false, 2, (Object) null) ? u : "https://www.tikwm.com" + u;
    }

    private final boolean hasAudio(File file) {
        try {
            FileInputStream fileInputStream = new FileInputStream(file);
            try {
                FileInputStream fileInputStream2 = fileInputStream;
                byte[] bArr = new byte[65536];
                List listListOf = CollectionsKt.listOf((Object[]) new String[]{"soun", "mp4a", "A_OPUS", "A_VORBIS", "OpusHead", "mp3"});
                int i = 0;
                for (int i2 = fileInputStream2.read(bArr); i2 > 0 && i < 4194304; i2 = fileInputStream2.read(bArr)) {
                    String str = new String(bArr, 0, i2, Charsets.ISO_8859_1);
                    List list = listListOf;
                    if (!(list instanceof Collection) || !list.isEmpty()) {
                        Iterator it = list.iterator();
                        while (it.hasNext()) {
                            if (StringsKt.contains$default((CharSequence) str, (CharSequence) it.next(), false, 2, (Object) null)) {
                                CloseableKt.closeFinally(fileInputStream, null);
                                return true;
                            }
                        }
                    }
                    i += i2;
                }
                CloseableKt.closeFinally(fileInputStream, null);
                return false;
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(fileInputStream, th);
                    throw th2;
                }
            }
        } catch (Throwable unused) {
            return true;
        }
    }

    private final Pair<Integer, String> hop(String url) throws IOException {
        URLConnection uRLConnectionOpenConnection = new URL(url).openConnection();
        Intrinsics.checkNotNull(uRLConnectionOpenConnection, "null cannot be cast to non-null type java.net.HttpURLConnection");
        HttpURLConnection httpURLConnection = (HttpURLConnection) uRLConnectionOpenConnection;
        httpURLConnection.setInstanceFollowRedirects(false);
        httpURLConnection.setConnectTimeout(8000);
        httpURLConnection.setReadTimeout(8000);
        httpURLConnection.setRequestMethod("GET");
        httpURLConnection.setRequestProperty("User-Agent", "Mozilla/5.0 (Linux; Android 13) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0 Mobile Safari/537.36");
        int responseCode = httpURLConnection.getResponseCode();
        String headerField = httpURLConnection.getHeaderField("Location");
        httpURLConnection.disconnect();
        return TuplesKt.to(Integer.valueOf(responseCode), headerField);
    }

    private final String httpGet(String link) throws IOException {
        URLConnection uRLConnectionOpenConnection = new URL(link).openConnection();
        Intrinsics.checkNotNull(uRLConnectionOpenConnection, "null cannot be cast to non-null type java.net.HttpURLConnection");
        HttpURLConnection httpURLConnection = (HttpURLConnection) uRLConnectionOpenConnection;
        httpURLConnection.setConnectTimeout(15000);
        httpURLConnection.setReadTimeout(25000);
        httpURLConnection.setRequestProperty("User-Agent", "Mozilla/5.0 (Linux; Android 13) AKGrab");
        httpURLConnection.setRequestProperty("Accept", "application/json");
        try {
            int responseCode = httpURLConnection.getResponseCode();
            String str = null;
            if (200 <= responseCode && responseCode < 300) {
                InputStream inputStream = httpURLConnection.getInputStream();
                Intrinsics.checkNotNullExpressionValue(inputStream, "getInputStream(...)");
                Reader inputStreamReader = new InputStreamReader(inputStream, Charsets.UTF_8);
                BufferedReader bufferedReader = inputStreamReader instanceof BufferedReader ? (BufferedReader) inputStreamReader : new BufferedReader(inputStreamReader, 8192);
                try {
                    String text = TextStreamsKt.readText(bufferedReader);
                    CloseableKt.closeFinally(bufferedReader, null);
                    str = text;
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(bufferedReader, th);
                        throw th2;
                    }
                }
            }
            httpURLConnection.disconnect();
            return str;
        } catch (Throwable th3) {
            httpURLConnection.disconnect();
            throw th3;
        }
    }

    private final String httpGet(String url, String agent) {
        try {
            URLConnection uRLConnectionOpenConnection = new URL(url).openConnection();
            Intrinsics.checkNotNull(uRLConnectionOpenConnection, "null cannot be cast to non-null type java.net.HttpURLConnection");
            HttpURLConnection httpURLConnection = (HttpURLConnection) uRLConnectionOpenConnection;
            httpURLConnection.setInstanceFollowRedirects(true);
            httpURLConnection.setConnectTimeout(10000);
            httpURLConnection.setReadTimeout(15000);
            httpURLConnection.setRequestMethod("GET");
            httpURLConnection.setRequestProperty("User-Agent", agent);
            httpURLConnection.setRequestProperty("Accept", "text/html,application/xhtml+xml");
            InputStream inputStream = httpURLConnection.getInputStream();
            Intrinsics.checkNotNullExpressionValue(inputStream, "getInputStream(...)");
            Reader inputStreamReader = new InputStreamReader(inputStream, Charsets.UTF_8);
            BufferedReader bufferedReader = inputStreamReader instanceof BufferedReader ? (BufferedReader) inputStreamReader : new BufferedReader(inputStreamReader, 8192);
            try {
                String text = TextStreamsKt.readText(bufferedReader);
                CloseableKt.closeFinally(bufferedReader, null);
                httpURLConnection.disconnect();
                return text;
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(bufferedReader, th);
                    throw th2;
                }
            }
        } catch (Throwable th3) {
            String message = th3.getMessage();
            if (message == null) {
                message = "";
            }
            Log.w(TAG, "page read failed: " + message, th3);
            return null;
        }
    }

    private final boolean isStopped(String jobId) {
        return canceled || stopped.contains(jobId);
    }

    private final boolean isTikTok(String u) {
        return new Regex("(?i)(tiktok\\.com|douyin\\.com)").containsMatchIn(u);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void listSites$lambda$38(Context ctx, Function1 emit) {
        Intrinsics.checkNotNullParameter(ctx, "$ctx");
        Intrinsics.checkNotNullParameter(emit, "$emit");
        try {
            Engine engine = INSTANCE;
            if (!engine.init(ctx)) {
                emit.invoke(ev$default(engine, "sites_error", "Engine failed to start", 0.0d, 0L, null, 28, null));
                return;
            }
            YoutubeDLRequest youtubeDLRequest = new YoutubeDLRequest("https://example.com");
            youtubeDLRequest.addOption("--list-extractors");
            youtubeDLRequest.addOption("--no-warnings");
            List<String> listLines = StringsKt.lines(YoutubeDL.getInstance().execute(youtubeDLRequest, "ak-sites-" + System.currentTimeMillis(), new Function3<Float, Long, String, Unit>() { // from class: com.ak.grab.Engine$listSites$1$res$1
                @Override // kotlin.jvm.functions.Function3
                public /* bridge */ /* synthetic */ Unit invoke(Float f, Long l, String str) {
                    invoke(f.floatValue(), l.longValue(), str);
                    return Unit.INSTANCE;
                }

                public final void invoke(float f, long j, String str) {
                    Intrinsics.checkNotNullParameter(str, "<anonymous parameter 2>");
                }
            }).getOut());
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(listLines, 10));
            Iterator<T> it = listLines.iterator();
            while (it.hasNext()) {
                arrayList.add(StringsKt.trim((CharSequence) it.next()).toString());
            }
            ArrayList arrayList2 = new ArrayList();
            for (Object obj : arrayList) {
                String str = (String) obj;
                if (str.length() > 0 && !StringsKt.startsWith$default(str, "[", false, 2, (Object) null) && SITE_NAME.matches(str)) {
                    arrayList2.add(obj);
                }
            }
            List listDistinct = CollectionsKt.distinct(arrayList2);
            if (listDistinct.isEmpty()) {
                emit.invoke(ev$default(INSTANCE, "sites_error", "The engine returned an empty list", 0.0d, 0L, null, 28, null));
                return;
            }
            JSONArray jSONArray = new JSONArray();
            Iterator it2 = listDistinct.iterator();
            while (it2.hasNext()) {
                jSONArray.put((String) it2.next());
            }
            Settings settings = Settings.INSTANCE;
            String string = jSONArray.toString();
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            settings.setSites(ctx, string);
            emit.invoke(ev$default(INSTANCE, "sites", String.valueOf(listDistinct.size()), 0.0d, 0L, new JSONObject().put("sites", jSONArray), 12, null));
        } catch (Throwable th) {
            Engine engine2 = INSTANCE;
            String message = th.getMessage();
            if (message == null) {
                message = th.toString();
            }
            emit.invoke(ev$default(engine2, "sites_error", engine2.friendly(message), 0.0d, 0L, null, 28, null));
        }
    }

    private final File localFileOf(Context ctx, String uri) {
        Object objM49constructorimpl;
        File file;
        try {
            Result.Companion companion = Result.INSTANCE;
            Engine engine = this;
            if (StringsKt.startsWith$default(uri, "content://", false, 2, (Object) null)) {
                file = new File(ctx.getCacheDir(), "mp3src-" + System.currentTimeMillis() + ".bin");
                InputStream inputStreamOpenInputStream = ctx.getContentResolver().openInputStream(Uri.parse(uri));
                if (inputStreamOpenInputStream != null) {
                    InputStream inputStream = inputStreamOpenInputStream;
                    try {
                        InputStream inputStream2 = inputStream;
                        FileOutputStream fileOutputStream = new FileOutputStream(file);
                        try {
                            Intrinsics.checkNotNull(inputStream2);
                            long jCopyTo$default = ByteStreamsKt.copyTo$default(inputStream2, fileOutputStream, 0, 2, null);
                            CloseableKt.closeFinally(fileOutputStream, null);
                            Long.valueOf(jCopyTo$default);
                            CloseableKt.closeFinally(inputStream, null);
                        } catch (Throwable th) {
                            try {
                                throw th;
                            } catch (Throwable th2) {
                                CloseableKt.closeFinally(fileOutputStream, th);
                                throw th2;
                            }
                        }
                    } catch (Throwable th3) {
                        try {
                            throw th3;
                        } catch (Throwable th4) {
                            CloseableKt.closeFinally(inputStream, th3);
                            throw th4;
                        }
                    }
                }
                if (!file.exists() || file.length() <= 0) {
                    file = null;
                }
            } else {
                String path = Uri.parse(uri).getPath();
                if (path == null) {
                    return null;
                }
                Intrinsics.checkNotNull(path);
                file = new File(path);
            }
            objM49constructorimpl = Result.m49constructorimpl(file);
        } catch (Throwable th5) {
            Result.Companion companion2 = Result.INSTANCE;
            objM49constructorimpl = Result.m49constructorimpl(ResultKt.createFailure(th5));
        }
        return (File) (Result.m55isFailureimpl(objM49constructorimpl) ? null : objM49constructorimpl);
    }

    private final double mediaSeconds(Ffmpeg ff, File input) {
        Object objM49constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            Engine engine = this;
            List<String> listListOf = CollectionsKt.listOf((Object[]) new String[]{"-i", input.getAbsolutePath()});
            File parentFile = input.getParentFile();
            if (parentFile == null) {
                parentFile = new File("/tmp");
            } else {
                Intrinsics.checkNotNull(parentFile);
            }
            Process processStart = ffRun(ff, listListOf, parentFile).start();
            InputStream inputStream = processStart.getInputStream();
            Intrinsics.checkNotNullExpressionValue(inputStream, "getInputStream(...)");
            Reader inputStreamReader = new InputStreamReader(inputStream, Charsets.UTF_8);
            BufferedReader bufferedReader = inputStreamReader instanceof BufferedReader ? (BufferedReader) inputStreamReader : new BufferedReader(inputStreamReader, 8192);
            try {
                String text = TextStreamsKt.readText(bufferedReader);
                CloseableKt.closeFinally(bufferedReader, null);
                processStart.waitFor();
                MatchResult matchResultFind$default = Regex.find$default(new Regex("Duration: (\\d+):(\\d+):(\\d+)\\.(\\d+)"), text, 0, 2, null);
                objM49constructorimpl = Result.m49constructorimpl(Double.valueOf(matchResultFind$default != null ? (Integer.parseInt(matchResultFind$default.getGroupValues().get(1)) * 3600) + (Integer.parseInt(matchResultFind$default.getGroupValues().get(2)) * 60) + Integer.parseInt(matchResultFind$default.getGroupValues().get(3)) : 0.0d));
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(bufferedReader, th);
                    throw th2;
                }
            }
        } catch (Throwable th3) {
            Result.Companion companion2 = Result.INSTANCE;
            objM49constructorimpl = Result.m49constructorimpl(ResultKt.createFailure(th3));
        }
        Double dValueOf = Double.valueOf(0.0d);
        if (Result.m55isFailureimpl(objM49constructorimpl)) {
            objM49constructorimpl = dValueOf;
        }
        return ((Number) objM49constructorimpl).doubleValue();
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:26:0x0061 A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:41:0x008e A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:49:0x00a6 A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:50:0x00a9 A[ORIG_RETURN, RETURN] */
    private final String mimeOf(String name) {
        String lowerCase = StringsKt.substringAfterLast(name, FilenameUtils.EXTENSION_SEPARATOR, "").toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        switch (lowerCase) {
            case "jpg":
                return "image/jpeg";
            case "m4a":
                return "audio/mp4";
            case "m4v":
                return "video/mp4";
            case "mkv":
                return "video/x-matroska";
            case "mp3":
                return "audio/mpeg";
            case "mp4":
                return "video/mp4";
            case "ogg":
                return "audio/ogg";
            case "png":
                return "image/png";
            case "wav":
                return "audio/wav";
            case "jpeg":
                return "image/jpeg";
            case "opus":
                return "audio/ogg";
            case "webm":
                return "video/webm";
            default:
                return "application/octet-stream";
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String parseDest(String line) {
        if (StringsKt.startsWith$default(line, "[download] Destination: ", false, 2, (Object) null)) {
            return StringsKt.trim((CharSequence) StringsKt.removePrefix(line, (CharSequence) "[download] Destination: ")).toString();
        }
        if (StringsKt.startsWith$default(line, "[ExtractAudio] Destination: ", false, 2, (Object) null)) {
            return StringsKt.trim((CharSequence) StringsKt.removePrefix(line, (CharSequence) "[ExtractAudio] Destination: ")).toString();
        }
        if (StringsKt.startsWith$default(line, "[Merger] Merging formats into \"", false, 2, (Object) null)) {
            return StringsKt.trim((CharSequence) StringsKt.removeSuffix(StringsKt.removePrefix(line, (CharSequence) "[Merger] Merging formats into \""), (CharSequence) "\"")).toString();
        }
        if (StringsKt.contains$default((CharSequence) line, (CharSequence) "has already been downloaded", false, 2, (Object) null)) {
            String string = StringsKt.trim((CharSequence) StringsKt.removeSuffix(StringsKt.removePrefix(line, (CharSequence) "[download] "), (CharSequence) " has already been downloaded")).toString();
            if (string.length() > 0) {
                return string;
            }
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Thread pool$lambda$3(Runnable runnable) {
        Thread thread = new Thread(runnable, "ak-dl");
        thread.setDaemon(true);
        return thread;
    }

    public static /* synthetic */ void probe$default(Engine engine, Context context, String str, boolean z, Function1 function1, int i, Object obj) {
        if ((i & 4) != 0) {
            z = false;
        }
        engine.probe(context, str, z, function1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:124:0x03d7 A[Catch: all -> 0x04f0, TryCatch #6 {all -> 0x04f0, blocks: (B:122:0x03d1, B:124:0x03d7, B:125:0x03db, B:129:0x0438, B:131:0x044a, B:133:0x0452, B:135:0x0458, B:137:0x04c9), top: B:164:0x03d1 }] */
    /* JADX WARN: Code duplicated, block: B:90:0x0308  */
    public static final void probe$lambda$55(Context context, Function1 emit, String rawUrl, boolean z) {
        String str;
        char c;
        String message;
        boolean z2;
        Context ctx = context;
        String str2 = "";
        Intrinsics.checkNotNullParameter(ctx, "$ctx");
        Intrinsics.checkNotNullParameter(emit, "$emit");
        Intrinsics.checkNotNullParameter(rawUrl, "$rawUrl");
        try {
            Engine engine = INSTANCE;
            if (!engine.init(ctx)) {
                emit.invoke(ev$default(engine, "formats_error", "The engine did not start. Try again.", 0.0d, 0L, null, 28, null));
                return;
            }
            emit.invoke(ev$default(engine, "log", "stage: resolve link " + StringsKt.take(rawUrl, 120), 0.0d, 0L, null, 28, null));
            Pair<String, String> pairResolveLink = engine.resolveLink(rawUrl);
            String strComponent1 = pairResolveLink.component1();
            String strComponent2 = pairResolveLink.component2();
            emit.invoke(ev$default(engine, "log", "stage: resolved to " + StringsKt.take(strComponent1, 160), 0.0d, 0L, null, 28, null));
            if (strComponent2 != null) {
                emit.invoke(ev$default(engine, "formats_error", strComponent2, 0.0d, 0L, new JSONObject().put("raw", "resolved to " + strComponent1), 12, null));
                return;
            }
            JSONObject jSONObject = probeCache.get(version + "|" + strComponent1);
            if (jSONObject != null) {
                emit.invoke(ev$default(engine, "log", "probe: this link is already read", 0.0d, 0L, null, 28, null));
                emit.invoke(jSONObject);
                return;
            }
            boolean zContainsMatchIn = new Regex("(?i)(youtube\\.com|youtu\\.be)").containsMatchIn(strComponent1);
            int i = -1;
            Pair pair = null;
            String str3 = "";
            for (Engine$probe$1$Try engine$probe$1$Try : zContainsMatchIn ? CollectionsKt.listOf((Object[]) new Engine$probe$1$Try[]{new Engine$probe$1$Try("android_vr", false, false), new Engine$probe$1$Try("web", false, false), new Engine$probe$1$Try(null, true, false), new Engine$probe$1$Try(null, true, true)}) : CollectionsKt.listOf((Object[]) new Engine$probe$1$Try[]{new Engine$probe$1$Try(null, false, false), new Engine$probe$1$Try(null, true, false), new Engine$probe$1$Try(null, true, true)})) {
                try {
                    YoutubeDLRequest youtubeDLRequest = new YoutubeDLRequest(strComponent1);
                    youtubeDLRequest.addOption("-J");
                    youtubeDLRequest.addOption("--no-playlist");
                    youtubeDLRequest.addOption("--no-warnings");
                    youtubeDLRequest.addOption("--socket-timeout", "20");
                    if (engine$probe$1$Try.getLenient()) {
                        try {
                            youtubeDLRequest.addOption("--no-check-certificates");
                            youtubeDLRequest.addOption("--geo-bypass");
                            youtubeDLRequest.addOption("--extractor-retries", "2");
                        } catch (Throwable th) {
                            th = th;
                            str = strComponent1;
                            c = 3;
                            try {
                                message = th.getMessage();
                                if (message == null) {
                                    message = th.toString();
                                }
                                Engine engine2 = INSTANCE;
                                emit.invoke(ev$default(engine2, "log", "stage: engine call failed: " + engine2.trace(th), 0.0d, 0L, null, 28, null));
                                Log.w(TAG, "probe attempt failed: " + StringsKt.take(message, 200));
                                strComponent1 = str;
                                str3 = message;
                                str2 = str2;
                                ctx = context;
                            } catch (Throwable th2) {
                                th = th2;
                                Engine engine3 = INSTANCE;
                                emit.invoke(ev$default(engine3, "log", "stage: probe failed: " + engine3.trace(th), 0.0d, 0L, null, 28, null));
                                String message2 = th.getMessage();
                                if (message2 == null) {
                                    message2 = th.toString();
                                }
                                String strFriendly = engine3.friendly(message2);
                                JSONObject jSONObject2 = new JSONObject();
                                String message3 = th.getMessage();
                                emit.invoke(ev$default(engine3, "formats_error", strFriendly, 0.0d, 0L, jSONObject2.put("raw", StringsKt.take(message3 == null ? str2 : message3, 800)), 12, null));
                                return;
                            }
                        }
                    }
                    if (engine$probe$1$Try.getFlat()) {
                        youtubeDLRequest.addOption("--flat-playlist");
                    }
                    if (engine$probe$1$Try.getClient() != null) {
                        try {
                            str = strComponent1;
                            try {
                                youtubeDLRequest.addOption("--extractor-args", "youtube:player_client=" + engine$probe$1$Try.getClient());
                            } catch (Throwable th3) {
                                th = th3;
                                str = str;
                                c = 3;
                                message = th.getMessage();
                                if (message == null) {
                                    message = th.toString();
                                }
                                Engine engine4 = INSTANCE;
                                emit.invoke(ev$default(engine4, "log", "stage: engine call failed: " + engine4.trace(th), 0.0d, 0L, null, 28, null));
                                Log.w(TAG, "probe attempt failed: " + StringsKt.take(message, 200));
                                strComponent1 = str;
                                str3 = message;
                                str2 = str2;
                                ctx = context;
                            }
                        } catch (Throwable th4) {
                            th = th4;
                            str = strComponent1;
                        }
                    } else {
                        str = strComponent1;
                    }
                    try {
                        File fileDumpIfAny = CookieStore.INSTANCE.dumpIfAny(ctx);
                        if (fileDumpIfAny != null && fileDumpIfAny.exists() && fileDumpIfAny.length() > 0) {
                            String absolutePath = fileDumpIfAny.getAbsolutePath();
                            Intrinsics.checkNotNullExpressionValue(absolutePath, "getAbsolutePath(...)");
                            youtubeDLRequest.addOption("--cookies", absolutePath);
                        }
                        JSONObject jSONObject3 = new JSONObject(YoutubeDL.getInstance().execute(youtubeDLRequest, "ak-probe-" + System.currentTimeMillis(), new Function3<Float, Long, String, Unit>() { // from class: com.ak.grab.Engine$probe$1$res$1
                            @Override // kotlin.jvm.functions.Function3
                            public /* bridge */ /* synthetic */ Unit invoke(Float f, Long l, String str4) {
                                invoke(f.floatValue(), l.longValue(), str4);
                                return Unit.INSTANCE;
                            }

                            public final void invoke(float f, long j, String str4) {
                                Intrinsics.checkNotNullParameter(str4, "<anonymous parameter 2>");
                            }
                        }).getOut());
                        JSONArray jSONArrayBuildFormats = INSTANCE.buildFormats(jSONObject3);
                        IntRange intRangeUntil = RangesKt.until(0, jSONArrayBuildFormats.length());
                        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(intRangeUntil, 10));
                        Iterator<Integer> it = intRangeUntil.iterator();
                        while (it.hasNext()) {
                            JSONObject jSONObjectOptJSONObject = jSONArrayBuildFormats.optJSONObject(((IntIterator) it).nextInt());
                            arrayList.add(Integer.valueOf(jSONObjectOptJSONObject != null ? jSONObjectOptJSONObject.optInt("height") : 0));
                        }
                        ArrayList arrayList2 = new ArrayList();
                        for (Object obj : arrayList) {
                            if (((Number) obj).intValue() > 0) {
                                arrayList2.add(obj);
                            }
                        }
                        List listDistinct = CollectionsKt.distinct(arrayList2);
                        if (zContainsMatchIn) {
                            try {
                                if (listDistinct.size() < 3) {
                                    if (pair == null) {
                                        try {
                                            pair = TuplesKt.to(jSONObject3, jSONArrayBuildFormats);
                                        } catch (Throwable th5) {
                                            th = th5;
                                            c = 3;
                                            str2 = str2;
                                            str = str;
                                        }
                                    }
                                    if (z) {
                                        try {
                                            if (jSONArrayBuildFormats.length() > i) {
                                                int length = jSONArrayBuildFormats.length();
                                                c = 3;
                                                str2 = str2;
                                                str = str;
                                                z2 = true;
                                                try {
                                                    probe$lambda$55$emitFormats$default(emit, jSONObject3, jSONArrayBuildFormats, true, false, 16, null);
                                                    i = length;
                                                } catch (Throwable th6) {
                                                    th = th6;
                                                    i = length;
                                                    message = th.getMessage();
                                                    if (message == null) {
                                                        message = th.toString();
                                                    }
                                                    Engine engine5 = INSTANCE;
                                                    emit.invoke(ev$default(engine5, "log", "stage: engine call failed: " + engine5.trace(th), 0.0d, 0L, null, 28, null));
                                                    Log.w(TAG, "probe attempt failed: " + StringsKt.take(message, 200));
                                                    strComponent1 = str;
                                                    str3 = message;
                                                    str2 = str2;
                                                }
                                            } else {
                                                c = 3;
                                                str2 = str2;
                                                str = str;
                                                z2 = true;
                                            }
                                        } catch (Throwable th7) {
                                            th = th7;
                                            c = 3;
                                            str2 = str2;
                                            str = str;
                                        }
                                    } else {
                                        c = 3;
                                        str2 = str2;
                                        str = str;
                                        z2 = true;
                                    }
                                    try {
                                        Engine engine6 = INSTANCE;
                                        int size = listDistinct.size();
                                        String client = engine$probe$1$Try.getClient();
                                        if (client == null) {
                                            client = "default";
                                        }
                                        emit.invoke(ev$default(engine6, "log", "probe: only " + size + " height(s) from " + client + ", asking the next client", 0.0d, 0L, null, 28, null));
                                        strComponent1 = str;
                                        str2 = str2;
                                    } catch (Throwable th8) {
                                        th = th8;
                                        message = th.getMessage();
                                        if (message == null) {
                                            message = th.toString();
                                        }
                                        Engine engine7 = INSTANCE;
                                        emit.invoke(ev$default(engine7, "log", "stage: engine call failed: " + engine7.trace(th), 0.0d, 0L, null, 28, null));
                                        Log.w(TAG, "probe attempt failed: " + StringsKt.take(message, 200));
                                        strComponent1 = str;
                                        str3 = message;
                                        str2 = str2;
                                    }
                                    ctx = context;
                                } else {
                                    c = 3;
                                }
                            } catch (Throwable th9) {
                                th = th9;
                                str = str;
                                c = 3;
                            }
                            message = th.getMessage();
                            if (message == null) {
                                message = th.toString();
                            }
                            Engine engine8 = INSTANCE;
                            emit.invoke(ev$default(engine8, "log", "stage: engine call failed: " + engine8.trace(th), 0.0d, 0L, null, 28, null));
                            Log.w(TAG, "probe attempt failed: " + StringsKt.take(message, 200));
                            strComponent1 = str;
                            str3 = message;
                            str2 = str2;
                            ctx = context;
                        } else {
                            c = 3;
                        }
                        try {
                            ConcurrentHashMap<String, JSONObject> concurrentHashMap = probeCache;
                            if (concurrentHashMap.size() > 24) {
                                concurrentHashMap.clear();
                            }
                            ConcurrentHashMap<String, JSONObject> concurrentHashMap2 = concurrentHashMap;
                            String str4 = version + "|" + str;
                            int i2 = i;
                            try {
                                concurrentHashMap2.put(str4, probe$lambda$55$emitFormats$default(emit, jSONObject3, jSONArrayBuildFormats, false, false, 16, null));
                                return;
                            } catch (Throwable th10) {
                                th = th10;
                                i = i2;
                            }
                        } catch (Throwable th11) {
                            th = th11;
                        }
                    } catch (Throwable th12) {
                        th = th12;
                        str2 = str2;
                        str = str;
                        c = 3;
                    }
                } catch (Throwable th13) {
                    th = th13;
                }
            }
            String str5 = strComponent1;
            if (pair != null) {
                probe$lambda$55$emitFormats(emit, (JSONObject) pair.component1(), (JSONArray) pair.component2(), false, true);
                return;
            }
            Engine engine9 = INSTANCE;
            Direct directResolveDirect = engine9.resolveDirect(str5);
            if (directResolveDirect == null || !directResolveDirect.isVideo()) {
                emit.invoke(ev$default(engine9, "formats_error", engine9.friendly(str3), 0.0d, 0L, new JSONObject().put("raw", StringsKt.take(str3, 800)), 12, null));
                return;
            }
            String title = directResolveDirect.getTitle();
            JSONObject jSONObject4 = new JSONObject();
            JSONArray jSONArray = new JSONArray();
            JSONObject jSONObject5 = new JSONObject();
            jSONObject5.put("id", "direct");
            jSONObject5.put("height", 720);
            jSONObject5.put("ext", "mp4");
            jSONObject5.put("vcodec", "h264");
            jSONObject5.put("acodec", "aac");
            jSONObject5.put("fps", 30);
            jSONObject5.put("muxed", true);
            jSONObject5.put("size", 0L);
            jSONObject5.put("direct", true);
            Unit unit = Unit.INSTANCE;
            jSONObject4.put("formats", jSONArray.put(jSONObject5));
            jSONObject4.put("direct", true);
            Unit unit2 = Unit.INSTANCE;
            emit.invoke(ev$default(engine9, "formats", title, 0.0d, 0L, jSONObject4, 12, null));
        } catch (Throwable th14) {
            th = th14;
            str2 = "";
        }
    }

    private static final JSONObject probe$lambda$55$emitFormats(Function1<? super JSONObject, Unit> function1, JSONObject jSONObject, JSONArray jSONArray, boolean z, boolean z2) throws JSONException {
        Engine engine = INSTANCE;
        String strOptString = jSONObject.optString("title");
        Intrinsics.checkNotNullExpressionValue(strOptString, "optString(...)");
        JSONObject jSONObject2 = new JSONObject();
        jSONObject2.put("formats", jSONArray);
        jSONObject2.put("duration", jSONObject.optDouble("duration", 0.0d));
        jSONObject2.put("thumbnail", jSONObject.optString("thumbnail"));
        jSONObject2.put("uploader", jSONObject.optString("uploader"));
        jSONObject2.put("subs", engine.subTracks(jSONObject));
        if (z) {
            jSONObject2.put("partial", true);
        }
        if (z2) {
            jSONObject2.put("thin", true);
        }
        Unit unit = Unit.INSTANCE;
        JSONObject jSONObjectEv$default = ev$default(engine, "formats", strOptString, 0.0d, 0L, jSONObject2, 12, null);
        function1.invoke(jSONObjectEv$default);
        return jSONObjectEv$default;
    }

    static /* synthetic */ JSONObject probe$lambda$55$emitFormats$default(Function1 function1, JSONObject jSONObject, JSONArray jSONArray, boolean z, boolean z2, int i, Object obj) {
        if ((i & 16) != 0) {
            z2 = false;
        }
        return probe$lambda$55$emitFormats(function1, jSONObject, jSONArray, z, z2);
    }

    private final List<SavedFile> querySaved(Context ctx, Uri base) throws IOException {
        ArrayList arrayList = new ArrayList();
        Cursor cursorQuery = ctx.getContentResolver().query(base, new String[]{"_id", "_display_name", "_size", "date_added"}, "relative_path LIKE ?", new String[]{"%AK Grab%"}, "date_added DESC");
        if (cursorQuery != null) {
            Cursor cursor = cursorQuery;
            try {
                Cursor cursor2 = cursor;
                int columnIndexOrThrow = cursor2.getColumnIndexOrThrow("_id");
                int columnIndexOrThrow2 = cursor2.getColumnIndexOrThrow("_display_name");
                int columnIndexOrThrow3 = cursor2.getColumnIndexOrThrow("_size");
                int columnIndexOrThrow4 = cursor2.getColumnIndexOrThrow("date_added");
                int i = 0;
                while (cursor2.moveToNext() && i < 40) {
                    long j = cursor2.getLong(columnIndexOrThrow);
                    String string = cursor2.getString(columnIndexOrThrow2);
                    if (string == null) {
                        string = "file";
                    } else {
                        Intrinsics.checkNotNull(string);
                    }
                    String str = string;
                    String string2 = Uri.withAppendedPath(base, String.valueOf(j)).toString();
                    Intrinsics.checkNotNullExpressionValue(string2, "toString(...)");
                    arrayList.add(new SavedFile(str, string2, "", cursor2.getLong(columnIndexOrThrow3), cursor2.getLong(columnIndexOrThrow4) * ((long) 1000), History.INSTANCE.sourceOf(ctx, str), null, 64, null));
                    i++;
                    columnIndexOrThrow = columnIndexOrThrow;
                    columnIndexOrThrow2 = columnIndexOrThrow2;
                }
                Unit unit = Unit.INSTANCE;
                CloseableKt.closeFinally(cursor, null);
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(cursor, th);
                    throw th2;
                }
            }
        }
        return arrayList;
    }

    private final Direct resolveDirect(String url) {
        String strHttpGet;
        String str;
        List<String> groupValues;
        String str2;
        List<String> groupValues2;
        List<String> groupValues3;
        List<String> groupValues4;
        if (!new Regex("(?i)pinterest\\.(com|co\\.uk|fr|de|jp|ca|it|es|ru|au|pt|nl|dk|se|no|fi|pl|br|mx|ar|cl|co|kr|in|id|ph|th|vn|nz|ie|at|ch|be|uk|info|ec|pe|uy)\\/").containsMatchIn(url) || (strHttpGet = httpGet(url, "Mozilla/5.0 (Linux; Android 13) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0 Mobile Safari/537.36")) == null) {
            return null;
        }
        String str3 = strHttpGet;
        MatchResult matchResultFind$default = Regex.find$default(new Regex("\"video_url\"\\s*:\\s*\"([^\"]+)\""), str3, 0, 2, null);
        if (matchResultFind$default == null || (groupValues4 = matchResultFind$default.getGroupValues()) == null || (str = groupValues4.get(1)) == null) {
            MatchResult matchResultFind$default2 = Regex.find$default(new Regex("<meta[^>]+property=[\"']og:video[\"'][^>]+content=[\"']([^\"']+)[\"']"), str3, 0, 2, null);
            str = (matchResultFind$default2 == null || (groupValues = matchResultFind$default2.getGroupValues()) == null) ? null : groupValues.get(1);
        }
        MatchResult matchResultFind$default3 = Regex.find$default(new Regex("<meta[^>]+property=[\"']og:title[\"'][^>]+content=[\"']([^\"']+)[\"']"), str3, 0, 2, null);
        if (matchResultFind$default3 == null || (groupValues3 = matchResultFind$default3.getGroupValues()) == null || (str2 = groupValues3.get(1)) == null) {
            str2 = "Pinterest";
        }
        MatchResult matchResultFind$default4 = Regex.find$default(new Regex("<meta[^>]+property=[\"']og:image[\"'][^>]+content=[\"']([^\"']+)[\"']"), str3, 0, 2, null);
        String str4 = (matchResultFind$default4 == null || (groupValues2 = matchResultFind$default4.getGroupValues()) == null) ? null : groupValues2.get(1);
        if (str != null) {
            str4 = str;
        } else if (str4 == null) {
            return null;
        }
        return new Direct(resolveDirect$unescape(str4), StringsKt.take(str2, 80), str != null);
    }

    private static final String resolveDirect$unescape(String str) {
        return StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(str, "\\u002F", "/", false, 4, (Object) null), "\\/", "/", false, 4, (Object) null), "&amp;", "&", false, 4, (Object) null);
    }

    private final File resolveFile(File outDir, String dest) {
        if (dest != null) {
            File file = new File(dest);
            if (file.exists() && file.isFile() && file.length() > 0) {
                return file;
            }
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        File[] fileArrListFiles = outDir.listFiles();
        Object next = null;
        if (fileArrListFiles == null) {
            return null;
        }
        ArrayList arrayList = new ArrayList();
        for (File file2 : fileArrListFiles) {
            if (file2.isFile() && file2.length() > 0) {
                String name = file2.getName();
                Intrinsics.checkNotNullExpressionValue(name, "getName(...)");
                if (!StringsKt.endsWith$default(name, ".part", false, 2, (Object) null)) {
                    String name2 = file2.getName();
                    Intrinsics.checkNotNullExpressionValue(name2, "getName(...)");
                    if (!StringsKt.endsWith$default(name2, ".ytdl", false, 2, (Object) null)) {
                        arrayList.add(file2);
                    }
                }
            }
        }
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : arrayList) {
            if (jCurrentTimeMillis - ((File) obj).lastModified() < 21600000) {
                arrayList2.add(obj);
            }
        }
        Iterator it = arrayList2.iterator();
        if (it.hasNext()) {
            next = it.next();
            if (it.hasNext()) {
                long jLastModified = ((File) next).lastModified();
                do {
                    Object next2 = it.next();
                    long jLastModified2 = ((File) next2).lastModified();
                    if (jLastModified < jLastModified2) {
                        next = next2;
                        jLastModified = jLastModified2;
                    }
                } while (it.hasNext());
            }
        }
        return (File) next;
    }

    private final Pair<String, String> resolveLink(String raw) {
        try {
            return LinkResolver.INSTANCE.resolve(raw, new LinkResolver.Hop() { // from class: com.ak.grab.Engine$$ExternalSyntheticLambda12
                @Override // com.ak.grab.LinkResolver.Hop
                public final Pair open(String str) {
                    return Engine.resolveLink$lambda$40(str);
                }
            });
        } catch (Throwable th) {
            Log.w(TAG, "link resolve failed", th);
            return TuplesKt.to(StringsKt.trim((CharSequence) raw).toString(), null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Pair resolveLink$lambda$40(String u) {
        Intrinsics.checkNotNullParameter(u, "u");
        return INSTANCE.hop(u);
    }

    private final String sanitizeName(String name) {
        String string = StringsKt.trim((CharSequence) new Regex("\\s+").replace(new Regex("[\\\\/:*?\"<>|\\r\\n\\t]").replace(name, " "), " ")).toString();
        if (StringsKt.isBlank(string)) {
            string = "tiktok";
        }
        return string;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final long speedOf(String line) {
        Double doubleOrNull;
        double d;
        MatchResult matchResultFind$default = Regex.find$default(SPEED, line, 0, 2, null);
        if (matchResultFind$default == null || (doubleOrNull = StringsKt.toDoubleOrNull(matchResultFind$default.getGroupValues().get(1))) == null) {
            return 0L;
        }
        double dDoubleValue = doubleOrNull.doubleValue();
        String upperCase = matchResultFind$default.getGroupValues().get(2).toUpperCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
        if (StringsKt.startsWith$default(upperCase, "K", false, 2, (Object) null)) {
            d = 1024.0d;
        } else if (StringsKt.startsWith$default(upperCase, "M", false, 2, (Object) null)) {
            d = 1048576.0d;
        } else if (StringsKt.startsWith$default(upperCase, "G", false, 2, (Object) null)) {
            d = 1.073741824E9d;
        } else {
            d = StringsKt.startsWith$default(upperCase, "T", false, 2, (Object) null) ? 1.099511627776E12d : 1.0d;
        }
        return (long) (dDoubleValue * d);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void streamUrl$lambda$47(Context ctx, Function1 emit, String rawUrl, String formatId) {
        Object obj;
        Intrinsics.checkNotNullParameter(ctx, "$ctx");
        Intrinsics.checkNotNullParameter(emit, "$emit");
        Intrinsics.checkNotNullParameter(rawUrl, "$rawUrl");
        Intrinsics.checkNotNullParameter(formatId, "$formatId");
        try {
            Engine engine = INSTANCE;
            if (!engine.init(ctx)) {
                emit.invoke(ev$default(engine, "stream_error", "The engine did not start. Try again.", 0.0d, 0L, null, 28, null));
                return;
            }
            Pair<String, String> pairResolveLink = engine.resolveLink(rawUrl);
            String strComponent1 = pairResolveLink.component1();
            String strComponent2 = pairResolveLink.component2();
            if (strComponent2 != null) {
                emit.invoke(ev$default(engine, "stream_error", strComponent2, 0.0d, 0L, null, 28, null));
                return;
            }
            ctx.getApplicationContext();
            YoutubeDLRequest youtubeDLRequest = new YoutubeDLRequest(strComponent1);
            youtubeDLRequest.addOption("-g");
            youtubeDLRequest.addOption("--no-playlist");
            youtubeDLRequest.addOption("--no-warnings");
            if (!StringsKt.isBlank(formatId)) {
                youtubeDLRequest.addOption("-f", formatId);
            } else {
                youtubeDLRequest.addOption("-f", "b[ext=mp4]/b");
            }
            File fileDumpIfAny = CookieStore.INSTANCE.dumpIfAny(ctx);
            if (fileDumpIfAny != null && fileDumpIfAny.exists() && fileDumpIfAny.length() > 0) {
                String absolutePath = fileDumpIfAny.getAbsolutePath();
                Intrinsics.checkNotNullExpressionValue(absolutePath, "getAbsolutePath(...)");
                youtubeDLRequest.addOption("--cookies", absolutePath);
            }
            List<String> listLines = StringsKt.lines(YoutubeDL.getInstance().execute(youtubeDLRequest, "ak-stream-" + System.currentTimeMillis(), new Function3<Float, Long, String, Unit>() { // from class: com.ak.grab.Engine$streamUrl$1$res$1
                @Override // kotlin.jvm.functions.Function3
                public /* bridge */ /* synthetic */ Unit invoke(Float f, Long l, String str) {
                    invoke(f.floatValue(), l.longValue(), str);
                    return Unit.INSTANCE;
                }

                public final void invoke(float f, long j, String str) {
                    Intrinsics.checkNotNullParameter(str, "<anonymous parameter 2>");
                }
            }).getOut());
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(listLines, 10));
            Iterator<T> it = listLines.iterator();
            while (it.hasNext()) {
                arrayList.add(StringsKt.trim((CharSequence) it.next()).toString());
            }
            Iterator it2 = arrayList.iterator();
            while (true) {
                obj = null;
                if (!it2.hasNext()) {
                    break;
                }
                Object next = it2.next();
                if (StringsKt.startsWith$default((String) next, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                    obj = next;
                    break;
                }
            }
            String str = (String) obj;
            if (str == null) {
                emit.invoke(ev$default(INSTANCE, "stream_error", "No preview for this format. Type the times instead.", 0.0d, 0L, null, 28, null));
            } else {
                emit.invoke(ev$default(INSTANCE, "stream", "", 0.0d, 0L, new JSONObject().put("url", str), 12, null));
            }
        } catch (Throwable th) {
            Engine engine2 = INSTANCE;
            emit.invoke(ev$default(engine2, "log", "stage: stream failed: " + engine2.trace(th), 0.0d, 0L, null, 28, null));
            emit.invoke(ev$default(engine2, "stream_error", "No preview for this link. Type the times instead.", 0.0d, 0L, null, 28, null));
        }
    }

    private final JSONArray subTracks(JSONObject info) {
        final List listListOf = CollectionsKt.listOf((Object[]) new String[]{ArchiveStreamFactory.AR, "en"});
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        JSONObject jSONObjectOptJSONObject = info.optJSONObject("subtitles");
        if (jSONObjectOptJSONObject != null) {
            Iterator<String> itKeys = jSONObjectOptJSONObject.keys();
            Intrinsics.checkNotNullExpressionValue(itKeys, "keys(...)");
            while (itKeys.hasNext()) {
                linkedHashSet.add(itKeys.next());
            }
        }
        HashSet hashSet = new HashSet();
        JSONObject jSONObjectOptJSONObject2 = info.optJSONObject("automatic_captions");
        if (jSONObjectOptJSONObject2 != null) {
            Iterator<String> itKeys2 = jSONObjectOptJSONObject2.keys();
            Intrinsics.checkNotNullExpressionValue(itKeys2, "keys(...)");
            while (itKeys2.hasNext()) {
                String next = itKeys2.next();
                linkedHashSet.add(next);
                hashSet.add(next);
            }
        }
        List listSortedWith = CollectionsKt.sortedWith(linkedHashSet, ComparisonsKt.compareBy(new Function1<String, Comparable<?>>() { // from class: com.ak.grab.Engine$subTracks$sorted$1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(1);
            }

            @Override // kotlin.jvm.functions.Function1
            public final Comparable<?> invoke(String it) {
                Intrinsics.checkNotNullParameter(it, "it");
                int iIndexOf = listListOf.indexOf(it);
                List<String> list = listListOf;
                if (iIndexOf < 0) {
                    iIndexOf = list.size();
                }
                return Integer.valueOf(iIndexOf);
            }
        }, new Function1<String, Comparable<?>>() { // from class: com.ak.grab.Engine$subTracks$sorted$2
            @Override // kotlin.jvm.functions.Function1
            public final Comparable<?> invoke(String it) {
                Intrinsics.checkNotNullParameter(it, "it");
                return it;
            }
        }));
        JSONArray jSONArray = new JSONArray();
        for (String str : CollectionsKt.take(listSortedWith, 80)) {
            jSONArray.put(new JSONObject().put("code", str).put(DebugKt.DEBUG_PROPERTY_VALUE_AUTO, hashSet.contains(str)));
        }
        return jSONArray;
    }

    private final List<File> tikwm(String url, String mode, File outDir, Function1<? super JSONObject, Unit> out) {
        File fileDownloadTo;
        ArrayList arrayList = new ArrayList();
        try {
            String strHttpGet = httpGet("https://www.tikwm.com/api/?url=" + URLEncoder.encode(url, CharsetNames.UTF_8));
            String str = strHttpGet;
            if (str != null && !StringsKt.isBlank(str)) {
                JSONObject jSONObject = new JSONObject(strHttpGet);
                if (jSONObject.optInt("code", -1) != 0) {
                    String strOptString = jSONObject.optString(NotificationCompat.CATEGORY_MESSAGE);
                    Intrinsics.checkNotNullExpressionValue(strOptString, "optString(...)");
                    out.invoke(ev$default(this, "log", "tiktok api: " + StringsKt.take(strOptString, 160), 0.0d, 0L, null, 28, null));
                    return arrayList;
                }
                JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("data");
                if (jSONObjectOptJSONObject == null) {
                    return arrayList;
                }
                String strOptString2 = jSONObjectOptJSONObject.optString("title");
                if (StringsKt.isBlank(strOptString2)) {
                    strOptString2 = "tiktok";
                }
                String str2 = strOptString2;
                String strOptString3 = jSONObjectOptJSONObject.optString("id");
                if (StringsKt.isBlank(strOptString3)) {
                    strOptString3 = String.valueOf(System.currentTimeMillis());
                }
                Intrinsics.checkNotNull(str2);
                String str3 = StringsKt.take(sanitizeName(str2), 90) + " [" + strOptString3 + "]";
                if (Intrinsics.areEqual(mode, "audio")) {
                    String strOptString4 = jSONObjectOptJSONObject.optString("music");
                    Intrinsics.checkNotNull(strOptString4);
                    if ((!StringsKt.isBlank(strOptString4)) && (fileDownloadTo = downloadTo(new File(outDir, str3 + ".mp3"), fullUrl(strOptString4), out)) != null) {
                        arrayList.add(fileDownloadTo);
                    }
                } else {
                    String strOptString5 = jSONObjectOptJSONObject.optString("play");
                    JSONArray jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("images");
                    Intrinsics.checkNotNull(strOptString5);
                    if (!StringsKt.isBlank(strOptString5)) {
                        File fileDownloadTo2 = downloadTo(new File(outDir, str3 + ".mp4"), fullUrl(strOptString5), out);
                        if (fileDownloadTo2 != null) {
                            arrayList.add(fileDownloadTo2);
                        }
                    } else if (jSONArrayOptJSONArray != null && jSONArrayOptJSONArray.length() > 0) {
                        int length = jSONArrayOptJSONArray.length();
                        for (int i = 0; i < length; i++) {
                            String strOptString6 = jSONArrayOptJSONArray.optString(i);
                            Intrinsics.checkNotNull(strOptString6);
                            if (!StringsKt.isBlank(strOptString6)) {
                                File fileDownloadTo3 = downloadTo(new File(outDir, str3 + " " + (i + 1) + ".jpg"), fullUrl(strOptString6), out);
                                if (fileDownloadTo3 != null) {
                                    arrayList.add(fileDownloadTo3);
                                }
                            }
                        }
                    }
                }
                return arrayList;
            }
            out.invoke(ev$default(this, "log", "tiktok api: no answer", 0.0d, 0L, null, 28, null));
            return arrayList;
        } catch (Throwable th) {
            String message = th.getMessage();
            if (message == null) {
                message = th.toString();
            }
            out.invoke(ev$default(this, "log", "tiktok api failed: " + message, 0.0d, 0L, null, 28, null));
        }
    }

    private final double timeSeconds(String line) {
        MatchResult matchResultFind$default = Regex.find$default(new Regex("time=(\\d+):(\\d+):(\\d+)\\.(\\d+)"), line, 0, 2, null);
        if (matchResultFind$default == null) {
            return 0.0d;
        }
        int i = Integer.parseInt(matchResultFind$default.getGroupValues().get(1));
        int i2 = Integer.parseInt(matchResultFind$default.getGroupValues().get(2));
        int i3 = Integer.parseInt(matchResultFind$default.getGroupValues().get(3));
        Double doubleOrNull = StringsKt.toDoubleOrNull("0." + ((Object) matchResultFind$default.getGroupValues().get(4)));
        return ((double) ((i * 3600) + (i2 * 60) + i3)) + (doubleOrNull != null ? doubleOrNull.doubleValue() : 0.0d);
    }

    private final String titleOf(String url) {
        String strSubstringAfterLast$default = StringsKt.substringAfterLast$default(StringsKt.trimEnd(StringsKt.substringBefore$default(url, '?', (String) null, 2, (Object) null), '/'), '/', (String) null, 2, (Object) null);
        int length = strSubstringAfterLast$default.length();
        return (2 > length || length >= 61) ? Folders.DOWNLOADS : strSubstringAfterLast$default;
    }

    private final String trace(Throwable t) {
        try {
            StringWriter stringWriter = new StringWriter();
            t.printStackTrace(new PrintWriter(stringWriter));
            String string = stringWriter.toString();
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            List<String> listLines = StringsKt.lines(string);
            ArrayList arrayList = new ArrayList();
            for (Object obj : listLines) {
                if (!StringsKt.isBlank((String) obj)) {
                    arrayList.add(obj);
                }
            }
            return CollectionsKt.joinToString$default(CollectionsKt.take(arrayList, 6), " | ", null, null, 0, null, null, 62, null);
        } catch (Throwable unused) {
            return t.toString();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:39:0x0108 A[Catch: all -> 0x0122, TryCatch #0 {all -> 0x0122, blocks: (B:37:0x00fc, B:39:0x0108, B:40:0x010c), top: B:47:0x00fc }] */
    /* JADX WARN: Unreachable blocks removed: 2, instructions: 2 */
    public static final void update$lambda$84(Context ctx, Function1 emit) {
        boolean z;
        String message;
        String strVersion;
        Intrinsics.checkNotNullParameter(ctx, "$ctx");
        Intrinsics.checkNotNullParameter(emit, "$emit");
        Engine engine = INSTANCE;
        updating = true;
        try {
            try {
                if (engine.init(ctx)) {
                    String str = version;
                    z = false;
                    try {
                        emit.invoke(ev$default(engine, "engine_step", "Asking for the newest engine…", 0.0d, 0L, new JSONObject().put("from", str), 12, null));
                        YoutubeDL youtubeDL = YoutubeDL.getInstance();
                        Context applicationContext = ctx.getApplicationContext();
                        Intrinsics.checkNotNullExpressionValue(applicationContext, "getApplicationContext(...)");
                        youtubeDL.updateYoutubeDL(applicationContext, YoutubeDL.UpdateChannel.STABLE.INSTANCE);
                        try {
                            strVersion = YoutubeDL.getInstance().version(ctx.getApplicationContext());
                            if (strVersion == null) {
                                strVersion = str;
                            }
                        } catch (Throwable unused) {
                        }
                        Engine engine2 = INSTANCE;
                        version = strVersion;
                        ctx.getSharedPreferences("akgrab", 0).edit().putLong("lastEngineUpdate", System.currentTimeMillis()).apply();
                        boolean z2 = (Intrinsics.areEqual(strVersion, "?") || Intrinsics.areEqual(strVersion, str)) ? false : true;
                        emit.invoke(ev$default(engine2, "updated", (z2 ? new StringBuilder("Engine updated to ").append(strVersion) : new StringBuilder("Engine already up to date: ").append(strVersion)).toString(), 0.0d, 0L, new JSONObject().put("from", str).put("to", strVersion).put("changed", z2), 12, null));
                    } catch (Throwable th) {
                        th = th;
                        Engine engine3 = INSTANCE;
                        ErrorText errorText = ErrorText.INSTANCE;
                        message = th.getMessage();
                        if (message == null) {
                            message = th.toString();
                        }
                        emit.invoke(ev$default(engine3, "engine_error", errorText.engineUpdate(message), 0.0d, 0L, null, 28, null));
                    }
                }
                try {
                    emit.invoke(ev$default(engine, "error", "Engine failed to start", 0.0d, 0L, null, 28, null));
                    updating = false;
                    return;
                } catch (Throwable th2) {
                    th = th2;
                    z = false;
                }
            } catch (Throwable th3) {
                th = th3;
                z = false;
            }
            Engine engine4 = INSTANCE;
            ErrorText errorText2 = ErrorText.INSTANCE;
            message = th.getMessage();
            if (message == null) {
                message = th.toString();
            }
            emit.invoke(ev$default(engine4, "engine_error", errorText2.engineUpdate(message), 0.0d, 0L, null, 28, null));
        } finally {
            updating = z;
        }
    }

    private final String videoIdOf(String url) {
        Iterator it = CollectionsKt.listOf((Object[]) new Regex[]{new Regex("[?&]v=([A-Za-z0-9_-]{11})"), new Regex("youtu\\.be/([A-Za-z0-9_-]{11})"), new Regex("/shorts/([A-Za-z0-9_-]{11})"), new Regex("/embed/([A-Za-z0-9_-]{11})")}).iterator();
        while (it.hasNext()) {
            MatchResult matchResultFind$default = Regex.find$default((Regex) it.next(), url, 0, 2, null);
            if (matchResultFind$default != null) {
                return matchResultFind$default.getGroupValues().get(1);
            }
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Thread worker$lambda$1(Runnable runnable) {
        Thread thread = new Thread(runnable, "ak-engine");
        thread.setDaemon(true);
        return thread;
    }

    public final void autoUpdate(final Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        worker.execute(new Runnable() { // from class: com.ak.grab.Engine$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                Engine.autoUpdate$lambda$11(ctx);
            }
        });
    }

    public final void boot(final Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        worker.execute(new Runnable() { // from class: com.ak.grab.Engine$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                Engine.boot$lambda$4(ctx);
            }
        });
    }

    public final void cancel() {
        canceled = true;
        Collection<String> collectionValues = procs.values();
        Intrinsics.checkNotNullExpressionValue(collectionValues, "<get-values>(...)");
        for (String str : collectionValues) {
            try {
                Result.Companion companion = Result.INSTANCE;
                YoutubeDL youtubeDL = YoutubeDL.getInstance();
                Intrinsics.checkNotNull(str);
                Result.m49constructorimpl(Boolean.valueOf(youtubeDL.destroyProcessById(str)));
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                Result.m49constructorimpl(ResultKt.createFailure(th));
            }
        }
    }

    public final void cancelJob(String jobId) {
        Intrinsics.checkNotNullParameter(jobId, "jobId");
        stopped.add(jobId);
        String str = procs.get(jobId);
        if (str == null) {
            return;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            Engine engine = this;
            Result.m49constructorimpl(Boolean.valueOf(YoutubeDL.getInstance().destroyProcessById(str)));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m49constructorimpl(ResultKt.createFailure(th));
        }
    }

    public final void cancelQueue() {
        queueCanceled = true;
        cancel();
    }

    public final boolean deleteSaved(Context ctx, String uri) {
        Object objM49constructorimpl;
        boolean zDelete;
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(uri, "uri");
        try {
            Result.Companion companion = Result.INSTANCE;
            Engine engine = this;
            if (StringsKt.startsWith$default(uri, "content://", false, 2, (Object) null)) {
                zDelete = ctx.getContentResolver().delete(Uri.parse(uri), null, null) > 0;
            } else {
                String path = Uri.parse(uri).getPath();
                if (path == null) {
                    return false;
                }
                Intrinsics.checkNotNull(path);
                zDelete = new File(path).delete();
            }
            objM49constructorimpl = Result.m49constructorimpl(Boolean.valueOf(zDelete));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM49constructorimpl = Result.m49constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m55isFailureimpl(objM49constructorimpl)) {
            objM49constructorimpl = false;
        }
        return ((Boolean) objM49constructorimpl).booleanValue();
    }

    public final String download(final Context ctx, final String rawUrl, final String mode, final String quality, final String audioFormat, final String bitrate, final boolean playlist, final String formatId, final boolean verbose, final Function1<? super JSONObject, Unit> emit) throws JSONException {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(rawUrl, "rawUrl");
        Intrinsics.checkNotNullParameter(mode, "mode");
        Intrinsics.checkNotNullParameter(quality, "quality");
        Intrinsics.checkNotNullParameter(audioFormat, "audioFormat");
        Intrinsics.checkNotNullParameter(bitrate, "bitrate");
        Intrinsics.checkNotNullParameter(emit, "emit");
        String string = Long.toString(System.currentTimeMillis(), CharsKt.checkRadix(36));
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        final String str = "j" + string + RangesKt.random(new IntRange(10, 99), Random.INSTANCE);
        Job job = new Job(str, titleOf(rawUrl));
        jobs.put(str, job);
        emit.invoke(ev$default(this, "job", job.getTitle(), 0.0d, 0L, job.toJson(), 12, null));
        pool.execute(new Runnable() { // from class: com.ak.grab.Engine$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() throws JSONException {
                Engine.download$lambda$17(str, ctx, rawUrl, mode, quality, audioFormat, bitrate, playlist, formatId, verbose, emit);
            }
        });
        return str;
    }

    public final void downloadQueue(final Context ctx, final List<String> urls, final String mode, final String quality, final String audioFormat, final String bitrate, final boolean playlist, final boolean verbose, final Function1<? super JSONObject, Unit> emit, final Map<String, QueuePick> picks) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(urls, "urls");
        Intrinsics.checkNotNullParameter(mode, "mode");
        Intrinsics.checkNotNullParameter(quality, "quality");
        Intrinsics.checkNotNullParameter(audioFormat, "audioFormat");
        Intrinsics.checkNotNullParameter(bitrate, "bitrate");
        Intrinsics.checkNotNullParameter(emit, "emit");
        Intrinsics.checkNotNullParameter(picks, "picks");
        if (urls.isEmpty()) {
            return;
        }
        livePicks.clear();
        String string = Long.toString(System.currentTimeMillis(), CharsKt.checkRadix(36));
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        final String str = "q" + string + RangesKt.random(new IntRange(10, 99), Random.INSTANCE);
        ConcurrentHashMap<String, Job> concurrentHashMap = jobs;
        concurrentHashMap.put(str, new Job(str, urls.size() + " links"));
        String str2 = urls.size() + " links";
        Job job = concurrentHashMap.get(str);
        Intrinsics.checkNotNull(job);
        emit.invoke(ev$default(this, "job", str2, 0.0d, 0L, job.toJson(), 12, null));
        pool.execute(new Runnable() { // from class: com.ak.grab.Engine$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() throws Throwable {
                Engine.downloadQueue$lambda$34(str, urls, ctx, emit, picks, mode, quality, audioFormat, bitrate, playlist, verbose);
            }
        });
    }

    public final void extractAudio(final Context ctx, final String uri, final String bitrate, final Function1<? super JSONObject, Unit> emit) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(uri, "uri");
        Intrinsics.checkNotNullParameter(bitrate, "bitrate");
        Intrinsics.checkNotNullParameter(emit, "emit");
        worker.execute(new Runnable() { // from class: com.ak.grab.Engine$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                Engine.extractAudio$lambda$89(ctx, emit, uri, bitrate);
            }
        });
    }

    public final String ffmpegProbeError() {
        return ffProbeError;
    }

    public final boolean getBusy() {
        return !jobs.isEmpty();
    }

    public final String getError() {
        return error;
    }

    public final Function1<JSONObject, Unit> getNotify() {
        return notify;
    }

    public final Function1<String, Unit> getOnFailed() {
        return onFailed;
    }

    public final Function2<String, String, Unit> getOnSaved() {
        return onSaved;
    }

    public final boolean getReady() {
        return ready;
    }

    public final Function1<JSONObject, Unit> getSink() {
        return sink;
    }

    public final Function1<JSONObject, Unit> getUi() {
        return ui;
    }

    public final boolean getUpdating() {
        return updating;
    }

    public final String getVersion() {
        return version;
    }

    public final synchronized boolean init(Context ctx) {
        String strVersion;
        try {
            Intrinsics.checkNotNullParameter(ctx, "ctx");
            boolean z = true;
            if (ready) {
                return true;
            }
            try {
                YoutubeDL youtubeDL = YoutubeDL.getInstance();
                Context applicationContext = ctx.getApplicationContext();
                Intrinsics.checkNotNullExpressionValue(applicationContext, "getApplicationContext(...)");
                youtubeDL.init(applicationContext);
                FFmpeg fFmpeg = FFmpeg.getInstance();
                Context applicationContext2 = ctx.getApplicationContext();
                Intrinsics.checkNotNullExpressionValue(applicationContext2, "getApplicationContext(...)");
                fFmpeg.init(applicationContext2);
                try {
                    strVersion = YoutubeDL.getInstance().version(ctx.getApplicationContext());
                    if (strVersion == null) {
                        strVersion = "?";
                    }
                } catch (Throwable unused) {
                    strVersion = "?";
                }
                version = strVersion;
                ready = true;
                error = null;
                Log.i(TAG, "engine ready, yt-dlp " + version);
            } catch (Throwable th) {
                String message = th.getMessage();
                if (message == null) {
                    message = th.toString();
                }
                error = message;
                Log.e(TAG, "engine init failed", th);
                z = false;
            }
            return z;
        } catch (Throwable th2) {
            throw th2;
        }
    }

    public final JSONArray jobsJson() {
        JSONArray jSONArrayOptJSONArray = summary().optJSONArray("jobs");
        return jSONArrayOptJSONArray == null ? new JSONArray() : jSONArrayOptJSONArray;
    }

    public final JSONArray listSaved(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        JSONArray jSONArray = new JSONArray();
        int i = 0;
        if (Build.VERSION.SDK_INT >= 29) {
            ArrayList arrayList = new ArrayList();
            for (Uri uri : CollectionsKt.listOf((Object[]) new Uri[]{MediaStore.Video.Media.EXTERNAL_CONTENT_URI, MediaStore.Audio.Media.EXTERNAL_CONTENT_URI, MediaStore.Downloads.EXTERNAL_CONTENT_URI})) {
                try {
                    Result.Companion companion = Result.INSTANCE;
                    Engine engine = this;
                    Intrinsics.checkNotNull(uri);
                    Result.m49constructorimpl(Boolean.valueOf(arrayList.addAll(querySaved(ctx, uri))));
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    Result.m49constructorimpl(ResultKt.createFailure(th));
                }
            }
            Iterator it = CollectionsKt.take(CollectionsKt.sortedWith(arrayList, new Comparator() { // from class: com.ak.grab.Engine$listSaved$$inlined$sortedByDescending$1
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t, T t2) {
                    return ComparisonsKt.compareValues(Long.valueOf(((SavedFile) t2).getAddedAt()), Long.valueOf(((SavedFile) t).getAddedAt()));
                }
            }), 40).iterator();
            while (it.hasNext()) {
                jSONArray.put(((SavedFile) it.next()).toJson());
            }
        } else {
            List listListOf = CollectionsKt.listOf((Object[]) new String[]{Environment.DIRECTORY_MOVIES, Environment.DIRECTORY_MUSIC, Environment.DIRECTORY_DOWNLOADS});
            ArrayList arrayList2 = new ArrayList();
            Iterator it2 = listListOf.iterator();
            while (it2.hasNext()) {
                File[] fileArrListFiles = new File(Environment.getExternalStoragePublicDirectory((String) it2.next()), "AK Grab").listFiles();
                if (fileArrListFiles != null) {
                    int length = fileArrListFiles.length;
                    int i2 = i;
                    while (i2 < length) {
                        File file = fileArrListFiles[i2];
                        String name = file.getName();
                        Intrinsics.checkNotNullExpressionValue(name, "getName(...)");
                        String string = Uri.fromFile(file).toString();
                        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
                        String absolutePath = file.getAbsolutePath();
                        Intrinsics.checkNotNullExpressionValue(absolutePath, "getAbsolutePath(...)");
                        long length2 = file.length();
                        long jLastModified = file.lastModified();
                        History history = History.INSTANCE;
                        String name2 = file.getName();
                        Intrinsics.checkNotNullExpressionValue(name2, "getName(...)");
                        arrayList2.add(new SavedFile(name, string, absolutePath, length2, jLastModified, history.sourceOf(ctx, name2), null, 64, null));
                        i2++;
                        i = 0;
                    }
                }
            }
            Iterator it3 = CollectionsKt.take(CollectionsKt.sortedWith(arrayList2, new Comparator() { // from class: com.ak.grab.Engine$listSaved$$inlined$sortedByDescending$2
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t, T t2) {
                    return ComparisonsKt.compareValues(Long.valueOf(((SavedFile) t2).getAddedAt()), Long.valueOf(((SavedFile) t).getAddedAt()));
                }
            }), 40).iterator();
            while (it3.hasNext()) {
                jSONArray.put(((SavedFile) it3.next()).toJson());
            }
        }
        return jSONArray;
    }

    public final void listSites(final Context ctx, final Function1<? super JSONObject, Unit> emit) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(emit, "emit");
        new Thread(new Runnable() { // from class: com.ak.grab.Engine$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                Engine.listSites$lambda$38(ctx, emit);
            }
        }).start();
    }

    public final boolean mp3Ready(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        return ffmpeg(ctx) != null;
    }

    public final String mp3Why(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        ffmpeg(ctx);
        String str = ffProbeError;
        return str == null ? "" : str;
    }

    public final void probe(final Context ctx, final String rawUrl, final boolean early, final Function1<? super JSONObject, Unit> emit) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(rawUrl, "rawUrl");
        Intrinsics.checkNotNullParameter(emit, "emit");
        worker.execute(new Runnable() { // from class: com.ak.grab.Engine$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                Engine.probe$lambda$55(ctx, emit, rawUrl, early);
            }
        });
    }

    public final SavedFile publish(Context ctx, File file) throws IOException {
        String str;
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(file, "file");
        String name = file.getName();
        Intrinsics.checkNotNullExpressionValue(name, "getName(...)");
        String strMimeOf = mimeOf(name);
        if (Build.VERSION.SDK_INT < 29) {
            if (StringsKt.startsWith$default(strMimeOf, "video/", false, 2, (Object) null)) {
                str = Environment.DIRECTORY_MOVIES;
            } else {
                str = StringsKt.startsWith$default(strMimeOf, "audio/", false, 2, (Object) null) ? Environment.DIRECTORY_MUSIC : Environment.DIRECTORY_DOWNLOADS;
            }
            File file2 = new File(Environment.getExternalStoragePublicDirectory(str), "AK Grab");
            file2.mkdirs();
            File file3 = new File(file2, file.getName());
            FileInputStream fileInputStream = new FileInputStream(file);
            try {
                FileInputStream fileInputStream2 = fileInputStream;
                FileOutputStream fileOutputStream = new FileOutputStream(file3);
                try {
                    ByteStreamsKt.copyTo(fileInputStream2, fileOutputStream, 65536);
                    CloseableKt.closeFinally(fileOutputStream, null);
                    CloseableKt.closeFinally(fileInputStream, null);
                    MediaScannerConnection.scanFile(ctx, new String[]{file3.getAbsolutePath()}, new String[]{strMimeOf}, null);
                    String name2 = file3.getName();
                    Intrinsics.checkNotNullExpressionValue(name2, "getName(...)");
                    String string = Uri.fromFile(file3).toString();
                    Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
                    String absolutePath = file3.getAbsolutePath();
                    Intrinsics.checkNotNullExpressionValue(absolutePath, "getAbsolutePath(...)");
                    return new SavedFile(name2, string, absolutePath, file3.length(), System.currentTimeMillis(), null, folderFor(strMimeOf), 32, null);
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(fileOutputStream, th);
                        throw th2;
                    }
                }
            } catch (Throwable th3) {
                try {
                    throw th3;
                } catch (Throwable th4) {
                    CloseableKt.closeFinally(fileInputStream, th3);
                    throw th4;
                }
            }
        }
        ContentResolver contentResolver = ctx.getContentResolver();
        ContentValues contentValues = new ContentValues();
        contentValues.put("_display_name", file.getName());
        contentValues.put("mime_type", strMimeOf);
        contentValues.put("relative_path", INSTANCE.folderFor(strMimeOf));
        contentValues.put("is_pending", (Integer) 1);
        Uri uriInsert = contentResolver.insert(collectionFor(strMimeOf), contentValues);
        if (uriInsert == null) {
            throw new IOException("Could not save into the " + folderFor(strMimeOf) + " folder");
        }
        OutputStream outputStreamOpenOutputStream = contentResolver.openOutputStream(uriInsert);
        if (outputStreamOpenOutputStream == null) {
            throw new IOException("Could not write the file");
        }
        OutputStream outputStream = outputStreamOpenOutputStream;
        try {
            OutputStream outputStream2 = outputStream;
            FileInputStream fileInputStream3 = new FileInputStream(file);
            try {
                ByteStreamsKt.copyTo(fileInputStream3, outputStream2, 65536);
                CloseableKt.closeFinally(fileInputStream3, null);
                CloseableKt.closeFinally(outputStream, null);
                contentValues.clear();
                contentValues.put("is_pending", (Integer) 0);
                contentResolver.update(uriInsert, contentValues, null, null);
                String name3 = file.getName();
                Intrinsics.checkNotNullExpressionValue(name3, "getName(...)");
                String string2 = uriInsert.toString();
                Intrinsics.checkNotNullExpressionValue(string2, "toString(...)");
                String absolutePath2 = file.getAbsolutePath();
                Intrinsics.checkNotNullExpressionValue(absolutePath2, "getAbsolutePath(...)");
                return new SavedFile(name3, string2, absolutePath2, file.length(), System.currentTimeMillis(), null, folderFor(strMimeOf), 32, null);
            } catch (Throwable th5) {
                try {
                    throw th5;
                } catch (Throwable th6) {
                    CloseableKt.closeFinally(fileInputStream3, th5);
                    throw th6;
                }
            }
        } catch (Throwable th7) {
            try {
                throw th7;
            } catch (Throwable th8) {
                CloseableKt.closeFinally(outputStream, th7);
                throw th8;
            }
        }
    }

    public final void resumeIfPending(Context ctx) throws JSONException {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        List<JSONObject> listLoadAll = JobStore.INSTANCE.loadAll(ctx);
        if (listLoadAll.isEmpty()) {
            return;
        }
        for (JSONObject jSONObject : listLoadAll) {
            JobStore jobStore = JobStore.INSTANCE;
            String strOptString = jSONObject.optString("jobId");
            Intrinsics.checkNotNullExpressionValue(strOptString, "optString(...)");
            jobStore.remove(ctx, strOptString);
        }
        Function1<? super JSONObject, Unit> function1 = ui;
        if (function1 != null) {
            function1.invoke(ev$default(this, "notice", "A download was interrupted last time. Paste the link and tap Download to start it again.", 0.0d, 0L, null, 28, null));
        }
    }

    public final void setNotify(Function1<? super JSONObject, Unit> function1) {
        notify = function1;
    }

    public final void setOnFailed(Function1<? super String, Unit> function1) {
        onFailed = function1;
    }

    public final void setOnSaved(Function2<? super String, ? super String, Unit> function2) {
        onSaved = function2;
    }

    public final void setQueuePick(String url, String quality, String formatId, String mode) {
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(quality, "quality");
        Intrinsics.checkNotNullParameter(formatId, "formatId");
        Intrinsics.checkNotNullParameter(mode, "mode");
        ConcurrentHashMap<String, QueuePick> concurrentHashMap = livePicks;
        String str = formatId;
        if (str.length() == 0) {
            str = null;
        }
        String str2 = str;
        String str3 = mode;
        if (str3.length() == 0) {
            str3 = "video";
        }
        concurrentHashMap.put(url, new QueuePick(quality, str2, str3));
    }

    public final void setSink(Function1<? super JSONObject, Unit> function1) {
        sink = function1;
    }

    public final void setUi(Function1<? super JSONObject, Unit> function1) {
        ui = function1;
    }

    public final void streamUrl(final Context ctx, final String rawUrl, final String formatId, final Function1<? super JSONObject, Unit> emit) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(rawUrl, "rawUrl");
        Intrinsics.checkNotNullParameter(formatId, "formatId");
        Intrinsics.checkNotNullParameter(emit, "emit");
        worker.execute(new Runnable() { // from class: com.ak.grab.Engine$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                Engine.streamUrl$lambda$47(ctx, emit, rawUrl, formatId);
            }
        });
    }

    public final JSONObject summary() throws JSONException {
        int size;
        Collection<Job> collectionValues = jobs.values();
        Intrinsics.checkNotNullExpressionValue(collectionValues, "<get-values>(...)");
        List list = CollectionsKt.toList(collectionValues);
        JSONArray jSONArray = new JSONArray();
        List list2 = list;
        Iterator it = list2.iterator();
        while (it.hasNext()) {
            jSONArray.put(((Job) it.next()).toJson());
        }
        int i = 0;
        if (list.isEmpty()) {
            size = 0;
        } else {
            Iterator it2 = list2.iterator();
            int pct = 0;
            while (it2.hasNext()) {
                pct += ((Job) it2.next()).getPct();
            }
            size = pct / list.size();
        }
        JSONObject jSONObject = new JSONObject();
        if (!(list2 instanceof Collection) || !list2.isEmpty()) {
            Iterator it3 = list2.iterator();
            while (it3.hasNext()) {
                if (Intrinsics.areEqual(((Job) it3.next()).getState(), "running") && (i = i + 1) < 0) {
                    CollectionsKt.throwCountOverflow();
                }
            }
        }
        jSONObject.put("active", i);
        jSONObject.put("total", list.size());
        jSONObject.put("pct", size);
        jSONObject.put("jobs", jSONArray);
        return jSONObject;
    }

    public final void update(final Context ctx, final Function1<? super JSONObject, Unit> emit) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(emit, "emit");
        worker.execute(new Runnable() { // from class: com.ak.grab.Engine$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                Engine.update$lambda$84(ctx, emit);
            }
        });
    }
}
