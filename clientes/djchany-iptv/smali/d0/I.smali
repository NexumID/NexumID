.class public final Ld0/I;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/Handler$Callback;
.implements Ln0/x;
.implements Ld0/b0;


# static fields
.field public static final c0:J


# instance fields
.field public final A:Ld0/i;

.field public final B:J

.field public final C:Le0/l;

.field public final D:Le0/e;

.field public final E:LY/u;

.field public F:Ld0/h0;

.field public G:Ld0/a0;

.field public H:Lb1/w;

.field public I:Z

.field public J:Z

.field public K:Z

.field public L:Z

.field public M:J

.field public N:Z

.field public O:I

.field public P:Z

.field public Q:Z

.field public R:Z

.field public S:Z

.field public T:I

.field public U:Ld0/H;

.field public V:J

.field public W:J

.field public X:I

.field public Y:Z

.field public Z:Ld0/n;

.field public a0:J

.field public b0:Ld0/r;

.field public final g:[Ld0/f;

.field public final h:Ljava/util/Set;

.field public final i:[Ld0/f;

.field public final j:[Z

.field public final k:Lq0/t;

.field public final l:Lq0/u;

.field public final m:Ld0/k;

.field public final n:Lr0/d;

.field public final o:LY/u;

.field public final p:LY/p;

.field public final q:Landroid/os/Looper;

.field public final r:LV/S;

.field public final s:LV/Q;

.field public final t:J

.field public final u:Ld0/l;

.field public final v:Ljava/util/ArrayList;

.field public final w:LY/s;

.field public final x:Ld0/w;

.field public final y:Ld0/P;

.field public final z:Ld0/Z;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    const-wide/16 v0, 0x2710

    .line 2
    .line 3
    invoke-static {v0, v1}, LY/x;->W(J)J

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    sput-wide v0, Ld0/I;->c0:J

    .line 8
    .line 9
    return-void
.end method

.method public constructor <init>([Ld0/f;Lq0/t;Lq0/u;Ld0/k;Lr0/d;IZLe0/e;Ld0/h0;Ld0/i;JLandroid/os/Looper;LY/s;Ld0/w;Le0/l;Ld0/r;)V
    .locals 13

    move-object v1, p0

    move-object v0, p1

    move-object v2, p2

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    move-object/from16 v5, p8

    move-object/from16 v6, p14

    move-object/from16 v7, p16

    move-object/from16 v8, p17

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object/from16 v9, p15

    .line 2
    iput-object v9, v1, Ld0/I;->x:Ld0/w;

    .line 3
    iput-object v0, v1, Ld0/I;->g:[Ld0/f;

    .line 4
    iput-object v2, v1, Ld0/I;->k:Lq0/t;

    move-object/from16 v9, p3

    .line 5
    iput-object v9, v1, Ld0/I;->l:Lq0/u;

    .line 6
    iput-object v3, v1, Ld0/I;->m:Ld0/k;

    .line 7
    iput-object v4, v1, Ld0/I;->n:Lr0/d;

    move/from16 v10, p6

    .line 8
    iput v10, v1, Ld0/I;->O:I

    move/from16 v10, p7

    .line 9
    iput-boolean v10, v1, Ld0/I;->P:Z

    move-object/from16 v10, p9

    .line 10
    iput-object v10, v1, Ld0/I;->F:Ld0/h0;

    move-object/from16 v10, p10

    .line 11
    iput-object v10, v1, Ld0/I;->A:Ld0/i;

    move-wide/from16 v10, p11

    .line 12
    iput-wide v10, v1, Ld0/I;->B:J

    const/4 v10, 0x0

    .line 13
    iput-boolean v10, v1, Ld0/I;->J:Z

    .line 14
    iput-object v6, v1, Ld0/I;->w:LY/s;

    .line 15
    iput-object v7, v1, Ld0/I;->C:Le0/l;

    .line 16
    iput-object v8, v1, Ld0/I;->b0:Ld0/r;

    .line 17
    iput-object v5, v1, Ld0/I;->D:Le0/e;

    const-wide v11, -0x7fffffffffffffffL    # -4.9E-324

    .line 18
    iput-wide v11, v1, Ld0/I;->a0:J

    .line 19
    iput-wide v11, v1, Ld0/I;->M:J

    .line 20
    iget-wide v11, v3, Ld0/k;->h:J

    .line 21
    iput-wide v11, v1, Ld0/I;->t:J

    .line 22
    sget-object v3, LV/T;->a:LV/P;

    .line 23
    invoke-static/range {p3 .. p3}, Ld0/a0;->i(Lq0/u;)Ld0/a0;

    move-result-object v3

    iput-object v3, v1, Ld0/I;->G:Ld0/a0;

    .line 24
    new-instance v9, Lb1/w;

    invoke-direct {v9, v3}, Lb1/w;-><init>(Ld0/a0;)V

    iput-object v9, v1, Ld0/I;->H:Lb1/w;

    .line 25
    array-length v3, v0

    new-array v3, v3, [Ld0/f;

    iput-object v3, v1, Ld0/I;->i:[Ld0/f;

    .line 26
    array-length v3, v0

    new-array v3, v3, [Z

    iput-object v3, v1, Ld0/I;->j:[Z

    .line 27
    move-object v3, v2

    check-cast v3, Lq0/p;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 28
    :goto_0
    array-length v9, v0

    if-ge v10, v9, :cond_0

    .line 29
    aget-object v9, v0, v10

    .line 30
    iput v10, v9, Ld0/f;->k:I

    .line 31
    iput-object v7, v9, Ld0/f;->l:Le0/l;

    .line 32
    iput-object v6, v9, Ld0/f;->m:LY/s;

    .line 33
    iget-object v11, v1, Ld0/I;->i:[Ld0/f;

    aput-object v9, v11, v10

    .line 34
    iget-object v9, v1, Ld0/I;->i:[Ld0/f;

    aget-object v9, v9, v10

    .line 35
    iget-object v11, v9, Ld0/f;->g:Ljava/lang/Object;

    monitor-enter v11

    .line 36
    :try_start_0
    iput-object v3, v9, Ld0/f;->w:Lq0/p;

    .line 37
    monitor-exit v11

    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v11
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 38
    :cond_0
    new-instance v0, Ld0/l;

    invoke-direct {v0, p0, v6}, Ld0/l;-><init>(Ld0/I;LY/s;)V

    iput-object v0, v1, Ld0/I;->u:Ld0/l;

    .line 39
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, v1, Ld0/I;->v:Ljava/util/ArrayList;

    .line 40
    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    .line 41
    invoke-static {v0}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v0

    .line 42
    iput-object v0, v1, Ld0/I;->h:Ljava/util/Set;

    .line 43
    new-instance v0, LV/S;

    invoke-direct {v0}, LV/S;-><init>()V

    iput-object v0, v1, Ld0/I;->r:LV/S;

    .line 44
    new-instance v0, LV/Q;

    invoke-direct {v0}, LV/Q;-><init>()V

    iput-object v0, v1, Ld0/I;->s:LV/Q;

    .line 45
    iput-object v1, v2, Lq0/t;->a:Ld0/I;

    .line 46
    iput-object v4, v2, Lq0/t;->b:Lr0/d;

    const/4 v0, 0x1

    .line 47
    iput-boolean v0, v1, Ld0/I;->Y:Z

    const/4 v0, 0x0

    move-object/from16 v2, p13

    .line 48
    invoke-virtual {v6, v2, v0}, LY/s;->a(Landroid/os/Looper;Landroid/os/Handler$Callback;)LY/u;

    move-result-object v0

    iput-object v0, v1, Ld0/I;->E:LY/u;

    .line 49
    new-instance v2, Ld0/P;

    new-instance v3, LA0/a;

    const/16 v4, 0xc

    invoke-direct {v3, v4, p0}, LA0/a;-><init>(ILjava/lang/Object;)V

    invoke-direct {v2, v5, v0, v3, v8}, Ld0/P;-><init>(Le0/e;LY/u;LA0/a;Ld0/r;)V

    iput-object v2, v1, Ld0/I;->y:Ld0/P;

    .line 50
    new-instance v2, Ld0/Z;

    invoke-direct {v2, p0, v5, v0, v7}, Ld0/Z;-><init>(Ld0/I;Le0/e;LY/u;Le0/l;)V

    iput-object v2, v1, Ld0/I;->z:Ld0/Z;

    .line 51
    new-instance v0, LY/p;

    .line 52
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 53
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, v0, LY/p;->d:Ljava/lang/Object;

    const/4 v2, 0x0

    .line 54
    iput-object v2, v0, LY/p;->b:Ljava/lang/Object;

    .line 55
    iput-object v2, v0, LY/p;->c:Ljava/lang/Object;

    const/4 v2, 0x0

    .line 56
    iput v2, v0, LY/p;->a:I

    .line 57
    iput-object v0, v1, Ld0/I;->p:LY/p;

    .line 58
    invoke-virtual {v0}, LY/p;->g()Landroid/os/Looper;

    move-result-object v0

    iput-object v0, v1, Ld0/I;->q:Landroid/os/Looper;

    .line 59
    invoke-virtual {v6, v0, p0}, LY/s;->a(Landroid/os/Looper;Landroid/os/Handler$Callback;)LY/u;

    move-result-object v0

    iput-object v0, v1, Ld0/I;->o:LY/u;

    return-void
.end method

.method public static K(LV/T;Ld0/H;ZIZLV/S;LV/Q;)Landroid/util/Pair;
    .locals 13

    .line 1
    move-object v7, p0

    .line 2
    move-object v0, p1

    .line 3
    move-object/from16 v8, p6

    .line 4
    .line 5
    iget-object v1, v0, Ld0/H;->a:LV/T;

    .line 6
    .line 7
    invoke-virtual {p0}, LV/T;->p()Z

    .line 8
    .line 9
    .line 10
    move-result v2

    .line 11
    const/4 v9, 0x0

    .line 12
    if-eqz v2, :cond_0

    .line 13
    .line 14
    return-object v9

    .line 15
    :cond_0
    invoke-virtual {v1}, LV/T;->p()Z

    .line 16
    .line 17
    .line 18
    move-result v2

    .line 19
    if-eqz v2, :cond_1

    .line 20
    .line 21
    move-object v10, v7

    .line 22
    goto :goto_0

    .line 23
    :cond_1
    move-object v10, v1

    .line 24
    :goto_0
    :try_start_0
    iget v4, v0, Ld0/H;->b:I

    .line 25
    .line 26
    iget-wide v5, v0, Ld0/H;->c:J

    .line 27
    .line 28
    move-object v1, v10

    .line 29
    move-object/from16 v2, p5

    .line 30
    .line 31
    move-object/from16 v3, p6

    .line 32
    .line 33
    invoke-virtual/range {v1 .. v6}, LV/T;->i(LV/S;LV/Q;IJ)Landroid/util/Pair;

    .line 34
    .line 35
    .line 36
    move-result-object v1
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 37
    invoke-virtual {p0, v10}, LV/T;->equals(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    move-result v2

    .line 41
    if-eqz v2, :cond_2

    .line 42
    .line 43
    return-object v1

    .line 44
    :cond_2
    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 45
    .line 46
    invoke-virtual {p0, v2}, LV/T;->b(Ljava/lang/Object;)I

    .line 47
    .line 48
    .line 49
    move-result v2

    .line 50
    const/4 v11, -0x1

    .line 51
    if-eq v2, v11, :cond_4

    .line 52
    .line 53
    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 54
    .line 55
    invoke-virtual {v10, v2, v8}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 56
    .line 57
    .line 58
    move-result-object v2

    .line 59
    iget-boolean v2, v2, LV/Q;->f:Z

    .line 60
    .line 61
    if-eqz v2, :cond_3

    .line 62
    .line 63
    iget v2, v8, LV/Q;->c:I

    .line 64
    .line 65
    const-wide/16 v3, 0x0

    .line 66
    .line 67
    move-object/from16 v12, p5

    .line 68
    .line 69
    invoke-virtual {v10, v2, v12, v3, v4}, LV/T;->m(ILV/S;J)LV/S;

    .line 70
    .line 71
    .line 72
    move-result-object v2

    .line 73
    iget v2, v2, LV/S;->n:I

    .line 74
    .line 75
    iget-object v3, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 76
    .line 77
    invoke-virtual {v10, v3}, LV/T;->b(Ljava/lang/Object;)I

    .line 78
    .line 79
    .line 80
    move-result v3

    .line 81
    if-ne v2, v3, :cond_3

    .line 82
    .line 83
    iget-object v1, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 84
    .line 85
    invoke-virtual {p0, v1, v8}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 86
    .line 87
    .line 88
    move-result-object v1

    .line 89
    iget v3, v1, LV/Q;->c:I

    .line 90
    .line 91
    iget-wide v4, v0, Ld0/H;->c:J

    .line 92
    .line 93
    move-object v0, p0

    .line 94
    move-object/from16 v1, p5

    .line 95
    .line 96
    move-object/from16 v2, p6

    .line 97
    .line 98
    invoke-virtual/range {v0 .. v5}, LV/T;->i(LV/S;LV/Q;IJ)Landroid/util/Pair;

    .line 99
    .line 100
    .line 101
    move-result-object v1

    .line 102
    :cond_3
    return-object v1

    .line 103
    :cond_4
    move-object/from16 v12, p5

    .line 104
    .line 105
    if-eqz p2, :cond_5

    .line 106
    .line 107
    iget-object v4, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 108
    .line 109
    move-object/from16 v0, p5

    .line 110
    .line 111
    move-object/from16 v1, p6

    .line 112
    .line 113
    move/from16 v2, p3

    .line 114
    .line 115
    move/from16 v3, p4

    .line 116
    .line 117
    move-object v5, v10

    .line 118
    move-object v6, p0

    .line 119
    invoke-static/range {v0 .. v6}, Ld0/I;->L(LV/S;LV/Q;IZLjava/lang/Object;LV/T;LV/T;)I

    .line 120
    .line 121
    .line 122
    move-result v3

    .line 123
    if-eq v3, v11, :cond_5

    .line 124
    .line 125
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    .line 126
    .line 127
    .line 128
    .line 129
    .line 130
    move-object v0, p0

    .line 131
    move-object/from16 v1, p5

    .line 132
    .line 133
    move-object/from16 v2, p6

    .line 134
    .line 135
    invoke-virtual/range {v0 .. v5}, LV/T;->i(LV/S;LV/Q;IJ)Landroid/util/Pair;

    .line 136
    .line 137
    .line 138
    move-result-object v0

    .line 139
    return-object v0

    .line 140
    :catch_0
    :cond_5
    return-object v9
.end method

.method public static L(LV/S;LV/Q;IZLjava/lang/Object;LV/T;LV/T;)I
    .locals 15

    .line 1
    move-object v6, p0

    .line 2
    move-object/from16 v7, p1

    .line 3
    .line 4
    move-object/from16 v0, p4

    .line 5
    .line 6
    move-object/from16 v8, p5

    .line 7
    .line 8
    move-object/from16 v9, p6

    .line 9
    .line 10
    invoke-virtual {v8, v0, v7}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    iget v1, v1, LV/Q;->c:I

    .line 15
    .line 16
    const-wide/16 v2, 0x0

    .line 17
    .line 18
    invoke-virtual {v8, v1, p0, v2, v3}, LV/T;->m(ILV/S;J)LV/S;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    iget-object v1, v1, LV/S;->a:Ljava/lang/Object;

    .line 23
    .line 24
    const/4 v10, 0x0

    .line 25
    const/4 v4, 0x0

    .line 26
    :goto_0
    invoke-virtual/range {p6 .. p6}, LV/T;->o()I

    .line 27
    .line 28
    .line 29
    move-result v5

    .line 30
    if-ge v4, v5, :cond_1

    .line 31
    .line 32
    invoke-virtual {v9, v4, p0, v2, v3}, LV/T;->m(ILV/S;J)LV/S;

    .line 33
    .line 34
    .line 35
    move-result-object v5

    .line 36
    iget-object v5, v5, LV/S;->a:Ljava/lang/Object;

    .line 37
    .line 38
    invoke-virtual {v5, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 39
    .line 40
    .line 41
    move-result v5

    .line 42
    if-eqz v5, :cond_0

    .line 43
    .line 44
    return v4

    .line 45
    :cond_0
    add-int/lit8 v4, v4, 0x1

    .line 46
    .line 47
    goto :goto_0

    .line 48
    :cond_1
    invoke-virtual {v8, v0}, LV/T;->b(Ljava/lang/Object;)I

    .line 49
    .line 50
    .line 51
    move-result v0

    .line 52
    invoke-virtual/range {p5 .. p5}, LV/T;->h()I

    .line 53
    .line 54
    .line 55
    move-result v11

    .line 56
    const/4 v12, -0x1

    .line 57
    move v1, v0

    .line 58
    const/4 v13, 0x0

    .line 59
    const/4 v14, -0x1

    .line 60
    :goto_1
    if-ge v13, v11, :cond_3

    .line 61
    .line 62
    if-ne v14, v12, :cond_3

    .line 63
    .line 64
    move-object/from16 v0, p5

    .line 65
    .line 66
    move-object/from16 v2, p1

    .line 67
    .line 68
    move-object v3, p0

    .line 69
    move/from16 v4, p2

    .line 70
    .line 71
    move/from16 v5, p3

    .line 72
    .line 73
    invoke-virtual/range {v0 .. v5}, LV/T;->d(ILV/Q;LV/S;IZ)I

    .line 74
    .line 75
    .line 76
    move-result v1

    .line 77
    if-ne v1, v12, :cond_2

    .line 78
    .line 79
    goto :goto_2

    .line 80
    :cond_2
    invoke-virtual {v8, v1}, LV/T;->l(I)Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object v0

    .line 84
    invoke-virtual {v9, v0}, LV/T;->b(Ljava/lang/Object;)I

    .line 85
    .line 86
    .line 87
    move-result v14

    .line 88
    add-int/lit8 v13, v13, 0x1

    .line 89
    .line 90
    goto :goto_1

    .line 91
    :cond_3
    :goto_2
    if-ne v14, v12, :cond_4

    .line 92
    .line 93
    goto :goto_3

    .line 94
    :cond_4
    invoke-virtual {v9, v14, v7, v10}, LV/T;->f(ILV/Q;Z)LV/Q;

    .line 95
    .line 96
    .line 97
    move-result-object v0

    .line 98
    iget v12, v0, LV/Q;->c:I

    .line 99
    .line 100
    :goto_3
    return v12
.end method

.method public static S(Ld0/f;J)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Ld0/f;->t:Z

    .line 3
    .line 4
    instance-of v0, p0, Lp0/e;

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    check-cast p0, Lp0/e;

    .line 9
    .line 10
    iget-boolean v0, p0, Ld0/f;->t:Z

    .line 11
    .line 12
    invoke-static {v0}, LY/l;->i(Z)V

    .line 13
    .line 14
    .line 15
    iput-wide p1, p0, Lp0/e;->P:J

    .line 16
    .line 17
    :cond_0
    return-void
.end method

.method public static q(Ld0/N;)Z
    .locals 6

    .line 1
    const/4 v0, 0x0

    .line 2
    if-eqz p0, :cond_4

    .line 3
    .line 4
    :try_start_0
    iget-object v1, p0, Ld0/N;->a:Ljava/lang/Object;

    .line 5
    .line 6
    iget-boolean v2, p0, Ld0/N;->e:Z

    .line 7
    .line 8
    if-nez v2, :cond_0

    .line 9
    .line 10
    invoke-interface {v1}, Ln0/y;->g()V

    .line 11
    .line 12
    .line 13
    goto :goto_1

    .line 14
    :cond_0
    iget-object v2, p0, Ld0/N;->c:[Ln0/Y;

    .line 15
    .line 16
    array-length v3, v2

    .line 17
    const/4 v4, 0x0

    .line 18
    :goto_0
    if-ge v4, v3, :cond_2

    .line 19
    .line 20
    aget-object v5, v2, v4

    .line 21
    .line 22
    if-eqz v5, :cond_1

    .line 23
    .line 24
    invoke-interface {v5}, Ln0/Y;->z()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 25
    .line 26
    .line 27
    :cond_1
    add-int/lit8 v4, v4, 0x1

    .line 28
    .line 29
    goto :goto_0

    .line 30
    :cond_2
    :goto_1
    iget-boolean p0, p0, Ld0/N;->e:Z

    .line 31
    .line 32
    if-nez p0, :cond_3

    .line 33
    .line 34
    const-wide/16 v1, 0x0

    .line 35
    .line 36
    goto :goto_2

    .line 37
    :cond_3
    invoke-interface {v1}, Ln0/a0;->p()J

    .line 38
    .line 39
    .line 40
    move-result-wide v1

    .line 41
    :goto_2
    const-wide/high16 v3, -0x8000000000000000L

    .line 42
    .line 43
    cmp-long p0, v1, v3

    .line 44
    .line 45
    if-eqz p0, :cond_4

    .line 46
    .line 47
    const/4 v0, 0x1

    .line 48
    :catch_0
    :cond_4
    return v0
.end method

.method public static r(Ld0/f;)Z
    .locals 0

    .line 1
    iget p0, p0, Ld0/f;->n:I

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    const/4 p0, 0x1

    .line 6
    goto :goto_0

    .line 7
    :cond_0
    const/4 p0, 0x0

    .line 8
    :goto_0
    return p0
.end method


# virtual methods
.method public final A()V
    .locals 10

    .line 1
    iget-object v0, p0, Ld0/I;->H:Lb1/w;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-virtual {v0, v1}, Lb1/w;->f(I)V

    .line 5
    .line 6
    .line 7
    const/4 v0, 0x0

    .line 8
    invoke-virtual {p0, v0, v0, v0, v1}, Ld0/I;->G(ZZZZ)V

    .line 9
    .line 10
    .line 11
    iget-object v2, p0, Ld0/I;->m:Ld0/k;

    .line 12
    .line 13
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 17
    .line 18
    .line 19
    move-result-object v3

    .line 20
    invoke-virtual {v3}, Ljava/lang/Thread;->getId()J

    .line 21
    .line 22
    .line 23
    move-result-wide v3

    .line 24
    iget-wide v5, v2, Ld0/k;->j:J

    .line 25
    .line 26
    const-wide/16 v7, -0x1

    .line 27
    .line 28
    cmp-long v9, v5, v7

    .line 29
    .line 30
    if-eqz v9, :cond_1

    .line 31
    .line 32
    cmp-long v7, v5, v3

    .line 33
    .line 34
    if-nez v7, :cond_0

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_0
    const/4 v5, 0x0

    .line 38
    goto :goto_1

    .line 39
    :cond_1
    :goto_0
    const/4 v5, 0x1

    .line 40
    :goto_1
    const-string v6, "Players that share the same LoadControl must share the same playback thread. See ExoPlayer.Builder.setPlaybackLooper(Looper)."

    .line 41
    .line 42
    invoke-static {v6, v5}, LY/l;->h(Ljava/lang/String;Z)V

    .line 43
    .line 44
    .line 45
    iput-wide v3, v2, Ld0/k;->j:J

    .line 46
    .line 47
    iget-object v3, v2, Ld0/k;->i:Ljava/util/HashMap;

    .line 48
    .line 49
    iget-object v4, p0, Ld0/I;->C:Le0/l;

    .line 50
    .line 51
    invoke-virtual {v3, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 52
    .line 53
    .line 54
    move-result v5

    .line 55
    if-nez v5, :cond_2

    .line 56
    .line 57
    new-instance v5, Ld0/j;

    .line 58
    .line 59
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 60
    .line 61
    .line 62
    invoke-virtual {v3, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    :cond_2
    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v3

    .line 69
    check-cast v3, Ld0/j;

    .line 70
    .line 71
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 72
    .line 73
    .line 74
    const/4 v4, -0x1

    .line 75
    iget v2, v2, Ld0/k;->f:I

    .line 76
    .line 77
    if-ne v2, v4, :cond_3

    .line 78
    .line 79
    const/high16 v2, 0xc80000

    .line 80
    .line 81
    :cond_3
    iput v2, v3, Ld0/j;->b:I

    .line 82
    .line 83
    iput-boolean v0, v3, Ld0/j;->a:Z

    .line 84
    .line 85
    iget-object v2, p0, Ld0/I;->G:Ld0/a0;

    .line 86
    .line 87
    iget-object v2, v2, Ld0/a0;->a:LV/T;

    .line 88
    .line 89
    invoke-virtual {v2}, LV/T;->p()Z

    .line 90
    .line 91
    .line 92
    move-result v2

    .line 93
    const/4 v3, 0x2

    .line 94
    if-eqz v2, :cond_4

    .line 95
    .line 96
    const/4 v2, 0x4

    .line 97
    goto :goto_2

    .line 98
    :cond_4
    const/4 v2, 0x2

    .line 99
    :goto_2
    invoke-virtual {p0, v2}, Ld0/I;->c0(I)V

    .line 100
    .line 101
    .line 102
    iget-object v2, p0, Ld0/I;->n:Lr0/d;

    .line 103
    .line 104
    check-cast v2, Lr0/h;

    .line 105
    .line 106
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 107
    .line 108
    .line 109
    iget-object v4, p0, Ld0/I;->z:Ld0/Z;

    .line 110
    .line 111
    iget-boolean v5, v4, Ld0/Z;->k:Z

    .line 112
    .line 113
    xor-int/2addr v5, v1

    .line 114
    invoke-static {v5}, LY/l;->i(Z)V

    .line 115
    .line 116
    .line 117
    iput-object v2, v4, Ld0/Z;->l:La0/z;

    .line 118
    .line 119
    :goto_3
    iget-object v2, v4, Ld0/Z;->b:Ljava/util/ArrayList;

    .line 120
    .line 121
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 122
    .line 123
    .line 124
    move-result v5

    .line 125
    if-ge v0, v5, :cond_5

    .line 126
    .line 127
    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 128
    .line 129
    .line 130
    move-result-object v2

    .line 131
    check-cast v2, Ld0/Y;

    .line 132
    .line 133
    invoke-virtual {v4, v2}, Ld0/Z;->e(Ld0/Y;)V

    .line 134
    .line 135
    .line 136
    iget-object v5, v4, Ld0/Z;->g:Ljava/util/HashSet;

    .line 137
    .line 138
    invoke-virtual {v5, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 139
    .line 140
    .line 141
    add-int/lit8 v0, v0, 0x1

    .line 142
    .line 143
    goto :goto_3

    .line 144
    :cond_5
    iput-boolean v1, v4, Ld0/Z;->k:Z

    .line 145
    .line 146
    iget-object v0, p0, Ld0/I;->o:LY/u;

    .line 147
    .line 148
    invoke-virtual {v0, v3}, LY/u;->e(I)Z

    .line 149
    .line 150
    .line 151
    return-void
.end method

.method public final declared-synchronized B()Z
    .locals 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Ld0/I;->I:Z

    .line 3
    .line 4
    if-nez v0, :cond_1

    .line 5
    .line 6
    iget-object v0, p0, Ld0/I;->q:Landroid/os/Looper;

    .line 7
    .line 8
    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    if-nez v0, :cond_0

    .line 17
    .line 18
    goto :goto_0

    .line 19
    :cond_0
    iget-object v0, p0, Ld0/I;->o:LY/u;

    .line 20
    .line 21
    const/4 v1, 0x7

    .line 22
    invoke-virtual {v0, v1}, LY/u;->e(I)Z

    .line 23
    .line 24
    .line 25
    new-instance v0, Ld0/o;

    .line 26
    .line 27
    const/4 v1, 0x3

    .line 28
    invoke-direct {v0, v1, p0}, Ld0/o;-><init>(ILjava/lang/Object;)V

    .line 29
    .line 30
    .line 31
    iget-wide v1, p0, Ld0/I;->B:J

    .line 32
    .line 33
    invoke-virtual {p0, v0, v1, v2}, Ld0/I;->o0(Ld0/o;J)V

    .line 34
    .line 35
    .line 36
    iget-boolean v0, p0, Ld0/I;->I:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 37
    .line 38
    monitor-exit p0

    .line 39
    return v0

    .line 40
    :catchall_0
    move-exception v0

    .line 41
    goto :goto_1

    .line 42
    :cond_1
    :goto_0
    monitor-exit p0

    .line 43
    const/4 v0, 0x1

    .line 44
    return v0

    .line 45
    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 46
    throw v0
.end method

.method public final C()V
    .locals 4

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x1

    .line 3
    :try_start_0
    invoke-virtual {p0, v1, v0, v1, v0}, Ld0/I;->G(ZZZZ)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Ld0/I;->D()V

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Ld0/I;->m:Ld0/k;

    .line 10
    .line 11
    iget-object v2, p0, Ld0/I;->C:Le0/l;

    .line 12
    .line 13
    iget-object v3, v0, Ld0/k;->i:Ljava/util/HashMap;

    .line 14
    .line 15
    invoke-virtual {v3, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    if-eqz v2, :cond_0

    .line 20
    .line 21
    invoke-virtual {v0}, Ld0/k;->d()V

    .line 22
    .line 23
    .line 24
    :cond_0
    iget-object v2, v0, Ld0/k;->i:Ljava/util/HashMap;

    .line 25
    .line 26
    invoke-virtual {v2}, Ljava/util/HashMap;->isEmpty()Z

    .line 27
    .line 28
    .line 29
    move-result v2

    .line 30
    if-eqz v2, :cond_1

    .line 31
    .line 32
    const-wide/16 v2, -0x1

    .line 33
    .line 34
    iput-wide v2, v0, Ld0/k;->j:J

    .line 35
    .line 36
    :cond_1
    invoke-virtual {p0, v1}, Ld0/I;->c0(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 37
    .line 38
    .line 39
    iget-object v0, p0, Ld0/I;->p:LY/p;

    .line 40
    .line 41
    invoke-virtual {v0}, LY/p;->h()V

    .line 42
    .line 43
    .line 44
    monitor-enter p0

    .line 45
    :try_start_1
    iput-boolean v1, p0, Ld0/I;->I:Z

    .line 46
    .line 47
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 48
    .line 49
    .line 50
    monitor-exit p0

    .line 51
    return-void

    .line 52
    :catchall_0
    move-exception v0

    .line 53
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 54
    throw v0

    .line 55
    :catchall_1
    move-exception v0

    .line 56
    iget-object v2, p0, Ld0/I;->p:LY/p;

    .line 57
    .line 58
    invoke-virtual {v2}, LY/p;->h()V

    .line 59
    .line 60
    .line 61
    monitor-enter p0

    .line 62
    :try_start_2
    iput-boolean v1, p0, Ld0/I;->I:Z

    .line 63
    .line 64
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 65
    .line 66
    .line 67
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 68
    throw v0

    .line 69
    :catchall_2
    move-exception v0

    .line 70
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 71
    throw v0
.end method

.method public final D()V
    .locals 5

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x0

    .line 3
    :goto_0
    iget-object v2, p0, Ld0/I;->g:[Ld0/f;

    .line 4
    .line 5
    array-length v2, v2

    .line 6
    if-ge v1, v2, :cond_1

    .line 7
    .line 8
    iget-object v2, p0, Ld0/I;->i:[Ld0/f;

    .line 9
    .line 10
    aget-object v2, v2, v1

    .line 11
    .line 12
    iget-object v3, v2, Ld0/f;->g:Ljava/lang/Object;

    .line 13
    .line 14
    monitor-enter v3

    .line 15
    const/4 v4, 0x0

    .line 16
    :try_start_0
    iput-object v4, v2, Ld0/f;->w:Lq0/p;

    .line 17
    .line 18
    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 19
    iget-object v2, p0, Ld0/I;->g:[Ld0/f;

    .line 20
    .line 21
    aget-object v2, v2, v1

    .line 22
    .line 23
    iget v3, v2, Ld0/f;->n:I

    .line 24
    .line 25
    if-nez v3, :cond_0

    .line 26
    .line 27
    const/4 v3, 0x1

    .line 28
    goto :goto_1

    .line 29
    :cond_0
    const/4 v3, 0x0

    .line 30
    :goto_1
    invoke-static {v3}, LY/l;->i(Z)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {v2}, Ld0/f;->p()V

    .line 34
    .line 35
    .line 36
    add-int/lit8 v1, v1, 0x1

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :catchall_0
    move-exception v0

    .line 40
    :try_start_1
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 41
    throw v0

    .line 42
    :cond_1
    return-void
.end method

.method public final E(IILn0/b0;)V
    .locals 4

    .line 1
    iget-object v0, p0, Ld0/I;->H:Lb1/w;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-virtual {v0, v1}, Lb1/w;->f(I)V

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Ld0/I;->z:Ld0/Z;

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    const/4 v2, 0x0

    .line 13
    if-ltz p1, :cond_0

    .line 14
    .line 15
    if-gt p1, p2, :cond_0

    .line 16
    .line 17
    iget-object v3, v0, Ld0/Z;->b:Ljava/util/ArrayList;

    .line 18
    .line 19
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 20
    .line 21
    .line 22
    move-result v3

    .line 23
    if-gt p2, v3, :cond_0

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    const/4 v1, 0x0

    .line 27
    :goto_0
    invoke-static {v1}, LY/l;->d(Z)V

    .line 28
    .line 29
    .line 30
    iput-object p3, v0, Ld0/Z;->j:Ln0/b0;

    .line 31
    .line 32
    invoke-virtual {v0, p1, p2}, Ld0/Z;->g(II)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0}, Ld0/Z;->b()LV/T;

    .line 36
    .line 37
    .line 38
    move-result-object p1

    .line 39
    invoke-virtual {p0, p1, v2}, Ld0/I;->l(LV/T;Z)V

    .line 40
    .line 41
    .line 42
    return-void
.end method

.method public final F()V
    .locals 19

    .line 1
    move-object/from16 v10, p0

    .line 2
    .line 3
    iget-object v0, v10, Ld0/I;->u:Ld0/l;

    .line 4
    .line 5
    invoke-virtual {v0}, Ld0/l;->a()LV/I;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    iget v0, v0, LV/I;->a:F

    .line 10
    .line 11
    iget-object v1, v10, Ld0/I;->y:Ld0/P;

    .line 12
    .line 13
    iget-object v2, v1, Ld0/P;->i:Ld0/N;

    .line 14
    .line 15
    iget-object v1, v1, Ld0/P;->j:Ld0/N;

    .line 16
    .line 17
    const/4 v3, 0x0

    .line 18
    move-object v4, v2

    .line 19
    const/4 v2, 0x1

    .line 20
    :goto_0
    if-eqz v4, :cond_e

    .line 21
    .line 22
    iget-boolean v5, v4, Ld0/N;->e:Z

    .line 23
    .line 24
    if-nez v5, :cond_0

    .line 25
    .line 26
    goto/16 :goto_9

    .line 27
    .line 28
    :cond_0
    iget-object v5, v10, Ld0/I;->G:Ld0/a0;

    .line 29
    .line 30
    iget-object v6, v5, Ld0/a0;->a:LV/T;

    .line 31
    .line 32
    iget-boolean v5, v5, Ld0/a0;->l:Z

    .line 33
    .line 34
    invoke-virtual {v4, v0, v6, v5}, Ld0/N;->j(FLV/T;Z)Lq0/u;

    .line 35
    .line 36
    .line 37
    move-result-object v5

    .line 38
    iget-object v6, v10, Ld0/I;->y:Ld0/P;

    .line 39
    .line 40
    iget-object v6, v6, Ld0/P;->i:Ld0/N;

    .line 41
    .line 42
    if-ne v4, v6, :cond_1

    .line 43
    .line 44
    move-object v13, v5

    .line 45
    goto :goto_1

    .line 46
    :cond_1
    move-object v13, v3

    .line 47
    :goto_1
    iget-object v3, v4, Ld0/N;->o:Lq0/u;

    .line 48
    .line 49
    const/4 v9, 0x0

    .line 50
    if-eqz v3, :cond_6

    .line 51
    .line 52
    iget-object v6, v3, Lq0/u;->c:[Lq0/r;

    .line 53
    .line 54
    array-length v6, v6

    .line 55
    iget-object v7, v5, Lq0/u;->c:[Lq0/r;

    .line 56
    .line 57
    array-length v8, v7

    .line 58
    if-eq v6, v8, :cond_2

    .line 59
    .line 60
    goto :goto_3

    .line 61
    :cond_2
    const/4 v6, 0x0

    .line 62
    :goto_2
    array-length v8, v7

    .line 63
    if-ge v6, v8, :cond_4

    .line 64
    .line 65
    invoke-virtual {v5, v3, v6}, Lq0/u;->a(Lq0/u;I)Z

    .line 66
    .line 67
    .line 68
    move-result v8

    .line 69
    if-nez v8, :cond_3

    .line 70
    .line 71
    goto :goto_3

    .line 72
    :cond_3
    add-int/lit8 v6, v6, 0x1

    .line 73
    .line 74
    goto :goto_2

    .line 75
    :cond_4
    if-ne v4, v1, :cond_5

    .line 76
    .line 77
    const/4 v2, 0x0

    .line 78
    :cond_5
    iget-object v4, v4, Ld0/N;->m:Ld0/N;

    .line 79
    .line 80
    move-object v3, v13

    .line 81
    goto :goto_0

    .line 82
    :cond_6
    :goto_3
    const/4 v8, 0x4

    .line 83
    if-eqz v2, :cond_d

    .line 84
    .line 85
    iget-object v0, v10, Ld0/I;->y:Ld0/P;

    .line 86
    .line 87
    iget-object v6, v0, Ld0/P;->i:Ld0/N;

    .line 88
    .line 89
    invoke-virtual {v0, v6}, Ld0/P;->l(Ld0/N;)Z

    .line 90
    .line 91
    .line 92
    move-result v16

    .line 93
    iget-object v0, v10, Ld0/I;->g:[Ld0/f;

    .line 94
    .line 95
    array-length v0, v0

    .line 96
    new-array v7, v0, [Z

    .line 97
    .line 98
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 99
    .line 100
    .line 101
    iget-object v0, v10, Ld0/I;->G:Ld0/a0;

    .line 102
    .line 103
    iget-wide v14, v0, Ld0/a0;->s:J

    .line 104
    .line 105
    move-object v12, v6

    .line 106
    move-object/from16 v17, v7

    .line 107
    .line 108
    invoke-virtual/range {v12 .. v17}, Ld0/N;->a(Lq0/u;JZ[Z)J

    .line 109
    .line 110
    .line 111
    move-result-wide v12

    .line 112
    iget-object v0, v10, Ld0/I;->G:Ld0/a0;

    .line 113
    .line 114
    iget v1, v0, Ld0/a0;->e:I

    .line 115
    .line 116
    if-eq v1, v8, :cond_7

    .line 117
    .line 118
    iget-wide v0, v0, Ld0/a0;->s:J

    .line 119
    .line 120
    cmp-long v2, v12, v0

    .line 121
    .line 122
    if-eqz v2, :cond_7

    .line 123
    .line 124
    const/4 v14, 0x1

    .line 125
    goto :goto_4

    .line 126
    :cond_7
    const/4 v14, 0x0

    .line 127
    :goto_4
    iget-object v0, v10, Ld0/I;->G:Ld0/a0;

    .line 128
    .line 129
    iget-object v1, v0, Ld0/a0;->b:Ln0/A;

    .line 130
    .line 131
    iget-wide v4, v0, Ld0/a0;->c:J

    .line 132
    .line 133
    iget-wide v2, v0, Ld0/a0;->d:J

    .line 134
    .line 135
    const/4 v15, 0x5

    .line 136
    move-object/from16 v0, p0

    .line 137
    .line 138
    move-wide/from16 v16, v2

    .line 139
    .line 140
    move-wide v2, v12

    .line 141
    move-object v11, v6

    .line 142
    move-object/from16 v18, v7

    .line 143
    .line 144
    move-wide/from16 v6, v16

    .line 145
    .line 146
    move v8, v14

    .line 147
    move v9, v15

    .line 148
    invoke-virtual/range {v0 .. v9}, Ld0/I;->p(Ln0/A;JJJZI)Ld0/a0;

    .line 149
    .line 150
    .line 151
    move-result-object v0

    .line 152
    iput-object v0, v10, Ld0/I;->G:Ld0/a0;

    .line 153
    .line 154
    if-eqz v14, :cond_8

    .line 155
    .line 156
    invoke-virtual {v10, v12, v13}, Ld0/I;->I(J)V

    .line 157
    .line 158
    .line 159
    :cond_8
    iget-object v0, v10, Ld0/I;->g:[Ld0/f;

    .line 160
    .line 161
    array-length v0, v0

    .line 162
    new-array v0, v0, [Z

    .line 163
    .line 164
    const/4 v9, 0x0

    .line 165
    :goto_5
    iget-object v1, v10, Ld0/I;->g:[Ld0/f;

    .line 166
    .line 167
    array-length v2, v1

    .line 168
    if-ge v9, v2, :cond_b

    .line 169
    .line 170
    aget-object v1, v1, v9

    .line 171
    .line 172
    invoke-static {v1}, Ld0/I;->r(Ld0/f;)Z

    .line 173
    .line 174
    .line 175
    move-result v2

    .line 176
    aput-boolean v2, v0, v9

    .line 177
    .line 178
    iget-object v3, v11, Ld0/N;->c:[Ln0/Y;

    .line 179
    .line 180
    aget-object v3, v3, v9

    .line 181
    .line 182
    if-eqz v2, :cond_9

    .line 183
    .line 184
    iget-object v2, v1, Ld0/f;->o:Ln0/Y;

    .line 185
    .line 186
    if-eq v3, v2, :cond_a

    .line 187
    .line 188
    invoke-virtual {v10, v9}, Ld0/I;->b(I)V

    .line 189
    .line 190
    .line 191
    :cond_9
    const/4 v4, 0x0

    .line 192
    goto :goto_6

    .line 193
    :cond_a
    aget-boolean v2, v18, v9

    .line 194
    .line 195
    if-eqz v2, :cond_9

    .line 196
    .line 197
    iget-wide v2, v10, Ld0/I;->V:J

    .line 198
    .line 199
    const/4 v4, 0x0

    .line 200
    iput-boolean v4, v1, Ld0/f;->t:Z

    .line 201
    .line 202
    iput-wide v2, v1, Ld0/f;->r:J

    .line 203
    .line 204
    iput-wide v2, v1, Ld0/f;->s:J

    .line 205
    .line 206
    invoke-virtual {v1, v2, v3, v4}, Ld0/f;->o(JZ)V

    .line 207
    .line 208
    .line 209
    :goto_6
    add-int/lit8 v9, v9, 0x1

    .line 210
    .line 211
    goto :goto_5

    .line 212
    :cond_b
    iget-wide v1, v10, Ld0/I;->V:J

    .line 213
    .line 214
    invoke-virtual {v10, v0, v1, v2}, Ld0/I;->e([ZJ)V

    .line 215
    .line 216
    .line 217
    :cond_c
    :goto_7
    const/4 v0, 0x1

    .line 218
    goto :goto_8

    .line 219
    :cond_d
    iget-object v0, v10, Ld0/I;->y:Ld0/P;

    .line 220
    .line 221
    invoke-virtual {v0, v4}, Ld0/P;->l(Ld0/N;)Z

    .line 222
    .line 223
    .line 224
    iget-boolean v0, v4, Ld0/N;->e:Z

    .line 225
    .line 226
    if-eqz v0, :cond_c

    .line 227
    .line 228
    iget-object v0, v4, Ld0/N;->g:Ld0/O;

    .line 229
    .line 230
    iget-wide v0, v0, Ld0/O;->b:J

    .line 231
    .line 232
    iget-wide v2, v10, Ld0/I;->V:J

    .line 233
    .line 234
    iget-wide v6, v4, Ld0/N;->p:J

    .line 235
    .line 236
    sub-long/2addr v2, v6

    .line 237
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    .line 238
    .line 239
    .line 240
    move-result-wide v6

    .line 241
    iget-object v0, v4, Ld0/N;->j:[Ld0/f;

    .line 242
    .line 243
    array-length v0, v0

    .line 244
    new-array v9, v0, [Z

    .line 245
    .line 246
    const/4 v8, 0x0

    .line 247
    invoke-virtual/range {v4 .. v9}, Ld0/N;->a(Lq0/u;JZ[Z)J

    .line 248
    .line 249
    .line 250
    goto :goto_7

    .line 251
    :goto_8
    invoke-virtual {v10, v0}, Ld0/I;->k(Z)V

    .line 252
    .line 253
    .line 254
    iget-object v0, v10, Ld0/I;->G:Ld0/a0;

    .line 255
    .line 256
    iget v0, v0, Ld0/a0;->e:I

    .line 257
    .line 258
    const/4 v1, 0x4

    .line 259
    if-eq v0, v1, :cond_e

    .line 260
    .line 261
    invoke-virtual/range {p0 .. p0}, Ld0/I;->t()V

    .line 262
    .line 263
    .line 264
    invoke-virtual/range {p0 .. p0}, Ld0/I;->l0()V

    .line 265
    .line 266
    .line 267
    iget-object v0, v10, Ld0/I;->o:LY/u;

    .line 268
    .line 269
    const/4 v1, 0x2

    .line 270
    invoke-virtual {v0, v1}, LY/u;->e(I)Z

    .line 271
    .line 272
    .line 273
    :cond_e
    :goto_9
    return-void
.end method

.method public final G(ZZZZ)V
    .locals 33

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    iget-object v0, v1, Ld0/I;->o:LY/u;

    .line 4
    .line 5
    const/4 v2, 0x2

    .line 6
    invoke-virtual {v0, v2}, LY/u;->d(I)V

    .line 7
    .line 8
    .line 9
    const/4 v2, 0x0

    .line 10
    iput-object v2, v1, Ld0/I;->Z:Ld0/n;

    .line 11
    .line 12
    const/4 v3, 0x0

    .line 13
    const/4 v4, 0x1

    .line 14
    invoke-virtual {v1, v3, v4}, Ld0/I;->n0(ZZ)V

    .line 15
    .line 16
    .line 17
    iget-object v0, v1, Ld0/I;->u:Ld0/l;

    .line 18
    .line 19
    iput-boolean v3, v0, Ld0/l;->l:Z

    .line 20
    .line 21
    iget-object v0, v0, Ld0/l;->g:Ld0/i0;

    .line 22
    .line 23
    iget-boolean v5, v0, Ld0/i0;->h:Z

    .line 24
    .line 25
    if-eqz v5, :cond_0

    .line 26
    .line 27
    invoke-virtual {v0}, Ld0/i0;->e()J

    .line 28
    .line 29
    .line 30
    move-result-wide v5

    .line 31
    invoke-virtual {v0, v5, v6}, Ld0/i0;->c(J)V

    .line 32
    .line 33
    .line 34
    iput-boolean v3, v0, Ld0/i0;->h:Z

    .line 35
    .line 36
    :cond_0
    const-wide v5, 0xe8d4a51000L

    .line 37
    .line 38
    .line 39
    .line 40
    .line 41
    iput-wide v5, v1, Ld0/I;->V:J

    .line 42
    .line 43
    const/4 v5, 0x0

    .line 44
    :goto_0
    iget-object v6, v1, Ld0/I;->g:[Ld0/f;

    .line 45
    .line 46
    array-length v0, v6

    .line 47
    const-string v7, "ExoPlayerImplInternal"

    .line 48
    .line 49
    if-ge v5, v0, :cond_1

    .line 50
    .line 51
    :try_start_0
    invoke-virtual {v1, v5}, Ld0/I;->b(I)V
    :try_end_0
    .catch Ld0/n; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 52
    .line 53
    .line 54
    goto :goto_2

    .line 55
    :catch_0
    move-exception v0

    .line 56
    goto :goto_1

    .line 57
    :catch_1
    move-exception v0

    .line 58
    :goto_1
    const-string v6, "Disable failed."

    .line 59
    .line 60
    invoke-static {v7, v6, v0}, LY/l;->o(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 61
    .line 62
    .line 63
    :goto_2
    add-int/2addr v5, v4

    .line 64
    goto :goto_0

    .line 65
    :cond_1
    if-eqz p1, :cond_3

    .line 66
    .line 67
    array-length v5, v6

    .line 68
    const/4 v8, 0x0

    .line 69
    :goto_3
    if-ge v8, v5, :cond_3

    .line 70
    .line 71
    aget-object v0, v6, v8

    .line 72
    .line 73
    iget-object v9, v1, Ld0/I;->h:Ljava/util/Set;

    .line 74
    .line 75
    invoke-interface {v9, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 76
    .line 77
    .line 78
    move-result v9

    .line 79
    if-eqz v9, :cond_2

    .line 80
    .line 81
    :try_start_1
    invoke-virtual {v0}, Ld0/f;->x()V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_2

    .line 82
    .line 83
    .line 84
    goto :goto_4

    .line 85
    :catch_2
    move-exception v0

    .line 86
    move-object v9, v0

    .line 87
    const-string v0, "Reset failed."

    .line 88
    .line 89
    invoke-static {v7, v0, v9}, LY/l;->o(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 90
    .line 91
    .line 92
    :cond_2
    :goto_4
    add-int/2addr v8, v4

    .line 93
    goto :goto_3

    .line 94
    :cond_3
    iput v3, v1, Ld0/I;->T:I

    .line 95
    .line 96
    iget-object v0, v1, Ld0/I;->G:Ld0/a0;

    .line 97
    .line 98
    iget-object v5, v0, Ld0/a0;->b:Ln0/A;

    .line 99
    .line 100
    iget-wide v6, v0, Ld0/a0;->s:J

    .line 101
    .line 102
    iget-object v0, v1, Ld0/I;->G:Ld0/a0;

    .line 103
    .line 104
    iget-object v0, v0, Ld0/a0;->b:Ln0/A;

    .line 105
    .line 106
    invoke-virtual {v0}, Ln0/A;->b()Z

    .line 107
    .line 108
    .line 109
    move-result v0

    .line 110
    if-nez v0, :cond_5

    .line 111
    .line 112
    iget-object v0, v1, Ld0/I;->G:Ld0/a0;

    .line 113
    .line 114
    iget-object v8, v1, Ld0/I;->s:LV/Q;

    .line 115
    .line 116
    iget-object v9, v0, Ld0/a0;->b:Ln0/A;

    .line 117
    .line 118
    iget-object v0, v0, Ld0/a0;->a:LV/T;

    .line 119
    .line 120
    invoke-virtual {v0}, LV/T;->p()Z

    .line 121
    .line 122
    .line 123
    move-result v10

    .line 124
    if-nez v10, :cond_5

    .line 125
    .line 126
    iget-object v9, v9, Ln0/A;->a:Ljava/lang/Object;

    .line 127
    .line 128
    invoke-virtual {v0, v9, v8}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 129
    .line 130
    .line 131
    move-result-object v0

    .line 132
    iget-boolean v0, v0, LV/Q;->f:Z

    .line 133
    .line 134
    if-eqz v0, :cond_4

    .line 135
    .line 136
    goto :goto_5

    .line 137
    :cond_4
    iget-object v0, v1, Ld0/I;->G:Ld0/a0;

    .line 138
    .line 139
    iget-wide v8, v0, Ld0/a0;->s:J

    .line 140
    .line 141
    goto :goto_6

    .line 142
    :cond_5
    :goto_5
    iget-object v0, v1, Ld0/I;->G:Ld0/a0;

    .line 143
    .line 144
    iget-wide v8, v0, Ld0/a0;->c:J

    .line 145
    .line 146
    :goto_6
    if-eqz p2, :cond_6

    .line 147
    .line 148
    iput-object v2, v1, Ld0/I;->U:Ld0/H;

    .line 149
    .line 150
    iget-object v0, v1, Ld0/I;->G:Ld0/a0;

    .line 151
    .line 152
    iget-object v0, v0, Ld0/a0;->a:LV/T;

    .line 153
    .line 154
    invoke-virtual {v1, v0}, Ld0/I;->g(LV/T;)Landroid/util/Pair;

    .line 155
    .line 156
    .line 157
    move-result-object v0

    .line 158
    iget-object v5, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 159
    .line 160
    check-cast v5, Ln0/A;

    .line 161
    .line 162
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 163
    .line 164
    check-cast v0, Ljava/lang/Long;

    .line 165
    .line 166
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    .line 167
    .line 168
    .line 169
    move-result-wide v6

    .line 170
    iget-object v0, v1, Ld0/I;->G:Ld0/a0;

    .line 171
    .line 172
    iget-object v0, v0, Ld0/a0;->b:Ln0/A;

    .line 173
    .line 174
    invoke-virtual {v5, v0}, Ln0/A;->equals(Ljava/lang/Object;)Z

    .line 175
    .line 176
    .line 177
    move-result v0

    .line 178
    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    .line 179
    .line 180
    .line 181
    .line 182
    .line 183
    if-nez v0, :cond_6

    .line 184
    .line 185
    move-wide/from16 v28, v6

    .line 186
    .line 187
    move-wide v9, v8

    .line 188
    const/4 v0, 0x1

    .line 189
    goto :goto_7

    .line 190
    :cond_6
    move-wide/from16 v28, v6

    .line 191
    .line 192
    move-wide v9, v8

    .line 193
    const/4 v0, 0x0

    .line 194
    :goto_7
    iget-object v6, v1, Ld0/I;->y:Ld0/P;

    .line 195
    .line 196
    invoke-virtual {v6}, Ld0/P;->b()V

    .line 197
    .line 198
    .line 199
    iput-boolean v3, v1, Ld0/I;->N:Z

    .line 200
    .line 201
    iget-object v6, v1, Ld0/I;->G:Ld0/a0;

    .line 202
    .line 203
    iget-object v6, v6, Ld0/a0;->a:LV/T;

    .line 204
    .line 205
    if-eqz p3, :cond_9

    .line 206
    .line 207
    instance-of v7, v6, Ld0/f0;

    .line 208
    .line 209
    if-eqz v7, :cond_9

    .line 210
    .line 211
    check-cast v6, Ld0/f0;

    .line 212
    .line 213
    iget-object v7, v1, Ld0/I;->z:Ld0/Z;

    .line 214
    .line 215
    iget-object v7, v7, Ld0/Z;->j:Ln0/b0;

    .line 216
    .line 217
    iget-object v8, v6, Ld0/f0;->h:[LV/T;

    .line 218
    .line 219
    array-length v11, v8

    .line 220
    new-array v11, v11, [LV/T;

    .line 221
    .line 222
    const/4 v12, 0x0

    .line 223
    :goto_8
    array-length v13, v8

    .line 224
    if-ge v12, v13, :cond_7

    .line 225
    .line 226
    new-instance v13, Ld0/e0;

    .line 227
    .line 228
    aget-object v14, v8, v12

    .line 229
    .line 230
    invoke-direct {v13, v14}, Ld0/e0;-><init>(LV/T;)V

    .line 231
    .line 232
    .line 233
    aput-object v13, v11, v12

    .line 234
    .line 235
    add-int/2addr v12, v4

    .line 236
    goto :goto_8

    .line 237
    :cond_7
    new-instance v8, Ld0/f0;

    .line 238
    .line 239
    iget-object v6, v6, Ld0/f0;->i:[Ljava/lang/Object;

    .line 240
    .line 241
    invoke-direct {v8, v11, v6, v7}, Ld0/f0;-><init>([LV/T;[Ljava/lang/Object;Ln0/b0;)V

    .line 242
    .line 243
    .line 244
    iget v6, v5, Ln0/A;->b:I

    .line 245
    .line 246
    const/4 v7, -0x1

    .line 247
    if-eq v6, v7, :cond_8

    .line 248
    .line 249
    iget-object v6, v5, Ln0/A;->a:Ljava/lang/Object;

    .line 250
    .line 251
    iget-object v7, v1, Ld0/I;->s:LV/Q;

    .line 252
    .line 253
    invoke-virtual {v8, v6, v7}, Ld0/f0;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 254
    .line 255
    .line 256
    iget-object v6, v1, Ld0/I;->s:LV/Q;

    .line 257
    .line 258
    iget v6, v6, LV/Q;->c:I

    .line 259
    .line 260
    iget-object v7, v1, Ld0/I;->r:LV/S;

    .line 261
    .line 262
    const-wide/16 v11, 0x0

    .line 263
    .line 264
    invoke-virtual {v8, v6, v7, v11, v12}, Ld0/f0;->m(ILV/S;J)LV/S;

    .line 265
    .line 266
    .line 267
    invoke-virtual {v7}, LV/S;->a()Z

    .line 268
    .line 269
    .line 270
    move-result v6

    .line 271
    if-eqz v6, :cond_8

    .line 272
    .line 273
    new-instance v6, Ln0/A;

    .line 274
    .line 275
    iget-object v7, v5, Ln0/A;->a:Ljava/lang/Object;

    .line 276
    .line 277
    iget-wide v11, v5, Ln0/A;->d:J

    .line 278
    .line 279
    invoke-direct {v6, v11, v12, v7}, Ln0/A;-><init>(JLjava/lang/Object;)V

    .line 280
    .line 281
    .line 282
    move-object/from16 v19, v6

    .line 283
    .line 284
    :goto_9
    move-object v7, v8

    .line 285
    goto :goto_a

    .line 286
    :cond_8
    move-object/from16 v19, v5

    .line 287
    .line 288
    goto :goto_9

    .line 289
    :cond_9
    move-object/from16 v19, v5

    .line 290
    .line 291
    move-object v7, v6

    .line 292
    :goto_a
    new-instance v5, Ld0/a0;

    .line 293
    .line 294
    iget-object v6, v1, Ld0/I;->G:Ld0/a0;

    .line 295
    .line 296
    iget v13, v6, Ld0/a0;->e:I

    .line 297
    .line 298
    if-eqz p4, :cond_a

    .line 299
    .line 300
    move-object v14, v2

    .line 301
    goto :goto_b

    .line 302
    :cond_a
    iget-object v8, v6, Ld0/a0;->f:Ld0/n;

    .line 303
    .line 304
    move-object v14, v8

    .line 305
    :goto_b
    if-eqz v0, :cond_b

    .line 306
    .line 307
    sget-object v8, Ln0/f0;->d:Ln0/f0;

    .line 308
    .line 309
    :goto_c
    move-object/from16 v16, v8

    .line 310
    .line 311
    goto :goto_d

    .line 312
    :cond_b
    iget-object v8, v6, Ld0/a0;->h:Ln0/f0;

    .line 313
    .line 314
    goto :goto_c

    .line 315
    :goto_d
    if-eqz v0, :cond_c

    .line 316
    .line 317
    iget-object v8, v1, Ld0/I;->l:Lq0/u;

    .line 318
    .line 319
    :goto_e
    move-object/from16 v17, v8

    .line 320
    .line 321
    goto :goto_f

    .line 322
    :cond_c
    iget-object v8, v6, Ld0/a0;->i:Lq0/u;

    .line 323
    .line 324
    goto :goto_e

    .line 325
    :goto_f
    if-eqz v0, :cond_d

    .line 326
    .line 327
    sget-object v0, LG1/G;->h:LG1/E;

    .line 328
    .line 329
    sget-object v0, LG1/Y;->k:LG1/Y;

    .line 330
    .line 331
    :goto_10
    move-object/from16 v18, v0

    .line 332
    .line 333
    goto :goto_11

    .line 334
    :cond_d
    iget-object v0, v6, Ld0/a0;->j:Ljava/util/List;

    .line 335
    .line 336
    goto :goto_10

    .line 337
    :goto_11
    iget-boolean v0, v6, Ld0/a0;->l:Z

    .line 338
    .line 339
    move/from16 v20, v0

    .line 340
    .line 341
    iget v0, v6, Ld0/a0;->m:I

    .line 342
    .line 343
    move/from16 v21, v0

    .line 344
    .line 345
    iget v0, v6, Ld0/a0;->n:I

    .line 346
    .line 347
    move/from16 v22, v0

    .line 348
    .line 349
    iget-object v0, v6, Ld0/a0;->o:LV/I;

    .line 350
    .line 351
    move-object/from16 v23, v0

    .line 352
    .line 353
    const/4 v15, 0x0

    .line 354
    const-wide/16 v26, 0x0

    .line 355
    .line 356
    const-wide/16 v30, 0x0

    .line 357
    .line 358
    const/16 v32, 0x0

    .line 359
    .line 360
    move-object v6, v5

    .line 361
    move-object/from16 v8, v19

    .line 362
    .line 363
    move-wide/from16 v11, v28

    .line 364
    .line 365
    move-wide/from16 v24, v28

    .line 366
    .line 367
    invoke-direct/range {v6 .. v32}, Ld0/a0;-><init>(LV/T;Ln0/A;JJILd0/n;ZLn0/f0;Lq0/u;Ljava/util/List;Ln0/A;ZIILV/I;JJJJZ)V

    .line 368
    .line 369
    .line 370
    iput-object v5, v1, Ld0/I;->G:Ld0/a0;

    .line 371
    .line 372
    if-eqz p3, :cond_11

    .line 373
    .line 374
    iget-object v0, v1, Ld0/I;->y:Ld0/P;

    .line 375
    .line 376
    iget-object v5, v0, Ld0/P;->p:Ljava/util/ArrayList;

    .line 377
    .line 378
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    .line 379
    .line 380
    .line 381
    move-result v5

    .line 382
    if-nez v5, :cond_f

    .line 383
    .line 384
    new-instance v5, Ljava/util/ArrayList;

    .line 385
    .line 386
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 387
    .line 388
    .line 389
    const/4 v6, 0x0

    .line 390
    :goto_12
    iget-object v7, v0, Ld0/P;->p:Ljava/util/ArrayList;

    .line 391
    .line 392
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    .line 393
    .line 394
    .line 395
    move-result v7

    .line 396
    if-ge v6, v7, :cond_e

    .line 397
    .line 398
    iget-object v7, v0, Ld0/P;->p:Ljava/util/ArrayList;

    .line 399
    .line 400
    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 401
    .line 402
    .line 403
    move-result-object v7

    .line 404
    check-cast v7, Ld0/N;

    .line 405
    .line 406
    invoke-virtual {v7}, Ld0/N;->i()V

    .line 407
    .line 408
    .line 409
    add-int/2addr v6, v4

    .line 410
    goto :goto_12

    .line 411
    :cond_e
    iput-object v5, v0, Ld0/P;->p:Ljava/util/ArrayList;

    .line 412
    .line 413
    iput-object v2, v0, Ld0/P;->l:Ld0/N;

    .line 414
    .line 415
    invoke-virtual {v0}, Ld0/P;->j()V

    .line 416
    .line 417
    .line 418
    :cond_f
    iget-object v2, v1, Ld0/I;->z:Ld0/Z;

    .line 419
    .line 420
    iget-object v4, v2, Ld0/Z;->f:Ljava/util/HashMap;

    .line 421
    .line 422
    invoke-virtual {v4}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 423
    .line 424
    .line 425
    move-result-object v0

    .line 426
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 427
    .line 428
    .line 429
    move-result-object v5

    .line 430
    :goto_13
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 431
    .line 432
    .line 433
    move-result v0

    .line 434
    if-eqz v0, :cond_10

    .line 435
    .line 436
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 437
    .line 438
    .line 439
    move-result-object v0

    .line 440
    move-object v6, v0

    .line 441
    check-cast v6, Ld0/X;

    .line 442
    .line 443
    :try_start_2
    iget-object v0, v6, Ld0/X;->a:Ln0/a;

    .line 444
    .line 445
    iget-object v7, v6, Ld0/X;->b:Ld0/S;

    .line 446
    .line 447
    invoke-virtual {v0, v7}, Ln0/a;->n(Ln0/B;)V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_3

    .line 448
    .line 449
    .line 450
    goto :goto_14

    .line 451
    :catch_3
    move-exception v0

    .line 452
    const-string v7, "MediaSourceList"

    .line 453
    .line 454
    const-string v8, "Failed to release child source."

    .line 455
    .line 456
    invoke-static {v7, v8, v0}, LY/l;->o(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 457
    .line 458
    .line 459
    :goto_14
    iget-object v0, v6, Ld0/X;->a:Ln0/a;

    .line 460
    .line 461
    iget-object v7, v6, Ld0/X;->c:Ld0/W;

    .line 462
    .line 463
    invoke-virtual {v0, v7}, Ln0/a;->q(Ln0/F;)V

    .line 464
    .line 465
    .line 466
    iget-object v0, v6, Ld0/X;->a:Ln0/a;

    .line 467
    .line 468
    invoke-virtual {v0, v7}, Ln0/a;->p(Lg0/e;)V

    .line 469
    .line 470
    .line 471
    goto :goto_13

    .line 472
    :cond_10
    invoke-virtual {v4}, Ljava/util/HashMap;->clear()V

    .line 473
    .line 474
    .line 475
    iget-object v0, v2, Ld0/Z;->g:Ljava/util/HashSet;

    .line 476
    .line 477
    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    .line 478
    .line 479
    .line 480
    iput-boolean v3, v2, Ld0/Z;->k:Z

    .line 481
    .line 482
    :cond_11
    return-void
.end method

.method public final H()V
    .locals 1

    .line 1
    iget-object v0, p0, Ld0/I;->y:Ld0/P;

    .line 2
    .line 3
    iget-object v0, v0, Ld0/P;->i:Ld0/N;

    .line 4
    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    iget-object v0, v0, Ld0/N;->g:Ld0/O;

    .line 8
    .line 9
    iget-boolean v0, v0, Ld0/O;->h:Z

    .line 10
    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    iget-boolean v0, p0, Ld0/I;->J:Z

    .line 14
    .line 15
    if-eqz v0, :cond_0

    .line 16
    .line 17
    const/4 v0, 0x1

    .line 18
    goto :goto_0

    .line 19
    :cond_0
    const/4 v0, 0x0

    .line 20
    :goto_0
    iput-boolean v0, p0, Ld0/I;->K:Z

    .line 21
    .line 22
    return-void
.end method

.method public final I(J)V
    .locals 6

    .line 1
    iget-object v0, p0, Ld0/I;->y:Ld0/P;

    .line 2
    .line 3
    iget-object v1, v0, Ld0/P;->i:Ld0/N;

    .line 4
    .line 5
    if-nez v1, :cond_0

    .line 6
    .line 7
    const-wide v1, 0xe8d4a51000L

    .line 8
    .line 9
    .line 10
    .line 11
    .line 12
    :goto_0
    add-long/2addr p1, v1

    .line 13
    goto :goto_1

    .line 14
    :cond_0
    iget-wide v1, v1, Ld0/N;->p:J

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :goto_1
    iput-wide p1, p0, Ld0/I;->V:J

    .line 18
    .line 19
    iget-object v1, p0, Ld0/I;->u:Ld0/l;

    .line 20
    .line 21
    iget-object v1, v1, Ld0/l;->g:Ld0/i0;

    .line 22
    .line 23
    invoke-virtual {v1, p1, p2}, Ld0/i0;->c(J)V

    .line 24
    .line 25
    .line 26
    iget-object p1, p0, Ld0/I;->g:[Ld0/f;

    .line 27
    .line 28
    array-length p2, p1

    .line 29
    const/4 v1, 0x0

    .line 30
    const/4 v2, 0x0

    .line 31
    :goto_2
    if-ge v2, p2, :cond_2

    .line 32
    .line 33
    aget-object v3, p1, v2

    .line 34
    .line 35
    invoke-static {v3}, Ld0/I;->r(Ld0/f;)Z

    .line 36
    .line 37
    .line 38
    move-result v4

    .line 39
    if-eqz v4, :cond_1

    .line 40
    .line 41
    iget-wide v4, p0, Ld0/I;->V:J

    .line 42
    .line 43
    iput-boolean v1, v3, Ld0/f;->t:Z

    .line 44
    .line 45
    iput-wide v4, v3, Ld0/f;->r:J

    .line 46
    .line 47
    iput-wide v4, v3, Ld0/f;->s:J

    .line 48
    .line 49
    invoke-virtual {v3, v4, v5, v1}, Ld0/f;->o(JZ)V

    .line 50
    .line 51
    .line 52
    :cond_1
    add-int/lit8 v2, v2, 0x1

    .line 53
    .line 54
    goto :goto_2

    .line 55
    :cond_2
    iget-object p1, v0, Ld0/P;->i:Ld0/N;

    .line 56
    .line 57
    :goto_3
    if-eqz p1, :cond_5

    .line 58
    .line 59
    iget-object p2, p1, Ld0/N;->o:Lq0/u;

    .line 60
    .line 61
    iget-object p2, p2, Lq0/u;->c:[Lq0/r;

    .line 62
    .line 63
    array-length v0, p2

    .line 64
    const/4 v2, 0x0

    .line 65
    :goto_4
    if-ge v2, v0, :cond_4

    .line 66
    .line 67
    aget-object v3, p2, v2

    .line 68
    .line 69
    if-eqz v3, :cond_3

    .line 70
    .line 71
    invoke-interface {v3}, Lq0/r;->p()V

    .line 72
    .line 73
    .line 74
    :cond_3
    add-int/lit8 v2, v2, 0x1

    .line 75
    .line 76
    goto :goto_4

    .line 77
    :cond_4
    iget-object p1, p1, Ld0/N;->m:Ld0/N;

    .line 78
    .line 79
    goto :goto_3

    .line 80
    :cond_5
    return-void
.end method

.method public final J(LV/T;LV/T;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, LV/T;->p()Z

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    invoke-virtual {p2}, LV/T;->p()Z

    .line 8
    .line 9
    .line 10
    move-result p1

    .line 11
    if-eqz p1, :cond_0

    .line 12
    .line 13
    return-void

    .line 14
    :cond_0
    iget-object p1, p0, Ld0/I;->v:Ljava/util/ArrayList;

    .line 15
    .line 16
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 17
    .line 18
    .line 19
    move-result p2

    .line 20
    add-int/lit8 p2, p2, -0x1

    .line 21
    .line 22
    if-gez p2, :cond_1

    .line 23
    .line 24
    invoke-static {p1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 25
    .line 26
    .line 27
    return-void

    .line 28
    :cond_1
    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    invoke-static {p1}, LR/y;->a(Ljava/lang/Object;)V

    .line 33
    .line 34
    .line 35
    const/4 p1, 0x0

    .line 36
    throw p1
.end method

.method public final M(J)V
    .locals 2

    .line 1
    iget-object v0, p0, Ld0/I;->G:Ld0/a0;

    .line 2
    .line 3
    iget v0, v0, Ld0/a0;->e:I

    .line 4
    .line 5
    const/4 v1, 0x3

    .line 6
    if-ne v0, v1, :cond_0

    .line 7
    .line 8
    invoke-virtual {p0}, Ld0/I;->d0()Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    if-nez v0, :cond_0

    .line 13
    .line 14
    const-wide/16 v0, 0x3e8

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    sget-wide v0, Ld0/I;->c0:J

    .line 18
    .line 19
    :goto_0
    add-long/2addr p1, v0

    .line 20
    iget-object v0, p0, Ld0/I;->o:LY/u;

    .line 21
    .line 22
    iget-object v0, v0, LY/u;->a:Landroid/os/Handler;

    .line 23
    .line 24
    const/4 v1, 0x2

    .line 25
    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->sendEmptyMessageAtTime(IJ)Z

    .line 26
    .line 27
    .line 28
    return-void
.end method

.method public final N(Z)V
    .locals 11

    .line 1
    iget-object v0, p0, Ld0/I;->y:Ld0/P;

    .line 2
    .line 3
    iget-object v0, v0, Ld0/P;->i:Ld0/N;

    .line 4
    .line 5
    iget-object v0, v0, Ld0/N;->g:Ld0/O;

    .line 6
    .line 7
    iget-object v0, v0, Ld0/O;->a:Ln0/A;

    .line 8
    .line 9
    iget-object v1, p0, Ld0/I;->G:Ld0/a0;

    .line 10
    .line 11
    iget-wide v3, v1, Ld0/a0;->s:J

    .line 12
    .line 13
    const/4 v5, 0x1

    .line 14
    const/4 v6, 0x0

    .line 15
    move-object v1, p0

    .line 16
    move-object v2, v0

    .line 17
    invoke-virtual/range {v1 .. v6}, Ld0/I;->P(Ln0/A;JZZ)J

    .line 18
    .line 19
    .line 20
    move-result-wide v3

    .line 21
    iget-object v1, p0, Ld0/I;->G:Ld0/a0;

    .line 22
    .line 23
    iget-wide v1, v1, Ld0/a0;->s:J

    .line 24
    .line 25
    cmp-long v5, v3, v1

    .line 26
    .line 27
    if-eqz v5, :cond_0

    .line 28
    .line 29
    iget-object v1, p0, Ld0/I;->G:Ld0/a0;

    .line 30
    .line 31
    iget-wide v5, v1, Ld0/a0;->c:J

    .line 32
    .line 33
    iget-wide v7, v1, Ld0/a0;->d:J

    .line 34
    .line 35
    const/4 v10, 0x5

    .line 36
    move-object v1, p0

    .line 37
    move-object v2, v0

    .line 38
    move v9, p1

    .line 39
    invoke-virtual/range {v1 .. v10}, Ld0/I;->p(Ln0/A;JJJZI)Ld0/a0;

    .line 40
    .line 41
    .line 42
    move-result-object p1

    .line 43
    iput-object p1, p0, Ld0/I;->G:Ld0/a0;

    .line 44
    .line 45
    :cond_0
    return-void
.end method

.method public final O(Ld0/H;)V
    .locals 18

    .line 1
    move-object/from16 v11, p0

    .line 2
    .line 3
    move-object/from16 v0, p1

    .line 4
    .line 5
    iget-object v1, v11, Ld0/I;->H:Lb1/w;

    .line 6
    .line 7
    const/4 v8, 0x1

    .line 8
    invoke-virtual {v1, v8}, Lb1/w;->f(I)V

    .line 9
    .line 10
    .line 11
    iget-object v1, v11, Ld0/I;->G:Ld0/a0;

    .line 12
    .line 13
    iget-object v1, v1, Ld0/a0;->a:LV/T;

    .line 14
    .line 15
    iget v4, v11, Ld0/I;->O:I

    .line 16
    .line 17
    iget-boolean v5, v11, Ld0/I;->P:Z

    .line 18
    .line 19
    iget-object v6, v11, Ld0/I;->r:LV/S;

    .line 20
    .line 21
    iget-object v7, v11, Ld0/I;->s:LV/Q;

    .line 22
    .line 23
    const/4 v3, 0x1

    .line 24
    move-object/from16 v2, p1

    .line 25
    .line 26
    invoke-static/range {v1 .. v7}, Ld0/I;->K(LV/T;Ld0/H;ZIZLV/S;LV/Q;)Landroid/util/Pair;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    const-wide/16 v2, 0x0

    .line 31
    .line 32
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    const/4 v7, 0x0

    .line 38
    if-nez v1, :cond_0

    .line 39
    .line 40
    iget-object v6, v11, Ld0/I;->G:Ld0/a0;

    .line 41
    .line 42
    iget-object v6, v6, Ld0/a0;->a:LV/T;

    .line 43
    .line 44
    invoke-virtual {v11, v6}, Ld0/I;->g(LV/T;)Landroid/util/Pair;

    .line 45
    .line 46
    .line 47
    move-result-object v6

    .line 48
    iget-object v9, v6, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 49
    .line 50
    check-cast v9, Ln0/A;

    .line 51
    .line 52
    iget-object v6, v6, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 53
    .line 54
    check-cast v6, Ljava/lang/Long;

    .line 55
    .line 56
    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    .line 57
    .line 58
    .line 59
    move-result-wide v12

    .line 60
    iget-object v6, v11, Ld0/I;->G:Ld0/a0;

    .line 61
    .line 62
    iget-object v6, v6, Ld0/a0;->a:LV/T;

    .line 63
    .line 64
    invoke-virtual {v6}, LV/T;->p()Z

    .line 65
    .line 66
    .line 67
    move-result v6

    .line 68
    xor-int/2addr v6, v8

    .line 69
    move v10, v6

    .line 70
    move-wide v14, v12

    .line 71
    move-wide v12, v4

    .line 72
    goto :goto_3

    .line 73
    :cond_0
    iget-object v6, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 74
    .line 75
    iget-object v9, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 76
    .line 77
    check-cast v9, Ljava/lang/Long;

    .line 78
    .line 79
    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    .line 80
    .line 81
    .line 82
    move-result-wide v12

    .line 83
    iget-wide v9, v0, Ld0/H;->c:J

    .line 84
    .line 85
    cmp-long v14, v9, v4

    .line 86
    .line 87
    if-nez v14, :cond_1

    .line 88
    .line 89
    move-wide v9, v4

    .line 90
    goto :goto_0

    .line 91
    :cond_1
    move-wide v9, v12

    .line 92
    :goto_0
    iget-object v14, v11, Ld0/I;->y:Ld0/P;

    .line 93
    .line 94
    iget-object v15, v11, Ld0/I;->G:Ld0/a0;

    .line 95
    .line 96
    iget-object v15, v15, Ld0/a0;->a:LV/T;

    .line 97
    .line 98
    invoke-virtual {v14, v15, v6, v12, v13}, Ld0/P;->n(LV/T;Ljava/lang/Object;J)Ln0/A;

    .line 99
    .line 100
    .line 101
    move-result-object v6

    .line 102
    invoke-virtual {v6}, Ln0/A;->b()Z

    .line 103
    .line 104
    .line 105
    move-result v14

    .line 106
    if-eqz v14, :cond_3

    .line 107
    .line 108
    iget-object v4, v11, Ld0/I;->G:Ld0/a0;

    .line 109
    .line 110
    iget-object v4, v4, Ld0/a0;->a:LV/T;

    .line 111
    .line 112
    iget-object v5, v6, Ln0/A;->a:Ljava/lang/Object;

    .line 113
    .line 114
    iget-object v12, v11, Ld0/I;->s:LV/Q;

    .line 115
    .line 116
    invoke-virtual {v4, v5, v12}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 117
    .line 118
    .line 119
    iget-object v4, v11, Ld0/I;->s:LV/Q;

    .line 120
    .line 121
    iget v5, v6, Ln0/A;->b:I

    .line 122
    .line 123
    invoke-virtual {v4, v5}, LV/Q;->e(I)I

    .line 124
    .line 125
    .line 126
    move-result v4

    .line 127
    iget v5, v6, Ln0/A;->c:I

    .line 128
    .line 129
    if-ne v4, v5, :cond_2

    .line 130
    .line 131
    iget-object v4, v11, Ld0/I;->s:LV/Q;

    .line 132
    .line 133
    iget-object v4, v4, LV/Q;->g:LV/b;

    .line 134
    .line 135
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 136
    .line 137
    .line 138
    :cond_2
    move-wide v14, v2

    .line 139
    move-wide v12, v9

    .line 140
    const/4 v10, 0x1

    .line 141
    :goto_1
    move-object v9, v6

    .line 142
    goto :goto_3

    .line 143
    :cond_3
    iget-wide v14, v0, Ld0/H;->c:J

    .line 144
    .line 145
    cmp-long v16, v14, v4

    .line 146
    .line 147
    if-nez v16, :cond_4

    .line 148
    .line 149
    const/4 v4, 0x1

    .line 150
    goto :goto_2

    .line 151
    :cond_4
    const/4 v4, 0x0

    .line 152
    :goto_2
    move-wide v14, v12

    .line 153
    move-wide v12, v9

    .line 154
    move v10, v4

    .line 155
    goto :goto_1

    .line 156
    :goto_3
    :try_start_0
    iget-object v4, v11, Ld0/I;->G:Ld0/a0;

    .line 157
    .line 158
    iget-object v4, v4, Ld0/a0;->a:LV/T;

    .line 159
    .line 160
    invoke-virtual {v4}, LV/T;->p()Z

    .line 161
    .line 162
    .line 163
    move-result v4

    .line 164
    if-eqz v4, :cond_5

    .line 165
    .line 166
    iput-object v0, v11, Ld0/I;->U:Ld0/H;

    .line 167
    .line 168
    goto :goto_4

    .line 169
    :catchall_0
    move-exception v0

    .line 170
    move-wide v7, v14

    .line 171
    goto/16 :goto_b

    .line 172
    .line 173
    :cond_5
    const/4 v0, 0x4

    .line 174
    if-nez v1, :cond_7

    .line 175
    .line 176
    iget-object v1, v11, Ld0/I;->G:Ld0/a0;

    .line 177
    .line 178
    iget v1, v1, Ld0/a0;->e:I

    .line 179
    .line 180
    if-eq v1, v8, :cond_6

    .line 181
    .line 182
    invoke-virtual {v11, v0}, Ld0/I;->c0(I)V

    .line 183
    .line 184
    .line 185
    :cond_6
    invoke-virtual {v11, v7, v8, v7, v8}, Ld0/I;->G(ZZZZ)V

    .line 186
    .line 187
    .line 188
    :goto_4
    move-wide v7, v14

    .line 189
    goto/16 :goto_a

    .line 190
    .line 191
    :cond_7
    iget-object v1, v11, Ld0/I;->G:Ld0/a0;

    .line 192
    .line 193
    iget-object v1, v1, Ld0/a0;->b:Ln0/A;

    .line 194
    .line 195
    invoke-virtual {v9, v1}, Ln0/A;->equals(Ljava/lang/Object;)Z

    .line 196
    .line 197
    .line 198
    move-result v1

    .line 199
    if-eqz v1, :cond_b

    .line 200
    .line 201
    iget-object v1, v11, Ld0/I;->y:Ld0/P;

    .line 202
    .line 203
    iget-object v1, v1, Ld0/P;->i:Ld0/N;

    .line 204
    .line 205
    if-eqz v1, :cond_8

    .line 206
    .line 207
    iget-boolean v4, v1, Ld0/N;->e:Z

    .line 208
    .line 209
    if-eqz v4, :cond_8

    .line 210
    .line 211
    cmp-long v4, v14, v2

    .line 212
    .line 213
    if-eqz v4, :cond_8

    .line 214
    .line 215
    iget-object v1, v1, Ld0/N;->a:Ljava/lang/Object;

    .line 216
    .line 217
    iget-object v2, v11, Ld0/I;->F:Ld0/h0;

    .line 218
    .line 219
    invoke-interface {v1, v14, v15, v2}, Ln0/y;->i(JLd0/h0;)J

    .line 220
    .line 221
    .line 222
    move-result-wide v1

    .line 223
    goto :goto_5

    .line 224
    :cond_8
    move-wide v1, v14

    .line 225
    :goto_5
    invoke-static {v1, v2}, LY/x;->W(J)J

    .line 226
    .line 227
    .line 228
    move-result-wide v3

    .line 229
    iget-object v5, v11, Ld0/I;->G:Ld0/a0;

    .line 230
    .line 231
    iget-wide v5, v5, Ld0/a0;->s:J

    .line 232
    .line 233
    invoke-static {v5, v6}, LY/x;->W(J)J

    .line 234
    .line 235
    .line 236
    move-result-wide v5

    .line 237
    cmp-long v16, v3, v5

    .line 238
    .line 239
    if-nez v16, :cond_a

    .line 240
    .line 241
    iget-object v3, v11, Ld0/I;->G:Ld0/a0;

    .line 242
    .line 243
    iget v4, v3, Ld0/a0;->e:I

    .line 244
    .line 245
    const/4 v5, 0x2

    .line 246
    if-eq v4, v5, :cond_9

    .line 247
    .line 248
    const/4 v5, 0x3

    .line 249
    if-ne v4, v5, :cond_a

    .line 250
    .line 251
    :cond_9
    iget-wide v7, v3, Ld0/a0;->s:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 252
    .line 253
    const/4 v0, 0x2

    .line 254
    move-object/from16 v1, p0

    .line 255
    .line 256
    move-object v2, v9

    .line 257
    move-wide v3, v7

    .line 258
    move-wide v5, v12

    .line 259
    move v9, v10

    .line 260
    move v10, v0

    .line 261
    invoke-virtual/range {v1 .. v10}, Ld0/I;->p(Ln0/A;JJJZI)Ld0/a0;

    .line 262
    .line 263
    .line 264
    move-result-object v0

    .line 265
    iput-object v0, v11, Ld0/I;->G:Ld0/a0;

    .line 266
    .line 267
    return-void

    .line 268
    :cond_a
    move-wide v3, v1

    .line 269
    goto :goto_6

    .line 270
    :cond_b
    move-wide v3, v14

    .line 271
    :goto_6
    :try_start_1
    iget-object v1, v11, Ld0/I;->G:Ld0/a0;

    .line 272
    .line 273
    iget v1, v1, Ld0/a0;->e:I

    .line 274
    .line 275
    if-ne v1, v0, :cond_c

    .line 276
    .line 277
    const/4 v6, 0x1

    .line 278
    goto :goto_7

    .line 279
    :cond_c
    const/4 v6, 0x0

    .line 280
    :goto_7
    iget-object v0, v11, Ld0/I;->y:Ld0/P;

    .line 281
    .line 282
    iget-object v1, v0, Ld0/P;->i:Ld0/N;

    .line 283
    .line 284
    iget-object v0, v0, Ld0/P;->j:Ld0/N;

    .line 285
    .line 286
    if-eq v1, v0, :cond_d

    .line 287
    .line 288
    const/4 v5, 0x1

    .line 289
    goto :goto_8

    .line 290
    :cond_d
    const/4 v5, 0x0

    .line 291
    :goto_8
    move-object/from16 v1, p0

    .line 292
    .line 293
    move-object v2, v9

    .line 294
    invoke-virtual/range {v1 .. v6}, Ld0/I;->P(Ln0/A;JZZ)J

    .line 295
    .line 296
    .line 297
    move-result-wide v16
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 298
    cmp-long v0, v14, v16

    .line 299
    .line 300
    if-eqz v0, :cond_e

    .line 301
    .line 302
    goto :goto_9

    .line 303
    :cond_e
    const/4 v8, 0x0

    .line 304
    :goto_9
    or-int/2addr v10, v8

    .line 305
    :try_start_2
    iget-object v0, v11, Ld0/I;->G:Ld0/a0;

    .line 306
    .line 307
    iget-object v4, v0, Ld0/a0;->a:LV/T;

    .line 308
    .line 309
    iget-object v5, v0, Ld0/a0;->b:Ln0/A;

    .line 310
    .line 311
    const/4 v8, 0x1

    .line 312
    move-object/from16 v1, p0

    .line 313
    .line 314
    move-object v2, v4

    .line 315
    move-object v3, v9

    .line 316
    move-wide v6, v12

    .line 317
    invoke-virtual/range {v1 .. v8}, Ld0/I;->m0(LV/T;Ln0/A;LV/T;Ln0/A;JZ)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 318
    .line 319
    .line 320
    move-wide/from16 v7, v16

    .line 321
    .line 322
    :goto_a
    const/4 v0, 0x2

    .line 323
    move-object/from16 v1, p0

    .line 324
    .line 325
    move-object v2, v9

    .line 326
    move-wide v3, v7

    .line 327
    move-wide v5, v12

    .line 328
    move v9, v10

    .line 329
    move v10, v0

    .line 330
    invoke-virtual/range {v1 .. v10}, Ld0/I;->p(Ln0/A;JJJZI)Ld0/a0;

    .line 331
    .line 332
    .line 333
    move-result-object v0

    .line 334
    iput-object v0, v11, Ld0/I;->G:Ld0/a0;

    .line 335
    .line 336
    return-void

    .line 337
    :catchall_1
    move-exception v0

    .line 338
    move-wide/from16 v7, v16

    .line 339
    .line 340
    :goto_b
    const/4 v14, 0x2

    .line 341
    move-object/from16 v1, p0

    .line 342
    .line 343
    move-object v2, v9

    .line 344
    move-wide v3, v7

    .line 345
    move-wide v5, v12

    .line 346
    move v9, v10

    .line 347
    move v10, v14

    .line 348
    invoke-virtual/range {v1 .. v10}, Ld0/I;->p(Ln0/A;JJJZI)Ld0/a0;

    .line 349
    .line 350
    .line 351
    move-result-object v1

    .line 352
    iput-object v1, v11, Ld0/I;->G:Ld0/a0;

    .line 353
    .line 354
    throw v0
.end method

.method public final P(Ln0/A;JZZ)J
    .locals 8

    .line 1
    invoke-virtual {p0}, Ld0/I;->h0()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    const/4 v1, 0x1

    .line 6
    invoke-virtual {p0, v0, v1}, Ld0/I;->n0(ZZ)V

    .line 7
    .line 8
    .line 9
    const/4 v1, 0x2

    .line 10
    if-nez p5, :cond_0

    .line 11
    .line 12
    iget-object p5, p0, Ld0/I;->G:Ld0/a0;

    .line 13
    .line 14
    iget p5, p5, Ld0/a0;->e:I

    .line 15
    .line 16
    const/4 v2, 0x3

    .line 17
    if-ne p5, v2, :cond_1

    .line 18
    .line 19
    :cond_0
    invoke-virtual {p0, v1}, Ld0/I;->c0(I)V

    .line 20
    .line 21
    .line 22
    :cond_1
    iget-object p5, p0, Ld0/I;->y:Ld0/P;

    .line 23
    .line 24
    iget-object v2, p5, Ld0/P;->i:Ld0/N;

    .line 25
    .line 26
    move-object v3, v2

    .line 27
    :goto_0
    if-eqz v3, :cond_3

    .line 28
    .line 29
    iget-object v4, v3, Ld0/N;->g:Ld0/O;

    .line 30
    .line 31
    iget-object v4, v4, Ld0/O;->a:Ln0/A;

    .line 32
    .line 33
    invoke-virtual {p1, v4}, Ln0/A;->equals(Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    move-result v4

    .line 37
    if-eqz v4, :cond_2

    .line 38
    .line 39
    goto :goto_1

    .line 40
    :cond_2
    iget-object v3, v3, Ld0/N;->m:Ld0/N;

    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_3
    :goto_1
    if-nez p4, :cond_4

    .line 44
    .line 45
    if-ne v2, v3, :cond_4

    .line 46
    .line 47
    if-eqz v3, :cond_7

    .line 48
    .line 49
    iget-wide v4, v3, Ld0/N;->p:J

    .line 50
    .line 51
    add-long/2addr v4, p2

    .line 52
    const-wide/16 v6, 0x0

    .line 53
    .line 54
    cmp-long p1, v4, v6

    .line 55
    .line 56
    if-gez p1, :cond_7

    .line 57
    .line 58
    :cond_4
    const/4 p1, 0x0

    .line 59
    :goto_2
    iget-object p4, p0, Ld0/I;->g:[Ld0/f;

    .line 60
    .line 61
    array-length v2, p4

    .line 62
    if-ge p1, v2, :cond_5

    .line 63
    .line 64
    invoke-virtual {p0, p1}, Ld0/I;->b(I)V

    .line 65
    .line 66
    .line 67
    add-int/lit8 p1, p1, 0x1

    .line 68
    .line 69
    goto :goto_2

    .line 70
    :cond_5
    if-eqz v3, :cond_7

    .line 71
    .line 72
    :goto_3
    iget-object p1, p5, Ld0/P;->i:Ld0/N;

    .line 73
    .line 74
    if-eq p1, v3, :cond_6

    .line 75
    .line 76
    invoke-virtual {p5}, Ld0/P;->a()Ld0/N;

    .line 77
    .line 78
    .line 79
    goto :goto_3

    .line 80
    :cond_6
    invoke-virtual {p5, v3}, Ld0/P;->l(Ld0/N;)Z

    .line 81
    .line 82
    .line 83
    const-wide v4, 0xe8d4a51000L

    .line 84
    .line 85
    .line 86
    .line 87
    .line 88
    iput-wide v4, v3, Ld0/N;->p:J

    .line 89
    .line 90
    array-length p1, p4

    .line 91
    new-array p1, p1, [Z

    .line 92
    .line 93
    iget-object p4, p5, Ld0/P;->j:Ld0/N;

    .line 94
    .line 95
    invoke-virtual {p4}, Ld0/N;->e()J

    .line 96
    .line 97
    .line 98
    move-result-wide v4

    .line 99
    invoke-virtual {p0, p1, v4, v5}, Ld0/I;->e([ZJ)V

    .line 100
    .line 101
    .line 102
    :cond_7
    if-eqz v3, :cond_a

    .line 103
    .line 104
    invoke-virtual {p5, v3}, Ld0/P;->l(Ld0/N;)Z

    .line 105
    .line 106
    .line 107
    iget-boolean p1, v3, Ld0/N;->e:Z

    .line 108
    .line 109
    if-nez p1, :cond_8

    .line 110
    .line 111
    iget-object p1, v3, Ld0/N;->g:Ld0/O;

    .line 112
    .line 113
    invoke-virtual {p1, p2, p3}, Ld0/O;->b(J)Ld0/O;

    .line 114
    .line 115
    .line 116
    move-result-object p1

    .line 117
    iput-object p1, v3, Ld0/N;->g:Ld0/O;

    .line 118
    .line 119
    goto :goto_4

    .line 120
    :cond_8
    iget-boolean p1, v3, Ld0/N;->f:Z

    .line 121
    .line 122
    if-eqz p1, :cond_9

    .line 123
    .line 124
    iget-object p1, v3, Ld0/N;->a:Ljava/lang/Object;

    .line 125
    .line 126
    invoke-interface {p1, p2, p3}, Ln0/y;->k(J)J

    .line 127
    .line 128
    .line 129
    move-result-wide p2

    .line 130
    iget-wide p4, p0, Ld0/I;->t:J

    .line 131
    .line 132
    sub-long p4, p2, p4

    .line 133
    .line 134
    invoke-interface {p1, p4, p5}, Ln0/y;->l(J)V

    .line 135
    .line 136
    .line 137
    :cond_9
    :goto_4
    invoke-virtual {p0, p2, p3}, Ld0/I;->I(J)V

    .line 138
    .line 139
    .line 140
    invoke-virtual {p0}, Ld0/I;->t()V

    .line 141
    .line 142
    .line 143
    goto :goto_5

    .line 144
    :cond_a
    invoke-virtual {p5}, Ld0/P;->b()V

    .line 145
    .line 146
    .line 147
    invoke-virtual {p0, p2, p3}, Ld0/I;->I(J)V

    .line 148
    .line 149
    .line 150
    :goto_5
    invoke-virtual {p0, v0}, Ld0/I;->k(Z)V

    .line 151
    .line 152
    .line 153
    iget-object p1, p0, Ld0/I;->o:LY/u;

    .line 154
    .line 155
    invoke-virtual {p1, v1}, LY/u;->e(I)Z

    .line 156
    .line 157
    .line 158
    return-wide p2
.end method

.method public final Q(Ld0/d0;)V
    .locals 5

    .line 1
    iget-object v0, p1, Ld0/d0;->f:Landroid/os/Looper;

    .line 2
    .line 3
    iget-object v1, p0, Ld0/I;->q:Landroid/os/Looper;

    .line 4
    .line 5
    iget-object v2, p0, Ld0/I;->o:LY/u;

    .line 6
    .line 7
    if-ne v0, v1, :cond_1

    .line 8
    .line 9
    monitor-enter p1

    .line 10
    monitor-exit p1

    .line 11
    const/4 v0, 0x1

    .line 12
    :try_start_0
    iget-object v1, p1, Ld0/d0;->a:Ld0/c0;

    .line 13
    .line 14
    iget v3, p1, Ld0/d0;->d:I

    .line 15
    .line 16
    iget-object v4, p1, Ld0/d0;->e:Ljava/lang/Object;

    .line 17
    .line 18
    invoke-interface {v1, v3, v4}, Ld0/c0;->c(ILjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 19
    .line 20
    .line 21
    invoke-virtual {p1, v0}, Ld0/d0;->b(Z)V

    .line 22
    .line 23
    .line 24
    iget-object p1, p0, Ld0/I;->G:Ld0/a0;

    .line 25
    .line 26
    iget p1, p1, Ld0/a0;->e:I

    .line 27
    .line 28
    const/4 v0, 0x3

    .line 29
    const/4 v1, 0x2

    .line 30
    if-eq p1, v0, :cond_0

    .line 31
    .line 32
    if-ne p1, v1, :cond_2

    .line 33
    .line 34
    :cond_0
    invoke-virtual {v2, v1}, LY/u;->e(I)Z

    .line 35
    .line 36
    .line 37
    goto :goto_0

    .line 38
    :catchall_0
    move-exception v1

    .line 39
    invoke-virtual {p1, v0}, Ld0/d0;->b(Z)V

    .line 40
    .line 41
    .line 42
    throw v1

    .line 43
    :cond_1
    const/16 v0, 0xf

    .line 44
    .line 45
    invoke-virtual {v2, v0, p1}, LY/u;->a(ILjava/lang/Object;)LY/t;

    .line 46
    .line 47
    .line 48
    move-result-object p1

    .line 49
    invoke-virtual {p1}, LY/t;->b()V

    .line 50
    .line 51
    .line 52
    :cond_2
    :goto_0
    return-void
.end method

.method public final R(Ld0/d0;)V
    .locals 3

    .line 1
    iget-object v0, p1, Ld0/d0;->f:Landroid/os/Looper;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-virtual {v1}, Ljava/lang/Thread;->isAlive()Z

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    if-nez v1, :cond_0

    .line 12
    .line 13
    const-string v0, "TAG"

    .line 14
    .line 15
    const-string v1, "Trying to send message on a dead thread."

    .line 16
    .line 17
    invoke-static {v0, v1}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    const/4 v0, 0x0

    .line 21
    invoke-virtual {p1, v0}, Ld0/d0;->b(Z)V

    .line 22
    .line 23
    .line 24
    return-void

    .line 25
    :cond_0
    const/4 v1, 0x0

    .line 26
    iget-object v2, p0, Ld0/I;->w:LY/s;

    .line 27
    .line 28
    invoke-virtual {v2, v0, v1}, LY/s;->a(Landroid/os/Looper;Landroid/os/Handler$Callback;)LY/u;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    new-instance v1, LY/m;

    .line 33
    .line 34
    const/4 v2, 0x3

    .line 35
    invoke-direct {v1, p0, v2, p1}, LY/m;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {v0, v1}, LY/u;->c(Ljava/lang/Runnable;)Z

    .line 39
    .line 40
    .line 41
    return-void
.end method

.method public final T(ZLjava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 4

    .line 1
    iget-boolean v0, p0, Ld0/I;->Q:Z

    .line 2
    .line 3
    if-eq v0, p1, :cond_1

    .line 4
    .line 5
    iput-boolean p1, p0, Ld0/I;->Q:Z

    .line 6
    .line 7
    if-nez p1, :cond_1

    .line 8
    .line 9
    iget-object p1, p0, Ld0/I;->g:[Ld0/f;

    .line 10
    .line 11
    array-length v0, p1

    .line 12
    const/4 v1, 0x0

    .line 13
    :goto_0
    if-ge v1, v0, :cond_1

    .line 14
    .line 15
    aget-object v2, p1, v1

    .line 16
    .line 17
    invoke-static {v2}, Ld0/I;->r(Ld0/f;)Z

    .line 18
    .line 19
    .line 20
    move-result v3

    .line 21
    if-nez v3, :cond_0

    .line 22
    .line 23
    iget-object v3, p0, Ld0/I;->h:Ljava/util/Set;

    .line 24
    .line 25
    invoke-interface {v3, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    move-result v3

    .line 29
    if-eqz v3, :cond_0

    .line 30
    .line 31
    invoke-virtual {v2}, Ld0/f;->x()V

    .line 32
    .line 33
    .line 34
    :cond_0
    add-int/lit8 v1, v1, 0x1

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_1
    if-eqz p2, :cond_2

    .line 38
    .line 39
    monitor-enter p0

    .line 40
    const/4 p1, 0x1

    .line 41
    :try_start_0
    invoke-virtual {p2, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 42
    .line 43
    .line 44
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 45
    .line 46
    .line 47
    monitor-exit p0

    .line 48
    goto :goto_1

    .line 49
    :catchall_0
    move-exception p1

    .line 50
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 51
    throw p1

    .line 52
    :cond_2
    :goto_1
    return-void
.end method

.method public final U(Ld0/F;)V
    .locals 7

    .line 1
    iget-object v0, p0, Ld0/I;->H:Lb1/w;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-virtual {v0, v1}, Lb1/w;->f(I)V

    .line 5
    .line 6
    .line 7
    iget v0, p1, Ld0/F;->c:I

    .line 8
    .line 9
    iget-object v1, p1, Ld0/F;->a:Ljava/util/ArrayList;

    .line 10
    .line 11
    const/4 v2, -0x1

    .line 12
    iget-object v3, p1, Ld0/F;->b:Ln0/b0;

    .line 13
    .line 14
    if-eq v0, v2, :cond_0

    .line 15
    .line 16
    new-instance v0, Ld0/H;

    .line 17
    .line 18
    new-instance v2, Ld0/f0;

    .line 19
    .line 20
    invoke-direct {v2, v1, v3}, Ld0/f0;-><init>(Ljava/util/ArrayList;Ln0/b0;)V

    .line 21
    .line 22
    .line 23
    iget v4, p1, Ld0/F;->c:I

    .line 24
    .line 25
    iget-wide v5, p1, Ld0/F;->d:J

    .line 26
    .line 27
    invoke-direct {v0, v2, v4, v5, v6}, Ld0/H;-><init>(LV/T;IJ)V

    .line 28
    .line 29
    .line 30
    iput-object v0, p0, Ld0/I;->U:Ld0/H;

    .line 31
    .line 32
    :cond_0
    iget-object p1, p0, Ld0/I;->z:Ld0/Z;

    .line 33
    .line 34
    iget-object v0, p1, Ld0/Z;->b:Ljava/util/ArrayList;

    .line 35
    .line 36
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 37
    .line 38
    .line 39
    move-result v2

    .line 40
    const/4 v4, 0x0

    .line 41
    invoke-virtual {p1, v4, v2}, Ld0/Z;->g(II)V

    .line 42
    .line 43
    .line 44
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 45
    .line 46
    .line 47
    move-result v0

    .line 48
    invoke-virtual {p1, v0, v1, v3}, Ld0/Z;->a(ILjava/util/ArrayList;Ln0/b0;)LV/T;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    invoke-virtual {p0, p1, v4}, Ld0/I;->l(LV/T;Z)V

    .line 53
    .line 54
    .line 55
    return-void
.end method

.method public final V(Z)V
    .locals 1

    .line 1
    iput-boolean p1, p0, Ld0/I;->J:Z

    .line 2
    .line 3
    invoke-virtual {p0}, Ld0/I;->H()V

    .line 4
    .line 5
    .line 6
    iget-boolean p1, p0, Ld0/I;->K:Z

    .line 7
    .line 8
    if-eqz p1, :cond_0

    .line 9
    .line 10
    iget-object p1, p0, Ld0/I;->y:Ld0/P;

    .line 11
    .line 12
    iget-object v0, p1, Ld0/P;->j:Ld0/N;

    .line 13
    .line 14
    iget-object p1, p1, Ld0/P;->i:Ld0/N;

    .line 15
    .line 16
    if-eq v0, p1, :cond_0

    .line 17
    .line 18
    const/4 p1, 0x1

    .line 19
    invoke-virtual {p0, p1}, Ld0/I;->N(Z)V

    .line 20
    .line 21
    .line 22
    const/4 p1, 0x0

    .line 23
    invoke-virtual {p0, p1}, Ld0/I;->k(Z)V

    .line 24
    .line 25
    .line 26
    :cond_0
    return-void
.end method

.method public final W(IIZZ)V
    .locals 3

    .line 1
    iget-object v0, p0, Ld0/I;->H:Lb1/w;

    .line 2
    .line 3
    invoke-virtual {v0, p4}, Lb1/w;->f(I)V

    .line 4
    .line 5
    .line 6
    iget-object p4, p0, Ld0/I;->G:Ld0/a0;

    .line 7
    .line 8
    invoke-virtual {p4, p2, p1, p3}, Ld0/a0;->d(IIZ)Ld0/a0;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    iput-object p1, p0, Ld0/I;->G:Ld0/a0;

    .line 13
    .line 14
    const/4 p1, 0x0

    .line 15
    invoke-virtual {p0, p1, p1}, Ld0/I;->n0(ZZ)V

    .line 16
    .line 17
    .line 18
    iget-object p2, p0, Ld0/I;->y:Ld0/P;

    .line 19
    .line 20
    iget-object p2, p2, Ld0/P;->i:Ld0/N;

    .line 21
    .line 22
    :goto_0
    if-eqz p2, :cond_2

    .line 23
    .line 24
    iget-object p4, p2, Ld0/N;->o:Lq0/u;

    .line 25
    .line 26
    iget-object p4, p4, Lq0/u;->c:[Lq0/r;

    .line 27
    .line 28
    array-length v0, p4

    .line 29
    const/4 v1, 0x0

    .line 30
    :goto_1
    if-ge v1, v0, :cond_1

    .line 31
    .line 32
    aget-object v2, p4, v1

    .line 33
    .line 34
    if-eqz v2, :cond_0

    .line 35
    .line 36
    invoke-interface {v2, p3}, Lq0/r;->d(Z)V

    .line 37
    .line 38
    .line 39
    :cond_0
    add-int/lit8 v1, v1, 0x1

    .line 40
    .line 41
    goto :goto_1

    .line 42
    :cond_1
    iget-object p2, p2, Ld0/N;->m:Ld0/N;

    .line 43
    .line 44
    goto :goto_0

    .line 45
    :cond_2
    invoke-virtual {p0}, Ld0/I;->d0()Z

    .line 46
    .line 47
    .line 48
    move-result p1

    .line 49
    if-nez p1, :cond_3

    .line 50
    .line 51
    invoke-virtual {p0}, Ld0/I;->h0()V

    .line 52
    .line 53
    .line 54
    invoke-virtual {p0}, Ld0/I;->l0()V

    .line 55
    .line 56
    .line 57
    goto :goto_2

    .line 58
    :cond_3
    iget-object p1, p0, Ld0/I;->G:Ld0/a0;

    .line 59
    .line 60
    iget p1, p1, Ld0/a0;->e:I

    .line 61
    .line 62
    const/4 p2, 0x3

    .line 63
    iget-object p3, p0, Ld0/I;->o:LY/u;

    .line 64
    .line 65
    const/4 p4, 0x2

    .line 66
    if-ne p1, p2, :cond_4

    .line 67
    .line 68
    iget-object p1, p0, Ld0/I;->u:Ld0/l;

    .line 69
    .line 70
    const/4 p2, 0x1

    .line 71
    iput-boolean p2, p1, Ld0/l;->l:Z

    .line 72
    .line 73
    iget-object p1, p1, Ld0/l;->g:Ld0/i0;

    .line 74
    .line 75
    invoke-virtual {p1}, Ld0/i0;->f()V

    .line 76
    .line 77
    .line 78
    invoke-virtual {p0}, Ld0/I;->f0()V

    .line 79
    .line 80
    .line 81
    invoke-virtual {p3, p4}, LY/u;->e(I)Z

    .line 82
    .line 83
    .line 84
    goto :goto_2

    .line 85
    :cond_4
    if-ne p1, p4, :cond_5

    .line 86
    .line 87
    invoke-virtual {p3, p4}, LY/u;->e(I)Z

    .line 88
    .line 89
    .line 90
    :cond_5
    :goto_2
    return-void
.end method

.method public final X(LV/I;)V
    .locals 2

    .line 1
    iget-object v0, p0, Ld0/I;->o:LY/u;

    .line 2
    .line 3
    const/16 v1, 0x10

    .line 4
    .line 5
    invoke-virtual {v0, v1}, LY/u;->d(I)V

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Ld0/I;->u:Ld0/l;

    .line 9
    .line 10
    invoke-virtual {v0, p1}, Ld0/l;->d(LV/I;)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0}, Ld0/l;->a()LV/I;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    iget v0, p1, LV/I;->a:F

    .line 18
    .line 19
    const/4 v1, 0x1

    .line 20
    invoke-virtual {p0, p1, v0, v1, v1}, Ld0/I;->n(LV/I;FZZ)V

    .line 21
    .line 22
    .line 23
    return-void
.end method

.method public final Y(Ld0/r;)V
    .locals 3

    .line 1
    iput-object p1, p0, Ld0/I;->b0:Ld0/r;

    .line 2
    .line 3
    iget-object v0, p0, Ld0/I;->G:Ld0/a0;

    .line 4
    .line 5
    iget-object v0, v0, Ld0/a0;->a:LV/T;

    .line 6
    .line 7
    iget-object v0, p0, Ld0/I;->y:Ld0/P;

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 13
    .line 14
    .line 15
    iget-object p1, v0, Ld0/P;->p:Ljava/util/ArrayList;

    .line 16
    .line 17
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 18
    .line 19
    .line 20
    move-result p1

    .line 21
    if-nez p1, :cond_1

    .line 22
    .line 23
    new-instance p1, Ljava/util/ArrayList;

    .line 24
    .line 25
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 26
    .line 27
    .line 28
    const/4 v1, 0x0

    .line 29
    :goto_0
    iget-object v2, v0, Ld0/P;->p:Ljava/util/ArrayList;

    .line 30
    .line 31
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 32
    .line 33
    .line 34
    move-result v2

    .line 35
    if-ge v1, v2, :cond_0

    .line 36
    .line 37
    iget-object v2, v0, Ld0/P;->p:Ljava/util/ArrayList;

    .line 38
    .line 39
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    move-result-object v2

    .line 43
    check-cast v2, Ld0/N;

    .line 44
    .line 45
    invoke-virtual {v2}, Ld0/N;->i()V

    .line 46
    .line 47
    .line 48
    add-int/lit8 v1, v1, 0x1

    .line 49
    .line 50
    goto :goto_0

    .line 51
    :cond_0
    iput-object p1, v0, Ld0/P;->p:Ljava/util/ArrayList;

    .line 52
    .line 53
    const/4 p1, 0x0

    .line 54
    iput-object p1, v0, Ld0/P;->l:Ld0/N;

    .line 55
    .line 56
    invoke-virtual {v0}, Ld0/P;->j()V

    .line 57
    .line 58
    .line 59
    :cond_1
    return-void
.end method

.method public final Z(I)V
    .locals 2

    .line 1
    iput p1, p0, Ld0/I;->O:I

    .line 2
    .line 3
    iget-object v0, p0, Ld0/I;->G:Ld0/a0;

    .line 4
    .line 5
    iget-object v0, v0, Ld0/a0;->a:LV/T;

    .line 6
    .line 7
    iget-object v1, p0, Ld0/I;->y:Ld0/P;

    .line 8
    .line 9
    iput p1, v1, Ld0/P;->g:I

    .line 10
    .line 11
    invoke-virtual {v1, v0}, Ld0/P;->p(LV/T;)Z

    .line 12
    .line 13
    .line 14
    move-result p1

    .line 15
    if-nez p1, :cond_0

    .line 16
    .line 17
    const/4 p1, 0x1

    .line 18
    invoke-virtual {p0, p1}, Ld0/I;->N(Z)V

    .line 19
    .line 20
    .line 21
    :cond_0
    const/4 p1, 0x0

    .line 22
    invoke-virtual {p0, p1}, Ld0/I;->k(Z)V

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public final a(Ld0/F;I)V
    .locals 2

    .line 1
    iget-object v0, p0, Ld0/I;->H:Lb1/w;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-virtual {v0, v1}, Lb1/w;->f(I)V

    .line 5
    .line 6
    .line 7
    const/4 v0, -0x1

    .line 8
    iget-object v1, p0, Ld0/I;->z:Ld0/Z;

    .line 9
    .line 10
    if-ne p2, v0, :cond_0

    .line 11
    .line 12
    iget-object p2, v1, Ld0/Z;->b:Ljava/util/ArrayList;

    .line 13
    .line 14
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    .line 15
    .line 16
    .line 17
    move-result p2

    .line 18
    :cond_0
    iget-object v0, p1, Ld0/F;->a:Ljava/util/ArrayList;

    .line 19
    .line 20
    iget-object p1, p1, Ld0/F;->b:Ln0/b0;

    .line 21
    .line 22
    invoke-virtual {v1, p2, v0, p1}, Ld0/Z;->a(ILjava/util/ArrayList;Ln0/b0;)LV/T;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    const/4 p2, 0x0

    .line 27
    invoke-virtual {p0, p1, p2}, Ld0/I;->l(LV/T;Z)V

    .line 28
    .line 29
    .line 30
    return-void
.end method

.method public final a0(Z)V
    .locals 2

    .line 1
    iput-boolean p1, p0, Ld0/I;->P:Z

    .line 2
    .line 3
    iget-object v0, p0, Ld0/I;->G:Ld0/a0;

    .line 4
    .line 5
    iget-object v0, v0, Ld0/a0;->a:LV/T;

    .line 6
    .line 7
    iget-object v1, p0, Ld0/I;->y:Ld0/P;

    .line 8
    .line 9
    iput-boolean p1, v1, Ld0/P;->h:Z

    .line 10
    .line 11
    invoke-virtual {v1, v0}, Ld0/P;->p(LV/T;)Z

    .line 12
    .line 13
    .line 14
    move-result p1

    .line 15
    if-nez p1, :cond_0

    .line 16
    .line 17
    const/4 p1, 0x1

    .line 18
    invoke-virtual {p0, p1}, Ld0/I;->N(Z)V

    .line 19
    .line 20
    .line 21
    :cond_0
    const/4 p1, 0x0

    .line 22
    invoke-virtual {p0, p1}, Ld0/I;->k(Z)V

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public final b(I)V
    .locals 5

    .line 1
    iget-object v0, p0, Ld0/I;->g:[Ld0/f;

    .line 2
    .line 3
    aget-object v0, v0, p1

    .line 4
    .line 5
    invoke-static {v0}, Ld0/I;->r(Ld0/f;)Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    if-nez v1, :cond_0

    .line 10
    .line 11
    return-void

    .line 12
    :cond_0
    const/4 v1, 0x0

    .line 13
    invoke-virtual {p0, p1, v1}, Ld0/I;->x(IZ)V

    .line 14
    .line 15
    .line 16
    iget-object p1, p0, Ld0/I;->u:Ld0/l;

    .line 17
    .line 18
    iget-object v2, p1, Ld0/l;->i:Ld0/f;

    .line 19
    .line 20
    const/4 v3, 0x1

    .line 21
    const/4 v4, 0x0

    .line 22
    if-ne v0, v2, :cond_1

    .line 23
    .line 24
    iput-object v4, p1, Ld0/l;->j:Ld0/M;

    .line 25
    .line 26
    iput-object v4, p1, Ld0/l;->i:Ld0/f;

    .line 27
    .line 28
    iput-boolean v3, p1, Ld0/l;->k:Z

    .line 29
    .line 30
    :cond_1
    iget p1, v0, Ld0/f;->n:I

    .line 31
    .line 32
    const/4 v2, 0x2

    .line 33
    if-ne p1, v2, :cond_3

    .line 34
    .line 35
    if-ne p1, v2, :cond_2

    .line 36
    .line 37
    const/4 p1, 0x1

    .line 38
    goto :goto_0

    .line 39
    :cond_2
    const/4 p1, 0x0

    .line 40
    :goto_0
    invoke-static {p1}, LY/l;->i(Z)V

    .line 41
    .line 42
    .line 43
    iput v3, v0, Ld0/f;->n:I

    .line 44
    .line 45
    invoke-virtual {v0}, Ld0/f;->s()V

    .line 46
    .line 47
    .line 48
    :cond_3
    iget p1, v0, Ld0/f;->n:I

    .line 49
    .line 50
    if-ne p1, v3, :cond_4

    .line 51
    .line 52
    const/4 p1, 0x1

    .line 53
    goto :goto_1

    .line 54
    :cond_4
    const/4 p1, 0x0

    .line 55
    :goto_1
    invoke-static {p1}, LY/l;->i(Z)V

    .line 56
    .line 57
    .line 58
    iget-object p1, v0, Ld0/f;->i:LB/c;

    .line 59
    .line 60
    invoke-virtual {p1}, LB/c;->F()V

    .line 61
    .line 62
    .line 63
    iput v1, v0, Ld0/f;->n:I

    .line 64
    .line 65
    iput-object v4, v0, Ld0/f;->o:Ln0/Y;

    .line 66
    .line 67
    iput-object v4, v0, Ld0/f;->p:[LV/o;

    .line 68
    .line 69
    iput-boolean v1, v0, Ld0/f;->t:Z

    .line 70
    .line 71
    invoke-virtual {v0}, Ld0/f;->m()V

    .line 72
    .line 73
    .line 74
    iget p1, p0, Ld0/I;->T:I

    .line 75
    .line 76
    sub-int/2addr p1, v3

    .line 77
    iput p1, p0, Ld0/I;->T:I

    .line 78
    .line 79
    return-void
.end method

.method public final b0(Ln0/b0;)V
    .locals 6

    .line 1
    iget-object v0, p0, Ld0/I;->H:Lb1/w;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-virtual {v0, v1}, Lb1/w;->f(I)V

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Ld0/I;->z:Ld0/Z;

    .line 8
    .line 9
    iget-object v1, v0, Ld0/Z;->b:Ljava/util/ArrayList;

    .line 10
    .line 11
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    iget-object v2, p1, Ln0/b0;->b:[I

    .line 16
    .line 17
    array-length v2, v2

    .line 18
    if-eq v2, v1, :cond_0

    .line 19
    .line 20
    new-instance v2, Ln0/b0;

    .line 21
    .line 22
    new-instance v3, Ljava/util/Random;

    .line 23
    .line 24
    iget-object p1, p1, Ln0/b0;->a:Ljava/util/Random;

    .line 25
    .line 26
    invoke-virtual {p1}, Ljava/util/Random;->nextLong()J

    .line 27
    .line 28
    .line 29
    move-result-wide v4

    .line 30
    invoke-direct {v3, v4, v5}, Ljava/util/Random;-><init>(J)V

    .line 31
    .line 32
    .line 33
    invoke-direct {v2, v3}, Ln0/b0;-><init>(Ljava/util/Random;)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {v2, v1}, Ln0/b0;->a(I)Ln0/b0;

    .line 37
    .line 38
    .line 39
    move-result-object p1

    .line 40
    :cond_0
    iput-object p1, v0, Ld0/Z;->j:Ln0/b0;

    .line 41
    .line 42
    invoke-virtual {v0}, Ld0/Z;->b()LV/T;

    .line 43
    .line 44
    .line 45
    move-result-object p1

    .line 46
    const/4 v0, 0x0

    .line 47
    invoke-virtual {p0, p1, v0}, Ld0/I;->l(LV/T;Z)V

    .line 48
    .line 49
    .line 50
    return-void
.end method

.method public final c()V
    .locals 61

    .line 1
    move-object/from16 v11, p0

    .line 2
    .line 3
    iget-object v0, v11, Ld0/I;->w:LY/s;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 9
    .line 10
    .line 11
    move-result-wide v12

    .line 12
    iget-object v0, v11, Ld0/I;->o:LY/u;

    .line 13
    .line 14
    const/4 v14, 0x2

    .line 15
    invoke-virtual {v0, v14}, LY/u;->d(I)V

    .line 16
    .line 17
    .line 18
    iget-object v0, v11, Ld0/I;->G:Ld0/a0;

    .line 19
    .line 20
    iget-object v0, v0, Ld0/a0;->a:LV/T;

    .line 21
    .line 22
    invoke-virtual {v0}, LV/T;->p()Z

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    .line 27
    .line 28
    .line 29
    .line 30
    .line 31
    const/4 v15, 0x0

    .line 32
    const/4 v6, 0x1

    .line 33
    if-nez v0, :cond_0

    .line 34
    .line 35
    iget-object v0, v11, Ld0/I;->z:Ld0/Z;

    .line 36
    .line 37
    iget-boolean v0, v0, Ld0/Z;->k:Z

    .line 38
    .line 39
    if-nez v0, :cond_1

    .line 40
    .line 41
    :cond_0
    const/4 v2, 0x3

    .line 42
    const/4 v14, 0x0

    .line 43
    goto/16 :goto_21

    .line 44
    .line 45
    :cond_1
    iget-object v0, v11, Ld0/I;->y:Ld0/P;

    .line 46
    .line 47
    iget-wide v1, v11, Ld0/I;->V:J

    .line 48
    .line 49
    iget-object v0, v0, Ld0/P;->k:Ld0/N;

    .line 50
    .line 51
    if-eqz v0, :cond_3

    .line 52
    .line 53
    iget-object v3, v0, Ld0/N;->m:Ld0/N;

    .line 54
    .line 55
    if-nez v3, :cond_2

    .line 56
    .line 57
    const/4 v3, 0x1

    .line 58
    goto :goto_0

    .line 59
    :cond_2
    const/4 v3, 0x0

    .line 60
    :goto_0
    invoke-static {v3}, LY/l;->i(Z)V

    .line 61
    .line 62
    .line 63
    iget-boolean v3, v0, Ld0/N;->e:Z

    .line 64
    .line 65
    if-eqz v3, :cond_3

    .line 66
    .line 67
    iget-object v3, v0, Ld0/N;->a:Ljava/lang/Object;

    .line 68
    .line 69
    iget-wide v4, v0, Ld0/N;->p:J

    .line 70
    .line 71
    sub-long/2addr v1, v4

    .line 72
    invoke-interface {v3, v1, v2}, Ln0/a0;->t(J)V

    .line 73
    .line 74
    .line 75
    :cond_3
    iget-object v0, v11, Ld0/I;->y:Ld0/P;

    .line 76
    .line 77
    iget-object v1, v0, Ld0/P;->k:Ld0/N;

    .line 78
    .line 79
    if-eqz v1, :cond_5

    .line 80
    .line 81
    iget-object v2, v1, Ld0/N;->g:Ld0/O;

    .line 82
    .line 83
    iget-boolean v2, v2, Ld0/O;->i:Z

    .line 84
    .line 85
    if-nez v2, :cond_4

    .line 86
    .line 87
    invoke-virtual {v1}, Ld0/N;->g()Z

    .line 88
    .line 89
    .line 90
    move-result v1

    .line 91
    if-eqz v1, :cond_4

    .line 92
    .line 93
    iget-object v1, v0, Ld0/P;->k:Ld0/N;

    .line 94
    .line 95
    iget-object v1, v1, Ld0/N;->g:Ld0/O;

    .line 96
    .line 97
    iget-wide v1, v1, Ld0/O;->e:J

    .line 98
    .line 99
    cmp-long v3, v1, v9

    .line 100
    .line 101
    if-eqz v3, :cond_4

    .line 102
    .line 103
    iget v0, v0, Ld0/P;->m:I

    .line 104
    .line 105
    const/16 v1, 0x64

    .line 106
    .line 107
    if-ge v0, v1, :cond_4

    .line 108
    .line 109
    goto :goto_1

    .line 110
    :cond_4
    const/4 v0, 0x0

    .line 111
    goto/16 :goto_9

    .line 112
    .line 113
    :cond_5
    :goto_1
    iget-object v0, v11, Ld0/I;->y:Ld0/P;

    .line 114
    .line 115
    iget-wide v1, v11, Ld0/I;->V:J

    .line 116
    .line 117
    iget-object v3, v11, Ld0/I;->G:Ld0/a0;

    .line 118
    .line 119
    iget-object v4, v0, Ld0/P;->k:Ld0/N;

    .line 120
    .line 121
    if-nez v4, :cond_6

    .line 122
    .line 123
    iget-object v1, v3, Ld0/a0;->a:LV/T;

    .line 124
    .line 125
    iget-object v2, v3, Ld0/a0;->b:Ln0/A;

    .line 126
    .line 127
    iget-wide v4, v3, Ld0/a0;->c:J

    .line 128
    .line 129
    iget-wide v7, v3, Ld0/a0;->s:J

    .line 130
    .line 131
    move-object/from16 v16, v0

    .line 132
    .line 133
    move-object/from16 v17, v1

    .line 134
    .line 135
    move-object/from16 v18, v2

    .line 136
    .line 137
    move-wide/from16 v19, v4

    .line 138
    .line 139
    move-wide/from16 v21, v7

    .line 140
    .line 141
    invoke-virtual/range {v16 .. v22}, Ld0/P;->d(LV/T;Ln0/A;JJ)Ld0/O;

    .line 142
    .line 143
    .line 144
    move-result-object v0

    .line 145
    goto :goto_2

    .line 146
    :cond_6
    iget-object v3, v3, Ld0/a0;->a:LV/T;

    .line 147
    .line 148
    invoke-virtual {v0, v3, v4, v1, v2}, Ld0/P;->c(LV/T;Ld0/N;J)Ld0/O;

    .line 149
    .line 150
    .line 151
    move-result-object v0

    .line 152
    :goto_2
    if-eqz v0, :cond_4

    .line 153
    .line 154
    iget-object v1, v11, Ld0/I;->y:Ld0/P;

    .line 155
    .line 156
    iget-object v2, v1, Ld0/P;->k:Ld0/N;

    .line 157
    .line 158
    if-nez v2, :cond_7

    .line 159
    .line 160
    const-wide v2, 0xe8d4a51000L

    .line 161
    .line 162
    .line 163
    .line 164
    .line 165
    goto :goto_3

    .line 166
    :cond_7
    iget-wide v3, v2, Ld0/N;->p:J

    .line 167
    .line 168
    iget-object v2, v2, Ld0/N;->g:Ld0/O;

    .line 169
    .line 170
    iget-wide v7, v2, Ld0/O;->e:J

    .line 171
    .line 172
    add-long/2addr v3, v7

    .line 173
    iget-wide v7, v0, Ld0/O;->b:J

    .line 174
    .line 175
    sub-long/2addr v3, v7

    .line 176
    move-wide v2, v3

    .line 177
    :goto_3
    const/4 v4, 0x0

    .line 178
    :goto_4
    iget-object v5, v1, Ld0/P;->p:Ljava/util/ArrayList;

    .line 179
    .line 180
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 181
    .line 182
    .line 183
    move-result v5

    .line 184
    if-ge v4, v5, :cond_a

    .line 185
    .line 186
    iget-object v5, v1, Ld0/P;->p:Ljava/util/ArrayList;

    .line 187
    .line 188
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 189
    .line 190
    .line 191
    move-result-object v5

    .line 192
    check-cast v5, Ld0/N;

    .line 193
    .line 194
    iget-object v5, v5, Ld0/N;->g:Ld0/O;

    .line 195
    .line 196
    iget-wide v7, v5, Ld0/O;->e:J

    .line 197
    .line 198
    cmp-long v16, v7, v9

    .line 199
    .line 200
    if-eqz v16, :cond_8

    .line 201
    .line 202
    iget-wide v9, v0, Ld0/O;->e:J

    .line 203
    .line 204
    cmp-long v18, v7, v9

    .line 205
    .line 206
    if-nez v18, :cond_9

    .line 207
    .line 208
    :cond_8
    iget-wide v7, v5, Ld0/O;->b:J

    .line 209
    .line 210
    iget-wide v9, v0, Ld0/O;->b:J

    .line 211
    .line 212
    cmp-long v18, v7, v9

    .line 213
    .line 214
    if-nez v18, :cond_9

    .line 215
    .line 216
    iget-object v5, v5, Ld0/O;->a:Ln0/A;

    .line 217
    .line 218
    iget-object v7, v0, Ld0/O;->a:Ln0/A;

    .line 219
    .line 220
    invoke-virtual {v5, v7}, Ln0/A;->equals(Ljava/lang/Object;)Z

    .line 221
    .line 222
    .line 223
    move-result v5

    .line 224
    if-eqz v5, :cond_9

    .line 225
    .line 226
    iget-object v5, v1, Ld0/P;->p:Ljava/util/ArrayList;

    .line 227
    .line 228
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 229
    .line 230
    .line 231
    move-result-object v4

    .line 232
    check-cast v4, Ld0/N;

    .line 233
    .line 234
    goto :goto_5

    .line 235
    :cond_9
    add-int/lit8 v4, v4, 0x1

    .line 236
    .line 237
    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    goto :goto_4

    .line 243
    :cond_a
    move-object v4, v15

    .line 244
    :goto_5
    if-nez v4, :cond_b

    .line 245
    .line 246
    iget-object v4, v1, Ld0/P;->e:LA0/a;

    .line 247
    .line 248
    new-instance v5, Ld0/N;

    .line 249
    .line 250
    iget-object v4, v4, LA0/a;->h:Ljava/lang/Object;

    .line 251
    .line 252
    check-cast v4, Ld0/I;

    .line 253
    .line 254
    iget-object v7, v4, Ld0/I;->m:Ld0/k;

    .line 255
    .line 256
    iget-object v7, v7, Ld0/k;->a:Lr0/e;

    .line 257
    .line 258
    iget-object v8, v4, Ld0/I;->b0:Ld0/r;

    .line 259
    .line 260
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 261
    .line 262
    .line 263
    iget-object v8, v4, Ld0/I;->z:Ld0/Z;

    .line 264
    .line 265
    iget-object v9, v4, Ld0/I;->l:Lq0/u;

    .line 266
    .line 267
    iget-object v10, v4, Ld0/I;->i:[Ld0/f;

    .line 268
    .line 269
    iget-object v4, v4, Ld0/I;->k:Lq0/t;

    .line 270
    .line 271
    move-object/from16 v25, v5

    .line 272
    .line 273
    move-object/from16 v26, v10

    .line 274
    .line 275
    move-wide/from16 v27, v2

    .line 276
    .line 277
    move-object/from16 v29, v4

    .line 278
    .line 279
    move-object/from16 v30, v7

    .line 280
    .line 281
    move-object/from16 v31, v8

    .line 282
    .line 283
    move-object/from16 v32, v0

    .line 284
    .line 285
    move-object/from16 v33, v9

    .line 286
    .line 287
    invoke-direct/range {v25 .. v33}, Ld0/N;-><init>([Ld0/f;JLq0/t;Lr0/e;Ld0/Z;Ld0/O;Lq0/u;)V

    .line 288
    .line 289
    .line 290
    move-object v4, v5

    .line 291
    goto :goto_6

    .line 292
    :cond_b
    iput-object v0, v4, Ld0/N;->g:Ld0/O;

    .line 293
    .line 294
    iput-wide v2, v4, Ld0/N;->p:J

    .line 295
    .line 296
    :goto_6
    iget-object v2, v1, Ld0/P;->k:Ld0/N;

    .line 297
    .line 298
    if-eqz v2, :cond_d

    .line 299
    .line 300
    iget-object v3, v2, Ld0/N;->m:Ld0/N;

    .line 301
    .line 302
    if-ne v4, v3, :cond_c

    .line 303
    .line 304
    goto :goto_7

    .line 305
    :cond_c
    invoke-virtual {v2}, Ld0/N;->b()V

    .line 306
    .line 307
    .line 308
    iput-object v4, v2, Ld0/N;->m:Ld0/N;

    .line 309
    .line 310
    invoke-virtual {v2}, Ld0/N;->c()V

    .line 311
    .line 312
    .line 313
    goto :goto_7

    .line 314
    :cond_d
    iput-object v4, v1, Ld0/P;->i:Ld0/N;

    .line 315
    .line 316
    iput-object v4, v1, Ld0/P;->j:Ld0/N;

    .line 317
    .line 318
    :goto_7
    iput-object v15, v1, Ld0/P;->n:Ljava/lang/Object;

    .line 319
    .line 320
    iput-object v4, v1, Ld0/P;->k:Ld0/N;

    .line 321
    .line 322
    iget v2, v1, Ld0/P;->m:I

    .line 323
    .line 324
    add-int/2addr v2, v6

    .line 325
    iput v2, v1, Ld0/P;->m:I

    .line 326
    .line 327
    invoke-virtual {v1}, Ld0/P;->k()V

    .line 328
    .line 329
    .line 330
    iget-boolean v1, v4, Ld0/N;->d:Z

    .line 331
    .line 332
    if-nez v1, :cond_e

    .line 333
    .line 334
    iget-wide v1, v0, Ld0/O;->b:J

    .line 335
    .line 336
    iput-boolean v6, v4, Ld0/N;->d:Z

    .line 337
    .line 338
    iget-object v3, v4, Ld0/N;->a:Ljava/lang/Object;

    .line 339
    .line 340
    invoke-interface {v3, v11, v1, v2}, Ln0/y;->n(Ln0/x;J)V

    .line 341
    .line 342
    .line 343
    goto :goto_8

    .line 344
    :cond_e
    iget-boolean v1, v4, Ld0/N;->e:Z

    .line 345
    .line 346
    if-eqz v1, :cond_f

    .line 347
    .line 348
    iget-object v1, v11, Ld0/I;->o:LY/u;

    .line 349
    .line 350
    iget-object v2, v4, Ld0/N;->a:Ljava/lang/Object;

    .line 351
    .line 352
    const/16 v3, 0x8

    .line 353
    .line 354
    invoke-virtual {v1, v3, v2}, LY/u;->a(ILjava/lang/Object;)LY/t;

    .line 355
    .line 356
    .line 357
    move-result-object v1

    .line 358
    invoke-virtual {v1}, LY/t;->b()V

    .line 359
    .line 360
    .line 361
    :cond_f
    :goto_8
    iget-object v1, v11, Ld0/I;->y:Ld0/P;

    .line 362
    .line 363
    iget-object v1, v1, Ld0/P;->i:Ld0/N;

    .line 364
    .line 365
    if-ne v1, v4, :cond_10

    .line 366
    .line 367
    iget-wide v0, v0, Ld0/O;->b:J

    .line 368
    .line 369
    invoke-virtual {v11, v0, v1}, Ld0/I;->I(J)V

    .line 370
    .line 371
    .line 372
    :cond_10
    const/4 v0, 0x0

    .line 373
    invoke-virtual {v11, v0}, Ld0/I;->k(Z)V

    .line 374
    .line 375
    .line 376
    :goto_9
    iget-boolean v1, v11, Ld0/I;->N:Z

    .line 377
    .line 378
    if-eqz v1, :cond_11

    .line 379
    .line 380
    iget-object v1, v11, Ld0/I;->y:Ld0/P;

    .line 381
    .line 382
    iget-object v1, v1, Ld0/P;->k:Ld0/N;

    .line 383
    .line 384
    invoke-static {v1}, Ld0/I;->q(Ld0/N;)Z

    .line 385
    .line 386
    .line 387
    move-result v1

    .line 388
    iput-boolean v1, v11, Ld0/I;->N:Z

    .line 389
    .line 390
    invoke-virtual/range {p0 .. p0}, Ld0/I;->i0()V

    .line 391
    .line 392
    .line 393
    goto :goto_a

    .line 394
    :cond_11
    invoke-virtual/range {p0 .. p0}, Ld0/I;->t()V

    .line 395
    .line 396
    .line 397
    :goto_a
    iget-object v9, v11, Ld0/I;->y:Ld0/P;

    .line 398
    .line 399
    iget-object v1, v9, Ld0/P;->j:Ld0/N;

    .line 400
    .line 401
    if-nez v1, :cond_14

    .line 402
    .line 403
    :cond_12
    :goto_b
    const/4 v14, 0x0

    .line 404
    :cond_13
    :goto_c
    const-wide v15, -0x7fffffffffffffffL    # -4.9E-324

    .line 405
    .line 406
    .line 407
    .line 408
    .line 409
    goto/16 :goto_15

    .line 410
    .line 411
    :cond_14
    iget-object v2, v1, Ld0/N;->m:Ld0/N;

    .line 412
    .line 413
    iget-object v10, v11, Ld0/I;->g:[Ld0/f;

    .line 414
    .line 415
    if-eqz v2, :cond_15

    .line 416
    .line 417
    iget-boolean v2, v11, Ld0/I;->K:Z

    .line 418
    .line 419
    if-eqz v2, :cond_16

    .line 420
    .line 421
    :cond_15
    const/4 v14, 0x0

    .line 422
    goto/16 :goto_11

    .line 423
    .line 424
    :cond_16
    iget-boolean v2, v1, Ld0/N;->e:Z

    .line 425
    .line 426
    if-nez v2, :cond_17

    .line 427
    .line 428
    goto :goto_b

    .line 429
    :cond_17
    const/4 v2, 0x0

    .line 430
    :goto_d
    array-length v3, v10

    .line 431
    if-ge v2, v3, :cond_19

    .line 432
    .line 433
    aget-object v3, v10, v2

    .line 434
    .line 435
    iget-object v4, v1, Ld0/N;->c:[Ln0/Y;

    .line 436
    .line 437
    aget-object v4, v4, v2

    .line 438
    .line 439
    iget-object v5, v3, Ld0/f;->o:Ln0/Y;

    .line 440
    .line 441
    if-ne v5, v4, :cond_12

    .line 442
    .line 443
    if-eqz v4, :cond_18

    .line 444
    .line 445
    invoke-virtual {v3}, Ld0/f;->j()Z

    .line 446
    .line 447
    .line 448
    move-result v4

    .line 449
    if-nez v4, :cond_18

    .line 450
    .line 451
    iget-object v4, v1, Ld0/N;->m:Ld0/N;

    .line 452
    .line 453
    iget-object v5, v1, Ld0/N;->g:Ld0/O;

    .line 454
    .line 455
    iget-boolean v5, v5, Ld0/O;->f:Z

    .line 456
    .line 457
    if-eqz v5, :cond_12

    .line 458
    .line 459
    iget-boolean v5, v4, Ld0/N;->e:Z

    .line 460
    .line 461
    if-eqz v5, :cond_12

    .line 462
    .line 463
    instance-of v5, v3, Lp0/e;

    .line 464
    .line 465
    if-nez v5, :cond_18

    .line 466
    .line 467
    instance-of v5, v3, Ll0/b;

    .line 468
    .line 469
    if-nez v5, :cond_18

    .line 470
    .line 471
    iget-wide v7, v3, Ld0/f;->s:J

    .line 472
    .line 473
    invoke-virtual {v4}, Ld0/N;->e()J

    .line 474
    .line 475
    .line 476
    move-result-wide v3

    .line 477
    cmp-long v5, v7, v3

    .line 478
    .line 479
    if-ltz v5, :cond_12

    .line 480
    .line 481
    :cond_18
    add-int/lit8 v2, v2, 0x1

    .line 482
    .line 483
    goto :goto_d

    .line 484
    :cond_19
    iget-object v2, v1, Ld0/N;->m:Ld0/N;

    .line 485
    .line 486
    iget-boolean v3, v2, Ld0/N;->e:Z

    .line 487
    .line 488
    if-nez v3, :cond_1a

    .line 489
    .line 490
    iget-wide v3, v11, Ld0/I;->V:J

    .line 491
    .line 492
    invoke-virtual {v2}, Ld0/N;->e()J

    .line 493
    .line 494
    .line 495
    move-result-wide v7

    .line 496
    cmp-long v2, v3, v7

    .line 497
    .line 498
    if-gez v2, :cond_1a

    .line 499
    .line 500
    goto :goto_b

    .line 501
    :cond_1a
    iget-object v8, v1, Ld0/N;->o:Lq0/u;

    .line 502
    .line 503
    iget-object v2, v9, Ld0/P;->j:Ld0/N;

    .line 504
    .line 505
    invoke-static {v2}, LY/l;->j(Ljava/lang/Object;)V

    .line 506
    .line 507
    .line 508
    iget-object v2, v2, Ld0/N;->m:Ld0/N;

    .line 509
    .line 510
    iput-object v2, v9, Ld0/P;->j:Ld0/N;

    .line 511
    .line 512
    invoke-virtual {v9}, Ld0/P;->k()V

    .line 513
    .line 514
    .line 515
    iget-object v7, v9, Ld0/P;->j:Ld0/N;

    .line 516
    .line 517
    invoke-static {v7}, LY/l;->j(Ljava/lang/Object;)V

    .line 518
    .line 519
    .line 520
    iget-object v5, v7, Ld0/N;->o:Lq0/u;

    .line 521
    .line 522
    iget-object v2, v11, Ld0/I;->G:Ld0/a0;

    .line 523
    .line 524
    iget-object v4, v2, Ld0/a0;->a:LV/T;

    .line 525
    .line 526
    iget-object v2, v7, Ld0/N;->g:Ld0/O;

    .line 527
    .line 528
    iget-object v3, v2, Ld0/O;->a:Ln0/A;

    .line 529
    .line 530
    iget-object v1, v1, Ld0/N;->g:Ld0/O;

    .line 531
    .line 532
    iget-object v2, v1, Ld0/O;->a:Ln0/A;

    .line 533
    .line 534
    const-wide v18, -0x7fffffffffffffffL    # -4.9E-324

    .line 535
    .line 536
    .line 537
    .line 538
    .line 539
    const/16 v20, 0x0

    .line 540
    .line 541
    move-object/from16 v1, p0

    .line 542
    .line 543
    move-object/from16 v21, v2

    .line 544
    .line 545
    move-object v2, v4

    .line 546
    move-object v0, v5

    .line 547
    move-object/from16 v5, v21

    .line 548
    .line 549
    move-object v15, v7

    .line 550
    move-wide/from16 v6, v18

    .line 551
    .line 552
    move-object/from16 v34, v8

    .line 553
    .line 554
    const/4 v14, 0x0

    .line 555
    move/from16 v8, v20

    .line 556
    .line 557
    invoke-virtual/range {v1 .. v8}, Ld0/I;->m0(LV/T;Ln0/A;LV/T;Ln0/A;JZ)V

    .line 558
    .line 559
    .line 560
    iget-boolean v1, v15, Ld0/N;->e:Z

    .line 561
    .line 562
    if-eqz v1, :cond_1d

    .line 563
    .line 564
    iget-object v1, v15, Ld0/N;->a:Ljava/lang/Object;

    .line 565
    .line 566
    invoke-interface {v1}, Ln0/y;->q()J

    .line 567
    .line 568
    .line 569
    move-result-wide v1

    .line 570
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    .line 571
    .line 572
    .line 573
    .line 574
    .line 575
    cmp-long v5, v1, v3

    .line 576
    .line 577
    if-eqz v5, :cond_1d

    .line 578
    .line 579
    invoke-virtual {v15}, Ld0/N;->e()J

    .line 580
    .line 581
    .line 582
    move-result-wide v0

    .line 583
    array-length v2, v10

    .line 584
    const/4 v8, 0x0

    .line 585
    :goto_e
    if-ge v8, v2, :cond_1c

    .line 586
    .line 587
    aget-object v3, v10, v8

    .line 588
    .line 589
    iget-object v4, v3, Ld0/f;->o:Ln0/Y;

    .line 590
    .line 591
    if-eqz v4, :cond_1b

    .line 592
    .line 593
    invoke-static {v3, v0, v1}, Ld0/I;->S(Ld0/f;J)V

    .line 594
    .line 595
    .line 596
    :cond_1b
    add-int/lit8 v8, v8, 0x1

    .line 597
    .line 598
    goto :goto_e

    .line 599
    :cond_1c
    invoke-virtual {v15}, Ld0/N;->g()Z

    .line 600
    .line 601
    .line 602
    move-result v0

    .line 603
    if-nez v0, :cond_13

    .line 604
    .line 605
    invoke-virtual {v9, v15}, Ld0/P;->l(Ld0/N;)Z

    .line 606
    .line 607
    .line 608
    invoke-virtual {v11, v14}, Ld0/I;->k(Z)V

    .line 609
    .line 610
    .line 611
    invoke-virtual/range {p0 .. p0}, Ld0/I;->t()V

    .line 612
    .line 613
    .line 614
    goto/16 :goto_c

    .line 615
    .line 616
    :cond_1d
    const/4 v8, 0x0

    .line 617
    :goto_f
    array-length v1, v10

    .line 618
    if-ge v8, v1, :cond_13

    .line 619
    .line 620
    move-object/from16 v1, v34

    .line 621
    .line 622
    invoke-virtual {v1, v8}, Lq0/u;->b(I)Z

    .line 623
    .line 624
    .line 625
    move-result v2

    .line 626
    invoke-virtual {v0, v8}, Lq0/u;->b(I)Z

    .line 627
    .line 628
    .line 629
    move-result v3

    .line 630
    if-eqz v2, :cond_20

    .line 631
    .line 632
    aget-object v2, v10, v8

    .line 633
    .line 634
    iget-boolean v2, v2, Ld0/f;->t:Z

    .line 635
    .line 636
    if-nez v2, :cond_20

    .line 637
    .line 638
    iget-object v2, v11, Ld0/I;->i:[Ld0/f;

    .line 639
    .line 640
    aget-object v2, v2, v8

    .line 641
    .line 642
    iget v2, v2, Ld0/f;->h:I

    .line 643
    .line 644
    const/4 v4, -0x2

    .line 645
    if-ne v2, v4, :cond_1e

    .line 646
    .line 647
    const/4 v2, 0x1

    .line 648
    goto :goto_10

    .line 649
    :cond_1e
    const/4 v2, 0x0

    .line 650
    :goto_10
    iget-object v4, v1, Lq0/u;->b:[Ld0/g0;

    .line 651
    .line 652
    aget-object v4, v4, v8

    .line 653
    .line 654
    iget-object v5, v0, Lq0/u;->b:[Ld0/g0;

    .line 655
    .line 656
    aget-object v5, v5, v8

    .line 657
    .line 658
    if-eqz v3, :cond_1f

    .line 659
    .line 660
    invoke-virtual {v5, v4}, Ld0/g0;->equals(Ljava/lang/Object;)Z

    .line 661
    .line 662
    .line 663
    move-result v3

    .line 664
    if-eqz v3, :cond_1f

    .line 665
    .line 666
    if-eqz v2, :cond_20

    .line 667
    .line 668
    :cond_1f
    aget-object v2, v10, v8

    .line 669
    .line 670
    invoke-virtual {v15}, Ld0/N;->e()J

    .line 671
    .line 672
    .line 673
    move-result-wide v3

    .line 674
    invoke-static {v2, v3, v4}, Ld0/I;->S(Ld0/f;J)V

    .line 675
    .line 676
    .line 677
    :cond_20
    add-int/lit8 v8, v8, 0x1

    .line 678
    .line 679
    move-object/from16 v34, v1

    .line 680
    .line 681
    goto :goto_f

    .line 682
    :goto_11
    iget-object v0, v1, Ld0/N;->g:Ld0/O;

    .line 683
    .line 684
    iget-boolean v0, v0, Ld0/O;->i:Z

    .line 685
    .line 686
    if-nez v0, :cond_21

    .line 687
    .line 688
    iget-boolean v0, v11, Ld0/I;->K:Z

    .line 689
    .line 690
    if-eqz v0, :cond_13

    .line 691
    .line 692
    :cond_21
    const/4 v8, 0x0

    .line 693
    :goto_12
    array-length v0, v10

    .line 694
    if-ge v8, v0, :cond_13

    .line 695
    .line 696
    aget-object v0, v10, v8

    .line 697
    .line 698
    iget-object v2, v1, Ld0/N;->c:[Ln0/Y;

    .line 699
    .line 700
    aget-object v2, v2, v8

    .line 701
    .line 702
    if-eqz v2, :cond_23

    .line 703
    .line 704
    iget-object v3, v0, Ld0/f;->o:Ln0/Y;

    .line 705
    .line 706
    if-ne v3, v2, :cond_23

    .line 707
    .line 708
    invoke-virtual {v0}, Ld0/f;->j()Z

    .line 709
    .line 710
    .line 711
    move-result v2

    .line 712
    if-eqz v2, :cond_23

    .line 713
    .line 714
    iget-object v2, v1, Ld0/N;->g:Ld0/O;

    .line 715
    .line 716
    iget-wide v2, v2, Ld0/O;->e:J

    .line 717
    .line 718
    const-wide v15, -0x7fffffffffffffffL    # -4.9E-324

    .line 719
    .line 720
    .line 721
    .line 722
    .line 723
    cmp-long v4, v2, v15

    .line 724
    .line 725
    if-eqz v4, :cond_22

    .line 726
    .line 727
    const-wide/high16 v4, -0x8000000000000000L

    .line 728
    .line 729
    cmp-long v6, v2, v4

    .line 730
    .line 731
    if-eqz v6, :cond_22

    .line 732
    .line 733
    iget-wide v4, v1, Ld0/N;->p:J

    .line 734
    .line 735
    add-long v3, v4, v2

    .line 736
    .line 737
    goto :goto_13

    .line 738
    :cond_22
    move-wide v3, v15

    .line 739
    :goto_13
    invoke-static {v0, v3, v4}, Ld0/I;->S(Ld0/f;J)V

    .line 740
    .line 741
    .line 742
    goto :goto_14

    .line 743
    :cond_23
    const-wide v15, -0x7fffffffffffffffL    # -4.9E-324

    .line 744
    .line 745
    .line 746
    .line 747
    .line 748
    :goto_14
    add-int/lit8 v8, v8, 0x1

    .line 749
    .line 750
    goto :goto_12

    .line 751
    :goto_15
    iget-object v0, v11, Ld0/I;->y:Ld0/P;

    .line 752
    .line 753
    iget-object v1, v0, Ld0/P;->j:Ld0/N;

    .line 754
    .line 755
    if-eqz v1, :cond_2f

    .line 756
    .line 757
    iget-object v0, v0, Ld0/P;->i:Ld0/N;

    .line 758
    .line 759
    if-eq v0, v1, :cond_2f

    .line 760
    .line 761
    iget-boolean v0, v1, Ld0/N;->h:Z

    .line 762
    .line 763
    if-eqz v0, :cond_24

    .line 764
    .line 765
    goto/16 :goto_1b

    .line 766
    .line 767
    :cond_24
    iget-object v0, v1, Ld0/N;->o:Lq0/u;

    .line 768
    .line 769
    const/4 v2, 0x0

    .line 770
    const/4 v8, 0x0

    .line 771
    :goto_16
    iget-object v3, v11, Ld0/I;->g:[Ld0/f;

    .line 772
    .line 773
    array-length v4, v3

    .line 774
    if-ge v8, v4, :cond_2e

    .line 775
    .line 776
    aget-object v3, v3, v8

    .line 777
    .line 778
    invoke-static {v3}, Ld0/I;->r(Ld0/f;)Z

    .line 779
    .line 780
    .line 781
    move-result v4

    .line 782
    if-nez v4, :cond_25

    .line 783
    .line 784
    goto/16 :goto_1a

    .line 785
    .line 786
    :cond_25
    iget-object v4, v3, Ld0/f;->o:Ln0/Y;

    .line 787
    .line 788
    iget-object v5, v1, Ld0/N;->c:[Ln0/Y;

    .line 789
    .line 790
    aget-object v6, v5, v8

    .line 791
    .line 792
    if-eq v4, v6, :cond_26

    .line 793
    .line 794
    const/4 v4, 0x1

    .line 795
    goto :goto_17

    .line 796
    :cond_26
    const/4 v4, 0x0

    .line 797
    :goto_17
    invoke-virtual {v0, v8}, Lq0/u;->b(I)Z

    .line 798
    .line 799
    .line 800
    move-result v6

    .line 801
    if-eqz v6, :cond_27

    .line 802
    .line 803
    if-nez v4, :cond_27

    .line 804
    .line 805
    goto :goto_1a

    .line 806
    :cond_27
    iget-boolean v4, v3, Ld0/f;->t:Z

    .line 807
    .line 808
    if-nez v4, :cond_2b

    .line 809
    .line 810
    iget-object v4, v0, Lq0/u;->c:[Lq0/r;

    .line 811
    .line 812
    aget-object v4, v4, v8

    .line 813
    .line 814
    if-eqz v4, :cond_28

    .line 815
    .line 816
    invoke-interface {v4}, Lq0/r;->length()I

    .line 817
    .line 818
    .line 819
    move-result v6

    .line 820
    goto :goto_18

    .line 821
    :cond_28
    const/4 v6, 0x0

    .line 822
    :goto_18
    new-array v7, v6, [LV/o;

    .line 823
    .line 824
    const/4 v9, 0x0

    .line 825
    :goto_19
    if-ge v9, v6, :cond_29

    .line 826
    .line 827
    invoke-interface {v4, v9}, Lq0/r;->j(I)LV/o;

    .line 828
    .line 829
    .line 830
    move-result-object v10

    .line 831
    aput-object v10, v7, v9

    .line 832
    .line 833
    add-int/lit8 v9, v9, 0x1

    .line 834
    .line 835
    goto :goto_19

    .line 836
    :cond_29
    aget-object v25, v5, v8

    .line 837
    .line 838
    invoke-virtual {v1}, Ld0/N;->e()J

    .line 839
    .line 840
    .line 841
    move-result-wide v26

    .line 842
    iget-wide v4, v1, Ld0/N;->p:J

    .line 843
    .line 844
    iget-object v6, v1, Ld0/N;->g:Ld0/O;

    .line 845
    .line 846
    iget-object v6, v6, Ld0/O;->a:Ln0/A;

    .line 847
    .line 848
    move-object/from16 v23, v3

    .line 849
    .line 850
    move-object/from16 v24, v7

    .line 851
    .line 852
    move-wide/from16 v28, v4

    .line 853
    .line 854
    move-object/from16 v30, v6

    .line 855
    .line 856
    invoke-virtual/range {v23 .. v30}, Ld0/f;->w([LV/o;Ln0/Y;JJLn0/A;)V

    .line 857
    .line 858
    .line 859
    iget-boolean v3, v11, Ld0/I;->S:Z

    .line 860
    .line 861
    if-eqz v3, :cond_2d

    .line 862
    .line 863
    if-nez v3, :cond_2a

    .line 864
    .line 865
    goto :goto_1a

    .line 866
    :cond_2a
    iput-boolean v14, v11, Ld0/I;->S:Z

    .line 867
    .line 868
    iget-object v3, v11, Ld0/I;->G:Ld0/a0;

    .line 869
    .line 870
    iget-boolean v3, v3, Ld0/a0;->p:Z

    .line 871
    .line 872
    if-eqz v3, :cond_2d

    .line 873
    .line 874
    iget-object v3, v11, Ld0/I;->o:LY/u;

    .line 875
    .line 876
    const/4 v4, 0x2

    .line 877
    invoke-virtual {v3, v4}, LY/u;->e(I)Z

    .line 878
    .line 879
    .line 880
    goto :goto_1a

    .line 881
    :cond_2b
    invoke-virtual {v3}, Ld0/f;->k()Z

    .line 882
    .line 883
    .line 884
    move-result v3

    .line 885
    if-eqz v3, :cond_2c

    .line 886
    .line 887
    invoke-virtual {v11, v8}, Ld0/I;->b(I)V

    .line 888
    .line 889
    .line 890
    goto :goto_1a

    .line 891
    :cond_2c
    const/4 v2, 0x1

    .line 892
    :cond_2d
    :goto_1a
    add-int/lit8 v8, v8, 0x1

    .line 893
    .line 894
    goto :goto_16

    .line 895
    :cond_2e
    if-nez v2, :cond_2f

    .line 896
    .line 897
    array-length v0, v3

    .line 898
    new-array v0, v0, [Z

    .line 899
    .line 900
    iget-object v1, v11, Ld0/I;->y:Ld0/P;

    .line 901
    .line 902
    iget-object v1, v1, Ld0/P;->j:Ld0/N;

    .line 903
    .line 904
    invoke-virtual {v1}, Ld0/N;->e()J

    .line 905
    .line 906
    .line 907
    move-result-wide v1

    .line 908
    invoke-virtual {v11, v0, v1, v2}, Ld0/I;->e([ZJ)V

    .line 909
    .line 910
    .line 911
    :cond_2f
    :goto_1b
    const/4 v8, 0x0

    .line 912
    :goto_1c
    invoke-virtual/range {p0 .. p0}, Ld0/I;->d0()Z

    .line 913
    .line 914
    .line 915
    move-result v0

    .line 916
    if-nez v0, :cond_31

    .line 917
    .line 918
    :cond_30
    :goto_1d
    const/4 v2, 0x3

    .line 919
    goto/16 :goto_20

    .line 920
    .line 921
    :cond_31
    iget-boolean v0, v11, Ld0/I;->K:Z

    .line 922
    .line 923
    if-eqz v0, :cond_32

    .line 924
    .line 925
    goto :goto_1d

    .line 926
    :cond_32
    iget-object v0, v11, Ld0/I;->y:Ld0/P;

    .line 927
    .line 928
    iget-object v1, v0, Ld0/P;->i:Ld0/N;

    .line 929
    .line 930
    if-nez v1, :cond_33

    .line 931
    .line 932
    goto :goto_1d

    .line 933
    :cond_33
    iget-object v1, v1, Ld0/N;->m:Ld0/N;

    .line 934
    .line 935
    if-eqz v1, :cond_30

    .line 936
    .line 937
    iget-wide v2, v11, Ld0/I;->V:J

    .line 938
    .line 939
    invoke-virtual {v1}, Ld0/N;->e()J

    .line 940
    .line 941
    .line 942
    move-result-wide v4

    .line 943
    cmp-long v6, v2, v4

    .line 944
    .line 945
    if-ltz v6, :cond_30

    .line 946
    .line 947
    iget-boolean v1, v1, Ld0/N;->h:Z

    .line 948
    .line 949
    if-eqz v1, :cond_30

    .line 950
    .line 951
    if-eqz v8, :cond_34

    .line 952
    .line 953
    invoke-virtual/range {p0 .. p0}, Ld0/I;->v()V

    .line 954
    .line 955
    .line 956
    :cond_34
    invoke-virtual {v0}, Ld0/P;->a()Ld0/N;

    .line 957
    .line 958
    .line 959
    move-result-object v1

    .line 960
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 961
    .line 962
    .line 963
    iget-object v2, v11, Ld0/I;->G:Ld0/a0;

    .line 964
    .line 965
    iget-object v2, v2, Ld0/a0;->b:Ln0/A;

    .line 966
    .line 967
    iget-object v2, v2, Ln0/A;->a:Ljava/lang/Object;

    .line 968
    .line 969
    iget-object v3, v1, Ld0/N;->g:Ld0/O;

    .line 970
    .line 971
    iget-object v3, v3, Ld0/O;->a:Ln0/A;

    .line 972
    .line 973
    iget-object v3, v3, Ln0/A;->a:Ljava/lang/Object;

    .line 974
    .line 975
    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 976
    .line 977
    .line 978
    move-result v2

    .line 979
    if-eqz v2, :cond_35

    .line 980
    .line 981
    iget-object v2, v11, Ld0/I;->G:Ld0/a0;

    .line 982
    .line 983
    iget-object v2, v2, Ld0/a0;->b:Ln0/A;

    .line 984
    .line 985
    iget v3, v2, Ln0/A;->b:I

    .line 986
    .line 987
    const/4 v4, -0x1

    .line 988
    if-ne v3, v4, :cond_35

    .line 989
    .line 990
    iget-object v3, v1, Ld0/N;->g:Ld0/O;

    .line 991
    .line 992
    iget-object v3, v3, Ld0/O;->a:Ln0/A;

    .line 993
    .line 994
    iget v5, v3, Ln0/A;->b:I

    .line 995
    .line 996
    if-ne v5, v4, :cond_35

    .line 997
    .line 998
    iget v2, v2, Ln0/A;->e:I

    .line 999
    .line 1000
    iget v3, v3, Ln0/A;->e:I

    .line 1001
    .line 1002
    if-eq v2, v3, :cond_35

    .line 1003
    .line 1004
    const/4 v8, 0x1

    .line 1005
    goto :goto_1e

    .line 1006
    :cond_35
    const/4 v8, 0x0

    .line 1007
    :goto_1e
    iget-object v1, v1, Ld0/N;->g:Ld0/O;

    .line 1008
    .line 1009
    iget-object v2, v1, Ld0/O;->a:Ln0/A;

    .line 1010
    .line 1011
    iget-wide v9, v1, Ld0/O;->b:J

    .line 1012
    .line 1013
    iget-wide v5, v1, Ld0/O;->c:J

    .line 1014
    .line 1015
    const/4 v1, 0x1

    .line 1016
    xor-int/lit8 v17, v8, 0x1

    .line 1017
    .line 1018
    const/16 v19, 0x0

    .line 1019
    .line 1020
    move-object/from16 v1, p0

    .line 1021
    .line 1022
    move-wide v3, v9

    .line 1023
    move-wide v7, v9

    .line 1024
    move/from16 v9, v17

    .line 1025
    .line 1026
    move/from16 v10, v19

    .line 1027
    .line 1028
    invoke-virtual/range {v1 .. v10}, Ld0/I;->p(Ln0/A;JJJZI)Ld0/a0;

    .line 1029
    .line 1030
    .line 1031
    move-result-object v1

    .line 1032
    iput-object v1, v11, Ld0/I;->G:Ld0/a0;

    .line 1033
    .line 1034
    invoke-virtual/range {p0 .. p0}, Ld0/I;->H()V

    .line 1035
    .line 1036
    .line 1037
    invoke-virtual/range {p0 .. p0}, Ld0/I;->l0()V

    .line 1038
    .line 1039
    .line 1040
    iget-object v1, v11, Ld0/I;->G:Ld0/a0;

    .line 1041
    .line 1042
    iget v1, v1, Ld0/a0;->e:I

    .line 1043
    .line 1044
    const/4 v2, 0x3

    .line 1045
    if-ne v1, v2, :cond_36

    .line 1046
    .line 1047
    invoke-virtual/range {p0 .. p0}, Ld0/I;->f0()V

    .line 1048
    .line 1049
    .line 1050
    :cond_36
    iget-object v0, v0, Ld0/P;->i:Ld0/N;

    .line 1051
    .line 1052
    iget-object v0, v0, Ld0/N;->o:Lq0/u;

    .line 1053
    .line 1054
    const/4 v8, 0x0

    .line 1055
    :goto_1f
    iget-object v1, v11, Ld0/I;->g:[Ld0/f;

    .line 1056
    .line 1057
    array-length v3, v1

    .line 1058
    if-ge v8, v3, :cond_38

    .line 1059
    .line 1060
    invoke-virtual {v0, v8}, Lq0/u;->b(I)Z

    .line 1061
    .line 1062
    .line 1063
    move-result v3

    .line 1064
    if-eqz v3, :cond_37

    .line 1065
    .line 1066
    aget-object v1, v1, v8

    .line 1067
    .line 1068
    invoke-virtual {v1}, Ld0/f;->g()V

    .line 1069
    .line 1070
    .line 1071
    :cond_37
    add-int/lit8 v8, v8, 0x1

    .line 1072
    .line 1073
    goto :goto_1f

    .line 1074
    :cond_38
    const/4 v8, 0x1

    .line 1075
    const-wide v15, -0x7fffffffffffffffL    # -4.9E-324

    .line 1076
    .line 1077
    .line 1078
    .line 1079
    .line 1080
    goto/16 :goto_1c

    .line 1081
    .line 1082
    :goto_20
    iget-object v0, v11, Ld0/I;->b0:Ld0/r;

    .line 1083
    .line 1084
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1085
    .line 1086
    .line 1087
    :goto_21
    iget-object v0, v11, Ld0/I;->G:Ld0/a0;

    .line 1088
    .line 1089
    iget v0, v0, Ld0/a0;->e:I

    .line 1090
    .line 1091
    const/4 v1, 0x1

    .line 1092
    if-eq v0, v1, :cond_6c

    .line 1093
    .line 1094
    const/4 v1, 0x4

    .line 1095
    if-ne v0, v1, :cond_39

    .line 1096
    .line 1097
    goto/16 :goto_3c

    .line 1098
    .line 1099
    :cond_39
    iget-object v0, v11, Ld0/I;->y:Ld0/P;

    .line 1100
    .line 1101
    iget-object v0, v0, Ld0/P;->i:Ld0/N;

    .line 1102
    .line 1103
    if-nez v0, :cond_3a

    .line 1104
    .line 1105
    invoke-virtual {v11, v12, v13}, Ld0/I;->M(J)V

    .line 1106
    .line 1107
    .line 1108
    return-void

    .line 1109
    :cond_3a
    const-string v3, "doSomeWork"

    .line 1110
    .line 1111
    invoke-static {v3}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 1112
    .line 1113
    .line 1114
    invoke-virtual/range {p0 .. p0}, Ld0/I;->l0()V

    .line 1115
    .line 1116
    .line 1117
    iget-boolean v3, v0, Ld0/N;->e:Z

    .line 1118
    .line 1119
    if-eqz v3, :cond_43

    .line 1120
    .line 1121
    iget-object v3, v11, Ld0/I;->w:LY/s;

    .line 1122
    .line 1123
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1124
    .line 1125
    .line 1126
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 1127
    .line 1128
    .line 1129
    move-result-wide v3

    .line 1130
    invoke-static {v3, v4}, LY/x;->L(J)J

    .line 1131
    .line 1132
    .line 1133
    move-result-wide v3

    .line 1134
    iput-wide v3, v11, Ld0/I;->W:J

    .line 1135
    .line 1136
    iget-object v3, v0, Ld0/N;->a:Ljava/lang/Object;

    .line 1137
    .line 1138
    iget-object v4, v11, Ld0/I;->G:Ld0/a0;

    .line 1139
    .line 1140
    iget-wide v4, v4, Ld0/a0;->s:J

    .line 1141
    .line 1142
    iget-wide v6, v11, Ld0/I;->t:J

    .line 1143
    .line 1144
    sub-long/2addr v4, v6

    .line 1145
    invoke-interface {v3, v4, v5}, Ln0/y;->l(J)V

    .line 1146
    .line 1147
    .line 1148
    const/4 v3, 0x1

    .line 1149
    const/4 v6, 0x1

    .line 1150
    const/4 v8, 0x0

    .line 1151
    :goto_22
    iget-object v4, v11, Ld0/I;->g:[Ld0/f;

    .line 1152
    .line 1153
    array-length v5, v4

    .line 1154
    if-ge v8, v5, :cond_44

    .line 1155
    .line 1156
    aget-object v4, v4, v8

    .line 1157
    .line 1158
    invoke-static {v4}, Ld0/I;->r(Ld0/f;)Z

    .line 1159
    .line 1160
    .line 1161
    move-result v5

    .line 1162
    if-nez v5, :cond_3b

    .line 1163
    .line 1164
    invoke-virtual {v11, v8, v14}, Ld0/I;->x(IZ)V

    .line 1165
    .line 1166
    .line 1167
    goto :goto_29

    .line 1168
    :cond_3b
    iget-wide v9, v11, Ld0/I;->V:J

    .line 1169
    .line 1170
    iget-wide v1, v11, Ld0/I;->W:J

    .line 1171
    .line 1172
    invoke-virtual {v4, v9, v10, v1, v2}, Ld0/f;->v(JJ)V

    .line 1173
    .line 1174
    .line 1175
    if-eqz v6, :cond_3c

    .line 1176
    .line 1177
    invoke-virtual {v4}, Ld0/f;->k()Z

    .line 1178
    .line 1179
    .line 1180
    move-result v1

    .line 1181
    if-eqz v1, :cond_3c

    .line 1182
    .line 1183
    const/4 v1, 0x1

    .line 1184
    goto :goto_23

    .line 1185
    :cond_3c
    const/4 v1, 0x0

    .line 1186
    :goto_23
    iget-object v2, v0, Ld0/N;->c:[Ln0/Y;

    .line 1187
    .line 1188
    aget-object v2, v2, v8

    .line 1189
    .line 1190
    iget-object v6, v4, Ld0/f;->o:Ln0/Y;

    .line 1191
    .line 1192
    if-eq v2, v6, :cond_3d

    .line 1193
    .line 1194
    const/4 v2, 0x1

    .line 1195
    goto :goto_24

    .line 1196
    :cond_3d
    const/4 v2, 0x0

    .line 1197
    :goto_24
    if-nez v2, :cond_3e

    .line 1198
    .line 1199
    invoke-virtual {v4}, Ld0/f;->j()Z

    .line 1200
    .line 1201
    .line 1202
    move-result v6

    .line 1203
    if-eqz v6, :cond_3e

    .line 1204
    .line 1205
    const/4 v6, 0x1

    .line 1206
    goto :goto_25

    .line 1207
    :cond_3e
    const/4 v6, 0x0

    .line 1208
    :goto_25
    if-nez v2, :cond_40

    .line 1209
    .line 1210
    if-nez v6, :cond_40

    .line 1211
    .line 1212
    invoke-virtual {v4}, Ld0/f;->l()Z

    .line 1213
    .line 1214
    .line 1215
    move-result v2

    .line 1216
    if-nez v2, :cond_40

    .line 1217
    .line 1218
    invoke-virtual {v4}, Ld0/f;->k()Z

    .line 1219
    .line 1220
    .line 1221
    move-result v2

    .line 1222
    if-eqz v2, :cond_3f

    .line 1223
    .line 1224
    goto :goto_26

    .line 1225
    :cond_3f
    const/4 v2, 0x0

    .line 1226
    goto :goto_27

    .line 1227
    :cond_40
    :goto_26
    const/4 v2, 0x1

    .line 1228
    :goto_27
    invoke-virtual {v11, v8, v2}, Ld0/I;->x(IZ)V

    .line 1229
    .line 1230
    .line 1231
    if-eqz v3, :cond_41

    .line 1232
    .line 1233
    if-eqz v2, :cond_41

    .line 1234
    .line 1235
    const/4 v3, 0x1

    .line 1236
    goto :goto_28

    .line 1237
    :cond_41
    const/4 v3, 0x0

    .line 1238
    :goto_28
    if-nez v2, :cond_42

    .line 1239
    .line 1240
    invoke-virtual {v11, v8}, Ld0/I;->w(I)V

    .line 1241
    .line 1242
    .line 1243
    :cond_42
    move v6, v1

    .line 1244
    :goto_29
    add-int/lit8 v8, v8, 0x1

    .line 1245
    .line 1246
    const/4 v1, 0x4

    .line 1247
    const/4 v2, 0x3

    .line 1248
    goto :goto_22

    .line 1249
    :cond_43
    iget-object v1, v0, Ld0/N;->a:Ljava/lang/Object;

    .line 1250
    .line 1251
    invoke-interface {v1}, Ln0/y;->g()V

    .line 1252
    .line 1253
    .line 1254
    const/4 v3, 0x1

    .line 1255
    const/4 v6, 0x1

    .line 1256
    :cond_44
    iget-object v1, v0, Ld0/N;->g:Ld0/O;

    .line 1257
    .line 1258
    iget-wide v1, v1, Ld0/O;->e:J

    .line 1259
    .line 1260
    if-eqz v6, :cond_46

    .line 1261
    .line 1262
    iget-boolean v4, v0, Ld0/N;->e:Z

    .line 1263
    .line 1264
    if-eqz v4, :cond_46

    .line 1265
    .line 1266
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    .line 1267
    .line 1268
    .line 1269
    .line 1270
    .line 1271
    cmp-long v4, v1, v6

    .line 1272
    .line 1273
    if-eqz v4, :cond_45

    .line 1274
    .line 1275
    iget-object v4, v11, Ld0/I;->G:Ld0/a0;

    .line 1276
    .line 1277
    iget-wide v8, v4, Ld0/a0;->s:J

    .line 1278
    .line 1279
    cmp-long v4, v1, v8

    .line 1280
    .line 1281
    if-gtz v4, :cond_47

    .line 1282
    .line 1283
    :cond_45
    const/4 v8, 0x1

    .line 1284
    goto :goto_2a

    .line 1285
    :cond_46
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    .line 1286
    .line 1287
    .line 1288
    .line 1289
    .line 1290
    :cond_47
    const/4 v8, 0x0

    .line 1291
    :goto_2a
    if-eqz v8, :cond_48

    .line 1292
    .line 1293
    iget-boolean v1, v11, Ld0/I;->K:Z

    .line 1294
    .line 1295
    if-eqz v1, :cond_48

    .line 1296
    .line 1297
    iput-boolean v14, v11, Ld0/I;->K:Z

    .line 1298
    .line 1299
    iget-object v1, v11, Ld0/I;->G:Ld0/a0;

    .line 1300
    .line 1301
    iget v1, v1, Ld0/a0;->n:I

    .line 1302
    .line 1303
    const/4 v2, 0x5

    .line 1304
    invoke-virtual {v11, v1, v2, v14, v14}, Ld0/I;->W(IIZZ)V

    .line 1305
    .line 1306
    .line 1307
    :cond_48
    if-eqz v8, :cond_4a

    .line 1308
    .line 1309
    iget-object v1, v0, Ld0/N;->g:Ld0/O;

    .line 1310
    .line 1311
    iget-boolean v1, v1, Ld0/O;->i:Z

    .line 1312
    .line 1313
    if-eqz v1, :cond_4a

    .line 1314
    .line 1315
    const/4 v1, 0x4

    .line 1316
    invoke-virtual {v11, v1}, Ld0/I;->c0(I)V

    .line 1317
    .line 1318
    .line 1319
    invoke-virtual/range {p0 .. p0}, Ld0/I;->h0()V

    .line 1320
    .line 1321
    .line 1322
    :cond_49
    const/4 v2, 0x1

    .line 1323
    goto/16 :goto_35

    .line 1324
    .line 1325
    :cond_4a
    iget-object v1, v11, Ld0/I;->G:Ld0/a0;

    .line 1326
    .line 1327
    iget v2, v1, Ld0/a0;->e:I

    .line 1328
    .line 1329
    const/4 v4, 0x2

    .line 1330
    if-ne v2, v4, :cond_56

    .line 1331
    .line 1332
    iget v2, v11, Ld0/I;->T:I

    .line 1333
    .line 1334
    if-nez v2, :cond_4b

    .line 1335
    .line 1336
    invoke-virtual/range {p0 .. p0}, Ld0/I;->s()Z

    .line 1337
    .line 1338
    .line 1339
    move-result v8

    .line 1340
    goto/16 :goto_31

    .line 1341
    .line 1342
    :cond_4b
    if-nez v3, :cond_4d

    .line 1343
    .line 1344
    :cond_4c
    const/4 v8, 0x0

    .line 1345
    goto/16 :goto_31

    .line 1346
    .line 1347
    :cond_4d
    iget-boolean v2, v1, Ld0/a0;->g:Z

    .line 1348
    .line 1349
    if-nez v2, :cond_4f

    .line 1350
    .line 1351
    :cond_4e
    :goto_2b
    const/4 v8, 0x1

    .line 1352
    goto/16 :goto_31

    .line 1353
    .line 1354
    :cond_4f
    iget-object v2, v11, Ld0/I;->y:Ld0/P;

    .line 1355
    .line 1356
    iget-object v4, v2, Ld0/P;->i:Ld0/N;

    .line 1357
    .line 1358
    iget-object v1, v1, Ld0/a0;->a:LV/T;

    .line 1359
    .line 1360
    iget-object v4, v4, Ld0/N;->g:Ld0/O;

    .line 1361
    .line 1362
    iget-object v4, v4, Ld0/O;->a:Ln0/A;

    .line 1363
    .line 1364
    invoke-virtual {v11, v1, v4}, Ld0/I;->e0(LV/T;Ln0/A;)Z

    .line 1365
    .line 1366
    .line 1367
    move-result v1

    .line 1368
    if-eqz v1, :cond_50

    .line 1369
    .line 1370
    iget-object v1, v11, Ld0/I;->A:Ld0/i;

    .line 1371
    .line 1372
    iget-wide v9, v1, Ld0/i;->h:J

    .line 1373
    .line 1374
    goto :goto_2c

    .line 1375
    :cond_50
    move-wide v9, v6

    .line 1376
    :goto_2c
    iget-object v1, v2, Ld0/P;->k:Ld0/N;

    .line 1377
    .line 1378
    invoke-virtual {v1}, Ld0/N;->g()Z

    .line 1379
    .line 1380
    .line 1381
    move-result v2

    .line 1382
    if-eqz v2, :cond_51

    .line 1383
    .line 1384
    iget-object v2, v1, Ld0/N;->g:Ld0/O;

    .line 1385
    .line 1386
    iget-boolean v2, v2, Ld0/O;->i:Z

    .line 1387
    .line 1388
    if-eqz v2, :cond_51

    .line 1389
    .line 1390
    const/4 v8, 0x1

    .line 1391
    goto :goto_2d

    .line 1392
    :cond_51
    const/4 v8, 0x0

    .line 1393
    :goto_2d
    iget-object v2, v1, Ld0/N;->g:Ld0/O;

    .line 1394
    .line 1395
    iget-object v2, v2, Ld0/O;->a:Ln0/A;

    .line 1396
    .line 1397
    invoke-virtual {v2}, Ln0/A;->b()Z

    .line 1398
    .line 1399
    .line 1400
    move-result v2

    .line 1401
    if-eqz v2, :cond_52

    .line 1402
    .line 1403
    iget-boolean v2, v1, Ld0/N;->e:Z

    .line 1404
    .line 1405
    if-nez v2, :cond_52

    .line 1406
    .line 1407
    const/4 v2, 0x1

    .line 1408
    goto :goto_2e

    .line 1409
    :cond_52
    const/4 v2, 0x0

    .line 1410
    :goto_2e
    if-nez v8, :cond_4e

    .line 1411
    .line 1412
    if-eqz v2, :cond_53

    .line 1413
    .line 1414
    goto :goto_2b

    .line 1415
    :cond_53
    invoke-virtual {v1}, Ld0/N;->d()J

    .line 1416
    .line 1417
    .line 1418
    move-result-wide v1

    .line 1419
    invoke-virtual {v11, v1, v2}, Ld0/I;->h(J)J

    .line 1420
    .line 1421
    .line 1422
    move-result-wide v1

    .line 1423
    iget-object v4, v11, Ld0/I;->G:Ld0/a0;

    .line 1424
    .line 1425
    iget-object v4, v4, Ld0/a0;->a:LV/T;

    .line 1426
    .line 1427
    iget-object v4, v11, Ld0/I;->u:Ld0/l;

    .line 1428
    .line 1429
    invoke-virtual {v4}, Ld0/l;->a()LV/I;

    .line 1430
    .line 1431
    .line 1432
    move-result-object v4

    .line 1433
    iget v4, v4, LV/I;->a:F

    .line 1434
    .line 1435
    iget-object v8, v11, Ld0/I;->G:Ld0/a0;

    .line 1436
    .line 1437
    iget-boolean v8, v8, Ld0/a0;->l:Z

    .line 1438
    .line 1439
    iget-boolean v8, v11, Ld0/I;->L:Z

    .line 1440
    .line 1441
    iget-object v15, v11, Ld0/I;->m:Ld0/k;

    .line 1442
    .line 1443
    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1444
    .line 1445
    .line 1446
    invoke-static {v1, v2, v4}, LY/x;->y(JF)J

    .line 1447
    .line 1448
    .line 1449
    move-result-wide v1

    .line 1450
    if-eqz v8, :cond_54

    .line 1451
    .line 1452
    iget-wide v5, v15, Ld0/k;->e:J

    .line 1453
    .line 1454
    :goto_2f
    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    .line 1455
    .line 1456
    .line 1457
    .line 1458
    .line 1459
    goto :goto_30

    .line 1460
    :cond_54
    iget-wide v5, v15, Ld0/k;->d:J

    .line 1461
    .line 1462
    goto :goto_2f

    .line 1463
    :goto_30
    cmp-long v16, v9, v7

    .line 1464
    .line 1465
    if-eqz v16, :cond_55

    .line 1466
    .line 1467
    const-wide/16 v7, 0x2

    .line 1468
    .line 1469
    div-long/2addr v9, v7

    .line 1470
    invoke-static {v9, v10, v5, v6}, Ljava/lang/Math;->min(JJ)J

    .line 1471
    .line 1472
    .line 1473
    move-result-wide v5

    .line 1474
    :cond_55
    const-wide/16 v7, 0x0

    .line 1475
    .line 1476
    cmp-long v9, v5, v7

    .line 1477
    .line 1478
    if-lez v9, :cond_4e

    .line 1479
    .line 1480
    cmp-long v7, v1, v5

    .line 1481
    .line 1482
    if-gez v7, :cond_4e

    .line 1483
    .line 1484
    iget-boolean v1, v15, Ld0/k;->g:Z

    .line 1485
    .line 1486
    if-nez v1, :cond_4c

    .line 1487
    .line 1488
    iget-object v1, v15, Ld0/k;->a:Lr0/e;

    .line 1489
    .line 1490
    monitor-enter v1

    .line 1491
    :try_start_0
    iget v2, v1, Lr0/e;->d:I

    .line 1492
    .line 1493
    iget v5, v1, Lr0/e;->b:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1494
    .line 1495
    mul-int v2, v2, v5

    .line 1496
    .line 1497
    monitor-exit v1

    .line 1498
    invoke-virtual {v15}, Ld0/k;->b()I

    .line 1499
    .line 1500
    .line 1501
    move-result v1

    .line 1502
    if-lt v2, v1, :cond_4c

    .line 1503
    .line 1504
    goto/16 :goto_2b

    .line 1505
    .line 1506
    :catchall_0
    move-exception v0

    .line 1507
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1508
    throw v0

    .line 1509
    :goto_31
    if-eqz v8, :cond_56

    .line 1510
    .line 1511
    const/4 v1, 0x3

    .line 1512
    invoke-virtual {v11, v1}, Ld0/I;->c0(I)V

    .line 1513
    .line 1514
    .line 1515
    const/4 v1, 0x0

    .line 1516
    iput-object v1, v11, Ld0/I;->Z:Ld0/n;

    .line 1517
    .line 1518
    invoke-virtual/range {p0 .. p0}, Ld0/I;->d0()Z

    .line 1519
    .line 1520
    .line 1521
    move-result v1

    .line 1522
    if-eqz v1, :cond_49

    .line 1523
    .line 1524
    invoke-virtual {v11, v14, v14}, Ld0/I;->n0(ZZ)V

    .line 1525
    .line 1526
    .line 1527
    iget-object v1, v11, Ld0/I;->u:Ld0/l;

    .line 1528
    .line 1529
    const/4 v2, 0x1

    .line 1530
    iput-boolean v2, v1, Ld0/l;->l:Z

    .line 1531
    .line 1532
    iget-object v1, v1, Ld0/l;->g:Ld0/i0;

    .line 1533
    .line 1534
    invoke-virtual {v1}, Ld0/i0;->f()V

    .line 1535
    .line 1536
    .line 1537
    invoke-virtual/range {p0 .. p0}, Ld0/I;->f0()V

    .line 1538
    .line 1539
    .line 1540
    goto :goto_35

    .line 1541
    :cond_56
    const/4 v2, 0x1

    .line 1542
    iget-object v1, v11, Ld0/I;->G:Ld0/a0;

    .line 1543
    .line 1544
    iget v1, v1, Ld0/a0;->e:I

    .line 1545
    .line 1546
    const/4 v5, 0x3

    .line 1547
    if-ne v1, v5, :cond_5f

    .line 1548
    .line 1549
    iget v1, v11, Ld0/I;->T:I

    .line 1550
    .line 1551
    if-nez v1, :cond_57

    .line 1552
    .line 1553
    invoke-virtual/range {p0 .. p0}, Ld0/I;->s()Z

    .line 1554
    .line 1555
    .line 1556
    move-result v1

    .line 1557
    if-eqz v1, :cond_58

    .line 1558
    .line 1559
    goto :goto_35

    .line 1560
    :cond_57
    if-nez v3, :cond_5f

    .line 1561
    .line 1562
    :cond_58
    invoke-virtual/range {p0 .. p0}, Ld0/I;->d0()Z

    .line 1563
    .line 1564
    .line 1565
    move-result v1

    .line 1566
    invoke-virtual {v11, v1, v14}, Ld0/I;->n0(ZZ)V

    .line 1567
    .line 1568
    .line 1569
    const/4 v1, 0x2

    .line 1570
    invoke-virtual {v11, v1}, Ld0/I;->c0(I)V

    .line 1571
    .line 1572
    .line 1573
    iget-boolean v1, v11, Ld0/I;->L:Z

    .line 1574
    .line 1575
    if-eqz v1, :cond_5e

    .line 1576
    .line 1577
    iget-object v1, v11, Ld0/I;->y:Ld0/P;

    .line 1578
    .line 1579
    iget-object v1, v1, Ld0/P;->i:Ld0/N;

    .line 1580
    .line 1581
    :goto_32
    if-eqz v1, :cond_5b

    .line 1582
    .line 1583
    iget-object v3, v1, Ld0/N;->o:Lq0/u;

    .line 1584
    .line 1585
    iget-object v3, v3, Lq0/u;->c:[Lq0/r;

    .line 1586
    .line 1587
    array-length v5, v3

    .line 1588
    const/4 v8, 0x0

    .line 1589
    :goto_33
    if-ge v8, v5, :cond_5a

    .line 1590
    .line 1591
    aget-object v6, v3, v8

    .line 1592
    .line 1593
    if-eqz v6, :cond_59

    .line 1594
    .line 1595
    invoke-interface {v6}, Lq0/r;->s()V

    .line 1596
    .line 1597
    .line 1598
    :cond_59
    add-int/lit8 v8, v8, 0x1

    .line 1599
    .line 1600
    goto :goto_33

    .line 1601
    :cond_5a
    iget-object v1, v1, Ld0/N;->m:Ld0/N;

    .line 1602
    .line 1603
    goto :goto_32

    .line 1604
    :cond_5b
    iget-object v1, v11, Ld0/I;->A:Ld0/i;

    .line 1605
    .line 1606
    iget-wide v5, v1, Ld0/i;->h:J

    .line 1607
    .line 1608
    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    .line 1609
    .line 1610
    .line 1611
    .line 1612
    .line 1613
    cmp-long v3, v5, v7

    .line 1614
    .line 1615
    if-nez v3, :cond_5c

    .line 1616
    .line 1617
    goto :goto_34

    .line 1618
    :cond_5c
    iget-wide v9, v1, Ld0/i;->b:J

    .line 1619
    .line 1620
    add-long/2addr v5, v9

    .line 1621
    iput-wide v5, v1, Ld0/i;->h:J

    .line 1622
    .line 1623
    iget-wide v9, v1, Ld0/i;->g:J

    .line 1624
    .line 1625
    cmp-long v3, v9, v7

    .line 1626
    .line 1627
    if-eqz v3, :cond_5d

    .line 1628
    .line 1629
    cmp-long v3, v5, v9

    .line 1630
    .line 1631
    if-lez v3, :cond_5d

    .line 1632
    .line 1633
    iput-wide v9, v1, Ld0/i;->h:J

    .line 1634
    .line 1635
    :cond_5d
    iput-wide v7, v1, Ld0/i;->l:J

    .line 1636
    .line 1637
    :cond_5e
    :goto_34
    invoke-virtual/range {p0 .. p0}, Ld0/I;->h0()V

    .line 1638
    .line 1639
    .line 1640
    :cond_5f
    :goto_35
    iget-object v1, v11, Ld0/I;->G:Ld0/a0;

    .line 1641
    .line 1642
    iget v1, v1, Ld0/a0;->e:I

    .line 1643
    .line 1644
    const/4 v3, 0x2

    .line 1645
    if-ne v1, v3, :cond_62

    .line 1646
    .line 1647
    const/4 v8, 0x0

    .line 1648
    :goto_36
    iget-object v1, v11, Ld0/I;->g:[Ld0/f;

    .line 1649
    .line 1650
    array-length v3, v1

    .line 1651
    if-ge v8, v3, :cond_61

    .line 1652
    .line 1653
    aget-object v1, v1, v8

    .line 1654
    .line 1655
    invoke-static {v1}, Ld0/I;->r(Ld0/f;)Z

    .line 1656
    .line 1657
    .line 1658
    move-result v1

    .line 1659
    if-eqz v1, :cond_60

    .line 1660
    .line 1661
    iget-object v1, v11, Ld0/I;->g:[Ld0/f;

    .line 1662
    .line 1663
    aget-object v1, v1, v8

    .line 1664
    .line 1665
    iget-object v1, v1, Ld0/f;->o:Ln0/Y;

    .line 1666
    .line 1667
    iget-object v3, v0, Ld0/N;->c:[Ln0/Y;

    .line 1668
    .line 1669
    aget-object v3, v3, v8

    .line 1670
    .line 1671
    if-ne v1, v3, :cond_60

    .line 1672
    .line 1673
    invoke-virtual {v11, v8}, Ld0/I;->w(I)V

    .line 1674
    .line 1675
    .line 1676
    :cond_60
    add-int/lit8 v8, v8, 0x1

    .line 1677
    .line 1678
    goto :goto_36

    .line 1679
    :cond_61
    iget-object v0, v11, Ld0/I;->G:Ld0/a0;

    .line 1680
    .line 1681
    iget-boolean v1, v0, Ld0/a0;->g:Z

    .line 1682
    .line 1683
    if-nez v1, :cond_62

    .line 1684
    .line 1685
    iget-wide v0, v0, Ld0/a0;->r:J

    .line 1686
    .line 1687
    const-wide/32 v5, 0x7a120

    .line 1688
    .line 1689
    .line 1690
    cmp-long v3, v0, v5

    .line 1691
    .line 1692
    if-gez v3, :cond_62

    .line 1693
    .line 1694
    iget-object v0, v11, Ld0/I;->y:Ld0/P;

    .line 1695
    .line 1696
    iget-object v0, v0, Ld0/P;->k:Ld0/N;

    .line 1697
    .line 1698
    invoke-static {v0}, Ld0/I;->q(Ld0/N;)Z

    .line 1699
    .line 1700
    .line 1701
    move-result v0

    .line 1702
    if-eqz v0, :cond_62

    .line 1703
    .line 1704
    const/4 v8, 0x1

    .line 1705
    goto :goto_37

    .line 1706
    :cond_62
    const/4 v8, 0x0

    .line 1707
    :goto_37
    if-nez v8, :cond_63

    .line 1708
    .line 1709
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 1710
    .line 1711
    .line 1712
    .line 1713
    .line 1714
    iput-wide v0, v11, Ld0/I;->a0:J

    .line 1715
    .line 1716
    goto :goto_38

    .line 1717
    :cond_63
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 1718
    .line 1719
    .line 1720
    .line 1721
    .line 1722
    iget-wide v5, v11, Ld0/I;->a0:J

    .line 1723
    .line 1724
    cmp-long v3, v5, v0

    .line 1725
    .line 1726
    if-nez v3, :cond_64

    .line 1727
    .line 1728
    iget-object v0, v11, Ld0/I;->w:LY/s;

    .line 1729
    .line 1730
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1731
    .line 1732
    .line 1733
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 1734
    .line 1735
    .line 1736
    move-result-wide v0

    .line 1737
    iput-wide v0, v11, Ld0/I;->a0:J

    .line 1738
    .line 1739
    goto :goto_38

    .line 1740
    :cond_64
    iget-object v0, v11, Ld0/I;->w:LY/s;

    .line 1741
    .line 1742
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1743
    .line 1744
    .line 1745
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 1746
    .line 1747
    .line 1748
    move-result-wide v0

    .line 1749
    iget-wide v5, v11, Ld0/I;->a0:J

    .line 1750
    .line 1751
    sub-long/2addr v0, v5

    .line 1752
    const-wide/16 v5, 0xfa0

    .line 1753
    .line 1754
    cmp-long v3, v0, v5

    .line 1755
    .line 1756
    if-gez v3, :cond_6b

    .line 1757
    .line 1758
    :goto_38
    invoke-virtual/range {p0 .. p0}, Ld0/I;->d0()Z

    .line 1759
    .line 1760
    .line 1761
    move-result v0

    .line 1762
    if-eqz v0, :cond_65

    .line 1763
    .line 1764
    iget-object v0, v11, Ld0/I;->G:Ld0/a0;

    .line 1765
    .line 1766
    iget v0, v0, Ld0/a0;->e:I

    .line 1767
    .line 1768
    const/4 v1, 0x3

    .line 1769
    if-ne v0, v1, :cond_65

    .line 1770
    .line 1771
    const/4 v8, 0x1

    .line 1772
    goto :goto_39

    .line 1773
    :cond_65
    const/4 v8, 0x0

    .line 1774
    :goto_39
    iget-boolean v0, v11, Ld0/I;->S:Z

    .line 1775
    .line 1776
    if-eqz v0, :cond_66

    .line 1777
    .line 1778
    iget-boolean v0, v11, Ld0/I;->R:Z

    .line 1779
    .line 1780
    if-eqz v0, :cond_66

    .line 1781
    .line 1782
    if-eqz v8, :cond_66

    .line 1783
    .line 1784
    goto :goto_3a

    .line 1785
    :cond_66
    const/4 v2, 0x0

    .line 1786
    :goto_3a
    iget-object v0, v11, Ld0/I;->G:Ld0/a0;

    .line 1787
    .line 1788
    iget-boolean v1, v0, Ld0/a0;->p:Z

    .line 1789
    .line 1790
    if-eq v1, v2, :cond_67

    .line 1791
    .line 1792
    new-instance v1, Ld0/a0;

    .line 1793
    .line 1794
    move-object/from16 v34, v1

    .line 1795
    .line 1796
    iget-object v3, v0, Ld0/a0;->a:LV/T;

    .line 1797
    .line 1798
    move-object/from16 v35, v3

    .line 1799
    .line 1800
    iget-object v3, v0, Ld0/a0;->b:Ln0/A;

    .line 1801
    .line 1802
    move-object/from16 v36, v3

    .line 1803
    .line 1804
    iget-wide v5, v0, Ld0/a0;->c:J

    .line 1805
    .line 1806
    move-wide/from16 v37, v5

    .line 1807
    .line 1808
    iget-wide v5, v0, Ld0/a0;->d:J

    .line 1809
    .line 1810
    move-wide/from16 v39, v5

    .line 1811
    .line 1812
    iget v3, v0, Ld0/a0;->e:I

    .line 1813
    .line 1814
    move/from16 v41, v3

    .line 1815
    .line 1816
    iget-object v3, v0, Ld0/a0;->f:Ld0/n;

    .line 1817
    .line 1818
    move-object/from16 v42, v3

    .line 1819
    .line 1820
    iget-boolean v3, v0, Ld0/a0;->g:Z

    .line 1821
    .line 1822
    move/from16 v43, v3

    .line 1823
    .line 1824
    iget-object v3, v0, Ld0/a0;->h:Ln0/f0;

    .line 1825
    .line 1826
    move-object/from16 v44, v3

    .line 1827
    .line 1828
    iget-object v3, v0, Ld0/a0;->i:Lq0/u;

    .line 1829
    .line 1830
    move-object/from16 v45, v3

    .line 1831
    .line 1832
    iget-object v3, v0, Ld0/a0;->j:Ljava/util/List;

    .line 1833
    .line 1834
    move-object/from16 v46, v3

    .line 1835
    .line 1836
    iget-object v3, v0, Ld0/a0;->k:Ln0/A;

    .line 1837
    .line 1838
    move-object/from16 v47, v3

    .line 1839
    .line 1840
    iget-boolean v3, v0, Ld0/a0;->l:Z

    .line 1841
    .line 1842
    move/from16 v48, v3

    .line 1843
    .line 1844
    iget v3, v0, Ld0/a0;->m:I

    .line 1845
    .line 1846
    move/from16 v49, v3

    .line 1847
    .line 1848
    iget v3, v0, Ld0/a0;->n:I

    .line 1849
    .line 1850
    move/from16 v50, v3

    .line 1851
    .line 1852
    iget-object v3, v0, Ld0/a0;->o:LV/I;

    .line 1853
    .line 1854
    move-object/from16 v51, v3

    .line 1855
    .line 1856
    iget-wide v5, v0, Ld0/a0;->q:J

    .line 1857
    .line 1858
    move-wide/from16 v52, v5

    .line 1859
    .line 1860
    iget-wide v5, v0, Ld0/a0;->r:J

    .line 1861
    .line 1862
    move-wide/from16 v54, v5

    .line 1863
    .line 1864
    iget-wide v5, v0, Ld0/a0;->s:J

    .line 1865
    .line 1866
    move-wide/from16 v56, v5

    .line 1867
    .line 1868
    iget-wide v5, v0, Ld0/a0;->t:J

    .line 1869
    .line 1870
    move-wide/from16 v58, v5

    .line 1871
    .line 1872
    move/from16 v60, v2

    .line 1873
    .line 1874
    invoke-direct/range {v34 .. v60}, Ld0/a0;-><init>(LV/T;Ln0/A;JJILd0/n;ZLn0/f0;Lq0/u;Ljava/util/List;Ln0/A;ZIILV/I;JJJJZ)V

    .line 1875
    .line 1876
    .line 1877
    iput-object v1, v11, Ld0/I;->G:Ld0/a0;

    .line 1878
    .line 1879
    :cond_67
    iput-boolean v14, v11, Ld0/I;->R:Z

    .line 1880
    .line 1881
    if-nez v2, :cond_6a

    .line 1882
    .line 1883
    iget-object v0, v11, Ld0/I;->G:Ld0/a0;

    .line 1884
    .line 1885
    iget v0, v0, Ld0/a0;->e:I

    .line 1886
    .line 1887
    const/4 v1, 0x4

    .line 1888
    if-ne v0, v1, :cond_68

    .line 1889
    .line 1890
    goto :goto_3b

    .line 1891
    :cond_68
    if-nez v8, :cond_69

    .line 1892
    .line 1893
    const/4 v1, 0x2

    .line 1894
    if-eq v0, v1, :cond_69

    .line 1895
    .line 1896
    const/4 v1, 0x3

    .line 1897
    if-ne v0, v1, :cond_6a

    .line 1898
    .line 1899
    iget v0, v11, Ld0/I;->T:I

    .line 1900
    .line 1901
    if-eqz v0, :cond_6a

    .line 1902
    .line 1903
    :cond_69
    invoke-virtual {v11, v12, v13}, Ld0/I;->M(J)V

    .line 1904
    .line 1905
    .line 1906
    :cond_6a
    :goto_3b
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 1907
    .line 1908
    .line 1909
    return-void

    .line 1910
    :cond_6b
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 1911
    .line 1912
    const-string v1, "Playback stuck buffering and not loading"

    .line 1913
    .line 1914
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 1915
    .line 1916
    .line 1917
    throw v0

    .line 1918
    :cond_6c
    :goto_3c
    return-void
.end method

.method public final c0(I)V
    .locals 3

    .line 1
    iget-object v0, p0, Ld0/I;->G:Ld0/a0;

    .line 2
    .line 3
    iget v1, v0, Ld0/a0;->e:I

    .line 4
    .line 5
    if-eq v1, p1, :cond_1

    .line 6
    .line 7
    const/4 v1, 0x2

    .line 8
    if-eq p1, v1, :cond_0

    .line 9
    .line 10
    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    .line 11
    .line 12
    .line 13
    .line 14
    .line 15
    iput-wide v1, p0, Ld0/I;->a0:J

    .line 16
    .line 17
    :cond_0
    invoke-virtual {v0, p1}, Ld0/a0;->g(I)Ld0/a0;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    iput-object p1, p0, Ld0/I;->G:Ld0/a0;

    .line 22
    .line 23
    :cond_1
    return-void
.end method

.method public final d(Ln0/y;)V
    .locals 2

    .line 1
    iget-object v0, p0, Ld0/I;->o:LY/u;

    .line 2
    .line 3
    const/16 v1, 0x8

    .line 4
    .line 5
    invoke-virtual {v0, v1, p1}, LY/u;->a(ILjava/lang/Object;)LY/t;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    invoke-virtual {p1}, LY/t;->b()V

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method public final d0()Z
    .locals 2

    .line 1
    iget-object v0, p0, Ld0/I;->G:Ld0/a0;

    .line 2
    .line 3
    iget-boolean v1, v0, Ld0/a0;->l:Z

    .line 4
    .line 5
    if-eqz v1, :cond_0

    .line 6
    .line 7
    iget v0, v0, Ld0/a0;->n:I

    .line 8
    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    const/4 v0, 0x1

    .line 12
    goto :goto_0

    .line 13
    :cond_0
    const/4 v0, 0x0

    .line 14
    :goto_0
    return v0
.end method

.method public final e([ZJ)V
    .locals 23

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-wide/from16 v9, p2

    .line 4
    .line 5
    iget-object v11, v0, Ld0/I;->y:Ld0/P;

    .line 6
    .line 7
    iget-object v12, v11, Ld0/P;->j:Ld0/N;

    .line 8
    .line 9
    iget-object v13, v12, Ld0/N;->o:Lq0/u;

    .line 10
    .line 11
    const/4 v1, 0x0

    .line 12
    :goto_0
    iget-object v15, v0, Ld0/I;->g:[Ld0/f;

    .line 13
    .line 14
    array-length v2, v15

    .line 15
    iget-object v8, v0, Ld0/I;->h:Ljava/util/Set;

    .line 16
    .line 17
    if-ge v1, v2, :cond_1

    .line 18
    .line 19
    invoke-virtual {v13, v1}, Lq0/u;->b(I)Z

    .line 20
    .line 21
    .line 22
    move-result v2

    .line 23
    if-nez v2, :cond_0

    .line 24
    .line 25
    aget-object v2, v15, v1

    .line 26
    .line 27
    invoke-interface {v8, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    move-result v2

    .line 31
    if-eqz v2, :cond_0

    .line 32
    .line 33
    aget-object v2, v15, v1

    .line 34
    .line 35
    invoke-virtual {v2}, Ld0/f;->x()V

    .line 36
    .line 37
    .line 38
    :cond_0
    add-int/lit8 v1, v1, 0x1

    .line 39
    .line 40
    goto :goto_0

    .line 41
    :cond_1
    const/4 v6, 0x0

    .line 42
    :goto_1
    array-length v1, v15

    .line 43
    if-ge v6, v1, :cond_e

    .line 44
    .line 45
    invoke-virtual {v13, v6}, Lq0/u;->b(I)Z

    .line 46
    .line 47
    .line 48
    move-result v1

    .line 49
    if-eqz v1, :cond_c

    .line 50
    .line 51
    aget-boolean v1, p1, v6

    .line 52
    .line 53
    aget-object v4, v15, v6

    .line 54
    .line 55
    invoke-static {v4}, Ld0/I;->r(Ld0/f;)Z

    .line 56
    .line 57
    .line 58
    move-result v2

    .line 59
    if-eqz v2, :cond_2

    .line 60
    .line 61
    goto/16 :goto_a

    .line 62
    .line 63
    :cond_2
    iget-object v2, v11, Ld0/P;->j:Ld0/N;

    .line 64
    .line 65
    iget-object v3, v11, Ld0/P;->i:Ld0/N;

    .line 66
    .line 67
    if-ne v2, v3, :cond_3

    .line 68
    .line 69
    const/4 v5, 0x1

    .line 70
    goto :goto_2

    .line 71
    :cond_3
    const/4 v5, 0x0

    .line 72
    :goto_2
    iget-object v3, v2, Ld0/N;->o:Lq0/u;

    .line 73
    .line 74
    iget-object v14, v3, Lq0/u;->b:[Ld0/g0;

    .line 75
    .line 76
    aget-object v14, v14, v6

    .line 77
    .line 78
    iget-object v3, v3, Lq0/u;->c:[Lq0/r;

    .line 79
    .line 80
    aget-object v3, v3, v6

    .line 81
    .line 82
    if-eqz v3, :cond_4

    .line 83
    .line 84
    invoke-interface {v3}, Lq0/r;->length()I

    .line 85
    .line 86
    .line 87
    move-result v16

    .line 88
    move-object/from16 v17, v11

    .line 89
    .line 90
    move/from16 v7, v16

    .line 91
    .line 92
    goto :goto_3

    .line 93
    :cond_4
    move-object/from16 v17, v11

    .line 94
    .line 95
    const/4 v7, 0x0

    .line 96
    :goto_3
    new-array v11, v7, [LV/o;

    .line 97
    .line 98
    move-object/from16 v18, v13

    .line 99
    .line 100
    const/4 v13, 0x0

    .line 101
    :goto_4
    if-ge v13, v7, :cond_5

    .line 102
    .line 103
    invoke-interface {v3, v13}, Lq0/r;->j(I)LV/o;

    .line 104
    .line 105
    .line 106
    move-result-object v19

    .line 107
    aput-object v19, v11, v13

    .line 108
    .line 109
    add-int/lit8 v13, v13, 0x1

    .line 110
    .line 111
    goto :goto_4

    .line 112
    :cond_5
    invoke-virtual/range {p0 .. p0}, Ld0/I;->d0()Z

    .line 113
    .line 114
    .line 115
    move-result v3

    .line 116
    if-eqz v3, :cond_6

    .line 117
    .line 118
    iget-object v3, v0, Ld0/I;->G:Ld0/a0;

    .line 119
    .line 120
    iget v3, v3, Ld0/a0;->e:I

    .line 121
    .line 122
    const/4 v7, 0x3

    .line 123
    if-ne v3, v7, :cond_6

    .line 124
    .line 125
    const/4 v13, 0x1

    .line 126
    goto :goto_5

    .line 127
    :cond_6
    const/4 v13, 0x0

    .line 128
    :goto_5
    if-nez v1, :cond_7

    .line 129
    .line 130
    if-eqz v13, :cond_7

    .line 131
    .line 132
    const/4 v7, 0x1

    .line 133
    goto :goto_6

    .line 134
    :cond_7
    const/4 v7, 0x0

    .line 135
    :goto_6
    iget v1, v0, Ld0/I;->T:I

    .line 136
    .line 137
    const/4 v3, 0x1

    .line 138
    add-int/2addr v1, v3

    .line 139
    iput v1, v0, Ld0/I;->T:I

    .line 140
    .line 141
    invoke-interface {v8, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 142
    .line 143
    .line 144
    iget-object v1, v2, Ld0/N;->c:[Ln0/Y;

    .line 145
    .line 146
    aget-object v3, v1, v6

    .line 147
    .line 148
    move-object/from16 v19, v12

    .line 149
    .line 150
    move/from16 v20, v13

    .line 151
    .line 152
    iget-wide v12, v2, Ld0/N;->p:J

    .line 153
    .line 154
    iget-object v1, v2, Ld0/N;->g:Ld0/O;

    .line 155
    .line 156
    iget v2, v4, Ld0/f;->n:I

    .line 157
    .line 158
    if-nez v2, :cond_8

    .line 159
    .line 160
    const/4 v2, 0x1

    .line 161
    goto :goto_7

    .line 162
    :cond_8
    const/4 v2, 0x0

    .line 163
    :goto_7
    invoke-static {v2}, LY/l;->i(Z)V

    .line 164
    .line 165
    .line 166
    iput-object v14, v4, Ld0/f;->j:Ld0/g0;

    .line 167
    .line 168
    const/4 v14, 0x1

    .line 169
    iput v14, v4, Ld0/f;->n:I

    .line 170
    .line 171
    invoke-virtual {v4, v7, v5}, Ld0/f;->n(ZZ)V

    .line 172
    .line 173
    .line 174
    iget-object v2, v1, Ld0/O;->a:Ln0/A;

    .line 175
    .line 176
    move-object v1, v4

    .line 177
    move-object/from16 v16, v2

    .line 178
    .line 179
    move-object v2, v11

    .line 180
    move-object v11, v4

    .line 181
    move/from16 v21, v5

    .line 182
    .line 183
    move-wide/from16 v4, p2

    .line 184
    .line 185
    move/from16 v22, v6

    .line 186
    .line 187
    move v14, v7

    .line 188
    move-wide v6, v12

    .line 189
    move-object v12, v8

    .line 190
    move-object/from16 v8, v16

    .line 191
    .line 192
    invoke-virtual/range {v1 .. v8}, Ld0/f;->w([LV/o;Ln0/Y;JJLn0/A;)V

    .line 193
    .line 194
    .line 195
    const/4 v1, 0x0

    .line 196
    iput-boolean v1, v11, Ld0/f;->t:Z

    .line 197
    .line 198
    iput-wide v9, v11, Ld0/f;->r:J

    .line 199
    .line 200
    iput-wide v9, v11, Ld0/f;->s:J

    .line 201
    .line 202
    invoke-virtual {v11, v9, v10, v14}, Ld0/f;->o(JZ)V

    .line 203
    .line 204
    .line 205
    new-instance v2, Ld0/E;

    .line 206
    .line 207
    invoke-direct {v2, v0}, Ld0/E;-><init>(Ld0/I;)V

    .line 208
    .line 209
    .line 210
    const/16 v3, 0xb

    .line 211
    .line 212
    invoke-interface {v11, v3, v2}, Ld0/c0;->c(ILjava/lang/Object;)V

    .line 213
    .line 214
    .line 215
    iget-object v2, v0, Ld0/I;->u:Ld0/l;

    .line 216
    .line 217
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 218
    .line 219
    .line 220
    invoke-virtual {v11}, Ld0/f;->h()Ld0/M;

    .line 221
    .line 222
    .line 223
    move-result-object v3

    .line 224
    const/4 v4, 0x2

    .line 225
    if-eqz v3, :cond_a

    .line 226
    .line 227
    iget-object v5, v2, Ld0/l;->j:Ld0/M;

    .line 228
    .line 229
    if-eq v3, v5, :cond_a

    .line 230
    .line 231
    if-nez v5, :cond_9

    .line 232
    .line 233
    iput-object v3, v2, Ld0/l;->j:Ld0/M;

    .line 234
    .line 235
    iput-object v11, v2, Ld0/l;->i:Ld0/f;

    .line 236
    .line 237
    iget-object v2, v2, Ld0/l;->g:Ld0/i0;

    .line 238
    .line 239
    iget-object v2, v2, Ld0/i0;->k:LV/I;

    .line 240
    .line 241
    check-cast v3, Lf0/C;

    .line 242
    .line 243
    invoke-virtual {v3, v2}, Lf0/C;->d(LV/I;)V

    .line 244
    .line 245
    .line 246
    goto :goto_8

    .line 247
    :cond_9
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 248
    .line 249
    const-string v2, "Multiple renderer media clocks enabled."

    .line 250
    .line 251
    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 252
    .line 253
    .line 254
    new-instance v2, Ld0/n;

    .line 255
    .line 256
    const/16 v3, 0x3e8

    .line 257
    .line 258
    invoke-direct {v2, v4, v1, v3}, Ld0/n;-><init>(ILjava/lang/Exception;I)V

    .line 259
    .line 260
    .line 261
    throw v2

    .line 262
    :cond_a
    :goto_8
    if-eqz v20, :cond_d

    .line 263
    .line 264
    if-eqz v21, :cond_d

    .line 265
    .line 266
    iget v2, v11, Ld0/f;->n:I

    .line 267
    .line 268
    const/4 v3, 0x1

    .line 269
    if-ne v2, v3, :cond_b

    .line 270
    .line 271
    const/4 v7, 0x1

    .line 272
    goto :goto_9

    .line 273
    :cond_b
    const/4 v7, 0x0

    .line 274
    :goto_9
    invoke-static {v7}, LY/l;->i(Z)V

    .line 275
    .line 276
    .line 277
    iput v4, v11, Ld0/f;->n:I

    .line 278
    .line 279
    invoke-virtual {v11}, Ld0/f;->r()V

    .line 280
    .line 281
    .line 282
    goto :goto_b

    .line 283
    :cond_c
    :goto_a
    move/from16 v22, v6

    .line 284
    .line 285
    move-object/from16 v17, v11

    .line 286
    .line 287
    move-object/from16 v19, v12

    .line 288
    .line 289
    move-object/from16 v18, v13

    .line 290
    .line 291
    const/4 v1, 0x0

    .line 292
    move-object v12, v8

    .line 293
    :cond_d
    :goto_b
    add-int/lit8 v6, v22, 0x1

    .line 294
    .line 295
    move-object v8, v12

    .line 296
    move-object/from16 v11, v17

    .line 297
    .line 298
    move-object/from16 v13, v18

    .line 299
    .line 300
    move-object/from16 v12, v19

    .line 301
    .line 302
    goto/16 :goto_1

    .line 303
    .line 304
    :cond_e
    move-object v2, v12

    .line 305
    const/4 v3, 0x1

    .line 306
    iput-boolean v3, v2, Ld0/N;->h:Z

    .line 307
    .line 308
    return-void
.end method

.method public final e0(LV/T;Ln0/A;)Z
    .locals 4

    .line 1
    invoke-virtual {p2}, Ln0/A;->b()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-nez v0, :cond_1

    .line 7
    .line 8
    invoke-virtual {p1}, LV/T;->p()Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    if-eqz v0, :cond_0

    .line 13
    .line 14
    goto :goto_0

    .line 15
    :cond_0
    iget-object p2, p2, Ln0/A;->a:Ljava/lang/Object;

    .line 16
    .line 17
    iget-object v0, p0, Ld0/I;->s:LV/Q;

    .line 18
    .line 19
    invoke-virtual {p1, p2, v0}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 20
    .line 21
    .line 22
    move-result-object p2

    .line 23
    iget p2, p2, LV/Q;->c:I

    .line 24
    .line 25
    iget-object v0, p0, Ld0/I;->r:LV/S;

    .line 26
    .line 27
    invoke-virtual {p1, p2, v0}, LV/T;->n(ILV/S;)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0}, LV/S;->a()Z

    .line 31
    .line 32
    .line 33
    move-result p1

    .line 34
    if-eqz p1, :cond_1

    .line 35
    .line 36
    iget-boolean p1, v0, LV/S;->i:Z

    .line 37
    .line 38
    if-eqz p1, :cond_1

    .line 39
    .line 40
    iget-wide p1, v0, LV/S;->f:J

    .line 41
    .line 42
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    .line 43
    .line 44
    .line 45
    .line 46
    .line 47
    cmp-long v0, p1, v2

    .line 48
    .line 49
    if-eqz v0, :cond_1

    .line 50
    .line 51
    const/4 v1, 0x1

    .line 52
    :cond_1
    :goto_0
    return v1
.end method

.method public final f(LV/T;Ljava/lang/Object;J)J
    .locals 5

    .line 1
    iget-object v0, p0, Ld0/I;->s:LV/Q;

    .line 2
    .line 3
    invoke-virtual {p1, p2, v0}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 4
    .line 5
    .line 6
    move-result-object p2

    .line 7
    iget p2, p2, LV/Q;->c:I

    .line 8
    .line 9
    iget-object v1, p0, Ld0/I;->r:LV/S;

    .line 10
    .line 11
    invoke-virtual {p1, p2, v1}, LV/T;->n(ILV/S;)V

    .line 12
    .line 13
    .line 14
    iget-wide p1, v1, LV/S;->f:J

    .line 15
    .line 16
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    cmp-long v4, p1, v2

    .line 22
    .line 23
    if-eqz v4, :cond_2

    .line 24
    .line 25
    invoke-virtual {v1}, LV/S;->a()Z

    .line 26
    .line 27
    .line 28
    move-result p1

    .line 29
    if-eqz p1, :cond_2

    .line 30
    .line 31
    iget-boolean p1, v1, LV/S;->i:Z

    .line 32
    .line 33
    if-nez p1, :cond_0

    .line 34
    .line 35
    goto :goto_1

    .line 36
    :cond_0
    iget-wide p1, v1, LV/S;->g:J

    .line 37
    .line 38
    cmp-long v4, p1, v2

    .line 39
    .line 40
    if-nez v4, :cond_1

    .line 41
    .line 42
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 43
    .line 44
    .line 45
    move-result-wide p1

    .line 46
    goto :goto_0

    .line 47
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 48
    .line 49
    .line 50
    move-result-wide v2

    .line 51
    add-long/2addr p1, v2

    .line 52
    :goto_0
    iget-wide v1, v1, LV/S;->f:J

    .line 53
    .line 54
    sub-long/2addr p1, v1

    .line 55
    invoke-static {p1, p2}, LY/x;->L(J)J

    .line 56
    .line 57
    .line 58
    move-result-wide p1

    .line 59
    iget-wide v0, v0, LV/Q;->e:J

    .line 60
    .line 61
    add-long/2addr p3, v0

    .line 62
    sub-long/2addr p1, p3

    .line 63
    return-wide p1

    .line 64
    :cond_2
    :goto_1
    return-wide v2
.end method

.method public final f0()V
    .locals 6

    .line 1
    iget-object v0, p0, Ld0/I;->y:Ld0/P;

    .line 2
    .line 3
    iget-object v0, v0, Ld0/P;->i:Ld0/N;

    .line 4
    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    iget-object v0, v0, Ld0/N;->o:Lq0/u;

    .line 9
    .line 10
    const/4 v1, 0x0

    .line 11
    const/4 v2, 0x0

    .line 12
    :goto_0
    iget-object v3, p0, Ld0/I;->g:[Ld0/f;

    .line 13
    .line 14
    array-length v4, v3

    .line 15
    if-ge v2, v4, :cond_3

    .line 16
    .line 17
    invoke-virtual {v0, v2}, Lq0/u;->b(I)Z

    .line 18
    .line 19
    .line 20
    move-result v4

    .line 21
    if-eqz v4, :cond_2

    .line 22
    .line 23
    aget-object v3, v3, v2

    .line 24
    .line 25
    iget v4, v3, Ld0/f;->n:I

    .line 26
    .line 27
    const/4 v5, 0x1

    .line 28
    if-ne v4, v5, :cond_2

    .line 29
    .line 30
    if-ne v4, v5, :cond_1

    .line 31
    .line 32
    goto :goto_1

    .line 33
    :cond_1
    const/4 v5, 0x0

    .line 34
    :goto_1
    invoke-static {v5}, LY/l;->i(Z)V

    .line 35
    .line 36
    .line 37
    const/4 v4, 0x2

    .line 38
    iput v4, v3, Ld0/f;->n:I

    .line 39
    .line 40
    invoke-virtual {v3}, Ld0/f;->r()V

    .line 41
    .line 42
    .line 43
    :cond_2
    add-int/lit8 v2, v2, 0x1

    .line 44
    .line 45
    goto :goto_0

    .line 46
    :cond_3
    return-void
.end method

.method public final g(LV/T;)Landroid/util/Pair;
    .locals 9

    .line 1
    invoke-virtual {p1}, LV/T;->p()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const-wide/16 v1, 0x0

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    sget-object p1, Ld0/a0;->u:Ln0/A;

    .line 10
    .line 11
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    invoke-static {p1, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    return-object p1

    .line 20
    :cond_0
    iget-boolean v0, p0, Ld0/I;->P:Z

    .line 21
    .line 22
    invoke-virtual {p1, v0}, LV/T;->a(Z)I

    .line 23
    .line 24
    .line 25
    move-result v6

    .line 26
    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    .line 27
    .line 28
    .line 29
    .line 30
    .line 31
    iget-object v4, p0, Ld0/I;->r:LV/S;

    .line 32
    .line 33
    iget-object v5, p0, Ld0/I;->s:LV/Q;

    .line 34
    .line 35
    move-object v3, p1

    .line 36
    invoke-virtual/range {v3 .. v8}, LV/T;->i(LV/S;LV/Q;IJ)Landroid/util/Pair;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    iget-object v3, p0, Ld0/I;->y:Ld0/P;

    .line 41
    .line 42
    iget-object v4, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 43
    .line 44
    invoke-virtual {v3, p1, v4, v1, v2}, Ld0/P;->n(LV/T;Ljava/lang/Object;J)Ln0/A;

    .line 45
    .line 46
    .line 47
    move-result-object v3

    .line 48
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 49
    .line 50
    check-cast v0, Ljava/lang/Long;

    .line 51
    .line 52
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    .line 53
    .line 54
    .line 55
    move-result-wide v4

    .line 56
    invoke-virtual {v3}, Ln0/A;->b()Z

    .line 57
    .line 58
    .line 59
    move-result v0

    .line 60
    if-eqz v0, :cond_1

    .line 61
    .line 62
    iget-object v0, v3, Ln0/A;->a:Ljava/lang/Object;

    .line 63
    .line 64
    iget-object v4, p0, Ld0/I;->s:LV/Q;

    .line 65
    .line 66
    invoke-virtual {p1, v0, v4}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 67
    .line 68
    .line 69
    iget p1, v3, Ln0/A;->b:I

    .line 70
    .line 71
    invoke-virtual {v4, p1}, LV/Q;->e(I)I

    .line 72
    .line 73
    .line 74
    move-result p1

    .line 75
    iget v0, v3, Ln0/A;->c:I

    .line 76
    .line 77
    if-ne v0, p1, :cond_2

    .line 78
    .line 79
    iget-object p1, v4, LV/Q;->g:LV/b;

    .line 80
    .line 81
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 82
    .line 83
    .line 84
    goto :goto_0

    .line 85
    :cond_1
    move-wide v1, v4

    .line 86
    :cond_2
    :goto_0
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 87
    .line 88
    .line 89
    move-result-object p1

    .line 90
    invoke-static {v3, p1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 91
    .line 92
    .line 93
    move-result-object p1

    .line 94
    return-object p1
.end method

.method public final g0(ZZ)V
    .locals 2

    .line 1
    const/4 v0, 0x1

    .line 2
    const/4 v1, 0x0

    .line 3
    if-nez p1, :cond_1

    .line 4
    .line 5
    iget-boolean p1, p0, Ld0/I;->Q:Z

    .line 6
    .line 7
    if-nez p1, :cond_0

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    const/4 p1, 0x0

    .line 11
    goto :goto_1

    .line 12
    :cond_1
    :goto_0
    const/4 p1, 0x1

    .line 13
    :goto_1
    invoke-virtual {p0, p1, v1, v0, v1}, Ld0/I;->G(ZZZZ)V

    .line 14
    .line 15
    .line 16
    iget-object p1, p0, Ld0/I;->H:Lb1/w;

    .line 17
    .line 18
    invoke-virtual {p1, p2}, Lb1/w;->f(I)V

    .line 19
    .line 20
    .line 21
    iget-object p1, p0, Ld0/I;->m:Ld0/k;

    .line 22
    .line 23
    iget-object p2, p0, Ld0/I;->C:Le0/l;

    .line 24
    .line 25
    iget-object v1, p1, Ld0/k;->i:Ljava/util/HashMap;

    .line 26
    .line 27
    invoke-virtual {v1, p2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object p2

    .line 31
    if-eqz p2, :cond_2

    .line 32
    .line 33
    invoke-virtual {p1}, Ld0/k;->d()V

    .line 34
    .line 35
    .line 36
    :cond_2
    invoke-virtual {p0, v0}, Ld0/I;->c0(I)V

    .line 37
    .line 38
    .line 39
    return-void
.end method

.method public final h(J)J
    .locals 7

    .line 1
    iget-object v0, p0, Ld0/I;->y:Ld0/P;

    .line 2
    .line 3
    iget-object v0, v0, Ld0/P;->k:Ld0/N;

    .line 4
    .line 5
    const-wide/16 v1, 0x0

    .line 6
    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    return-wide v1

    .line 10
    :cond_0
    iget-wide v3, p0, Ld0/I;->V:J

    .line 11
    .line 12
    iget-wide v5, v0, Ld0/N;->p:J

    .line 13
    .line 14
    sub-long/2addr v3, v5

    .line 15
    sub-long/2addr p1, v3

    .line 16
    invoke-static {v1, v2, p1, p2}, Ljava/lang/Math;->max(JJ)J

    .line 17
    .line 18
    .line 19
    move-result-wide p1

    .line 20
    return-wide p1
.end method

.method public final h0()V
    .locals 8

    .line 1
    iget-object v0, p0, Ld0/I;->u:Ld0/l;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    iput-boolean v1, v0, Ld0/l;->l:Z

    .line 5
    .line 6
    iget-object v0, v0, Ld0/l;->g:Ld0/i0;

    .line 7
    .line 8
    iget-boolean v2, v0, Ld0/i0;->h:Z

    .line 9
    .line 10
    if-eqz v2, :cond_0

    .line 11
    .line 12
    invoke-virtual {v0}, Ld0/i0;->e()J

    .line 13
    .line 14
    .line 15
    move-result-wide v2

    .line 16
    invoke-virtual {v0, v2, v3}, Ld0/i0;->c(J)V

    .line 17
    .line 18
    .line 19
    iput-boolean v1, v0, Ld0/i0;->h:Z

    .line 20
    .line 21
    :cond_0
    iget-object v0, p0, Ld0/I;->g:[Ld0/f;

    .line 22
    .line 23
    array-length v2, v0

    .line 24
    const/4 v3, 0x0

    .line 25
    :goto_0
    if-ge v3, v2, :cond_3

    .line 26
    .line 27
    aget-object v4, v0, v3

    .line 28
    .line 29
    invoke-static {v4}, Ld0/I;->r(Ld0/f;)Z

    .line 30
    .line 31
    .line 32
    move-result v5

    .line 33
    if-eqz v5, :cond_2

    .line 34
    .line 35
    iget v5, v4, Ld0/f;->n:I

    .line 36
    .line 37
    const/4 v6, 0x2

    .line 38
    if-ne v5, v6, :cond_2

    .line 39
    .line 40
    const/4 v7, 0x1

    .line 41
    if-ne v5, v6, :cond_1

    .line 42
    .line 43
    const/4 v5, 0x1

    .line 44
    goto :goto_1

    .line 45
    :cond_1
    const/4 v5, 0x0

    .line 46
    :goto_1
    invoke-static {v5}, LY/l;->i(Z)V

    .line 47
    .line 48
    .line 49
    iput v7, v4, Ld0/f;->n:I

    .line 50
    .line 51
    invoke-virtual {v4}, Ld0/f;->s()V

    .line 52
    .line 53
    .line 54
    :cond_2
    add-int/lit8 v3, v3, 0x1

    .line 55
    .line 56
    goto :goto_0

    .line 57
    :cond_3
    return-void
.end method

.method public final handleMessage(Landroid/os/Message;)Z
    .locals 27

    .line 1
    move-object/from16 v11, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    const-string v2, "Playback error"

    .line 6
    .line 7
    const-string v3, "ExoPlayerImplInternal"

    .line 8
    .line 9
    const/4 v12, 0x1

    .line 10
    const/16 v4, 0x3e8

    .line 11
    .line 12
    const/4 v13, 0x0

    .line 13
    :try_start_0
    iget v5, v1, Landroid/os/Message;->what:I

    .line 14
    .line 15
    packed-switch v5, :pswitch_data_0

    .line 16
    .line 17
    .line 18
    :pswitch_0
    return v13

    .line 19
    :pswitch_1
    invoke-virtual/range {p0 .. p0}, Ld0/I;->A()V

    .line 20
    .line 21
    .line 22
    goto/16 :goto_4

    .line 23
    .line 24
    :catch_0
    move-exception v0

    .line 25
    move-object v1, v0

    .line 26
    goto/16 :goto_5

    .line 27
    .line 28
    :catch_1
    move-exception v0

    .line 29
    move-object v1, v0

    .line 30
    goto/16 :goto_6

    .line 31
    .line 32
    :catch_2
    move-exception v0

    .line 33
    move-object v1, v0

    .line 34
    goto/16 :goto_7

    .line 35
    .line 36
    :catch_3
    move-exception v0

    .line 37
    move-object v1, v0

    .line 38
    goto/16 :goto_8

    .line 39
    .line 40
    :catch_4
    move-exception v0

    .line 41
    move-object v1, v0

    .line 42
    goto/16 :goto_9

    .line 43
    .line 44
    :catch_5
    move-exception v0

    .line 45
    move-object v1, v0

    .line 46
    goto/16 :goto_b

    .line 47
    .line 48
    :catch_6
    move-exception v0

    .line 49
    move-object v1, v0

    .line 50
    goto/16 :goto_c

    .line 51
    .line 52
    :pswitch_2
    iget-object v1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 53
    .line 54
    check-cast v1, Ld0/r;

    .line 55
    .line 56
    invoke-virtual {v11, v1}, Ld0/I;->Y(Ld0/r;)V

    .line 57
    .line 58
    .line 59
    goto/16 :goto_4

    .line 60
    .line 61
    :pswitch_3
    iget v5, v1, Landroid/os/Message;->arg1:I

    .line 62
    .line 63
    iget v6, v1, Landroid/os/Message;->arg2:I

    .line 64
    .line 65
    iget-object v1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 66
    .line 67
    check-cast v1, Ljava/util/List;

    .line 68
    .line 69
    invoke-virtual {v11, v5, v6, v1}, Ld0/I;->k0(IILjava/util/List;)V

    .line 70
    .line 71
    .line 72
    goto/16 :goto_4

    .line 73
    .line 74
    :pswitch_4
    invoke-virtual/range {p0 .. p0}, Ld0/I;->F()V

    .line 75
    .line 76
    .line 77
    invoke-virtual {v11, v12}, Ld0/I;->N(Z)V

    .line 78
    .line 79
    .line 80
    goto/16 :goto_4

    .line 81
    .line 82
    :pswitch_5
    invoke-virtual/range {p0 .. p0}, Ld0/I;->F()V

    .line 83
    .line 84
    .line 85
    invoke-virtual {v11, v12}, Ld0/I;->N(Z)V

    .line 86
    .line 87
    .line 88
    goto/16 :goto_4

    .line 89
    .line 90
    :pswitch_6
    iget v1, v1, Landroid/os/Message;->arg1:I

    .line 91
    .line 92
    if-eqz v1, :cond_0

    .line 93
    .line 94
    const/4 v1, 0x1

    .line 95
    goto :goto_0

    .line 96
    :cond_0
    const/4 v1, 0x0

    .line 97
    :goto_0
    invoke-virtual {v11, v1}, Ld0/I;->V(Z)V

    .line 98
    .line 99
    .line 100
    goto/16 :goto_4

    .line 101
    .line 102
    :pswitch_7
    invoke-virtual/range {p0 .. p0}, Ld0/I;->y()V

    .line 103
    .line 104
    .line 105
    goto/16 :goto_4

    .line 106
    .line 107
    :pswitch_8
    iget-object v1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 108
    .line 109
    check-cast v1, Ln0/b0;

    .line 110
    .line 111
    invoke-virtual {v11, v1}, Ld0/I;->b0(Ln0/b0;)V

    .line 112
    .line 113
    .line 114
    goto/16 :goto_4

    .line 115
    .line 116
    :pswitch_9
    iget v5, v1, Landroid/os/Message;->arg1:I

    .line 117
    .line 118
    iget v6, v1, Landroid/os/Message;->arg2:I

    .line 119
    .line 120
    iget-object v1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 121
    .line 122
    check-cast v1, Ln0/b0;

    .line 123
    .line 124
    invoke-virtual {v11, v5, v6, v1}, Ld0/I;->E(IILn0/b0;)V

    .line 125
    .line 126
    .line 127
    goto/16 :goto_4

    .line 128
    .line 129
    :pswitch_a
    iget-object v1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 130
    .line 131
    invoke-static {v1}, LR/y;->a(Ljava/lang/Object;)V

    .line 132
    .line 133
    .line 134
    invoke-virtual/range {p0 .. p0}, Ld0/I;->z()V

    .line 135
    .line 136
    .line 137
    const/4 v1, 0x0

    .line 138
    throw v1

    .line 139
    :pswitch_b
    iget-object v5, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 140
    .line 141
    check-cast v5, Ld0/F;

    .line 142
    .line 143
    iget v1, v1, Landroid/os/Message;->arg1:I

    .line 144
    .line 145
    invoke-virtual {v11, v5, v1}, Ld0/I;->a(Ld0/F;I)V

    .line 146
    .line 147
    .line 148
    goto/16 :goto_4

    .line 149
    .line 150
    :pswitch_c
    iget-object v1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 151
    .line 152
    check-cast v1, Ld0/F;

    .line 153
    .line 154
    invoke-virtual {v11, v1}, Ld0/I;->U(Ld0/F;)V

    .line 155
    .line 156
    .line 157
    goto/16 :goto_4

    .line 158
    .line 159
    :pswitch_d
    iget-object v1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 160
    .line 161
    check-cast v1, LV/I;

    .line 162
    .line 163
    iget v5, v1, LV/I;->a:F

    .line 164
    .line 165
    invoke-virtual {v11, v1, v5, v12, v13}, Ld0/I;->n(LV/I;FZZ)V

    .line 166
    .line 167
    .line 168
    goto/16 :goto_4

    .line 169
    .line 170
    :pswitch_e
    iget-object v1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 171
    .line 172
    check-cast v1, Ld0/d0;

    .line 173
    .line 174
    invoke-virtual {v11, v1}, Ld0/I;->R(Ld0/d0;)V

    .line 175
    .line 176
    .line 177
    goto/16 :goto_4

    .line 178
    .line 179
    :pswitch_f
    iget-object v1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 180
    .line 181
    check-cast v1, Ld0/d0;

    .line 182
    .line 183
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 184
    .line 185
    .line 186
    invoke-virtual {v11, v1}, Ld0/I;->Q(Ld0/d0;)V

    .line 187
    .line 188
    .line 189
    goto/16 :goto_4

    .line 190
    .line 191
    :pswitch_10
    iget v5, v1, Landroid/os/Message;->arg1:I

    .line 192
    .line 193
    if-eqz v5, :cond_1

    .line 194
    .line 195
    const/4 v5, 0x1

    .line 196
    goto :goto_1

    .line 197
    :cond_1
    const/4 v5, 0x0

    .line 198
    :goto_1
    iget-object v1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 199
    .line 200
    check-cast v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 201
    .line 202
    invoke-virtual {v11, v5, v1}, Ld0/I;->T(ZLjava/util/concurrent/atomic/AtomicBoolean;)V

    .line 203
    .line 204
    .line 205
    goto :goto_4

    .line 206
    :pswitch_11
    iget v1, v1, Landroid/os/Message;->arg1:I

    .line 207
    .line 208
    if-eqz v1, :cond_2

    .line 209
    .line 210
    const/4 v1, 0x1

    .line 211
    goto :goto_2

    .line 212
    :cond_2
    const/4 v1, 0x0

    .line 213
    :goto_2
    invoke-virtual {v11, v1}, Ld0/I;->a0(Z)V

    .line 214
    .line 215
    .line 216
    goto :goto_4

    .line 217
    :pswitch_12
    iget v1, v1, Landroid/os/Message;->arg1:I

    .line 218
    .line 219
    invoke-virtual {v11, v1}, Ld0/I;->Z(I)V

    .line 220
    .line 221
    .line 222
    goto :goto_4

    .line 223
    :pswitch_13
    invoke-virtual/range {p0 .. p0}, Ld0/I;->F()V

    .line 224
    .line 225
    .line 226
    goto :goto_4

    .line 227
    :pswitch_14
    iget-object v1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 228
    .line 229
    check-cast v1, Ln0/y;

    .line 230
    .line 231
    invoke-virtual {v11, v1}, Ld0/I;->i(Ln0/y;)V

    .line 232
    .line 233
    .line 234
    goto :goto_4

    .line 235
    :pswitch_15
    iget-object v1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 236
    .line 237
    check-cast v1, Ln0/y;

    .line 238
    .line 239
    invoke-virtual {v11, v1}, Ld0/I;->m(Ln0/y;)V

    .line 240
    .line 241
    .line 242
    goto :goto_4

    .line 243
    :pswitch_16
    invoke-virtual/range {p0 .. p0}, Ld0/I;->C()V

    .line 244
    .line 245
    .line 246
    return v12

    .line 247
    :pswitch_17
    invoke-virtual {v11, v13, v12}, Ld0/I;->g0(ZZ)V

    .line 248
    .line 249
    .line 250
    goto :goto_4

    .line 251
    :pswitch_18
    iget-object v1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 252
    .line 253
    check-cast v1, Ld0/h0;

    .line 254
    .line 255
    iput-object v1, v11, Ld0/I;->F:Ld0/h0;

    .line 256
    .line 257
    goto :goto_4

    .line 258
    :pswitch_19
    iget-object v1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 259
    .line 260
    check-cast v1, LV/I;

    .line 261
    .line 262
    invoke-virtual {v11, v1}, Ld0/I;->X(LV/I;)V

    .line 263
    .line 264
    .line 265
    goto :goto_4

    .line 266
    :pswitch_1a
    iget-object v1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 267
    .line 268
    check-cast v1, Ld0/H;

    .line 269
    .line 270
    invoke-virtual {v11, v1}, Ld0/I;->O(Ld0/H;)V

    .line 271
    .line 272
    .line 273
    goto :goto_4

    .line 274
    :pswitch_1b
    invoke-virtual/range {p0 .. p0}, Ld0/I;->c()V

    .line 275
    .line 276
    .line 277
    goto :goto_4

    .line 278
    :pswitch_1c
    iget v5, v1, Landroid/os/Message;->arg1:I

    .line 279
    .line 280
    if-eqz v5, :cond_3

    .line 281
    .line 282
    const/4 v5, 0x1

    .line 283
    goto :goto_3

    .line 284
    :cond_3
    const/4 v5, 0x0

    .line 285
    :goto_3
    iget v1, v1, Landroid/os/Message;->arg2:I

    .line 286
    .line 287
    shr-int/lit8 v6, v1, 0x4

    .line 288
    .line 289
    and-int/lit8 v1, v1, 0xf

    .line 290
    .line 291
    invoke-virtual {v11, v6, v1, v5, v12}, Ld0/I;->W(IIZZ)V
    :try_end_0
    .catch Ld0/n; {:try_start_0 .. :try_end_0} :catch_6
    .catch Lg0/b; {:try_start_0 .. :try_end_0} :catch_5
    .catch LV/G; {:try_start_0 .. :try_end_0} :catch_4
    .catch La0/i; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ln0/b; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 292
    .line 293
    .line 294
    :goto_4
    const/4 v1, 0x1

    .line 295
    goto/16 :goto_10

    .line 296
    .line 297
    :goto_5
    instance-of v5, v1, Ljava/lang/IllegalStateException;

    .line 298
    .line 299
    if-nez v5, :cond_4

    .line 300
    .line 301
    instance-of v5, v1, Ljava/lang/IllegalArgumentException;

    .line 302
    .line 303
    if-eqz v5, :cond_5

    .line 304
    .line 305
    :cond_4
    const/16 v4, 0x3ec

    .line 306
    .line 307
    :cond_5
    new-instance v5, Ld0/n;

    .line 308
    .line 309
    const/4 v6, 0x2

    .line 310
    invoke-direct {v5, v6, v1, v4}, Ld0/n;-><init>(ILjava/lang/Exception;I)V

    .line 311
    .line 312
    .line 313
    invoke-static {v3, v2, v5}, LY/l;->o(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 314
    .line 315
    .line 316
    invoke-virtual {v11, v12, v13}, Ld0/I;->g0(ZZ)V

    .line 317
    .line 318
    .line 319
    iget-object v1, v11, Ld0/I;->G:Ld0/a0;

    .line 320
    .line 321
    invoke-virtual {v1, v5}, Ld0/a0;->e(Ld0/n;)Ld0/a0;

    .line 322
    .line 323
    .line 324
    move-result-object v1

    .line 325
    iput-object v1, v11, Ld0/I;->G:Ld0/a0;

    .line 326
    .line 327
    goto :goto_4

    .line 328
    :goto_6
    const/16 v2, 0x7d0

    .line 329
    .line 330
    invoke-virtual {v11, v2, v1}, Ld0/I;->j(ILjava/io/IOException;)V

    .line 331
    .line 332
    .line 333
    goto :goto_4

    .line 334
    :goto_7
    const/16 v2, 0x3ea

    .line 335
    .line 336
    invoke-virtual {v11, v2, v1}, Ld0/I;->j(ILjava/io/IOException;)V

    .line 337
    .line 338
    .line 339
    goto :goto_4

    .line 340
    :goto_8
    iget v2, v1, La0/i;->g:I

    .line 341
    .line 342
    invoke-virtual {v11, v2, v1}, Ld0/I;->j(ILjava/io/IOException;)V

    .line 343
    .line 344
    .line 345
    goto :goto_4

    .line 346
    :goto_9
    iget-boolean v2, v1, LV/G;->g:Z

    .line 347
    .line 348
    iget v3, v1, LV/G;->h:I

    .line 349
    .line 350
    if-ne v3, v12, :cond_7

    .line 351
    .line 352
    if-eqz v2, :cond_6

    .line 353
    .line 354
    const/16 v2, 0xbb9

    .line 355
    .line 356
    const/16 v4, 0xbb9

    .line 357
    .line 358
    goto :goto_a

    .line 359
    :cond_6
    const/16 v2, 0xbbb

    .line 360
    .line 361
    const/16 v4, 0xbbb

    .line 362
    .line 363
    goto :goto_a

    .line 364
    :cond_7
    const/4 v5, 0x4

    .line 365
    if-ne v3, v5, :cond_9

    .line 366
    .line 367
    if-eqz v2, :cond_8

    .line 368
    .line 369
    const/16 v2, 0xbba

    .line 370
    .line 371
    const/16 v4, 0xbba

    .line 372
    .line 373
    goto :goto_a

    .line 374
    :cond_8
    const/16 v2, 0xbbc

    .line 375
    .line 376
    const/16 v4, 0xbbc

    .line 377
    .line 378
    :cond_9
    :goto_a
    invoke-virtual {v11, v4, v1}, Ld0/I;->j(ILjava/io/IOException;)V

    .line 379
    .line 380
    .line 381
    goto :goto_4

    .line 382
    :goto_b
    iget v2, v1, Lg0/b;->g:I

    .line 383
    .line 384
    invoke-virtual {v11, v2, v1}, Ld0/I;->j(ILjava/io/IOException;)V

    .line 385
    .line 386
    .line 387
    goto :goto_4

    .line 388
    :goto_c
    iget v4, v1, Ld0/n;->i:I

    .line 389
    .line 390
    iget-object v5, v11, Ld0/I;->y:Ld0/P;

    .line 391
    .line 392
    if-ne v4, v12, :cond_a

    .line 393
    .line 394
    iget-object v4, v5, Ld0/P;->j:Ld0/N;

    .line 395
    .line 396
    if-eqz v4, :cond_a

    .line 397
    .line 398
    iget-object v4, v4, Ld0/N;->g:Ld0/O;

    .line 399
    .line 400
    new-instance v6, Ld0/n;

    .line 401
    .line 402
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 403
    .line 404
    .line 405
    move-result-object v15

    .line 406
    invoke-virtual {v1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 407
    .line 408
    .line 409
    move-result-object v16

    .line 410
    iget-wide v7, v1, LV/H;->h:J

    .line 411
    .line 412
    iget-boolean v9, v1, Ld0/n;->o:Z

    .line 413
    .line 414
    iget v10, v1, LV/H;->g:I

    .line 415
    .line 416
    iget v14, v1, Ld0/n;->i:I

    .line 417
    .line 418
    iget-object v13, v1, Ld0/n;->j:Ljava/lang/String;

    .line 419
    .line 420
    iget v12, v1, Ld0/n;->k:I

    .line 421
    .line 422
    move-object/from16 p1, v5

    .line 423
    .line 424
    iget-object v5, v1, Ld0/n;->l:LV/o;

    .line 425
    .line 426
    iget v1, v1, Ld0/n;->m:I

    .line 427
    .line 428
    iget-object v4, v4, Ld0/O;->a:Ln0/A;

    .line 429
    .line 430
    move/from16 v18, v14

    .line 431
    .line 432
    move-object v14, v6

    .line 433
    move/from16 v17, v10

    .line 434
    .line 435
    move-object/from16 v19, v13

    .line 436
    .line 437
    move/from16 v20, v12

    .line 438
    .line 439
    move-object/from16 v21, v5

    .line 440
    .line 441
    move/from16 v22, v1

    .line 442
    .line 443
    move-object/from16 v23, v4

    .line 444
    .line 445
    move-wide/from16 v24, v7

    .line 446
    .line 447
    move/from16 v26, v9

    .line 448
    .line 449
    invoke-direct/range {v14 .. v26}, Ld0/n;-><init>(Ljava/lang/String;Ljava/lang/Throwable;IILjava/lang/String;ILV/o;ILn0/A;JZ)V

    .line 450
    .line 451
    .line 452
    move-object v1, v6

    .line 453
    goto :goto_d

    .line 454
    :cond_a
    move-object/from16 p1, v5

    .line 455
    .line 456
    :goto_d
    iget-boolean v4, v1, Ld0/n;->o:Z

    .line 457
    .line 458
    if-eqz v4, :cond_d

    .line 459
    .line 460
    iget-object v4, v11, Ld0/I;->Z:Ld0/n;

    .line 461
    .line 462
    if-eqz v4, :cond_b

    .line 463
    .line 464
    const/16 v4, 0x138c

    .line 465
    .line 466
    iget v5, v1, LV/H;->g:I

    .line 467
    .line 468
    if-eq v5, v4, :cond_b

    .line 469
    .line 470
    const/16 v4, 0x138b

    .line 471
    .line 472
    if-ne v5, v4, :cond_d

    .line 473
    .line 474
    :cond_b
    const-string v2, "Recoverable renderer error"

    .line 475
    .line 476
    invoke-static {v3, v2, v1}, LY/l;->A(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 477
    .line 478
    .line 479
    iget-object v2, v11, Ld0/I;->Z:Ld0/n;

    .line 480
    .line 481
    if-eqz v2, :cond_c

    .line 482
    .line 483
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 484
    .line 485
    .line 486
    iget-object v1, v11, Ld0/I;->Z:Ld0/n;

    .line 487
    .line 488
    goto :goto_e

    .line 489
    :cond_c
    iput-object v1, v11, Ld0/I;->Z:Ld0/n;

    .line 490
    .line 491
    :goto_e
    const/16 v2, 0x19

    .line 492
    .line 493
    iget-object v3, v11, Ld0/I;->o:LY/u;

    .line 494
    .line 495
    invoke-virtual {v3, v2, v1}, LY/u;->a(ILjava/lang/Object;)LY/t;

    .line 496
    .line 497
    .line 498
    move-result-object v1

    .line 499
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 500
    .line 501
    .line 502
    iget-object v2, v1, LY/t;->a:Landroid/os/Message;

    .line 503
    .line 504
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 505
    .line 506
    .line 507
    iget-object v3, v3, LY/u;->a:Landroid/os/Handler;

    .line 508
    .line 509
    invoke-virtual {v3, v2}, Landroid/os/Handler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    .line 510
    .line 511
    .line 512
    invoke-virtual {v1}, LY/t;->a()V

    .line 513
    .line 514
    .line 515
    goto/16 :goto_4

    .line 516
    .line 517
    :cond_d
    iget-object v4, v11, Ld0/I;->Z:Ld0/n;

    .line 518
    .line 519
    if-eqz v4, :cond_e

    .line 520
    .line 521
    invoke-virtual {v4, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 522
    .line 523
    .line 524
    iget-object v1, v11, Ld0/I;->Z:Ld0/n;

    .line 525
    .line 526
    :cond_e
    move-object v12, v1

    .line 527
    invoke-static {v3, v2, v12}, LY/l;->o(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 528
    .line 529
    .line 530
    iget v1, v12, Ld0/n;->i:I

    .line 531
    .line 532
    const/4 v2, 0x1

    .line 533
    if-ne v1, v2, :cond_10

    .line 534
    .line 535
    move-object/from16 v1, p1

    .line 536
    .line 537
    iget-object v2, v1, Ld0/P;->i:Ld0/N;

    .line 538
    .line 539
    iget-object v3, v1, Ld0/P;->j:Ld0/N;

    .line 540
    .line 541
    if-eq v2, v3, :cond_10

    .line 542
    .line 543
    :goto_f
    iget-object v2, v1, Ld0/P;->i:Ld0/N;

    .line 544
    .line 545
    iget-object v3, v1, Ld0/P;->j:Ld0/N;

    .line 546
    .line 547
    if-eq v2, v3, :cond_f

    .line 548
    .line 549
    invoke-virtual {v1}, Ld0/P;->a()Ld0/N;

    .line 550
    .line 551
    .line 552
    goto :goto_f

    .line 553
    :cond_f
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 554
    .line 555
    .line 556
    invoke-virtual/range {p0 .. p0}, Ld0/I;->v()V

    .line 557
    .line 558
    .line 559
    iget-object v1, v2, Ld0/N;->g:Ld0/O;

    .line 560
    .line 561
    const/4 v9, 0x1

    .line 562
    const/4 v10, 0x0

    .line 563
    iget-object v2, v1, Ld0/O;->a:Ln0/A;

    .line 564
    .line 565
    iget-wide v7, v1, Ld0/O;->b:J

    .line 566
    .line 567
    iget-wide v5, v1, Ld0/O;->c:J

    .line 568
    .line 569
    move-object/from16 v1, p0

    .line 570
    .line 571
    move-wide v3, v7

    .line 572
    invoke-virtual/range {v1 .. v10}, Ld0/I;->p(Ln0/A;JJJZI)Ld0/a0;

    .line 573
    .line 574
    .line 575
    move-result-object v1

    .line 576
    iput-object v1, v11, Ld0/I;->G:Ld0/a0;

    .line 577
    .line 578
    :cond_10
    const/4 v1, 0x1

    .line 579
    const/4 v2, 0x0

    .line 580
    invoke-virtual {v11, v1, v2}, Ld0/I;->g0(ZZ)V

    .line 581
    .line 582
    .line 583
    iget-object v2, v11, Ld0/I;->G:Ld0/a0;

    .line 584
    .line 585
    invoke-virtual {v2, v12}, Ld0/a0;->e(Ld0/n;)Ld0/a0;

    .line 586
    .line 587
    .line 588
    move-result-object v2

    .line 589
    iput-object v2, v11, Ld0/I;->G:Ld0/a0;

    .line 590
    .line 591
    :goto_10
    invoke-virtual/range {p0 .. p0}, Ld0/I;->v()V

    .line 592
    .line 593
    .line 594
    return v1

    .line 595
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public final i(Ln0/y;)V
    .locals 4

    .line 1
    iget-object v0, p0, Ld0/I;->y:Ld0/P;

    .line 2
    .line 3
    iget-object v1, v0, Ld0/P;->k:Ld0/N;

    .line 4
    .line 5
    if-eqz v1, :cond_2

    .line 6
    .line 7
    iget-object v2, v1, Ld0/N;->a:Ljava/lang/Object;

    .line 8
    .line 9
    if-ne v2, p1, :cond_2

    .line 10
    .line 11
    iget-wide v2, p0, Ld0/I;->V:J

    .line 12
    .line 13
    if-eqz v1, :cond_1

    .line 14
    .line 15
    iget-object p1, v1, Ld0/N;->m:Ld0/N;

    .line 16
    .line 17
    if-nez p1, :cond_0

    .line 18
    .line 19
    const/4 p1, 0x1

    .line 20
    goto :goto_0

    .line 21
    :cond_0
    const/4 p1, 0x0

    .line 22
    :goto_0
    invoke-static {p1}, LY/l;->i(Z)V

    .line 23
    .line 24
    .line 25
    iget-boolean p1, v1, Ld0/N;->e:Z

    .line 26
    .line 27
    if-eqz p1, :cond_1

    .line 28
    .line 29
    iget-object p1, v1, Ld0/N;->a:Ljava/lang/Object;

    .line 30
    .line 31
    iget-wide v0, v1, Ld0/N;->p:J

    .line 32
    .line 33
    sub-long/2addr v2, v0

    .line 34
    invoke-interface {p1, v2, v3}, Ln0/a0;->t(J)V

    .line 35
    .line 36
    .line 37
    :cond_1
    invoke-virtual {p0}, Ld0/I;->t()V

    .line 38
    .line 39
    .line 40
    goto :goto_1

    .line 41
    :cond_2
    iget-object v0, v0, Ld0/P;->l:Ld0/N;

    .line 42
    .line 43
    if-eqz v0, :cond_3

    .line 44
    .line 45
    iget-object v0, v0, Ld0/N;->a:Ljava/lang/Object;

    .line 46
    .line 47
    if-ne v0, p1, :cond_3

    .line 48
    .line 49
    invoke-virtual {p0}, Ld0/I;->u()V

    .line 50
    .line 51
    .line 52
    :cond_3
    :goto_1
    return-void
.end method

.method public final i0()V
    .locals 31

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Ld0/I;->y:Ld0/P;

    .line 4
    .line 5
    iget-object v1, v1, Ld0/P;->k:Ld0/N;

    .line 6
    .line 7
    iget-boolean v2, v0, Ld0/I;->N:Z

    .line 8
    .line 9
    if-nez v2, :cond_1

    .line 10
    .line 11
    if-eqz v1, :cond_0

    .line 12
    .line 13
    iget-object v1, v1, Ld0/N;->a:Ljava/lang/Object;

    .line 14
    .line 15
    invoke-interface {v1}, Ln0/a0;->a()Z

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    if-eqz v1, :cond_0

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_0
    const/4 v1, 0x0

    .line 23
    const/4 v11, 0x0

    .line 24
    goto :goto_1

    .line 25
    :cond_1
    :goto_0
    const/4 v1, 0x1

    .line 26
    const/4 v11, 0x1

    .line 27
    :goto_1
    iget-object v1, v0, Ld0/I;->G:Ld0/a0;

    .line 28
    .line 29
    iget-boolean v2, v1, Ld0/a0;->g:Z

    .line 30
    .line 31
    if-eq v11, v2, :cond_2

    .line 32
    .line 33
    new-instance v15, Ld0/a0;

    .line 34
    .line 35
    move-object v2, v15

    .line 36
    iget-object v3, v1, Ld0/a0;->a:LV/T;

    .line 37
    .line 38
    iget-object v4, v1, Ld0/a0;->b:Ln0/A;

    .line 39
    .line 40
    iget-wide v5, v1, Ld0/a0;->c:J

    .line 41
    .line 42
    iget-wide v7, v1, Ld0/a0;->d:J

    .line 43
    .line 44
    iget v9, v1, Ld0/a0;->e:I

    .line 45
    .line 46
    iget-object v10, v1, Ld0/a0;->f:Ld0/n;

    .line 47
    .line 48
    iget-object v12, v1, Ld0/a0;->h:Ln0/f0;

    .line 49
    .line 50
    iget-object v13, v1, Ld0/a0;->i:Lq0/u;

    .line 51
    .line 52
    iget-object v14, v1, Ld0/a0;->j:Ljava/util/List;

    .line 53
    .line 54
    move-object/from16 v16, v15

    .line 55
    .line 56
    iget-object v15, v1, Ld0/a0;->k:Ln0/A;

    .line 57
    .line 58
    move-object/from16 v29, v16

    .line 59
    .line 60
    iget-boolean v0, v1, Ld0/a0;->l:Z

    .line 61
    .line 62
    move/from16 v16, v0

    .line 63
    .line 64
    iget v0, v1, Ld0/a0;->m:I

    .line 65
    .line 66
    move/from16 v17, v0

    .line 67
    .line 68
    iget v0, v1, Ld0/a0;->n:I

    .line 69
    .line 70
    move/from16 v18, v0

    .line 71
    .line 72
    iget-object v0, v1, Ld0/a0;->o:LV/I;

    .line 73
    .line 74
    move-object/from16 v19, v0

    .line 75
    .line 76
    move-object v0, v2

    .line 77
    move-object/from16 v30, v3

    .line 78
    .line 79
    iget-wide v2, v1, Ld0/a0;->q:J

    .line 80
    .line 81
    move-wide/from16 v20, v2

    .line 82
    .line 83
    iget-wide v2, v1, Ld0/a0;->r:J

    .line 84
    .line 85
    move-wide/from16 v22, v2

    .line 86
    .line 87
    iget-wide v2, v1, Ld0/a0;->s:J

    .line 88
    .line 89
    move-wide/from16 v24, v2

    .line 90
    .line 91
    iget-wide v2, v1, Ld0/a0;->t:J

    .line 92
    .line 93
    move-wide/from16 v26, v2

    .line 94
    .line 95
    iget-boolean v1, v1, Ld0/a0;->p:Z

    .line 96
    .line 97
    move/from16 v28, v1

    .line 98
    .line 99
    move-object v2, v0

    .line 100
    move-object/from16 v3, v30

    .line 101
    .line 102
    invoke-direct/range {v2 .. v28}, Ld0/a0;-><init>(LV/T;Ln0/A;JJILd0/n;ZLn0/f0;Lq0/u;Ljava/util/List;Ln0/A;ZIILV/I;JJJJZ)V

    .line 103
    .line 104
    .line 105
    move-object/from16 v0, p0

    .line 106
    .line 107
    move-object/from16 v1, v29

    .line 108
    .line 109
    iput-object v1, v0, Ld0/I;->G:Ld0/a0;

    .line 110
    .line 111
    :cond_2
    return-void
.end method

.method public final j(ILjava/io/IOException;)V
    .locals 18

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    new-instance v1, Ld0/n;

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    move/from16 v3, p1

    .line 7
    .line 8
    move-object/from16 v4, p2

    .line 9
    .line 10
    invoke-direct {v1, v2, v4, v3}, Ld0/n;-><init>(ILjava/lang/Exception;I)V

    .line 11
    .line 12
    .line 13
    iget-object v3, v0, Ld0/I;->y:Ld0/P;

    .line 14
    .line 15
    iget-object v3, v3, Ld0/P;->i:Ld0/N;

    .line 16
    .line 17
    if-eqz v3, :cond_0

    .line 18
    .line 19
    iget-object v3, v3, Ld0/N;->g:Ld0/O;

    .line 20
    .line 21
    new-instance v17, Ld0/n;

    .line 22
    .line 23
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v5

    .line 27
    invoke-virtual {v1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 28
    .line 29
    .line 30
    move-result-object v6

    .line 31
    iget-wide v14, v1, LV/H;->h:J

    .line 32
    .line 33
    iget-boolean v13, v1, Ld0/n;->o:Z

    .line 34
    .line 35
    iget v7, v1, LV/H;->g:I

    .line 36
    .line 37
    iget v8, v1, Ld0/n;->i:I

    .line 38
    .line 39
    iget-object v9, v1, Ld0/n;->j:Ljava/lang/String;

    .line 40
    .line 41
    iget v10, v1, Ld0/n;->k:I

    .line 42
    .line 43
    iget-object v11, v1, Ld0/n;->l:LV/o;

    .line 44
    .line 45
    iget v12, v1, Ld0/n;->m:I

    .line 46
    .line 47
    iget-object v1, v3, Ld0/O;->a:Ln0/A;

    .line 48
    .line 49
    move-object/from16 v4, v17

    .line 50
    .line 51
    move v3, v13

    .line 52
    move-object v13, v1

    .line 53
    move/from16 v16, v3

    .line 54
    .line 55
    invoke-direct/range {v4 .. v16}, Ld0/n;-><init>(Ljava/lang/String;Ljava/lang/Throwable;IILjava/lang/String;ILV/o;ILn0/A;JZ)V

    .line 56
    .line 57
    .line 58
    move-object/from16 v1, v17

    .line 59
    .line 60
    :cond_0
    const-string v3, "ExoPlayerImplInternal"

    .line 61
    .line 62
    const-string v4, "Playback error"

    .line 63
    .line 64
    invoke-static {v3, v4, v1}, LY/l;->o(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 65
    .line 66
    .line 67
    invoke-virtual {v0, v2, v2}, Ld0/I;->g0(ZZ)V

    .line 68
    .line 69
    .line 70
    iget-object v2, v0, Ld0/I;->G:Ld0/a0;

    .line 71
    .line 72
    invoke-virtual {v2, v1}, Ld0/a0;->e(Ld0/n;)Ld0/a0;

    .line 73
    .line 74
    .line 75
    move-result-object v1

    .line 76
    iput-object v1, v0, Ld0/I;->G:Ld0/a0;

    .line 77
    .line 78
    return-void
.end method

.method public final j0(Lq0/u;)V
    .locals 9

    .line 1
    iget-object v0, p0, Ld0/I;->y:Ld0/P;

    .line 2
    .line 3
    iget-object v0, v0, Ld0/P;->k:Ld0/N;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    invoke-virtual {v0}, Ld0/N;->d()J

    .line 9
    .line 10
    .line 11
    move-result-wide v1

    .line 12
    invoke-virtual {p0, v1, v2}, Ld0/I;->h(J)J

    .line 13
    .line 14
    .line 15
    iget-object v1, p0, Ld0/I;->G:Ld0/a0;

    .line 16
    .line 17
    iget-object v1, v1, Ld0/a0;->a:LV/T;

    .line 18
    .line 19
    iget-object v0, v0, Ld0/N;->g:Ld0/O;

    .line 20
    .line 21
    iget-object v0, v0, Ld0/O;->a:Ln0/A;

    .line 22
    .line 23
    invoke-virtual {p0, v1, v0}, Ld0/I;->e0(LV/T;Ln0/A;)Z

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    if-eqz v0, :cond_0

    .line 28
    .line 29
    iget-object v0, p0, Ld0/I;->A:Ld0/i;

    .line 30
    .line 31
    iget-wide v0, v0, Ld0/i;->h:J

    .line 32
    .line 33
    :cond_0
    iget-object v0, p0, Ld0/I;->G:Ld0/a0;

    .line 34
    .line 35
    iget-object v0, v0, Ld0/a0;->a:LV/T;

    .line 36
    .line 37
    iget-object v0, p0, Ld0/I;->u:Ld0/l;

    .line 38
    .line 39
    invoke-virtual {v0}, Ld0/l;->a()LV/I;

    .line 40
    .line 41
    .line 42
    move-result-object v0

    .line 43
    iget v0, v0, LV/I;->a:F

    .line 44
    .line 45
    iget-object v0, p0, Ld0/I;->G:Ld0/a0;

    .line 46
    .line 47
    iget-boolean v0, v0, Ld0/a0;->l:Z

    .line 48
    .line 49
    iget-object p1, p1, Lq0/u;->c:[Lq0/r;

    .line 50
    .line 51
    iget-object v0, p0, Ld0/I;->m:Ld0/k;

    .line 52
    .line 53
    iget-object v1, v0, Ld0/k;->i:Ljava/util/HashMap;

    .line 54
    .line 55
    iget-object v2, p0, Ld0/I;->C:Le0/l;

    .line 56
    .line 57
    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object v1

    .line 61
    check-cast v1, Ld0/j;

    .line 62
    .line 63
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 64
    .line 65
    .line 66
    const/4 v2, -0x1

    .line 67
    iget v3, v0, Ld0/k;->f:I

    .line 68
    .line 69
    if-ne v3, v2, :cond_3

    .line 70
    .line 71
    array-length v2, p1

    .line 72
    const/4 v3, 0x0

    .line 73
    const/4 v4, 0x0

    .line 74
    const/4 v5, 0x0

    .line 75
    :goto_0
    const/high16 v6, 0xc80000

    .line 76
    .line 77
    if-ge v4, v2, :cond_2

    .line 78
    .line 79
    aget-object v7, p1, v4

    .line 80
    .line 81
    if-eqz v7, :cond_1

    .line 82
    .line 83
    invoke-interface {v7}, Lq0/r;->c()LV/U;

    .line 84
    .line 85
    .line 86
    move-result-object v7

    .line 87
    iget v7, v7, LV/U;->c:I

    .line 88
    .line 89
    const/high16 v8, 0x20000

    .line 90
    .line 91
    packed-switch v7, :pswitch_data_0

    .line 92
    .line 93
    .line 94
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 95
    .line 96
    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    .line 97
    .line 98
    .line 99
    throw p1

    .line 100
    :pswitch_0
    const/high16 v6, 0x20000

    .line 101
    .line 102
    goto :goto_1

    .line 103
    :pswitch_1
    const/high16 v6, 0x7d00000

    .line 104
    .line 105
    goto :goto_1

    .line 106
    :pswitch_2
    const/high16 v6, 0x89a0000

    .line 107
    .line 108
    goto :goto_1

    .line 109
    :pswitch_3
    const/4 v6, 0x0

    .line 110
    :goto_1
    :pswitch_4
    add-int/2addr v5, v6

    .line 111
    :cond_1
    add-int/lit8 v4, v4, 0x1

    .line 112
    .line 113
    goto :goto_0

    .line 114
    :cond_2
    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    .line 115
    .line 116
    .line 117
    move-result v3

    .line 118
    :cond_3
    iput v3, v1, Ld0/j;->b:I

    .line 119
    .line 120
    invoke-virtual {v0}, Ld0/k;->d()V

    .line 121
    .line 122
    .line 123
    return-void

    .line 124
    nop

    .line 125
    :pswitch_data_0
    .packed-switch -0x2
        :pswitch_3
        :pswitch_4
        :pswitch_2
        :pswitch_4
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public final k(Z)V
    .locals 5

    .line 1
    iget-object v0, p0, Ld0/I;->y:Ld0/P;

    .line 2
    .line 3
    iget-object v0, v0, Ld0/P;->k:Ld0/N;

    .line 4
    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    iget-object v1, p0, Ld0/I;->G:Ld0/a0;

    .line 8
    .line 9
    iget-object v1, v1, Ld0/a0;->b:Ln0/A;

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    iget-object v1, v0, Ld0/N;->g:Ld0/O;

    .line 13
    .line 14
    iget-object v1, v1, Ld0/O;->a:Ln0/A;

    .line 15
    .line 16
    :goto_0
    iget-object v2, p0, Ld0/I;->G:Ld0/a0;

    .line 17
    .line 18
    iget-object v2, v2, Ld0/a0;->k:Ln0/A;

    .line 19
    .line 20
    invoke-virtual {v2, v1}, Ln0/A;->equals(Ljava/lang/Object;)Z

    .line 21
    .line 22
    .line 23
    move-result v2

    .line 24
    if-nez v2, :cond_1

    .line 25
    .line 26
    iget-object v3, p0, Ld0/I;->G:Ld0/a0;

    .line 27
    .line 28
    invoke-virtual {v3, v1}, Ld0/a0;->b(Ln0/A;)Ld0/a0;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    iput-object v1, p0, Ld0/I;->G:Ld0/a0;

    .line 33
    .line 34
    :cond_1
    iget-object v1, p0, Ld0/I;->G:Ld0/a0;

    .line 35
    .line 36
    if-nez v0, :cond_2

    .line 37
    .line 38
    iget-wide v3, v1, Ld0/a0;->s:J

    .line 39
    .line 40
    goto :goto_1

    .line 41
    :cond_2
    invoke-virtual {v0}, Ld0/N;->d()J

    .line 42
    .line 43
    .line 44
    move-result-wide v3

    .line 45
    :goto_1
    iput-wide v3, v1, Ld0/a0;->q:J

    .line 46
    .line 47
    iget-object v1, p0, Ld0/I;->G:Ld0/a0;

    .line 48
    .line 49
    iget-wide v3, v1, Ld0/a0;->q:J

    .line 50
    .line 51
    invoke-virtual {p0, v3, v4}, Ld0/I;->h(J)J

    .line 52
    .line 53
    .line 54
    move-result-wide v3

    .line 55
    iput-wide v3, v1, Ld0/a0;->r:J

    .line 56
    .line 57
    if-eqz v2, :cond_3

    .line 58
    .line 59
    if-eqz p1, :cond_4

    .line 60
    .line 61
    :cond_3
    if-eqz v0, :cond_4

    .line 62
    .line 63
    iget-boolean p1, v0, Ld0/N;->e:Z

    .line 64
    .line 65
    if-eqz p1, :cond_4

    .line 66
    .line 67
    iget-object p1, v0, Ld0/N;->o:Lq0/u;

    .line 68
    .line 69
    invoke-virtual {p0, p1}, Ld0/I;->j0(Lq0/u;)V

    .line 70
    .line 71
    .line 72
    :cond_4
    return-void
.end method

.method public final k0(IILjava/util/List;)V
    .locals 6

    .line 1
    iget-object v0, p0, Ld0/I;->H:Lb1/w;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-virtual {v0, v1}, Lb1/w;->f(I)V

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Ld0/I;->z:Ld0/Z;

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    iget-object v2, v0, Ld0/Z;->b:Ljava/util/ArrayList;

    .line 13
    .line 14
    const/4 v3, 0x0

    .line 15
    if-ltz p1, :cond_0

    .line 16
    .line 17
    if-gt p1, p2, :cond_0

    .line 18
    .line 19
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 20
    .line 21
    .line 22
    move-result v4

    .line 23
    if-gt p2, v4, :cond_0

    .line 24
    .line 25
    const/4 v4, 0x1

    .line 26
    goto :goto_0

    .line 27
    :cond_0
    const/4 v4, 0x0

    .line 28
    :goto_0
    invoke-static {v4}, LY/l;->d(Z)V

    .line 29
    .line 30
    .line 31
    invoke-interface {p3}, Ljava/util/List;->size()I

    .line 32
    .line 33
    .line 34
    move-result v4

    .line 35
    sub-int v5, p2, p1

    .line 36
    .line 37
    if-ne v4, v5, :cond_1

    .line 38
    .line 39
    goto :goto_1

    .line 40
    :cond_1
    const/4 v1, 0x0

    .line 41
    :goto_1
    invoke-static {v1}, LY/l;->d(Z)V

    .line 42
    .line 43
    .line 44
    move v1, p1

    .line 45
    :goto_2
    if-ge v1, p2, :cond_2

    .line 46
    .line 47
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object v4

    .line 51
    check-cast v4, Ld0/Y;

    .line 52
    .line 53
    iget-object v4, v4, Ld0/Y;->a:Ln0/v;

    .line 54
    .line 55
    sub-int v5, v1, p1

    .line 56
    .line 57
    invoke-interface {p3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object v5

    .line 61
    check-cast v5, LV/z;

    .line 62
    .line 63
    invoke-virtual {v4, v5}, Ln0/v;->r(LV/z;)V

    .line 64
    .line 65
    .line 66
    add-int/lit8 v1, v1, 0x1

    .line 67
    .line 68
    goto :goto_2

    .line 69
    :cond_2
    invoke-virtual {v0}, Ld0/Z;->b()LV/T;

    .line 70
    .line 71
    .line 72
    move-result-object p1

    .line 73
    invoke-virtual {p0, p1, v3}, Ld0/I;->l(LV/T;Z)V

    .line 74
    .line 75
    .line 76
    return-void
.end method

.method public final l(LV/T;Z)V
    .locals 37

    .line 1
    move-object/from16 v11, p0

    .line 2
    .line 3
    move-object/from16 v12, p1

    .line 4
    .line 5
    iget-object v0, v11, Ld0/I;->G:Ld0/a0;

    .line 6
    .line 7
    iget-object v8, v11, Ld0/I;->U:Ld0/H;

    .line 8
    .line 9
    iget-object v10, v11, Ld0/I;->y:Ld0/P;

    .line 10
    .line 11
    iget v4, v11, Ld0/I;->O:I

    .line 12
    .line 13
    iget-boolean v13, v11, Ld0/I;->P:Z

    .line 14
    .line 15
    iget-object v14, v11, Ld0/I;->r:LV/S;

    .line 16
    .line 17
    iget-object v15, v11, Ld0/I;->s:LV/Q;

    .line 18
    .line 19
    invoke-virtual/range {p1 .. p1}, LV/T;->p()Z

    .line 20
    .line 21
    .line 22
    move-result v1

    .line 23
    const-wide/16 v6, 0x0

    .line 24
    .line 25
    const/4 v5, 0x0

    .line 26
    const-wide v16, -0x7fffffffffffffffL    # -4.9E-324

    .line 27
    .line 28
    .line 29
    .line 30
    .line 31
    if-eqz v1, :cond_0

    .line 32
    .line 33
    new-instance v0, Ld0/G;

    .line 34
    .line 35
    sget-object v19, Ld0/a0;->u:Ln0/A;

    .line 36
    .line 37
    const/16 v25, 0x1

    .line 38
    .line 39
    const/16 v26, 0x0

    .line 40
    .line 41
    const-wide/16 v20, 0x0

    .line 42
    .line 43
    const-wide v22, -0x7fffffffffffffffL    # -4.9E-324

    .line 44
    .line 45
    .line 46
    .line 47
    .line 48
    const/16 v24, 0x0

    .line 49
    .line 50
    move-object/from16 v18, v0

    .line 51
    .line 52
    invoke-direct/range {v18 .. v26}, Ld0/G;-><init>(Ln0/A;JJZZZ)V

    .line 53
    .line 54
    .line 55
    move-wide/from16 v24, v6

    .line 56
    .line 57
    const/4 v8, -0x1

    .line 58
    const/4 v11, 0x4

    .line 59
    :goto_0
    move-object v7, v0

    .line 60
    goto/16 :goto_16

    .line 61
    .line 62
    :cond_0
    iget-object v1, v0, Ld0/a0;->b:Ln0/A;

    .line 63
    .line 64
    iget-object v9, v1, Ln0/A;->a:Ljava/lang/Object;

    .line 65
    .line 66
    iget-object v2, v0, Ld0/a0;->a:LV/T;

    .line 67
    .line 68
    invoke-virtual {v2}, LV/T;->p()Z

    .line 69
    .line 70
    .line 71
    move-result v20

    .line 72
    if-nez v20, :cond_2

    .line 73
    .line 74
    iget-object v3, v1, Ln0/A;->a:Ljava/lang/Object;

    .line 75
    .line 76
    invoke-virtual {v2, v3, v15}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 77
    .line 78
    .line 79
    move-result-object v2

    .line 80
    iget-boolean v2, v2, LV/Q;->f:Z

    .line 81
    .line 82
    if-eqz v2, :cond_1

    .line 83
    .line 84
    goto :goto_1

    .line 85
    :cond_1
    const/16 v21, 0x0

    .line 86
    .line 87
    goto :goto_2

    .line 88
    :cond_2
    :goto_1
    const/16 v21, 0x1

    .line 89
    .line 90
    :goto_2
    iget-object v2, v0, Ld0/a0;->b:Ln0/A;

    .line 91
    .line 92
    invoke-virtual {v2}, Ln0/A;->b()Z

    .line 93
    .line 94
    .line 95
    move-result v2

    .line 96
    if-nez v2, :cond_4

    .line 97
    .line 98
    if-eqz v21, :cond_3

    .line 99
    .line 100
    goto :goto_4

    .line 101
    :cond_3
    iget-wide v2, v0, Ld0/a0;->s:J

    .line 102
    .line 103
    :goto_3
    move-wide/from16 v22, v2

    .line 104
    .line 105
    goto :goto_5

    .line 106
    :cond_4
    :goto_4
    iget-wide v2, v0, Ld0/a0;->c:J

    .line 107
    .line 108
    goto :goto_3

    .line 109
    :goto_5
    if-eqz v8, :cond_8

    .line 110
    .line 111
    const/4 v3, 0x1

    .line 112
    move-object v2, v1

    .line 113
    move-object/from16 v1, p1

    .line 114
    .line 115
    move-object/from16 v27, v2

    .line 116
    .line 117
    const/4 v11, 0x4

    .line 118
    move-object v2, v8

    .line 119
    move v5, v13

    .line 120
    move-object v6, v14

    .line 121
    move-object v7, v15

    .line 122
    invoke-static/range {v1 .. v7}, Ld0/I;->K(LV/T;Ld0/H;ZIZLV/S;LV/Q;)Landroid/util/Pair;

    .line 123
    .line 124
    .line 125
    move-result-object v1

    .line 126
    if-nez v1, :cond_5

    .line 127
    .line 128
    invoke-virtual {v12, v13}, LV/T;->a(Z)I

    .line 129
    .line 130
    .line 131
    move-result v1

    .line 132
    move v3, v1

    .line 133
    move-wide/from16 v1, v22

    .line 134
    .line 135
    const/4 v4, 0x1

    .line 136
    const/4 v5, 0x0

    .line 137
    const/4 v6, 0x0

    .line 138
    goto :goto_8

    .line 139
    :cond_5
    iget-wide v2, v8, Ld0/H;->c:J

    .line 140
    .line 141
    cmp-long v4, v2, v16

    .line 142
    .line 143
    if-nez v4, :cond_6

    .line 144
    .line 145
    iget-object v1, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 146
    .line 147
    invoke-virtual {v12, v1, v15}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 148
    .line 149
    .line 150
    move-result-object v1

    .line 151
    iget v3, v1, LV/Q;->c:I

    .line 152
    .line 153
    move-wide/from16 v1, v22

    .line 154
    .line 155
    const/4 v5, 0x0

    .line 156
    goto :goto_6

    .line 157
    :cond_6
    iget-object v9, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 158
    .line 159
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 160
    .line 161
    check-cast v1, Ljava/lang/Long;

    .line 162
    .line 163
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    .line 164
    .line 165
    .line 166
    move-result-wide v1

    .line 167
    const/4 v3, -0x1

    .line 168
    const/4 v5, 0x1

    .line 169
    :goto_6
    iget v4, v0, Ld0/a0;->e:I

    .line 170
    .line 171
    if-ne v4, v11, :cond_7

    .line 172
    .line 173
    const/4 v4, 0x1

    .line 174
    goto :goto_7

    .line 175
    :cond_7
    const/4 v4, 0x0

    .line 176
    :goto_7
    move v6, v5

    .line 177
    move v5, v4

    .line 178
    const/4 v4, 0x0

    .line 179
    :goto_8
    move/from16 v35, v4

    .line 180
    .line 181
    move/from16 v34, v5

    .line 182
    .line 183
    move/from16 v36, v6

    .line 184
    .line 185
    move-object/from16 v7, v27

    .line 186
    .line 187
    const/4 v8, -0x1

    .line 188
    const-wide/16 v24, 0x0

    .line 189
    .line 190
    move v4, v3

    .line 191
    goto/16 :goto_e

    .line 192
    .line 193
    :cond_8
    move-object/from16 v27, v1

    .line 194
    .line 195
    const/4 v11, 0x4

    .line 196
    iget-object v1, v0, Ld0/a0;->a:LV/T;

    .line 197
    .line 198
    invoke-virtual {v1}, LV/T;->p()Z

    .line 199
    .line 200
    .line 201
    move-result v1

    .line 202
    if-eqz v1, :cond_9

    .line 203
    .line 204
    invoke-virtual {v12, v13}, LV/T;->a(Z)I

    .line 205
    .line 206
    .line 207
    move-result v1

    .line 208
    move v4, v1

    .line 209
    move-wide/from16 v1, v22

    .line 210
    .line 211
    move-object/from16 v7, v27

    .line 212
    .line 213
    const/4 v8, -0x1

    .line 214
    :goto_9
    const-wide/16 v24, 0x0

    .line 215
    .line 216
    :goto_a
    const/16 v34, 0x0

    .line 217
    .line 218
    const/16 v35, 0x0

    .line 219
    .line 220
    :goto_b
    const/16 v36, 0x0

    .line 221
    .line 222
    goto/16 :goto_e

    .line 223
    .line 224
    :cond_9
    invoke-virtual {v12, v9}, LV/T;->b(Ljava/lang/Object;)I

    .line 225
    .line 226
    .line 227
    move-result v1

    .line 228
    const/4 v8, -0x1

    .line 229
    if-ne v1, v8, :cond_b

    .line 230
    .line 231
    iget-object v6, v0, Ld0/a0;->a:LV/T;

    .line 232
    .line 233
    move-object v1, v14

    .line 234
    move-object v2, v15

    .line 235
    move v3, v4

    .line 236
    move v4, v13

    .line 237
    move-object v5, v9

    .line 238
    move-object/from16 v7, p1

    .line 239
    .line 240
    invoke-static/range {v1 .. v7}, Ld0/I;->L(LV/S;LV/Q;IZLjava/lang/Object;LV/T;LV/T;)I

    .line 241
    .line 242
    .line 243
    move-result v1

    .line 244
    if-ne v1, v8, :cond_a

    .line 245
    .line 246
    invoke-virtual {v12, v13}, LV/T;->a(Z)I

    .line 247
    .line 248
    .line 249
    move-result v1

    .line 250
    const/4 v5, 0x1

    .line 251
    goto :goto_c

    .line 252
    :cond_a
    const/4 v5, 0x0

    .line 253
    :goto_c
    move v4, v1

    .line 254
    move/from16 v35, v5

    .line 255
    .line 256
    move-wide/from16 v1, v22

    .line 257
    .line 258
    move-object/from16 v7, v27

    .line 259
    .line 260
    const-wide/16 v24, 0x0

    .line 261
    .line 262
    const/16 v34, 0x0

    .line 263
    .line 264
    goto :goto_b

    .line 265
    :cond_b
    cmp-long v1, v22, v16

    .line 266
    .line 267
    if-nez v1, :cond_c

    .line 268
    .line 269
    invoke-virtual {v12, v9, v15}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 270
    .line 271
    .line 272
    move-result-object v1

    .line 273
    iget v1, v1, LV/Q;->c:I

    .line 274
    .line 275
    move v4, v1

    .line 276
    move-wide/from16 v1, v22

    .line 277
    .line 278
    move-object/from16 v7, v27

    .line 279
    .line 280
    goto :goto_9

    .line 281
    :cond_c
    if-eqz v21, :cond_e

    .line 282
    .line 283
    iget-object v1, v0, Ld0/a0;->a:LV/T;

    .line 284
    .line 285
    move-object/from16 v7, v27

    .line 286
    .line 287
    iget-object v2, v7, Ln0/A;->a:Ljava/lang/Object;

    .line 288
    .line 289
    invoke-virtual {v1, v2, v15}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 290
    .line 291
    .line 292
    iget-object v1, v0, Ld0/a0;->a:LV/T;

    .line 293
    .line 294
    iget v2, v15, LV/Q;->c:I

    .line 295
    .line 296
    const-wide/16 v5, 0x0

    .line 297
    .line 298
    invoke-virtual {v1, v2, v14, v5, v6}, LV/T;->m(ILV/S;J)LV/S;

    .line 299
    .line 300
    .line 301
    move-result-object v1

    .line 302
    iget v1, v1, LV/S;->n:I

    .line 303
    .line 304
    iget-object v2, v0, Ld0/a0;->a:LV/T;

    .line 305
    .line 306
    iget-object v3, v7, Ln0/A;->a:Ljava/lang/Object;

    .line 307
    .line 308
    invoke-virtual {v2, v3}, LV/T;->b(Ljava/lang/Object;)I

    .line 309
    .line 310
    .line 311
    move-result v2

    .line 312
    if-ne v1, v2, :cond_d

    .line 313
    .line 314
    iget-wide v1, v15, LV/Q;->e:J

    .line 315
    .line 316
    add-long v19, v22, v1

    .line 317
    .line 318
    invoke-virtual {v12, v9, v15}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 319
    .line 320
    .line 321
    move-result-object v1

    .line 322
    iget v4, v1, LV/Q;->c:I

    .line 323
    .line 324
    move-object/from16 v1, p1

    .line 325
    .line 326
    move-object v2, v14

    .line 327
    move-object v3, v15

    .line 328
    move-wide/from16 v24, v5

    .line 329
    .line 330
    move-wide/from16 v5, v19

    .line 331
    .line 332
    invoke-virtual/range {v1 .. v6}, LV/T;->i(LV/S;LV/Q;IJ)Landroid/util/Pair;

    .line 333
    .line 334
    .line 335
    move-result-object v1

    .line 336
    iget-object v9, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 337
    .line 338
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 339
    .line 340
    check-cast v1, Ljava/lang/Long;

    .line 341
    .line 342
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    .line 343
    .line 344
    .line 345
    move-result-wide v1

    .line 346
    goto :goto_d

    .line 347
    :cond_d
    move-wide/from16 v24, v5

    .line 348
    .line 349
    move-wide/from16 v1, v22

    .line 350
    .line 351
    :goto_d
    const/4 v4, -0x1

    .line 352
    const/16 v34, 0x0

    .line 353
    .line 354
    const/16 v35, 0x0

    .line 355
    .line 356
    const/16 v36, 0x1

    .line 357
    .line 358
    goto :goto_e

    .line 359
    :cond_e
    move-object/from16 v7, v27

    .line 360
    .line 361
    const-wide/16 v24, 0x0

    .line 362
    .line 363
    move-wide/from16 v1, v22

    .line 364
    .line 365
    const/4 v4, -0x1

    .line 366
    goto/16 :goto_a

    .line 367
    .line 368
    :goto_e
    if-eq v4, v8, :cond_f

    .line 369
    .line 370
    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    .line 371
    .line 372
    .line 373
    .line 374
    .line 375
    move-object/from16 v1, p1

    .line 376
    .line 377
    move-object v2, v14

    .line 378
    move-object v3, v15

    .line 379
    invoke-virtual/range {v1 .. v6}, LV/T;->i(LV/S;LV/Q;IJ)Landroid/util/Pair;

    .line 380
    .line 381
    .line 382
    move-result-object v1

    .line 383
    iget-object v9, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 384
    .line 385
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 386
    .line 387
    check-cast v1, Ljava/lang/Long;

    .line 388
    .line 389
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    .line 390
    .line 391
    .line 392
    move-result-wide v1

    .line 393
    move-wide/from16 v32, v16

    .line 394
    .line 395
    goto :goto_f

    .line 396
    :cond_f
    move-wide/from16 v32, v1

    .line 397
    .line 398
    :goto_f
    invoke-virtual {v10, v12, v9, v1, v2}, Ld0/P;->n(LV/T;Ljava/lang/Object;J)Ln0/A;

    .line 399
    .line 400
    .line 401
    move-result-object v3

    .line 402
    iget v4, v3, Ln0/A;->e:I

    .line 403
    .line 404
    if-eq v4, v8, :cond_11

    .line 405
    .line 406
    iget v5, v7, Ln0/A;->e:I

    .line 407
    .line 408
    if-eq v5, v8, :cond_10

    .line 409
    .line 410
    if-lt v4, v5, :cond_10

    .line 411
    .line 412
    goto :goto_10

    .line 413
    :cond_10
    const/4 v5, 0x0

    .line 414
    goto :goto_11

    .line 415
    :cond_11
    :goto_10
    const/4 v5, 0x1

    .line 416
    :goto_11
    iget-object v4, v7, Ln0/A;->a:Ljava/lang/Object;

    .line 417
    .line 418
    invoke-virtual {v4, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 419
    .line 420
    .line 421
    move-result v4

    .line 422
    if-eqz v4, :cond_12

    .line 423
    .line 424
    invoke-virtual {v7}, Ln0/A;->b()Z

    .line 425
    .line 426
    .line 427
    move-result v4

    .line 428
    if-nez v4, :cond_12

    .line 429
    .line 430
    invoke-virtual {v3}, Ln0/A;->b()Z

    .line 431
    .line 432
    .line 433
    move-result v4

    .line 434
    if-nez v4, :cond_12

    .line 435
    .line 436
    if-eqz v5, :cond_12

    .line 437
    .line 438
    const/4 v5, 0x1

    .line 439
    goto :goto_12

    .line 440
    :cond_12
    const/4 v5, 0x0

    .line 441
    :goto_12
    invoke-virtual {v12, v9, v15}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 442
    .line 443
    .line 444
    move-result-object v4

    .line 445
    if-nez v21, :cond_15

    .line 446
    .line 447
    cmp-long v6, v22, v32

    .line 448
    .line 449
    if-nez v6, :cond_15

    .line 450
    .line 451
    iget-object v6, v7, Ln0/A;->a:Ljava/lang/Object;

    .line 452
    .line 453
    iget-object v9, v3, Ln0/A;->a:Ljava/lang/Object;

    .line 454
    .line 455
    invoke-virtual {v6, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 456
    .line 457
    .line 458
    move-result v6

    .line 459
    if-nez v6, :cond_13

    .line 460
    .line 461
    goto :goto_13

    .line 462
    :cond_13
    invoke-virtual {v7}, Ln0/A;->b()Z

    .line 463
    .line 464
    .line 465
    move-result v6

    .line 466
    if-eqz v6, :cond_14

    .line 467
    .line 468
    iget v6, v7, Ln0/A;->b:I

    .line 469
    .line 470
    invoke-virtual {v4, v6}, LV/Q;->g(I)Z

    .line 471
    .line 472
    .line 473
    :cond_14
    invoke-virtual {v3}, Ln0/A;->b()Z

    .line 474
    .line 475
    .line 476
    move-result v6

    .line 477
    if-eqz v6, :cond_15

    .line 478
    .line 479
    iget v6, v3, Ln0/A;->b:I

    .line 480
    .line 481
    invoke-virtual {v4, v6}, LV/Q;->g(I)Z

    .line 482
    .line 483
    .line 484
    :cond_15
    :goto_13
    if-nez v5, :cond_16

    .line 485
    .line 486
    goto :goto_14

    .line 487
    :cond_16
    move-object v3, v7

    .line 488
    :goto_14
    invoke-virtual {v3}, Ln0/A;->b()Z

    .line 489
    .line 490
    .line 491
    move-result v4

    .line 492
    if-eqz v4, :cond_19

    .line 493
    .line 494
    invoke-virtual {v3, v7}, Ln0/A;->equals(Ljava/lang/Object;)Z

    .line 495
    .line 496
    .line 497
    move-result v1

    .line 498
    if-eqz v1, :cond_17

    .line 499
    .line 500
    iget-wide v6, v0, Ld0/a0;->s:J

    .line 501
    .line 502
    move-wide/from16 v30, v6

    .line 503
    .line 504
    goto :goto_15

    .line 505
    :cond_17
    iget-object v0, v3, Ln0/A;->a:Ljava/lang/Object;

    .line 506
    .line 507
    invoke-virtual {v12, v0, v15}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 508
    .line 509
    .line 510
    iget v0, v3, Ln0/A;->c:I

    .line 511
    .line 512
    iget v1, v3, Ln0/A;->b:I

    .line 513
    .line 514
    invoke-virtual {v15, v1}, LV/Q;->e(I)I

    .line 515
    .line 516
    .line 517
    move-result v1

    .line 518
    if-ne v0, v1, :cond_18

    .line 519
    .line 520
    iget-object v0, v15, LV/Q;->g:LV/b;

    .line 521
    .line 522
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 523
    .line 524
    .line 525
    :cond_18
    move-wide/from16 v30, v24

    .line 526
    .line 527
    goto :goto_15

    .line 528
    :cond_19
    move-wide/from16 v30, v1

    .line 529
    .line 530
    :goto_15
    new-instance v0, Ld0/G;

    .line 531
    .line 532
    move-object/from16 v28, v0

    .line 533
    .line 534
    move-object/from16 v29, v3

    .line 535
    .line 536
    invoke-direct/range {v28 .. v36}, Ld0/G;-><init>(Ln0/A;JJZZZ)V

    .line 537
    .line 538
    .line 539
    goto/16 :goto_0

    .line 540
    .line 541
    :goto_16
    iget-object v9, v7, Ld0/G;->a:Ln0/A;

    .line 542
    .line 543
    iget-wide v13, v7, Ld0/G;->c:J

    .line 544
    .line 545
    iget-boolean v6, v7, Ld0/G;->d:Z

    .line 546
    .line 547
    iget-wide v3, v7, Ld0/G;->b:J

    .line 548
    .line 549
    const/4 v10, 0x4

    .line 550
    move-object/from16 v11, p0

    .line 551
    .line 552
    iget-object v0, v11, Ld0/I;->G:Ld0/a0;

    .line 553
    .line 554
    iget-object v0, v0, Ld0/a0;->b:Ln0/A;

    .line 555
    .line 556
    invoke-virtual {v0, v9}, Ln0/A;->equals(Ljava/lang/Object;)Z

    .line 557
    .line 558
    .line 559
    move-result v0

    .line 560
    if-eqz v0, :cond_1b

    .line 561
    .line 562
    iget-object v0, v11, Ld0/I;->G:Ld0/a0;

    .line 563
    .line 564
    iget-wide v0, v0, Ld0/a0;->s:J

    .line 565
    .line 566
    cmp-long v2, v3, v0

    .line 567
    .line 568
    if-eqz v2, :cond_1a

    .line 569
    .line 570
    goto :goto_17

    .line 571
    :cond_1a
    const/4 v15, 0x0

    .line 572
    goto :goto_18

    .line 573
    :cond_1b
    :goto_17
    const/4 v15, 0x1

    .line 574
    :goto_18
    const/16 v19, 0x3

    .line 575
    .line 576
    :try_start_0
    iget-boolean v0, v7, Ld0/G;->e:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 577
    .line 578
    if-eqz v0, :cond_1d

    .line 579
    .line 580
    :try_start_1
    iget-object v0, v11, Ld0/I;->G:Ld0/a0;

    .line 581
    .line 582
    iget v0, v0, Ld0/a0;->e:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 583
    .line 584
    const/4 v1, 0x1

    .line 585
    if-eq v0, v1, :cond_1c

    .line 586
    .line 587
    :try_start_2
    invoke-virtual {v11, v10}, Ld0/I;->c0(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 588
    .line 589
    .line 590
    :cond_1c
    const/4 v8, 0x0

    .line 591
    goto :goto_1a

    .line 592
    :catchall_0
    move-exception v0

    .line 593
    move-wide/from16 v23, v3

    .line 594
    .line 595
    move-object v10, v9

    .line 596
    move-wide/from16 v25, v13

    .line 597
    .line 598
    const/4 v8, 0x0

    .line 599
    :goto_19
    const/4 v9, -0x1

    .line 600
    const/4 v13, 0x2

    .line 601
    const/4 v14, 0x0

    .line 602
    goto/16 :goto_30

    .line 603
    .line 604
    :goto_1a
    :try_start_3
    invoke-virtual {v11, v8, v8, v8, v1}, Ld0/I;->G(ZZZZ)V

    .line 605
    .line 606
    .line 607
    goto :goto_1c

    .line 608
    :catchall_1
    move-exception v0

    .line 609
    :goto_1b
    move-wide/from16 v23, v3

    .line 610
    .line 611
    move-object v10, v9

    .line 612
    move-wide/from16 v25, v13

    .line 613
    .line 614
    goto :goto_19

    .line 615
    :catchall_2
    move-exception v0

    .line 616
    const/4 v8, 0x0

    .line 617
    goto :goto_1b

    .line 618
    :cond_1d
    const/4 v8, 0x0

    .line 619
    :goto_1c
    iget-object v0, v11, Ld0/I;->g:[Ld0/f;

    .line 620
    .line 621
    array-length v1, v0

    .line 622
    const/4 v2, 0x0

    .line 623
    :goto_1d
    if-ge v2, v1, :cond_1f

    .line 624
    .line 625
    aget-object v5, v0, v2

    .line 626
    .line 627
    iget-object v10, v5, Ld0/f;->v:LV/T;

    .line 628
    .line 629
    sget v23, LY/x;->a:I

    .line 630
    .line 631
    invoke-static {v10, v12}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 632
    .line 633
    .line 634
    move-result v10

    .line 635
    if-nez v10, :cond_1e

    .line 636
    .line 637
    iput-object v12, v5, Ld0/f;->v:LV/T;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 638
    .line 639
    :cond_1e
    const/4 v5, 0x1

    .line 640
    add-int/2addr v2, v5

    .line 641
    const/4 v10, 0x4

    .line 642
    goto :goto_1d

    .line 643
    :cond_1f
    if-nez v15, :cond_27

    .line 644
    .line 645
    :try_start_4
    iget-object v1, v11, Ld0/I;->y:Ld0/P;

    .line 646
    .line 647
    iget-wide v5, v11, Ld0/I;->V:J
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_a

    .line 648
    .line 649
    :try_start_5
    iget-object v0, v1, Ld0/P;->j:Ld0/N;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_9

    .line 650
    .line 651
    if-nez v0, :cond_21

    .line 652
    .line 653
    move-object v10, v9

    .line 654
    move-wide/from16 v8, v24

    .line 655
    .line 656
    :goto_1e
    move-wide/from16 v23, v3

    .line 657
    .line 658
    :cond_20
    move-wide/from16 v25, v13

    .line 659
    .line 660
    :goto_1f
    const/4 v13, 0x1

    .line 661
    goto :goto_25

    .line 662
    :cond_21
    move-object v10, v9

    .line 663
    :try_start_6
    iget-wide v8, v0, Ld0/N;->p:J

    .line 664
    .line 665
    iget-boolean v2, v0, Ld0/N;->e:Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_8

    .line 666
    .line 667
    if-nez v2, :cond_22

    .line 668
    .line 669
    goto :goto_1e

    .line 670
    :cond_22
    move-wide/from16 v23, v3

    .line 671
    .line 672
    const/4 v2, 0x0

    .line 673
    :goto_20
    :try_start_7
    iget-object v3, v11, Ld0/I;->g:[Ld0/f;

    .line 674
    .line 675
    array-length v4, v3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    .line 676
    if-ge v2, v4, :cond_20

    .line 677
    .line 678
    :try_start_8
    aget-object v4, v3, v2

    .line 679
    .line 680
    invoke-static {v4}, Ld0/I;->r(Ld0/f;)Z

    .line 681
    .line 682
    .line 683
    move-result v4

    .line 684
    if-eqz v4, :cond_25

    .line 685
    .line 686
    aget-object v3, v3, v2

    .line 687
    .line 688
    iget-object v4, v3, Ld0/f;->o:Ln0/Y;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 689
    .line 690
    move-wide/from16 v25, v13

    .line 691
    .line 692
    :try_start_9
    iget-object v13, v0, Ld0/N;->c:[Ln0/Y;

    .line 693
    .line 694
    aget-object v13, v13, v2

    .line 695
    .line 696
    if-eq v4, v13, :cond_23

    .line 697
    .line 698
    goto :goto_21

    .line 699
    :cond_23
    iget-wide v3, v3, Ld0/f;->s:J

    .line 700
    .line 701
    const-wide/high16 v13, -0x8000000000000000L

    .line 702
    .line 703
    cmp-long v27, v3, v13

    .line 704
    .line 705
    if-nez v27, :cond_24

    .line 706
    .line 707
    move-wide v8, v13

    .line 708
    goto :goto_1f

    .line 709
    :cond_24
    invoke-static {v3, v4, v8, v9}, Ljava/lang/Math;->max(JJ)J

    .line 710
    .line 711
    .line 712
    move-result-wide v3
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 713
    move-wide v8, v3

    .line 714
    :goto_21
    const/4 v13, 0x1

    .line 715
    goto :goto_22

    .line 716
    :catchall_3
    move-exception v0

    .line 717
    goto :goto_23

    .line 718
    :cond_25
    move-wide/from16 v25, v13

    .line 719
    .line 720
    goto :goto_21

    .line 721
    :goto_22
    add-int/2addr v2, v13

    .line 722
    move-wide/from16 v13, v25

    .line 723
    .line 724
    goto :goto_20

    .line 725
    :catchall_4
    move-exception v0

    .line 726
    move-wide/from16 v25, v13

    .line 727
    .line 728
    :goto_23
    const/4 v13, 0x1

    .line 729
    :goto_24
    const/4 v8, 0x0

    .line 730
    goto :goto_28

    .line 731
    :goto_25
    const/4 v14, 0x0

    .line 732
    move-object/from16 v2, p1

    .line 733
    .line 734
    move-wide v3, v5

    .line 735
    const/4 v13, 0x2

    .line 736
    move-wide v5, v8

    .line 737
    :try_start_a
    invoke-virtual/range {v1 .. v6}, Ld0/P;->q(LV/T;JJ)Z

    .line 738
    .line 739
    .line 740
    move-result v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    .line 741
    if-nez v0, :cond_26

    .line 742
    .line 743
    const/4 v8, 0x0

    .line 744
    :try_start_b
    invoke-virtual {v11, v8}, Ld0/I;->N(Z)V

    .line 745
    .line 746
    .line 747
    goto/16 :goto_2b

    .line 748
    .line 749
    :catchall_5
    move-exception v0

    .line 750
    :goto_26
    const/4 v9, -0x1

    .line 751
    goto/16 :goto_30

    .line 752
    .line 753
    :cond_26
    const/4 v8, 0x0

    .line 754
    goto/16 :goto_2b

    .line 755
    .line 756
    :catchall_6
    move-exception v0

    .line 757
    const/4 v8, 0x0

    .line 758
    goto :goto_26

    .line 759
    :catchall_7
    move-exception v0

    .line 760
    :goto_27
    move-wide/from16 v25, v13

    .line 761
    .line 762
    goto :goto_24

    .line 763
    :catchall_8
    move-exception v0

    .line 764
    move-wide/from16 v23, v3

    .line 765
    .line 766
    goto :goto_27

    .line 767
    :catchall_9
    move-exception v0

    .line 768
    move-wide/from16 v23, v3

    .line 769
    .line 770
    move-object v10, v9

    .line 771
    move-wide/from16 v25, v13

    .line 772
    .line 773
    goto :goto_28

    .line 774
    :catchall_a
    move-exception v0

    .line 775
    move-wide/from16 v23, v3

    .line 776
    .line 777
    move-object v10, v9

    .line 778
    move-wide/from16 v25, v13

    .line 779
    .line 780
    :goto_28
    const/4 v13, 0x2

    .line 781
    const/4 v14, 0x0

    .line 782
    goto :goto_26

    .line 783
    :cond_27
    move-wide/from16 v23, v3

    .line 784
    .line 785
    move-object v10, v9

    .line 786
    move-wide/from16 v25, v13

    .line 787
    .line 788
    const/4 v13, 0x2

    .line 789
    const/4 v14, 0x0

    .line 790
    invoke-virtual/range {p1 .. p1}, LV/T;->p()Z

    .line 791
    .line 792
    .line 793
    move-result v0

    .line 794
    if-nez v0, :cond_2b

    .line 795
    .line 796
    iget-object v0, v11, Ld0/I;->y:Ld0/P;

    .line 797
    .line 798
    iget-object v0, v0, Ld0/P;->i:Ld0/N;

    .line 799
    .line 800
    :goto_29
    if-eqz v0, :cond_29

    .line 801
    .line 802
    iget-object v1, v0, Ld0/N;->g:Ld0/O;

    .line 803
    .line 804
    iget-object v1, v1, Ld0/O;->a:Ln0/A;

    .line 805
    .line 806
    invoke-virtual {v1, v10}, Ln0/A;->equals(Ljava/lang/Object;)Z

    .line 807
    .line 808
    .line 809
    move-result v1

    .line 810
    if-eqz v1, :cond_28

    .line 811
    .line 812
    iget-object v1, v11, Ld0/I;->y:Ld0/P;

    .line 813
    .line 814
    iget-object v2, v0, Ld0/N;->g:Ld0/O;

    .line 815
    .line 816
    invoke-virtual {v1, v12, v2}, Ld0/P;->g(LV/T;Ld0/O;)Ld0/O;

    .line 817
    .line 818
    .line 819
    move-result-object v1

    .line 820
    iput-object v1, v0, Ld0/N;->g:Ld0/O;

    .line 821
    .line 822
    invoke-virtual {v0}, Ld0/N;->k()V

    .line 823
    .line 824
    .line 825
    :cond_28
    iget-object v0, v0, Ld0/N;->m:Ld0/N;

    .line 826
    .line 827
    goto :goto_29

    .line 828
    :cond_29
    iget-object v0, v11, Ld0/I;->y:Ld0/P;

    .line 829
    .line 830
    iget-object v1, v0, Ld0/P;->i:Ld0/N;

    .line 831
    .line 832
    iget-object v0, v0, Ld0/P;->j:Ld0/N;

    .line 833
    .line 834
    if-eq v1, v0, :cond_2a

    .line 835
    .line 836
    const/4 v5, 0x1

    .line 837
    goto :goto_2a

    .line 838
    :cond_2a
    const/4 v5, 0x0

    .line 839
    :goto_2a
    move-object/from16 v1, p0

    .line 840
    .line 841
    move-object v2, v10

    .line 842
    move-wide/from16 v3, v23

    .line 843
    .line 844
    invoke-virtual/range {v1 .. v6}, Ld0/I;->P(Ln0/A;JZZ)J

    .line 845
    .line 846
    .line 847
    move-result-wide v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    .line 848
    move-wide/from16 v23, v0

    .line 849
    .line 850
    :cond_2b
    :goto_2b
    iget-object v0, v11, Ld0/I;->G:Ld0/a0;

    .line 851
    .line 852
    iget-object v4, v0, Ld0/a0;->a:LV/T;

    .line 853
    .line 854
    iget-object v5, v0, Ld0/a0;->b:Ln0/A;

    .line 855
    .line 856
    iget-boolean v0, v7, Ld0/G;->f:Z

    .line 857
    .line 858
    if-eqz v0, :cond_2c

    .line 859
    .line 860
    move-wide/from16 v6, v23

    .line 861
    .line 862
    goto :goto_2c

    .line 863
    :cond_2c
    move-wide/from16 v6, v16

    .line 864
    .line 865
    :goto_2c
    const/4 v0, 0x0

    .line 866
    move-object/from16 v1, p0

    .line 867
    .line 868
    move-object/from16 v2, p1

    .line 869
    .line 870
    move-object v3, v10

    .line 871
    const/4 v9, -0x1

    .line 872
    move v8, v0

    .line 873
    invoke-virtual/range {v1 .. v8}, Ld0/I;->m0(LV/T;Ln0/A;LV/T;Ln0/A;JZ)V

    .line 874
    .line 875
    .line 876
    if-nez v15, :cond_2e

    .line 877
    .line 878
    iget-object v0, v11, Ld0/I;->G:Ld0/a0;

    .line 879
    .line 880
    iget-wide v0, v0, Ld0/a0;->c:J

    .line 881
    .line 882
    cmp-long v2, v25, v0

    .line 883
    .line 884
    if-eqz v2, :cond_2d

    .line 885
    .line 886
    goto :goto_2d

    .line 887
    :cond_2d
    const/4 v15, 0x0

    .line 888
    goto :goto_2f

    .line 889
    :cond_2e
    :goto_2d
    iget-object v0, v11, Ld0/I;->G:Ld0/a0;

    .line 890
    .line 891
    iget-object v1, v0, Ld0/a0;->b:Ln0/A;

    .line 892
    .line 893
    iget-object v1, v1, Ln0/A;->a:Ljava/lang/Object;

    .line 894
    .line 895
    iget-object v0, v0, Ld0/a0;->a:LV/T;

    .line 896
    .line 897
    if-eqz v15, :cond_2f

    .line 898
    .line 899
    if-eqz p2, :cond_2f

    .line 900
    .line 901
    invoke-virtual {v0}, LV/T;->p()Z

    .line 902
    .line 903
    .line 904
    move-result v2

    .line 905
    if-nez v2, :cond_2f

    .line 906
    .line 907
    iget-object v2, v11, Ld0/I;->s:LV/Q;

    .line 908
    .line 909
    invoke-virtual {v0, v1, v2}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 910
    .line 911
    .line 912
    move-result-object v0

    .line 913
    iget-boolean v0, v0, LV/Q;->f:Z

    .line 914
    .line 915
    if-nez v0, :cond_2f

    .line 916
    .line 917
    const/16 v18, 0x1

    .line 918
    .line 919
    goto :goto_2e

    .line 920
    :cond_2f
    const/16 v18, 0x0

    .line 921
    .line 922
    :goto_2e
    iget-object v0, v11, Ld0/I;->G:Ld0/a0;

    .line 923
    .line 924
    iget-wide v7, v0, Ld0/a0;->d:J

    .line 925
    .line 926
    invoke-virtual {v12, v1}, LV/T;->b(Ljava/lang/Object;)I

    .line 927
    .line 928
    .line 929
    move-result v0

    .line 930
    if-ne v0, v9, :cond_30

    .line 931
    .line 932
    const/16 v19, 0x4

    .line 933
    .line 934
    :cond_30
    move-object/from16 v1, p0

    .line 935
    .line 936
    move-object v2, v10

    .line 937
    move-wide/from16 v3, v23

    .line 938
    .line 939
    move-wide/from16 v5, v25

    .line 940
    .line 941
    const/4 v15, 0x0

    .line 942
    move/from16 v9, v18

    .line 943
    .line 944
    move/from16 v10, v19

    .line 945
    .line 946
    invoke-virtual/range {v1 .. v10}, Ld0/I;->p(Ln0/A;JJJZI)Ld0/a0;

    .line 947
    .line 948
    .line 949
    move-result-object v0

    .line 950
    iput-object v0, v11, Ld0/I;->G:Ld0/a0;

    .line 951
    .line 952
    :goto_2f
    invoke-virtual/range {p0 .. p0}, Ld0/I;->H()V

    .line 953
    .line 954
    .line 955
    iget-object v0, v11, Ld0/I;->G:Ld0/a0;

    .line 956
    .line 957
    iget-object v0, v0, Ld0/a0;->a:LV/T;

    .line 958
    .line 959
    invoke-virtual {v11, v12, v0}, Ld0/I;->J(LV/T;LV/T;)V

    .line 960
    .line 961
    .line 962
    iget-object v0, v11, Ld0/I;->G:Ld0/a0;

    .line 963
    .line 964
    invoke-virtual {v0, v12}, Ld0/a0;->h(LV/T;)Ld0/a0;

    .line 965
    .line 966
    .line 967
    move-result-object v0

    .line 968
    iput-object v0, v11, Ld0/I;->G:Ld0/a0;

    .line 969
    .line 970
    invoke-virtual/range {p1 .. p1}, LV/T;->p()Z

    .line 971
    .line 972
    .line 973
    move-result v0

    .line 974
    if-nez v0, :cond_31

    .line 975
    .line 976
    iput-object v14, v11, Ld0/I;->U:Ld0/H;

    .line 977
    .line 978
    :cond_31
    invoke-virtual {v11, v15}, Ld0/I;->k(Z)V

    .line 979
    .line 980
    .line 981
    iget-object v0, v11, Ld0/I;->o:LY/u;

    .line 982
    .line 983
    invoke-virtual {v0, v13}, LY/u;->e(I)Z

    .line 984
    .line 985
    .line 986
    return-void

    .line 987
    :goto_30
    iget-object v1, v11, Ld0/I;->G:Ld0/a0;

    .line 988
    .line 989
    iget-object v4, v1, Ld0/a0;->a:LV/T;

    .line 990
    .line 991
    iget-object v5, v1, Ld0/a0;->b:Ln0/A;

    .line 992
    .line 993
    iget-boolean v1, v7, Ld0/G;->f:Z

    .line 994
    .line 995
    if-eqz v1, :cond_32

    .line 996
    .line 997
    move-wide/from16 v6, v23

    .line 998
    .line 999
    goto :goto_31

    .line 1000
    :cond_32
    move-wide/from16 v6, v16

    .line 1001
    .line 1002
    :goto_31
    const/16 v16, 0x0

    .line 1003
    .line 1004
    move-object/from16 v1, p0

    .line 1005
    .line 1006
    move-object/from16 v2, p1

    .line 1007
    .line 1008
    move-object v3, v10

    .line 1009
    const/4 v13, 0x0

    .line 1010
    move/from16 v8, v16

    .line 1011
    .line 1012
    invoke-virtual/range {v1 .. v8}, Ld0/I;->m0(LV/T;Ln0/A;LV/T;Ln0/A;JZ)V

    .line 1013
    .line 1014
    .line 1015
    if-nez v15, :cond_33

    .line 1016
    .line 1017
    iget-object v1, v11, Ld0/I;->G:Ld0/a0;

    .line 1018
    .line 1019
    iget-wide v1, v1, Ld0/a0;->c:J

    .line 1020
    .line 1021
    cmp-long v3, v25, v1

    .line 1022
    .line 1023
    if-eqz v3, :cond_36

    .line 1024
    .line 1025
    :cond_33
    iget-object v1, v11, Ld0/I;->G:Ld0/a0;

    .line 1026
    .line 1027
    iget-object v2, v1, Ld0/a0;->b:Ln0/A;

    .line 1028
    .line 1029
    iget-object v2, v2, Ln0/A;->a:Ljava/lang/Object;

    .line 1030
    .line 1031
    iget-object v1, v1, Ld0/a0;->a:LV/T;

    .line 1032
    .line 1033
    if-eqz v15, :cond_34

    .line 1034
    .line 1035
    if-eqz p2, :cond_34

    .line 1036
    .line 1037
    invoke-virtual {v1}, LV/T;->p()Z

    .line 1038
    .line 1039
    .line 1040
    move-result v3

    .line 1041
    if-nez v3, :cond_34

    .line 1042
    .line 1043
    iget-object v3, v11, Ld0/I;->s:LV/Q;

    .line 1044
    .line 1045
    invoke-virtual {v1, v2, v3}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 1046
    .line 1047
    .line 1048
    move-result-object v1

    .line 1049
    iget-boolean v1, v1, LV/Q;->f:Z

    .line 1050
    .line 1051
    if-nez v1, :cond_34

    .line 1052
    .line 1053
    const/16 v18, 0x1

    .line 1054
    .line 1055
    goto :goto_32

    .line 1056
    :cond_34
    const/16 v18, 0x0

    .line 1057
    .line 1058
    :goto_32
    iget-object v1, v11, Ld0/I;->G:Ld0/a0;

    .line 1059
    .line 1060
    iget-wide v7, v1, Ld0/a0;->d:J

    .line 1061
    .line 1062
    invoke-virtual {v12, v2}, LV/T;->b(Ljava/lang/Object;)I

    .line 1063
    .line 1064
    .line 1065
    move-result v1

    .line 1066
    if-ne v1, v9, :cond_35

    .line 1067
    .line 1068
    const/16 v19, 0x4

    .line 1069
    .line 1070
    :cond_35
    move-object/from16 v1, p0

    .line 1071
    .line 1072
    move-object v2, v10

    .line 1073
    move-wide/from16 v3, v23

    .line 1074
    .line 1075
    move-wide/from16 v5, v25

    .line 1076
    .line 1077
    move/from16 v9, v18

    .line 1078
    .line 1079
    move/from16 v10, v19

    .line 1080
    .line 1081
    invoke-virtual/range {v1 .. v10}, Ld0/I;->p(Ln0/A;JJJZI)Ld0/a0;

    .line 1082
    .line 1083
    .line 1084
    move-result-object v1

    .line 1085
    iput-object v1, v11, Ld0/I;->G:Ld0/a0;

    .line 1086
    .line 1087
    :cond_36
    invoke-virtual/range {p0 .. p0}, Ld0/I;->H()V

    .line 1088
    .line 1089
    .line 1090
    iget-object v1, v11, Ld0/I;->G:Ld0/a0;

    .line 1091
    .line 1092
    iget-object v1, v1, Ld0/a0;->a:LV/T;

    .line 1093
    .line 1094
    invoke-virtual {v11, v12, v1}, Ld0/I;->J(LV/T;LV/T;)V

    .line 1095
    .line 1096
    .line 1097
    iget-object v1, v11, Ld0/I;->G:Ld0/a0;

    .line 1098
    .line 1099
    invoke-virtual {v1, v12}, Ld0/a0;->h(LV/T;)Ld0/a0;

    .line 1100
    .line 1101
    .line 1102
    move-result-object v1

    .line 1103
    iput-object v1, v11, Ld0/I;->G:Ld0/a0;

    .line 1104
    .line 1105
    invoke-virtual/range {p1 .. p1}, LV/T;->p()Z

    .line 1106
    .line 1107
    .line 1108
    move-result v1

    .line 1109
    if-nez v1, :cond_37

    .line 1110
    .line 1111
    iput-object v14, v11, Ld0/I;->U:Ld0/H;

    .line 1112
    .line 1113
    :cond_37
    invoke-virtual {v11, v13}, Ld0/I;->k(Z)V

    .line 1114
    .line 1115
    .line 1116
    iget-object v1, v11, Ld0/I;->o:LY/u;

    .line 1117
    .line 1118
    const/4 v2, 0x2

    .line 1119
    invoke-virtual {v1, v2}, LY/u;->e(I)Z

    .line 1120
    .line 1121
    .line 1122
    throw v0
.end method

.method public final l0()V
    .locals 24

    .line 1
    move-object/from16 v10, p0

    .line 2
    .line 3
    const/4 v11, 0x3

    .line 4
    const/4 v12, 0x2

    .line 5
    const/4 v13, 0x0

    .line 6
    const/4 v14, 0x1

    .line 7
    iget-object v0, v10, Ld0/I;->y:Ld0/P;

    .line 8
    .line 9
    iget-object v0, v0, Ld0/P;->i:Ld0/N;

    .line 10
    .line 11
    if-nez v0, :cond_0

    .line 12
    .line 13
    return-void

    .line 14
    :cond_0
    iget-boolean v1, v0, Ld0/N;->e:Z

    .line 15
    .line 16
    const-wide v15, -0x7fffffffffffffffL    # -4.9E-324

    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    if-eqz v1, :cond_1

    .line 22
    .line 23
    iget-object v1, v0, Ld0/N;->a:Ljava/lang/Object;

    .line 24
    .line 25
    invoke-interface {v1}, Ln0/y;->q()J

    .line 26
    .line 27
    .line 28
    move-result-wide v1

    .line 29
    move-wide v6, v1

    .line 30
    goto :goto_0

    .line 31
    :cond_1
    move-wide v6, v15

    .line 32
    :goto_0
    const/16 v9, 0x10

    .line 33
    .line 34
    cmp-long v1, v6, v15

    .line 35
    .line 36
    if-eqz v1, :cond_4

    .line 37
    .line 38
    invoke-virtual {v0}, Ld0/N;->g()Z

    .line 39
    .line 40
    .line 41
    move-result v1

    .line 42
    if-nez v1, :cond_2

    .line 43
    .line 44
    iget-object v1, v10, Ld0/I;->y:Ld0/P;

    .line 45
    .line 46
    invoke-virtual {v1, v0}, Ld0/P;->l(Ld0/N;)Z

    .line 47
    .line 48
    .line 49
    invoke-virtual {v10, v13}, Ld0/I;->k(Z)V

    .line 50
    .line 51
    .line 52
    invoke-virtual/range {p0 .. p0}, Ld0/I;->t()V

    .line 53
    .line 54
    .line 55
    :cond_2
    invoke-virtual {v10, v6, v7}, Ld0/I;->I(J)V

    .line 56
    .line 57
    .line 58
    iget-object v0, v10, Ld0/I;->G:Ld0/a0;

    .line 59
    .line 60
    iget-wide v0, v0, Ld0/a0;->s:J

    .line 61
    .line 62
    cmp-long v2, v6, v0

    .line 63
    .line 64
    if-eqz v2, :cond_3

    .line 65
    .line 66
    iget-object v0, v10, Ld0/I;->G:Ld0/a0;

    .line 67
    .line 68
    iget-object v1, v0, Ld0/a0;->b:Ln0/A;

    .line 69
    .line 70
    iget-wide v4, v0, Ld0/a0;->c:J

    .line 71
    .line 72
    const/4 v8, 0x1

    .line 73
    const/16 v17, 0x5

    .line 74
    .line 75
    move-object/from16 v0, p0

    .line 76
    .line 77
    move-wide v2, v6

    .line 78
    const/16 v15, 0x10

    .line 79
    .line 80
    move/from16 v9, v17

    .line 81
    .line 82
    invoke-virtual/range {v0 .. v9}, Ld0/I;->p(Ln0/A;JJJZI)Ld0/a0;

    .line 83
    .line 84
    .line 85
    move-result-object v0

    .line 86
    iput-object v0, v10, Ld0/I;->G:Ld0/a0;

    .line 87
    .line 88
    goto/16 :goto_7

    .line 89
    .line 90
    :cond_3
    const/16 v15, 0x10

    .line 91
    .line 92
    goto/16 :goto_7

    .line 93
    .line 94
    :cond_4
    const/16 v15, 0x10

    .line 95
    .line 96
    iget-object v1, v10, Ld0/I;->u:Ld0/l;

    .line 97
    .line 98
    iget-object v2, v10, Ld0/I;->y:Ld0/P;

    .line 99
    .line 100
    iget-object v2, v2, Ld0/P;->j:Ld0/N;

    .line 101
    .line 102
    if-eq v0, v2, :cond_5

    .line 103
    .line 104
    const/4 v2, 0x1

    .line 105
    goto :goto_1

    .line 106
    :cond_5
    const/4 v2, 0x0

    .line 107
    :goto_1
    iget-object v3, v1, Ld0/l;->i:Ld0/f;

    .line 108
    .line 109
    iget-object v4, v1, Ld0/l;->g:Ld0/i0;

    .line 110
    .line 111
    if-eqz v3, :cond_a

    .line 112
    .line 113
    invoke-virtual {v3}, Ld0/f;->k()Z

    .line 114
    .line 115
    .line 116
    move-result v3

    .line 117
    if-nez v3, :cond_a

    .line 118
    .line 119
    if-eqz v2, :cond_6

    .line 120
    .line 121
    iget-object v3, v1, Ld0/l;->i:Ld0/f;

    .line 122
    .line 123
    iget v3, v3, Ld0/f;->n:I

    .line 124
    .line 125
    if-ne v3, v12, :cond_a

    .line 126
    .line 127
    :cond_6
    iget-object v3, v1, Ld0/l;->i:Ld0/f;

    .line 128
    .line 129
    invoke-virtual {v3}, Ld0/f;->l()Z

    .line 130
    .line 131
    .line 132
    move-result v3

    .line 133
    if-nez v3, :cond_7

    .line 134
    .line 135
    if-nez v2, :cond_a

    .line 136
    .line 137
    iget-object v2, v1, Ld0/l;->i:Ld0/f;

    .line 138
    .line 139
    invoke-virtual {v2}, Ld0/f;->j()Z

    .line 140
    .line 141
    .line 142
    move-result v2

    .line 143
    if-eqz v2, :cond_7

    .line 144
    .line 145
    goto :goto_2

    .line 146
    :cond_7
    iget-object v2, v1, Ld0/l;->j:Ld0/M;

    .line 147
    .line 148
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 149
    .line 150
    .line 151
    invoke-interface {v2}, Ld0/M;->e()J

    .line 152
    .line 153
    .line 154
    move-result-wide v5

    .line 155
    iget-boolean v3, v1, Ld0/l;->k:Z

    .line 156
    .line 157
    if-eqz v3, :cond_9

    .line 158
    .line 159
    invoke-virtual {v4}, Ld0/i0;->e()J

    .line 160
    .line 161
    .line 162
    move-result-wide v7

    .line 163
    cmp-long v3, v5, v7

    .line 164
    .line 165
    if-gez v3, :cond_8

    .line 166
    .line 167
    iget-boolean v2, v4, Ld0/i0;->h:Z

    .line 168
    .line 169
    if-eqz v2, :cond_b

    .line 170
    .line 171
    invoke-virtual {v4}, Ld0/i0;->e()J

    .line 172
    .line 173
    .line 174
    move-result-wide v2

    .line 175
    invoke-virtual {v4, v2, v3}, Ld0/i0;->c(J)V

    .line 176
    .line 177
    .line 178
    iput-boolean v13, v4, Ld0/i0;->h:Z

    .line 179
    .line 180
    goto :goto_3

    .line 181
    :cond_8
    iput-boolean v13, v1, Ld0/l;->k:Z

    .line 182
    .line 183
    iget-boolean v3, v1, Ld0/l;->l:Z

    .line 184
    .line 185
    if-eqz v3, :cond_9

    .line 186
    .line 187
    invoke-virtual {v4}, Ld0/i0;->f()V

    .line 188
    .line 189
    .line 190
    :cond_9
    invoke-virtual {v4, v5, v6}, Ld0/i0;->c(J)V

    .line 191
    .line 192
    .line 193
    invoke-interface {v2}, Ld0/M;->a()LV/I;

    .line 194
    .line 195
    .line 196
    move-result-object v2

    .line 197
    iget-object v3, v4, Ld0/i0;->k:LV/I;

    .line 198
    .line 199
    invoke-virtual {v2, v3}, LV/I;->equals(Ljava/lang/Object;)Z

    .line 200
    .line 201
    .line 202
    move-result v3

    .line 203
    if-nez v3, :cond_b

    .line 204
    .line 205
    invoke-virtual {v4, v2}, Ld0/i0;->d(LV/I;)V

    .line 206
    .line 207
    .line 208
    iget-object v3, v1, Ld0/l;->h:Ld0/I;

    .line 209
    .line 210
    iget-object v3, v3, Ld0/I;->o:LY/u;

    .line 211
    .line 212
    invoke-virtual {v3, v15, v2}, LY/u;->a(ILjava/lang/Object;)LY/t;

    .line 213
    .line 214
    .line 215
    move-result-object v2

    .line 216
    invoke-virtual {v2}, LY/t;->b()V

    .line 217
    .line 218
    .line 219
    goto :goto_3

    .line 220
    :cond_a
    :goto_2
    iput-boolean v14, v1, Ld0/l;->k:Z

    .line 221
    .line 222
    iget-boolean v2, v1, Ld0/l;->l:Z

    .line 223
    .line 224
    if-eqz v2, :cond_b

    .line 225
    .line 226
    invoke-virtual {v4}, Ld0/i0;->f()V

    .line 227
    .line 228
    .line 229
    :cond_b
    :goto_3
    invoke-virtual {v1}, Ld0/l;->e()J

    .line 230
    .line 231
    .line 232
    move-result-wide v1

    .line 233
    iput-wide v1, v10, Ld0/I;->V:J

    .line 234
    .line 235
    iget-wide v3, v0, Ld0/N;->p:J

    .line 236
    .line 237
    sub-long v6, v1, v3

    .line 238
    .line 239
    iget-object v0, v10, Ld0/I;->G:Ld0/a0;

    .line 240
    .line 241
    iget-wide v0, v0, Ld0/a0;->s:J

    .line 242
    .line 243
    iget-object v0, v10, Ld0/I;->v:Ljava/util/ArrayList;

    .line 244
    .line 245
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 246
    .line 247
    .line 248
    move-result v0

    .line 249
    if-nez v0, :cond_12

    .line 250
    .line 251
    iget-object v0, v10, Ld0/I;->G:Ld0/a0;

    .line 252
    .line 253
    iget-object v0, v0, Ld0/a0;->b:Ln0/A;

    .line 254
    .line 255
    invoke-virtual {v0}, Ln0/A;->b()Z

    .line 256
    .line 257
    .line 258
    move-result v0

    .line 259
    if-eqz v0, :cond_c

    .line 260
    .line 261
    goto :goto_6

    .line 262
    :cond_c
    iget-boolean v0, v10, Ld0/I;->Y:Z

    .line 263
    .line 264
    if-eqz v0, :cond_d

    .line 265
    .line 266
    iput-boolean v13, v10, Ld0/I;->Y:Z

    .line 267
    .line 268
    :cond_d
    iget-object v0, v10, Ld0/I;->G:Ld0/a0;

    .line 269
    .line 270
    iget-object v1, v0, Ld0/a0;->a:LV/T;

    .line 271
    .line 272
    iget-object v0, v0, Ld0/a0;->b:Ln0/A;

    .line 273
    .line 274
    iget-object v0, v0, Ln0/A;->a:Ljava/lang/Object;

    .line 275
    .line 276
    invoke-virtual {v1, v0}, LV/T;->b(Ljava/lang/Object;)I

    .line 277
    .line 278
    .line 279
    iget v0, v10, Ld0/I;->X:I

    .line 280
    .line 281
    iget-object v1, v10, Ld0/I;->v:Ljava/util/ArrayList;

    .line 282
    .line 283
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 284
    .line 285
    .line 286
    move-result v1

    .line 287
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    .line 288
    .line 289
    .line 290
    move-result v0

    .line 291
    if-lez v0, :cond_f

    .line 292
    .line 293
    iget-object v1, v10, Ld0/I;->v:Ljava/util/ArrayList;

    .line 294
    .line 295
    add-int/lit8 v2, v0, -0x1

    .line 296
    .line 297
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 298
    .line 299
    .line 300
    move-result-object v1

    .line 301
    if-nez v1, :cond_e

    .line 302
    .line 303
    goto :goto_4

    .line 304
    :cond_e
    new-instance v0, Ljava/lang/ClassCastException;

    .line 305
    .line 306
    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    .line 307
    .line 308
    .line 309
    throw v0

    .line 310
    :cond_f
    :goto_4
    iget-object v1, v10, Ld0/I;->v:Ljava/util/ArrayList;

    .line 311
    .line 312
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 313
    .line 314
    .line 315
    move-result v1

    .line 316
    if-ge v0, v1, :cond_11

    .line 317
    .line 318
    iget-object v1, v10, Ld0/I;->v:Ljava/util/ArrayList;

    .line 319
    .line 320
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 321
    .line 322
    .line 323
    move-result-object v1

    .line 324
    if-nez v1, :cond_10

    .line 325
    .line 326
    goto :goto_5

    .line 327
    :cond_10
    new-instance v0, Ljava/lang/ClassCastException;

    .line 328
    .line 329
    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    .line 330
    .line 331
    .line 332
    throw v0

    .line 333
    :cond_11
    :goto_5
    iput v0, v10, Ld0/I;->X:I

    .line 334
    .line 335
    :cond_12
    :goto_6
    iget-object v0, v10, Ld0/I;->u:Ld0/l;

    .line 336
    .line 337
    invoke-virtual {v0}, Ld0/l;->b()Z

    .line 338
    .line 339
    .line 340
    move-result v0

    .line 341
    if-eqz v0, :cond_13

    .line 342
    .line 343
    iget-object v0, v10, Ld0/I;->H:Lb1/w;

    .line 344
    .line 345
    iget-boolean v0, v0, Lb1/w;->d:Z

    .line 346
    .line 347
    xor-int/lit8 v8, v0, 0x1

    .line 348
    .line 349
    iget-object v0, v10, Ld0/I;->G:Ld0/a0;

    .line 350
    .line 351
    iget-object v1, v0, Ld0/a0;->b:Ln0/A;

    .line 352
    .line 353
    iget-wide v4, v0, Ld0/a0;->c:J

    .line 354
    .line 355
    const/4 v9, 0x6

    .line 356
    move-object/from16 v0, p0

    .line 357
    .line 358
    move-wide v2, v6

    .line 359
    invoke-virtual/range {v0 .. v9}, Ld0/I;->p(Ln0/A;JJJZI)Ld0/a0;

    .line 360
    .line 361
    .line 362
    move-result-object v0

    .line 363
    iput-object v0, v10, Ld0/I;->G:Ld0/a0;

    .line 364
    .line 365
    goto :goto_7

    .line 366
    :cond_13
    iget-object v0, v10, Ld0/I;->G:Ld0/a0;

    .line 367
    .line 368
    iput-wide v6, v0, Ld0/a0;->s:J

    .line 369
    .line 370
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 371
    .line 372
    .line 373
    move-result-wide v1

    .line 374
    iput-wide v1, v0, Ld0/a0;->t:J

    .line 375
    .line 376
    :goto_7
    iget-object v0, v10, Ld0/I;->y:Ld0/P;

    .line 377
    .line 378
    iget-object v0, v0, Ld0/P;->k:Ld0/N;

    .line 379
    .line 380
    iget-object v1, v10, Ld0/I;->G:Ld0/a0;

    .line 381
    .line 382
    invoke-virtual {v0}, Ld0/N;->d()J

    .line 383
    .line 384
    .line 385
    move-result-wide v2

    .line 386
    iput-wide v2, v1, Ld0/a0;->q:J

    .line 387
    .line 388
    iget-object v0, v10, Ld0/I;->G:Ld0/a0;

    .line 389
    .line 390
    iget-wide v1, v0, Ld0/a0;->q:J

    .line 391
    .line 392
    invoke-virtual {v10, v1, v2}, Ld0/I;->h(J)J

    .line 393
    .line 394
    .line 395
    move-result-wide v1

    .line 396
    iput-wide v1, v0, Ld0/a0;->r:J

    .line 397
    .line 398
    iget-object v0, v10, Ld0/I;->G:Ld0/a0;

    .line 399
    .line 400
    iget-boolean v1, v0, Ld0/a0;->l:Z

    .line 401
    .line 402
    if-eqz v1, :cond_1c

    .line 403
    .line 404
    iget v1, v0, Ld0/a0;->e:I

    .line 405
    .line 406
    if-ne v1, v11, :cond_1c

    .line 407
    .line 408
    iget-object v1, v0, Ld0/a0;->a:LV/T;

    .line 409
    .line 410
    iget-object v0, v0, Ld0/a0;->b:Ln0/A;

    .line 411
    .line 412
    invoke-virtual {v10, v1, v0}, Ld0/I;->e0(LV/T;Ln0/A;)Z

    .line 413
    .line 414
    .line 415
    move-result v0

    .line 416
    if-eqz v0, :cond_1c

    .line 417
    .line 418
    iget-object v0, v10, Ld0/I;->G:Ld0/a0;

    .line 419
    .line 420
    iget-object v1, v0, Ld0/a0;->o:LV/I;

    .line 421
    .line 422
    iget v1, v1, LV/I;->a:F

    .line 423
    .line 424
    const/high16 v2, 0x3f800000    # 1.0f

    .line 425
    .line 426
    cmpl-float v1, v1, v2

    .line 427
    .line 428
    if-nez v1, :cond_1c

    .line 429
    .line 430
    iget-object v1, v10, Ld0/I;->A:Ld0/i;

    .line 431
    .line 432
    iget-object v3, v0, Ld0/a0;->a:LV/T;

    .line 433
    .line 434
    iget-object v4, v0, Ld0/a0;->b:Ln0/A;

    .line 435
    .line 436
    iget-object v4, v4, Ln0/A;->a:Ljava/lang/Object;

    .line 437
    .line 438
    iget-wide v5, v0, Ld0/a0;->s:J

    .line 439
    .line 440
    invoke-virtual {v10, v3, v4, v5, v6}, Ld0/I;->f(LV/T;Ljava/lang/Object;J)J

    .line 441
    .line 442
    .line 443
    move-result-wide v3

    .line 444
    iget-object v0, v10, Ld0/I;->G:Ld0/a0;

    .line 445
    .line 446
    iget-wide v5, v0, Ld0/a0;->r:J

    .line 447
    .line 448
    iget-wide v7, v1, Ld0/i;->c:J

    .line 449
    .line 450
    const-wide v16, -0x7fffffffffffffffL    # -4.9E-324

    .line 451
    .line 452
    .line 453
    .line 454
    .line 455
    cmp-long v0, v7, v16

    .line 456
    .line 457
    if-nez v0, :cond_14

    .line 458
    .line 459
    :goto_8
    move-object v0, v10

    .line 460
    goto/16 :goto_d

    .line 461
    .line 462
    :cond_14
    sub-long v5, v3, v5

    .line 463
    .line 464
    iget-wide v7, v1, Ld0/i;->m:J

    .line 465
    .line 466
    cmp-long v0, v7, v16

    .line 467
    .line 468
    if-nez v0, :cond_15

    .line 469
    .line 470
    iput-wide v5, v1, Ld0/i;->m:J

    .line 471
    .line 472
    const-wide/16 v5, 0x0

    .line 473
    .line 474
    iput-wide v5, v1, Ld0/i;->n:J

    .line 475
    .line 476
    goto :goto_9

    .line 477
    :cond_15
    long-to-float v0, v7

    .line 478
    const v7, 0x3f7fbe77    # 0.999f

    .line 479
    .line 480
    .line 481
    mul-float v0, v0, v7

    .line 482
    .line 483
    long-to-float v8, v5

    .line 484
    const v9, 0x3a831200    # 9.999871E-4f

    .line 485
    .line 486
    .line 487
    mul-float v8, v8, v9

    .line 488
    .line 489
    add-float/2addr v8, v0

    .line 490
    float-to-long v14, v8

    .line 491
    invoke-static {v5, v6, v14, v15}, Ljava/lang/Math;->max(JJ)J

    .line 492
    .line 493
    .line 494
    move-result-wide v14

    .line 495
    iput-wide v14, v1, Ld0/i;->m:J

    .line 496
    .line 497
    sub-long/2addr v5, v14

    .line 498
    invoke-static {v5, v6}, Ljava/lang/Math;->abs(J)J

    .line 499
    .line 500
    .line 501
    move-result-wide v5

    .line 502
    iget-wide v14, v1, Ld0/i;->n:J

    .line 503
    .line 504
    long-to-float v8, v14

    .line 505
    mul-float v7, v7, v8

    .line 506
    .line 507
    long-to-float v5, v5

    .line 508
    mul-float v9, v9, v5

    .line 509
    .line 510
    add-float/2addr v9, v7

    .line 511
    float-to-long v5, v9

    .line 512
    iput-wide v5, v1, Ld0/i;->n:J

    .line 513
    .line 514
    :goto_9
    iget-wide v5, v1, Ld0/i;->l:J

    .line 515
    .line 516
    const-wide/16 v7, 0x3e8

    .line 517
    .line 518
    const-wide v14, -0x7fffffffffffffffL    # -4.9E-324

    .line 519
    .line 520
    .line 521
    .line 522
    .line 523
    cmp-long v9, v5, v14

    .line 524
    .line 525
    if-eqz v9, :cond_16

    .line 526
    .line 527
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 528
    .line 529
    .line 530
    move-result-wide v5

    .line 531
    iget-wide v14, v1, Ld0/i;->l:J

    .line 532
    .line 533
    sub-long/2addr v5, v14

    .line 534
    cmp-long v9, v5, v7

    .line 535
    .line 536
    if-gez v9, :cond_16

    .line 537
    .line 538
    iget v2, v1, Ld0/i;->k:F

    .line 539
    .line 540
    goto :goto_8

    .line 541
    :cond_16
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 542
    .line 543
    .line 544
    move-result-wide v5

    .line 545
    iput-wide v5, v1, Ld0/i;->l:J

    .line 546
    .line 547
    iget-wide v5, v1, Ld0/i;->m:J

    .line 548
    .line 549
    const-wide/16 v14, 0x3

    .line 550
    .line 551
    iget-wide v12, v1, Ld0/i;->n:J

    .line 552
    .line 553
    mul-long v12, v12, v14

    .line 554
    .line 555
    add-long v22, v12, v5

    .line 556
    .line 557
    iget-wide v5, v1, Ld0/i;->h:J

    .line 558
    .line 559
    const v12, 0x33d6bf95    # 1.0E-7f

    .line 560
    .line 561
    .line 562
    cmp-long v13, v5, v22

    .line 563
    .line 564
    if-lez v13, :cond_19

    .line 565
    .line 566
    invoke-static {v7, v8}, LY/x;->L(J)J

    .line 567
    .line 568
    .line 569
    move-result-wide v5

    .line 570
    iget v7, v1, Ld0/i;->k:F

    .line 571
    .line 572
    sub-float/2addr v7, v2

    .line 573
    long-to-float v5, v5

    .line 574
    mul-float v7, v7, v5

    .line 575
    .line 576
    float-to-long v6, v7

    .line 577
    iget v8, v1, Ld0/i;->i:F

    .line 578
    .line 579
    sub-float/2addr v8, v2

    .line 580
    mul-float v8, v8, v5

    .line 581
    .line 582
    float-to-long v13, v8

    .line 583
    add-long/2addr v6, v13

    .line 584
    iget-wide v13, v1, Ld0/i;->e:J

    .line 585
    .line 586
    iget-wide v9, v1, Ld0/i;->h:J

    .line 587
    .line 588
    sub-long/2addr v9, v6

    .line 589
    new-array v6, v11, [J

    .line 590
    .line 591
    const/4 v5, 0x0

    .line 592
    aput-wide v22, v6, v5

    .line 593
    .line 594
    const/4 v0, 0x1

    .line 595
    aput-wide v13, v6, v0

    .line 596
    .line 597
    const/4 v7, 0x2

    .line 598
    aput-wide v9, v6, v7

    .line 599
    .line 600
    aget-wide v7, v6, v5

    .line 601
    .line 602
    const/4 v5, 0x1

    .line 603
    :goto_a
    if-ge v5, v11, :cond_18

    .line 604
    .line 605
    aget-wide v13, v6, v5

    .line 606
    .line 607
    cmp-long v10, v13, v7

    .line 608
    .line 609
    if-lez v10, :cond_17

    .line 610
    .line 611
    move-wide v7, v13

    .line 612
    :cond_17
    add-int/2addr v5, v0

    .line 613
    goto :goto_a

    .line 614
    :cond_18
    iput-wide v7, v1, Ld0/i;->h:J

    .line 615
    .line 616
    goto :goto_b

    .line 617
    :cond_19
    iget v0, v1, Ld0/i;->k:F

    .line 618
    .line 619
    sub-float/2addr v0, v2

    .line 620
    const/4 v5, 0x0

    .line 621
    invoke-static {v5, v0}, Ljava/lang/Math;->max(FF)F

    .line 622
    .line 623
    .line 624
    move-result v0

    .line 625
    div-float/2addr v0, v12

    .line 626
    float-to-long v5, v0

    .line 627
    sub-long v18, v3, v5

    .line 628
    .line 629
    iget-wide v5, v1, Ld0/i;->h:J

    .line 630
    .line 631
    move-wide/from16 v20, v5

    .line 632
    .line 633
    invoke-static/range {v18 .. v23}, LY/x;->j(JJJ)J

    .line 634
    .line 635
    .line 636
    move-result-wide v5

    .line 637
    iput-wide v5, v1, Ld0/i;->h:J

    .line 638
    .line 639
    iget-wide v7, v1, Ld0/i;->g:J

    .line 640
    .line 641
    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    .line 642
    .line 643
    .line 644
    .line 645
    .line 646
    cmp-long v0, v7, v10

    .line 647
    .line 648
    if-eqz v0, :cond_1a

    .line 649
    .line 650
    cmp-long v0, v5, v7

    .line 651
    .line 652
    if-lez v0, :cond_1a

    .line 653
    .line 654
    iput-wide v7, v1, Ld0/i;->h:J

    .line 655
    .line 656
    :cond_1a
    :goto_b
    iget-wide v5, v1, Ld0/i;->h:J

    .line 657
    .line 658
    sub-long/2addr v3, v5

    .line 659
    invoke-static {v3, v4}, Ljava/lang/Math;->abs(J)J

    .line 660
    .line 661
    .line 662
    move-result-wide v5

    .line 663
    iget-wide v7, v1, Ld0/i;->a:J

    .line 664
    .line 665
    cmp-long v0, v5, v7

    .line 666
    .line 667
    if-gez v0, :cond_1b

    .line 668
    .line 669
    iput v2, v1, Ld0/i;->k:F

    .line 670
    .line 671
    goto :goto_c

    .line 672
    :cond_1b
    long-to-float v0, v3

    .line 673
    mul-float v12, v12, v0

    .line 674
    .line 675
    add-float/2addr v12, v2

    .line 676
    iget v0, v1, Ld0/i;->j:F

    .line 677
    .line 678
    iget v2, v1, Ld0/i;->i:F

    .line 679
    .line 680
    invoke-static {v12, v0, v2}, LY/x;->h(FFF)F

    .line 681
    .line 682
    .line 683
    move-result v0

    .line 684
    iput v0, v1, Ld0/i;->k:F

    .line 685
    .line 686
    :goto_c
    iget v2, v1, Ld0/i;->k:F

    .line 687
    .line 688
    move-object/from16 v0, p0

    .line 689
    .line 690
    :goto_d
    iget-object v1, v0, Ld0/I;->u:Ld0/l;

    .line 691
    .line 692
    invoke-virtual {v1}, Ld0/l;->a()LV/I;

    .line 693
    .line 694
    .line 695
    move-result-object v1

    .line 696
    iget v1, v1, LV/I;->a:F

    .line 697
    .line 698
    cmpl-float v1, v1, v2

    .line 699
    .line 700
    if-eqz v1, :cond_1d

    .line 701
    .line 702
    iget-object v1, v0, Ld0/I;->G:Ld0/a0;

    .line 703
    .line 704
    iget-object v1, v1, Ld0/a0;->o:LV/I;

    .line 705
    .line 706
    new-instance v3, LV/I;

    .line 707
    .line 708
    iget v1, v1, LV/I;->b:F

    .line 709
    .line 710
    invoke-direct {v3, v2, v1}, LV/I;-><init>(FF)V

    .line 711
    .line 712
    .line 713
    iget-object v1, v0, Ld0/I;->o:LY/u;

    .line 714
    .line 715
    const/16 v2, 0x10

    .line 716
    .line 717
    invoke-virtual {v1, v2}, LY/u;->d(I)V

    .line 718
    .line 719
    .line 720
    iget-object v1, v0, Ld0/I;->u:Ld0/l;

    .line 721
    .line 722
    invoke-virtual {v1, v3}, Ld0/l;->d(LV/I;)V

    .line 723
    .line 724
    .line 725
    iget-object v1, v0, Ld0/I;->G:Ld0/a0;

    .line 726
    .line 727
    iget-object v1, v1, Ld0/a0;->o:LV/I;

    .line 728
    .line 729
    iget-object v2, v0, Ld0/I;->u:Ld0/l;

    .line 730
    .line 731
    invoke-virtual {v2}, Ld0/l;->a()LV/I;

    .line 732
    .line 733
    .line 734
    move-result-object v2

    .line 735
    iget v2, v2, LV/I;->a:F

    .line 736
    .line 737
    const/4 v3, 0x0

    .line 738
    invoke-virtual {v0, v1, v2, v3, v3}, Ld0/I;->n(LV/I;FZZ)V

    .line 739
    .line 740
    .line 741
    goto :goto_e

    .line 742
    :cond_1c
    move-object v0, v10

    .line 743
    :cond_1d
    :goto_e
    return-void
.end method

.method public final m(Ln0/y;)V
    .locals 12

    .line 1
    iget-object v0, p0, Ld0/I;->y:Ld0/P;

    .line 2
    .line 3
    iget-object v1, v0, Ld0/P;->k:Ld0/N;

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    const/4 v3, 0x1

    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    iget-object v4, v1, Ld0/N;->a:Ljava/lang/Object;

    .line 10
    .line 11
    if-ne v4, p1, :cond_0

    .line 12
    .line 13
    const/4 v4, 0x1

    .line 14
    goto :goto_0

    .line 15
    :cond_0
    const/4 v4, 0x0

    .line 16
    :goto_0
    iget-object v5, p0, Ld0/I;->u:Ld0/l;

    .line 17
    .line 18
    if-eqz v4, :cond_3

    .line 19
    .line 20
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    .line 22
    .line 23
    iget-boolean p1, v1, Ld0/N;->e:Z

    .line 24
    .line 25
    if-nez p1, :cond_1

    .line 26
    .line 27
    invoke-virtual {v5}, Ld0/l;->a()LV/I;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    iget p1, p1, LV/I;->a:F

    .line 32
    .line 33
    iget-object v2, p0, Ld0/I;->G:Ld0/a0;

    .line 34
    .line 35
    iget-object v3, v2, Ld0/a0;->a:LV/T;

    .line 36
    .line 37
    iget-boolean v2, v2, Ld0/a0;->l:Z

    .line 38
    .line 39
    invoke-virtual {v1, p1, v3, v2}, Ld0/N;->f(FLV/T;Z)V

    .line 40
    .line 41
    .line 42
    :cond_1
    iget-object p1, v1, Ld0/N;->o:Lq0/u;

    .line 43
    .line 44
    invoke-virtual {p0, p1}, Ld0/I;->j0(Lq0/u;)V

    .line 45
    .line 46
    .line 47
    iget-object p1, v0, Ld0/P;->i:Ld0/N;

    .line 48
    .line 49
    if-ne v1, p1, :cond_2

    .line 50
    .line 51
    iget-object p1, v1, Ld0/N;->g:Ld0/O;

    .line 52
    .line 53
    iget-wide v2, p1, Ld0/O;->b:J

    .line 54
    .line 55
    invoke-virtual {p0, v2, v3}, Ld0/I;->I(J)V

    .line 56
    .line 57
    .line 58
    iget-object p1, p0, Ld0/I;->g:[Ld0/f;

    .line 59
    .line 60
    array-length p1, p1

    .line 61
    new-array p1, p1, [Z

    .line 62
    .line 63
    iget-object v0, v0, Ld0/P;->j:Ld0/N;

    .line 64
    .line 65
    invoke-virtual {v0}, Ld0/N;->e()J

    .line 66
    .line 67
    .line 68
    move-result-wide v2

    .line 69
    invoke-virtual {p0, p1, v2, v3}, Ld0/I;->e([ZJ)V

    .line 70
    .line 71
    .line 72
    iget-object p1, p0, Ld0/I;->G:Ld0/a0;

    .line 73
    .line 74
    iget-object v3, p1, Ld0/a0;->b:Ln0/A;

    .line 75
    .line 76
    iget-object v0, v1, Ld0/N;->g:Ld0/O;

    .line 77
    .line 78
    const/4 v11, 0x5

    .line 79
    iget-wide v6, p1, Ld0/a0;->c:J

    .line 80
    .line 81
    iget-wide v8, v0, Ld0/O;->b:J

    .line 82
    .line 83
    const/4 v10, 0x0

    .line 84
    move-object v2, p0

    .line 85
    move-wide v4, v8

    .line 86
    invoke-virtual/range {v2 .. v11}, Ld0/I;->p(Ln0/A;JJJZI)Ld0/a0;

    .line 87
    .line 88
    .line 89
    move-result-object p1

    .line 90
    iput-object p1, p0, Ld0/I;->G:Ld0/a0;

    .line 91
    .line 92
    :cond_2
    invoke-virtual {p0}, Ld0/I;->t()V

    .line 93
    .line 94
    .line 95
    goto :goto_3

    .line 96
    :cond_3
    :goto_1
    iget-object v1, v0, Ld0/P;->p:Ljava/util/ArrayList;

    .line 97
    .line 98
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 99
    .line 100
    .line 101
    move-result v1

    .line 102
    if-ge v2, v1, :cond_5

    .line 103
    .line 104
    iget-object v1, v0, Ld0/P;->p:Ljava/util/ArrayList;

    .line 105
    .line 106
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    move-result-object v1

    .line 110
    check-cast v1, Ld0/N;

    .line 111
    .line 112
    iget-object v4, v1, Ld0/N;->a:Ljava/lang/Object;

    .line 113
    .line 114
    if-ne v4, p1, :cond_4

    .line 115
    .line 116
    goto :goto_2

    .line 117
    :cond_4
    add-int/lit8 v2, v2, 0x1

    .line 118
    .line 119
    goto :goto_1

    .line 120
    :cond_5
    const/4 v1, 0x0

    .line 121
    :goto_2
    if-eqz v1, :cond_6

    .line 122
    .line 123
    iget-boolean v2, v1, Ld0/N;->e:Z

    .line 124
    .line 125
    xor-int/2addr v2, v3

    .line 126
    invoke-static {v2}, LY/l;->i(Z)V

    .line 127
    .line 128
    .line 129
    invoke-virtual {v5}, Ld0/l;->a()LV/I;

    .line 130
    .line 131
    .line 132
    move-result-object v2

    .line 133
    iget v2, v2, LV/I;->a:F

    .line 134
    .line 135
    iget-object v3, p0, Ld0/I;->G:Ld0/a0;

    .line 136
    .line 137
    iget-object v4, v3, Ld0/a0;->a:LV/T;

    .line 138
    .line 139
    iget-boolean v3, v3, Ld0/a0;->l:Z

    .line 140
    .line 141
    invoke-virtual {v1, v2, v4, v3}, Ld0/N;->f(FLV/T;Z)V

    .line 142
    .line 143
    .line 144
    iget-object v0, v0, Ld0/P;->l:Ld0/N;

    .line 145
    .line 146
    if-eqz v0, :cond_6

    .line 147
    .line 148
    iget-object v0, v0, Ld0/N;->a:Ljava/lang/Object;

    .line 149
    .line 150
    if-ne v0, p1, :cond_6

    .line 151
    .line 152
    invoke-virtual {p0}, Ld0/I;->u()V

    .line 153
    .line 154
    .line 155
    :cond_6
    :goto_3
    return-void
.end method

.method public final m0(LV/T;Ln0/A;LV/T;Ln0/A;JZ)V
    .locals 8

    .line 1
    invoke-virtual {p0, p1, p2}, Ld0/I;->e0(LV/T;Ln0/A;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_2

    .line 6
    .line 7
    invoke-virtual {p2}, Ln0/A;->b()Z

    .line 8
    .line 9
    .line 10
    move-result p1

    .line 11
    if-eqz p1, :cond_0

    .line 12
    .line 13
    sget-object p1, LV/I;->d:LV/I;

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    iget-object p1, p0, Ld0/I;->G:Ld0/a0;

    .line 17
    .line 18
    iget-object p1, p1, Ld0/a0;->o:LV/I;

    .line 19
    .line 20
    :goto_0
    iget-object p2, p0, Ld0/I;->u:Ld0/l;

    .line 21
    .line 22
    invoke-virtual {p2}, Ld0/l;->a()LV/I;

    .line 23
    .line 24
    .line 25
    move-result-object p3

    .line 26
    invoke-virtual {p3, p1}, LV/I;->equals(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    move-result p3

    .line 30
    if-nez p3, :cond_1

    .line 31
    .line 32
    iget-object p3, p0, Ld0/I;->o:LY/u;

    .line 33
    .line 34
    const/16 p4, 0x10

    .line 35
    .line 36
    invoke-virtual {p3, p4}, LY/u;->d(I)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {p2, p1}, Ld0/l;->d(LV/I;)V

    .line 40
    .line 41
    .line 42
    iget-object p2, p0, Ld0/I;->G:Ld0/a0;

    .line 43
    .line 44
    iget-object p2, p2, Ld0/a0;->o:LV/I;

    .line 45
    .line 46
    iget p1, p1, LV/I;->a:F

    .line 47
    .line 48
    const/4 p3, 0x0

    .line 49
    invoke-virtual {p0, p2, p1, p3, p3}, Ld0/I;->n(LV/I;FZZ)V

    .line 50
    .line 51
    .line 52
    :cond_1
    return-void

    .line 53
    :cond_2
    iget-object p2, p2, Ln0/A;->a:Ljava/lang/Object;

    .line 54
    .line 55
    iget-object v0, p0, Ld0/I;->s:LV/Q;

    .line 56
    .line 57
    invoke-virtual {p1, p2, v0}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 58
    .line 59
    .line 60
    move-result-object v1

    .line 61
    iget v1, v1, LV/Q;->c:I

    .line 62
    .line 63
    iget-object v2, p0, Ld0/I;->r:LV/S;

    .line 64
    .line 65
    invoke-virtual {p1, v1, v2}, LV/T;->n(ILV/S;)V

    .line 66
    .line 67
    .line 68
    iget-object v1, v2, LV/S;->j:LV/v;

    .line 69
    .line 70
    iget-object v3, p0, Ld0/I;->A:Ld0/i;

    .line 71
    .line 72
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 73
    .line 74
    .line 75
    iget-wide v4, v1, LV/v;->a:J

    .line 76
    .line 77
    invoke-static {v4, v5}, LY/x;->L(J)J

    .line 78
    .line 79
    .line 80
    move-result-wide v4

    .line 81
    iput-wide v4, v3, Ld0/i;->c:J

    .line 82
    .line 83
    iget-wide v4, v1, LV/v;->b:J

    .line 84
    .line 85
    invoke-static {v4, v5}, LY/x;->L(J)J

    .line 86
    .line 87
    .line 88
    move-result-wide v4

    .line 89
    iput-wide v4, v3, Ld0/i;->f:J

    .line 90
    .line 91
    iget-wide v4, v1, LV/v;->c:J

    .line 92
    .line 93
    invoke-static {v4, v5}, LY/x;->L(J)J

    .line 94
    .line 95
    .line 96
    move-result-wide v4

    .line 97
    iput-wide v4, v3, Ld0/i;->g:J

    .line 98
    .line 99
    iget v4, v1, LV/v;->d:F

    .line 100
    .line 101
    const v5, -0x800001

    .line 102
    .line 103
    .line 104
    cmpl-float v6, v4, v5

    .line 105
    .line 106
    if-eqz v6, :cond_3

    .line 107
    .line 108
    goto :goto_1

    .line 109
    :cond_3
    const v4, 0x3f7851ec    # 0.97f

    .line 110
    .line 111
    .line 112
    :goto_1
    iput v4, v3, Ld0/i;->j:F

    .line 113
    .line 114
    iget v1, v1, LV/v;->e:F

    .line 115
    .line 116
    cmpl-float v5, v1, v5

    .line 117
    .line 118
    if-eqz v5, :cond_4

    .line 119
    .line 120
    goto :goto_2

    .line 121
    :cond_4
    const v1, 0x3f83d70a    # 1.03f

    .line 122
    .line 123
    .line 124
    :goto_2
    iput v1, v3, Ld0/i;->i:F

    .line 125
    .line 126
    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    .line 127
    .line 128
    .line 129
    .line 130
    .line 131
    const/high16 v7, 0x3f800000    # 1.0f

    .line 132
    .line 133
    cmpl-float v4, v4, v7

    .line 134
    .line 135
    if-nez v4, :cond_5

    .line 136
    .line 137
    cmpl-float v1, v1, v7

    .line 138
    .line 139
    if-nez v1, :cond_5

    .line 140
    .line 141
    iput-wide v5, v3, Ld0/i;->c:J

    .line 142
    .line 143
    :cond_5
    invoke-virtual {v3}, Ld0/i;->a()V

    .line 144
    .line 145
    .line 146
    cmp-long v1, p5, v5

    .line 147
    .line 148
    if-eqz v1, :cond_6

    .line 149
    .line 150
    invoke-virtual {p0, p1, p2, p5, p6}, Ld0/I;->f(LV/T;Ljava/lang/Object;J)J

    .line 151
    .line 152
    .line 153
    move-result-wide p1

    .line 154
    iput-wide p1, v3, Ld0/i;->d:J

    .line 155
    .line 156
    invoke-virtual {v3}, Ld0/i;->a()V

    .line 157
    .line 158
    .line 159
    goto :goto_4

    .line 160
    :cond_6
    iget-object p1, v2, LV/S;->a:Ljava/lang/Object;

    .line 161
    .line 162
    invoke-virtual {p3}, LV/T;->p()Z

    .line 163
    .line 164
    .line 165
    move-result p2

    .line 166
    if-nez p2, :cond_7

    .line 167
    .line 168
    iget-object p2, p4, Ln0/A;->a:Ljava/lang/Object;

    .line 169
    .line 170
    invoke-virtual {p3, p2, v0}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 171
    .line 172
    .line 173
    move-result-object p2

    .line 174
    iget p2, p2, LV/Q;->c:I

    .line 175
    .line 176
    const-wide/16 p4, 0x0

    .line 177
    .line 178
    invoke-virtual {p3, p2, v2, p4, p5}, LV/T;->m(ILV/S;J)LV/S;

    .line 179
    .line 180
    .line 181
    move-result-object p2

    .line 182
    iget-object p2, p2, LV/S;->a:Ljava/lang/Object;

    .line 183
    .line 184
    goto :goto_3

    .line 185
    :cond_7
    const/4 p2, 0x0

    .line 186
    :goto_3
    invoke-static {p2, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 187
    .line 188
    .line 189
    move-result p1

    .line 190
    if-eqz p1, :cond_8

    .line 191
    .line 192
    if-eqz p7, :cond_9

    .line 193
    .line 194
    :cond_8
    iput-wide v5, v3, Ld0/i;->d:J

    .line 195
    .line 196
    invoke-virtual {v3}, Ld0/i;->a()V

    .line 197
    .line 198
    .line 199
    :cond_9
    :goto_4
    return-void
.end method

.method public final n(LV/I;FZZ)V
    .locals 4

    .line 1
    if-eqz p3, :cond_1

    .line 2
    .line 3
    if-eqz p4, :cond_0

    .line 4
    .line 5
    iget-object p3, p0, Ld0/I;->H:Lb1/w;

    .line 6
    .line 7
    const/4 p4, 0x1

    .line 8
    invoke-virtual {p3, p4}, Lb1/w;->f(I)V

    .line 9
    .line 10
    .line 11
    :cond_0
    iget-object p3, p0, Ld0/I;->G:Ld0/a0;

    .line 12
    .line 13
    invoke-virtual {p3, p1}, Ld0/a0;->f(LV/I;)Ld0/a0;

    .line 14
    .line 15
    .line 16
    move-result-object p3

    .line 17
    iput-object p3, p0, Ld0/I;->G:Ld0/a0;

    .line 18
    .line 19
    :cond_1
    iget p3, p1, LV/I;->a:F

    .line 20
    .line 21
    iget-object p4, p0, Ld0/I;->y:Ld0/P;

    .line 22
    .line 23
    iget-object p4, p4, Ld0/P;->i:Ld0/N;

    .line 24
    .line 25
    :goto_0
    const/4 v0, 0x0

    .line 26
    if-eqz p4, :cond_4

    .line 27
    .line 28
    iget-object v1, p4, Ld0/N;->o:Lq0/u;

    .line 29
    .line 30
    iget-object v1, v1, Lq0/u;->c:[Lq0/r;

    .line 31
    .line 32
    array-length v2, v1

    .line 33
    :goto_1
    if-ge v0, v2, :cond_3

    .line 34
    .line 35
    aget-object v3, v1, v0

    .line 36
    .line 37
    if-eqz v3, :cond_2

    .line 38
    .line 39
    invoke-interface {v3, p3}, Lq0/r;->m(F)V

    .line 40
    .line 41
    .line 42
    :cond_2
    add-int/lit8 v0, v0, 0x1

    .line 43
    .line 44
    goto :goto_1

    .line 45
    :cond_3
    iget-object p4, p4, Ld0/N;->m:Ld0/N;

    .line 46
    .line 47
    goto :goto_0

    .line 48
    :cond_4
    iget-object p3, p0, Ld0/I;->g:[Ld0/f;

    .line 49
    .line 50
    array-length p4, p3

    .line 51
    :goto_2
    if-ge v0, p4, :cond_6

    .line 52
    .line 53
    aget-object v1, p3, v0

    .line 54
    .line 55
    if-eqz v1, :cond_5

    .line 56
    .line 57
    iget v2, p1, LV/I;->a:F

    .line 58
    .line 59
    invoke-virtual {v1, p2, v2}, Ld0/f;->y(FF)V

    .line 60
    .line 61
    .line 62
    :cond_5
    add-int/lit8 v0, v0, 0x1

    .line 63
    .line 64
    goto :goto_2

    .line 65
    :cond_6
    return-void
.end method

.method public final n0(ZZ)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Ld0/I;->L:Z

    .line 2
    .line 3
    if-eqz p1, :cond_0

    .line 4
    .line 5
    if-nez p2, :cond_0

    .line 6
    .line 7
    iget-object p1, p0, Ld0/I;->w:LY/s;

    .line 8
    .line 9
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 13
    .line 14
    .line 15
    move-result-wide p1

    .line 16
    goto :goto_0

    .line 17
    :cond_0
    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    :goto_0
    iput-wide p1, p0, Ld0/I;->M:J

    .line 23
    .line 24
    return-void
.end method

.method public final o(Ln0/a0;)V
    .locals 2

    .line 1
    check-cast p1, Ln0/y;

    .line 2
    .line 3
    iget-object v0, p0, Ld0/I;->o:LY/u;

    .line 4
    .line 5
    const/16 v1, 0x9

    .line 6
    .line 7
    invoke-virtual {v0, v1, p1}, LY/u;->a(ILjava/lang/Object;)LY/t;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    invoke-virtual {p1}, LY/t;->b()V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method public final declared-synchronized o0(Ld0/o;J)V
    .locals 6

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Ld0/I;->w:LY/s;

    .line 3
    .line 4
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 8
    .line 9
    .line 10
    move-result-wide v0

    .line 11
    add-long/2addr v0, p2

    .line 12
    const/4 v2, 0x0

    .line 13
    :goto_0
    invoke-virtual {p1}, Ld0/o;->get()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v3

    .line 17
    check-cast v3, Ljava/lang/Boolean;

    .line 18
    .line 19
    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    .line 20
    .line 21
    .line 22
    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 23
    if-nez v3, :cond_0

    .line 24
    .line 25
    const-wide/16 v3, 0x0

    .line 26
    .line 27
    cmp-long v5, p2, v3

    .line 28
    .line 29
    if-lez v5, :cond_0

    .line 30
    .line 31
    :try_start_1
    iget-object v3, p0, Ld0/I;->w:LY/s;

    .line 32
    .line 33
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 34
    .line 35
    .line 36
    invoke-virtual {p0, p2, p3}, Ljava/lang/Object;->wait(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 37
    .line 38
    .line 39
    goto :goto_1

    .line 40
    :catchall_0
    move-exception p1

    .line 41
    goto :goto_2

    .line 42
    :catch_0
    const/4 p2, 0x1

    .line 43
    const/4 v2, 0x1

    .line 44
    :goto_1
    :try_start_2
    iget-object p2, p0, Ld0/I;->w:LY/s;

    .line 45
    .line 46
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 47
    .line 48
    .line 49
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 50
    .line 51
    .line 52
    move-result-wide p2

    .line 53
    sub-long p2, v0, p2

    .line 54
    .line 55
    goto :goto_0

    .line 56
    :cond_0
    if-eqz v2, :cond_1

    .line 57
    .line 58
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 59
    .line 60
    .line 61
    move-result-object p1

    .line 62
    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 63
    .line 64
    .line 65
    :cond_1
    monitor-exit p0

    .line 66
    return-void

    .line 67
    :goto_2
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 68
    throw p1
.end method

.method public final p(Ln0/A;JJJZI)Ld0/a0;
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v2, p1

    .line 4
    .line 5
    move-wide/from16 v5, p4

    .line 6
    .line 7
    move/from16 v1, p9

    .line 8
    .line 9
    iget-boolean v3, v0, Ld0/I;->Y:Z

    .line 10
    .line 11
    const/4 v4, 0x0

    .line 12
    if-nez v3, :cond_1

    .line 13
    .line 14
    iget-object v3, v0, Ld0/I;->G:Ld0/a0;

    .line 15
    .line 16
    iget-wide v8, v3, Ld0/a0;->s:J

    .line 17
    .line 18
    cmp-long v3, p2, v8

    .line 19
    .line 20
    if-nez v3, :cond_1

    .line 21
    .line 22
    iget-object v3, v0, Ld0/I;->G:Ld0/a0;

    .line 23
    .line 24
    iget-object v3, v3, Ld0/a0;->b:Ln0/A;

    .line 25
    .line 26
    invoke-virtual {v2, v3}, Ln0/A;->equals(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    move-result v3

    .line 30
    if-nez v3, :cond_0

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_0
    const/4 v3, 0x0

    .line 34
    goto :goto_1

    .line 35
    :cond_1
    :goto_0
    const/4 v3, 0x1

    .line 36
    :goto_1
    iput-boolean v3, v0, Ld0/I;->Y:Z

    .line 37
    .line 38
    invoke-virtual/range {p0 .. p0}, Ld0/I;->H()V

    .line 39
    .line 40
    .line 41
    iget-object v3, v0, Ld0/I;->G:Ld0/a0;

    .line 42
    .line 43
    iget-object v8, v3, Ld0/a0;->h:Ln0/f0;

    .line 44
    .line 45
    iget-object v9, v3, Ld0/a0;->i:Lq0/u;

    .line 46
    .line 47
    iget-object v10, v3, Ld0/a0;->j:Ljava/util/List;

    .line 48
    .line 49
    iget-object v11, v0, Ld0/I;->z:Ld0/Z;

    .line 50
    .line 51
    iget-boolean v11, v11, Ld0/Z;->k:Z

    .line 52
    .line 53
    if-eqz v11, :cond_10

    .line 54
    .line 55
    iget-object v3, v0, Ld0/I;->y:Ld0/P;

    .line 56
    .line 57
    iget-object v3, v3, Ld0/P;->i:Ld0/N;

    .line 58
    .line 59
    if-nez v3, :cond_2

    .line 60
    .line 61
    sget-object v8, Ln0/f0;->d:Ln0/f0;

    .line 62
    .line 63
    goto :goto_2

    .line 64
    :cond_2
    iget-object v8, v3, Ld0/N;->n:Ln0/f0;

    .line 65
    .line 66
    :goto_2
    if-nez v3, :cond_3

    .line 67
    .line 68
    iget-object v9, v0, Ld0/I;->l:Lq0/u;

    .line 69
    .line 70
    goto :goto_3

    .line 71
    :cond_3
    iget-object v9, v3, Ld0/N;->o:Lq0/u;

    .line 72
    .line 73
    :goto_3
    iget-object v10, v9, Lq0/u;->c:[Lq0/r;

    .line 74
    .line 75
    new-instance v11, LG1/D;

    .line 76
    .line 77
    const/4 v12, 0x4

    .line 78
    invoke-direct {v11, v12}, LG1/A;-><init>(I)V

    .line 79
    .line 80
    .line 81
    array-length v12, v10

    .line 82
    const/4 v13, 0x0

    .line 83
    const/4 v14, 0x0

    .line 84
    :goto_4
    if-ge v13, v12, :cond_6

    .line 85
    .line 86
    aget-object v15, v10, v13

    .line 87
    .line 88
    if-eqz v15, :cond_5

    .line 89
    .line 90
    invoke-interface {v15, v4}, Lq0/r;->j(I)LV/o;

    .line 91
    .line 92
    .line 93
    move-result-object v15

    .line 94
    iget-object v15, v15, LV/o;->l:LV/E;

    .line 95
    .line 96
    if-nez v15, :cond_4

    .line 97
    .line 98
    new-instance v15, LV/E;

    .line 99
    .line 100
    new-array v7, v4, [LV/D;

    .line 101
    .line 102
    invoke-direct {v15, v7}, LV/E;-><init>([LV/D;)V

    .line 103
    .line 104
    .line 105
    invoke-virtual {v11, v15}, LG1/A;->a(Ljava/lang/Object;)V

    .line 106
    .line 107
    .line 108
    goto :goto_5

    .line 109
    :cond_4
    invoke-virtual {v11, v15}, LG1/A;->a(Ljava/lang/Object;)V

    .line 110
    .line 111
    .line 112
    const/4 v7, 0x1

    .line 113
    const/4 v14, 0x1

    .line 114
    goto :goto_6

    .line 115
    :cond_5
    :goto_5
    const/4 v7, 0x1

    .line 116
    :goto_6
    add-int/2addr v13, v7

    .line 117
    goto :goto_4

    .line 118
    :cond_6
    if-eqz v14, :cond_7

    .line 119
    .line 120
    invoke-virtual {v11}, LG1/D;->g()LG1/Y;

    .line 121
    .line 122
    .line 123
    move-result-object v7

    .line 124
    goto :goto_7

    .line 125
    :cond_7
    sget-object v7, LG1/G;->h:LG1/E;

    .line 126
    .line 127
    sget-object v7, LG1/Y;->k:LG1/Y;

    .line 128
    .line 129
    :goto_7
    if-eqz v3, :cond_8

    .line 130
    .line 131
    iget-object v10, v3, Ld0/N;->g:Ld0/O;

    .line 132
    .line 133
    iget-wide v11, v10, Ld0/O;->c:J

    .line 134
    .line 135
    cmp-long v13, v11, v5

    .line 136
    .line 137
    if-eqz v13, :cond_8

    .line 138
    .line 139
    invoke-virtual {v10, v5, v6}, Ld0/O;->a(J)Ld0/O;

    .line 140
    .line 141
    .line 142
    move-result-object v10

    .line 143
    iput-object v10, v3, Ld0/N;->g:Ld0/O;

    .line 144
    .line 145
    :cond_8
    iget-object v3, v0, Ld0/I;->y:Ld0/P;

    .line 146
    .line 147
    iget-object v3, v3, Ld0/P;->i:Ld0/N;

    .line 148
    .line 149
    if-eqz v3, :cond_f

    .line 150
    .line 151
    iget-object v3, v3, Ld0/N;->o:Lq0/u;

    .line 152
    .line 153
    const/4 v10, 0x0

    .line 154
    const/4 v11, 0x0

    .line 155
    :goto_8
    iget-object v12, v0, Ld0/I;->g:[Ld0/f;

    .line 156
    .line 157
    array-length v13, v12

    .line 158
    if-ge v11, v13, :cond_c

    .line 159
    .line 160
    invoke-virtual {v3, v11}, Lq0/u;->b(I)Z

    .line 161
    .line 162
    .line 163
    move-result v13

    .line 164
    if-eqz v13, :cond_a

    .line 165
    .line 166
    aget-object v12, v12, v11

    .line 167
    .line 168
    iget v12, v12, Ld0/f;->h:I

    .line 169
    .line 170
    const/4 v13, 0x1

    .line 171
    if-eq v12, v13, :cond_9

    .line 172
    .line 173
    const/4 v3, 0x0

    .line 174
    goto :goto_a

    .line 175
    :cond_9
    iget-object v12, v3, Lq0/u;->b:[Ld0/g0;

    .line 176
    .line 177
    aget-object v12, v12, v11

    .line 178
    .line 179
    iget v12, v12, Ld0/g0;->a:I

    .line 180
    .line 181
    if-eqz v12, :cond_b

    .line 182
    .line 183
    const/4 v10, 0x1

    .line 184
    goto :goto_9

    .line 185
    :cond_a
    const/4 v13, 0x1

    .line 186
    :cond_b
    :goto_9
    add-int/2addr v11, v13

    .line 187
    goto :goto_8

    .line 188
    :cond_c
    const/4 v3, 0x1

    .line 189
    :goto_a
    if-eqz v10, :cond_d

    .line 190
    .line 191
    if-eqz v3, :cond_d

    .line 192
    .line 193
    const/4 v3, 0x1

    .line 194
    goto :goto_b

    .line 195
    :cond_d
    const/4 v3, 0x0

    .line 196
    :goto_b
    iget-boolean v10, v0, Ld0/I;->S:Z

    .line 197
    .line 198
    if-ne v3, v10, :cond_e

    .line 199
    .line 200
    goto :goto_c

    .line 201
    :cond_e
    iput-boolean v3, v0, Ld0/I;->S:Z

    .line 202
    .line 203
    if-nez v3, :cond_f

    .line 204
    .line 205
    iget-object v3, v0, Ld0/I;->G:Ld0/a0;

    .line 206
    .line 207
    iget-boolean v3, v3, Ld0/a0;->p:Z

    .line 208
    .line 209
    if-eqz v3, :cond_f

    .line 210
    .line 211
    iget-object v3, v0, Ld0/I;->o:LY/u;

    .line 212
    .line 213
    const/4 v10, 0x2

    .line 214
    invoke-virtual {v3, v10}, LY/u;->e(I)Z

    .line 215
    .line 216
    .line 217
    :cond_f
    :goto_c
    move-object v13, v7

    .line 218
    move-object v11, v8

    .line 219
    move-object v12, v9

    .line 220
    goto :goto_d

    .line 221
    :cond_10
    iget-object v3, v3, Ld0/a0;->b:Ln0/A;

    .line 222
    .line 223
    invoke-virtual {v2, v3}, Ln0/A;->equals(Ljava/lang/Object;)Z

    .line 224
    .line 225
    .line 226
    move-result v3

    .line 227
    if-nez v3, :cond_11

    .line 228
    .line 229
    sget-object v3, Ln0/f0;->d:Ln0/f0;

    .line 230
    .line 231
    iget-object v7, v0, Ld0/I;->l:Lq0/u;

    .line 232
    .line 233
    sget-object v8, LG1/Y;->k:LG1/Y;

    .line 234
    .line 235
    move-object v11, v3

    .line 236
    move-object v12, v7

    .line 237
    move-object v13, v8

    .line 238
    goto :goto_d

    .line 239
    :cond_11
    move-object v11, v8

    .line 240
    move-object v12, v9

    .line 241
    move-object v13, v10

    .line 242
    :goto_d
    if-eqz p8, :cond_14

    .line 243
    .line 244
    iget-object v3, v0, Ld0/I;->H:Lb1/w;

    .line 245
    .line 246
    iget-boolean v7, v3, Lb1/w;->d:Z

    .line 247
    .line 248
    if-eqz v7, :cond_13

    .line 249
    .line 250
    iget v7, v3, Lb1/w;->e:I

    .line 251
    .line 252
    const/4 v8, 0x5

    .line 253
    if-eq v7, v8, :cond_13

    .line 254
    .line 255
    if-ne v1, v8, :cond_12

    .line 256
    .line 257
    const/4 v4, 0x1

    .line 258
    :cond_12
    invoke-static {v4}, LY/l;->d(Z)V

    .line 259
    .line 260
    .line 261
    goto :goto_e

    .line 262
    :cond_13
    const/4 v4, 0x1

    .line 263
    iput-boolean v4, v3, Lb1/w;->b:Z

    .line 264
    .line 265
    iput-boolean v4, v3, Lb1/w;->d:Z

    .line 266
    .line 267
    iput v1, v3, Lb1/w;->e:I

    .line 268
    .line 269
    :cond_14
    :goto_e
    iget-object v1, v0, Ld0/I;->G:Ld0/a0;

    .line 270
    .line 271
    iget-wide v3, v1, Ld0/a0;->q:J

    .line 272
    .line 273
    invoke-virtual {v0, v3, v4}, Ld0/I;->h(J)J

    .line 274
    .line 275
    .line 276
    move-result-wide v9

    .line 277
    move-object/from16 v2, p1

    .line 278
    .line 279
    move-wide/from16 v3, p2

    .line 280
    .line 281
    move-wide/from16 v5, p4

    .line 282
    .line 283
    move-wide/from16 v7, p6

    .line 284
    .line 285
    invoke-virtual/range {v1 .. v13}, Ld0/a0;->c(Ln0/A;JJJJLn0/f0;Lq0/u;Ljava/util/List;)Ld0/a0;

    .line 286
    .line 287
    .line 288
    move-result-object v1

    .line 289
    return-object v1
.end method

.method public final s()Z
    .locals 5

    .line 1
    iget-object v0, p0, Ld0/I;->y:Ld0/P;

    .line 2
    .line 3
    iget-object v0, v0, Ld0/P;->i:Ld0/N;

    .line 4
    .line 5
    iget-object v1, v0, Ld0/N;->g:Ld0/O;

    .line 6
    .line 7
    iget-wide v1, v1, Ld0/O;->e:J

    .line 8
    .line 9
    iget-boolean v0, v0, Ld0/N;->e:Z

    .line 10
    .line 11
    if-eqz v0, :cond_1

    .line 12
    .line 13
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    .line 14
    .line 15
    .line 16
    .line 17
    .line 18
    cmp-long v0, v1, v3

    .line 19
    .line 20
    if-eqz v0, :cond_0

    .line 21
    .line 22
    iget-object v0, p0, Ld0/I;->G:Ld0/a0;

    .line 23
    .line 24
    iget-wide v3, v0, Ld0/a0;->s:J

    .line 25
    .line 26
    cmp-long v0, v3, v1

    .line 27
    .line 28
    if-ltz v0, :cond_0

    .line 29
    .line 30
    invoke-virtual {p0}, Ld0/I;->d0()Z

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    if-nez v0, :cond_1

    .line 35
    .line 36
    :cond_0
    const/4 v0, 0x1

    .line 37
    goto :goto_0

    .line 38
    :cond_1
    const/4 v0, 0x0

    .line 39
    :goto_0
    return v0
.end method

.method public final t()V
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Ld0/I;->y:Ld0/P;

    .line 4
    .line 5
    iget-object v1, v1, Ld0/P;->k:Ld0/N;

    .line 6
    .line 7
    invoke-static {v1}, Ld0/I;->q(Ld0/N;)Z

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    const-wide/16 v4, 0x0

    .line 17
    .line 18
    const/4 v6, 0x0

    .line 19
    if-nez v1, :cond_0

    .line 20
    .line 21
    const/4 v9, 0x0

    .line 22
    goto/16 :goto_2

    .line 23
    .line 24
    :cond_0
    iget-object v1, v0, Ld0/I;->y:Ld0/P;

    .line 25
    .line 26
    iget-object v1, v1, Ld0/P;->k:Ld0/N;

    .line 27
    .line 28
    iget-boolean v7, v1, Ld0/N;->e:Z

    .line 29
    .line 30
    if-nez v7, :cond_1

    .line 31
    .line 32
    move-wide v7, v4

    .line 33
    goto :goto_0

    .line 34
    :cond_1
    iget-object v7, v1, Ld0/N;->a:Ljava/lang/Object;

    .line 35
    .line 36
    invoke-interface {v7}, Ln0/a0;->p()J

    .line 37
    .line 38
    .line 39
    move-result-wide v7

    .line 40
    :goto_0
    invoke-virtual {v0, v7, v8}, Ld0/I;->h(J)J

    .line 41
    .line 42
    .line 43
    move-result-wide v7

    .line 44
    iget-object v9, v0, Ld0/I;->y:Ld0/P;

    .line 45
    .line 46
    iget-object v9, v9, Ld0/P;->i:Ld0/N;

    .line 47
    .line 48
    iget-object v9, v0, Ld0/I;->G:Ld0/a0;

    .line 49
    .line 50
    iget-object v9, v9, Ld0/a0;->a:LV/T;

    .line 51
    .line 52
    iget-object v1, v1, Ld0/N;->g:Ld0/O;

    .line 53
    .line 54
    iget-object v1, v1, Ld0/O;->a:Ln0/A;

    .line 55
    .line 56
    invoke-virtual {v0, v9, v1}, Ld0/I;->e0(LV/T;Ln0/A;)Z

    .line 57
    .line 58
    .line 59
    move-result v1

    .line 60
    if-eqz v1, :cond_2

    .line 61
    .line 62
    iget-object v1, v0, Ld0/I;->A:Ld0/i;

    .line 63
    .line 64
    iget-wide v9, v1, Ld0/i;->h:J

    .line 65
    .line 66
    move-wide v15, v9

    .line 67
    goto :goto_1

    .line 68
    :cond_2
    move-wide v15, v2

    .line 69
    :goto_1
    new-instance v1, Ld0/J;

    .line 70
    .line 71
    iget-object v10, v0, Ld0/I;->C:Le0/l;

    .line 72
    .line 73
    iget-object v9, v0, Ld0/I;->G:Ld0/a0;

    .line 74
    .line 75
    iget-object v9, v9, Ld0/a0;->a:LV/T;

    .line 76
    .line 77
    iget-object v9, v0, Ld0/I;->u:Ld0/l;

    .line 78
    .line 79
    invoke-virtual {v9}, Ld0/l;->a()LV/I;

    .line 80
    .line 81
    .line 82
    move-result-object v9

    .line 83
    iget v13, v9, LV/I;->a:F

    .line 84
    .line 85
    iget-object v9, v0, Ld0/I;->G:Ld0/a0;

    .line 86
    .line 87
    iget-boolean v9, v9, Ld0/a0;->l:Z

    .line 88
    .line 89
    iget-boolean v14, v0, Ld0/I;->L:Z

    .line 90
    .line 91
    move-object v9, v1

    .line 92
    move-wide v11, v7

    .line 93
    invoke-direct/range {v9 .. v16}, Ld0/J;-><init>(Le0/l;JFZJ)V

    .line 94
    .line 95
    .line 96
    iget-object v9, v0, Ld0/I;->m:Ld0/k;

    .line 97
    .line 98
    invoke-virtual {v9, v1}, Ld0/k;->c(Ld0/J;)Z

    .line 99
    .line 100
    .line 101
    move-result v9

    .line 102
    iget-object v10, v0, Ld0/I;->y:Ld0/P;

    .line 103
    .line 104
    iget-object v10, v10, Ld0/P;->i:Ld0/N;

    .line 105
    .line 106
    if-nez v9, :cond_4

    .line 107
    .line 108
    iget-boolean v11, v10, Ld0/N;->e:Z

    .line 109
    .line 110
    if-eqz v11, :cond_4

    .line 111
    .line 112
    const-wide/32 v11, 0x7a120

    .line 113
    .line 114
    .line 115
    cmp-long v13, v7, v11

    .line 116
    .line 117
    if-gez v13, :cond_4

    .line 118
    .line 119
    iget-wide v7, v0, Ld0/I;->t:J

    .line 120
    .line 121
    cmp-long v11, v7, v4

    .line 122
    .line 123
    if-gtz v11, :cond_3

    .line 124
    .line 125
    goto :goto_2

    .line 126
    :cond_3
    iget-object v7, v10, Ld0/N;->a:Ljava/lang/Object;

    .line 127
    .line 128
    iget-object v8, v0, Ld0/I;->G:Ld0/a0;

    .line 129
    .line 130
    iget-wide v8, v8, Ld0/a0;->s:J

    .line 131
    .line 132
    invoke-interface {v7, v8, v9}, Ln0/y;->l(J)V

    .line 133
    .line 134
    .line 135
    iget-object v7, v0, Ld0/I;->m:Ld0/k;

    .line 136
    .line 137
    invoke-virtual {v7, v1}, Ld0/k;->c(Ld0/J;)Z

    .line 138
    .line 139
    .line 140
    move-result v9

    .line 141
    :cond_4
    :goto_2
    iput-boolean v9, v0, Ld0/I;->N:Z

    .line 142
    .line 143
    if-eqz v9, :cond_a

    .line 144
    .line 145
    iget-object v1, v0, Ld0/I;->y:Ld0/P;

    .line 146
    .line 147
    iget-object v1, v1, Ld0/P;->k:Ld0/N;

    .line 148
    .line 149
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 150
    .line 151
    .line 152
    new-instance v7, Ld0/K;

    .line 153
    .line 154
    invoke-direct {v7}, Ld0/K;-><init>()V

    .line 155
    .line 156
    .line 157
    iget-wide v8, v0, Ld0/I;->V:J

    .line 158
    .line 159
    iget-wide v10, v1, Ld0/N;->p:J

    .line 160
    .line 161
    sub-long/2addr v8, v10

    .line 162
    iput-wide v8, v7, Ld0/K;->a:J

    .line 163
    .line 164
    iget-object v8, v0, Ld0/I;->u:Ld0/l;

    .line 165
    .line 166
    invoke-virtual {v8}, Ld0/l;->a()LV/I;

    .line 167
    .line 168
    .line 169
    move-result-object v8

    .line 170
    iget v8, v8, LV/I;->a:F

    .line 171
    .line 172
    const/4 v9, 0x0

    .line 173
    const/4 v10, 0x1

    .line 174
    cmpl-float v9, v8, v9

    .line 175
    .line 176
    if-gtz v9, :cond_6

    .line 177
    .line 178
    const v9, -0x800001

    .line 179
    .line 180
    .line 181
    cmpl-float v9, v8, v9

    .line 182
    .line 183
    if-nez v9, :cond_5

    .line 184
    .line 185
    goto :goto_3

    .line 186
    :cond_5
    const/4 v9, 0x0

    .line 187
    goto :goto_4

    .line 188
    :cond_6
    :goto_3
    const/4 v9, 0x1

    .line 189
    :goto_4
    invoke-static {v9}, LY/l;->d(Z)V

    .line 190
    .line 191
    .line 192
    iput v8, v7, Ld0/K;->b:F

    .line 193
    .line 194
    iget-wide v8, v0, Ld0/I;->M:J

    .line 195
    .line 196
    cmp-long v11, v8, v4

    .line 197
    .line 198
    if-gez v11, :cond_8

    .line 199
    .line 200
    cmp-long v4, v8, v2

    .line 201
    .line 202
    if-nez v4, :cond_7

    .line 203
    .line 204
    goto :goto_5

    .line 205
    :cond_7
    const/4 v2, 0x0

    .line 206
    goto :goto_6

    .line 207
    :cond_8
    :goto_5
    const/4 v2, 0x1

    .line 208
    :goto_6
    invoke-static {v2}, LY/l;->d(Z)V

    .line 209
    .line 210
    .line 211
    iput-wide v8, v7, Ld0/K;->c:J

    .line 212
    .line 213
    new-instance v2, Ld0/L;

    .line 214
    .line 215
    invoke-direct {v2, v7}, Ld0/L;-><init>(Ld0/K;)V

    .line 216
    .line 217
    .line 218
    iget-object v3, v1, Ld0/N;->m:Ld0/N;

    .line 219
    .line 220
    if-nez v3, :cond_9

    .line 221
    .line 222
    const/4 v6, 0x1

    .line 223
    :cond_9
    invoke-static {v6}, LY/l;->i(Z)V

    .line 224
    .line 225
    .line 226
    iget-object v1, v1, Ld0/N;->a:Ljava/lang/Object;

    .line 227
    .line 228
    invoke-interface {v1, v2}, Ln0/a0;->h(Ld0/L;)Z

    .line 229
    .line 230
    .line 231
    :cond_a
    invoke-virtual/range {p0 .. p0}, Ld0/I;->i0()V

    .line 232
    .line 233
    .line 234
    return-void
.end method

.method public final u()V
    .locals 10

    .line 1
    iget-object v0, p0, Ld0/I;->y:Ld0/P;

    .line 2
    .line 3
    invoke-virtual {v0}, Ld0/P;->j()V

    .line 4
    .line 5
    .line 6
    iget-object v0, v0, Ld0/P;->l:Ld0/N;

    .line 7
    .line 8
    if-eqz v0, :cond_a

    .line 9
    .line 10
    iget-boolean v1, v0, Ld0/N;->d:Z

    .line 11
    .line 12
    if-eqz v1, :cond_0

    .line 13
    .line 14
    iget-boolean v1, v0, Ld0/N;->e:Z

    .line 15
    .line 16
    if-eqz v1, :cond_a

    .line 17
    .line 18
    :cond_0
    iget-object v1, v0, Ld0/N;->a:Ljava/lang/Object;

    .line 19
    .line 20
    invoke-interface {v1}, Ln0/a0;->a()Z

    .line 21
    .line 22
    .line 23
    move-result v2

    .line 24
    if-nez v2, :cond_a

    .line 25
    .line 26
    iget-object v2, p0, Ld0/I;->G:Ld0/a0;

    .line 27
    .line 28
    iget-object v2, v2, Ld0/a0;->a:LV/T;

    .line 29
    .line 30
    iget-boolean v2, v0, Ld0/N;->e:Z

    .line 31
    .line 32
    if-eqz v2, :cond_1

    .line 33
    .line 34
    invoke-interface {v1}, Ln0/a0;->f()J

    .line 35
    .line 36
    .line 37
    :cond_1
    iget-object v2, p0, Ld0/I;->m:Ld0/k;

    .line 38
    .line 39
    iget-object v2, v2, Ld0/k;->i:Ljava/util/HashMap;

    .line 40
    .line 41
    invoke-virtual {v2}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 42
    .line 43
    .line 44
    move-result-object v2

    .line 45
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 46
    .line 47
    .line 48
    move-result-object v2

    .line 49
    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 50
    .line 51
    .line 52
    move-result v3

    .line 53
    if-eqz v3, :cond_3

    .line 54
    .line 55
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 56
    .line 57
    .line 58
    move-result-object v3

    .line 59
    check-cast v3, Ld0/j;

    .line 60
    .line 61
    iget-boolean v3, v3, Ld0/j;->a:Z

    .line 62
    .line 63
    if-eqz v3, :cond_2

    .line 64
    .line 65
    goto :goto_5

    .line 66
    :cond_3
    iget-boolean v2, v0, Ld0/N;->d:Z

    .line 67
    .line 68
    const/4 v3, 0x1

    .line 69
    if-nez v2, :cond_4

    .line 70
    .line 71
    iget-object v2, v0, Ld0/N;->g:Ld0/O;

    .line 72
    .line 73
    iput-boolean v3, v0, Ld0/N;->d:Z

    .line 74
    .line 75
    iget-wide v2, v2, Ld0/O;->b:J

    .line 76
    .line 77
    invoke-interface {v1, p0, v2, v3}, Ln0/y;->n(Ln0/x;J)V

    .line 78
    .line 79
    .line 80
    goto :goto_5

    .line 81
    :cond_4
    new-instance v2, Ld0/K;

    .line 82
    .line 83
    invoke-direct {v2}, Ld0/K;-><init>()V

    .line 84
    .line 85
    .line 86
    iget-wide v4, p0, Ld0/I;->V:J

    .line 87
    .line 88
    iget-wide v6, v0, Ld0/N;->p:J

    .line 89
    .line 90
    sub-long/2addr v4, v6

    .line 91
    iput-wide v4, v2, Ld0/K;->a:J

    .line 92
    .line 93
    iget-object v4, p0, Ld0/I;->u:Ld0/l;

    .line 94
    .line 95
    invoke-virtual {v4}, Ld0/l;->a()LV/I;

    .line 96
    .line 97
    .line 98
    move-result-object v4

    .line 99
    iget v4, v4, LV/I;->a:F

    .line 100
    .line 101
    const/4 v5, 0x0

    .line 102
    const/4 v6, 0x0

    .line 103
    cmpl-float v5, v4, v5

    .line 104
    .line 105
    if-gtz v5, :cond_6

    .line 106
    .line 107
    const v5, -0x800001

    .line 108
    .line 109
    .line 110
    cmpl-float v5, v4, v5

    .line 111
    .line 112
    if-nez v5, :cond_5

    .line 113
    .line 114
    goto :goto_0

    .line 115
    :cond_5
    const/4 v5, 0x0

    .line 116
    goto :goto_1

    .line 117
    :cond_6
    :goto_0
    const/4 v5, 0x1

    .line 118
    :goto_1
    invoke-static {v5}, LY/l;->d(Z)V

    .line 119
    .line 120
    .line 121
    iput v4, v2, Ld0/K;->b:F

    .line 122
    .line 123
    iget-wide v4, p0, Ld0/I;->M:J

    .line 124
    .line 125
    const-wide/16 v7, 0x0

    .line 126
    .line 127
    cmp-long v9, v4, v7

    .line 128
    .line 129
    if-gez v9, :cond_8

    .line 130
    .line 131
    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    .line 132
    .line 133
    .line 134
    .line 135
    .line 136
    cmp-long v9, v4, v7

    .line 137
    .line 138
    if-nez v9, :cond_7

    .line 139
    .line 140
    goto :goto_2

    .line 141
    :cond_7
    const/4 v7, 0x0

    .line 142
    goto :goto_3

    .line 143
    :cond_8
    :goto_2
    const/4 v7, 0x1

    .line 144
    :goto_3
    invoke-static {v7}, LY/l;->d(Z)V

    .line 145
    .line 146
    .line 147
    iput-wide v4, v2, Ld0/K;->c:J

    .line 148
    .line 149
    new-instance v4, Ld0/L;

    .line 150
    .line 151
    invoke-direct {v4, v2}, Ld0/L;-><init>(Ld0/K;)V

    .line 152
    .line 153
    .line 154
    iget-object v0, v0, Ld0/N;->m:Ld0/N;

    .line 155
    .line 156
    if-nez v0, :cond_9

    .line 157
    .line 158
    goto :goto_4

    .line 159
    :cond_9
    const/4 v3, 0x0

    .line 160
    :goto_4
    invoke-static {v3}, LY/l;->i(Z)V

    .line 161
    .line 162
    .line 163
    invoke-interface {v1, v4}, Ln0/a0;->h(Ld0/L;)Z

    .line 164
    .line 165
    .line 166
    :cond_a
    :goto_5
    return-void
.end method

.method public final v()V
    .locals 5

    .line 1
    iget-object v0, p0, Ld0/I;->H:Lb1/w;

    .line 2
    .line 3
    iget-object v1, p0, Ld0/I;->G:Ld0/a0;

    .line 4
    .line 5
    iget-boolean v2, v0, Lb1/w;->b:Z

    .line 6
    .line 7
    iget-object v3, v0, Lb1/w;->f:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v3, Ld0/a0;

    .line 10
    .line 11
    if-eq v3, v1, :cond_0

    .line 12
    .line 13
    const/4 v3, 0x1

    .line 14
    goto :goto_0

    .line 15
    :cond_0
    const/4 v3, 0x0

    .line 16
    :goto_0
    or-int/2addr v2, v3

    .line 17
    iput-boolean v2, v0, Lb1/w;->b:Z

    .line 18
    .line 19
    iput-object v1, v0, Lb1/w;->f:Ljava/lang/Object;

    .line 20
    .line 21
    if-eqz v2, :cond_1

    .line 22
    .line 23
    iget-object v1, p0, Ld0/I;->x:Ld0/w;

    .line 24
    .line 25
    iget-object v1, v1, Ld0/w;->g:Ld0/D;

    .line 26
    .line 27
    iget-object v2, v1, Ld0/D;->i:LY/u;

    .line 28
    .line 29
    new-instance v3, LY/m;

    .line 30
    .line 31
    const/4 v4, 0x2

    .line 32
    invoke-direct {v3, v1, v4, v0}, LY/m;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {v2, v3}, LY/u;->c(Ljava/lang/Runnable;)Z

    .line 36
    .line 37
    .line 38
    new-instance v0, Lb1/w;

    .line 39
    .line 40
    iget-object v1, p0, Ld0/I;->G:Ld0/a0;

    .line 41
    .line 42
    invoke-direct {v0, v1}, Lb1/w;-><init>(Ld0/a0;)V

    .line 43
    .line 44
    .line 45
    iput-object v0, p0, Ld0/I;->H:Lb1/w;

    .line 46
    .line 47
    :cond_1
    return-void
.end method

.method public final w(I)V
    .locals 10

    .line 1
    iget-object v0, p0, Ld0/I;->g:[Ld0/f;

    .line 2
    .line 3
    aget-object v0, v0, p1

    .line 4
    .line 5
    :try_start_0
    iget-object v1, v0, Ld0/f;->o:Ln0/Y;

    .line 6
    .line 7
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    invoke-interface {v1}, Ln0/Y;->z()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 11
    .line 12
    .line 13
    goto :goto_2

    .line 14
    :catch_0
    move-exception v1

    .line 15
    goto :goto_0

    .line 16
    :catch_1
    move-exception v1

    .line 17
    :goto_0
    iget v0, v0, Ld0/f;->h:I

    .line 18
    .line 19
    const/4 v2, 0x3

    .line 20
    if-eq v0, v2, :cond_1

    .line 21
    .line 22
    const/4 v2, 0x5

    .line 23
    if-ne v0, v2, :cond_0

    .line 24
    .line 25
    goto :goto_1

    .line 26
    :cond_0
    throw v1

    .line 27
    :cond_1
    :goto_1
    iget-object v0, p0, Ld0/I;->y:Ld0/P;

    .line 28
    .line 29
    iget-object v0, v0, Ld0/P;->i:Ld0/N;

    .line 30
    .line 31
    iget-object v0, v0, Ld0/N;->o:Lq0/u;

    .line 32
    .line 33
    new-instance v2, Ljava/lang/StringBuilder;

    .line 34
    .line 35
    const-string v3, "Disabling track due to error: "

    .line 36
    .line 37
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    iget-object v3, v0, Lq0/u;->c:[Lq0/r;

    .line 41
    .line 42
    aget-object v3, v3, p1

    .line 43
    .line 44
    invoke-interface {v3}, Lq0/r;->e()LV/o;

    .line 45
    .line 46
    .line 47
    move-result-object v3

    .line 48
    invoke-static {v3}, LV/o;->d(LV/o;)Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object v3

    .line 52
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 53
    .line 54
    .line 55
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object v2

    .line 59
    const-string v3, "ExoPlayerImplInternal"

    .line 60
    .line 61
    invoke-static {v3, v2, v1}, LY/l;->o(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 62
    .line 63
    .line 64
    new-instance v5, Lq0/u;

    .line 65
    .line 66
    iget-object v1, v0, Lq0/u;->b:[Ld0/g0;

    .line 67
    .line 68
    invoke-virtual {v1}, [Ld0/g0;->clone()Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    move-result-object v1

    .line 72
    check-cast v1, [Ld0/g0;

    .line 73
    .line 74
    iget-object v2, v0, Lq0/u;->c:[Lq0/r;

    .line 75
    .line 76
    invoke-virtual {v2}, [Lq0/r;->clone()Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object v2

    .line 80
    check-cast v2, [Lq0/r;

    .line 81
    .line 82
    iget-object v3, v0, Lq0/u;->d:LV/a0;

    .line 83
    .line 84
    iget-object v0, v0, Lq0/u;->e:LZ/s;

    .line 85
    .line 86
    invoke-direct {v5, v1, v2, v3, v0}, Lq0/u;-><init>([Ld0/g0;[Lq0/r;LV/a0;LZ/s;)V

    .line 87
    .line 88
    .line 89
    iget-object v0, v5, Lq0/u;->b:[Ld0/g0;

    .line 90
    .line 91
    const/4 v1, 0x0

    .line 92
    aput-object v1, v0, p1

    .line 93
    .line 94
    iget-object v0, v5, Lq0/u;->c:[Lq0/r;

    .line 95
    .line 96
    aput-object v1, v0, p1

    .line 97
    .line 98
    invoke-virtual {p0, p1}, Ld0/I;->b(I)V

    .line 99
    .line 100
    .line 101
    iget-object p1, p0, Ld0/I;->y:Ld0/P;

    .line 102
    .line 103
    iget-object v4, p1, Ld0/P;->i:Ld0/N;

    .line 104
    .line 105
    iget-object p1, p0, Ld0/I;->G:Ld0/a0;

    .line 106
    .line 107
    iget-wide v6, p1, Ld0/a0;->s:J

    .line 108
    .line 109
    iget-object p1, v4, Ld0/N;->j:[Ld0/f;

    .line 110
    .line 111
    array-length p1, p1

    .line 112
    new-array v9, p1, [Z

    .line 113
    .line 114
    const/4 v8, 0x0

    .line 115
    invoke-virtual/range {v4 .. v9}, Ld0/N;->a(Lq0/u;JZ[Z)J

    .line 116
    .line 117
    .line 118
    :goto_2
    return-void
.end method

.method public final x(IZ)V
    .locals 2

    .line 1
    iget-object v0, p0, Ld0/I;->j:[Z

    .line 2
    .line 3
    aget-boolean v1, v0, p1

    .line 4
    .line 5
    if-eq v1, p2, :cond_0

    .line 6
    .line 7
    aput-boolean p2, v0, p1

    .line 8
    .line 9
    new-instance v0, LE1/z;

    .line 10
    .line 11
    invoke-direct {v0, p0, p1, p2}, LE1/z;-><init>(Ld0/I;IZ)V

    .line 12
    .line 13
    .line 14
    iget-object p1, p0, Ld0/I;->E:LY/u;

    .line 15
    .line 16
    invoke-virtual {p1, v0}, LY/u;->c(Ljava/lang/Runnable;)Z

    .line 17
    .line 18
    .line 19
    :cond_0
    return-void
.end method

.method public final y()V
    .locals 2

    .line 1
    iget-object v0, p0, Ld0/I;->z:Ld0/Z;

    .line 2
    .line 3
    invoke-virtual {v0}, Ld0/Z;->b()LV/T;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const/4 v1, 0x1

    .line 8
    invoke-virtual {p0, v0, v1}, Ld0/I;->l(LV/T;Z)V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public final z()V
    .locals 2

    .line 1
    iget-object v0, p0, Ld0/I;->H:Lb1/w;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-virtual {v0, v1}, Lb1/w;->f(I)V

    .line 5
    .line 6
    .line 7
    const/4 v0, 0x0

    .line 8
    throw v0
.end method
