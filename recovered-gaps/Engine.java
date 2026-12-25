/*
 * Decompiled with CFR 0.152.
 * 
 * Could not load the following classes:
 *  android.content.Context
 *  android.database.Cursor
 *  android.net.Uri
 *  android.os.Build$VERSION
 *  android.os.Environment
 *  android.provider.MediaStore$Audio$Media
 *  android.provider.MediaStore$Downloads
 *  android.provider.MediaStore$Video$Media
 *  android.util.Log
 *  com.ak.grab.AudioQuality
 *  com.ak.grab.CookieStore
 *  com.ak.grab.ErrorText
 *  com.ak.grab.Folders
 *  com.ak.grab.History
 *  com.ak.grab.Job
 *  com.ak.grab.JobStore
 *  com.ak.grab.LinkResolver
 *  com.ak.grab.LinkResolver$Hop
 *  com.ak.grab.PoTokenMinter
 *  com.ak.grab.PoTokenMinter$Companion
 *  com.ak.grab.QueueText
 *  com.ak.grab.SavedFile
 *  com.ak.grab.Settings
 *  com.yausername.ffmpeg.FFmpeg
 *  com.yausername.youtubedl_android.YoutubeDL
 *  com.yausername.youtubedl_android.YoutubeDL$UpdateChannel
 *  com.yausername.youtubedl_android.YoutubeDL$UpdateChannel$STABLE
 *  com.yausername.youtubedl_android.YoutubeDLRequest
 *  kotlin.Metadata
 *  kotlin.Pair
 *  kotlin.Result
 *  kotlin.Result$Companion
 *  kotlin.ResultKt
 *  kotlin.TuplesKt
 *  kotlin.Unit
 *  kotlin.collections.CollectionsKt
 *  kotlin.collections.MapsKt
 *  kotlin.comparisons.ComparisonsKt
 *  kotlin.io.ByteStreamsKt
 *  kotlin.io.CloseableKt
 *  kotlin.io.FilesKt
 *  kotlin.io.TextStreamsKt
 *  kotlin.jvm.functions.Function1
 *  kotlin.jvm.functions.Function2
 *  kotlin.jvm.functions.Function3
 *  kotlin.jvm.internal.Intrinsics
 *  kotlin.jvm.internal.Ref$BooleanRef
 *  kotlin.jvm.internal.Ref$ObjectRef
 *  kotlin.jvm.internal.StringCompanionObject
 *  kotlin.random.Random
 *  kotlin.ranges.IntRange
 *  kotlin.ranges.RangesKt
 *  kotlin.sequences.Sequence
 *  kotlin.sequences.SequencesKt
 *  kotlin.text.CharsKt
 *  kotlin.text.Charsets
 *  kotlin.text.MatchResult
 *  kotlin.text.Regex
 *  kotlin.text.StringsKt
 *  org.json.JSONArray
 *  org.json.JSONObject
 */
package com.ak.grab;

import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.provider.MediaStore;
import android.util.Log;
import com.ak.grab.AudioQuality;
import com.ak.grab.CookieStore;
import com.ak.grab.Engine;
import com.ak.grab.Engine$$ExternalSyntheticLambda0;
import com.ak.grab.Engine$$ExternalSyntheticLambda1;
import com.ak.grab.Engine$$ExternalSyntheticLambda10;
import com.ak.grab.Engine$$ExternalSyntheticLambda11;
import com.ak.grab.Engine$$ExternalSyntheticLambda12;
import com.ak.grab.Engine$$ExternalSyntheticLambda2;
import com.ak.grab.Engine$$ExternalSyntheticLambda3;
import com.ak.grab.Engine$$ExternalSyntheticLambda4;
import com.ak.grab.Engine$$ExternalSyntheticLambda5;
import com.ak.grab.Engine$$ExternalSyntheticLambda6;
import com.ak.grab.Engine$$ExternalSyntheticLambda7;
import com.ak.grab.Engine$$ExternalSyntheticLambda9;
import com.ak.grab.ErrorText;
import com.ak.grab.Folders;
import com.ak.grab.History;
import com.ak.grab.Job;
import com.ak.grab.JobStore;
import com.ak.grab.LinkResolver;
import com.ak.grab.PoTokenMinter;
import com.ak.grab.QueueText;
import com.ak.grab.SavedFile;
import com.ak.grab.Settings;
import com.yausername.ffmpeg.FFmpeg;
import com.yausername.youtubedl_android.YoutubeDL;
import com.yausername.youtubedl_android.YoutubeDLRequest;
import java.io.BufferedInputStream;
import java.io.BufferedReader;
import java.io.Closeable;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.io.PrintWriter;
import java.io.Reader;
import java.io.Serializable;
import java.io.StringWriter;
import java.io.Writer;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLConnection;
import java.net.URLEncoder;
import java.nio.charset.Charset;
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
import java.util.zip.ZipInputStream;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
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
import kotlin.sequences.Sequence;
import kotlin.sequences.SequencesKt;
import kotlin.text.CharsKt;
import kotlin.text.Charsets;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import org.json.JSONArray;
import org.json.JSONObject;

/*
 * Illegal identifiers - consider using --renameillegalidents true
 */
@Metadata(d1={"\u0000\u00e6\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010#\n\u0002\u0010\"\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0010 \n\u0002\b\u0002\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0010$\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0010\u0006\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u000e\n\u0002\u0018\u0002\n\u0002\b\u0015\n\u0002\u0018\u0002\n\u0002\b\u0011\n\u0002\u0010\u0003\n\u0002\b\u0007\b\u00c6\u0002\u0018\u00002\u00020\u0001:\b\u00c8\u0001\u00c9\u0001\u00ca\u0001\u00cb\u0001B\u0007\b\u0002\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010G\u001a\u00020!2\u0006\u0010H\u001a\u00020IJ\u000e\u0010J\u001a\u00020!2\u0006\u0010H\u001a\u00020IJ\u0010\u0010K\u001a\u00020L2\u0006\u0010M\u001a\u00020 H\u0002J\u008c\u0001\u0010N\u001a\u00020O2\u0006\u0010P\u001a\u00020I2\u0006\u0010Q\u001a\u00020\u00042\u0006\u0010R\u001a\u00020\u00042\u0006\u0010S\u001a\u00020\u00042\u0006\u0010T\u001a\u00020\u00042\u0006\u0010U\u001a\u00020\u00042\u0006\u0010V\u001a\u00020\f2\b\u0010W\u001a\u0004\u0018\u00010\u00042\u0006\u0010X\u001a\u00020\f2\b\u0010Y\u001a\u0004\u0018\u00010\u00042\b\u0010Z\u001a\u0004\u0018\u00010\u00042\b\u0010[\u001a\u0004\u0018\u00010\u00042\u0006\u0010\\\u001a\u00020]2\u0006\u0010^\u001a\u00020\f2\n\b\u0002\u0010_\u001a\u0004\u0018\u00010\u0004H\u0002J\u0006\u0010`\u001a\u00020!J\u000e\u0010a\u001a\u00020!2\u0006\u0010b\u001a\u00020\u0004J\u0006\u0010c\u001a\u00020!J\u0010\u0010d\u001a\u00020!2\u0006\u0010e\u001a\u00020]H\u0002J(\u0010f\u001a\b\u0012\u0004\u0012\u00020]0g2\u0006\u0010\\\u001a\u00020]2\b\u0010h\u001a\u0004\u0018\u00010\u00042\u0006\u0010i\u001a\u00020jH\u0002J\u0010\u0010k\u001a\u00020l2\u0006\u0010m\u001a\u00020\u0004H\u0002J\u0016\u0010n\u001a\u00020\f2\u0006\u0010H\u001a\u00020I2\u0006\u0010o\u001a\u00020\u0004Jn\u0010p\u001a\u00020\u00042\u0006\u0010H\u001a\u00020I2\u0006\u0010q\u001a\u00020\u00042\u0006\u0010R\u001a\u00020\u00042\u0006\u0010S\u001a\u00020\u00042\b\b\u0002\u0010T\u001a\u00020\u00042\b\b\u0002\u0010U\u001a\u00020\u00042\b\b\u0002\u0010V\u001a\u00020\f2\n\b\u0002\u0010_\u001a\u0004\u0018\u00010\u00042\b\b\u0002\u0010^\u001a\u00020\f2\u0012\u0010r\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!0\u001fJn\u0010s\u001a\u00020!2\u0006\u0010H\u001a\u00020I2\u0006\u0010b\u001a\u00020\u00042\u0006\u0010q\u001a\u00020\u00042\u0006\u0010R\u001a\u00020\u00042\u0006\u0010S\u001a\u00020\u00042\u0006\u0010T\u001a\u00020\u00042\u0006\u0010U\u001a\u00020\u00042\u0006\u0010V\u001a\u00020\f2\b\u0010_\u001a\u0004\u0018\u00010\u00042\u0006\u0010^\u001a\u00020\f2\u0012\u0010r\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!0\u001fH\u0002Jv\u0010t\u001a\u00020!2\u0006\u0010H\u001a\u00020I2\f\u0010u\u001a\b\u0012\u0004\u0012\u00020\u00040g2\u0006\u0010R\u001a\u00020\u00042\u0006\u0010S\u001a\u00020\u00042\u0006\u0010T\u001a\u00020\u00042\u0006\u0010U\u001a\u00020\u00042\u0006\u0010V\u001a\u00020\f2\u0006\u0010^\u001a\u00020\f2\u0012\u0010r\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!0\u001f2\u0014\b\u0002\u0010v\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u001d0wJ.\u0010x\u001a\u0004\u0018\u00010]2\u0006\u0010y\u001a\u00020]2\u0006\u0010z\u001a\u00020\u00042\u0012\u0010{\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!0\u001fH\u0002J=\u0010|\u001a\u00020}2\u0006\u0010P\u001a\u00020I2\u0006\u0010~\u001a\u00020]2\u0006\u0010\u007f\u001a\u00020\u00062\u0007\u0010\u0080\u0001\u001a\u00020\u00062\u0012\u0010{\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!0\u001fH\u0002J\u0013\u0010\u0081\u0001\u001a\u0004\u0018\u00010]2\u0006\u0010P\u001a\u00020IH\u0002JA\u0010\u0082\u0001\u001a\u00020 2\u0007\u0010\u0083\u0001\u001a\u00020\u00042\t\b\u0002\u0010\u0084\u0001\u001a\u00020\u00042\n\b\u0002\u0010\u0085\u0001\u001a\u00030\u0086\u00012\t\b\u0002\u0010\u0087\u0001\u001a\u00020j2\u000b\b\u0002\u0010\u0088\u0001\u001a\u0004\u0018\u00010 H\u0002J3\u0010\u0089\u0001\u001a\u00020!2\u0006\u0010H\u001a\u00020I2\u0006\u0010o\u001a\u00020\u00042\u0006\u0010U\u001a\u00020\u00042\u0012\u0010r\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!0\u001fJ\u001d\u0010\u008a\u0001\u001a\u0004\u0018\u00010]2\u0006\u0010P\u001a\u00020I2\b\u0010\u008b\u0001\u001a\u00030\u008c\u0001H\u0002J+\u0010\u008d\u0001\u001a\u00030\u008e\u00012\u0007\u0010\u008f\u0001\u001a\u00020\u00152\r\u0010\u0090\u0001\u001a\b\u0012\u0004\u0012\u00020\u00040g2\u0007\u0010\u0091\u0001\u001a\u00020]H\u0002J\u0013\u0010\u0092\u0001\u001a\u0004\u0018\u00010\u00152\u0006\u0010P\u001a\u00020IH\u0002J\t\u0010\u0093\u0001\u001a\u0004\u0018\u00010\u0004J\u0012\u0010\u0094\u0001\u001a\u00020!2\u0007\u0010\u0095\u0001\u001a\u00020]H\u0002J\u0011\u0010\u0096\u0001\u001a\u00020\u00042\u0006\u0010m\u001a\u00020\u0004H\u0002J\u0012\u0010\u0097\u0001\u001a\u00020\u00042\u0007\u0010\u0098\u0001\u001a\u00020\u0004H\u0002J\u0012\u0010\u0099\u0001\u001a\u00020\u00042\u0007\u0010\u009a\u0001\u001a\u00020\u0004H\u0002J\u0011\u0010\u009b\u0001\u001a\u00020\f2\u0006\u0010~\u001a\u00020]H\u0002J \u0010\u009c\u0001\u001a\u0011\u0012\u0004\u0012\u00020\u0006\u0012\u0006\u0012\u0004\u0018\u00010\u00040\u009d\u00012\u0006\u0010Q\u001a\u00020\u0004H\u0002J\u0013\u0010\u009e\u0001\u001a\u0004\u0018\u00010\u00042\u0006\u0010z\u001a\u00020\u0004H\u0002J\u001c\u0010\u009e\u0001\u001a\u0004\u0018\u00010\u00042\u0006\u0010Q\u001a\u00020\u00042\u0007\u0010\u009f\u0001\u001a\u00020\u0004H\u0002J\u000f\u0010\u00a0\u0001\u001a\u00020\f2\u0006\u0010H\u001a\u00020IJ\u0011\u0010\u00a1\u0001\u001a\u00020\f2\u0006\u0010b\u001a\u00020\u0004H\u0002J\u0012\u0010\u00a2\u0001\u001a\u00020\f2\u0007\u0010\u009a\u0001\u001a\u00020\u0004H\u0002J\u0007\u0010\u00a3\u0001\u001a\u00020LJ\u000f\u0010\u00a4\u0001\u001a\u00020L2\u0006\u0010H\u001a\u00020IJ#\u0010\u00a5\u0001\u001a\u00020!2\u0006\u0010H\u001a\u00020I2\u0012\u0010r\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!0\u001fJ\u001b\u0010\u00a6\u0001\u001a\u0004\u0018\u00010]2\u0006\u0010H\u001a\u00020I2\u0006\u0010o\u001a\u00020\u0004H\u0002J\u001c\u0010\u00a7\u0001\u001a\u00030\u0086\u00012\u0007\u0010\u00a8\u0001\u001a\u00020\u00152\u0007\u0010\u00a9\u0001\u001a\u00020]H\u0002J\u0012\u0010\u00aa\u0001\u001a\u00020\u00042\u0007\u0010\u00ab\u0001\u001a\u00020\u0004H\u0002J\u000f\u0010\u00ac\u0001\u001a\u00020\f2\u0006\u0010H\u001a\u00020IJ\u000f\u0010\u00ad\u0001\u001a\u00020\u00042\u0006\u0010H\u001a\u00020IJ\u0014\u0010\u00ae\u0001\u001a\u0004\u0018\u00010\u00042\u0007\u0010\u00af\u0001\u001a\u00020\u0004H\u0002J6\u0010\u00b0\u0001\u001a\u00020!2\u0006\u0010H\u001a\u00020I2\u0006\u0010q\u001a\u00020\u00042\t\b\u0002\u0010\u00b1\u0001\u001a\u00020\f2\u0012\u0010r\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!0\u001fJ\u0018\u0010\u00b2\u0001\u001a\u00030\u00b3\u00012\u0006\u0010H\u001a\u00020I2\u0006\u0010~\u001a\u00020]J!\u0010\u00b4\u0001\u001a\t\u0012\u0005\u0012\u00030\u00b3\u00010g2\u0006\u0010H\u001a\u00020I2\u0007\u0010\u00b5\u0001\u001a\u00020lH\u0002J\u0014\u0010\u00b6\u0001\u001a\u0005\u0018\u00010\u008c\u00012\u0006\u0010Q\u001a\u00020\u0004H\u0002J\u001d\u0010\u00b7\u0001\u001a\u0004\u0018\u00010]2\u0006\u0010\\\u001a\u00020]2\b\u0010h\u001a\u0004\u0018\u00010\u0004H\u0002J!\u0010\u00b8\u0001\u001a\u0011\u0012\u0004\u0012\u00020\u0004\u0012\u0006\u0012\u0004\u0018\u00010\u00040\u009d\u00012\u0007\u0010\u0098\u0001\u001a\u00020\u0004H\u0002J\u000f\u0010\u00b9\u0001\u001a\u00020!2\u0006\u0010H\u001a\u00020IJ\u0012\u0010\u00ba\u0001\u001a\u00020\u00042\u0007\u0010\u00ab\u0001\u001a\u00020\u0004H\u0002J'\u0010\u00bb\u0001\u001a\u00020!2\u0006\u0010Q\u001a\u00020\u00042\u0006\u0010S\u001a\u00020\u00042\u0006\u0010_\u001a\u00020\u00042\u0006\u0010R\u001a\u00020\u0004J\u0012\u0010\u00bc\u0001\u001a\u00020j2\u0007\u0010\u00af\u0001\u001a\u00020\u0004H\u0002J3\u0010\u00bd\u0001\u001a\u00020!2\u0006\u0010H\u001a\u00020I2\u0006\u0010q\u001a\u00020\u00042\u0006\u0010_\u001a\u00020\u00042\u0012\u0010r\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!0\u001fJ\u0011\u0010\u00be\u0001\u001a\u00020L2\u0006\u0010M\u001a\u00020 H\u0002J\u0007\u0010\u00bf\u0001\u001a\u00020 J;\u0010\u00c0\u0001\u001a\b\u0012\u0004\u0012\u00020]0g2\u0006\u0010Q\u001a\u00020\u00042\u0006\u0010R\u001a\u00020\u00042\u0006\u0010\\\u001a\u00020]2\u0012\u0010{\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!0\u001fH\u0002J\u0013\u0010\u00c1\u0001\u001a\u00030\u0086\u00012\u0007\u0010\u00af\u0001\u001a\u00020\u0004H\u0002J\u0011\u0010\u00c2\u0001\u001a\u00020\u00042\u0006\u0010Q\u001a\u00020\u0004H\u0002J\u0013\u0010\u00c3\u0001\u001a\u00020\u00042\b\u0010\u00c4\u0001\u001a\u00030\u00c5\u0001H\u0002J#\u0010\u00c6\u0001\u001a\u00020!2\u0006\u0010H\u001a\u00020I2\u0012\u0010r\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!0\u001fJ\u0013\u0010\u00c7\u0001\u001a\u0004\u0018\u00010\u00042\u0006\u0010Q\u001a\u00020\u0004H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u000b\u001a\u00020\f8F\u00a2\u0006\u0006\u001a\u0004\b\r\u0010\u000eR\u000e\u0010\u000f\u001a\u00020\fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\"\u0010\u0011\u001a\u0004\u0018\u00010\u00042\b\u0010\u0010\u001a\u0004\u0018\u00010\u0004@BX\u0086\u000e\u00a2\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u0010\u0010\u0014\u001a\u0004\u0018\u00010\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0017\u001a\u0004\u0018\u00010\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0019\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u001b0\u001aX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u001c\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u001d0\u001aX\u0082\u0004\u00a2\u0006\u0002\n\u0000R(\u0010\u001e\u001a\u0010\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!\u0018\u00010\u001fX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\b\"\u0010#\"\u0004\b$\u0010%R(\u0010&\u001a\u0010\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020!\u0018\u00010\u001fX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\b'\u0010#\"\u0004\b(\u0010%R.\u0010)\u001a\u0016\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020!\u0018\u00010*X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\b+\u0010,\"\u0004\b-\u0010.R\u0016\u0010/\u001a\n 1*\u0004\u0018\u00010000X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u00102\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020 0\u001aX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u00103\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u001aX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00104\u001a\u00020\fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001e\u00105\u001a\u00020\f2\u0006\u0010\u0010\u001a\u00020\f@BX\u0086\u000e\u00a2\u0006\b\n\u0000\u001a\u0004\b6\u0010\u000eR(\u00107\u001a\u0010\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!\u0018\u00010\u001fX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\b8\u0010#\"\u0004\b9\u0010%R\u000e\u0010:\u001a\u00020;X\u0082\u0004\u00a2\u0006\u0002\n\u0000R2\u0010<\u001a&\u0012\f\u0012\n 1*\u0004\u0018\u00010\u00040\u0004 1*\u0012\u0012\f\u0012\n 1*\u0004\u0018\u00010\u00040\u0004\u0018\u00010>0=X\u0082\u0004\u00a2\u0006\u0002\n\u0000R(\u0010?\u001a\u0010\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!\u0018\u00010\u001fX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\b@\u0010#\"\u0004\bA\u0010%R\u001e\u0010B\u001a\u00020\f2\u0006\u0010\u0010\u001a\u00020\f@BX\u0086\u000e\u00a2\u0006\b\n\u0000\u001a\u0004\bC\u0010\u000eR\u001e\u0010D\u001a\u00020\u00042\u0006\u0010\u0010\u001a\u00020\u0004@BX\u0086\u000e\u00a2\u0006\b\n\u0000\u001a\u0004\bE\u0010\u0013R\u0016\u0010F\u001a\n 1*\u0004\u0018\u00010000X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u00cc\u0001"}, d2={"Lcom/ak/grab/Engine;", "", "()V", "FOLDER", "", "MAX_PARALLEL", "", "SITE_NAME", "Lkotlin/text/Regex;", "SPEED", "TAG", "busy", "", "getBusy", "()Z", "canceled", "<set-?>", "error", "getError", "()Ljava/lang/String;", "ffCache", "Lcom/ak/grab/Engine$Ffmpeg;", "ffProbeDone", "ffProbeError", "inQueue", "jobs", "Ljava/util/concurrent/ConcurrentHashMap;", "Lcom/ak/grab/Job;", "livePicks", "Lcom/ak/grab/Engine$QueuePick;", "notify", "Lkotlin/Function1;", "Lorg/json/JSONObject;", "", "getNotify", "()Lkotlin/jvm/functions/Function1;", "setNotify", "(Lkotlin/jvm/functions/Function1;)V", "onFailed", "getOnFailed", "setOnFailed", "onSaved", "Lkotlin/Function2;", "getOnSaved", "()Lkotlin/jvm/functions/Function2;", "setOnSaved", "(Lkotlin/jvm/functions/Function2;)V", "pool", "Ljava/util/concurrent/ExecutorService;", "kotlin.jvm.PlatformType", "probeCache", "procs", "queueCanceled", "ready", "getReady", "sink", "getSink", "setSink", "slots", "Ljava/util/concurrent/Semaphore;", "stopped", "", "", "ui", "getUi", "setUi", "updating", "getUpdating", "version", "getVersion", "worker", "autoUpdate", "ctx", "Landroid/content/Context;", "boot", "buildFormats", "Lorg/json/JSONArray;", "info", "buildRequest", "Lcom/yausername/youtubedl_android/YoutubeDLRequest;", "app", "url", "mode", "quality", "audioFormat", "bitrate", "playlist", "client", "usePot", "visitor", "gvsPot", "playerPot", "outDir", "Ljava/io/File;", "verbose", "formatId", "cancel", "cancelJob", "jobId", "cancelQueue", "cleanupFragments", "dir", "collectNew", "", "dest", "startedAt", "", "collectionFor", "Landroid/net/Uri;", "mime", "deleteSaved", "uri", "download", "rawUrl", "emit", "downloadNow", "downloadQueue", "urls", "picks", "", "downloadTo", "target", "link", "out", "enforceCut", "Lcom/ak/grab/Engine$Cut;", "file", "from", "to", "ensureFfLibs", "ev", "kind", "msg", "p", "", "eta", "extra", "extractAudio", "fetchDirect", "d", "Lcom/ak/grab/Engine$Direct;", "ffRun", "Ljava/lang/ProcessBuilder;", "f", "args", "work", "ffmpeg", "ffmpegProbeError", "fixSymlinks", "root", "folderFor", "friendly", "raw", "fullUrl", "u", "hasAudio", "hop", "Lkotlin/Pair;", "httpGet", "agent", "init", "isStopped", "isTikTok", "jobsJson", "listSaved", "listSites", "localFileOf", "mediaSeconds", "ff", "input", "mimeOf", "name", "mp3Ready", "mp3Why", "parseDest", "line", "probe", "early", "publish", "Lcom/ak/grab/SavedFile;", "querySaved", "base", "resolveDirect", "resolveFile", "resolveLink", "resumeIfPending", "sanitizeName", "setQueuePick", "speedOf", "streamUrl", "subTracks", "summary", "tikwm", "timeSeconds", "titleOf", "trace", "t", "", "update", "videoIdOf", "Cut", "Direct", "Ffmpeg", "QueuePick", "app_release"}, k=1, mv={1, 9, 0}, xi=48)
public final class Engine {
    private static final String FOLDER = "AK Grab";
    public static final Engine INSTANCE = new Engine();
    public static final int MAX_PARALLEL = 3;
    private static final Regex SITE_NAME;
    private static final Regex SPEED;
    private static final String TAG = "AKEngine";
    private static volatile boolean canceled;
    private static volatile String error;
    private static volatile Ffmpeg ffCache;
    private static volatile boolean ffProbeDone;
    private static volatile String ffProbeError;
    private static volatile boolean inQueue;
    private static final ConcurrentHashMap<String, Job> jobs;
    private static final ConcurrentHashMap<String, QueuePick> livePicks;
    private static volatile Function1<? super JSONObject, Unit> notify;
    private static volatile Function1<? super String, Unit> onFailed;
    private static volatile Function2<? super String, ? super String, Unit> onSaved;
    private static final ExecutorService pool;
    private static final ConcurrentHashMap<String, JSONObject> probeCache;
    private static final ConcurrentHashMap<String, String> procs;
    private static volatile boolean queueCanceled;
    private static volatile boolean ready;
    private static volatile Function1<? super JSONObject, Unit> sink;
    private static final Semaphore slots;
    private static final Set<String> stopped;
    private static volatile Function1<? super JSONObject, Unit> ui;
    private static volatile boolean updating;
    private static volatile String version;
    private static final ExecutorService worker;

    public static /* synthetic */ void $r8$lambda$-Dvit_jx7PNYhmVpSNqnETITSNE(Context context, Function1 function1, String string, String string2) {
        Engine.streamUrl$lambda$47(context, function1, string, string2);
    }

    public static /* synthetic */ void $r8$lambda$6vh-1OLA5-wwbU_fznWbH2xB1jA(Context context) {
        Engine.autoUpdate$lambda$11(context);
    }

    public static /* synthetic */ void $r8$lambda$CM3NuAhppixPMNhEwQ3IqoGGJjc(Context context, Function1 function1) {
        Engine.update$lambda$84(context, function1);
    }

    public static /* synthetic */ Thread $r8$lambda$D6_YSgfMHV9xB2Om3aYE-cAK9Gk(Runnable runnable) {
        return Engine.pool$lambda$3(runnable);
    }

    public static /* synthetic */ Pair $r8$lambda$QPG74Rpw8VAdgB7ZgZOW6O8DZUQ(String string) {
        return Engine.resolveLink$lambda$40(string);
    }

    public static /* synthetic */ void $r8$lambda$XCAsF70jQNQVc9Sfa1Av0CCz0Z8(Context context, Function1 function1, String string, String string2) {
        Engine.extractAudio$lambda$89(context, function1, string, string2);
    }

    public static /* synthetic */ void $r8$lambda$nfLKx23F4EBjYUOQCGctTVCVt_8(Function1 function1, Context context, String string, Ref.ObjectRef objectRef, Ref.ObjectRef objectRef2, Ref.ObjectRef objectRef3, CountDownLatch countDownLatch) {
        Engine.downloadNow$lambda$20(function1, context, string, objectRef, objectRef2, objectRef3, countDownLatch);
    }

    public static /* synthetic */ void $r8$lambda$noLKlbcIkk5f-EU9tpSligTHYxM(Context context, Function1 function1, String string, boolean bl) {
        Engine.probe$lambda$55(context, function1, string, bl);
    }

    public static /* synthetic */ void $r8$lambda$qhn__q66hj8e95Q2EAM9xdDQvhQ(String string, List list, Context context, Function1 function1, Map map, String string2, String string3, String string4, String string5, boolean bl, boolean bl2) {
        Engine.downloadQueue$lambda$34(string, list, context, function1, map, string2, string3, string4, string5, bl, bl2);
    }

    public static /* synthetic */ void $r8$lambda$rk4hOQPMgpQgLTQPoYSsF7Bkbwo(Context context) {
        Engine.boot$lambda$4(context);
    }

    public static /* synthetic */ void $r8$lambda$st-2StSz3wuGGD6bC_wNfKpF93I(Context context, Function1 function1) {
        Engine.listSites$lambda$38(context, function1);
    }

    public static /* synthetic */ void $r8$lambda$uTYr65cMM3_nvbbnJRYQOBT62IY(String string, Context context, String string2, String string3, String string4, String string5, String string6, boolean bl, String string7, boolean bl2, Function1 function1) {
        Engine.download$lambda$17(string, context, string2, string3, string4, string5, string6, bl, string7, bl2, function1);
    }

    public static /* synthetic */ Thread $r8$lambda$zouulOlySDwXofll0hlYxqX6Qak(Runnable runnable) {
        return Engine.worker$lambda$1(runnable);
    }

    static {
        worker = Executors.newSingleThreadExecutor(new Engine$$ExternalSyntheticLambda9());
        probeCache = new ConcurrentHashMap();
        pool = Executors.newFixedThreadPool(3, new Engine$$ExternalSyntheticLambda10());
        slots = new Semaphore(3);
        jobs = new ConcurrentHashMap();
        procs = new ConcurrentHashMap();
        version = "-";
        stopped = Collections.newSetFromMap(new ConcurrentHashMap());
        livePicks = new ConcurrentHashMap();
        SITE_NAME = new Regex("^[A-Za-z0-9_.:-]+$");
        SPEED = new Regex("at\\s+([0-9.]+)\\s*([KMGT]?i?B)/s");
    }

    private Engine() {
    }

    public static final /* synthetic */ JSONObject access$ev(Engine engine, String string, String string2, double d, long l, JSONObject jSONObject) {
        return engine.ev(string, string2, d, l, jSONObject);
    }

    public static final /* synthetic */ String access$parseDest(Engine engine, String string) {
        return engine.parseDest(string);
    }

    public static final /* synthetic */ long access$speedOf(Engine engine, String string) {
        return engine.speedOf(string);
    }

    /*
     * Unable to fully structure code
     * Could not resolve type clashes
     */
    private static final void autoUpdate$lambda$11(Context var0) {
        Intrinsics.checkNotNullParameter((Object)var0 /* !! */ , (String)"$ctx");
        if (!Engine.INSTANCE.init(var0 /* !! */ )) {
            return;
        }
        var4_3 = var0 /* !! */ .getSharedPreferences("akgrab", 0);
        var1_4 = var4_3.getLong("lastEngineUpdate", 0L);
        if (System.currentTimeMillis() - var1_4 < 86400000L) {
            return;
        }
        Log.i((String)"AKEngine", (String)"auto updating yt-dlp");
        var5_5 = YoutubeDL.getInstance();
        var3_6 = var0 /* !! */ .getApplicationContext();
        Intrinsics.checkNotNullExpressionValue((Object)var3_6, (String)"getApplicationContext(...)");
        var5_5.updateYoutubeDL((Context)var3_6, (YoutubeDL.UpdateChannel)YoutubeDL.UpdateChannel.STABLE.INSTANCE);
        var3_6 = YoutubeDL.getInstance().version(var0 /* !! */ .getApplicationContext());
        var0 /* !! */  = var3_6;
        if (var3_6 != null) ** GOTO lbl26
        try {
            var0 /* !! */  = Engine.version;
            ** GOTO lbl26
        }
        catch (Throwable var0_1) {
            try {
                var0 /* !! */  = Engine.version;
lbl26:
                // 3 sources

                Engine.version = var0 /* !! */ ;
                var4_3.edit().putLong("lastEngineUpdate", System.currentTimeMillis()).apply();
                var0 /* !! */  = Engine.version;
                var3_6 = new StringBuilder("engine now ");
                Log.i((String)"AKEngine", (String)var3_6.append((String)var0 /* !! */ ).toString());
            }
            catch (Throwable var0_2) {
                Log.w((String)"AKEngine", (String)"auto update failed", (Throwable)var0_2);
            }
        }
    }

    private static final void boot$lambda$4(Context context) {
        Intrinsics.checkNotNullParameter((Object)context, (String)"$ctx");
        INSTANCE.init(context);
    }

    /*
     * Unable to fully structure code
     * Could not resolve type clashes
     */
    private final JSONArray buildFormats(JSONObject var1_1) {
        var17_2 = new JSONArray();
        var19_3 = var1_1.optJSONArray("formats");
        if (var19_3 == null) {
            return var17_2;
        }
        var2_4 = var1_1.optDouble("duration", 0.0);
        var7_5 = var19_3.length();
        var6_6 = 0;
        var10_7 = 0L;
        while (true) {
            var20_12 = "filesize_approx";
            var18_11 = "filesize";
            var23_14 = "vcodec";
            var21_13 = "acodec";
            var1_1 = "none";
            if (var6_6 >= var7_5) break;
            var18_11 = var19_3.optJSONObject(var6_6);
            if (var18_11 == null) {
                var14_10 = var10_7;
            } else {
                var1_1 = var18_11.optString("acodec", "none");
                var14_10 = var10_7;
                if (!Intrinsics.areEqual((Object)var1_1, (Object)"none")) {
                    Intrinsics.checkNotNull((Object)var1_1);
                    if (((CharSequence)var1_1).length() == 0) {
                        var14_10 = var10_7;
                    } else {
                        var14_10 = var10_7;
                        if (Intrinsics.areEqual((Object)var18_11.optString("vcodec", "none"), (Object)"none")) {
                            var14_10 = var12_9 = var18_11.optLong("filesize", 0L);
                            if (var12_9 <= 0L) {
                                var14_10 = var18_11.optLong("filesize_approx", 0L);
                            }
                            var12_9 = var14_10;
                            if (var14_10 <= 0L) {
                                var4_8 = var18_11.optDouble("tbr", 0.0);
                                var12_9 = var14_10;
                                if (var4_8 > 0.0) {
                                    var12_9 = var14_10;
                                    if (var2_4 > 0.0) {
                                        var12_9 = (long)(var4_8 * (double)1000 / (double)8 * var2_4);
                                    }
                                }
                            }
                            var14_10 = var10_7;
                            if (var12_9 > var10_7) {
                                var14_10 = var12_9;
                            }
                        }
                    }
                }
            }
            ++var6_6;
            var10_7 = var14_10;
        }
        var22_15 = new HashMap<K, V>();
        var7_5 = var19_3.length();
        var12_9 = var10_7;
        for (var6_6 = 0; var6_6 < var7_5; ++var6_6) {
            var28_23 /* !! */  = var19_3.optJSONObject(var6_6);
            if (var28_23 /* !! */  == null || Intrinsics.areEqual((Object)(var26_21 = var28_23 /* !! */ .optString(var23_14, (String)var1_1)), (Object)var1_1)) continue;
            Intrinsics.checkNotNull((Object)var26_21);
            if (((CharSequence)var26_21).length() == 0 || (var9_17 = var28_23 /* !! */ .optInt("height", 0)) <= 0) continue;
            var24_19 = var28_23 /* !! */ .optString("ext", "");
            var25_20 = var28_23 /* !! */ .optString(var21_13, (String)var1_1);
            var10_7 = var14_10 = var28_23 /* !! */ .optLong(var18_11, 0L);
            if (var14_10 <= 0L) {
                var10_7 = var28_23 /* !! */ .optLong(var20_12, 0L);
            }
            if (var10_7 <= 0L && (var4_8 = var28_23 /* !! */ .optDouble("tbr", 0.0)) > 0.0 && var2_4 > 0.0) {
                var10_7 = (long)(var4_8 * (double)1000 / (double)8 * var2_4);
            }
            var27_22 = var28_23 /* !! */ .optString("format_id", "");
            Intrinsics.checkNotNull((Object)var27_22);
            if (((CharSequence)var27_22).length() == 0) continue;
            var8_16 = var28_23 /* !! */ .optInt("fps", 0);
            var28_23 /* !! */  = StringsKt.take((String)var26_21, (int)4);
            var28_23 /* !! */  = var9_17 + "|" + var24_19 + "|" + (String)var28_23 /* !! */ ;
            if (Intrinsics.areEqual((Object)var25_20, (Object)var1_1)) ** GOTO lbl-1000
            Intrinsics.checkNotNull((Object)var25_20);
            if (((CharSequence)var25_20).length() > 0) {
                var16_18 = true;
            } else lbl-1000:
            // 2 sources

            {
                var16_18 = false;
            }
            var14_10 = var10_7;
            if (!var16_18) {
                var14_10 = var10_7;
                if (var12_9 > 0L) {
                    var14_10 = var10_7 + var12_9;
                }
            }
            var29_24 = new JSONObject();
            var29_24.put("id", (Object)var27_22);
            var29_24.put("height", var9_17);
            var29_24.put("ext", (Object)var24_19);
            var29_24.put(var23_14, (Object)var26_21);
            var29_24.put(var21_13, (Object)var25_20);
            var29_24.put("fps", var8_16);
            var29_24.put("size", var14_10);
            var29_24.put("muxed", var16_18);
            var29_24.put("merges", var16_18 ^ true);
            var24_19 = (JSONObject)var22_15.get(var28_23 /* !! */ );
            if (var24_19 != null && var29_24.optLong("size") <= var24_19.optLong("size")) continue;
            ((Map)var22_15).put(var28_23 /* !! */ , var29_24);
        }
        var1_1 = var22_15.values();
        Intrinsics.checkNotNullExpressionValue((Object)var1_1, (String)"<get-values>(...)");
        var1_1 = CollectionsKt.sortedWith((Iterable)((Iterable)var1_1), (Comparator)new Comparator(new Comparator(){

            public final int compare(T t, T t2) {
                return ComparisonsKt.compareValues((Comparable)Integer.valueOf(((JSONObject)t2).optInt("height")), (Comparable)Integer.valueOf(((JSONObject)t).optInt("height")));
            }
        }){
            final Comparator $this_thenByDescending;
            {
                this.$this_thenByDescending = comparator;
            }

            public final int compare(T t, T t2) {
                int n = this.$this_thenByDescending.compare(t, t2);
                if (n == 0) {
                    n = ComparisonsKt.compareValues((Comparable)Long.valueOf(((JSONObject)t2).optLong("size")), (Comparable)Long.valueOf(((JSONObject)t).optLong("size")));
                }
                return n;
            }
        }).iterator();
        while (var1_1.hasNext()) {
            var17_2.put((Object)((JSONObject)var1_1.next()));
        }
        return var17_2;
    }

    private final YoutubeDLRequest buildRequest(Context object, String object2, String object3, String object4, String string, String string2, boolean bl, String string3, boolean bl2, String string4, String string5, String string6, File object5, boolean bl3, String string7) {
        int n;
        YoutubeDLRequest youtubeDLRequest = new YoutubeDLRequest((String)object2);
        object2 = ((Object)StringsKt.trim((CharSequence)Settings.INSTANCE.nameTemplate((Context)object))).toString();
        CharSequence charSequence = (CharSequence)object2;
        if (charSequence.length() != 0) {
            if (StringsKt.contains$default((CharSequence)charSequence, (CharSequence)"%(", (boolean)false, (int)2, null)) {
                object2 = StringsKt.take((String)StringsKt.trimStart((String)StringsKt.replace$default((String)object2, (String)"..", (String)"", (boolean)false, (int)4, null), (char[])new char[]{'/', '\\'}), (int)160);
            } else {
                object2 = StringsKt.take((String)StringsKt.replace$default((String)object2, (String)"/", (String)"-", (boolean)false, (int)4, null), (int)120);
                object2 = (String)object2 + ".%(ext)s";
            }
        }
        int n2 = 0;
        if (((CharSequence)object2).length() > 0) {
            n2 = 1;
        }
        object2 = n2 != 0 && bl ? new File((File)object5, "%(playlist_title,playlist_id|playlist).80B/" + (String)object2) : (n2 != 0 ? new File((File)object5, (String)object2) : (bl ? new File((File)object5, "%(playlist_title,playlist_id|playlist).80B/%(playlist_index)02d - %(title).100B [%(id)s].%(ext)s") : new File((File)object5, "%(title).120B [%(id)s].%(ext)s")));
        object2 = ((File)object2).getAbsolutePath();
        Intrinsics.checkNotNullExpressionValue((Object)object2, (String)"getAbsolutePath(...)");
        youtubeDLRequest.addOption("-o", (String)object2);
        youtubeDLRequest.addOption("--no-mtime");
        if (bl) {
            youtubeDLRequest.addOption("--yes-playlist");
            youtubeDLRequest.addOption("--ignore-errors");
            n = Settings.INSTANCE.playlistStart((Context)object);
            n2 = Settings.INSTANCE.playlistEnd((Context)object);
            if (n > 0) {
                youtubeDLRequest.addOption("--playlist-start", String.valueOf(n));
            }
            if (n2 > 0) {
                youtubeDLRequest.addOption("--playlist-end", String.valueOf(n2));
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
        n = Settings.INSTANCE.trimStart((Context)object);
        n2 = Settings.INSTANCE.trimEnd((Context)object);
        if (n > 0 || n2 > 0) {
            object2 = n > 0 ? String.valueOf(n) : "0";
            object5 = n2 > 0 ? String.valueOf(n2) : "inf";
            youtubeDLRequest.addOption("--download-sections", "*" + (String)object2 + "-" + (String)object5);
            youtubeDLRequest.addOption("--force-keyframes-at-cuts");
        }
        if (Intrinsics.areEqual((Object)object3, (Object)"audio")) {
            if (string7 != null) {
                youtubeDLRequest.addOption("-f", string7);
            }
            object2 = "m4a";
            if (!Intrinsics.areEqual((Object)string, (Object)"m4a")) {
                object2 = "mp3";
            }
            youtubeDLRequest.addOption("-x");
            youtubeDLRequest.addOption("--audio-format", (String)object2);
            youtubeDLRequest.addOption("--audio-quality", AudioQuality.INSTANCE.option(string2, (String)object2));
            youtubeDLRequest.addOption("--embed-thumbnail");
            youtubeDLRequest.addOption("--add-metadata");
            youtubeDLRequest.addOption("--convert-thumbnails", "jpg");
        } else {
            object4 = StringsKt.toIntOrNull((String)object4);
            object2 = string7 != null ? string7 + "+ba/" + string7 + "/b" : (object4 != null && (Integer)object4 > 0 ? "bv*[height<=" + object4 + "]+ba/b[height<=" + object4 + "]/bv*+ba/b" : "bv*+ba/b");
            youtubeDLRequest.addOption("-f", (String)object2);
            object2 = object4 != null && (Integer)object4 > 0 ? "res:" + object4 + ",acodec:aac,ext:mp4:m4a" : "acodec:aac,ext:mp4:m4a";
            youtubeDLRequest.addOption("-S", (String)object2);
            youtubeDLRequest.addOption("--merge-output-format", "mp4");
            youtubeDLRequest.addOption("--keep-video");
        }
        if (!Intrinsics.areEqual((Object)object3, (Object)"audio") && Settings.INSTANCE.sponsorBlock((Context)object)) {
            youtubeDLRequest.addOption("--sponsorblock-remove", "sponsor,selfpromo,interaction");
        }
        object2 = ((Object)StringsKt.trim((CharSequence)Settings.INSTANCE.subsLang((Context)object))).toString();
        if (!Intrinsics.areEqual((Object)object3, (Object)"audio") && ((CharSequence)object2).length() > 0) {
            youtubeDLRequest.addOption("--write-subs");
            youtubeDLRequest.addOption("--write-auto-subs");
            youtubeDLRequest.addOption("--sub-langs", (String)object2 + ".*," + (String)object2);
            youtubeDLRequest.addOption("--sub-format", "srt/vtt/best");
            youtubeDLRequest.addOption("--convert-subs", "srt");
        }
        if (string3 != null) {
            object2 = new StringBuilder("youtube:player_client=").append(string3);
            if (bl2) {
                object3 = new ArrayList();
                if (string5 != null) {
                    ((ArrayList)object3).add(string3 + ".gvs+" + string5);
                }
                if (string6 != null) {
                    ((ArrayList)object3).add(string3 + ".player+" + string6);
                }
                if (((Collection)object3).isEmpty() ^ true) {
                    ((StringBuilder)object2).append(";po_token=").append(CollectionsKt.joinToString$default((Iterable)((Iterable)object3), (CharSequence)",", null, null, (int)0, null, null, (int)62, null));
                }
                if (string4 != null) {
                    ((StringBuilder)object2).append(";visitor_data=").append(string4);
                }
            }
            object2 = ((StringBuilder)object2).toString();
            Intrinsics.checkNotNullExpressionValue((Object)object2, (String)"toString(...)");
            youtubeDLRequest.addOption("--extractor-args", (String)object2);
            if (bl3) {
                youtubeDLRequest.addOption("-v");
            }
        }
        if ((object = CookieStore.INSTANCE.dumpIfAny((Context)object)) != null && ((File)object).exists() && ((File)object).length() > 0L) {
            object = ((File)object).getAbsolutePath();
            Intrinsics.checkNotNullExpressionValue((Object)object, (String)"getAbsolutePath(...)");
            youtubeDLRequest.addOption("--cookies", (String)object);
        }
        return youtubeDLRequest;
    }

    static /* synthetic */ YoutubeDLRequest buildRequest$default(Engine engine, Context context, String string, String string2, String string3, String string4, String string5, boolean bl, String string6, boolean bl2, String string7, String string8, String string9, File file, boolean bl3, String string10, int n, Object object) {
        block0: {
            if ((n & 0x4000) == 0) break block0;
            string10 = null;
        }
        return engine.buildRequest(context, string, string2, string3, string4, string5, bl, string6, bl2, string7, string8, string9, file, bl3, string10);
    }

    private final void cleanupFragments(File object) {
        block8: {
            block7: {
                Result.Companion object22 = Result.Companion;
                Engine throwable = this;
                File[] fileArray = ((File)object).listFiles();
                if (fileArray == null) break block7;
                Intrinsics.checkNotNull((Object)fileArray);
                for (File file : fileArray) {
                    if (!file.isFile()) continue;
                    Regex regex = new Regex("\\.f[0-9]+\\.");
                    object = file.getName();
                    Intrinsics.checkNotNullExpressionValue((Object)object, (String)"getName(...)");
                    if (!regex.containsMatchIn((CharSequence)object)) continue;
                    file.delete();
                }
                object = Unit.INSTANCE;
                break block8;
            }
            object = null;
        }
        try {
            Result.constructor-impl((Object)object);
        }
        catch (Throwable throwable) {
            object = Result.Companion;
            Result.constructor-impl((Object)ResultKt.createFailure((Throwable)throwable));
        }
    }

    private final List<File> collectNew(File object, String string, long l) {
        Serializable serializable;
        if (string != null && ((File)(serializable = new File(string))).exists() && ((File)serializable).isFile() && ((File)serializable).length() > 0L) {
            return CollectionsKt.listOf((Object)serializable);
        }
        long l2 = 3000;
        serializable = new ArrayList();
        object = SequencesKt.filter((Sequence)SequencesKt.filter((Sequence)((Sequence)FilesKt.walkTopDown((File)object)), (Function1)collectNew.1.INSTANCE), (Function1)((Function1)new Function1<File, Boolean>(l - l2){
            final long $cutoff;
            {
                this.$cutoff = l;
                super(1);
            }

            public final Boolean invoke(File file) {
                Intrinsics.checkNotNullParameter((Object)file, (String)"it");
                boolean bl = file.lastModified() >= this.$cutoff;
                return bl;
            }
        })).iterator();
        while (object.hasNext()) {
            ((ArrayList)serializable).add((File)object.next());
        }
        if (((ArrayList)serializable).isEmpty() && string != null && ((File)(object = new File(string))).exists() && ((File)object).isFile() && ((File)object).length() > 0L) {
            ((ArrayList)serializable).add(object);
        }
        return CollectionsKt.sortedWith((Iterable)((Iterable)((Object)serializable)), (Comparator)new Comparator(){

            public final int compare(T t, T t2) {
                return ComparisonsKt.compareValues((Comparable)Long.valueOf(((File)t).lastModified()), (Comparable)Long.valueOf(((File)t2).lastModified()));
            }
        });
    }

    private final Uri collectionFor(String string) {
        if (StringsKt.startsWith$default((String)string, (String)"video/", (boolean)false, (int)2, null)) {
            string = MediaStore.Video.Media.EXTERNAL_CONTENT_URI;
            Intrinsics.checkNotNullExpressionValue((Object)string, (String)"EXTERNAL_CONTENT_URI");
        } else if (StringsKt.startsWith$default((String)string, (String)"audio/", (boolean)false, (int)2, null)) {
            string = MediaStore.Audio.Media.EXTERNAL_CONTENT_URI;
            Intrinsics.checkNotNullExpressionValue((Object)string, (String)"EXTERNAL_CONTENT_URI");
        } else {
            string = MediaStore.Downloads.EXTERNAL_CONTENT_URI;
            Intrinsics.checkNotNullExpressionValue((Object)string, (String)"EXTERNAL_CONTENT_URI");
        }
        return string;
    }

    public static /* synthetic */ String download$default(Engine engine, Context context, String string, String string2, String string3, String string4, String string5, boolean bl, String string6, boolean bl2, Function1 function1, int n, Object object) {
        block4: {
            if ((n & 0x10) != 0) {
                string4 = "mp3";
            }
            if ((n & 0x20) != 0) {
                string5 = "192";
            }
            if ((n & 0x40) != 0) {
                bl = false;
            }
            if ((n & 0x80) != 0) {
                string6 = null;
            }
            if ((n & 0x100) == 0) break block4;
            bl2 = false;
        }
        return engine.download(context, string, string2, string3, string4, string5, bl, string6, bl2, (Function1<? super JSONObject, Unit>)function1);
    }

    /*
     * WARNING - Removed back jump from a try to a catch block - possible behaviour change.
     * Loose catch block
     * Enabled aggressive block sorting
     * Enabled unnecessary exception pruning
     * Enabled aggressive exception aggregation
     */
    private static final void download$lambda$17(String object, Context context, String function1, String function12, String object2, String string, String string2, boolean bl, String string3, boolean bl2, Function1 function13) {
        Object var13_20;
        Object var12_18;
        Engine engine;
        Semaphore semaphore;
        Intrinsics.checkNotNullParameter((Object)object, (String)"$id");
        Intrinsics.checkNotNullParameter((Object)context, (String)"$ctx");
        Intrinsics.checkNotNullParameter((Object)function1, (String)"$rawUrl");
        Intrinsics.checkNotNullParameter((Object)function12, (String)"$mode");
        Intrinsics.checkNotNullParameter((Object)object2, (String)"$quality");
        Intrinsics.checkNotNullParameter((Object)string, (String)"$audioFormat");
        Intrinsics.checkNotNullParameter((Object)string2, (String)"$bitrate");
        Intrinsics.checkNotNullParameter((Object)function13, (String)"$emit");
        try {
            semaphore = slots;
            semaphore.acquire();
            engine = INSTANCE;
            canceled = false;
            stopped.clear();
            var12_18 = null;
            Object var11_19 = null;
            var13_20 = null;
        }
        catch (InterruptedException interruptedException) {
            jobs.remove(object);
            return;
        }
        engine.downloadNow(context, (String)object, (String)function1, (String)function12, (String)object2, string, string2, bl, string3, bl2, (Function1<? super JSONObject, Unit>)function13);
        jobs.remove(object);
        {
            catch (Throwable throwable) {}
            {
                object2 = INSTANCE;
                function1 = function12 = throwable.getMessage();
                if (function12 == null) {
                    function1 = throwable.toString();
                }
                function1 = Engine.ev$default((Engine)object2, "error", super.friendly((String)function1), 0.0, 0L, null, 28, null).put("jobId", object);
                Intrinsics.checkNotNullExpressionValue((Object)function1, (String)"put(...)");
                function13.invoke((Object)function1);
                jobs.remove(object);
            }
            procs.remove(object);
            JobStore.INSTANCE.remove(context, (String)object);
            slots.release();
            context = ((Engine)object2).summary();
            function13.invoke((Object)Engine.ev$default((Engine)object2, "jobs", null, 0.0, 0L, (JSONObject)context, 14, null));
            {
                object = Result.Companion;
                function1 = notify;
                object = var12_18;
                if (function1 != null) {
                    function1.invoke((Object)context);
                    object = Unit.INSTANCE;
                }
                Result.constructor-impl((Object)object);
                return;
            }
        }
        procs.remove(object);
        JobStore.INSTANCE.remove(context, (String)object);
        semaphore.release();
        context = engine.summary();
        function13.invoke((Object)Engine.ev$default(engine, "jobs", null, 0.0, 0L, (JSONObject)context, 14, null));
        object = Result.Companion;
        function1 = notify;
        object = var13_20;
        if (function1 != null) {
            function1.invoke((Object)context);
            object = Unit.INSTANCE;
        }
        Result.constructor-impl((Object)object);
        return;
        {
            catch (Throwable throwable) {
                object = Result.Companion;
                Result.constructor-impl((Object)ResultKt.createFailure((Throwable)throwable));
                return;
            }
        }
    }

    /*
     * Loose catch block
     * Enabled aggressive block sorting
     * Enabled unnecessary exception pruning
     * Enabled aggressive exception aggregation
     */
    private final void downloadNow(Context object, String object2, String object3, String object4, String object5, String object6, String string, boolean bl, String string2, boolean bl2, Function1<? super JSONObject, Unit> function1) {
        Object object7;
        block158: {
            Object object8;
            Object object9;
            block163: {
                Object object10;
                Object object11;
                Object object12;
                block157: {
                    block156: {
                        block162: {
                            block155: {
                                block161: {
                                    Ref.ObjectRef objectRef;
                                    ConcurrentHashMap<String, Job> concurrentHashMap;
                                    block160: {
                                        block159: {
                                            object7 = this;
                                            object9 = object2;
                                            concurrentHashMap = jobs;
                                            object12 = concurrentHashMap.get(object9);
                                            objectRef = new Ref.ObjectRef();
                                            if (object12 == null) break block159;
                                            object8 = object11 = object12.getTitle();
                                            if (object11 != null) break block160;
                                        }
                                        object8 = ((Engine)object7).titleOf((String)object3);
                                    }
                                    objectRef.element = object8;
                                    object8 = (Function1)new Function1<JSONObject, Unit>((Ref.ObjectRef<String>)objectRef, (String)object9, (Job)object12, function1){
                                        final Function1<JSONObject, Unit> $emit;
                                        final Job $job;
                                        final String $jobId;
                                        final Ref.ObjectRef<String> $title;
                                        {
                                            this.$title = objectRef;
                                            this.$jobId = string;
                                            this.$job = job;
                                            this.$emit = function1;
                                            super(1);
                                        }

                                        /*
                                         * Enabled aggressive block sorting
                                         * Enabled unnecessary exception pruning
                                         * Enabled aggressive exception aggregation
                                         */
                                        public final void invoke(JSONObject object) {
                                            Function2<String, String, Unit> function2;
                                            Object object2;
                                            Object object3;
                                            Intrinsics.checkNotNullParameter((Object)object, (String)"o");
                                            String string = object.optString("kind");
                                            if (((CharSequence)this.$title.element).length() > 0) {
                                                object.put("jobId", (Object)this.$jobId);
                                                object.put("title", this.$title.element);
                                            }
                                            if ((object3 = this.$job) != null) {
                                                object3.setTitle((String)this.$title.element);
                                                if (string != null) {
                                                    int n = -1;
                                                    switch (string.hashCode()) {
                                                        case 96784904: {
                                                            if (!string.equals("error")) break;
                                                            n = 1;
                                                            break;
                                                        }
                                                        case 3089282: {
                                                            if (!string.equals("done")) break;
                                                            n = 2;
                                                            break;
                                                        }
                                                        case 107332: {
                                                            if (!string.equals("log")) break;
                                                            n = 3;
                                                            break;
                                                        }
                                                        case -123173735: {
                                                            if (!string.equals("canceled")) break;
                                                            n = 4;
                                                            break;
                                                        }
                                                        case -1001078227: {
                                                            if (!string.equals("progress")) break;
                                                            n = 5;
                                                            break;
                                                        }
                                                    }
                                                    switch (n) {
                                                        default: {
                                                            break;
                                                        }
                                                        case 1: {
                                                            this.$job.setState("failed");
                                                            break;
                                                        }
                                                        case 2: {
                                                            this.$job.setState("done");
                                                            this.$job.setPct(100);
                                                            break;
                                                        }
                                                        case 3: {
                                                            object3 = this.$job;
                                                            object2 = object.optString("msg");
                                                            Intrinsics.checkNotNullExpressionValue((Object)object2, (String)"optString(...)");
                                                            object3.setMsg(StringsKt.take((String)object2, (int)80));
                                                            break;
                                                        }
                                                        case 4: {
                                                            this.$job.setState("stopped");
                                                            break;
                                                        }
                                                        case 5: {
                                                            this.$job.setPct((int)object.optDouble("progress", 0.0));
                                                        }
                                                    }
                                                }
                                            }
                                            this.$emit.invoke(object);
                                            object3 = Engine.INSTANCE.getSink();
                                            if (object3 != null && object3 != this.$emit) {
                                                object2 = Engine.INSTANCE;
                                                try {
                                                    object2 = Result.Companion;
                                                    object3.invoke(object);
                                                    Result.constructor-impl((Object)Unit.INSTANCE);
                                                }
                                                catch (Throwable throwable) {
                                                    object2 = Result.Companion;
                                                    Result.constructor-impl((Object)ResultKt.createFailure((Throwable)throwable));
                                                }
                                            }
                                            if ((object3 = Engine.INSTANCE.getNotify()) != null) {
                                                object2 = Engine.INSTANCE;
                                                try {
                                                    function2 = Result.Companion;
                                                    object3.invoke((Object)((Engine)object2).summary());
                                                    Result.constructor-impl((Object)Unit.INSTANCE);
                                                }
                                                catch (Throwable throwable) {
                                                    object2 = Result.Companion;
                                                    Result.constructor-impl((Object)ResultKt.createFailure((Throwable)throwable));
                                                }
                                            }
                                            if (Intrinsics.areEqual((Object)string, (Object)"done") && (function2 = Engine.INSTANCE.getOnSaved()) != null) {
                                                object3 = Engine.INSTANCE;
                                                try {
                                                    object3 = Result.Companion;
                                                    String string2 = object.optString("msg");
                                                    Intrinsics.checkNotNullExpressionValue((Object)string2, (String)"optString(...)");
                                                    object3 = object.optJSONObject("data");
                                                    object3 = object3 != null ? object3.optString("folder") : null;
                                                    object2 = object3;
                                                    if (object3 == null) {
                                                        object2 = "";
                                                    }
                                                    function2.invoke((Object)string2, object2);
                                                    Result.constructor-impl((Object)Unit.INSTANCE);
                                                }
                                                catch (Throwable throwable) {
                                                    object2 = Result.Companion;
                                                    Result.constructor-impl((Object)ResultKt.createFailure((Throwable)throwable));
                                                }
                                            }
                                            if (!Intrinsics.areEqual((Object)string, (Object)"error")) return;
                                            object3 = Engine.INSTANCE.getOnFailed();
                                            if (object3 == null) return;
                                            object2 = Engine.INSTANCE;
                                            try {
                                                object2 = Result.Companion;
                                                object = object.optString("msg");
                                                Intrinsics.checkNotNullExpressionValue((Object)object, (String)"optString(...)");
                                                object3.invoke(object);
                                                Result.constructor-impl((Object)Unit.INSTANCE);
                                                return;
                                            }
                                            catch (Throwable throwable) {
                                                object = Result.Companion;
                                                Result.constructor-impl((Object)ResultKt.createFailure((Throwable)throwable));
                                            }
                                        }
                                    };
                                    boolean bl3 = this.init((Context)object);
                                    object11 = "";
                                    if (bl3) break block155;
                                    object2 = ErrorText.INSTANCE;
                                    object = error;
                                    if (object == null) {
                                        object = object11;
                                    }
                                    object = object2.engineStart((String)object);
                                    try {
                                        object8.invoke((Object)Engine.ev$default(this, "error", (String)object, 0.0, 0L, null, 28, null));
                                        procs.remove(object9);
                                    }
                                    catch (Throwable throwable) {}
                                    if (concurrentHashMap.size() > 1) return;
                                    object8.invoke((Object)Engine.ev$default(this, "idle", null, 0.0, 0L, null, 30, null));
                                    return;
                                    break block161;
                                    catch (Throwable throwable) {
                                        // empty catch block
                                    }
                                }
                                object2 = object8;
                                break block162;
                            }
                            object11 = object.getApplicationContext();
                            object = object12 = object11.getExternalFilesDir(null);
                            if (object12 != null) break block156;
                            try {
                                object = object11.getFilesDir();
                                break block156;
                            }
                            catch (Throwable throwable) {
                                object2 = object8;
                            }
                        }
                        object2 = object9;
                        object3 = object7;
                        object7 = object8;
                        break block158;
                    }
                    File file = new File((File)object, "dl");
                    file.mkdirs();
                    object12 = JobStore.INSTANCE;
                    Intrinsics.checkNotNull((Object)object11);
                    object = new JSONObject();
                    object.put("jobId", object9);
                    object.put("url", object3);
                    object.put("mode", object4);
                    try {
                        object.put("quality", object5);
                        object.put("audioFormat", object6);
                        object.put("bitrate", (Object)string);
                        object.put("playlist", bl);
                        object10 = string2;
                        if (object10 == null) break block157;
                    }
                    catch (Throwable throwable) {}
                    try {
                        if (StringsKt.isBlank((CharSequence)object10)) break block157;
                        object.put("formatId", (Object)string2);
                    }
                    catch (Throwable throwable) {
                        object2 = object9;
                        object3 = object7;
                        object7 = object8;
                        break block158;
                    }
                }
                object10 = Unit.INSTANCE;
                object12.save((Context)object11, (JSONObject)object);
                object12 = StringsKt.take((String)object3, (int)120);
                object = new StringBuilder("stage: resolve link ");
                object12 = ((StringBuilder)object).append((String)object12).toString();
                object = "";
                object12 = Engine.ev$default(this, "log", (String)object12, 0.0, 0L, null, 28, null);
                try {
                    object8.invoke(object12);
                    object3 = super.resolveLink((String)object3);
                    String string3 = (String)object3.component1();
                    String string4 = (String)object3.component2();
                    object12 = StringsKt.take((String)string3, (int)160);
                    object3 = new StringBuilder("stage: resolved to ");
                    String string5 = ((StringBuilder)object3).append((String)object12).toString();
                }
                finally {
                    object3 = object8;
                }
                catch (Throwable throwable) {
                    object2 = object9;
                    object3 = object7;
                    object7 = object8;
                }
                object4 = "jobId";
                break block158;
                break block163;
                catch (Throwable throwable) {
                    object2 = "jobId";
                    object2 = object9;
                    object3 = object7;
                    object7 = object8;
                }
                break block158;
                catch (Throwable throwable) {
                    object2 = "jobId";
                    object2 = object9;
                    object3 = object7;
                    object7 = object8;
                }
                break block158;
                catch (Throwable throwable) {
                    // empty catch block
                }
            }
            object3 = this;
            object7 = object8;
            break block158;
            catch (Throwable throwable) {
                object2 = object9;
                object3 = object7;
                object4 = "jobId";
                object7 = object8;
            }
            break block158;
            catch (Throwable throwable) {
                object2 = object9;
                object3 = object7;
                object7 = object8;
            }
        }
        try {
            object5 = super.trace((Throwable)object);
            object4 = new StringBuilder();
            object7.invoke((Object)Engine.ev$default(this, "log", ((StringBuilder)object4).append("stage: download failed: ").append((String)object5).toString(), 0.0, 0L, null, 28, null));
            if (super.isStopped((String)object2)) {
                object = Engine.ev$default(this, "canceled", "Stopped", 0.0, 0L, null, 28, null).put("jobId", object2);
                Intrinsics.checkNotNullExpressionValue((Object)object, (String)"put(...)");
                object7.invoke(object);
            } else {
                object4 = object5 = ((Throwable)object).getMessage();
                if (object5 == null) {
                    object4 = ((Throwable)object).toString();
                }
                object7.invoke((Object)Engine.ev$default(this, "error", super.friendly((String)object4), 0.0, 0L, null, 28, null));
            }
            procs.remove(object2);
        }
        catch (Throwable throwable) {
            procs.remove(object2);
            if (jobs.size() > 1) throw throwable;
            object7.invoke((Object)Engine.ev$default(this, "idle", null, 0.0, 0L, null, 30, null));
            throw throwable;
        }
        if (jobs.size() > 1) return;
        object7.invoke((Object)Engine.ev$default(this, "idle", null, 0.0, 0L, null, 30, null));
    }

    /*
     * WARNING - void declaration
     * Enabled aggressive block sorting
     * Enabled unnecessary exception pruning
     * Enabled aggressive exception aggregation
     */
    private static final void downloadNow$lambda$20(Function1 function1, Context object, String object2, Ref.ObjectRef object3, Ref.ObjectRef objectRef, Ref.ObjectRef objectRef2, CountDownLatch countDownLatch) {
        Object object4;
        void var6_18;
        void var5_17;
        void var4_15;
        Object object5;
        Intrinsics.checkNotNullParameter((Object)function1, (String)"$out");
        Intrinsics.checkNotNullParameter((Object)object5, (String)"$visitor");
        Intrinsics.checkNotNullParameter((Object)var4_15, (String)"$gvsPot");
        Intrinsics.checkNotNullParameter((Object)var5_17, (String)"$playerPot");
        Intrinsics.checkNotNullParameter((Object)var6_18, (String)"$potReady");
        try {
            void var1_8;
            Engine engine;
            block15: {
                block14: {
                    void var7_23;
                    void var1_5;
                    engine = INSTANCE;
                    function1.invoke((Object)Engine.ev$default(engine, "log", "Preparing YouTube PO token in the background\u2026", 0.0, 0L, null, 28, null));
                    PoTokenMinter.Companion companion = PoTokenMinter.Companion;
                    Intrinsics.checkNotNull((Object)object);
                    PoTokenMinter poTokenMinter = companion.get(object);
                    String string = poTokenMinter.visitor();
                    Object var7_21 = null;
                    if (string != null) {
                        String string2 = poTokenMinter.mint(string);
                    } else {
                        Object var1_4 = null;
                    }
                    if (object4 != null) {
                        String string3 = poTokenMinter.mint((String)object4);
                    }
                    ((Ref.ObjectRef)object5).element = string;
                    var4_15.element = var1_5;
                    var5_17.element = var7_23;
                    if (var1_5 != null) {
                        String string4 = "ready";
                    } else {
                        String string5 = "unavailable";
                    }
                    object4 = poTokenMinter.getLastError();
                    if (object4 == null) break block14;
                    object4 = StringsKt.take((String)object4, (int)140);
                    object5 = new StringBuilder(" (");
                    object4 = object5 = ((StringBuilder)object5).append((String)object4).append(")").toString();
                    if (object5 != null) break block15;
                }
                object4 = "";
            }
            object5 = new StringBuilder("PO token: ");
            function1.invoke((Object)Engine.ev$default(engine, "log", ((StringBuilder)object5).append((String)var1_8).append((String)object4).toString(), 0.0, 0L, null, 28, null));
            return;
        }
        catch (Throwable throwable) {
            try {
                void var1_11;
                object5 = INSTANCE;
                object4 = throwable.getMessage();
                String string = object4;
                if (object4 == null) {
                    String string6 = throwable.toString();
                }
                String string7 = StringsKt.take((String)var1_11, (int)200);
                object4 = new StringBuilder("PO token failed: ");
                function1.invoke((Object)Engine.ev$default((Engine)object5, "log", ((StringBuilder)object4).append(string7).toString(), 0.0, 0L, null, 28, null));
                return;
            }
            finally {
                var6_18.countDown();
            }
        }
    }

    public static /* synthetic */ void downloadQueue$default(Engine engine, Context context, List list, String string, String string2, String string3, String string4, boolean bl, boolean bl2, Function1 function1, Map map, int n, Object object) {
        if ((n & 0x200) != 0) {
            map = MapsKt.emptyMap();
        }
        engine.downloadQueue(context, list, string, string2, string3, string4, bl, bl2, (Function1<? super JSONObject, Unit>)function1, map);
    }

    /*
     * Enabled aggressive block sorting
     * Enabled unnecessary exception pruning
     * Enabled aggressive exception aggregation
     */
    private static final void downloadQueue$lambda$34(String string, List object, Context function1, Function1 object2, Map map, String string2, String string3, String string4, String string5, boolean bl, boolean bl2) {
        Object var19_19;
        block38: {
            block36: {
                boolean bl3;
                int n;
                int n2;
                int n3;
                Iterator iterator;
                Object var20_20;
                Object object3 = object2;
                Intrinsics.checkNotNullParameter((Object)string, (String)"$id");
                Intrinsics.checkNotNullParameter((Object)object, (String)"$urls");
                Intrinsics.checkNotNullParameter((Object)function1, (String)"$ctx");
                Intrinsics.checkNotNullParameter((Object)object3, (String)"$emit");
                Intrinsics.checkNotNullParameter((Object)map, (String)"$picks");
                Intrinsics.checkNotNullParameter((Object)string2, (String)"$mode");
                Intrinsics.checkNotNullParameter((Object)string3, (String)"$quality");
                Intrinsics.checkNotNullParameter((Object)string4, (String)"$audioFormat");
                Intrinsics.checkNotNullParameter((Object)string5, (String)"$bitrate");
                try {
                    slots.acquire();
                    inQueue = true;
                    queueCanceled = false;
                    canceled = false;
                    stopped.clear();
                    var19_19 = null;
                    var20_20 = null;
                }
                catch (InterruptedException interruptedException) {
                    jobs.remove(string);
                    return;
                }
                try {
                    iterator = ((Iterable)object).iterator();
                    n3 = 0;
                    n = n2 = 0;
                }
                catch (Throwable throwable) {
                    object2 = string;
                    object2 = function1;
                    break block36;
                }
                while (bl3 = iterator.hasNext()) {
                    block40: {
                        Ref.ObjectRef objectRef;
                        Engine engine;
                        Object object4;
                        Object object5;
                        block44: {
                            Ref.BooleanRef booleanRef;
                            block43: {
                                Object object6;
                                Object object7;
                                String string6;
                                block48: {
                                    block47: {
                                        block46: {
                                            block45: {
                                                block42: {
                                                    block41: {
                                                        block39: {
                                                            block37: {
                                                                try {
                                                                    object5 = iterator.next();
                                                                    if (n >= 0) break block37;
                                                                }
                                                                catch (Throwable throwable) {
                                                                    object2 = string;
                                                                    object2 = function1;
                                                                    break block36;
                                                                }
                                                                try {
                                                                    CollectionsKt.throwIndexOverflow();
                                                                }
                                                                catch (Throwable throwable) {
                                                                    object2 = string;
                                                                    object2 = function1;
                                                                    break block38;
                                                                }
                                                            }
                                                            string6 = (String)object5;
                                                            bl3 = queueCanceled;
                                                            if (!bl3) break block39;
                                                            object5 = INSTANCE;
                                                            object4 = new JSONObject();
                                                            object3.invoke((Object)Engine.ev$default(object5, "queue", "Stopped", 0.0, 0L, object4.put("index", n).put("state", (Object)"canceled").put("total", object.size()), 12, null));
                                                            break block40;
                                                        }
                                                        object5 = jobs.get(string);
                                                        if (object5 == null) break block41;
                                                        object5.setPct(n * 100 / object.size());
                                                        object5.setTitle(INSTANCE.titleOf(string6));
                                                    }
                                                    engine = INSTANCE;
                                                    object5 = new JSONObject();
                                                    object3.invoke((Object)Engine.ev$default(engine, "queue", string6, 0.0, 0L, object5.put("index", n).put("state", (Object)"running").put("total", object.size()), 12, null));
                                                    booleanRef = new Ref.BooleanRef();
                                                    objectRef = new Ref.ObjectRef();
                                                    objectRef.element = "";
                                                    object7 = object5 = livePicks.get(string6);
                                                    if (object5 != null) break block42;
                                                    try {
                                                        object7 = (QueuePick)map.get(string6);
                                                    }
                                                    catch (Throwable throwable) {
                                                        object = function1;
                                                        object = throwable;
                                                        object2 = string;
                                                        break block38;
                                                    }
                                                }
                                                if (object7 == null) break block45;
                                                object4 = ((QueuePick)object7).getMode();
                                                object5 = object4;
                                                if (object4 != null) break block46;
                                            }
                                            object5 = string2;
                                        }
                                        if (object7 == null) break block47;
                                        object6 = ((QueuePick)object7).getQuality();
                                        object4 = object6;
                                        if (object6 != null) break block48;
                                    }
                                    object4 = string3;
                                }
                                object7 = object7 != null ? ((QueuePick)object7).getFormatId() : null;
                                object6 = new Function1<JSONObject, Unit>(booleanRef, (Ref.ObjectRef<String>)objectRef, (Function1<? super JSONObject, Unit>)object3){
                                    final Function1<JSONObject, Unit> $emit;
                                    final Ref.ObjectRef<String> $msg;
                                    final Ref.BooleanRef $ok;
                                    {
                                        this.$ok = booleanRef;
                                        this.$msg = objectRef;
                                        this.$emit = function1;
                                        super(1);
                                    }

                                    public final void invoke(JSONObject object) {
                                        Intrinsics.checkNotNullParameter((Object)object, (String)"o");
                                        Ref.ObjectRef<String> objectRef = object.optString("kind");
                                        if (Intrinsics.areEqual((Object)objectRef, (Object)"done")) {
                                            this.$ok.element = true;
                                            objectRef = this.$msg;
                                            object = object.optString("msg");
                                            Intrinsics.checkNotNullExpressionValue((Object)object, (String)"optString(...)");
                                            objectRef.element = object;
                                        } else if (Intrinsics.areEqual((Object)objectRef, (Object)"error")) {
                                            objectRef = this.$msg;
                                            object = object.optString("msg");
                                            Intrinsics.checkNotNullExpressionValue((Object)object, (String)"optString(...)");
                                            objectRef.element = object;
                                        } else {
                                            this.$emit.invoke(object);
                                        }
                                    }
                                };
                                engine.downloadNow((Context)function1, string, string6, (String)object5, (String)object4, string4, string5, bl, (String)object7, bl2, (Function1<? super JSONObject, Unit>)((Function1)object6));
                                if (booleanRef.element) {
                                    object3 = "done";
                                    break block43;
                                }
                                if (!queueCanceled && !canceled) {
                                    ++n3;
                                    object3 = "failed";
                                    break block43;
                                }
                                object3 = "canceled";
                            }
                            if (!booleanRef.element) break block44;
                            ++n2;
                        }
                        object5 = (String)objectRef.element;
                        object4 = new JSONObject();
                        object5 = Engine.ev$default(engine, "queue", (String)object5, 0.0, 0L, object4.put("index", n).put("state", object3).put("total", object.size()).put("done", n2).put("failed", n3), 12, null);
                        object3 = object2;
                        object3.invoke(object5);
                    }
                    ++n;
                }
                object = INSTANCE;
                inQueue = false;
                jobs.remove(string);
                JobStore.INSTANCE.remove((Context)function1, string);
                slots.release();
                try {
                    string = Result.Companion;
                    function1 = notify;
                    string = var20_20;
                    if (function1 != null) {
                        function1.invoke((Object)((Engine)object).summary());
                        string = Unit.INSTANCE;
                    }
                    Result.constructor-impl((Object)string);
                }
                catch (Throwable throwable) {
                    object = Result.Companion;
                    Result.constructor-impl((Object)ResultKt.createFailure((Throwable)throwable));
                }
                object3.invoke((Object)Engine.ev$default(INSTANCE, "queue_done", QueueText.INSTANCE.summary(n2, n3, queueCanceled), 0.0, 0L, new JSONObject().put("done", n2).put("failed", n3).put("canceled", queueCanceled), 12, null));
                return;
            }
            object2 = function1;
            object2 = string;
        }
        object2 = INSTANCE;
        inQueue = false;
        jobs.remove(string);
        JobStore.INSTANCE.remove((Context)function1, string);
        slots.release();
        try {
            string = Result.Companion;
            function1 = notify;
            string = var19_19;
            if (function1 != null) {
                function1.invoke((Object)((Engine)object2).summary());
                string = Unit.INSTANCE;
            }
            Result.constructor-impl((Object)string);
            throw object;
        }
        catch (Throwable throwable) {
            string = Result.Companion;
            Result.constructor-impl((Object)ResultKt.createFailure((Throwable)throwable));
        }
        throw object;
    }

    /*
     * Exception decompiling
     */
    private final File downloadTo(File var1_1, String var2_3, Function1<? super JSONObject, Unit> var3_7) {
        /*
         * This method has failed to decompile.  When submitting a bug report, please provide this stack trace, and (if you hold appropriate legal rights) the relevant class file.
         * 
         * org.benf.cfr.reader.util.ConfusedCFRException: Tried to end blocks [19[CATCHBLOCK], 21[CATCHBLOCK], 18[CATCHBLOCK], 20[CATCHBLOCK]], but top level block is 13[TRYBLOCK]
         *     at org.benf.cfr.reader.bytecode.analysis.opgraph.Op04StructuredStatement.processEndingBlocks(Op04StructuredStatement.java:435)
         *     at org.benf.cfr.reader.bytecode.analysis.opgraph.Op04StructuredStatement.buildNestedBlocks(Op04StructuredStatement.java:484)
         *     at org.benf.cfr.reader.bytecode.analysis.opgraph.Op03SimpleStatement.createInitialStructuredBlock(Op03SimpleStatement.java:736)
         *     at org.benf.cfr.reader.bytecode.CodeAnalyser.getAnalysisInner(CodeAnalyser.java:850)
         *     at org.benf.cfr.reader.bytecode.CodeAnalyser.getAnalysisOrWrapFail(CodeAnalyser.java:278)
         *     at org.benf.cfr.reader.bytecode.CodeAnalyser.getAnalysis(CodeAnalyser.java:201)
         *     at org.benf.cfr.reader.entities.attributes.AttributeCode.analyse(AttributeCode.java:94)
         *     at org.benf.cfr.reader.entities.Method.analyse(Method.java:531)
         *     at org.benf.cfr.reader.entities.ClassFile.analyseMid(ClassFile.java:1055)
         *     at org.benf.cfr.reader.entities.ClassFile.analyseTop(ClassFile.java:942)
         *     at org.benf.cfr.reader.Driver.doClass(Driver.java:84)
         *     at org.benf.cfr.reader.CfrDriverImpl.analyse(CfrDriverImpl.java:78)
         *     at org.benf.cfr.reader.Main.main(Main.java:54)
         */
        throw new IllegalStateException("Decompilation failed");
    }

    /*
     * Unable to fully structure code
     * Enabled aggressive block sorting
     * Enabled unnecessary exception pruning
     * Enabled aggressive exception aggregation
     */
    private final Cut enforceCut(Context var1_1, File var2_18, int var3_19, int var4_20, Function1<? super JSONObject, Unit> var5_21) {
        block55: {
            block58: {
                block50: {
                    block54: {
                        block59: {
                            block51: {
                                block53: {
                                    block49: {
                                        block48: {
                                            block57: {
                                                block56: {
                                                    if (var3_19 <= 0 && var4_20 <= 0) {
                                                        return new Cut(var2_18, false);
                                                    }
                                                    if (var2_18.exists() == false) return new Cut(var2_18, false);
                                                    if (var2_18.length() == 0L) {
                                                        return new Cut(var2_18, false);
                                                    }
                                                    var18_22 = this.ffmpeg(var1_1 /* !! */ );
                                                    if (var18_22 == null) {
                                                        var1_1 /* !! */  = this;
                                                        var5_21 /* !! */ .invoke((Object)Engine.ev$default(this, "log", "cut: the converter did not start, keeping the full file", 0.0, 0L, null, 28, null));
                                                        return new Cut(var2_18, false);
                                                    }
                                                    var8_23 = var4_20 > var3_19 ? (double)(var4_20 - var3_19) : 0.0;
                                                    var6_24 = this.mediaSeconds((Ffmpeg)var18_22, var2_18);
                                                    cfr_temp_0 = var8_23 - 0.0;
                                                    var4_20 = cfr_temp_0 == 0.0 ? 0 : (cfr_temp_0 > 0.0 ? 1 : -1);
                                                    if (var4_20 > 0 && var6_24 > 0.0 && var6_24 <= var8_23 + 2.0) {
                                                        var3_19 = (int)var6_24;
                                                        var5_21 /* !! */ .invoke((Object)Engine.ev$default(this, "log", "cut: file is already " + var3_19 + "s, nothing to trim", 0.0, 0L, null, 28, null));
                                                        return new Cut(var2_18, false);
                                                    }
                                                    var16_25 = FilesKt.getExtension((File)var2_18);
                                                    if (((CharSequence)var16_25).length() <= 0) {
                                                        var16_25 = null;
                                                    }
                                                    if (var16_25 == null) break block56;
                                                    var17_26 = var16_25 = "." + (String)var16_25;
                                                    if (var16_25 != null) break block57;
                                                }
                                                var17_26 = "";
                                            }
                                            var16_25 = var2_18.getParentFile();
                                            var19_27 = FilesKt.getNameWithoutExtension((File)var2_18);
                                            var16_25 = new File((File)var16_25, (String)var19_27 + ".cut" + (String)var17_26);
                                            var10_28 = (int)var6_24;
                                            var11_29 = (int)var8_23;
                                            var19_27 = new StringBuilder("cut: trimming ");
                                            var19_27 = var19_27.append(var10_28).append("s to ").append(var11_29).append("s with ffmpeg").toString();
                                            var5_21 /* !! */ .invoke((Object)Engine.ev$default(this, "log", (String)var19_27, 0.0, 0L, null, 28, null));
                                            var12_30 = Engine.enforceCut$run((Ffmpeg)var18_22, var3_19, var2_18, var8_23, (File)var16_25, var1_1 /* !! */ , true);
                                            if (!var12_30) break block48;
                                            try {
                                                var6_24 = this.mediaSeconds((Ffmpeg)var18_22, (File)var16_25);
                                                break block49;
                                            }
                                            catch (Throwable var1_2) {
                                                var5_21 /* !! */  = var16_25;
                                                break block50;
                                            }
                                        }
                                        var6_24 = 0.0;
                                    }
                                    if (!var12_30 || var4_20 <= 0 || !(var6_24 > 0.0)) break block51;
                                    if (!(Math.abs(var6_24 - var8_23) > 0.75)) break block51;
                                    var4_20 = (int)var6_24;
                                    var19_27 = new StringBuilder("cut: copy gave ");
                                    var19_27 = var19_27.append(var4_20).append("s, re-cutting exactly").toString();
                                    var5_21 /* !! */ .invoke((Object)Engine.ev$default(this, "log", (String)var19_27, 0.0, 0L, null, 28, null));
                                    var22_31 = var2_18.getParentFile();
                                    var20_32 = FilesKt.getNameWithoutExtension((File)var2_18);
                                    var21_34 = new StringBuilder();
                                    var19_27 = new File(var22_31, var21_34.append(var20_32).append(".cutkeep").append((String)var17_26).toString());
                                    try {
                                        var17_26 = Result.Companion;
                                        var17_26 = this;
                                        var19_27.delete();
                                        Result.constructor-impl((Object)FilesKt.copyTo$default((File)var16_25, (File)var19_27, (boolean)false, (int)0, (int)6, null));
                                        ** GOTO lbl79
                                    }
                                    catch (Throwable var20_33) {
                                        block52: {
                                            var17_26 = Result.Companion;
                                            Result.constructor-impl((Object)ResultKt.createFailure((Throwable)var20_33));
lbl79:
                                            // 2 sources

                                            var13_35 = Engine.enforceCut$run((Ffmpeg)var18_22, var3_19, var2_18, var8_23, (File)var16_25, var1_1 /* !! */ , false);
                                            if (!var13_35) break block52;
                                            var6_24 = this.mediaSeconds((Ffmpeg)var18_22, (File)var16_25);
                                            {
                                                catch (Throwable var1_4) {
                                                    var5_21 /* !! */  = var16_25;
                                                    break block50;
                                                }
                                            }
                                            try {
                                                var1_1 /* !! */  = Result.Companion;
                                                var1_1 /* !! */  = this;
                                                Result.constructor-impl((Object)var19_27.delete());
                                                break block51;
                                            }
                                            catch (Throwable var1_3) {
                                                var17_26 = Result.Companion;
                                                Result.constructor-impl((Object)ResultKt.createFailure((Throwable)var1_3));
                                                break block51;
                                            }
                                        }
                                        if (!var19_27.exists() || (var14_36 = var19_27.length()) <= 0L) ** GOTO lbl122
                                        {
                                            catch (Throwable var1_7) {
                                                break block53;
                                            }
                                        }
                                        try {
                                            var1_1 /* !! */  = Result.Companion;
                                            var1_1 /* !! */  = this;
                                            var16_25.delete();
                                            Result.constructor-impl((Object)var19_27.renameTo((File)var16_25));
                                            ** GOTO lbl116
                                        }
                                        catch (Throwable var1_5) {
                                            var17_26 = Result.Companion;
                                            Result.constructor-impl((Object)ResultKt.createFailure((Throwable)var1_5));
lbl116:
                                            // 2 sources

                                            try {
                                                var5_21 /* !! */ .invoke((Object)Engine.ev$default(this, "log", "cut: exact re-cut failed, keeping the copy result", 0.0, 0L, null, 28, null));
                                                break block51;
                                            }
                                            catch (Throwable var1_6) {
                                                break block53;
                                            }
lbl122:
                                            // 1 sources

                                            var12_30 = false;
                                            break block51;
                                        }
                                        catch (Throwable var1_8) {}
                                    }
                                    break block53;
                                    catch (Throwable var1_9) {
                                        // empty catch block
                                    }
                                }
                                var5_21 /* !! */  = var16_25;
                                break block58;
                            }
                            if (!var12_30) break block59;
                            var1_1 /* !! */  = StringCompanionObject.INSTANCE;
                            var1_1 /* !! */  = String.format("%.1f", Arrays.copyOf(new Object[]{var6_24}, 1));
                            Intrinsics.checkNotNullExpressionValue((Object)var1_1 /* !! */ , (String)"format(...)");
                            var17_26 = StringCompanionObject.INSTANCE;
                            var18_22 = String.format("%.1f", Arrays.copyOf(new Object[]{var8_23}, 1));
                            Intrinsics.checkNotNullExpressionValue((Object)var18_22, (String)"format(...)");
                            var17_26 = new StringBuilder("cut: result is ");
                            var1_1 /* !! */  = var17_26.append((String)var1_1 /* !! */ ).append("s of ").append((String)var18_22).append("s").toString();
                            var5_21 /* !! */ .invoke((Object)Engine.ev$default(this, "log", (String)var1_1 /* !! */ , 0.0, 0L, null, 28, null));
                            var2_18.delete();
                            return new Cut((File)var16_25, true);
                            {
                                catch (Throwable var1_14) {}
                            }
                            catch (Throwable var1_10) {}
                            break block54;
                            catch (Throwable var1_11) {
                                // empty catch block
                                break block54;
                            }
                        }
                        try {
                            var1_1 /* !! */  = Result.Companion;
                            var1_1 /* !! */  = this;
                            Result.constructor-impl((Object)var16_25.delete());
                            ** GOTO lbl167
                        }
                        catch (Throwable var1_12) {
                            var17_26 = Result.Companion;
                            Result.constructor-impl((Object)ResultKt.createFailure((Throwable)var1_12));
lbl167:
                            // 2 sources

                            var5_21 /* !! */ .invoke((Object)Engine.ev$default(this, "log", "cut: ffmpeg could not trim, keeping the full file", 0.0, 0L, null, 28, null));
                            var1_1 /* !! */  = var16_25;
                            try {
                                return new Cut(var2_18, false);
                            }
                            catch (Throwable var1_13) {
                                break block55;
                            }
                        }
                    }
                    var5_21 /* !! */  = var16_25;
                    break block55;
                    catch (Throwable var1_15) {
                        var5_21 /* !! */  = var16_25;
                    }
                    break block50;
                    catch (Throwable var1_16) {
                        var5_21 /* !! */  = var16_25;
                    }
                }
                var5_21 /* !! */  = var16_25;
            }
            var5_21 /* !! */  = var16_25;
        }
        Log.w((String)"AKEngine", (String)"cut failed", (Throwable)var1_1 /* !! */ );
        try {
            var1_1 /* !! */  = Result.Companion;
            Result.constructor-impl((Object)var16_25.delete());
            return new Cut(var2_18, false);
        }
        catch (Throwable var1_17) {
            var5_21 /* !! */  = Result.Companion;
            Result.constructor-impl((Object)ResultKt.createFailure((Throwable)var1_17));
        }
        return new Cut(var2_18, false);
    }

    private static final boolean enforceCut$run(Ffmpeg object, int n, File object2, double d, File file, Context object3, boolean bl) {
        Object object4;
        try {
            object4 = Result.Companion;
            Result.constructor-impl((Object)file.delete());
        }
        catch (Throwable throwable) {
            Result.Companion companion = Result.Companion;
            Result.constructor-impl((Object)ResultKt.createFailure((Throwable)throwable));
        }
        object4 = new ArrayList();
        ((ArrayList)object4).add(((Ffmpeg)object).getExe().getAbsolutePath());
        ((ArrayList)object4).add("-y");
        if (n > 0) {
            ((ArrayList)object4).add("-ss");
            ((ArrayList)object4).add(String.valueOf(n));
        }
        ((ArrayList)object4).add("-i");
        ((ArrayList)object4).add(((File)object2).getAbsolutePath());
        if (d > 0.0) {
            ((ArrayList)object4).add("-t");
            ((ArrayList)object4).add(String.valueOf((int)d));
        }
        if (bl) {
            ((ArrayList)object4).add("-c");
            ((ArrayList)object4).add("copy");
            ((ArrayList)object4).add("-avoid_negative_ts");
            ((ArrayList)object4).add("make_zero");
        } else {
            ((ArrayList)object4).add("-c:v");
            ((ArrayList)object4).add("libx264");
            ((ArrayList)object4).add("-preset");
            ((ArrayList)object4).add("veryfast");
            ((ArrayList)object4).add("-crf");
            ((ArrayList)object4).add("23");
            ((ArrayList)object4).add("-c:a");
            ((ArrayList)object4).add("aac");
            ((ArrayList)object4).add("-b:a");
            ((ArrayList)object4).add("160k");
        }
        ((ArrayList)object4).add(file.getAbsolutePath());
        object2 = INSTANCE;
        object4 = (Iterable)object4;
        bl = true;
        object4 = CollectionsKt.drop((Iterable)object4, (int)1);
        object3 = object3.getCacheDir();
        Intrinsics.checkNotNullExpressionValue((Object)object3, (String)"getCacheDir(...)");
        object2 = super.ffRun((Ffmpeg)object, (List<String>)object4, (File)object3).start();
        object = ((Process)object2).getInputStream();
        Intrinsics.checkNotNullExpressionValue((Object)object, (String)"getInputStream(...)");
        object = new InputStreamReader((InputStream)object, Charsets.UTF_8);
        object = object instanceof BufferedReader ? (BufferedReader)object : new BufferedReader((Reader)object, 8192);
        object = (Closeable)object;
        try {
            TextStreamsKt.readText((Reader)((BufferedReader)object));
        }
        catch (Throwable throwable) {
            try {
                throw throwable;
            }
            catch (Throwable throwable2) {
                CloseableKt.closeFinally((Closeable)object, (Throwable)throwable);
                throw throwable2;
            }
        }
        CloseableKt.closeFinally((Closeable)object, null);
        if (((Process)object2).waitFor() != 0 || !file.exists() || file.length() <= 0L) {
            bl = false;
        }
        return bl;
    }

    /*
     * Unable to fully structure code
     * Enabled aggressive block sorting
     * Enabled unnecessary exception pruning
     * Enabled aggressive exception aggregation
     */
    private final File ensureFfLibs(Context var1_1) {
        var8_4 = ((Sequence)FilesKt.walkTopDown((File)new File(var1_1.getNoBackupFilesDir(), "youtubedl-android"))).iterator();
        block14: while (true) {
            var4_8 = var8_4.hasNext();
            var6_12 = null;
            if (var4_8) {
                var7_13 /* !! */  = var8_4.next();
                var9_14 = (File)var7_13 /* !! */ ;
                if (!var9_14.isDirectory() || !Intrinsics.areEqual((Object)var9_14.getName(), (Object)"lib")) continue;
                var5_9 /* !! */  = var9_14.getParentFile();
                var5_9 /* !! */  = var5_9 /* !! */  != null ? var5_9 /* !! */ .getName() : null;
                if (!Intrinsics.areEqual((Object)var5_9 /* !! */ , (Object)"usr") || (var5_9 /* !! */  = var9_14.list()) == null) continue;
            } else {
                var5_9 /* !! */  = null;
                break;
            }
            Intrinsics.checkNotNull((Object)var5_9 /* !! */ );
            var3_7 = ((Result.Companion)var5_9 /* !! */ ).length;
            var2_6 = 0;
            while (true) {
                if (var2_6 >= var3_7) ** break;
                var9_14 = var5_9 /* !! */ [var2_6];
                Intrinsics.checkNotNull((Object)var9_14);
                if (StringsKt.startsWith$default((String)var9_14, (String)"libavcodec", (boolean)false, (int)2, null)) {
                    var5_9 /* !! */  = var7_13 /* !! */ ;
                    break block14;
                }
                ++var2_6;
            }
            break;
        }
        var5_9 /* !! */  = (File)var5_9 /* !! */ ;
        if (var5_9 /* !! */  != null) {
            return var5_9 /* !! */ ;
        }
        var7_13 /* !! */  = new File(var1_1.getApplicationInfo().nativeLibraryDir, "libffmpeg.zip.so");
        if (!var7_13 /* !! */ .isFile()) {
            return null;
        }
        var5_9 /* !! */  = new File(var1_1.getFilesDir(), "fflibs");
        var1_1 = Result.Companion;
        var1_1 = this;
        var5_9 /* !! */ .mkdirs();
        var1_1 = new FileInputStream((File)var7_13 /* !! */ );
        var9_14 = new BufferedInputStream((InputStream)var1_1);
        var8_4 = new ZipInputStream((InputStream)var9_14);
        var7_13 /* !! */  = (Closeable)var8_4;
        var8_4 = (ZipInputStream)var7_13 /* !! */ ;
        var1_1 = var8_4.getNextEntry();
        while (var1_1 != null) {
            block25: {
                var9_14 = new File((File)var5_9 /* !! */ , var1_1.getName());
                if (!var1_1.isDirectory()) break block25;
                var9_14.mkdirs();
                ** GOTO lbl66
            }
            var1_1 = var9_14.getParentFile();
            if (var1_1 != null) {
                var1_1.mkdirs();
            }
            var1_1 = new FileOutputStream((File)var9_14);
            var1_1 = (Closeable)var1_1;
        }
        ** GOTO lbl75
        {
            var9_14 = (OutputStream)var1_1;
            ByteStreamsKt.copyTo$default((InputStream)((InputStream)var8_4), (OutputStream)var9_14, (int)0, (int)2, null);
            CloseableKt.closeFinally((Closeable)var1_1, null);
lbl66:
            // 2 sources

            var1_1 = var8_4.getNextEntry();
            continue;
            catch (Throwable var5_10) {
                try {
                    throw var5_10;
                }
                catch (Throwable var8_5) {
                    CloseableKt.closeFinally((Closeable)var1_1, (Throwable)var5_10);
                    throw var8_5;
lbl75:
                    // 1 sources

                    var1_1 = Unit.INSTANCE;
                    CloseableKt.closeFinally((Closeable)var7_13 /* !! */ , null);
                    this.fixSymlinks((File)var5_9 /* !! */ );
                    var1_1 = new File((File)var5_9 /* !! */ , "usr/lib");
                    if (!var1_1.isDirectory()) {
                        var1_1 = null;
                    }
                    var1_1 = Result.constructor-impl((Object)var1_1);
                    break;
                    catch (Throwable var5_11) {
                        try {
                            throw var5_11;
                        }
                        catch (Throwable var1_2) {
                            try {
                                CloseableKt.closeFinally((Closeable)var7_13 /* !! */ , (Throwable)var5_11);
                                throw var1_2;
                            }
                            catch (Throwable var1_3) {
                                var5_9 /* !! */  = Result.Companion;
                                var1_1 = Result.constructor-impl((Object)ResultKt.createFailure((Throwable)var1_3));
                                break;
                            }
                        }
                    }
                }
            }
        }
        var5_9 /* !! */  = Result.exceptionOrNull-impl((Object)var1_1);
        if (var5_9 /* !! */  == null) {
            return (File)var1_1;
        }
        Log.w((String)"AKEngine", (String)"ffmpeg: could not unpack the codec libraries", (Throwable)var5_9 /* !! */ );
        var1_1 = var6_12;
        return (File)var1_1;
    }

    private final JSONObject ev(String string, String string2, double d, long l, JSONObject jSONObject) {
        JSONObject jSONObject2 = new JSONObject();
        jSONObject2.put("kind", (Object)string);
        if (((CharSequence)string2).length() > 0) {
            jSONObject2.put("msg", (Object)string2);
        }
        if (d >= 0.0) {
            jSONObject2.put("progress", d);
        }
        if (l >= 0L) {
            jSONObject2.put("eta", l);
        }
        if (jSONObject != null) {
            jSONObject2.put("data", (Object)jSONObject);
        }
        return jSONObject2;
    }

    static /* synthetic */ JSONObject ev$default(Engine engine, String string, String string2, double d, long l, JSONObject jSONObject, int n, Object object) {
        block3: {
            if ((n & 2) != 0) {
                string2 = "";
            }
            if ((n & 4) != 0) {
                d = -1.0;
            }
            if ((n & 8) != 0) {
                l = -1L;
            }
            if ((n & 0x10) == 0) break block3;
            jSONObject = null;
        }
        return engine.ev(string, string2, d, l, jSONObject);
    }

    /*
     * Exception decompiling
     */
    private static final void extractAudio$lambda$89(Context var0, Function1 var1_2, String var2_3, String var3_5) {
        /*
         * This method has failed to decompile.  When submitting a bug report, please provide this stack trace, and (if you hold appropriate legal rights) the relevant class file.
         * 
         * org.benf.cfr.reader.util.ConfusedCFRException: Tried to end blocks [32[WHILELOOP]], but top level block is 12[TRYBLOCK]
         *     at org.benf.cfr.reader.bytecode.analysis.opgraph.Op04StructuredStatement.processEndingBlocks(Op04StructuredStatement.java:435)
         *     at org.benf.cfr.reader.bytecode.analysis.opgraph.Op04StructuredStatement.buildNestedBlocks(Op04StructuredStatement.java:484)
         *     at org.benf.cfr.reader.bytecode.analysis.opgraph.Op03SimpleStatement.createInitialStructuredBlock(Op03SimpleStatement.java:736)
         *     at org.benf.cfr.reader.bytecode.CodeAnalyser.getAnalysisInner(CodeAnalyser.java:850)
         *     at org.benf.cfr.reader.bytecode.CodeAnalyser.getAnalysisOrWrapFail(CodeAnalyser.java:278)
         *     at org.benf.cfr.reader.bytecode.CodeAnalyser.getAnalysis(CodeAnalyser.java:201)
         *     at org.benf.cfr.reader.entities.attributes.AttributeCode.analyse(AttributeCode.java:94)
         *     at org.benf.cfr.reader.entities.Method.analyse(Method.java:531)
         *     at org.benf.cfr.reader.entities.ClassFile.analyseMid(ClassFile.java:1055)
         *     at org.benf.cfr.reader.entities.ClassFile.analyseTop(ClassFile.java:942)
         *     at org.benf.cfr.reader.Driver.doClass(Driver.java:84)
         *     at org.benf.cfr.reader.CfrDriverImpl.analyse(CfrDriverImpl.java:78)
         *     at org.benf.cfr.reader.Main.main(Main.java:54)
         */
        throw new IllegalStateException("Decompilation failed");
    }

    /*
     * Loose catch block
     * Enabled aggressive exception aggregation
     */
    private final File fetchDirect(Context object, Direct object2) {
        Object object3;
        Object object4 = ".mp4";
        Object var6_7 = null;
        Object object5 = object3 = object.getExternalFilesDir(null);
        if (object3 == null) {
            object5 = object.getFilesDir();
        }
        Object object6 = new File((File)object5, "dl");
        ((File)object6).mkdirs();
        object5 = ((Direct)object2).getTitle();
        object = new Regex("[^A-Za-z0-9 ._-]");
        object = object5 = (CharSequence)((Object)StringsKt.trim((CharSequence)object.replace((CharSequence)object5, "_"))).toString();
        if (StringsKt.isBlank((CharSequence)object5)) {
            object = "pin";
        }
        object5 = StringsKt.take((String)((String)object), (int)60);
        object = StringsKt.contains$default((CharSequence)((Direct)object2).getUrl(), (CharSequence)".mp4", (boolean)false, (int)2, null) ? object4 : ".jpg";
        object4 = new StringBuilder();
        object = ((StringBuilder)object4).append((String)object5).append((String)object).toString();
        object5 = new File((File)object6, (String)object);
        object = new URL(((Direct)object2).getUrl());
        object = ((URL)object).openConnection();
        Intrinsics.checkNotNull((Object)object, (String)"null cannot be cast to non-null type java.net.HttpURLConnection");
        object4 = (HttpURLConnection)object;
        ((HttpURLConnection)object4).setInstanceFollowRedirects(true);
        ((URLConnection)object4).setConnectTimeout(12000);
        ((URLConnection)object4).setReadTimeout(30000);
        ((URLConnection)object4).setRequestProperty("User-Agent", "Mozilla/5.0 (Linux; Android 13)");
        object = ((URLConnection)object4).getInputStream();
        object3 = (InputStream)object;
        object2 = new FileOutputStream((File)object5);
        object2 = (Closeable)object2;
        object6 = (FileOutputStream)object2;
        Intrinsics.checkNotNull((Object)object3);
        ByteStreamsKt.copyTo$default((InputStream)object3, (OutputStream)((OutputStream)object6), (int)0, (int)2, null);
        CloseableKt.closeFinally((Closeable)object2, null);
        CloseableKt.closeFinally((Closeable)object, null);
        ((HttpURLConnection)object4).disconnect();
        long l = ((File)object5).length();
        object = var6_7;
        if (l > 0L) {
            object = object5;
        }
        catch (Throwable throwable) {
            try {
                throw throwable;
            }
            catch (Throwable throwable2) {
                try {
                    CloseableKt.closeFinally((Closeable)object2, (Throwable)throwable);
                    throw throwable2;
                }
                catch (Throwable throwable3) {
                    try {
                        throw throwable3;
                    }
                    catch (Throwable throwable4) {
                        try {
                            CloseableKt.closeFinally((Closeable)object, (Throwable)throwable3);
                            throw throwable4;
                        }
                        catch (Throwable throwable5) {
                            Log.w((String)TAG, (String)"direct fetch failed", (Throwable)throwable5);
                            object = var6_7;
                        }
                    }
                }
            }
        }
        return object;
    }

    private final ProcessBuilder ffRun(Ffmpeg object, List<String> object2, File file) {
        Object object3 = new ArrayList<String>(object2.size() + 1);
        ((ArrayList)object3).add(((Ffmpeg)object).getExe().getAbsolutePath());
        ((ArrayList)object3).addAll((Collection)object2);
        object3 = new ProcessBuilder((List)object3).redirectErrorStream(true);
        object2 = ((ProcessBuilder)object3).environment();
        object = ((Ffmpeg)object).getLibDir();
        if (object != null) {
            Intrinsics.checkNotNull((Object)object2);
            object2.put("LD_LIBRARY_PATH", ((File)object).getAbsolutePath());
        }
        Intrinsics.checkNotNull((Object)object2);
        object2.put("TMPDIR", file.getAbsolutePath());
        ((ProcessBuilder)object3).directory(file);
        Intrinsics.checkNotNull((Object)object3);
        return object3;
    }

    /*
     * Loose catch block
     * Enabled aggressive block sorting
     * Enabled unnecessary exception pruning
     * Enabled aggressive exception aggregation
     */
    private final Ffmpeg ffmpeg(Context object) {
        Object object2222222 = ffCache;
        if (object2222222 != null && ((Ffmpeg)object2222222).getExe().exists()) {
            return object2222222;
        }
        if (ffProbeDone) {
            return ffCache;
        }
        synchronized (this) {
            Object object3;
            Object object4;
            File file;
            boolean bl;
            block23: {
                if (ffProbeDone) {
                    return ffCache;
                }
                bl = true;
                ffProbeDone = true;
                file = new File(object.getApplicationInfo().nativeLibraryDir);
                object4 = new File(file, "libffmpeg.so");
                object2222222 = new File(file, "ffmpeg");
                object4 = ((Iterable)CollectionsKt.listOf((Object[])new File[]{object4, object2222222})).iterator();
                while (object4.hasNext()) {
                    object2222222 = object4.next();
                    if (!((File)object2222222).isFile()) continue;
                    break block23;
                }
                object2222222 = null;
            }
            object2222222 = object4 = (File)object2222222;
            if (object4 == null) {
                block24: {
                    object2222222 = new File(object.getNoBackupFilesDir(), "youtubedl-android");
                    for (Object object2222222 : (Sequence)FilesKt.walkTopDown((File)object2222222)) {
                        object3 = (File)object2222222;
                        if (!((File)object3).isFile() || !Intrinsics.areEqual((Object)((File)object3).getName(), (Object)"ffmpeg")) continue;
                        break block24;
                    }
                    object2222222 = null;
                }
                object2222222 = (File)object2222222;
            }
            if (object2222222 == null) {
                ffProbeError = "the converter is not in this build";
                object = file.getAbsolutePath();
                object2222222 = new StringBuilder();
                Log.w((String)TAG, (String)((StringBuilder)object2222222).append("ffmpeg: no binary in ").append((String)object).toString());
                return null;
            }
            object4 = INSTANCE;
            file = super.ensureFfLibs((Context)object);
            object3 = new Ffmpeg((File)object2222222, file);
            Object object5 = Result.Companion;
            object5 = CollectionsKt.listOf((Object)"-version");
            object = object.getCacheDir();
            Intrinsics.checkNotNullExpressionValue((Object)object, (String)"getCacheDir(...)");
            object4 = super.ffRun((Ffmpeg)object3, (List<String>)object5, (File)object).start();
            object = ((Process)object4).getInputStream();
            Intrinsics.checkNotNullExpressionValue((Object)object, (String)"getInputStream(...)");
            Charset charset = Charsets.UTF_8;
            object5 = new InputStreamReader((InputStream)object, charset);
            object = (Reader)object5;
            object = object instanceof BufferedReader ? (BufferedReader)object : new BufferedReader((Reader)object, 8192);
            object = (Closeable)object;
            object5 = TextStreamsKt.readText((Reader)((BufferedReader)object));
            CloseableKt.closeFinally((Closeable)object, null);
            if (((Process)object4).waitFor() != 0 || !StringsKt.contains$default((CharSequence)((CharSequence)object5), (CharSequence)"ffmpeg version", (boolean)false, (int)2, null)) {
                bl = false;
            }
            object = Result.constructor-impl((Object)bl);
            catch (Throwable throwable) {
                try {
                    throw throwable;
                }
                catch (Throwable throwable2) {
                    try {
                        CloseableKt.closeFinally((Closeable)object, (Throwable)throwable);
                        throw throwable2;
                    }
                    catch (Throwable throwable3) {
                        object = Result.Companion;
                        object = Result.constructor-impl((Object)ResultKt.createFailure((Throwable)throwable3));
                    }
                }
            }
            object4 = object;
            if (Result.isFailure-impl((Object)object)) {
                object4 = false;
            }
            if (((Boolean)object4).booleanValue()) {
                ffProbeError = null;
                ffCache = object3;
                return object3;
            }
            ffProbeError = "the converter did not start on this phone";
            object2222222 = ((File)object2222222).getAbsolutePath();
            object = file != null ? file.getAbsolutePath() : null;
            if (object == null) {
                object = "none";
            } else {
                Intrinsics.checkNotNull((Object)object);
            }
            object4 = new StringBuilder();
            Log.w((String)TAG, (String)((StringBuilder)object4).append("ffmpeg: did not run from ").append((String)object2222222).append(" libs=").append((String)object).toString());
            return null;
        }
    }

    private final void fixSymlinks(File object) {
        for (File file : (Sequence)FilesKt.walkTopDown((File)object)) {
            File file2;
            Object object2;
            boolean bl;
            block10: {
                if (!file.isFile() || file.length() > 256L) continue;
                bl = true;
                try {
                    object = Result.Companion;
                    object = Result.constructor-impl((Object)((Object)StringsKt.trim((CharSequence)FilesKt.readText$default((File)file, null, (int)1, null))).toString());
                }
                catch (Throwable throwable) {
                    object = Result.Companion;
                    object = Result.constructor-impl((Object)ResultKt.createFailure((Throwable)throwable));
                }
                object2 = object;
                if (Result.isFailure-impl((Object)object)) {
                    object2 = null;
                }
                if ((object = (String)object2) == null || (object2 = (CharSequence)object).length() == 0 || StringsKt.contains$default((CharSequence)object2, (char)'\n', (boolean)false, (int)2, null) || !(file2 = new File(file.getParentFile(), (String)object)).isFile() || Intrinsics.areEqual((Object)file2.getAbsolutePath(), (Object)file.getAbsolutePath())) continue;
                object2 = file.getName();
                Object object3 = Result.Companion;
                file.delete();
                object3 = new ProcessBuilder(new String[]{"ln", "-s", object, object2});
                if (((ProcessBuilder)object3).directory(file.getParentFile()).start().waitFor() == 0 && file.exists()) break block10;
                bl = false;
            }
            try {
                object = Result.constructor-impl((Object)bl);
            }
            catch (Throwable throwable) {
                object = Result.Companion;
                object = Result.constructor-impl((Object)ResultKt.createFailure((Throwable)throwable));
            }
            object2 = object;
            if (Result.isFailure-impl((Object)object)) {
                object2 = false;
            }
            if (((Boolean)object2).booleanValue()) continue;
            try {
                object = Result.Companion;
                file.delete();
                Result.constructor-impl((Object)FilesKt.copyTo$default((File)file2, (File)file, (boolean)false, (int)0, (int)6, null));
            }
            catch (Throwable throwable) {
                object = Result.Companion;
                Result.constructor-impl((Object)ResultKt.createFailure((Throwable)throwable));
            }
        }
    }

    private final String folderFor(String string) {
        return Folders.INSTANCE.relativeFor(string);
    }

    private final String friendly(String string) {
        return ErrorText.INSTANCE.of(string);
    }

    private final String fullUrl(String string) {
        if (!StringsKt.startsWith$default((String)string, (String)"http", (boolean)false, (int)2, null)) {
            string = "https://www.tikwm.com" + string;
        }
        return string;
    }

    /*
     * Exception decompiling
     */
    private final boolean hasAudio(File var1_1) {
        /*
         * This method has failed to decompile.  When submitting a bug report, please provide this stack trace, and (if you hold appropriate legal rights) the relevant class file.
         * 
         * org.benf.cfr.reader.util.ConfusedCFRException: Tried to end blocks [2[TRYBLOCK]], but top level block is 12[WHILELOOP]
         *     at org.benf.cfr.reader.bytecode.analysis.opgraph.Op04StructuredStatement.processEndingBlocks(Op04StructuredStatement.java:435)
         *     at org.benf.cfr.reader.bytecode.analysis.opgraph.Op04StructuredStatement.buildNestedBlocks(Op04StructuredStatement.java:484)
         *     at org.benf.cfr.reader.bytecode.analysis.opgraph.Op03SimpleStatement.createInitialStructuredBlock(Op03SimpleStatement.java:736)
         *     at org.benf.cfr.reader.bytecode.CodeAnalyser.getAnalysisInner(CodeAnalyser.java:850)
         *     at org.benf.cfr.reader.bytecode.CodeAnalyser.getAnalysisOrWrapFail(CodeAnalyser.java:278)
         *     at org.benf.cfr.reader.bytecode.CodeAnalyser.getAnalysis(CodeAnalyser.java:201)
         *     at org.benf.cfr.reader.entities.attributes.AttributeCode.analyse(AttributeCode.java:94)
         *     at org.benf.cfr.reader.entities.Method.analyse(Method.java:531)
         *     at org.benf.cfr.reader.entities.ClassFile.analyseMid(ClassFile.java:1055)
         *     at org.benf.cfr.reader.entities.ClassFile.analyseTop(ClassFile.java:942)
         *     at org.benf.cfr.reader.Driver.doClass(Driver.java:84)
         *     at org.benf.cfr.reader.CfrDriverImpl.analyse(CfrDriverImpl.java:78)
         *     at org.benf.cfr.reader.Main.main(Main.java:54)
         */
        throw new IllegalStateException("Decompilation failed");
    }

    private final Pair<Integer, String> hop(String object) {
        object = new URL((String)object).openConnection();
        Intrinsics.checkNotNull((Object)object, (String)"null cannot be cast to non-null type java.net.HttpURLConnection");
        object = (HttpURLConnection)object;
        ((HttpURLConnection)object).setInstanceFollowRedirects(false);
        ((URLConnection)object).setConnectTimeout(8000);
        ((URLConnection)object).setReadTimeout(8000);
        ((HttpURLConnection)object).setRequestMethod("GET");
        ((URLConnection)object).setRequestProperty("User-Agent", "Mozilla/5.0 (Linux; Android 13) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0 Mobile Safari/537.36");
        int n = ((HttpURLConnection)object).getResponseCode();
        String string = ((URLConnection)object).getHeaderField("Location");
        ((HttpURLConnection)object).disconnect();
        return TuplesKt.to((Object)n, (Object)string);
    }

    /*
     * Exception decompiling
     */
    private final String httpGet(String var1_1) {
        /*
         * This method has failed to decompile.  When submitting a bug report, please provide this stack trace, and (if you hold appropriate legal rights) the relevant class file.
         * 
         * org.benf.cfr.reader.util.ConfusedCFRException: Started 2 blocks at once
         *     at org.benf.cfr.reader.bytecode.analysis.opgraph.Op04StructuredStatement.getStartingBlocks(Op04StructuredStatement.java:412)
         *     at org.benf.cfr.reader.bytecode.analysis.opgraph.Op04StructuredStatement.buildNestedBlocks(Op04StructuredStatement.java:487)
         *     at org.benf.cfr.reader.bytecode.analysis.opgraph.Op03SimpleStatement.createInitialStructuredBlock(Op03SimpleStatement.java:736)
         *     at org.benf.cfr.reader.bytecode.CodeAnalyser.getAnalysisInner(CodeAnalyser.java:850)
         *     at org.benf.cfr.reader.bytecode.CodeAnalyser.getAnalysisOrWrapFail(CodeAnalyser.java:278)
         *     at org.benf.cfr.reader.bytecode.CodeAnalyser.getAnalysis(CodeAnalyser.java:201)
         *     at org.benf.cfr.reader.entities.attributes.AttributeCode.analyse(AttributeCode.java:94)
         *     at org.benf.cfr.reader.entities.Method.analyse(Method.java:531)
         *     at org.benf.cfr.reader.entities.ClassFile.analyseMid(ClassFile.java:1055)
         *     at org.benf.cfr.reader.entities.ClassFile.analyseTop(ClassFile.java:942)
         *     at org.benf.cfr.reader.Driver.doClass(Driver.java:84)
         *     at org.benf.cfr.reader.CfrDriverImpl.analyse(CfrDriverImpl.java:78)
         *     at org.benf.cfr.reader.Main.main(Main.java:54)
         */
        throw new IllegalStateException("Decompilation failed");
    }

    /*
     * Loose catch block
     */
    private final String httpGet(String object, String object2) {
        Object var3_4 = null;
        Object object3 = new URL((String)object);
        object = ((URL)object3).openConnection();
        Intrinsics.checkNotNull((Object)object, (String)"null cannot be cast to non-null type java.net.HttpURLConnection");
        object3 = (HttpURLConnection)object;
        ((HttpURLConnection)object3).setInstanceFollowRedirects(true);
        ((URLConnection)object3).setConnectTimeout(10000);
        ((URLConnection)object3).setReadTimeout(15000);
        ((HttpURLConnection)object3).setRequestMethod("GET");
        ((URLConnection)object3).setRequestProperty("User-Agent", (String)object2);
        ((URLConnection)object3).setRequestProperty("Accept", "text/html,application/xhtml+xml");
        InputStream inputStream = ((URLConnection)object3).getInputStream();
        Intrinsics.checkNotNullExpressionValue((Object)inputStream, (String)"getInputStream(...)");
        object = Charsets.UTF_8;
        object2 = new InputStreamReader(inputStream, (Charset)object);
        object = (Reader)object2;
        object = object instanceof BufferedReader ? (BufferedReader)object : new BufferedReader((Reader)object, 8192);
        object2 = (Closeable)object;
        object = TextStreamsKt.readText((Reader)((BufferedReader)object2));
        CloseableKt.closeFinally((Closeable)object2, null);
        ((HttpURLConnection)object3).disconnect();
        catch (Throwable throwable) {
            try {
                throw throwable;
            }
            catch (Throwable throwable2) {
                try {
                    CloseableKt.closeFinally((Closeable)object2, (Throwable)throwable);
                    throw throwable2;
                }
                catch (Throwable throwable3) {
                    object = object2 = throwable3.getMessage();
                    if (object2 == null) {
                        object = "";
                    }
                    Log.w((String)TAG, (String)("page read failed: " + (String)object), (Throwable)throwable3);
                    object = var3_4;
                }
            }
        }
        return object;
    }

    private final boolean isStopped(String string) {
        boolean bl = canceled || stopped.contains(string);
        return bl;
    }

    private final boolean isTikTok(String string) {
        return new Regex("(?i)(tiktok\\.com|douyin\\.com)").containsMatchIn((CharSequence)string);
    }

    private static final void listSites$lambda$38(Context object, Function1 function1) {
        Intrinsics.checkNotNullParameter((Object)object, (String)"$ctx");
        Intrinsics.checkNotNullParameter((Object)function1, (String)"$emit");
        try {
            Object object2;
            JSONArray jSONArray = INSTANCE;
            if (!jSONArray.init((Context)object)) {
                function1.invoke((Object)Engine.ev$default((Engine)jSONArray, "sites_error", "Engine failed to start", 0.0, 0L, null, 28, null));
                return;
            }
            jSONArray = new YoutubeDLRequest("https://example.com");
            jSONArray.addOption("--list-extractors");
            jSONArray.addOption("--no-warnings");
            long l = System.currentTimeMillis();
            Object object3 = new StringBuilder("ak-sites-");
            object3 = ((StringBuilder)object3).append(l).toString();
            jSONArray = StringsKt.lines((CharSequence)YoutubeDL.getInstance().execute((YoutubeDLRequest)jSONArray, (String)object3, (Function3)listSites.1.res.1.INSTANCE).getOut());
            object3 = new ArrayList(CollectionsKt.collectionSizeOrDefault((Iterable)jSONArray, (int)10));
            object3 = (Collection)object3;
            jSONArray = jSONArray.iterator();
            while (jSONArray.hasNext()) {
                object3.add(((Object)StringsKt.trim((CharSequence)((String)jSONArray.next()))).toString());
            }
            object3 = (List)object3;
            jSONArray = new ArrayList();
            jSONArray = (Collection)jSONArray;
            Object object4 = object3.iterator();
            while (object4.hasNext()) {
                object2 = object4.next();
                object3 = (String)object2;
                if (((CharSequence)object3).length() <= 0 || StringsKt.startsWith$default((String)object3, (String)"[", (boolean)false, (int)2, null) || !SITE_NAME.matches((CharSequence)object3)) continue;
                jSONArray.add(object2);
            }
            object3 = CollectionsKt.distinct((Iterable)((List)jSONArray));
            if (object3.isEmpty()) {
                function1.invoke((Object)Engine.ev$default(INSTANCE, "sites_error", "The engine returned an empty list", 0.0, 0L, null, 28, null));
                return;
            }
            jSONArray = new JSONArray();
            object2 = ((Iterable)object3).iterator();
            while (object2.hasNext()) {
                jSONArray.put((Object)((String)object2.next()));
            }
            object2 = Settings.INSTANCE;
            object4 = jSONArray.toString();
            Intrinsics.checkNotNullExpressionValue((Object)object4, (String)"toString(...)");
            object2.setSites(object, (String)object4);
            object = INSTANCE;
            int n = object3.size();
            object3 = new JSONObject();
            function1.invoke((Object)Engine.ev$default((Engine)object, "sites", String.valueOf(n), 0.0, 0L, object3.put("sites", (Object)jSONArray), 12, null));
        }
        catch (Throwable throwable) {
            Engine engine = INSTANCE;
            String string = throwable.getMessage();
            object = string;
            if (string == null) {
                object = throwable.toString();
            }
            function1.invoke((Object)Engine.ev$default(engine, "sites_error", engine.friendly((String)object), 0.0, 0L, null, 28, null));
        }
    }

    /*
     * Unable to fully structure code
     * Enabled aggressive block sorting
     * Enabled unnecessary exception pruning
     * Enabled aggressive exception aggregation
     */
    private final File localFileOf(Context var1_1, String var2_3) {
        var5_5 = null;
        var6_6 = Result.Companion;
        var6_6 = this;
        if (!StringsKt.startsWith$default((String)var2_3, (String)"content://", (boolean)false, (int)2, null)) ** GOTO lbl42
        var7_9 = var1_1 /* !! */ .getCacheDir();
        var3_11 = System.currentTimeMillis();
        var8_12 = new StringBuilder("mp3src-");
        var6_6 = new File((File)var7_9, var8_12.append(var3_11).append(".bin").toString());
        if ((var1_1 /* !! */  = var1_1 /* !! */ .getContentResolver().openInputStream(Uri.parse((String)var2_3))) == null) ** GOTO lbl40
        var1_1 /* !! */  = (Closeable)var1_1 /* !! */ ;
        var7_9 = (InputStream)var1_1 /* !! */ ;
        var2_3 = new FileOutputStream((File)var6_6);
        var2_3 = (Closeable)var2_3;
        var8_12 = (FileOutputStream)var2_3;
        Intrinsics.checkNotNull((Object)var7_9);
        ByteStreamsKt.copyTo$default((InputStream)var7_9, (OutputStream)((OutputStream)var8_12), (int)0, (int)2, null);
        CloseableKt.closeFinally((Closeable)var2_3, null);
        CloseableKt.closeFinally((Closeable)var1_1 /* !! */ , null);
        ** GOTO lbl40
        catch (Throwable var6_7) {
            try {
                throw var6_7;
            }
            catch (Throwable var7_10) {
                try {
                    CloseableKt.closeFinally((Closeable)var2_3, (Throwable)var6_7);
                    throw var7_10;
                }
                catch (Throwable var2_4) {
                    try {
                        throw var2_4;
                    }
                    catch (Throwable var6_8) {
                        try {
                            block15: {
                                CloseableKt.closeFinally((Closeable)var1_1 /* !! */ , (Throwable)var2_4);
                                throw var6_8;
lbl40:
                                // 2 sources

                                var1_1 /* !! */  = var6_6.exists() && var6_6.length() > 0L ? var6_6 : null;
                                break block15;
lbl42:
                                // 1 sources

                                var1_1 /* !! */  = Uri.parse((String)var2_3).getPath();
                                if (var1_1 /* !! */  == null) {
                                    return null;
                                }
                                Intrinsics.checkNotNull((Object)var1_1 /* !! */ );
                                var1_1 /* !! */  = new File((String)var1_1 /* !! */ );
                            }
                            var1_1 /* !! */  = Result.constructor-impl((Object)var1_1 /* !! */ );
                        }
                        catch (Throwable var1_2) {
                            var2_3 = Result.Companion;
                            var1_1 /* !! */  = Result.constructor-impl((Object)ResultKt.createFailure((Throwable)var1_2));
                        }
                    }
                }
            }
        }
        if (Result.isFailure-impl((Object)var1_1 /* !! */ ) == false) return (File)var1_1 /* !! */ ;
        var1_1 /* !! */  = var5_5;
        return (File)var1_1 /* !! */ ;
    }

    /*
     * Loose catch block
     * Enabled aggressive block sorting
     * Enabled unnecessary exception pruning
     * Enabled aggressive exception aggregation
     */
    private final double mediaSeconds(Ffmpeg object, File object2) {
        Result.Companion companion = Result.Companion;
        Engine engine = this;
        List list = CollectionsKt.listOf((Object[])new String[]{"-i", ((File)object2).getAbsolutePath()});
        object2 = ((File)object2).getParentFile();
        if (object2 == null) {
            object2 = new File("/tmp");
        } else {
            Intrinsics.checkNotNull((Object)object2);
        }
        object2 = this.ffRun((Ffmpeg)object, list, (File)object2).start();
        InputStream inputStream = ((Process)object2).getInputStream();
        Intrinsics.checkNotNullExpressionValue((Object)inputStream, (String)"getInputStream(...)");
        object = Charsets.UTF_8;
        InputStreamReader inputStreamReader = new InputStreamReader(inputStream, (Charset)object);
        object = inputStreamReader;
        object = object instanceof BufferedReader ? (BufferedReader)object : new BufferedReader((Reader)object, 8192);
        object = (Closeable)object;
        String string = TextStreamsKt.readText((Reader)((BufferedReader)object));
        CloseableKt.closeFinally((Closeable)object, null);
        ((Process)object2).waitFor();
        object = new Regex("Duration: (\\d+):(\\d+):(\\d+)\\.(\\d+)");
        object = Regex.find$default((Regex)object, (CharSequence)string, (int)0, (int)2, null);
        double d = object != null ? (double)(Integer.parseInt((String)object.getGroupValues().get(1)) * 3600 + Integer.parseInt((String)object.getGroupValues().get(2)) * 60 + Integer.parseInt((String)object.getGroupValues().get(3))) : 0.0;
        object = Result.constructor-impl((Object)d);
        catch (Throwable throwable) {
            try {
                throw throwable;
            }
            catch (Throwable throwable2) {
                try {
                    CloseableKt.closeFinally((Closeable)object, (Throwable)throwable);
                    throw throwable2;
                }
                catch (Throwable throwable3) {
                    object2 = Result.Companion;
                    object = Result.constructor-impl((Object)ResultKt.createFailure((Throwable)throwable3));
                }
            }
        }
        object2 = object;
        if (Result.isFailure-impl((Object)object)) {
            object2 = 0.0;
        }
        return ((Number)object2).doubleValue();
    }

    /*
     * Enabled aggressive block sorting
     */
    private final String mimeOf(String string) {
        string = StringsKt.substringAfterLast((String)string, (char)'.', (String)"").toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue((Object)string, (String)"toLowerCase(...)");
        int n = -1;
        switch (string.hashCode()) {
            case 3645337: {
                if (!string.equals("webm")) break;
                n = 1;
                break;
            }
            case 3418175: {
                if (!string.equals("opus")) break;
                n = 2;
                break;
            }
            case 3268712: {
                if (!string.equals("jpeg")) break;
                n = 3;
                break;
            }
            case 117484: {
                if (!string.equals("wav")) break;
                n = 4;
                break;
            }
            case 111145: {
                if (!string.equals("png")) break;
                n = 5;
                break;
            }
            case 109967: {
                if (!string.equals("ogg")) break;
                n = 2;
                break;
            }
            case 108273: {
                if (!string.equals("mp4")) break;
                n = 6;
                break;
            }
            case 108272: {
                if (!string.equals("mp3")) break;
                n = 7;
                break;
            }
            case 108184: {
                if (!string.equals("mkv")) break;
                n = 8;
                break;
            }
            case 106479: {
                if (!string.equals("m4v")) break;
                n = 6;
                break;
            }
            case 106458: {
                if (!string.equals("m4a")) break;
                n = 9;
                break;
            }
            case 105441: {
                if (!string.equals("jpg")) break;
                n = 3;
                break;
            }
        }
        switch (n) {
            default: {
                return "application/octet-stream";
            }
            case 1: {
                return "video/webm";
            }
            case 4: {
                return "audio/wav";
            }
            case 5: {
                return "image/png";
            }
            case 2: {
                return "audio/ogg";
            }
            case 7: {
                return "audio/mpeg";
            }
            case 8: {
                return "video/x-matroska";
            }
            case 6: {
                return "video/mp4";
            }
            case 9: {
                return "audio/mp4";
            }
            case 3: {
                return "image/jpeg";
            }
        }
    }

    private final String parseDest(String string) {
        if (StringsKt.startsWith$default((String)string, (String)"[download] Destination: ", (boolean)false, (int)2, null)) {
            return ((Object)StringsKt.trim((CharSequence)StringsKt.removePrefix((String)string, (CharSequence)"[download] Destination: "))).toString();
        }
        if (StringsKt.startsWith$default((String)string, (String)"[ExtractAudio] Destination: ", (boolean)false, (int)2, null)) {
            return ((Object)StringsKt.trim((CharSequence)StringsKt.removePrefix((String)string, (CharSequence)"[ExtractAudio] Destination: "))).toString();
        }
        if (StringsKt.startsWith$default((String)string, (String)"[Merger] Merging formats into \"", (boolean)false, (int)2, null)) {
            return ((Object)StringsKt.trim((CharSequence)StringsKt.removeSuffix((String)StringsKt.removePrefix((String)string, (CharSequence)"[Merger] Merging formats into \""), (CharSequence)"\""))).toString();
        }
        if (StringsKt.contains$default((CharSequence)string, (CharSequence)"has already been downloaded", (boolean)false, (int)2, null) && ((CharSequence)(string = ((Object)StringsKt.trim((CharSequence)StringsKt.removeSuffix((String)StringsKt.removePrefix((String)string, (CharSequence)"[download] "), (CharSequence)" has already been downloaded"))).toString())).length() > 0) {
            return string;
        }
        return null;
    }

    private static final Thread pool$lambda$3(Runnable runnable) {
        runnable = new Thread(runnable, "ak-dl");
        ((Thread)runnable).setDaemon(true);
        return runnable;
    }

    public static /* synthetic */ void probe$default(Engine engine, Context context, String string, boolean bl, Function1 function1, int n, Object object) {
        if ((n & 4) != 0) {
            bl = false;
        }
        engine.probe(context, string, bl, (Function1<? super JSONObject, Unit>)function1);
    }

    /*
     * Exception decompiling
     */
    private static final void probe$lambda$55(Context var0, Function1 var1_1, String var2_2, boolean var3_4) {
        /*
         * This method has failed to decompile.  When submitting a bug report, please provide this stack trace, and (if you hold appropriate legal rights) the relevant class file.
         * 
         * org.benf.cfr.reader.util.ConfusedCFRException: Back jump on a try block [egrp 51[TRYBLOCK] [51 : 866->875)] java.lang.Throwable
         *     at org.benf.cfr.reader.bytecode.analysis.opgraph.Op02WithProcessedDataAndRefs.insertExceptionBlocks(Op02WithProcessedDataAndRefs.java:2283)
         *     at org.benf.cfr.reader.bytecode.CodeAnalyser.getAnalysisInner(CodeAnalyser.java:415)
         *     at org.benf.cfr.reader.bytecode.CodeAnalyser.getAnalysisOrWrapFail(CodeAnalyser.java:278)
         *     at org.benf.cfr.reader.bytecode.CodeAnalyser.getAnalysis(CodeAnalyser.java:201)
         *     at org.benf.cfr.reader.entities.attributes.AttributeCode.analyse(AttributeCode.java:94)
         *     at org.benf.cfr.reader.entities.Method.analyse(Method.java:531)
         *     at org.benf.cfr.reader.entities.ClassFile.analyseMid(ClassFile.java:1055)
         *     at org.benf.cfr.reader.entities.ClassFile.analyseTop(ClassFile.java:942)
         *     at org.benf.cfr.reader.Driver.doClass(Driver.java:84)
         *     at org.benf.cfr.reader.CfrDriverImpl.analyse(CfrDriverImpl.java:78)
         *     at org.benf.cfr.reader.Main.main(Main.java:54)
         */
        throw new IllegalStateException("Decompilation failed");
    }

    private static final JSONObject probe$lambda$55$emitFormats(Function1<? super JSONObject, Unit> function1, JSONObject jSONObject, JSONArray jSONArray, boolean bl, boolean bl2) {
        Engine engine = INSTANCE;
        String string = jSONObject.optString("title");
        Intrinsics.checkNotNullExpressionValue((Object)string, (String)"optString(...)");
        JSONObject jSONObject2 = new JSONObject();
        jSONObject2.put("formats", (Object)jSONArray);
        jSONObject2.put("duration", jSONObject.optDouble("duration", 0.0));
        jSONObject2.put("thumbnail", (Object)jSONObject.optString("thumbnail"));
        jSONObject2.put("uploader", (Object)jSONObject.optString("uploader"));
        jSONObject2.put("subs", (Object)engine.subTracks(jSONObject));
        if (bl) {
            jSONObject2.put("partial", true);
        }
        if (bl2) {
            jSONObject2.put("thin", true);
        }
        jSONObject = Unit.INSTANCE;
        jSONObject = Engine.ev$default(engine, "formats", string, 0.0, 0L, jSONObject2, 12, null);
        function1.invoke((Object)jSONObject);
        return jSONObject;
    }

    static /* synthetic */ JSONObject probe$lambda$55$emitFormats$default(Function1 function1, JSONObject jSONObject, JSONArray jSONArray, boolean bl, boolean bl2, int n, Object object) {
        if ((n & 0x10) != 0) {
            bl2 = false;
        }
        return Engine.probe$lambda$55$emitFormats((Function1<? super JSONObject, Unit>)function1, jSONObject, jSONArray, bl, bl2);
    }

    /*
     * WARNING - Removed back jump from a try to a catch block - possible behaviour change.
     * WARNING - void declaration
     * Enabled aggressive block sorting
     * Enabled unnecessary exception pruning
     * Enabled aggressive exception aggregation
     */
    private final List<SavedFile> querySaved(Context context, Uri uri) {
        ArrayList<SavedFile> arrayList = new ArrayList<SavedFile>();
        Cursor cursor = context.getContentResolver().query(uri, new String[]{"_id", "_display_name", "_size", "date_added"}, "relative_path LIKE ?", new String[]{"%AK Grab%"}, "date_added DESC");
        if (cursor == null) return arrayList;
        Closeable closeable = (Closeable)cursor;
        try {
            Cursor cursor2 = (Cursor)closeable;
            int n = cursor2.getColumnIndexOrThrow("_id");
            int n2 = cursor2.getColumnIndexOrThrow("_display_name");
            int n3 = cursor2.getColumnIndexOrThrow("_size");
            int n4 = cursor2.getColumnIndexOrThrow("date_added");
            for (int i = 0; cursor2.moveToNext() && i < 40; ++i) {
                void var10_10;
                long l = cursor2.getLong(n);
                String string = cursor2.getString(n2);
                if (string == null) {
                    String string2 = "file";
                } else {
                    Intrinsics.checkNotNull((Object)string);
                }
                String string3 = Uri.withAppendedPath((Uri)uri, (String)String.valueOf(l)).toString();
                Intrinsics.checkNotNullExpressionValue((Object)string3, (String)"toString(...)");
                SavedFile savedFile = new SavedFile((String)var10_10, string3, "", cursor2.getLong(n3), cursor2.getLong(n4) * (long)1000, History.INSTANCE.sourceOf(context, (String)var10_10), null, 64, null);
                arrayList.add(savedFile);
            }
        }
        catch (Throwable throwable) {
            try {
                throw throwable;
            }
            catch (Throwable throwable2) {
                CloseableKt.closeFinally((Closeable)closeable, (Throwable)throwable);
                throw throwable2;
            }
        }
        {
            context = Unit.INSTANCE;
        }
        CloseableKt.closeFinally((Closeable)closeable, null);
        return arrayList;
    }

    private final Direct resolveDirect(String object) {
        Object object2;
        boolean bl;
        Object object3;
        Object object4;
        block17: {
            block16: {
                block15: {
                    block14: {
                        if (!new Regex("(?i)pinterest\\.(com|co\\.uk|fr|de|jp|ca|it|es|ru|au|pt|nl|dk|se|no|fi|pl|br|mx|ar|cl|co|kr|in|id|ph|th|vn|nz|ie|at|ch|be|uk|info|ec|pe|uy)\\/").containsMatchIn((CharSequence)object)) {
                            return null;
                        }
                        object4 = this.httpGet((String)object, "Mozilla/5.0 (Linux; Android 13) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0 Mobile Safari/537.36");
                        if (object4 == null) {
                            return null;
                        }
                        object = new Regex("\"video_url\"\\s*:\\s*\"([^\"]+)\"");
                        object3 = (CharSequence)object4;
                        bl = false;
                        if ((object = Regex.find$default((Regex)object, (CharSequence)object3, (int)0, (int)2, null)) == null || (object = object.getGroupValues()) == null) break block14;
                        object = object4 = (String)object.get(1);
                        if (object4 != null) break block15;
                    }
                    object = (object = Regex.find$default((Regex)new Regex("<meta[^>]+property=[\"']og:video[\"'][^>]+content=[\"']([^\"']+)[\"']"), (CharSequence)object3, (int)0, (int)2, null)) != null && (object = object.getGroupValues()) != null ? (String)object.get(1) : null;
                }
                if ((object4 = Regex.find$default((Regex)new Regex("<meta[^>]+property=[\"']og:title[\"'][^>]+content=[\"']([^\"']+)[\"']"), (CharSequence)object3, (int)0, (int)2, null)) == null || (object4 = object4.getGroupValues()) == null) break block16;
                object2 = object4 = (String)object4.get(1);
                if (object4 != null) break block17;
            }
            object2 = "Pinterest";
        }
        object4 = (object4 = Regex.find$default((Regex)new Regex("<meta[^>]+property=[\"']og:image[\"'][^>]+content=[\"']([^\"']+)[\"']"), (CharSequence)object3, (int)0, (int)2, null)) != null && (object4 = object4.getGroupValues()) != null ? (String)object4.get(1) : null;
        if (object == null) {
            object3 = object4;
            if (object4 == null) {
                return null;
            }
        } else {
            object3 = object;
        }
        object4 = Engine.resolveDirect$unescape((String)object3);
        object2 = StringsKt.take((String)object2, (int)80);
        if (object != null) {
            bl = true;
        }
        return new Direct((String)object4, (String)object2, bl);
    }

    private static final String resolveDirect$unescape(String string) {
        return StringsKt.replace$default((String)StringsKt.replace$default((String)StringsKt.replace$default((String)string, (String)"\\u002F", (String)"/", (boolean)false, (int)4, null), (String)"\\/", (String)"/", (boolean)false, (int)4, null), (String)"&amp;", (String)"&", (boolean)false, (int)4, null);
    }

    /*
     * WARNING - void declaration
     */
    private final File resolveFile(File object4, String object2) {
        void var1_14;
        File file;
        if (file != null && (file = new File((String)((Object)file))).exists() && file.isFile() && file.length() > 0L) {
            return file;
        }
        long l = System.currentTimeMillis();
        File[] fileArray = ((File)object4).listFiles();
        Object var1_2 = null;
        file = null;
        if (fileArray != null) {
            void var1_12;
            Collection collection = new ArrayList();
            for (File file2 : fileArray) {
                if (!file2.isFile() || file2.length() <= 0L) continue;
                String string = file2.getName();
                Intrinsics.checkNotNullExpressionValue((Object)string, (String)"getName(...)");
                if (StringsKt.endsWith$default((String)string, (String)".part", (boolean)false, (int)2, null)) continue;
                string = file2.getName();
                Intrinsics.checkNotNullExpressionValue((Object)string, (String)"getName(...)");
                if (StringsKt.endsWith$default((String)string, (String)".ytdl", (boolean)false, (int)2, null)) continue;
                collection.add(file2);
            }
            Iterable iterable = (List)collection;
            Collection collection2 = new ArrayList();
            for (Object t : iterable) {
                if (l - ((File)t).lastModified() >= 21600000L) continue;
                collection2.add(t);
            }
            Iterator iterator = ((Iterable)((List)collection2)).iterator();
            if (!iterator.hasNext()) {
                File file3 = file;
            } else {
                Object t = iterator.next();
                if (iterator.hasNext()) {
                    long l2 = ((File)t).lastModified();
                    file = t;
                    do {
                        void var1_11;
                        Object t2 = iterator.next();
                        long l3 = ((File)t2).lastModified();
                        l = l2;
                        File file4 = file;
                        if (l2 < l3) {
                            Object t3 = t2;
                            l = l3;
                        }
                        l2 = l;
                        file = var1_11;
                    } while (iterator.hasNext());
                }
            }
            File file5 = (File)var1_12;
        }
        return var1_14;
    }

    private final Pair<String, String> resolveLink(String string) {
        try {
            LinkResolver linkResolver = LinkResolver.INSTANCE;
            Engine$$ExternalSyntheticLambda12 engine$$ExternalSyntheticLambda12 = new Engine$$ExternalSyntheticLambda12();
            linkResolver = linkResolver.resolve(string, (LinkResolver.Hop)engine$$ExternalSyntheticLambda12);
            string = linkResolver;
        }
        catch (Throwable throwable) {
            Log.w((String)TAG, (String)"link resolve failed", (Throwable)throwable);
            string = TuplesKt.to((Object)((Object)StringsKt.trim((CharSequence)string)).toString(), null);
        }
        return string;
    }

    private static final Pair resolveLink$lambda$40(String string) {
        Intrinsics.checkNotNullParameter((Object)string, (String)"u");
        return INSTANCE.hop(string);
    }

    private final String sanitizeName(String charSequence) {
        charSequence = charSequence;
        charSequence = new Regex("[\\\\/:*?\"<>|\\r\\n\\t]").replace(charSequence, " ");
        CharSequence charSequence2 = ((Object)StringsKt.trim((CharSequence)new Regex("\\s+").replace(charSequence, " "))).toString();
        charSequence = charSequence2;
        if (StringsKt.isBlank((CharSequence)charSequence2)) {
            charSequence = "tiktok";
        }
        return charSequence;
    }

    private final long speedOf(String object) {
        MatchResult matchResult = Regex.find$default((Regex)SPEED, (CharSequence)((CharSequence)object), (int)0, (int)2, null);
        if (matchResult == null) {
            return 0L;
        }
        object = StringsKt.toDoubleOrNull((String)((String)matchResult.getGroupValues().get(1)));
        if (object != null) {
            double d = (Double)object;
            object = ((String)matchResult.getGroupValues().get(2)).toUpperCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue((Object)object, (String)"toUpperCase(...)");
            double d2 = StringsKt.startsWith$default((String)object, (String)"K", (boolean)false, (int)2, null) ? 1024.0 : (StringsKt.startsWith$default((String)object, (String)"M", (boolean)false, (int)2, null) ? 1048576.0 : (StringsKt.startsWith$default((String)object, (String)"G", (boolean)false, (int)2, null) ? 1.073741824E9 : (StringsKt.startsWith$default((String)object, (String)"T", (boolean)false, (int)2, null) ? 1.099511627776E12 : 1.0)));
            return (long)(d * d2);
        }
        return 0L;
    }

    /*
     * Enabled aggressive block sorting
     * Enabled unnecessary exception pruning
     * Enabled aggressive exception aggregation
     */
    private static final void streamUrl$lambda$47(Context object, Function1 function1, String object2, String object3) {
        Intrinsics.checkNotNullParameter((Object)object, (String)"$ctx");
        Intrinsics.checkNotNullParameter((Object)function1, (String)"$emit");
        Intrinsics.checkNotNullParameter((Object)object2, (String)"$rawUrl");
        Intrinsics.checkNotNullParameter((Object)object3, (String)"$formatId");
        try {
            Engine engine = INSTANCE;
            if (!engine.init((Context)object)) {
                function1.invoke((Object)Engine.ev$default(engine, "stream_error", "The engine did not start. Try again.", 0.0, 0L, null, 28, null));
                return;
            }
            object2 = engine.resolveLink((String)object2);
            String string = (String)object2.component1();
            if ((object2 = (String)object2.component2()) != null) {
                function1.invoke((Object)Engine.ev$default(engine, "stream_error", (String)object2, 0.0, 0L, null, 28, null));
                return;
            }
            object.getApplicationContext();
            object2 = new YoutubeDLRequest(string);
            object2.addOption("-g");
            object2.addOption("--no-playlist");
            object2.addOption("--no-warnings");
            boolean bl = StringsKt.isBlank((CharSequence)((CharSequence)object3));
            if (bl ^ true) {
                object2.addOption("-f", (String)object3);
            } else {
                object2.addOption("-f", "b[ext=mp4]/b");
            }
            object = CookieStore.INSTANCE.dumpIfAny(object);
            if (object != null && object.exists() && object.length() > 0L) {
                object = object.getAbsolutePath();
                Intrinsics.checkNotNullExpressionValue((Object)object, (String)"getAbsolutePath(...)");
                object2.addOption("--cookies", (String)object);
            }
            long l = System.currentTimeMillis();
            object = new StringBuilder("ak-stream-");
            object = object.append(l).toString();
            object = StringsKt.lines((CharSequence)YoutubeDL.getInstance().execute((YoutubeDLRequest)object2, (String)object, (Function3)streamUrl.1.res.1.INSTANCE).getOut());
            object2 = new ArrayList(CollectionsKt.collectionSizeOrDefault((Iterable)object, (int)10));
            object2 = (Collection)object2;
            object = object.iterator();
            while (object.hasNext()) {
                object2.add(((Object)StringsKt.trim((CharSequence)((String)object.next()))).toString());
            }
            object2 = ((Iterable)((List)object2)).iterator();
            do {
                bl = object2.hasNext();
                object = null;
            } while (bl && !StringsKt.startsWith$default((String)((String)(object = object2.next())), (String)"http", (boolean)false, (int)2, null));
            if ((object = (String)object) == null) {
                function1.invoke((Object)Engine.ev$default(INSTANCE, "stream_error", "No preview for this format. Type the times instead.", 0.0, 0L, null, 28, null));
                return;
            }
            object3 = INSTANCE;
            object2 = new JSONObject();
            function1.invoke((Object)Engine.ev$default((Engine)object3, "stream", "", 0.0, 0L, object2.put("url", object), 12, null));
            return;
        }
        catch (Throwable throwable) {
            object = INSTANCE;
            String string = super.trace(throwable);
            function1.invoke((Object)Engine.ev$default((Engine)object, "log", "stage: stream failed: " + string, 0.0, 0L, null, 28, null));
            function1.invoke((Object)Engine.ev$default((Engine)object, "stream_error", "No preview for this link. Type the times instead.", 0.0, 0L, null, 28, null));
        }
    }

    private final JSONArray subTracks(JSONObject object) {
        Object object2 = CollectionsKt.listOf((Object[])new String[]{"ar", "en"});
        Object object32 = new LinkedHashSet<String>();
        Object object4 = object.optJSONObject("subtitles");
        if (object4 != null) {
            object4 = object4.keys();
            Intrinsics.checkNotNullExpressionValue((Object)object4, (String)"keys(...)");
            while (object4.hasNext()) {
                ((HashSet)object32).add((String)object4.next());
            }
        }
        object4 = new HashSet();
        if ((object = object.optJSONObject("automatic_captions")) != null) {
            object = object.keys();
            Intrinsics.checkNotNullExpressionValue((Object)object, (String)"keys(...)");
            while (object.hasNext()) {
                String string = (String)object.next();
                ((HashSet)object32).add(string);
                ((HashSet)object4).add(string);
            }
        }
        object2 = CollectionsKt.sortedWith((Iterable)((Iterable)object32), (Comparator)ComparisonsKt.compareBy((Function1[])new Function1[]{new Function1<String, Comparable<?>>((List<String>)object2){
            final List<String> $order;
            {
                this.$order = list;
                super(1);
            }

            public final Comparable<?> invoke(String object) {
                Intrinsics.checkNotNullParameter((Object)object, (String)"it");
                int n = this.$order.indexOf(object);
                object = this.$order;
                int n2 = n;
                if (n < 0) {
                    n2 = object.size();
                }
                return n2;
            }
        }, subTracks.sorted.2.INSTANCE}));
        object = new JSONArray();
        for (Object object32 : (Iterable)CollectionsKt.take((Iterable)((Iterable)object2), (int)80)) {
            boolean bl = ((HashSet)object4).contains(object32);
            object.put((Object)new JSONObject().put("code", object32).put("auto", bl));
        }
        return object;
    }

    /*
     * WARNING - Removed back jump from a try to a catch block - possible behaviour change.
     * Enabled aggressive block sorting
     * Enabled unnecessary exception pruning
     * Enabled aggressive exception aggregation
     */
    private final List<File> tikwm(String object, String charSequence, File file, Function1<? super JSONObject, Unit> function1) {
        ArrayList<Object> arrayList = new ArrayList<Object>();
        try {
            Object object2 = URLEncoder.encode((String)object, "UTF-8");
            object = new StringBuilder("https://www.tikwm.com/api/?url=");
            object = this.httpGet(((StringBuilder)object).append((String)object2).toString());
            object2 = (CharSequence)object;
            if (object2 != null && !StringsKt.isBlank((CharSequence)object2)) {
                object2 = new JSONObject((String)object);
                if (object2.optInt("code", -1) != 0) {
                    object = object2.optString("msg");
                    Intrinsics.checkNotNullExpressionValue((Object)object, (String)"optString(...)");
                    object = StringsKt.take((String)object, (int)160);
                    charSequence = new StringBuilder("tiktok api: ");
                    function1.invoke((Object)Engine.ev$default(this, "log", ((StringBuilder)charSequence).append((String)object).toString(), 0.0, 0L, null, 28, null));
                    return arrayList;
                }
                Object object3 = object2.optJSONObject("data");
                if (object3 == null) {
                    return arrayList;
                }
                object = object2 = (CharSequence)object3.optString("title");
                if (StringsKt.isBlank((CharSequence)object2)) {
                    object = "tiktok";
                }
                Object object4 = (String)object;
                object = object2 = (CharSequence)object3.optString("id");
                if (StringsKt.isBlank((CharSequence)object2)) {
                    object = String.valueOf(System.currentTimeMillis());
                }
                object = (String)object;
                Intrinsics.checkNotNull((Object)object4);
                object4 = StringsKt.take((String)this.sanitizeName((String)object4), (int)90);
                object2 = new StringBuilder();
                object = ((StringBuilder)object2).append((String)object4).append(" [").append((String)object).append("]").toString();
                if (Intrinsics.areEqual((Object)charSequence, (Object)"audio")) {
                    charSequence = object3.optString("music");
                    Intrinsics.checkNotNull((Object)charSequence);
                    if (!(StringsKt.isBlank((CharSequence)charSequence) ^ true)) return arrayList;
                    object2 = new StringBuilder();
                    object3 = new File(file, ((StringBuilder)object2).append((String)object).append(".mp3").toString());
                    if ((object = this.downloadTo((File)object3, this.fullUrl((String)charSequence), function1)) == null) return arrayList;
                    arrayList.add(object);
                    return arrayList;
                }
                object2 = object3.optString("play");
                charSequence = object3.optJSONArray("images");
                Intrinsics.checkNotNull((Object)object2);
                if (StringsKt.isBlank((CharSequence)object2) ^ true) {
                    charSequence = new StringBuilder();
                    object3 = new File(file, ((StringBuilder)charSequence).append((String)object).append(".mp4").toString());
                    if ((object = this.downloadTo((File)object3, this.fullUrl((String)object2), function1)) == null) return arrayList;
                    arrayList.add(object);
                    return arrayList;
                }
                if (charSequence == null) return arrayList;
                if (charSequence.length() <= 0) return arrayList;
                int n = charSequence.length();
                int n2 = 0;
                while (n2 < n) {
                    object2 = charSequence.optString(n2);
                    Intrinsics.checkNotNull((Object)object2);
                    if (StringsKt.isBlank((CharSequence)object2) ^ true && (object2 = this.downloadTo((File)(object4 = new File(file, ((StringBuilder)(object3 = new StringBuilder())).append((String)object).append(" ").append(n2 + 1).append(".jpg").toString())), this.fullUrl((String)object2), function1)) != null) {
                        arrayList.add(object2);
                    }
                    ++n2;
                }
                return arrayList;
            }
        }
        catch (Throwable throwable) {
            charSequence = throwable.getMessage();
            object = charSequence;
            if (charSequence == null) {
                object = throwable.toString();
            }
            function1.invoke((Object)Engine.ev$default(this, "log", "tiktok api failed: " + (String)object, 0.0, 0L, null, 28, null));
            return arrayList;
        }
        {
            function1.invoke((Object)Engine.ev$default(this, "log", "tiktok api: no answer", 0.0, 0L, null, 28, null));
            return arrayList;
        }
    }

    private final double timeSeconds(String object) {
        object = Regex.find$default((Regex)new Regex("time=(\\d+):(\\d+):(\\d+)\\.(\\d+)"), (CharSequence)((CharSequence)object), (int)0, (int)2, null);
        double d = 0.0;
        if (object == null) {
            return 0.0;
        }
        int n = Integer.parseInt((String)object.getGroupValues().get(1));
        int n2 = Integer.parseInt((String)object.getGroupValues().get(2));
        int n3 = Integer.parseInt((String)object.getGroupValues().get(3));
        object = object.getGroupValues().get(4);
        if ((object = StringsKt.toDoubleOrNull((String)("0." + object))) != null) {
            d = (Double)object;
        }
        return (double)(n * 3600 + n2 * 60 + n3) + d;
    }

    private final String titleOf(String string) {
        int n = (string = StringsKt.substringAfterLast$default((String)StringsKt.trimEnd((String)StringsKt.substringBefore$default((String)string, (char)'?', null, (int)2, null), (char[])new char[]{'/'}), (char)'/', null, (int)2, null)).length();
        if (2 > n || n >= 61) {
            string = "Download";
        }
        return string;
    }

    private final String trace(Throwable object) {
        try {
            Object object2 = new StringWriter();
            Iterator iterator = new Iterator((Writer)object2);
            ((Throwable)object).printStackTrace((PrintWriter)((Object)iterator));
            object2 = ((StringWriter)object2).toString();
            Intrinsics.checkNotNullExpressionValue((Object)object2, (String)"toString(...)");
            iterator = StringsKt.lines((CharSequence)((CharSequence)object2));
            object2 = new ArrayList();
            object2 = (Collection)object2;
            iterator = iterator.iterator();
            while (iterator.hasNext()) {
                Object t = iterator.next();
                if (!(StringsKt.isBlank((CharSequence)((String)t)) ^ true)) continue;
                object2.add(t);
            }
            object = object2 = CollectionsKt.joinToString$default((Iterable)CollectionsKt.take((Iterable)((List)object2), (int)6), (CharSequence)" | ", null, null, (int)0, null, null, (int)62, null);
        }
        catch (Throwable throwable) {
            object = ((Throwable)object).toString();
        }
        return object;
    }

    /*
     * Loose catch block
     * WARNING - void declaration
     * Enabled aggressive block sorting
     * Enabled unnecessary exception pruning
     * Enabled aggressive exception aggregation
     */
    private static final void update$lambda$84(Context object, Function1 function1) {
        Object object2;
        String string;
        Object object3;
        block19: {
            boolean bl;
            block17: {
                block18: {
                    block16: {
                        Intrinsics.checkNotNullParameter((Object)object, (String)"$ctx");
                        Intrinsics.checkNotNullParameter((Object)function1, (String)"$emit");
                        object3 = INSTANCE;
                        updating = true;
                        bl = ((Engine)object3).init((Context)object);
                        if (bl) break block16;
                        try {
                            function1.invoke((Object)Engine.ev$default((Engine)object3, "error", "Engine failed to start", 0.0, 0L, null, 28, null));
                            updating = false;
                            return;
                        }
                        catch (Throwable throwable) {}
                        break block19;
                    }
                    string = version;
                    object2 = new JSONObject();
                    object2 = object2.put("from", (Object)string);
                    try {
                        function1.invoke((Object)Engine.ev$default((Engine)object3, "engine_step", "Asking for the newest engine\u2026", 0.0, 0L, (JSONObject)object2, 12, null));
                        object3 = YoutubeDL.getInstance();
                        object2 = object.getApplicationContext();
                        Intrinsics.checkNotNullExpressionValue((Object)object2, (String)"getApplicationContext(...)");
                        object3.updateYoutubeDL((Context)object2, (YoutubeDL.UpdateChannel)YoutubeDL.UpdateChannel.STABLE.INSTANCE);
                    }
                    catch (Throwable throwable) {}
                    try {
                        object3 = object2 = YoutubeDL.getInstance().version(object.getApplicationContext());
                        if (object2 != null) break block17;
                        break block18;
                    }
                    catch (Throwable throwable) {}
                    catch (Throwable throwable) {
                        // empty catch block
                    }
                    break block19;
                }
                object3 = string;
            }
            object2 = INSTANCE;
            version = object3;
            object.getSharedPreferences("akgrab", 0).edit().putLong("lastEngineUpdate", System.currentTimeMillis()).apply();
            bl = !Intrinsics.areEqual((Object)object3, (Object)"?") && !Intrinsics.areEqual((Object)object3, (Object)string);
            object = new JSONObject();
            string = object.put("from", (Object)string).put("to", object3).put("changed", bl);
            if (bl) {
                object = new StringBuilder("Engine updated to ");
                object = ((StringBuilder)object).append((String)object3);
            } else {
                object = new StringBuilder("Engine already up to date: ");
                object = ((StringBuilder)object).append((String)object3);
            }
            function1.invoke((Object)Engine.ev$default((Engine)object2, "updated", ((StringBuilder)object).toString(), 0.0, 0L, (JSONObject)string, 12, null));
            return;
        }
        try {
            void var0_4;
            object2 = INSTANCE;
            ErrorText errorText = ErrorText.INSTANCE;
            string = var0_4.getMessage();
            object3 = string;
            if (string == null) {
                object3 = var0_4.toString();
            }
            function1.invoke((Object)Engine.ev$default((Engine)object2, "engine_error", errorText.engineUpdate((String)object3), 0.0, 0L, null, 28, null));
            return;
        }
        finally {
            updating = false;
        }
    }

    private final String videoIdOf(String string) {
        Iterator iterator = CollectionsKt.listOf((Object[])new Regex[]{new Regex("[?&]v=([A-Za-z0-9_-]{11})"), new Regex("youtu\\.be/([A-Za-z0-9_-]{11})"), new Regex("/shorts/([A-Za-z0-9_-]{11})"), new Regex("/embed/([A-Za-z0-9_-]{11})")}).iterator();
        while (iterator.hasNext()) {
            MatchResult matchResult = Regex.find$default((Regex)((Regex)iterator.next()), (CharSequence)string, (int)0, (int)2, null);
            if (matchResult == null) continue;
            return (String)matchResult.getGroupValues().get(1);
        }
        return null;
    }

    private static final Thread worker$lambda$1(Runnable runnable) {
        runnable = new Thread(runnable, "ak-engine");
        ((Thread)runnable).setDaemon(true);
        return runnable;
    }

    public final void autoUpdate(Context context) {
        Intrinsics.checkNotNullParameter((Object)context, (String)"ctx");
        worker.execute(new Engine$$ExternalSyntheticLambda6(context));
    }

    public final void boot(Context context) {
        Intrinsics.checkNotNullParameter((Object)context, (String)"ctx");
        worker.execute(new Engine$$ExternalSyntheticLambda4(context));
    }

    public final void cancel() {
        canceled = true;
        Collection<String> collection = procs.values();
        Intrinsics.checkNotNullExpressionValue(collection, (String)"<get-values>(...)");
        for (String string : (Iterable)collection) {
            Result.Companion companion;
            try {
                companion = Result.Companion;
                companion = YoutubeDL.getInstance();
                Intrinsics.checkNotNull((Object)string);
                Result.constructor-impl((Object)companion.destroyProcessById(string));
            }
            catch (Throwable throwable) {
                companion = Result.Companion;
                Result.constructor-impl((Object)ResultKt.createFailure((Throwable)throwable));
            }
        }
    }

    public final void cancelJob(String string) {
        Intrinsics.checkNotNullParameter((Object)string, (String)"jobId");
        stopped.add(string);
        string = procs.get(string);
        if (string == null) {
            return;
        }
        try {
            Object object = Result.Companion;
            object = this;
            Result.constructor-impl((Object)YoutubeDL.getInstance().destroyProcessById(string));
        }
        catch (Throwable throwable) {
            Result.Companion companion = Result.Companion;
            Result.constructor-impl((Object)ResultKt.createFailure((Throwable)throwable));
        }
    }

    public final void cancelQueue() {
        queueCanceled = true;
        this.cancel();
    }

    /*
     * Enabled aggressive block sorting
     * Enabled unnecessary exception pruning
     * Enabled aggressive exception aggregation
     */
    public final boolean deleteSaved(Context object, String object2) {
        Intrinsics.checkNotNullParameter((Object)object, (String)"ctx");
        Intrinsics.checkNotNullParameter((Object)object2, (String)"uri");
        try {
            boolean bl;
            Result.Companion companion = Result.Companion;
            Engine engine = this;
            if (StringsKt.startsWith$default((String)object2, (String)"content://", (boolean)false, (int)2, null)) {
                bl = object.getContentResolver().delete(Uri.parse((String)object2), null, null) > 0;
            } else {
                if ((object2 = Uri.parse((String)object2).getPath()) == null) {
                    return false;
                }
                Intrinsics.checkNotNull((Object)object2);
                object = new File((String)object2);
                bl = ((File)object).delete();
            }
            object = Result.constructor-impl((Object)bl);
        }
        catch (Throwable throwable) {
            object2 = Result.Companion;
            object = Result.constructor-impl((Object)ResultKt.createFailure((Throwable)throwable));
        }
        object2 = object;
        if (Result.isFailure-impl((Object)object)) {
            object2 = false;
        }
        return (Boolean)object2;
    }

    public final String download(Context context, String string, String string2, String string3, String string4, String string5, boolean bl, String string6, boolean bl2, Function1<? super JSONObject, Unit> function1) {
        Intrinsics.checkNotNullParameter((Object)context, (String)"ctx");
        Intrinsics.checkNotNullParameter((Object)string, (String)"rawUrl");
        Intrinsics.checkNotNullParameter((Object)string2, (String)"mode");
        Intrinsics.checkNotNullParameter((Object)string3, (String)"quality");
        Intrinsics.checkNotNullParameter((Object)string4, (String)"audioFormat");
        Intrinsics.checkNotNullParameter((Object)string5, (String)"bitrate");
        Intrinsics.checkNotNullParameter(function1, (String)"emit");
        String string7 = Long.toString(System.currentTimeMillis(), CharsKt.checkRadix((int)36));
        Intrinsics.checkNotNullExpressionValue((Object)string7, (String)"toString(...)");
        int n = RangesKt.random((IntRange)new IntRange(10, 99), (Random)((Random)Random.Default));
        string7 = "j" + string7 + n;
        Job job = new Job(string7, this.titleOf(string));
        ((Map)jobs).put(string7, job);
        function1.invoke((Object)Engine.ev$default(this, "job", job.getTitle(), 0.0, 0L, job.toJson(), 12, null));
        pool.execute(new Engine$$ExternalSyntheticLambda5(string7, context, string, string2, string3, string4, string5, bl, string6, bl2, function1));
        return string7;
    }

    public final void downloadQueue(Context context, List<String> list, String string, String string2, String string3, String string4, boolean bl, boolean bl2, Function1<? super JSONObject, Unit> function1, Map<String, QueuePick> map) {
        Intrinsics.checkNotNullParameter((Object)context, (String)"ctx");
        Intrinsics.checkNotNullParameter(list, (String)"urls");
        Intrinsics.checkNotNullParameter((Object)string, (String)"mode");
        Intrinsics.checkNotNullParameter((Object)string2, (String)"quality");
        Intrinsics.checkNotNullParameter((Object)string3, (String)"audioFormat");
        Intrinsics.checkNotNullParameter((Object)string4, (String)"bitrate");
        Intrinsics.checkNotNullParameter(function1, (String)"emit");
        Intrinsics.checkNotNullParameter(map, (String)"picks");
        if (list.isEmpty()) {
            return;
        }
        livePicks.clear();
        String string5 = Long.toString(System.currentTimeMillis(), CharsKt.checkRadix((int)36));
        Intrinsics.checkNotNullExpressionValue((Object)string5, (String)"toString(...)");
        int n = RangesKt.random((IntRange)new IntRange(10, 99), (Random)((Random)Random.Default));
        string5 = "q" + string5 + n;
        Job job = jobs;
        Object object = (Map)job;
        n = list.size();
        object.put(string5, new Job(string5, n + " links"));
        n = list.size();
        object = n + " links";
        job = job.get(string5);
        Intrinsics.checkNotNull((Object)job);
        function1.invoke((Object)Engine.ev$default(this, "job", (String)object, 0.0, 0L, job.toJson(), 12, null));
        pool.execute(new Engine$$ExternalSyntheticLambda3(string5, list, context, function1, map, string, string2, string3, string4, bl, bl2));
    }

    public final void extractAudio(Context context, String string, String string2, Function1<? super JSONObject, Unit> function1) {
        Intrinsics.checkNotNullParameter((Object)context, (String)"ctx");
        Intrinsics.checkNotNullParameter((Object)string, (String)"uri");
        Intrinsics.checkNotNullParameter((Object)string2, (String)"bitrate");
        Intrinsics.checkNotNullParameter(function1, (String)"emit");
        worker.execute(new Engine$$ExternalSyntheticLambda2(context, function1, string, string2));
    }

    public final String ffmpegProbeError() {
        return ffProbeError;
    }

    public final boolean getBusy() {
        return ((Map)jobs).isEmpty() ^ true;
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

    /*
     * WARNING - Removed back jump from a try to a catch block - possible behaviour change.
     * Enabled aggressive block sorting
     * Enabled unnecessary exception pruning
     * Enabled aggressive exception aggregation
     */
    public final boolean init(Context object) {
        synchronized (this) {
            Intrinsics.checkNotNullParameter((Object)object, (String)"ctx");
            boolean bl = ready;
            boolean bl2 = true;
            if (bl) {
                return true;
            }
            try {
                YoutubeDL youtubeDL = YoutubeDL.getInstance();
                Context context = object.getApplicationContext();
                Intrinsics.checkNotNullExpressionValue((Object)context, (String)"getApplicationContext(...)");
                youtubeDL.init(context);
                FFmpeg fFmpeg = FFmpeg.getInstance();
                youtubeDL = object.getApplicationContext();
                Intrinsics.checkNotNullExpressionValue((Object)youtubeDL, (String)"getApplicationContext(...)");
                fFmpeg.init((Context)youtubeDL);
            }
            catch (Throwable throwable) {
                String string = throwable.getMessage();
                object = string;
                if (string == null) {
                    object = throwable.toString();
                }
                error = object;
                Log.e((String)TAG, (String)"engine init failed", (Throwable)throwable);
                return false;
            }
            try {
                String string = YoutubeDL.getInstance().version(object.getApplicationContext());
                object = string;
                if (string == null) {
                    object = "?";
                }
            }
            catch (Throwable throwable) {
                object = "?";
            }
            {
                version = object;
                ready = true;
                error = null;
                String string = version;
                object = new StringBuilder("engine ready, yt-dlp ");
                Log.i((String)TAG, (String)((StringBuilder)object).append(string).toString());
            }
            return bl2;
        }
    }

    public final JSONArray jobsJson() {
        JSONArray jSONArray;
        JSONArray jSONArray2 = jSONArray = this.summary().optJSONArray("jobs");
        if (jSONArray == null) {
            jSONArray2 = new JSONArray();
        }
        return jSONArray2;
    }

    public final JSONArray listSaved(Context object) {
        Intrinsics.checkNotNullParameter((Object)object, (String)"ctx");
        JSONArray jSONArray = new JSONArray();
        int n = Build.VERSION.SDK_INT;
        int n2 = 0;
        if (n >= 29) {
            ArrayList arrayList = new ArrayList();
            for (Uri uri : CollectionsKt.listOf((Object[])new Uri[]{MediaStore.Video.Media.EXTERNAL_CONTENT_URI, MediaStore.Audio.Media.EXTERNAL_CONTENT_URI, MediaStore.Downloads.EXTERNAL_CONTENT_URI})) {
                Object object2;
                try {
                    object2 = Result.Companion;
                    object2 = this;
                    Intrinsics.checkNotNull((Object)uri);
                    Result.constructor-impl((Object)arrayList.addAll(this.querySaved((Context)object, uri)));
                }
                catch (Throwable throwable) {
                    object2 = Result.Companion;
                    Result.constructor-impl((Object)ResultKt.createFailure((Throwable)throwable));
                }
            }
            object = ((Iterable)CollectionsKt.take((Iterable)CollectionsKt.sortedWith((Iterable)arrayList, (Comparator)new Comparator(){

                public final int compare(T t, T t2) {
                    return ComparisonsKt.compareValues((Comparable)Long.valueOf(((SavedFile)t2).getAddedAt()), (Comparable)Long.valueOf(((SavedFile)t).getAddedAt()));
                }
            }), (int)40)).iterator();
            while (object.hasNext()) {
                jSONArray.put((Object)((SavedFile)object.next()).toJson());
            }
        } else {
            Object object3 = CollectionsKt.listOf((Object[])new String[]{Environment.DIRECTORY_MOVIES, Environment.DIRECTORY_MUSIC, Environment.DIRECTORY_DOWNLOADS});
            ArrayList<SavedFile> arrayList = new ArrayList<SavedFile>();
            Iterator iterator = object3.iterator();
            while (iterator.hasNext()) {
                File[] fileArray = new File(Environment.getExternalStoragePublicDirectory((String)((String)iterator.next())), FOLDER).listFiles();
                if (fileArray == null) continue;
                int n3 = fileArray.length;
                for (n = n2; n < n3; ++n) {
                    Object object4 = fileArray[n];
                    object3 = ((File)object4).getName();
                    Intrinsics.checkNotNullExpressionValue((Object)object3, (String)"getName(...)");
                    String string = Uri.fromFile((File)object4).toString();
                    Intrinsics.checkNotNullExpressionValue((Object)string, (String)"toString(...)");
                    String string2 = ((File)object4).getAbsolutePath();
                    Intrinsics.checkNotNullExpressionValue((Object)string2, (String)"getAbsolutePath(...)");
                    long l = ((File)object4).length();
                    long l2 = ((File)object4).lastModified();
                    History history = History.INSTANCE;
                    object4 = ((File)object4).getName();
                    Intrinsics.checkNotNullExpressionValue((Object)object4, (String)"getName(...)");
                    arrayList.add(new SavedFile((String)object3, string, string2, l, l2, history.sourceOf((Context)object, (String)object4), null, 64, null));
                    n2 = 0;
                }
            }
            object = ((Iterable)CollectionsKt.take((Iterable)CollectionsKt.sortedWith((Iterable)arrayList, (Comparator)new Comparator(){

                public final int compare(T t, T t2) {
                    return ComparisonsKt.compareValues((Comparable)Long.valueOf(((SavedFile)t2).getAddedAt()), (Comparable)Long.valueOf(((SavedFile)t).getAddedAt()));
                }
            }), (int)40)).iterator();
            while (object.hasNext()) {
                jSONArray.put((Object)((SavedFile)object.next()).toJson());
            }
        }
        return jSONArray;
    }

    public final void listSites(Context context, Function1<? super JSONObject, Unit> function1) {
        Intrinsics.checkNotNullParameter((Object)context, (String)"ctx");
        Intrinsics.checkNotNullParameter(function1, (String)"emit");
        new Thread(new Engine$$ExternalSyntheticLambda1(context, function1)).start();
    }

    public final boolean mp3Ready(Context context) {
        Intrinsics.checkNotNullParameter((Object)context, (String)"ctx");
        boolean bl = this.ffmpeg(context) != null;
        return bl;
    }

    public final String mp3Why(Context object) {
        Intrinsics.checkNotNullParameter((Object)object, (String)"ctx");
        this.ffmpeg((Context)object);
        String string = ffProbeError;
        object = string;
        if (string == null) {
            object = "";
        }
        return object;
    }

    public final void probe(Context context, String string, boolean bl, Function1<? super JSONObject, Unit> function1) {
        Intrinsics.checkNotNullParameter((Object)context, (String)"ctx");
        Intrinsics.checkNotNullParameter((Object)string, (String)"rawUrl");
        Intrinsics.checkNotNullParameter(function1, (String)"emit");
        worker.execute(new Engine$$ExternalSyntheticLambda0(context, function1, string, bl));
    }

    /*
     * Exception decompiling
     */
    public final SavedFile publish(Context var1_1, File var2_4) {
        /*
         * This method has failed to decompile.  When submitting a bug report, please provide this stack trace, and (if you hold appropriate legal rights) the relevant class file.
         * 
         * org.benf.cfr.reader.util.ConfusedCFRException: Started 2 blocks at once
         *     at org.benf.cfr.reader.bytecode.analysis.opgraph.Op04StructuredStatement.getStartingBlocks(Op04StructuredStatement.java:412)
         *     at org.benf.cfr.reader.bytecode.analysis.opgraph.Op04StructuredStatement.buildNestedBlocks(Op04StructuredStatement.java:487)
         *     at org.benf.cfr.reader.bytecode.analysis.opgraph.Op03SimpleStatement.createInitialStructuredBlock(Op03SimpleStatement.java:736)
         *     at org.benf.cfr.reader.bytecode.CodeAnalyser.getAnalysisInner(CodeAnalyser.java:850)
         *     at org.benf.cfr.reader.bytecode.CodeAnalyser.getAnalysisOrWrapFail(CodeAnalyser.java:278)
         *     at org.benf.cfr.reader.bytecode.CodeAnalyser.getAnalysis(CodeAnalyser.java:201)
         *     at org.benf.cfr.reader.entities.attributes.AttributeCode.analyse(AttributeCode.java:94)
         *     at org.benf.cfr.reader.entities.Method.analyse(Method.java:531)
         *     at org.benf.cfr.reader.entities.ClassFile.analyseMid(ClassFile.java:1055)
         *     at org.benf.cfr.reader.entities.ClassFile.analyseTop(ClassFile.java:942)
         *     at org.benf.cfr.reader.Driver.doClass(Driver.java:84)
         *     at org.benf.cfr.reader.CfrDriverImpl.analyse(CfrDriverImpl.java:78)
         *     at org.benf.cfr.reader.Main.main(Main.java:54)
         */
        throw new IllegalStateException("Decompilation failed");
    }

    public final void resumeIfPending(Context function1) {
        Intrinsics.checkNotNullParameter((Object)function1, (String)"ctx");
        List list = JobStore.INSTANCE.loadAll((Context)function1);
        if (list.isEmpty()) {
            return;
        }
        for (Object object : (Iterable)list) {
            JobStore jobStore = JobStore.INSTANCE;
            object = object.optString("jobId");
            Intrinsics.checkNotNullExpressionValue((Object)object, (String)"optString(...)");
            jobStore.remove(function1, (String)object);
        }
        function1 = ui;
        if (function1 != null) {
            function1.invoke((Object)Engine.ev$default(this, "notice", "A download was interrupted last time. Paste the link and tap Download to start it again.", 0.0, 0L, null, 28, null));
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

    public final void setQueuePick(String string, String string2, String charSequence, String charSequence2) {
        Intrinsics.checkNotNullParameter((Object)string, (String)"url");
        Intrinsics.checkNotNullParameter((Object)string2, (String)"quality");
        Intrinsics.checkNotNullParameter((Object)charSequence, (String)"formatId");
        Intrinsics.checkNotNullParameter((Object)charSequence2, (String)"mode");
        Map map = livePicks;
        CharSequence charSequence3 = charSequence;
        charSequence = charSequence3;
        if (charSequence3.length() == 0) {
            charSequence = null;
        }
        charSequence3 = charSequence;
        charSequence2 = charSequence2;
        charSequence = charSequence2;
        if (charSequence2.length() == 0) {
            charSequence = "video";
        }
        map.put(string, new QueuePick(string2, (String)charSequence3, (String)charSequence));
    }

    public final void setSink(Function1<? super JSONObject, Unit> function1) {
        sink = function1;
    }

    public final void setUi(Function1<? super JSONObject, Unit> function1) {
        ui = function1;
    }

    public final void streamUrl(Context context, String string, String string2, Function1<? super JSONObject, Unit> function1) {
        Intrinsics.checkNotNullParameter((Object)context, (String)"ctx");
        Intrinsics.checkNotNullParameter((Object)string, (String)"rawUrl");
        Intrinsics.checkNotNullParameter((Object)string2, (String)"formatId");
        Intrinsics.checkNotNullParameter(function1, (String)"emit");
        worker.execute(new Engine$$ExternalSyntheticLambda7(context, function1, string, string2));
    }

    public final JSONObject summary() {
        int n;
        int n2;
        List list = jobs.values();
        Intrinsics.checkNotNullExpressionValue(list, (String)"<get-values>(...)");
        list = CollectionsKt.toList((Iterable)list);
        JSONArray jSONArray = new JSONArray();
        Object object = list;
        JSONObject jSONObject = object.iterator();
        while (jSONObject.hasNext()) {
            jSONArray.put((Object)((Job)jSONObject.next()).toJson());
        }
        boolean bl = list.isEmpty();
        int n3 = 0;
        int n4 = 0;
        if (bl) {
            n2 = 0;
        } else {
            jSONObject = object.iterator();
            n = 0;
            while (jSONObject.hasNext()) {
                n += ((Job)jSONObject.next()).getPct();
            }
            n2 = n / list.size();
        }
        jSONObject = new JSONObject();
        if (object instanceof Collection && ((Collection)object).isEmpty()) {
            n4 = n3;
        } else {
            object = object.iterator();
            n = n4;
            while (true) {
                n4 = n;
                if (!object.hasNext()) break;
                if (!Intrinsics.areEqual((Object)((Job)object.next()).getState(), (Object)"running")) continue;
                n = n4 = n + 1;
                if (n4 >= 0) continue;
                CollectionsKt.throwCountOverflow();
                n = n4;
            }
        }
        jSONObject.put("active", n4);
        jSONObject.put("total", list.size());
        jSONObject.put("pct", n2);
        jSONObject.put("jobs", (Object)jSONArray);
        return jSONObject;
    }

    public final void update(Context context, Function1<? super JSONObject, Unit> function1) {
        Intrinsics.checkNotNullParameter((Object)context, (String)"ctx");
        Intrinsics.checkNotNullParameter(function1, (String)"emit");
        worker.execute(new Engine$$ExternalSyntheticLambda11(context, function1));
    }

    @Metadata(d1={"\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u000b\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006J\t\u0010\u000b\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\f\u001a\u00020\u0005H\u00c6\u0003J\u001d\u0010\r\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005H\u00c6\u0001J\u0013\u0010\u000e\u001a\u00020\u00052\b\u0010\u000f\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0010\u001a\u00020\u0011H\u00d6\u0001J\t\u0010\u0012\u001a\u00020\u0013H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\b\n\u0000\u001a\u0004\b\t\u0010\n\u00a8\u0006\u0014"}, d2={"Lcom/ak/grab/Engine$Cut;", "", "file", "Ljava/io/File;", "trimmed", "", "(Ljava/io/File;Z)V", "getFile", "()Ljava/io/File;", "getTrimmed", "()Z", "component1", "component2", "copy", "equals", "other", "hashCode", "", "toString", "", "app_release"}, k=1, mv={1, 9, 0}, xi=48)
    private static final class Cut {
        private final File file;
        private final boolean trimmed;

        public Cut(File file, boolean bl) {
            Intrinsics.checkNotNullParameter((Object)file, (String)"file");
            this.file = file;
            this.trimmed = bl;
        }

        public static /* synthetic */ Cut copy$default(Cut cut, File file, boolean bl, int n, Object object) {
            if ((n & 1) != 0) {
                file = cut.file;
            }
            if ((n & 2) != 0) {
                bl = cut.trimmed;
            }
            return cut.copy(file, bl);
        }

        public final File component1() {
            return this.file;
        }

        public final boolean component2() {
            return this.trimmed;
        }

        public final Cut copy(File file, boolean bl) {
            Intrinsics.checkNotNullParameter((Object)file, (String)"file");
            return new Cut(file, bl);
        }

        public boolean equals(Object object) {
            if (this == object) {
                return true;
            }
            if (!(object instanceof Cut)) {
                return false;
            }
            object = (Cut)object;
            if (!Intrinsics.areEqual((Object)this.file, (Object)((Cut)object).file)) {
                return false;
            }
            return this.trimmed == ((Cut)object).trimmed;
        }

        public final File getFile() {
            return this.file;
        }

        public final boolean getTrimmed() {
            return this.trimmed;
        }

        public int hashCode() {
            return this.file.hashCode() * 31 + Boolean.hashCode(this.trimmed);
        }

        public String toString() {
            File file = this.file;
            boolean bl = this.trimmed;
            return "Cut(file=" + file + ", trimmed=" + bl + ")";
        }
    }

    @Metadata(d1={"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\f\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0002\u0010\u0007J\t\u0010\f\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\r\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000e\u001a\u00020\u0006H\u00c6\u0003J'\u0010\u000f\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0006H\u00c6\u0001J\u0013\u0010\u0010\u001a\u00020\u00062\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0012\u001a\u00020\u0013H\u00d6\u0001J\t\u0010\u0014\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\bR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\n\u00a8\u0006\u0015"}, d2={"Lcom/ak/grab/Engine$Direct;", "", "url", "", "title", "isVideo", "", "(Ljava/lang/String;Ljava/lang/String;Z)V", "()Z", "getTitle", "()Ljava/lang/String;", "getUrl", "component1", "component2", "component3", "copy", "equals", "other", "hashCode", "", "toString", "app_release"}, k=1, mv={1, 9, 0}, xi=48)
    private static final class Direct {
        private final boolean isVideo;
        private final String title;
        private final String url;

        public Direct(String string, String string2, boolean bl) {
            Intrinsics.checkNotNullParameter((Object)string, (String)"url");
            Intrinsics.checkNotNullParameter((Object)string2, (String)"title");
            this.url = string;
            this.title = string2;
            this.isVideo = bl;
        }

        public static /* synthetic */ Direct copy$default(Direct direct, String string, String string2, boolean bl, int n, Object object) {
            if ((n & 1) != 0) {
                string = direct.url;
            }
            if ((n & 2) != 0) {
                string2 = direct.title;
            }
            if ((n & 4) != 0) {
                bl = direct.isVideo;
            }
            return direct.copy(string, string2, bl);
        }

        public final String component1() {
            return this.url;
        }

        public final String component2() {
            return this.title;
        }

        public final boolean component3() {
            return this.isVideo;
        }

        public final Direct copy(String string, String string2, boolean bl) {
            Intrinsics.checkNotNullParameter((Object)string, (String)"url");
            Intrinsics.checkNotNullParameter((Object)string2, (String)"title");
            return new Direct(string, string2, bl);
        }

        public boolean equals(Object object) {
            if (this == object) {
                return true;
            }
            if (!(object instanceof Direct)) {
                return false;
            }
            object = (Direct)object;
            if (!Intrinsics.areEqual((Object)this.url, (Object)((Direct)object).url)) {
                return false;
            }
            if (!Intrinsics.areEqual((Object)this.title, (Object)((Direct)object).title)) {
                return false;
            }
            return this.isVideo == ((Direct)object).isVideo;
        }

        public final String getTitle() {
            return this.title;
        }

        public final String getUrl() {
            return this.url;
        }

        public int hashCode() {
            return (this.url.hashCode() * 31 + this.title.hashCode()) * 31 + Boolean.hashCode(this.isVideo);
        }

        public final boolean isVideo() {
            return this.isVideo;
        }

        public String toString() {
            String string = this.url;
            String string2 = this.title;
            boolean bl = this.isVideo;
            return "Direct(url=" + string + ", title=" + string2 + ", isVideo=" + bl + ")";
        }
    }

    @Metadata(d1={"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\b\u0002\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0005R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\b\n\u0000\u001a\u0004\b\b\u0010\u0007\u00a8\u0006\t"}, d2={"Lcom/ak/grab/Engine$Ffmpeg;", "", "exe", "Ljava/io/File;", "libDir", "(Ljava/io/File;Ljava/io/File;)V", "getExe", "()Ljava/io/File;", "getLibDir", "app_release"}, k=1, mv={1, 9, 0}, xi=48)
    private static final class Ffmpeg {
        private final File exe;
        private final File libDir;

        public Ffmpeg(File file, File file2) {
            Intrinsics.checkNotNullParameter((Object)file, (String)"exe");
            this.exe = file;
            this.libDir = file2;
        }

        public final File getExe() {
            return this.exe;
        }

        public final File getLibDir() {
            return this.libDir;
        }
    }

    @Metadata(d1={"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0006J\t\u0010\u000b\u001a\u00020\u0003H\u00c6\u0003J\u000b\u0010\f\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\t\u0010\r\u001a\u00020\u0003H\u00c6\u0003J)\u0010\u000e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0012\u001a\u00020\u0013H\u00d6\u0001J\t\u0010\u0014\u001a\u00020\u0003H\u00d6\u0001R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\b\n\u0000\u001a\u0004\b\t\u0010\bR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\b\n\u0000\u001a\u0004\b\n\u0010\b\u00a8\u0006\u0015"}, d2={"Lcom/ak/grab/Engine$QueuePick;", "", "quality", "", "formatId", "mode", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getFormatId", "()Ljava/lang/String;", "getMode", "getQuality", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k=1, mv={1, 9, 0}, xi=48)
    public static final class QueuePick {
        private final String formatId;
        private final String mode;
        private final String quality;

        public QueuePick(String string, String string2, String string3) {
            Intrinsics.checkNotNullParameter((Object)string, (String)"quality");
            Intrinsics.checkNotNullParameter((Object)string3, (String)"mode");
            this.quality = string;
            this.formatId = string2;
            this.mode = string3;
        }

        public static /* synthetic */ QueuePick copy$default(QueuePick queuePick, String string, String string2, String string3, int n, Object object) {
            if ((n & 1) != 0) {
                string = queuePick.quality;
            }
            if ((n & 2) != 0) {
                string2 = queuePick.formatId;
            }
            if ((n & 4) != 0) {
                string3 = queuePick.mode;
            }
            return queuePick.copy(string, string2, string3);
        }

        public final String component1() {
            return this.quality;
        }

        public final String component2() {
            return this.formatId;
        }

        public final String component3() {
            return this.mode;
        }

        public final QueuePick copy(String string, String string2, String string3) {
            Intrinsics.checkNotNullParameter((Object)string, (String)"quality");
            Intrinsics.checkNotNullParameter((Object)string3, (String)"mode");
            return new QueuePick(string, string2, string3);
        }

        public boolean equals(Object object) {
            if (this == object) {
                return true;
            }
            if (!(object instanceof QueuePick)) {
                return false;
            }
            object = (QueuePick)object;
            if (!Intrinsics.areEqual((Object)this.quality, (Object)((QueuePick)object).quality)) {
                return false;
            }
            if (!Intrinsics.areEqual((Object)this.formatId, (Object)((QueuePick)object).formatId)) {
                return false;
            }
            return Intrinsics.areEqual((Object)this.mode, (Object)((QueuePick)object).mode);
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
            int n = this.quality.hashCode();
            String string = this.formatId;
            int n2 = string == null ? 0 : string.hashCode();
            return (n * 31 + n2) * 31 + this.mode.hashCode();
        }

        public String toString() {
            String string = this.quality;
            String string2 = this.formatId;
            String string3 = this.mode;
            return "QueuePick(quality=" + string + ", formatId=" + string2 + ", mode=" + string3 + ")";
        }
    }

    @Metadata(d1={"\u0000!\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u000f\n\u0002\u0010\b\n\u0002\b\u0002*\u0001\u0000\b\u008a\b\u0018\u00002\u00020\u0001B\u001f\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0007J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\t\u0010\u000e\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u000f\u001a\u00020\u0005H\u00c6\u0003J.\u0010\u0010\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u0005H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0011J\u0013\u0010\u0012\u001a\u00020\u00052\b\u0010\u0013\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0014\u001a\u00020\u0015H\u00d6\u0001J\t\u0010\u0016\u001a\u00020\u0003H\u00d6\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\b\n\u0000\u001a\u0004\b\f\u0010\u000b\u00a8\u0006\u0017"}, d2={"com/ak/grab/Engine$probe$1$Try", "", "client", "", "lenient", "", "flat", "(Ljava/lang/String;ZZ)V", "getClient", "()Ljava/lang/String;", "getFlat", "()Z", "getLenient", "component1", "component2", "component3", "copy", "(Ljava/lang/String;ZZ)Lcom/ak/grab/Engine$probe$1$Try;", "equals", "other", "hashCode", "", "toString", "app_release"}, k=1, mv={1, 9, 0}, xi=48)
    public static final class probe$1$Try {
        private final String client;
        private final boolean flat;
        private final boolean lenient;

        public probe$1$Try(String string, boolean bl, boolean bl2) {
            this.client = string;
            this.lenient = bl;
            this.flat = bl2;
        }

        public static /* synthetic */ probe$1$Try copy$default(probe$1$Try probe$1$Try2, String string, boolean bl, boolean bl2, int n, Object object) {
            if ((n & 1) != 0) {
                string = probe$1$Try2.client;
            }
            if ((n & 2) != 0) {
                bl = probe$1$Try2.lenient;
            }
            if ((n & 4) != 0) {
                bl2 = probe$1$Try2.flat;
            }
            return probe$1$Try2.copy(string, bl, bl2);
        }

        public final String component1() {
            return this.client;
        }

        public final boolean component2() {
            return this.lenient;
        }

        public final boolean component3() {
            return this.flat;
        }

        public final probe$1$Try copy(String string, boolean bl, boolean bl2) {
            return new probe$1$Try(string, bl, bl2);
        }

        public boolean equals(Object object) {
            if (this == object) {
                return true;
            }
            if (!(object instanceof probe$1$Try)) {
                return false;
            }
            object = (probe$1$Try)object;
            if (!Intrinsics.areEqual((Object)this.client, (Object)((probe$1$Try)object).client)) {
                return false;
            }
            if (this.lenient != ((probe$1$Try)object).lenient) {
                return false;
            }
            return this.flat == ((probe$1$Try)object).flat;
        }

        public final String getClient() {
            return this.client;
        }

        public final boolean getFlat() {
            return this.flat;
        }

        public final boolean getLenient() {
            return this.lenient;
        }

        public int hashCode() {
            String string = this.client;
            int n = string == null ? 0 : string.hashCode();
            return (n * 31 + Boolean.hashCode(this.lenient)) * 31 + Boolean.hashCode(this.flat);
        }

        public String toString() {
            String string = this.client;
            boolean bl = this.lenient;
            boolean bl2 = this.flat;
            return "Try(client=" + string + ", lenient=" + bl + ", flat=" + bl2 + ")";
        }
    }
}
