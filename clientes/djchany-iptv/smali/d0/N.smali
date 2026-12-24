.class public final Ld0/N;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/Object;

.field public final b:Ljava/lang/Object;

.field public final c:[Ln0/Y;

.field public d:Z

.field public e:Z

.field public f:Z

.field public g:Ld0/O;

.field public h:Z

.field public final i:[Z

.field public final j:[Ld0/f;

.field public final k:Lq0/t;

.field public final l:Ld0/Z;

.field public m:Ld0/N;

.field public n:Ln0/f0;

.field public o:Lq0/u;

.field public p:J


# direct methods
.method public constructor <init>([Ld0/f;JLq0/t;Lr0/e;Ld0/Z;Ld0/O;Lq0/u;)V
    .locals 9

    .line 1
    move-object v0, p0

    .line 2
    move-object v1, p1

    .line 3
    move-object v2, p6

    .line 4
    move-object/from16 v3, p7

    .line 5
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v1, v0, Ld0/N;->j:[Ld0/f;

    .line 10
    .line 11
    move-wide v4, p2

    .line 12
    iput-wide v4, v0, Ld0/N;->p:J

    .line 13
    .line 14
    move-object v4, p4

    .line 15
    iput-object v4, v0, Ld0/N;->k:Lq0/t;

    .line 16
    .line 17
    iput-object v2, v0, Ld0/N;->l:Ld0/Z;

    .line 18
    .line 19
    iget-object v4, v3, Ld0/O;->a:Ln0/A;

    .line 20
    .line 21
    iget-object v5, v4, Ln0/A;->a:Ljava/lang/Object;

    .line 22
    .line 23
    iput-object v5, v0, Ld0/N;->b:Ljava/lang/Object;

    .line 24
    .line 25
    iput-object v3, v0, Ld0/N;->g:Ld0/O;

    .line 26
    .line 27
    sget-object v5, Ln0/f0;->d:Ln0/f0;

    .line 28
    .line 29
    iput-object v5, v0, Ld0/N;->n:Ln0/f0;

    .line 30
    .line 31
    move-object/from16 v5, p8

    .line 32
    .line 33
    iput-object v5, v0, Ld0/N;->o:Lq0/u;

    .line 34
    .line 35
    array-length v5, v1

    .line 36
    new-array v5, v5, [Ln0/Y;

    .line 37
    .line 38
    iput-object v5, v0, Ld0/N;->c:[Ln0/Y;

    .line 39
    .line 40
    array-length v1, v1

    .line 41
    new-array v1, v1, [Z

    .line 42
    .line 43
    iput-object v1, v0, Ld0/N;->i:[Z

    .line 44
    .line 45
    invoke-virtual {p6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 46
    .line 47
    .line 48
    sget v1, Ld0/f0;->k:I

    .line 49
    .line 50
    iget-object v1, v4, Ln0/A;->a:Ljava/lang/Object;

    .line 51
    .line 52
    check-cast v1, Landroid/util/Pair;

    .line 53
    .line 54
    iget-object v5, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 55
    .line 56
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 57
    .line 58
    invoke-virtual {v4, v1}, Ln0/A;->a(Ljava/lang/Object;)Ln0/A;

    .line 59
    .line 60
    .line 61
    move-result-object v1

    .line 62
    iget-object v4, v2, Ld0/Z;->d:Ljava/util/HashMap;

    .line 63
    .line 64
    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    move-result-object v4

    .line 68
    check-cast v4, Ld0/Y;

    .line 69
    .line 70
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 71
    .line 72
    .line 73
    iget-object v5, v2, Ld0/Z;->g:Ljava/util/HashSet;

    .line 74
    .line 75
    invoke-virtual {v5, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 76
    .line 77
    .line 78
    iget-object v5, v2, Ld0/Z;->f:Ljava/util/HashMap;

    .line 79
    .line 80
    invoke-virtual {v5, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object v5

    .line 84
    check-cast v5, Ld0/X;

    .line 85
    .line 86
    if-eqz v5, :cond_0

    .line 87
    .line 88
    iget-object v6, v5, Ld0/X;->b:Ld0/S;

    .line 89
    .line 90
    iget-object v5, v5, Ld0/X;->a:Ln0/a;

    .line 91
    .line 92
    invoke-virtual {v5, v6}, Ln0/a;->d(Ln0/B;)V

    .line 93
    .line 94
    .line 95
    :cond_0
    iget-object v5, v4, Ld0/Y;->c:Ljava/util/ArrayList;

    .line 96
    .line 97
    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 98
    .line 99
    .line 100
    iget-object v5, v4, Ld0/Y;->a:Ln0/v;

    .line 101
    .line 102
    iget-wide v6, v3, Ld0/O;->b:J

    .line 103
    .line 104
    move-object v8, p5

    .line 105
    invoke-virtual {v5, v1, p5, v6, v7}, Ln0/v;->B(Ln0/A;Lr0/e;J)Ln0/s;

    .line 106
    .line 107
    .line 108
    move-result-object v1

    .line 109
    iget-object v5, v2, Ld0/Z;->c:Ljava/util/IdentityHashMap;

    .line 110
    .line 111
    invoke-virtual {v5, v1, v4}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    .line 113
    .line 114
    invoke-virtual {p6}, Ld0/Z;->c()V

    .line 115
    .line 116
    .line 117
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    .line 118
    .line 119
    .line 120
    .line 121
    .line 122
    iget-wide v2, v3, Ld0/O;->d:J

    .line 123
    .line 124
    cmp-long v6, v2, v4

    .line 125
    .line 126
    if-eqz v6, :cond_1

    .line 127
    .line 128
    new-instance v4, Ln0/d;

    .line 129
    .line 130
    const/4 v5, 0x1

    .line 131
    const-wide/16 v6, 0x0

    .line 132
    .line 133
    move-object p1, v4

    .line 134
    move-object p2, v1

    .line 135
    move p3, v5

    .line 136
    move-wide p4, v6

    .line 137
    move-wide p6, v2

    .line 138
    invoke-direct/range {p1 .. p7}, Ln0/d;-><init>(Ln0/y;ZJJ)V

    .line 139
    .line 140
    .line 141
    move-object v1, v4

    .line 142
    :cond_1
    iput-object v1, v0, Ld0/N;->a:Ljava/lang/Object;

    .line 143
    .line 144
    return-void
.end method


# virtual methods
.method public final a(Lq0/u;JZ[Z)J
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    const/4 v3, 0x0

    .line 7
    :goto_0
    iget v4, v1, Lq0/u;->a:I

    .line 8
    .line 9
    const/4 v5, 0x1

    .line 10
    if-ge v3, v4, :cond_1

    .line 11
    .line 12
    if-nez p4, :cond_0

    .line 13
    .line 14
    iget-object v4, v0, Ld0/N;->o:Lq0/u;

    .line 15
    .line 16
    invoke-virtual {v1, v4, v3}, Lq0/u;->a(Lq0/u;I)Z

    .line 17
    .line 18
    .line 19
    move-result v4

    .line 20
    if-eqz v4, :cond_0

    .line 21
    .line 22
    goto :goto_1

    .line 23
    :cond_0
    const/4 v5, 0x0

    .line 24
    :goto_1
    iget-object v4, v0, Ld0/N;->i:[Z

    .line 25
    .line 26
    aput-boolean v5, v4, v3

    .line 27
    .line 28
    add-int/lit8 v3, v3, 0x1

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_1
    const/4 v3, 0x0

    .line 32
    :goto_2
    iget-object v4, v0, Ld0/N;->j:[Ld0/f;

    .line 33
    .line 34
    array-length v6, v4

    .line 35
    const/4 v7, -0x2

    .line 36
    iget-object v8, v0, Ld0/N;->c:[Ln0/Y;

    .line 37
    .line 38
    if-ge v3, v6, :cond_3

    .line 39
    .line 40
    aget-object v4, v4, v3

    .line 41
    .line 42
    iget v4, v4, Ld0/f;->h:I

    .line 43
    .line 44
    if-ne v4, v7, :cond_2

    .line 45
    .line 46
    const/4 v4, 0x0

    .line 47
    aput-object v4, v8, v3

    .line 48
    .line 49
    :cond_2
    add-int/lit8 v3, v3, 0x1

    .line 50
    .line 51
    goto :goto_2

    .line 52
    :cond_3
    invoke-virtual/range {p0 .. p0}, Ld0/N;->b()V

    .line 53
    .line 54
    .line 55
    iput-object v1, v0, Ld0/N;->o:Lq0/u;

    .line 56
    .line 57
    invoke-virtual/range {p0 .. p0}, Ld0/N;->c()V

    .line 58
    .line 59
    .line 60
    iget-object v9, v0, Ld0/N;->a:Ljava/lang/Object;

    .line 61
    .line 62
    iget-object v12, v0, Ld0/N;->c:[Ln0/Y;

    .line 63
    .line 64
    iget-object v10, v1, Lq0/u;->c:[Lq0/r;

    .line 65
    .line 66
    iget-object v11, v0, Ld0/N;->i:[Z

    .line 67
    .line 68
    move-object/from16 v13, p5

    .line 69
    .line 70
    move-wide/from16 v14, p2

    .line 71
    .line 72
    invoke-interface/range {v9 .. v15}, Ln0/y;->m([Lq0/r;[Z[Ln0/Y;[ZJ)J

    .line 73
    .line 74
    .line 75
    move-result-wide v9

    .line 76
    const/4 v3, 0x0

    .line 77
    :goto_3
    array-length v6, v4

    .line 78
    if-ge v3, v6, :cond_5

    .line 79
    .line 80
    aget-object v6, v4, v3

    .line 81
    .line 82
    iget v6, v6, Ld0/f;->h:I

    .line 83
    .line 84
    if-ne v6, v7, :cond_4

    .line 85
    .line 86
    iget-object v6, v0, Ld0/N;->o:Lq0/u;

    .line 87
    .line 88
    invoke-virtual {v6, v3}, Lq0/u;->b(I)Z

    .line 89
    .line 90
    .line 91
    move-result v6

    .line 92
    if-eqz v6, :cond_4

    .line 93
    .line 94
    new-instance v6, Lf1/d;

    .line 95
    .line 96
    const/16 v11, 0xb

    .line 97
    .line 98
    invoke-direct {v6, v11}, Lf1/d;-><init>(I)V

    .line 99
    .line 100
    .line 101
    aput-object v6, v8, v3

    .line 102
    .line 103
    :cond_4
    add-int/lit8 v3, v3, 0x1

    .line 104
    .line 105
    goto :goto_3

    .line 106
    :cond_5
    iput-boolean v2, v0, Ld0/N;->f:Z

    .line 107
    .line 108
    const/4 v3, 0x0

    .line 109
    :goto_4
    array-length v6, v8

    .line 110
    if-ge v3, v6, :cond_9

    .line 111
    .line 112
    aget-object v6, v8, v3

    .line 113
    .line 114
    if-eqz v6, :cond_6

    .line 115
    .line 116
    invoke-virtual {v1, v3}, Lq0/u;->b(I)Z

    .line 117
    .line 118
    .line 119
    move-result v6

    .line 120
    invoke-static {v6}, LY/l;->i(Z)V

    .line 121
    .line 122
    .line 123
    aget-object v6, v4, v3

    .line 124
    .line 125
    iget v6, v6, Ld0/f;->h:I

    .line 126
    .line 127
    if-eq v6, v7, :cond_8

    .line 128
    .line 129
    iput-boolean v5, v0, Ld0/N;->f:Z

    .line 130
    .line 131
    goto :goto_6

    .line 132
    :cond_6
    iget-object v6, v1, Lq0/u;->c:[Lq0/r;

    .line 133
    .line 134
    aget-object v6, v6, v3

    .line 135
    .line 136
    if-nez v6, :cond_7

    .line 137
    .line 138
    const/4 v6, 0x1

    .line 139
    goto :goto_5

    .line 140
    :cond_7
    const/4 v6, 0x0

    .line 141
    :goto_5
    invoke-static {v6}, LY/l;->i(Z)V

    .line 142
    .line 143
    .line 144
    :cond_8
    :goto_6
    add-int/lit8 v3, v3, 0x1

    .line 145
    .line 146
    goto :goto_4

    .line 147
    :cond_9
    return-wide v9
.end method

.method public final b()V
    .locals 3

    .line 1
    iget-object v0, p0, Ld0/N;->m:Ld0/N;

    .line 2
    .line 3
    if-nez v0, :cond_1

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    :goto_0
    iget-object v1, p0, Ld0/N;->o:Lq0/u;

    .line 7
    .line 8
    iget v2, v1, Lq0/u;->a:I

    .line 9
    .line 10
    if-ge v0, v2, :cond_1

    .line 11
    .line 12
    invoke-virtual {v1, v0}, Lq0/u;->b(I)Z

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    iget-object v2, p0, Ld0/N;->o:Lq0/u;

    .line 17
    .line 18
    iget-object v2, v2, Lq0/u;->c:[Lq0/r;

    .line 19
    .line 20
    aget-object v2, v2, v0

    .line 21
    .line 22
    if-eqz v1, :cond_0

    .line 23
    .line 24
    if-eqz v2, :cond_0

    .line 25
    .line 26
    invoke-interface {v2}, Lq0/r;->r()V

    .line 27
    .line 28
    .line 29
    :cond_0
    add-int/lit8 v0, v0, 0x1

    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_1
    return-void
.end method

.method public final c()V
    .locals 3

    .line 1
    iget-object v0, p0, Ld0/N;->m:Ld0/N;

    .line 2
    .line 3
    if-nez v0, :cond_1

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    :goto_0
    iget-object v1, p0, Ld0/N;->o:Lq0/u;

    .line 7
    .line 8
    iget v2, v1, Lq0/u;->a:I

    .line 9
    .line 10
    if-ge v0, v2, :cond_1

    .line 11
    .line 12
    invoke-virtual {v1, v0}, Lq0/u;->b(I)Z

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    iget-object v2, p0, Ld0/N;->o:Lq0/u;

    .line 17
    .line 18
    iget-object v2, v2, Lq0/u;->c:[Lq0/r;

    .line 19
    .line 20
    aget-object v2, v2, v0

    .line 21
    .line 22
    if-eqz v1, :cond_0

    .line 23
    .line 24
    if-eqz v2, :cond_0

    .line 25
    .line 26
    invoke-interface {v2}, Lq0/r;->l()V

    .line 27
    .line 28
    .line 29
    :cond_0
    add-int/lit8 v0, v0, 0x1

    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_1
    return-void
.end method

.method public final d()J
    .locals 5

    .line 1
    iget-boolean v0, p0, Ld0/N;->e:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    iget-object v0, p0, Ld0/N;->g:Ld0/O;

    .line 6
    .line 7
    iget-wide v0, v0, Ld0/O;->b:J

    .line 8
    .line 9
    return-wide v0

    .line 10
    :cond_0
    iget-boolean v0, p0, Ld0/N;->f:Z

    .line 11
    .line 12
    const-wide/high16 v1, -0x8000000000000000L

    .line 13
    .line 14
    if-eqz v0, :cond_1

    .line 15
    .line 16
    iget-object v0, p0, Ld0/N;->a:Ljava/lang/Object;

    .line 17
    .line 18
    invoke-interface {v0}, Ln0/a0;->f()J

    .line 19
    .line 20
    .line 21
    move-result-wide v3

    .line 22
    goto :goto_0

    .line 23
    :cond_1
    move-wide v3, v1

    .line 24
    :goto_0
    cmp-long v0, v3, v1

    .line 25
    .line 26
    if-nez v0, :cond_2

    .line 27
    .line 28
    iget-object v0, p0, Ld0/N;->g:Ld0/O;

    .line 29
    .line 30
    iget-wide v3, v0, Ld0/O;->e:J

    .line 31
    .line 32
    :cond_2
    return-wide v3
.end method

.method public final e()J
    .locals 4

    .line 1
    iget-object v0, p0, Ld0/N;->g:Ld0/O;

    .line 2
    .line 3
    iget-wide v0, v0, Ld0/O;->b:J

    .line 4
    .line 5
    iget-wide v2, p0, Ld0/N;->p:J

    .line 6
    .line 7
    add-long/2addr v0, v2

    .line 8
    return-wide v0
.end method

.method public final f(FLV/T;Z)V
    .locals 7

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Ld0/N;->e:Z

    .line 3
    .line 4
    iget-object v0, p0, Ld0/N;->a:Ljava/lang/Object;

    .line 5
    .line 6
    invoke-interface {v0}, Ln0/y;->c()Ln0/f0;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    iput-object v0, p0, Ld0/N;->n:Ln0/f0;

    .line 11
    .line 12
    invoke-virtual {p0, p1, p2, p3}, Ld0/N;->j(FLV/T;Z)Lq0/u;

    .line 13
    .line 14
    .line 15
    move-result-object v2

    .line 16
    iget-object p1, p0, Ld0/N;->g:Ld0/O;

    .line 17
    .line 18
    const-wide p2, -0x7fffffffffffffffL    # -4.9E-324

    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    iget-wide v0, p1, Ld0/O;->b:J

    .line 24
    .line 25
    iget-wide v3, p1, Ld0/O;->e:J

    .line 26
    .line 27
    cmp-long p1, v3, p2

    .line 28
    .line 29
    if-eqz p1, :cond_0

    .line 30
    .line 31
    cmp-long p1, v0, v3

    .line 32
    .line 33
    if-ltz p1, :cond_0

    .line 34
    .line 35
    const-wide/16 p1, 0x1

    .line 36
    .line 37
    sub-long/2addr v3, p1

    .line 38
    const-wide/16 p1, 0x0

    .line 39
    .line 40
    invoke-static {p1, p2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    .line 41
    .line 42
    .line 43
    move-result-wide p1

    .line 44
    move-wide v3, p1

    .line 45
    goto :goto_0

    .line 46
    :cond_0
    move-wide v3, v0

    .line 47
    :goto_0
    iget-object p1, p0, Ld0/N;->j:[Ld0/f;

    .line 48
    .line 49
    array-length p1, p1

    .line 50
    new-array v6, p1, [Z

    .line 51
    .line 52
    const/4 v5, 0x0

    .line 53
    move-object v1, p0

    .line 54
    invoke-virtual/range {v1 .. v6}, Ld0/N;->a(Lq0/u;JZ[Z)J

    .line 55
    .line 56
    .line 57
    move-result-wide p1

    .line 58
    iget-wide v0, p0, Ld0/N;->p:J

    .line 59
    .line 60
    iget-object p3, p0, Ld0/N;->g:Ld0/O;

    .line 61
    .line 62
    iget-wide v2, p3, Ld0/O;->b:J

    .line 63
    .line 64
    sub-long/2addr v2, p1

    .line 65
    add-long/2addr v2, v0

    .line 66
    iput-wide v2, p0, Ld0/N;->p:J

    .line 67
    .line 68
    invoke-virtual {p3, p1, p2}, Ld0/O;->b(J)Ld0/O;

    .line 69
    .line 70
    .line 71
    move-result-object p1

    .line 72
    iput-object p1, p0, Ld0/N;->g:Ld0/O;

    .line 73
    .line 74
    return-void
.end method

.method public final g()Z
    .locals 5

    .line 1
    iget-boolean v0, p0, Ld0/N;->e:Z

    .line 2
    .line 3
    if-eqz v0, :cond_1

    .line 4
    .line 5
    iget-boolean v0, p0, Ld0/N;->f:Z

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    iget-object v0, p0, Ld0/N;->a:Ljava/lang/Object;

    .line 10
    .line 11
    invoke-interface {v0}, Ln0/a0;->f()J

    .line 12
    .line 13
    .line 14
    move-result-wide v0

    .line 15
    const-wide/high16 v2, -0x8000000000000000L

    .line 16
    .line 17
    cmp-long v4, v0, v2

    .line 18
    .line 19
    if-nez v4, :cond_1

    .line 20
    .line 21
    :cond_0
    const/4 v0, 0x1

    .line 22
    goto :goto_0

    .line 23
    :cond_1
    const/4 v0, 0x0

    .line 24
    :goto_0
    return v0
.end method

.method public final h()Z
    .locals 5

    .line 1
    iget-boolean v0, p0, Ld0/N;->e:Z

    .line 2
    .line 3
    if-eqz v0, :cond_1

    .line 4
    .line 5
    invoke-virtual {p0}, Ld0/N;->g()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    invoke-virtual {p0}, Ld0/N;->d()J

    .line 12
    .line 13
    .line 14
    move-result-wide v0

    .line 15
    iget-object v2, p0, Ld0/N;->g:Ld0/O;

    .line 16
    .line 17
    iget-wide v2, v2, Ld0/O;->b:J

    .line 18
    .line 19
    sub-long/2addr v0, v2

    .line 20
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    cmp-long v4, v0, v2

    .line 26
    .line 27
    if-ltz v4, :cond_1

    .line 28
    .line 29
    :cond_0
    const/4 v0, 0x1

    .line 30
    goto :goto_0

    .line 31
    :cond_1
    const/4 v0, 0x0

    .line 32
    :goto_0
    return v0
.end method

.method public final i()V
    .locals 3

    .line 1
    invoke-virtual {p0}, Ld0/N;->b()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Ld0/N;->a:Ljava/lang/Object;

    .line 5
    .line 6
    :try_start_0
    instance-of v1, v0, Ln0/d;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 7
    .line 8
    iget-object v2, p0, Ld0/N;->l:Ld0/Z;

    .line 9
    .line 10
    if-eqz v1, :cond_0

    .line 11
    .line 12
    :try_start_1
    check-cast v0, Ln0/d;

    .line 13
    .line 14
    iget-object v0, v0, Ln0/d;->g:Ln0/y;

    .line 15
    .line 16
    invoke-virtual {v2, v0}, Ld0/Z;->f(Ln0/y;)V

    .line 17
    .line 18
    .line 19
    goto :goto_1

    .line 20
    :catch_0
    move-exception v0

    .line 21
    goto :goto_0

    .line 22
    :cond_0
    invoke-virtual {v2, v0}, Ld0/Z;->f(Ln0/y;)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    .line 23
    .line 24
    .line 25
    goto :goto_1

    .line 26
    :goto_0
    const-string v1, "MediaPeriodHolder"

    .line 27
    .line 28
    const-string v2, "Period release failed."

    .line 29
    .line 30
    invoke-static {v1, v2, v0}, LY/l;->o(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 31
    .line 32
    .line 33
    :goto_1
    return-void
.end method

.method public final j(FLV/T;Z)Lq0/u;
    .locals 33

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    const/4 v5, 0x1

    .line 4
    iget-object v6, v1, Ld0/N;->k:Lq0/t;

    .line 5
    .line 6
    iget-object v7, v1, Ld0/N;->j:[Ld0/f;

    .line 7
    .line 8
    iget-object v8, v1, Ld0/N;->n:Ln0/f0;

    .line 9
    .line 10
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    array-length v9, v7

    .line 14
    add-int/2addr v9, v5

    .line 15
    new-array v9, v9, [I

    .line 16
    .line 17
    array-length v10, v7

    .line 18
    add-int/2addr v10, v5

    .line 19
    new-array v11, v10, [[LV/U;

    .line 20
    .line 21
    array-length v12, v7

    .line 22
    add-int/2addr v12, v5

    .line 23
    new-array v12, v12, [[[I

    .line 24
    .line 25
    const/4 v13, 0x0

    .line 26
    :goto_0
    if-ge v13, v10, :cond_0

    .line 27
    .line 28
    iget v14, v8, Ln0/f0;->a:I

    .line 29
    .line 30
    new-array v15, v14, [LV/U;

    .line 31
    .line 32
    aput-object v15, v11, v13

    .line 33
    .line 34
    new-array v14, v14, [[I

    .line 35
    .line 36
    aput-object v14, v12, v13

    .line 37
    .line 38
    add-int/2addr v13, v5

    .line 39
    goto :goto_0

    .line 40
    :cond_0
    array-length v10, v7

    .line 41
    new-array v15, v10, [I

    .line 42
    .line 43
    const/4 v13, 0x0

    .line 44
    :goto_1
    if-ge v13, v10, :cond_1

    .line 45
    .line 46
    aget-object v14, v7, v13

    .line 47
    .line 48
    invoke-virtual {v14}, Ld0/f;->A()I

    .line 49
    .line 50
    .line 51
    move-result v14

    .line 52
    aput v14, v15, v13

    .line 53
    .line 54
    add-int/2addr v13, v5

    .line 55
    goto :goto_1

    .line 56
    :cond_1
    const/4 v10, 0x0

    .line 57
    :goto_2
    iget v13, v8, Ln0/f0;->a:I

    .line 58
    .line 59
    if-ge v10, v13, :cond_a

    .line 60
    .line 61
    invoke-virtual {v8, v10}, Ln0/f0;->a(I)LV/U;

    .line 62
    .line 63
    .line 64
    move-result-object v13

    .line 65
    iget v14, v13, LV/U;->c:I

    .line 66
    .line 67
    const/4 v0, 0x5

    .line 68
    if-ne v14, v0, :cond_2

    .line 69
    .line 70
    const/4 v0, 0x1

    .line 71
    goto :goto_3

    .line 72
    :cond_2
    const/4 v0, 0x0

    .line 73
    :goto_3
    array-length v14, v7

    .line 74
    const/4 v2, 0x0

    .line 75
    const/4 v4, 0x0

    .line 76
    const/16 v16, 0x1

    .line 77
    .line 78
    :goto_4
    array-length v3, v7

    .line 79
    if-ge v4, v3, :cond_7

    .line 80
    .line 81
    aget-object v3, v7, v4

    .line 82
    .line 83
    move-object/from16 v17, v8

    .line 84
    .line 85
    move-object/from16 v18, v15

    .line 86
    .line 87
    const/4 v5, 0x0

    .line 88
    const/4 v8, 0x0

    .line 89
    :goto_5
    iget v15, v13, LV/U;->a:I

    .line 90
    .line 91
    if-ge v5, v15, :cond_3

    .line 92
    .line 93
    iget-object v15, v13, LV/U;->d:[LV/o;

    .line 94
    .line 95
    aget-object v15, v15, v5

    .line 96
    .line 97
    invoke-virtual {v3, v15}, Ld0/f;->z(LV/o;)I

    .line 98
    .line 99
    .line 100
    move-result v15

    .line 101
    and-int/lit8 v15, v15, 0x7

    .line 102
    .line 103
    invoke-static {v8, v15}, Ljava/lang/Math;->max(II)I

    .line 104
    .line 105
    .line 106
    move-result v8

    .line 107
    const/4 v15, 0x1

    .line 108
    add-int/2addr v5, v15

    .line 109
    goto :goto_5

    .line 110
    :cond_3
    aget v3, v9, v4

    .line 111
    .line 112
    if-nez v3, :cond_4

    .line 113
    .line 114
    const/4 v3, 0x1

    .line 115
    goto :goto_6

    .line 116
    :cond_4
    const/4 v3, 0x0

    .line 117
    :goto_6
    if-gt v8, v2, :cond_6

    .line 118
    .line 119
    if-ne v8, v2, :cond_5

    .line 120
    .line 121
    if-eqz v0, :cond_5

    .line 122
    .line 123
    if-nez v16, :cond_5

    .line 124
    .line 125
    if-eqz v3, :cond_5

    .line 126
    .line 127
    goto :goto_8

    .line 128
    :cond_5
    :goto_7
    const/4 v3, 0x1

    .line 129
    goto :goto_9

    .line 130
    :cond_6
    :goto_8
    move/from16 v16, v3

    .line 131
    .line 132
    move v14, v4

    .line 133
    move v2, v8

    .line 134
    goto :goto_7

    .line 135
    :goto_9
    add-int/2addr v4, v3

    .line 136
    move-object/from16 v8, v17

    .line 137
    .line 138
    move-object/from16 v15, v18

    .line 139
    .line 140
    const/4 v5, 0x1

    .line 141
    goto :goto_4

    .line 142
    :cond_7
    move-object/from16 v17, v8

    .line 143
    .line 144
    move-object/from16 v18, v15

    .line 145
    .line 146
    array-length v0, v7

    .line 147
    if-ne v14, v0, :cond_8

    .line 148
    .line 149
    iget v0, v13, LV/U;->a:I

    .line 150
    .line 151
    new-array v0, v0, [I

    .line 152
    .line 153
    const/4 v4, 0x1

    .line 154
    goto :goto_b

    .line 155
    :cond_8
    aget-object v0, v7, v14

    .line 156
    .line 157
    iget v2, v13, LV/U;->a:I

    .line 158
    .line 159
    new-array v2, v2, [I

    .line 160
    .line 161
    const/4 v3, 0x0

    .line 162
    :goto_a
    iget v4, v13, LV/U;->a:I

    .line 163
    .line 164
    if-ge v3, v4, :cond_9

    .line 165
    .line 166
    iget-object v4, v13, LV/U;->d:[LV/o;

    .line 167
    .line 168
    aget-object v4, v4, v3

    .line 169
    .line 170
    invoke-virtual {v0, v4}, Ld0/f;->z(LV/o;)I

    .line 171
    .line 172
    .line 173
    move-result v4

    .line 174
    aput v4, v2, v3

    .line 175
    .line 176
    const/4 v4, 0x1

    .line 177
    add-int/2addr v3, v4

    .line 178
    goto :goto_a

    .line 179
    :cond_9
    const/4 v4, 0x1

    .line 180
    move-object v0, v2

    .line 181
    :goto_b
    aget v2, v9, v14

    .line 182
    .line 183
    aget-object v3, v11, v14

    .line 184
    .line 185
    aput-object v13, v3, v2

    .line 186
    .line 187
    aget-object v3, v12, v14

    .line 188
    .line 189
    aput-object v0, v3, v2

    .line 190
    .line 191
    add-int/2addr v2, v4

    .line 192
    aput v2, v9, v14

    .line 193
    .line 194
    add-int/2addr v10, v4

    .line 195
    move-object/from16 v8, v17

    .line 196
    .line 197
    move-object/from16 v15, v18

    .line 198
    .line 199
    const/4 v5, 0x1

    .line 200
    goto/16 :goto_2

    .line 201
    .line 202
    :cond_a
    move-object/from16 v18, v15

    .line 203
    .line 204
    array-length v0, v7

    .line 205
    new-array v15, v0, [Ln0/f0;

    .line 206
    .line 207
    array-length v0, v7

    .line 208
    new-array v0, v0, [Ljava/lang/String;

    .line 209
    .line 210
    array-length v2, v7

    .line 211
    new-array v14, v2, [I

    .line 212
    .line 213
    const/4 v2, 0x0

    .line 214
    :goto_c
    array-length v3, v7

    .line 215
    if-ge v2, v3, :cond_b

    .line 216
    .line 217
    aget v3, v9, v2

    .line 218
    .line 219
    new-instance v4, Ln0/f0;

    .line 220
    .line 221
    aget-object v5, v11, v2

    .line 222
    .line 223
    invoke-static {v3, v5}, LY/x;->N(I[Ljava/lang/Object;)[Ljava/lang/Object;

    .line 224
    .line 225
    .line 226
    move-result-object v5

    .line 227
    check-cast v5, [LV/U;

    .line 228
    .line 229
    invoke-direct {v4, v5}, Ln0/f0;-><init>([LV/U;)V

    .line 230
    .line 231
    .line 232
    aput-object v4, v15, v2

    .line 233
    .line 234
    aget-object v4, v12, v2

    .line 235
    .line 236
    invoke-static {v3, v4}, LY/x;->N(I[Ljava/lang/Object;)[Ljava/lang/Object;

    .line 237
    .line 238
    .line 239
    move-result-object v3

    .line 240
    check-cast v3, [[I

    .line 241
    .line 242
    aput-object v3, v12, v2

    .line 243
    .line 244
    aget-object v3, v7, v2

    .line 245
    .line 246
    invoke-virtual {v3}, Ld0/f;->i()Ljava/lang/String;

    .line 247
    .line 248
    .line 249
    move-result-object v3

    .line 250
    aput-object v3, v0, v2

    .line 251
    .line 252
    aget-object v3, v7, v2

    .line 253
    .line 254
    iget v3, v3, Ld0/f;->h:I

    .line 255
    .line 256
    aput v3, v14, v2

    .line 257
    .line 258
    const/4 v3, 0x1

    .line 259
    add-int/2addr v2, v3

    .line 260
    goto :goto_c

    .line 261
    :cond_b
    array-length v0, v7

    .line 262
    aget v0, v9, v0

    .line 263
    .line 264
    new-instance v2, Ln0/f0;

    .line 265
    .line 266
    array-length v3, v7

    .line 267
    aget-object v3, v11, v3

    .line 268
    .line 269
    invoke-static {v0, v3}, LY/x;->N(I[Ljava/lang/Object;)[Ljava/lang/Object;

    .line 270
    .line 271
    .line 272
    move-result-object v0

    .line 273
    check-cast v0, [LV/U;

    .line 274
    .line 275
    invoke-direct {v2, v0}, Ln0/f0;-><init>([LV/U;)V

    .line 276
    .line 277
    .line 278
    new-instance v0, LZ/s;

    .line 279
    .line 280
    move-object v13, v0

    .line 281
    move-object/from16 v3, v18

    .line 282
    .line 283
    move-object/from16 v16, v3

    .line 284
    .line 285
    move-object/from16 v17, v12

    .line 286
    .line 287
    move-object/from16 v18, v2

    .line 288
    .line 289
    invoke-direct/range {v13 .. v18}, LZ/s;-><init>([I[Ln0/f0;[I[[[ILn0/f0;)V

    .line 290
    .line 291
    .line 292
    check-cast v6, Lq0/p;

    .line 293
    .line 294
    iget-object v2, v6, Lq0/p;->c:Ljava/lang/Object;

    .line 295
    .line 296
    monitor-enter v2

    .line 297
    :try_start_0
    iget-object v4, v6, Lq0/p;->g:Lq0/j;

    .line 298
    .line 299
    iget-boolean v5, v4, Lq0/j;->w:Z

    .line 300
    .line 301
    if-eqz v5, :cond_d

    .line 302
    .line 303
    sget v5, LY/x;->a:I

    .line 304
    .line 305
    const/16 v7, 0x20

    .line 306
    .line 307
    if-lt v5, v7, :cond_d

    .line 308
    .line 309
    iget-object v5, v6, Lq0/p;->h:Lp1/b;

    .line 310
    .line 311
    if-eqz v5, :cond_d

    .line 312
    .line 313
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    .line 314
    .line 315
    .line 316
    move-result-object v7

    .line 317
    invoke-static {v7}, LY/l;->j(Ljava/lang/Object;)V

    .line 318
    .line 319
    .line 320
    iget-object v8, v5, Lp1/b;->d:Ljava/lang/Object;

    .line 321
    .line 322
    check-cast v8, Lq0/k;

    .line 323
    .line 324
    if-nez v8, :cond_d

    .line 325
    .line 326
    iget-object v8, v5, Lp1/b;->c:Ljava/lang/Object;

    .line 327
    .line 328
    check-cast v8, Landroid/os/Handler;

    .line 329
    .line 330
    if-eqz v8, :cond_c

    .line 331
    .line 332
    goto :goto_e

    .line 333
    :cond_c
    new-instance v8, Lq0/k;

    .line 334
    .line 335
    invoke-direct {v8, v6}, Lq0/k;-><init>(Lq0/p;)V

    .line 336
    .line 337
    .line 338
    iput-object v8, v5, Lp1/b;->d:Ljava/lang/Object;

    .line 339
    .line 340
    new-instance v8, Landroid/os/Handler;

    .line 341
    .line 342
    invoke-direct {v8, v7}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 343
    .line 344
    .line 345
    iput-object v8, v5, Lp1/b;->c:Ljava/lang/Object;

    .line 346
    .line 347
    iget-object v7, v5, Lp1/b;->b:Ljava/lang/Object;

    .line 348
    .line 349
    check-cast v7, Landroid/media/Spatializer;

    .line 350
    .line 351
    new-instance v9, Lf0/y;

    .line 352
    .line 353
    invoke-direct {v9, v8}, Lf0/y;-><init>(Landroid/os/Handler;)V

    .line 354
    .line 355
    .line 356
    iget-object v5, v5, Lp1/b;->d:Ljava/lang/Object;

    .line 357
    .line 358
    check-cast v5, Lq0/k;

    .line 359
    .line 360
    invoke-static {v7, v9, v5}, LF/c;->e(Landroid/media/Spatializer;Lf0/y;Lq0/k;)V

    .line 361
    .line 362
    .line 363
    goto :goto_e

    .line 364
    :goto_d
    move-object v3, v1

    .line 365
    goto/16 :goto_5b

    .line 366
    .line 367
    :catchall_0
    move-exception v0

    .line 368
    goto :goto_d

    .line 369
    :cond_d
    :goto_e
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 370
    iget v2, v0, LZ/s;->a:I

    .line 371
    .line 372
    new-array v5, v2, [Lq0/q;

    .line 373
    .line 374
    iget-object v7, v4, LV/Y;->m:LV/W;

    .line 375
    .line 376
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 377
    .line 378
    .line 379
    new-instance v7, Le0/b;

    .line 380
    .line 381
    const/4 v8, 0x3

    .line 382
    invoke-direct {v7, v4, v8, v3}, Le0/b;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 383
    .line 384
    .line 385
    new-instance v8, LB/d;

    .line 386
    .line 387
    const/16 v9, 0xa

    .line 388
    .line 389
    invoke-direct {v8, v9}, LB/d;-><init>(I)V

    .line 390
    .line 391
    .line 392
    const/4 v9, 0x2

    .line 393
    invoke-static {v9, v0, v12, v7, v8}, Lq0/p;->i(ILZ/s;[[[ILq0/m;Ljava/util/Comparator;)Landroid/util/Pair;

    .line 394
    .line 395
    .line 396
    move-result-object v7

    .line 397
    iget-object v8, v4, LV/Y;->m:LV/W;

    .line 398
    .line 399
    if-nez v7, :cond_e

    .line 400
    .line 401
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 402
    .line 403
    .line 404
    new-instance v10, LA0/a;

    .line 405
    .line 406
    const/16 v11, 0x14

    .line 407
    .line 408
    invoke-direct {v10, v11, v4}, LA0/a;-><init>(ILjava/lang/Object;)V

    .line 409
    .line 410
    .line 411
    new-instance v11, LB/d;

    .line 412
    .line 413
    const/16 v13, 0x8

    .line 414
    .line 415
    invoke-direct {v11, v13}, LB/d;-><init>(I)V

    .line 416
    .line 417
    .line 418
    const/4 v13, 0x4

    .line 419
    invoke-static {v13, v0, v12, v10, v11}, Lq0/p;->i(ILZ/s;[[[ILq0/m;Ljava/util/Comparator;)Landroid/util/Pair;

    .line 420
    .line 421
    .line 422
    move-result-object v10

    .line 423
    goto :goto_f

    .line 424
    :cond_e
    const/4 v10, 0x0

    .line 425
    :goto_f
    if-eqz v10, :cond_f

    .line 426
    .line 427
    iget-object v7, v10, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 428
    .line 429
    check-cast v7, Ljava/lang/Integer;

    .line 430
    .line 431
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    .line 432
    .line 433
    .line 434
    move-result v7

    .line 435
    iget-object v10, v10, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 436
    .line 437
    check-cast v10, Lq0/q;

    .line 438
    .line 439
    aput-object v10, v5, v7

    .line 440
    .line 441
    goto :goto_10

    .line 442
    :cond_f
    if-eqz v7, :cond_10

    .line 443
    .line 444
    iget-object v10, v7, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 445
    .line 446
    check-cast v10, Ljava/lang/Integer;

    .line 447
    .line 448
    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    .line 449
    .line 450
    .line 451
    move-result v10

    .line 452
    iget-object v7, v7, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 453
    .line 454
    check-cast v7, Lq0/q;

    .line 455
    .line 456
    aput-object v7, v5, v10

    .line 457
    .line 458
    :cond_10
    :goto_10
    const/4 v7, 0x0

    .line 459
    :goto_11
    iget-object v10, v0, LZ/s;->c:Ljava/lang/Object;

    .line 460
    .line 461
    check-cast v10, [Ln0/f0;

    .line 462
    .line 463
    iget-object v11, v0, LZ/s;->b:Ljava/lang/Object;

    .line 464
    .line 465
    check-cast v11, [I

    .line 466
    .line 467
    iget v13, v0, LZ/s;->a:I

    .line 468
    .line 469
    if-ge v7, v13, :cond_12

    .line 470
    .line 471
    aget v13, v11, v7

    .line 472
    .line 473
    if-ne v9, v13, :cond_11

    .line 474
    .line 475
    aget-object v13, v10, v7

    .line 476
    .line 477
    iget v13, v13, Ln0/f0;->a:I

    .line 478
    .line 479
    if-lez v13, :cond_11

    .line 480
    .line 481
    const/4 v7, 0x1

    .line 482
    const/4 v13, 0x1

    .line 483
    goto :goto_12

    .line 484
    :cond_11
    const/4 v13, 0x1

    .line 485
    add-int/2addr v7, v13

    .line 486
    goto :goto_11

    .line 487
    :cond_12
    const/4 v13, 0x1

    .line 488
    const/4 v7, 0x0

    .line 489
    :goto_12
    new-instance v14, Lq0/d;

    .line 490
    .line 491
    invoke-direct {v14, v6, v4, v7, v3}, Lq0/d;-><init>(Lq0/p;Lq0/j;Z[I)V

    .line 492
    .line 493
    .line 494
    new-instance v3, LB/d;

    .line 495
    .line 496
    const/16 v7, 0x9

    .line 497
    .line 498
    invoke-direct {v3, v7}, LB/d;-><init>(I)V

    .line 499
    .line 500
    .line 501
    invoke-static {v13, v0, v12, v14, v3}, Lq0/p;->i(ILZ/s;[[[ILq0/m;Ljava/util/Comparator;)Landroid/util/Pair;

    .line 502
    .line 503
    .line 504
    move-result-object v3

    .line 505
    if-eqz v3, :cond_13

    .line 506
    .line 507
    iget-object v7, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 508
    .line 509
    check-cast v7, Ljava/lang/Integer;

    .line 510
    .line 511
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    .line 512
    .line 513
    .line 514
    move-result v7

    .line 515
    iget-object v13, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 516
    .line 517
    check-cast v13, Lq0/q;

    .line 518
    .line 519
    aput-object v13, v5, v7

    .line 520
    .line 521
    :cond_13
    if-nez v3, :cond_14

    .line 522
    .line 523
    const/4 v3, 0x0

    .line 524
    goto :goto_13

    .line 525
    :cond_14
    iget-object v3, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 526
    .line 527
    check-cast v3, Lq0/q;

    .line 528
    .line 529
    iget-object v7, v3, Lq0/q;->a:LV/U;

    .line 530
    .line 531
    iget-object v3, v3, Lq0/q;->b:[I

    .line 532
    .line 533
    const/4 v13, 0x0

    .line 534
    aget v3, v3, v13

    .line 535
    .line 536
    iget-object v7, v7, LV/U;->d:[LV/o;

    .line 537
    .line 538
    aget-object v3, v7, v3

    .line 539
    .line 540
    iget-object v3, v3, LV/o;->d:Ljava/lang/String;

    .line 541
    .line 542
    :goto_13
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 543
    .line 544
    .line 545
    new-instance v7, Le0/b;

    .line 546
    .line 547
    const/4 v8, 0x4

    .line 548
    invoke-direct {v7, v4, v8, v3}, Le0/b;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 549
    .line 550
    .line 551
    new-instance v3, LB/d;

    .line 552
    .line 553
    const/16 v8, 0xb

    .line 554
    .line 555
    invoke-direct {v3, v8}, LB/d;-><init>(I)V

    .line 556
    .line 557
    .line 558
    const/4 v8, 0x3

    .line 559
    invoke-static {v8, v0, v12, v7, v3}, Lq0/p;->i(ILZ/s;[[[ILq0/m;Ljava/util/Comparator;)Landroid/util/Pair;

    .line 560
    .line 561
    .line 562
    move-result-object v3

    .line 563
    if-eqz v3, :cond_15

    .line 564
    .line 565
    iget-object v7, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 566
    .line 567
    check-cast v7, Ljava/lang/Integer;

    .line 568
    .line 569
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    .line 570
    .line 571
    .line 572
    move-result v7

    .line 573
    iget-object v3, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 574
    .line 575
    check-cast v3, Lq0/q;

    .line 576
    .line 577
    aput-object v3, v5, v7

    .line 578
    .line 579
    :cond_15
    const/4 v3, 0x0

    .line 580
    :goto_14
    if-ge v3, v2, :cond_1d

    .line 581
    .line 582
    aget v7, v11, v3

    .line 583
    .line 584
    if-eq v7, v9, :cond_1c

    .line 585
    .line 586
    const/4 v8, 0x1

    .line 587
    if-eq v7, v8, :cond_1c

    .line 588
    .line 589
    const/4 v8, 0x3

    .line 590
    if-eq v7, v8, :cond_1c

    .line 591
    .line 592
    const/4 v13, 0x4

    .line 593
    if-eq v7, v13, :cond_1c

    .line 594
    .line 595
    aget-object v7, v10, v3

    .line 596
    .line 597
    aget-object v13, v12, v3

    .line 598
    .line 599
    const/4 v8, 0x0

    .line 600
    const/4 v14, 0x0

    .line 601
    const/4 v15, 0x0

    .line 602
    const/16 v16, 0x0

    .line 603
    .line 604
    :goto_15
    iget v9, v7, Ln0/f0;->a:I

    .line 605
    .line 606
    if-ge v8, v9, :cond_1a

    .line 607
    .line 608
    invoke-virtual {v7, v8}, Ln0/f0;->a(I)LV/U;

    .line 609
    .line 610
    .line 611
    move-result-object v9

    .line 612
    aget-object v18, v13, v8

    .line 613
    .line 614
    move-object/from16 v20, v7

    .line 615
    .line 616
    move-object/from16 v21, v10

    .line 617
    .line 618
    const/4 v7, 0x0

    .line 619
    :goto_16
    iget v10, v9, LV/U;->a:I

    .line 620
    .line 621
    if-ge v7, v10, :cond_19

    .line 622
    .line 623
    aget v10, v18, v7

    .line 624
    .line 625
    move-object/from16 v22, v11

    .line 626
    .line 627
    iget-boolean v11, v4, Lq0/j;->x:Z

    .line 628
    .line 629
    invoke-static {v10, v11}, LE/h;->h(IZ)Z

    .line 630
    .line 631
    .line 632
    move-result v10

    .line 633
    if-eqz v10, :cond_18

    .line 634
    .line 635
    iget-object v10, v9, LV/U;->d:[LV/o;

    .line 636
    .line 637
    aget-object v10, v10, v7

    .line 638
    .line 639
    new-instance v11, Lq0/h;

    .line 640
    .line 641
    move-object/from16 v23, v9

    .line 642
    .line 643
    aget v9, v18, v7

    .line 644
    .line 645
    invoke-direct {v11, v10, v9}, Lq0/h;-><init>(LV/o;I)V

    .line 646
    .line 647
    .line 648
    if-eqz v15, :cond_16

    .line 649
    .line 650
    sget-object v9, LG1/y;->a:LG1/w;

    .line 651
    .line 652
    iget-boolean v10, v15, Lq0/h;->h:Z

    .line 653
    .line 654
    move-object/from16 v24, v12

    .line 655
    .line 656
    iget-boolean v12, v11, Lq0/h;->h:Z

    .line 657
    .line 658
    invoke-virtual {v9, v12, v10}, LG1/w;->c(ZZ)LG1/y;

    .line 659
    .line 660
    .line 661
    move-result-object v9

    .line 662
    iget-boolean v10, v11, Lq0/h;->g:Z

    .line 663
    .line 664
    iget-boolean v12, v15, Lq0/h;->g:Z

    .line 665
    .line 666
    invoke-virtual {v9, v10, v12}, LG1/y;->c(ZZ)LG1/y;

    .line 667
    .line 668
    .line 669
    move-result-object v9

    .line 670
    invoke-virtual {v9}, LG1/y;->e()I

    .line 671
    .line 672
    .line 673
    move-result v9

    .line 674
    if-lez v9, :cond_17

    .line 675
    .line 676
    goto :goto_17

    .line 677
    :cond_16
    move-object/from16 v24, v12

    .line 678
    .line 679
    :goto_17
    move/from16 v16, v7

    .line 680
    .line 681
    move-object v15, v11

    .line 682
    move-object/from16 v14, v23

    .line 683
    .line 684
    :cond_17
    :goto_18
    const/4 v9, 0x1

    .line 685
    goto :goto_19

    .line 686
    :cond_18
    move-object/from16 v23, v9

    .line 687
    .line 688
    move-object/from16 v24, v12

    .line 689
    .line 690
    goto :goto_18

    .line 691
    :goto_19
    add-int/2addr v7, v9

    .line 692
    move-object/from16 v11, v22

    .line 693
    .line 694
    move-object/from16 v9, v23

    .line 695
    .line 696
    move-object/from16 v12, v24

    .line 697
    .line 698
    goto :goto_16

    .line 699
    :cond_19
    move-object/from16 v22, v11

    .line 700
    .line 701
    move-object/from16 v24, v12

    .line 702
    .line 703
    const/4 v9, 0x1

    .line 704
    add-int/2addr v8, v9

    .line 705
    move-object/from16 v7, v20

    .line 706
    .line 707
    move-object/from16 v10, v21

    .line 708
    .line 709
    goto :goto_15

    .line 710
    :cond_1a
    move-object/from16 v21, v10

    .line 711
    .line 712
    move-object/from16 v22, v11

    .line 713
    .line 714
    move-object/from16 v24, v12

    .line 715
    .line 716
    if-nez v14, :cond_1b

    .line 717
    .line 718
    const/4 v7, 0x0

    .line 719
    goto :goto_1a

    .line 720
    :cond_1b
    new-instance v7, Lq0/q;

    .line 721
    .line 722
    filled-new-array/range {v16 .. v16}, [I

    .line 723
    .line 724
    .line 725
    move-result-object v8

    .line 726
    invoke-direct {v7, v14, v8}, Lq0/q;-><init>(LV/U;[I)V

    .line 727
    .line 728
    .line 729
    :goto_1a
    aput-object v7, v5, v3

    .line 730
    .line 731
    :goto_1b
    const/4 v7, 0x1

    .line 732
    goto :goto_1c

    .line 733
    :cond_1c
    move-object/from16 v21, v10

    .line 734
    .line 735
    move-object/from16 v22, v11

    .line 736
    .line 737
    move-object/from16 v24, v12

    .line 738
    .line 739
    goto :goto_1b

    .line 740
    :goto_1c
    add-int/2addr v3, v7

    .line 741
    move-object/from16 v10, v21

    .line 742
    .line 743
    move-object/from16 v11, v22

    .line 744
    .line 745
    move-object/from16 v12, v24

    .line 746
    .line 747
    const/4 v9, 0x2

    .line 748
    goto/16 :goto_14

    .line 749
    .line 750
    :cond_1d
    iget v3, v0, LZ/s;->a:I

    .line 751
    .line 752
    new-instance v7, Ljava/util/HashMap;

    .line 753
    .line 754
    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    .line 755
    .line 756
    .line 757
    const/4 v8, 0x0

    .line 758
    :goto_1d
    iget-object v9, v0, LZ/s;->c:Ljava/lang/Object;

    .line 759
    .line 760
    check-cast v9, [Ln0/f0;

    .line 761
    .line 762
    if-ge v8, v3, :cond_1e

    .line 763
    .line 764
    aget-object v9, v9, v8

    .line 765
    .line 766
    invoke-static {v9, v4, v7}, Lq0/p;->c(Ln0/f0;Lq0/j;Ljava/util/HashMap;)V

    .line 767
    .line 768
    .line 769
    const/4 v9, 0x1

    .line 770
    add-int/2addr v8, v9

    .line 771
    goto :goto_1d

    .line 772
    :cond_1e
    iget-object v8, v0, LZ/s;->f:Ljava/lang/Object;

    .line 773
    .line 774
    check-cast v8, Ln0/f0;

    .line 775
    .line 776
    invoke-static {v8, v4, v7}, Lq0/p;->c(Ln0/f0;Lq0/j;Ljava/util/HashMap;)V

    .line 777
    .line 778
    .line 779
    const/4 v8, 0x0

    .line 780
    :goto_1e
    const/4 v10, -0x1

    .line 781
    if-ge v8, v3, :cond_21

    .line 782
    .line 783
    iget-object v11, v0, LZ/s;->b:Ljava/lang/Object;

    .line 784
    .line 785
    check-cast v11, [I

    .line 786
    .line 787
    aget v11, v11, v8

    .line 788
    .line 789
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 790
    .line 791
    .line 792
    move-result-object v11

    .line 793
    invoke-virtual {v7, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 794
    .line 795
    .line 796
    move-result-object v11

    .line 797
    check-cast v11, LV/V;

    .line 798
    .line 799
    if-nez v11, :cond_1f

    .line 800
    .line 801
    :goto_1f
    const/4 v10, 0x1

    .line 802
    goto :goto_21

    .line 803
    :cond_1f
    iget-object v12, v11, LV/V;->b:LG1/G;

    .line 804
    .line 805
    invoke-virtual {v12}, Ljava/util/AbstractCollection;->isEmpty()Z

    .line 806
    .line 807
    .line 808
    move-result v13

    .line 809
    if-nez v13, :cond_20

    .line 810
    .line 811
    aget-object v13, v9, v8

    .line 812
    .line 813
    iget-object v11, v11, LV/V;->a:LV/U;

    .line 814
    .line 815
    invoke-virtual {v13, v11}, Ln0/f0;->b(LV/U;)I

    .line 816
    .line 817
    .line 818
    move-result v13

    .line 819
    if-eq v13, v10, :cond_20

    .line 820
    .line 821
    new-instance v10, Lq0/q;

    .line 822
    .line 823
    invoke-static {v12}, Landroid/support/v4/media/session/b;->Y(Ljava/util/Collection;)[I

    .line 824
    .line 825
    .line 826
    move-result-object v12

    .line 827
    invoke-direct {v10, v11, v12}, Lq0/q;-><init>(LV/U;[I)V

    .line 828
    .line 829
    .line 830
    goto :goto_20

    .line 831
    :cond_20
    const/4 v10, 0x0

    .line 832
    :goto_20
    aput-object v10, v5, v8

    .line 833
    .line 834
    goto :goto_1f

    .line 835
    :goto_21
    add-int/2addr v8, v10

    .line 836
    goto :goto_1e

    .line 837
    :cond_21
    iget v3, v0, LZ/s;->a:I

    .line 838
    .line 839
    const/4 v7, 0x0

    .line 840
    :goto_22
    if-ge v7, v3, :cond_25

    .line 841
    .line 842
    iget-object v8, v0, LZ/s;->c:Ljava/lang/Object;

    .line 843
    .line 844
    check-cast v8, [Ln0/f0;

    .line 845
    .line 846
    aget-object v8, v8, v7

    .line 847
    .line 848
    iget-object v9, v4, Lq0/j;->z:Landroid/util/SparseArray;

    .line 849
    .line 850
    invoke-virtual {v9, v7}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 851
    .line 852
    .line 853
    move-result-object v9

    .line 854
    check-cast v9, Ljava/util/Map;

    .line 855
    .line 856
    if-eqz v9, :cond_24

    .line 857
    .line 858
    invoke-interface {v9, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 859
    .line 860
    .line 861
    move-result v9

    .line 862
    if-eqz v9, :cond_24

    .line 863
    .line 864
    iget-object v9, v4, Lq0/j;->z:Landroid/util/SparseArray;

    .line 865
    .line 866
    invoke-virtual {v9, v7}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 867
    .line 868
    .line 869
    move-result-object v9

    .line 870
    check-cast v9, Ljava/util/Map;

    .line 871
    .line 872
    if-eqz v9, :cond_22

    .line 873
    .line 874
    invoke-interface {v9, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 875
    .line 876
    .line 877
    move-result-object v8

    .line 878
    if-nez v8, :cond_23

    .line 879
    .line 880
    :cond_22
    const/4 v8, 0x0

    .line 881
    goto :goto_23

    .line 882
    :cond_23
    new-instance v0, Ljava/lang/ClassCastException;

    .line 883
    .line 884
    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    .line 885
    .line 886
    .line 887
    throw v0

    .line 888
    :goto_23
    aput-object v8, v5, v7

    .line 889
    .line 890
    :cond_24
    const/4 v8, 0x1

    .line 891
    add-int/2addr v7, v8

    .line 892
    goto :goto_22

    .line 893
    :cond_25
    const/4 v3, 0x0

    .line 894
    :goto_24
    if-ge v3, v2, :cond_28

    .line 895
    .line 896
    iget-object v7, v0, LZ/s;->b:Ljava/lang/Object;

    .line 897
    .line 898
    check-cast v7, [I

    .line 899
    .line 900
    aget v7, v7, v3

    .line 901
    .line 902
    iget-object v8, v4, Lq0/j;->A:Landroid/util/SparseBooleanArray;

    .line 903
    .line 904
    invoke-virtual {v8, v3}, Landroid/util/SparseBooleanArray;->get(I)Z

    .line 905
    .line 906
    .line 907
    move-result v8

    .line 908
    if-nez v8, :cond_26

    .line 909
    .line 910
    iget-object v8, v4, LV/Y;->r:LG1/J;

    .line 911
    .line 912
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 913
    .line 914
    .line 915
    move-result-object v7

    .line 916
    invoke-virtual {v8, v7}, LG1/B;->contains(Ljava/lang/Object;)Z

    .line 917
    .line 918
    .line 919
    move-result v7

    .line 920
    if-eqz v7, :cond_27

    .line 921
    .line 922
    :cond_26
    const/4 v7, 0x0

    .line 923
    goto :goto_26

    .line 924
    :cond_27
    :goto_25
    const/4 v7, 0x1

    .line 925
    goto :goto_27

    .line 926
    :goto_26
    aput-object v7, v5, v3

    .line 927
    .line 928
    goto :goto_25

    .line 929
    :goto_27
    add-int/2addr v3, v7

    .line 930
    goto :goto_24

    .line 931
    :cond_28
    iget-object v3, v6, Lq0/p;->e:Lf1/d;

    .line 932
    .line 933
    iget-object v6, v6, Lq0/t;->b:Lr0/d;

    .line 934
    .line 935
    invoke-static {v6}, LY/l;->j(Ljava/lang/Object;)V

    .line 936
    .line 937
    .line 938
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 939
    .line 940
    .line 941
    new-instance v3, Ljava/util/ArrayList;

    .line 942
    .line 943
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 944
    .line 945
    .line 946
    const/4 v7, 0x0

    .line 947
    :goto_28
    array-length v8, v5

    .line 948
    const-wide/16 v11, 0x0

    .line 949
    .line 950
    if-ge v7, v8, :cond_2b

    .line 951
    .line 952
    aget-object v8, v5, v7

    .line 953
    .line 954
    if-eqz v8, :cond_2a

    .line 955
    .line 956
    iget-object v8, v8, Lq0/q;->b:[I

    .line 957
    .line 958
    array-length v8, v8

    .line 959
    const/4 v9, 0x1

    .line 960
    if-le v8, v9, :cond_29

    .line 961
    .line 962
    invoke-static {}, LG1/G;->h()LG1/D;

    .line 963
    .line 964
    .line 965
    move-result-object v8

    .line 966
    new-instance v13, Lq0/a;

    .line 967
    .line 968
    invoke-direct {v13, v11, v12, v11, v12}, Lq0/a;-><init>(JJ)V

    .line 969
    .line 970
    .line 971
    invoke-virtual {v8, v13}, LG1/D;->c(Ljava/lang/Object;)V

    .line 972
    .line 973
    .line 974
    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 975
    .line 976
    .line 977
    const/4 v8, 0x0

    .line 978
    goto :goto_2b

    .line 979
    :cond_29
    :goto_29
    const/4 v8, 0x0

    .line 980
    goto :goto_2a

    .line 981
    :cond_2a
    const/4 v9, 0x1

    .line 982
    goto :goto_29

    .line 983
    :goto_2a
    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 984
    .line 985
    .line 986
    :goto_2b
    add-int/2addr v7, v9

    .line 987
    goto :goto_28

    .line 988
    :cond_2b
    const/4 v8, 0x0

    .line 989
    array-length v7, v5

    .line 990
    new-array v9, v7, [[J

    .line 991
    .line 992
    const/4 v13, 0x0

    .line 993
    :goto_2c
    array-length v14, v5

    .line 994
    const-wide/16 v15, -0x1

    .line 995
    .line 996
    if-ge v13, v14, :cond_2f

    .line 997
    .line 998
    aget-object v14, v5, v13

    .line 999
    .line 1000
    if-nez v14, :cond_2c

    .line 1001
    .line 1002
    const/4 v8, 0x0

    .line 1003
    new-array v14, v8, [J

    .line 1004
    .line 1005
    aput-object v14, v9, v13

    .line 1006
    .line 1007
    move-object v12, v0

    .line 1008
    const/4 v0, 0x1

    .line 1009
    goto :goto_2e

    .line 1010
    :cond_2c
    iget-object v8, v14, Lq0/q;->b:[I

    .line 1011
    .line 1012
    array-length v11, v8

    .line 1013
    new-array v11, v11, [J

    .line 1014
    .line 1015
    aput-object v11, v9, v13

    .line 1016
    .line 1017
    const/4 v11, 0x0

    .line 1018
    :goto_2d
    array-length v12, v8

    .line 1019
    if-ge v11, v12, :cond_2e

    .line 1020
    .line 1021
    aget v12, v8, v11

    .line 1022
    .line 1023
    iget-object v10, v14, Lq0/q;->a:LV/U;

    .line 1024
    .line 1025
    iget-object v10, v10, LV/U;->d:[LV/o;

    .line 1026
    .line 1027
    aget-object v10, v10, v12

    .line 1028
    .line 1029
    iget v10, v10, LV/o;->j:I

    .line 1030
    .line 1031
    move-object v12, v0

    .line 1032
    int-to-long v0, v10

    .line 1033
    aget-object v10, v9, v13

    .line 1034
    .line 1035
    cmp-long v20, v0, v15

    .line 1036
    .line 1037
    if-nez v20, :cond_2d

    .line 1038
    .line 1039
    const-wide/16 v0, 0x0

    .line 1040
    .line 1041
    :cond_2d
    aput-wide v0, v10, v11

    .line 1042
    .line 1043
    const/4 v0, 0x1

    .line 1044
    add-int/2addr v11, v0

    .line 1045
    const/4 v10, -0x1

    .line 1046
    move-object/from16 v1, p0

    .line 1047
    .line 1048
    move-object v0, v12

    .line 1049
    goto :goto_2d

    .line 1050
    :cond_2e
    move-object v12, v0

    .line 1051
    const/4 v0, 0x1

    .line 1052
    aget-object v1, v9, v13

    .line 1053
    .line 1054
    invoke-static {v1}, Ljava/util/Arrays;->sort([J)V

    .line 1055
    .line 1056
    .line 1057
    :goto_2e
    add-int/2addr v13, v0

    .line 1058
    const/4 v8, 0x0

    .line 1059
    const/4 v10, -0x1

    .line 1060
    move-object/from16 v1, p0

    .line 1061
    .line 1062
    move-object v0, v12

    .line 1063
    const-wide/16 v11, 0x0

    .line 1064
    .line 1065
    goto :goto_2c

    .line 1066
    :cond_2f
    move-object v12, v0

    .line 1067
    new-array v0, v7, [I

    .line 1068
    .line 1069
    new-array v1, v7, [J

    .line 1070
    .line 1071
    const/4 v8, 0x0

    .line 1072
    :goto_2f
    if-ge v8, v7, :cond_31

    .line 1073
    .line 1074
    aget-object v10, v9, v8

    .line 1075
    .line 1076
    array-length v11, v10

    .line 1077
    if-nez v11, :cond_30

    .line 1078
    .line 1079
    const-wide/16 v13, 0x0

    .line 1080
    .line 1081
    goto :goto_30

    .line 1082
    :cond_30
    const/4 v11, 0x0

    .line 1083
    aget-wide v13, v10, v11

    .line 1084
    .line 1085
    :goto_30
    aput-wide v13, v1, v8

    .line 1086
    .line 1087
    const/4 v10, 0x1

    .line 1088
    add-int/2addr v8, v10

    .line 1089
    goto :goto_2f

    .line 1090
    :cond_31
    invoke-static {v3, v1}, Lq0/b;->u(Ljava/util/ArrayList;[J)V

    .line 1091
    .line 1092
    .line 1093
    sget-object v8, LG1/W;->g:LG1/W;

    .line 1094
    .line 1095
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1096
    .line 1097
    .line 1098
    new-instance v10, LG1/T;

    .line 1099
    .line 1100
    invoke-direct {v10, v8}, LG1/T;-><init>(LG1/W;)V

    .line 1101
    .line 1102
    .line 1103
    invoke-virtual {v10}, LG1/q;->a()LE/d;

    .line 1104
    .line 1105
    .line 1106
    move-result-object v8

    .line 1107
    invoke-virtual {v8}, LE/d;->u()LG1/V;

    .line 1108
    .line 1109
    .line 1110
    move-result-object v8

    .line 1111
    const/4 v10, 0x0

    .line 1112
    :goto_31
    if-ge v10, v7, :cond_3a

    .line 1113
    .line 1114
    aget-object v11, v9, v10

    .line 1115
    .line 1116
    array-length v13, v11

    .line 1117
    const/4 v14, 0x1

    .line 1118
    if-gt v13, v14, :cond_32

    .line 1119
    .line 1120
    move-object/from16 v31, v6

    .line 1121
    .line 1122
    move-object/from16 v32, v12

    .line 1123
    .line 1124
    move-wide/from16 v17, v15

    .line 1125
    .line 1126
    const/16 v19, 0x1

    .line 1127
    .line 1128
    move/from16 v16, v7

    .line 1129
    .line 1130
    goto/16 :goto_37

    .line 1131
    .line 1132
    :cond_32
    array-length v11, v11

    .line 1133
    new-array v13, v11, [D

    .line 1134
    .line 1135
    const/4 v14, 0x0

    .line 1136
    :goto_32
    aget-object v15, v9, v10

    .line 1137
    .line 1138
    move/from16 v16, v7

    .line 1139
    .line 1140
    array-length v7, v15

    .line 1141
    const-wide/16 v20, 0x0

    .line 1142
    .line 1143
    if-ge v14, v7, :cond_34

    .line 1144
    .line 1145
    move-object/from16 v31, v6

    .line 1146
    .line 1147
    aget-wide v6, v15, v14

    .line 1148
    .line 1149
    const-wide/16 v17, -0x1

    .line 1150
    .line 1151
    cmp-long v15, v6, v17

    .line 1152
    .line 1153
    if-nez v15, :cond_33

    .line 1154
    .line 1155
    goto :goto_33

    .line 1156
    :cond_33
    long-to-double v6, v6

    .line 1157
    invoke-static {v6, v7}, Ljava/lang/Math;->log(D)D

    .line 1158
    .line 1159
    .line 1160
    move-result-wide v20

    .line 1161
    :goto_33
    aput-wide v20, v13, v14

    .line 1162
    .line 1163
    const/4 v6, 0x1

    .line 1164
    add-int/2addr v14, v6

    .line 1165
    move/from16 v7, v16

    .line 1166
    .line 1167
    move-object/from16 v6, v31

    .line 1168
    .line 1169
    goto :goto_32

    .line 1170
    :cond_34
    move-object/from16 v31, v6

    .line 1171
    .line 1172
    const/4 v6, 0x1

    .line 1173
    const-wide/16 v17, -0x1

    .line 1174
    .line 1175
    sub-int/2addr v11, v6

    .line 1176
    aget-wide v14, v13, v11

    .line 1177
    .line 1178
    const/4 v7, 0x0

    .line 1179
    aget-wide v22, v13, v7

    .line 1180
    .line 1181
    sub-double v14, v14, v22

    .line 1182
    .line 1183
    const/4 v7, 0x0

    .line 1184
    :goto_34
    if-ge v7, v11, :cond_39

    .line 1185
    .line 1186
    aget-wide v22, v13, v7

    .line 1187
    .line 1188
    add-int/2addr v7, v6

    .line 1189
    aget-wide v24, v13, v7

    .line 1190
    .line 1191
    add-double v22, v22, v24

    .line 1192
    .line 1193
    const-wide/high16 v24, 0x3fe0000000000000L    # 0.5

    .line 1194
    .line 1195
    mul-double v22, v22, v24

    .line 1196
    .line 1197
    cmpl-double v6, v14, v20

    .line 1198
    .line 1199
    if-nez v6, :cond_35

    .line 1200
    .line 1201
    const-wide/high16 v22, 0x3ff0000000000000L    # 1.0

    .line 1202
    .line 1203
    goto :goto_35

    .line 1204
    :cond_35
    const/4 v6, 0x0

    .line 1205
    aget-wide v24, v13, v6

    .line 1206
    .line 1207
    sub-double v22, v22, v24

    .line 1208
    .line 1209
    div-double v22, v22, v14

    .line 1210
    .line 1211
    :goto_35
    invoke-static/range {v22 .. v23}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 1212
    .line 1213
    .line 1214
    move-result-object v6

    .line 1215
    move/from16 v22, v7

    .line 1216
    .line 1217
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1218
    .line 1219
    .line 1220
    move-result-object v7

    .line 1221
    move/from16 v23, v11

    .line 1222
    .line 1223
    iget-object v11, v8, LG1/V;->j:Ljava/util/Map;

    .line 1224
    .line 1225
    invoke-interface {v11, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1226
    .line 1227
    .line 1228
    move-result-object v24

    .line 1229
    move-object/from16 v32, v12

    .line 1230
    .line 1231
    move-object/from16 v12, v24

    .line 1232
    .line 1233
    check-cast v12, Ljava/util/Collection;

    .line 1234
    .line 1235
    if-nez v12, :cond_37

    .line 1236
    .line 1237
    invoke-virtual {v8}, LG1/V;->c()Ljava/util/Collection;

    .line 1238
    .line 1239
    .line 1240
    move-result-object v12

    .line 1241
    invoke-interface {v12, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1242
    .line 1243
    .line 1244
    move-result v7

    .line 1245
    if-eqz v7, :cond_36

    .line 1246
    .line 1247
    iget v7, v8, LG1/V;->k:I

    .line 1248
    .line 1249
    const/16 v19, 0x1

    .line 1250
    .line 1251
    add-int/lit8 v7, v7, 0x1

    .line 1252
    .line 1253
    iput v7, v8, LG1/V;->k:I

    .line 1254
    .line 1255
    invoke-interface {v11, v6, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1256
    .line 1257
    .line 1258
    goto :goto_36

    .line 1259
    :cond_36
    new-instance v0, Ljava/lang/AssertionError;

    .line 1260
    .line 1261
    const-string v1, "New Collection violated the Collection spec"

    .line 1262
    .line 1263
    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    .line 1264
    .line 1265
    .line 1266
    throw v0

    .line 1267
    :cond_37
    const/16 v19, 0x1

    .line 1268
    .line 1269
    invoke-interface {v12, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1270
    .line 1271
    .line 1272
    move-result v6

    .line 1273
    if-eqz v6, :cond_38

    .line 1274
    .line 1275
    iget v6, v8, LG1/V;->k:I

    .line 1276
    .line 1277
    add-int/lit8 v6, v6, 0x1

    .line 1278
    .line 1279
    iput v6, v8, LG1/V;->k:I

    .line 1280
    .line 1281
    :cond_38
    :goto_36
    move/from16 v7, v22

    .line 1282
    .line 1283
    move/from16 v11, v23

    .line 1284
    .line 1285
    move-object/from16 v12, v32

    .line 1286
    .line 1287
    const/4 v6, 0x1

    .line 1288
    goto :goto_34

    .line 1289
    :cond_39
    move-object/from16 v32, v12

    .line 1290
    .line 1291
    const/16 v19, 0x1

    .line 1292
    .line 1293
    :goto_37
    add-int/lit8 v10, v10, 0x1

    .line 1294
    .line 1295
    move/from16 v7, v16

    .line 1296
    .line 1297
    move-wide/from16 v15, v17

    .line 1298
    .line 1299
    move-object/from16 v6, v31

    .line 1300
    .line 1301
    move-object/from16 v12, v32

    .line 1302
    .line 1303
    goto/16 :goto_31

    .line 1304
    .line 1305
    :cond_3a
    move-object/from16 v31, v6

    .line 1306
    .line 1307
    move-object/from16 v32, v12

    .line 1308
    .line 1309
    iget-object v6, v8, LG1/o;->h:LG1/n;

    .line 1310
    .line 1311
    if-nez v6, :cond_3b

    .line 1312
    .line 1313
    new-instance v6, LG1/n;

    .line 1314
    .line 1315
    const/4 v7, 0x0

    .line 1316
    invoke-direct {v6, v7, v8}, LG1/n;-><init>(ILjava/io/Serializable;)V

    .line 1317
    .line 1318
    .line 1319
    iput-object v6, v8, LG1/o;->h:LG1/n;

    .line 1320
    .line 1321
    :cond_3b
    invoke-static {v6}, LG1/G;->j(Ljava/util/Collection;)LG1/G;

    .line 1322
    .line 1323
    .line 1324
    move-result-object v6

    .line 1325
    const/4 v7, 0x0

    .line 1326
    :goto_38
    invoke-virtual {v6}, Ljava/util/AbstractCollection;->size()I

    .line 1327
    .line 1328
    .line 1329
    move-result v8

    .line 1330
    if-ge v7, v8, :cond_3c

    .line 1331
    .line 1332
    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1333
    .line 1334
    .line 1335
    move-result-object v8

    .line 1336
    check-cast v8, Ljava/lang/Integer;

    .line 1337
    .line 1338
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    .line 1339
    .line 1340
    .line 1341
    move-result v8

    .line 1342
    aget v10, v0, v8

    .line 1343
    .line 1344
    const/4 v11, 0x1

    .line 1345
    add-int/2addr v10, v11

    .line 1346
    aput v10, v0, v8

    .line 1347
    .line 1348
    aget-object v12, v9, v8

    .line 1349
    .line 1350
    aget-wide v13, v12, v10

    .line 1351
    .line 1352
    aput-wide v13, v1, v8

    .line 1353
    .line 1354
    invoke-static {v3, v1}, Lq0/b;->u(Ljava/util/ArrayList;[J)V

    .line 1355
    .line 1356
    .line 1357
    add-int/2addr v7, v11

    .line 1358
    goto :goto_38

    .line 1359
    :cond_3c
    const/4 v0, 0x0

    .line 1360
    :goto_39
    array-length v6, v5

    .line 1361
    if-ge v0, v6, :cond_3e

    .line 1362
    .line 1363
    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1364
    .line 1365
    .line 1366
    move-result-object v6

    .line 1367
    if-eqz v6, :cond_3d

    .line 1368
    .line 1369
    aget-wide v6, v1, v0

    .line 1370
    .line 1371
    const-wide/16 v8, 0x2

    .line 1372
    .line 1373
    mul-long v6, v6, v8

    .line 1374
    .line 1375
    aput-wide v6, v1, v0

    .line 1376
    .line 1377
    :cond_3d
    const/4 v6, 0x1

    .line 1378
    add-int/2addr v0, v6

    .line 1379
    goto :goto_39

    .line 1380
    :cond_3e
    invoke-static {v3, v1}, Lq0/b;->u(Ljava/util/ArrayList;[J)V

    .line 1381
    .line 1382
    .line 1383
    invoke-static {}, LG1/G;->h()LG1/D;

    .line 1384
    .line 1385
    .line 1386
    move-result-object v0

    .line 1387
    const/4 v1, 0x0

    .line 1388
    :goto_3a
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 1389
    .line 1390
    .line 1391
    move-result v6

    .line 1392
    if-ge v1, v6, :cond_40

    .line 1393
    .line 1394
    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1395
    .line 1396
    .line 1397
    move-result-object v6

    .line 1398
    check-cast v6, LG1/D;

    .line 1399
    .line 1400
    if-nez v6, :cond_3f

    .line 1401
    .line 1402
    invoke-static {}, LG1/G;->m()LG1/Y;

    .line 1403
    .line 1404
    .line 1405
    move-result-object v6

    .line 1406
    goto :goto_3b

    .line 1407
    :cond_3f
    invoke-virtual {v6}, LG1/D;->g()LG1/Y;

    .line 1408
    .line 1409
    .line 1410
    move-result-object v6

    .line 1411
    :goto_3b
    invoke-virtual {v0, v6}, LG1/D;->c(Ljava/lang/Object;)V

    .line 1412
    .line 1413
    .line 1414
    const/4 v6, 0x1

    .line 1415
    add-int/2addr v1, v6

    .line 1416
    goto :goto_3a

    .line 1417
    :cond_40
    invoke-virtual {v0}, LG1/D;->g()LG1/Y;

    .line 1418
    .line 1419
    .line 1420
    move-result-object v0

    .line 1421
    array-length v1, v5

    .line 1422
    new-array v1, v1, [Lq0/r;

    .line 1423
    .line 1424
    const/4 v13, 0x0

    .line 1425
    :goto_3c
    array-length v3, v5

    .line 1426
    if-ge v13, v3, :cond_44

    .line 1427
    .line 1428
    aget-object v3, v5, v13

    .line 1429
    .line 1430
    if-eqz v3, :cond_41

    .line 1431
    .line 1432
    iget-object v6, v3, Lq0/q;->b:[I

    .line 1433
    .line 1434
    array-length v7, v6

    .line 1435
    if-nez v7, :cond_42

    .line 1436
    .line 1437
    :cond_41
    :goto_3d
    const/4 v3, 0x1

    .line 1438
    goto :goto_3f

    .line 1439
    :cond_42
    array-length v7, v6

    .line 1440
    const/4 v8, 0x1

    .line 1441
    if-ne v7, v8, :cond_43

    .line 1442
    .line 1443
    new-instance v7, Lq0/s;

    .line 1444
    .line 1445
    const/4 v8, 0x0

    .line 1446
    aget v6, v6, v8

    .line 1447
    .line 1448
    iget-object v3, v3, Lq0/q;->a:LV/U;

    .line 1449
    .line 1450
    filled-new-array {v6}, [I

    .line 1451
    .line 1452
    .line 1453
    move-result-object v6

    .line 1454
    invoke-direct {v7, v3, v6}, Lq0/c;-><init>(LV/U;[I)V

    .line 1455
    .line 1456
    .line 1457
    goto :goto_3e

    .line 1458
    :cond_43
    invoke-virtual {v0, v13}, LG1/Y;->get(I)Ljava/lang/Object;

    .line 1459
    .line 1460
    .line 1461
    move-result-object v7

    .line 1462
    move-object/from16 v30, v7

    .line 1463
    .line 1464
    check-cast v30, LG1/G;

    .line 1465
    .line 1466
    new-instance v7, Lq0/b;

    .line 1467
    .line 1468
    const/16 v8, 0x2710

    .line 1469
    .line 1470
    int-to-long v8, v8

    .line 1471
    const/16 v10, 0x61a8

    .line 1472
    .line 1473
    int-to-long v10, v10

    .line 1474
    iget-object v3, v3, Lq0/q;->a:LV/U;

    .line 1475
    .line 1476
    move-object/from16 v20, v7

    .line 1477
    .line 1478
    move-object/from16 v21, v3

    .line 1479
    .line 1480
    move-object/from16 v22, v6

    .line 1481
    .line 1482
    move-object/from16 v23, v31

    .line 1483
    .line 1484
    move-wide/from16 v24, v8

    .line 1485
    .line 1486
    move-wide/from16 v26, v10

    .line 1487
    .line 1488
    move-wide/from16 v28, v10

    .line 1489
    .line 1490
    invoke-direct/range {v20 .. v30}, Lq0/b;-><init>(LV/U;[ILr0/d;JJJLG1/G;)V

    .line 1491
    .line 1492
    .line 1493
    :goto_3e
    aput-object v7, v1, v13

    .line 1494
    .line 1495
    goto :goto_3d

    .line 1496
    :goto_3f
    add-int/2addr v13, v3

    .line 1497
    goto :goto_3c

    .line 1498
    :cond_44
    new-array v0, v2, [Ld0/g0;

    .line 1499
    .line 1500
    const/4 v13, 0x0

    .line 1501
    :goto_40
    const/4 v3, -0x2

    .line 1502
    if-ge v13, v2, :cond_48

    .line 1503
    .line 1504
    move-object/from16 v5, v32

    .line 1505
    .line 1506
    iget-object v6, v5, LZ/s;->b:Ljava/lang/Object;

    .line 1507
    .line 1508
    check-cast v6, [I

    .line 1509
    .line 1510
    aget v6, v6, v13

    .line 1511
    .line 1512
    iget-object v7, v4, Lq0/j;->A:Landroid/util/SparseBooleanArray;

    .line 1513
    .line 1514
    invoke-virtual {v7, v13}, Landroid/util/SparseBooleanArray;->get(I)Z

    .line 1515
    .line 1516
    .line 1517
    move-result v7

    .line 1518
    if-nez v7, :cond_47

    .line 1519
    .line 1520
    iget-object v7, v4, LV/Y;->r:LG1/J;

    .line 1521
    .line 1522
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1523
    .line 1524
    .line 1525
    move-result-object v6

    .line 1526
    invoke-virtual {v7, v6}, LG1/B;->contains(Ljava/lang/Object;)Z

    .line 1527
    .line 1528
    .line 1529
    move-result v6

    .line 1530
    if-eqz v6, :cond_45

    .line 1531
    .line 1532
    goto :goto_41

    .line 1533
    :cond_45
    iget-object v6, v5, LZ/s;->b:Ljava/lang/Object;

    .line 1534
    .line 1535
    check-cast v6, [I

    .line 1536
    .line 1537
    aget v6, v6, v13

    .line 1538
    .line 1539
    if-eq v6, v3, :cond_46

    .line 1540
    .line 1541
    aget-object v3, v1, v13

    .line 1542
    .line 1543
    if-eqz v3, :cond_47

    .line 1544
    .line 1545
    :cond_46
    sget-object v8, Ld0/g0;->c:Ld0/g0;

    .line 1546
    .line 1547
    goto :goto_42

    .line 1548
    :cond_47
    :goto_41
    const/4 v8, 0x0

    .line 1549
    :goto_42
    aput-object v8, v0, v13

    .line 1550
    .line 1551
    const/4 v3, 0x1

    .line 1552
    add-int/2addr v13, v3

    .line 1553
    move-object/from16 v32, v5

    .line 1554
    .line 1555
    goto :goto_40

    .line 1556
    :cond_48
    move-object/from16 v5, v32

    .line 1557
    .line 1558
    iget-object v2, v4, LV/Y;->m:LV/W;

    .line 1559
    .line 1560
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1561
    .line 1562
    .line 1563
    invoke-static {v0, v1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 1564
    .line 1565
    .line 1566
    move-result-object v0

    .line 1567
    iget-object v1, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 1568
    .line 1569
    check-cast v1, [Lq0/r;

    .line 1570
    .line 1571
    array-length v2, v1

    .line 1572
    new-array v2, v2, [Ljava/util/List;

    .line 1573
    .line 1574
    const/4 v13, 0x0

    .line 1575
    :goto_43
    array-length v4, v1

    .line 1576
    if-ge v13, v4, :cond_4a

    .line 1577
    .line 1578
    aget-object v4, v1, v13

    .line 1579
    .line 1580
    if-eqz v4, :cond_49

    .line 1581
    .line 1582
    invoke-static {v4}, LG1/G;->o(Ljava/lang/Object;)LG1/Y;

    .line 1583
    .line 1584
    .line 1585
    move-result-object v4

    .line 1586
    goto :goto_44

    .line 1587
    :cond_49
    sget-object v4, LG1/G;->h:LG1/E;

    .line 1588
    .line 1589
    sget-object v4, LG1/Y;->k:LG1/Y;

    .line 1590
    .line 1591
    :goto_44
    aput-object v4, v2, v13

    .line 1592
    .line 1593
    const/4 v4, 0x1

    .line 1594
    add-int/2addr v13, v4

    .line 1595
    goto :goto_43

    .line 1596
    :cond_4a
    new-instance v1, LG1/D;

    .line 1597
    .line 1598
    const/4 v4, 0x4

    .line 1599
    invoke-direct {v1, v4}, LG1/A;-><init>(I)V

    .line 1600
    .line 1601
    .line 1602
    const/4 v13, 0x0

    .line 1603
    :goto_45
    iget v4, v5, LZ/s;->a:I

    .line 1604
    .line 1605
    if-ge v13, v4, :cond_56

    .line 1606
    .line 1607
    iget-object v4, v5, LZ/s;->c:Ljava/lang/Object;

    .line 1608
    .line 1609
    check-cast v4, [Ln0/f0;

    .line 1610
    .line 1611
    aget-object v6, v4, v13

    .line 1612
    .line 1613
    aget-object v7, v2, v13

    .line 1614
    .line 1615
    const/4 v8, 0x0

    .line 1616
    :goto_46
    iget v9, v6, Ln0/f0;->a:I

    .line 1617
    .line 1618
    if-ge v8, v9, :cond_55

    .line 1619
    .line 1620
    invoke-virtual {v6, v8}, Ln0/f0;->a(I)LV/U;

    .line 1621
    .line 1622
    .line 1623
    move-result-object v9

    .line 1624
    aget-object v10, v4, v13

    .line 1625
    .line 1626
    invoke-virtual {v10, v8}, Ln0/f0;->a(I)LV/U;

    .line 1627
    .line 1628
    .line 1629
    move-result-object v10

    .line 1630
    iget v10, v10, LV/U;->a:I

    .line 1631
    .line 1632
    new-array v11, v10, [I

    .line 1633
    .line 1634
    const/4 v12, 0x0

    .line 1635
    const/4 v14, 0x0

    .line 1636
    :goto_47
    if-ge v12, v10, :cond_4c

    .line 1637
    .line 1638
    iget-object v15, v5, LZ/s;->e:Ljava/lang/Object;

    .line 1639
    .line 1640
    check-cast v15, [[[I

    .line 1641
    .line 1642
    aget-object v15, v15, v13

    .line 1643
    .line 1644
    aget-object v15, v15, v8

    .line 1645
    .line 1646
    aget v15, v15, v12

    .line 1647
    .line 1648
    and-int/lit8 v15, v15, 0x7

    .line 1649
    .line 1650
    const/4 v3, 0x4

    .line 1651
    if-eq v15, v3, :cond_4b

    .line 1652
    .line 1653
    const/4 v15, 0x1

    .line 1654
    goto :goto_48

    .line 1655
    :cond_4b
    const/4 v15, 0x1

    .line 1656
    add-int/lit8 v17, v14, 0x1

    .line 1657
    .line 1658
    aput v12, v11, v14

    .line 1659
    .line 1660
    move/from16 v14, v17

    .line 1661
    .line 1662
    :goto_48
    add-int/2addr v12, v15

    .line 1663
    const/4 v3, -0x2

    .line 1664
    goto :goto_47

    .line 1665
    :cond_4c
    const/4 v3, 0x4

    .line 1666
    invoke-static {v11, v14}, Ljava/util/Arrays;->copyOf([II)[I

    .line 1667
    .line 1668
    .line 1669
    move-result-object v10

    .line 1670
    const/16 v11, 0x10

    .line 1671
    .line 1672
    const/4 v11, 0x0

    .line 1673
    const/16 v12, 0x10

    .line 1674
    .line 1675
    const/4 v14, 0x0

    .line 1676
    const/4 v15, 0x0

    .line 1677
    const/16 v17, 0x0

    .line 1678
    .line 1679
    :goto_49
    array-length v3, v10

    .line 1680
    if-ge v14, v3, :cond_4e

    .line 1681
    .line 1682
    aget v3, v10, v14

    .line 1683
    .line 1684
    move-object/from16 v18, v2

    .line 1685
    .line 1686
    aget-object v2, v4, v13

    .line 1687
    .line 1688
    invoke-virtual {v2, v8}, Ln0/f0;->a(I)LV/U;

    .line 1689
    .line 1690
    .line 1691
    move-result-object v2

    .line 1692
    iget-object v2, v2, LV/U;->d:[LV/o;

    .line 1693
    .line 1694
    aget-object v2, v2, v3

    .line 1695
    .line 1696
    iget-object v2, v2, LV/o;->n:Ljava/lang/String;

    .line 1697
    .line 1698
    const/4 v3, 0x1

    .line 1699
    add-int/lit8 v20, v17, 0x1

    .line 1700
    .line 1701
    if-nez v17, :cond_4d

    .line 1702
    .line 1703
    move-object v11, v2

    .line 1704
    goto :goto_4a

    .line 1705
    :cond_4d
    invoke-static {v11, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1706
    .line 1707
    .line 1708
    move-result v2

    .line 1709
    xor-int/2addr v2, v3

    .line 1710
    or-int/2addr v2, v15

    .line 1711
    move v15, v2

    .line 1712
    :goto_4a
    iget-object v2, v5, LZ/s;->e:Ljava/lang/Object;

    .line 1713
    .line 1714
    check-cast v2, [[[I

    .line 1715
    .line 1716
    aget-object v2, v2, v13

    .line 1717
    .line 1718
    aget-object v2, v2, v8

    .line 1719
    .line 1720
    aget v2, v2, v14

    .line 1721
    .line 1722
    and-int/lit8 v2, v2, 0x18

    .line 1723
    .line 1724
    invoke-static {v12, v2}, Ljava/lang/Math;->min(II)I

    .line 1725
    .line 1726
    .line 1727
    move-result v12

    .line 1728
    const/4 v2, 0x1

    .line 1729
    add-int/2addr v14, v2

    .line 1730
    move-object/from16 v2, v18

    .line 1731
    .line 1732
    move/from16 v17, v20

    .line 1733
    .line 1734
    goto :goto_49

    .line 1735
    :cond_4e
    move-object/from16 v18, v2

    .line 1736
    .line 1737
    if-eqz v15, :cond_4f

    .line 1738
    .line 1739
    iget-object v2, v5, LZ/s;->d:Ljava/lang/Object;

    .line 1740
    .line 1741
    check-cast v2, [I

    .line 1742
    .line 1743
    aget v2, v2, v13

    .line 1744
    .line 1745
    invoke-static {v12, v2}, Ljava/lang/Math;->min(II)I

    .line 1746
    .line 1747
    .line 1748
    move-result v12

    .line 1749
    :cond_4f
    if-eqz v12, :cond_50

    .line 1750
    .line 1751
    const/4 v2, 0x1

    .line 1752
    goto :goto_4b

    .line 1753
    :cond_50
    const/4 v2, 0x0

    .line 1754
    :goto_4b
    iget v3, v9, LV/U;->a:I

    .line 1755
    .line 1756
    new-array v10, v3, [I

    .line 1757
    .line 1758
    new-array v3, v3, [Z

    .line 1759
    .line 1760
    const/4 v11, 0x0

    .line 1761
    :goto_4c
    iget v12, v9, LV/U;->a:I

    .line 1762
    .line 1763
    if-ge v11, v12, :cond_54

    .line 1764
    .line 1765
    iget-object v12, v5, LZ/s;->e:Ljava/lang/Object;

    .line 1766
    .line 1767
    check-cast v12, [[[I

    .line 1768
    .line 1769
    aget-object v12, v12, v13

    .line 1770
    .line 1771
    aget-object v12, v12, v8

    .line 1772
    .line 1773
    aget v12, v12, v11

    .line 1774
    .line 1775
    and-int/lit8 v12, v12, 0x7

    .line 1776
    .line 1777
    aput v12, v10, v11

    .line 1778
    .line 1779
    const/4 v12, 0x0

    .line 1780
    :goto_4d
    invoke-interface {v7}, Ljava/util/List;->size()I

    .line 1781
    .line 1782
    .line 1783
    move-result v14

    .line 1784
    if-ge v12, v14, :cond_53

    .line 1785
    .line 1786
    invoke-interface {v7, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1787
    .line 1788
    .line 1789
    move-result-object v14

    .line 1790
    check-cast v14, Lq0/r;

    .line 1791
    .line 1792
    invoke-interface {v14}, Lq0/r;->c()LV/U;

    .line 1793
    .line 1794
    .line 1795
    move-result-object v15

    .line 1796
    invoke-virtual {v15, v9}, LV/U;->equals(Ljava/lang/Object;)Z

    .line 1797
    .line 1798
    .line 1799
    move-result v15

    .line 1800
    if-eqz v15, :cond_52

    .line 1801
    .line 1802
    invoke-interface {v14, v11}, Lq0/r;->t(I)I

    .line 1803
    .line 1804
    .line 1805
    move-result v14

    .line 1806
    const/4 v15, -0x1

    .line 1807
    if-eq v14, v15, :cond_51

    .line 1808
    .line 1809
    const/4 v14, 0x1

    .line 1810
    const/16 v19, 0x1

    .line 1811
    .line 1812
    goto :goto_50

    .line 1813
    :cond_51
    :goto_4e
    const/4 v14, 0x1

    .line 1814
    goto :goto_4f

    .line 1815
    :cond_52
    const/4 v15, -0x1

    .line 1816
    goto :goto_4e

    .line 1817
    :goto_4f
    add-int/2addr v12, v14

    .line 1818
    goto :goto_4d

    .line 1819
    :cond_53
    const/4 v14, 0x1

    .line 1820
    const/4 v15, -0x1

    .line 1821
    const/16 v19, 0x0

    .line 1822
    .line 1823
    :goto_50
    aput-boolean v19, v3, v11

    .line 1824
    .line 1825
    add-int/2addr v11, v14

    .line 1826
    goto :goto_4c

    .line 1827
    :cond_54
    const/4 v14, 0x1

    .line 1828
    const/4 v15, -0x1

    .line 1829
    new-instance v11, LV/Z;

    .line 1830
    .line 1831
    invoke-direct {v11, v9, v2, v10, v3}, LV/Z;-><init>(LV/U;Z[I[Z)V

    .line 1832
    .line 1833
    .line 1834
    invoke-virtual {v1, v11}, LG1/A;->a(Ljava/lang/Object;)V

    .line 1835
    .line 1836
    .line 1837
    add-int/2addr v8, v14

    .line 1838
    move-object/from16 v2, v18

    .line 1839
    .line 1840
    const/4 v3, -0x2

    .line 1841
    goto/16 :goto_46

    .line 1842
    .line 1843
    :cond_55
    move-object/from16 v18, v2

    .line 1844
    .line 1845
    const/4 v14, 0x1

    .line 1846
    const/4 v15, -0x1

    .line 1847
    add-int/2addr v13, v14

    .line 1848
    const/4 v3, -0x2

    .line 1849
    goto/16 :goto_45

    .line 1850
    .line 1851
    :cond_56
    const/4 v13, 0x0

    .line 1852
    :goto_51
    iget-object v2, v5, LZ/s;->f:Ljava/lang/Object;

    .line 1853
    .line 1854
    check-cast v2, Ln0/f0;

    .line 1855
    .line 1856
    iget v3, v2, Ln0/f0;->a:I

    .line 1857
    .line 1858
    if-ge v13, v3, :cond_57

    .line 1859
    .line 1860
    invoke-virtual {v2, v13}, Ln0/f0;->a(I)LV/U;

    .line 1861
    .line 1862
    .line 1863
    move-result-object v2

    .line 1864
    iget v3, v2, LV/U;->a:I

    .line 1865
    .line 1866
    new-array v3, v3, [I

    .line 1867
    .line 1868
    const/4 v4, 0x0

    .line 1869
    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([II)V

    .line 1870
    .line 1871
    .line 1872
    iget v6, v2, LV/U;->a:I

    .line 1873
    .line 1874
    new-array v6, v6, [Z

    .line 1875
    .line 1876
    new-instance v7, LV/Z;

    .line 1877
    .line 1878
    invoke-direct {v7, v2, v4, v3, v6}, LV/Z;-><init>(LV/U;Z[I[Z)V

    .line 1879
    .line 1880
    .line 1881
    invoke-virtual {v1, v7}, LG1/A;->a(Ljava/lang/Object;)V

    .line 1882
    .line 1883
    .line 1884
    const/4 v2, 0x1

    .line 1885
    add-int/2addr v13, v2

    .line 1886
    goto :goto_51

    .line 1887
    :cond_57
    const/4 v4, 0x0

    .line 1888
    new-instance v2, LV/a0;

    .line 1889
    .line 1890
    invoke-virtual {v1}, LG1/D;->g()LG1/Y;

    .line 1891
    .line 1892
    .line 1893
    move-result-object v1

    .line 1894
    invoke-direct {v2, v1}, LV/a0;-><init>(LG1/G;)V

    .line 1895
    .line 1896
    .line 1897
    new-instance v1, Lq0/u;

    .line 1898
    .line 1899
    iget-object v3, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 1900
    .line 1901
    check-cast v3, [Ld0/g0;

    .line 1902
    .line 1903
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 1904
    .line 1905
    check-cast v0, [Lq0/r;

    .line 1906
    .line 1907
    invoke-direct {v1, v3, v0, v2, v5}, Lq0/u;-><init>([Ld0/g0;[Lq0/r;LV/a0;LZ/s;)V

    .line 1908
    .line 1909
    .line 1910
    const/4 v13, 0x0

    .line 1911
    :goto_52
    iget v0, v1, Lq0/u;->a:I

    .line 1912
    .line 1913
    if-ge v13, v0, :cond_5c

    .line 1914
    .line 1915
    invoke-virtual {v1, v13}, Lq0/u;->b(I)Z

    .line 1916
    .line 1917
    .line 1918
    move-result v0

    .line 1919
    if-eqz v0, :cond_5a

    .line 1920
    .line 1921
    iget-object v0, v1, Lq0/u;->c:[Lq0/r;

    .line 1922
    .line 1923
    aget-object v0, v0, v13

    .line 1924
    .line 1925
    move-object/from16 v3, p0

    .line 1926
    .line 1927
    if-nez v0, :cond_59

    .line 1928
    .line 1929
    iget-object v0, v3, Ld0/N;->j:[Ld0/f;

    .line 1930
    .line 1931
    aget-object v0, v0, v13

    .line 1932
    .line 1933
    iget v0, v0, Ld0/f;->h:I

    .line 1934
    .line 1935
    const/4 v2, -0x2

    .line 1936
    if-ne v0, v2, :cond_58

    .line 1937
    .line 1938
    goto :goto_53

    .line 1939
    :cond_58
    const/4 v0, 0x0

    .line 1940
    goto :goto_54

    .line 1941
    :cond_59
    const/4 v2, -0x2

    .line 1942
    :goto_53
    const/4 v0, 0x1

    .line 1943
    :goto_54
    invoke-static {v0}, LY/l;->i(Z)V

    .line 1944
    .line 1945
    .line 1946
    :goto_55
    const/4 v0, 0x1

    .line 1947
    goto :goto_57

    .line 1948
    :cond_5a
    move-object/from16 v3, p0

    .line 1949
    .line 1950
    const/4 v2, -0x2

    .line 1951
    iget-object v0, v1, Lq0/u;->c:[Lq0/r;

    .line 1952
    .line 1953
    aget-object v0, v0, v13

    .line 1954
    .line 1955
    if-nez v0, :cond_5b

    .line 1956
    .line 1957
    const/4 v0, 0x1

    .line 1958
    goto :goto_56

    .line 1959
    :cond_5b
    const/4 v0, 0x0

    .line 1960
    :goto_56
    invoke-static {v0}, LY/l;->i(Z)V

    .line 1961
    .line 1962
    .line 1963
    goto :goto_55

    .line 1964
    :goto_57
    add-int/2addr v13, v0

    .line 1965
    goto :goto_52

    .line 1966
    :cond_5c
    move-object/from16 v3, p0

    .line 1967
    .line 1968
    iget-object v0, v1, Lq0/u;->c:[Lq0/r;

    .line 1969
    .line 1970
    array-length v2, v0

    .line 1971
    :goto_58
    if-ge v4, v2, :cond_5e

    .line 1972
    .line 1973
    aget-object v5, v0, v4

    .line 1974
    .line 1975
    move/from16 v6, p1

    .line 1976
    .line 1977
    if-eqz v5, :cond_5d

    .line 1978
    .line 1979
    invoke-interface {v5, v6}, Lq0/r;->m(F)V

    .line 1980
    .line 1981
    .line 1982
    move/from16 v7, p3

    .line 1983
    .line 1984
    invoke-interface {v5, v7}, Lq0/r;->d(Z)V

    .line 1985
    .line 1986
    .line 1987
    :goto_59
    const/4 v5, 0x1

    .line 1988
    goto :goto_5a

    .line 1989
    :cond_5d
    move/from16 v7, p3

    .line 1990
    .line 1991
    goto :goto_59

    .line 1992
    :goto_5a
    add-int/2addr v4, v5

    .line 1993
    goto :goto_58

    .line 1994
    :cond_5e
    return-object v1

    .line 1995
    :goto_5b
    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1996
    throw v0

    .line 1997
    :catchall_1
    move-exception v0

    .line 1998
    goto :goto_5b
.end method

.method public final k()V
    .locals 6

    .line 1
    iget-object v0, p0, Ld0/N;->a:Ljava/lang/Object;

    .line 2
    .line 3
    instance-of v1, v0, Ln0/d;

    .line 4
    .line 5
    if-eqz v1, :cond_1

    .line 6
    .line 7
    iget-object v1, p0, Ld0/N;->g:Ld0/O;

    .line 8
    .line 9
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    .line 10
    .line 11
    .line 12
    .line 13
    .line 14
    iget-wide v4, v1, Ld0/O;->d:J

    .line 15
    .line 16
    cmp-long v1, v4, v2

    .line 17
    .line 18
    if-nez v1, :cond_0

    .line 19
    .line 20
    const-wide/high16 v4, -0x8000000000000000L

    .line 21
    .line 22
    :cond_0
    check-cast v0, Ln0/d;

    .line 23
    .line 24
    const-wide/16 v1, 0x0

    .line 25
    .line 26
    iput-wide v1, v0, Ln0/d;->k:J

    .line 27
    .line 28
    iput-wide v4, v0, Ln0/d;->l:J

    .line 29
    .line 30
    :cond_1
    return-void
.end method
