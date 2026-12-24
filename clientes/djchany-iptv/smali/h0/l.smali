.class public final Lh0/l;
.super Ln0/a;
.source "SourceFile"


# instance fields
.field public final h:Lh0/c;

.field public final i:Lh/M;

.field public final j:Lf1/d;

.field public final k:Lg0/g;

.field public final l:Lf1/d;

.field public final m:Z

.field public final n:I

.field public final o:Li0/d;

.field public final p:J

.field public q:LV/v;

.field public r:La0/z;

.field public s:LV/z;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    const-string v0, "media3.exoplayer.hls"

    .line 2
    .line 3
    invoke-static {v0}, LV/A;->a(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public constructor <init>(LV/z;Lh/M;Lh0/c;Lf1/d;Lg0/g;Lf1/d;Li0/d;JZI)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ln0/a;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lh0/l;->s:LV/z;

    .line 5
    .line 6
    iget-object p1, p1, LV/z;->c:LV/v;

    .line 7
    .line 8
    iput-object p1, p0, Lh0/l;->q:LV/v;

    .line 9
    .line 10
    iput-object p2, p0, Lh0/l;->i:Lh/M;

    .line 11
    .line 12
    iput-object p3, p0, Lh0/l;->h:Lh0/c;

    .line 13
    .line 14
    iput-object p4, p0, Lh0/l;->j:Lf1/d;

    .line 15
    .line 16
    iput-object p5, p0, Lh0/l;->k:Lg0/g;

    .line 17
    .line 18
    iput-object p6, p0, Lh0/l;->l:Lf1/d;

    .line 19
    .line 20
    iput-object p7, p0, Lh0/l;->o:Li0/d;

    .line 21
    .line 22
    iput-wide p8, p0, Lh0/l;->p:J

    .line 23
    .line 24
    iput-boolean p10, p0, Lh0/l;->m:Z

    .line 25
    .line 26
    iput p11, p0, Lh0/l;->n:I

    .line 27
    .line 28
    return-void
.end method

.method public static s(LG1/G;J)Li0/e;
    .locals 6

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x0

    .line 3
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 4
    .line 5
    .line 6
    move-result v2

    .line 7
    if-ge v1, v2, :cond_2

    .line 8
    .line 9
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object v2

    .line 13
    check-cast v2, Li0/e;

    .line 14
    .line 15
    iget-wide v3, v2, Li0/h;->k:J

    .line 16
    .line 17
    cmp-long v5, v3, p1

    .line 18
    .line 19
    if-gtz v5, :cond_0

    .line 20
    .line 21
    iget-boolean v3, v2, Li0/e;->r:Z

    .line 22
    .line 23
    if-eqz v3, :cond_0

    .line 24
    .line 25
    move-object v0, v2

    .line 26
    goto :goto_1

    .line 27
    :cond_0
    if-lez v5, :cond_1

    .line 28
    .line 29
    goto :goto_2

    .line 30
    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_2
    :goto_2
    return-object v0
.end method


# virtual methods
.method public final a(Ln0/A;Lr0/e;J)Ln0/y;
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    new-instance v9, Lg0/d;

    .line 6
    .line 7
    iget-object v2, v0, Ln0/a;->c:Lg0/d;

    .line 8
    .line 9
    iget-object v2, v2, Lg0/d;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 10
    .line 11
    const/4 v3, 0x0

    .line 12
    invoke-direct {v9, v2, v3, v1}, Lg0/d;-><init>(Ljava/util/concurrent/CopyOnWriteArrayList;ILn0/A;)V

    .line 13
    .line 14
    .line 15
    new-instance v7, Lg0/d;

    .line 16
    .line 17
    iget-object v2, v0, Ln0/a;->d:Lg0/d;

    .line 18
    .line 19
    iget-object v2, v2, Lg0/d;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 20
    .line 21
    invoke-direct {v7, v2, v3, v1}, Lg0/d;-><init>(Ljava/util/concurrent/CopyOnWriteArrayList;ILn0/A;)V

    .line 22
    .line 23
    .line 24
    new-instance v15, Lh0/k;

    .line 25
    .line 26
    iget-object v5, v0, Lh0/l;->r:La0/z;

    .line 27
    .line 28
    iget-object v14, v0, Ln0/a;->g:Le0/l;

    .line 29
    .line 30
    invoke-static {v14}, LY/l;->j(Ljava/lang/Object;)V

    .line 31
    .line 32
    .line 33
    iget-boolean v12, v0, Lh0/l;->m:Z

    .line 34
    .line 35
    iget v13, v0, Lh0/l;->n:I

    .line 36
    .line 37
    iget-object v2, v0, Lh0/l;->h:Lh0/c;

    .line 38
    .line 39
    iget-object v3, v0, Lh0/l;->o:Li0/d;

    .line 40
    .line 41
    iget-object v4, v0, Lh0/l;->i:Lh/M;

    .line 42
    .line 43
    iget-object v6, v0, Lh0/l;->k:Lg0/g;

    .line 44
    .line 45
    iget-object v8, v0, Lh0/l;->l:Lf1/d;

    .line 46
    .line 47
    iget-object v11, v0, Lh0/l;->j:Lf1/d;

    .line 48
    .line 49
    move-object v1, v15

    .line 50
    move-object/from16 v10, p2

    .line 51
    .line 52
    invoke-direct/range {v1 .. v14}, Lh0/k;-><init>(Lh0/c;Li0/d;Lh/M;La0/z;Lg0/g;Lg0/d;Lf1/d;Lg0/d;Lr0/e;Lf1/d;ZILe0/l;)V

    .line 53
    .line 54
    .line 55
    return-object v15
.end method

.method public final declared-synchronized g()LV/z;
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lh0/l;->s:LV/z;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3
    .line 4
    monitor-exit p0

    .line 5
    return-object v0

    .line 6
    :catchall_0
    move-exception v0

    .line 7
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 8
    throw v0
.end method

.method public final i()V
    .locals 4

    .line 1
    iget-object v0, p0, Lh0/l;->o:Li0/d;

    .line 2
    .line 3
    iget-object v1, v0, Li0/d;->m:Lr0/n;

    .line 4
    .line 5
    if-eqz v1, :cond_2

    .line 6
    .line 7
    iget-object v2, v1, Lr0/n;->c:Ljava/io/IOException;

    .line 8
    .line 9
    if-nez v2, :cond_1

    .line 10
    .line 11
    iget-object v1, v1, Lr0/n;->b:Lr0/j;

    .line 12
    .line 13
    if-eqz v1, :cond_2

    .line 14
    .line 15
    iget-object v2, v1, Lr0/j;->k:Ljava/io/IOException;

    .line 16
    .line 17
    if-eqz v2, :cond_2

    .line 18
    .line 19
    iget v3, v1, Lr0/j;->l:I

    .line 20
    .line 21
    iget v1, v1, Lr0/j;->g:I

    .line 22
    .line 23
    if-gt v3, v1, :cond_0

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    throw v2

    .line 27
    :cond_1
    throw v2

    .line 28
    :cond_2
    :goto_0
    iget-object v1, v0, Li0/d;->q:Landroid/net/Uri;

    .line 29
    .line 30
    if-eqz v1, :cond_7

    .line 31
    .line 32
    iget-object v0, v0, Li0/d;->j:Ljava/util/HashMap;

    .line 33
    .line 34
    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    check-cast v0, Li0/c;

    .line 39
    .line 40
    iget-object v1, v0, Li0/c;->h:Lr0/n;

    .line 41
    .line 42
    iget-object v2, v1, Lr0/n;->c:Ljava/io/IOException;

    .line 43
    .line 44
    if-nez v2, :cond_6

    .line 45
    .line 46
    iget-object v1, v1, Lr0/n;->b:Lr0/j;

    .line 47
    .line 48
    if-eqz v1, :cond_4

    .line 49
    .line 50
    iget-object v2, v1, Lr0/j;->k:Ljava/io/IOException;

    .line 51
    .line 52
    if-eqz v2, :cond_4

    .line 53
    .line 54
    iget v3, v1, Lr0/j;->l:I

    .line 55
    .line 56
    iget v1, v1, Lr0/j;->g:I

    .line 57
    .line 58
    if-gt v3, v1, :cond_3

    .line 59
    .line 60
    goto :goto_1

    .line 61
    :cond_3
    throw v2

    .line 62
    :cond_4
    :goto_1
    iget-object v0, v0, Li0/c;->p:Ljava/io/IOException;

    .line 63
    .line 64
    if-nez v0, :cond_5

    .line 65
    .line 66
    goto :goto_2

    .line 67
    :cond_5
    throw v0

    .line 68
    :cond_6
    throw v2

    .line 69
    :cond_7
    :goto_2
    return-void
.end method

.method public final k(La0/z;)V
    .locals 13

    .line 1
    iput-object p1, p0, Lh0/l;->r:La0/z;

    .line 2
    .line 3
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    iget-object v0, p0, Ln0/a;->g:Le0/l;

    .line 11
    .line 12
    invoke-static {v0}, LY/l;->j(Ljava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    iget-object v1, p0, Lh0/l;->k:Lg0/g;

    .line 16
    .line 17
    invoke-interface {v1, p1, v0}, Lg0/g;->j(Landroid/os/Looper;Le0/l;)V

    .line 18
    .line 19
    .line 20
    invoke-interface {v1}, Lg0/g;->D()V

    .line 21
    .line 22
    .line 23
    new-instance v2, Lg0/d;

    .line 24
    .line 25
    iget-object p1, p0, Ln0/a;->c:Lg0/d;

    .line 26
    .line 27
    iget-object p1, p1, Lg0/d;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 28
    .line 29
    const/4 v0, 0x0

    .line 30
    const/4 v1, 0x0

    .line 31
    invoke-direct {v2, p1, v0, v1}, Lg0/d;-><init>(Ljava/util/concurrent/CopyOnWriteArrayList;ILn0/A;)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {p0}, Lh0/l;->g()LV/z;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    iget-object p1, p1, LV/z;->b:LV/w;

    .line 39
    .line 40
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 41
    .line 42
    .line 43
    iget-object v3, p0, Lh0/l;->o:Li0/d;

    .line 44
    .line 45
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 46
    .line 47
    .line 48
    invoke-static {v1}, LY/x;->m(Lt0/f;)Landroid/os/Handler;

    .line 49
    .line 50
    .line 51
    move-result-object v1

    .line 52
    iput-object v1, v3, Li0/d;->n:Landroid/os/Handler;

    .line 53
    .line 54
    iput-object v2, v3, Li0/d;->l:Lg0/d;

    .line 55
    .line 56
    iput-object p0, v3, Li0/d;->o:Lh0/l;

    .line 57
    .line 58
    new-instance v1, Lr0/p;

    .line 59
    .line 60
    iget-object v4, v3, Li0/d;->g:Lh/M;

    .line 61
    .line 62
    iget-object v4, v4, Lh/M;->g:Ljava/lang/Object;

    .line 63
    .line 64
    check-cast v4, La0/g;

    .line 65
    .line 66
    invoke-interface {v4}, La0/g;->n()La0/h;

    .line 67
    .line 68
    .line 69
    move-result-object v4

    .line 70
    iget-object v5, v3, Li0/d;->h:Li0/q;

    .line 71
    .line 72
    invoke-interface {v5}, Li0/q;->w()Lr0/o;

    .line 73
    .line 74
    .line 75
    move-result-object v5

    .line 76
    iget-object p1, p1, LV/w;->a:Landroid/net/Uri;

    .line 77
    .line 78
    invoke-direct {v1, v4, p1, v5}, Lr0/p;-><init>(La0/h;Landroid/net/Uri;Lr0/o;)V

    .line 79
    .line 80
    .line 81
    iget-object p1, v3, Li0/d;->m:Lr0/n;

    .line 82
    .line 83
    if-nez p1, :cond_0

    .line 84
    .line 85
    const/4 v0, 0x1

    .line 86
    :cond_0
    invoke-static {v0}, LY/l;->i(Z)V

    .line 87
    .line 88
    .line 89
    new-instance p1, Lr0/n;

    .line 90
    .line 91
    const-string v0, "DefaultHlsPlaylistTracker:MultivariantPlaylist"

    .line 92
    .line 93
    invoke-direct {p1, v0}, Lr0/n;-><init>(Ljava/lang/String;)V

    .line 94
    .line 95
    .line 96
    iput-object p1, v3, Li0/d;->m:Lr0/n;

    .line 97
    .line 98
    iget-object v0, v3, Li0/d;->i:Lf1/d;

    .line 99
    .line 100
    iget v4, v1, Lr0/p;->c:I

    .line 101
    .line 102
    invoke-virtual {v0, v4}, Lf1/d;->O(I)I

    .line 103
    .line 104
    .line 105
    move-result v0

    .line 106
    invoke-virtual {p1, v1, v3, v0}, Lr0/n;->d(Lr0/k;Lr0/i;I)J

    .line 107
    .line 108
    .line 109
    move-result-wide v9

    .line 110
    new-instance v3, Ln0/r;

    .line 111
    .line 112
    iget-wide v6, v1, Lr0/p;->a:J

    .line 113
    .line 114
    iget-object v8, v1, Lr0/p;->b:La0/k;

    .line 115
    .line 116
    move-object v5, v3

    .line 117
    invoke-direct/range {v5 .. v10}, Ln0/r;-><init>(JLa0/k;J)V

    .line 118
    .line 119
    .line 120
    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    .line 121
    .line 122
    .line 123
    .line 124
    .line 125
    const-wide v11, -0x7fffffffffffffffL    # -4.9E-324

    .line 126
    .line 127
    .line 128
    .line 129
    .line 130
    const/4 v5, -0x1

    .line 131
    const/4 v6, 0x0

    .line 132
    const/4 v7, 0x0

    .line 133
    const/4 v8, 0x0

    .line 134
    invoke-virtual/range {v2 .. v12}, Lg0/d;->e(Ln0/r;IILV/o;ILjava/lang/Object;JJ)V

    .line 135
    .line 136
    .line 137
    return-void
.end method

.method public final m(Ln0/y;)V
    .locals 12

    .line 1
    check-cast p1, Lh0/k;

    .line 2
    .line 3
    iget-object v0, p1, Lh0/k;->h:Li0/d;

    .line 4
    .line 5
    iget-object v0, v0, Li0/d;->k:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    iget-object v0, p1, Lh0/k;->z:[Lh0/q;

    .line 11
    .line 12
    array-length v1, v0

    .line 13
    const/4 v2, 0x0

    .line 14
    const/4 v3, 0x0

    .line 15
    :goto_0
    const/4 v4, 0x0

    .line 16
    if-ge v3, v1, :cond_3

    .line 17
    .line 18
    aget-object v5, v0, v3

    .line 19
    .line 20
    iget-boolean v6, v5, Lh0/q;->J:Z

    .line 21
    .line 22
    if-eqz v6, :cond_1

    .line 23
    .line 24
    iget-object v6, v5, Lh0/q;->B:[Lh0/p;

    .line 25
    .line 26
    array-length v7, v6

    .line 27
    const/4 v8, 0x0

    .line 28
    :goto_1
    if-ge v8, v7, :cond_1

    .line 29
    .line 30
    aget-object v9, v6, v8

    .line 31
    .line 32
    invoke-virtual {v9}, Ln0/X;->j()V

    .line 33
    .line 34
    .line 35
    iget-object v10, v9, Ln0/X;->h:LE/d;

    .line 36
    .line 37
    if-eqz v10, :cond_0

    .line 38
    .line 39
    iget-object v11, v9, Ln0/X;->e:Lg0/d;

    .line 40
    .line 41
    invoke-virtual {v10, v11}, LE/d;->J(Lg0/d;)V

    .line 42
    .line 43
    .line 44
    iput-object v4, v9, Ln0/X;->h:LE/d;

    .line 45
    .line 46
    iput-object v4, v9, Ln0/X;->g:LV/o;

    .line 47
    .line 48
    :cond_0
    add-int/lit8 v8, v8, 0x1

    .line 49
    .line 50
    goto :goto_1

    .line 51
    :cond_1
    iget-object v6, v5, Lh0/q;->j:Lh0/i;

    .line 52
    .line 53
    iget-object v7, v6, Lh0/i;->q:Lq0/r;

    .line 54
    .line 55
    invoke-interface {v7}, Lq0/r;->a()I

    .line 56
    .line 57
    .line 58
    move-result v7

    .line 59
    iget-object v8, v6, Lh0/i;->e:[Landroid/net/Uri;

    .line 60
    .line 61
    aget-object v7, v8, v7

    .line 62
    .line 63
    iget-object v8, v6, Lh0/i;->g:Li0/d;

    .line 64
    .line 65
    iget-object v8, v8, Li0/d;->j:Ljava/util/HashMap;

    .line 66
    .line 67
    invoke-virtual {v8, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    .line 69
    .line 70
    move-result-object v7

    .line 71
    check-cast v7, Li0/c;

    .line 72
    .line 73
    if-eqz v7, :cond_2

    .line 74
    .line 75
    iput-boolean v2, v7, Li0/c;->q:Z

    .line 76
    .line 77
    :cond_2
    iput-object v4, v6, Lh0/i;->n:Ln0/b;

    .line 78
    .line 79
    iget-object v6, v5, Lh0/q;->p:Lr0/n;

    .line 80
    .line 81
    invoke-virtual {v6, v5}, Lr0/n;->c(Lr0/l;)V

    .line 82
    .line 83
    .line 84
    iget-object v6, v5, Lh0/q;->x:Landroid/os/Handler;

    .line 85
    .line 86
    invoke-virtual {v6, v4}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 87
    .line 88
    .line 89
    const/4 v4, 0x1

    .line 90
    iput-boolean v4, v5, Lh0/q;->N:Z

    .line 91
    .line 92
    iget-object v4, v5, Lh0/q;->y:Ljava/util/ArrayList;

    .line 93
    .line 94
    invoke-virtual {v4}, Ljava/util/ArrayList;->clear()V

    .line 95
    .line 96
    .line 97
    add-int/lit8 v3, v3, 0x1

    .line 98
    .line 99
    goto :goto_0

    .line 100
    :cond_3
    iput-object v4, p1, Lh0/k;->w:Ln0/x;

    .line 101
    .line 102
    return-void
.end method

.method public final o()V
    .locals 5

    .line 1
    iget-object v0, p0, Lh0/l;->o:Li0/d;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    iput-object v1, v0, Li0/d;->q:Landroid/net/Uri;

    .line 5
    .line 6
    iput-object v1, v0, Li0/d;->r:Li0/j;

    .line 7
    .line 8
    iput-object v1, v0, Li0/d;->p:Li0/m;

    .line 9
    .line 10
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    .line 11
    .line 12
    .line 13
    .line 14
    .line 15
    iput-wide v2, v0, Li0/d;->t:J

    .line 16
    .line 17
    iget-object v2, v0, Li0/d;->m:Lr0/n;

    .line 18
    .line 19
    invoke-virtual {v2, v1}, Lr0/n;->c(Lr0/l;)V

    .line 20
    .line 21
    .line 22
    iput-object v1, v0, Li0/d;->m:Lr0/n;

    .line 23
    .line 24
    iget-object v2, v0, Li0/d;->j:Ljava/util/HashMap;

    .line 25
    .line 26
    invoke-virtual {v2}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 27
    .line 28
    .line 29
    move-result-object v3

    .line 30
    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 31
    .line 32
    .line 33
    move-result-object v3

    .line 34
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 35
    .line 36
    .line 37
    move-result v4

    .line 38
    if-eqz v4, :cond_0

    .line 39
    .line 40
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object v4

    .line 44
    check-cast v4, Li0/c;

    .line 45
    .line 46
    iget-object v4, v4, Li0/c;->h:Lr0/n;

    .line 47
    .line 48
    invoke-virtual {v4, v1}, Lr0/n;->c(Lr0/l;)V

    .line 49
    .line 50
    .line 51
    goto :goto_0

    .line 52
    :cond_0
    iget-object v3, v0, Li0/d;->n:Landroid/os/Handler;

    .line 53
    .line 54
    invoke-virtual {v3, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 55
    .line 56
    .line 57
    iput-object v1, v0, Li0/d;->n:Landroid/os/Handler;

    .line 58
    .line 59
    invoke-virtual {v2}, Ljava/util/HashMap;->clear()V

    .line 60
    .line 61
    .line 62
    iget-object v0, p0, Lh0/l;->k:Lg0/g;

    .line 63
    .line 64
    invoke-interface {v0}, Lg0/g;->a()V

    .line 65
    .line 66
    .line 67
    return-void
.end method

.method public final declared-synchronized r(LV/z;)V
    .locals 0

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iput-object p1, p0, Lh0/l;->s:LV/z;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3
    .line 4
    monitor-exit p0

    .line 5
    return-void

    .line 6
    :catchall_0
    move-exception p1

    .line 7
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 8
    throw p1
.end method

.method public final t(Li0/j;)V
    .locals 39

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-boolean v2, v1, Li0/j;->p:Z

    .line 6
    .line 7
    iget-wide v5, v1, Li0/j;->h:J

    .line 8
    .line 9
    if-eqz v2, :cond_0

    .line 10
    .line 11
    invoke-static {v5, v6}, LY/x;->W(J)J

    .line 12
    .line 13
    .line 14
    move-result-wide v7

    .line 15
    move-wide v12, v7

    .line 16
    goto :goto_0

    .line 17
    :cond_0
    const-wide v12, -0x7fffffffffffffffL    # -4.9E-324

    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    :goto_0
    const/4 v2, 0x1

    .line 23
    const/4 v7, 0x2

    .line 24
    iget v8, v1, Li0/j;->d:I

    .line 25
    .line 26
    if-eq v8, v7, :cond_2

    .line 27
    .line 28
    if-ne v8, v2, :cond_1

    .line 29
    .line 30
    goto :goto_1

    .line 31
    :cond_1
    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    .line 32
    .line 33
    .line 34
    .line 35
    .line 36
    goto :goto_2

    .line 37
    :cond_2
    :goto_1
    move-wide v10, v12

    .line 38
    :goto_2
    new-instance v14, Lf1/d;

    .line 39
    .line 40
    iget-object v9, v0, Lh0/l;->o:Li0/d;

    .line 41
    .line 42
    iget-object v15, v9, Li0/d;->p:Li0/m;

    .line 43
    .line 44
    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 45
    .line 46
    .line 47
    const/4 v15, 0x5

    .line 48
    invoke-direct {v14, v15}, Lf1/d;-><init>(I)V

    .line 49
    .line 50
    .line 51
    iget-boolean v15, v9, Li0/d;->s:Z

    .line 52
    .line 53
    move/from16 v17, v8

    .line 54
    .line 55
    iget-wide v7, v1, Li0/j;->u:J

    .line 56
    .line 57
    const-wide/16 v18, 0x0

    .line 58
    .line 59
    iget-object v2, v1, Li0/j;->r:LG1/G;

    .line 60
    .line 61
    iget-boolean v3, v1, Li0/j;->g:Z

    .line 62
    .line 63
    move-wide/from16 v28, v12

    .line 64
    .line 65
    iget-wide v12, v1, Li0/j;->e:J

    .line 66
    .line 67
    if-eqz v15, :cond_13

    .line 68
    .line 69
    move-object v4, v14

    .line 70
    iget-wide v14, v9, Li0/d;->t:J

    .line 71
    .line 72
    sub-long v24, v5, v14

    .line 73
    .line 74
    iget-boolean v9, v1, Li0/j;->o:Z

    .line 75
    .line 76
    if-eqz v9, :cond_3

    .line 77
    .line 78
    add-long v14, v24, v7

    .line 79
    .line 80
    move-object/from16 v30, v4

    .line 81
    .line 82
    goto :goto_3

    .line 83
    :cond_3
    move-object/from16 v30, v4

    .line 84
    .line 85
    const-wide v14, -0x7fffffffffffffffL    # -4.9E-324

    .line 86
    .line 87
    .line 88
    .line 89
    .line 90
    :goto_3
    iget-boolean v4, v1, Li0/j;->p:Z

    .line 91
    .line 92
    if-eqz v4, :cond_5

    .line 93
    .line 94
    sget v4, LY/x;->a:I

    .line 95
    .line 96
    move-wide/from16 v31, v14

    .line 97
    .line 98
    iget-wide v14, v0, Lh0/l;->p:J

    .line 99
    .line 100
    const-wide v21, -0x7fffffffffffffffL    # -4.9E-324

    .line 101
    .line 102
    .line 103
    .line 104
    .line 105
    cmp-long v4, v14, v21

    .line 106
    .line 107
    if-nez v4, :cond_4

    .line 108
    .line 109
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 110
    .line 111
    .line 112
    move-result-wide v14

    .line 113
    goto :goto_4

    .line 114
    :cond_4
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 115
    .line 116
    .line 117
    move-result-wide v26

    .line 118
    add-long v14, v26, v14

    .line 119
    .line 120
    :goto_4
    invoke-static {v14, v15}, LY/x;->L(J)J

    .line 121
    .line 122
    .line 123
    move-result-wide v14

    .line 124
    add-long/2addr v5, v7

    .line 125
    sub-long/2addr v14, v5

    .line 126
    move-wide/from16 v35, v14

    .line 127
    .line 128
    goto :goto_5

    .line 129
    :cond_5
    move-wide/from16 v31, v14

    .line 130
    .line 131
    move-wide/from16 v35, v18

    .line 132
    .line 133
    :goto_5
    iget-object v4, v0, Lh0/l;->q:LV/v;

    .line 134
    .line 135
    iget-wide v4, v4, LV/v;->a:J

    .line 136
    .line 137
    iget-object v6, v1, Li0/j;->v:Li0/i;

    .line 138
    .line 139
    const-wide v14, -0x7fffffffffffffffL    # -4.9E-324

    .line 140
    .line 141
    .line 142
    .line 143
    .line 144
    cmp-long v21, v4, v14

    .line 145
    .line 146
    if-eqz v21, :cond_6

    .line 147
    .line 148
    invoke-static {v4, v5}, LY/x;->L(J)J

    .line 149
    .line 150
    .line 151
    move-result-wide v4

    .line 152
    :goto_6
    move-wide/from16 v33, v4

    .line 153
    .line 154
    goto :goto_8

    .line 155
    :cond_6
    cmp-long v4, v12, v14

    .line 156
    .line 157
    if-eqz v4, :cond_7

    .line 158
    .line 159
    sub-long v4, v7, v12

    .line 160
    .line 161
    goto :goto_7

    .line 162
    :cond_7
    iget-wide v4, v6, Li0/i;->d:J

    .line 163
    .line 164
    cmp-long v21, v4, v14

    .line 165
    .line 166
    if-eqz v21, :cond_8

    .line 167
    .line 168
    move-wide/from16 v21, v4

    .line 169
    .line 170
    iget-wide v4, v1, Li0/j;->n:J

    .line 171
    .line 172
    cmp-long v23, v4, v14

    .line 173
    .line 174
    if-eqz v23, :cond_8

    .line 175
    .line 176
    move-wide/from16 v4, v21

    .line 177
    .line 178
    goto :goto_7

    .line 179
    :cond_8
    iget-wide v4, v6, Li0/i;->c:J

    .line 180
    .line 181
    cmp-long v23, v4, v14

    .line 182
    .line 183
    if-eqz v23, :cond_9

    .line 184
    .line 185
    goto :goto_7

    .line 186
    :cond_9
    const-wide/16 v4, 0x3

    .line 187
    .line 188
    iget-wide v14, v1, Li0/j;->m:J

    .line 189
    .line 190
    mul-long v4, v4, v14

    .line 191
    .line 192
    :goto_7
    add-long v4, v4, v35

    .line 193
    .line 194
    goto :goto_6

    .line 195
    :goto_8
    add-long v7, v7, v35

    .line 196
    .line 197
    move-wide/from16 v37, v7

    .line 198
    .line 199
    invoke-static/range {v33 .. v38}, LY/x;->j(JJJ)J

    .line 200
    .line 201
    .line 202
    move-result-wide v4

    .line 203
    invoke-virtual/range {p0 .. p0}, Lh0/l;->g()LV/z;

    .line 204
    .line 205
    .line 206
    move-result-object v14

    .line 207
    iget-object v14, v14, LV/z;->c:LV/v;

    .line 208
    .line 209
    iget v15, v14, LV/v;->d:F

    .line 210
    .line 211
    const/16 v23, 0x0

    .line 212
    .line 213
    const v26, -0x800001

    .line 214
    .line 215
    .line 216
    cmpl-float v15, v15, v26

    .line 217
    .line 218
    if-nez v15, :cond_a

    .line 219
    .line 220
    iget v14, v14, LV/v;->e:F

    .line 221
    .line 222
    cmpl-float v14, v14, v26

    .line 223
    .line 224
    if-nez v14, :cond_a

    .line 225
    .line 226
    iget-wide v14, v6, Li0/i;->c:J

    .line 227
    .line 228
    const-wide v21, -0x7fffffffffffffffL    # -4.9E-324

    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    cmp-long v26, v14, v21

    .line 234
    .line 235
    if-nez v26, :cond_a

    .line 236
    .line 237
    iget-wide v14, v6, Li0/i;->d:J

    .line 238
    .line 239
    cmp-long v6, v14, v21

    .line 240
    .line 241
    if-nez v6, :cond_a

    .line 242
    .line 243
    const/4 v6, 0x1

    .line 244
    goto :goto_9

    .line 245
    :cond_a
    const/4 v6, 0x0

    .line 246
    :goto_9
    new-instance v14, LV/u;

    .line 247
    .line 248
    invoke-direct {v14}, LV/u;-><init>()V

    .line 249
    .line 250
    .line 251
    invoke-static {v4, v5}, LY/x;->W(J)J

    .line 252
    .line 253
    .line 254
    move-result-wide v4

    .line 255
    iput-wide v4, v14, LV/u;->a:J

    .line 256
    .line 257
    const/high16 v4, 0x3f800000    # 1.0f

    .line 258
    .line 259
    if-eqz v6, :cond_b

    .line 260
    .line 261
    const/high16 v5, 0x3f800000    # 1.0f

    .line 262
    .line 263
    goto :goto_a

    .line 264
    :cond_b
    iget-object v5, v0, Lh0/l;->q:LV/v;

    .line 265
    .line 266
    iget v5, v5, LV/v;->d:F

    .line 267
    .line 268
    :goto_a
    iput v5, v14, LV/u;->d:F

    .line 269
    .line 270
    if-eqz v6, :cond_c

    .line 271
    .line 272
    goto :goto_b

    .line 273
    :cond_c
    iget-object v4, v0, Lh0/l;->q:LV/v;

    .line 274
    .line 275
    iget v4, v4, LV/v;->e:F

    .line 276
    .line 277
    :goto_b
    iput v4, v14, LV/u;->e:F

    .line 278
    .line 279
    new-instance v4, LV/v;

    .line 280
    .line 281
    invoke-direct {v4, v14}, LV/v;-><init>(LV/u;)V

    .line 282
    .line 283
    .line 284
    iput-object v4, v0, Lh0/l;->q:LV/v;

    .line 285
    .line 286
    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    .line 287
    .line 288
    .line 289
    .line 290
    .line 291
    cmp-long v14, v12, v5

    .line 292
    .line 293
    if-eqz v14, :cond_d

    .line 294
    .line 295
    goto :goto_c

    .line 296
    :cond_d
    iget-wide v4, v4, LV/v;->a:J

    .line 297
    .line 298
    invoke-static {v4, v5}, LY/x;->L(J)J

    .line 299
    .line 300
    .line 301
    move-result-wide v4

    .line 302
    sub-long v12, v7, v4

    .line 303
    .line 304
    :goto_c
    if-eqz v3, :cond_e

    .line 305
    .line 306
    move-wide v2, v12

    .line 307
    :goto_d
    move/from16 v5, v17

    .line 308
    .line 309
    :goto_e
    const/4 v4, 0x2

    .line 310
    goto :goto_f

    .line 311
    :cond_e
    iget-object v3, v1, Li0/j;->s:LG1/G;

    .line 312
    .line 313
    invoke-static {v3, v12, v13}, Lh0/l;->s(LG1/G;J)Li0/e;

    .line 314
    .line 315
    .line 316
    move-result-object v3

    .line 317
    if-eqz v3, :cond_f

    .line 318
    .line 319
    iget-wide v2, v3, Li0/h;->k:J

    .line 320
    .line 321
    goto :goto_d

    .line 322
    :cond_f
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    .line 323
    .line 324
    .line 325
    move-result v3

    .line 326
    if-eqz v3, :cond_10

    .line 327
    .line 328
    move/from16 v5, v17

    .line 329
    .line 330
    move-wide/from16 v2, v18

    .line 331
    .line 332
    goto :goto_e

    .line 333
    :cond_10
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 334
    .line 335
    .line 336
    move-result-object v3

    .line 337
    const/4 v4, 0x1

    .line 338
    invoke-static {v2, v3, v4}, LY/x;->c(LG1/G;Ljava/lang/Long;Z)I

    .line 339
    .line 340
    .line 341
    move-result v3

    .line 342
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 343
    .line 344
    .line 345
    move-result-object v2

    .line 346
    check-cast v2, Li0/g;

    .line 347
    .line 348
    iget-object v3, v2, Li0/g;->s:LG1/G;

    .line 349
    .line 350
    invoke-static {v3, v12, v13}, Lh0/l;->s(LG1/G;J)Li0/e;

    .line 351
    .line 352
    .line 353
    move-result-object v3

    .line 354
    if-eqz v3, :cond_11

    .line 355
    .line 356
    iget-wide v2, v3, Li0/h;->k:J

    .line 357
    .line 358
    goto :goto_d

    .line 359
    :cond_11
    iget-wide v2, v2, Li0/h;->k:J

    .line 360
    .line 361
    goto :goto_d

    .line 362
    :goto_f
    if-ne v5, v4, :cond_12

    .line 363
    .line 364
    iget-boolean v4, v1, Li0/j;->f:Z

    .line 365
    .line 366
    if-eqz v4, :cond_12

    .line 367
    .line 368
    const/4 v4, 0x1

    .line 369
    goto :goto_10

    .line 370
    :cond_12
    const/4 v4, 0x0

    .line 371
    :goto_10
    new-instance v5, Ln0/c0;

    .line 372
    .line 373
    const/4 v6, 0x1

    .line 374
    xor-int/lit8 v23, v9, 0x1

    .line 375
    .line 376
    invoke-virtual/range {p0 .. p0}, Lh0/l;->g()LV/z;

    .line 377
    .line 378
    .line 379
    move-result-object v26

    .line 380
    iget-object v6, v0, Lh0/l;->q:LV/v;

    .line 381
    .line 382
    move-object/from16 v27, v6

    .line 383
    .line 384
    iget-wide v6, v1, Li0/j;->u:J

    .line 385
    .line 386
    move-wide/from16 v16, v6

    .line 387
    .line 388
    const/16 v22, 0x1

    .line 389
    .line 390
    move-object v9, v5

    .line 391
    move-wide/from16 v12, v28

    .line 392
    .line 393
    move-object/from16 v6, v30

    .line 394
    .line 395
    move-wide/from16 v14, v31

    .line 396
    .line 397
    move-wide/from16 v18, v24

    .line 398
    .line 399
    move-wide/from16 v20, v2

    .line 400
    .line 401
    move/from16 v24, v4

    .line 402
    .line 403
    move-object/from16 v25, v6

    .line 404
    .line 405
    invoke-direct/range {v9 .. v27}, Ln0/c0;-><init>(JJJJJJZZZLf1/d;LV/z;LV/v;)V

    .line 406
    .line 407
    .line 408
    goto :goto_14

    .line 409
    :cond_13
    move-object v6, v14

    .line 410
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    .line 411
    .line 412
    .line 413
    .line 414
    .line 415
    cmp-long v9, v12, v4

    .line 416
    .line 417
    if-eqz v9, :cond_17

    .line 418
    .line 419
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    .line 420
    .line 421
    .line 422
    move-result v4

    .line 423
    if-eqz v4, :cond_14

    .line 424
    .line 425
    goto :goto_12

    .line 426
    :cond_14
    if-nez v3, :cond_16

    .line 427
    .line 428
    cmp-long v3, v12, v7

    .line 429
    .line 430
    if-nez v3, :cond_15

    .line 431
    .line 432
    goto :goto_11

    .line 433
    :cond_15
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 434
    .line 435
    .line 436
    move-result-object v3

    .line 437
    const/4 v4, 0x1

    .line 438
    invoke-static {v2, v3, v4}, LY/x;->c(LG1/G;Ljava/lang/Long;Z)I

    .line 439
    .line 440
    .line 441
    move-result v3

    .line 442
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 443
    .line 444
    .line 445
    move-result-object v2

    .line 446
    check-cast v2, Li0/g;

    .line 447
    .line 448
    iget-wide v2, v2, Li0/h;->k:J

    .line 449
    .line 450
    move-wide/from16 v20, v2

    .line 451
    .line 452
    goto :goto_13

    .line 453
    :cond_16
    :goto_11
    move-wide/from16 v20, v12

    .line 454
    .line 455
    goto :goto_13

    .line 456
    :cond_17
    :goto_12
    move-wide/from16 v20, v18

    .line 457
    .line 458
    :goto_13
    new-instance v5, Ln0/c0;

    .line 459
    .line 460
    move-object v9, v5

    .line 461
    invoke-virtual/range {p0 .. p0}, Lh0/l;->g()LV/z;

    .line 462
    .line 463
    .line 464
    move-result-object v26

    .line 465
    const/16 v22, 0x1

    .line 466
    .line 467
    const/16 v27, 0x0

    .line 468
    .line 469
    iget-wide v1, v1, Li0/j;->u:J

    .line 470
    .line 471
    move-wide v14, v1

    .line 472
    move-wide/from16 v16, v1

    .line 473
    .line 474
    const-wide/16 v18, 0x0

    .line 475
    .line 476
    const/16 v23, 0x0

    .line 477
    .line 478
    const/16 v24, 0x1

    .line 479
    .line 480
    move-wide/from16 v12, v28

    .line 481
    .line 482
    move-object/from16 v25, v6

    .line 483
    .line 484
    invoke-direct/range {v9 .. v27}, Ln0/c0;-><init>(JJJJJJZZZLf1/d;LV/z;LV/v;)V

    .line 485
    .line 486
    .line 487
    :goto_14
    invoke-virtual {v0, v5}, Ln0/a;->l(LV/T;)V

    .line 488
    .line 489
    .line 490
    return-void
.end method
