.class public final Lcom/ak/grab/Engine;
.super Ljava/lang/Object;
.source "Engine.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ak/grab/Engine$Cut;,
        Lcom/ak/grab/Engine$Direct;,
        Lcom/ak/grab/Engine$Ffmpeg;,
        Lcom/ak/grab/Engine$QueuePick;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nEngine.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Engine.kt\ncom/ak/grab/Engine\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 5 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n*L\n1#1,1917:1\n1855#2,2:1918\n1774#2,4:1921\n1855#2,2:1925\n1855#2,2:1927\n2624#2,3:1929\n2624#2,3:1932\n1549#2:1935\n1620#2,3:1936\n766#2:1939\n857#2,2:1940\n1855#2,2:1942\n766#2:1944\n857#2,2:1945\n1855#2,2:1949\n1747#2,3:1951\n1045#2:1956\n766#2:1960\n857#2,2:1961\n1963#2,14:1963\n1054#2:1977\n1855#2,2:1978\n1054#2:1982\n1855#2,2:1983\n288#2,2:1985\n1864#2,3:1995\n1549#2:1998\n1620#2,3:1999\n766#2:2002\n857#2,2:2003\n1855#2,2:2005\n1549#2:2007\n1620#2,3:2008\n288#2,2:2011\n1549#2:2013\n1620#2,3:2014\n766#2:2017\n857#2,2:2018\n1#3:1920\n13309#4,2:1947\n3792#4:1957\n4307#4,2:1958\n13309#4,2:1980\n12474#4,2:1990\n1313#5,2:1954\n179#5,2:1987\n179#5:1989\n180#5:1992\n1313#5,2:1993\n*S KotlinDebug\n*F\n+ 1 Engine.kt\ncom/ak/grab/Engine\n*L\n146#1:1918,2\n149#1:1921,4\n211#1:1925,2\n229#1:1927,2\n421#1:1929,3\n437#1:1932,3\n467#1:1935\n467#1:1936,3\n467#1:1939\n467#1:1940,2\n512#1:1942,2\n712#1:1944\n712#1:1945,2\n1061#1:1949,2\n1241#1:1951,3\n1288#1:1956\n1299#1:1960\n1299#1:1961,2\n1300#1:1963,14\n1399#1:1977\n1399#1:1978,2\n1418#1:1982\n1418#1:1983,2\n1700#1:1985,2\n600#1:1995,3\n682#1:1998\n682#1:1999,3\n683#1:2002\n683#1:2003,2\n690#1:2005,2\n831#1:2007\n831#1:2008,3\n831#1:2011,2\n930#1:2013\n930#1:2014,3\n931#1:2017\n931#1:2018,2\n1044#1:1947,2\n1298#1:1957\n1298#1:1958,2\n1409#1:1980,2\n1743#1:1990,2\n1281#1:1954,2\n1702#1:1987,2\n1743#1:1989\n1743#1:1992\n1778#1:1993,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00e6\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010#\n\u0002\u0010\"\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0010 \n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0010$\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010\u0006\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u0015\n\u0002\u0018\u0002\n\u0002\u0008\u0011\n\u0002\u0010\u0003\n\u0002\u0008\u0007\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0008\u00c8\u0001\u00c9\u0001\u00ca\u0001\u00cb\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010G\u001a\u00020!2\u0006\u0010H\u001a\u00020IJ\u000e\u0010J\u001a\u00020!2\u0006\u0010H\u001a\u00020IJ\u0010\u0010K\u001a\u00020L2\u0006\u0010M\u001a\u00020 H\u0002J\u008c\u0001\u0010N\u001a\u00020O2\u0006\u0010P\u001a\u00020I2\u0006\u0010Q\u001a\u00020\u00042\u0006\u0010R\u001a\u00020\u00042\u0006\u0010S\u001a\u00020\u00042\u0006\u0010T\u001a\u00020\u00042\u0006\u0010U\u001a\u00020\u00042\u0006\u0010V\u001a\u00020\u000c2\u0008\u0010W\u001a\u0004\u0018\u00010\u00042\u0006\u0010X\u001a\u00020\u000c2\u0008\u0010Y\u001a\u0004\u0018\u00010\u00042\u0008\u0010Z\u001a\u0004\u0018\u00010\u00042\u0008\u0010[\u001a\u0004\u0018\u00010\u00042\u0006\u0010\\\u001a\u00020]2\u0006\u0010^\u001a\u00020\u000c2\n\u0008\u0002\u0010_\u001a\u0004\u0018\u00010\u0004H\u0002J\u0006\u0010`\u001a\u00020!J\u000e\u0010a\u001a\u00020!2\u0006\u0010b\u001a\u00020\u0004J\u0006\u0010c\u001a\u00020!J\u0010\u0010d\u001a\u00020!2\u0006\u0010e\u001a\u00020]H\u0002J(\u0010f\u001a\u0008\u0012\u0004\u0012\u00020]0g2\u0006\u0010\\\u001a\u00020]2\u0008\u0010h\u001a\u0004\u0018\u00010\u00042\u0006\u0010i\u001a\u00020jH\u0002J\u0010\u0010k\u001a\u00020l2\u0006\u0010m\u001a\u00020\u0004H\u0002J\u0016\u0010n\u001a\u00020\u000c2\u0006\u0010H\u001a\u00020I2\u0006\u0010o\u001a\u00020\u0004Jn\u0010p\u001a\u00020\u00042\u0006\u0010H\u001a\u00020I2\u0006\u0010q\u001a\u00020\u00042\u0006\u0010R\u001a\u00020\u00042\u0006\u0010S\u001a\u00020\u00042\u0008\u0008\u0002\u0010T\u001a\u00020\u00042\u0008\u0008\u0002\u0010U\u001a\u00020\u00042\u0008\u0008\u0002\u0010V\u001a\u00020\u000c2\n\u0008\u0002\u0010_\u001a\u0004\u0018\u00010\u00042\u0008\u0008\u0002\u0010^\u001a\u00020\u000c2\u0012\u0010r\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!0\u001fJn\u0010s\u001a\u00020!2\u0006\u0010H\u001a\u00020I2\u0006\u0010b\u001a\u00020\u00042\u0006\u0010q\u001a\u00020\u00042\u0006\u0010R\u001a\u00020\u00042\u0006\u0010S\u001a\u00020\u00042\u0006\u0010T\u001a\u00020\u00042\u0006\u0010U\u001a\u00020\u00042\u0006\u0010V\u001a\u00020\u000c2\u0008\u0010_\u001a\u0004\u0018\u00010\u00042\u0006\u0010^\u001a\u00020\u000c2\u0012\u0010r\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!0\u001fH\u0002Jv\u0010t\u001a\u00020!2\u0006\u0010H\u001a\u00020I2\u000c\u0010u\u001a\u0008\u0012\u0004\u0012\u00020\u00040g2\u0006\u0010R\u001a\u00020\u00042\u0006\u0010S\u001a\u00020\u00042\u0006\u0010T\u001a\u00020\u00042\u0006\u0010U\u001a\u00020\u00042\u0006\u0010V\u001a\u00020\u000c2\u0006\u0010^\u001a\u00020\u000c2\u0012\u0010r\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!0\u001f2\u0014\u0008\u0002\u0010v\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u001d0wJ.\u0010x\u001a\u0004\u0018\u00010]2\u0006\u0010y\u001a\u00020]2\u0006\u0010z\u001a\u00020\u00042\u0012\u0010{\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!0\u001fH\u0002J=\u0010|\u001a\u00020}2\u0006\u0010P\u001a\u00020I2\u0006\u0010~\u001a\u00020]2\u0006\u0010\u007f\u001a\u00020\u00062\u0007\u0010\u0080\u0001\u001a\u00020\u00062\u0012\u0010{\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!0\u001fH\u0002J\u0013\u0010\u0081\u0001\u001a\u0004\u0018\u00010]2\u0006\u0010P\u001a\u00020IH\u0002JA\u0010\u0082\u0001\u001a\u00020 2\u0007\u0010\u0083\u0001\u001a\u00020\u00042\t\u0008\u0002\u0010\u0084\u0001\u001a\u00020\u00042\n\u0008\u0002\u0010\u0085\u0001\u001a\u00030\u0086\u00012\t\u0008\u0002\u0010\u0087\u0001\u001a\u00020j2\u000b\u0008\u0002\u0010\u0088\u0001\u001a\u0004\u0018\u00010 H\u0002J3\u0010\u0089\u0001\u001a\u00020!2\u0006\u0010H\u001a\u00020I2\u0006\u0010o\u001a\u00020\u00042\u0006\u0010U\u001a\u00020\u00042\u0012\u0010r\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!0\u001fJ\u001d\u0010\u008a\u0001\u001a\u0004\u0018\u00010]2\u0006\u0010P\u001a\u00020I2\u0008\u0010\u008b\u0001\u001a\u00030\u008c\u0001H\u0002J+\u0010\u008d\u0001\u001a\u00030\u008e\u00012\u0007\u0010\u008f\u0001\u001a\u00020\u00152\r\u0010\u0090\u0001\u001a\u0008\u0012\u0004\u0012\u00020\u00040g2\u0007\u0010\u0091\u0001\u001a\u00020]H\u0002J\u0013\u0010\u0092\u0001\u001a\u0004\u0018\u00010\u00152\u0006\u0010P\u001a\u00020IH\u0002J\t\u0010\u0093\u0001\u001a\u0004\u0018\u00010\u0004J\u0012\u0010\u0094\u0001\u001a\u00020!2\u0007\u0010\u0095\u0001\u001a\u00020]H\u0002J\u0011\u0010\u0096\u0001\u001a\u00020\u00042\u0006\u0010m\u001a\u00020\u0004H\u0002J\u0012\u0010\u0097\u0001\u001a\u00020\u00042\u0007\u0010\u0098\u0001\u001a\u00020\u0004H\u0002J\u0012\u0010\u0099\u0001\u001a\u00020\u00042\u0007\u0010\u009a\u0001\u001a\u00020\u0004H\u0002J\u0011\u0010\u009b\u0001\u001a\u00020\u000c2\u0006\u0010~\u001a\u00020]H\u0002J \u0010\u009c\u0001\u001a\u0011\u0012\u0004\u0012\u00020\u0006\u0012\u0006\u0012\u0004\u0018\u00010\u00040\u009d\u00012\u0006\u0010Q\u001a\u00020\u0004H\u0002J\u0013\u0010\u009e\u0001\u001a\u0004\u0018\u00010\u00042\u0006\u0010z\u001a\u00020\u0004H\u0002J\u001c\u0010\u009e\u0001\u001a\u0004\u0018\u00010\u00042\u0006\u0010Q\u001a\u00020\u00042\u0007\u0010\u009f\u0001\u001a\u00020\u0004H\u0002J\u000f\u0010\u00a0\u0001\u001a\u00020\u000c2\u0006\u0010H\u001a\u00020IJ\u0011\u0010\u00a1\u0001\u001a\u00020\u000c2\u0006\u0010b\u001a\u00020\u0004H\u0002J\u0012\u0010\u00a2\u0001\u001a\u00020\u000c2\u0007\u0010\u009a\u0001\u001a\u00020\u0004H\u0002J\u0007\u0010\u00a3\u0001\u001a\u00020LJ\u000f\u0010\u00a4\u0001\u001a\u00020L2\u0006\u0010H\u001a\u00020IJ#\u0010\u00a5\u0001\u001a\u00020!2\u0006\u0010H\u001a\u00020I2\u0012\u0010r\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!0\u001fJ\u001b\u0010\u00a6\u0001\u001a\u0004\u0018\u00010]2\u0006\u0010H\u001a\u00020I2\u0006\u0010o\u001a\u00020\u0004H\u0002J\u001c\u0010\u00a7\u0001\u001a\u00030\u0086\u00012\u0007\u0010\u00a8\u0001\u001a\u00020\u00152\u0007\u0010\u00a9\u0001\u001a\u00020]H\u0002J\u0012\u0010\u00aa\u0001\u001a\u00020\u00042\u0007\u0010\u00ab\u0001\u001a\u00020\u0004H\u0002J\u000f\u0010\u00ac\u0001\u001a\u00020\u000c2\u0006\u0010H\u001a\u00020IJ\u000f\u0010\u00ad\u0001\u001a\u00020\u00042\u0006\u0010H\u001a\u00020IJ\u0014\u0010\u00ae\u0001\u001a\u0004\u0018\u00010\u00042\u0007\u0010\u00af\u0001\u001a\u00020\u0004H\u0002J6\u0010\u00b0\u0001\u001a\u00020!2\u0006\u0010H\u001a\u00020I2\u0006\u0010q\u001a\u00020\u00042\t\u0008\u0002\u0010\u00b1\u0001\u001a\u00020\u000c2\u0012\u0010r\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!0\u001fJ\u0018\u0010\u00b2\u0001\u001a\u00030\u00b3\u00012\u0006\u0010H\u001a\u00020I2\u0006\u0010~\u001a\u00020]J!\u0010\u00b4\u0001\u001a\t\u0012\u0005\u0012\u00030\u00b3\u00010g2\u0006\u0010H\u001a\u00020I2\u0007\u0010\u00b5\u0001\u001a\u00020lH\u0002J\u0014\u0010\u00b6\u0001\u001a\u0005\u0018\u00010\u008c\u00012\u0006\u0010Q\u001a\u00020\u0004H\u0002J\u001d\u0010\u00b7\u0001\u001a\u0004\u0018\u00010]2\u0006\u0010\\\u001a\u00020]2\u0008\u0010h\u001a\u0004\u0018\u00010\u0004H\u0002J!\u0010\u00b8\u0001\u001a\u0011\u0012\u0004\u0012\u00020\u0004\u0012\u0006\u0012\u0004\u0018\u00010\u00040\u009d\u00012\u0007\u0010\u0098\u0001\u001a\u00020\u0004H\u0002J\u000f\u0010\u00b9\u0001\u001a\u00020!2\u0006\u0010H\u001a\u00020IJ\u0012\u0010\u00ba\u0001\u001a\u00020\u00042\u0007\u0010\u00ab\u0001\u001a\u00020\u0004H\u0002J\'\u0010\u00bb\u0001\u001a\u00020!2\u0006\u0010Q\u001a\u00020\u00042\u0006\u0010S\u001a\u00020\u00042\u0006\u0010_\u001a\u00020\u00042\u0006\u0010R\u001a\u00020\u0004J\u0012\u0010\u00bc\u0001\u001a\u00020j2\u0007\u0010\u00af\u0001\u001a\u00020\u0004H\u0002J3\u0010\u00bd\u0001\u001a\u00020!2\u0006\u0010H\u001a\u00020I2\u0006\u0010q\u001a\u00020\u00042\u0006\u0010_\u001a\u00020\u00042\u0012\u0010r\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!0\u001fJ\u0011\u0010\u00be\u0001\u001a\u00020L2\u0006\u0010M\u001a\u00020 H\u0002J\u0007\u0010\u00bf\u0001\u001a\u00020 J;\u0010\u00c0\u0001\u001a\u0008\u0012\u0004\u0012\u00020]0g2\u0006\u0010Q\u001a\u00020\u00042\u0006\u0010R\u001a\u00020\u00042\u0006\u0010\\\u001a\u00020]2\u0012\u0010{\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!0\u001fH\u0002J\u0013\u0010\u00c1\u0001\u001a\u00030\u0086\u00012\u0007\u0010\u00af\u0001\u001a\u00020\u0004H\u0002J\u0011\u0010\u00c2\u0001\u001a\u00020\u00042\u0006\u0010Q\u001a\u00020\u0004H\u0002J\u0013\u0010\u00c3\u0001\u001a\u00020\u00042\u0008\u0010\u00c4\u0001\u001a\u00030\u00c5\u0001H\u0002J#\u0010\u00c6\u0001\u001a\u00020!2\u0006\u0010H\u001a\u00020I2\u0012\u0010r\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!0\u001fJ\u0013\u0010\u00c7\u0001\u001a\u0004\u0018\u00010\u00042\u0006\u0010Q\u001a\u00020\u0004H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u000b\u001a\u00020\u000c8F\u00a2\u0006\u0006\u001a\u0004\u0008\r\u0010\u000eR\u000e\u0010\u000f\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\"\u0010\u0011\u001a\u0004\u0018\u00010\u00042\u0008\u0010\u0010\u001a\u0004\u0018\u00010\u0004@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0010\u0010\u0014\u001a\u0004\u0018\u00010\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0017\u001a\u0004\u0018\u00010\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0019\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u001b0\u001aX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u001c\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u001d0\u001aX\u0082\u0004\u00a2\u0006\u0002\n\u0000R(\u0010\u001e\u001a\u0010\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!\u0018\u00010\u001fX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\"\u0010#\"\u0004\u0008$\u0010%R(\u0010&\u001a\u0010\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020!\u0018\u00010\u001fX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\'\u0010#\"\u0004\u0008(\u0010%R.\u0010)\u001a\u0016\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020!\u0018\u00010*X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008+\u0010,\"\u0004\u0008-\u0010.R\u0016\u0010/\u001a\n 1*\u0004\u0018\u00010000X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u00102\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020 0\u001aX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u00103\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u001aX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00104\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001e\u00105\u001a\u00020\u000c2\u0006\u0010\u0010\u001a\u00020\u000c@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00086\u0010\u000eR(\u00107\u001a\u0010\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!\u0018\u00010\u001fX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u00088\u0010#\"\u0004\u00089\u0010%R\u000e\u0010:\u001a\u00020;X\u0082\u0004\u00a2\u0006\u0002\n\u0000R2\u0010<\u001a&\u0012\u000c\u0012\n 1*\u0004\u0018\u00010\u00040\u0004 1*\u0012\u0012\u000c\u0012\n 1*\u0004\u0018\u00010\u00040\u0004\u0018\u00010>0=X\u0082\u0004\u00a2\u0006\u0002\n\u0000R(\u0010?\u001a\u0010\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!\u0018\u00010\u001fX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008@\u0010#\"\u0004\u0008A\u0010%R\u001e\u0010B\u001a\u00020\u000c2\u0006\u0010\u0010\u001a\u00020\u000c@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008C\u0010\u000eR\u001e\u0010D\u001a\u00020\u00042\u0006\u0010\u0010\u001a\u00020\u0004@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008E\u0010\u0013R\u0016\u0010F\u001a\n 1*\u0004\u0018\u00010000X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u00cc\u0001"
    }
    d2 = {
        "Lcom/ak/grab/Engine;",
        "",
        "()V",
        "FOLDER",
        "",
        "MAX_PARALLEL",
        "",
        "SITE_NAME",
        "Lkotlin/text/Regex;",
        "SPEED",
        "TAG",
        "busy",
        "",
        "getBusy",
        "()Z",
        "canceled",
        "<set-?>",
        "error",
        "getError",
        "()Ljava/lang/String;",
        "ffCache",
        "Lcom/ak/grab/Engine$Ffmpeg;",
        "ffProbeDone",
        "ffProbeError",
        "inQueue",
        "jobs",
        "Ljava/util/concurrent/ConcurrentHashMap;",
        "Lcom/ak/grab/Job;",
        "livePicks",
        "Lcom/ak/grab/Engine$QueuePick;",
        "notify",
        "Lkotlin/Function1;",
        "Lorg/json/JSONObject;",
        "",
        "getNotify",
        "()Lkotlin/jvm/functions/Function1;",
        "setNotify",
        "(Lkotlin/jvm/functions/Function1;)V",
        "onFailed",
        "getOnFailed",
        "setOnFailed",
        "onSaved",
        "Lkotlin/Function2;",
        "getOnSaved",
        "()Lkotlin/jvm/functions/Function2;",
        "setOnSaved",
        "(Lkotlin/jvm/functions/Function2;)V",
        "pool",
        "Ljava/util/concurrent/ExecutorService;",
        "kotlin.jvm.PlatformType",
        "probeCache",
        "procs",
        "queueCanceled",
        "ready",
        "getReady",
        "sink",
        "getSink",
        "setSink",
        "slots",
        "Ljava/util/concurrent/Semaphore;",
        "stopped",
        "",
        "",
        "ui",
        "getUi",
        "setUi",
        "updating",
        "getUpdating",
        "version",
        "getVersion",
        "worker",
        "autoUpdate",
        "ctx",
        "Landroid/content/Context;",
        "boot",
        "buildFormats",
        "Lorg/json/JSONArray;",
        "info",
        "buildRequest",
        "Lcom/yausername/youtubedl_android/YoutubeDLRequest;",
        "app",
        "url",
        "mode",
        "quality",
        "audioFormat",
        "bitrate",
        "playlist",
        "client",
        "usePot",
        "visitor",
        "gvsPot",
        "playerPot",
        "outDir",
        "Ljava/io/File;",
        "verbose",
        "formatId",
        "cancel",
        "cancelJob",
        "jobId",
        "cancelQueue",
        "cleanupFragments",
        "dir",
        "collectNew",
        "",
        "dest",
        "startedAt",
        "",
        "collectionFor",
        "Landroid/net/Uri;",
        "mime",
        "deleteSaved",
        "uri",
        "download",
        "rawUrl",
        "emit",
        "downloadNow",
        "downloadQueue",
        "urls",
        "picks",
        "",
        "downloadTo",
        "target",
        "link",
        "out",
        "enforceCut",
        "Lcom/ak/grab/Engine$Cut;",
        "file",
        "from",
        "to",
        "ensureFfLibs",
        "ev",
        "kind",
        "msg",
        "p",
        "",
        "eta",
        "extra",
        "extractAudio",
        "fetchDirect",
        "d",
        "Lcom/ak/grab/Engine$Direct;",
        "ffRun",
        "Ljava/lang/ProcessBuilder;",
        "f",
        "args",
        "work",
        "ffmpeg",
        "ffmpegProbeError",
        "fixSymlinks",
        "root",
        "folderFor",
        "friendly",
        "raw",
        "fullUrl",
        "u",
        "hasAudio",
        "hop",
        "Lkotlin/Pair;",
        "httpGet",
        "agent",
        "init",
        "isStopped",
        "isTikTok",
        "jobsJson",
        "listSaved",
        "listSites",
        "localFileOf",
        "mediaSeconds",
        "ff",
        "input",
        "mimeOf",
        "name",
        "mp3Ready",
        "mp3Why",
        "parseDest",
        "line",
        "probe",
        "early",
        "publish",
        "Lcom/ak/grab/SavedFile;",
        "querySaved",
        "base",
        "resolveDirect",
        "resolveFile",
        "resolveLink",
        "resumeIfPending",
        "sanitizeName",
        "setQueuePick",
        "speedOf",
        "streamUrl",
        "subTracks",
        "summary",
        "tikwm",
        "timeSeconds",
        "titleOf",
        "trace",
        "t",
        "",
        "update",
        "videoIdOf",
        "Cut",
        "Direct",
        "Ffmpeg",
        "QueuePick",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final FOLDER:Ljava/lang/String; = "AK Grab"

.field public static final INSTANCE:Lcom/ak/grab/Engine;

.field public static final MAX_PARALLEL:I = 0x3

.field private static final SITE_NAME:Lkotlin/text/Regex;

.field private static final SPEED:Lkotlin/text/Regex;

.field private static final TAG:Ljava/lang/String; = "AKEngine"

.field private static volatile canceled:Z

.field private static volatile error:Ljava/lang/String;

.field private static volatile ffCache:Lcom/ak/grab/Engine$Ffmpeg;

.field private static volatile ffProbeDone:Z

.field private static volatile ffProbeError:Ljava/lang/String;

.field private static volatile inQueue:Z

.field private static final jobs:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lcom/ak/grab/Job;",
            ">;"
        }
    .end annotation
.end field

.field private static final livePicks:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lcom/ak/grab/Engine$QueuePick;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile notify:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lorg/json/JSONObject;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile onFailed:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile onSaved:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Ljava/lang/String;",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private static final pool:Ljava/util/concurrent/ExecutorService;

.field private static final probeCache:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private static final procs:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile queueCanceled:Z

.field private static volatile ready:Z

.field private static volatile sink:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lorg/json/JSONObject;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private static final slots:Ljava/util/concurrent/Semaphore;

.field private static final stopped:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile ui:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lorg/json/JSONObject;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile updating:Z

.field private static volatile version:Ljava/lang/String;

.field private static final worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public static synthetic $r8$lambda$-Dvit_jx7PNYhmVpSNqnETITSNE(Landroid/content/Context;Lkotlin/jvm/functions/Function1;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-static {p0, p1, p2, p3}, Lcom/ak/grab/Engine;->streamUrl$lambda$47(Landroid/content/Context;Lkotlin/jvm/functions/Function1;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$6vh-1OLA5-wwbU_fznWbH2xB1jA(Landroid/content/Context;)V
    .registers 1

    invoke-static {p0}, Lcom/ak/grab/Engine;->autoUpdate$lambda$11(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic $r8$lambda$CM3NuAhppixPMNhEwQ3IqoGGJjc(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/ak/grab/Engine;->update$lambda$84(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public static synthetic $r8$lambda$D6_YSgfMHV9xB2Om3aYE-cAK9Gk(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 1

    invoke-static {p0}, Lcom/ak/grab/Engine;->pool$lambda$3(Ljava/lang/Runnable;)Ljava/lang/Thread;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$QPG74Rpw8VAdgB7ZgZOW6O8DZUQ(Ljava/lang/String;)Lkotlin/Pair;
    .registers 1

    invoke-static {p0}, Lcom/ak/grab/Engine;->resolveLink$lambda$40(Ljava/lang/String;)Lkotlin/Pair;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$XCAsF70jQNQVc9Sfa1Av0CCz0Z8(Landroid/content/Context;Lkotlin/jvm/functions/Function1;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-static {p0, p1, p2, p3}, Lcom/ak/grab/Engine;->extractAudio$lambda$89(Landroid/content/Context;Lkotlin/jvm/functions/Function1;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$nfLKx23F4EBjYUOQCGctTVCVt_8(Lkotlin/jvm/functions/Function1;Landroid/content/Context;Ljava/lang/String;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/util/concurrent/CountDownLatch;)V
    .registers 7

    invoke-static/range {p0 .. p6}, Lcom/ak/grab/Engine;->downloadNow$lambda$20(Lkotlin/jvm/functions/Function1;Landroid/content/Context;Ljava/lang/String;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/util/concurrent/CountDownLatch;)V

    return-void
.end method

.method public static synthetic $r8$lambda$noLKlbcIkk5f-EU9tpSligTHYxM(Landroid/content/Context;Lkotlin/jvm/functions/Function1;Ljava/lang/String;Z)V
    .registers 4

    invoke-static {p0, p1, p2, p3}, Lcom/ak/grab/Engine;->probe$lambda$55(Landroid/content/Context;Lkotlin/jvm/functions/Function1;Ljava/lang/String;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$qhn__q66hj8e95Q2EAM9xdDQvhQ(Ljava/lang/String;Ljava/util/List;Landroid/content/Context;Lkotlin/jvm/functions/Function1;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V
    .registers 11

    invoke-static/range {p0 .. p10}, Lcom/ak/grab/Engine;->downloadQueue$lambda$34(Ljava/lang/String;Ljava/util/List;Landroid/content/Context;Lkotlin/jvm/functions/Function1;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V

    return-void
.end method

.method public static synthetic $r8$lambda$rk4hOQPMgpQgLTQPoYSsF7Bkbwo(Landroid/content/Context;)V
    .registers 1

    invoke-static {p0}, Lcom/ak/grab/Engine;->boot$lambda$4(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic $r8$lambda$st-2StSz3wuGGD6bC_wNfKpF93I(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/ak/grab/Engine;->listSites$lambda$38(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public static synthetic $r8$lambda$uTYr65cMM3_nvbbnJRYQOBT62IY(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;ZLkotlin/jvm/functions/Function1;)V
    .registers 11

    invoke-static/range {p0 .. p10}, Lcom/ak/grab/Engine;->download$lambda$17(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;ZLkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public static synthetic $r8$lambda$zouulOlySDwXofll0hlYxqX6Qak(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 1

    invoke-static {p0}, Lcom/ak/grab/Engine;->worker$lambda$1(Ljava/lang/Runnable;)Ljava/lang/Thread;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/ak/grab/Engine;

    invoke-direct {v0}, Lcom/ak/grab/Engine;-><init>()V

    sput-object v0, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    .line 66
    new-instance v0, Lcom/ak/grab/Engine$$ExternalSyntheticLambda9;

    invoke-direct {v0}, Lcom/ak/grab/Engine$$ExternalSyntheticLambda9;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/ak/grab/Engine;->worker:Ljava/util/concurrent/ExecutorService;

    .line 71
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/ak/grab/Engine;->probeCache:Ljava/util/concurrent/ConcurrentHashMap;

    .line 74
    new-instance v0, Lcom/ak/grab/Engine$$ExternalSyntheticLambda10;

    invoke-direct {v0}, Lcom/ak/grab/Engine$$ExternalSyntheticLambda10;-><init>()V

    const/4 v1, 0x3

    invoke-static {v1, v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/ak/grab/Engine;->pool:Ljava/util/concurrent/ExecutorService;

    .line 77
    new-instance v0, Ljava/util/concurrent/Semaphore;

    invoke-direct {v0, v1}, Ljava/util/concurrent/Semaphore;-><init>(I)V

    sput-object v0, Lcom/ak/grab/Engine;->slots:Ljava/util/concurrent/Semaphore;

    .line 78
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/ak/grab/Engine;->jobs:Ljava/util/concurrent/ConcurrentHashMap;

    .line 79
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/ak/grab/Engine;->procs:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v0, "-"

    sput-object v0, Lcom/ak/grab/Engine;->version:Ljava/lang/String;

    .line 94
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    .line 93
    invoke-static {v0}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/ak/grab/Engine;->stopped:Ljava/util/Set;

    .line 567
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/ak/grab/Engine;->livePicks:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1252
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "^[A-Za-z0-9_.:-]+$"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ak/grab/Engine;->SITE_NAME:Lkotlin/text/Regex;

    .line 1254
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "at\\s+([0-9.]+)\\s*([KMGT]?i?B)/s"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ak/grab/Engine;->SPEED:Lkotlin/text/Regex;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$ev(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 8

    .line 60
    invoke-direct/range {p0 .. p7}, Lcom/ak/grab/Engine;->ev(Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$parseDest(Lcom/ak/grab/Engine;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 60
    invoke-direct {p0, p1}, Lcom/ak/grab/Engine;->parseDest(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$speedOf(Lcom/ak/grab/Engine;Ljava/lang/String;)J
    .registers 2

    .line 60
    invoke-direct {p0, p1}, Lcom/ak/grab/Engine;->speedOf(Ljava/lang/String;)J

    move-result-wide p0

    return-wide p0
.end method

.method private static final autoUpdate$lambda$11(Landroid/content/Context;)V
    .registers 9

    const-string v0, "lastEngineUpdate"

    const-string v1, "AKEngine"

    const-string v2, "engine now "

    const-string v3, "$ctx"

    invoke-static {p0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_b
    sget-object v3, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    .line 177
    invoke-virtual {v3, p0}, Lcom/ak/grab/Engine;->init(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_14

    return-void

    :cond_14
    const-string v3, "akgrab"

    const/4 v4, 0x0

    .line 178
    invoke-virtual {p0, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-wide/16 v4, 0x0

    .line 179
    invoke-interface {v3, v0, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    .line 180
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v4

    const-wide/32 v4, 0x5265c00

    cmp-long v4, v6, v4

    if-gez v4, :cond_2e

    return-void

    :cond_2e
    const-string v4, "auto updating yt-dlp"

    .line 181
    invoke-static {v1, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 182
    invoke-static {}, Lcom/yausername/youtubedl_android/YoutubeDL;->getInstance()Lcom/yausername/youtubedl_android/YoutubeDL;

    move-result-object v4

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    const-string v6, "getApplicationContext(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v6, Lcom/yausername/youtubedl_android/YoutubeDL$UpdateChannel$STABLE;->INSTANCE:Lcom/yausername/youtubedl_android/YoutubeDL$UpdateChannel$STABLE;

    check-cast v6, Lcom/yausername/youtubedl_android/YoutubeDL$UpdateChannel;

    invoke-virtual {v4, v5, v6}, Lcom/yausername/youtubedl_android/YoutubeDL;->updateYoutubeDL(Landroid/content/Context;Lcom/yausername/youtubedl_android/YoutubeDL$UpdateChannel;)Lcom/yausername/youtubedl_android/YoutubeDL$UpdateStatus;
    :try_end_47
    .catchall {:try_start_b .. :try_end_47} :catchall_7e

    .line 183
    :try_start_47
    invoke-static {}, Lcom/yausername/youtubedl_android/YoutubeDL;->getInstance()Lcom/yausername/youtubedl_android/YoutubeDL;

    move-result-object v4

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {v4, p0}, Lcom/yausername/youtubedl_android/YoutubeDL;->version(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_5a

    sget-object p0, Lcom/ak/grab/Engine;->version:Ljava/lang/String;
    :try_end_57
    .catchall {:try_start_47 .. :try_end_57} :catchall_58

    goto :goto_5a

    :catchall_58
    :try_start_58
    sget-object p0, Lcom/ak/grab/Engine;->version:Ljava/lang/String;

    :cond_5a
    :goto_5a
    sput-object p0, Lcom/ak/grab/Engine;->version:Ljava/lang/String;

    .line 184
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-interface {p0, v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    sget-object p0, Lcom/ak/grab/Engine;->version:Ljava/lang/String;

    .line 185
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7d
    .catchall {:try_start_58 .. :try_end_7d} :catchall_7e

    goto :goto_84

    :catchall_7e
    move-exception p0

    const-string v0, "auto update failed"

    .line 187
    invoke-static {v1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_84
    return-void
.end method

.method private static final boot$lambda$4(Landroid/content/Context;)V
    .registers 2

    const-string v0, "$ctx"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    .line 115
    invoke-virtual {v0, p0}, Lcom/ak/grab/Engine;->init(Landroid/content/Context;)Z

    return-void
.end method

.method private final buildFormats(Lorg/json/JSONObject;)Lorg/json/JSONArray;
    .registers 38

    move-object/from16 v0, p1

    .line 980
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    const-string v2, "formats"

    .line 981
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    if-nez v2, :cond_10

    return-object v1

    :cond_10
    const-string v3, "duration"

    const-wide/16 v4, 0x0

    .line 982
    invoke-virtual {v0, v3, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    .line 986
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    :goto_1f
    const-string v15, "tbr"

    const-string v3, "filesize_approx"

    const-string v13, "filesize"

    const-string v14, "vcodec"

    const-string v4, "acodec"

    const-string v5, "none"

    if-ge v10, v0, :cond_88

    .line 987
    invoke-virtual {v2, v10}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    if-nez v8, :cond_34

    goto :goto_83

    .line 988
    :cond_34
    invoke-virtual {v8, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 989
    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_83

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-nez v4, :cond_4a

    goto :goto_83

    .line 990
    :cond_4a
    invoke-virtual {v8, v14, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_83

    const-wide/16 v4, 0x0

    .line 991
    invoke-virtual {v8, v13, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v13

    cmp-long v9, v13, v4

    if-gtz v9, :cond_62

    .line 992
    invoke-virtual {v8, v3, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v13

    :cond_62
    cmp-long v3, v13, v4

    if-gtz v3, :cond_7e

    const-wide/16 v3, 0x0

    .line 994
    invoke-virtual {v8, v15, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    cmpl-double v5, v8, v3

    if-lez v5, :cond_7e

    cmpl-double v5, v6, v3

    if-lez v5, :cond_7e

    const/16 v3, 0x3e8

    int-to-double v3, v3

    mul-double/2addr v8, v3

    const/16 v3, 0x8

    int-to-double v3, v3

    div-double/2addr v8, v3

    mul-double/2addr v8, v6

    double-to-long v13, v8

    :cond_7e
    cmp-long v3, v13, v11

    if-lez v3, :cond_83

    move-wide v11, v13

    :cond_83
    :goto_83
    add-int/lit8 v10, v10, 0x1

    const-wide/16 v4, 0x0

    goto :goto_1f

    .line 999
    :cond_88
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1000
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v8

    const/4 v9, 0x0

    :goto_92
    if-ge v9, v8, :cond_21f

    .line 1001
    invoke-virtual {v2, v9}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    if-nez v10, :cond_b3

    move-object/from16 v24, v1

    move-object/from16 v22, v2

    move-object/from16 v16, v3

    move-object/from16 v31, v5

    move-wide/from16 v34, v6

    move/from16 v23, v8

    move/from16 v25, v9

    move-wide/from16 v29, v11

    move-object/from16 v17, v13

    const-wide/16 v20, 0x0

    move-object v2, v0

    move-object v13, v4

    move-object v0, v14

    goto/16 :goto_208

    :cond_b3
    move-object/from16 v22, v2

    .line 1002
    invoke-virtual {v10, v14, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1003
    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v23

    if-nez v23, :cond_1f3

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 v23, v2

    check-cast v23, Ljava/lang/CharSequence;

    invoke-interface/range {v23 .. v23}, Ljava/lang/CharSequence;->length()I

    move-result v23

    if-nez v23, :cond_ce

    goto/16 :goto_1f3

    :cond_ce
    move/from16 v23, v8

    const-string v8, "height"

    move-object/from16 v24, v1

    move/from16 v25, v9

    const/4 v1, 0x0

    .line 1004
    invoke-virtual {v10, v8, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    if-lez v9, :cond_1eb

    const-string v1, "ext"

    move-object/from16 v26, v0

    const-string v0, ""

    move-object/from16 v27, v14

    .line 1006
    invoke-virtual {v10, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v28, v1

    .line 1007
    invoke-virtual {v10, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-wide/from16 v29, v11

    const-wide/16 v11, 0x0

    .line 1008
    invoke-virtual {v10, v13, v11, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v20

    cmp-long v31, v20, v11

    if-gtz v31, :cond_ff

    .line 1009
    invoke-virtual {v10, v3, v11, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v20

    :cond_ff
    move-wide/from16 v31, v20

    cmp-long v33, v31, v11

    if-gtz v33, :cond_128

    const-wide/16 v11, 0x0

    .line 1011
    invoke-virtual {v10, v15, v11, v12}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v18

    cmpl-double v33, v18, v11

    if-lez v33, :cond_128

    cmpl-double v33, v6, v11

    if-lez v33, :cond_128

    move-object/from16 v17, v13

    const/16 v11, 0x3e8

    int-to-double v12, v11

    mul-double v18, v18, v12

    move-object/from16 v16, v3

    move-object v13, v4

    const/16 v12, 0x8

    int-to-double v3, v12

    div-double v18, v18, v3

    mul-double v3, v18, v6

    double-to-long v3, v3

    move-wide/from16 v31, v3

    goto :goto_131

    :cond_128
    move-object/from16 v16, v3

    move-object/from16 v17, v13

    const/16 v11, 0x3e8

    const/16 v12, 0x8

    move-object v13, v4

    :goto_131
    const-string v3, "format_id"

    .line 1014
    invoke-virtual {v10, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1015
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v3, v0

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-nez v3, :cond_14f

    move-object/from16 v31, v5

    move-wide/from16 v34, v6

    move-object/from16 v2, v26

    move-object/from16 v0, v27

    const-wide/16 v20, 0x0

    goto/16 :goto_208

    :cond_14f
    const-string v3, "fps"

    const/4 v4, 0x0

    .line 1016
    invoke-virtual {v10, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    const/4 v4, 0x4

    .line 1017
    invoke-static {v2, v4}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "|"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1018
    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_18e

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v11, v1

    check-cast v11, Ljava/lang/CharSequence;

    invoke-interface {v11}, Ljava/lang/CharSequence;->length()I

    move-result v11

    if-lez v11, :cond_18e

    const/4 v11, 0x1

    goto :goto_18f

    :cond_18e
    const/4 v11, 0x0

    :goto_18f
    const-wide/16 v20, 0x0

    if-nez v11, :cond_199

    cmp-long v12, v29, v20

    if-lez v12, :cond_199

    add-long v31, v31, v29

    :cond_199
    move-wide/from16 v34, v6

    move-object v7, v5

    move-wide/from16 v5, v31

    .line 1020
    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    move-object/from16 v31, v7

    const-string v7, "id"

    .line 1021
    invoke-virtual {v12, v7, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1022
    invoke-virtual {v12, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-object/from16 v0, v28

    .line 1023
    invoke-virtual {v12, v0, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object/from16 v0, v27

    .line 1024
    invoke-virtual {v12, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1025
    invoke-virtual {v12, v13, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1026
    invoke-virtual {v12, v3, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "size"

    .line 1027
    invoke-virtual {v12, v1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v2, "muxed"

    .line 1028
    invoke-virtual {v12, v2, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    xor-int/lit8 v2, v11, 0x1

    const-string v3, "merges"

    .line 1030
    invoke-virtual {v12, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-object/from16 v2, v26

    .line 1032
    invoke-virtual {v2, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/json/JSONObject;

    if-eqz v3, :cond_1e4

    .line 1033
    invoke-virtual {v12, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v7

    cmp-long v1, v5, v7

    if-lez v1, :cond_208

    :cond_1e4
    move-object v1, v2

    check-cast v1, Ljava/util/Map;

    invoke-interface {v1, v4, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_208

    :cond_1eb
    move-object v2, v0

    move-object/from16 v16, v3

    move-object/from16 v31, v5

    move-wide/from16 v34, v6

    goto :goto_200

    :cond_1f3
    :goto_1f3
    move-object v2, v0

    move-object/from16 v24, v1

    move-object/from16 v16, v3

    move-object/from16 v31, v5

    move-wide/from16 v34, v6

    move/from16 v23, v8

    move/from16 v25, v9

    :goto_200
    move-wide/from16 v29, v11

    move-object/from16 v17, v13

    move-object v0, v14

    const-wide/16 v20, 0x0

    move-object v13, v4

    :cond_208
    :goto_208
    add-int/lit8 v9, v25, 0x1

    move-object v14, v0

    move-object v0, v2

    move-object v4, v13

    move-object/from16 v3, v16

    move-object/from16 v13, v17

    move-object/from16 v2, v22

    move/from16 v8, v23

    move-object/from16 v1, v24

    move-wide/from16 v11, v29

    move-object/from16 v5, v31

    move-wide/from16 v6, v34

    goto/16 :goto_92

    :cond_21f
    move-object v2, v0

    move-object/from16 v24, v1

    .line 1035
    invoke-virtual {v2}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    const-string v1, "<get-values>(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    new-instance v1, Lcom/ak/grab/Engine$buildFormats$$inlined$compareByDescending$1;

    invoke-direct {v1}, Lcom/ak/grab/Engine$buildFormats$$inlined$compareByDescending$1;-><init>()V

    check-cast v1, Ljava/util/Comparator;

    .line 1036
    new-instance v2, Lcom/ak/grab/Engine$buildFormats$$inlined$thenByDescending$1;

    invoke-direct {v2, v1}, Lcom/ak/grab/Engine$buildFormats$$inlined$thenByDescending$1;-><init>(Ljava/util/Comparator;)V

    check-cast v2, Ljava/util/Comparator;

    .line 1035
    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .line 1037
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_243
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_255

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/json/JSONObject;

    move-object/from16 v2, v24

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_243

    :cond_255
    move-object/from16 v2, v24

    return-object v2
.end method

.method private final buildRequest(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;ZLjava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;
    .registers 35

    move-object/from16 v0, p1

    move-object/from16 v1, p3

    move-object/from16 v2, p8

    move-object/from16 v3, p10

    move-object/from16 v4, p11

    move-object/from16 v5, p12

    move-object/from16 v6, p13

    move-object/from16 v7, p15

    .line 1085
    new-instance v8, Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    move-object/from16 v9, p2

    invoke-direct {v8, v9}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;-><init>(Ljava/lang/String;)V

    .line 1087
    sget-object v9, Lcom/ak/grab/Settings;->INSTANCE:Lcom/ak/grab/Settings;

    invoke-virtual {v9, v0}, Lcom/ak/grab/Settings;->nameTemplate(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v9

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    .line 1094
    move-object v9, v10

    check-cast v9, Ljava/lang/CharSequence;

    invoke-interface {v9}, Ljava/lang/CharSequence;->length()I

    move-result v11

    const/4 v15, 0x0

    if-nez v11, :cond_33

    move v9, v15

    goto :goto_85

    :cond_33
    const-string v11, "%("

    .line 1095
    check-cast v11, Ljava/lang/CharSequence;

    const/4 v12, 0x0

    const/4 v14, 0x2

    invoke-static {v9, v11, v15, v14, v12}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_60

    const-string v11, ".."

    const-string v12, ""

    const/4 v13, 0x0

    const/4 v9, 0x4

    const/16 v16, 0x0

    move v14, v9

    move v9, v15

    move-object/from16 v15, v16

    invoke-static/range {v10 .. v15}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x2

    new-array v11, v11, [C

    fill-array-data v11, :array_35c

    invoke-static {v10, v11}, Lkotlin/text/StringsKt;->trimStart(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v10

    const/16 v11, 0xa0

    invoke-static {v10, v11}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v10

    goto :goto_85

    :cond_60
    move v9, v15

    const-string v11, "/"

    const-string v12, "-"

    const/4 v13, 0x0

    const/4 v14, 0x4

    const/4 v15, 0x0

    .line 1096
    invoke-static/range {v10 .. v15}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    const/16 v11, 0x78

    invoke-static {v10, v11}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ".%(ext)s"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 1098
    :goto_85
    move-object v11, v10

    check-cast v11, Ljava/lang/CharSequence;

    invoke-interface {v11}, Ljava/lang/CharSequence;->length()I

    move-result v11

    const/4 v15, 0x1

    if-lez v11, :cond_90

    move v9, v15

    :cond_90
    if-eqz v9, :cond_a9

    if-eqz p7, :cond_a9

    .line 1100
    new-instance v9, Ljava/io/File;

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "%(playlist_title,playlist_id|playlist).80B/"

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v6, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_c2

    :cond_a9
    if-eqz v9, :cond_b1

    .line 1101
    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v6, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_c2

    :cond_b1
    if-eqz p7, :cond_bb

    .line 1102
    new-instance v9, Ljava/io/File;

    const-string v10, "%(playlist_title,playlist_id|playlist).80B/%(playlist_index)02d - %(title).100B [%(id)s].%(ext)s"

    invoke-direct {v9, v6, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_c2

    .line 1103
    :cond_bb
    new-instance v9, Ljava/io/File;

    const-string v10, "%(title).120B [%(id)s].%(ext)s"

    invoke-direct {v9, v6, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1105
    :goto_c2
    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    const-string v9, "getAbsolutePath(...)"

    invoke-static {v6, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "-o"

    invoke-virtual {v8, v10, v6}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    const-string v6, "--no-mtime"

    .line 1106
    invoke-virtual {v8, v6}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    if-eqz p7, :cond_104

    const-string v6, "--yes-playlist"

    .line 1112
    invoke-virtual {v8, v6}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    const-string v6, "--ignore-errors"

    .line 1113
    invoke-virtual {v8, v6}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    .line 1115
    sget-object v6, Lcom/ak/grab/Settings;->INSTANCE:Lcom/ak/grab/Settings;

    invoke-virtual {v6, v0}, Lcom/ak/grab/Settings;->playlistStart(Landroid/content/Context;)I

    move-result v6

    .line 1116
    sget-object v10, Lcom/ak/grab/Settings;->INSTANCE:Lcom/ak/grab/Settings;

    invoke-virtual {v10, v0}, Lcom/ak/grab/Settings;->playlistEnd(Landroid/content/Context;)I

    move-result v10

    if-lez v6, :cond_f8

    const-string v11, "--playlist-start"

    .line 1117
    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v8, v11, v6}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    :cond_f8
    if-lez v10, :cond_109

    const-string v6, "--playlist-end"

    .line 1118
    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v6, v10}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    goto :goto_109

    :cond_104
    const-string v6, "--no-playlist"

    .line 1120
    invoke-virtual {v8, v6}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    :cond_109
    :goto_109
    const-string v6, "--newline"

    .line 1122
    invoke-virtual {v8, v6}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    const-string v6, "--retries"

    const-string v10, "5"

    .line 1123
    invoke-virtual {v8, v6, v10}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    const-string v6, "--fragment-retries"

    .line 1124
    invoke-virtual {v8, v6, v10}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    const-string v6, "--socket-timeout"

    const-string v10, "20"

    .line 1125
    invoke-virtual {v8, v6, v10}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    const-string v6, "--continue"

    .line 1126
    invoke-virtual {v8, v6}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    const-string v6, "-N"

    const-string v10, "4"

    .line 1127
    invoke-virtual {v8, v6, v10}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    .line 1130
    sget-object v6, Lcom/ak/grab/Settings;->INSTANCE:Lcom/ak/grab/Settings;

    invoke-virtual {v6, v0}, Lcom/ak/grab/Settings;->trimStart(Landroid/content/Context;)I

    move-result v6

    .line 1131
    sget-object v10, Lcom/ak/grab/Settings;->INSTANCE:Lcom/ak/grab/Settings;

    invoke-virtual {v10, v0}, Lcom/ak/grab/Settings;->trimEnd(Landroid/content/Context;)I

    move-result v10

    if-gtz v6, :cond_13d

    if-lez v10, :cond_172

    :cond_13d
    if-lez v6, :cond_144

    .line 1133
    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    goto :goto_146

    :cond_144
    const-string v6, "0"

    :goto_146
    if-lez v10, :cond_14d

    .line 1134
    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    goto :goto_14f

    :cond_14d
    const-string v10, "inf"

    .line 1135
    :goto_14f
    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "*"

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v11, "-"

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v10, "--download-sections"

    invoke-virtual {v8, v10, v6}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    const-string v6, "--force-keyframes-at-cuts"

    .line 1136
    invoke-virtual {v8, v6}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    :cond_172
    const-string v6, "audio"

    .line 1139
    invoke-static {v1, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    const-string v11, "-f"

    if-eqz v10, :cond_1b8

    if-eqz v7, :cond_181

    .line 1140
    invoke-virtual {v8, v11, v7}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    :cond_181
    const-string v7, "m4a"

    move-object/from16 v10, p5

    .line 1141
    invoke-static {v10, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_18c

    goto :goto_18e

    :cond_18c
    const-string v7, "mp3"

    :goto_18e
    const-string v10, "-x"

    .line 1142
    invoke-virtual {v8, v10}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    const-string v10, "--audio-format"

    .line 1143
    invoke-virtual {v8, v10, v7}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    .line 1144
    sget-object v10, Lcom/ak/grab/AudioQuality;->INSTANCE:Lcom/ak/grab/AudioQuality;

    move-object/from16 v11, p6

    invoke-virtual {v10, v11, v7}, Lcom/ak/grab/AudioQuality;->option(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v10, "--audio-quality"

    invoke-virtual {v8, v10, v7}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    const-string v7, "--embed-thumbnail"

    .line 1146
    invoke-virtual {v8, v7}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    const-string v7, "--add-metadata"

    .line 1147
    invoke-virtual {v8, v7}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    const-string v7, "--convert-thumbnails"

    const-string v10, "jpg"

    .line 1148
    invoke-virtual {v8, v7, v10}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    goto/16 :goto_23a

    .line 1150
    :cond_1b8
    invoke-static/range {p4 .. p4}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v10

    if-eqz v7, :cond_1dc

    .line 1152
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "+ba/"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v12, "/b"

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_206

    :cond_1dc
    if-eqz v10, :cond_204

    .line 1153
    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v7

    if-lez v7, :cond_204

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v12, "bv*[height<="

    invoke-direct {v7, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v12, "]+ba/b[height<="

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v12, "]/bv*+ba/b"

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_206

    :cond_204
    const-string v7, "bv*+ba/b"

    .line 1156
    :goto_206
    invoke-virtual {v8, v11, v7}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    if-eqz v10, :cond_227

    .line 1158
    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v7

    if-lez v7, :cond_227

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v11, "res:"

    invoke-direct {v7, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v10, ",acodec:aac,ext:mp4:m4a"

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_229

    :cond_227
    const-string v7, "acodec:aac,ext:mp4:m4a"

    :goto_229
    const-string v10, "-S"

    invoke-virtual {v8, v10, v7}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    const-string v7, "--merge-output-format"

    const-string v10, "mp4"

    .line 1159
    invoke-virtual {v8, v7, v10}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    const-string v7, "--keep-video"

    .line 1161
    invoke-virtual {v8, v7}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    .line 1166
    :goto_23a
    invoke-static {v1, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_24f

    sget-object v7, Lcom/ak/grab/Settings;->INSTANCE:Lcom/ak/grab/Settings;

    invoke-virtual {v7, v0}, Lcom/ak/grab/Settings;->sponsorBlock(Landroid/content/Context;)Z

    move-result v7

    if-eqz v7, :cond_24f

    const-string v7, "--sponsorblock-remove"

    const-string v10, "sponsor,selfpromo,interaction"

    .line 1167
    invoke-virtual {v8, v7, v10}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    .line 1169
    :cond_24f
    sget-object v7, Lcom/ak/grab/Settings;->INSTANCE:Lcom/ak/grab/Settings;

    invoke-virtual {v7, v0}, Lcom/ak/grab/Settings;->subsLang(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    .line 1170
    invoke-static {v1, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2a2

    move-object v1, v7

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_2a2

    const-string v1, "--write-subs"

    .line 1174
    invoke-virtual {v8, v1}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    const-string v1, "--write-auto-subs"

    .line 1175
    invoke-virtual {v8, v1}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    .line 1176
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, ".*,"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v6, "--sub-langs"

    invoke-virtual {v8, v6, v1}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    const-string v1, "--sub-format"

    const-string v6, "srt/vtt/best"

    .line 1177
    invoke-virtual {v8, v1, v6}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    const-string v1, "--convert-subs"

    const-string v6, "srt"

    .line 1178
    invoke-virtual {v8, v1, v6}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    :cond_2a2
    if-eqz v2, :cond_337

    .line 1181
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v6, "youtube:player_client="

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz p9, :cond_322

    .line 1183
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    if-eqz v4, :cond_2d2

    .line 1184
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v10, ".gvs+"

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2d2
    if-eqz v5, :cond_2ee

    .line 1185
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ".player+"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1186
    :cond_2ee
    move-object v2, v6

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    xor-int/2addr v2, v15

    if-eqz v2, :cond_317

    const-string v2, ";po_token="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object v10, v6

    check-cast v10, Ljava/lang/Iterable;

    const-string v4, ","

    move-object v11, v4

    check-cast v11, Ljava/lang/CharSequence;

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x3e

    const/16 v18, 0x0

    invoke-static/range {v10 .. v18}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_317
    if-eqz v3, :cond_322

    const-string v2, ";visitor_data="

    .line 1187
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1189
    :cond_322
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "toString(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "--extractor-args"

    invoke-virtual {v8, v2, v1}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    if-eqz p14, :cond_337

    const-string v1, "-v"

    .line 1190
    invoke-virtual {v8, v1}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    .line 1193
    :cond_337
    sget-object v1, Lcom/ak/grab/CookieStore;->INSTANCE:Lcom/ak/grab/CookieStore;

    invoke-virtual {v1, v0}, Lcom/ak/grab/CookieStore;->dumpIfAny(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_35b

    .line 1194
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_35b

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_35b

    .line 1195
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "--cookies"

    invoke-virtual {v8, v1, v0}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    :cond_35b
    return-object v8

    :array_35c
    .array-data 2
        0x2fs
        0x5cs
    .end array-data
.end method

.method static synthetic buildRequest$default(Lcom/ak/grab/Engine;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;ZLjava/lang/String;ILjava/lang/Object;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;
    .registers 35

    move/from16 v0, p16

    and-int/lit16 v0, v0, 0x4000

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    move-object/from16 v16, v0

    goto :goto_c

    :cond_a
    move-object/from16 v16, p15

    :goto_c
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    move/from16 v10, p9

    move-object/from16 v11, p10

    move-object/from16 v12, p11

    move-object/from16 v13, p12

    move-object/from16 v14, p13

    move/from16 v15, p14

    .line 1068
    invoke-direct/range {v1 .. v16}, Lcom/ak/grab/Engine;->buildRequest(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;ZLjava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    move-result-object v0

    return-object v0
.end method

.method private final cleanupFragments(Ljava/io/File;)V
    .registers 8

    .line 1043
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/ak/grab/Engine;

    .line 1044
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_3b

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 1947
    array-length v0, p1

    const/4 v1, 0x0

    :goto_10
    if-ge v1, v0, :cond_38

    aget-object v2, p1, v1

    .line 1045
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_35

    new-instance v3, Lkotlin/text/Regex;

    const-string v4, "\\.f[0-9]+\\."

    invoke-direct {v3, v4}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "getName(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Lkotlin/text/Regex;->containsMatchIn(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_35

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    :cond_35
    add-int/lit8 v1, v1, 0x1

    goto :goto_10

    .line 1948
    :cond_38
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_3c

    :cond_3b
    const/4 p1, 0x0

    .line 1043
    :goto_3c
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3f
    .catchall {:try_start_0 .. :try_end_3f} :catchall_40

    goto :goto_4a

    :catchall_40
    move-exception p1

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_4a
    return-void
.end method

.method private final collectNew(Ljava/io/File;Ljava/lang/String;J)Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "J)",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    const-wide/16 v0, 0x0

    if-eqz p2, :cond_22

    .line 1273
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1274
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_22

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_22

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    cmp-long v3, v3, v0

    if-lez v3, :cond_22

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_22
    const/16 v2, 0xbb8

    int-to-long v2, v2

    sub-long/2addr p3, v2

    .line 1277
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1278
    invoke-static {p1}, Lkotlin/io/FilesKt;->walkTopDown(Ljava/io/File;)Lkotlin/io/FileTreeWalk;

    move-result-object p1

    check-cast p1, Lkotlin/sequences/Sequence;

    .line 1279
    sget-object v3, Lcom/ak/grab/Engine$collectNew$1;->INSTANCE:Lcom/ak/grab/Engine$collectNew$1;

    check-cast v3, Lkotlin/jvm/functions/Function1;

    invoke-static {p1, v3}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object p1

    .line 1280
    new-instance v3, Lcom/ak/grab/Engine$collectNew$2;

    invoke-direct {v3, p3, p4}, Lcom/ak/grab/Engine$collectNew$2;-><init>(J)V

    check-cast v3, Lkotlin/jvm/functions/Function1;

    invoke-static {p1, v3}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object p1

    .line 1954
    invoke-interface {p1}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_48
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_58

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/io/File;

    .line 1281
    invoke-virtual {v2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_48

    .line 1282
    :cond_58
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_7c

    if-eqz p2, :cond_7c

    .line 1284
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1285
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_7c

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p2

    if-eqz p2, :cond_7c

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide p2

    cmp-long p2, p2, v0

    if-lez p2, :cond_7c

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1288
    :cond_7c
    check-cast v2, Ljava/lang/Iterable;

    .line 1956
    new-instance p1, Lcom/ak/grab/Engine$collectNew$$inlined$sortedBy$1;

    invoke-direct {p1}, Lcom/ak/grab/Engine$collectNew$$inlined$sortedBy$1;-><init>()V

    check-cast p1, Ljava/util/Comparator;

    invoke-static {v2, p1}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method private final collectionFor(Ljava/lang/String;)Landroid/net/Uri;
    .registers 7

    const-string v0, "video/"

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    .line 1305
    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    const-string v4, "EXTERNAL_CONTENT_URI"

    if-eqz v0, :cond_13

    sget-object p1, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-static {p1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_26

    :cond_13
    const-string v0, "audio/"

    .line 1306
    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_21

    sget-object p1, Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-static {p1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_26

    .line 1307
    :cond_21
    sget-object p1, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-static {p1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_26
    return-object p1
.end method

.method public static synthetic download$default(Lcom/ak/grab/Engine;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;
    .registers 26

    move/from16 v0, p11

    and-int/lit8 v1, v0, 0x10

    if-eqz v1, :cond_a

    const-string v1, "mp3"

    move-object v7, v1

    goto :goto_c

    :cond_a
    move-object/from16 v7, p5

    :goto_c
    and-int/lit8 v1, v0, 0x20

    if-eqz v1, :cond_14

    const-string v1, "192"

    move-object v8, v1

    goto :goto_16

    :cond_14
    move-object/from16 v8, p6

    :goto_16
    and-int/lit8 v1, v0, 0x40

    const/4 v2, 0x0

    if-eqz v1, :cond_1d

    move v9, v2

    goto :goto_1f

    :cond_1d
    move/from16 v9, p7

    :goto_1f
    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_26

    const/4 v1, 0x0

    move-object v10, v1

    goto :goto_28

    :cond_26
    move-object/from16 v10, p8

    :goto_28
    and-int/lit16 v0, v0, 0x100

    if-eqz v0, :cond_2e

    move v11, v2

    goto :goto_30

    :cond_2e
    move/from16 v11, p9

    :goto_30
    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v12, p10

    .line 232
    invoke-virtual/range {v2 .. v12}, Lcom/ak/grab/Engine;->download(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;ZLkotlin/jvm/functions/Function1;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static final download$lambda$17(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;ZLkotlin/jvm/functions/Function1;)V
    .registers 29

    move-object/from16 v13, p0

    move-object/from16 v14, p1

    move-object/from16 v15, p10

    const-string v0, "$id"

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$ctx"

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$rawUrl"

    move-object/from16 v4, p2

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$mode"

    move-object/from16 v5, p3

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$quality"

    move-object/from16 v6, p4

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$audioFormat"

    move-object/from16 v7, p5

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$bitrate"

    move-object/from16 v8, p6

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$emit"

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_38
    sget-object v0, Lcom/ak/grab/Engine;->slots:Ljava/util/concurrent/Semaphore;

    .line 249
    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->acquire()V
    :try_end_3d
    .catch Ljava/lang/InterruptedException; {:try_start_38 .. :try_end_3d} :catch_185

    sget-object v16, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    const/4 v1, 0x0

    sput-boolean v1, Lcom/ak/grab/Engine;->canceled:Z

    sget-object v1, Lcom/ak/grab/Engine;->stopped:Ljava/util/Set;

    .line 251
    invoke-interface {v1}, Ljava/util/Set;->clear()V

    const/16 v17, 0x0

    move-object/from16 v1, v16

    move-object/from16 v2, p1

    move-object/from16 v3, p0

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move/from16 v9, p7

    move-object/from16 v10, p8

    move/from16 v11, p9

    move-object/from16 v12, p10

    .line 253
    :try_start_61
    invoke-direct/range {v1 .. v12}, Lcom/ak/grab/Engine;->downloadNow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;ZLkotlin/jvm/functions/Function1;)V
    :try_end_64
    .catchall {:try_start_61 .. :try_end_64} :catchall_b7

    sget-object v1, Lcom/ak/grab/Engine;->jobs:Ljava/util/concurrent/ConcurrentHashMap;

    .line 257
    invoke-virtual {v1, v13}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/ak/grab/Engine;->procs:Ljava/util/concurrent/ConcurrentHashMap;

    .line 258
    invoke-virtual {v1, v13}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 259
    sget-object v1, Lcom/ak/grab/JobStore;->INSTANCE:Lcom/ak/grab/JobStore;

    invoke-virtual {v1, v14, v13}, Lcom/ak/grab/JobStore;->remove(Landroid/content/Context;Ljava/lang/String;)V

    .line 260
    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    .line 261
    invoke-virtual/range {v16 .. v16}, Lcom/ak/grab/Engine;->summary()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "jobs"

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    const/16 v7, 0xe

    const/4 v8, 0x0

    move-object/from16 p0, v16

    move-object/from16 p1, v1

    move-object/from16 p2, v2

    move-wide/from16 p3, v3

    move-wide/from16 p5, v5

    move-object/from16 p7, v0

    move/from16 p8, v7

    move-object/from16 p9, v8

    .line 262
    invoke-static/range {p0 .. p9}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-interface {v15, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 265
    :try_start_9b
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    sget-object v1, Lcom/ak/grab/Engine;->notify:Lkotlin/jvm/functions/Function1;

    if-eqz v1, :cond_a6

    invoke-interface {v1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v17, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_a6
    invoke-static/range {v17 .. v17}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a9
    .catchall {:try_start_9b .. :try_end_a9} :catchall_ab

    goto/16 :goto_12d

    :catchall_ab
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_12d

    :catchall_b7
    move-exception v0

    move-object v1, v0

    :try_start_b9
    sget-object v0, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    const-string v3, "error"

    .line 255
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_c7

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_c7
    invoke-direct {v0, v2}, Lcom/ak/grab/Engine;->friendly(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x1c

    const/4 v11, 0x0

    move-object v2, v0

    invoke-static/range {v2 .. v11}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "jobId"

    invoke-virtual {v1, v2, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "put(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v15, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_e6
    .catchall {:try_start_b9 .. :try_end_e6} :catchall_12e

    sget-object v1, Lcom/ak/grab/Engine;->jobs:Ljava/util/concurrent/ConcurrentHashMap;

    .line 257
    invoke-virtual {v1, v13}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/ak/grab/Engine;->procs:Ljava/util/concurrent/ConcurrentHashMap;

    .line 258
    invoke-virtual {v1, v13}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 259
    sget-object v1, Lcom/ak/grab/JobStore;->INSTANCE:Lcom/ak/grab/JobStore;

    invoke-virtual {v1, v14, v13}, Lcom/ak/grab/JobStore;->remove(Landroid/content/Context;Ljava/lang/String;)V

    sget-object v1, Lcom/ak/grab/Engine;->slots:Ljava/util/concurrent/Semaphore;

    .line 260
    invoke-virtual {v1}, Ljava/util/concurrent/Semaphore;->release()V

    .line 261
    invoke-virtual {v0}, Lcom/ak/grab/Engine;->summary()Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "jobs"

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/16 v8, 0xe

    const/4 v9, 0x0

    move-object/from16 p0, v0

    move-object/from16 p1, v2

    move-object/from16 p2, v3

    move-wide/from16 p3, v4

    move-wide/from16 p5, v6

    move-object/from16 p7, v1

    move/from16 p8, v8

    move-object/from16 p9, v9

    .line 262
    invoke-static/range {p0 .. p9}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {v15, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 265
    :try_start_11f
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    sget-object v0, Lcom/ak/grab/Engine;->notify:Lkotlin/jvm/functions/Function1;

    if-eqz v0, :cond_12a

    invoke-interface {v0, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v17, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_12a
    invoke-static/range {v17 .. v17}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_12d
    .catchall {:try_start_11f .. :try_end_12d} :catchall_ab

    :goto_12d
    return-void

    :catchall_12e
    move-exception v0

    move-object v1, v0

    sget-object v0, Lcom/ak/grab/Engine;->jobs:Ljava/util/concurrent/ConcurrentHashMap;

    .line 257
    invoke-virtual {v0, v13}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/ak/grab/Engine;->procs:Ljava/util/concurrent/ConcurrentHashMap;

    .line 258
    invoke-virtual {v0, v13}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 259
    sget-object v0, Lcom/ak/grab/JobStore;->INSTANCE:Lcom/ak/grab/JobStore;

    invoke-virtual {v0, v14, v13}, Lcom/ak/grab/JobStore;->remove(Landroid/content/Context;Ljava/lang/String;)V

    sget-object v0, Lcom/ak/grab/Engine;->slots:Ljava/util/concurrent/Semaphore;

    .line 260
    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    sget-object v0, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    .line 261
    invoke-virtual {v0}, Lcom/ak/grab/Engine;->summary()Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "jobs"

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    const/16 v9, 0xe

    const/4 v10, 0x0

    move-object/from16 p0, v0

    move-object/from16 p1, v3

    move-object/from16 p2, v4

    move-wide/from16 p3, v5

    move-wide/from16 p5, v7

    move-object/from16 p7, v2

    move/from16 p8, v9

    move-object/from16 p9, v10

    .line 262
    invoke-static/range {p0 .. p9}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {v15, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 265
    :try_start_16b
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    sget-object v0, Lcom/ak/grab/Engine;->notify:Lkotlin/jvm/functions/Function1;

    if-eqz v0, :cond_176

    invoke-interface {v0, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v17, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_176
    invoke-static/range {v17 .. v17}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_179
    .catchall {:try_start_16b .. :try_end_179} :catchall_17a

    goto :goto_184

    :catchall_17a
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_184
    throw v1

    :catch_185
    sget-object v0, Lcom/ak/grab/Engine;->jobs:Ljava/util/concurrent/ConcurrentHashMap;

    .line 249
    invoke-virtual {v0, v13}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private final downloadNow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;ZLkotlin/jvm/functions/Function1;)V
    .registers 78
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/lang/String;",
            "Z",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lorg/json/JSONObject;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v15, p0

    move-object/from16 v14, p2

    move-object/from16 v11, p3

    move-object/from16 v13, p4

    move-object/from16 v12, p9

    move-object/from16 v10, p11

    const-string v9, "tv_simply"

    const-string v8, "ios"

    const-string v6, "android_vr"

    const-string v7, "put(...)"

    const-string v4, "jobId"

    const-string v5, "resolved to "

    const-string v3, "stage: resolved to "

    const-string v1, "stage: resolve link "

    sget-object v2, Lcom/ak/grab/Engine;->jobs:Ljava/util/concurrent/ConcurrentHashMap;

    .line 285
    invoke-virtual {v2, v14}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v17, v2

    move-object/from16 v2, v16

    check-cast v2, Lcom/ak/grab/Job;

    move-object/from16 v16, v9

    .line 286
    new-instance v9, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v9}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    if-eqz v2, :cond_37

    invoke-virtual {v2}, Lcom/ak/grab/Job;->getTitle()Ljava/lang/String;

    move-result-object v18

    if-nez v18, :cond_3b

    :cond_37
    invoke-direct {v15, v11}, Lcom/ak/grab/Engine;->titleOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    :cond_3b
    move-object/from16 v19, v3

    move-object/from16 v3, v18

    iput-object v3, v9, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 287
    new-instance v3, Lcom/ak/grab/Engine$downloadNow$out$1;

    invoke-direct {v3, v9, v14, v2, v10}, Lcom/ak/grab/Engine$downloadNow$out$1;-><init>(Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/lang/String;Lcom/ak/grab/Job;Lkotlin/jvm/functions/Function1;)V

    check-cast v3, Lkotlin/jvm/functions/Function1;

    const/4 v2, 0x1

    .line 320
    :try_start_49
    invoke-virtual/range {p0 .. p1}, Lcom/ak/grab/Engine;->init(Landroid/content/Context;)Z

    move-result v18
    :try_end_4d
    .catchall {:try_start_49 .. :try_end_4d} :catchall_d28

    const-string v10, ""

    if-nez v18, :cond_c4

    :try_start_51
    const-string v5, "error"

    .line 322
    sget-object v1, Lcom/ak/grab/ErrorText;->INSTANCE:Lcom/ak/grab/ErrorText;

    sget-object v6, Lcom/ak/grab/Engine;->error:Ljava/lang/String;

    if-nez v6, :cond_5a

    goto :goto_5b

    :cond_5a
    move-object v10, v6

    :goto_5b
    invoke-virtual {v1, v10}, Lcom/ak/grab/ErrorText;->engineStart(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6
    :try_end_5f
    .catchall {:try_start_51 .. :try_end_5f} :catchall_b3

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/16 v13, 0x1c

    const/16 v16, 0x0

    move-object/from16 v1, p0

    move-object v2, v5

    move-object v5, v3

    move-object v3, v6

    move-object/from16 v29, v4

    move-object v6, v5

    move-wide v4, v8

    move-object v9, v6

    move-object v8, v7

    move-wide v6, v10

    move-object v11, v8

    move-object v8, v12

    move-object v12, v9

    move v9, v13

    move-object/from16 v10, v16

    :try_start_7a
    invoke-static/range {v1 .. v10}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-interface {v12, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_81
    .catchall {:try_start_7a .. :try_end_81} :catchall_b0

    sget-object v1, Lcom/ak/grab/Engine;->procs:Ljava/util/concurrent/ConcurrentHashMap;

    .line 554
    invoke-virtual {v1, v14}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 555
    invoke-virtual/range {v17 .. v17}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v1

    const/4 v7, 0x1

    if-gt v1, v7, :cond_af

    const-string v1, "idle"

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x1e

    const/4 v9, 0x0

    move-object/from16 p1, p0

    move-object/from16 p2, v1

    move-object/from16 p3, v2

    move-wide/from16 p4, v3

    move-wide/from16 p6, v5

    move-object/from16 p8, v7

    move/from16 p9, v8

    move-object/from16 p10, v9

    invoke-static/range {p1 .. p10}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-interface {v12, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_af
    return-void

    :catchall_b0
    move-exception v0

    const/4 v7, 0x1

    goto :goto_b9

    :catchall_b3
    move-exception v0

    move-object v12, v3

    move-object/from16 v29, v4

    move-object v11, v7

    move v7, v2

    :goto_b9
    move-object v10, v0

    move-object/from16 v65, v11

    move-object v13, v12

    :goto_bd
    move-object v12, v14

    move-object v14, v15

    move-object/from16 v11, v29

    move v15, v7

    goto/16 :goto_d31

    :cond_c4
    move-object/from16 v29, v4

    move-object v4, v3

    move-object v3, v7

    move v7, v2

    .line 325
    :try_start_c9
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    move-object/from16 v18, v10

    .line 326
    new-instance v10, Ljava/io/File;

    move-object/from16 v20, v9

    const/4 v9, 0x0

    invoke-virtual {v2, v9}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v21
    :try_end_d8
    .catchall {:try_start_c9 .. :try_end_d8} :catchall_d1e

    if-nez v21, :cond_e5

    :try_start_da
    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v21
    :try_end_de
    .catchall {:try_start_da .. :try_end_de} :catchall_df

    goto :goto_e5

    :catchall_df
    move-exception v0

    move-object v10, v0

    move-object/from16 v65, v3

    move-object v13, v4

    goto :goto_bd

    :cond_e5
    :goto_e5
    move-object/from16 v7, v21

    :try_start_e7
    const-string v9, "dl"

    invoke-direct {v10, v7, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 327
    invoke-virtual {v10}, Ljava/io/File;->mkdirs()Z

    .line 328
    sget-object v7, Lcom/ak/grab/JobStore;->INSTANCE:Lcom/ak/grab/JobStore;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V
    :try_end_f9
    .catchall {:try_start_e7 .. :try_end_f9} :catchall_d14

    move-object/from16 v21, v10

    move-object/from16 v10, v29

    .line 329
    :try_start_fd
    invoke-virtual {v9, v10, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_100
    .catchall {:try_start_fd .. :try_end_100} :catchall_d0c

    move-object/from16 v22, v3

    :try_start_102
    const-string v3, "url"

    .line 330
    invoke-virtual {v9, v3, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "mode"

    invoke-virtual {v9, v3, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "quality"
    :try_end_10e
    .catchall {:try_start_102 .. :try_end_10e} :catchall_d04

    move-object/from16 v29, v10

    move-object/from16 v10, p5

    :try_start_112
    invoke-virtual {v9, v3, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "audioFormat"

    move-object/from16 v10, p6

    .line 331
    invoke-virtual {v9, v3, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "bitrate"

    move-object/from16 v10, p7

    invoke-virtual {v9, v3, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "playlist"

    move/from16 v10, p8

    invoke-virtual {v9, v3, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 332
    move-object v3, v12

    check-cast v3, Ljava/lang/CharSequence;
    :try_end_12d
    .catchall {:try_start_112 .. :try_end_12d} :catchall_cfd

    if-eqz v3, :cond_148

    :try_start_12f
    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_136

    goto :goto_148

    :cond_136
    const-string v3, "formatId"

    invoke-virtual {v9, v3, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_13b
    .catchall {:try_start_12f .. :try_end_13b} :catchall_13c

    goto :goto_148

    :catchall_13c
    move-exception v0

    move-object v10, v0

    move-object v13, v4

    move-object v12, v14

    move-object v14, v15

    move-object/from16 v65, v22

    move-object/from16 v11, v29

    :goto_145
    const/4 v15, 0x1

    goto/16 :goto_d31

    .line 333
    :cond_148
    :goto_148
    :try_start_148
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 328
    invoke-virtual {v7, v2, v9}, Lcom/ak/grab/JobStore;->save(Landroid/content/Context;Lorg/json/JSONObject;)V

    const-string v3, "log"

    const/16 v7, 0x78

    .line 335
    invoke-static {v11, v7}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7
    :try_end_162
    .catchall {:try_start_148 .. :try_end_162} :catchall_cfd

    const-wide/16 v23, 0x0

    const-wide/16 v25, 0x0

    const/4 v9, 0x0

    const/16 v27, 0x1c

    const/16 v30, 0x0

    move-object/from16 v1, p0

    move-object/from16 v31, v2

    move-object v2, v3

    move-object/from16 v32, v19

    move-object/from16 v33, v22

    move-object v3, v7

    move-object v7, v4

    move-object/from16 v34, v5

    move-wide/from16 v4, v23

    move-object/from16 v36, v6

    move-object/from16 v35, v7

    move-wide/from16 v6, v25

    move-object/from16 v37, v8

    move-object v8, v9

    move-object/from16 v39, v16

    move-object/from16 v38, v20

    move/from16 v9, v27

    move-object/from16 v40, v18

    move-object/from16 p1, v21

    move-object/from16 v41, v29

    move-object/from16 v10, v30

    :try_start_191
    invoke-static/range {v1 .. v10}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_195
    .catchall {:try_start_191 .. :try_end_195} :catchall_cf3

    move-object/from16 v10, v35

    :try_start_197
    invoke-interface {v10, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 336
    invoke-direct {v15, v11}, Lcom/ak/grab/Engine;->resolveLink(Ljava/lang/String;)Lkotlin/Pair;

    move-result-object v1

    invoke-virtual {v1}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v1}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v16, v1

    check-cast v16, Ljava/lang/String;

    const-string v2, "log"

    const/16 v1, 0xa0

    .line 337
    invoke-static {v11, v1}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    move-object/from16 v4, v32

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_1c4
    .catchall {:try_start_197 .. :try_end_1c4} :catchall_cec

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x1c

    const/16 v18, 0x0

    move-object/from16 v1, p0

    move-object v13, v10

    move-object/from16 v10, v18

    :try_start_1d2
    invoke-static/range {v1 .. v10}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-interface {v13, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1d9
    .catchall {:try_start_1d2 .. :try_end_1d9} :catchall_cea

    const-string v10, "raw"

    if-eqz v16, :cond_244

    :try_start_1dd
    const-string v2, "error"

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    .line 339
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    new-instance v3, Ljava/lang/StringBuilder;

    move-object/from16 v8, v34

    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v10, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v8

    const/16 v9, 0xc

    const/4 v10, 0x0

    move-object/from16 v1, p0

    move-object/from16 v3, v16

    invoke-static/range {v1 .. v10}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-interface {v13, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_209
    .catchall {:try_start_1dd .. :try_end_209} :catchall_238

    sget-object v1, Lcom/ak/grab/Engine;->procs:Ljava/util/concurrent/ConcurrentHashMap;

    .line 554
    invoke-virtual {v1, v14}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 555
    invoke-virtual/range {v17 .. v17}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v1

    const/4 v9, 0x1

    if-gt v1, v9, :cond_237

    const-string v1, "idle"

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x1e

    const/4 v9, 0x0

    move-object/from16 p1, p0

    move-object/from16 p2, v1

    move-object/from16 p3, v2

    move-wide/from16 p4, v3

    move-wide/from16 p6, v5

    move-object/from16 p8, v7

    move/from16 p9, v8

    move-object/from16 p10, v9

    invoke-static/range {p1 .. p10}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-interface {v13, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_237
    return-void

    :catchall_238
    move-exception v0

    const/4 v9, 0x1

    :goto_23a
    move-object v10, v0

    move-object v12, v14

    move-object v14, v15

    move-object/from16 v65, v33

    move-object/from16 v11, v41

    move v15, v9

    goto/16 :goto_d31

    :cond_244
    const/4 v9, 0x1

    .line 343
    :try_start_245
    new-instance v1, Lkotlin/text/Regex;

    const-string v2, "(?i)(youtube\\.com|youtu\\.be)"

    invoke-direct {v1, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    move-object v2, v11

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Lkotlin/text/Regex;->containsMatchIn(Ljava/lang/CharSequence;)Z

    move-result v1

    .line 347
    new-instance v8, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v8}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 348
    new-instance v6, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v6}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 349
    new-instance v7, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v7}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 350
    new-instance v4, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v4, v9}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 351
    invoke-direct {v15, v11}, Lcom/ak/grab/Engine;->videoIdOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v23
    :try_end_26b
    .catchall {:try_start_245 .. :try_end_26b} :catchall_ce0

    if-eqz v1, :cond_28b

    .line 353
    :try_start_26d
    new-instance v2, Ljava/lang/Thread;

    .line 370
    new-instance v3, Lcom/ak/grab/Engine$$ExternalSyntheticLambda8;

    move-object/from16 v20, v3

    move-object/from16 v21, v13

    move-object/from16 v22, v31

    move-object/from16 v24, v8

    move-object/from16 v25, v6

    move-object/from16 v26, v7

    move-object/from16 v27, v4

    invoke-direct/range {v20 .. v27}, Lcom/ak/grab/Engine$$ExternalSyntheticLambda8;-><init>(Lkotlin/jvm/functions/Function1;Landroid/content/Context;Ljava/lang/String;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/util/concurrent/CountDownLatch;)V

    .line 353
    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 370
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V
    :try_end_288
    .catchall {:try_start_26d .. :try_end_288} :catchall_289

    goto :goto_28e

    :catchall_289
    move-exception v0

    goto :goto_23a

    .line 372
    :cond_28b
    :try_start_28b
    invoke-virtual {v4}, Ljava/util/concurrent/CountDownLatch;->countDown()V
    :try_end_28e
    .catchall {:try_start_28b .. :try_end_28e} :catchall_ce0

    :goto_28e
    const/4 v5, 0x0

    if-eqz v1, :cond_2f2

    const/4 v1, 0x5

    :try_start_292
    new-array v1, v1, [Lkotlin/Triple;

    .line 376
    new-instance v2, Lkotlin/Triple;

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v9, "android_vr, no token"

    move-object/from16 v5, v36

    invoke-direct {v2, v5, v3, v9}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 377
    new-instance v2, Lkotlin/Triple;

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    const-string v3, "android_vr + PO token"

    invoke-direct {v2, v5, v9, v3}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v3, 0x1

    aput-object v2, v1, v3

    .line 378
    new-instance v2, Lkotlin/Triple;

    const-string v5, "web"

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    const-string v3, "web + PO token"

    invoke-direct {v2, v5, v9, v3}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v3, 0x2

    aput-object v2, v1, v3

    .line 379
    new-instance v2, Lkotlin/Triple;

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    move-object/from16 v9, v37

    invoke-direct {v2, v9, v5, v9}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v5, 0x3

    aput-object v2, v1, v5

    .line 380
    new-instance v2, Lkotlin/Triple;

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    move-object/from16 v3, v39

    invoke-direct {v2, v3, v5, v3}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v3, 0x4

    aput-object v2, v1, v3

    .line 375
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1
    :try_end_2e4
    .catchall {:try_start_292 .. :try_end_2e4} :catchall_2e8

    move-object/from16 v17, v1

    const/4 v5, 0x0

    goto :goto_305

    :catchall_2e8
    move-exception v0

    move-object v10, v0

    move-object v12, v14

    move-object v14, v15

    :goto_2ec
    move-object/from16 v65, v33

    move-object/from16 v11, v41

    goto/16 :goto_145

    .line 381
    :cond_2f2
    :try_start_2f2
    new-instance v1, Lkotlin/Triple;

    const/4 v5, 0x0

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "default"

    const/4 v9, 0x0

    invoke-direct {v1, v9, v2, v3}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    move-object/from16 v17, v1

    .line 383
    :goto_305
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 388
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 390
    invoke-interface/range {v17 .. v17}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v18

    move v1, v5

    move/from16 v19, v1

    move-object/from16 v20, v40

    :goto_317
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v16
    :try_end_31b
    .catchall {:try_start_2f2 .. :try_end_31b} :catchall_cea

    if-eqz v16, :cond_a10

    :try_start_31d
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Lkotlin/Triple;

    invoke-virtual/range {v16 .. v16}, Lkotlin/Triple;->component1()Ljava/lang/Object;

    move-result-object v21

    check-cast v21, Ljava/lang/String;

    invoke-virtual/range {v16 .. v16}, Lkotlin/Triple;->component2()Ljava/lang/Object;

    move-result-object v22

    check-cast v22, Ljava/lang/Boolean;

    invoke-virtual/range {v22 .. v22}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v22

    invoke-virtual/range {v16 .. v16}, Lkotlin/Triple;->component3()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v5, v16

    check-cast v5, Ljava/lang/String;

    .line 391
    move-object/from16 v16, v9

    check-cast v16, Ljava/util/Collection;

    invoke-interface/range {v16 .. v16}, Ljava/util/Collection;->isEmpty()Z

    move-result v16

    const/16 v23, 0x1

    xor-int/lit8 v16, v16, 0x1

    if-nez v16, :cond_a10

    add-int/lit8 v1, v1, 0x1

    move-wide/from16 v24, v2

    .line 393
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    move-object/from16 v16, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v26, v6

    const-string v6, "ak-"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "-"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    sget-object v2, Lcom/ak/grab/Engine;->procs:Ljava/util/concurrent/ConcurrentHashMap;

    .line 394
    check-cast v2, Ljava/util/Map;

    invoke-interface {v2, v14, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "log"

    .line 395
    invoke-interface/range {v17 .. v17}, Ljava/util/List;->size()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v27, v6

    const-string v6, "Attempt "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "/"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ": "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-wide/16 v4, 0x0

    const-wide/16 v28, 0x0

    const/16 v30, 0x0

    const/16 v32, 0x1c

    const/16 v34, 0x0

    move/from16 v35, v1

    move-object/from16 v1, p0

    move-wide/from16 v42, v24

    move-object/from16 v6, v16

    move-object/from16 v46, v6

    move-object/from16 v45, v7

    move-object/from16 v44, v26

    move-object/from16 v47, v27

    move-wide/from16 v6, v28

    move-object/from16 v48, v8

    move-object/from16 v8, v30

    move-object/from16 v49, v9

    move/from16 v9, v32

    move-object/from16 v50, v10

    move-object/from16 v10, v34

    invoke-static/range {v1 .. v10}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-interface {v13, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3d7
    .catchall {:try_start_31d .. :try_end_3d7} :catchall_a09

    if-eqz v22, :cond_3f8

    :try_start_3d9
    const-string v2, "log"

    const-string v3, "Waiting for the PO token\u2026"

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x1c

    const/4 v10, 0x0

    move-object/from16 v1, p0

    .line 397
    invoke-static/range {v1 .. v10}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-interface {v13, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 398
    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x1e

    move-object/from16 v10, v46

    invoke-virtual {v10, v2, v3, v1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_3f7
    .catchall {:try_start_3d9 .. :try_end_3f7} :catchall_2e8

    goto :goto_3fa

    :cond_3f8
    move-object/from16 v10, v46

    .line 400
    :goto_3fa
    :try_start_3fa
    new-instance v9, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v9}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V
    :try_end_3ff
    .catchall {:try_start_3fa .. :try_end_3ff} :catchall_a09

    move-object/from16 v8, v48

    .line 404
    :try_start_401
    iget-object v1, v8, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    move-object/from16 v16, v1

    check-cast v16, Ljava/lang/String;
    :try_end_407
    .catchall {:try_start_401 .. :try_end_407} :catchall_958

    move-object/from16 v7, v44

    :try_start_409
    iget-object v1, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    move-object/from16 v23, v1

    check-cast v23, Ljava/lang/String;
    :try_end_40f
    .catchall {:try_start_409 .. :try_end_40f} :catchall_946

    move-object/from16 v6, v45

    :try_start_411
    iget-object v1, v6, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    move-object/from16 v24, v1

    check-cast v24, Ljava/lang/String;
    :try_end_417
    .catchall {:try_start_411 .. :try_end_417} :catchall_932

    move-object/from16 v1, p0

    move-object/from16 v2, v31

    move-object v3, v11

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v51, v6

    move-object/from16 v6, p6

    move-object/from16 v52, v7

    move-object/from16 v7, p7

    move-object/from16 v53, v8

    move/from16 v8, p8

    move-object/from16 v54, v9

    move-object/from16 v9, v21

    move-object/from16 v25, v10

    move/from16 v10, v22

    move-object/from16 p3, v11

    move-object/from16 v11, v16

    move-object/from16 v12, v23

    move-object/from16 v55, v13

    move-object/from16 v13, v24

    move-object/from16 v14, p1

    move/from16 v15, p10

    move-object/from16 v16, p9

    .line 402
    :try_start_444
    invoke-direct/range {v1 .. v16}, Lcom/ak/grab/Engine;->buildRequest(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;ZLjava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    move-result-object v1

    .line 406
    invoke-static {}, Lcom/yausername/youtubedl_android/YoutubeDL;->getInstance()Lcom/yausername/youtubedl_android/YoutubeDL;

    move-result-object v2

    new-instance v3, Lcom/ak/grab/Engine$downloadNow$3;
    :try_end_44e
    .catchall {:try_start_444 .. :try_end_44e} :catchall_91a

    move-object/from16 v15, v38

    move-object/from16 v4, v54

    move-object/from16 v14, v55

    :try_start_454
    invoke-direct {v3, v14, v4, v15}, Lcom/ak/grab/Engine$downloadNow$3;-><init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;)V

    check-cast v3, Lkotlin/jvm/functions/Function3;

    move-object/from16 v13, v47

    invoke-virtual {v2, v1, v13, v3}, Lcom/yausername/youtubedl_android/YoutubeDL;->execute(Lcom/yausername/youtubedl_android/YoutubeDLRequest;Ljava/lang/String;Lkotlin/jvm/functions/Function3;)Lcom/yausername/youtubedl_android/YoutubeDLResponse;

    .line 419
    iget-object v1, v4, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;
    :try_end_462
    .catchall {:try_start_454 .. :try_end_462} :catchall_902

    move-object/from16 v12, p0

    move-object/from16 v11, p1

    move-wide/from16 v9, v42

    :try_start_468
    invoke-direct {v12, v11, v1, v9, v10}, Lcom/ak/grab/Engine;->collectNew(Ljava/io/File;Ljava/lang/String;J)Ljava/util/List;

    move-result-object v1

    .line 420
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_8ca

    const-string v2, "audio"

    move-object/from16 v8, p4

    .line 421
    invoke-static {v8, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2
    :try_end_47a
    .catchall {:try_start_468 .. :try_end_47a} :catchall_8ea

    if-nez v2, :cond_621

    :try_start_47c
    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    .line 1929
    instance-of v3, v2, Ljava/util/Collection;
    :try_end_481
    .catchall {:try_start_47c .. :try_end_481} :catchall_602

    if-eqz v3, :cond_4a6

    :try_start_483
    move-object v3, v2

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3
    :try_end_48a
    .catchall {:try_start_483 .. :try_end_48a} :catchall_48d

    if-eqz v3, :cond_4a6

    goto :goto_4c0

    :catchall_48d
    move-exception v0

    move-object/from16 v63, p3

    move-wide/from16 v26, v9

    move-object v13, v14

    move-object/from16 v38, v15

    move-object/from16 v28, v51

    move-object/from16 v29, v52

    move-object/from16 v30, v53

    move-object v10, v0

    move-object v15, v11

    move-object v14, v12

    move-object/from16 v12, v31

    move-object/from16 v31, v40

    move-object/from16 v11, p2

    goto/16 :goto_96e

    .line 1930
    :cond_4a6
    :try_start_4a6
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4aa
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3
    :try_end_4ae
    .catchall {:try_start_4a6 .. :try_end_4ae} :catchall_602

    if-eqz v3, :cond_4c0

    :try_start_4b0
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    sget-object v4, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    .line 421
    invoke-direct {v4, v3}, Lcom/ak/grab/Engine;->hasAudio(Ljava/io/File;)Z

    move-result v3
    :try_end_4bc
    .catchall {:try_start_4b0 .. :try_end_4bc} :catchall_48d

    if-eqz v3, :cond_4aa

    goto/16 :goto_621

    :cond_4c0
    :goto_4c0
    :try_start_4c0
    const-string v2, "log"

    const-string v3, "The file has no audio track; retrying with a muxed format"
    :try_end_4c4
    .catchall {:try_start_4c0 .. :try_end_4c4} :catchall_602

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/16 v16, 0x0

    const/16 v23, 0x1c

    const/16 v24, 0x0

    move-object/from16 v1, p0

    move-object/from16 v8, v16

    move-wide/from16 v26, v9

    move/from16 v9, v23

    move-object/from16 v10, v24

    .line 422
    :try_start_4d8
    invoke-static/range {v1 .. v10}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_4dc
    .catchall {:try_start_4d8 .. :try_end_4dc} :catchall_600

    move-object/from16 v10, p11

    :try_start_4de
    invoke-interface {v10, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4e1
    .catchall {:try_start_4de .. :try_end_4e1} :catchall_5f0

    move-object/from16 v9, v53

    .line 425
    :try_start_4e3
    iget-object v1, v9, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    move-object/from16 v16, v1

    check-cast v16, Ljava/lang/String;
    :try_end_4e9
    .catchall {:try_start_4e3 .. :try_end_4e9} :catchall_5e5

    move-object/from16 v8, v52

    :try_start_4eb
    iget-object v1, v8, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    move-object/from16 v23, v1

    check-cast v23, Ljava/lang/String;
    :try_end_4f1
    .catchall {:try_start_4eb .. :try_end_4f1} :catchall_5da

    move-object/from16 v7, v51

    :try_start_4f3
    iget-object v1, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    move-object/from16 v24, v1

    check-cast v24, Ljava/lang/String;
    :try_end_4f9
    .catchall {:try_start_4f3 .. :try_end_4f9} :catchall_5cf

    move-object/from16 v1, p0

    move-object/from16 v2, v31

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v28, v7

    move-object/from16 v7, p7

    move-object/from16 v29, v8

    move/from16 v8, p8

    move-object/from16 v30, v9

    move-object/from16 v9, v21

    move/from16 v10, v22

    move-object/from16 p1, v11

    move-object/from16 v11, v16

    move-object/from16 v12, v23

    move-object/from16 v56, v13

    move-object/from16 v13, v24

    move-object/from16 v55, v14

    move-object/from16 v14, p1

    move-object/from16 v57, v15

    move/from16 v15, p10

    move-object/from16 v16, p9

    .line 423
    :try_start_527
    invoke-direct/range {v1 .. v16}, Lcom/ak/grab/Engine;->buildRequest(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;ZLjava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    move-result-object v1

    const-string v2, "-f"

    const-string v3, "b[ext=mp4]/b"

    .line 427
    invoke-virtual {v1, v2, v3}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    .line 428
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v3, v56

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "-mux"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/ak/grab/Engine;->procs:Ljava/util/concurrent/ConcurrentHashMap;

    .line 429
    check-cast v3, Ljava/util/Map;
    :try_end_54b
    .catchall {:try_start_527 .. :try_end_54b} :catchall_5c3

    move-object/from16 v11, p2

    :try_start_54d
    invoke-interface {v3, v11, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 430
    new-instance v3, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v3}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 431
    invoke-static {}, Lcom/yausername/youtubedl_android/YoutubeDL;->getInstance()Lcom/yausername/youtubedl_android/YoutubeDL;

    move-result-object v4

    new-instance v5, Lcom/ak/grab/Engine$downloadNow$5;
    :try_end_55b
    .catchall {:try_start_54d .. :try_end_55b} :catchall_5bd

    move-object/from16 v12, p11

    move-object/from16 v13, v57

    :try_start_55f
    invoke-direct {v5, v12, v3, v13}, Lcom/ak/grab/Engine$downloadNow$5;-><init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;)V

    check-cast v5, Lkotlin/jvm/functions/Function3;

    invoke-virtual {v4, v1, v2, v5}, Lcom/yausername/youtubedl_android/YoutubeDL;->execute(Lcom/yausername/youtubedl_android/YoutubeDLRequest;Ljava/lang/String;Lkotlin/jvm/functions/Function3;)Lcom/yausername/youtubedl_android/YoutubeDLResponse;

    .line 436
    iget-object v1, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2
    :try_end_56f
    .catchall {:try_start_55f .. :try_end_56f} :catchall_5b6

    const/16 v4, 0x7d0

    int-to-long v4, v4

    sub-long/2addr v2, v4

    move-object/from16 v14, p0

    move-object/from16 v15, p1

    :try_start_577
    invoke-direct {v14, v15, v1, v2, v3}, Lcom/ak/grab/Engine;->collectNew(Ljava/io/File;Ljava/lang/String;J)Ljava/util/List;

    move-result-object v1

    .line 437
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5ab

    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    .line 1932
    instance-of v3, v2, Ljava/util/Collection;

    if-eqz v3, :cond_591

    move-object v3, v2

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_5ab

    .line 1933
    :cond_591
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_595
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5ab

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    sget-object v4, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    .line 437
    invoke-direct {v4, v3}, Lcom/ak/grab/Engine;->hasAudio(Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_595

    goto/16 :goto_632

    .line 438
    :cond_5ab
    new-instance v1, Ljava/io/IOException;

    const-string v2, "The downloaded file has no audio track"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_5b3
    .catchall {:try_start_577 .. :try_end_5b3} :catchall_5b3

    :catchall_5b3
    move-exception v0

    goto/16 :goto_614

    :catchall_5b6
    move-exception v0

    move-object/from16 v14, p0

    move-object/from16 v15, p1

    goto/16 :goto_614

    :catchall_5bd
    move-exception v0

    move-object/from16 v14, p0

    move-object/from16 v15, p1

    goto :goto_5ca

    :catchall_5c3
    move-exception v0

    move-object/from16 v14, p0

    move-object/from16 v15, p1

    move-object/from16 v11, p2

    :goto_5ca
    move-object/from16 v12, p11

    move-object/from16 v13, v57

    goto :goto_614

    :catchall_5cf
    move-exception v0

    move-object/from16 v28, v7

    move-object/from16 v29, v8

    move-object/from16 v30, v9

    move-object/from16 v55, v14

    move-object v13, v15

    goto :goto_5fa

    :catchall_5da
    move-exception v0

    move-object/from16 v29, v8

    move-object/from16 v30, v9

    move-object/from16 v55, v14

    move-object v13, v15

    move-object/from16 v28, v51

    goto :goto_5fa

    :catchall_5e5
    move-exception v0

    move-object/from16 v30, v9

    move-object/from16 v55, v14

    move-object v13, v15

    move-object/from16 v28, v51

    move-object/from16 v29, v52

    goto :goto_5fa

    :catchall_5f0
    move-exception v0

    move-object/from16 v55, v14

    move-object v13, v15

    move-object/from16 v28, v51

    move-object/from16 v29, v52

    move-object/from16 v30, v53

    :goto_5fa
    move-object v15, v11

    move-object v14, v12

    move-object/from16 v11, p2

    move-object v12, v10

    goto :goto_614

    :catchall_600
    move-exception v0

    goto :goto_605

    :catchall_602
    move-exception v0

    move-wide/from16 v26, v9

    :goto_605
    move-object/from16 v55, v14

    move-object v13, v15

    move-object/from16 v28, v51

    move-object/from16 v29, v52

    move-object/from16 v30, v53

    move-object v15, v11

    move-object v14, v12

    move-object/from16 v11, p2

    move-object/from16 v12, p11

    :goto_614
    move-object/from16 v63, p3

    move-object v10, v0

    move-object/from16 v38, v13

    move-object/from16 v12, v31

    move-object/from16 v31, v40

    move-object/from16 v13, v55

    goto/16 :goto_96e

    :cond_621
    :goto_621
    move-wide/from16 v26, v9

    move-object/from16 v55, v14

    move-object v13, v15

    move-object/from16 v28, v51

    move-object/from16 v29, v52

    move-object/from16 v30, v53

    move-object v15, v11

    move-object v14, v12

    move-object/from16 v11, p2

    move-object/from16 v12, p11

    .line 441
    :goto_632
    :try_start_632
    sget-object v2, Lcom/ak/grab/Settings;->INSTANCE:Lcom/ak/grab/Settings;
    :try_end_634
    .catchall {:try_start_632 .. :try_end_634} :catchall_8bf

    move-object/from16 v10, v31

    :try_start_636
    invoke-virtual {v2, v10}, Lcom/ak/grab/Settings;->trimStart(Landroid/content/Context;)I

    move-result v16

    .line 442
    sget-object v2, Lcom/ak/grab/Settings;->INSTANCE:Lcom/ak/grab/Settings;

    invoke-virtual {v2, v10}, Lcom/ak/grab/Settings;->trimEnd(Landroid/content/Context;)I

    move-result v21

    .line 443
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v22

    :goto_644
    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->hasNext()Z

    move-result v1
    :try_end_648
    .catchall {:try_start_636 .. :try_end_648} :catchall_8b8

    if-eqz v1, :cond_788

    :try_start_64a
    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v23, v1

    check-cast v23, Ljava/io/File;

    move-object/from16 v1, p0

    move-object v2, v10

    move-object/from16 v3, v23

    move/from16 v4, v16

    move/from16 v5, v21

    move-object/from16 v6, v55

    .line 444
    invoke-direct/range {v1 .. v6}, Lcom/ak/grab/Engine;->enforceCut(Landroid/content/Context;Ljava/io/File;IILkotlin/jvm/functions/Function1;)Lcom/ak/grab/Engine$Cut;

    move-result-object v1

    .line 445
    invoke-virtual {v1}, Lcom/ak/grab/Engine$Cut;->getFile()Ljava/io/File;

    move-result-object v9

    .line 446
    invoke-virtual {v1}, Lcom/ak/grab/Engine$Cut;->getTrimmed()Z

    move-result v1
    :try_end_669
    .catchall {:try_start_64a .. :try_end_669} :catchall_77e

    if-eqz v1, :cond_66d

    const/16 v19, 0x1

    .line 451
    :cond_66d
    :try_start_66d
    invoke-virtual {v14, v10, v9}, Lcom/ak/grab/Engine;->publish(Landroid/content/Context;Ljava/io/File;)Lcom/ak/grab/SavedFile;

    move-result-object v1
    :try_end_671
    .catchall {:try_start_66d .. :try_end_671} :catchall_678

    move-object/from16 v32, v9

    move-object v12, v10

    move-object/from16 v10, v55

    goto/16 :goto_6f6

    :catchall_678
    move-exception v0

    move-object v1, v0

    :try_start_67a
    const-string v2, "log"

    .line 453
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3
    :try_end_680
    .catchall {:try_start_67a .. :try_end_680} :catchall_77e

    if-nez v3, :cond_686

    :try_start_682
    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_686
    .catchall {:try_start_682 .. :try_end_686} :catchall_8b8

    :cond_686
    :try_start_686
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "publish: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " - keeping the file in the app\'s own folder"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_69f
    .catchall {:try_start_686 .. :try_end_69f} :catchall_77e

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/16 v24, 0x1c

    const/16 v31, 0x0

    move-object/from16 v1, p0

    move-object/from16 v32, v9

    move/from16 v9, v24

    move-object v12, v10

    move-object/from16 v10, v31

    :try_start_6b1
    invoke-static/range {v1 .. v10}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_6b5
    .catchall {:try_start_6b1 .. :try_end_6b5} :catchall_77a

    move-object/from16 v10, v55

    :try_start_6b7
    invoke-interface {v10, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 454
    new-instance v1, Lcom/ak/grab/SavedFile;

    invoke-virtual/range {v32 .. v32}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "getName(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static/range {v32 .. v32}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "toString(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {v32 .. v32}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    const-string v5, "getAbsolutePath(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {v32 .. v32}, Ljava/io/File;->length()J

    move-result-wide v55

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v57

    const/16 v59, 0x0

    const/16 v60, 0x0

    const/16 v61, 0x60

    const/16 v62, 0x0

    move-object/from16 v51, v1

    move-object/from16 v52, v2

    move-object/from16 v53, v3

    move-object/from16 v54, v4

    invoke-direct/range {v51 .. v62}, Lcom/ak/grab/SavedFile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 456
    :goto_6f6
    sget-object v2, Lcom/ak/grab/History;->INSTANCE:Lcom/ak/grab/History;

    invoke-virtual {v1}, Lcom/ak/grab/SavedFile;->getName()Ljava/lang/String;

    move-result-object v3
    :try_end_6fc
    .catchall {:try_start_6b7 .. :try_end_6fc} :catchall_773

    move-object/from16 v9, p3

    :try_start_6fe
    invoke-virtual {v2, v12, v3, v9}, Lcom/ak/grab/History;->remember(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_701
    .catchall {:try_start_6fe .. :try_end_701} :catchall_771

    move-object/from16 v8, v49

    .line 457
    :try_start_703
    invoke-virtual {v8, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 458
    invoke-virtual/range {v23 .. v23}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_736

    invoke-virtual/range {v23 .. v23}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lcom/ak/grab/SavedFile;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2
    :try_end_718
    .catchall {:try_start_703 .. :try_end_718} :catchall_8ac

    if-nez v2, :cond_736

    .line 459
    :try_start_71a
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, v14

    check-cast v2, Lcom/ak/grab/Engine;

    invoke-virtual/range {v23 .. v23}, Ljava/io/File;->delete()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_72a
    .catchall {:try_start_71a .. :try_end_72a} :catchall_72b

    goto :goto_736

    :catchall_72b
    move-exception v0

    move-object v2, v0

    :try_start_72d
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 461
    :cond_736
    :goto_736
    invoke-virtual/range {v32 .. v32}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_766

    invoke-virtual/range {v32 .. v32}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lcom/ak/grab/SavedFile;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1
    :try_end_748
    .catchall {:try_start_72d .. :try_end_748} :catchall_8ac

    if-nez v1, :cond_766

    .line 462
    :try_start_74a
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, v14

    check-cast v1, Lcom/ak/grab/Engine;

    invoke-virtual/range {v32 .. v32}, Ljava/io/File;->delete()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_75a
    .catchall {:try_start_74a .. :try_end_75a} :catchall_75b

    goto :goto_766

    :catchall_75b
    move-exception v0

    move-object v1, v0

    :try_start_75d
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_766
    :goto_766
    move-object/from16 v49, v8

    move-object/from16 p3, v9

    move-object/from16 v55, v10

    move-object v10, v12

    move-object/from16 v12, p11

    goto/16 :goto_644

    :catchall_771
    move-exception v0

    goto :goto_776

    :catchall_773
    move-exception v0

    move-object/from16 v9, p3

    :goto_776
    move-object/from16 v8, v49

    goto/16 :goto_8af

    :catchall_77a
    move-exception v0

    move-object/from16 v9, p3

    goto :goto_782

    :catchall_77e
    move-exception v0

    move-object/from16 v9, p3

    move-object v12, v10

    :goto_782
    move-object/from16 v8, v49

    move-object/from16 v10, v55

    goto/16 :goto_8af

    :cond_788
    move-object/from16 v9, p3

    move-object v12, v10

    move-object/from16 v8, v49

    move-object/from16 v10, v55

    .line 467
    move-object v1, v8

    check-cast v1, Ljava/lang/Iterable;

    .line 1935
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v1, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .line 1936
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_7a3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7b7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 1937
    check-cast v3, Lcom/ak/grab/SavedFile;

    .line 467
    invoke-virtual {v3}, Lcom/ak/grab/SavedFile;->getFolder()Ljava/lang/String;

    move-result-object v3

    .line 1937
    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_7a3

    .line 1938
    :cond_7b7
    check-cast v2, Ljava/util/List;

    .line 1935
    check-cast v2, Ljava/lang/Iterable;

    .line 1939
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 1940
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_7c6
    :goto_7c6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3
    :try_end_7ca
    .catchall {:try_start_75d .. :try_end_7ca} :catchall_8ac

    if-eqz v3, :cond_7e5

    :try_start_7cc
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ljava/lang/String;

    .line 467
    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4
    :try_end_7d9
    .catchall {:try_start_7cc .. :try_end_7d9} :catchall_7e1

    const/4 v6, 0x1

    xor-int/2addr v4, v6

    if-eqz v4, :cond_7c6

    .line 1940
    :try_start_7dd
    invoke-interface {v1, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_7c6

    :catchall_7e1
    move-exception v0

    const/4 v6, 0x1

    goto/16 :goto_8ad

    :cond_7e5
    const/4 v6, 0x1

    .line 1941
    check-cast v1, Ljava/util/List;

    .line 1939
    check-cast v1, Ljava/lang/Iterable;

    .line 467
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    .line 469
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2
    :try_end_7f2
    .catchall {:try_start_7dd .. :try_end_7f2} :catchall_8ac

    const-string v3, " to "

    if-ne v2, v6, :cond_80f

    const/4 v7, 0x0

    :try_start_7f7
    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v4, v40

    goto :goto_840

    :cond_80f
    const/4 v7, 0x0

    .line 470
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1
    :try_end_814
    .catchall {:try_start_7f7 .. :try_end_814} :catchall_8ac

    if-eqz v1, :cond_83d

    :try_start_816
    sget-object v1, Lcom/ak/grab/Folders;->INSTANCE:Lcom/ak/grab/Folders;
    :try_end_818
    .catchall {:try_start_816 .. :try_end_818} :catchall_830

    move-object/from16 v4, v40

    :try_start_81a
    invoke-virtual {v1, v4}, Lcom/ak/grab/Folders;->relativeFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_840

    :catchall_830
    move-exception v0

    move-object/from16 v4, v40

    :goto_833
    move-object/from16 v31, v4

    move-object/from16 v49, v8

    move-object/from16 v63, v9

    move-object/from16 v38, v13

    goto/16 :goto_8b5

    :cond_83d
    move-object/from16 v4, v40

    move-object v1, v4

    :goto_840
    const-string v2, "log"

    .line 473
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Saved "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " file(s)"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_863
    .catchall {:try_start_81a .. :try_end_863} :catchall_8aa

    const-wide/16 v5, 0x0

    const-wide/16 v21, 0x0

    const/16 v16, 0x0

    const/16 v23, 0x1c

    const/16 v24, 0x0

    move-object/from16 v1, p0

    move-object/from16 v31, v4

    move-wide v4, v5

    move-wide/from16 v6, v21

    move-object/from16 v49, v8

    move-object/from16 v8, v16

    move-object/from16 v63, v9

    move/from16 v9, v23

    move-object/from16 v38, v13

    move-object v13, v10

    move-object/from16 v10, v24

    :try_start_881
    invoke-static/range {v1 .. v10}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-interface {v13, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 476
    invoke-direct {v14, v15}, Lcom/ak/grab/Engine;->cleanupFragments(Ljava/io/File;)V

    move-object/from16 p1, v15

    move-object/from16 v4, v25

    move-wide/from16 v2, v26

    move-object/from16 v7, v28

    move-object/from16 v6, v29

    move-object/from16 v8, v30

    move-object/from16 v40, v31

    move/from16 v1, v35

    move-object/from16 v9, v49

    move-object/from16 v10, v50

    const/4 v5, 0x0

    move-object/from16 v31, v12

    move-object v15, v14

    move-object/from16 v12, p9

    move-object v14, v11

    move-object/from16 v11, v63

    goto/16 :goto_317

    :catchall_8aa
    move-exception v0

    goto :goto_833

    :catchall_8ac
    move-exception v0

    :goto_8ad
    move-object/from16 v49, v8

    :goto_8af
    move-object/from16 v63, v9

    move-object/from16 v38, v13

    move-object/from16 v31, v40

    :goto_8b5
    move-object v13, v10

    goto/16 :goto_96d

    :catchall_8b8
    move-exception v0

    move-object/from16 v63, p3

    move-object v12, v10

    move-object/from16 v38, v13

    goto :goto_8c6

    :catchall_8bf
    move-exception v0

    move-object/from16 v63, p3

    move-object/from16 v38, v13

    move-object/from16 v12, v31

    :goto_8c6
    move-object/from16 v31, v40

    goto/16 :goto_92f

    :cond_8ca
    move-object/from16 v63, p3

    move-wide/from16 v26, v9

    move-object v13, v14

    move-object/from16 v38, v15

    move-object/from16 v28, v51

    move-object/from16 v29, v52

    move-object/from16 v30, v53

    move-object v15, v11

    move-object v14, v12

    move-object/from16 v12, v31

    move-object/from16 v31, v40

    move-object/from16 v11, p2

    .line 420
    new-instance v1, Ljava/io/IOException;

    const-string v2, "File not found after download"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_8e7
    .catchall {:try_start_881 .. :try_end_8e7} :catchall_8e7

    :catchall_8e7
    move-exception v0

    goto/16 :goto_96d

    :catchall_8ea
    move-exception v0

    move-object/from16 v63, p3

    move-wide/from16 v26, v9

    move-object v13, v14

    move-object/from16 v38, v15

    move-object/from16 v28, v51

    move-object/from16 v29, v52

    move-object/from16 v30, v53

    move-object v15, v11

    move-object v14, v12

    move-object/from16 v12, v31

    move-object/from16 v31, v40

    move-object/from16 v11, p2

    goto/16 :goto_96d

    :catchall_902
    move-exception v0

    move-object/from16 v11, p2

    move-object/from16 v63, p3

    move-object v13, v14

    move-object/from16 v38, v15

    move-object/from16 v12, v31

    move-object/from16 v31, v40

    move-wide/from16 v26, v42

    move-object/from16 v28, v51

    move-object/from16 v29, v52

    move-object/from16 v30, v53

    move-object/from16 v14, p0

    goto/16 :goto_96b

    :catchall_91a
    move-exception v0

    move-object/from16 v14, p0

    move-object/from16 v15, p1

    move-object/from16 v11, p2

    move-object/from16 v63, p3

    move-object/from16 v12, v31

    move-object/from16 v31, v40

    move-wide/from16 v26, v42

    move-object/from16 v28, v51

    move-object/from16 v29, v52

    move-object/from16 v30, v53

    :goto_92f
    move-object/from16 v13, v55

    goto :goto_96d

    :catchall_932
    move-exception v0

    move-object/from16 v28, v6

    move-object/from16 v29, v7

    move-object/from16 v30, v8

    move-object/from16 v25, v10

    move-object/from16 v63, v11

    move-object v11, v14

    move-object v14, v15

    move-object/from16 v12, v31

    move-object/from16 v31, v40

    move-wide/from16 v26, v42

    goto :goto_96b

    :catchall_946
    move-exception v0

    move-object/from16 v29, v7

    move-object/from16 v30, v8

    move-object/from16 v25, v10

    move-object/from16 v63, v11

    move-object v11, v14

    move-object v14, v15

    move-object/from16 v12, v31

    move-object/from16 v31, v40

    move-wide/from16 v26, v42

    goto :goto_969

    :catchall_958
    move-exception v0

    move-object/from16 v30, v8

    move-object/from16 v25, v10

    move-object/from16 v63, v11

    move-object v11, v14

    move-object v14, v15

    move-object/from16 v12, v31

    move-object/from16 v31, v40

    move-wide/from16 v26, v42

    move-object/from16 v29, v44

    :goto_969
    move-object/from16 v28, v45

    :goto_96b
    move-object/from16 v15, p1

    :goto_96d
    move-object v10, v0

    .line 478
    :goto_96e
    :try_start_96e
    invoke-virtual {v10}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1
    :try_end_972
    .catchall {:try_start_96e .. :try_end_972} :catchall_a7a

    if-nez v1, :cond_97e

    :try_start_974
    invoke-virtual {v10}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_978
    .catchall {:try_start_974 .. :try_end_978} :catchall_979

    goto :goto_97e

    :catchall_979
    move-exception v0

    move-object v10, v0

    move-object v12, v11

    goto/16 :goto_2ec

    :cond_97e
    :goto_97e
    move-object v9, v1

    :try_start_97f
    const-string v2, "log"

    .line 479
    invoke-direct {v14, v10}, Lcom/ak/grab/Engine;->trace(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "stage: attempt failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/16 v16, 0x1c

    const/16 v20, 0x0

    move-object/from16 v1, p0

    move-object/from16 v64, v9

    move/from16 v9, v16

    move-object v11, v10

    move-object/from16 v10, v20

    invoke-static/range {v1 .. v10}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-interface {v13, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "log"

    const/16 v1, 0xfa0

    move-object/from16 v10, v64

    .line 480
    invoke-static {v10, v1}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Attempt failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x1c

    const/16 v16, 0x0

    move-object/from16 v1, p0

    move-object/from16 v20, v10

    move-object/from16 v10, v16

    invoke-static/range {v1 .. v10}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-interface {v13, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 481
    instance-of v1, v11, Ljava/lang/InterruptedException;
    :try_end_9e6
    .catchall {:try_start_97f .. :try_end_9e6} :catchall_a7a

    if-eqz v1, :cond_9e9

    goto :goto_a1b

    :cond_9e9
    move-object/from16 p1, v15

    move-object/from16 v4, v25

    move-wide/from16 v2, v26

    move-object/from16 v7, v28

    move-object/from16 v6, v29

    move-object/from16 v8, v30

    move-object/from16 v40, v31

    move/from16 v1, v35

    move-object/from16 v9, v49

    move-object/from16 v10, v50

    move-object/from16 v11, v63

    const/4 v5, 0x0

    move-object/from16 v31, v12

    move-object v15, v14

    move-object/from16 v14, p2

    move-object/from16 v12, p9

    goto/16 :goto_317

    :catchall_a09
    move-exception v0

    move-object v14, v15

    :goto_a0b
    move-object/from16 v12, p2

    move-object v10, v0

    goto/16 :goto_2ec

    :cond_a10
    move-object/from16 v49, v9

    move-object/from16 v50, v10

    move-object/from16 v63, v11

    move-object v14, v15

    move-object/from16 v12, v31

    move-object/from16 v15, p1

    :goto_a1b
    move-object/from16 v11, v20

    .line 487
    :try_start_a1d
    invoke-virtual/range {v49 .. v49}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1
    :try_end_a21
    .catchall {:try_start_a1d .. :try_end_a21} :catchall_cdc

    if-eqz v1, :cond_a7c

    move-object/from16 v10, v63

    :try_start_a25
    invoke-direct {v14, v10}, Lcom/ak/grab/Engine;->isTikTok(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_a74

    const-string v2, "log"

    const-string v3, "TikTok refused the engine; trying the public TikTok API"

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x1c

    const/16 v16, 0x0

    move-object/from16 v1, p0

    move-object/from16 p1, v11

    move-object v11, v10

    move-object/from16 v10, v16

    .line 488
    invoke-static/range {v1 .. v10}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-interface {v13, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v1, p4

    .line 489
    invoke-direct {v14, v11, v1, v15, v13}, Lcom/ak/grab/Engine;->tikwm(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Lkotlin/jvm/functions/Function1;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_a50
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a71

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 490
    invoke-virtual {v14, v12, v2}, Lcom/ak/grab/Engine;->publish(Landroid/content/Context;Ljava/io/File;)Lcom/ak/grab/SavedFile;

    move-result-object v2

    .line 491
    sget-object v3, Lcom/ak/grab/History;->INSTANCE:Lcom/ak/grab/History;

    invoke-virtual {v2}, Lcom/ak/grab/SavedFile;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v12, v4, v11}, Lcom/ak/grab/History;->remember(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v15, v49

    .line 492
    invoke-virtual {v15, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_a6e
    .catchall {:try_start_a25 .. :try_end_a6e} :catchall_a7a

    move-object/from16 v49, v15

    goto :goto_a50

    :cond_a71
    move-object/from16 v15, v49

    goto :goto_a82

    :cond_a74
    move-object/from16 p1, v11

    move-object/from16 v15, v49

    move-object v11, v10

    goto :goto_a82

    :catchall_a7a
    move-exception v0

    goto :goto_a0b

    :cond_a7c
    move-object/from16 p1, v11

    move-object/from16 v15, v49

    move-object/from16 v11, v63

    .line 496
    :goto_a82
    :try_start_a82
    invoke-virtual {v15}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1
    :try_end_a86
    .catchall {:try_start_a82 .. :try_end_a86} :catchall_cdc

    if-eqz v1, :cond_ac5

    .line 497
    :try_start_a88
    invoke-direct {v14, v11}, Lcom/ak/grab/Engine;->resolveDirect(Ljava/lang/String;)Lcom/ak/grab/Engine$Direct;

    move-result-object v10

    if-eqz v10, :cond_ac5

    const-string v2, "log"

    const-string v3, "Reading the media file straight off the page"

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x1c

    const/16 v16, 0x0

    move-object/from16 v1, p0

    move-object/from16 v49, v15

    move-object v15, v10

    move-object/from16 v10, v16

    .line 499
    invoke-static/range {v1 .. v10}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-interface {v13, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 500
    invoke-direct {v14, v12, v15}, Lcom/ak/grab/Engine;->fetchDirect(Landroid/content/Context;Lcom/ak/grab/Engine$Direct;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_ac2

    .line 502
    invoke-virtual {v14, v12, v1}, Lcom/ak/grab/Engine;->publish(Landroid/content/Context;Ljava/io/File;)Lcom/ak/grab/SavedFile;

    move-result-object v1

    .line 503
    sget-object v2, Lcom/ak/grab/History;->INSTANCE:Lcom/ak/grab/History;

    invoke-virtual {v1}, Lcom/ak/grab/SavedFile;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v12, v3, v11}, Lcom/ak/grab/History;->remember(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v2, v49

    .line 504
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_ac1
    .catchall {:try_start_a88 .. :try_end_ac1} :catchall_a7a

    goto :goto_ac6

    :cond_ac2
    move-object/from16 v2, v49

    goto :goto_ac6

    :cond_ac5
    move-object v2, v15

    .line 509
    :goto_ac6
    :try_start_ac6
    move-object v9, v2

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->isEmpty()Z

    move-result v1
    :try_end_acd
    .catchall {:try_start_ac6 .. :try_end_acd} :catchall_cdc

    const/4 v15, 0x1

    xor-int/2addr v1, v15

    if-eqz v1, :cond_c0c

    const/4 v1, 0x0

    .line 510
    :try_start_ad2
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    const-string v3, "get(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/ak/grab/SavedFile;

    .line 511
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    .line 512
    move-object v9, v2

    check-cast v9, Ljava/lang/Iterable;

    .line 1942
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_ae9
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5
    :try_end_aed
    .catchall {:try_start_ad2 .. :try_end_aed} :catchall_c01

    if-eqz v5, :cond_b03

    :try_start_aef
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/ak/grab/SavedFile;

    .line 512
    invoke-virtual {v5}, Lcom/ak/grab/SavedFile;->toJson()Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_afc
    .catchall {:try_start_aef .. :try_end_afc} :catchall_afd

    goto :goto_ae9

    :catchall_afd
    move-exception v0

    move-object/from16 v12, p2

    move-object v10, v0

    goto/16 :goto_c06

    .line 513
    :cond_b03
    :try_start_b03
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4
    :try_end_b07
    .catchall {:try_start_b03 .. :try_end_b07} :catchall_c01

    if-le v4, v15, :cond_b21

    :try_start_b09
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " files"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_b20
    .catchall {:try_start_b09 .. :try_end_b20} :catchall_afd

    goto :goto_b25

    :cond_b21
    :try_start_b21
    invoke-virtual {v1}, Lcom/ak/grab/SavedFile;->getName()Ljava/lang/String;

    move-result-object v2

    :goto_b25
    move-object v4, v2

    .line 514
    sget-object v2, Lcom/ak/grab/JobStore;->INSTANCE:Lcom/ak/grab/JobStore;
    :try_end_b28
    .catchall {:try_start_b21 .. :try_end_b28} :catchall_c01

    move-object/from16 v11, p2

    :try_start_b2a
    invoke-virtual {v2, v12, v11}, Lcom/ak/grab/JobStore;->remove(Landroid/content/Context;Ljava/lang/String;)V

    .line 515
    invoke-virtual {v1}, Lcom/ak/grab/SavedFile;->toJson()Lorg/json/JSONObject;

    move-result-object v2

    const-string v5, "files"

    invoke-virtual {v2, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v8

    .line 518
    move-object/from16 v2, p1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    xor-int/2addr v2, v15

    if-eqz v2, :cond_b53

    const-string v2, "partial"

    .line 519
    invoke-virtual {v8, v2, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "why"

    move-object/from16 v5, p1

    invoke-direct {v14, v5}, Lcom/ak/grab/Engine;->friendly(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 522
    :cond_b53
    sget-object v2, Lcom/ak/grab/Settings;->INSTANCE:Lcom/ak/grab/Settings;

    invoke-virtual {v2, v12}, Lcom/ak/grab/Settings;->trimStart(Landroid/content/Context;)I

    move-result v2

    .line 523
    sget-object v3, Lcom/ak/grab/Settings;->INSTANCE:Lcom/ak/grab/Settings;

    invoke-virtual {v3, v12}, Lcom/ak/grab/Settings;->trimEnd(Landroid/content/Context;)I

    move-result v3

    if-gtz v2, :cond_b63

    if-lez v3, :cond_b6a

    :cond_b63
    if-nez v19, :cond_b6a

    const-string v5, "cutFailed"

    .line 528
    invoke-virtual {v8, v5, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    :cond_b6a
    if-gtz v2, :cond_b6e

    if-lez v3, :cond_be3

    :cond_b6e
    if-eqz v19, :cond_be3

    const-string v5, "trimmed"

    .line 531
    invoke-virtual {v8, v5, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v5

    const-string v6, "trimFrom"

    invoke-virtual {v5, v6, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v5

    const-string v6, "trimTo"

    invoke-virtual {v5, v6, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_b81
    .catchall {:try_start_b2a .. :try_end_b81} :catchall_bff

    const-wide/16 v5, 0x0

    .line 532
    :try_start_b83
    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v7, v14

    check-cast v7, Lcom/ak/grab/Engine;

    invoke-direct {v14, v12}, Lcom/ak/grab/Engine;->ffmpeg(Landroid/content/Context;)Lcom/ak/grab/Engine$Ffmpeg;

    move-result-object v7

    if-nez v7, :cond_b90

    move-wide v9, v5

    goto :goto_b9d

    :cond_b90
    new-instance v9, Ljava/io/File;

    invoke-virtual {v1}, Lcom/ak/grab/SavedFile;->getPath()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v14, v7, v9}, Lcom/ak/grab/Engine;->mediaSeconds(Lcom/ak/grab/Engine$Ffmpeg;Ljava/io/File;)D

    move-result-wide v9

    :goto_b9d
    invoke-static {v9, v10}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    invoke-static {v7}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7
    :try_end_ba5
    .catchall {:try_start_b83 .. :try_end_ba5} :catchall_ba6

    goto :goto_bb2

    :catchall_ba6
    move-exception v0

    move-object v7, v0

    :try_start_ba8
    sget-object v9, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v7}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    :goto_bb2
    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    invoke-static {v7}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_bbd

    move-object v7, v9

    :cond_bbd
    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v9

    cmpl-double v5, v9, v5

    if-lez v5, :cond_bcd

    const-string v5, "trimSeconds"

    double-to-int v6, v9

    .line 533
    invoke-virtual {v8, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 534
    :cond_bcd
    sget-object v5, Lcom/ak/grab/History;->INSTANCE:Lcom/ak/grab/History;

    invoke-virtual {v1}, Lcom/ak/grab/SavedFile;->getName()Ljava/lang/String;

    move-result-object v1

    double-to-int v6, v9

    move-object/from16 p3, v5

    move-object/from16 p4, v12

    move-object/from16 p5, v1

    move/from16 p6, v2

    move/from16 p7, v3

    move/from16 p8, v6

    invoke-virtual/range {p3 .. p8}, Lcom/ak/grab/History;->rememberTrim(Landroid/content/Context;Ljava/lang/String;III)V

    :cond_be3
    const-string v2, "done"

    const-wide/16 v5, 0x0

    const-wide/16 v9, 0x0

    const/16 v12, 0xc

    const/16 v16, 0x0

    move-object/from16 v1, p0

    move-object v3, v4

    move-wide v4, v5

    move-wide v6, v9

    move v9, v12

    move-object/from16 v10, v16

    .line 536
    invoke-static/range {v1 .. v10}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-interface {v13, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_bfc
    .catchall {:try_start_ba8 .. :try_end_bfc} :catchall_bff

    move-object v12, v11

    goto/16 :goto_c9b

    :catchall_bff
    move-exception v0

    goto :goto_c04

    :catchall_c01
    move-exception v0

    move-object/from16 v11, p2

    :goto_c04
    move-object v10, v0

    move-object v12, v11

    :goto_c06
    move-object/from16 v65, v33

    move-object/from16 v11, v41

    goto/16 :goto_d31

    :cond_c0c
    move-object/from16 v5, p1

    move-object/from16 v10, p2

    .line 538
    :try_start_c10
    sget-object v1, Lcom/ak/grab/JobStore;->INSTANCE:Lcom/ak/grab/JobStore;

    invoke-virtual {v1, v12, v10}, Lcom/ak/grab/JobStore;->remove(Landroid/content/Context;Ljava/lang/String;)V

    .line 540
    invoke-direct {v14, v11}, Lcom/ak/grab/Engine;->isTikTok(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c1f

    const-string v1, "TikTok refused this link. It may be private, region-locked, or asking for a check the app cannot pass."

    :goto_c1d
    move-object v3, v1

    goto :goto_c30

    .line 543
    :cond_c1f
    move-object v11, v5

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_c2b

    const-string v1, "Nothing came down for this link. If you set a playlist range, check that it covers real items."

    goto :goto_c1d

    .line 544
    :cond_c2b
    invoke-direct {v14, v5}, Lcom/ak/grab/Engine;->friendly(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_c1d

    .line 546
    :goto_c30
    invoke-direct {v14, v10}, Lcom/ak/grab/Engine;->isStopped(Ljava/lang/String;)Z

    move-result v1
    :try_end_c34
    .catchall {:try_start_c10 .. :try_end_c34} :catchall_cd4

    if-eqz v1, :cond_c68

    :try_start_c36
    const-string v2, "canceled"

    const-string v3, "Stopped"
    :try_end_c3a
    .catchall {:try_start_c36 .. :try_end_c3a} :catchall_c60

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x1c

    const/4 v11, 0x0

    move-object/from16 v1, p0

    move-object v12, v10

    move-object v10, v11

    :try_start_c46
    invoke-static/range {v1 .. v10}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_c4a
    .catchall {:try_start_c46 .. :try_end_c4a} :catchall_c5e

    move-object/from16 v11, v41

    :try_start_c4c
    invoke-virtual {v1, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_c50
    .catchall {:try_start_c4c .. :try_end_c50} :catchall_c59

    move-object/from16 v10, v33

    :try_start_c52
    invoke-static {v1, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v13, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_c9b

    :catchall_c59
    move-exception v0

    move-object/from16 v10, v33

    goto/16 :goto_cd0

    :catchall_c5e
    move-exception v0

    goto :goto_c62

    :catchall_c60
    move-exception v0

    move-object v12, v10

    :goto_c62
    move-object/from16 v10, v33

    move-object/from16 v11, v41

    goto/16 :goto_cd0

    :cond_c68
    move-object v12, v10

    move-object/from16 v10, v33

    move-object/from16 v11, v41

    const-string v2, "error"

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    .line 547
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const/16 v4, 0x4b0

    invoke-static {v5, v4}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v5, v50

    invoke-virtual {v1, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v16
    :try_end_c84
    .catchall {:try_start_c52 .. :try_end_c84} :catchall_ccf

    const/16 v17, 0xc

    const/16 v18, 0x0

    move-object/from16 v1, p0

    move-wide v4, v6

    move-wide v6, v8

    move-object/from16 v8, v16

    move/from16 v9, v17

    move-object/from16 v65, v10

    move-object/from16 v10, v18

    :try_start_c94
    invoke-static/range {v1 .. v10}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-interface {v13, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_c9b
    .catchall {:try_start_c94 .. :try_end_c9b} :catchall_ccc

    :goto_c9b
    sget-object v1, Lcom/ak/grab/Engine;->procs:Ljava/util/concurrent/ConcurrentHashMap;

    .line 554
    invoke-virtual {v1, v12}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/ak/grab/Engine;->jobs:Ljava/util/concurrent/ConcurrentHashMap;

    .line 555
    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v1

    if-gt v1, v15, :cond_db5

    :goto_ca8
    const-string v1, "idle"

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x1e

    const/4 v9, 0x0

    move-object/from16 p1, p0

    move-object/from16 p2, v1

    move-object/from16 p3, v2

    move-wide/from16 p4, v3

    move-wide/from16 p6, v5

    move-object/from16 p8, v7

    move/from16 p9, v8

    move-object/from16 p10, v9

    invoke-static/range {p1 .. p10}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-interface {v13, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_db5

    :catchall_ccc
    move-exception v0

    goto/16 :goto_d30

    :catchall_ccf
    move-exception v0

    :goto_cd0
    move-object/from16 v65, v10

    goto/16 :goto_d30

    :catchall_cd4
    move-exception v0

    move-object v12, v10

    move-object/from16 v65, v33

    move-object/from16 v11, v41

    goto/16 :goto_d30

    :catchall_cdc
    move-exception v0

    move-object/from16 v12, p2

    goto :goto_cf0

    :catchall_ce0
    move-exception v0

    move-object v12, v14

    move-object v14, v15

    move-object/from16 v65, v33

    move-object/from16 v11, v41

    move v15, v9

    goto/16 :goto_d30

    :catchall_cea
    move-exception v0

    goto :goto_cee

    :catchall_cec
    move-exception v0

    move-object v13, v10

    :goto_cee
    move-object v12, v14

    move-object v14, v15

    :goto_cf0
    move-object/from16 v65, v33

    goto :goto_cfa

    :catchall_cf3
    move-exception v0

    move-object v12, v14

    move-object v14, v15

    move-object/from16 v65, v33

    move-object/from16 v13, v35

    :goto_cfa
    move-object/from16 v11, v41

    goto :goto_d1c

    :catchall_cfd
    move-exception v0

    move-object v13, v4

    move-object v12, v14

    move-object v14, v15

    move-object/from16 v65, v22

    goto :goto_d1a

    :catchall_d04
    move-exception v0

    move-object v13, v4

    move-object v11, v10

    move-object v12, v14

    move-object v14, v15

    move-object/from16 v65, v22

    goto :goto_d1c

    :catchall_d0c
    move-exception v0

    move-object/from16 v65, v3

    move-object v13, v4

    move-object v11, v10

    move-object v12, v14

    move-object v14, v15

    goto :goto_d1c

    :catchall_d14
    move-exception v0

    move-object/from16 v65, v3

    move-object v13, v4

    move-object v12, v14

    move-object v14, v15

    :goto_d1a
    move-object/from16 v11, v29

    :goto_d1c
    const/4 v15, 0x1

    goto :goto_d30

    :catchall_d1e
    move-exception v0

    move-object/from16 v65, v3

    move-object v13, v4

    move-object v12, v14

    move-object v14, v15

    move-object/from16 v11, v29

    move v15, v7

    goto :goto_d30

    :catchall_d28
    move-exception v0

    move-object v13, v3

    move-object v11, v4

    move-object/from16 v65, v7

    move-object v12, v14

    move-object v14, v15

    move v15, v2

    :goto_d30
    move-object v10, v0

    :goto_d31
    :try_start_d31
    const-string v2, "log"

    .line 550
    invoke-direct {v14, v10}, Lcom/ak/grab/Engine;->trace(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "stage: download failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x1c

    const/16 v16, 0x0

    move-object/from16 v1, p0

    move-object/from16 v17, v10

    move-object/from16 v10, v16

    invoke-static/range {v1 .. v10}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-interface {v13, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 551
    invoke-direct {v14, v12}, Lcom/ak/grab/Engine;->isStopped(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d85

    const-string v2, "canceled"

    const-string v3, "Stopped"

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x1c

    const/4 v10, 0x0

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v10}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    move-object/from16 v2, v65

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v13, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_da6

    :cond_d85
    const-string v2, "error"

    .line 552
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_d91

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_d91
    invoke-direct {v14, v1}, Lcom/ak/grab/Engine;->friendly(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x1c

    const/4 v10, 0x0

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v10}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-interface {v13, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_da6
    .catchall {:try_start_d31 .. :try_end_da6} :catchall_db6

    :goto_da6
    sget-object v1, Lcom/ak/grab/Engine;->procs:Ljava/util/concurrent/ConcurrentHashMap;

    .line 554
    invoke-virtual {v1, v12}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/ak/grab/Engine;->jobs:Ljava/util/concurrent/ConcurrentHashMap;

    .line 555
    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v1

    if-gt v1, v15, :cond_db5

    goto/16 :goto_ca8

    :cond_db5
    :goto_db5
    return-void

    :catchall_db6
    move-exception v0

    move-object v1, v0

    sget-object v2, Lcom/ak/grab/Engine;->procs:Ljava/util/concurrent/ConcurrentHashMap;

    .line 554
    invoke-virtual {v2, v12}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/ak/grab/Engine;->jobs:Ljava/util/concurrent/ConcurrentHashMap;

    .line 555
    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v2

    if-gt v2, v15, :cond_de7

    const-string v2, "idle"

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x1e

    const/4 v10, 0x0

    move-object/from16 p1, p0

    move-object/from16 p2, v2

    move-object/from16 p3, v3

    move-wide/from16 p4, v4

    move-wide/from16 p6, v6

    move-object/from16 p8, v8

    move/from16 p9, v9

    move-object/from16 p10, v10

    invoke-static/range {p1 .. p10}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-interface {v13, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_de7
    throw v1
.end method

.method private static final downloadNow$lambda$20(Lkotlin/jvm/functions/Function1;Landroid/content/Context;Ljava/lang/String;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/util/concurrent/CountDownLatch;)V
    .registers 27

    move-object/from16 v1, p0

    move-object/from16 v0, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    const-string v5, " ("

    const-string v6, "PO token: "

    const-string v7, "PO token failed: "

    const-string v8, "$out"

    invoke-static {v1, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "$visitor"

    invoke-static {v2, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "$gvsPot"

    invoke-static {v3, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "$playerPot"

    invoke-static {v4, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "$potReady"

    move-object/from16 v9, p6

    invoke-static {v9, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_2b
    sget-object v8, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    const-string v11, "log"

    const-string v12, "Preparing YouTube PO token in the background\u2026"

    const-wide/16 v13, 0x0

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x1c

    const/16 v19, 0x0

    move-object v10, v8

    .line 355
    invoke-static/range {v10 .. v19}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v10

    invoke-interface {v1, v10}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 356
    sget-object v10, Lcom/ak/grab/PoTokenMinter;->Companion:Lcom/ak/grab/PoTokenMinter$Companion;

    invoke-static/range {p1 .. p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 v11, p1

    invoke-virtual {v10, v11}, Lcom/ak/grab/PoTokenMinter$Companion;->get(Landroid/content/Context;)Lcom/ak/grab/PoTokenMinter;

    move-result-object v10

    .line 357
    invoke-virtual {v10}, Lcom/ak/grab/PoTokenMinter;->visitor()Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x0

    if-eqz v11, :cond_5a

    .line 358
    invoke-virtual {v10, v11}, Lcom/ak/grab/PoTokenMinter;->mint(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    goto :goto_5b

    :cond_5a
    move-object v13, v12

    :goto_5b
    if-eqz v0, :cond_61

    .line 359
    invoke-virtual {v10, v0}, Lcom/ak/grab/PoTokenMinter;->mint(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 360
    :cond_61
    iput-object v11, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 361
    iput-object v13, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 362
    iput-object v12, v4, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    const-string v11, "log"

    if-eqz v13, :cond_6e

    const-string v0, "ready"

    goto :goto_70

    :cond_6e
    const-string v0, "unavailable"

    .line 364
    :goto_70
    invoke-virtual {v10}, Lcom/ak/grab/PoTokenMinter;->getLastError()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_91

    const/16 v3, 0x8c

    invoke-static {v2, v3}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_93

    :cond_91
    const-string v2, ""

    :cond_93
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-wide/16 v13, 0x0

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x1c

    const/16 v19, 0x0

    move-object v10, v8

    .line 363
    invoke-static/range {v10 .. v19}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {v1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_b6
    .catchall {:try_start_2b .. :try_end_b6} :catchall_b7

    goto :goto_ea

    :catchall_b7
    move-exception v0

    :try_start_b8
    sget-object v10, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    const-string v11, "log"

    .line 366
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_c6

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_c6
    const/16 v0, 0xc8

    invoke-static {v2, v0}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-wide/16 v13, 0x0

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x1c

    const/16 v19, 0x0

    invoke-static/range {v10 .. v19}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {v1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_ea
    .catchall {:try_start_b8 .. :try_end_ea} :catchall_ee

    .line 368
    :goto_ea
    invoke-virtual/range {p6 .. p6}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void

    :catchall_ee
    move-exception v0

    invoke-virtual/range {p6 .. p6}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    throw v0
.end method

.method public static synthetic downloadQueue$default(Lcom/ak/grab/Engine;Landroid/content/Context;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLkotlin/jvm/functions/Function1;Ljava/util/Map;ILjava/lang/Object;)V
    .registers 25

    move/from16 v0, p11

    and-int/lit16 v0, v0, 0x200

    if-eqz v0, :cond_c

    .line 584
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v0

    move-object v11, v0

    goto :goto_e

    :cond_c
    move-object/from16 v11, p10

    :goto_e
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move-object/from16 v10, p9

    .line 574
    invoke-virtual/range {v1 .. v11}, Lcom/ak/grab/Engine;->downloadQueue(Landroid/content/Context;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLkotlin/jvm/functions/Function1;Ljava/util/Map;)V

    return-void
.end method

.method private static final downloadQueue$lambda$34(Ljava/lang/String;Ljava/util/List;Landroid/content/Context;Lkotlin/jvm/functions/Function1;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V
    .registers 47

    move-object/from16 v13, p0

    move-object/from16 v0, p1

    move-object/from16 v14, p2

    move-object/from16 v15, p3

    move-object/from16 v12, p4

    const-string v1, "$id"

    invoke-static {v13, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$urls"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$ctx"

    invoke-static {v14, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$emit"

    invoke-static {v15, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$picks"

    invoke-static {v12, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$mode"

    move-object/from16 v11, p5

    invoke-static {v11, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$quality"

    move-object/from16 v10, p6

    invoke-static {v10, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$audioFormat"

    move-object/from16 v9, p7

    invoke-static {v9, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$bitrate"

    move-object/from16 v8, p8

    invoke-static {v8, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_3f
    sget-object v1, Lcom/ak/grab/Engine;->slots:Ljava/util/concurrent/Semaphore;

    .line 592
    invoke-virtual {v1}, Ljava/util/concurrent/Semaphore;->acquire()V
    :try_end_44
    .catch Ljava/lang/InterruptedException; {:try_start_3f .. :try_end_44} :catch_2a7

    const/4 v1, 0x1

    sput-boolean v1, Lcom/ak/grab/Engine;->inQueue:Z

    const/16 v16, 0x0

    sput-boolean v16, Lcom/ak/grab/Engine;->queueCanceled:Z

    sput-boolean v16, Lcom/ak/grab/Engine;->canceled:Z

    sget-object v1, Lcom/ak/grab/Engine;->stopped:Ljava/util/Set;

    .line 596
    invoke-interface {v1}, Ljava/util/Set;->clear()V

    const/16 v17, 0x0

    .line 600
    :try_start_54
    move-object v1, v0

    check-cast v1, Ljava/lang/Iterable;

    .line 1996
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v18

    move/from16 v5, v16

    move v6, v5

    move v7, v6

    :goto_5f
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v1
    :try_end_63
    .catchall {:try_start_54 .. :try_end_63} :catchall_272

    const-string v4, "canceled"

    const-string v3, "failed"

    const-string v2, "done"

    if-eqz v1, :cond_208

    :try_start_6b
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1
    :try_end_6f
    .catchall {:try_start_6b .. :try_end_6f} :catchall_201

    add-int/lit8 v19, v7, 0x1

    if-gez v7, :cond_7d

    :try_start_73
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V
    :try_end_76
    .catchall {:try_start_73 .. :try_end_76} :catchall_77

    goto :goto_7d

    :catchall_77
    move-exception v0

    move-object v1, v0

    move-object v5, v13

    move-object v6, v14

    goto/16 :goto_276

    :cond_7d
    :goto_7d
    :try_start_7d
    check-cast v1, Ljava/lang/String;

    sget-boolean v20, Lcom/ak/grab/Engine;->queueCanceled:Z
    :try_end_81
    .catchall {:try_start_7d .. :try_end_81} :catchall_201

    const-string v0, "total"

    const-string v14, "state"

    const-string v11, "index"

    if-eqz v20, :cond_bd

    :try_start_89
    sget-object v21, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    const-string v22, "queue"

    const-string v23, "Stopped"

    const-wide/16 v24, 0x0

    const-wide/16 v26, 0x0

    .line 605
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v1, v11, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1, v14, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v28

    const/16 v29, 0xc

    const/16 v30, 0x0

    .line 603
    invoke-static/range {v21 .. v30}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 602
    invoke-interface {v15, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_b3
    .catchall {:try_start_89 .. :try_end_b3} :catchall_b6

    move-object v1, v15

    goto/16 :goto_1ec

    :catchall_b6
    move-exception v0

    move-object/from16 v6, p2

    move-object v1, v0

    move-object v5, v13

    goto/16 :goto_276

    :cond_bd
    move-object/from16 v30, v2

    :try_start_bf
    sget-object v2, Lcom/ak/grab/Engine;->jobs:Ljava/util/concurrent/ConcurrentHashMap;

    .line 610
    invoke-virtual {v2, v13}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ak/grab/Job;
    :try_end_c7
    .catchall {:try_start_bf .. :try_end_c7} :catchall_201

    if-eqz v2, :cond_e0

    mul-int/lit8 v20, v7, 0x64

    :try_start_cb
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v21

    move-object/from16 v31, v3

    div-int v3, v20, v21

    invoke-virtual {v2, v3}, Lcom/ak/grab/Job;->setPct(I)V

    sget-object v3, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    invoke-direct {v3, v1}, Lcom/ak/grab/Engine;->titleOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/ak/grab/Job;->setTitle(Ljava/lang/String;)V
    :try_end_df
    .catchall {:try_start_cb .. :try_end_df} :catchall_b6

    goto :goto_e2

    :cond_e0
    move-object/from16 v31, v3

    :goto_e2
    :try_start_e2
    sget-object v32, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    const-string v21, "queue"

    const-wide/16 v23, 0x0

    const-wide/16 v25, 0x0

    .line 614
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v2, v11, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "running"

    invoke-virtual {v2, v14, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v27

    const/16 v28, 0xc

    const/16 v29, 0x0

    move-object/from16 v20, v32

    move-object/from16 v22, v1

    .line 612
    invoke-static/range {v20 .. v29}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    .line 611
    invoke-interface {v15, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 617
    new-instance v3, Lkotlin/jvm/internal/Ref$BooleanRef;

    invoke-direct {v3}, Lkotlin/jvm/internal/Ref$BooleanRef;-><init>()V

    .line 618
    new-instance v2, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v2}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    move-object/from16 v20, v4

    const-string v4, ""

    iput-object v4, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    sget-object v4, Lcom/ak/grab/Engine;->livePicks:Ljava/util/concurrent/ConcurrentHashMap;

    .line 619
    invoke-virtual {v4, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/ak/grab/Engine$QueuePick;
    :try_end_128
    .catchall {:try_start_e2 .. :try_end_128} :catchall_201

    if-nez v4, :cond_130

    :try_start_12a
    invoke-interface {v12, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/ak/grab/Engine$QueuePick;

    :cond_130
    if-eqz v4, :cond_138

    .line 622
    invoke-virtual {v4}, Lcom/ak/grab/Engine$QueuePick;->getMode()Ljava/lang/String;

    move-result-object v21

    if-nez v21, :cond_13a

    :cond_138
    move-object/from16 v21, p5

    :cond_13a
    if-eqz v4, :cond_142

    .line 623
    invoke-virtual {v4}, Lcom/ak/grab/Engine$QueuePick;->getQuality()Ljava/lang/String;

    move-result-object v22

    if-nez v22, :cond_144

    :cond_142
    move-object/from16 v22, v10

    :cond_144
    if-eqz v4, :cond_14d

    .line 625
    invoke-virtual {v4}, Lcom/ak/grab/Engine$QueuePick;->getFormatId()Ljava/lang/String;

    move-result-object v4
    :try_end_14a
    .catchall {:try_start_12a .. :try_end_14a} :catchall_b6

    move-object/from16 v23, v4

    goto :goto_14f

    :cond_14d
    move-object/from16 v23, v17

    .line 620
    :goto_14f
    :try_start_14f
    new-instance v4, Lcom/ak/grab/Engine$downloadQueue$1$1$2;

    invoke-direct {v4, v3, v2, v15}, Lcom/ak/grab/Engine$downloadQueue$1$1$2;-><init>(Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/functions/Function1;)V

    move-object/from16 v24, v4

    check-cast v24, Lkotlin/jvm/functions/Function1;

    move-object v4, v1

    move-object/from16 v1, v32

    move-object v13, v2

    move-object/from16 v15, v30

    move-object/from16 v2, p2

    move-object/from16 v33, v31

    move-object v15, v3

    move-object/from16 v3, p0

    move-object/from16 v34, v20

    move-object/from16 v20, v14

    move v14, v5

    move-object/from16 v5, v21

    move-object/from16 v21, v13

    move v13, v6

    move-object/from16 v6, v22

    move-object/from16 v22, v0

    move v0, v7

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move/from16 v9, p9

    move-object/from16 v10, v23

    move-object/from16 v35, v11

    move/from16 v11, p10

    move-object/from16 v12, v24

    invoke-direct/range {v1 .. v12}, Lcom/ak/grab/Engine;->downloadNow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;ZLkotlin/jvm/functions/Function1;)V

    .line 635
    iget-boolean v1, v15, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-eqz v1, :cond_18d

    move v5, v14

    move-object/from16 v4, v30

    goto :goto_19e

    :cond_18d
    sget-boolean v1, Lcom/ak/grab/Engine;->queueCanceled:Z

    if-nez v1, :cond_19b

    sget-boolean v1, Lcom/ak/grab/Engine;->canceled:Z

    if-eqz v1, :cond_196

    goto :goto_19b

    :cond_196
    add-int/lit8 v5, v14, 0x1

    move-object/from16 v4, v33

    goto :goto_19e

    :cond_19b
    :goto_19b
    move v5, v14

    move-object/from16 v4, v34

    .line 639
    :goto_19e
    iget-boolean v1, v15, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-eqz v1, :cond_1a5

    add-int/lit8 v6, v13, 0x1

    goto :goto_1a6

    :cond_1a5
    move v6, v13

    :goto_1a6
    const-string v1, "queue"

    move-object/from16 v2, v21

    .line 642
    iget-object v2, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    const-wide/16 v23, 0x0

    const-wide/16 v25, 0x0

    .line 643
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    move-object/from16 v7, v35

    invoke-virtual {v3, v7, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    move-object/from16 v3, v20

    .line 644
    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 645
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v3

    move-object/from16 v4, v22

    invoke-virtual {v0, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    move-object/from16 v3, v30

    .line 646
    invoke-virtual {v0, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    move-object/from16 v3, v33

    .line 647
    invoke-virtual {v0, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v27

    const/16 v28, 0xc

    const/16 v29, 0x0

    move-object/from16 v20, v32

    move-object/from16 v21, v1

    move-object/from16 v22, v2

    .line 641
    invoke-static/range {v20 .. v29}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    move-object/from16 v1, p3

    .line 640
    invoke-interface {v1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1ec
    .catchall {:try_start_14f .. :try_end_1ec} :catchall_201

    :goto_1ec
    move-object/from16 v13, p0

    move-object/from16 v0, p1

    move-object/from16 v14, p2

    move-object/from16 v12, p4

    move-object/from16 v11, p5

    move-object/from16 v10, p6

    move-object/from16 v9, p7

    move-object/from16 v8, p8

    move-object v15, v1

    move/from16 v7, v19

    goto/16 :goto_5f

    :catchall_201
    move-exception v0

    move-object/from16 v5, p0

    move-object/from16 v6, p2

    goto/16 :goto_275

    :cond_208
    move-object/from16 v34, v4

    move v14, v5

    move v13, v6

    move-object v1, v15

    sget-object v0, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    sput-boolean v16, Lcom/ak/grab/Engine;->inQueue:Z

    sget-object v4, Lcom/ak/grab/Engine;->jobs:Ljava/util/concurrent/ConcurrentHashMap;

    move-object/from16 v5, p0

    .line 653
    invoke-virtual {v4, v5}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 654
    sget-object v4, Lcom/ak/grab/JobStore;->INSTANCE:Lcom/ak/grab/JobStore;

    move-object/from16 v6, p2

    invoke-virtual {v4, v6, v5}, Lcom/ak/grab/JobStore;->remove(Landroid/content/Context;Ljava/lang/String;)V

    sget-object v4, Lcom/ak/grab/Engine;->slots:Ljava/util/concurrent/Semaphore;

    .line 655
    invoke-virtual {v4}, Ljava/util/concurrent/Semaphore;->release()V

    .line 656
    :try_start_224
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    sget-object v4, Lcom/ak/grab/Engine;->notify:Lkotlin/jvm/functions/Function1;

    if-eqz v4, :cond_233

    invoke-virtual {v0}, Lcom/ak/grab/Engine;->summary()Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {v4, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v17, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_233
    invoke-static/range {v17 .. v17}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_236
    .catchall {:try_start_224 .. :try_end_236} :catchall_237

    goto :goto_241

    :catchall_237
    move-exception v0

    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_241
    sget-object v15, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    const-string v16, "queue_done"

    .line 660
    sget-object v0, Lcom/ak/grab/QueueText;->INSTANCE:Lcom/ak/grab/QueueText;

    sget-boolean v4, Lcom/ak/grab/Engine;->queueCanceled:Z

    invoke-virtual {v0, v13, v14, v4}, Lcom/ak/grab/QueueText;->summary(IIZ)Ljava/lang/String;

    move-result-object v17

    const-wide/16 v18, 0x0

    const-wide/16 v20, 0x0

    .line 661
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v0, v2, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v3, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    sget-boolean v2, Lcom/ak/grab/Engine;->queueCanceled:Z

    move-object/from16 v3, v34

    .line 662
    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v22

    const/16 v23, 0xc

    const/16 v24, 0x0

    .line 659
    invoke-static/range {v15 .. v24}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 658
    invoke-interface {v1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :catchall_272
    move-exception v0

    move-object v5, v13

    move-object v6, v14

    :goto_275
    move-object v1, v0

    :goto_276
    sget-object v0, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    sput-boolean v16, Lcom/ak/grab/Engine;->inQueue:Z

    sget-object v2, Lcom/ak/grab/Engine;->jobs:Ljava/util/concurrent/ConcurrentHashMap;

    .line 653
    invoke-virtual {v2, v5}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 654
    sget-object v2, Lcom/ak/grab/JobStore;->INSTANCE:Lcom/ak/grab/JobStore;

    invoke-virtual {v2, v6, v5}, Lcom/ak/grab/JobStore;->remove(Landroid/content/Context;Ljava/lang/String;)V

    sget-object v2, Lcom/ak/grab/Engine;->slots:Ljava/util/concurrent/Semaphore;

    .line 655
    invoke-virtual {v2}, Ljava/util/concurrent/Semaphore;->release()V

    .line 656
    :try_start_289
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    sget-object v2, Lcom/ak/grab/Engine;->notify:Lkotlin/jvm/functions/Function1;

    if-eqz v2, :cond_298

    invoke-virtual {v0}, Lcom/ak/grab/Engine;->summary()Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {v2, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v17, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_298
    invoke-static/range {v17 .. v17}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_29b
    .catchall {:try_start_289 .. :try_end_29b} :catchall_29c

    goto :goto_2a6

    :catchall_29c
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_2a6
    throw v1

    :catch_2a7
    move-object v5, v13

    sget-object v0, Lcom/ak/grab/Engine;->jobs:Ljava/util/concurrent/ConcurrentHashMap;

    .line 592
    invoke-virtual {v0, v5}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private final downloadTo(Ljava/io/File;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)Ljava/io/File;
    .registers 33
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lorg/json/JSONObject;",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/io/File;"
        }
    .end annotation

    move-object/from16 v1, p3

    const-string v0, "tiktok api: media answered "

    .line 1620
    new-instance v2, Ljava/net/URL;

    move-object/from16 v3, p2

    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/net/HttpURLConnection;

    const/16 v3, 0x3a98

    .line 1621
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v3, 0x7530

    .line 1622
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const-string v3, "User-Agent"

    const-string v4, "Mozilla/5.0 (Linux; Android 13) AKGrab"

    .line 1623
    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1625
    :try_start_27
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    const/16 v5, 0xc8

    if-gt v5, v4, :cond_d7

    const/16 v5, 0x12c

    if-ge v4, v5, :cond_d7

    .line 1629
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v4

    .line 1632
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Ljava/io/Closeable;
    :try_end_3e
    .catchall {:try_start_27 .. :try_end_3e} :catchall_101

    :try_start_3e
    move-object v0, v6

    check-cast v0, Ljava/io/InputStream;

    new-instance v7, Ljava/io/FileOutputStream;

    move-object/from16 v8, p1

    .line 1633
    invoke-direct {v7, v8}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    check-cast v7, Ljava/io/Closeable;
    :try_end_4a
    .catchall {:try_start_3e .. :try_end_4a} :catchall_ce

    :try_start_4a
    move-object v9, v7

    check-cast v9, Ljava/io/FileOutputStream;

    const/high16 v10, 0x10000

    new-array v10, v10, [B

    const-wide/high16 v13, -0x4010000000000000L    # -1.0

    const-wide/16 v15, 0x0

    .line 1636
    :goto_55
    invoke-virtual {v0, v10}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_a3

    const/4 v11, 0x0

    .line 1638
    invoke-virtual {v9, v10, v11, v3}, Ljava/io/FileOutputStream;->write([BII)V

    int-to-long v11, v3

    add-long/2addr v11, v15

    const-wide/16 v15, 0x0

    cmp-long v3, v4, v15

    if-lez v3, :cond_98

    move-object v3, v9

    long-to-double v8, v11

    const-wide/high16 v15, 0x4059000000000000L    # 100.0

    mul-double/2addr v8, v15

    move-object v15, v10

    move-wide/from16 v17, v11

    long-to-double v10, v4

    div-double/2addr v8, v10

    sub-double v10, v8, v13

    const-wide/high16 v19, 0x4000000000000000L    # 2.0

    cmpl-double v10, v10, v19

    if-ltz v10, :cond_9c

    sget-object v19, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    const-string v20, "progress"

    const-string v21, "Downloading"

    const-wide/16 v24, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x18

    const/16 v28, 0x0

    move-wide/from16 v22, v8

    .line 1644
    invoke-static/range {v19 .. v28}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v10

    invoke-interface {v1, v10}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-wide v13, v8

    move-object v10, v15

    move-wide/from16 v15, v17

    move-object/from16 v8, p1

    move-object v9, v3

    goto :goto_55

    :cond_98
    move-object v3, v9

    move-object v15, v10

    move-wide/from16 v17, v11

    :cond_9c
    move-object/from16 v8, p1

    move-object v9, v3

    move-object v10, v15

    move-wide/from16 v15, v17

    goto :goto_55

    .line 1648
    :cond_a3
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_a5
    .catchall {:try_start_4a .. :try_end_a5} :catchall_c5

    const/4 v3, 0x0

    .line 1633
    :try_start_a6
    invoke-static {v7, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 1649
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_ab
    .catchall {:try_start_a6 .. :try_end_ab} :catchall_ce

    .line 1632
    :try_start_ab
    invoke-static {v6, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 1650
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-lez v0, :cond_bb

    move-object/from16 v0, p1

    goto :goto_bf

    :cond_bb
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->delete()Z
    :try_end_be
    .catchall {:try_start_ab .. :try_end_be} :catchall_101

    const/4 v0, 0x0

    .line 1656
    :goto_bf
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    move-object v3, v0

    goto/16 :goto_14e

    :catchall_c5
    move-exception v0

    move-object v3, v0

    .line 1633
    :try_start_c7
    throw v3
    :try_end_c8
    .catchall {:try_start_c7 .. :try_end_c8} :catchall_c8

    :catchall_c8
    move-exception v0

    move-object v4, v0

    :try_start_ca
    invoke-static {v7, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v4
    :try_end_ce
    .catchall {:try_start_ca .. :try_end_ce} :catchall_ce

    :catchall_ce
    move-exception v0

    move-object v3, v0

    .line 1632
    :try_start_d0
    throw v3
    :try_end_d1
    .catchall {:try_start_d0 .. :try_end_d1} :catchall_d1

    :catchall_d1
    move-exception v0

    move-object v4, v0

    :try_start_d3
    invoke-static {v6, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v4

    :cond_d7
    const-string v8, "log"

    .line 1626
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-wide/16 v10, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const/16 v15, 0x1c

    const/16 v16, 0x0

    move-object/from16 v7, p0

    invoke-static/range {v7 .. v16}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {v1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_fc
    .catchall {:try_start_d3 .. :try_end_fc} :catchall_101

    .line 1656
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    const/4 v3, 0x0

    return-object v3

    :catchall_101
    move-exception v0

    const/4 v3, 0x0

    :try_start_103
    const-string v5, "log"

    .line 1652
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_10f

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v4

    :cond_10f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "tiktok api download failed: "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-wide/16 v7, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/16 v12, 0x1c

    const/4 v13, 0x0

    move-object/from16 v4, p0

    invoke-static/range {v4 .. v13}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {v1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_133
    .catchall {:try_start_103 .. :try_end_133} :catchall_14f

    .line 1653
    :try_start_133
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->delete()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_140
    .catchall {:try_start_133 .. :try_end_140} :catchall_141

    goto :goto_14b

    :catchall_141
    move-exception v0

    :try_start_142
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_14b
    .catchall {:try_start_142 .. :try_end_14b} :catchall_14f

    .line 1656
    :goto_14b
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    :goto_14e
    return-object v3

    :catchall_14f
    move-exception v0

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    throw v0
.end method

.method private final enforceCut(Landroid/content/Context;Ljava/io/File;IILkotlin/jvm/functions/Function1;)Lcom/ak/grab/Engine$Cut;
    .registers 42
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            "II",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lorg/json/JSONObject;",
            "Lkotlin/Unit;",
            ">;)",
            "Lcom/ak/grab/Engine$Cut;"
        }
    .end annotation

    move-object/from16 v11, p0

    move-object/from16 v12, p2

    move/from16 v13, p3

    move/from16 v0, p4

    move-object/from16 v14, p5

    const-string v15, "format(...)"

    const-string v10, "%.1f"

    const-string v9, "cut: result is "

    const-string v8, "cut: copy gave "

    const-string v1, "cut: trimming "

    const/4 v6, 0x0

    if-gtz v13, :cond_1f

    if-gtz v0, :cond_1f

    .line 1818
    new-instance v0, Lcom/ak/grab/Engine$Cut;

    invoke-direct {v0, v12, v6}, Lcom/ak/grab/Engine$Cut;-><init>(Ljava/io/File;Z)V

    return-object v0

    .line 1819
    :cond_1f
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_389

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v16, 0x0

    cmp-long v2, v2, v16

    if-nez v2, :cond_31

    goto/16 :goto_389

    .line 1820
    :cond_31
    invoke-direct/range {p0 .. p1}, Lcom/ak/grab/Engine;->ffmpeg(Landroid/content/Context;)Lcom/ak/grab/Engine$Ffmpeg;

    move-result-object v7

    if-nez v7, :cond_58

    move-object v0, v11

    check-cast v0, Lcom/ak/grab/Engine;

    const-string v2, "log"

    const-string v3, "cut: the converter did not start, keeping the full file"

    const-wide/16 v4, 0x0

    const-wide/16 v7, 0x0

    const/4 v0, 0x0

    const/16 v9, 0x1c

    const/4 v10, 0x0

    move-object/from16 v1, p0

    move v13, v6

    move-wide v6, v7

    move-object v8, v0

    .line 1821
    invoke-static/range {v1 .. v10}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {v14, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1822
    new-instance v0, Lcom/ak/grab/Engine$Cut;

    invoke-direct {v0, v12, v13}, Lcom/ak/grab/Engine$Cut;-><init>(Ljava/io/File;Z)V

    return-object v0

    :cond_58
    const-wide/16 v18, 0x0

    if-le v0, v13, :cond_60

    sub-int/2addr v0, v13

    int-to-double v2, v0

    move-wide v4, v2

    goto :goto_62

    :cond_60
    move-wide/from16 v4, v18

    .line 1825
    :goto_62
    invoke-direct {v11, v7, v12}, Lcom/ak/grab/Engine;->mediaSeconds(Lcom/ak/grab/Engine$Ffmpeg;Ljava/io/File;)D

    move-result-wide v2

    cmpl-double v0, v4, v18

    if-lez v0, :cond_ab

    cmpl-double v20, v2, v18

    if-lez v20, :cond_ab

    const-wide/high16 v20, 0x4000000000000000L    # 2.0

    add-double v20, v4, v20

    cmpg-double v20, v2, v20

    if-gtz v20, :cond_ab

    const-string v0, "log"

    double-to-int v1, v2

    .line 1827
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "cut: file is already "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "s, nothing to trim"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-wide/16 v4, 0x0

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x1c

    const/4 v13, 0x0

    move-object/from16 v1, p0

    move-object v2, v0

    move v15, v6

    move-wide v6, v7

    move-object v8, v9

    move v9, v10

    move-object v10, v13

    invoke-static/range {v1 .. v10}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {v14, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1828
    new-instance v0, Lcom/ak/grab/Engine$Cut;

    invoke-direct {v0, v12, v15}, Lcom/ak/grab/Engine$Cut;-><init>(Ljava/io/File;Z)V

    return-object v0

    .line 1830
    :cond_ab
    invoke-static/range {p2 .. p2}, Lkotlin/io/FilesKt;->getExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v20

    move-object/from16 v21, v20

    check-cast v21, Ljava/lang/CharSequence;

    invoke-interface/range {v21 .. v21}, Ljava/lang/CharSequence;->length()I

    move-result v21

    if-lez v21, :cond_ba

    goto :goto_bc

    :cond_ba
    const/16 v20, 0x0

    :goto_bc
    move-object/from16 v6, v20

    move-object/from16 v20, v7

    if-eqz v6, :cond_d6

    new-instance v7, Ljava/lang/StringBuilder;

    move-object/from16 v21, v8

    const-string v8, "."

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_da

    goto :goto_d8

    :cond_d6
    move-object/from16 v21, v8

    :goto_d8
    const-string v6, ""

    :cond_da
    move-object v8, v6

    .line 1831
    new-instance v6, Ljava/io/File;

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v7

    move-object/from16 v22, v9

    invoke-static/range {p2 .. p2}, Lkotlin/io/FilesKt;->getNameWithoutExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v9

    move-object/from16 v23, v10

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ".cut"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v6, v7, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_103
    const-string v7, "log"

    double-to-int v2, v2

    double-to-int v3, v4

    .line 1857
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "s to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "s with ffmpeg"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_124
    .catchall {:try_start_103 .. :try_end_124} :catchall_360

    const-wide/16 v9, 0x0

    const-wide/16 v24, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x1c

    const/16 v28, 0x0

    move-object/from16 v1, p0

    move-object v2, v7

    move-wide/from16 v29, v4

    move-wide v4, v9

    move-object v9, v6

    move-object/from16 v10, v20

    move-wide/from16 v6, v24

    move-object/from16 v31, v8

    move-object/from16 v32, v21

    move-object/from16 v8, v26

    move-object/from16 p4, v9

    move-object/from16 v33, v22

    move/from16 v9, v27

    move-object/from16 v13, v23

    move-object/from16 v10, v28

    :try_start_149
    invoke-static/range {v1 .. v10}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-interface {v14, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v8, 0x1

    move-object/from16 v1, v20

    move/from16 v2, p3

    move-object/from16 v3, p2

    move-wide/from16 v4, v29

    move-object/from16 v6, p4

    move-object/from16 v7, p1

    .line 1858
    invoke-static/range {v1 .. v8}, Lcom/ak/grab/Engine;->enforceCut$run(Lcom/ak/grab/Engine$Ffmpeg;ILjava/io/File;DLjava/io/File;Landroid/content/Context;Z)Z

    move-result v21
    :try_end_161
    .catchall {:try_start_149 .. :try_end_161} :catchall_35c

    if-eqz v21, :cond_171

    move-object/from16 v9, p4

    move-object/from16 v10, v20

    .line 1859
    :try_start_167
    invoke-direct {v11, v10, v9}, Lcom/ak/grab/Engine;->mediaSeconds(Lcom/ak/grab/Engine$Ffmpeg;Ljava/io/File;)D

    move-result-wide v1
    :try_end_16b
    .catchall {:try_start_167 .. :try_end_16b} :catchall_16d

    move-wide v6, v1

    goto :goto_177

    :catchall_16d
    move-exception v0

    move-object v3, v9

    goto/16 :goto_362

    :cond_171
    move-object/from16 v9, p4

    move-object/from16 v10, v20

    move-wide/from16 v6, v18

    :goto_177
    if-eqz v21, :cond_2a4

    if-lez v0, :cond_2a4

    cmpl-double v0, v6, v18

    if-lez v0, :cond_2a4

    sub-double v0, v6, v29

    .line 1860
    :try_start_181
    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x3fe8000000000000L    # 0.75

    cmpl-double v0, v0, v2

    if-lez v0, :cond_2a4

    const-string v2, "log"

    double-to-int v0, v6

    .line 1861
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v3, v32

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "s, re-cutting exactly"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_1a3
    .catchall {:try_start_181 .. :try_end_1a3} :catchall_29d

    const-wide/16 v4, 0x0

    const-wide/16 v18, 0x0

    const/4 v8, 0x0

    const/16 v0, 0x1c

    const/16 v20, 0x0

    move-object/from16 v1, p0

    move-wide/from16 v34, v6

    move-wide/from16 v6, v18

    move-object/from16 p4, v9

    move v9, v0

    move-object/from16 v18, v10

    move-object/from16 v10, v20

    :try_start_1b9
    invoke-static/range {v1 .. v10}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {v14, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1863
    new-instance v9, Ljava/io/File;

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-static/range {p2 .. p2}, Lkotlin/io/FilesKt;->getNameWithoutExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".cutkeep"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v6, v31

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v9, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_1e6
    .catchall {:try_start_1b9 .. :try_end_1e6} :catchall_299

    .line 1864
    :try_start_1e6
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v11

    check-cast v0, Lcom/ak/grab/Engine;

    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x6

    const/16 v27, 0x0

    move-object/from16 v22, p4

    move-object/from16 v23, v9

    invoke-static/range {v22 .. v27}, Lkotlin/io/FilesKt;->copyTo$default(Ljava/io/File;Ljava/io/File;ZIILjava/lang/Object;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_201
    .catchall {:try_start_1e6 .. :try_end_201} :catchall_202

    goto :goto_20c

    :catchall_202
    move-exception v0

    :try_start_203
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_20c
    const/4 v8, 0x0

    move-object/from16 v1, v18

    move/from16 v2, p3

    move-object/from16 v3, p2

    move-wide/from16 v4, v29

    move-object/from16 v6, p4

    move-object/from16 v7, p1

    .line 1865
    invoke-static/range {v1 .. v8}, Lcom/ak/grab/Engine;->enforceCut$run(Lcom/ak/grab/Engine$Ffmpeg;ILjava/io/File;DLjava/io/File;Landroid/content/Context;Z)Z

    move-result v0
    :try_end_21d
    .catchall {:try_start_203 .. :try_end_21d} :catchall_299

    if-eqz v0, :cond_24b

    move-object/from16 v10, p4

    move-object/from16 v1, v18

    .line 1866
    :try_start_223
    invoke-direct {v11, v1, v10}, Lcom/ak/grab/Engine;->mediaSeconds(Lcom/ak/grab/Engine$Ffmpeg;Ljava/io/File;)D

    move-result-wide v6
    :try_end_227
    .catchall {:try_start_223 .. :try_end_227} :catchall_247

    .line 1867
    :try_start_227
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v11

    check-cast v0, Lcom/ak/grab/Engine;

    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_237
    .catchall {:try_start_227 .. :try_end_237} :catchall_238

    goto :goto_242

    :catchall_238
    move-exception v0

    :try_start_239
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_242
    .catchall {:try_start_239 .. :try_end_242} :catchall_247

    :goto_242
    move-wide/from16 v34, v6

    move-object v12, v10

    goto/16 :goto_2a7

    :catchall_247
    move-exception v0

    move-object v3, v10

    goto/16 :goto_362

    :cond_24b
    move-object/from16 v10, p4

    .line 1868
    :try_start_24d
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_293

    invoke-virtual {v9}, Ljava/io/File;->length()J

    move-result-wide v0
    :try_end_257
    .catchall {:try_start_24d .. :try_end_257} :catchall_296

    cmp-long v0, v0, v16

    if-lez v0, :cond_293

    .line 1869
    :try_start_25b
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v11

    check-cast v0, Lcom/ak/grab/Engine;

    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    invoke-virtual {v9, v10}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_26e
    .catchall {:try_start_25b .. :try_end_26e} :catchall_26f

    goto :goto_279

    :catchall_26f
    move-exception v0

    :try_start_270
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_279
    const-string v2, "log"

    const-string v3, "cut: exact re-cut failed, keeping the copy result"
    :try_end_27d
    .catchall {:try_start_270 .. :try_end_27d} :catchall_296

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x1c

    const/4 v0, 0x0

    move-object/from16 v1, p0

    move-object v12, v10

    move-object v10, v0

    .line 1870
    :try_start_289
    invoke-static/range {v1 .. v10}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {v14, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_290
    .catchall {:try_start_289 .. :try_end_290} :catchall_291

    goto :goto_2a7

    :catchall_291
    move-exception v0

    goto :goto_29f

    :cond_293
    move-object v12, v10

    const/4 v6, 0x0

    goto :goto_2a9

    :catchall_296
    move-exception v0

    move-object v12, v10

    goto :goto_29f

    :catchall_299
    move-exception v0

    move-object/from16 v12, p4

    goto :goto_29f

    :catchall_29d
    move-exception v0

    move-object v12, v9

    :goto_29f
    move-object/from16 v2, p2

    move-object v3, v12

    goto/16 :goto_363

    :cond_2a4
    move-wide/from16 v34, v6

    move-object v12, v9

    :goto_2a7
    move/from16 v6, v21

    :goto_2a9
    if-eqz v6, :cond_31e

    :try_start_2ab
    const-string v2, "log"

    .line 1876
    sget-object v0, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    invoke-static/range {v34 .. v35}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3
    :try_end_2b6
    .catchall {:try_start_2ab .. :try_end_2b6} :catchall_318

    const/4 v10, 0x0

    :try_start_2b7
    aput-object v3, v1, v10

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    invoke-static {v13, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v3, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    new-array v3, v0, [Ljava/lang/Object;

    invoke-static/range {v29 .. v30}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    aput-object v4, v3, v10

    invoke-static {v3, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    invoke-static {v13, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, Ljava/lang/StringBuilder;

    move-object/from16 v5, v33

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "s of "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "s"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_2f8
    .catchall {:try_start_2b7 .. :try_end_2f8} :catchall_315

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x1c

    const/4 v13, 0x0

    move-object/from16 v1, p0

    move v15, v10

    move-object v10, v13

    :try_start_304
    invoke-static/range {v1 .. v10}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-interface {v14, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1877
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->delete()Z

    .line 1878
    new-instance v1, Lcom/ak/grab/Engine$Cut;

    invoke-direct {v1, v12, v0}, Lcom/ak/grab/Engine$Cut;-><init>(Ljava/io/File;Z)V
    :try_end_313
    .catchall {:try_start_304 .. :try_end_313} :catchall_35a

    goto/16 :goto_388

    :catchall_315
    move-exception v0

    move v15, v10

    goto :goto_31a

    :catchall_318
    move-exception v0

    const/4 v15, 0x0

    :goto_31a
    move-object/from16 v2, p2

    move-object v3, v12

    goto :goto_364

    :cond_31e
    const/4 v15, 0x0

    .line 1880
    :try_start_31f
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v11

    check-cast v0, Lcom/ak/grab/Engine;

    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_32f
    .catchall {:try_start_31f .. :try_end_32f} :catchall_330

    goto :goto_33a

    :catchall_330
    move-exception v0

    :try_start_331
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_33a
    const-string v2, "log"

    const-string v3, "cut: ffmpeg could not trim, keeping the full file"

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x1c

    const/4 v10, 0x0

    move-object/from16 v1, p0

    .line 1881
    invoke-static/range {v1 .. v10}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {v14, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1882
    new-instance v1, Lcom/ak/grab/Engine$Cut;
    :try_end_351
    .catchall {:try_start_331 .. :try_end_351} :catchall_35a

    move-object/from16 v2, p2

    move-object v3, v12

    :try_start_354
    invoke-direct {v1, v2, v15}, Lcom/ak/grab/Engine$Cut;-><init>(Ljava/io/File;Z)V
    :try_end_357
    .catchall {:try_start_354 .. :try_end_357} :catchall_358

    goto :goto_388

    :catchall_358
    move-exception v0

    goto :goto_364

    :catchall_35a
    move-exception v0

    goto :goto_31a

    :catchall_35c
    move-exception v0

    move-object/from16 v3, p4

    goto :goto_362

    :catchall_360
    move-exception v0

    move-object v3, v6

    :goto_362
    move-object v2, v12

    :goto_363
    const/4 v15, 0x0

    :goto_364
    const-string v1, "AKEngine"

    const-string v4, "cut failed"

    .line 1885
    invoke-static {v1, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1886
    :try_start_36b
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_378
    .catchall {:try_start_36b .. :try_end_378} :catchall_379

    goto :goto_383

    :catchall_379
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1887
    :goto_383
    new-instance v1, Lcom/ak/grab/Engine$Cut;

    invoke-direct {v1, v2, v15}, Lcom/ak/grab/Engine$Cut;-><init>(Ljava/io/File;Z)V

    :goto_388
    return-object v1

    :cond_389
    :goto_389
    move v15, v6

    move-object v2, v12

    .line 1819
    new-instance v0, Lcom/ak/grab/Engine$Cut;

    invoke-direct {v0, v2, v15}, Lcom/ak/grab/Engine$Cut;-><init>(Ljava/io/File;Z)V

    return-object v0
.end method

.method private static final enforceCut$run(Lcom/ak/grab/Engine$Ffmpeg;ILjava/io/File;DLjava/io/File;Landroid/content/Context;Z)Z
    .registers 10

    .line 1836
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {p5}, Ljava/io/File;->delete()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_e

    goto :goto_18

    :catchall_e
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1837
    :goto_18
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1838
    invoke-virtual {p0}, Lcom/ak/grab/Engine$Ffmpeg;->getExe()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v1, "-y"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-lez p1, :cond_3b

    const-string v1, "-ss"

    .line 1839
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3b
    const-string p1, "-i"

    .line 1840
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-wide/16 p1, 0x0

    cmpl-double p1, p3, p1

    if-lez p1, :cond_5a

    const-string p1, "-t"

    .line 1841
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    double-to-int p1, p3

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5a
    if-eqz p7, :cond_71

    const-string p1, "-c"

    .line 1843
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string p1, "copy"

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string p1, "-avoid_negative_ts"

    .line 1844
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string p1, "make_zero"

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a3

    :cond_71
    const-string p1, "-c:v"

    .line 1846
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string p1, "libx264"

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string p1, "-preset"

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string p1, "veryfast"

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string p1, "-crf"

    .line 1847
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string p1, "23"

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string p1, "-c:a"

    .line 1848
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string p1, "aac"

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string p1, "-b:a"

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string p1, "160k"

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1850
    :goto_a3
    invoke-virtual {p5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object p1, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    .line 1851
    check-cast v0, Ljava/lang/Iterable;

    const/4 p2, 0x1

    invoke-static {v0, p2}, Lkotlin/collections/CollectionsKt;->drop(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object p3

    invoke-virtual {p6}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p4

    const-string p6, "getCacheDir(...)"

    invoke-static {p4, p6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p1, p0, p3, p4}, Lcom/ak/grab/Engine;->ffRun(Lcom/ak/grab/Engine$Ffmpeg;Ljava/util/List;Ljava/io/File;)Ljava/lang/ProcessBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p0

    .line 1852
    invoke-virtual {p0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    const-string p3, "getInputStream(...)"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p3, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance p4, Ljava/io/InputStreamReader;

    invoke-direct {p4, p1, p3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast p4, Ljava/io/Reader;

    instance-of p1, p4, Ljava/io/BufferedReader;

    if-eqz p1, :cond_dd

    check-cast p4, Ljava/io/BufferedReader;

    goto :goto_e5

    :cond_dd
    new-instance p1, Ljava/io/BufferedReader;

    const/16 p3, 0x2000

    invoke-direct {p1, p4, p3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object p4, p1

    :goto_e5
    check-cast p4, Ljava/io/Closeable;

    :try_start_e7
    move-object p1, p4

    check-cast p1, Ljava/io/BufferedReader;

    check-cast p1, Ljava/io/Reader;

    invoke-static {p1}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;
    :try_end_ef
    .catchall {:try_start_e7 .. :try_end_ef} :catchall_10c

    const/4 p1, 0x0

    invoke-static {p4, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 1853
    invoke-virtual {p0}, Ljava/lang/Process;->waitFor()I

    move-result p0

    if-nez p0, :cond_10a

    invoke-virtual {p5}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_10a

    invoke-virtual {p5}, Ljava/io/File;->length()J

    move-result-wide p0

    const-wide/16 p3, 0x0

    cmp-long p0, p0, p3

    if-lez p0, :cond_10a

    goto :goto_10b

    :cond_10a
    const/4 p2, 0x0

    :goto_10b
    return p2

    :catchall_10c
    move-exception p0

    .line 1852
    :try_start_10d
    throw p0
    :try_end_10e
    .catchall {:try_start_10d .. :try_end_10e} :catchall_10e

    :catchall_10e
    move-exception p1

    invoke-static {p4, p0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p1
.end method

.method private final ensureFfLibs(Landroid/content/Context;)Ljava/io/File;
    .registers 12

    .line 1741
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getNoBackupFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "youtubedl-android"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1742
    invoke-static {v0}, Lkotlin/io/FilesKt;->walkTopDown(Ljava/io/File;)Lkotlin/io/FileTreeWalk;

    move-result-object v0

    check-cast v0, Lkotlin/sequences/Sequence;

    .line 1989
    invoke-interface {v0}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_15
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-eqz v1, :cond_69

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Ljava/io/File;

    .line 1743
    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_15

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "lib"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_15

    invoke-virtual {v5}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v6

    if-eqz v6, :cond_42

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    goto :goto_43

    :cond_42
    move-object v6, v4

    :goto_43
    const-string v7, "usr"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_15

    invoke-virtual {v5}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_15

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 1990
    array-length v6, v5

    move v7, v3

    :goto_56
    if-ge v7, v6, :cond_15

    aget-object v8, v5, v7

    .line 1743
    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v9, "libavcodec"

    invoke-static {v8, v9, v3, v2, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_66

    goto :goto_6a

    :cond_66
    add-int/lit8 v7, v7, 0x1

    goto :goto_56

    :cond_69
    move-object v1, v4

    :goto_6a
    check-cast v1, Ljava/io/File;

    if-eqz v1, :cond_6f

    return-object v1

    .line 1745
    :cond_6f
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    const-string v5, "libffmpeg.zip.so"

    invoke-direct {v0, v1, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1746
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_83

    return-object v4

    .line 1747
    :cond_83
    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p1

    const-string v5, "fflibs"

    invoke-direct {v1, p1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1748
    :try_start_8e
    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object p1, p0

    check-cast p1, Lcom/ak/grab/Engine;

    .line 1749
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 1750
    new-instance p1, Ljava/util/zip/ZipInputStream;

    new-instance v5, Ljava/io/BufferedInputStream;

    new-instance v6, Ljava/io/FileInputStream;

    invoke-direct {v6, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    check-cast v6, Ljava/io/InputStream;

    invoke-direct {v5, v6}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    check-cast v5, Ljava/io/InputStream;

    invoke-direct {p1, v5}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    check-cast p1, Ljava/io/Closeable;
    :try_end_ab
    .catchall {:try_start_8e .. :try_end_ab} :catchall_112

    :try_start_ab
    move-object v0, p1

    check-cast v0, Ljava/util/zip/ZipInputStream;

    .line 1751
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v5

    :goto_b2
    if-eqz v5, :cond_ef

    .line 1753
    new-instance v6, Ljava/io/File;

    invoke-virtual {v5}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v1, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1754
    invoke-virtual {v5}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_c7

    .line 1755
    invoke-virtual {v6}, Ljava/io/File;->mkdirs()Z

    goto :goto_e3

    .line 1757
    :cond_c7
    invoke-virtual {v6}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v5

    if-eqz v5, :cond_d0

    invoke-virtual {v5}, Ljava/io/File;->mkdirs()Z

    :cond_d0
    new-instance v5, Ljava/io/FileOutputStream;

    .line 1758
    invoke-direct {v5, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    check-cast v5, Ljava/io/Closeable;
    :try_end_d7
    .catchall {:try_start_ab .. :try_end_d7} :catchall_10b

    :try_start_d7
    move-object v6, v5

    check-cast v6, Ljava/io/OutputStream;

    move-object v7, v0

    check-cast v7, Ljava/io/InputStream;

    invoke-static {v7, v6, v3, v2, v4}, Lkotlin/io/ByteStreamsKt;->copyTo$default(Ljava/io/InputStream;Ljava/io/OutputStream;IILjava/lang/Object;)J
    :try_end_e0
    .catchall {:try_start_d7 .. :try_end_e0} :catchall_e8

    :try_start_e0
    invoke-static {v5, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 1760
    :goto_e3
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v5
    :try_end_e7
    .catchall {:try_start_e0 .. :try_end_e7} :catchall_10b

    goto :goto_b2

    :catchall_e8
    move-exception v0

    .line 1758
    :try_start_e9
    throw v0
    :try_end_ea
    .catchall {:try_start_e9 .. :try_end_ea} :catchall_ea

    :catchall_ea
    move-exception v1

    :try_start_eb
    invoke-static {v5, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1

    .line 1762
    :cond_ef
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_f1
    .catchall {:try_start_eb .. :try_end_f1} :catchall_10b

    .line 1750
    :try_start_f1
    invoke-static {p1, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 1763
    invoke-direct {p0, v1}, Lcom/ak/grab/Engine;->fixSymlinks(Ljava/io/File;)V

    .line 1764
    new-instance p1, Ljava/io/File;

    const-string v0, "usr/lib"

    invoke-direct {p1, v1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_105

    goto :goto_106

    :cond_105
    move-object p1, v4

    .line 1748
    :goto_106
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_10a
    .catchall {:try_start_f1 .. :try_end_10a} :catchall_112

    goto :goto_11d

    :catchall_10b
    move-exception v0

    .line 1750
    :try_start_10c
    throw v0
    :try_end_10d
    .catchall {:try_start_10c .. :try_end_10d} :catchall_10d

    :catchall_10d
    move-exception v1

    :try_start_10e
    invoke-static {p1, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
    :try_end_112
    .catchall {:try_start_10e .. :try_end_112} :catchall_112

    :catchall_112
    move-exception p1

    .line 1748
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 1765
    :goto_11d
    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-nez v0, :cond_125

    move-object v4, p1

    goto :goto_12c

    :cond_125
    const-string p1, "AKEngine"

    const-string v1, "ffmpeg: could not unpack the codec libraries"

    .line 1766
    invoke-static {p1, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1765
    :goto_12c
    check-cast v4, Ljava/io/File;

    return-object v4
.end method

.method private final ev(Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 10

    .line 165
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "kind"

    .line 166
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 167
    move-object p1, p2

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-lez p1, :cond_18

    const-string p1, "msg"

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_18
    const-wide/16 p1, 0x0

    cmpl-double p1, p3, p1

    if-ltz p1, :cond_23

    const-string p1, "progress"

    .line 168
    invoke-virtual {v0, p1, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    :cond_23
    const-wide/16 p1, 0x0

    cmp-long p1, p5, p1

    if-ltz p1, :cond_2e

    const-string p1, "eta"

    .line 169
    invoke-virtual {v0, p1, p5, p6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_2e
    if-eqz p7, :cond_35

    const-string p1, "data"

    .line 170
    invoke-virtual {v0, p1, p7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_35
    return-object v0
.end method

.method static synthetic ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;
    .registers 16

    and-int/lit8 v0, p8, 0x2

    if-eqz v0, :cond_7

    const-string v0, ""

    goto :goto_8

    :cond_7
    move-object v0, p2

    :goto_8
    and-int/lit8 v1, p8, 0x4

    if-eqz v1, :cond_f

    const-wide/high16 v1, -0x4010000000000000L    # -1.0

    goto :goto_10

    :cond_f
    move-wide v1, p3

    :goto_10
    and-int/lit8 v3, p8, 0x8

    if-eqz v3, :cond_17

    const-wide/16 v3, -0x1

    goto :goto_18

    :cond_17
    move-wide v3, p5

    :goto_18
    and-int/lit8 v5, p8, 0x10

    if-eqz v5, :cond_1e

    const/4 v5, 0x0

    goto :goto_1f

    :cond_1e
    move-object v5, p7

    :goto_1f
    move-object p2, p0

    move-object p3, p1

    move-object p4, v0

    move-wide p5, v1

    move-wide p7, v3

    move-object p9, v5

    .line 164
    invoke-direct/range {p2 .. p9}, Lcom/ak/grab/Engine;->ev(Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method private static final extractAudio$lambda$89(Landroid/content/Context;Lkotlin/jvm/functions/Function1;Ljava/lang/String;Ljava/lang/String;)V
    .registers 32

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    const-string v4, "name"

    const-string v5, "fallback"

    const-string v6, "MP3 needs the converter, and "

    const-string v7, "$ctx"

    invoke-static {v0, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "$emit"

    invoke-static {v1, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "$uri"

    invoke-static {v2, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "$bitrate"

    invoke-static {v3, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v7, 0x1

    :try_start_23
    sget-object v8, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    .line 1468
    invoke-virtual {v8, v0}, Lcom/ak/grab/Engine;->init(Landroid/content/Context;)Z

    move-result v9

    if-nez v9, :cond_40

    const-string v9, "mp3_error"

    const-string v10, "The engine did not start. Try again."

    const-wide/16 v11, 0x0

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x1c

    const/16 v17, 0x0

    .line 1469
    invoke-static/range {v8 .. v17}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {v1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 1472
    :cond_40
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v9

    .line 1473
    invoke-direct {v8, v0, v2}, Lcom/ak/grab/Engine;->localFileOf(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_2f3

    .line 1474
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_2f3

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v10

    const-wide/16 v12, 0x0

    cmp-long v2, v10, v12

    if-nez v2, :cond_5c

    goto/16 :goto_2f3

    .line 1478
    :cond_5c
    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v8, v9}, Lcom/ak/grab/Engine;->ffmpeg(Landroid/content/Context;)Lcom/ak/grab/Engine$Ffmpeg;

    move-result-object v2

    if-nez v2, :cond_9f

    sget-object v0, Lcom/ak/grab/Engine;->ffProbeError:Ljava/lang/String;

    if-nez v0, :cond_6b

    const-string v0, "the converter is not in this build"

    :cond_6b
    const-string v9, "mp3_error"

    .line 1484
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ". Your file still plays: use Share or Open."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const-wide/16 v11, 0x0

    const-wide/16 v13, 0x0

    .line 1485
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "why"

    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v15

    const/16 v16, 0xc

    const/16 v17, 0x0

    .line 1482
    invoke-static/range {v8 .. v17}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 1481
    invoke-interface {v1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 1490
    :cond_9f
    new-instance v6, Ljava/io/File;

    const/4 v8, 0x0

    invoke-virtual {v9, v8}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v10

    if-nez v10, :cond_ac

    invoke-virtual {v9}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v10

    :cond_ac
    const-string v11, "dl"

    invoke-direct {v6, v10, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1491
    invoke-virtual {v6}, Ljava/io/File;->mkdirs()Z

    .line 1492
    invoke-static {v0}, Lkotlin/io/FilesKt;->getNameWithoutExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v10

    const/16 v11, 0x5a

    invoke-static {v10, v11}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v10

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_c8

    const-string v10, "audio"

    :cond_c8
    check-cast v10, Ljava/lang/String;

    .line 1493
    new-instance v11, Ljava/io/File;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, ".mp3"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-direct {v11, v6, v14}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v14, 0x2

    move v15, v14

    .line 1495
    :goto_e4
    invoke-virtual {v11}, Ljava/io/File;->exists()Z

    move-result v16

    if-eqz v16, :cond_111

    .line 1496
    new-instance v11, Ljava/io/File;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, " ("

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, ").mp3"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v6, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    add-int/lit8 v15, v15, 0x1

    const-wide/16 v12, 0x0

    goto :goto_e4

    :cond_111
    sget-object v10, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    const-string v19, "mp3_start"

    .line 1499
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    const-string v13, "getName(...)"

    invoke-static {v12, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide/16 v21, 0x0

    const-wide/16 v23, 0x0

    new-instance v13, Lorg/json/JSONObject;

    invoke-direct {v13}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v13, v4, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v25

    const/16 v26, 0xc

    const/16 v27, 0x0

    move-object/from16 v18, v10

    move-object/from16 v20, v12

    invoke-static/range {v18 .. v27}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v12

    invoke-interface {v1, v12}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1500
    sget-object v12, Lcom/ak/grab/AudioQuality;->INSTANCE:Lcom/ak/grab/AudioQuality;

    invoke-virtual {v12, v3}, Lcom/ak/grab/AudioQuality;->kbps(Ljava/lang/String;)I

    move-result v3

    const/16 v12, 0xc

    new-array v12, v12, [Ljava/lang/String;

    .line 1502
    invoke-virtual {v2}, Lcom/ak/grab/Engine$Ffmpeg;->getExe()Ljava/io/File;

    move-result-object v13

    invoke-virtual {v13}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v13

    const/4 v15, 0x0

    aput-object v13, v12, v15

    const-string v13, "-y"

    aput-object v13, v12, v7

    const-string v13, "-i"

    aput-object v13, v12, v14

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v13

    const/4 v14, 0x3

    aput-object v13, v12, v14

    const-string v13, "-vn"

    const/4 v14, 0x4

    aput-object v13, v12, v14

    const-string v13, "-acodec"

    const/4 v14, 0x5

    aput-object v13, v12, v14

    const-string v13, "libmp3lame"

    const/4 v14, 0x6

    aput-object v13, v12, v14

    const-string v13, "-b:a"

    const/4 v14, 0x7

    aput-object v13, v12, v14

    .line 1503
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v13, "k"

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/16 v13, 0x8

    aput-object v3, v12, v13

    const-string v3, "-id3v2_version"

    const/16 v13, 0x9

    aput-object v3, v12, v13

    const-string v3, "3"

    const/16 v13, 0xa

    aput-object v3, v12, v13

    .line 1504
    invoke-virtual {v11}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    const/16 v13, 0xb

    aput-object v3, v12, v13

    .line 1501
    invoke-static {v12}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    .line 1506
    invoke-direct {v10, v2, v0}, Lcom/ak/grab/Engine;->mediaSeconds(Lcom/ak/grab/Engine$Ffmpeg;Ljava/io/File;)D

    move-result-wide v12

    .line 1507
    check-cast v3, Ljava/lang/Iterable;

    invoke-static {v3, v7}, Lkotlin/collections/CollectionsKt;->drop(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v0

    invoke-direct {v10, v2, v0, v6}, Lcom/ak/grab/Engine;->ffRun(Lcom/ak/grab/Engine$Ffmpeg;Ljava/util/List;Ljava/io/File;)Ljava/lang/ProcessBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    .line 1508
    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    const-string v3, "getInputStream(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v3, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v6, Ljava/io/InputStreamReader;

    invoke-direct {v6, v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v6, Ljava/io/Reader;

    instance-of v2, v6, Ljava/io/BufferedReader;

    if-eqz v2, :cond_1d0

    check-cast v6, Ljava/io/BufferedReader;

    goto :goto_1d8

    :cond_1d0
    new-instance v2, Ljava/io/BufferedReader;

    const/16 v3, 0x2000

    invoke-direct {v2, v6, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v6, v2

    :goto_1d8
    check-cast v6, Ljava/io/Closeable;
    :try_end_1da
    .catchall {:try_start_23 .. :try_end_1da} :catchall_308

    :try_start_1da
    move-object v2, v6

    check-cast v2, Ljava/io/BufferedReader;

    .line 1509
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    :goto_1e1
    if-eqz v3, :cond_21e

    sget-object v10, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    .line 1511
    invoke-direct {v10, v3}, Lcom/ak/grab/Engine;->timeSeconds(Ljava/lang/String;)D

    move-result-wide v14

    const-wide/16 v18, 0x0

    cmpl-double v3, v14, v18

    if-lez v3, :cond_219

    cmpl-double v3, v12, v18

    if-lez v3, :cond_219

    const-string v19, "mp3_progress"

    const-string v20, "Converting"

    const-wide/high16 v21, 0x4059000000000000L    # 100.0

    mul-double v14, v14, v21

    div-double v21, v14, v12

    const-wide/16 v23, 0x0

    const-wide v25, 0x4058c00000000000L    # 99.0

    .line 1513
    invoke-static/range {v21 .. v26}, Lkotlin/ranges/RangesKt;->coerceIn(DDD)D

    move-result-wide v21

    const-wide/16 v23, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x18

    const/16 v27, 0x0

    move-object/from16 v18, v10

    invoke-static/range {v18 .. v27}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-interface {v1, v3}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1515
    :cond_219
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    goto :goto_1e1

    .line 1517
    :cond_21e
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_220
    .catchall {:try_start_1da .. :try_end_220} :catchall_2ea

    .line 1508
    :try_start_220
    invoke-static {v6, v8}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 1518
    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I

    move-result v0

    if-nez v0, :cond_2c2

    .line 1519
    invoke-virtual {v11}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_2c2

    invoke-virtual {v11}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v12, 0x0

    cmp-long v2, v2, v12

    if-lez v2, :cond_2c2

    sget-object v0, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;
    :try_end_23b
    .catchall {:try_start_220 .. :try_end_23b} :catchall_308

    .line 1522
    :try_start_23b
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {v0, v9, v11}, Lcom/ak/grab/Engine;->publish(Landroid/content/Context;Ljava/io/File;)Lcom/ak/grab/SavedFile;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_245
    .catchall {:try_start_23b .. :try_end_245} :catchall_246

    goto :goto_251

    :catchall_246
    move-exception v0

    :try_start_247
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_251
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_258

    goto :goto_259

    :cond_258
    move-object v8, v0

    :goto_259
    check-cast v8, Lcom/ak/grab/SavedFile;

    sget-object v12, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    const-string v13, "mp3_done"

    if-eqz v8, :cond_267

    .line 1526
    invoke-virtual {v8}, Lcom/ak/grab/SavedFile;->getName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_26b

    :cond_267
    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    :cond_26b
    move-object v14, v0

    invoke-static {v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-wide/16 v15, 0x0

    const-wide/16 v17, 0x0

    .line 1527
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    if-eqz v8, :cond_280

    .line 1528
    invoke-virtual {v8}, Lcom/ak/grab/SavedFile;->getName()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_284

    :cond_280
    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    :cond_284
    invoke-virtual {v0, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "uri"

    if-eqz v8, :cond_291

    .line 1529
    invoke-virtual {v8}, Lcom/ak/grab/SavedFile;->getUri()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_29e

    :cond_291
    invoke-static {v11}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "toString(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_29e
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "size"

    if-eqz v8, :cond_2aa

    .line 1530
    invoke-virtual {v8}, Lcom/ak/grab/SavedFile;->getSize()J

    move-result-wide v3

    goto :goto_2ae

    :cond_2aa
    invoke-virtual {v11}, Ljava/io/File;->length()J

    move-result-wide v3

    :goto_2ae
    invoke-virtual {v0, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1531
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    const/16 v20, 0xc

    const/16 v21, 0x0

    move-object/from16 v19, v0

    .line 1524
    invoke-static/range {v12 .. v21}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 1523
    invoke-interface {v1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_33c

    .line 1535
    :cond_2c2
    invoke-virtual {v11}, Ljava/io/File;->delete()Z

    sget-object v8, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    const-string v9, "mp3_error"

    const-string v10, "Could not convert that file. It is still saved and plays: use Share or Open."

    const-wide/16 v11, 0x0

    const-wide/16 v13, 0x0

    .line 1540
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v2, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "code"

    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v15

    const/16 v16, 0xc

    const/16 v17, 0x0

    .line 1537
    invoke-static/range {v8 .. v17}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 1536
    invoke-interface {v1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2e9
    .catchall {:try_start_247 .. :try_end_2e9} :catchall_308

    goto :goto_33c

    :catchall_2ea
    move-exception v0

    move-object v2, v0

    .line 1508
    :try_start_2ec
    throw v2
    :try_end_2ed
    .catchall {:try_start_2ec .. :try_end_2ed} :catchall_2ed

    :catchall_2ed
    move-exception v0

    move-object v3, v0

    :try_start_2ef
    invoke-static {v6, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3

    :cond_2f3
    :goto_2f3
    const-string v9, "mp3_error"

    const-string v10, "That file is no longer on the phone"

    const-wide/16 v11, 0x0

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x1c

    const/16 v17, 0x0

    .line 1475
    invoke-static/range {v8 .. v17}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {v1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_307
    .catchall {:try_start_2ef .. :try_end_307} :catchall_308

    return-void

    :catchall_308
    move-exception v0

    const-string v2, "AKEngine"

    const-string v3, "mp3 extraction failed"

    .line 1545
    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    sget-object v8, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    const-string v9, "mp3_error"

    .line 1550
    sget-object v2, Lcom/ak/grab/ErrorText;->INSTANCE:Lcom/ak/grab/ErrorText;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_320

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_320
    invoke-virtual {v2, v3}, Lcom/ak/grab/ErrorText;->mp3(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-wide/16 v11, 0x0

    const-wide/16 v13, 0x0

    .line 1551
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v0, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v15

    const/16 v16, 0xc

    const/16 v17, 0x0

    .line 1547
    invoke-static/range {v8 .. v17}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 1546
    invoke-interface {v1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_33c
    return-void
.end method

.method private final fetchDirect(Landroid/content/Context;Lcom/ak/grab/Engine$Direct;)Ljava/io/File;
    .registers 10

    const-string v0, ".mp4"

    const/4 v1, 0x0

    .line 784
    :try_start_3
    new-instance v2, Ljava/io/File;

    invoke-virtual {p1, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    if-nez v3, :cond_f

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    :cond_f
    const-string p1, "dl"

    invoke-direct {v2, v3, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 785
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 786
    invoke-virtual {p2}, Lcom/ak/grab/Engine$Direct;->getTitle()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    new-instance v3, Lkotlin/text/Regex;

    const-string v4, "[^A-Za-z0-9 ._-]"

    invoke-direct {v3, v4}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v4, "_"

    invoke-virtual {v3, p1, v4}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3e

    const-string p1, "pin"

    :cond_3e
    check-cast p1, Ljava/lang/String;

    const/16 v3, 0x3c

    invoke-static {p1, v3}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 787
    invoke-virtual {p2}, Lcom/ak/grab/Engine$Direct;->getUrl()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    move-object v4, v0

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static {v3, v4, v6, v5, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_58

    goto :goto_5a

    :cond_58
    const-string v0, ".jpg"

    :goto_5a
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 788
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 789
    new-instance p1, Ljava/net/URL;

    invoke-virtual {p2}, Lcom/ak/grab/Engine$Direct;->getUrl()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    const-string p2, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/net/HttpURLConnection;

    const/4 p2, 0x1

    .line 790
    invoke-virtual {p1, p2}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const/16 p2, 0x2ee0

    .line 791
    invoke-virtual {p1, p2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 p2, 0x7530

    .line 792
    invoke-virtual {p1, p2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const-string p2, "User-Agent"

    const-string v2, "Mozilla/5.0 (Linux; Android 13)"

    .line 793
    invoke-virtual {p1, p2, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 794
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p2

    check-cast p2, Ljava/io/Closeable;
    :try_end_9f
    .catchall {:try_start_3 .. :try_end_9f} :catchall_d7

    :try_start_9f
    move-object v2, p2

    check-cast v2, Ljava/io/InputStream;

    .line 1920
    new-instance v3, Ljava/io/FileOutputStream;

    .line 794
    invoke-direct {v3, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    check-cast v3, Ljava/io/Closeable;
    :try_end_a9
    .catchall {:try_start_9f .. :try_end_a9} :catchall_d0

    :try_start_a9
    move-object v4, v3

    check-cast v4, Ljava/io/FileOutputStream;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v4, Ljava/io/OutputStream;

    invoke-static {v2, v4, v6, v5, v1}, Lkotlin/io/ByteStreamsKt;->copyTo$default(Ljava/io/InputStream;Ljava/io/OutputStream;IILjava/lang/Object;)J
    :try_end_b4
    .catchall {:try_start_a9 .. :try_end_b4} :catchall_c9

    :try_start_b4
    invoke-static {v3, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_b7
    .catchall {:try_start_b4 .. :try_end_b7} :catchall_d0

    :try_start_b7
    invoke-static {p2, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 795
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 796
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide p1
    :try_end_c1
    .catchall {:try_start_b7 .. :try_end_c1} :catchall_d7

    const-wide/16 v2, 0x0

    cmp-long p1, p1, v2

    if-lez p1, :cond_df

    move-object v1, v0

    goto :goto_df

    :catchall_c9
    move-exception p1

    .line 794
    :try_start_ca
    throw p1
    :try_end_cb
    .catchall {:try_start_ca .. :try_end_cb} :catchall_cb

    :catchall_cb
    move-exception v0

    :try_start_cc
    invoke-static {v3, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_d0
    .catchall {:try_start_cc .. :try_end_d0} :catchall_d0

    :catchall_d0
    move-exception p1

    :try_start_d1
    throw p1
    :try_end_d2
    .catchall {:try_start_d1 .. :try_end_d2} :catchall_d2

    :catchall_d2
    move-exception v0

    :try_start_d3
    invoke-static {p2, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_d7
    .catchall {:try_start_d3 .. :try_end_d7} :catchall_d7

    :catchall_d7
    move-exception p1

    const-string p2, "AKEngine"

    const-string v0, "direct fetch failed"

    .line 798
    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_df
    :goto_df
    return-object v1
.end method

.method private final ffRun(Lcom/ak/grab/Engine$Ffmpeg;Ljava/util/List;Ljava/io/File;)Ljava/lang/ProcessBuilder;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ak/grab/Engine$Ffmpeg;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/io/File;",
            ")",
            "Ljava/lang/ProcessBuilder;"
        }
    .end annotation

    .line 1728
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 1729
    invoke-virtual {p1}, Lcom/ak/grab/Engine$Ffmpeg;->getExe()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1730
    check-cast p2, Ljava/util/Collection;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 1731
    new-instance p2, Ljava/lang/ProcessBuilder;

    check-cast v0, Ljava/util/List;

    invoke-direct {p2, v0}, Ljava/lang/ProcessBuilder;-><init>(Ljava/util/List;)V

    invoke-virtual {p2, v2}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object p2

    .line 1732
    invoke-virtual {p2}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object v0

    .line 1733
    invoke-virtual {p1}, Lcom/ak/grab/Engine$Ffmpeg;->getLibDir()Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_3c

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v1, "LD_LIBRARY_PATH"

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1734
    :cond_3c
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string p1, "TMPDIR"

    invoke-virtual {p3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1735
    invoke-virtual {p2, p3}, Ljava/lang/ProcessBuilder;->directory(Ljava/io/File;)Ljava/lang/ProcessBuilder;

    .line 1736
    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object p2
.end method

.method private final ffmpeg(Landroid/content/Context;)Lcom/ak/grab/Engine$Ffmpeg;
    .registers 12

    sget-object v0, Lcom/ak/grab/Engine;->ffCache:Lcom/ak/grab/Engine$Ffmpeg;

    if-eqz v0, :cond_f

    .line 1693
    invoke-virtual {v0}, Lcom/ak/grab/Engine$Ffmpeg;->getExe()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_f

    return-object v0

    :cond_f
    sget-boolean v0, Lcom/ak/grab/Engine;->ffProbeDone:Z

    if-eqz v0, :cond_16

    sget-object p1, Lcom/ak/grab/Engine;->ffCache:Lcom/ak/grab/Engine$Ffmpeg;

    return-object p1

    .line 1695
    :cond_16
    monitor-enter p0

    :try_start_17
    sget-boolean v0, Lcom/ak/grab/Engine;->ffProbeDone:Z

    if-eqz v0, :cond_1f

    sget-object p1, Lcom/ak/grab/Engine;->ffCache:Lcom/ak/grab/Engine$Ffmpeg;
    :try_end_1d
    .catchall {:try_start_17 .. :try_end_1d} :catchall_19a

    .line 1696
    monitor-exit p0

    return-object p1

    :cond_1f
    const/4 v0, 0x1

    :try_start_20
    sput-boolean v0, Lcom/ak/grab/Engine;->ffProbeDone:Z

    .line 1698
    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/io/File;

    .line 1699
    new-instance v4, Ljava/io/File;

    const-string v5, "libffmpeg.so"

    invoke-direct {v4, v1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v5, 0x0

    aput-object v4, v3, v5

    new-instance v4, Ljava/io/File;

    const-string v6, "ffmpeg"

    invoke-direct {v4, v1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    aput-object v4, v3, v0

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .line 1985
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_4d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v6, 0x0

    if-eqz v4, :cond_62

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v7, v4

    check-cast v7, Ljava/io/File;

    .line 1700
    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_4d

    goto :goto_63

    :cond_62
    move-object v4, v6

    :goto_63
    check-cast v4, Ljava/io/File;

    if-nez v4, :cond_9f

    .line 1701
    new-instance v3, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getNoBackupFilesDir()Ljava/io/File;

    move-result-object v4

    const-string v7, "youtubedl-android"

    invoke-direct {v3, v4, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v3}, Lkotlin/io/FilesKt;->walkTopDown(Ljava/io/File;)Lkotlin/io/FileTreeWalk;

    move-result-object v3

    check-cast v3, Lkotlin/sequences/Sequence;

    .line 1987
    invoke-interface {v3}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_7c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_9c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v7, v4

    check-cast v7, Ljava/io/File;

    .line 1702
    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_7c

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "ffmpeg"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7c

    goto :goto_9d

    :cond_9c
    move-object v4, v6

    .line 1988
    :goto_9d
    check-cast v4, Ljava/io/File;

    :cond_9f
    if-nez v4, :cond_c3

    const-string p1, "the converter is not in this build"

    sput-object p1, Lcom/ak/grab/Engine;->ffProbeError:Ljava/lang/String;

    const-string p1, "AKEngine"

    .line 1705
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ffmpeg: no binary in "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c1
    .catchall {:try_start_20 .. :try_end_c1} :catchall_19a

    .line 1706
    monitor-exit p0

    return-object v6

    :cond_c3
    :try_start_c3
    sget-object v1, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    .line 1708
    invoke-direct {v1, p1}, Lcom/ak/grab/Engine;->ensureFfLibs(Landroid/content/Context;)Ljava/io/File;

    move-result-object v3

    .line 1709
    new-instance v7, Lcom/ak/grab/Engine$Ffmpeg;

    invoke-direct {v7, v4, v3}, Lcom/ak/grab/Engine$Ffmpeg;-><init>(Ljava/io/File;Ljava/io/File;)V
    :try_end_ce
    .catchall {:try_start_c3 .. :try_end_ce} :catchall_19a

    .line 1711
    :try_start_ce
    sget-object v8, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    const-string v8, "-version"

    .line 1712
    invoke-static {v8}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p1

    const-string v9, "getCacheDir(...)"

    invoke-static {p1, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, v7, v8, p1}, Lcom/ak/grab/Engine;->ffRun(Lcom/ak/grab/Engine$Ffmpeg;Ljava/util/List;Ljava/io/File;)Ljava/lang/ProcessBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p1

    .line 1713
    invoke-virtual {p1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    const-string v8, "getInputStream(...)"

    invoke-static {v1, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v8, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v9, Ljava/io/InputStreamReader;

    invoke-direct {v9, v1, v8}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v9, Ljava/io/Reader;

    instance-of v1, v9, Ljava/io/BufferedReader;

    if-eqz v1, :cond_100

    check-cast v9, Ljava/io/BufferedReader;

    goto :goto_108

    :cond_100
    new-instance v1, Ljava/io/BufferedReader;

    const/16 v8, 0x2000

    invoke-direct {v1, v9, v8}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v9, v1

    :goto_108
    check-cast v9, Ljava/io/Closeable;
    :try_end_10a
    .catchall {:try_start_ce .. :try_end_10a} :catchall_13a

    :try_start_10a
    move-object v1, v9

    check-cast v1, Ljava/io/BufferedReader;

    check-cast v1, Ljava/io/Reader;

    invoke-static {v1}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v1
    :try_end_113
    .catchall {:try_start_10a .. :try_end_113} :catchall_133

    :try_start_113
    invoke-static {v9, v6}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 1714
    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I

    move-result p1

    if-nez p1, :cond_129

    check-cast v1, Ljava/lang/CharSequence;

    const-string p1, "ffmpeg version"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v1, p1, v5, v2, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_129

    goto :goto_12a

    :cond_129
    move v0, v5

    :goto_12a
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 1711
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_132
    .catchall {:try_start_113 .. :try_end_132} :catchall_13a

    goto :goto_145

    :catchall_133
    move-exception p1

    .line 1713
    :try_start_134
    throw p1
    :try_end_135
    .catchall {:try_start_134 .. :try_end_135} :catchall_135

    :catchall_135
    move-exception v0

    :try_start_136
    invoke-static {v9, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_13a
    .catchall {:try_start_136 .. :try_end_13a} :catchall_13a

    :catchall_13a
    move-exception p1

    .line 1711
    :try_start_13b
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 1715
    :goto_145
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_150

    move-object p1, v0

    :cond_150
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_194

    const-string p1, "the converter did not start on this phone"

    sput-object p1, Lcom/ak/grab/Engine;->ffProbeError:Ljava/lang/String;

    const-string p1, "AKEngine"

    .line 1718
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    if-eqz v3, :cond_169

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    goto :goto_16a

    :cond_169
    move-object v1, v6

    :goto_16a
    if-nez v1, :cond_16f

    const-string v1, "none"

    goto :goto_172

    :cond_16f
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    :goto_172
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ffmpeg: did not run from "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " libs="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_192
    .catchall {:try_start_13b .. :try_end_192} :catchall_19a

    .line 1719
    monitor-exit p0

    return-object v6

    :cond_194
    :try_start_194
    sput-object v6, Lcom/ak/grab/Engine;->ffProbeError:Ljava/lang/String;

    sput-object v7, Lcom/ak/grab/Engine;->ffCache:Lcom/ak/grab/Engine$Ffmpeg;
    :try_end_198
    .catchall {:try_start_194 .. :try_end_198} :catchall_19a

    .line 1723
    monitor-exit p0

    return-object v7

    :catchall_19a
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private final fixSymlinks(Ljava/io/File;)V
    .registers 12

    .line 1778
    invoke-static {p1}, Lkotlin/io/FilesKt;->walkTopDown(Ljava/io/File;)Lkotlin/io/FileTreeWalk;

    move-result-object p1

    check-cast p1, Lkotlin/sequences/Sequence;

    .line 1993
    invoke-interface {p1}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_a
    :goto_a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_106

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ljava/io/File;

    .line 1779
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v3, 0x100

    cmp-long v0, v0, v3

    if-lez v0, :cond_28

    goto :goto_a

    :cond_28
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 1780
    :try_start_2a
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v2, v1, v0, v1}, Lkotlin/io/FilesKt;->readText$default(Ljava/io/File;Ljava/nio/charset/Charset;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3
    :try_end_3e
    .catchall {:try_start_2a .. :try_end_3e} :catchall_3f

    goto :goto_4a

    :catchall_3f
    move-exception v3

    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v3}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    :goto_4a
    invoke-static {v3}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_51

    move-object v3, v1

    :cond_51
    check-cast v3, Ljava/lang/String;

    if-nez v3, :cond_56

    goto :goto_a

    .line 1781
    :cond_56
    move-object v4, v3

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-nez v5, :cond_60

    goto :goto_a

    :cond_60
    const/16 v5, 0xa

    const/4 v6, 0x0

    const/4 v7, 0x2

    invoke-static {v4, v5, v6, v7, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;CZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6b

    goto :goto_a

    .line 1782
    :cond_6b
    new-instance v1, Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    invoke-direct {v1, v4, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1783
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_89

    goto :goto_a

    .line 1784
    :cond_89
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    .line 1785
    :try_start_8d
    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 1786
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 1787
    new-instance v5, Ljava/lang/ProcessBuilder;

    const/4 v8, 0x4

    new-array v8, v8, [Ljava/lang/String;

    const-string v9, "ln"

    aput-object v9, v8, v6

    const-string v9, "-s"

    aput-object v9, v8, v0

    aput-object v3, v8, v7

    const/4 v3, 0x3

    aput-object v4, v8, v3

    invoke-direct {v5, v8}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/ProcessBuilder;->directory(Ljava/io/File;)Ljava/lang/ProcessBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v3

    .line 1788
    invoke-virtual {v3}, Ljava/lang/Process;->waitFor()I

    move-result v3

    if-nez v3, :cond_c0

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_c0

    goto :goto_c1

    :cond_c0
    move v0, v6

    :goto_c1
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 1785
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_c9
    .catchall {:try_start_8d .. :try_end_c9} :catchall_ca

    goto :goto_d5

    :catchall_ca
    move-exception v0

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1789
    :goto_d5
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e0

    move-object v0, v3

    :cond_e0
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_a

    .line 1790
    :try_start_e8
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x6

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlin/io/FilesKt;->copyTo$default(Ljava/io/File;Ljava/io/File;ZIILjava/lang/Object;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_f8
    .catchall {:try_start_e8 .. :try_end_f8} :catchall_fa

    goto/16 :goto_a

    :catchall_fa
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_a

    :cond_106
    return-void
.end method

.method private final folderFor(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 1312
    sget-object v0, Lcom/ak/grab/Folders;->INSTANCE:Lcom/ak/grab/Folders;

    invoke-virtual {v0, p1}, Lcom/ak/grab/Folders;->relativeFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private final friendly(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 1050
    sget-object v0, Lcom/ak/grab/ErrorText;->INSTANCE:Lcom/ak/grab/ErrorText;

    invoke-virtual {v0, p1}, Lcom/ak/grab/ErrorText;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private final fullUrl(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    const/4 v0, 0x2

    const/4 v1, 0x0

    const-string v2, "http"

    const/4 v3, 0x0

    .line 1600
    invoke-static {p1, v2, v3, v0, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    goto :goto_1b

    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://www.tikwm.com"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_1b
    return-object p1
.end method

.method private final hasAudio(Ljava/io/File;)Z
    .registers 15

    const/4 v0, 0x1

    .line 1233
    :try_start_1
    new-instance v1, Ljava/io/FileInputStream;

    .line 1234
    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    check-cast v1, Ljava/io/Closeable;
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_88

    :try_start_8
    move-object p1, v1

    check-cast p1, Ljava/io/FileInputStream;

    const/high16 v2, 0x10000

    new-array v2, v2, [B

    .line 1236
    invoke-virtual {p1, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    const/4 v4, 0x6

    new-array v4, v4, [Ljava/lang/String;

    const-string v5, "soun"

    const/4 v6, 0x0

    aput-object v5, v4, v6

    const-string v5, "mp4a"

    aput-object v5, v4, v0

    const-string v5, "A_OPUS"

    const/4 v7, 0x2

    aput-object v5, v4, v7

    const-string v5, "A_VORBIS"

    const/4 v8, 0x3

    aput-object v5, v4, v8

    const-string v5, "OpusHead"

    const/4 v8, 0x4

    aput-object v5, v4, v8

    const-string v5, "mp3"

    const/4 v8, 0x5

    aput-object v5, v4, v8

    .line 1238
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    move v5, v6

    :goto_38
    const/4 v8, 0x0

    if-lez v3, :cond_7c

    const/high16 v9, 0x400000

    if-ge v5, v9, :cond_7c

    .line 1239
    new-instance v9, Ljava/lang/String;

    .line 1240
    sget-object v10, Lkotlin/text/Charsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-direct {v9, v2, v6, v3, v10}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 1241
    move-object v10, v4

    check-cast v10, Ljava/lang/Iterable;

    .line 1951
    instance-of v11, v10, Ljava/util/Collection;

    if-eqz v11, :cond_57

    move-object v11, v10

    check-cast v11, Ljava/util/Collection;

    invoke-interface {v11}, Ljava/util/Collection;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_57

    goto :goto_76

    .line 1952
    :cond_57
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_5b
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_76

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 1241
    move-object v12, v9

    check-cast v12, Ljava/lang/CharSequence;

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v12, v11, v6, v7, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v11
    :try_end_70
    .catchall {:try_start_8 .. :try_end_70} :catchall_81

    if-eqz v11, :cond_5b

    :try_start_72
    invoke-static {v1, v8}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_75
    .catchall {:try_start_72 .. :try_end_75} :catchall_88

    return v0

    :cond_76
    :goto_76
    add-int/2addr v5, v3

    .line 1243
    :try_start_77
    invoke-virtual {p1, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v3
    :try_end_7b
    .catchall {:try_start_77 .. :try_end_7b} :catchall_81

    goto :goto_38

    .line 1234
    :cond_7c
    :try_start_7c
    invoke-static {v1, v8}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_7f
    .catchall {:try_start_7c .. :try_end_7f} :catchall_88

    move v0, v6

    goto :goto_88

    :catchall_81
    move-exception p1

    :try_start_82
    throw p1
    :try_end_83
    .catchall {:try_start_82 .. :try_end_83} :catchall_83

    :catchall_83
    move-exception v2

    :try_start_84
    invoke-static {v1, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
    :try_end_88
    .catchall {:try_start_84 .. :try_end_88} :catchall_88

    :catchall_88
    :goto_88
    return v0
.end method

.method private final hop(Ljava/lang/String;)Lkotlin/Pair;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 719
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/net/HttpURLConnection;

    const/4 v0, 0x0

    .line 720
    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const/16 v0, 0x1f40

    .line 721
    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 722
    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const-string v0, "GET"

    .line 723
    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const-string v0, "User-Agent"

    const-string v1, "Mozilla/5.0 (Linux; Android 13) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0 Mobile Safari/537.36"

    .line 724
    invoke-virtual {p1, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 728
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const-string v1, "Location"

    .line 729
    invoke-virtual {p1, v1}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 730
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 731
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    return-object p1
.end method

.method private final httpGet(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 1606
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/net/HttpURLConnection;

    const/16 v0, 0x3a98

    .line 1607
    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v0, 0x61a8

    .line 1608
    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const-string v0, "User-Agent"

    const-string v1, "Mozilla/5.0 (Linux; Android 13) AKGrab"

    .line 1609
    invoke-virtual {p1, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Accept"

    const-string v1, "application/json"

    .line 1610
    invoke-virtual {p1, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1612
    :try_start_28
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v1, 0xc8

    const/4 v2, 0x0

    if-gt v1, v0, :cond_6d

    const/16 v1, 0x12c

    if-ge v0, v1, :cond_6d

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    const-string v1, "getInputStream(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-direct {v3, v0, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v3, Ljava/io/Reader;

    instance-of v0, v3, Ljava/io/BufferedReader;

    if-eqz v0, :cond_4e

    check-cast v3, Ljava/io/BufferedReader;

    goto :goto_56

    :cond_4e
    new-instance v0, Ljava/io/BufferedReader;

    const/16 v1, 0x2000

    invoke-direct {v0, v3, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v3, v0

    :goto_56
    check-cast v3, Ljava/io/Closeable;
    :try_end_58
    .catchall {:try_start_28 .. :try_end_58} :catchall_71

    :try_start_58
    move-object v0, v3

    check-cast v0, Ljava/io/BufferedReader;

    check-cast v0, Ljava/io/Reader;

    invoke-static {v0}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v0
    :try_end_61
    .catchall {:try_start_58 .. :try_end_61} :catchall_66

    :try_start_61
    invoke-static {v3, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_64
    .catchall {:try_start_61 .. :try_end_64} :catchall_71

    move-object v2, v0

    goto :goto_6d

    :catchall_66
    move-exception v0

    :try_start_67
    throw v0
    :try_end_68
    .catchall {:try_start_67 .. :try_end_68} :catchall_68

    :catchall_68
    move-exception v1

    :try_start_69
    invoke-static {v3, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
    :try_end_6d
    .catchall {:try_start_69 .. :try_end_6d} :catchall_71

    .line 1614
    :cond_6d
    :goto_6d
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object v2

    :catchall_71
    move-exception v0

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    throw v0
.end method

.method private final httpGet(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    const/4 v0, 0x0

    .line 746
    :try_start_1
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    const-string v1, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/net/HttpURLConnection;

    const/4 v1, 0x1

    .line 747
    invoke-virtual {p1, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const/16 v1, 0x2710

    .line 748
    invoke-virtual {p1, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v1, 0x3a98

    .line 749
    invoke-virtual {p1, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const-string v1, "GET"

    .line 750
    invoke-virtual {p1, v1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const-string v1, "User-Agent"

    .line 751
    invoke-virtual {p1, v1, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "Accept"

    const-string v1, "text/html,application/xhtml+xml"

    .line 752
    invoke-virtual {p1, p2, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 753
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p2

    const-string v1, "getInputStream(...)"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-direct {v2, p2, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v2, Ljava/io/Reader;

    instance-of p2, v2, Ljava/io/BufferedReader;

    if-eqz p2, :cond_49

    check-cast v2, Ljava/io/BufferedReader;

    goto :goto_51

    :cond_49
    new-instance p2, Ljava/io/BufferedReader;

    const/16 v1, 0x2000

    invoke-direct {p2, v2, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v2, p2

    :goto_51
    check-cast v2, Ljava/io/Closeable;
    :try_end_53
    .catchall {:try_start_1 .. :try_end_53} :catchall_6b

    :try_start_53
    move-object p2, v2

    check-cast p2, Ljava/io/BufferedReader;

    check-cast p2, Ljava/io/Reader;

    invoke-static {p2}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object p2
    :try_end_5c
    .catchall {:try_start_53 .. :try_end_5c} :catchall_64

    :try_start_5c
    invoke-static {v2, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 754
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_62
    .catchall {:try_start_5c .. :try_end_62} :catchall_6b

    move-object v0, p2

    goto :goto_88

    :catchall_64
    move-exception p1

    .line 753
    :try_start_65
    throw p1
    :try_end_66
    .catchall {:try_start_65 .. :try_end_66} :catchall_66

    :catchall_66
    move-exception p2

    :try_start_67
    invoke-static {v2, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p2
    :try_end_6b
    .catchall {:try_start_67 .. :try_end_6b} :catchall_6b

    :catchall_6b
    move-exception p1

    .line 757
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_74

    const-string p2, ""

    :cond_74
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "page read failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v1, "AKEngine"

    invoke-static {v1, p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_88
    return-object v0
.end method

.method private final isStopped(Ljava/lang/String;)Z
    .registers 3

    sget-boolean v0, Lcom/ak/grab/Engine;->canceled:Z

    if-nez v0, :cond_f

    sget-object v0, Lcom/ak/grab/Engine;->stopped:Ljava/util/Set;

    .line 218
    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d

    goto :goto_f

    :cond_d
    const/4 p1, 0x0

    goto :goto_10

    :cond_f
    :goto_f
    const/4 p1, 0x1

    :goto_10
    return p1
.end method

.method private final isTikTok(Ljava/lang/String;)Z
    .registers 4

    .line 1558
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "(?i)(tiktok\\.com|douyin\\.com)"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Lkotlin/text/Regex;->containsMatchIn(Ljava/lang/CharSequence;)Z

    move-result p1

    return p1
.end method

.method private static final listSites$lambda$38(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V
    .registers 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "ak-sites-"

    const-string v3, "$ctx"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "$emit"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_10
    sget-object v4, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    .line 672
    invoke-virtual {v4, v0}, Lcom/ak/grab/Engine;->init(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_2c

    const-string v5, "sites_error"

    const-string v6, "Engine failed to start"

    const-wide/16 v7, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/16 v12, 0x1c

    const/4 v13, 0x0

    .line 673
    invoke-static/range {v4 .. v13}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {v1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 676
    :cond_2c
    new-instance v3, Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    const-string v4, "https://example.com"

    invoke-direct {v3, v4}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;-><init>(Ljava/lang/String;)V

    const-string v4, "--list-extractors"

    .line 677
    invoke-virtual {v3, v4}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    const-string v4, "--no-warnings"

    .line 678
    invoke-virtual {v3, v4}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    .line 679
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 680
    invoke-static {}, Lcom/yausername/youtubedl_android/YoutubeDL;->getInstance()Lcom/yausername/youtubedl_android/YoutubeDL;

    move-result-object v4

    sget-object v5, Lcom/ak/grab/Engine$listSites$1$res$1;->INSTANCE:Lcom/ak/grab/Engine$listSites$1$res$1;

    check-cast v5, Lkotlin/jvm/functions/Function3;

    invoke-virtual {v4, v3, v2, v5}, Lcom/yausername/youtubedl_android/YoutubeDL;->execute(Lcom/yausername/youtubedl_android/YoutubeDLRequest;Ljava/lang/String;Lkotlin/jvm/functions/Function3;)Lcom/yausername/youtubedl_android/YoutubeDLResponse;

    move-result-object v2

    .line 681
    invoke-virtual {v2}, Lcom/yausername/youtubedl_android/YoutubeDLResponse;->getOut()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->lines(Ljava/lang/CharSequence;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .line 1998
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v2, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 1999
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_77
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_91

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 2000
    check-cast v4, Ljava/lang/String;

    .line 682
    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2000
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_77

    .line 2001
    :cond_91
    check-cast v3, Ljava/util/List;

    .line 1998
    check-cast v3, Ljava/lang/Iterable;

    .line 2002
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .line 2003
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_a0
    :goto_a0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_cf

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Ljava/lang/String;

    .line 683
    move-object v6, v5

    check-cast v6, Ljava/lang/CharSequence;

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-lez v6, :cond_a0

    const-string v6, "["

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static {v5, v6, v9, v7, v8}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_a0

    sget-object v6, Lcom/ak/grab/Engine;->SITE_NAME:Lkotlin/text/Regex;

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v6, v5}, Lkotlin/text/Regex;->matches(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_a0

    .line 2003
    invoke-interface {v2, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_a0

    .line 2004
    :cond_cf
    check-cast v2, Ljava/util/List;

    .line 2002
    check-cast v2, Ljava/lang/Iterable;

    .line 684
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    .line 685
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_f3

    sget-object v4, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    const-string v5, "sites_error"

    const-string v6, "The engine returned an empty list"

    const-wide/16 v7, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/16 v12, 0x1c

    const/4 v13, 0x0

    .line 686
    invoke-static/range {v4 .. v13}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {v1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 689
    :cond_f3
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    .line 690
    move-object v4, v2

    check-cast v4, Ljava/lang/Iterable;

    .line 2005
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_ff
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_10f

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 690
    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_ff

    .line 691
    :cond_10f
    sget-object v4, Lcom/ak/grab/Settings;->INSTANCE:Lcom/ak/grab/Settings;

    invoke-virtual {v3}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "toString(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4, v0, v5}, Lcom/ak/grab/Settings;->setSites(Landroid/content/Context;Ljava/lang/String;)V

    sget-object v7, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    const-string v8, "sites"

    .line 692
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    const-wide/16 v10, 0x0

    const-wide/16 v12, 0x0

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "sites"

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v14

    const/16 v15, 0xc

    const/16 v16, 0x0

    invoke-static/range {v7 .. v16}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {v1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_143
    .catchall {:try_start_10 .. :try_end_143} :catchall_144

    goto :goto_166

    :catchall_144
    move-exception v0

    sget-object v2, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    const-string v3, "sites_error"

    .line 694
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_153

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v4

    :cond_153
    invoke-direct {v2, v4}, Lcom/ak/grab/Engine;->friendly(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x1c

    const/4 v11, 0x0

    invoke-static/range {v2 .. v11}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {v1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_166
    return-void
.end method

.method private final localFileOf(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .registers 12

    const-string v0, "mp3src-"

    const/4 v1, 0x0

    .line 1661
    :try_start_3
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, p0

    check-cast v2, Lcom/ak/grab/Engine;

    const-string v2, "content://"

    const/4 v3, 0x2

    const/4 v4, 0x0

    .line 1662
    invoke-static {p2, v2, v4, v3, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_83

    .line 1663
    new-instance v2, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ".bin"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v5, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1664
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    if-eqz p1, :cond_70

    check-cast p1, Ljava/io/Closeable;
    :try_end_42
    .catchall {:try_start_3 .. :try_end_42} :catchall_9b

    :try_start_42
    move-object p2, p1

    check-cast p2, Ljava/io/InputStream;

    new-instance v0, Ljava/io/FileOutputStream;

    .line 1665
    invoke-direct {v0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    check-cast v0, Ljava/io/Closeable;
    :try_end_4c
    .catchall {:try_start_42 .. :try_end_4c} :catchall_69

    :try_start_4c
    move-object v5, v0

    check-cast v5, Ljava/io/FileOutputStream;

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v5, Ljava/io/OutputStream;

    invoke-static {p2, v5, v4, v3, v1}, Lkotlin/io/ByteStreamsKt;->copyTo$default(Ljava/io/InputStream;Ljava/io/OutputStream;IILjava/lang/Object;)J

    move-result-wide v3
    :try_end_58
    .catchall {:try_start_4c .. :try_end_58} :catchall_62

    :try_start_58
    invoke-static {v0, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    :try_end_5e
    .catchall {:try_start_58 .. :try_end_5e} :catchall_69

    .line 1664
    :try_start_5e
    invoke-static {p1, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_61
    .catchall {:try_start_5e .. :try_end_61} :catchall_9b

    goto :goto_70

    :catchall_62
    move-exception p2

    .line 1665
    :try_start_63
    throw p2
    :try_end_64
    .catchall {:try_start_63 .. :try_end_64} :catchall_64

    :catchall_64
    move-exception v2

    :try_start_65
    invoke-static {v0, p2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
    :try_end_69
    .catchall {:try_start_65 .. :try_end_69} :catchall_69

    :catchall_69
    move-exception p2

    .line 1664
    :try_start_6a
    throw p2
    :try_end_6b
    .catchall {:try_start_6a .. :try_end_6b} :catchall_6b

    :catchall_6b
    move-exception v0

    :try_start_6c
    invoke-static {p1, p2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    .line 1667
    :cond_70
    :goto_70
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_81

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide p1

    const-wide/16 v3, 0x0

    cmp-long p1, p1, v3

    if-lez p1, :cond_81

    goto :goto_96

    :cond_81
    move-object v2, v1

    goto :goto_96

    .line 1669
    :cond_83
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_8e

    return-object v1

    :cond_8e
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 1670
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1661
    :goto_96
    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_9a
    .catchall {:try_start_6c .. :try_end_9a} :catchall_9b

    goto :goto_a6

    :catchall_9b
    move-exception p1

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 1672
    :goto_a6
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_ad

    goto :goto_ae

    :cond_ad
    move-object v1, p1

    :goto_ae
    check-cast v1, Ljava/io/File;

    return-object v1
.end method

.method private final mediaSeconds(Lcom/ak/grab/Engine$Ffmpeg;Ljava/io/File;)D
    .registers 10

    const-wide/16 v0, 0x0

    .line 1804
    :try_start_2
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, p0

    check-cast v2, Lcom/ak/grab/Engine;

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "-i"

    const/4 v5, 0x0

    aput-object v4, v3, v5

    .line 1805
    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x1

    aput-object v4, v3, v6

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-virtual {p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p2

    if-nez p2, :cond_28

    new-instance p2, Ljava/io/File;

    const-string v4, "/tmp"

    invoke-direct {p2, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_2b

    :cond_28
    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    :goto_2b
    invoke-direct {p0, p1, v3, p2}, Lcom/ak/grab/Engine;->ffRun(Lcom/ak/grab/Engine$Ffmpeg;Ljava/util/List;Ljava/io/File;)Ljava/lang/ProcessBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p1

    .line 1806
    invoke-virtual {p1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object p2

    const-string v3, "getInputStream(...)"

    invoke-static {p2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v3, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v4, Ljava/io/InputStreamReader;

    invoke-direct {v4, p2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v4, Ljava/io/Reader;

    instance-of p2, v4, Ljava/io/BufferedReader;

    if-eqz p2, :cond_4c

    check-cast v4, Ljava/io/BufferedReader;

    goto :goto_54

    :cond_4c
    new-instance p2, Ljava/io/BufferedReader;

    const/16 v3, 0x2000

    invoke-direct {p2, v4, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v4, p2

    :goto_54
    check-cast v4, Ljava/io/Closeable;
    :try_end_56
    .catchall {:try_start_2 .. :try_end_56} :catchall_b9

    :try_start_56
    move-object p2, v4

    check-cast p2, Ljava/io/BufferedReader;

    check-cast p2, Ljava/io/Reader;

    invoke-static {p2}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object p2
    :try_end_5f
    .catchall {:try_start_56 .. :try_end_5f} :catchall_b2

    const/4 v3, 0x0

    :try_start_60
    invoke-static {v4, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 1807
    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I

    .line 1808
    new-instance p1, Lkotlin/text/Regex;

    const-string v4, "Duration: (\\d+):(\\d+):(\\d+)\\.(\\d+)"

    invoke-direct {p1, v4}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p1, p2, v5, v2, v3}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object p1

    if-eqz p1, :cond_a8

    .line 1809
    invoke-interface {p1}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    mul-int/lit16 p2, p2, 0xe10

    invoke-interface {p1}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    mul-int/lit8 v2, v2, 0x3c

    add-int/2addr p2, v2

    invoke-interface {p1}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object p1

    const/4 v2, 0x3

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    add-int/2addr p2, p1

    int-to-double p1, p2

    goto :goto_a9

    :cond_a8
    move-wide p1, v0

    .line 1808
    :goto_a9
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    .line 1804
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_b1
    .catchall {:try_start_60 .. :try_end_b1} :catchall_b9

    goto :goto_c4

    :catchall_b2
    move-exception p1

    .line 1806
    :try_start_b3
    throw p1
    :try_end_b4
    .catchall {:try_start_b3 .. :try_end_b4} :catchall_b4

    :catchall_b4
    move-exception p2

    :try_start_b5
    invoke-static {v4, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p2
    :try_end_b9
    .catchall {:try_start_b5 .. :try_end_b9} :catchall_b9

    :catchall_b9
    move-exception p1

    .line 1804
    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 1811
    :goto_c4
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_cf

    move-object p1, p2

    :cond_cf
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p1

    return-wide p1
.end method

.method private final mimeOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const/16 v0, 0x2e

    const-string v1, ""

    .line 1904
    invoke-static {p1, v0, v1}, Lkotlin/text/StringsKt;->substringAfterLast(Ljava/lang/String;CLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "toLowerCase(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_ac

    goto/16 :goto_a9

    :sswitch_1c
    const-string v0, "webm"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_26

    goto/16 :goto_a9

    :cond_26
    const-string p1, "video/webm"

    goto/16 :goto_ab

    :sswitch_2a
    const-string v0, "opus"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_61

    goto/16 :goto_a9

    :sswitch_34
    const-string v0, "jpeg"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a6

    goto/16 :goto_a9

    :sswitch_3e
    const-string v0, "wav"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_48

    goto/16 :goto_a9

    :cond_48
    const-string p1, "audio/wav"

    goto/16 :goto_ab

    :sswitch_4c
    const-string v0, "png"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_55

    goto :goto_a9

    :cond_55
    const-string p1, "image/png"

    goto :goto_ab

    :sswitch_58
    const-string v0, "ogg"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_61

    goto :goto_a9

    :cond_61
    const-string p1, "audio/ogg"

    goto :goto_ab

    :sswitch_64
    const-string v0, "mp4"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8e

    goto :goto_a9

    :sswitch_6d
    const-string v0, "mp3"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_76

    goto :goto_a9

    :cond_76
    const-string p1, "audio/mpeg"

    goto :goto_ab

    :sswitch_79
    const-string v0, "mkv"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_82

    goto :goto_a9

    :cond_82
    const-string p1, "video/x-matroska"

    goto :goto_ab

    :sswitch_85
    const-string v0, "m4v"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8e

    goto :goto_a9

    :cond_8e
    const-string p1, "video/mp4"

    goto :goto_ab

    :sswitch_91
    const-string v0, "m4a"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9a

    goto :goto_a9

    :cond_9a
    const-string p1, "audio/mp4"

    goto :goto_ab

    :sswitch_9d
    const-string v0, "jpg"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a6

    goto :goto_a9

    :cond_a6
    const-string p1, "image/jpeg"

    goto :goto_ab

    :goto_a9
    const-string p1, "application/octet-stream"

    :goto_ab
    return-object p1

    :sswitch_data_ac
    .sparse-switch
        0x19be1 -> :sswitch_9d
        0x19fda -> :sswitch_91
        0x19fef -> :sswitch_85
        0x1a698 -> :sswitch_79
        0x1a6f0 -> :sswitch_6d
        0x1a6f1 -> :sswitch_64
        0x1ad8f -> :sswitch_58
        0x1b229 -> :sswitch_4c
        0x1caec -> :sswitch_3e
        0x31e068 -> :sswitch_34
        0x34283f -> :sswitch_2a
        0x379f99 -> :sswitch_1c
    .end sparse-switch
.end method

.method private final parseDest(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    const-string v0, "[download] Destination: "

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    .line 1215
    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1c

    .line 1216
    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1c
    const-string v0, "[ExtractAudio] Destination: "

    .line 1217
    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_35

    .line 1218
    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_35
    const-string v0, "[Merger] Merging formats into \""

    .line 1219
    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_56

    .line 1220
    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "\""

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0}, Lkotlin/text/StringsKt;->removeSuffix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1221
    :cond_56
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    const-string v4, "has already been downloaded"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v0, v4, v1, v2, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_87

    const-string v0, "[download] "

    .line 1222
    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v0, " has already been downloaded"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0}, Lkotlin/text/StringsKt;->removeSuffix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1223
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_87

    return-object p1

    :cond_87
    return-object v3
.end method

.method private static final pool$lambda$3(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3

    .line 75
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "ak-dl"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    return-object v0
.end method

.method public static synthetic probe$default(Lcom/ak/grab/Engine;Landroid/content/Context;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)V
    .registers 7

    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_5

    const/4 p3, 0x0

    .line 850
    :cond_5
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/ak/grab/Engine;->probe(Landroid/content/Context;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method private static final probe$lambda$55(Landroid/content/Context;Lkotlin/jvm/functions/Function1;Ljava/lang/String;Z)V
    .registers 42

    move-object/from16 v1, p0

    move-object/from16 v9, p1

    move-object/from16 v0, p2

    const-string v10, "|"

    const-string v11, ""

    const-string v12, "direct"

    const-string v13, "raw"

    const-string v2, "resolved to "

    const-string v3, "stage: resolved to "

    const-string v4, "stage: resolve link "

    const-string v5, "$ctx"

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "$emit"

    invoke-static {v9, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "$rawUrl"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_23
    sget-object v5, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    .line 853
    invoke-virtual {v5, v1}, Lcom/ak/grab/Engine;->init(Landroid/content/Context;)Z

    move-result v6

    if-nez v6, :cond_42

    const-string v16, "formats_error"

    const-string v17, "The engine did not start. Try again."

    const-wide/16 v18, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x1c

    const/16 v24, 0x0

    move-object v15, v5

    .line 854
    invoke-static/range {v15 .. v24}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {v9, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_42
    const-string v16, "log"

    const/16 v6, 0x78

    .line 857
    invoke-static {v0, v6}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v17

    const-wide/16 v18, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x1c

    const/16 v24, 0x0

    move-object v15, v5

    invoke-static/range {v15 .. v24}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-interface {v9, v4}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 858
    invoke-direct {v5, v0}, Lcom/ak/grab/Engine;->resolveLink(Ljava/lang/String;)Lkotlin/Pair;

    move-result-object v0

    invoke-virtual {v0}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v4

    move-object v8, v4

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v0}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v16, "log"

    const/16 v4, 0xa0

    .line 859
    invoke-static {v8, v4}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v17

    const-wide/16 v18, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x1c

    const/16 v24, 0x0

    move-object v15, v5

    invoke-static/range {v15 .. v24}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-interface {v9, v3}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v0, :cond_ce

    const-string v16, "formats_error"

    const-wide/16 v18, 0x0

    const-wide/16 v20, 0x0

    .line 861
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v13, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v22

    const/16 v23, 0xc

    const/16 v24, 0x0

    move-object v15, v5

    move-object/from16 v17, v0

    invoke-static/range {v15 .. v24}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {v9, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_ce
    sget-object v0, Lcom/ak/grab/Engine;->probeCache:Ljava/util/concurrent/ConcurrentHashMap;

    sget-object v2, Lcom/ak/grab/Engine;->version:Ljava/lang/String;

    .line 865
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    if-eqz v0, :cond_109

    const-string v16, "log"

    const-string v17, "probe: this link is already read"

    const-wide/16 v18, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x1c

    const/16 v24, 0x0

    move-object v15, v5

    .line 866
    invoke-static/range {v15 .. v24}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-interface {v9, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 867
    invoke-interface {v9, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 870
    :cond_109
    new-instance v0, Lkotlin/text/Regex;

    const-string v2, "(?i)(youtube\\.com|youtu\\.be)"

    invoke-direct {v0, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    move-object v2, v8

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Lkotlin/text/Regex;->containsMatchIn(Ljava/lang/CharSequence;)Z

    move-result v15

    const/4 v0, 0x2

    const/4 v7, 0x3

    const/4 v2, 0x0

    const/4 v6, 0x1

    const/4 v5, 0x0

    if-eqz v15, :cond_146

    const/4 v3, 0x4

    new-array v3, v3, [Lcom/ak/grab/Engine$probe$1$Try;

    .line 875
    new-instance v4, Lcom/ak/grab/Engine$probe$1$Try;

    const-string v14, "android_vr"

    invoke-direct {v4, v14, v5, v5}, Lcom/ak/grab/Engine$probe$1$Try;-><init>(Ljava/lang/String;ZZ)V

    aput-object v4, v3, v5

    .line 876
    new-instance v4, Lcom/ak/grab/Engine$probe$1$Try;

    const-string v14, "web"

    invoke-direct {v4, v14, v5, v5}, Lcom/ak/grab/Engine$probe$1$Try;-><init>(Ljava/lang/String;ZZ)V

    aput-object v4, v3, v6

    .line 877
    new-instance v4, Lcom/ak/grab/Engine$probe$1$Try;

    invoke-direct {v4, v2, v6, v5}, Lcom/ak/grab/Engine$probe$1$Try;-><init>(Ljava/lang/String;ZZ)V

    aput-object v4, v3, v0

    .line 878
    new-instance v0, Lcom/ak/grab/Engine$probe$1$Try;

    invoke-direct {v0, v2, v6, v6}, Lcom/ak/grab/Engine$probe$1$Try;-><init>(Ljava/lang/String;ZZ)V

    aput-object v0, v3, v7

    .line 874
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    goto :goto_161

    :cond_146
    new-array v3, v7, [Lcom/ak/grab/Engine$probe$1$Try;

    .line 880
    new-instance v4, Lcom/ak/grab/Engine$probe$1$Try;

    invoke-direct {v4, v2, v5, v5}, Lcom/ak/grab/Engine$probe$1$Try;-><init>(Ljava/lang/String;ZZ)V

    aput-object v4, v3, v5

    .line 881
    new-instance v4, Lcom/ak/grab/Engine$probe$1$Try;

    invoke-direct {v4, v2, v6, v5}, Lcom/ak/grab/Engine$probe$1$Try;-><init>(Ljava/lang/String;ZZ)V

    aput-object v4, v3, v6

    .line 882
    new-instance v4, Lcom/ak/grab/Engine$probe$1$Try;

    invoke-direct {v4, v2, v6, v6}, Lcom/ak/grab/Engine$probe$1$Try;-><init>(Ljava/lang/String;ZZ)V

    aput-object v4, v3, v0

    .line 879
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 908
    :goto_161
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    const/4 v0, -0x1

    move v4, v0

    move-object/from16 v17, v2

    move-object v0, v11

    :goto_16a
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v2
    :try_end_16e
    .catchall {:try_start_23 .. :try_end_16e} :catchall_4f2

    const-string v3, "height"

    if-eqz v2, :cond_433

    :try_start_172
    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v19, v2

    check-cast v19, Lcom/ak/grab/Engine$probe$1$Try;
    :try_end_17a
    .catchall {:try_start_172 .. :try_end_17a} :catchall_4f2

    .line 910
    :try_start_17a
    new-instance v2, Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    invoke-direct {v2, v8}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;-><init>(Ljava/lang/String;)V

    const-string v5, "-J"

    .line 911
    invoke-virtual {v2, v5}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    const-string v5, "--no-playlist"

    .line 912
    invoke-virtual {v2, v5}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    const-string v5, "--no-warnings"

    .line 913
    invoke-virtual {v2, v5}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    const-string v5, "--socket-timeout"

    const-string v6, "20"

    .line 914
    invoke-virtual {v2, v5, v6}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    .line 915
    invoke-virtual/range {v19 .. v19}, Lcom/ak/grab/Engine$probe$1$Try;->getLenient()Z

    move-result v5
    :try_end_199
    .catchall {:try_start_17a .. :try_end_199} :catchall_3c9

    if-eqz v5, :cond_1b0

    :try_start_19b
    const-string v5, "--no-check-certificates"

    .line 916
    invoke-virtual {v2, v5}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    const-string v5, "--geo-bypass"

    .line 917
    invoke-virtual {v2, v5}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    const-string v5, "--extractor-retries"

    const-string v6, "2"

    .line 918
    invoke-virtual {v2, v5, v6}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;
    :try_end_1ac
    .catchall {:try_start_19b .. :try_end_1ac} :catchall_1ad

    goto :goto_1b0

    :catchall_1ad
    move-exception v0

    goto/16 :goto_3cc

    .line 920
    :cond_1b0
    :goto_1b0
    :try_start_1b0
    invoke-virtual/range {v19 .. v19}, Lcom/ak/grab/Engine$probe$1$Try;->getFlat()Z

    move-result v5
    :try_end_1b4
    .catchall {:try_start_1b0 .. :try_end_1b4} :catchall_3c9

    if-eqz v5, :cond_1bb

    :try_start_1b6
    const-string v5, "--flat-playlist"

    invoke-virtual {v2, v5}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;
    :try_end_1bb
    .catchall {:try_start_1b6 .. :try_end_1bb} :catchall_1ad

    .line 921
    :cond_1bb
    :try_start_1bb
    invoke-virtual/range {v19 .. v19}, Lcom/ak/grab/Engine$probe$1$Try;->getClient()Ljava/lang/String;

    move-result-object v5
    :try_end_1bf
    .catchall {:try_start_1bb .. :try_end_1bf} :catchall_3c9

    if-eqz v5, :cond_1e9

    :try_start_1c1
    const-string v5, "--extractor-args"

    invoke-virtual/range {v19 .. v19}, Lcom/ak/grab/Engine$probe$1$Try;->getClient()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_1cc
    .catchall {:try_start_1c1 .. :try_end_1cc} :catchall_1e0

    move-object/from16 v23, v8

    :try_start_1ce
    const-string v8, "youtube:player_client="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v5, v6}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;
    :try_end_1df
    .catchall {:try_start_1ce .. :try_end_1df} :catchall_212

    goto :goto_1eb

    :catchall_1e0
    move-exception v0

    move-object/from16 v23, v8

    :goto_1e3
    move-object/from16 v20, v11

    move-object/from16 v1, v23

    goto/16 :goto_3cf

    :cond_1e9
    move-object/from16 v23, v8

    .line 922
    :goto_1eb
    :try_start_1eb
    sget-object v5, Lcom/ak/grab/CookieStore;->INSTANCE:Lcom/ak/grab/CookieStore;

    invoke-virtual {v5, v1}, Lcom/ak/grab/CookieStore;->dumpIfAny(Landroid/content/Context;)Ljava/io/File;

    move-result-object v5
    :try_end_1f1
    .catchall {:try_start_1eb .. :try_end_1f1} :catchall_3bf

    if-eqz v5, :cond_214

    .line 923
    :try_start_1f3
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_214

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v6

    const-wide/16 v21, 0x0

    cmp-long v6, v6, v21

    if-lez v6, :cond_214

    const-string v6, "--cookies"

    .line 924
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    const-string v7, "getAbsolutePath(...)"

    invoke-static {v5, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v6, v5}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;
    :try_end_211
    .catchall {:try_start_1f3 .. :try_end_211} :catchall_212

    goto :goto_214

    :catchall_212
    move-exception v0

    goto :goto_1e3

    .line 926
    :cond_214
    :goto_214
    :try_start_214
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "ak-probe-"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 927
    invoke-static {}, Lcom/yausername/youtubedl_android/YoutubeDL;->getInstance()Lcom/yausername/youtubedl_android/YoutubeDL;

    move-result-object v6

    sget-object v7, Lcom/ak/grab/Engine$probe$1$res$1;->INSTANCE:Lcom/ak/grab/Engine$probe$1$res$1;

    check-cast v7, Lkotlin/jvm/functions/Function3;

    invoke-virtual {v6, v2, v5, v7}, Lcom/yausername/youtubedl_android/YoutubeDL;->execute(Lcom/yausername/youtubedl_android/YoutubeDLRequest;Ljava/lang/String;Lkotlin/jvm/functions/Function3;)Lcom/yausername/youtubedl_android/YoutubeDLResponse;

    move-result-object v2

    .line 928
    new-instance v5, Lorg/json/JSONObject;

    invoke-virtual {v2}, Lcom/yausername/youtubedl_android/YoutubeDLResponse;->getOut()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v5, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    .line 929
    invoke-direct {v2, v5}, Lcom/ak/grab/Engine;->buildFormats(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v6

    .line 930
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/4 v7, 0x0

    invoke-static {v7, v2}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .line 2013
    new-instance v8, Ljava/util/ArrayList;

    const/16 v7, 0xa

    invoke-static {v2, v7}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v8, v7}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v8, Ljava/util/Collection;

    .line 2014
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_262
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7
    :try_end_266
    .catchall {:try_start_214 .. :try_end_266} :catchall_3bf

    if-eqz v7, :cond_283

    :try_start_268
    move-object v7, v2

    check-cast v7, Lkotlin/collections/IntIterator;

    invoke-virtual {v7}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v7

    .line 930
    invoke-virtual {v6, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-eqz v7, :cond_27a

    invoke-virtual {v7, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    goto :goto_27b

    :cond_27a
    const/4 v7, 0x0

    :goto_27b
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 2015
    invoke-interface {v8, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
    :try_end_282
    .catchall {:try_start_268 .. :try_end_282} :catchall_212

    goto :goto_262

    .line 2016
    :cond_283
    :try_start_283
    check-cast v8, Ljava/util/List;

    .line 2013
    check-cast v8, Ljava/lang/Iterable;

    .line 2017
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .line 2018
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_292
    :goto_292
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7
    :try_end_296
    .catchall {:try_start_283 .. :try_end_296} :catchall_3bf

    if-eqz v7, :cond_2a9

    :try_start_298
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v8

    if-lez v8, :cond_292

    invoke-interface {v2, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
    :try_end_2a8
    .catchall {:try_start_298 .. :try_end_2a8} :catchall_212

    goto :goto_292

    .line 2019
    :cond_2a9
    :try_start_2a9
    check-cast v2, Ljava/util/List;

    .line 2017
    check-cast v2, Ljava/lang/Iterable;

    .line 931
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v21
    :try_end_2b1
    .catchall {:try_start_2a9 .. :try_end_2b1} :catchall_3bf

    if-eqz v15, :cond_36c

    .line 932
    :try_start_2b3
    invoke-interface/range {v21 .. v21}, Ljava/util/List;->size()I

    move-result v2
    :try_end_2b7
    .catchall {:try_start_2b3 .. :try_end_2b7} :catchall_364

    const/4 v7, 0x3

    if-ge v2, v7, :cond_35c

    if-nez v17, :cond_2cc

    .line 933
    :try_start_2bc
    invoke-static {v5, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2
    :try_end_2c0
    .catchall {:try_start_2bc .. :try_end_2c0} :catchall_2c3

    move-object/from16 v17, v2

    goto :goto_2cc

    :catchall_2c3
    move-exception v0

    move/from16 v18, v7

    move-object/from16 v20, v11

    move-object/from16 v1, v23

    goto/16 :goto_3d1

    :cond_2cc
    :goto_2cc
    if-eqz p3, :cond_308

    .line 934
    :try_start_2ce
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-le v2, v4, :cond_308

    .line 935
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v22
    :try_end_2d8
    .catchall {:try_start_2ce .. :try_end_2d8} :catchall_2fe

    const/4 v8, 0x1

    const/16 v24, 0x0

    const/16 v25, 0x10

    const/16 v26, 0x0

    move-object/from16 v2, p1

    move-object v3, v5

    move-object v4, v6

    const/4 v6, 0x0

    move v5, v8

    const/4 v8, 0x1

    move/from16 v6, v24

    move/from16 v18, v7

    move/from16 v7, v25

    move-object/from16 v20, v11

    move-object/from16 v1, v23

    move v11, v8

    move-object/from16 v8, v26

    .line 936
    :try_start_2f3
    invoke-static/range {v2 .. v8}, Lcom/ak/grab/Engine;->probe$lambda$55$emitFormats$default(Lkotlin/jvm/functions/Function1;Lorg/json/JSONObject;Lorg/json/JSONArray;ZZILjava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2f6
    .catchall {:try_start_2f3 .. :try_end_2f6} :catchall_2f9

    move/from16 v4, v22

    goto :goto_30f

    :catchall_2f9
    move-exception v0

    move/from16 v4, v22

    goto/16 :goto_3d1

    :catchall_2fe
    move-exception v0

    move/from16 v18, v7

    move-object/from16 v20, v11

    move-object/from16 v1, v23

    const/4 v11, 0x1

    goto/16 :goto_3d1

    :cond_308
    move/from16 v18, v7

    move-object/from16 v20, v11

    move-object/from16 v1, v23

    const/4 v11, 0x1

    :goto_30f
    :try_start_30f
    sget-object v28, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    const-string v29, "log"

    .line 938
    invoke-interface/range {v21 .. v21}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual/range {v19 .. v19}, Lcom/ak/grab/Engine$probe$1$Try;->getClient()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_31f

    const-string v3, "default"

    :cond_31f
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "probe: only "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " height(s) from "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", asking the next client"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v30

    const-wide/16 v31, 0x0

    const-wide/16 v33, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x1c

    const/16 v37, 0x0

    invoke-static/range {v28 .. v37}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-interface {v9, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_353
    .catchall {:try_start_30f .. :try_end_353} :catchall_381

    move-object v8, v1

    move v6, v11

    move/from16 v7, v18

    move-object/from16 v11, v20

    const/4 v5, 0x0

    goto/16 :goto_42f

    :cond_35c
    move/from16 v18, v7

    move-object/from16 v20, v11

    move-object/from16 v1, v23

    const/4 v11, 0x1

    goto :goto_373

    :catchall_364
    move-exception v0

    move-object/from16 v20, v11

    move-object/from16 v1, v23

    const/4 v11, 0x1

    goto/16 :goto_3cf

    :cond_36c
    move-object/from16 v20, v11

    move-object/from16 v1, v23

    const/4 v11, 0x1

    const/16 v18, 0x3

    :goto_373
    :try_start_373
    sget-object v0, Lcom/ak/grab/Engine;->probeCache:Ljava/util/concurrent/ConcurrentHashMap;

    .line 941
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v2
    :try_end_379
    .catchall {:try_start_373 .. :try_end_379} :catchall_3bd

    const/16 v3, 0x18

    if-le v2, v3, :cond_383

    :try_start_37d
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V
    :try_end_380
    .catchall {:try_start_37d .. :try_end_380} :catchall_381

    goto :goto_383

    :catchall_381
    move-exception v0

    goto :goto_3d1

    .line 942
    :cond_383
    :goto_383
    :try_start_383
    check-cast v0, Ljava/util/Map;

    sget-object v2, Lcom/ak/grab/Engine;->version:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8
    :try_end_39c
    .catchall {:try_start_383 .. :try_end_39c} :catchall_3bd

    const/4 v7, 0x0

    const/16 v19, 0x0

    const/16 v21, 0x10

    const/16 v22, 0x0

    move-object/from16 v2, p1

    move-object v3, v5

    move/from16 v23, v4

    move-object v4, v6

    move v5, v7

    move/from16 v6, v19

    move/from16 v7, v21

    move-object v11, v8

    move-object/from16 v8, v22

    :try_start_3b1
    invoke-static/range {v2 .. v8}, Lcom/ak/grab/Engine;->probe$lambda$55$emitFormats$default(Lkotlin/jvm/functions/Function1;Lorg/json/JSONObject;Lorg/json/JSONArray;ZZILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-interface {v0, v11, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3b8
    .catchall {:try_start_3b1 .. :try_end_3b8} :catchall_3b9

    return-void

    :catchall_3b9
    move-exception v0

    move/from16 v4, v23

    goto :goto_3d1

    :catchall_3bd
    move-exception v0

    goto :goto_3c6

    :catchall_3bf
    move-exception v0

    move-object/from16 v20, v11

    move-object/from16 v1, v23

    const/16 v18, 0x3

    :goto_3c6
    move/from16 v23, v4

    goto :goto_3d1

    :catchall_3c9
    move-exception v0

    move/from16 v23, v4

    :goto_3cc
    move-object v1, v8

    move-object/from16 v20, v11

    :goto_3cf
    const/16 v18, 0x3

    .line 945
    :goto_3d1
    :try_start_3d1
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_3db

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_3db
    sget-object v3, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    const-string v29, "log"

    .line 946
    invoke-direct {v3, v0}, Lcom/ak/grab/Engine;->trace(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "stage: engine call failed: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v30

    const-wide/16 v31, 0x0

    const-wide/16 v33, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x1c

    const/16 v37, 0x0

    move-object/from16 v28, v3

    invoke-static/range {v28 .. v37}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {v9, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "AKEngine"

    const/16 v3, 0xc8

    .line 947
    invoke-static {v2, v3}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "probe attempt failed: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-object v8, v1

    move-object v0, v2

    move/from16 v7, v18

    move-object/from16 v11, v20

    const/4 v5, 0x0

    const/4 v6, 0x1

    :goto_42f
    move-object/from16 v1, p0

    goto/16 :goto_16a

    :cond_433
    move-object v1, v8

    move-object/from16 v20, v11

    if-eqz v17, :cond_44a

    .line 950
    invoke-virtual/range {v17 .. v17}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    invoke-virtual/range {v17 .. v17}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/json/JSONArray;

    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 953
    invoke-static {v9, v0, v1, v3, v2}, Lcom/ak/grab/Engine;->probe$lambda$55$emitFormats(Lkotlin/jvm/functions/Function1;Lorg/json/JSONObject;Lorg/json/JSONArray;ZZ)Lorg/json/JSONObject;

    return-void

    :cond_44a
    sget-object v2, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    .line 957
    invoke-direct {v2, v1}, Lcom/ak/grab/Engine;->resolveDirect(Ljava/lang/String;)Lcom/ak/grab/Engine$Direct;

    move-result-object v1

    if-eqz v1, :cond_4c9

    .line 958
    invoke-virtual {v1}, Lcom/ak/grab/Engine$Direct;->isVideo()Z

    move-result v4

    if-eqz v4, :cond_4c9

    const-string v0, "formats"

    .line 960
    invoke-virtual {v1}, Lcom/ak/grab/Engine$Direct;->getTitle()Ljava/lang/String;

    move-result-object v23

    const-wide/16 v24, 0x0

    const-wide/16 v26, 0x0

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "formats"

    .line 961
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    const-string v7, "id"

    .line 962
    invoke-virtual {v6, v7, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const/16 v7, 0x2d0

    invoke-virtual {v6, v3, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v3, "ext"

    const-string v7, "mp4"

    invoke-virtual {v6, v3, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "vcodec"

    const-string v7, "h264"

    .line 963
    invoke-virtual {v6, v3, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "acodec"

    const-string v7, "aac"

    invoke-virtual {v6, v3, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "fps"

    const/16 v7, 0x1e

    invoke-virtual {v6, v3, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v3, "muxed"

    const/4 v7, 0x1

    .line 964
    invoke-virtual {v6, v3, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v3, "size"

    const-wide/16 v10, 0x0

    invoke-virtual {v6, v3, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-virtual {v6, v12, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 965
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 961
    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v3

    invoke-virtual {v1, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 966
    invoke-virtual {v1, v12, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 967
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    const/16 v29, 0xc

    const/16 v30, 0x0

    move-object/from16 v21, v2

    move-object/from16 v22, v0

    move-object/from16 v28, v1

    .line 960
    invoke-static/range {v21 .. v30}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 959
    invoke-interface {v9, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_4c9
    const-string v22, "formats_error"

    .line 971
    invoke-direct {v2, v0}, Lcom/ak/grab/Engine;->friendly(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v23

    const-wide/16 v24, 0x0

    const-wide/16 v26, 0x0

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const/16 v3, 0x320

    invoke-static {v0, v3}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v13, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v28

    const/16 v29, 0xc

    const/16 v30, 0x0

    move-object/from16 v21, v2

    invoke-static/range {v21 .. v30}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {v9, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4ef
    .catchall {:try_start_3d1 .. :try_end_4ef} :catchall_4f0

    goto :goto_559

    :catchall_4f0
    move-exception v0

    goto :goto_4f5

    :catchall_4f2
    move-exception v0

    move-object/from16 v20, v11

    :goto_4f5
    sget-object v1, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    const-string v22, "log"

    .line 973
    invoke-direct {v1, v0}, Lcom/ak/grab/Engine;->trace(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "stage: probe failed: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v23

    const-wide/16 v24, 0x0

    const-wide/16 v26, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x1c

    const/16 v30, 0x0

    move-object/from16 v21, v1

    invoke-static/range {v21 .. v30}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-interface {v9, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    const-string v22, "formats_error"

    .line 974
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_52b

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_52b
    invoke-direct {v1, v2}, Lcom/ak/grab/Engine;->friendly(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v23

    const-wide/16 v24, 0x0

    const-wide/16 v26, 0x0

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_541

    move-object/from16 v11, v20

    goto :goto_542

    :cond_541
    move-object v11, v0

    :goto_542
    const/16 v3, 0x320

    invoke-static {v11, v3}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v13, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v28

    const/16 v29, 0xc

    const/16 v30, 0x0

    move-object/from16 v21, v1

    invoke-static/range {v21 .. v30}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {v9, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_559
    return-void
.end method

.method private static final probe$lambda$55$emitFormats(Lkotlin/jvm/functions/Function1;Lorg/json/JSONObject;Lorg/json/JSONArray;ZZ)Lorg/json/JSONObject;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lorg/json/JSONObject;",
            "Lkotlin/Unit;",
            ">;",
            "Lorg/json/JSONObject;",
            "Lorg/json/JSONArray;",
            "ZZ)",
            "Lorg/json/JSONObject;"
        }
    .end annotation

    sget-object v0, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    const-string v1, "formats"

    const-string v2, "title"

    .line 892
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "optString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    .line 893
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    const-string v8, "formats"

    .line 894
    invoke-virtual {v7, v8, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide/16 v8, 0x0

    const-string p2, "duration"

    .line 895
    invoke-virtual {p1, p2, v8, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    invoke-virtual {v7, p2, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string p2, "thumbnail"

    .line 896
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, p2, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "uploader"

    .line 897
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, p2, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "subs"

    .line 898
    invoke-direct {v0, p1}, Lcom/ak/grab/Engine;->subTracks(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-virtual {v7, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const/4 p1, 0x1

    if-eqz p3, :cond_4b

    const-string p2, "partial"

    .line 899
    invoke-virtual {v7, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    :cond_4b
    if-eqz p4, :cond_52

    const-string p2, "thin"

    .line 900
    invoke-virtual {v7, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 901
    :cond_52
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    const/16 v8, 0xc

    const/4 v9, 0x0

    .line 890
    invoke-static/range {v0 .. v9}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 903
    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method static synthetic probe$lambda$55$emitFormats$default(Lkotlin/jvm/functions/Function1;Lorg/json/JSONObject;Lorg/json/JSONArray;ZZILjava/lang/Object;)Lorg/json/JSONObject;
    .registers 7

    and-int/lit8 p5, p5, 0x10

    if-eqz p5, :cond_5

    const/4 p4, 0x0

    .line 889
    :cond_5
    invoke-static {p0, p1, p2, p3, p4}, Lcom/ak/grab/Engine;->probe$lambda$55$emitFormats(Lkotlin/jvm/functions/Function1;Lorg/json/JSONObject;Lorg/json/JSONArray;ZZ)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method private final querySaved(Landroid/content/Context;Landroid/net/Uri;)Ljava/util/List;
    .registers 28
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/net/Uri;",
            ")",
            "Ljava/util/List<",
            "Lcom/ak/grab/SavedFile;",
            ">;"
        }
    .end annotation

    .line 1351
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "_id"

    const-string v2, "_display_name"

    const-string v3, "_size"

    const-string v4, "date_added"

    .line 1356
    filled-new-array {v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v7

    const-string v8, "relative_path LIKE ?"

    const-string v5, "%AK Grab%"

    .line 1359
    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v9

    .line 1360
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    const-string v10, "date_added DESC"

    move-object/from16 v6, p2

    invoke-virtual/range {v5 .. v10}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v5

    if-eqz v5, :cond_ac

    check-cast v5, Ljava/io/Closeable;

    .line 1362
    :try_start_29
    move-object v6, v5

    check-cast v6, Landroid/database/Cursor;

    .line 1363
    invoke-interface {v6, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    .line 1364
    invoke-interface {v6, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 1365
    invoke-interface {v6, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    .line 1366
    invoke-interface {v6, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    const/4 v7, 0x0

    .line 1368
    :goto_3d
    invoke-interface {v6}, Landroid/database/Cursor;->moveToNext()Z

    move-result v8

    if-eqz v8, :cond_9c

    const/16 v8, 0x28

    if-ge v7, v8, :cond_9c

    .line 1369
    invoke-interface {v6, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    .line 1370
    invoke-interface {v6, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_54

    const-string v10, "file"

    goto :goto_57

    :cond_54
    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    :goto_57
    move-object v12, v10

    .line 1372
    new-instance v10, Lcom/ak/grab/SavedFile;

    .line 1374
    invoke-static {v8, v9}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v8

    move-object/from16 v9, p2

    invoke-static {v9, v8}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v8

    invoke-virtual {v8}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v13

    const-string v8, "toString(...)"

    invoke-static {v13, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v14, ""

    .line 1376
    invoke-interface {v6, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v15

    .line 1377
    invoke-interface {v6, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v17

    const/16 v8, 0x3e8

    move/from16 v23, v1

    move/from16 v24, v2

    int-to-long v1, v8

    mul-long v17, v17, v1

    .line 1378
    sget-object v1, Lcom/ak/grab/History;->INSTANCE:Lcom/ak/grab/History;

    move-object/from16 v2, p1

    invoke-virtual {v1, v2, v12}, Lcom/ak/grab/History;->sourceOf(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    const/16 v20, 0x0

    const/16 v21, 0x40

    const/16 v22, 0x0

    move-object v11, v10

    .line 1372
    invoke-direct/range {v11 .. v22}, Lcom/ak/grab/SavedFile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 1371
    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    move/from16 v1, v23

    move/from16 v2, v24

    goto :goto_3d

    .line 1383
    :cond_9c
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_9e
    .catchall {:try_start_29 .. :try_end_9e} :catchall_a3

    const/4 v1, 0x0

    .line 1362
    invoke-static {v5, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    goto :goto_ac

    :catchall_a3
    move-exception v0

    move-object v1, v0

    :try_start_a5
    throw v1
    :try_end_a6
    .catchall {:try_start_a5 .. :try_end_a6} :catchall_a6

    :catchall_a6
    move-exception v0

    move-object v2, v0

    invoke-static {v5, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2

    .line 1384
    :cond_ac
    :goto_ac
    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method private final resolveDirect(Ljava/lang/String;)Lcom/ak/grab/Engine$Direct;
    .registers 10

    .line 766
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "(?i)pinterest\\.(com|co\\.uk|fr|de|jp|ca|it|es|ru|au|pt|nl|dk|se|no|fi|pl|br|mx|ar|cl|co|kr|in|id|ph|th|vn|nz|ie|at|ch|be|uk|info|ec|pe|uy)\\/"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Lkotlin/text/Regex;->containsMatchIn(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_12

    return-object v1

    :cond_12
    const-string v0, "Mozilla/5.0 (Linux; Android 13) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0 Mobile Safari/537.36"

    .line 768
    invoke-direct {p0, p1, v0}, Lcom/ak/grab/Engine;->httpGet(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1b

    return-object v1

    .line 770
    :cond_1b
    new-instance v0, Lkotlin/text/Regex;

    const-string v2, "\"video_url\"\\s*:\\s*\"([^\"]+)\""

    invoke-direct {v0, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    .line 771
    check-cast p1, Ljava/lang/CharSequence;

    const/4 v2, 0x0

    const/4 v3, 0x2

    invoke-static {v0, p1, v2, v3, v1}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v0

    const/4 v4, 0x1

    if-eqz v0, :cond_3b

    invoke-interface {v0}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_3b

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_56

    .line 772
    :cond_3b
    new-instance v0, Lkotlin/text/Regex;

    const-string v5, "<meta[^>]+property=[\"\']og:video[\"\'][^>]+content=[\"\']([^\"\']+)[\"\']"

    invoke-direct {v0, v5}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    .line 773
    invoke-static {v0, p1, v2, v3, v1}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v0

    if-eqz v0, :cond_55

    invoke-interface {v0}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_55

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_56

    :cond_55
    move-object v0, v1

    .line 774
    :cond_56
    :goto_56
    new-instance v5, Lkotlin/text/Regex;

    const-string v6, "<meta[^>]+property=[\"\']og:title[\"\'][^>]+content=[\"\']([^\"\']+)[\"\']"

    invoke-direct {v5, v6}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    .line 775
    invoke-static {v5, p1, v2, v3, v1}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v5

    if-eqz v5, :cond_71

    invoke-interface {v5}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v5

    if-eqz v5, :cond_71

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-nez v5, :cond_73

    :cond_71
    const-string v5, "Pinterest"

    .line 776
    :cond_73
    new-instance v6, Lkotlin/text/Regex;

    const-string v7, "<meta[^>]+property=[\"\']og:image[\"\'][^>]+content=[\"\']([^\"\']+)[\"\']"

    invoke-direct {v6, v7}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    .line 777
    invoke-static {v6, p1, v2, v3, v1}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object p1

    if-eqz p1, :cond_8d

    invoke-interface {p1}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_8d

    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    goto :goto_8e

    :cond_8d
    move-object p1, v1

    :goto_8e
    if-nez v0, :cond_93

    if-nez p1, :cond_94

    return-object v1

    :cond_93
    move-object p1, v0

    .line 779
    :cond_94
    new-instance v1, Lcom/ak/grab/Engine$Direct;

    invoke-static {p1}, Lcom/ak/grab/Engine;->resolveDirect$unescape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/16 v3, 0x50

    invoke-static {v5, v3}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    if-eqz v0, :cond_a3

    move v2, v4

    :cond_a3
    invoke-direct {v1, p1, v3, v2}, Lcom/ak/grab/Engine$Direct;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    return-object v1
.end method

.method private static final resolveDirect$unescape(Ljava/lang/String;)Ljava/lang/String;
    .registers 13

    const-string v1, "\\u002F"

    const-string v2, "/"

    const/4 v3, 0x0

    const/4 v4, 0x4

    const/4 v5, 0x0

    move-object v0, p0

    .line 769
    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "\\/"

    const-string v8, "/"

    const/4 v9, 0x0

    const/4 v10, 0x4

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "&amp;"

    const-string v2, "&"

    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final resolveFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .registers 16

    const-wide/16 v0, 0x0

    if-eqz p2, :cond_1e

    .line 1293
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1294
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_1e

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result p2

    if-eqz p2, :cond_1e

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    cmp-long p2, v3, v0

    if-lez p2, :cond_1e

    return-object v2

    .line 1296
    :cond_1e
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 1297
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    const/4 p2, 0x0

    if-eqz p1, :cond_d3

    .line 1957
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 1958
    array-length v5, p1

    const/4 v6, 0x0

    move v7, v6

    :goto_33
    if-ge v7, v5, :cond_6c

    aget-object v8, p1, v7

    .line 1298
    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v9

    if-eqz v9, :cond_69

    invoke-virtual {v8}, Ljava/io/File;->length()J

    move-result-wide v9

    cmp-long v9, v9, v0

    if-lez v9, :cond_69

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    const-string v10, "getName(...)"

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, ".part"

    const/4 v12, 0x2

    invoke-static {v9, v11, v6, v12, p2}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_69

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, ".ytdl"

    invoke-static {v9, v10, v6, v12, p2}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_69

    .line 1958
    invoke-interface {v4, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_69
    add-int/lit8 v7, v7, 0x1

    goto :goto_33

    .line 1959
    :cond_6c
    check-cast v4, Ljava/util/List;

    .line 1298
    check-cast v4, Ljava/lang/Iterable;

    .line 1960
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    check-cast p1, Ljava/util/Collection;

    .line 1961
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_7b
    :goto_7b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_99

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Ljava/io/File;

    .line 1299
    invoke-virtual {v4}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    sub-long v4, v2, v4

    const-wide/32 v6, 0x1499700

    cmp-long v4, v4, v6

    if-gez v4, :cond_7b

    .line 1961
    invoke-interface {p1, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_7b

    .line 1962
    :cond_99
    check-cast p1, Ljava/util/List;

    .line 1299
    check-cast p1, Ljava/lang/Iterable;

    .line 1963
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 1964
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_a8

    goto :goto_d1

    .line 1965
    :cond_a8
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    .line 1966
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_b3

    goto :goto_d1

    .line 1967
    :cond_b3
    move-object v0, p2

    check-cast v0, Ljava/io/File;

    .line 1300
    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    .line 1969
    :cond_ba
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 1970
    move-object v3, v2

    check-cast v3, Ljava/io/File;

    .line 1300
    invoke-virtual {v3}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    cmp-long v5, v0, v3

    if-gez v5, :cond_cb

    move-object p2, v2

    move-wide v0, v3

    .line 1975
    :cond_cb
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_ba

    .line 1976
    :goto_d1
    check-cast p2, Ljava/io/File;

    :cond_d3
    return-object p2
.end method

.method private final resolveLink(Ljava/lang/String;)Lkotlin/Pair;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lkotlin/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 736
    :try_start_0
    sget-object v0, Lcom/ak/grab/LinkResolver;->INSTANCE:Lcom/ak/grab/LinkResolver;

    new-instance v1, Lcom/ak/grab/Engine$$ExternalSyntheticLambda12;

    invoke-direct {v1}, Lcom/ak/grab/Engine$$ExternalSyntheticLambda12;-><init>()V

    invoke-virtual {v0, p1, v1}, Lcom/ak/grab/LinkResolver;->resolve(Ljava/lang/String;Lcom/ak/grab/LinkResolver$Hop;)Lkotlin/Pair;

    move-result-object p1
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_c

    goto :goto_23

    :catchall_c
    move-exception v0

    const-string v1, "AKEngine"

    const-string v2, "link resolve failed"

    .line 738
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 739
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    :goto_23
    return-object p1
.end method

.method private static final resolveLink$lambda$40(Ljava/lang/String;)Lkotlin/Pair;
    .registers 2

    const-string v0, "u"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    .line 736
    invoke-direct {v0, p0}, Lcom/ak/grab/Engine;->hop(Ljava/lang/String;)Lkotlin/Pair;

    move-result-object p0

    return-object p0
.end method

.method private final sanitizeName(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 1603
    check-cast p1, Ljava/lang/CharSequence;

    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "[\\\\/:*?\"<>|\\r\\n\\t]"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v1, " "

    invoke-virtual {v0, p1, v1}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    new-instance v0, Lkotlin/text/Regex;

    const-string v2, "\\s+"

    invoke-direct {v0, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, v1}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_30

    const-string p1, "tiktok"

    :cond_30
    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method private final speedOf(Ljava/lang/String;)J
    .registers 9

    sget-object v0, Lcom/ak/grab/Engine;->SPEED:Lkotlin/text/Regex;

    .line 1258
    check-cast p1, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-static {v0, p1, v1, v2, v3}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object p1

    const-wide/16 v4, 0x0

    if-nez p1, :cond_10

    return-wide v4

    .line 1259
    :cond_10
    invoke-interface {p1}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v0

    const/4 v6, 0x1

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lkotlin/text/StringsKt;->toDoubleOrNull(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v0

    if-eqz v0, :cond_6b

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    .line 1260
    invoke-interface {p1}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "toUpperCase(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "K"

    .line 1262
    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_45

    const-wide/high16 v0, 0x4090000000000000L    # 1024.0

    goto :goto_68

    :cond_45
    const-string v0, "M"

    .line 1263
    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_50

    const-wide/high16 v0, 0x4130000000000000L    # 1048576.0

    goto :goto_68

    :cond_50
    const-string v0, "G"

    .line 1264
    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5b

    const-wide/high16 v0, 0x41d0000000000000L    # 1.073741824E9

    goto :goto_68

    :cond_5b
    const-string v0, "T"

    .line 1265
    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_66

    const-wide/high16 v0, 0x4270000000000000L    # 1.099511627776E12

    goto :goto_68

    :cond_66
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    :goto_68
    mul-double/2addr v4, v0

    double-to-long v0, v4

    return-wide v0

    :cond_6b
    return-wide v4
.end method

.method private static final streamUrl$lambda$47(Landroid/content/Context;Lkotlin/jvm/functions/Function1;Ljava/lang/String;Ljava/lang/String;)V
    .registers 16

    const-string v0, "ak-stream-"

    const-string v1, "$ctx"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$emit"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$rawUrl"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$formatId"

    invoke-static {p3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_16
    sget-object v2, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    .line 806
    invoke-virtual {v2, p0}, Lcom/ak/grab/Engine;->init(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_32

    const-string v3, "stream_error"

    const-string v4, "The engine did not start. Try again."

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x1c

    const/4 v11, 0x0

    .line 807
    invoke-static/range {v2 .. v11}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-interface {p1, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 810
    :cond_32
    invoke-direct {v2, p2}, Lcom/ak/grab/Engine;->resolveLink(Ljava/lang/String;)Lkotlin/Pair;

    move-result-object p2

    invoke-virtual {p2}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p2}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object p2

    move-object v4, p2

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_57

    const-string v3, "stream_error"

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x1c

    const/4 v11, 0x0

    .line 812
    invoke-static/range {v2 .. v11}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-interface {p1, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 815
    :cond_57
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 816
    new-instance p2, Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    invoke-direct {p2, v1}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;-><init>(Ljava/lang/String;)V

    const-string v1, "-g"

    .line 817
    invoke-virtual {p2, v1}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    const-string v1, "--no-playlist"

    .line 818
    invoke-virtual {p2, v1}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    const-string v1, "--no-warnings"

    .line 819
    invoke-virtual {p2, v1}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    .line 820
    move-object v1, p3

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_75
    .catchall {:try_start_16 .. :try_end_75} :catchall_159

    xor-int/lit8 v1, v1, 0x1

    const-string v2, "-f"

    if-eqz v1, :cond_7f

    .line 821
    :try_start_7b
    invoke-virtual {p2, v2, p3}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    goto :goto_84

    :cond_7f
    const-string p3, "b[ext=mp4]/b"

    .line 823
    invoke-virtual {p2, v2, p3}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    .line 825
    :goto_84
    sget-object p3, Lcom/ak/grab/CookieStore;->INSTANCE:Lcom/ak/grab/CookieStore;

    invoke-virtual {p3, p0}, Lcom/ak/grab/CookieStore;->dumpIfAny(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_aa

    .line 826
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p3

    if-eqz p3, :cond_aa

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long p3, v1, v3

    if-lez p3, :cond_aa

    const-string p3, "--cookies"

    .line 827
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    const-string v1, "getAbsolutePath(...)"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, p3, p0}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    .line 829
    :cond_aa
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 830
    invoke-static {}, Lcom/yausername/youtubedl_android/YoutubeDL;->getInstance()Lcom/yausername/youtubedl_android/YoutubeDL;

    move-result-object p3

    sget-object v0, Lcom/ak/grab/Engine$streamUrl$1$res$1;->INSTANCE:Lcom/ak/grab/Engine$streamUrl$1$res$1;

    check-cast v0, Lkotlin/jvm/functions/Function3;

    invoke-virtual {p3, p2, p0, v0}, Lcom/yausername/youtubedl_android/YoutubeDL;->execute(Lcom/yausername/youtubedl_android/YoutubeDLRequest;Ljava/lang/String;Lkotlin/jvm/functions/Function3;)Lcom/yausername/youtubedl_android/YoutubeDLResponse;

    move-result-object p0

    .line 831
    invoke-virtual {p0}, Lcom/yausername/youtubedl_android/YoutubeDLResponse;->getOut()Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p0}, Lkotlin/text/StringsKt;->lines(Ljava/lang/CharSequence;)Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    .line 2007
    new-instance p2, Ljava/util/ArrayList;

    const/16 p3, 0xa

    invoke-static {p0, p3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result p3

    invoke-direct {p2, p3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast p2, Ljava/util/Collection;

    .line 2008
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_e4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_fe

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    .line 2009
    check-cast p3, Ljava/lang/String;

    .line 831
    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    .line 2009
    invoke-interface {p2, p3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_e4

    .line 2010
    :cond_fe
    check-cast p2, Ljava/util/List;

    .line 2007
    check-cast p2, Ljava/lang/Iterable;

    .line 2011
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_106
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    const/4 p3, 0x0

    if-eqz p2, :cond_11f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    move-object v0, p2

    check-cast v0, Ljava/lang/String;

    const-string v1, "http"

    const/4 v2, 0x0

    const/4 v3, 0x2

    .line 831
    invoke-static {v0, v1, v2, v3, p3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_106

    move-object p3, p2

    :cond_11f
    check-cast p3, Ljava/lang/String;

    if-nez p3, :cond_139

    sget-object v0, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    const-string v1, "stream_error"

    const-string v2, "No preview for this format. Type the times instead."

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x1c

    const/4 v9, 0x0

    .line 833
    invoke-static/range {v0 .. v9}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-interface {p1, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_139
    sget-object v0, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    const-string v1, "stream"

    const-string v2, ""

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    .line 836
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    const-string p2, "url"

    invoke-virtual {p0, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    const/16 v8, 0xc

    const/4 v9, 0x0

    invoke-static/range {v0 .. v9}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-interface {p1, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_158
    .catchall {:try_start_7b .. :try_end_158} :catchall_159

    goto :goto_18c

    :catchall_159
    move-exception p0

    sget-object p2, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    const-string v1, "log"

    .line 838
    invoke-direct {p2, p0}, Lcom/ak/grab/Engine;->trace(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "stage: stream failed: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x1c

    const/4 v9, 0x0

    move-object v0, p2

    invoke-static/range {v0 .. v9}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-interface {p1, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "stream_error"

    const-string v2, "No preview for this link. Type the times instead."

    .line 839
    invoke-static/range {v0 .. v9}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-interface {p1, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_18c
    return-void
.end method

.method private final subTracks(Lorg/json/JSONObject;)Lorg/json/JSONArray;
    .registers 8

    const-string v0, "ar"

    const-string v1, "en"

    .line 1054
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 1055
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    const-string v2, "subtitles"

    .line 1056
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "keys(...)"

    if-eqz v2, :cond_32

    invoke-virtual {v2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_22
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_32

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_22

    .line 1057
    :cond_32
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    const-string v4, "automatic_captions"

    .line 1058
    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_59

    invoke-virtual {p1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object p1

    invoke-static {p1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_46
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_59

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v2, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_46

    .line 1059
    :cond_59
    check-cast v1, Ljava/lang/Iterable;

    const/4 p1, 0x2

    new-array p1, p1, [Lkotlin/jvm/functions/Function1;

    new-instance v3, Lcom/ak/grab/Engine$subTracks$sorted$1;

    invoke-direct {v3, v0}, Lcom/ak/grab/Engine$subTracks$sorted$1;-><init>(Ljava/util/List;)V

    const/4 v0, 0x0

    aput-object v3, p1, v0

    const/4 v0, 0x1

    sget-object v3, Lcom/ak/grab/Engine$subTracks$sorted$2;->INSTANCE:Lcom/ak/grab/Engine$subTracks$sorted$2;

    aput-object v3, p1, v0

    invoke-static {p1}, Lkotlin/comparisons/ComparisonsKt;->compareBy([Lkotlin/jvm/functions/Function1;)Ljava/util/Comparator;

    move-result-object p1

    invoke-static {v1, p1}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p1

    .line 1060
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 1061
    check-cast p1, Ljava/lang/Iterable;

    const/16 v1, 0x50

    invoke-static {p1, v1}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 1949
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_86
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_ab

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1062
    invoke-virtual {v2, v1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v3

    .line 1063
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "code"

    invoke-virtual {v4, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v4, "auto"

    invoke-virtual {v1, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_86

    :cond_ab
    return-object v0
.end method

.method private final tikwm(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Lkotlin/jvm/functions/Function1;)Ljava/util/List;
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lorg/json/JSONObject;",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    move-object v11, p0

    move-object/from16 v0, p3

    move-object/from16 v12, p4

    const-string v1, "tiktok api: "

    const-string v2, "https://www.tikwm.com/api/?url="

    .line 1562
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    :try_start_e
    const-string v3, "UTF-8"

    move-object v4, p1

    .line 1564
    invoke-static {p1, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1565
    invoke-direct {p0, v2}, Lcom/ak/grab/Engine;->httpGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1566
    move-object v3, v2

    check-cast v3, Ljava/lang/CharSequence;

    if-eqz v3, :cond_1ae

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_33

    goto/16 :goto_1ae

    .line 1570
    :cond_33
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v2, "code"

    const/4 v4, -0x1

    .line 1571
    invoke-virtual {v3, v2, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    if-eqz v2, :cond_74

    const-string v2, "log"

    const-string v0, "msg"

    .line 1572
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "optString(...)"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v3, 0xa0

    invoke-static {v0, v3}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x1c

    const/4 v10, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v10}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {v12, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1573
    check-cast v13, Ljava/util/List;

    return-object v13

    :cond_74
    const-string v1, "data"

    .line 1575
    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_7f

    check-cast v13, Ljava/util/List;

    return-object v13

    :cond_7f
    const-string v2, "title"

    .line 1576
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_8f

    const-string v2, "tiktok"

    :cond_8f
    check-cast v2, Ljava/lang/String;

    const-string v3, "id"

    .line 1577
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_a7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    :cond_a7
    check-cast v3, Ljava/lang/String;

    .line 1578
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, v2}, Lcom/ak/grab/Engine;->sanitizeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x5a

    invoke-static {v2, v4}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " ["

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "audio"

    move-object/from16 v4, p2

    .line 1579
    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_118

    const-string v3, "music"

    .line 1580
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1581
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    xor-int/lit8 v3, v3, 0x1

    if-eqz v3, :cond_1f1

    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ".mp3"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v1}, Lcom/ak/grab/Engine;->fullUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v3, v0, v12}, Lcom/ak/grab/Engine;->downloadTo(Ljava/io/File;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1f1

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1f1

    :cond_118
    const-string v3, "play"

    .line 1583
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "images"

    .line 1584
    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 1585
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v4, v3

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    xor-int/lit8 v4, v4, 0x1

    if-eqz v4, :cond_159

    .line 1586
    new-instance v1, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ".mp4"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v3}, Lcom/ak/grab/Engine;->fullUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v0, v12}, Lcom/ak/grab/Engine;->downloadTo(Ljava/io/File;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1f1

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1f1

    :cond_159
    if-eqz v1, :cond_1f1

    .line 1587
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lez v3, :cond_1f1

    .line 1588
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    const/4 v4, 0x0

    :goto_166
    if-ge v4, v3, :cond_1f1

    .line 1589
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v5

    .line 1590
    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v6, v5

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    xor-int/lit8 v6, v6, 0x1

    if-eqz v6, :cond_1ab

    new-instance v6, Ljava/io/File;

    add-int/lit8 v7, v4, 0x1

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ".jpg"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v0, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v5}, Lcom/ak/grab/Engine;->fullUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v6, v5, v12}, Lcom/ak/grab/Engine;->downloadTo(Ljava/io/File;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)Ljava/io/File;

    move-result-object v5

    if-eqz v5, :cond_1ab

    invoke-virtual {v13, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1ab
    add-int/lit8 v4, v4, 0x1

    goto :goto_166

    :cond_1ae
    :goto_1ae
    const-string v2, "log"

    const-string v3, "tiktok api: no answer"

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x1c

    const/4 v10, 0x0

    move-object v1, p0

    .line 1567
    invoke-static/range {v1 .. v10}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {v12, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1568
    check-cast v13, Ljava/util/List;
    :try_end_1c4
    .catchall {:try_start_e .. :try_end_1c4} :catchall_1c5

    return-object v13

    :catchall_1c5
    move-exception v0

    const-string v2, "log"

    .line 1595
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1d2

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_1d2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "tiktok api failed: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x1c

    const/4 v10, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v10}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {v12, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1597
    :cond_1f1
    :goto_1f1
    check-cast v13, Ljava/util/List;

    return-object v13
.end method

.method private final timeSeconds(Ljava/lang/String;)D
    .registers 9

    .line 1896
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "time=(\\d+):(\\d+):(\\d+)\\.(\\d+)"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    check-cast p1, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x2

    invoke-static {v0, p1, v2, v3, v1}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object p1

    const-wide/16 v0, 0x0

    if-nez p1, :cond_15

    return-wide v0

    .line 1897
    :cond_15
    invoke-interface {p1}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v2

    const/4 v4, 0x1

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 1898
    invoke-interface {p1}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 1899
    invoke-interface {p1}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v4

    const/4 v5, 0x3

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 1900
    invoke-interface {p1}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object p1

    const/4 v5, 0x4

    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "0."

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lkotlin/text/StringsKt;->toDoubleOrNull(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object p1

    if-eqz p1, :cond_63

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    :cond_63
    mul-int/lit16 v2, v2, 0xe10

    mul-int/lit8 v3, v3, 0x3c

    add-int/2addr v2, v3

    add-int/2addr v2, v4

    int-to-double v2, v2

    add-double/2addr v2, v0

    return-wide v2
.end method

.method private final titleOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    const/16 v0, 0x3f

    const/4 v1, 0x0

    const/4 v2, 0x2

    .line 159
    invoke-static {p1, v0, v1, v2, v1}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [C

    const/4 v3, 0x0

    const/16 v4, 0x2f

    aput-char v4, v0, v3

    invoke-static {p1, v0}, Lkotlin/text/StringsKt;->trimEnd(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object p1

    .line 160
    invoke-static {p1, v4, v1, v2, v1}, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 161
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-gt v2, v0, :cond_23

    const/16 v1, 0x3d

    if-ge v0, v1, :cond_23

    goto :goto_25

    :cond_23
    const-string p1, "Download"

    :goto_25
    return-object p1
.end method

.method private final trace(Ljava/lang/Throwable;)Ljava/lang/String;
    .registers 12

    .line 710
    :try_start_0
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 711
    new-instance v1, Ljava/io/PrintWriter;

    move-object v2, v0

    check-cast v2, Ljava/io/Writer;

    invoke-direct {v1, v2}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {p1, v1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V

    .line 712
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "toString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->lines(Ljava/lang/CharSequence;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 1944
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 1945
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2c
    :goto_2c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_47

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Ljava/lang/String;

    .line 712
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    xor-int/lit8 v3, v3, 0x1

    if-eqz v3, :cond_2c

    .line 1945
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2c

    .line 1946
    :cond_47
    check-cast v1, Ljava/util/List;

    .line 1944
    check-cast v1, Ljava/lang/Iterable;

    const/4 v0, 0x6

    .line 712
    invoke-static {v1, v0}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/Iterable;

    const-string v0, " | "

    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x3e

    const/4 v9, 0x0

    invoke-static/range {v1 .. v9}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1
    :try_end_64
    .catchall {:try_start_0 .. :try_end_64} :catchall_65

    goto :goto_69

    .line 714
    :catchall_65
    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_69
    return-object p1
.end method

.method private static final update$lambda$84(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V
    .registers 30

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "from"

    const-string v3, "Engine updated to "

    const-string v4, "Engine already up to date: "

    const-string v5, "$ctx"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "$emit"

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v6, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    const/4 v5, 0x1

    sput-boolean v5, Lcom/ak/grab/Engine;->updating:Z

    const/4 v15, 0x0

    .line 1437
    :try_start_1a
    invoke-virtual {v6, v0}, Lcom/ak/grab/Engine;->init(Landroid/content/Context;)Z

    move-result v7
    :try_end_1e
    .catchall {:try_start_1a .. :try_end_1e} :catchall_fa

    if-nez v7, :cond_3f

    :try_start_20
    const-string v7, "error"

    const-string v8, "Engine failed to start"
    :try_end_24
    .catchall {:try_start_20 .. :try_end_24} :catchall_3a

    const-wide/16 v9, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/16 v14, 0x1c

    const/4 v0, 0x0

    move v2, v15

    move-object v15, v0

    .line 1438
    :try_start_2e
    invoke-static/range {v6 .. v15}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {v1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_35
    .catchall {:try_start_2e .. :try_end_35} :catchall_38

    sput-boolean v2, Lcom/ak/grab/Engine;->updating:Z

    return-void

    :catchall_38
    move-exception v0

    goto :goto_3c

    :catchall_3a
    move-exception v0

    move v2, v15

    :goto_3c
    move v4, v2

    goto/16 :goto_fc

    :cond_3f
    :try_start_3f
    sget-object v14, Lcom/ak/grab/Engine;->version:Ljava/lang/String;

    const-string v7, "engine_step"

    const-string v8, "Asking for the newest engine\u2026"

    const-wide/16 v9, 0x0

    const-wide/16 v11, 0x0

    .line 1442
    new-instance v13, Lorg/json/JSONObject;

    invoke-direct {v13}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v13, v2, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v13
    :try_end_52
    .catchall {:try_start_3f .. :try_end_52} :catchall_fa

    const/16 v16, 0xc

    const/16 v17, 0x0

    move-object v5, v14

    move/from16 v14, v16

    move-object/from16 v16, v4

    move v4, v15

    move-object/from16 v15, v17

    :try_start_5e
    invoke-static/range {v6 .. v15}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v6

    invoke-interface {v1, v6}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1443
    invoke-static {}, Lcom/yausername/youtubedl_android/YoutubeDL;->getInstance()Lcom/yausername/youtubedl_android/YoutubeDL;

    move-result-object v6

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v7

    const-string v8, "getApplicationContext(...)"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v8, Lcom/yausername/youtubedl_android/YoutubeDL$UpdateChannel$STABLE;->INSTANCE:Lcom/yausername/youtubedl_android/YoutubeDL$UpdateChannel$STABLE;

    check-cast v8, Lcom/yausername/youtubedl_android/YoutubeDL$UpdateChannel;

    invoke-virtual {v6, v7, v8}, Lcom/yausername/youtubedl_android/YoutubeDL;->updateYoutubeDL(Landroid/content/Context;Lcom/yausername/youtubedl_android/YoutubeDL$UpdateChannel;)Lcom/yausername/youtubedl_android/YoutubeDL$UpdateStatus;
    :try_end_79
    .catchall {:try_start_5e .. :try_end_79} :catchall_f8

    .line 1444
    :try_start_79
    invoke-static {}, Lcom/yausername/youtubedl_android/YoutubeDL;->getInstance()Lcom/yausername/youtubedl_android/YoutubeDL;

    move-result-object v6

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/yausername/youtubedl_android/YoutubeDL;->version(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v14
    :try_end_85
    .catchall {:try_start_79 .. :try_end_85} :catchall_87

    if-nez v14, :cond_88

    :catchall_87
    move-object v14, v5

    :cond_88
    :try_start_88
    sget-object v18, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    sput-object v14, Lcom/ak/grab/Engine;->version:Ljava/lang/String;

    const-string v6, "akgrab"

    .line 1446
    invoke-virtual {v0, v6, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v6, "lastEngineUpdate"

    .line 1447
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-interface {v0, v6, v7, v8}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string v0, "?"

    .line 1448
    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b3

    invoke-static {v14, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b3

    const/4 v0, 0x1

    goto :goto_b4

    :cond_b3
    move v0, v4

    .line 1449
    :goto_b4
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v6, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v5, "to"

    invoke-virtual {v2, v5, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v5, "changed"

    invoke-virtual {v2, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v25

    const-string v19, "updated"

    if-eqz v0, :cond_d7

    .line 1450
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    goto :goto_e2

    :cond_d7
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v16

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    :goto_e2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v20, v0

    const-wide/16 v21, 0x0

    const-wide/16 v23, 0x0

    const/16 v26, 0xc

    const/16 v27, 0x0

    invoke-static/range {v18 .. v27}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {v1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_f7
    .catchall {:try_start_88 .. :try_end_f7} :catchall_f8

    goto :goto_11f

    :catchall_f8
    move-exception v0

    goto :goto_fc

    :catchall_fa
    move-exception v0

    move v4, v15

    :goto_fc
    :try_start_fc
    sget-object v5, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    const-string v6, "engine_error"

    .line 1454
    sget-object v2, Lcom/ak/grab/ErrorText;->INSTANCE:Lcom/ak/grab/ErrorText;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_10c

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_10c
    invoke-virtual {v2, v3}, Lcom/ak/grab/ErrorText;->engineUpdate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/16 v13, 0x1c

    const/4 v14, 0x0

    invoke-static/range {v5 .. v14}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {v1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_11f
    .catchall {:try_start_fc .. :try_end_11f} :catchall_122

    :goto_11f
    sput-boolean v4, Lcom/ak/grab/Engine;->updating:Z

    return-void

    :catchall_122
    move-exception v0

    sput-boolean v4, Lcom/ak/grab/Engine;->updating:Z

    .line 1456
    throw v0
.end method

.method private final videoIdOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    const/4 v0, 0x4

    new-array v0, v0, [Lkotlin/text/Regex;

    .line 1202
    new-instance v1, Lkotlin/text/Regex;

    const-string v2, "[?&]v=([A-Za-z0-9_-]{11})"

    invoke-direct {v1, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 1203
    new-instance v1, Lkotlin/text/Regex;

    const-string v3, "youtu\\.be/([A-Za-z0-9_-]{11})"

    invoke-direct {v1, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x1

    aput-object v1, v0, v3

    .line 1204
    new-instance v1, Lkotlin/text/Regex;

    const-string v4, "/shorts/([A-Za-z0-9_-]{11})"

    invoke-direct {v1, v4}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const/4 v4, 0x2

    aput-object v1, v0, v4

    .line 1205
    new-instance v1, Lkotlin/text/Regex;

    const-string v5, "/embed/([A-Za-z0-9_-]{11})"

    invoke-direct {v1, v5}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const/4 v5, 0x3

    aput-object v1, v0, v5

    .line 1201
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 1207
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_33
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v5, 0x0

    if-eqz v1, :cond_54

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlin/text/Regex;

    .line 1208
    move-object v6, p1

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v1, v6, v2, v4, v5}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v1

    if-eqz v1, :cond_33

    .line 1209
    invoke-interface {v1}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_54
    return-object v5
.end method

.method private static final worker$lambda$1(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3

    .line 67
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "ak-engine"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    return-object v0
.end method


# virtual methods
.method public final autoUpdate(Landroid/content/Context;)V
    .registers 4

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/ak/grab/Engine;->worker:Ljava/util/concurrent/ExecutorService;

    .line 175
    new-instance v1, Lcom/ak/grab/Engine$$ExternalSyntheticLambda6;

    invoke-direct {v1, p1}, Lcom/ak/grab/Engine$$ExternalSyntheticLambda6;-><init>(Landroid/content/Context;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final boot(Landroid/content/Context;)V
    .registers 4

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/ak/grab/Engine;->worker:Ljava/util/concurrent/ExecutorService;

    .line 115
    new-instance v1, Lcom/ak/grab/Engine$$ExternalSyntheticLambda4;

    invoke-direct {v1, p1}, Lcom/ak/grab/Engine$$ExternalSyntheticLambda4;-><init>(Landroid/content/Context;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final cancel()V
    .registers 4

    const/4 v0, 0x1

    sput-boolean v0, Lcom/ak/grab/Engine;->canceled:Z

    sget-object v0, Lcom/ak/grab/Engine;->procs:Ljava/util/concurrent/ConcurrentHashMap;

    .line 229
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    const-string v1, "<get-values>(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    .line 1927
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_40

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 229
    :try_start_20
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {}, Lcom/yausername/youtubedl_android/YoutubeDL;->getInstance()Lcom/yausername/youtubedl_android/YoutubeDL;

    move-result-object v2

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2, v1}, Lcom/yausername/youtubedl_android/YoutubeDL;->destroyProcessById(Ljava/lang/String;)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_34
    .catchall {:try_start_20 .. :try_end_34} :catchall_35

    goto :goto_14

    :catchall_35
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_14

    :cond_40
    return-void
.end method

.method public final cancelJob(Ljava/lang/String;)V
    .registers 3

    const-string v0, "jobId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/ak/grab/Engine;->stopped:Ljava/util/Set;

    .line 221
    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    sget-object v0, Lcom/ak/grab/Engine;->procs:Ljava/util/concurrent/ConcurrentHashMap;

    .line 222
    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_15

    return-void

    .line 223
    :cond_15
    :try_start_15
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/ak/grab/Engine;

    invoke-static {}, Lcom/yausername/youtubedl_android/YoutubeDL;->getInstance()Lcom/yausername/youtubedl_android/YoutubeDL;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/yausername/youtubedl_android/YoutubeDL;->destroyProcessById(Ljava/lang/String;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_29
    .catchall {:try_start_15 .. :try_end_29} :catchall_2a

    goto :goto_34

    :catchall_2a
    move-exception p1

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_34
    return-void
.end method

.method public final cancelQueue()V
    .registers 2

    const/4 v0, 0x1

    sput-boolean v0, Lcom/ak/grab/Engine;->queueCanceled:Z

    .line 701
    invoke-virtual {p0}, Lcom/ak/grab/Engine;->cancel()V

    return-void
.end method

.method public final deleteSaved(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 7

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "uri"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 1424
    :try_start_b
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/ak/grab/Engine;

    const-string v1, "content://"

    const/4 v2, 0x2

    const/4 v3, 0x0

    .line 1425
    invoke-static {p2, v1, v0, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    .line 1426
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p1, p2, v3, v3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    if-lez p1, :cond_2a

    const/4 p1, 0x1

    goto :goto_43

    :cond_2a
    move p1, v0

    goto :goto_43

    .line 1428
    :cond_2c
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_37

    return v0

    :cond_37
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 1429
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    move-result p1

    .line 1425
    :goto_43
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 1424
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_4b
    .catchall {:try_start_b .. :try_end_4b} :catchall_4c

    goto :goto_57

    :catchall_4c
    move-exception p1

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 1431
    :goto_57
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_62

    move-object p1, p2

    :cond_62
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1
.end method

.method public final download(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;ZLkotlin/jvm/functions/Function1;)Ljava/lang/String;
    .registers 34
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/lang/String;",
            "Z",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lorg/json/JSONObject;",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    move-object/from16 v3, p2

    move-object/from16 v11, p10

    const-string v0, "ctx"

    move-object/from16 v2, p1

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "rawUrl"

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mode"

    move-object/from16 v4, p3

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "quality"

    move-object/from16 v5, p4

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "audioFormat"

    move-object/from16 v6, p5

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bitrate"

    move-object/from16 v7, p6

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "emit"

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 244
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const/16 v8, 0x24

    invoke-static {v8}, Lkotlin/text/CharsKt;->checkRadix(I)I

    move-result v8

    invoke-static {v0, v1, v8}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    move-result-object v0

    const-string v1, "toString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lkotlin/ranges/IntRange;

    const/16 v8, 0xa

    const/16 v9, 0x63

    invoke-direct {v1, v8, v9}, Lkotlin/ranges/IntRange;-><init>(II)V

    sget-object v8, Lkotlin/random/Random;->Default:Lkotlin/random/Random$Default;

    check-cast v8, Lkotlin/random/Random;

    invoke-static {v1, v8}, Lkotlin/ranges/RangesKt;->random(Lkotlin/ranges/IntRange;Lkotlin/random/Random;)I

    move-result v1

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "j"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 245
    new-instance v0, Lcom/ak/grab/Job;

    move-object/from16 v10, p0

    invoke-direct {v10, v3}, Lcom/ak/grab/Engine;->titleOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v12, v1}, Lcom/ak/grab/Job;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v1, Lcom/ak/grab/Engine;->jobs:Ljava/util/concurrent/ConcurrentHashMap;

    .line 246
    check-cast v1, Ljava/util/Map;

    invoke-interface {v1, v12, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v14, "job"

    .line 247
    invoke-virtual {v0}, Lcom/ak/grab/Job;->getTitle()Ljava/lang/String;

    move-result-object v15

    const-wide/16 v16, 0x0

    const-wide/16 v18, 0x0

    invoke-virtual {v0}, Lcom/ak/grab/Job;->toJson()Lorg/json/JSONObject;

    move-result-object v20

    const/16 v21, 0xc

    const/16 v22, 0x0

    move-object/from16 v13, p0

    invoke-static/range {v13 .. v22}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {v11, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v13, Lcom/ak/grab/Engine;->pool:Ljava/util/concurrent/ExecutorService;

    .line 248
    new-instance v14, Lcom/ak/grab/Engine$$ExternalSyntheticLambda5;

    move-object v0, v14

    move-object v1, v12

    move/from16 v8, p7

    move-object/from16 v9, p8

    move/from16 v10, p9

    invoke-direct/range {v0 .. v11}, Lcom/ak/grab/Engine$$ExternalSyntheticLambda5;-><init>(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;ZLkotlin/jvm/functions/Function1;)V

    invoke-interface {v13, v14}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-object v12
.end method

.method public final downloadQueue(Landroid/content/Context;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLkotlin/jvm/functions/Function1;Ljava/util/Map;)V
    .registers 35
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "ZZ",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lorg/json/JSONObject;",
            "Lkotlin/Unit;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ak/grab/Engine$QueuePick;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v4, p9

    const-string v0, "ctx"

    move-object/from16 v3, p1

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "urls"

    move-object/from16 v2, p2

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mode"

    move-object/from16 v6, p3

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "quality"

    move-object/from16 v7, p4

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "audioFormat"

    move-object/from16 v8, p5

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bitrate"

    move-object/from16 v9, p6

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "emit"

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "picks"

    move-object/from16 v5, p10

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 586
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3f

    return-void

    :cond_3f
    sget-object v0, Lcom/ak/grab/Engine;->livePicks:Ljava/util/concurrent/ConcurrentHashMap;

    .line 587
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 588
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const/16 v10, 0x24

    invoke-static {v10}, Lkotlin/text/CharsKt;->checkRadix(I)I

    move-result v10

    invoke-static {v0, v1, v10}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    move-result-object v0

    const-string v1, "toString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lkotlin/ranges/IntRange;

    const/16 v10, 0xa

    const/16 v11, 0x63

    invoke-direct {v1, v10, v11}, Lkotlin/ranges/IntRange;-><init>(II)V

    sget-object v10, Lkotlin/random/Random;->Default:Lkotlin/random/Random$Default;

    check-cast v10, Lkotlin/random/Random;

    invoke-static {v1, v10}, Lkotlin/ranges/RangesKt;->random(Lkotlin/ranges/IntRange;Lkotlin/random/Random;)I

    move-result v1

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "q"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v0, Lcom/ak/grab/Engine;->jobs:Ljava/util/concurrent/ConcurrentHashMap;

    .line 589
    move-object v10, v0

    check-cast v10, Ljava/util/Map;

    new-instance v11, Lcom/ak/grab/Job;

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, " links"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v1, v12}, Lcom/ak/grab/Job;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v10, v1, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v15, "job"

    .line 590
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    const-wide/16 v17, 0x0

    const-wide/16 v19, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v0, Lcom/ak/grab/Job;

    invoke-virtual {v0}, Lcom/ak/grab/Job;->toJson()Lorg/json/JSONObject;

    move-result-object v21

    const/16 v22, 0xc

    const/16 v23, 0x0

    move-object/from16 v14, p0

    invoke-static/range {v14 .. v23}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {v4, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v12, Lcom/ak/grab/Engine;->pool:Ljava/util/concurrent/ExecutorService;

    .line 591
    new-instance v13, Lcom/ak/grab/Engine$$ExternalSyntheticLambda3;

    move-object v0, v13

    move-object/from16 v2, p2

    move-object/from16 v3, p1

    move-object/from16 v4, p9

    move-object/from16 v5, p10

    move-object/from16 v6, p3

    move-object/from16 v7, p4

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    move/from16 v10, p7

    move/from16 v11, p8

    invoke-direct/range {v0 .. v11}, Lcom/ak/grab/Engine$$ExternalSyntheticLambda3;-><init>(Ljava/lang/String;Ljava/util/List;Landroid/content/Context;Lkotlin/jvm/functions/Function1;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V

    invoke-interface {v12, v13}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final extractAudio(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lorg/json/JSONObject;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "uri"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bitrate"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "emit"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/ak/grab/Engine;->worker:Ljava/util/concurrent/ExecutorService;

    .line 1466
    new-instance v1, Lcom/ak/grab/Engine$$ExternalSyntheticLambda2;

    invoke-direct {v1, p1, p4, p2, p3}, Lcom/ak/grab/Engine$$ExternalSyntheticLambda2;-><init>(Landroid/content/Context;Lkotlin/jvm/functions/Function1;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final ffmpegProbeError()Ljava/lang/String;
    .registers 2

    sget-object v0, Lcom/ak/grab/Engine;->ffProbeError:Ljava/lang/String;

    return-object v0
.end method

.method public final getBusy()Z
    .registers 2

    sget-object v0, Lcom/ak/grab/Engine;->jobs:Ljava/util/concurrent/ConcurrentHashMap;

    .line 87
    check-cast v0, Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public final getError()Ljava/lang/String;
    .registers 2

    sget-object v0, Lcom/ak/grab/Engine;->error:Ljava/lang/String;

    return-object v0
.end method

.method public final getNotify()Lkotlin/jvm/functions/Function1;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function1<",
            "Lorg/json/JSONObject;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/ak/grab/Engine;->notify:Lkotlin/jvm/functions/Function1;

    return-object v0
.end method

.method public final getOnFailed()Lkotlin/jvm/functions/Function1;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/ak/grab/Engine;->onFailed:Lkotlin/jvm/functions/Function1;

    return-object v0
.end method

.method public final getOnSaved()Lkotlin/jvm/functions/Function2;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function2<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/ak/grab/Engine;->onSaved:Lkotlin/jvm/functions/Function2;

    return-object v0
.end method

.method public final getReady()Z
    .registers 2

    sget-boolean v0, Lcom/ak/grab/Engine;->ready:Z

    return v0
.end method

.method public final getSink()Lkotlin/jvm/functions/Function1;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function1<",
            "Lorg/json/JSONObject;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/ak/grab/Engine;->sink:Lkotlin/jvm/functions/Function1;

    return-object v0
.end method

.method public final getUi()Lkotlin/jvm/functions/Function1;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function1<",
            "Lorg/json/JSONObject;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/ak/grab/Engine;->ui:Lkotlin/jvm/functions/Function1;

    return-object v0
.end method

.method public final getUpdating()Z
    .registers 2

    sget-boolean v0, Lcom/ak/grab/Engine;->updating:Z

    return v0
.end method

.method public final getVersion()Ljava/lang/String;
    .registers 2

    sget-object v0, Lcom/ak/grab/Engine;->version:Ljava/lang/String;

    return-object v0
.end method

.method public final declared-synchronized init(Landroid/content/Context;)Z
    .registers 7

    const-string v0, "engine ready, yt-dlp "

    monitor-enter p0

    :try_start_3
    const-string v1, "ctx"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sget-boolean v1, Lcom/ak/grab/Engine;->ready:Z
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_75

    const/4 v2, 0x1

    if-eqz v1, :cond_f

    .line 120
    monitor-exit p0

    return v2

    .line 122
    :cond_f
    :try_start_f
    invoke-static {}, Lcom/yausername/youtubedl_android/YoutubeDL;->getInstance()Lcom/yausername/youtubedl_android/YoutubeDL;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "getApplicationContext(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Lcom/yausername/youtubedl_android/YoutubeDL;->init(Landroid/content/Context;)V

    .line 125
    invoke-static {}, Lcom/yausername/ffmpeg/FFmpeg;->getInstance()Lcom/yausername/ffmpeg/FFmpeg;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "getApplicationContext(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Lcom/yausername/ffmpeg/FFmpeg;->init(Landroid/content/Context;)V
    :try_end_2f
    .catchall {:try_start_f .. :try_end_2f} :catchall_5e

    .line 127
    :try_start_2f
    invoke-static {}, Lcom/yausername/youtubedl_android/YoutubeDL;->getInstance()Lcom/yausername/youtubedl_android/YoutubeDL;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/yausername/youtubedl_android/YoutubeDL;->version(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_42

    const-string p1, "?"
    :try_end_3f
    .catchall {:try_start_2f .. :try_end_3f} :catchall_40

    goto :goto_42

    :catchall_40
    :try_start_40
    const-string p1, "?"

    :cond_42
    :goto_42
    sput-object p1, Lcom/ak/grab/Engine;->version:Ljava/lang/String;

    sput-boolean v2, Lcom/ak/grab/Engine;->ready:Z

    const/4 p1, 0x0

    sput-object p1, Lcom/ak/grab/Engine;->error:Ljava/lang/String;

    const-string p1, "AKEngine"

    sget-object v1, Lcom/ak/grab/Engine;->version:Ljava/lang/String;

    .line 133
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5d
    .catchall {:try_start_40 .. :try_end_5d} :catchall_5e

    goto :goto_73

    :catchall_5e
    move-exception p1

    .line 136
    :try_start_5f
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_69

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_69
    sput-object v0, Lcom/ak/grab/Engine;->error:Ljava/lang/String;

    const-string v0, "AKEngine"

    const-string v1, "engine init failed"

    .line 137
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_72
    .catchall {:try_start_5f .. :try_end_72} :catchall_75

    const/4 v2, 0x0

    .line 121
    :goto_73
    monitor-exit p0

    return v2

    :catchall_75
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final jobsJson()Lorg/json/JSONArray;
    .registers 3

    .line 156
    invoke-virtual {p0}, Lcom/ak/grab/Engine;->summary()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "jobs"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_11

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    :cond_11
    return-object v0
.end method

.method public final listSaved(Landroid/content/Context;)Lorg/json/JSONArray;
    .registers 25

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, "ctx"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1389
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1d

    const/16 v5, 0x28

    const/4 v6, 0x0

    if-lt v0, v4, :cond_93

    .line 1391
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x3

    new-array v0, v0, [Landroid/net/Uri;

    .line 1393
    sget-object v7, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    aput-object v7, v0, v6

    .line 1394
    sget-object v6, Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    const/4 v7, 0x1

    aput-object v6, v0, v7

    const/4 v6, 0x2

    .line 1395
    sget-object v7, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    aput-object v7, v0, v6

    .line 1392
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_35
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_66

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 1397
    :try_start_41
    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v7, v1

    check-cast v7, Lcom/ak/grab/Engine;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v1, v2, v0}, Lcom/ak/grab/Engine;->querySaved(Landroid/content/Context;Landroid/net/Uri;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5a
    .catchall {:try_start_41 .. :try_end_5a} :catchall_5b

    goto :goto_35

    :catchall_5b
    move-exception v0

    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_35

    .line 1399
    :cond_66
    check-cast v4, Ljava/lang/Iterable;

    .line 1977
    new-instance v0, Lcom/ak/grab/Engine$listSaved$$inlined$sortedByDescending$1;

    invoke-direct {v0}, Lcom/ak/grab/Engine$listSaved$$inlined$sortedByDescending$1;-><init>()V

    check-cast v0, Ljava/util/Comparator;

    invoke-static {v4, v0}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 1399
    invoke-static {v0, v5}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 1978
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_7f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_148

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ak/grab/SavedFile;

    .line 1399
    invoke-virtual {v2}, Lcom/ak/grab/SavedFile;->toJson()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v3, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_7f

    .line 1402
    :cond_93
    sget-object v0, Landroid/os/Environment;->DIRECTORY_MOVIES:Ljava/lang/String;

    .line 1403
    sget-object v4, Landroid/os/Environment;->DIRECTORY_MUSIC:Ljava/lang/String;

    .line 1404
    sget-object v7, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    filled-new-array {v0, v4, v7}, [Ljava/lang/String;

    move-result-object v0

    .line 1401
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 1406
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1407
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_aa
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_11b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 1408
    new-instance v8, Ljava/io/File;

    invoke-static {v7}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v7

    const-string v9, "AK Grab"

    invoke-direct {v8, v7, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1409
    invoke-virtual {v8}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v7

    if-eqz v7, :cond_aa

    .line 1980
    array-length v8, v7

    move v9, v6

    :goto_c9
    if-ge v9, v8, :cond_aa

    aget-object v10, v7, v9

    .line 1411
    new-instance v15, Lcom/ak/grab/SavedFile;

    .line 1412
    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    const-string v11, "getName(...)"

    invoke-static {v12, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v10}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v13

    invoke-virtual {v13}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v13

    const-string v14, "toString(...)"

    invoke-static {v13, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v14

    const-string v6, "getAbsolutePath(...)"

    invoke-static {v14, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1413
    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v16

    invoke-virtual {v10}, Ljava/io/File;->lastModified()J

    move-result-wide v18

    sget-object v6, Lcom/ak/grab/History;->INSTANCE:Lcom/ak/grab/History;

    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6, v2, v10}, Lcom/ak/grab/History;->sourceOf(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/16 v20, 0x0

    const/16 v21, 0x40

    const/16 v22, 0x0

    move-object v11, v15

    move-object v10, v15

    move-wide/from16 v15, v16

    move-wide/from16 v17, v18

    move-object/from16 v19, v6

    .line 1411
    invoke-direct/range {v11 .. v22}, Lcom/ak/grab/SavedFile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 1410
    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    const/4 v6, 0x0

    goto :goto_c9

    .line 1418
    :cond_11b
    check-cast v4, Ljava/lang/Iterable;

    .line 1982
    new-instance v0, Lcom/ak/grab/Engine$listSaved$$inlined$sortedByDescending$2;

    invoke-direct {v0}, Lcom/ak/grab/Engine$listSaved$$inlined$sortedByDescending$2;-><init>()V

    check-cast v0, Ljava/util/Comparator;

    invoke-static {v4, v0}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 1418
    invoke-static {v0, v5}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 1983
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_134
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_148

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ak/grab/SavedFile;

    .line 1418
    invoke-virtual {v2}, Lcom/ak/grab/SavedFile;->toJson()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v3, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_134

    :cond_148
    return-object v3
.end method

.method public final listSites(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lorg/json/JSONObject;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "emit"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 670
    new-instance v0, Ljava/lang/Thread;

    .line 696
    new-instance v1, Lcom/ak/grab/Engine$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1, p2}, Lcom/ak/grab/Engine$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V

    .line 670
    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 696
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public final mp3Ready(Landroid/content/Context;)Z
    .registers 3

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1796
    invoke-direct {p0, p1}, Lcom/ak/grab/Engine;->ffmpeg(Landroid/content/Context;)Lcom/ak/grab/Engine$Ffmpeg;

    move-result-object p1

    if-eqz p1, :cond_d

    const/4 p1, 0x1

    goto :goto_e

    :cond_d
    const/4 p1, 0x0

    :goto_e
    return p1
.end method

.method public final mp3Why(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1799
    invoke-direct {p0, p1}, Lcom/ak/grab/Engine;->ffmpeg(Landroid/content/Context;)Lcom/ak/grab/Engine$Ffmpeg;

    sget-object p1, Lcom/ak/grab/Engine;->ffProbeError:Ljava/lang/String;

    if-nez p1, :cond_e

    const-string p1, ""

    :cond_e
    return-object p1
.end method

.method public final probe(Landroid/content/Context;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Z",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lorg/json/JSONObject;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "rawUrl"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "emit"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/ak/grab/Engine;->worker:Ljava/util/concurrent/ExecutorService;

    .line 851
    new-instance v1, Lcom/ak/grab/Engine$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1, p4, p2, p3}, Lcom/ak/grab/Engine$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Lkotlin/jvm/functions/Function1;Ljava/lang/String;Z)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final publish(Landroid/content/Context;Ljava/io/File;)Lcom/ak/grab/SavedFile;
    .registers 28

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    const-string v3, "ctx"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "file"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1315
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "getName(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, v3}, Lcom/ak/grab/Engine;->mimeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x1d

    const-string v7, "getAbsolutePath(...)"

    const-string v8, "toString(...)"

    const/high16 v9, 0x10000

    const/4 v11, 0x0

    if-lt v5, v6, :cond_fa

    .line 1317
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 1318
    new-instance v5, Landroid/content/ContentValues;

    invoke-direct {v5}, Landroid/content/ContentValues;-><init>()V

    const-string v6, "_display_name"

    .line 1319
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v5, v6, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "mime_type"

    .line 1320
    invoke-virtual {v5, v6, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v6, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    .line 1321
    invoke-direct {v6, v3}, Lcom/ak/grab/Engine;->folderFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v12, "relative_path"

    invoke-virtual {v5, v12, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v6, 0x1

    .line 1322
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v12, "is_pending"

    invoke-virtual {v5, v12, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1324
    invoke-direct {v1, v3}, Lcom/ak/grab/Engine;->collectionFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    invoke-virtual {v0, v6, v5}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v6

    if-eqz v6, :cond_db

    .line 1326
    invoke-virtual {v0, v6}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v13

    if-eqz v13, :cond_d3

    check-cast v13, Ljava/io/Closeable;

    :try_start_68
    move-object v14, v13

    check-cast v14, Ljava/io/OutputStream;

    new-instance v15, Ljava/io/FileInputStream;

    .line 1327
    invoke-direct {v15, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    check-cast v15, Ljava/io/Closeable;
    :try_end_72
    .catchall {:try_start_68 .. :try_end_72} :catchall_ca

    :try_start_72
    move-object/from16 v16, v15

    check-cast v16, Ljava/io/FileInputStream;

    move-object/from16 v10, v16

    check-cast v10, Ljava/io/InputStream;

    invoke-static {v10, v14, v9}, Lkotlin/io/ByteStreamsKt;->copyTo(Ljava/io/InputStream;Ljava/io/OutputStream;I)J
    :try_end_7d
    .catchall {:try_start_72 .. :try_end_7d} :catchall_c1

    :try_start_7d
    invoke-static {v15, v11}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_80
    .catchall {:try_start_7d .. :try_end_80} :catchall_ca

    .line 1326
    invoke-static {v13, v11}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 1329
    invoke-virtual {v5}, Landroid/content/ContentValues;->clear()V

    const/4 v9, 0x0

    .line 1330
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v5, v12, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1331
    invoke-virtual {v0, v6, v5, v11, v11}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 1332
    new-instance v0, Lcom/ak/grab/SavedFile;

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-static {v15, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->length()J

    move-result-wide v17

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v19

    const/16 v21, 0x0

    invoke-direct {v1, v3}, Lcom/ak/grab/Engine;->folderFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    const/16 v23, 0x20

    const/16 v24, 0x0

    move-object v13, v0

    move-object/from16 v16, v4

    invoke-direct/range {v13 .. v24}, Lcom/ak/grab/SavedFile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :catchall_c1
    move-exception v0

    move-object v2, v0

    .line 1327
    :try_start_c3
    throw v2
    :try_end_c4
    .catchall {:try_start_c3 .. :try_end_c4} :catchall_c4

    :catchall_c4
    move-exception v0

    move-object v3, v0

    :try_start_c6
    invoke-static {v15, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3
    :try_end_ca
    .catchall {:try_start_c6 .. :try_end_ca} :catchall_ca

    :catchall_ca
    move-exception v0

    move-object v2, v0

    .line 1326
    :try_start_cc
    throw v2
    :try_end_cd
    .catchall {:try_start_cc .. :try_end_cd} :catchall_cd

    :catchall_cd
    move-exception v0

    move-object v3, v0

    invoke-static {v13, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3

    .line 1328
    :cond_d3
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Could not write the file"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1325
    :cond_db
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v1, v3}, Lcom/ak/grab/Engine;->folderFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Could not save into the "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " folder"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1334
    :cond_fa
    new-instance v5, Ljava/io/File;

    const-string v6, "video/"

    const/4 v10, 0x2

    const/4 v12, 0x0

    .line 1336
    invoke-static {v3, v6, v12, v10, v11}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_109

    sget-object v6, Landroid/os/Environment;->DIRECTORY_MOVIES:Ljava/lang/String;

    goto :goto_116

    :cond_109
    const-string v6, "audio/"

    .line 1337
    invoke-static {v3, v6, v12, v10, v11}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_114

    sget-object v6, Landroid/os/Environment;->DIRECTORY_MUSIC:Ljava/lang/String;

    goto :goto_116

    .line 1338
    :cond_114
    sget-object v6, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    .line 1335
    :goto_116
    invoke-static {v6}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v6

    const-string v10, "AK Grab"

    .line 1334
    invoke-direct {v5, v6, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1342
    invoke-virtual {v5}, Ljava/io/File;->mkdirs()Z

    .line 1343
    new-instance v6, Ljava/io/File;

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v6, v5, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v5, Ljava/io/FileInputStream;

    .line 1344
    invoke-direct {v5, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    check-cast v5, Ljava/io/Closeable;

    :try_start_132
    move-object v2, v5

    check-cast v2, Ljava/io/FileInputStream;

    .line 1920
    new-instance v10, Ljava/io/FileOutputStream;

    .line 1344
    invoke-direct {v10, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    check-cast v10, Ljava/io/Closeable;
    :try_end_13c
    .catchall {:try_start_132 .. :try_end_13c} :catchall_196

    :try_start_13c
    move-object v12, v10

    check-cast v12, Ljava/io/FileOutputStream;

    check-cast v2, Ljava/io/InputStream;

    check-cast v12, Ljava/io/OutputStream;

    invoke-static {v2, v12, v9}, Lkotlin/io/ByteStreamsKt;->copyTo(Ljava/io/InputStream;Ljava/io/OutputStream;I)J
    :try_end_146
    .catchall {:try_start_13c .. :try_end_146} :catchall_18d

    :try_start_146
    invoke-static {v10, v11}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_149
    .catchall {:try_start_146 .. :try_end_149} :catchall_196

    invoke-static {v5, v11}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 1345
    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v2, v5, v11}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V

    .line 1346
    new-instance v0, Lcom/ak/grab/SavedFile;

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v6}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v15

    invoke-static {v15, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v16

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v18

    const/16 v20, 0x0

    invoke-direct {v1, v3}, Lcom/ak/grab/Engine;->folderFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    const/16 v22, 0x20

    const/16 v23, 0x0

    move-object v12, v0

    invoke-direct/range {v12 .. v23}, Lcom/ak/grab/SavedFile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :catchall_18d
    move-exception v0

    move-object v2, v0

    .line 1344
    :try_start_18f
    throw v2
    :try_end_190
    .catchall {:try_start_18f .. :try_end_190} :catchall_190

    :catchall_190
    move-exception v0

    move-object v3, v0

    :try_start_192
    invoke-static {v10, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3
    :try_end_196
    .catchall {:try_start_192 .. :try_end_196} :catchall_196

    :catchall_196
    move-exception v0

    move-object v2, v0

    :try_start_198
    throw v2
    :try_end_199
    .catchall {:try_start_198 .. :try_end_199} :catchall_199

    :catchall_199
    move-exception v0

    move-object v3, v0

    invoke-static {v5, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3
.end method

.method public final resumeIfPending(Landroid/content/Context;)V
    .registers 12

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 209
    sget-object v0, Lcom/ak/grab/JobStore;->INSTANCE:Lcom/ak/grab/JobStore;

    invoke-virtual {v0, p1}, Lcom/ak/grab/JobStore;->loadAll(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 210
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_12

    return-void

    .line 211
    :cond_12
    check-cast v0, Ljava/lang/Iterable;

    .line 1925
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_18
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_35

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/json/JSONObject;

    .line 211
    sget-object v2, Lcom/ak/grab/JobStore;->INSTANCE:Lcom/ak/grab/JobStore;

    const-string v3, "jobId"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "optString(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, p1, v1}, Lcom/ak/grab/JobStore;->remove(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_18

    :cond_35
    sget-object p1, Lcom/ak/grab/Engine;->ui:Lkotlin/jvm/functions/Function1;

    if-eqz p1, :cond_4d

    const-string v1, "notice"

    const-string v2, "A download was interrupted last time. Paste the link and tap Download to start it again."

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x1c

    const/4 v9, 0x0

    move-object v0, p0

    .line 213
    invoke-static/range {v0 .. v9}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 212
    invoke-interface {p1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4d
    return-void
.end method

.method public final setNotify(Lkotlin/jvm/functions/Function1;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lorg/json/JSONObject;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    sput-object p1, Lcom/ak/grab/Engine;->notify:Lkotlin/jvm/functions/Function1;

    return-void
.end method

.method public final setOnFailed(Lkotlin/jvm/functions/Function1;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    sput-object p1, Lcom/ak/grab/Engine;->onFailed:Lkotlin/jvm/functions/Function1;

    return-void
.end method

.method public final setOnSaved(Lkotlin/jvm/functions/Function2;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Ljava/lang/String;",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    sput-object p1, Lcom/ak/grab/Engine;->onSaved:Lkotlin/jvm/functions/Function2;

    return-void
.end method

.method public final setQueuePick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    const-string v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "quality"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "formatId"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mode"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/ak/grab/Engine;->livePicks:Ljava/util/concurrent/ConcurrentHashMap;

    .line 571
    check-cast v0, Ljava/util/Map;

    check-cast p3, Ljava/lang/CharSequence;

    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_21

    const/4 p3, 0x0

    :cond_21
    check-cast p3, Ljava/lang/String;

    check-cast p4, Ljava/lang/CharSequence;

    invoke-interface {p4}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_2d

    const-string p4, "video"

    :cond_2d
    check-cast p4, Ljava/lang/String;

    new-instance v1, Lcom/ak/grab/Engine$QueuePick;

    invoke-direct {v1, p2, p3, p4}, Lcom/ak/grab/Engine$QueuePick;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final setSink(Lkotlin/jvm/functions/Function1;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lorg/json/JSONObject;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    sput-object p1, Lcom/ak/grab/Engine;->sink:Lkotlin/jvm/functions/Function1;

    return-void
.end method

.method public final setUi(Lkotlin/jvm/functions/Function1;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lorg/json/JSONObject;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    sput-object p1, Lcom/ak/grab/Engine;->ui:Lkotlin/jvm/functions/Function1;

    return-void
.end method

.method public final streamUrl(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lorg/json/JSONObject;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "rawUrl"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "formatId"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "emit"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/ak/grab/Engine;->worker:Ljava/util/concurrent/ExecutorService;

    .line 804
    new-instance v1, Lcom/ak/grab/Engine$$ExternalSyntheticLambda7;

    invoke-direct {v1, p1, p4, p2, p3}, Lcom/ak/grab/Engine$$ExternalSyntheticLambda7;-><init>(Landroid/content/Context;Lkotlin/jvm/functions/Function1;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final summary()Lorg/json/JSONObject;
    .registers 9

    sget-object v0, Lcom/ak/grab/Engine;->jobs:Ljava/util/concurrent/ConcurrentHashMap;

    .line 144
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    const-string v1, "<get-values>(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    .line 145
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 146
    move-object v2, v0

    check-cast v2, Ljava/lang/Iterable;

    .line 1918
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_31

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/ak/grab/Job;

    .line 146
    invoke-virtual {v4}, Lcom/ak/grab/Job;->toJson()Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_1d

    .line 147
    :cond_31
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_3a

    move v5, v4

    goto :goto_56

    :cond_3a
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v5, v4

    :goto_3f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_51

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/ak/grab/Job;

    invoke-virtual {v6}, Lcom/ak/grab/Job;->getPct()I

    move-result v6

    add-int/2addr v5, v6

    goto :goto_3f

    :cond_51
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    div-int/2addr v5, v3

    .line 148
    :goto_56
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 1921
    instance-of v6, v2, Ljava/util/Collection;

    if-eqz v6, :cond_69

    move-object v6, v2

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_69

    goto :goto_8d

    .line 1923
    :cond_69
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_6d
    :goto_6d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_8d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/ak/grab/Job;

    .line 149
    invoke-virtual {v6}, Lcom/ak/grab/Job;->getState()Ljava/lang/String;

    move-result-object v6

    const-string v7, "running"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6d

    add-int/lit8 v4, v4, 0x1

    if-gez v4, :cond_6d

    .line 1923
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwCountOverflow()V

    goto :goto_6d

    :cond_8d
    :goto_8d
    const-string v2, "active"

    .line 149
    invoke-virtual {v3, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "total"

    .line 150
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {v3, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "pct"

    .line 151
    invoke-virtual {v3, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "jobs"

    .line 152
    invoke-virtual {v3, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v3
.end method

.method public final update(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lorg/json/JSONObject;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "emit"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/ak/grab/Engine;->worker:Ljava/util/concurrent/ExecutorService;

    .line 1434
    new-instance v1, Lcom/ak/grab/Engine$$ExternalSyntheticLambda11;

    invoke-direct {v1, p1, p2}, Lcom/ak/grab/Engine$$ExternalSyntheticLambda11;-><init>(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
