package com.ak.grab;

import android.app.Activity;
import android.app.PictureInPictureParams;
import android.content.Context;
import android.content.Intent;
import android.media.MediaPlayer;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.util.Rational;
import android.view.View;
import android.widget.Button;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.VideoView;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: PlayerActivity.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000H\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\t\u0018\u0000 \u001e2\u00020\u0001:\u0001\u001eB\u0005¢\u0006\u0002\u0010\u0002J\u0010\u0010\u000f\u001a\u00020\f2\u0006\u0010\u0010\u001a\u00020\u0011H\u0002J\b\u0010\u0012\u001a\u00020\u0013H\u0002J\u0012\u0010\u0014\u001a\u00020\u00132\b\u0010\u0015\u001a\u0004\u0018\u00010\u0016H\u0014J\b\u0010\u0017\u001a\u00020\u0013H\u0014J\b\u0010\u0018\u001a\u00020\u0013H\u0014J\b\u0010\u0019\u001a\u00020\u0013H\u0014J\b\u0010\u001a\u001a\u00020\u0013H\u0002J\b\u0010\u001b\u001a\u00020\u0013H\u0002J\u0010\u0010\u001c\u001a\u00020\f2\u0006\u0010\u001d\u001a\u00020\u0011H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\bX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\fX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082.¢\u0006\u0002\n\u0000¨\u0006\u001f"}, d2 = {"Lcom/ak/grab/PlayerActivity;", "Landroid/app/Activity;", "()V", "play", "Landroid/widget/Button;", "restoring", "", "seek", "Landroid/widget/SeekBar;", "time", "Landroid/widget/TextView;", "uri", "", "video", "Landroid/widget/VideoView;", "clock", "ms", "", "enterPip", "", "onCreate", "savedInstanceState", "Landroid/os/Bundle;", "onDestroy", "onPause", "onUserLeaveHint", "paintTime", "tick", "two", "v", "Companion", "app_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class PlayerActivity extends Activity {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private static final String PREFS = "akgrab.playpos";
    private Button play;
    private boolean restoring;
    private SeekBar seek;
    private TextView time;
    private String uri = "";
    private VideoView video;

    /* JADX INFO: compiled from: PlayerActivity.kt */
    @Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u001e\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\u00042\u0006\u0010\n\u001a\u00020\u0004J\u0016\u0010\u000b\u001a\u00020\f2\u0006\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\u0004J\u001e\u0010\r\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\u00042\u0006\u0010\u000e\u001a\u00020\u000fR\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000¨\u0006\u0010"}, d2 = {"Lcom/ak/grab/PlayerActivity$Companion;", "", "()V", "PREFS", "", "open", "", "ctx", "Landroid/content/Context;", "uri", "name", "positionOf", "", "remember", "ms", "", "app_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        public final void open(Context ctx, String uri, String name) {
            Intrinsics.checkNotNullParameter(ctx, "ctx");
            Intrinsics.checkNotNullParameter(uri, "uri");
            Intrinsics.checkNotNullParameter(name, "name");
            Intent intent = new Intent(ctx, (Class<?>) PlayerActivity.class);
            intent.putExtra("uri", uri);
            intent.putExtra("name", name);
            if (!(ctx instanceof Activity)) {
                intent.addFlags(268435456);
            }
            ctx.startActivity(intent);
        }

        public final long positionOf(Context ctx, String uri) {
            Intrinsics.checkNotNullParameter(ctx, "ctx");
            Intrinsics.checkNotNullParameter(uri, "uri");
            return ctx.getSharedPreferences(PlayerActivity.PREFS, 0).getLong(StringsKt.takeLast(uri, 120), 0L);
        }

        public final void remember(Context ctx, String uri, int ms) {
            Intrinsics.checkNotNullParameter(ctx, "ctx");
            Intrinsics.checkNotNullParameter(uri, "uri");
            if (StringsKt.isBlank(uri) || ms <= 0) {
                return;
            }
            ctx.getSharedPreferences(PlayerActivity.PREFS, 0).edit().putLong(StringsKt.takeLast(uri, 120), ms).apply();
        }
    }

    private final String clock(int ms) {
        String strTwo;
        StringBuilder sbAppend;
        int i = ms / 1000;
        int i2 = i / 3600;
        int i3 = (i % 3600) / 60;
        int i4 = i % 60;
        if (i2 > 0) {
            String strTwo2 = two(i3);
            strTwo = two(i4);
            sbAppend = new StringBuilder().append(i2).append(":").append(strTwo2);
        } else {
            strTwo = two(i4);
            sbAppend = new StringBuilder().append(i3);
        }
        return sbAppend.append(":").append(strTwo).toString();
    }

    private final void enterPip() {
        if (Build.VERSION.SDK_INT < 26) {
            return;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            PlayerActivity playerActivity = this;
            Result.m49constructorimpl(Boolean.valueOf(enterPictureInPictureMode(new PictureInPictureParams.Builder().setAspectRatio(new Rational(16, 9)).build())));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m49constructorimpl(ResultKt.createFailure(th));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$0(PlayerActivity this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.finish();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$3$lambda$1(PlayerActivity this_runCatching, MediaPlayer mediaPlayer) {
        Intrinsics.checkNotNullParameter(this_runCatching, "$this_runCatching");
        mediaPlayer.setLooping(false);
        long jPositionOf = INSTANCE.positionOf(this_runCatching, this_runCatching.uri);
        SeekBar seekBar = null;
        if (jPositionOf > 1500 && jPositionOf < mediaPlayer.getDuration() - 3000) {
            this_runCatching.restoring = true;
            VideoView videoView = this_runCatching.video;
            if (videoView == null) {
                Intrinsics.throwUninitializedPropertyAccessException("video");
                videoView = null;
            }
            videoView.seekTo((int) jPositionOf);
        }
        SeekBar seekBar2 = this_runCatching.seek;
        if (seekBar2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("seek");
        } else {
            seekBar = seekBar2;
        }
        seekBar.setMax(mediaPlayer.getDuration());
        this_runCatching.paintTime();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$3$lambda$2(PlayerActivity this_runCatching, MediaPlayer mediaPlayer) {
        Intrinsics.checkNotNullParameter(this_runCatching, "$this_runCatching");
        Button button = this_runCatching.play;
        if (button == null) {
            Intrinsics.throwUninitializedPropertyAccessException("play");
            button = null;
        }
        button.setText("PLAY");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$4(PlayerActivity this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        VideoView videoView = this$0.video;
        Button button = null;
        if (videoView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("video");
            videoView = null;
        }
        if (videoView.isPlaying()) {
            VideoView videoView2 = this$0.video;
            if (videoView2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("video");
                videoView2 = null;
            }
            videoView2.pause();
            Button button2 = this$0.play;
            if (button2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("play");
            } else {
                button = button2;
            }
            button.setText("PLAY");
            return;
        }
        VideoView videoView3 = this$0.video;
        if (videoView3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("video");
            videoView3 = null;
        }
        videoView3.start();
        Button button3 = this$0.play;
        if (button3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("play");
        } else {
            button = button3;
        }
        button.setText("PAUSE");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$5(PlayerActivity this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.enterPip();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void paintTime() {
        VideoView videoView = this.video;
        SeekBar seekBar = null;
        if (videoView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("video");
            videoView = null;
        }
        int currentPosition = videoView.getCurrentPosition();
        VideoView videoView2 = this.video;
        if (videoView2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("video");
            videoView2 = null;
        }
        int iCoerceAtLeast = RangesKt.coerceAtLeast(videoView2.getDuration(), 0);
        TextView textView = this.time;
        if (textView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("time");
            textView = null;
        }
        textView.setText(clock(currentPosition) + " / " + clock(iCoerceAtLeast));
        if (!this.restoring || iCoerceAtLeast > 0) {
            SeekBar seekBar2 = this.seek;
            if (seekBar2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("seek");
            } else {
                seekBar = seekBar2;
            }
            seekBar.setProgress(currentPosition);
        }
    }

    private final void tick() {
        try {
            Result.Companion companion = Result.INSTANCE;
            PlayerActivity playerActivity = this;
            paintTime();
            Result.m49constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m49constructorimpl(ResultKt.createFailure(th));
        }
        VideoView videoView = this.video;
        if (videoView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("video");
            videoView = null;
        }
        videoView.postDelayed(new Runnable() { // from class: com.ak.grab.PlayerActivity$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                PlayerActivity.tick$lambda$7(this.f$0);
            }
        }, 500L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void tick$lambda$7(PlayerActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        if (this$0.isFinishing()) {
            return;
        }
        this$0.tick();
    }

    private final String two(int v) {
        return v < 10 ? "0" + v : String.valueOf(v);
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_player);
        String stringExtra = getIntent().getStringExtra("uri");
        if (stringExtra == null) {
            stringExtra = "";
        }
        this.uri = stringExtra;
        String stringExtra2 = getIntent().getStringExtra("name");
        if (stringExtra2 == null) {
            stringExtra2 = Folders.APP;
        }
        if (StringsKt.isBlank(this.uri)) {
            finish();
            return;
        }
        View viewFindViewById = findViewById(R.id.video);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById, "findViewById(...)");
        this.video = (VideoView) viewFindViewById;
        View viewFindViewById2 = findViewById(R.id.playerSeek);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById2, "findViewById(...)");
        this.seek = (SeekBar) viewFindViewById2;
        View viewFindViewById3 = findViewById(R.id.playerTime);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById3, "findViewById(...)");
        this.time = (TextView) viewFindViewById3;
        View viewFindViewById4 = findViewById(R.id.playerPlay);
        Intrinsics.checkNotNullExpressionValue(viewFindViewById4, "findViewById(...)");
        this.play = (Button) viewFindViewById4;
        ((TextView) findViewById(R.id.playerTitle)).setText(stringExtra2);
        ((Button) findViewById(R.id.playerClose)).setOnClickListener(new View.OnClickListener() { // from class: com.ak.grab.PlayerActivity$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                PlayerActivity.onCreate$lambda$0(this.f$0, view);
            }
        });
        SeekBar seekBar = null;
        try {
            Result.Companion companion = Result.INSTANCE;
            PlayerActivity playerActivity = this;
            VideoView videoView = this.video;
            if (videoView == null) {
                Intrinsics.throwUninitializedPropertyAccessException("video");
                videoView = null;
            }
            videoView.setVideoURI(Uri.parse(this.uri));
            VideoView videoView2 = this.video;
            if (videoView2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("video");
                videoView2 = null;
            }
            videoView2.setOnPreparedListener(new MediaPlayer.OnPreparedListener() { // from class: com.ak.grab.PlayerActivity$$ExternalSyntheticLambda2
                @Override // android.media.MediaPlayer.OnPreparedListener
                public final void onPrepared(MediaPlayer mediaPlayer) {
                    PlayerActivity.onCreate$lambda$3$lambda$1(this.f$0, mediaPlayer);
                }
            });
            VideoView videoView3 = this.video;
            if (videoView3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("video");
                videoView3 = null;
            }
            videoView3.setOnCompletionListener(new MediaPlayer.OnCompletionListener() { // from class: com.ak.grab.PlayerActivity$$ExternalSyntheticLambda3
                @Override // android.media.MediaPlayer.OnCompletionListener
                public final void onCompletion(MediaPlayer mediaPlayer) {
                    PlayerActivity.onCreate$lambda$3$lambda$2(this.f$0, mediaPlayer);
                }
            });
            VideoView videoView4 = this.video;
            if (videoView4 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("video");
                videoView4 = null;
            }
            videoView4.start();
            Result.m49constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m49constructorimpl(ResultKt.createFailure(th));
        }
        Button button = this.play;
        if (button == null) {
            Intrinsics.throwUninitializedPropertyAccessException("play");
            button = null;
        }
        button.setOnClickListener(new View.OnClickListener() { // from class: com.ak.grab.PlayerActivity$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                PlayerActivity.onCreate$lambda$4(this.f$0, view);
            }
        });
        SeekBar seekBar2 = this.seek;
        if (seekBar2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("seek");
        } else {
            seekBar = seekBar2;
        }
        seekBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: com.ak.grab.PlayerActivity.onCreate.4
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar sb, int progress, boolean fromUser) {
                if (fromUser) {
                    PlayerActivity.this.paintTime();
                }
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar sb) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar sb) {
                if (sb != null) {
                    VideoView videoView5 = PlayerActivity.this.video;
                    if (videoView5 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("video");
                        videoView5 = null;
                    }
                    videoView5.seekTo(sb.getProgress());
                    PlayerActivity.this.paintTime();
                }
            }
        });
        ((Button) findViewById(R.id.playerPip)).setOnClickListener(new View.OnClickListener() { // from class: com.ak.grab.PlayerActivity$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                PlayerActivity.onCreate$lambda$5(this.f$0, view);
            }
        });
        if (Build.VERSION.SDK_INT < 26) {
            ((Button) findViewById(R.id.playerPip)).setVisibility(8);
        }
        tick();
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        try {
            Result.Companion companion = Result.INSTANCE;
            PlayerActivity playerActivity = this;
            VideoView videoView = this.video;
            if (videoView == null) {
                Intrinsics.throwUninitializedPropertyAccessException("video");
                videoView = null;
            }
            videoView.stopPlayback();
            Result.m49constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m49constructorimpl(ResultKt.createFailure(th));
        }
        super.onDestroy();
    }

    @Override // android.app.Activity
    protected void onPause() {
        Companion companion = INSTANCE;
        PlayerActivity playerActivity = this;
        String str = this.uri;
        VideoView videoView = this.video;
        if (videoView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("video");
            videoView = null;
        }
        companion.remember(playerActivity, str, videoView.getCurrentPosition());
        super.onPause();
    }

    @Override // android.app.Activity
    protected void onUserLeaveHint() {
        super.onUserLeaveHint();
        VideoView videoView = this.video;
        if (videoView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("video");
            videoView = null;
        }
        if (videoView.isPlaying()) {
            enterPip();
        }
    }
}
