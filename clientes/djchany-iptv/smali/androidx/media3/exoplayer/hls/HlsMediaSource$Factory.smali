.class public final Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ln0/z;


# instance fields
.field public final a:Lh/M;

.field public b:Lh0/c;

.field public c:LB2/a;

.field public d:Z

.field public final e:Lf1/d;

.field public final f:Li0/a;

.field public final g:Lf1/d;

.field public final h:LE/d;

.field public final i:Lf1/d;

.field public final j:Z

.field public final k:I

.field public final l:J


# direct methods
.method public constructor <init>(La0/g;)V
    .locals 2

    .line 1
    new-instance v0, Lh/M;

    .line 2
    .line 3
    invoke-direct {v0, p1}, Lh/M;-><init>(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->a:Lh/M;

    .line 10
    .line 11
    new-instance p1, LE/d;

    .line 12
    .line 13
    const/16 v0, 0x1c

    .line 14
    .line 15
    invoke-direct {p1, v0}, LE/d;-><init>(I)V

    .line 16
    .line 17
    .line 18
    iput-object p1, p0, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->h:LE/d;

    .line 19
    .line 20
    new-instance p1, Lf1/d;

    .line 21
    .line 22
    const/4 v0, 0x6

    .line 23
    invoke-direct {p1, v0}, Lf1/d;-><init>(I)V

    .line 24
    .line 25
    .line 26
    iput-object p1, p0, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->e:Lf1/d;

    .line 27
    .line 28
    sget-object p1, Li0/d;->u:Li0/a;

    .line 29
    .line 30
    iput-object p1, p0, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->f:Li0/a;

    .line 31
    .line 32
    new-instance p1, Lf1/d;

    .line 33
    .line 34
    const/16 v0, 0xf

    .line 35
    .line 36
    invoke-direct {p1, v0}, Lf1/d;-><init>(I)V

    .line 37
    .line 38
    .line 39
    iput-object p1, p0, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->i:Lf1/d;

    .line 40
    .line 41
    new-instance p1, Lf1/d;

    .line 42
    .line 43
    const/16 v0, 0xa

    .line 44
    .line 45
    invoke-direct {p1, v0}, Lf1/d;-><init>(I)V

    .line 46
    .line 47
    .line 48
    iput-object p1, p0, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->g:Lf1/d;

    .line 49
    .line 50
    const/4 p1, 0x1

    .line 51
    iput p1, p0, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->k:I

    .line 52
    .line 53
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 54
    .line 55
    .line 56
    .line 57
    .line 58
    iput-wide v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->l:J

    .line 59
    .line 60
    iput-boolean p1, p0, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->j:Z

    .line 61
    .line 62
    iput-boolean p1, p0, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->d:Z

    .line 63
    .line 64
    return-void
.end method


# virtual methods
.method public final a(Z)Ln0/z;
    .locals 0

    .line 1
    iput-boolean p1, p0, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->d:Z

    .line 2
    .line 3
    return-object p0
.end method

.method public final b(LB2/a;)Ln0/z;
    .locals 0

    .line 1
    iput-object p1, p0, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->c:LB2/a;

    .line 2
    .line 3
    return-object p0
.end method

.method public final c(LV/z;)Ln0/a;
    .locals 14

    .line 1
    iget-object v0, p1, LV/z;->b:LV/w;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->b:Lh0/c;

    .line 7
    .line 8
    if-nez v0, :cond_0

    .line 9
    .line 10
    new-instance v0, Lh0/c;

    .line 11
    .line 12
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 13
    .line 14
    .line 15
    new-instance v1, LB2/a;

    .line 16
    .line 17
    const/16 v2, 0x10

    .line 18
    .line 19
    invoke-direct {v1, v2}, LB2/a;-><init>(I)V

    .line 20
    .line 21
    .line 22
    iput-object v1, v0, Lh0/c;->a:LB2/a;

    .line 23
    .line 24
    iput-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->b:Lh0/c;

    .line 25
    .line 26
    :cond_0
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->c:LB2/a;

    .line 27
    .line 28
    if-eqz v0, :cond_1

    .line 29
    .line 30
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->b:Lh0/c;

    .line 31
    .line 32
    iput-object v0, v1, Lh0/c;->a:LB2/a;

    .line 33
    .line 34
    :cond_1
    iget-object v5, p0, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->b:Lh0/c;

    .line 35
    .line 36
    iget-boolean v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->d:Z

    .line 37
    .line 38
    iput-boolean v0, v5, Lh0/c;->b:Z

    .line 39
    .line 40
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->e:Lf1/d;

    .line 41
    .line 42
    iget-object v1, p1, LV/z;->b:LV/w;

    .line 43
    .line 44
    iget-object v1, v1, LV/w;->c:Ljava/util/List;

    .line 45
    .line 46
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    .line 47
    .line 48
    .line 49
    move-result v2

    .line 50
    if-nez v2, :cond_2

    .line 51
    .line 52
    new-instance v2, LB/c;

    .line 53
    .line 54
    const/16 v3, 0x16

    .line 55
    .line 56
    invoke-direct {v2, v0, v3, v1}, LB/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 57
    .line 58
    .line 59
    move-object v0, v2

    .line 60
    :cond_2
    new-instance v1, Lh0/l;

    .line 61
    .line 62
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->h:LE/d;

    .line 63
    .line 64
    invoke-virtual {v2, p1}, LE/d;->z(LV/z;)Lg0/g;

    .line 65
    .line 66
    .line 67
    move-result-object v7

    .line 68
    iget-object v8, p0, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->i:Lf1/d;

    .line 69
    .line 70
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->f:Li0/a;

    .line 71
    .line 72
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 73
    .line 74
    .line 75
    new-instance v9, Li0/d;

    .line 76
    .line 77
    iget-object v4, p0, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->a:Lh/M;

    .line 78
    .line 79
    invoke-direct {v9, v4, v8, v0}, Li0/d;-><init>(Lh/M;Lf1/d;Li0/q;)V

    .line 80
    .line 81
    .line 82
    iget v13, p0, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->k:I

    .line 83
    .line 84
    iget-object v6, p0, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->g:Lf1/d;

    .line 85
    .line 86
    iget-wide v10, p0, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->l:J

    .line 87
    .line 88
    iget-boolean v12, p0, Landroidx/media3/exoplayer/hls/HlsMediaSource$Factory;->j:Z

    .line 89
    .line 90
    move-object v2, v1

    .line 91
    move-object v3, p1

    .line 92
    invoke-direct/range {v2 .. v13}, Lh0/l;-><init>(LV/z;Lh/M;Lh0/c;Lf1/d;Lg0/g;Lf1/d;Li0/d;JZI)V

    .line 93
    .line 94
    .line 95
    return-object v1
.end method
