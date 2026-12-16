.class public final Li0/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lr0/i;


# instance fields
.field public final g:Landroid/net/Uri;

.field public final h:Lr0/n;

.field public final i:La0/h;

.field public j:Li0/j;

.field public k:J

.field public l:J

.field public m:J

.field public n:J

.field public o:Z

.field public p:Ljava/io/IOException;

.field public q:Z

.field public final synthetic r:Li0/d;


# direct methods
.method public constructor <init>(Li0/d;Landroid/net/Uri;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Li0/c;->r:Li0/d;

    .line 5
    .line 6
    iput-object p2, p0, Li0/c;->g:Landroid/net/Uri;

    .line 7
    .line 8
    new-instance p2, Lr0/n;

    .line 9
    .line 10
    const-string v0, "DefaultHlsPlaylistTracker:MediaPlaylist"

    .line 11
    .line 12
    invoke-direct {p2, v0}, Lr0/n;-><init>(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    iput-object p2, p0, Li0/c;->h:Lr0/n;

    .line 16
    .line 17
    iget-object p1, p1, Li0/d;->g:Lh/M;

    .line 18
    .line 19
    iget-object p1, p1, Lh/M;->g:Ljava/lang/Object;

    .line 20
    .line 21
    check-cast p1, La0/g;

    .line 22
    .line 23
    invoke-interface {p1}, La0/g;->n()La0/h;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    iput-object p1, p0, Li0/c;->i:La0/h;

    .line 28
    .line 29
    return-void
.end method

.method public static a(Li0/c;J)Z
    .locals 8

    .line 1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    add-long/2addr v0, p1

    .line 6
    iput-wide v0, p0, Li0/c;->n:J

    .line 7
    .line 8
    iget-object p1, p0, Li0/c;->r:Li0/d;

    .line 9
    .line 10
    iget-object p2, p1, Li0/d;->q:Landroid/net/Uri;

    .line 11
    .line 12
    iget-object p0, p0, Li0/c;->g:Landroid/net/Uri;

    .line 13
    .line 14
    invoke-virtual {p0, p2}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    move-result p0

    .line 18
    const/4 p2, 0x0

    .line 19
    if-eqz p0, :cond_2

    .line 20
    .line 21
    iget-object p0, p1, Li0/d;->p:Li0/m;

    .line 22
    .line 23
    iget-object p0, p0, Li0/m;->e:Ljava/util/List;

    .line 24
    .line 25
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 30
    .line 31
    .line 32
    move-result-wide v1

    .line 33
    const/4 v3, 0x0

    .line 34
    :goto_0
    if-ge v3, v0, :cond_1

    .line 35
    .line 36
    iget-object v4, p1, Li0/d;->j:Ljava/util/HashMap;

    .line 37
    .line 38
    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object v5

    .line 42
    check-cast v5, Li0/l;

    .line 43
    .line 44
    iget-object v5, v5, Li0/l;->a:Landroid/net/Uri;

    .line 45
    .line 46
    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object v4

    .line 50
    check-cast v4, Li0/c;

    .line 51
    .line 52
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 53
    .line 54
    .line 55
    iget-wide v5, v4, Li0/c;->n:J

    .line 56
    .line 57
    cmp-long v7, v1, v5

    .line 58
    .line 59
    if-lez v7, :cond_0

    .line 60
    .line 61
    iget-object p0, v4, Li0/c;->g:Landroid/net/Uri;

    .line 62
    .line 63
    iput-object p0, p1, Li0/d;->q:Landroid/net/Uri;

    .line 64
    .line 65
    invoke-virtual {p1, p0}, Li0/d;->c(Landroid/net/Uri;)Landroid/net/Uri;

    .line 66
    .line 67
    .line 68
    move-result-object p0

    .line 69
    invoke-virtual {v4, p0}, Li0/c;->g(Landroid/net/Uri;)V

    .line 70
    .line 71
    .line 72
    goto :goto_1

    .line 73
    :cond_0
    add-int/lit8 v3, v3, 0x1

    .line 74
    .line 75
    goto :goto_0

    .line 76
    :cond_1
    const/4 p2, 0x1

    .line 77
    :cond_2
    :goto_1
    return p2
.end method


# virtual methods
.method public final b(Lr0/k;JJZ)V
    .locals 12

    .line 1
    move-object v0, p1

    .line 2
    check-cast v0, Lr0/p;

    .line 3
    .line 4
    new-instance v2, Ln0/r;

    .line 5
    .line 6
    iget-wide v3, v0, Lr0/p;->a:J

    .line 7
    .line 8
    iget-object v0, v0, Lr0/p;->d:La0/y;

    .line 9
    .line 10
    iget-object v0, v0, La0/y;->i:Landroid/net/Uri;

    .line 11
    .line 12
    move-wide/from16 v0, p4

    .line 13
    .line 14
    invoke-direct {v2, v0, v1}, Ln0/r;-><init>(J)V

    .line 15
    .line 16
    .line 17
    move-object v0, p0

    .line 18
    iget-object v1, v0, Li0/c;->r:Li0/d;

    .line 19
    .line 20
    iget-object v3, v1, Li0/d;->i:Lf1/d;

    .line 21
    .line 22
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 23
    .line 24
    .line 25
    iget-object v1, v1, Li0/d;->l:Lg0/d;

    .line 26
    .line 27
    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    const/4 v3, 0x4

    .line 38
    const/4 v4, -0x1

    .line 39
    const/4 v5, 0x0

    .line 40
    const/4 v6, 0x0

    .line 41
    const/4 v7, 0x0

    .line 42
    invoke-virtual/range {v1 .. v11}, Lg0/d;->b(Ln0/r;IILV/o;ILjava/lang/Object;JJ)V

    .line 43
    .line 44
    .line 45
    return-void
.end method

.method public final c()Landroid/net/Uri;
    .locals 8

    .line 1
    iget-object v0, p0, Li0/c;->j:Li0/j;

    .line 2
    .line 3
    iget-object v1, p0, Li0/c;->g:Landroid/net/Uri;

    .line 4
    .line 5
    if-eqz v0, :cond_5

    .line 6
    .line 7
    iget-object v0, v0, Li0/j;->v:Li0/i;

    .line 8
    .line 9
    iget-wide v2, v0, Li0/i;->a:J

    .line 10
    .line 11
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    cmp-long v6, v2, v4

    .line 17
    .line 18
    if-nez v6, :cond_0

    .line 19
    .line 20
    iget-boolean v0, v0, Li0/i;->e:Z

    .line 21
    .line 22
    if-nez v0, :cond_0

    .line 23
    .line 24
    goto :goto_1

    .line 25
    :cond_0
    invoke-virtual {v1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    iget-object v1, p0, Li0/c;->j:Li0/j;

    .line 30
    .line 31
    iget-object v2, v1, Li0/j;->v:Li0/i;

    .line 32
    .line 33
    iget-boolean v2, v2, Li0/i;->e:Z

    .line 34
    .line 35
    if-eqz v2, :cond_2

    .line 36
    .line 37
    iget-object v2, v1, Li0/j;->r:LG1/G;

    .line 38
    .line 39
    invoke-interface {v2}, Ljava/util/List;->size()I

    .line 40
    .line 41
    .line 42
    move-result v2

    .line 43
    int-to-long v2, v2

    .line 44
    iget-wide v6, v1, Li0/j;->k:J

    .line 45
    .line 46
    add-long/2addr v6, v2

    .line 47
    const-string v1, "_HLS_msn"

    .line 48
    .line 49
    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v2

    .line 53
    invoke-virtual {v0, v1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 54
    .line 55
    .line 56
    iget-object v1, p0, Li0/c;->j:Li0/j;

    .line 57
    .line 58
    iget-wide v2, v1, Li0/j;->n:J

    .line 59
    .line 60
    cmp-long v6, v2, v4

    .line 61
    .line 62
    if-eqz v6, :cond_2

    .line 63
    .line 64
    iget-object v1, v1, Li0/j;->s:LG1/G;

    .line 65
    .line 66
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 67
    .line 68
    .line 69
    move-result v2

    .line 70
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    .line 71
    .line 72
    .line 73
    move-result v3

    .line 74
    if-nez v3, :cond_1

    .line 75
    .line 76
    invoke-static {v1}, LG1/q;->i(Ljava/lang/Iterable;)Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object v1

    .line 80
    check-cast v1, Li0/e;

    .line 81
    .line 82
    iget-boolean v1, v1, Li0/e;->s:Z

    .line 83
    .line 84
    if-eqz v1, :cond_1

    .line 85
    .line 86
    add-int/lit8 v2, v2, -0x1

    .line 87
    .line 88
    :cond_1
    const-string v1, "_HLS_part"

    .line 89
    .line 90
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object v2

    .line 94
    invoke-virtual {v0, v1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 95
    .line 96
    .line 97
    :cond_2
    iget-object v1, p0, Li0/c;->j:Li0/j;

    .line 98
    .line 99
    iget-object v1, v1, Li0/j;->v:Li0/i;

    .line 100
    .line 101
    iget-wide v2, v1, Li0/i;->a:J

    .line 102
    .line 103
    cmp-long v6, v2, v4

    .line 104
    .line 105
    if-eqz v6, :cond_4

    .line 106
    .line 107
    iget-boolean v1, v1, Li0/i;->b:Z

    .line 108
    .line 109
    if-eqz v1, :cond_3

    .line 110
    .line 111
    const-string v1, "v2"

    .line 112
    .line 113
    goto :goto_0

    .line 114
    :cond_3
    const-string v1, "YES"

    .line 115
    .line 116
    :goto_0
    const-string v2, "_HLS_skip"

    .line 117
    .line 118
    invoke-virtual {v0, v2, v1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 119
    .line 120
    .line 121
    :cond_4
    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    .line 122
    .line 123
    .line 124
    move-result-object v0

    .line 125
    return-object v0

    .line 126
    :cond_5
    :goto_1
    return-object v1
.end method

.method public final d(Lr0/k;JJ)V
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    check-cast v1, Lr0/p;

    .line 6
    .line 7
    iget-object v2, v1, Lr0/p;->f:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v2, Li0/n;

    .line 10
    .line 11
    new-instance v4, Ln0/r;

    .line 12
    .line 13
    iget-object v1, v1, Lr0/p;->d:La0/y;

    .line 14
    .line 15
    iget-object v1, v1, La0/y;->i:Landroid/net/Uri;

    .line 16
    .line 17
    move-wide/from16 v5, p4

    .line 18
    .line 19
    invoke-direct {v4, v5, v6}, Ln0/r;-><init>(J)V

    .line 20
    .line 21
    .line 22
    instance-of v1, v2, Li0/j;

    .line 23
    .line 24
    if-eqz v1, :cond_0

    .line 25
    .line 26
    check-cast v2, Li0/j;

    .line 27
    .line 28
    invoke-virtual {v0, v2, v4}, Li0/c;->h(Li0/j;Ln0/r;)V

    .line 29
    .line 30
    .line 31
    iget-object v1, v0, Li0/c;->r:Li0/d;

    .line 32
    .line 33
    iget-object v3, v1, Li0/d;->l:Lg0/d;

    .line 34
    .line 35
    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
    const-wide v12, -0x7fffffffffffffffL    # -4.9E-324

    .line 41
    .line 42
    .line 43
    .line 44
    .line 45
    const/4 v5, 0x4

    .line 46
    const/4 v6, -0x1

    .line 47
    const/4 v7, 0x0

    .line 48
    const/4 v8, 0x0

    .line 49
    const/4 v9, 0x0

    .line 50
    invoke-virtual/range {v3 .. v13}, Lg0/d;->c(Ln0/r;IILV/o;ILjava/lang/Object;JJ)V

    .line 51
    .line 52
    .line 53
    goto :goto_0

    .line 54
    :cond_0
    const-string v1, "Loaded playlist has unexpected type."

    .line 55
    .line 56
    invoke-static {v1}, LV/G;->b(Ljava/lang/String;)LV/G;

    .line 57
    .line 58
    .line 59
    move-result-object v14

    .line 60
    iput-object v14, v0, Li0/c;->p:Ljava/io/IOException;

    .line 61
    .line 62
    iget-object v1, v0, Li0/c;->r:Li0/d;

    .line 63
    .line 64
    iget-object v3, v1, Li0/d;->l:Lg0/d;

    .line 65
    .line 66
    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    .line 67
    .line 68
    .line 69
    .line 70
    .line 71
    const-wide v12, -0x7fffffffffffffffL    # -4.9E-324

    .line 72
    .line 73
    .line 74
    .line 75
    .line 76
    const/4 v5, 0x4

    .line 77
    const/4 v6, -0x1

    .line 78
    const/4 v7, 0x0

    .line 79
    const/4 v8, 0x0

    .line 80
    const/4 v9, 0x0

    .line 81
    const/4 v15, 0x1

    .line 82
    invoke-virtual/range {v3 .. v15}, Lg0/d;->d(Ln0/r;IILV/o;ILjava/lang/Object;JJLjava/io/IOException;Z)V

    .line 83
    .line 84
    .line 85
    :goto_0
    iget-object v1, v0, Li0/c;->r:Li0/d;

    .line 86
    .line 87
    iget-object v1, v1, Li0/d;->i:Lf1/d;

    .line 88
    .line 89
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 90
    .line 91
    .line 92
    return-void
.end method

.method public final e(Z)V
    .locals 0

    .line 1
    if-eqz p1, :cond_0

    .line 2
    .line 3
    invoke-virtual {p0}, Li0/c;->c()Landroid/net/Uri;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    goto :goto_0

    .line 8
    :cond_0
    iget-object p1, p0, Li0/c;->g:Landroid/net/Uri;

    .line 9
    .line 10
    :goto_0
    invoke-virtual {p0, p1}, Li0/c;->g(Landroid/net/Uri;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public final f(Landroid/net/Uri;)V
    .locals 14

    .line 1
    iget-object v0, p0, Li0/c;->r:Li0/d;

    .line 2
    .line 3
    iget-object v1, v0, Li0/d;->h:Li0/q;

    .line 4
    .line 5
    iget-object v2, v0, Li0/d;->p:Li0/m;

    .line 6
    .line 7
    iget-object v3, p0, Li0/c;->j:Li0/j;

    .line 8
    .line 9
    invoke-interface {v1, v2, v3}, Li0/q;->A(Li0/m;Li0/j;)Lr0/o;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    new-instance v2, Lr0/p;

    .line 14
    .line 15
    iget-object v3, p0, Li0/c;->i:La0/h;

    .line 16
    .line 17
    invoke-direct {v2, v3, p1, v1}, Lr0/p;-><init>(La0/h;Landroid/net/Uri;Lr0/o;)V

    .line 18
    .line 19
    .line 20
    iget-object p1, v0, Li0/d;->i:Lf1/d;

    .line 21
    .line 22
    iget v5, v2, Lr0/p;->c:I

    .line 23
    .line 24
    invoke-virtual {p1, v5}, Lf1/d;->O(I)I

    .line 25
    .line 26
    .line 27
    move-result p1

    .line 28
    iget-object v1, p0, Li0/c;->h:Lr0/n;

    .line 29
    .line 30
    invoke-virtual {v1, v2, p0, p1}, Lr0/n;->d(Lr0/k;Lr0/i;I)J

    .line 31
    .line 32
    .line 33
    move-result-wide v10

    .line 34
    iget-object v3, v0, Li0/d;->l:Lg0/d;

    .line 35
    .line 36
    new-instance v4, Ln0/r;

    .line 37
    .line 38
    iget-wide v7, v2, Lr0/p;->a:J

    .line 39
    .line 40
    iget-object v9, v2, Lr0/p;->b:La0/k;

    .line 41
    .line 42
    move-object v6, v4

    .line 43
    invoke-direct/range {v6 .. v11}, Ln0/r;-><init>(JLa0/k;J)V

    .line 44
    .line 45
    .line 46
    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    .line 47
    .line 48
    .line 49
    .line 50
    .line 51
    const-wide v12, -0x7fffffffffffffffL    # -4.9E-324

    .line 52
    .line 53
    .line 54
    .line 55
    .line 56
    const/4 v6, -0x1

    .line 57
    const/4 v7, 0x0

    .line 58
    const/4 v8, 0x0

    .line 59
    const/4 v9, 0x0

    .line 60
    invoke-virtual/range {v3 .. v13}, Lg0/d;->e(Ln0/r;IILV/o;ILjava/lang/Object;JJ)V

    .line 61
    .line 62
    .line 63
    return-void
.end method

.method public final g(Landroid/net/Uri;)V
    .locals 7

    .line 1
    const-wide/16 v0, 0x0

    .line 2
    .line 3
    iput-wide v0, p0, Li0/c;->n:J

    .line 4
    .line 5
    iget-boolean v0, p0, Li0/c;->o:Z

    .line 6
    .line 7
    if-nez v0, :cond_2

    .line 8
    .line 9
    iget-object v0, p0, Li0/c;->h:Lr0/n;

    .line 10
    .line 11
    invoke-virtual {v0}, Lr0/n;->b()Z

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    if-nez v1, :cond_2

    .line 16
    .line 17
    iget-object v0, v0, Lr0/n;->c:Ljava/io/IOException;

    .line 18
    .line 19
    if-eqz v0, :cond_0

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 23
    .line 24
    .line 25
    move-result-wide v0

    .line 26
    iget-wide v2, p0, Li0/c;->m:J

    .line 27
    .line 28
    cmp-long v4, v0, v2

    .line 29
    .line 30
    if-gez v4, :cond_1

    .line 31
    .line 32
    const/4 v4, 0x1

    .line 33
    iput-boolean v4, p0, Li0/c;->o:Z

    .line 34
    .line 35
    iget-object v4, p0, Li0/c;->r:Li0/d;

    .line 36
    .line 37
    iget-object v4, v4, Li0/d;->n:Landroid/os/Handler;

    .line 38
    .line 39
    new-instance v5, LY/m;

    .line 40
    .line 41
    const/16 v6, 0xa

    .line 42
    .line 43
    invoke-direct {v5, p0, v6, p1}, LY/m;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 44
    .line 45
    .line 46
    sub-long/2addr v2, v0

    .line 47
    invoke-virtual {v4, v5, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 48
    .line 49
    .line 50
    goto :goto_0

    .line 51
    :cond_1
    invoke-virtual {p0, p1}, Li0/c;->f(Landroid/net/Uri;)V

    .line 52
    .line 53
    .line 54
    :cond_2
    :goto_0
    return-void
.end method

.method public final h(Li0/j;Ln0/r;)V
    .locals 46

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-object v2, v0, Li0/c;->j:Li0/j;

    .line 6
    .line 7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 8
    .line 9
    .line 10
    move-result-wide v3

    .line 11
    iput-wide v3, v0, Li0/c;->k:J

    .line 12
    .line 13
    iget-object v5, v0, Li0/c;->r:Li0/d;

    .line 14
    .line 15
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    .line 17
    .line 18
    if-eqz v2, :cond_6

    .line 19
    .line 20
    iget-wide v10, v1, Li0/j;->k:J

    .line 21
    .line 22
    iget-wide v12, v2, Li0/j;->k:J

    .line 23
    .line 24
    cmp-long v14, v10, v12

    .line 25
    .line 26
    if-lez v14, :cond_0

    .line 27
    .line 28
    goto/16 :goto_3

    .line 29
    .line 30
    :cond_0
    iget-boolean v10, v2, Li0/j;->o:Z

    .line 31
    .line 32
    iget-object v11, v2, Li0/j;->s:LG1/G;

    .line 33
    .line 34
    iget-object v12, v2, Li0/j;->r:LG1/G;

    .line 35
    .line 36
    iget-boolean v13, v1, Li0/j;->o:Z

    .line 37
    .line 38
    if-gez v14, :cond_1

    .line 39
    .line 40
    goto :goto_0

    .line 41
    :cond_1
    iget-object v14, v1, Li0/j;->r:LG1/G;

    .line 42
    .line 43
    invoke-interface {v14}, Ljava/util/List;->size()I

    .line 44
    .line 45
    .line 46
    move-result v14

    .line 47
    invoke-interface {v12}, Ljava/util/List;->size()I

    .line 48
    .line 49
    .line 50
    move-result v15

    .line 51
    sub-int/2addr v14, v15

    .line 52
    if-eqz v14, :cond_2

    .line 53
    .line 54
    if-lez v14, :cond_3

    .line 55
    .line 56
    goto/16 :goto_3

    .line 57
    .line 58
    :cond_2
    iget-object v14, v1, Li0/j;->s:LG1/G;

    .line 59
    .line 60
    invoke-interface {v14}, Ljava/util/List;->size()I

    .line 61
    .line 62
    .line 63
    move-result v14

    .line 64
    invoke-interface {v11}, Ljava/util/List;->size()I

    .line 65
    .line 66
    .line 67
    move-result v15

    .line 68
    if-gt v14, v15, :cond_7

    .line 69
    .line 70
    if-ne v14, v15, :cond_3

    .line 71
    .line 72
    if-eqz v13, :cond_3

    .line 73
    .line 74
    if-nez v10, :cond_3

    .line 75
    .line 76
    goto :goto_3

    .line 77
    :cond_3
    :goto_0
    if-eqz v13, :cond_5

    .line 78
    .line 79
    if-eqz v10, :cond_4

    .line 80
    .line 81
    goto :goto_2

    .line 82
    :cond_4
    new-instance v10, Li0/j;

    .line 83
    .line 84
    move-object v15, v10

    .line 85
    const/16 v34, 0x1

    .line 86
    .line 87
    iget-boolean v13, v2, Li0/j;->p:Z

    .line 88
    .line 89
    move/from16 v35, v13

    .line 90
    .line 91
    iget v13, v2, Li0/j;->d:I

    .line 92
    .line 93
    move/from16 v16, v13

    .line 94
    .line 95
    iget-object v13, v2, Li0/n;->a:Ljava/lang/String;

    .line 96
    .line 97
    move-object/from16 v17, v13

    .line 98
    .line 99
    iget-object v13, v2, Li0/n;->b:Ljava/util/List;

    .line 100
    .line 101
    move-object/from16 v18, v13

    .line 102
    .line 103
    iget-wide v13, v2, Li0/j;->e:J

    .line 104
    .line 105
    move-wide/from16 v19, v13

    .line 106
    .line 107
    iget-boolean v13, v2, Li0/j;->g:Z

    .line 108
    .line 109
    move/from16 v21, v13

    .line 110
    .line 111
    iget-wide v13, v2, Li0/j;->h:J

    .line 112
    .line 113
    move-wide/from16 v22, v13

    .line 114
    .line 115
    iget-boolean v13, v2, Li0/j;->i:Z

    .line 116
    .line 117
    move/from16 v24, v13

    .line 118
    .line 119
    iget v13, v2, Li0/j;->j:I

    .line 120
    .line 121
    move/from16 v25, v13

    .line 122
    .line 123
    iget-wide v13, v2, Li0/j;->k:J

    .line 124
    .line 125
    move-wide/from16 v26, v13

    .line 126
    .line 127
    iget v13, v2, Li0/j;->l:I

    .line 128
    .line 129
    move/from16 v28, v13

    .line 130
    .line 131
    iget-wide v13, v2, Li0/j;->m:J

    .line 132
    .line 133
    move-wide/from16 v29, v13

    .line 134
    .line 135
    iget-wide v13, v2, Li0/j;->n:J

    .line 136
    .line 137
    move-wide/from16 v31, v13

    .line 138
    .line 139
    iget-boolean v13, v2, Li0/n;->c:Z

    .line 140
    .line 141
    move/from16 v33, v13

    .line 142
    .line 143
    iget-object v13, v2, Li0/j;->q:LV/j;

    .line 144
    .line 145
    move-object/from16 v36, v13

    .line 146
    .line 147
    iget-object v13, v2, Li0/j;->v:Li0/i;

    .line 148
    .line 149
    move-object/from16 v39, v13

    .line 150
    .line 151
    iget-object v13, v2, Li0/j;->t:LG1/d0;

    .line 152
    .line 153
    move-object/from16 v40, v13

    .line 154
    .line 155
    move-object/from16 v37, v12

    .line 156
    .line 157
    move-object/from16 v38, v11

    .line 158
    .line 159
    invoke-direct/range {v15 .. v40}, Li0/j;-><init>(ILjava/lang/String;Ljava/util/List;JZJZIJIJJZZZLV/j;Ljava/util/List;Ljava/util/List;Li0/i;Ljava/util/Map;)V

    .line 160
    .line 161
    .line 162
    :goto_1
    const/4 v8, 0x0

    .line 163
    goto/16 :goto_e

    .line 164
    .line 165
    :cond_5
    :goto_2
    move-object v10, v2

    .line 166
    goto :goto_1

    .line 167
    :cond_6
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 168
    .line 169
    .line 170
    :cond_7
    :goto_3
    iget-boolean v10, v1, Li0/j;->p:Z

    .line 171
    .line 172
    iget-wide v11, v1, Li0/j;->k:J

    .line 173
    .line 174
    if-eqz v10, :cond_8

    .line 175
    .line 176
    iget-wide v13, v1, Li0/j;->h:J

    .line 177
    .line 178
    :goto_4
    move-wide/from16 v27, v13

    .line 179
    .line 180
    goto :goto_8

    .line 181
    :cond_8
    iget-object v10, v5, Li0/d;->r:Li0/j;

    .line 182
    .line 183
    if-eqz v10, :cond_9

    .line 184
    .line 185
    iget-wide v13, v10, Li0/j;->h:J

    .line 186
    .line 187
    goto :goto_5

    .line 188
    :cond_9
    const-wide/16 v13, 0x0

    .line 189
    .line 190
    :goto_5
    if-nez v2, :cond_a

    .line 191
    .line 192
    goto :goto_4

    .line 193
    :cond_a
    iget-object v10, v2, Li0/j;->r:LG1/G;

    .line 194
    .line 195
    invoke-interface {v10}, Ljava/util/List;->size()I

    .line 196
    .line 197
    .line 198
    move-result v15

    .line 199
    iget-wide v8, v2, Li0/j;->k:J

    .line 200
    .line 201
    sub-long v6, v11, v8

    .line 202
    .line 203
    long-to-int v7, v6

    .line 204
    invoke-interface {v10}, Ljava/util/List;->size()I

    .line 205
    .line 206
    .line 207
    move-result v6

    .line 208
    if-ge v7, v6, :cond_b

    .line 209
    .line 210
    invoke-interface {v10, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 211
    .line 212
    .line 213
    move-result-object v6

    .line 214
    check-cast v6, Li0/g;

    .line 215
    .line 216
    move-wide/from16 v20, v13

    .line 217
    .line 218
    goto :goto_6

    .line 219
    :cond_b
    move-wide/from16 v20, v13

    .line 220
    .line 221
    const/4 v6, 0x0

    .line 222
    :goto_6
    iget-wide v13, v2, Li0/j;->h:J

    .line 223
    .line 224
    if-eqz v6, :cond_c

    .line 225
    .line 226
    iget-wide v6, v6, Li0/h;->k:J

    .line 227
    .line 228
    :goto_7
    add-long/2addr v13, v6

    .line 229
    goto :goto_4

    .line 230
    :cond_c
    int-to-long v6, v15

    .line 231
    sub-long v8, v11, v8

    .line 232
    .line 233
    cmp-long v10, v6, v8

    .line 234
    .line 235
    if-nez v10, :cond_d

    .line 236
    .line 237
    iget-wide v6, v2, Li0/j;->u:J

    .line 238
    .line 239
    goto :goto_7

    .line 240
    :cond_d
    move-wide/from16 v27, v20

    .line 241
    .line 242
    :goto_8
    iget-boolean v6, v1, Li0/j;->i:Z

    .line 243
    .line 244
    iget-object v7, v1, Li0/j;->r:LG1/G;

    .line 245
    .line 246
    if-eqz v6, :cond_e

    .line 247
    .line 248
    iget v6, v1, Li0/j;->j:I

    .line 249
    .line 250
    :goto_9
    move/from16 v30, v6

    .line 251
    .line 252
    const/4 v8, 0x0

    .line 253
    goto :goto_d

    .line 254
    :cond_e
    iget-object v6, v5, Li0/d;->r:Li0/j;

    .line 255
    .line 256
    if-eqz v6, :cond_f

    .line 257
    .line 258
    iget v6, v6, Li0/j;->j:I

    .line 259
    .line 260
    goto :goto_a

    .line 261
    :cond_f
    const/4 v6, 0x0

    .line 262
    :goto_a
    if-nez v2, :cond_10

    .line 263
    .line 264
    goto :goto_9

    .line 265
    :cond_10
    iget-wide v8, v2, Li0/j;->k:J

    .line 266
    .line 267
    sub-long/2addr v11, v8

    .line 268
    long-to-int v8, v11

    .line 269
    iget-object v9, v2, Li0/j;->r:LG1/G;

    .line 270
    .line 271
    invoke-interface {v9}, Ljava/util/List;->size()I

    .line 272
    .line 273
    .line 274
    move-result v10

    .line 275
    if-ge v8, v10, :cond_11

    .line 276
    .line 277
    invoke-interface {v9, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 278
    .line 279
    .line 280
    move-result-object v8

    .line 281
    check-cast v8, Li0/g;

    .line 282
    .line 283
    goto :goto_b

    .line 284
    :cond_11
    const/4 v8, 0x0

    .line 285
    :goto_b
    if-eqz v8, :cond_12

    .line 286
    .line 287
    iget v6, v2, Li0/j;->j:I

    .line 288
    .line 289
    iget v8, v8, Li0/h;->j:I

    .line 290
    .line 291
    add-int/2addr v6, v8

    .line 292
    const/4 v8, 0x0

    .line 293
    invoke-interface {v7, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 294
    .line 295
    .line 296
    move-result-object v9

    .line 297
    check-cast v9, Li0/g;

    .line 298
    .line 299
    iget v9, v9, Li0/h;->j:I

    .line 300
    .line 301
    sub-int/2addr v6, v9

    .line 302
    :goto_c
    move/from16 v30, v6

    .line 303
    .line 304
    goto :goto_d

    .line 305
    :cond_12
    const/4 v8, 0x0

    .line 306
    goto :goto_c

    .line 307
    :goto_d
    new-instance v10, Li0/j;

    .line 308
    .line 309
    move-object/from16 v20, v10

    .line 310
    .line 311
    iget-boolean v6, v1, Li0/j;->o:Z

    .line 312
    .line 313
    move/from16 v39, v6

    .line 314
    .line 315
    iget-boolean v6, v1, Li0/j;->p:Z

    .line 316
    .line 317
    move/from16 v40, v6

    .line 318
    .line 319
    iget v6, v1, Li0/j;->d:I

    .line 320
    .line 321
    move/from16 v21, v6

    .line 322
    .line 323
    iget-object v6, v1, Li0/n;->a:Ljava/lang/String;

    .line 324
    .line 325
    move-object/from16 v22, v6

    .line 326
    .line 327
    iget-object v6, v1, Li0/n;->b:Ljava/util/List;

    .line 328
    .line 329
    move-object/from16 v23, v6

    .line 330
    .line 331
    iget-wide v11, v1, Li0/j;->e:J

    .line 332
    .line 333
    move-wide/from16 v24, v11

    .line 334
    .line 335
    iget-boolean v6, v1, Li0/j;->g:Z

    .line 336
    .line 337
    move/from16 v26, v6

    .line 338
    .line 339
    const/16 v29, 0x1

    .line 340
    .line 341
    iget-wide v11, v1, Li0/j;->k:J

    .line 342
    .line 343
    move-wide/from16 v31, v11

    .line 344
    .line 345
    iget v6, v1, Li0/j;->l:I

    .line 346
    .line 347
    move/from16 v33, v6

    .line 348
    .line 349
    iget-wide v11, v1, Li0/j;->m:J

    .line 350
    .line 351
    move-wide/from16 v34, v11

    .line 352
    .line 353
    iget-wide v11, v1, Li0/j;->n:J

    .line 354
    .line 355
    move-wide/from16 v36, v11

    .line 356
    .line 357
    iget-boolean v6, v1, Li0/n;->c:Z

    .line 358
    .line 359
    move/from16 v38, v6

    .line 360
    .line 361
    iget-object v6, v1, Li0/j;->q:LV/j;

    .line 362
    .line 363
    move-object/from16 v41, v6

    .line 364
    .line 365
    iget-object v6, v1, Li0/j;->s:LG1/G;

    .line 366
    .line 367
    move-object/from16 v43, v6

    .line 368
    .line 369
    iget-object v6, v1, Li0/j;->v:Li0/i;

    .line 370
    .line 371
    move-object/from16 v44, v6

    .line 372
    .line 373
    iget-object v6, v1, Li0/j;->t:LG1/d0;

    .line 374
    .line 375
    move-object/from16 v45, v6

    .line 376
    .line 377
    move-object/from16 v42, v7

    .line 378
    .line 379
    invoke-direct/range {v20 .. v45}, Li0/j;-><init>(ILjava/lang/String;Ljava/util/List;JZJZIJIJJZZZLV/j;Ljava/util/List;Ljava/util/List;Li0/i;Ljava/util/Map;)V

    .line 380
    .line 381
    .line 382
    :goto_e
    iput-object v10, v0, Li0/c;->j:Li0/j;

    .line 383
    .line 384
    iget-object v6, v5, Li0/d;->k:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 385
    .line 386
    const/4 v7, 0x1

    .line 387
    iget-object v9, v0, Li0/c;->g:Landroid/net/Uri;

    .line 388
    .line 389
    iget-boolean v11, v10, Li0/j;->o:Z

    .line 390
    .line 391
    if-eq v10, v2, :cond_15

    .line 392
    .line 393
    const/4 v12, 0x0

    .line 394
    iput-object v12, v0, Li0/c;->p:Ljava/io/IOException;

    .line 395
    .line 396
    iput-wide v3, v0, Li0/c;->l:J

    .line 397
    .line 398
    iget-object v1, v5, Li0/d;->q:Landroid/net/Uri;

    .line 399
    .line 400
    invoke-virtual {v9, v1}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    .line 401
    .line 402
    .line 403
    move-result v1

    .line 404
    if-eqz v1, :cond_14

    .line 405
    .line 406
    iget-object v1, v5, Li0/d;->r:Li0/j;

    .line 407
    .line 408
    if-nez v1, :cond_13

    .line 409
    .line 410
    xor-int/lit8 v1, v11, 0x1

    .line 411
    .line 412
    iput-boolean v1, v5, Li0/d;->s:Z

    .line 413
    .line 414
    iget-wide v7, v10, Li0/j;->h:J

    .line 415
    .line 416
    iput-wide v7, v5, Li0/d;->t:J

    .line 417
    .line 418
    :cond_13
    iput-object v10, v5, Li0/d;->r:Li0/j;

    .line 419
    .line 420
    iget-object v1, v5, Li0/d;->o:Lh0/l;

    .line 421
    .line 422
    invoke-virtual {v1, v10}, Lh0/l;->t(Li0/j;)V

    .line 423
    .line 424
    .line 425
    :cond_14
    invoke-virtual {v6}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    .line 426
    .line 427
    .line 428
    move-result-object v1

    .line 429
    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 430
    .line 431
    .line 432
    move-result v6

    .line 433
    if-eqz v6, :cond_18

    .line 434
    .line 435
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 436
    .line 437
    .line 438
    move-result-object v6

    .line 439
    check-cast v6, Li0/r;

    .line 440
    .line 441
    invoke-interface {v6}, Li0/r;->d()V

    .line 442
    .line 443
    .line 444
    goto :goto_f

    .line 445
    :cond_15
    const/4 v12, 0x0

    .line 446
    if-nez v11, :cond_18

    .line 447
    .line 448
    iget-object v10, v1, Li0/j;->r:LG1/G;

    .line 449
    .line 450
    invoke-interface {v10}, Ljava/util/List;->size()I

    .line 451
    .line 452
    .line 453
    move-result v10

    .line 454
    int-to-long v10, v10

    .line 455
    iget-wide v13, v1, Li0/j;->k:J

    .line 456
    .line 457
    add-long/2addr v13, v10

    .line 458
    iget-object v1, v0, Li0/c;->j:Li0/j;

    .line 459
    .line 460
    iget-wide v10, v1, Li0/j;->k:J

    .line 461
    .line 462
    cmp-long v15, v13, v10

    .line 463
    .line 464
    if-gez v15, :cond_16

    .line 465
    .line 466
    new-instance v1, Lh0/t;

    .line 467
    .line 468
    invoke-direct {v1}, Ljava/io/IOException;-><init>()V

    .line 469
    .line 470
    .line 471
    const/4 v8, 0x1

    .line 472
    goto :goto_10

    .line 473
    :cond_16
    iget-wide v10, v0, Li0/c;->l:J

    .line 474
    .line 475
    sub-long v10, v3, v10

    .line 476
    .line 477
    long-to-double v10, v10

    .line 478
    iget-wide v13, v1, Li0/j;->m:J

    .line 479
    .line 480
    invoke-static {v13, v14}, LY/x;->W(J)J

    .line 481
    .line 482
    .line 483
    move-result-wide v13

    .line 484
    long-to-double v13, v13

    .line 485
    const-wide/high16 v18, 0x400c000000000000L    # 3.5

    .line 486
    .line 487
    mul-double v13, v13, v18

    .line 488
    .line 489
    cmpl-double v1, v10, v13

    .line 490
    .line 491
    if-lez v1, :cond_17

    .line 492
    .line 493
    new-instance v1, Lh0/t;

    .line 494
    .line 495
    invoke-direct {v1}, Ljava/io/IOException;-><init>()V

    .line 496
    .line 497
    .line 498
    goto :goto_10

    .line 499
    :cond_17
    move-object v1, v12

    .line 500
    :goto_10
    if-eqz v1, :cond_18

    .line 501
    .line 502
    iput-object v1, v0, Li0/c;->p:Ljava/io/IOException;

    .line 503
    .line 504
    new-instance v10, LB/l;

    .line 505
    .line 506
    invoke-direct {v10, v7, v1}, LB/l;-><init>(ILjava/io/IOException;)V

    .line 507
    .line 508
    .line 509
    invoke-virtual {v6}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    .line 510
    .line 511
    .line 512
    move-result-object v1

    .line 513
    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 514
    .line 515
    .line 516
    move-result v6

    .line 517
    if-eqz v6, :cond_18

    .line 518
    .line 519
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 520
    .line 521
    .line 522
    move-result-object v6

    .line 523
    check-cast v6, Li0/r;

    .line 524
    .line 525
    invoke-interface {v6, v9, v10, v8}, Li0/r;->b(Landroid/net/Uri;LB/l;Z)Z

    .line 526
    .line 527
    .line 528
    goto :goto_11

    .line 529
    :cond_18
    iget-object v1, v0, Li0/c;->j:Li0/j;

    .line 530
    .line 531
    iget-object v6, v1, Li0/j;->v:Li0/i;

    .line 532
    .line 533
    iget-boolean v6, v6, Li0/i;->e:Z

    .line 534
    .line 535
    if-nez v6, :cond_1a

    .line 536
    .line 537
    iget-wide v6, v1, Li0/j;->m:J

    .line 538
    .line 539
    if-eq v1, v2, :cond_19

    .line 540
    .line 541
    goto :goto_12

    .line 542
    :cond_19
    const-wide/16 v1, 0x2

    .line 543
    .line 544
    div-long/2addr v6, v1

    .line 545
    :goto_12
    move-wide/from16 v16, v6

    .line 546
    .line 547
    goto :goto_13

    .line 548
    :cond_1a
    const-wide/16 v16, 0x0

    .line 549
    .line 550
    :goto_13
    invoke-static/range {v16 .. v17}, LY/x;->W(J)J

    .line 551
    .line 552
    .line 553
    move-result-wide v1

    .line 554
    add-long/2addr v1, v3

    .line 555
    move-object/from16 v3, p2

    .line 556
    .line 557
    iget-wide v3, v3, Ln0/r;->a:J

    .line 558
    .line 559
    sub-long/2addr v1, v3

    .line 560
    iput-wide v1, v0, Li0/c;->m:J

    .line 561
    .line 562
    iget-object v1, v0, Li0/c;->j:Li0/j;

    .line 563
    .line 564
    iget-boolean v1, v1, Li0/j;->o:Z

    .line 565
    .line 566
    if-nez v1, :cond_1c

    .line 567
    .line 568
    iget-object v1, v5, Li0/d;->q:Landroid/net/Uri;

    .line 569
    .line 570
    invoke-virtual {v9, v1}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    .line 571
    .line 572
    .line 573
    move-result v1

    .line 574
    if-nez v1, :cond_1b

    .line 575
    .line 576
    iget-boolean v1, v0, Li0/c;->q:Z

    .line 577
    .line 578
    if-eqz v1, :cond_1c

    .line 579
    .line 580
    :cond_1b
    invoke-virtual/range {p0 .. p0}, Li0/c;->c()Landroid/net/Uri;

    .line 581
    .line 582
    .line 583
    move-result-object v1

    .line 584
    invoke-virtual {v0, v1}, Li0/c;->g(Landroid/net/Uri;)V

    .line 585
    .line 586
    .line 587
    :cond_1c
    return-void
.end method

.method public final r(Lr0/k;JJLjava/io/IOException;I)Lc1/e;
    .locals 18

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v12, p6

    .line 4
    .line 5
    const/4 v1, 0x1

    .line 6
    const/4 v2, 0x0

    .line 7
    move-object/from16 v3, p1

    .line 8
    .line 9
    check-cast v3, Lr0/p;

    .line 10
    .line 11
    new-instance v4, Ln0/r;

    .line 12
    .line 13
    iget-wide v5, v3, Lr0/p;->a:J

    .line 14
    .line 15
    iget-object v5, v3, Lr0/p;->d:La0/y;

    .line 16
    .line 17
    iget-object v5, v5, La0/y;->i:Landroid/net/Uri;

    .line 18
    .line 19
    move-wide/from16 v6, p4

    .line 20
    .line 21
    invoke-direct {v4, v6, v7}, Ln0/r;-><init>(J)V

    .line 22
    .line 23
    .line 24
    const-string v6, "_HLS_msn"

    .line 25
    .line 26
    invoke-virtual {v5, v6}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v5

    .line 30
    const/4 v13, 0x1

    .line 31
    if-eqz v5, :cond_0

    .line 32
    .line 33
    const/4 v5, 0x1

    .line 34
    goto :goto_0

    .line 35
    :cond_0
    const/4 v5, 0x0

    .line 36
    :goto_0
    instance-of v6, v12, Li0/o;

    .line 37
    .line 38
    sget-object v14, Lr0/n;->e:Lc1/e;

    .line 39
    .line 40
    iget-object v7, v0, Li0/c;->r:Li0/d;

    .line 41
    .line 42
    iget v3, v3, Lr0/p;->c:I

    .line 43
    .line 44
    if-nez v5, :cond_1

    .line 45
    .line 46
    if-eqz v6, :cond_3

    .line 47
    .line 48
    :cond_1
    instance-of v5, v12, La0/u;

    .line 49
    .line 50
    if-eqz v5, :cond_2

    .line 51
    .line 52
    move-object v5, v12

    .line 53
    check-cast v5, La0/u;

    .line 54
    .line 55
    iget v5, v5, La0/u;->j:I

    .line 56
    .line 57
    goto :goto_1

    .line 58
    :cond_2
    const v5, 0x7fffffff

    .line 59
    .line 60
    .line 61
    :goto_1
    if-nez v6, :cond_9

    .line 62
    .line 63
    const/16 v6, 0x190

    .line 64
    .line 65
    if-eq v5, v6, :cond_9

    .line 66
    .line 67
    const/16 v6, 0x1f7

    .line 68
    .line 69
    if-ne v5, v6, :cond_3

    .line 70
    .line 71
    goto/16 :goto_6

    .line 72
    .line 73
    :cond_3
    new-instance v5, LB/l;

    .line 74
    .line 75
    move/from16 v6, p7

    .line 76
    .line 77
    invoke-direct {v5, v6, v12}, LB/l;-><init>(ILjava/io/IOException;)V

    .line 78
    .line 79
    .line 80
    iget-object v6, v7, Li0/d;->k:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 81
    .line 82
    invoke-virtual {v6}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    .line 83
    .line 84
    .line 85
    move-result-object v6

    .line 86
    const/4 v8, 0x0

    .line 87
    :goto_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 88
    .line 89
    .line 90
    move-result v9

    .line 91
    if-eqz v9, :cond_4

    .line 92
    .line 93
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 94
    .line 95
    .line 96
    move-result-object v9

    .line 97
    check-cast v9, Li0/r;

    .line 98
    .line 99
    iget-object v10, v0, Li0/c;->g:Landroid/net/Uri;

    .line 100
    .line 101
    invoke-interface {v9, v10, v5, v2}, Li0/r;->b(Landroid/net/Uri;LB/l;Z)Z

    .line 102
    .line 103
    .line 104
    move-result v9

    .line 105
    xor-int/2addr v9, v1

    .line 106
    or-int/2addr v8, v9

    .line 107
    goto :goto_2

    .line 108
    :cond_4
    iget-object v15, v7, Li0/d;->i:Lf1/d;

    .line 109
    .line 110
    if-eqz v8, :cond_6

    .line 111
    .line 112
    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 113
    .line 114
    .line 115
    invoke-static {v5}, Lf1/d;->P(LB/l;)J

    .line 116
    .line 117
    .line 118
    move-result-wide v5

    .line 119
    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    .line 120
    .line 121
    .line 122
    .line 123
    .line 124
    cmp-long v10, v5, v8

    .line 125
    .line 126
    if-eqz v10, :cond_5

    .line 127
    .line 128
    new-instance v8, Lc1/e;

    .line 129
    .line 130
    invoke-direct {v8, v2, v5, v6, v2}, Lc1/e;-><init>(IJZ)V

    .line 131
    .line 132
    .line 133
    move-object v14, v8

    .line 134
    goto :goto_3

    .line 135
    :cond_5
    sget-object v5, Lr0/n;->f:Lc1/e;

    .line 136
    .line 137
    move-object v14, v5

    .line 138
    :cond_6
    :goto_3
    iget v5, v14, Lc1/e;->a:I

    .line 139
    .line 140
    if-eqz v5, :cond_8

    .line 141
    .line 142
    if-ne v5, v1, :cond_7

    .line 143
    .line 144
    goto :goto_4

    .line 145
    :cond_7
    const/16 v16, 0x0

    .line 146
    .line 147
    goto :goto_5

    .line 148
    :cond_8
    :goto_4
    const/16 v16, 0x1

    .line 149
    .line 150
    :goto_5
    xor-int/lit8 v13, v16, 0x1

    .line 151
    .line 152
    iget-object v1, v7, Li0/d;->l:Lg0/d;

    .line 153
    .line 154
    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    .line 155
    .line 156
    .line 157
    .line 158
    .line 159
    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    .line 160
    .line 161
    .line 162
    .line 163
    .line 164
    const/4 v5, -0x1

    .line 165
    const/4 v6, 0x0

    .line 166
    const/4 v7, 0x0

    .line 167
    const/16 v17, 0x0

    .line 168
    .line 169
    move-object v2, v4

    .line 170
    move v4, v5

    .line 171
    move-object v5, v6

    .line 172
    move v6, v7

    .line 173
    move-object/from16 v7, v17

    .line 174
    .line 175
    move-object/from16 v12, p6

    .line 176
    .line 177
    invoke-virtual/range {v1 .. v13}, Lg0/d;->d(Ln0/r;IILV/o;ILjava/lang/Object;JJLjava/io/IOException;Z)V

    .line 178
    .line 179
    .line 180
    if-nez v16, :cond_a

    .line 181
    .line 182
    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 183
    .line 184
    .line 185
    goto :goto_7

    .line 186
    :cond_9
    :goto_6
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 187
    .line 188
    .line 189
    move-result-wide v5

    .line 190
    iput-wide v5, v0, Li0/c;->m:J

    .line 191
    .line 192
    invoke-virtual {v0, v2}, Li0/c;->e(Z)V

    .line 193
    .line 194
    .line 195
    iget-object v1, v7, Li0/d;->l:Lg0/d;

    .line 196
    .line 197
    sget v2, LY/x;->a:I

    .line 198
    .line 199
    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    const/4 v5, -0x1

    .line 210
    const/4 v6, 0x0

    .line 211
    const/4 v7, 0x0

    .line 212
    const/4 v15, 0x0

    .line 213
    move-object v2, v4

    .line 214
    move v4, v5

    .line 215
    move-object v5, v6

    .line 216
    move v6, v7

    .line 217
    move-object v7, v15

    .line 218
    move-object/from16 v12, p6

    .line 219
    .line 220
    invoke-virtual/range {v1 .. v13}, Lg0/d;->d(Ln0/r;IILV/o;ILjava/lang/Object;JJLjava/io/IOException;Z)V

    .line 221
    .line 222
    .line 223
    :cond_a
    :goto_7
    return-object v14
.end method
