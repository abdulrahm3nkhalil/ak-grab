package com.ak.grab;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: Engine.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000!\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u000f\n\u0002\u0010\b\n\u0002\b\u0002*\u0001\u0000\b\u008a\b\u0018\u00002\u00020\u0001B\u001f\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005¢\u0006\u0002\u0010\u0007J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010\u000e\u001a\u00020\u0005HÆ\u0003J\t\u0010\u000f\u001a\u00020\u0005HÆ\u0003J.\u0010\u0010\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u0005HÆ\u0001¢\u0006\u0002\u0010\u0011J\u0013\u0010\u0012\u001a\u00020\u00052\b\u0010\u0013\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0014\u001a\u00020\u0015HÖ\u0001J\t\u0010\u0016\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0006\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\u000b¨\u0006\u0017"}, d2 = {"com/ak/grab/Engine$probe$1$Try", "", "client", "", "lenient", "", "flat", "(Ljava/lang/String;ZZ)V", "getClient", "()Ljava/lang/String;", "getFlat", "()Z", "getLenient", "component1", "component2", "component3", "copy", "(Ljava/lang/String;ZZ)Lcom/ak/grab/Engine$probe$1$Try;", "equals", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final /* data */ class Engine$probe$1$Try {
    private final String client;
    private final boolean flat;
    private final boolean lenient;

    public Engine$probe$1$Try(String str, boolean z, boolean z2) {
        this.client = str;
        this.lenient = z;
        this.flat = z2;
    }

    public static /* synthetic */ Engine$probe$1$Try copy$default(Engine$probe$1$Try engine$probe$1$Try, String str, boolean z, boolean z2, int i, Object obj) {
        if ((i & 1) != 0) {
            str = engine$probe$1$Try.client;
        }
        if ((i & 2) != 0) {
            z = engine$probe$1$Try.lenient;
        }
        if ((i & 4) != 0) {
            z2 = engine$probe$1$Try.flat;
        }
        return engine$probe$1$Try.copy(str, z, z2);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getClient() {
        return this.client;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final boolean getLenient() {
        return this.lenient;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final boolean getFlat() {
        return this.flat;
    }

    public final Engine$probe$1$Try copy(String client, boolean lenient, boolean flat) {
        return new Engine$probe$1$Try(client, lenient, flat);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof Engine$probe$1$Try)) {
            return false;
        }
        Engine$probe$1$Try engine$probe$1$Try = (Engine$probe$1$Try) other;
        return Intrinsics.areEqual(this.client, engine$probe$1$Try.client) && this.lenient == engine$probe$1$Try.lenient && this.flat == engine$probe$1$Try.flat;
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
        String str = this.client;
        return ((((str == null ? 0 : str.hashCode()) * 31) + Boolean.hashCode(this.lenient)) * 31) + Boolean.hashCode(this.flat);
    }

    public String toString() {
        return "Try(client=" + this.client + ", lenient=" + this.lenient + ", flat=" + this.flat + ")";
    }
}
