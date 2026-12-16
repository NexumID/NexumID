.class public final Lf0/A;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final j0:Ljava/lang/Object;

.field public static k0:Ljava/util/concurrent/ScheduledExecutorService;

.field public static l0:I


# instance fields
.field public A:Lf0/v;

.field public B:Lf0/v;

.field public C:LV/I;

.field public D:Z

.field public E:Ljava/nio/ByteBuffer;

.field public F:I

.field public G:J

.field public H:J

.field public I:J

.field public J:J

.field public K:I

.field public L:Z

.field public M:Z

.field public N:J

.field public O:F

.field public P:Ljava/nio/ByteBuffer;

.field public Q:I

.field public R:Ljava/nio/ByteBuffer;

.field public S:Z

.field public T:Z

.field public U:Z

.field public V:Z

.field public W:Z

.field public X:I

.field public Y:LV/d;

.field public Z:LE/d;

.field public final a:Lh/l;

.field public a0:Z

.field public final b:LE/o;

.field public b0:J

.field public final c:Lf0/r;

.field public c0:J

.field public final d:Lf0/G;

.field public d0:Z

.field public final e:LG1/Y;

.field public e0:Z

.field public final f:LG1/Y;

.field public f0:Landroid/os/Looper;

.field public final g:Lf0/q;

.field public g0:J

.field public final h:Ljava/util/ArrayDeque;

.field public h0:J

.field public final i:Z

.field public i0:Landroid/os/Handler;

.field public j:I

.field public k:LE/o;

.field public final l:Lf0/x;

.field public final m:Lf0/x;

.field public final n:Lf0/B;

.field public final o:LB/c;

.field public final p:Lf0/B;

.field public q:Le0/l;

.field public r:LE/d;

.field public s:Lf0/u;

.field public t:Lf0/u;

.field public u:LW/a;

.field public v:Landroid/media/AudioTrack;

.field public w:Lf0/b;

.field public x:Lf0/e;

.field public y:LE/o;

.field public z:LV/c;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Ljava/lang/Object;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lf0/A;->j0:Ljava/lang/Object;

    .line 7
    .line 8
    return-void
.end method

.method public constructor <init>(Lf0/t;)V
    .locals 9

    .line 1
    const/4 v0, 0x3

    .line 2
    const/4 v1, 0x0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v2, p1, Lf0/t;->b:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v2, Lh/l;

    .line 9
    .line 10
    iput-object v2, p0, Lf0/A;->a:Lh/l;

    .line 11
    .line 12
    sget-object v3, LV/c;->b:LV/c;

    .line 13
    .line 14
    iput-object v3, p0, Lf0/A;->z:LV/c;

    .line 15
    .line 16
    sget-object v4, Lf0/b;->c:Lf0/b;

    .line 17
    .line 18
    sget v4, LY/x;->a:I

    .line 19
    .line 20
    const/4 v4, 0x0

    .line 21
    invoke-static {v2, v3, v4}, Lf0/b;->b(Landroid/content/Context;LV/c;LE/d;)Lf0/b;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    iput-object v2, p0, Lf0/A;->w:Lf0/b;

    .line 26
    .line 27
    iget-object v2, p1, Lf0/t;->c:Ljava/lang/Object;

    .line 28
    .line 29
    check-cast v2, LE/o;

    .line 30
    .line 31
    iput-object v2, p0, Lf0/A;->b:LE/o;

    .line 32
    .line 33
    sget v2, LY/x;->a:I

    .line 34
    .line 35
    iput-boolean v1, p0, Lf0/A;->i:Z

    .line 36
    .line 37
    iput v1, p0, Lf0/A;->j:I

    .line 38
    .line 39
    iget-object v2, p1, Lf0/t;->d:Ljava/lang/Object;

    .line 40
    .line 41
    check-cast v2, Lf0/B;

    .line 42
    .line 43
    iput-object v2, p0, Lf0/A;->n:Lf0/B;

    .line 44
    .line 45
    iget-object v2, p1, Lf0/t;->f:Ljava/lang/Object;

    .line 46
    .line 47
    check-cast v2, LB/c;

    .line 48
    .line 49
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 50
    .line 51
    .line 52
    iput-object v2, p0, Lf0/A;->o:LB/c;

    .line 53
    .line 54
    new-instance v2, Lf0/q;

    .line 55
    .line 56
    new-instance v3, LE/d;

    .line 57
    .line 58
    const/16 v4, 0x19

    .line 59
    .line 60
    invoke-direct {v3, v4, p0}, LE/d;-><init>(ILjava/lang/Object;)V

    .line 61
    .line 62
    .line 63
    invoke-direct {v2, v3}, Lf0/q;-><init>(LE/d;)V

    .line 64
    .line 65
    .line 66
    iput-object v2, p0, Lf0/A;->g:Lf0/q;

    .line 67
    .line 68
    new-instance v2, Lf0/r;

    .line 69
    .line 70
    invoke-direct {v2}, LW/e;-><init>()V

    .line 71
    .line 72
    .line 73
    iput-object v2, p0, Lf0/A;->c:Lf0/r;

    .line 74
    .line 75
    new-instance v3, Lf0/G;

    .line 76
    .line 77
    invoke-direct {v3}, LW/e;-><init>()V

    .line 78
    .line 79
    .line 80
    sget-object v4, LY/x;->f:[B

    .line 81
    .line 82
    iput-object v4, v3, Lf0/G;->m:[B

    .line 83
    .line 84
    iput-object v3, p0, Lf0/A;->d:Lf0/G;

    .line 85
    .line 86
    new-instance v4, LW/h;

    .line 87
    .line 88
    invoke-direct {v4}, LW/e;-><init>()V

    .line 89
    .line 90
    .line 91
    sget-object v5, LG1/G;->h:LG1/E;

    .line 92
    .line 93
    new-array v5, v0, [Ljava/lang/Object;

    .line 94
    .line 95
    aput-object v4, v5, v1

    .line 96
    .line 97
    const/4 v4, 0x1

    .line 98
    aput-object v2, v5, v4

    .line 99
    .line 100
    const/4 v2, 0x2

    .line 101
    aput-object v3, v5, v2

    .line 102
    .line 103
    invoke-static {v0, v5}, LG1/q;->b(I[Ljava/lang/Object;)V

    .line 104
    .line 105
    .line 106
    invoke-static {v0, v5}, LG1/G;->g(I[Ljava/lang/Object;)LG1/Y;

    .line 107
    .line 108
    .line 109
    move-result-object v0

    .line 110
    iput-object v0, p0, Lf0/A;->e:LG1/Y;

    .line 111
    .line 112
    new-instance v0, Lf0/F;

    .line 113
    .line 114
    invoke-direct {v0}, LW/e;-><init>()V

    .line 115
    .line 116
    .line 117
    invoke-static {v0}, LG1/G;->o(Ljava/lang/Object;)LG1/Y;

    .line 118
    .line 119
    .line 120
    move-result-object v0

    .line 121
    iput-object v0, p0, Lf0/A;->f:LG1/Y;

    .line 122
    .line 123
    const/high16 v0, 0x3f800000    # 1.0f

    .line 124
    .line 125
    iput v0, p0, Lf0/A;->O:F

    .line 126
    .line 127
    iput v1, p0, Lf0/A;->X:I

    .line 128
    .line 129
    new-instance v0, LV/d;

    .line 130
    .line 131
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 132
    .line 133
    .line 134
    iput-object v0, p0, Lf0/A;->Y:LV/d;

    .line 135
    .line 136
    new-instance v0, Lf0/v;

    .line 137
    .line 138
    sget-object v8, LV/I;->d:LV/I;

    .line 139
    .line 140
    const-wide/16 v4, 0x0

    .line 141
    .line 142
    const-wide/16 v6, 0x0

    .line 143
    .line 144
    move-object v2, v0

    .line 145
    move-object v3, v8

    .line 146
    invoke-direct/range {v2 .. v7}, Lf0/v;-><init>(LV/I;JJ)V

    .line 147
    .line 148
    .line 149
    iput-object v0, p0, Lf0/A;->B:Lf0/v;

    .line 150
    .line 151
    iput-object v8, p0, Lf0/A;->C:LV/I;

    .line 152
    .line 153
    iput-boolean v1, p0, Lf0/A;->D:Z

    .line 154
    .line 155
    new-instance v0, Ljava/util/ArrayDeque;

    .line 156
    .line 157
    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    .line 158
    .line 159
    .line 160
    iput-object v0, p0, Lf0/A;->h:Ljava/util/ArrayDeque;

    .line 161
    .line 162
    new-instance v0, Lf0/x;

    .line 163
    .line 164
    invoke-direct {v0}, Lf0/x;-><init>()V

    .line 165
    .line 166
    .line 167
    iput-object v0, p0, Lf0/A;->l:Lf0/x;

    .line 168
    .line 169
    new-instance v0, Lf0/x;

    .line 170
    .line 171
    invoke-direct {v0}, Lf0/x;-><init>()V

    .line 172
    .line 173
    .line 174
    iput-object v0, p0, Lf0/A;->m:Lf0/x;

    .line 175
    .line 176
    iget-object p1, p1, Lf0/t;->e:Ljava/lang/Object;

    .line 177
    .line 178
    check-cast p1, Lf0/B;

    .line 179
    .line 180
    iput-object p1, p0, Lf0/A;->p:Lf0/B;

    .line 181
    .line 182
    return-void
.end method

.method public static p(Landroid/media/AudioTrack;)Z
    .locals 2

    .line 1
    sget v0, LY/x;->a:I

    .line 2
    .line 3
    const/16 v1, 0x1d

    .line 4
    .line 5
    if-lt v0, v1, :cond_0

    .line 6
    .line 7
    invoke-static {p0}, LE/l0;->v(Landroid/media/AudioTrack;)Z

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    if-eqz p0, :cond_0

    .line 12
    .line 13
    const/4 p0, 0x1

    .line 14
    goto :goto_0

    .line 15
    :cond_0
    const/4 p0, 0x0

    .line 16
    :goto_0
    return p0
.end method


# virtual methods
.method public final a(J)V
    .locals 8

    .line 1
    invoke-virtual {p0}, Lf0/A;->x()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    iget-object v1, p0, Lf0/A;->b:LE/o;

    .line 6
    .line 7
    if-nez v0, :cond_3

    .line 8
    .line 9
    iget-boolean v0, p0, Lf0/A;->a0:Z

    .line 10
    .line 11
    if-nez v0, :cond_1

    .line 12
    .line 13
    iget-object v0, p0, Lf0/A;->t:Lf0/u;

    .line 14
    .line 15
    iget v2, v0, Lf0/u;->c:I

    .line 16
    .line 17
    if-nez v2, :cond_1

    .line 18
    .line 19
    iget-object v0, v0, Lf0/u;->a:LV/o;

    .line 20
    .line 21
    iget v0, v0, LV/o;->E:I

    .line 22
    .line 23
    iget-object v0, p0, Lf0/A;->C:LV/I;

    .line 24
    .line 25
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 26
    .line 27
    .line 28
    iget v2, v0, LV/I;->a:F

    .line 29
    .line 30
    iget-object v3, v1, LE/o;->i:Ljava/lang/Object;

    .line 31
    .line 32
    check-cast v3, LW/g;

    .line 33
    .line 34
    iget v4, v3, LW/g;->c:F

    .line 35
    .line 36
    const/4 v5, 0x1

    .line 37
    cmpl-float v4, v4, v2

    .line 38
    .line 39
    if-eqz v4, :cond_0

    .line 40
    .line 41
    iput v2, v3, LW/g;->c:F

    .line 42
    .line 43
    iput-boolean v5, v3, LW/g;->i:Z

    .line 44
    .line 45
    :cond_0
    iget v2, v3, LW/g;->d:F

    .line 46
    .line 47
    iget v4, v0, LV/I;->b:F

    .line 48
    .line 49
    cmpl-float v2, v2, v4

    .line 50
    .line 51
    if-eqz v2, :cond_2

    .line 52
    .line 53
    iput v4, v3, LW/g;->d:F

    .line 54
    .line 55
    iput-boolean v5, v3, LW/g;->i:Z

    .line 56
    .line 57
    goto :goto_0

    .line 58
    :cond_1
    sget-object v0, LV/I;->d:LV/I;

    .line 59
    .line 60
    :cond_2
    :goto_0
    iput-object v0, p0, Lf0/A;->C:LV/I;

    .line 61
    .line 62
    :goto_1
    move-object v3, v0

    .line 63
    goto :goto_2

    .line 64
    :cond_3
    sget-object v0, LV/I;->d:LV/I;

    .line 65
    .line 66
    goto :goto_1

    .line 67
    :goto_2
    iget-boolean v0, p0, Lf0/A;->a0:Z

    .line 68
    .line 69
    if-nez v0, :cond_4

    .line 70
    .line 71
    iget-object v0, p0, Lf0/A;->t:Lf0/u;

    .line 72
    .line 73
    iget v2, v0, Lf0/u;->c:I

    .line 74
    .line 75
    if-nez v2, :cond_4

    .line 76
    .line 77
    iget-object v0, v0, Lf0/u;->a:LV/o;

    .line 78
    .line 79
    iget v0, v0, LV/o;->E:I

    .line 80
    .line 81
    iget-boolean v0, p0, Lf0/A;->D:Z

    .line 82
    .line 83
    iget-object v1, v1, LE/o;->h:Ljava/lang/Object;

    .line 84
    .line 85
    check-cast v1, Lf0/E;

    .line 86
    .line 87
    iput-boolean v0, v1, Lf0/E;->o:Z

    .line 88
    .line 89
    goto :goto_3

    .line 90
    :cond_4
    const/4 v0, 0x0

    .line 91
    :goto_3
    iput-boolean v0, p0, Lf0/A;->D:Z

    .line 92
    .line 93
    iget-object v0, p0, Lf0/A;->h:Ljava/util/ArrayDeque;

    .line 94
    .line 95
    new-instance v1, Lf0/v;

    .line 96
    .line 97
    const-wide/16 v4, 0x0

    .line 98
    .line 99
    invoke-static {v4, v5, p1, p2}, Ljava/lang/Math;->max(JJ)J

    .line 100
    .line 101
    .line 102
    move-result-wide v4

    .line 103
    iget-object p1, p0, Lf0/A;->t:Lf0/u;

    .line 104
    .line 105
    invoke-virtual {p0}, Lf0/A;->k()J

    .line 106
    .line 107
    .line 108
    move-result-wide v6

    .line 109
    iget p1, p1, Lf0/u;->e:I

    .line 110
    .line 111
    invoke-static {p1, v6, v7}, LY/x;->P(IJ)J

    .line 112
    .line 113
    .line 114
    move-result-wide v6

    .line 115
    move-object v2, v1

    .line 116
    invoke-direct/range {v2 .. v7}, Lf0/v;-><init>(LV/I;JJ)V

    .line 117
    .line 118
    .line 119
    invoke-virtual {v0, v1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 120
    .line 121
    .line 122
    iget-object p1, p0, Lf0/A;->t:Lf0/u;

    .line 123
    .line 124
    iget-object p1, p1, Lf0/u;->i:LW/a;

    .line 125
    .line 126
    iput-object p1, p0, Lf0/A;->u:LW/a;

    .line 127
    .line 128
    invoke-virtual {p1}, LW/a;->b()V

    .line 129
    .line 130
    .line 131
    iget-object p1, p0, Lf0/A;->r:LE/d;

    .line 132
    .line 133
    if-eqz p1, :cond_5

    .line 134
    .line 135
    iget-boolean p2, p0, Lf0/A;->D:Z

    .line 136
    .line 137
    iget-object p1, p1, LE/d;->h:Ljava/lang/Object;

    .line 138
    .line 139
    check-cast p1, Lf0/C;

    .line 140
    .line 141
    iget-object p1, p1, Lf0/C;->K0:Lf0/i;

    .line 142
    .line 143
    iget-object v0, p1, Lf0/i;->b:Landroid/os/Handler;

    .line 144
    .line 145
    if-eqz v0, :cond_5

    .line 146
    .line 147
    new-instance v1, Lf0/h;

    .line 148
    .line 149
    invoke-direct {v1, p1, p2}, Lf0/h;-><init>(Lf0/i;Z)V

    .line 150
    .line 151
    .line 152
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 153
    .line 154
    .line 155
    :cond_5
    return-void
.end method

.method public final b(Lf0/j;LV/c;ILV/o;)Landroid/media/AudioTrack;
    .locals 8

    .line 1
    :try_start_0
    iget-object v0, p0, Lf0/A;->p:Lf0/B;

    .line 2
    .line 3
    invoke-virtual {v0, p1, p2, p3}, Lf0/B;->a(Lf0/j;LV/c;I)Landroid/media/AudioTrack;

    .line 4
    .line 5
    .line 6
    move-result-object p2
    :try_end_0
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1

    .line 7
    invoke-virtual {p2}, Landroid/media/AudioTrack;->getState()I

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    const/4 p3, 0x1

    .line 12
    if-ne v1, p3, :cond_0

    .line 13
    .line 14
    return-object p2

    .line 15
    :cond_0
    :try_start_1
    invoke-virtual {p2}, Landroid/media/AudioTrack;->release()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 16
    .line 17
    .line 18
    :catch_0
    new-instance p2, Lf0/l;

    .line 19
    .line 20
    iget v3, p1, Lf0/j;->e:I

    .line 21
    .line 22
    iget v4, p1, Lf0/j;->b:I

    .line 23
    .line 24
    iget v2, p1, Lf0/j;->c:I

    .line 25
    .line 26
    iget-boolean v6, p1, Lf0/j;->d:Z

    .line 27
    .line 28
    const/4 v7, 0x0

    .line 29
    move-object v0, p2

    .line 30
    move-object v5, p4

    .line 31
    invoke-direct/range {v0 .. v7}, Lf0/l;-><init>(IIIILV/o;ZLjava/lang/RuntimeException;)V

    .line 32
    .line 33
    .line 34
    throw p2

    .line 35
    :goto_0
    move-object v7, p2

    .line 36
    goto :goto_1

    .line 37
    :catch_1
    move-exception p2

    .line 38
    goto :goto_0

    .line 39
    :catch_2
    move-exception p2

    .line 40
    goto :goto_0

    .line 41
    :goto_1
    new-instance p2, Lf0/l;

    .line 42
    .line 43
    const/4 v1, 0x0

    .line 44
    iget v3, p1, Lf0/j;->e:I

    .line 45
    .line 46
    iget v2, p1, Lf0/j;->c:I

    .line 47
    .line 48
    iget v4, p1, Lf0/j;->b:I

    .line 49
    .line 50
    iget-boolean v6, p1, Lf0/j;->d:Z

    .line 51
    .line 52
    move-object v0, p2

    .line 53
    move-object v5, p4

    .line 54
    invoke-direct/range {v0 .. v7}, Lf0/l;-><init>(IIIILV/o;ZLjava/lang/RuntimeException;)V

    .line 55
    .line 56
    .line 57
    throw p2
.end method

.method public final c(Lf0/u;)Landroid/media/AudioTrack;
    .locals 3

    .line 1
    :try_start_0
    invoke-virtual {p1}, Lf0/u;->a()Lf0/j;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v1, p0, Lf0/A;->z:LV/c;

    .line 6
    .line 7
    iget v2, p0, Lf0/A;->X:I

    .line 8
    .line 9
    iget-object p1, p1, Lf0/u;->a:LV/o;

    .line 10
    .line 11
    invoke-virtual {p0, v0, v1, v2, p1}, Lf0/A;->b(Lf0/j;LV/c;ILV/o;)Landroid/media/AudioTrack;

    .line 12
    .line 13
    .line 14
    move-result-object p1
    :try_end_0
    .catch Lf0/l; {:try_start_0 .. :try_end_0} :catch_0

    .line 15
    return-object p1

    .line 16
    :catch_0
    move-exception p1

    .line 17
    iget-object v0, p0, Lf0/A;->r:LE/d;

    .line 18
    .line 19
    if-eqz v0, :cond_0

    .line 20
    .line 21
    invoke-virtual {v0, p1}, LE/d;->I(Ljava/lang/Exception;)V

    .line 22
    .line 23
    .line 24
    :cond_0
    throw p1
.end method

.method public final d(LV/o;[I)V
    .locals 26

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v3, p1

    .line 4
    .line 5
    invoke-virtual/range {p0 .. p0}, Lf0/A;->q()V

    .line 6
    .line 7
    .line 8
    iget-object v0, v3, LV/o;->n:Ljava/lang/String;

    .line 9
    .line 10
    const-string v2, "audio/raw"

    .line 11
    .line 12
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    iget-boolean v4, v1, Lf0/A;->i:Z

    .line 17
    .line 18
    const/4 v5, -0x1

    .line 19
    const/4 v6, 0x1

    .line 20
    const/4 v7, 0x0

    .line 21
    iget-object v8, v3, LV/o;->n:Ljava/lang/String;

    .line 22
    .line 23
    iget v9, v3, LV/o;->D:I

    .line 24
    .line 25
    iget v10, v3, LV/o;->C:I

    .line 26
    .line 27
    if-eqz v0, :cond_1

    .line 28
    .line 29
    iget v0, v3, LV/o;->E:I

    .line 30
    .line 31
    invoke-static {v0}, LY/x;->H(I)Z

    .line 32
    .line 33
    .line 34
    move-result v11

    .line 35
    invoke-static {v11}, LY/l;->d(Z)V

    .line 36
    .line 37
    .line 38
    invoke-static {v0, v10}, LY/x;->x(II)I

    .line 39
    .line 40
    .line 41
    move-result v11

    .line 42
    new-instance v12, LG1/D;

    .line 43
    .line 44
    const/4 v13, 0x4

    .line 45
    invoke-direct {v12, v13}, LG1/A;-><init>(I)V

    .line 46
    .line 47
    .line 48
    iget-object v13, v1, Lf0/A;->e:LG1/Y;

    .line 49
    .line 50
    invoke-virtual {v12, v13}, LG1/A;->d(Ljava/util/List;)V

    .line 51
    .line 52
    .line 53
    iget-object v13, v1, Lf0/A;->b:LE/o;

    .line 54
    .line 55
    iget-object v13, v13, LE/o;->g:Ljava/lang/Object;

    .line 56
    .line 57
    check-cast v13, [LW/d;

    .line 58
    .line 59
    array-length v14, v13

    .line 60
    invoke-static {v14, v13}, LG1/q;->b(I[Ljava/lang/Object;)V

    .line 61
    .line 62
    .line 63
    invoke-virtual {v12, v14}, LG1/A;->e(I)V

    .line 64
    .line 65
    .line 66
    iget-object v15, v12, LG1/A;->a:[Ljava/lang/Object;

    .line 67
    .line 68
    iget v2, v12, LG1/A;->b:I

    .line 69
    .line 70
    invoke-static {v13, v7, v15, v2, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 71
    .line 72
    .line 73
    iget v2, v12, LG1/A;->b:I

    .line 74
    .line 75
    add-int/2addr v2, v14

    .line 76
    iput v2, v12, LG1/A;->b:I

    .line 77
    .line 78
    new-instance v2, LW/a;

    .line 79
    .line 80
    invoke-virtual {v12}, LG1/D;->g()LG1/Y;

    .line 81
    .line 82
    .line 83
    move-result-object v12

    .line 84
    invoke-direct {v2, v12}, LW/a;-><init>(LG1/Y;)V

    .line 85
    .line 86
    .line 87
    iget-object v12, v1, Lf0/A;->u:LW/a;

    .line 88
    .line 89
    invoke-virtual {v2, v12}, LW/a;->equals(Ljava/lang/Object;)Z

    .line 90
    .line 91
    .line 92
    move-result v12

    .line 93
    if-eqz v12, :cond_0

    .line 94
    .line 95
    iget-object v2, v1, Lf0/A;->u:LW/a;

    .line 96
    .line 97
    :cond_0
    iget v12, v3, LV/o;->F:I

    .line 98
    .line 99
    iget-object v13, v1, Lf0/A;->d:Lf0/G;

    .line 100
    .line 101
    iput v12, v13, Lf0/G;->i:I

    .line 102
    .line 103
    iget v12, v3, LV/o;->G:I

    .line 104
    .line 105
    iput v12, v13, Lf0/G;->j:I

    .line 106
    .line 107
    iget-object v12, v1, Lf0/A;->c:Lf0/r;

    .line 108
    .line 109
    move-object/from16 v13, p2

    .line 110
    .line 111
    iput-object v13, v12, Lf0/r;->i:[I

    .line 112
    .line 113
    new-instance v12, LW/b;

    .line 114
    .line 115
    invoke-direct {v12, v9, v10, v0}, LW/b;-><init>(III)V

    .line 116
    .line 117
    .line 118
    :try_start_0
    invoke-virtual {v2, v12}, LW/a;->a(LW/b;)LW/b;

    .line 119
    .line 120
    .line 121
    move-result-object v0
    :try_end_0
    .catch LW/c; {:try_start_0 .. :try_end_0} :catch_0

    .line 122
    iget v9, v0, LW/b;->b:I

    .line 123
    .line 124
    invoke-static {v9}, LY/x;->q(I)I

    .line 125
    .line 126
    .line 127
    move-result v10

    .line 128
    iget v12, v0, LW/b;->c:I

    .line 129
    .line 130
    invoke-static {v12, v9}, LY/x;->x(II)I

    .line 131
    .line 132
    .line 133
    move-result v9

    .line 134
    iget v0, v0, LW/b;->a:I

    .line 135
    .line 136
    move-object v13, v2

    .line 137
    move v14, v4

    .line 138
    move v4, v11

    .line 139
    const/4 v15, 0x0

    .line 140
    move v11, v10

    .line 141
    move v10, v0

    .line 142
    const/4 v0, 0x0

    .line 143
    goto :goto_2

    .line 144
    :catch_0
    move-exception v0

    .line 145
    move-object v2, v0

    .line 146
    new-instance v0, Lf0/k;

    .line 147
    .line 148
    invoke-direct {v0, v2, v3}, Lf0/k;-><init>(LW/c;LV/o;)V

    .line 149
    .line 150
    .line 151
    throw v0

    .line 152
    :cond_1
    new-instance v0, LW/a;

    .line 153
    .line 154
    sget-object v2, LG1/Y;->k:LG1/Y;

    .line 155
    .line 156
    invoke-direct {v0, v2}, LW/a;-><init>(LG1/Y;)V

    .line 157
    .line 158
    .line 159
    iget v2, v1, Lf0/A;->j:I

    .line 160
    .line 161
    if-eqz v2, :cond_2

    .line 162
    .line 163
    invoke-virtual/range {p0 .. p1}, Lf0/A;->h(LV/o;)Lf0/f;

    .line 164
    .line 165
    .line 166
    move-result-object v2

    .line 167
    goto :goto_0

    .line 168
    :cond_2
    sget-object v2, Lf0/f;->d:Lf0/f;

    .line 169
    .line 170
    :goto_0
    iget v11, v1, Lf0/A;->j:I

    .line 171
    .line 172
    if-eqz v11, :cond_3

    .line 173
    .line 174
    iget-boolean v11, v2, Lf0/f;->a:Z

    .line 175
    .line 176
    if-eqz v11, :cond_3

    .line 177
    .line 178
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 179
    .line 180
    .line 181
    iget-object v4, v3, LV/o;->k:Ljava/lang/String;

    .line 182
    .line 183
    invoke-static {v8, v4}, LV/F;->b(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    .line 185
    .line 186
    move-result v4

    .line 187
    invoke-static {v10}, LY/x;->q(I)I

    .line 188
    .line 189
    .line 190
    move-result v10

    .line 191
    iget-boolean v2, v2, Lf0/f;->b:Z

    .line 192
    .line 193
    move-object v13, v0

    .line 194
    move v15, v2

    .line 195
    move v12, v4

    .line 196
    move v11, v10

    .line 197
    const/4 v0, 0x1

    .line 198
    const/4 v4, -0x1

    .line 199
    const/4 v14, 0x1

    .line 200
    :goto_1
    move v10, v9

    .line 201
    const/4 v9, -0x1

    .line 202
    goto :goto_2

    .line 203
    :cond_3
    iget-object v2, v1, Lf0/A;->w:Lf0/b;

    .line 204
    .line 205
    iget-object v10, v1, Lf0/A;->z:LV/c;

    .line 206
    .line 207
    invoke-virtual {v2, v10, v3}, Lf0/b;->d(LV/c;LV/o;)Landroid/util/Pair;

    .line 208
    .line 209
    .line 210
    move-result-object v2

    .line 211
    if-eqz v2, :cond_18

    .line 212
    .line 213
    iget-object v10, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 214
    .line 215
    check-cast v10, Ljava/lang/Integer;

    .line 216
    .line 217
    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    .line 218
    .line 219
    .line 220
    move-result v10

    .line 221
    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 222
    .line 223
    check-cast v2, Ljava/lang/Integer;

    .line 224
    .line 225
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 226
    .line 227
    .line 228
    move-result v2

    .line 229
    move-object v13, v0

    .line 230
    move v11, v2

    .line 231
    move v14, v4

    .line 232
    move v12, v10

    .line 233
    const/4 v0, 0x2

    .line 234
    const/4 v4, -0x1

    .line 235
    const/4 v15, 0x0

    .line 236
    goto :goto_1

    .line 237
    :goto_2
    const-string v2, ") for: "

    .line 238
    .line 239
    if-eqz v12, :cond_17

    .line 240
    .line 241
    if-eqz v11, :cond_16

    .line 242
    .line 243
    const-string v2, "audio/vnd.dts.hd;profile=lbr"

    .line 244
    .line 245
    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 246
    .line 247
    .line 248
    move-result v2

    .line 249
    iget v8, v3, LV/o;->j:I

    .line 250
    .line 251
    if-eqz v2, :cond_4

    .line 252
    .line 253
    if-ne v8, v5, :cond_4

    .line 254
    .line 255
    const v8, 0xbb800

    .line 256
    .line 257
    .line 258
    :cond_4
    invoke-static {v10, v11, v12}, Landroid/media/AudioTrack;->getMinBufferSize(III)I

    .line 259
    .line 260
    .line 261
    move-result v2

    .line 262
    const/4 v7, -0x2

    .line 263
    if-eq v2, v7, :cond_5

    .line 264
    .line 265
    const/4 v7, 0x1

    .line 266
    goto :goto_3

    .line 267
    :cond_5
    const/4 v7, 0x0

    .line 268
    :goto_3
    invoke-static {v7}, LY/l;->i(Z)V

    .line 269
    .line 270
    .line 271
    if-eq v9, v5, :cond_6

    .line 272
    .line 273
    move v7, v9

    .line 274
    goto :goto_4

    .line 275
    :cond_6
    const/4 v7, 0x1

    .line 276
    :goto_4
    if-eqz v14, :cond_7

    .line 277
    .line 278
    const-wide/high16 v17, 0x4020000000000000L    # 8.0

    .line 279
    .line 280
    goto :goto_5

    .line 281
    :cond_7
    const-wide/high16 v17, 0x3ff0000000000000L    # 1.0

    .line 282
    .line 283
    :goto_5
    iget-object v5, v1, Lf0/A;->n:Lf0/B;

    .line 284
    .line 285
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 286
    .line 287
    .line 288
    const-wide/32 v20, 0xf4240

    .line 289
    .line 290
    .line 291
    if-eqz v0, :cond_14

    .line 292
    .line 293
    if-eq v0, v6, :cond_13

    .line 294
    .line 295
    const/4 v5, 0x2

    .line 296
    if-ne v0, v5, :cond_12

    .line 297
    .line 298
    const/4 v5, 0x5

    .line 299
    const/16 v6, 0x8

    .line 300
    .line 301
    if-ne v12, v5, :cond_8

    .line 302
    .line 303
    const v5, 0x7a120

    .line 304
    .line 305
    .line 306
    :goto_6
    const/4 v6, -0x1

    .line 307
    goto :goto_7

    .line 308
    :cond_8
    if-ne v12, v6, :cond_9

    .line 309
    .line 310
    const v5, 0xf4240

    .line 311
    .line 312
    .line 313
    goto :goto_6

    .line 314
    :cond_9
    const v5, 0x3d090

    .line 315
    .line 316
    .line 317
    goto :goto_6

    .line 318
    :goto_7
    if-eq v8, v6, :cond_11

    .line 319
    .line 320
    sget-object v6, Ljava/math/RoundingMode;->CEILING:Ljava/math/RoundingMode;

    .line 321
    .line 322
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 323
    .line 324
    .line 325
    div-int/lit8 v22, v8, 0x8

    .line 326
    .line 327
    const/16 v19, 0x8

    .line 328
    .line 329
    mul-int v23, v19, v22

    .line 330
    .line 331
    sub-int v23, v8, v23

    .line 332
    .line 333
    if-nez v23, :cond_a

    .line 334
    .line 335
    goto :goto_b

    .line 336
    :cond_a
    xor-int/lit8 v8, v8, 0x8

    .line 337
    .line 338
    shr-int/lit8 v8, v8, 0x1f

    .line 339
    .line 340
    const/16 v16, 0x1

    .line 341
    .line 342
    or-int/lit8 v8, v8, 0x1

    .line 343
    .line 344
    sget-object v24, LI1/c;->a:[I

    .line 345
    .line 346
    invoke-virtual {v6}, Ljava/lang/Enum;->ordinal()I

    .line 347
    .line 348
    .line 349
    move-result v25

    .line 350
    aget v24, v24, v25

    .line 351
    .line 352
    packed-switch v24, :pswitch_data_0

    .line 353
    .line 354
    .line 355
    new-instance v0, Ljava/lang/AssertionError;

    .line 356
    .line 357
    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    .line 358
    .line 359
    .line 360
    throw v0

    .line 361
    :pswitch_0
    invoke-static/range {v23 .. v23}, Ljava/lang/Math;->abs(I)I

    .line 362
    .line 363
    .line 364
    move-result v23

    .line 365
    const/16 v19, 0x8

    .line 366
    .line 367
    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->abs(I)I

    .line 368
    .line 369
    .line 370
    move-result v19

    .line 371
    sub-int v19, v19, v23

    .line 372
    .line 373
    sub-int v23, v23, v19

    .line 374
    .line 375
    if-nez v23, :cond_d

    .line 376
    .line 377
    sget-object v3, Ljava/math/RoundingMode;->HALF_UP:Ljava/math/RoundingMode;

    .line 378
    .line 379
    if-eq v6, v3, :cond_e

    .line 380
    .line 381
    sget-object v3, Ljava/math/RoundingMode;->HALF_EVEN:Ljava/math/RoundingMode;

    .line 382
    .line 383
    if-ne v6, v3, :cond_b

    .line 384
    .line 385
    const/4 v3, 0x1

    .line 386
    goto :goto_8

    .line 387
    :cond_b
    const/4 v3, 0x0

    .line 388
    :goto_8
    and-int/lit8 v6, v22, 0x1

    .line 389
    .line 390
    if-eqz v6, :cond_c

    .line 391
    .line 392
    const/4 v6, 0x1

    .line 393
    goto :goto_9

    .line 394
    :cond_c
    const/4 v6, 0x0

    .line 395
    :goto_9
    and-int/2addr v3, v6

    .line 396
    if-eqz v3, :cond_f

    .line 397
    .line 398
    goto :goto_a

    .line 399
    :cond_d
    if-lez v23, :cond_f

    .line 400
    .line 401
    goto :goto_a

    .line 402
    :pswitch_1
    if-lez v8, :cond_f

    .line 403
    .line 404
    goto :goto_a

    .line 405
    :pswitch_2
    if-gez v8, :cond_f

    .line 406
    .line 407
    :cond_e
    :goto_a
    :pswitch_3
    add-int v22, v22, v8

    .line 408
    .line 409
    goto :goto_b

    .line 410
    :pswitch_4
    if-nez v23, :cond_10

    .line 411
    .line 412
    :cond_f
    :goto_b
    :pswitch_5
    move/from16 v3, v22

    .line 413
    .line 414
    goto :goto_c

    .line 415
    :cond_10
    new-instance v0, Ljava/lang/ArithmeticException;

    .line 416
    .line 417
    const-string v2, "mode was UNNECESSARY, but rounding was necessary"

    .line 418
    .line 419
    invoke-direct {v0, v2}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    .line 420
    .line 421
    .line 422
    throw v0

    .line 423
    :cond_11
    invoke-static {v12}, Lf0/B;->c(I)I

    .line 424
    .line 425
    .line 426
    move-result v22

    .line 427
    goto :goto_b

    .line 428
    :goto_c
    int-to-long v5, v5

    .line 429
    move/from16 v19, v14

    .line 430
    .line 431
    move/from16 v22, v15

    .line 432
    .line 433
    int-to-long v14, v3

    .line 434
    mul-long v5, v5, v14

    .line 435
    .line 436
    div-long v5, v5, v20

    .line 437
    .line 438
    invoke-static {v5, v6}, Landroid/support/v4/media/session/b;->k(J)I

    .line 439
    .line 440
    .line 441
    move-result v3

    .line 442
    :goto_d
    move v8, v10

    .line 443
    move/from16 v24, v11

    .line 444
    .line 445
    move/from16 p2, v12

    .line 446
    .line 447
    move-object/from16 v23, v13

    .line 448
    .line 449
    goto :goto_e

    .line 450
    :cond_12
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 451
    .line 452
    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    .line 453
    .line 454
    .line 455
    throw v0

    .line 456
    :cond_13
    move/from16 v19, v14

    .line 457
    .line 458
    move/from16 v22, v15

    .line 459
    .line 460
    invoke-static {v12}, Lf0/B;->c(I)I

    .line 461
    .line 462
    .line 463
    move-result v3

    .line 464
    const v5, 0x2faf080

    .line 465
    .line 466
    .line 467
    int-to-long v5, v5

    .line 468
    int-to-long v14, v3

    .line 469
    mul-long v5, v5, v14

    .line 470
    .line 471
    div-long v5, v5, v20

    .line 472
    .line 473
    invoke-static {v5, v6}, Landroid/support/v4/media/session/b;->k(J)I

    .line 474
    .line 475
    .line 476
    move-result v3

    .line 477
    goto :goto_d

    .line 478
    :cond_14
    move/from16 v19, v14

    .line 479
    .line 480
    move/from16 v22, v15

    .line 481
    .line 482
    mul-int/lit8 v3, v2, 0x4

    .line 483
    .line 484
    const v5, 0x3d090

    .line 485
    .line 486
    .line 487
    int-to-long v5, v5

    .line 488
    int-to-long v14, v10

    .line 489
    mul-long v5, v5, v14

    .line 490
    .line 491
    move/from16 p2, v12

    .line 492
    .line 493
    move-object/from16 v23, v13

    .line 494
    .line 495
    int-to-long v12, v7

    .line 496
    mul-long v5, v5, v12

    .line 497
    .line 498
    div-long v5, v5, v20

    .line 499
    .line 500
    invoke-static {v5, v6}, Landroid/support/v4/media/session/b;->k(J)I

    .line 501
    .line 502
    .line 503
    move-result v5

    .line 504
    const v6, 0xb71b0

    .line 505
    .line 506
    .line 507
    move v8, v10

    .line 508
    move/from16 v24, v11

    .line 509
    .line 510
    int-to-long v10, v6

    .line 511
    mul-long v10, v10, v14

    .line 512
    .line 513
    mul-long v10, v10, v12

    .line 514
    .line 515
    div-long v10, v10, v20

    .line 516
    .line 517
    invoke-static {v10, v11}, Landroid/support/v4/media/session/b;->k(J)I

    .line 518
    .line 519
    .line 520
    move-result v6

    .line 521
    invoke-static {v3, v5, v6}, LY/x;->i(III)I

    .line 522
    .line 523
    .line 524
    move-result v3

    .line 525
    :goto_e
    int-to-double v5, v3

    .line 526
    mul-double v5, v5, v17

    .line 527
    .line 528
    double-to-int v3, v5

    .line 529
    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    .line 530
    .line 531
    .line 532
    move-result v2

    .line 533
    add-int/2addr v2, v7

    .line 534
    const/4 v3, 0x1

    .line 535
    sub-int/2addr v2, v3

    .line 536
    div-int/2addr v2, v7

    .line 537
    mul-int v10, v2, v7

    .line 538
    .line 539
    const/4 v2, 0x0

    .line 540
    iput-boolean v2, v1, Lf0/A;->d0:Z

    .line 541
    .line 542
    new-instance v15, Lf0/u;

    .line 543
    .line 544
    iget-boolean v14, v1, Lf0/A;->a0:Z

    .line 545
    .line 546
    move-object v2, v15

    .line 547
    move-object/from16 v3, p1

    .line 548
    .line 549
    move v5, v0

    .line 550
    move v6, v9

    .line 551
    move v7, v8

    .line 552
    move/from16 v8, v24

    .line 553
    .line 554
    move/from16 v9, p2

    .line 555
    .line 556
    move-object/from16 v11, v23

    .line 557
    .line 558
    move/from16 v12, v19

    .line 559
    .line 560
    move/from16 v13, v22

    .line 561
    .line 562
    invoke-direct/range {v2 .. v14}, Lf0/u;-><init>(LV/o;IIIIIIILW/a;ZZZ)V

    .line 563
    .line 564
    .line 565
    invoke-virtual/range {p0 .. p0}, Lf0/A;->o()Z

    .line 566
    .line 567
    .line 568
    move-result v0

    .line 569
    if-eqz v0, :cond_15

    .line 570
    .line 571
    iput-object v15, v1, Lf0/A;->s:Lf0/u;

    .line 572
    .line 573
    goto :goto_f

    .line 574
    :cond_15
    iput-object v15, v1, Lf0/A;->t:Lf0/u;

    .line 575
    .line 576
    :goto_f
    return-void

    .line 577
    :cond_16
    new-instance v3, Lf0/k;

    .line 578
    .line 579
    new-instance v4, Ljava/lang/StringBuilder;

    .line 580
    .line 581
    const-string v5, "Invalid output channel config (mode="

    .line 582
    .line 583
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 584
    .line 585
    .line 586
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 587
    .line 588
    .line 589
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 590
    .line 591
    .line 592
    move-object/from16 v5, p1

    .line 593
    .line 594
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 595
    .line 596
    .line 597
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 598
    .line 599
    .line 600
    move-result-object v0

    .line 601
    invoke-direct {v3, v0, v5}, Lf0/k;-><init>(Ljava/lang/String;LV/o;)V

    .line 602
    .line 603
    .line 604
    throw v3

    .line 605
    :cond_17
    move-object v5, v3

    .line 606
    new-instance v3, Lf0/k;

    .line 607
    .line 608
    new-instance v4, Ljava/lang/StringBuilder;

    .line 609
    .line 610
    const-string v6, "Invalid output encoding (mode="

    .line 611
    .line 612
    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 613
    .line 614
    .line 615
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 616
    .line 617
    .line 618
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 619
    .line 620
    .line 621
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 622
    .line 623
    .line 624
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 625
    .line 626
    .line 627
    move-result-object v0

    .line 628
    invoke-direct {v3, v0, v5}, Lf0/k;-><init>(Ljava/lang/String;LV/o;)V

    .line 629
    .line 630
    .line 631
    throw v3

    .line 632
    :cond_18
    move-object v5, v3

    .line 633
    new-instance v0, Lf0/k;

    .line 634
    .line 635
    new-instance v2, Ljava/lang/StringBuilder;

    .line 636
    .line 637
    const-string v3, "Unable to configure passthrough for: "

    .line 638
    .line 639
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 640
    .line 641
    .line 642
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 643
    .line 644
    .line 645
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 646
    .line 647
    .line 648
    move-result-object v2

    .line 649
    invoke-direct {v0, v2, v5}, Lf0/k;-><init>(Ljava/lang/String;LV/o;)V

    .line 650
    .line 651
    .line 652
    throw v0

    .line 653
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_5
        :pswitch_2
        :pswitch_3
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public final e(J)V
    .locals 12

    .line 1
    iget-object v0, p0, Lf0/A;->R:Ljava/nio/ByteBuffer;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    iget-object v0, p0, Lf0/A;->m:Lf0/x;

    .line 7
    .line 8
    iget-object v1, v0, Lf0/x;->a:Ljava/lang/Exception;

    .line 9
    .line 10
    const/4 v2, 0x0

    .line 11
    const/4 v3, 0x1

    .line 12
    if-nez v1, :cond_1

    .line 13
    .line 14
    goto :goto_2

    .line 15
    :cond_1
    sget-object v1, Lf0/A;->j0:Ljava/lang/Object;

    .line 16
    .line 17
    monitor-enter v1

    .line 18
    :try_start_0
    sget v4, Lf0/A;->l0:I

    .line 19
    .line 20
    if-lez v4, :cond_2

    .line 21
    .line 22
    const/4 v4, 0x1

    .line 23
    goto :goto_0

    .line 24
    :cond_2
    const/4 v4, 0x0

    .line 25
    :goto_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 26
    if-eqz v4, :cond_3

    .line 27
    .line 28
    goto :goto_1

    .line 29
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 30
    .line 31
    .line 32
    move-result-wide v4

    .line 33
    iget-wide v6, v0, Lf0/x;->c:J

    .line 34
    .line 35
    cmp-long v1, v4, v6

    .line 36
    .line 37
    if-gez v1, :cond_4

    .line 38
    .line 39
    :goto_1
    return-void

    .line 40
    :cond_4
    :goto_2
    iget-object v1, p0, Lf0/A;->R:Ljava/nio/ByteBuffer;

    .line 41
    .line 42
    invoke-virtual {v1}, Ljava/nio/Buffer;->remaining()I

    .line 43
    .line 44
    .line 45
    move-result v1

    .line 46
    iget-boolean v4, p0, Lf0/A;->a0:Z

    .line 47
    .line 48
    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    .line 49
    .line 50
    .line 51
    .line 52
    .line 53
    if-eqz v4, :cond_d

    .line 54
    .line 55
    cmp-long v4, p1, v5

    .line 56
    .line 57
    if-eqz v4, :cond_5

    .line 58
    .line 59
    const/4 v4, 0x1

    .line 60
    goto :goto_3

    .line 61
    :cond_5
    const/4 v4, 0x0

    .line 62
    :goto_3
    invoke-static {v4}, LY/l;->i(Z)V

    .line 63
    .line 64
    .line 65
    const-wide/high16 v7, -0x8000000000000000L

    .line 66
    .line 67
    cmp-long v4, p1, v7

    .line 68
    .line 69
    if-nez v4, :cond_6

    .line 70
    .line 71
    iget-wide p1, p0, Lf0/A;->b0:J

    .line 72
    .line 73
    goto :goto_4

    .line 74
    :cond_6
    iput-wide p1, p0, Lf0/A;->b0:J

    .line 75
    .line 76
    :goto_4
    iget-object v4, p0, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 77
    .line 78
    iget-object v7, p0, Lf0/A;->R:Ljava/nio/ByteBuffer;

    .line 79
    .line 80
    sget v8, LY/x;->a:I

    .line 81
    .line 82
    const/16 v9, 0x1a

    .line 83
    .line 84
    const-wide/16 v10, 0x3e8

    .line 85
    .line 86
    if-lt v8, v9, :cond_7

    .line 87
    .line 88
    mul-long p1, p1, v10

    .line 89
    .line 90
    invoke-static {v4, v7, v1, p1, p2}, LF/b;->e(Landroid/media/AudioTrack;Ljava/nio/ByteBuffer;IJ)I

    .line 91
    .line 92
    .line 93
    move-result p1

    .line 94
    goto :goto_5

    .line 95
    :cond_7
    iget-object v8, p0, Lf0/A;->E:Ljava/nio/ByteBuffer;

    .line 96
    .line 97
    if-nez v8, :cond_8

    .line 98
    .line 99
    const/16 v8, 0x10

    .line 100
    .line 101
    invoke-static {v8}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    .line 102
    .line 103
    .line 104
    move-result-object v8

    .line 105
    iput-object v8, p0, Lf0/A;->E:Ljava/nio/ByteBuffer;

    .line 106
    .line 107
    sget-object v9, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    .line 108
    .line 109
    invoke-virtual {v8, v9}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 110
    .line 111
    .line 112
    iget-object v8, p0, Lf0/A;->E:Ljava/nio/ByteBuffer;

    .line 113
    .line 114
    const v9, 0x55550001

    .line 115
    .line 116
    .line 117
    invoke-virtual {v8, v9}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 118
    .line 119
    .line 120
    :cond_8
    iget v8, p0, Lf0/A;->F:I

    .line 121
    .line 122
    if-nez v8, :cond_9

    .line 123
    .line 124
    iget-object v8, p0, Lf0/A;->E:Ljava/nio/ByteBuffer;

    .line 125
    .line 126
    const/4 v9, 0x4

    .line 127
    invoke-virtual {v8, v9, v1}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 128
    .line 129
    .line 130
    iget-object v8, p0, Lf0/A;->E:Ljava/nio/ByteBuffer;

    .line 131
    .line 132
    const/16 v9, 0x8

    .line 133
    .line 134
    mul-long p1, p1, v10

    .line 135
    .line 136
    invoke-virtual {v8, v9, p1, p2}, Ljava/nio/ByteBuffer;->putLong(IJ)Ljava/nio/ByteBuffer;

    .line 137
    .line 138
    .line 139
    iget-object p1, p0, Lf0/A;->E:Ljava/nio/ByteBuffer;

    .line 140
    .line 141
    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 142
    .line 143
    .line 144
    iput v1, p0, Lf0/A;->F:I

    .line 145
    .line 146
    :cond_9
    iget-object p1, p0, Lf0/A;->E:Ljava/nio/ByteBuffer;

    .line 147
    .line 148
    invoke-virtual {p1}, Ljava/nio/Buffer;->remaining()I

    .line 149
    .line 150
    .line 151
    move-result p1

    .line 152
    if-lez p1, :cond_b

    .line 153
    .line 154
    iget-object p2, p0, Lf0/A;->E:Ljava/nio/ByteBuffer;

    .line 155
    .line 156
    invoke-virtual {v4, p2, p1, v3}, Landroid/media/AudioTrack;->write(Ljava/nio/ByteBuffer;II)I

    .line 157
    .line 158
    .line 159
    move-result p2

    .line 160
    if-gez p2, :cond_a

    .line 161
    .line 162
    iput v2, p0, Lf0/A;->F:I

    .line 163
    .line 164
    move p1, p2

    .line 165
    goto :goto_5

    .line 166
    :cond_a
    if-ge p2, p1, :cond_b

    .line 167
    .line 168
    const/4 p1, 0x0

    .line 169
    goto :goto_5

    .line 170
    :cond_b
    invoke-virtual {v4, v7, v1, v3}, Landroid/media/AudioTrack;->write(Ljava/nio/ByteBuffer;II)I

    .line 171
    .line 172
    .line 173
    move-result p1

    .line 174
    if-gez p1, :cond_c

    .line 175
    .line 176
    iput v2, p0, Lf0/A;->F:I

    .line 177
    .line 178
    goto :goto_5

    .line 179
    :cond_c
    iget p2, p0, Lf0/A;->F:I

    .line 180
    .line 181
    sub-int/2addr p2, p1

    .line 182
    iput p2, p0, Lf0/A;->F:I

    .line 183
    .line 184
    goto :goto_5

    .line 185
    :cond_d
    iget-object p1, p0, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 186
    .line 187
    iget-object p2, p0, Lf0/A;->R:Ljava/nio/ByteBuffer;

    .line 188
    .line 189
    invoke-virtual {p1, p2, v1, v3}, Landroid/media/AudioTrack;->write(Ljava/nio/ByteBuffer;II)I

    .line 190
    .line 191
    .line 192
    move-result p1

    .line 193
    :goto_5
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 194
    .line 195
    .line 196
    move-result-wide v7

    .line 197
    iput-wide v7, p0, Lf0/A;->c0:J

    .line 198
    .line 199
    const-wide/16 v7, 0x0

    .line 200
    .line 201
    if-gez p1, :cond_15

    .line 202
    .line 203
    sget p2, LY/x;->a:I

    .line 204
    .line 205
    const/16 v1, 0x18

    .line 206
    .line 207
    if-lt p2, v1, :cond_e

    .line 208
    .line 209
    const/4 p2, -0x6

    .line 210
    if-eq p1, p2, :cond_f

    .line 211
    .line 212
    :cond_e
    const/16 p2, -0x20

    .line 213
    .line 214
    if-ne p1, p2, :cond_12

    .line 215
    .line 216
    :cond_f
    invoke-virtual {p0}, Lf0/A;->k()J

    .line 217
    .line 218
    .line 219
    move-result-wide v4

    .line 220
    cmp-long p2, v4, v7

    .line 221
    .line 222
    if-lez p2, :cond_11

    .line 223
    .line 224
    :cond_10
    :goto_6
    const/4 v2, 0x1

    .line 225
    goto :goto_7

    .line 226
    :cond_11
    iget-object p2, p0, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 227
    .line 228
    invoke-static {p2}, Lf0/A;->p(Landroid/media/AudioTrack;)Z

    .line 229
    .line 230
    .line 231
    move-result p2

    .line 232
    if-eqz p2, :cond_12

    .line 233
    .line 234
    iget-object p2, p0, Lf0/A;->t:Lf0/u;

    .line 235
    .line 236
    iget p2, p2, Lf0/u;->c:I

    .line 237
    .line 238
    if-ne p2, v3, :cond_10

    .line 239
    .line 240
    iput-boolean v3, p0, Lf0/A;->d0:Z

    .line 241
    .line 242
    goto :goto_6

    .line 243
    :cond_12
    :goto_7
    new-instance p2, Lf0/n;

    .line 244
    .line 245
    iget-object v1, p0, Lf0/A;->t:Lf0/u;

    .line 246
    .line 247
    iget-object v1, v1, Lf0/u;->a:LV/o;

    .line 248
    .line 249
    invoke-direct {p2, p1, v1, v2}, Lf0/n;-><init>(ILV/o;Z)V

    .line 250
    .line 251
    .line 252
    iget-object p1, p0, Lf0/A;->r:LE/d;

    .line 253
    .line 254
    if-eqz p1, :cond_13

    .line 255
    .line 256
    invoke-virtual {p1, p2}, LE/d;->I(Ljava/lang/Exception;)V

    .line 257
    .line 258
    .line 259
    :cond_13
    iget-boolean p1, p2, Lf0/n;->h:Z

    .line 260
    .line 261
    if-nez p1, :cond_14

    .line 262
    .line 263
    invoke-virtual {v0, p2}, Lf0/x;->a(Ljava/lang/Exception;)V

    .line 264
    .line 265
    .line 266
    return-void

    .line 267
    :cond_14
    sget-object p1, Lf0/b;->c:Lf0/b;

    .line 268
    .line 269
    iput-object p1, p0, Lf0/A;->w:Lf0/b;

    .line 270
    .line 271
    throw p2

    .line 272
    :cond_15
    const/4 p2, 0x0

    .line 273
    iput-object p2, v0, Lf0/x;->a:Ljava/lang/Exception;

    .line 274
    .line 275
    iput-wide v5, v0, Lf0/x;->b:J

    .line 276
    .line 277
    iput-wide v5, v0, Lf0/x;->c:J

    .line 278
    .line 279
    iget-object v0, p0, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 280
    .line 281
    invoke-static {v0}, Lf0/A;->p(Landroid/media/AudioTrack;)Z

    .line 282
    .line 283
    .line 284
    move-result v0

    .line 285
    if-eqz v0, :cond_17

    .line 286
    .line 287
    iget-wide v4, p0, Lf0/A;->J:J

    .line 288
    .line 289
    cmp-long v0, v4, v7

    .line 290
    .line 291
    if-lez v0, :cond_16

    .line 292
    .line 293
    iput-boolean v2, p0, Lf0/A;->e0:Z

    .line 294
    .line 295
    :cond_16
    iget-boolean v0, p0, Lf0/A;->V:Z

    .line 296
    .line 297
    if-eqz v0, :cond_17

    .line 298
    .line 299
    iget-object v0, p0, Lf0/A;->r:LE/d;

    .line 300
    .line 301
    if-eqz v0, :cond_17

    .line 302
    .line 303
    if-ge p1, v1, :cond_17

    .line 304
    .line 305
    iget-boolean v4, p0, Lf0/A;->e0:Z

    .line 306
    .line 307
    if-nez v4, :cond_17

    .line 308
    .line 309
    iget-object v0, v0, LE/d;->h:Ljava/lang/Object;

    .line 310
    .line 311
    check-cast v0, Lf0/C;

    .line 312
    .line 313
    iget-object v0, v0, Lk0/s;->M:Ld0/E;

    .line 314
    .line 315
    if-eqz v0, :cond_17

    .line 316
    .line 317
    iget-object v0, v0, Ld0/E;->a:Ld0/I;

    .line 318
    .line 319
    iput-boolean v3, v0, Ld0/I;->R:Z

    .line 320
    .line 321
    :cond_17
    iget-object v0, p0, Lf0/A;->t:Lf0/u;

    .line 322
    .line 323
    iget v0, v0, Lf0/u;->c:I

    .line 324
    .line 325
    if-nez v0, :cond_18

    .line 326
    .line 327
    iget-wide v4, p0, Lf0/A;->I:J

    .line 328
    .line 329
    int-to-long v6, p1

    .line 330
    add-long/2addr v4, v6

    .line 331
    iput-wide v4, p0, Lf0/A;->I:J

    .line 332
    .line 333
    :cond_18
    if-ne p1, v1, :cond_1b

    .line 334
    .line 335
    if-eqz v0, :cond_1a

    .line 336
    .line 337
    iget-object p1, p0, Lf0/A;->R:Ljava/nio/ByteBuffer;

    .line 338
    .line 339
    iget-object v0, p0, Lf0/A;->P:Ljava/nio/ByteBuffer;

    .line 340
    .line 341
    if-ne p1, v0, :cond_19

    .line 342
    .line 343
    const/4 v2, 0x1

    .line 344
    :cond_19
    invoke-static {v2}, LY/l;->i(Z)V

    .line 345
    .line 346
    .line 347
    iget-wide v0, p0, Lf0/A;->J:J

    .line 348
    .line 349
    iget p1, p0, Lf0/A;->K:I

    .line 350
    .line 351
    int-to-long v2, p1

    .line 352
    iget p1, p0, Lf0/A;->Q:I

    .line 353
    .line 354
    int-to-long v4, p1

    .line 355
    mul-long v2, v2, v4

    .line 356
    .line 357
    add-long/2addr v2, v0

    .line 358
    iput-wide v2, p0, Lf0/A;->J:J

    .line 359
    .line 360
    :cond_1a
    iput-object p2, p0, Lf0/A;->R:Ljava/nio/ByteBuffer;

    .line 361
    .line 362
    :cond_1b
    return-void

    .line 363
    :catchall_0
    move-exception p1

    .line 364
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 365
    throw p1
.end method

.method public final f()Z
    .locals 6

    .line 1
    iget-object v0, p0, Lf0/A;->u:LW/a;

    .line 2
    .line 3
    invoke-virtual {v0}, LW/a;->e()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const-wide/high16 v1, -0x8000000000000000L

    .line 8
    .line 9
    const/4 v3, 0x0

    .line 10
    const/4 v4, 0x1

    .line 11
    if-nez v0, :cond_1

    .line 12
    .line 13
    invoke-virtual {p0, v1, v2}, Lf0/A;->e(J)V

    .line 14
    .line 15
    .line 16
    iget-object v0, p0, Lf0/A;->R:Ljava/nio/ByteBuffer;

    .line 17
    .line 18
    if-nez v0, :cond_0

    .line 19
    .line 20
    const/4 v3, 0x1

    .line 21
    :cond_0
    return v3

    .line 22
    :cond_1
    iget-object v0, p0, Lf0/A;->u:LW/a;

    .line 23
    .line 24
    invoke-virtual {v0}, LW/a;->e()Z

    .line 25
    .line 26
    .line 27
    move-result v5

    .line 28
    if-eqz v5, :cond_3

    .line 29
    .line 30
    iget-boolean v5, v0, LW/a;->d:Z

    .line 31
    .line 32
    if-eqz v5, :cond_2

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_2
    iput-boolean v4, v0, LW/a;->d:Z

    .line 36
    .line 37
    iget-object v0, v0, LW/a;->b:Ljava/util/ArrayList;

    .line 38
    .line 39
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    move-result-object v0

    .line 43
    check-cast v0, LW/d;

    .line 44
    .line 45
    invoke-interface {v0}, LW/d;->c()V

    .line 46
    .line 47
    .line 48
    :cond_3
    :goto_0
    invoke-virtual {p0, v1, v2}, Lf0/A;->t(J)V

    .line 49
    .line 50
    .line 51
    iget-object v0, p0, Lf0/A;->u:LW/a;

    .line 52
    .line 53
    invoke-virtual {v0}, LW/a;->d()Z

    .line 54
    .line 55
    .line 56
    move-result v0

    .line 57
    if-eqz v0, :cond_5

    .line 58
    .line 59
    iget-object v0, p0, Lf0/A;->R:Ljava/nio/ByteBuffer;

    .line 60
    .line 61
    if-eqz v0, :cond_4

    .line 62
    .line 63
    invoke-virtual {v0}, Ljava/nio/Buffer;->hasRemaining()Z

    .line 64
    .line 65
    .line 66
    move-result v0

    .line 67
    if-nez v0, :cond_5

    .line 68
    .line 69
    :cond_4
    const/4 v3, 0x1

    .line 70
    :cond_5
    return v3
.end method

.method public final g()V
    .locals 12

    .line 1
    invoke-virtual {p0}, Lf0/A;->o()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const-wide/16 v1, 0x0

    .line 6
    .line 7
    const/4 v3, 0x0

    .line 8
    if-eqz v0, :cond_5

    .line 9
    .line 10
    iput-wide v1, p0, Lf0/A;->G:J

    .line 11
    .line 12
    iput-wide v1, p0, Lf0/A;->H:J

    .line 13
    .line 14
    iput-wide v1, p0, Lf0/A;->I:J

    .line 15
    .line 16
    iput-wide v1, p0, Lf0/A;->J:J

    .line 17
    .line 18
    const/4 v0, 0x0

    .line 19
    iput-boolean v0, p0, Lf0/A;->e0:Z

    .line 20
    .line 21
    iput v0, p0, Lf0/A;->K:I

    .line 22
    .line 23
    new-instance v10, Lf0/v;

    .line 24
    .line 25
    iget-object v5, p0, Lf0/A;->C:LV/I;

    .line 26
    .line 27
    const-wide/16 v6, 0x0

    .line 28
    .line 29
    const-wide/16 v8, 0x0

    .line 30
    .line 31
    move-object v4, v10

    .line 32
    invoke-direct/range {v4 .. v9}, Lf0/v;-><init>(LV/I;JJ)V

    .line 33
    .line 34
    .line 35
    iput-object v10, p0, Lf0/A;->B:Lf0/v;

    .line 36
    .line 37
    iput-wide v1, p0, Lf0/A;->N:J

    .line 38
    .line 39
    iput-object v3, p0, Lf0/A;->A:Lf0/v;

    .line 40
    .line 41
    iget-object v4, p0, Lf0/A;->h:Ljava/util/ArrayDeque;

    .line 42
    .line 43
    invoke-virtual {v4}, Ljava/util/ArrayDeque;->clear()V

    .line 44
    .line 45
    .line 46
    iput-object v3, p0, Lf0/A;->P:Ljava/nio/ByteBuffer;

    .line 47
    .line 48
    iput v0, p0, Lf0/A;->Q:I

    .line 49
    .line 50
    iput-object v3, p0, Lf0/A;->R:Ljava/nio/ByteBuffer;

    .line 51
    .line 52
    iput-boolean v0, p0, Lf0/A;->T:Z

    .line 53
    .line 54
    iput-boolean v0, p0, Lf0/A;->S:Z

    .line 55
    .line 56
    iput-boolean v0, p0, Lf0/A;->U:Z

    .line 57
    .line 58
    iput-object v3, p0, Lf0/A;->E:Ljava/nio/ByteBuffer;

    .line 59
    .line 60
    iput v0, p0, Lf0/A;->F:I

    .line 61
    .line 62
    iget-object v0, p0, Lf0/A;->d:Lf0/G;

    .line 63
    .line 64
    iput-wide v1, v0, Lf0/G;->o:J

    .line 65
    .line 66
    iget-object v0, p0, Lf0/A;->t:Lf0/u;

    .line 67
    .line 68
    iget-object v0, v0, Lf0/u;->i:LW/a;

    .line 69
    .line 70
    iput-object v0, p0, Lf0/A;->u:LW/a;

    .line 71
    .line 72
    invoke-virtual {v0}, LW/a;->b()V

    .line 73
    .line 74
    .line 75
    iget-object v0, p0, Lf0/A;->g:Lf0/q;

    .line 76
    .line 77
    iget-object v0, v0, Lf0/q;->c:Landroid/media/AudioTrack;

    .line 78
    .line 79
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 80
    .line 81
    .line 82
    invoke-virtual {v0}, Landroid/media/AudioTrack;->getPlayState()I

    .line 83
    .line 84
    .line 85
    move-result v0

    .line 86
    const/4 v4, 0x3

    .line 87
    if-ne v0, v4, :cond_0

    .line 88
    .line 89
    iget-object v0, p0, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 90
    .line 91
    invoke-virtual {v0}, Landroid/media/AudioTrack;->pause()V

    .line 92
    .line 93
    .line 94
    :cond_0
    iget-object v0, p0, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 95
    .line 96
    invoke-static {v0}, Lf0/A;->p(Landroid/media/AudioTrack;)Z

    .line 97
    .line 98
    .line 99
    move-result v0

    .line 100
    if-eqz v0, :cond_1

    .line 101
    .line 102
    iget-object v0, p0, Lf0/A;->k:LE/o;

    .line 103
    .line 104
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 105
    .line 106
    .line 107
    iget-object v4, p0, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 108
    .line 109
    iget-object v5, v0, LE/o;->h:Ljava/lang/Object;

    .line 110
    .line 111
    check-cast v5, Lf0/z;

    .line 112
    .line 113
    invoke-static {v4, v5}, LE/l0;->r(Landroid/media/AudioTrack;Lf0/z;)V

    .line 114
    .line 115
    .line 116
    iget-object v0, v0, LE/o;->g:Ljava/lang/Object;

    .line 117
    .line 118
    check-cast v0, Landroid/os/Handler;

    .line 119
    .line 120
    invoke-virtual {v0, v3}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 121
    .line 122
    .line 123
    :cond_1
    iget-object v0, p0, Lf0/A;->t:Lf0/u;

    .line 124
    .line 125
    invoke-virtual {v0}, Lf0/u;->a()Lf0/j;

    .line 126
    .line 127
    .line 128
    move-result-object v8

    .line 129
    iget-object v0, p0, Lf0/A;->s:Lf0/u;

    .line 130
    .line 131
    if-eqz v0, :cond_2

    .line 132
    .line 133
    iput-object v0, p0, Lf0/A;->t:Lf0/u;

    .line 134
    .line 135
    iput-object v3, p0, Lf0/A;->s:Lf0/u;

    .line 136
    .line 137
    :cond_2
    iget-object v0, p0, Lf0/A;->g:Lf0/q;

    .line 138
    .line 139
    invoke-virtual {v0}, Lf0/q;->d()V

    .line 140
    .line 141
    .line 142
    iput-object v3, v0, Lf0/q;->c:Landroid/media/AudioTrack;

    .line 143
    .line 144
    iput-object v3, v0, Lf0/q;->e:Lf0/p;

    .line 145
    .line 146
    sget v0, LY/x;->a:I

    .line 147
    .line 148
    const/16 v4, 0x18

    .line 149
    .line 150
    if-lt v0, v4, :cond_3

    .line 151
    .line 152
    iget-object v0, p0, Lf0/A;->y:LE/o;

    .line 153
    .line 154
    if-eqz v0, :cond_3

    .line 155
    .line 156
    iget-object v4, v0, LE/o;->i:Ljava/lang/Object;

    .line 157
    .line 158
    check-cast v4, Lf0/w;

    .line 159
    .line 160
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 161
    .line 162
    .line 163
    iget-object v5, v0, LE/o;->g:Ljava/lang/Object;

    .line 164
    .line 165
    check-cast v5, Landroid/media/AudioTrack;

    .line 166
    .line 167
    invoke-static {v5, v4}, LA/g;->t(Landroid/media/AudioTrack;Landroid/media/AudioRouting$OnRoutingChangedListener;)V

    .line 168
    .line 169
    .line 170
    iput-object v3, v0, LE/o;->i:Ljava/lang/Object;

    .line 171
    .line 172
    iput-object v3, p0, Lf0/A;->y:LE/o;

    .line 173
    .line 174
    :cond_3
    iget-object v5, p0, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 175
    .line 176
    iget-object v6, p0, Lf0/A;->r:LE/d;

    .line 177
    .line 178
    new-instance v7, Landroid/os/Handler;

    .line 179
    .line 180
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    .line 181
    .line 182
    .line 183
    move-result-object v0

    .line 184
    invoke-direct {v7, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 185
    .line 186
    .line 187
    sget-object v0, Lf0/A;->j0:Ljava/lang/Object;

    .line 188
    .line 189
    monitor-enter v0

    .line 190
    :try_start_0
    sget-object v4, Lf0/A;->k0:Ljava/util/concurrent/ScheduledExecutorService;

    .line 191
    .line 192
    if-nez v4, :cond_4

    .line 193
    .line 194
    new-instance v4, LY/w;

    .line 195
    .line 196
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 197
    .line 198
    .line 199
    invoke-static {v4}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ScheduledExecutorService;

    .line 200
    .line 201
    .line 202
    move-result-object v4

    .line 203
    sput-object v4, Lf0/A;->k0:Ljava/util/concurrent/ScheduledExecutorService;

    .line 204
    .line 205
    goto :goto_0

    .line 206
    :catchall_0
    move-exception v1

    .line 207
    goto :goto_1

    .line 208
    :cond_4
    :goto_0
    sget v4, Lf0/A;->l0:I

    .line 209
    .line 210
    add-int/lit8 v4, v4, 0x1

    .line 211
    .line 212
    sput v4, Lf0/A;->l0:I

    .line 213
    .line 214
    sget-object v10, Lf0/A;->k0:Ljava/util/concurrent/ScheduledExecutorService;

    .line 215
    .line 216
    new-instance v11, Ld0/U;

    .line 217
    .line 218
    const/4 v9, 0x3

    .line 219
    move-object v4, v11

    .line 220
    invoke-direct/range {v4 .. v9}, Ld0/U;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 221
    .line 222
    .line 223
    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 224
    .line 225
    const-wide/16 v5, 0x14

    .line 226
    .line 227
    invoke-interface {v10, v11, v5, v6, v4}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 228
    .line 229
    .line 230
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 231
    iput-object v3, p0, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 232
    .line 233
    goto :goto_2

    .line 234
    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 235
    throw v1

    .line 236
    :cond_5
    :goto_2
    iget-object v0, p0, Lf0/A;->m:Lf0/x;

    .line 237
    .line 238
    iput-object v3, v0, Lf0/x;->a:Ljava/lang/Exception;

    .line 239
    .line 240
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    iput-wide v4, v0, Lf0/x;->b:J

    .line 246
    .line 247
    iput-wide v4, v0, Lf0/x;->c:J

    .line 248
    .line 249
    iget-object v0, p0, Lf0/A;->l:Lf0/x;

    .line 250
    .line 251
    iput-object v3, v0, Lf0/x;->a:Ljava/lang/Exception;

    .line 252
    .line 253
    iput-wide v4, v0, Lf0/x;->b:J

    .line 254
    .line 255
    iput-wide v4, v0, Lf0/x;->c:J

    .line 256
    .line 257
    iput-wide v1, p0, Lf0/A;->g0:J

    .line 258
    .line 259
    iput-wide v1, p0, Lf0/A;->h0:J

    .line 260
    .line 261
    iget-object v0, p0, Lf0/A;->i0:Landroid/os/Handler;

    .line 262
    .line 263
    if-eqz v0, :cond_6

    .line 264
    .line 265
    invoke-virtual {v0, v3}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 266
    .line 267
    .line 268
    :cond_6
    return-void
.end method

.method public final h(LV/o;)Lf0/f;
    .locals 8

    .line 1
    iget-boolean v0, p0, Lf0/A;->d0:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    sget-object p1, Lf0/f;->d:Lf0/f;

    .line 6
    .line 7
    return-object p1

    .line 8
    :cond_0
    iget-object v0, p0, Lf0/A;->z:LV/c;

    .line 9
    .line 10
    iget-object v1, p0, Lf0/A;->o:LB/c;

    .line 11
    .line 12
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 13
    .line 14
    .line 15
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 19
    .line 20
    .line 21
    sget v2, LY/x;->a:I

    .line 22
    .line 23
    const/16 v3, 0x1d

    .line 24
    .line 25
    if-lt v2, v3, :cond_c

    .line 26
    .line 27
    const/4 v3, -0x1

    .line 28
    iget v4, p1, LV/o;->D:I

    .line 29
    .line 30
    if-ne v4, v3, :cond_1

    .line 31
    .line 32
    goto/16 :goto_4

    .line 33
    .line 34
    :cond_1
    iget-object v3, v1, LB/c;->i:Ljava/lang/Object;

    .line 35
    .line 36
    check-cast v3, Ljava/lang/Boolean;

    .line 37
    .line 38
    const/4 v5, 0x0

    .line 39
    const/4 v6, 0x1

    .line 40
    if-eqz v3, :cond_2

    .line 41
    .line 42
    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    .line 43
    .line 44
    .line 45
    move-result v1

    .line 46
    goto :goto_2

    .line 47
    :cond_2
    iget-object v3, v1, LB/c;->h:Ljava/lang/Object;

    .line 48
    .line 49
    check-cast v3, Lh/l;

    .line 50
    .line 51
    const-string v7, "audio"

    .line 52
    .line 53
    invoke-virtual {v3, v7}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    move-result-object v3

    .line 57
    check-cast v3, Landroid/media/AudioManager;

    .line 58
    .line 59
    if-eqz v3, :cond_4

    .line 60
    .line 61
    const-string v7, "offloadVariableRateSupported"

    .line 62
    .line 63
    invoke-virtual {v3, v7}, Landroid/media/AudioManager;->getParameters(Ljava/lang/String;)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v3

    .line 67
    if-eqz v3, :cond_3

    .line 68
    .line 69
    const-string v7, "offloadVariableRateSupported=1"

    .line 70
    .line 71
    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 72
    .line 73
    .line 74
    move-result v3

    .line 75
    if-eqz v3, :cond_3

    .line 76
    .line 77
    const/4 v3, 0x1

    .line 78
    goto :goto_0

    .line 79
    :cond_3
    const/4 v3, 0x0

    .line 80
    :goto_0
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 81
    .line 82
    .line 83
    move-result-object v3

    .line 84
    iput-object v3, v1, LB/c;->i:Ljava/lang/Object;

    .line 85
    .line 86
    goto :goto_1

    .line 87
    :cond_4
    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 88
    .line 89
    iput-object v3, v1, LB/c;->i:Ljava/lang/Object;

    .line 90
    .line 91
    :goto_1
    iget-object v1, v1, LB/c;->i:Ljava/lang/Object;

    .line 92
    .line 93
    check-cast v1, Ljava/lang/Boolean;

    .line 94
    .line 95
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 96
    .line 97
    .line 98
    move-result v1

    .line 99
    :goto_2
    iget-object v3, p1, LV/o;->n:Ljava/lang/String;

    .line 100
    .line 101
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 102
    .line 103
    .line 104
    iget-object v7, p1, LV/o;->k:Ljava/lang/String;

    .line 105
    .line 106
    invoke-static {v3, v7}, LV/F;->b(Ljava/lang/String;Ljava/lang/String;)I

    .line 107
    .line 108
    .line 109
    move-result v3

    .line 110
    if-eqz v3, :cond_b

    .line 111
    .line 112
    invoke-static {v3}, LY/x;->o(I)I

    .line 113
    .line 114
    .line 115
    move-result v7

    .line 116
    if-ge v2, v7, :cond_5

    .line 117
    .line 118
    goto :goto_3

    .line 119
    :cond_5
    iget p1, p1, LV/o;->C:I

    .line 120
    .line 121
    invoke-static {p1}, LY/x;->q(I)I

    .line 122
    .line 123
    .line 124
    move-result p1

    .line 125
    if-nez p1, :cond_6

    .line 126
    .line 127
    sget-object p1, Lf0/f;->d:Lf0/f;

    .line 128
    .line 129
    goto :goto_5

    .line 130
    :cond_6
    :try_start_0
    invoke-static {v4, p1, v3}, LY/x;->p(III)Landroid/media/AudioFormat;

    .line 131
    .line 132
    .line 133
    move-result-object p1
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 134
    const/16 v3, 0x1f

    .line 135
    .line 136
    if-lt v2, v3, :cond_9

    .line 137
    .line 138
    invoke-virtual {v0}, LV/c;->a()LE/d;

    .line 139
    .line 140
    .line 141
    move-result-object v0

    .line 142
    iget-object v0, v0, LE/d;->h:Ljava/lang/Object;

    .line 143
    .line 144
    check-cast v0, Landroid/media/AudioAttributes;

    .line 145
    .line 146
    invoke-static {p1, v0}, Le0/i;->a(Landroid/media/AudioFormat;Landroid/media/AudioAttributes;)I

    .line 147
    .line 148
    .line 149
    move-result p1

    .line 150
    if-nez p1, :cond_7

    .line 151
    .line 152
    sget-object p1, Lf0/f;->d:Lf0/f;

    .line 153
    .line 154
    goto :goto_5

    .line 155
    :cond_7
    new-instance v0, LP0/d;

    .line 156
    .line 157
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 158
    .line 159
    .line 160
    const/16 v3, 0x20

    .line 161
    .line 162
    if-le v2, v3, :cond_8

    .line 163
    .line 164
    const/4 v2, 0x2

    .line 165
    if-ne p1, v2, :cond_8

    .line 166
    .line 167
    const/4 v5, 0x1

    .line 168
    :cond_8
    iput-boolean v6, v0, LP0/d;->a:Z

    .line 169
    .line 170
    iput-boolean v5, v0, LP0/d;->b:Z

    .line 171
    .line 172
    iput-boolean v1, v0, LP0/d;->c:Z

    .line 173
    .line 174
    invoke-virtual {v0}, LP0/d;->a()Lf0/f;

    .line 175
    .line 176
    .line 177
    move-result-object p1

    .line 178
    goto :goto_5

    .line 179
    :cond_9
    invoke-virtual {v0}, LV/c;->a()LE/d;

    .line 180
    .line 181
    .line 182
    move-result-object v0

    .line 183
    iget-object v0, v0, LE/d;->h:Ljava/lang/Object;

    .line 184
    .line 185
    check-cast v0, Landroid/media/AudioAttributes;

    .line 186
    .line 187
    invoke-static {p1, v0}, LE/l0;->A(Landroid/media/AudioFormat;Landroid/media/AudioAttributes;)Z

    .line 188
    .line 189
    .line 190
    move-result p1

    .line 191
    if-nez p1, :cond_a

    .line 192
    .line 193
    sget-object p1, Lf0/f;->d:Lf0/f;

    .line 194
    .line 195
    goto :goto_5

    .line 196
    :cond_a
    new-instance p1, LP0/d;

    .line 197
    .line 198
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 199
    .line 200
    .line 201
    iput-boolean v6, p1, LP0/d;->a:Z

    .line 202
    .line 203
    iput-boolean v1, p1, LP0/d;->c:Z

    .line 204
    .line 205
    invoke-virtual {p1}, LP0/d;->a()Lf0/f;

    .line 206
    .line 207
    .line 208
    move-result-object p1

    .line 209
    goto :goto_5

    .line 210
    :catch_0
    sget-object p1, Lf0/f;->d:Lf0/f;

    .line 211
    .line 212
    goto :goto_5

    .line 213
    :cond_b
    :goto_3
    sget-object p1, Lf0/f;->d:Lf0/f;

    .line 214
    .line 215
    goto :goto_5

    .line 216
    :cond_c
    :goto_4
    sget-object p1, Lf0/f;->d:Lf0/f;

    .line 217
    .line 218
    :goto_5
    return-object p1
.end method

.method public final i(LV/o;)I
    .locals 4

    .line 1
    invoke-virtual {p0}, Lf0/A;->q()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p1, LV/o;->n:Ljava/lang/String;

    .line 5
    .line 6
    const-string v1, "audio/raw"

    .line 7
    .line 8
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    const/4 v1, 0x0

    .line 13
    const/4 v2, 0x2

    .line 14
    if-eqz v0, :cond_2

    .line 15
    .line 16
    iget p1, p1, LV/o;->E:I

    .line 17
    .line 18
    invoke-static {p1}, LY/x;->H(I)Z

    .line 19
    .line 20
    .line 21
    move-result v0

    .line 22
    if-nez v0, :cond_0

    .line 23
    .line 24
    const-string v0, "Invalid PCM encoding: "

    .line 25
    .line 26
    const-string v2, "DefaultAudioSink"

    .line 27
    .line 28
    invoke-static {p1, v0, v2}, LE/h;->s(ILjava/lang/String;Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    return v1

    .line 32
    :cond_0
    if-eq p1, v2, :cond_1

    .line 33
    .line 34
    const/4 p1, 0x1

    .line 35
    return p1

    .line 36
    :cond_1
    return v2

    .line 37
    :cond_2
    iget-object v0, p0, Lf0/A;->w:Lf0/b;

    .line 38
    .line 39
    iget-object v3, p0, Lf0/A;->z:LV/c;

    .line 40
    .line 41
    invoke-virtual {v0, v3, p1}, Lf0/b;->d(LV/c;LV/o;)Landroid/util/Pair;

    .line 42
    .line 43
    .line 44
    move-result-object p1

    .line 45
    if-eqz p1, :cond_3

    .line 46
    .line 47
    return v2

    .line 48
    :cond_3
    return v1
.end method

.method public final j()J
    .locals 5

    .line 1
    iget-object v0, p0, Lf0/A;->t:Lf0/u;

    .line 2
    .line 3
    iget v1, v0, Lf0/u;->c:I

    .line 4
    .line 5
    if-nez v1, :cond_0

    .line 6
    .line 7
    iget-wide v1, p0, Lf0/A;->G:J

    .line 8
    .line 9
    iget v0, v0, Lf0/u;->b:I

    .line 10
    .line 11
    int-to-long v3, v0

    .line 12
    div-long/2addr v1, v3

    .line 13
    goto :goto_0

    .line 14
    :cond_0
    iget-wide v1, p0, Lf0/A;->H:J

    .line 15
    .line 16
    :goto_0
    return-wide v1
.end method

.method public final k()J
    .locals 7

    .line 1
    iget-object v0, p0, Lf0/A;->t:Lf0/u;

    .line 2
    .line 3
    iget v1, v0, Lf0/u;->c:I

    .line 4
    .line 5
    if-nez v1, :cond_0

    .line 6
    .line 7
    iget-wide v1, p0, Lf0/A;->I:J

    .line 8
    .line 9
    iget v0, v0, Lf0/u;->d:I

    .line 10
    .line 11
    int-to-long v3, v0

    .line 12
    sget v0, LY/x;->a:I

    .line 13
    .line 14
    add-long/2addr v1, v3

    .line 15
    const-wide/16 v5, 0x1

    .line 16
    .line 17
    sub-long/2addr v1, v5

    .line 18
    div-long/2addr v1, v3

    .line 19
    goto :goto_0

    .line 20
    :cond_0
    iget-wide v1, p0, Lf0/A;->J:J

    .line 21
    .line 22
    :goto_0
    return-wide v1
.end method

.method public final l(Ljava/nio/ByteBuffer;JI)Z
    .locals 23

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v0, p1

    .line 4
    .line 5
    move-wide/from16 v2, p2

    .line 6
    .line 7
    move/from16 v4, p4

    .line 8
    .line 9
    iget-object v5, v1, Lf0/A;->P:Ljava/nio/ByteBuffer;

    .line 10
    .line 11
    const/4 v6, 0x1

    .line 12
    const/4 v7, 0x0

    .line 13
    if-eqz v5, :cond_1

    .line 14
    .line 15
    if-ne v0, v5, :cond_0

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_0
    const/4 v5, 0x0

    .line 19
    goto :goto_1

    .line 20
    :cond_1
    :goto_0
    const/4 v5, 0x1

    .line 21
    :goto_1
    invoke-static {v5}, LY/l;->d(Z)V

    .line 22
    .line 23
    .line 24
    iget-object v5, v1, Lf0/A;->s:Lf0/u;

    .line 25
    .line 26
    const/4 v8, 0x0

    .line 27
    const/4 v9, 0x3

    .line 28
    iget-object v10, v1, Lf0/A;->g:Lf0/q;

    .line 29
    .line 30
    if-eqz v5, :cond_7

    .line 31
    .line 32
    invoke-virtual/range {p0 .. p0}, Lf0/A;->f()Z

    .line 33
    .line 34
    .line 35
    move-result v5

    .line 36
    if-nez v5, :cond_2

    .line 37
    .line 38
    return v7

    .line 39
    :cond_2
    iget-object v5, v1, Lf0/A;->s:Lf0/u;

    .line 40
    .line 41
    iget-object v11, v1, Lf0/A;->t:Lf0/u;

    .line 42
    .line 43
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 44
    .line 45
    .line 46
    iget v12, v11, Lf0/u;->c:I

    .line 47
    .line 48
    iget v13, v5, Lf0/u;->c:I

    .line 49
    .line 50
    if-ne v12, v13, :cond_4

    .line 51
    .line 52
    iget v12, v11, Lf0/u;->g:I

    .line 53
    .line 54
    iget v13, v5, Lf0/u;->g:I

    .line 55
    .line 56
    if-ne v12, v13, :cond_4

    .line 57
    .line 58
    iget v12, v11, Lf0/u;->e:I

    .line 59
    .line 60
    iget v13, v5, Lf0/u;->e:I

    .line 61
    .line 62
    if-ne v12, v13, :cond_4

    .line 63
    .line 64
    iget v12, v11, Lf0/u;->f:I

    .line 65
    .line 66
    iget v13, v5, Lf0/u;->f:I

    .line 67
    .line 68
    if-ne v12, v13, :cond_4

    .line 69
    .line 70
    iget v12, v11, Lf0/u;->d:I

    .line 71
    .line 72
    iget v13, v5, Lf0/u;->d:I

    .line 73
    .line 74
    if-ne v12, v13, :cond_4

    .line 75
    .line 76
    iget-boolean v12, v11, Lf0/u;->j:Z

    .line 77
    .line 78
    iget-boolean v13, v5, Lf0/u;->j:Z

    .line 79
    .line 80
    if-ne v12, v13, :cond_4

    .line 81
    .line 82
    iget-boolean v11, v11, Lf0/u;->k:Z

    .line 83
    .line 84
    iget-boolean v5, v5, Lf0/u;->k:Z

    .line 85
    .line 86
    if-ne v11, v5, :cond_4

    .line 87
    .line 88
    iget-object v5, v1, Lf0/A;->s:Lf0/u;

    .line 89
    .line 90
    iput-object v5, v1, Lf0/A;->t:Lf0/u;

    .line 91
    .line 92
    iput-object v8, v1, Lf0/A;->s:Lf0/u;

    .line 93
    .line 94
    iget-object v5, v1, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 95
    .line 96
    if-eqz v5, :cond_6

    .line 97
    .line 98
    invoke-static {v5}, Lf0/A;->p(Landroid/media/AudioTrack;)Z

    .line 99
    .line 100
    .line 101
    move-result v5

    .line 102
    if-eqz v5, :cond_6

    .line 103
    .line 104
    iget-object v5, v1, Lf0/A;->t:Lf0/u;

    .line 105
    .line 106
    iget-boolean v5, v5, Lf0/u;->k:Z

    .line 107
    .line 108
    if-eqz v5, :cond_6

    .line 109
    .line 110
    iget-object v5, v1, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 111
    .line 112
    invoke-virtual {v5}, Landroid/media/AudioTrack;->getPlayState()I

    .line 113
    .line 114
    .line 115
    move-result v5

    .line 116
    if-ne v5, v9, :cond_3

    .line 117
    .line 118
    iget-object v5, v1, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 119
    .line 120
    invoke-static {v5}, LE/l0;->o(Landroid/media/AudioTrack;)V

    .line 121
    .line 122
    .line 123
    iput-boolean v6, v10, Lf0/q;->G:Z

    .line 124
    .line 125
    iget-object v5, v10, Lf0/q;->e:Lf0/p;

    .line 126
    .line 127
    if-eqz v5, :cond_3

    .line 128
    .line 129
    iget-object v5, v5, Lf0/p;->a:Lf0/o;

    .line 130
    .line 131
    if-eqz v5, :cond_3

    .line 132
    .line 133
    iput-boolean v6, v5, Lf0/o;->f:Z

    .line 134
    .line 135
    :cond_3
    iget-object v5, v1, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 136
    .line 137
    iget-object v11, v1, Lf0/A;->t:Lf0/u;

    .line 138
    .line 139
    iget-object v11, v11, Lf0/u;->a:LV/o;

    .line 140
    .line 141
    iget v12, v11, LV/o;->F:I

    .line 142
    .line 143
    iget v11, v11, LV/o;->G:I

    .line 144
    .line 145
    invoke-static {v5, v12, v11}, LE/l0;->p(Landroid/media/AudioTrack;II)V

    .line 146
    .line 147
    .line 148
    iput-boolean v6, v1, Lf0/A;->e0:Z

    .line 149
    .line 150
    goto :goto_2

    .line 151
    :cond_4
    invoke-virtual/range {p0 .. p0}, Lf0/A;->s()V

    .line 152
    .line 153
    .line 154
    invoke-virtual/range {p0 .. p0}, Lf0/A;->m()Z

    .line 155
    .line 156
    .line 157
    move-result v5

    .line 158
    if-eqz v5, :cond_5

    .line 159
    .line 160
    return v7

    .line 161
    :cond_5
    invoke-virtual/range {p0 .. p0}, Lf0/A;->g()V

    .line 162
    .line 163
    .line 164
    :cond_6
    :goto_2
    invoke-virtual {v1, v2, v3}, Lf0/A;->a(J)V

    .line 165
    .line 166
    .line 167
    :cond_7
    invoke-virtual/range {p0 .. p0}, Lf0/A;->o()Z

    .line 168
    .line 169
    .line 170
    move-result v5

    .line 171
    iget-object v11, v1, Lf0/A;->l:Lf0/x;

    .line 172
    .line 173
    if-nez v5, :cond_9

    .line 174
    .line 175
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Lf0/A;->n()Z

    .line 176
    .line 177
    .line 178
    move-result v5
    :try_end_0
    .catch Lf0/l; {:try_start_0 .. :try_end_0} :catch_0

    .line 179
    if-nez v5, :cond_9

    .line 180
    .line 181
    return v7

    .line 182
    :catch_0
    move-exception v0

    .line 183
    move-object v2, v0

    .line 184
    iget-boolean v0, v2, Lf0/l;->h:Z

    .line 185
    .line 186
    if-nez v0, :cond_8

    .line 187
    .line 188
    invoke-virtual {v11, v2}, Lf0/x;->a(Ljava/lang/Exception;)V

    .line 189
    .line 190
    .line 191
    return v7

    .line 192
    :cond_8
    throw v2

    .line 193
    :cond_9
    iput-object v8, v11, Lf0/x;->a:Ljava/lang/Exception;

    .line 194
    .line 195
    const-wide v12, -0x7fffffffffffffffL    # -4.9E-324

    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    iput-wide v12, v11, Lf0/x;->b:J

    .line 201
    .line 202
    iput-wide v12, v11, Lf0/x;->c:J

    .line 203
    .line 204
    iget-boolean v5, v1, Lf0/A;->M:Z

    .line 205
    .line 206
    const-wide/16 v14, 0x0

    .line 207
    .line 208
    if-eqz v5, :cond_b

    .line 209
    .line 210
    invoke-static {v14, v15, v2, v3}, Ljava/lang/Math;->max(JJ)J

    .line 211
    .line 212
    .line 213
    move-result-wide v12

    .line 214
    iput-wide v12, v1, Lf0/A;->N:J

    .line 215
    .line 216
    iput-boolean v7, v1, Lf0/A;->L:Z

    .line 217
    .line 218
    iput-boolean v7, v1, Lf0/A;->M:Z

    .line 219
    .line 220
    invoke-virtual/range {p0 .. p0}, Lf0/A;->x()Z

    .line 221
    .line 222
    .line 223
    move-result v5

    .line 224
    if-eqz v5, :cond_a

    .line 225
    .line 226
    invoke-virtual/range {p0 .. p0}, Lf0/A;->v()V

    .line 227
    .line 228
    .line 229
    :cond_a
    invoke-virtual {v1, v2, v3}, Lf0/A;->a(J)V

    .line 230
    .line 231
    .line 232
    iget-boolean v5, v1, Lf0/A;->V:Z

    .line 233
    .line 234
    if-eqz v5, :cond_b

    .line 235
    .line 236
    invoke-virtual/range {p0 .. p0}, Lf0/A;->r()V

    .line 237
    .line 238
    .line 239
    :cond_b
    invoke-virtual/range {p0 .. p0}, Lf0/A;->k()J

    .line 240
    .line 241
    .line 242
    move-result-wide v11

    .line 243
    iget-object v5, v10, Lf0/q;->c:Landroid/media/AudioTrack;

    .line 244
    .line 245
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 246
    .line 247
    .line 248
    invoke-virtual {v5}, Landroid/media/AudioTrack;->getPlayState()I

    .line 249
    .line 250
    .line 251
    move-result v5

    .line 252
    iget-boolean v13, v10, Lf0/q;->g:Z

    .line 253
    .line 254
    const/4 v8, 0x2

    .line 255
    if-eqz v13, :cond_d

    .line 256
    .line 257
    if-ne v5, v8, :cond_c

    .line 258
    .line 259
    iput-boolean v7, v10, Lf0/q;->o:Z

    .line 260
    .line 261
    goto :goto_3

    .line 262
    :cond_c
    if-ne v5, v6, :cond_d

    .line 263
    .line 264
    invoke-virtual {v10}, Lf0/q;->b()J

    .line 265
    .line 266
    .line 267
    move-result-wide v16

    .line 268
    cmp-long v13, v16, v14

    .line 269
    .line 270
    if-nez v13, :cond_d

    .line 271
    .line 272
    :goto_3
    return v7

    .line 273
    :cond_d
    iget-boolean v13, v10, Lf0/q;->o:Z

    .line 274
    .line 275
    invoke-virtual {v10, v11, v12}, Lf0/q;->c(J)Z

    .line 276
    .line 277
    .line 278
    move-result v11

    .line 279
    iput-boolean v11, v10, Lf0/q;->o:Z

    .line 280
    .line 281
    if-eqz v13, :cond_e

    .line 282
    .line 283
    if-nez v11, :cond_e

    .line 284
    .line 285
    if-eq v5, v6, :cond_e

    .line 286
    .line 287
    iget v5, v10, Lf0/q;->d:I

    .line 288
    .line 289
    iget-wide v11, v10, Lf0/q;->h:J

    .line 290
    .line 291
    invoke-static {v11, v12}, LY/x;->W(J)J

    .line 292
    .line 293
    .line 294
    move-result-wide v19

    .line 295
    iget-object v11, v10, Lf0/q;->a:LE/d;

    .line 296
    .line 297
    iget-object v11, v11, LE/d;->h:Ljava/lang/Object;

    .line 298
    .line 299
    check-cast v11, Lf0/A;

    .line 300
    .line 301
    iget-object v12, v11, Lf0/A;->r:LE/d;

    .line 302
    .line 303
    if-eqz v12, :cond_e

    .line 304
    .line 305
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 306
    .line 307
    .line 308
    move-result-wide v12

    .line 309
    iget-wide v14, v11, Lf0/A;->c0:J

    .line 310
    .line 311
    sub-long v21, v12, v14

    .line 312
    .line 313
    iget-object v11, v11, Lf0/A;->r:LE/d;

    .line 314
    .line 315
    iget-object v11, v11, LE/d;->h:Ljava/lang/Object;

    .line 316
    .line 317
    check-cast v11, Lf0/C;

    .line 318
    .line 319
    iget-object v11, v11, Lf0/C;->K0:Lf0/i;

    .line 320
    .line 321
    iget-object v12, v11, Lf0/i;->b:Landroid/os/Handler;

    .line 322
    .line 323
    if-eqz v12, :cond_e

    .line 324
    .line 325
    new-instance v13, Lf0/g;

    .line 326
    .line 327
    move-object/from16 v16, v13

    .line 328
    .line 329
    move-object/from16 v17, v11

    .line 330
    .line 331
    move/from16 v18, v5

    .line 332
    .line 333
    invoke-direct/range {v16 .. v22}, Lf0/g;-><init>(Lf0/i;IJJ)V

    .line 334
    .line 335
    .line 336
    invoke-virtual {v12, v13}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 337
    .line 338
    .line 339
    :cond_e
    iget-object v5, v1, Lf0/A;->P:Ljava/nio/ByteBuffer;

    .line 340
    .line 341
    if-nez v5, :cond_37

    .line 342
    .line 343
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    .line 344
    .line 345
    .line 346
    move-result-object v5

    .line 347
    sget-object v11, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    .line 348
    .line 349
    if-ne v5, v11, :cond_f

    .line 350
    .line 351
    const/4 v5, 0x1

    .line 352
    goto :goto_4

    .line 353
    :cond_f
    const/4 v5, 0x0

    .line 354
    :goto_4
    invoke-static {v5}, LY/l;->d(Z)V

    .line 355
    .line 356
    .line 357
    invoke-virtual/range {p1 .. p1}, Ljava/nio/Buffer;->hasRemaining()Z

    .line 358
    .line 359
    .line 360
    move-result v5

    .line 361
    if-nez v5, :cond_10

    .line 362
    .line 363
    return v6

    .line 364
    :cond_10
    iget-object v5, v1, Lf0/A;->t:Lf0/u;

    .line 365
    .line 366
    iget v11, v5, Lf0/u;->c:I

    .line 367
    .line 368
    if-eqz v11, :cond_2f

    .line 369
    .line 370
    iget v11, v1, Lf0/A;->K:I

    .line 371
    .line 372
    if-nez v11, :cond_2f

    .line 373
    .line 374
    const/16 v11, 0x14

    .line 375
    .line 376
    const/4 v12, 0x5

    .line 377
    iget v5, v5, Lf0/u;->g:I

    .line 378
    .line 379
    if-eq v5, v11, :cond_29

    .line 380
    .line 381
    const/16 v11, 0x1e

    .line 382
    .line 383
    const/4 v13, -0x2

    .line 384
    const/16 v14, 0x400

    .line 385
    .line 386
    const/4 v15, -0x1

    .line 387
    if-eq v5, v11, :cond_21

    .line 388
    .line 389
    const/16 v11, 0xa

    .line 390
    .line 391
    packed-switch v5, :pswitch_data_0

    .line 392
    .line 393
    .line 394
    const/16 v8, 0x10

    .line 395
    .line 396
    packed-switch v5, :pswitch_data_1

    .line 397
    .line 398
    .line 399
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 400
    .line 401
    const-string v2, "Unexpected audio encoding: "

    .line 402
    .line 403
    invoke-static {v5, v2}, LE/h;->k(ILjava/lang/String;)Ljava/lang/String;

    .line 404
    .line 405
    .line 406
    move-result-object v2

    .line 407
    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 408
    .line 409
    .line 410
    throw v0

    .line 411
    :pswitch_0
    new-array v5, v8, [B

    .line 412
    .line 413
    invoke-virtual/range {p1 .. p1}, Ljava/nio/Buffer;->position()I

    .line 414
    .line 415
    .line 416
    move-result v9

    .line 417
    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 418
    .line 419
    .line 420
    invoke-virtual {v0, v9}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 421
    .line 422
    .line 423
    new-instance v9, LT0/f;

    .line 424
    .line 425
    invoke-direct {v9, v5, v8}, LT0/f;-><init>([BI)V

    .line 426
    .line 427
    .line 428
    invoke-static {v9}, Lv0/b;->m(LT0/f;)Lt0/e;

    .line 429
    .line 430
    .line 431
    move-result-object v5

    .line 432
    iget v14, v5, Lt0/e;->c:I

    .line 433
    .line 434
    goto/16 :goto_19

    .line 435
    .line 436
    :pswitch_1
    const/16 v14, 0x200

    .line 437
    .line 438
    goto/16 :goto_19

    .line 439
    .line 440
    :pswitch_2
    invoke-virtual/range {p1 .. p1}, Ljava/nio/Buffer;->position()I

    .line 441
    .line 442
    .line 443
    move-result v5

    .line 444
    invoke-virtual/range {p1 .. p1}, Ljava/nio/Buffer;->limit()I

    .line 445
    .line 446
    .line 447
    move-result v9

    .line 448
    sub-int/2addr v9, v11

    .line 449
    move v11, v5

    .line 450
    :goto_5
    if-gt v11, v9, :cond_13

    .line 451
    .line 452
    add-int/lit8 v12, v11, 0x4

    .line 453
    .line 454
    invoke-virtual {v0, v12}, Ljava/nio/ByteBuffer;->getInt(I)I

    .line 455
    .line 456
    .line 457
    move-result v12

    .line 458
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    .line 459
    .line 460
    .line 461
    move-result-object v14

    .line 462
    sget-object v7, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    .line 463
    .line 464
    if-ne v14, v7, :cond_11

    .line 465
    .line 466
    goto :goto_6

    .line 467
    :cond_11
    invoke-static {v12}, Ljava/lang/Integer;->reverseBytes(I)I

    .line 468
    .line 469
    .line 470
    move-result v12

    .line 471
    :goto_6
    and-int/lit8 v7, v12, -0x2

    .line 472
    .line 473
    const v12, -0x78d9046

    .line 474
    .line 475
    .line 476
    if-ne v7, v12, :cond_12

    .line 477
    .line 478
    sub-int/2addr v11, v5

    .line 479
    goto :goto_7

    .line 480
    :cond_12
    add-int/lit8 v11, v11, 0x1

    .line 481
    .line 482
    const/4 v7, 0x0

    .line 483
    goto :goto_5

    .line 484
    :cond_13
    const/4 v11, -0x1

    .line 485
    :goto_7
    if-ne v11, v15, :cond_14

    .line 486
    .line 487
    const/4 v14, 0x0

    .line 488
    goto/16 :goto_19

    .line 489
    .line 490
    :cond_14
    invoke-virtual/range {p1 .. p1}, Ljava/nio/Buffer;->position()I

    .line 491
    .line 492
    .line 493
    move-result v5

    .line 494
    add-int/2addr v5, v11

    .line 495
    add-int/lit8 v5, v5, 0x7

    .line 496
    .line 497
    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->get(I)B

    .line 498
    .line 499
    .line 500
    move-result v5

    .line 501
    and-int/lit16 v5, v5, 0xff

    .line 502
    .line 503
    const/16 v7, 0xbb

    .line 504
    .line 505
    if-ne v5, v7, :cond_15

    .line 506
    .line 507
    const/4 v5, 0x1

    .line 508
    goto :goto_8

    .line 509
    :cond_15
    const/4 v5, 0x0

    .line 510
    :goto_8
    invoke-virtual/range {p1 .. p1}, Ljava/nio/Buffer;->position()I

    .line 511
    .line 512
    .line 513
    move-result v7

    .line 514
    add-int/2addr v7, v11

    .line 515
    if-eqz v5, :cond_16

    .line 516
    .line 517
    const/16 v5, 0x9

    .line 518
    .line 519
    goto :goto_9

    .line 520
    :cond_16
    const/16 v5, 0x8

    .line 521
    .line 522
    :goto_9
    add-int/2addr v7, v5

    .line 523
    invoke-virtual {v0, v7}, Ljava/nio/ByteBuffer;->get(I)B

    .line 524
    .line 525
    .line 526
    move-result v5

    .line 527
    shr-int/lit8 v5, v5, 0x4

    .line 528
    .line 529
    and-int/lit8 v5, v5, 0x7

    .line 530
    .line 531
    const/16 v7, 0x28

    .line 532
    .line 533
    shl-int v5, v7, v5

    .line 534
    .line 535
    mul-int/lit8 v5, v5, 0x10

    .line 536
    .line 537
    :goto_a
    move v14, v5

    .line 538
    goto/16 :goto_19

    .line 539
    .line 540
    :pswitch_3
    const/16 v14, 0x800

    .line 541
    .line 542
    goto/16 :goto_19

    .line 543
    .line 544
    :pswitch_4
    invoke-virtual/range {p1 .. p1}, Ljava/nio/Buffer;->position()I

    .line 545
    .line 546
    .line 547
    move-result v5

    .line 548
    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->getInt(I)I

    .line 549
    .line 550
    .line 551
    move-result v5

    .line 552
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    .line 553
    .line 554
    .line 555
    move-result-object v7

    .line 556
    sget-object v12, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    .line 557
    .line 558
    if-ne v7, v12, :cond_17

    .line 559
    .line 560
    goto :goto_b

    .line 561
    :cond_17
    invoke-static {v5}, Ljava/lang/Integer;->reverseBytes(I)I

    .line 562
    .line 563
    .line 564
    move-result v5

    .line 565
    :goto_b
    const/high16 v7, -0x200000

    .line 566
    .line 567
    and-int v12, v5, v7

    .line 568
    .line 569
    if-ne v12, v7, :cond_18

    .line 570
    .line 571
    ushr-int/lit8 v7, v5, 0x13

    .line 572
    .line 573
    and-int/2addr v7, v9

    .line 574
    if-ne v7, v6, :cond_19

    .line 575
    .line 576
    :cond_18
    :goto_c
    const/4 v14, -0x1

    .line 577
    goto :goto_e

    .line 578
    :cond_19
    ushr-int/lit8 v12, v5, 0x11

    .line 579
    .line 580
    and-int/2addr v12, v9

    .line 581
    if-nez v12, :cond_1a

    .line 582
    .line 583
    goto :goto_c

    .line 584
    :cond_1a
    ushr-int/lit8 v13, v5, 0xc

    .line 585
    .line 586
    const/16 v14, 0xf

    .line 587
    .line 588
    and-int/2addr v13, v14

    .line 589
    ushr-int/2addr v5, v11

    .line 590
    and-int/2addr v5, v9

    .line 591
    if-eqz v13, :cond_18

    .line 592
    .line 593
    if-eq v13, v14, :cond_18

    .line 594
    .line 595
    if-ne v5, v9, :cond_1b

    .line 596
    .line 597
    goto :goto_c

    .line 598
    :cond_1b
    const/16 v5, 0x480

    .line 599
    .line 600
    if-eq v12, v6, :cond_1d

    .line 601
    .line 602
    if-eq v12, v8, :cond_1f

    .line 603
    .line 604
    if-ne v12, v9, :cond_1c

    .line 605
    .line 606
    const/16 v5, 0x180

    .line 607
    .line 608
    goto :goto_d

    .line 609
    :cond_1c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 610
    .line 611
    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    .line 612
    .line 613
    .line 614
    throw v0

    .line 615
    :cond_1d
    if-ne v7, v9, :cond_1e

    .line 616
    .line 617
    goto :goto_d

    .line 618
    :cond_1e
    const/16 v5, 0x240

    .line 619
    .line 620
    :cond_1f
    :goto_d
    move v14, v5

    .line 621
    :goto_e
    if-eq v14, v15, :cond_20

    .line 622
    .line 623
    goto/16 :goto_19

    .line 624
    .line 625
    :cond_20
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 626
    .line 627
    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    .line 628
    .line 629
    .line 630
    throw v0

    .line 631
    :cond_21
    :pswitch_5
    const/4 v5, 0x0

    .line 632
    goto :goto_10

    .line 633
    :pswitch_6
    invoke-virtual/range {p1 .. p1}, Ljava/nio/Buffer;->position()I

    .line 634
    .line 635
    .line 636
    move-result v5

    .line 637
    add-int/2addr v5, v12

    .line 638
    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->get(I)B

    .line 639
    .line 640
    .line 641
    move-result v5

    .line 642
    and-int/lit16 v5, v5, 0xf8

    .line 643
    .line 644
    shr-int/2addr v5, v9

    .line 645
    if-le v5, v11, :cond_23

    .line 646
    .line 647
    invoke-virtual/range {p1 .. p1}, Ljava/nio/Buffer;->position()I

    .line 648
    .line 649
    .line 650
    move-result v5

    .line 651
    add-int/lit8 v5, v5, 0x4

    .line 652
    .line 653
    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->get(I)B

    .line 654
    .line 655
    .line 656
    move-result v5

    .line 657
    and-int/lit16 v5, v5, 0xc0

    .line 658
    .line 659
    shr-int/lit8 v5, v5, 0x6

    .line 660
    .line 661
    if-ne v5, v9, :cond_22

    .line 662
    .line 663
    goto :goto_f

    .line 664
    :cond_22
    invoke-virtual/range {p1 .. p1}, Ljava/nio/Buffer;->position()I

    .line 665
    .line 666
    .line 667
    move-result v5

    .line 668
    add-int/lit8 v5, v5, 0x4

    .line 669
    .line 670
    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->get(I)B

    .line 671
    .line 672
    .line 673
    move-result v5

    .line 674
    and-int/lit8 v5, v5, 0x30

    .line 675
    .line 676
    shr-int/lit8 v9, v5, 0x4

    .line 677
    .line 678
    :goto_f
    sget-object v5, Lv0/b;->c:[I

    .line 679
    .line 680
    aget v5, v5, v9

    .line 681
    .line 682
    mul-int/lit16 v5, v5, 0x100

    .line 683
    .line 684
    goto/16 :goto_a

    .line 685
    .line 686
    :cond_23
    const/16 v5, 0x600

    .line 687
    .line 688
    const/16 v14, 0x600

    .line 689
    .line 690
    goto/16 :goto_19

    .line 691
    .line 692
    :goto_10
    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->getInt(I)I

    .line 693
    .line 694
    .line 695
    move-result v7

    .line 696
    const v9, -0xde4bec0

    .line 697
    .line 698
    .line 699
    if-eq v7, v9, :cond_2e

    .line 700
    .line 701
    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->getInt(I)I

    .line 702
    .line 703
    .line 704
    move-result v7

    .line 705
    const v9, -0x17bd3b8f

    .line 706
    .line 707
    .line 708
    if-ne v7, v9, :cond_24

    .line 709
    .line 710
    goto/16 :goto_19

    .line 711
    .line 712
    :cond_24
    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->getInt(I)I

    .line 713
    .line 714
    .line 715
    move-result v7

    .line 716
    const v5, 0x25205864

    .line 717
    .line 718
    .line 719
    if-ne v7, v5, :cond_25

    .line 720
    .line 721
    const/16 v14, 0x1000

    .line 722
    .line 723
    goto/16 :goto_19

    .line 724
    .line 725
    :cond_25
    invoke-virtual/range {p1 .. p1}, Ljava/nio/Buffer;->position()I

    .line 726
    .line 727
    .line 728
    move-result v5

    .line 729
    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->get(I)B

    .line 730
    .line 731
    .line 732
    move-result v7

    .line 733
    if-eq v7, v13, :cond_28

    .line 734
    .line 735
    if-eq v7, v15, :cond_27

    .line 736
    .line 737
    const/16 v9, 0x1f

    .line 738
    .line 739
    if-eq v7, v9, :cond_26

    .line 740
    .line 741
    add-int/lit8 v7, v5, 0x4

    .line 742
    .line 743
    invoke-virtual {v0, v7}, Ljava/nio/ByteBuffer;->get(I)B

    .line 744
    .line 745
    .line 746
    move-result v7

    .line 747
    and-int/2addr v7, v6

    .line 748
    shl-int/lit8 v7, v7, 0x6

    .line 749
    .line 750
    add-int/2addr v5, v12

    .line 751
    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->get(I)B

    .line 752
    .line 753
    .line 754
    move-result v5

    .line 755
    :goto_11
    and-int/lit16 v5, v5, 0xfc

    .line 756
    .line 757
    :goto_12
    shr-int/2addr v5, v8

    .line 758
    or-int/2addr v5, v7

    .line 759
    goto :goto_14

    .line 760
    :cond_26
    add-int/lit8 v7, v5, 0x5

    .line 761
    .line 762
    invoke-virtual {v0, v7}, Ljava/nio/ByteBuffer;->get(I)B

    .line 763
    .line 764
    .line 765
    move-result v7

    .line 766
    and-int/lit8 v7, v7, 0x7

    .line 767
    .line 768
    shl-int/lit8 v7, v7, 0x4

    .line 769
    .line 770
    add-int/lit8 v5, v5, 0x6

    .line 771
    .line 772
    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->get(I)B

    .line 773
    .line 774
    .line 775
    move-result v5

    .line 776
    :goto_13
    and-int/lit8 v5, v5, 0x3c

    .line 777
    .line 778
    goto :goto_12

    .line 779
    :cond_27
    add-int/lit8 v7, v5, 0x4

    .line 780
    .line 781
    invoke-virtual {v0, v7}, Ljava/nio/ByteBuffer;->get(I)B

    .line 782
    .line 783
    .line 784
    move-result v7

    .line 785
    and-int/lit8 v7, v7, 0x7

    .line 786
    .line 787
    shl-int/lit8 v7, v7, 0x4

    .line 788
    .line 789
    add-int/lit8 v5, v5, 0x7

    .line 790
    .line 791
    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->get(I)B

    .line 792
    .line 793
    .line 794
    move-result v5

    .line 795
    goto :goto_13

    .line 796
    :cond_28
    add-int/lit8 v7, v5, 0x5

    .line 797
    .line 798
    invoke-virtual {v0, v7}, Ljava/nio/ByteBuffer;->get(I)B

    .line 799
    .line 800
    .line 801
    move-result v7

    .line 802
    and-int/2addr v7, v6

    .line 803
    shl-int/lit8 v7, v7, 0x6

    .line 804
    .line 805
    add-int/lit8 v5, v5, 0x4

    .line 806
    .line 807
    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->get(I)B

    .line 808
    .line 809
    .line 810
    move-result v5

    .line 811
    goto :goto_11

    .line 812
    :goto_14
    add-int/2addr v5, v6

    .line 813
    mul-int/lit8 v14, v5, 0x20

    .line 814
    .line 815
    goto :goto_19

    .line 816
    :cond_29
    invoke-virtual {v0, v12}, Ljava/nio/ByteBuffer;->get(I)B

    .line 817
    .line 818
    .line 819
    move-result v5

    .line 820
    and-int/2addr v5, v8

    .line 821
    if-nez v5, :cond_2a

    .line 822
    .line 823
    const/4 v5, 0x0

    .line 824
    goto :goto_17

    .line 825
    :cond_2a
    const/16 v5, 0x1a

    .line 826
    .line 827
    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->get(I)B

    .line 828
    .line 829
    .line 830
    move-result v5

    .line 831
    const/16 v7, 0x1c

    .line 832
    .line 833
    const/4 v8, 0x0

    .line 834
    const/16 v9, 0x1c

    .line 835
    .line 836
    :goto_15
    if-ge v8, v5, :cond_2b

    .line 837
    .line 838
    add-int/lit8 v11, v8, 0x1b

    .line 839
    .line 840
    invoke-virtual {v0, v11}, Ljava/nio/ByteBuffer;->get(I)B

    .line 841
    .line 842
    .line 843
    move-result v11

    .line 844
    add-int/2addr v9, v11

    .line 845
    add-int/lit8 v8, v8, 0x1

    .line 846
    .line 847
    goto :goto_15

    .line 848
    :cond_2b
    add-int/lit8 v5, v9, 0x1a

    .line 849
    .line 850
    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->get(I)B

    .line 851
    .line 852
    .line 853
    move-result v5

    .line 854
    const/4 v8, 0x0

    .line 855
    :goto_16
    if-ge v8, v5, :cond_2c

    .line 856
    .line 857
    add-int/lit8 v11, v9, 0x1b

    .line 858
    .line 859
    add-int/2addr v11, v8

    .line 860
    invoke-virtual {v0, v11}, Ljava/nio/ByteBuffer;->get(I)B

    .line 861
    .line 862
    .line 863
    move-result v11

    .line 864
    add-int/2addr v7, v11

    .line 865
    add-int/lit8 v8, v8, 0x1

    .line 866
    .line 867
    goto :goto_16

    .line 868
    :cond_2c
    add-int v5, v9, v7

    .line 869
    .line 870
    :goto_17
    add-int/lit8 v7, v5, 0x1a

    .line 871
    .line 872
    invoke-virtual {v0, v7}, Ljava/nio/ByteBuffer;->get(I)B

    .line 873
    .line 874
    .line 875
    move-result v7

    .line 876
    add-int/lit8 v7, v7, 0x1b

    .line 877
    .line 878
    add-int/2addr v7, v5

    .line 879
    invoke-virtual {v0, v7}, Ljava/nio/ByteBuffer;->get(I)B

    .line 880
    .line 881
    .line 882
    move-result v5

    .line 883
    invoke-virtual/range {p1 .. p1}, Ljava/nio/Buffer;->limit()I

    .line 884
    .line 885
    .line 886
    move-result v8

    .line 887
    sub-int/2addr v8, v7

    .line 888
    if-le v8, v6, :cond_2d

    .line 889
    .line 890
    add-int/2addr v7, v6

    .line 891
    invoke-virtual {v0, v7}, Ljava/nio/ByteBuffer;->get(I)B

    .line 892
    .line 893
    .line 894
    move-result v7

    .line 895
    goto :goto_18

    .line 896
    :cond_2d
    const/4 v7, 0x0

    .line 897
    :goto_18
    invoke-static {v5, v7}, Lv0/b;->j(BB)J

    .line 898
    .line 899
    .line 900
    move-result-wide v7

    .line 901
    const-wide/32 v11, 0xbb80

    .line 902
    .line 903
    .line 904
    mul-long v7, v7, v11

    .line 905
    .line 906
    const-wide/32 v11, 0xf4240

    .line 907
    .line 908
    .line 909
    div-long/2addr v7, v11

    .line 910
    long-to-int v14, v7

    .line 911
    :cond_2e
    :goto_19
    :pswitch_7
    iput v14, v1, Lf0/A;->K:I

    .line 912
    .line 913
    if-nez v14, :cond_2f

    .line 914
    .line 915
    return v6

    .line 916
    :cond_2f
    iget-object v5, v1, Lf0/A;->A:Lf0/v;

    .line 917
    .line 918
    if-eqz v5, :cond_31

    .line 919
    .line 920
    invoke-virtual/range {p0 .. p0}, Lf0/A;->f()Z

    .line 921
    .line 922
    .line 923
    move-result v5

    .line 924
    if-nez v5, :cond_30

    .line 925
    .line 926
    const/4 v5, 0x0

    .line 927
    return v5

    .line 928
    :cond_30
    invoke-virtual {v1, v2, v3}, Lf0/A;->a(J)V

    .line 929
    .line 930
    .line 931
    const/4 v5, 0x0

    .line 932
    iput-object v5, v1, Lf0/A;->A:Lf0/v;

    .line 933
    .line 934
    :cond_31
    iget-wide v7, v1, Lf0/A;->N:J

    .line 935
    .line 936
    iget-object v5, v1, Lf0/A;->t:Lf0/u;

    .line 937
    .line 938
    invoke-virtual/range {p0 .. p0}, Lf0/A;->j()J

    .line 939
    .line 940
    .line 941
    move-result-wide v11

    .line 942
    iget-object v9, v1, Lf0/A;->d:Lf0/G;

    .line 943
    .line 944
    iget-wide v13, v9, Lf0/G;->o:J

    .line 945
    .line 946
    sub-long/2addr v11, v13

    .line 947
    iget-object v5, v5, Lf0/u;->a:LV/o;

    .line 948
    .line 949
    iget v5, v5, LV/o;->D:I

    .line 950
    .line 951
    invoke-static {v5, v11, v12}, LY/x;->P(IJ)J

    .line 952
    .line 953
    .line 954
    move-result-wide v11

    .line 955
    add-long/2addr v11, v7

    .line 956
    iget-boolean v5, v1, Lf0/A;->L:Z

    .line 957
    .line 958
    if-nez v5, :cond_33

    .line 959
    .line 960
    sub-long v7, v11, v2

    .line 961
    .line 962
    invoke-static {v7, v8}, Ljava/lang/Math;->abs(J)J

    .line 963
    .line 964
    .line 965
    move-result-wide v7

    .line 966
    const-wide/32 v13, 0x30d40

    .line 967
    .line 968
    .line 969
    cmp-long v5, v7, v13

    .line 970
    .line 971
    if-lez v5, :cond_33

    .line 972
    .line 973
    iget-object v5, v1, Lf0/A;->r:LE/d;

    .line 974
    .line 975
    if-eqz v5, :cond_32

    .line 976
    .line 977
    new-instance v7, Lf0/m;

    .line 978
    .line 979
    new-instance v8, Ljava/lang/StringBuilder;

    .line 980
    .line 981
    const-string v9, "Unexpected audio track timestamp discontinuity: expected "

    .line 982
    .line 983
    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 984
    .line 985
    .line 986
    invoke-virtual {v8, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 987
    .line 988
    .line 989
    const-string v9, ", got "

    .line 990
    .line 991
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 992
    .line 993
    .line 994
    invoke-virtual {v8, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 995
    .line 996
    .line 997
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 998
    .line 999
    .line 1000
    move-result-object v8

    .line 1001
    invoke-direct {v7, v8}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 1002
    .line 1003
    .line 1004
    invoke-virtual {v5, v7}, LE/d;->I(Ljava/lang/Exception;)V

    .line 1005
    .line 1006
    .line 1007
    :cond_32
    iput-boolean v6, v1, Lf0/A;->L:Z

    .line 1008
    .line 1009
    :cond_33
    iget-boolean v5, v1, Lf0/A;->L:Z

    .line 1010
    .line 1011
    if-eqz v5, :cond_35

    .line 1012
    .line 1013
    invoke-virtual/range {p0 .. p0}, Lf0/A;->f()Z

    .line 1014
    .line 1015
    .line 1016
    move-result v5

    .line 1017
    if-nez v5, :cond_34

    .line 1018
    .line 1019
    const/4 v5, 0x0

    .line 1020
    return v5

    .line 1021
    :cond_34
    const/4 v5, 0x0

    .line 1022
    sub-long v7, v2, v11

    .line 1023
    .line 1024
    iget-wide v11, v1, Lf0/A;->N:J

    .line 1025
    .line 1026
    add-long/2addr v11, v7

    .line 1027
    iput-wide v11, v1, Lf0/A;->N:J

    .line 1028
    .line 1029
    iput-boolean v5, v1, Lf0/A;->L:Z

    .line 1030
    .line 1031
    invoke-virtual {v1, v2, v3}, Lf0/A;->a(J)V

    .line 1032
    .line 1033
    .line 1034
    iget-object v5, v1, Lf0/A;->r:LE/d;

    .line 1035
    .line 1036
    if-eqz v5, :cond_35

    .line 1037
    .line 1038
    const-wide/16 v11, 0x0

    .line 1039
    .line 1040
    cmp-long v9, v7, v11

    .line 1041
    .line 1042
    if-eqz v9, :cond_35

    .line 1043
    .line 1044
    iget-object v5, v5, LE/d;->h:Ljava/lang/Object;

    .line 1045
    .line 1046
    check-cast v5, Lf0/C;

    .line 1047
    .line 1048
    iput-boolean v6, v5, Lf0/C;->T0:Z

    .line 1049
    .line 1050
    :cond_35
    iget-object v5, v1, Lf0/A;->t:Lf0/u;

    .line 1051
    .line 1052
    iget v5, v5, Lf0/u;->c:I

    .line 1053
    .line 1054
    if-nez v5, :cond_36

    .line 1055
    .line 1056
    iget-wide v7, v1, Lf0/A;->G:J

    .line 1057
    .line 1058
    invoke-virtual/range {p1 .. p1}, Ljava/nio/Buffer;->remaining()I

    .line 1059
    .line 1060
    .line 1061
    move-result v5

    .line 1062
    int-to-long v11, v5

    .line 1063
    add-long/2addr v7, v11

    .line 1064
    iput-wide v7, v1, Lf0/A;->G:J

    .line 1065
    .line 1066
    goto :goto_1a

    .line 1067
    :cond_36
    iget-wide v7, v1, Lf0/A;->H:J

    .line 1068
    .line 1069
    iget v5, v1, Lf0/A;->K:I

    .line 1070
    .line 1071
    int-to-long v11, v5

    .line 1072
    int-to-long v13, v4

    .line 1073
    mul-long v11, v11, v13

    .line 1074
    .line 1075
    add-long/2addr v11, v7

    .line 1076
    iput-wide v11, v1, Lf0/A;->H:J

    .line 1077
    .line 1078
    :goto_1a
    iput-object v0, v1, Lf0/A;->P:Ljava/nio/ByteBuffer;

    .line 1079
    .line 1080
    iput v4, v1, Lf0/A;->Q:I

    .line 1081
    .line 1082
    :cond_37
    invoke-virtual {v1, v2, v3}, Lf0/A;->t(J)V

    .line 1083
    .line 1084
    .line 1085
    iget-object v0, v1, Lf0/A;->P:Ljava/nio/ByteBuffer;

    .line 1086
    .line 1087
    invoke-virtual {v0}, Ljava/nio/Buffer;->hasRemaining()Z

    .line 1088
    .line 1089
    .line 1090
    move-result v0

    .line 1091
    if-nez v0, :cond_38

    .line 1092
    .line 1093
    const/4 v0, 0x0

    .line 1094
    iput-object v0, v1, Lf0/A;->P:Ljava/nio/ByteBuffer;

    .line 1095
    .line 1096
    const/4 v2, 0x0

    .line 1097
    iput v2, v1, Lf0/A;->Q:I

    .line 1098
    .line 1099
    return v6

    .line 1100
    :cond_38
    invoke-virtual/range {p0 .. p0}, Lf0/A;->k()J

    .line 1101
    .line 1102
    .line 1103
    move-result-wide v2

    .line 1104
    iget-wide v4, v10, Lf0/q;->y:J

    .line 1105
    .line 1106
    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    .line 1107
    .line 1108
    .line 1109
    .line 1110
    .line 1111
    cmp-long v0, v4, v7

    .line 1112
    .line 1113
    if-eqz v0, :cond_39

    .line 1114
    .line 1115
    const-wide/16 v4, 0x0

    .line 1116
    .line 1117
    cmp-long v0, v2, v4

    .line 1118
    .line 1119
    if-lez v0, :cond_39

    .line 1120
    .line 1121
    iget-object v0, v10, Lf0/q;->I:LY/s;

    .line 1122
    .line 1123
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1124
    .line 1125
    .line 1126
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 1127
    .line 1128
    .line 1129
    move-result-wide v2

    .line 1130
    iget-wide v4, v10, Lf0/q;->y:J

    .line 1131
    .line 1132
    sub-long/2addr v2, v4

    .line 1133
    const-wide/16 v4, 0xc8

    .line 1134
    .line 1135
    cmp-long v0, v2, v4

    .line 1136
    .line 1137
    if-ltz v0, :cond_39

    .line 1138
    .line 1139
    const-string v0, "DefaultAudioSink"

    .line 1140
    .line 1141
    const-string v2, "Resetting stalled audio track"

    .line 1142
    .line 1143
    invoke-static {v0, v2}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V

    .line 1144
    .line 1145
    .line 1146
    invoke-virtual/range {p0 .. p0}, Lf0/A;->g()V

    .line 1147
    .line 1148
    .line 1149
    return v6

    .line 1150
    :cond_39
    const/4 v2, 0x0

    .line 1151
    return v2

    .line 1152
    nop

    .line 1153
    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_6
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_7
        :pswitch_3
        :pswitch_3
    .end packed-switch

    .line 1154
    .line 1155
    .line 1156
    .line 1157
    .line 1158
    .line 1159
    .line 1160
    .line 1161
    .line 1162
    .line 1163
    .line 1164
    .line 1165
    .line 1166
    .line 1167
    .line 1168
    .line 1169
    .line 1170
    .line 1171
    .line 1172
    .line 1173
    :pswitch_data_1
    .packed-switch 0xe
        :pswitch_2
        :pswitch_1
        :pswitch_7
        :pswitch_0
        :pswitch_6
    .end packed-switch
.end method

.method public final m()Z
    .locals 3

    .line 1
    invoke-virtual {p0}, Lf0/A;->o()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_1

    .line 6
    .line 7
    sget v0, LY/x;->a:I

    .line 8
    .line 9
    const/16 v1, 0x1d

    .line 10
    .line 11
    if-lt v0, v1, :cond_0

    .line 12
    .line 13
    iget-object v0, p0, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 14
    .line 15
    invoke-static {v0}, LE/l0;->v(Landroid/media/AudioTrack;)Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    if-eqz v0, :cond_0

    .line 20
    .line 21
    iget-boolean v0, p0, Lf0/A;->U:Z

    .line 22
    .line 23
    if-nez v0, :cond_1

    .line 24
    .line 25
    :cond_0
    iget-object v0, p0, Lf0/A;->g:Lf0/q;

    .line 26
    .line 27
    invoke-virtual {p0}, Lf0/A;->k()J

    .line 28
    .line 29
    .line 30
    move-result-wide v1

    .line 31
    invoke-virtual {v0, v1, v2}, Lf0/q;->c(J)Z

    .line 32
    .line 33
    .line 34
    move-result v0

    .line 35
    if-eqz v0, :cond_1

    .line 36
    .line 37
    const/4 v0, 0x1

    .line 38
    goto :goto_0

    .line 39
    :cond_1
    const/4 v0, 0x0

    .line 40
    :goto_0
    return v0
.end method

.method public final n()Z
    .locals 20

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    iget-object v0, v1, Lf0/A;->l:Lf0/x;

    .line 4
    .line 5
    iget-object v2, v0, Lf0/x;->a:Ljava/lang/Exception;

    .line 6
    .line 7
    const/4 v3, 0x0

    .line 8
    const/4 v4, 0x1

    .line 9
    if-nez v2, :cond_1

    .line 10
    .line 11
    :cond_0
    const/4 v0, 0x0

    .line 12
    goto :goto_2

    .line 13
    :cond_1
    sget-object v2, Lf0/A;->j0:Ljava/lang/Object;

    .line 14
    .line 15
    monitor-enter v2

    .line 16
    :try_start_0
    sget v5, Lf0/A;->l0:I

    .line 17
    .line 18
    if-lez v5, :cond_2

    .line 19
    .line 20
    const/4 v5, 0x1

    .line 21
    goto :goto_0

    .line 22
    :cond_2
    const/4 v5, 0x0

    .line 23
    :goto_0
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 24
    if-eqz v5, :cond_3

    .line 25
    .line 26
    :goto_1
    const/4 v0, 0x1

    .line 27
    goto :goto_2

    .line 28
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 29
    .line 30
    .line 31
    move-result-wide v5

    .line 32
    iget-wide v7, v0, Lf0/x;->c:J

    .line 33
    .line 34
    cmp-long v0, v5, v7

    .line 35
    .line 36
    if-gez v0, :cond_0

    .line 37
    .line 38
    goto :goto_1

    .line 39
    :goto_2
    if-eqz v0, :cond_4

    .line 40
    .line 41
    return v3

    .line 42
    :cond_4
    :try_start_1
    iget-object v0, v1, Lf0/A;->t:Lf0/u;

    .line 43
    .line 44
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 45
    .line 46
    .line 47
    invoke-virtual {v1, v0}, Lf0/A;->c(Lf0/u;)Landroid/media/AudioTrack;

    .line 48
    .line 49
    .line 50
    move-result-object v0
    :try_end_1
    .catch Lf0/l; {:try_start_1 .. :try_end_1} :catch_0

    .line 51
    goto :goto_3

    .line 52
    :catch_0
    move-exception v0

    .line 53
    move-object v2, v0

    .line 54
    iget-object v0, v1, Lf0/A;->t:Lf0/u;

    .line 55
    .line 56
    iget v5, v0, Lf0/u;->h:I

    .line 57
    .line 58
    const v6, 0xf4240

    .line 59
    .line 60
    .line 61
    if-le v5, v6, :cond_10

    .line 62
    .line 63
    new-instance v5, Lf0/u;

    .line 64
    .line 65
    iget-boolean v6, v0, Lf0/u;->l:Z

    .line 66
    .line 67
    iget-object v8, v0, Lf0/u;->a:LV/o;

    .line 68
    .line 69
    iget v9, v0, Lf0/u;->b:I

    .line 70
    .line 71
    iget v10, v0, Lf0/u;->c:I

    .line 72
    .line 73
    iget v11, v0, Lf0/u;->d:I

    .line 74
    .line 75
    iget v12, v0, Lf0/u;->e:I

    .line 76
    .line 77
    iget v13, v0, Lf0/u;->f:I

    .line 78
    .line 79
    iget v14, v0, Lf0/u;->g:I

    .line 80
    .line 81
    iget-object v15, v0, Lf0/u;->i:LW/a;

    .line 82
    .line 83
    iget-boolean v7, v0, Lf0/u;->j:Z

    .line 84
    .line 85
    iget-boolean v0, v0, Lf0/u;->k:Z

    .line 86
    .line 87
    const v16, 0xf4240

    .line 88
    .line 89
    .line 90
    move/from16 v17, v7

    .line 91
    .line 92
    move-object v7, v5

    .line 93
    move-object/from16 v18, v15

    .line 94
    .line 95
    move/from16 v15, v16

    .line 96
    .line 97
    move-object/from16 v16, v18

    .line 98
    .line 99
    move/from16 v18, v0

    .line 100
    .line 101
    move/from16 v19, v6

    .line 102
    .line 103
    invoke-direct/range {v7 .. v19}, Lf0/u;-><init>(LV/o;IIIIIIILW/a;ZZZ)V

    .line 104
    .line 105
    .line 106
    :try_start_2
    invoke-virtual {v1, v5}, Lf0/A;->c(Lf0/u;)Landroid/media/AudioTrack;

    .line 107
    .line 108
    .line 109
    move-result-object v0

    .line 110
    iput-object v5, v1, Lf0/A;->t:Lf0/u;
    :try_end_2
    .catch Lf0/l; {:try_start_2 .. :try_end_2} :catch_1

    .line 111
    .line 112
    :goto_3
    iput-object v0, v1, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 113
    .line 114
    invoke-static {v0}, Lf0/A;->p(Landroid/media/AudioTrack;)Z

    .line 115
    .line 116
    .line 117
    move-result v0

    .line 118
    if-eqz v0, :cond_6

    .line 119
    .line 120
    iget-object v0, v1, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 121
    .line 122
    iget-object v2, v1, Lf0/A;->k:LE/o;

    .line 123
    .line 124
    if-nez v2, :cond_5

    .line 125
    .line 126
    new-instance v2, LE/o;

    .line 127
    .line 128
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 129
    .line 130
    .line 131
    iput-object v1, v2, LE/o;->i:Ljava/lang/Object;

    .line 132
    .line 133
    new-instance v5, Landroid/os/Handler;

    .line 134
    .line 135
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    .line 136
    .line 137
    .line 138
    move-result-object v6

    .line 139
    invoke-direct {v5, v6}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 140
    .line 141
    .line 142
    iput-object v5, v2, LE/o;->g:Ljava/lang/Object;

    .line 143
    .line 144
    new-instance v5, Lf0/z;

    .line 145
    .line 146
    invoke-direct {v5, v2}, Lf0/z;-><init>(LE/o;)V

    .line 147
    .line 148
    .line 149
    iput-object v5, v2, LE/o;->h:Ljava/lang/Object;

    .line 150
    .line 151
    iput-object v2, v1, Lf0/A;->k:LE/o;

    .line 152
    .line 153
    :cond_5
    iget-object v2, v1, Lf0/A;->k:LE/o;

    .line 154
    .line 155
    iget-object v5, v2, LE/o;->g:Ljava/lang/Object;

    .line 156
    .line 157
    check-cast v5, Landroid/os/Handler;

    .line 158
    .line 159
    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 160
    .line 161
    .line 162
    new-instance v6, Lf0/y;

    .line 163
    .line 164
    invoke-direct {v6, v5}, Lf0/y;-><init>(Landroid/os/Handler;)V

    .line 165
    .line 166
    .line 167
    iget-object v2, v2, LE/o;->h:Ljava/lang/Object;

    .line 168
    .line 169
    check-cast v2, Lf0/z;

    .line 170
    .line 171
    invoke-static {v0, v6, v2}, LE/l0;->q(Landroid/media/AudioTrack;Lf0/y;Lf0/z;)V

    .line 172
    .line 173
    .line 174
    iget-object v0, v1, Lf0/A;->t:Lf0/u;

    .line 175
    .line 176
    iget-boolean v2, v0, Lf0/u;->k:Z

    .line 177
    .line 178
    if-eqz v2, :cond_6

    .line 179
    .line 180
    iget-object v2, v1, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 181
    .line 182
    iget-object v0, v0, Lf0/u;->a:LV/o;

    .line 183
    .line 184
    iget v5, v0, LV/o;->F:I

    .line 185
    .line 186
    iget v0, v0, LV/o;->G:I

    .line 187
    .line 188
    invoke-static {v2, v5, v0}, LE/l0;->p(Landroid/media/AudioTrack;II)V

    .line 189
    .line 190
    .line 191
    :cond_6
    sget v0, LY/x;->a:I

    .line 192
    .line 193
    const/16 v2, 0x1f

    .line 194
    .line 195
    if-lt v0, v2, :cond_7

    .line 196
    .line 197
    iget-object v2, v1, Lf0/A;->q:Le0/l;

    .line 198
    .line 199
    if-eqz v2, :cond_7

    .line 200
    .line 201
    iget-object v5, v1, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 202
    .line 203
    iget-object v2, v2, Le0/l;->b:Le0/k;

    .line 204
    .line 205
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 206
    .line 207
    .line 208
    iget-object v2, v2, Le0/k;->a:Landroid/media/metrics/LogSessionId;

    .line 209
    .line 210
    invoke-static {}, LE/c;->d()Landroid/media/metrics/LogSessionId;

    .line 211
    .line 212
    .line 213
    move-result-object v6

    .line 214
    invoke-static {v2, v6}, Le0/i;->o(Landroid/media/metrics/LogSessionId;Ljava/lang/Object;)Z

    .line 215
    .line 216
    .line 217
    move-result v6

    .line 218
    if-nez v6, :cond_7

    .line 219
    .line 220
    invoke-static {v5, v2}, Le0/i;->h(Landroid/media/AudioTrack;Landroid/media/metrics/LogSessionId;)V

    .line 221
    .line 222
    .line 223
    :cond_7
    iget-object v2, v1, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 224
    .line 225
    invoke-virtual {v2}, Landroid/media/AudioTrack;->getAudioSessionId()I

    .line 226
    .line 227
    .line 228
    move-result v2

    .line 229
    iput v2, v1, Lf0/A;->X:I

    .line 230
    .line 231
    iget-object v2, v1, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 232
    .line 233
    iget-object v5, v1, Lf0/A;->t:Lf0/u;

    .line 234
    .line 235
    iget v6, v5, Lf0/u;->c:I

    .line 236
    .line 237
    const/4 v7, 0x2

    .line 238
    if-ne v6, v7, :cond_8

    .line 239
    .line 240
    const/4 v6, 0x1

    .line 241
    goto :goto_4

    .line 242
    :cond_8
    const/4 v6, 0x0

    .line 243
    :goto_4
    iget v7, v5, Lf0/u;->g:I

    .line 244
    .line 245
    iget v8, v5, Lf0/u;->d:I

    .line 246
    .line 247
    iget v5, v5, Lf0/u;->h:I

    .line 248
    .line 249
    iget-object v9, v1, Lf0/A;->g:Lf0/q;

    .line 250
    .line 251
    iput-object v2, v9, Lf0/q;->c:Landroid/media/AudioTrack;

    .line 252
    .line 253
    iput v5, v9, Lf0/q;->d:I

    .line 254
    .line 255
    new-instance v10, Lf0/p;

    .line 256
    .line 257
    invoke-direct {v10, v2}, Lf0/p;-><init>(Landroid/media/AudioTrack;)V

    .line 258
    .line 259
    .line 260
    iput-object v10, v9, Lf0/q;->e:Lf0/p;

    .line 261
    .line 262
    invoke-virtual {v2}, Landroid/media/AudioTrack;->getSampleRate()I

    .line 263
    .line 264
    .line 265
    move-result v2

    .line 266
    iput v2, v9, Lf0/q;->f:I

    .line 267
    .line 268
    const/16 v2, 0x17

    .line 269
    .line 270
    if-eqz v6, :cond_a

    .line 271
    .line 272
    if-ge v0, v2, :cond_a

    .line 273
    .line 274
    const/4 v6, 0x5

    .line 275
    if-eq v7, v6, :cond_9

    .line 276
    .line 277
    const/4 v6, 0x6

    .line 278
    if-ne v7, v6, :cond_a

    .line 279
    .line 280
    :cond_9
    const/4 v6, 0x1

    .line 281
    goto :goto_5

    .line 282
    :cond_a
    const/4 v6, 0x0

    .line 283
    :goto_5
    iput-boolean v6, v9, Lf0/q;->g:Z

    .line 284
    .line 285
    invoke-static {v7}, LY/x;->H(I)Z

    .line 286
    .line 287
    .line 288
    move-result v6

    .line 289
    iput-boolean v6, v9, Lf0/q;->p:Z

    .line 290
    .line 291
    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    .line 292
    .line 293
    .line 294
    .line 295
    .line 296
    if-eqz v6, :cond_b

    .line 297
    .line 298
    div-int/2addr v5, v8

    .line 299
    int-to-long v5, v5

    .line 300
    iget v7, v9, Lf0/q;->f:I

    .line 301
    .line 302
    invoke-static {v7, v5, v6}, LY/x;->P(IJ)J

    .line 303
    .line 304
    .line 305
    move-result-wide v5

    .line 306
    goto :goto_6

    .line 307
    :cond_b
    move-wide v5, v10

    .line 308
    :goto_6
    iput-wide v5, v9, Lf0/q;->h:J

    .line 309
    .line 310
    const-wide/16 v5, 0x0

    .line 311
    .line 312
    iput-wide v5, v9, Lf0/q;->s:J

    .line 313
    .line 314
    iput-wide v5, v9, Lf0/q;->t:J

    .line 315
    .line 316
    iput-boolean v3, v9, Lf0/q;->G:Z

    .line 317
    .line 318
    iput-wide v5, v9, Lf0/q;->H:J

    .line 319
    .line 320
    iput-wide v5, v9, Lf0/q;->u:J

    .line 321
    .line 322
    iput-boolean v3, v9, Lf0/q;->o:Z

    .line 323
    .line 324
    iput-wide v10, v9, Lf0/q;->x:J

    .line 325
    .line 326
    iput-wide v10, v9, Lf0/q;->y:J

    .line 327
    .line 328
    iput-wide v5, v9, Lf0/q;->q:J

    .line 329
    .line 330
    iput-wide v5, v9, Lf0/q;->n:J

    .line 331
    .line 332
    const/high16 v3, 0x3f800000    # 1.0f

    .line 333
    .line 334
    iput v3, v9, Lf0/q;->i:F

    .line 335
    .line 336
    invoke-virtual/range {p0 .. p0}, Lf0/A;->o()Z

    .line 337
    .line 338
    .line 339
    move-result v3

    .line 340
    if-eqz v3, :cond_c

    .line 341
    .line 342
    iget-object v3, v1, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 343
    .line 344
    iget v5, v1, Lf0/A;->O:F

    .line 345
    .line 346
    invoke-virtual {v3, v5}, Landroid/media/AudioTrack;->setVolume(F)I

    .line 347
    .line 348
    .line 349
    :cond_c
    iget-object v3, v1, Lf0/A;->Y:LV/d;

    .line 350
    .line 351
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 352
    .line 353
    .line 354
    iget-object v3, v1, Lf0/A;->Z:LE/d;

    .line 355
    .line 356
    if-eqz v3, :cond_d

    .line 357
    .line 358
    if-lt v0, v2, :cond_d

    .line 359
    .line 360
    iget-object v2, v1, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 361
    .line 362
    iget-object v3, v3, LE/d;->h:Ljava/lang/Object;

    .line 363
    .line 364
    check-cast v3, Landroid/media/AudioDeviceInfo;

    .line 365
    .line 366
    invoke-static {v2, v3}, Lf0/s;->k(Landroid/media/AudioTrack;Landroid/media/AudioDeviceInfo;)V

    .line 367
    .line 368
    .line 369
    iget-object v2, v1, Lf0/A;->x:Lf0/e;

    .line 370
    .line 371
    if-eqz v2, :cond_d

    .line 372
    .line 373
    iget-object v3, v1, Lf0/A;->Z:LE/d;

    .line 374
    .line 375
    iget-object v3, v3, LE/d;->h:Ljava/lang/Object;

    .line 376
    .line 377
    check-cast v3, Landroid/media/AudioDeviceInfo;

    .line 378
    .line 379
    invoke-virtual {v2, v3}, Lf0/e;->b(Landroid/media/AudioDeviceInfo;)V

    .line 380
    .line 381
    .line 382
    :cond_d
    const/16 v2, 0x18

    .line 383
    .line 384
    if-lt v0, v2, :cond_e

    .line 385
    .line 386
    iget-object v0, v1, Lf0/A;->x:Lf0/e;

    .line 387
    .line 388
    if-eqz v0, :cond_e

    .line 389
    .line 390
    new-instance v2, LE/o;

    .line 391
    .line 392
    iget-object v3, v1, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 393
    .line 394
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 395
    .line 396
    .line 397
    iput-object v3, v2, LE/o;->g:Ljava/lang/Object;

    .line 398
    .line 399
    iput-object v0, v2, LE/o;->h:Ljava/lang/Object;

    .line 400
    .line 401
    new-instance v0, Lf0/w;

    .line 402
    .line 403
    invoke-direct {v0, v2}, Lf0/w;-><init>(LE/o;)V

    .line 404
    .line 405
    .line 406
    iput-object v0, v2, LE/o;->i:Ljava/lang/Object;

    .line 407
    .line 408
    new-instance v0, Landroid/os/Handler;

    .line 409
    .line 410
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    .line 411
    .line 412
    .line 413
    move-result-object v5

    .line 414
    invoke-direct {v0, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 415
    .line 416
    .line 417
    iget-object v5, v2, LE/o;->i:Ljava/lang/Object;

    .line 418
    .line 419
    check-cast v5, Lf0/w;

    .line 420
    .line 421
    invoke-static {v3, v5, v0}, LA/g;->u(Landroid/media/AudioTrack;Lf0/w;Landroid/os/Handler;)V

    .line 422
    .line 423
    .line 424
    iput-object v2, v1, Lf0/A;->y:LE/o;

    .line 425
    .line 426
    :cond_e
    iput-boolean v4, v1, Lf0/A;->M:Z

    .line 427
    .line 428
    iget-object v0, v1, Lf0/A;->r:LE/d;

    .line 429
    .line 430
    if-eqz v0, :cond_f

    .line 431
    .line 432
    iget-object v2, v1, Lf0/A;->t:Lf0/u;

    .line 433
    .line 434
    invoke-virtual {v2}, Lf0/u;->a()Lf0/j;

    .line 435
    .line 436
    .line 437
    move-result-object v2

    .line 438
    iget-object v0, v0, LE/d;->h:Ljava/lang/Object;

    .line 439
    .line 440
    check-cast v0, Lf0/C;

    .line 441
    .line 442
    iget-object v0, v0, Lf0/C;->K0:Lf0/i;

    .line 443
    .line 444
    iget-object v3, v0, Lf0/i;->b:Landroid/os/Handler;

    .line 445
    .line 446
    if-eqz v3, :cond_f

    .line 447
    .line 448
    new-instance v5, Lf0/g;

    .line 449
    .line 450
    const/4 v6, 0x1

    .line 451
    invoke-direct {v5, v0, v2, v6}, Lf0/g;-><init>(Lf0/i;Ljava/lang/Object;I)V

    .line 452
    .line 453
    .line 454
    invoke-virtual {v3, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 455
    .line 456
    .line 457
    :cond_f
    return v4

    .line 458
    :catch_1
    move-exception v0

    .line 459
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 460
    .line 461
    .line 462
    :cond_10
    iget-object v0, v1, Lf0/A;->t:Lf0/u;

    .line 463
    .line 464
    iget v0, v0, Lf0/u;->c:I

    .line 465
    .line 466
    if-ne v0, v4, :cond_11

    .line 467
    .line 468
    iput-boolean v4, v1, Lf0/A;->d0:Z

    .line 469
    .line 470
    :cond_11
    throw v2

    .line 471
    :catchall_0
    move-exception v0

    .line 472
    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 473
    throw v0
.end method

.method public final o()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    const/4 v0, 0x1

    .line 6
    goto :goto_0

    .line 7
    :cond_0
    const/4 v0, 0x0

    .line 8
    :goto_0
    return v0
.end method

.method public final q()V
    .locals 6

    .line 1
    iget-object v0, p0, Lf0/A;->x:Lf0/e;

    .line 2
    .line 3
    if-nez v0, :cond_3

    .line 4
    .line 5
    iget-object v0, p0, Lf0/A;->a:Lh/l;

    .line 6
    .line 7
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    iput-object v1, p0, Lf0/A;->f0:Landroid/os/Looper;

    .line 12
    .line 13
    new-instance v1, Lf0/e;

    .line 14
    .line 15
    new-instance v2, LA0/a;

    .line 16
    .line 17
    const/16 v3, 0x11

    .line 18
    .line 19
    invoke-direct {v2, v3, p0}, LA0/a;-><init>(ILjava/lang/Object;)V

    .line 20
    .line 21
    .line 22
    iget-object v3, p0, Lf0/A;->z:LV/c;

    .line 23
    .line 24
    iget-object v4, p0, Lf0/A;->Z:LE/d;

    .line 25
    .line 26
    invoke-direct {v1, v0, v2, v3, v4}, Lf0/e;-><init>(Lh/l;LA0/a;LV/c;LE/d;)V

    .line 27
    .line 28
    .line 29
    iput-object v1, p0, Lf0/A;->x:Lf0/e;

    .line 30
    .line 31
    iget-boolean v0, v1, Lf0/e;->j:Z

    .line 32
    .line 33
    if-eqz v0, :cond_0

    .line 34
    .line 35
    iget-object v0, v1, Lf0/e;->g:Lf0/b;

    .line 36
    .line 37
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 38
    .line 39
    .line 40
    goto :goto_0

    .line 41
    :cond_0
    const/4 v0, 0x1

    .line 42
    iput-boolean v0, v1, Lf0/e;->j:Z

    .line 43
    .line 44
    iget-object v0, v1, Lf0/e;->f:Lf0/d;

    .line 45
    .line 46
    if-eqz v0, :cond_1

    .line 47
    .line 48
    iget-object v2, v0, Lf0/d;->a:Landroid/content/ContentResolver;

    .line 49
    .line 50
    iget-object v3, v0, Lf0/d;->b:Landroid/net/Uri;

    .line 51
    .line 52
    const/4 v4, 0x0

    .line 53
    invoke-virtual {v2, v3, v4, v0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 54
    .line 55
    .line 56
    :cond_1
    sget v0, LY/x;->a:I

    .line 57
    .line 58
    iget-object v2, v1, Lf0/e;->c:Landroid/os/Handler;

    .line 59
    .line 60
    const/16 v3, 0x17

    .line 61
    .line 62
    iget-object v4, v1, Lf0/e;->a:Landroid/content/Context;

    .line 63
    .line 64
    if-lt v0, v3, :cond_2

    .line 65
    .line 66
    iget-object v0, v1, Lf0/e;->d:Lf0/c;

    .line 67
    .line 68
    if-eqz v0, :cond_2

    .line 69
    .line 70
    const-string v3, "audio"

    .line 71
    .line 72
    invoke-virtual {v4, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    move-result-object v3

    .line 76
    check-cast v3, Landroid/media/AudioManager;

    .line 77
    .line 78
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 79
    .line 80
    .line 81
    invoke-static {v3, v0, v2}, LF/b;->o(Landroid/media/AudioManager;Lf0/c;Landroid/os/Handler;)V

    .line 82
    .line 83
    .line 84
    :cond_2
    new-instance v0, Landroid/content/IntentFilter;

    .line 85
    .line 86
    const-string v3, "android.media.action.HDMI_AUDIO_PLUG"

    .line 87
    .line 88
    invoke-direct {v0, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 89
    .line 90
    .line 91
    const/4 v3, 0x0

    .line 92
    iget-object v5, v1, Lf0/e;->e:LY/o;

    .line 93
    .line 94
    invoke-virtual {v4, v5, v0, v3, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 95
    .line 96
    .line 97
    move-result-object v0

    .line 98
    iget-object v2, v1, Lf0/e;->i:LV/c;

    .line 99
    .line 100
    iget-object v3, v1, Lf0/e;->h:LE/d;

    .line 101
    .line 102
    invoke-static {v4, v0, v2, v3}, Lf0/b;->c(Landroid/content/Context;Landroid/content/Intent;LV/c;LE/d;)Lf0/b;

    .line 103
    .line 104
    .line 105
    move-result-object v0

    .line 106
    iput-object v0, v1, Lf0/e;->g:Lf0/b;

    .line 107
    .line 108
    :goto_0
    iput-object v0, p0, Lf0/A;->w:Lf0/b;

    .line 109
    .line 110
    :cond_3
    return-void
.end method

.method public final r()V
    .locals 6

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lf0/A;->V:Z

    .line 3
    .line 4
    invoke-virtual {p0}, Lf0/A;->o()Z

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    if-eqz v0, :cond_1

    .line 9
    .line 10
    iget-object v0, p0, Lf0/A;->g:Lf0/q;

    .line 11
    .line 12
    iget-wide v1, v0, Lf0/q;->x:J

    .line 13
    .line 14
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    .line 15
    .line 16
    .line 17
    .line 18
    .line 19
    cmp-long v5, v1, v3

    .line 20
    .line 21
    if-eqz v5, :cond_0

    .line 22
    .line 23
    iget-object v1, v0, Lf0/q;->I:LY/s;

    .line 24
    .line 25
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 26
    .line 27
    .line 28
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 29
    .line 30
    .line 31
    move-result-wide v1

    .line 32
    invoke-static {v1, v2}, LY/x;->L(J)J

    .line 33
    .line 34
    .line 35
    move-result-wide v1

    .line 36
    iput-wide v1, v0, Lf0/q;->x:J

    .line 37
    .line 38
    :cond_0
    iget-object v0, v0, Lf0/q;->e:Lf0/p;

    .line 39
    .line 40
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 41
    .line 42
    .line 43
    invoke-virtual {v0}, Lf0/p;->a()V

    .line 44
    .line 45
    .line 46
    iget-object v0, p0, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 47
    .line 48
    invoke-virtual {v0}, Landroid/media/AudioTrack;->play()V

    .line 49
    .line 50
    .line 51
    :cond_1
    return-void
.end method

.method public final s()V
    .locals 5

    .line 1
    iget-boolean v0, p0, Lf0/A;->T:Z

    .line 2
    .line 3
    if-nez v0, :cond_1

    .line 4
    .line 5
    const/4 v0, 0x1

    .line 6
    iput-boolean v0, p0, Lf0/A;->T:Z

    .line 7
    .line 8
    invoke-virtual {p0}, Lf0/A;->k()J

    .line 9
    .line 10
    .line 11
    move-result-wide v0

    .line 12
    iget-object v2, p0, Lf0/A;->g:Lf0/q;

    .line 13
    .line 14
    invoke-virtual {v2}, Lf0/q;->b()J

    .line 15
    .line 16
    .line 17
    move-result-wide v3

    .line 18
    iput-wide v3, v2, Lf0/q;->z:J

    .line 19
    .line 20
    iget-object v3, v2, Lf0/q;->I:LY/s;

    .line 21
    .line 22
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 23
    .line 24
    .line 25
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 26
    .line 27
    .line 28
    move-result-wide v3

    .line 29
    invoke-static {v3, v4}, LY/x;->L(J)J

    .line 30
    .line 31
    .line 32
    move-result-wide v3

    .line 33
    iput-wide v3, v2, Lf0/q;->x:J

    .line 34
    .line 35
    iput-wide v0, v2, Lf0/q;->A:J

    .line 36
    .line 37
    iget-object v0, p0, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 38
    .line 39
    invoke-static {v0}, Lf0/A;->p(Landroid/media/AudioTrack;)Z

    .line 40
    .line 41
    .line 42
    move-result v0

    .line 43
    const/4 v1, 0x0

    .line 44
    if-eqz v0, :cond_0

    .line 45
    .line 46
    iput-boolean v1, p0, Lf0/A;->U:Z

    .line 47
    .line 48
    :cond_0
    iget-object v0, p0, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 49
    .line 50
    invoke-virtual {v0}, Landroid/media/AudioTrack;->stop()V

    .line 51
    .line 52
    .line 53
    iput v1, p0, Lf0/A;->F:I

    .line 54
    .line 55
    :cond_1
    return-void
.end method

.method public final t(J)V
    .locals 3

    .line 1
    invoke-virtual {p0, p1, p2}, Lf0/A;->e(J)V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lf0/A;->R:Ljava/nio/ByteBuffer;

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    iget-object v0, p0, Lf0/A;->u:LW/a;

    .line 10
    .line 11
    invoke-virtual {v0}, LW/a;->e()Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-nez v0, :cond_2

    .line 16
    .line 17
    iget-object v0, p0, Lf0/A;->P:Ljava/nio/ByteBuffer;

    .line 18
    .line 19
    if-eqz v0, :cond_1

    .line 20
    .line 21
    invoke-virtual {p0, v0}, Lf0/A;->w(Ljava/nio/ByteBuffer;)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {p0, p1, p2}, Lf0/A;->e(J)V

    .line 25
    .line 26
    .line 27
    :cond_1
    return-void

    .line 28
    :cond_2
    :goto_0
    iget-object v0, p0, Lf0/A;->u:LW/a;

    .line 29
    .line 30
    invoke-virtual {v0}, LW/a;->d()Z

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    if-nez v0, :cond_9

    .line 35
    .line 36
    :cond_3
    iget-object v0, p0, Lf0/A;->u:LW/a;

    .line 37
    .line 38
    invoke-virtual {v0}, LW/a;->e()Z

    .line 39
    .line 40
    .line 41
    move-result v1

    .line 42
    if-nez v1, :cond_4

    .line 43
    .line 44
    sget-object v0, LW/d;->a:Ljava/nio/ByteBuffer;

    .line 45
    .line 46
    goto :goto_1

    .line 47
    :cond_4
    iget-object v1, v0, LW/a;->c:[Ljava/nio/ByteBuffer;

    .line 48
    .line 49
    invoke-virtual {v0}, LW/a;->c()I

    .line 50
    .line 51
    .line 52
    move-result v2

    .line 53
    aget-object v1, v1, v2

    .line 54
    .line 55
    invoke-virtual {v1}, Ljava/nio/Buffer;->hasRemaining()Z

    .line 56
    .line 57
    .line 58
    move-result v2

    .line 59
    if-eqz v2, :cond_5

    .line 60
    .line 61
    move-object v0, v1

    .line 62
    goto :goto_1

    .line 63
    :cond_5
    sget-object v1, LW/d;->a:Ljava/nio/ByteBuffer;

    .line 64
    .line 65
    invoke-virtual {v0, v1}, LW/a;->f(Ljava/nio/ByteBuffer;)V

    .line 66
    .line 67
    .line 68
    iget-object v1, v0, LW/a;->c:[Ljava/nio/ByteBuffer;

    .line 69
    .line 70
    invoke-virtual {v0}, LW/a;->c()I

    .line 71
    .line 72
    .line 73
    move-result v0

    .line 74
    aget-object v0, v1, v0

    .line 75
    .line 76
    :goto_1
    invoke-virtual {v0}, Ljava/nio/Buffer;->hasRemaining()Z

    .line 77
    .line 78
    .line 79
    move-result v1

    .line 80
    if-eqz v1, :cond_6

    .line 81
    .line 82
    invoke-virtual {p0, v0}, Lf0/A;->w(Ljava/nio/ByteBuffer;)V

    .line 83
    .line 84
    .line 85
    invoke-virtual {p0, p1, p2}, Lf0/A;->e(J)V

    .line 86
    .line 87
    .line 88
    iget-object v0, p0, Lf0/A;->R:Ljava/nio/ByteBuffer;

    .line 89
    .line 90
    if-eqz v0, :cond_3

    .line 91
    .line 92
    return-void

    .line 93
    :cond_6
    iget-object v0, p0, Lf0/A;->P:Ljava/nio/ByteBuffer;

    .line 94
    .line 95
    if-eqz v0, :cond_9

    .line 96
    .line 97
    invoke-virtual {v0}, Ljava/nio/Buffer;->hasRemaining()Z

    .line 98
    .line 99
    .line 100
    move-result v0

    .line 101
    if-nez v0, :cond_7

    .line 102
    .line 103
    goto :goto_2

    .line 104
    :cond_7
    iget-object v0, p0, Lf0/A;->u:LW/a;

    .line 105
    .line 106
    iget-object v1, p0, Lf0/A;->P:Ljava/nio/ByteBuffer;

    .line 107
    .line 108
    invoke-virtual {v0}, LW/a;->e()Z

    .line 109
    .line 110
    .line 111
    move-result v2

    .line 112
    if-eqz v2, :cond_2

    .line 113
    .line 114
    iget-boolean v2, v0, LW/a;->d:Z

    .line 115
    .line 116
    if-eqz v2, :cond_8

    .line 117
    .line 118
    goto :goto_0

    .line 119
    :cond_8
    invoke-virtual {v0, v1}, LW/a;->f(Ljava/nio/ByteBuffer;)V

    .line 120
    .line 121
    .line 122
    goto :goto_0

    .line 123
    :cond_9
    :goto_2
    return-void
.end method

.method public final u()V
    .locals 5

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-virtual {p0}, Lf0/A;->g()V

    .line 3
    .line 4
    .line 5
    iget-object v1, p0, Lf0/A;->e:LG1/Y;

    .line 6
    .line 7
    invoke-virtual {v1, v0}, LG1/G;->l(I)LG1/E;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    :goto_0
    invoke-virtual {v1}, LG1/E;->hasNext()Z

    .line 12
    .line 13
    .line 14
    move-result v2

    .line 15
    if-eqz v2, :cond_0

    .line 16
    .line 17
    invoke-virtual {v1}, LG1/E;->next()Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    check-cast v2, LW/d;

    .line 22
    .line 23
    invoke-interface {v2}, LW/d;->d()V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_0
    iget-object v1, p0, Lf0/A;->f:LG1/Y;

    .line 28
    .line 29
    invoke-virtual {v1, v0}, LG1/G;->l(I)LG1/E;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    :goto_1
    invoke-virtual {v1}, LG1/E;->hasNext()Z

    .line 34
    .line 35
    .line 36
    move-result v2

    .line 37
    if-eqz v2, :cond_1

    .line 38
    .line 39
    invoke-virtual {v1}, LG1/E;->next()Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    move-result-object v2

    .line 43
    check-cast v2, LW/d;

    .line 44
    .line 45
    invoke-interface {v2}, LW/d;->d()V

    .line 46
    .line 47
    .line 48
    goto :goto_1

    .line 49
    :cond_1
    iget-object v1, p0, Lf0/A;->u:LW/a;

    .line 50
    .line 51
    if-eqz v1, :cond_3

    .line 52
    .line 53
    const/4 v2, 0x0

    .line 54
    :goto_2
    iget-object v3, v1, LW/a;->a:LG1/Y;

    .line 55
    .line 56
    invoke-virtual {v3}, LG1/Y;->size()I

    .line 57
    .line 58
    .line 59
    move-result v4

    .line 60
    if-ge v2, v4, :cond_2

    .line 61
    .line 62
    invoke-virtual {v3, v2}, LG1/Y;->get(I)Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    move-result-object v3

    .line 66
    check-cast v3, LW/d;

    .line 67
    .line 68
    invoke-interface {v3}, LW/d;->flush()V

    .line 69
    .line 70
    .line 71
    invoke-interface {v3}, LW/d;->d()V

    .line 72
    .line 73
    .line 74
    add-int/lit8 v2, v2, 0x1

    .line 75
    .line 76
    goto :goto_2

    .line 77
    :cond_2
    new-array v2, v0, [Ljava/nio/ByteBuffer;

    .line 78
    .line 79
    iput-object v2, v1, LW/a;->c:[Ljava/nio/ByteBuffer;

    .line 80
    .line 81
    sget-object v2, LW/b;->e:LW/b;

    .line 82
    .line 83
    iput-boolean v0, v1, LW/a;->d:Z

    .line 84
    .line 85
    :cond_3
    iput-boolean v0, p0, Lf0/A;->V:Z

    .line 86
    .line 87
    iput-boolean v0, p0, Lf0/A;->d0:Z

    .line 88
    .line 89
    return-void
.end method

.method public final v()V
    .locals 3

    .line 1
    invoke-virtual {p0}, Lf0/A;->o()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_1

    .line 6
    .line 7
    invoke-static {}, LF/b;->h()Landroid/media/PlaybackParams;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-static {v0}, LF/b;->i(Landroid/media/PlaybackParams;)Landroid/media/PlaybackParams;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    iget-object v1, p0, Lf0/A;->C:LV/I;

    .line 16
    .line 17
    iget v1, v1, LV/I;->a:F

    .line 18
    .line 19
    invoke-static {v0, v1}, LF/b;->j(Landroid/media/PlaybackParams;F)Landroid/media/PlaybackParams;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    iget-object v1, p0, Lf0/A;->C:LV/I;

    .line 24
    .line 25
    iget v1, v1, LV/I;->b:F

    .line 26
    .line 27
    invoke-static {v0, v1}, LF/b;->x(Landroid/media/PlaybackParams;F)Landroid/media/PlaybackParams;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    invoke-static {v0}, LF/b;->w(Landroid/media/PlaybackParams;)Landroid/media/PlaybackParams;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    :try_start_0
    iget-object v1, p0, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 36
    .line 37
    invoke-static {v1, v0}, Lf0/s;->l(Landroid/media/AudioTrack;Landroid/media/PlaybackParams;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 38
    .line 39
    .line 40
    goto :goto_0

    .line 41
    :catch_0
    move-exception v0

    .line 42
    const-string v1, "DefaultAudioSink"

    .line 43
    .line 44
    const-string v2, "Failed to set playback params"

    .line 45
    .line 46
    invoke-static {v1, v2, v0}, LY/l;->A(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 47
    .line 48
    .line 49
    :goto_0
    new-instance v0, LV/I;

    .line 50
    .line 51
    iget-object v1, p0, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 52
    .line 53
    invoke-static {v1}, Lf0/s;->h(Landroid/media/AudioTrack;)Landroid/media/PlaybackParams;

    .line 54
    .line 55
    .line 56
    move-result-object v1

    .line 57
    invoke-static {v1}, LF/b;->a(Landroid/media/PlaybackParams;)F

    .line 58
    .line 59
    .line 60
    move-result v1

    .line 61
    iget-object v2, p0, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 62
    .line 63
    invoke-static {v2}, Lf0/s;->h(Landroid/media/AudioTrack;)Landroid/media/PlaybackParams;

    .line 64
    .line 65
    .line 66
    move-result-object v2

    .line 67
    invoke-static {v2}, LF/b;->u(Landroid/media/PlaybackParams;)F

    .line 68
    .line 69
    .line 70
    move-result v2

    .line 71
    invoke-direct {v0, v1, v2}, LV/I;-><init>(FF)V

    .line 72
    .line 73
    .line 74
    iput-object v0, p0, Lf0/A;->C:LV/I;

    .line 75
    .line 76
    iget v0, v0, LV/I;->a:F

    .line 77
    .line 78
    iget-object v1, p0, Lf0/A;->g:Lf0/q;

    .line 79
    .line 80
    iput v0, v1, Lf0/q;->i:F

    .line 81
    .line 82
    iget-object v0, v1, Lf0/q;->e:Lf0/p;

    .line 83
    .line 84
    if-eqz v0, :cond_0

    .line 85
    .line 86
    invoke-virtual {v0}, Lf0/p;->a()V

    .line 87
    .line 88
    .line 89
    :cond_0
    invoke-virtual {v1}, Lf0/q;->d()V

    .line 90
    .line 91
    .line 92
    :cond_1
    return-void
.end method

.method public final w(Ljava/nio/ByteBuffer;)V
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lf0/A;->R:Ljava/nio/ByteBuffer;

    .line 4
    .line 5
    if-nez v1, :cond_0

    .line 6
    .line 7
    const/4 v1, 0x1

    .line 8
    goto :goto_0

    .line 9
    :cond_0
    const/4 v1, 0x0

    .line 10
    :goto_0
    invoke-static {v1}, LY/l;->i(Z)V

    .line 11
    .line 12
    .line 13
    invoke-virtual/range {p1 .. p1}, Ljava/nio/Buffer;->hasRemaining()Z

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    if-nez v1, :cond_1

    .line 18
    .line 19
    return-void

    .line 20
    :cond_1
    iget-object v1, v0, Lf0/A;->t:Lf0/u;

    .line 21
    .line 22
    iget v1, v1, Lf0/u;->c:I

    .line 23
    .line 24
    if-eqz v1, :cond_2

    .line 25
    .line 26
    :goto_1
    move-object/from16 v3, p1

    .line 27
    .line 28
    goto/16 :goto_8

    .line 29
    .line 30
    :cond_2
    const-wide/16 v1, 0x14

    .line 31
    .line 32
    invoke-static {v1, v2}, LY/x;->L(J)J

    .line 33
    .line 34
    .line 35
    move-result-wide v3

    .line 36
    iget-object v1, v0, Lf0/A;->t:Lf0/u;

    .line 37
    .line 38
    iget v1, v1, Lf0/u;->e:I

    .line 39
    .line 40
    int-to-long v5, v1

    .line 41
    const-wide/32 v7, 0xf4240

    .line 42
    .line 43
    .line 44
    sget-object v9, Ljava/math/RoundingMode;->UP:Ljava/math/RoundingMode;

    .line 45
    .line 46
    invoke-static/range {v3 .. v9}, LY/x;->R(JJJLjava/math/RoundingMode;)J

    .line 47
    .line 48
    .line 49
    move-result-wide v1

    .line 50
    long-to-int v2, v1

    .line 51
    invoke-virtual/range {p0 .. p0}, Lf0/A;->k()J

    .line 52
    .line 53
    .line 54
    move-result-wide v3

    .line 55
    int-to-long v5, v2

    .line 56
    cmp-long v1, v3, v5

    .line 57
    .line 58
    if-ltz v1, :cond_3

    .line 59
    .line 60
    goto :goto_1

    .line 61
    :cond_3
    iget-object v1, v0, Lf0/A;->t:Lf0/u;

    .line 62
    .line 63
    iget v7, v1, Lf0/u;->g:I

    .line 64
    .line 65
    long-to-int v4, v3

    .line 66
    invoke-virtual/range {p1 .. p1}, Ljava/nio/Buffer;->remaining()I

    .line 67
    .line 68
    .line 69
    move-result v3

    .line 70
    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    .line 71
    .line 72
    .line 73
    move-result-object v3

    .line 74
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    .line 75
    .line 76
    .line 77
    move-result-object v8

    .line 78
    invoke-virtual {v3, v8}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 79
    .line 80
    .line 81
    move-result-object v3

    .line 82
    invoke-virtual/range {p1 .. p1}, Ljava/nio/Buffer;->position()I

    .line 83
    .line 84
    .line 85
    move-result v8

    .line 86
    :cond_4
    :goto_2
    invoke-virtual/range {p1 .. p1}, Ljava/nio/Buffer;->hasRemaining()Z

    .line 87
    .line 88
    .line 89
    move-result v9

    .line 90
    if-eqz v9, :cond_17

    .line 91
    .line 92
    if-ge v4, v2, :cond_17

    .line 93
    .line 94
    const/high16 v12, 0x50000000

    .line 95
    .line 96
    const/high16 v13, 0x10000000

    .line 97
    .line 98
    const/16 v14, 0x16

    .line 99
    .line 100
    const/16 v15, 0x15

    .line 101
    .line 102
    const/4 v9, 0x4

    .line 103
    const/4 v10, 0x3

    .line 104
    const/4 v11, 0x2

    .line 105
    if-eq v7, v11, :cond_d

    .line 106
    .line 107
    if-eq v7, v10, :cond_c

    .line 108
    .line 109
    if-eq v7, v9, :cond_a

    .line 110
    .line 111
    if-eq v7, v15, :cond_9

    .line 112
    .line 113
    if-eq v7, v14, :cond_8

    .line 114
    .line 115
    if-eq v7, v13, :cond_7

    .line 116
    .line 117
    if-eq v7, v12, :cond_6

    .line 118
    .line 119
    const/high16 v12, 0x60000000

    .line 120
    .line 121
    if-ne v7, v12, :cond_5

    .line 122
    .line 123
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    .line 124
    .line 125
    .line 126
    move-result v12

    .line 127
    and-int/lit16 v12, v12, 0xff

    .line 128
    .line 129
    shl-int/lit8 v12, v12, 0x18

    .line 130
    .line 131
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    .line 132
    .line 133
    .line 134
    move-result v13

    .line 135
    and-int/lit16 v13, v13, 0xff

    .line 136
    .line 137
    shl-int/lit8 v13, v13, 0x10

    .line 138
    .line 139
    or-int/2addr v12, v13

    .line 140
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    .line 141
    .line 142
    .line 143
    move-result v13

    .line 144
    and-int/lit16 v13, v13, 0xff

    .line 145
    .line 146
    shl-int/lit8 v13, v13, 0x8

    .line 147
    .line 148
    or-int/2addr v12, v13

    .line 149
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    .line 150
    .line 151
    .line 152
    move-result v13

    .line 153
    and-int/lit16 v13, v13, 0xff

    .line 154
    .line 155
    :goto_3
    or-int/2addr v12, v13

    .line 156
    goto/16 :goto_6

    .line 157
    .line 158
    :cond_5
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 159
    .line 160
    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    .line 161
    .line 162
    .line 163
    throw v1

    .line 164
    :cond_6
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    .line 165
    .line 166
    .line 167
    move-result v12

    .line 168
    and-int/lit16 v12, v12, 0xff

    .line 169
    .line 170
    shl-int/lit8 v12, v12, 0x18

    .line 171
    .line 172
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    .line 173
    .line 174
    .line 175
    move-result v13

    .line 176
    and-int/lit16 v13, v13, 0xff

    .line 177
    .line 178
    shl-int/lit8 v13, v13, 0x10

    .line 179
    .line 180
    or-int/2addr v12, v13

    .line 181
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    .line 182
    .line 183
    .line 184
    move-result v13

    .line 185
    and-int/lit16 v13, v13, 0xff

    .line 186
    .line 187
    shl-int/lit8 v13, v13, 0x8

    .line 188
    .line 189
    goto :goto_3

    .line 190
    :cond_7
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    .line 191
    .line 192
    .line 193
    move-result v12

    .line 194
    and-int/lit16 v12, v12, 0xff

    .line 195
    .line 196
    shl-int/lit8 v12, v12, 0x18

    .line 197
    .line 198
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    .line 199
    .line 200
    .line 201
    move-result v13

    .line 202
    and-int/lit16 v13, v13, 0xff

    .line 203
    .line 204
    shl-int/lit8 v13, v13, 0x10

    .line 205
    .line 206
    goto :goto_3

    .line 207
    :cond_8
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    .line 208
    .line 209
    .line 210
    move-result v12

    .line 211
    and-int/lit16 v12, v12, 0xff

    .line 212
    .line 213
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    .line 214
    .line 215
    .line 216
    move-result v13

    .line 217
    and-int/lit16 v13, v13, 0xff

    .line 218
    .line 219
    shl-int/lit8 v13, v13, 0x8

    .line 220
    .line 221
    or-int/2addr v12, v13

    .line 222
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    .line 223
    .line 224
    .line 225
    move-result v13

    .line 226
    and-int/lit16 v13, v13, 0xff

    .line 227
    .line 228
    shl-int/lit8 v13, v13, 0x10

    .line 229
    .line 230
    or-int/2addr v12, v13

    .line 231
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    .line 232
    .line 233
    .line 234
    move-result v13

    .line 235
    :goto_4
    and-int/lit16 v13, v13, 0xff

    .line 236
    .line 237
    shl-int/lit8 v13, v13, 0x18

    .line 238
    .line 239
    goto :goto_3

    .line 240
    :cond_9
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    .line 241
    .line 242
    .line 243
    move-result v12

    .line 244
    and-int/lit16 v12, v12, 0xff

    .line 245
    .line 246
    shl-int/lit8 v12, v12, 0x8

    .line 247
    .line 248
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    .line 249
    .line 250
    .line 251
    move-result v13

    .line 252
    and-int/lit16 v13, v13, 0xff

    .line 253
    .line 254
    shl-int/lit8 v13, v13, 0x10

    .line 255
    .line 256
    or-int/2addr v12, v13

    .line 257
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    .line 258
    .line 259
    .line 260
    move-result v13

    .line 261
    goto :goto_4

    .line 262
    :cond_a
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->getFloat()F

    .line 263
    .line 264
    .line 265
    move-result v12

    .line 266
    const/high16 v13, -0x40800000    # -1.0f

    .line 267
    .line 268
    const/high16 v14, 0x3f800000    # 1.0f

    .line 269
    .line 270
    invoke-static {v12, v13, v14}, LY/x;->h(FFF)F

    .line 271
    .line 272
    .line 273
    move-result v12

    .line 274
    const/4 v13, 0x0

    .line 275
    cmpg-float v13, v12, v13

    .line 276
    .line 277
    if-gez v13, :cond_b

    .line 278
    .line 279
    neg-float v12, v12

    .line 280
    const/high16 v13, -0x31000000

    .line 281
    .line 282
    :goto_5
    mul-float v12, v12, v13

    .line 283
    .line 284
    float-to-int v12, v12

    .line 285
    goto :goto_6

    .line 286
    :cond_b
    const/high16 v13, 0x4f000000

    .line 287
    .line 288
    goto :goto_5

    .line 289
    :cond_c
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    .line 290
    .line 291
    .line 292
    move-result v12

    .line 293
    and-int/lit16 v12, v12, 0xff

    .line 294
    .line 295
    shl-int/lit8 v12, v12, 0x18

    .line 296
    .line 297
    goto :goto_6

    .line 298
    :cond_d
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    .line 299
    .line 300
    .line 301
    move-result v12

    .line 302
    and-int/lit16 v12, v12, 0xff

    .line 303
    .line 304
    shl-int/lit8 v12, v12, 0x10

    .line 305
    .line 306
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    .line 307
    .line 308
    .line 309
    move-result v13

    .line 310
    goto :goto_4

    .line 311
    :goto_6
    int-to-long v12, v12

    .line 312
    int-to-long v9, v4

    .line 313
    mul-long v12, v12, v9

    .line 314
    .line 315
    div-long/2addr v12, v5

    .line 316
    long-to-int v9, v12

    .line 317
    if-eq v7, v11, :cond_16

    .line 318
    .line 319
    const/4 v10, 0x3

    .line 320
    if-eq v7, v10, :cond_15

    .line 321
    .line 322
    const/4 v10, 0x4

    .line 323
    if-eq v7, v10, :cond_13

    .line 324
    .line 325
    if-eq v7, v15, :cond_12

    .line 326
    .line 327
    const/16 v10, 0x16

    .line 328
    .line 329
    if-eq v7, v10, :cond_11

    .line 330
    .line 331
    const/high16 v10, 0x10000000

    .line 332
    .line 333
    if-eq v7, v10, :cond_10

    .line 334
    .line 335
    const/high16 v10, 0x50000000

    .line 336
    .line 337
    if-eq v7, v10, :cond_f

    .line 338
    .line 339
    const/high16 v10, 0x60000000

    .line 340
    .line 341
    if-ne v7, v10, :cond_e

    .line 342
    .line 343
    shr-int/lit8 v10, v9, 0x18

    .line 344
    .line 345
    int-to-byte v10, v10

    .line 346
    invoke-virtual {v3, v10}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 347
    .line 348
    .line 349
    shr-int/lit8 v10, v9, 0x10

    .line 350
    .line 351
    int-to-byte v10, v10

    .line 352
    invoke-virtual {v3, v10}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 353
    .line 354
    .line 355
    shr-int/lit8 v10, v9, 0x8

    .line 356
    .line 357
    int-to-byte v10, v10

    .line 358
    invoke-virtual {v3, v10}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 359
    .line 360
    .line 361
    int-to-byte v9, v9

    .line 362
    invoke-virtual {v3, v9}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 363
    .line 364
    .line 365
    goto/16 :goto_7

    .line 366
    .line 367
    :cond_e
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 368
    .line 369
    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    .line 370
    .line 371
    .line 372
    throw v1

    .line 373
    :cond_f
    shr-int/lit8 v10, v9, 0x18

    .line 374
    .line 375
    int-to-byte v10, v10

    .line 376
    invoke-virtual {v3, v10}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 377
    .line 378
    .line 379
    shr-int/lit8 v10, v9, 0x10

    .line 380
    .line 381
    int-to-byte v10, v10

    .line 382
    invoke-virtual {v3, v10}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 383
    .line 384
    .line 385
    shr-int/lit8 v9, v9, 0x8

    .line 386
    .line 387
    int-to-byte v9, v9

    .line 388
    invoke-virtual {v3, v9}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 389
    .line 390
    .line 391
    goto :goto_7

    .line 392
    :cond_10
    shr-int/lit8 v10, v9, 0x18

    .line 393
    .line 394
    int-to-byte v10, v10

    .line 395
    invoke-virtual {v3, v10}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 396
    .line 397
    .line 398
    shr-int/lit8 v9, v9, 0x10

    .line 399
    .line 400
    int-to-byte v9, v9

    .line 401
    invoke-virtual {v3, v9}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 402
    .line 403
    .line 404
    goto :goto_7

    .line 405
    :cond_11
    int-to-byte v10, v9

    .line 406
    invoke-virtual {v3, v10}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 407
    .line 408
    .line 409
    shr-int/lit8 v10, v9, 0x8

    .line 410
    .line 411
    int-to-byte v10, v10

    .line 412
    invoke-virtual {v3, v10}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 413
    .line 414
    .line 415
    shr-int/lit8 v10, v9, 0x10

    .line 416
    .line 417
    int-to-byte v10, v10

    .line 418
    invoke-virtual {v3, v10}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 419
    .line 420
    .line 421
    shr-int/lit8 v9, v9, 0x18

    .line 422
    .line 423
    int-to-byte v9, v9

    .line 424
    invoke-virtual {v3, v9}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 425
    .line 426
    .line 427
    goto :goto_7

    .line 428
    :cond_12
    shr-int/lit8 v10, v9, 0x8

    .line 429
    .line 430
    int-to-byte v10, v10

    .line 431
    invoke-virtual {v3, v10}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 432
    .line 433
    .line 434
    shr-int/lit8 v10, v9, 0x10

    .line 435
    .line 436
    int-to-byte v10, v10

    .line 437
    invoke-virtual {v3, v10}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 438
    .line 439
    .line 440
    shr-int/lit8 v9, v9, 0x18

    .line 441
    .line 442
    int-to-byte v9, v9

    .line 443
    invoke-virtual {v3, v9}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 444
    .line 445
    .line 446
    goto :goto_7

    .line 447
    :cond_13
    if-gez v9, :cond_14

    .line 448
    .line 449
    int-to-float v9, v9

    .line 450
    neg-float v9, v9

    .line 451
    const/high16 v10, -0x31000000

    .line 452
    .line 453
    div-float/2addr v9, v10

    .line 454
    invoke-virtual {v3, v9}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    .line 455
    .line 456
    .line 457
    goto :goto_7

    .line 458
    :cond_14
    int-to-float v9, v9

    .line 459
    const/high16 v10, 0x4f000000

    .line 460
    .line 461
    div-float/2addr v9, v10

    .line 462
    invoke-virtual {v3, v9}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    .line 463
    .line 464
    .line 465
    goto :goto_7

    .line 466
    :cond_15
    shr-int/lit8 v9, v9, 0x18

    .line 467
    .line 468
    int-to-byte v9, v9

    .line 469
    invoke-virtual {v3, v9}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 470
    .line 471
    .line 472
    goto :goto_7

    .line 473
    :cond_16
    shr-int/lit8 v10, v9, 0x10

    .line 474
    .line 475
    int-to-byte v10, v10

    .line 476
    invoke-virtual {v3, v10}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 477
    .line 478
    .line 479
    shr-int/lit8 v9, v9, 0x18

    .line 480
    .line 481
    int-to-byte v9, v9

    .line 482
    invoke-virtual {v3, v9}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 483
    .line 484
    .line 485
    :goto_7
    invoke-virtual/range {p1 .. p1}, Ljava/nio/Buffer;->position()I

    .line 486
    .line 487
    .line 488
    move-result v9

    .line 489
    iget v10, v1, Lf0/u;->d:I

    .line 490
    .line 491
    add-int/2addr v10, v8

    .line 492
    if-ne v9, v10, :cond_4

    .line 493
    .line 494
    add-int/lit8 v4, v4, 0x1

    .line 495
    .line 496
    invoke-virtual/range {p1 .. p1}, Ljava/nio/Buffer;->position()I

    .line 497
    .line 498
    .line 499
    move-result v8

    .line 500
    goto/16 :goto_2

    .line 501
    .line 502
    :cond_17
    move-object/from16 v1, p1

    .line 503
    .line 504
    invoke-virtual {v3, v1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 505
    .line 506
    .line 507
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 508
    .line 509
    .line 510
    :goto_8
    iput-object v3, v0, Lf0/A;->R:Ljava/nio/ByteBuffer;

    .line 511
    .line 512
    return-void
.end method

.method public final x()Z
    .locals 2

    .line 1
    iget-object v0, p0, Lf0/A;->t:Lf0/u;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-boolean v0, v0, Lf0/u;->j:Z

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    sget v0, LY/x;->a:I

    .line 10
    .line 11
    const/16 v1, 0x17

    .line 12
    .line 13
    if-lt v0, v1, :cond_0

    .line 14
    .line 15
    const/4 v0, 0x1

    .line 16
    goto :goto_0

    .line 17
    :cond_0
    const/4 v0, 0x0

    .line 18
    :goto_0
    return v0
.end method
