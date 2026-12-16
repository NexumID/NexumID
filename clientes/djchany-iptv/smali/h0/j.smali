.class public final Lh0/j;
.super Lo0/b;
.source "SourceFile"


# static fields
.field public static final L:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field public final A:Z

.field public final B:Z

.field public C:Lh0/b;

.field public D:Lh0/q;

.field public E:I

.field public F:Z

.field public volatile G:Z

.field public H:Z

.field public I:LG1/Y;

.field public J:Z

.field public K:Z

.field public final k:I

.field public final l:I

.field public final m:Landroid/net/Uri;

.field public final n:Z

.field public final o:I

.field public final p:La0/h;

.field public final q:La0/k;

.field public final r:Lh0/b;

.field public final s:Z

.field public final t:Z

.field public final u:LY/v;

.field public final v:Lh0/c;

.field public final w:Ljava/util/List;

.field public final x:LV/j;

.field public final y:LJ0/h;

.field public final z:LY/q;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lh0/j;->L:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 7
    .line 8
    return-void
.end method

.method public constructor <init>(Lh0/c;La0/h;La0/k;LV/o;ZLa0/h;La0/k;ZLandroid/net/Uri;Ljava/util/List;ILjava/lang/Object;JJJIZIZZLY/v;LV/j;Lh0/b;LJ0/h;LY/q;ZLe0/l;)V
    .locals 14

    move-object v12, p0

    move-object/from16 v13, p7

    move-object v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move/from16 v4, p11

    move-object/from16 v5, p12

    move-wide/from16 v6, p13

    move-wide/from16 v8, p15

    move-wide/from16 v10, p17

    .line 1
    invoke-direct/range {v0 .. v11}, Lo0/b;-><init>(La0/h;La0/k;LV/o;ILjava/lang/Object;JJJ)V

    move/from16 v0, p5

    .line 2
    iput-boolean v0, v12, Lh0/j;->A:Z

    move/from16 v0, p19

    .line 3
    iput v0, v12, Lh0/j;->o:I

    move/from16 v0, p20

    .line 4
    iput-boolean v0, v12, Lh0/j;->K:Z

    move/from16 v0, p21

    .line 5
    iput v0, v12, Lh0/j;->l:I

    .line 6
    iput-object v13, v12, Lh0/j;->q:La0/k;

    move-object/from16 v0, p6

    .line 7
    iput-object v0, v12, Lh0/j;->p:La0/h;

    if-eqz v13, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 8
    :goto_0
    iput-boolean v0, v12, Lh0/j;->F:Z

    move/from16 v0, p8

    .line 9
    iput-boolean v0, v12, Lh0/j;->B:Z

    move-object/from16 v0, p9

    .line 10
    iput-object v0, v12, Lh0/j;->m:Landroid/net/Uri;

    move/from16 v0, p23

    .line 11
    iput-boolean v0, v12, Lh0/j;->s:Z

    move-object/from16 v0, p24

    .line 12
    iput-object v0, v12, Lh0/j;->u:LY/v;

    move/from16 v0, p22

    .line 13
    iput-boolean v0, v12, Lh0/j;->t:Z

    move-object v0, p1

    .line 14
    iput-object v0, v12, Lh0/j;->v:Lh0/c;

    move-object/from16 v0, p10

    .line 15
    iput-object v0, v12, Lh0/j;->w:Ljava/util/List;

    move-object/from16 v0, p25

    .line 16
    iput-object v0, v12, Lh0/j;->x:LV/j;

    move-object/from16 v0, p26

    .line 17
    iput-object v0, v12, Lh0/j;->r:Lh0/b;

    move-object/from16 v0, p27

    .line 18
    iput-object v0, v12, Lh0/j;->y:LJ0/h;

    move-object/from16 v0, p28

    .line 19
    iput-object v0, v12, Lh0/j;->z:LY/q;

    move/from16 v0, p29

    .line 20
    iput-boolean v0, v12, Lh0/j;->n:Z

    .line 21
    sget-object v0, LG1/G;->h:LG1/E;

    .line 22
    sget-object v0, LG1/Y;->k:LG1/Y;

    .line 23
    iput-object v0, v12, Lh0/j;->I:LG1/Y;

    .line 24
    sget-object v0, Lh0/j;->L:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v0

    iput v0, v12, Lh0/j;->k:I

    return-void
.end method

.method public static d(Ljava/lang/String;)[B
    .locals 4

    .line 1
    invoke-static {p0}, Landroid/support/v4/media/session/b;->a0(Ljava/lang/String;)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const-string v1, "0x"

    .line 6
    .line 7
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    const/4 v0, 0x2

    .line 14
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    :cond_0
    new-instance v0, Ljava/math/BigInteger;

    .line 19
    .line 20
    const/16 v1, 0x10

    .line 21
    .line 22
    invoke-direct {v0, p0, v1}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {v0}, Ljava/math/BigInteger;->toByteArray()[B

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    new-array v0, v1, [B

    .line 30
    .line 31
    array-length v2, p0

    .line 32
    if-le v2, v1, :cond_1

    .line 33
    .line 34
    array-length v2, p0

    .line 35
    sub-int/2addr v2, v1

    .line 36
    goto :goto_0

    .line 37
    :cond_1
    const/4 v2, 0x0

    .line 38
    :goto_0
    array-length v3, p0

    .line 39
    sub-int/2addr v1, v3

    .line 40
    add-int/2addr v1, v2

    .line 41
    array-length v3, p0

    .line 42
    sub-int/2addr v3, v2

    .line 43
    invoke-static {p0, v2, v0, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 44
    .line 45
    .line 46
    return-object v0
.end method


# virtual methods
.method public final a()V
    .locals 4

    .line 1
    iget-object v0, p0, Lh0/j;->D:Lh0/q;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lh0/j;->C:Lh0/b;

    .line 7
    .line 8
    const/4 v1, 0x0

    .line 9
    if-nez v0, :cond_1

    .line 10
    .line 11
    iget-object v0, p0, Lh0/j;->r:Lh0/b;

    .line 12
    .line 13
    if-eqz v0, :cond_1

    .line 14
    .line 15
    iget-object v0, v0, Lh0/b;->a:Lv0/n;

    .line 16
    .line 17
    invoke-interface {v0}, Lv0/n;->e()Lv0/n;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    instance-of v2, v0, Lb1/D;

    .line 22
    .line 23
    if-nez v2, :cond_0

    .line 24
    .line 25
    instance-of v0, v0, LP0/m;

    .line 26
    .line 27
    if-eqz v0, :cond_1

    .line 28
    .line 29
    :cond_0
    iget-object v0, p0, Lh0/j;->r:Lh0/b;

    .line 30
    .line 31
    iput-object v0, p0, Lh0/j;->C:Lh0/b;

    .line 32
    .line 33
    iput-boolean v1, p0, Lh0/j;->F:Z

    .line 34
    .line 35
    :cond_1
    iget-boolean v0, p0, Lh0/j;->F:Z

    .line 36
    .line 37
    if-nez v0, :cond_2

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_2
    iget-object v0, p0, Lh0/j;->p:La0/h;

    .line 41
    .line 42
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 43
    .line 44
    .line 45
    iget-object v2, p0, Lh0/j;->q:La0/k;

    .line 46
    .line 47
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 48
    .line 49
    .line 50
    iget-boolean v3, p0, Lh0/j;->B:Z

    .line 51
    .line 52
    invoke-virtual {p0, v0, v2, v3, v1}, Lh0/j;->c(La0/h;La0/k;ZZ)V

    .line 53
    .line 54
    .line 55
    iput v1, p0, Lh0/j;->E:I

    .line 56
    .line 57
    iput-boolean v1, p0, Lh0/j;->F:Z

    .line 58
    .line 59
    :goto_0
    iget-boolean v0, p0, Lh0/j;->G:Z

    .line 60
    .line 61
    if-nez v0, :cond_4

    .line 62
    .line 63
    iget-boolean v0, p0, Lh0/j;->t:Z

    .line 64
    .line 65
    const/4 v1, 0x1

    .line 66
    if-nez v0, :cond_3

    .line 67
    .line 68
    iget-boolean v0, p0, Lh0/j;->A:Z

    .line 69
    .line 70
    iget-object v2, p0, Lo0/a;->i:La0/y;

    .line 71
    .line 72
    iget-object v3, p0, Lo0/a;->b:La0/k;

    .line 73
    .line 74
    invoke-virtual {p0, v2, v3, v0, v1}, Lh0/j;->c(La0/h;La0/k;ZZ)V

    .line 75
    .line 76
    .line 77
    :cond_3
    iget-boolean v0, p0, Lh0/j;->G:Z

    .line 78
    .line 79
    xor-int/2addr v0, v1

    .line 80
    iput-boolean v0, p0, Lh0/j;->H:Z

    .line 81
    .line 82
    :cond_4
    return-void
.end method

.method public final b()V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lh0/j;->G:Z

    .line 3
    .line 4
    return-void
.end method

.method public final c(La0/h;La0/k;ZZ)V
    .locals 21

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v2, p2

    .line 4
    .line 5
    const-wide/16 v3, 0x0

    .line 6
    .line 7
    const/4 v0, 0x0

    .line 8
    if-eqz p3, :cond_1

    .line 9
    .line 10
    iget v5, v1, Lh0/j;->E:I

    .line 11
    .line 12
    if-eqz v5, :cond_0

    .line 13
    .line 14
    const/4 v0, 0x1

    .line 15
    :cond_0
    move-object/from16 v5, p1

    .line 16
    .line 17
    move/from16 v6, p4

    .line 18
    .line 19
    move-object v7, v2

    .line 20
    goto :goto_3

    .line 21
    :cond_1
    iget v5, v1, Lh0/j;->E:I

    .line 22
    .line 23
    int-to-long v5, v5

    .line 24
    iget-wide v7, v2, La0/k;->f:J

    .line 25
    .line 26
    const-wide/16 v9, -0x1

    .line 27
    .line 28
    cmp-long v11, v7, v9

    .line 29
    .line 30
    if-nez v11, :cond_2

    .line 31
    .line 32
    :goto_0
    move-wide/from16 v18, v9

    .line 33
    .line 34
    goto :goto_1

    .line 35
    :cond_2
    sub-long v9, v7, v5

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :goto_1
    cmp-long v9, v5, v3

    .line 39
    .line 40
    if-nez v9, :cond_3

    .line 41
    .line 42
    cmp-long v9, v7, v18

    .line 43
    .line 44
    if-nez v9, :cond_3

    .line 45
    .line 46
    move-object v7, v2

    .line 47
    goto :goto_2

    .line 48
    :cond_3
    new-instance v7, La0/k;

    .line 49
    .line 50
    iget-wide v8, v2, La0/k;->e:J

    .line 51
    .line 52
    add-long v16, v8, v5

    .line 53
    .line 54
    iget-object v15, v2, La0/k;->d:Ljava/util/Map;

    .line 55
    .line 56
    iget-object v12, v2, La0/k;->a:Landroid/net/Uri;

    .line 57
    .line 58
    iget v13, v2, La0/k;->b:I

    .line 59
    .line 60
    iget-object v14, v2, La0/k;->c:[B

    .line 61
    .line 62
    iget v5, v2, La0/k;->g:I

    .line 63
    .line 64
    move-object v11, v7

    .line 65
    move/from16 v20, v5

    .line 66
    .line 67
    invoke-direct/range {v11 .. v20}, La0/k;-><init>(Landroid/net/Uri;I[BLjava/util/Map;JJI)V

    .line 68
    .line 69
    .line 70
    :goto_2
    move-object/from16 v5, p1

    .line 71
    .line 72
    move/from16 v6, p4

    .line 73
    .line 74
    :goto_3
    :try_start_0
    invoke-virtual {v1, v5, v7, v6}, Lh0/j;->f(La0/h;La0/k;Z)Lv0/k;

    .line 75
    .line 76
    .line 77
    move-result-object v6

    .line 78
    if-eqz v0, :cond_4

    .line 79
    .line 80
    iget v0, v1, Lh0/j;->E:I

    .line 81
    .line 82
    invoke-virtual {v6, v0}, Lv0/k;->b(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 83
    .line 84
    .line 85
    goto :goto_4

    .line 86
    :catchall_0
    move-exception v0

    .line 87
    goto :goto_9

    .line 88
    :cond_4
    :goto_4
    :try_start_1
    iget-boolean v0, v1, Lh0/j;->G:Z

    .line 89
    .line 90
    if-nez v0, :cond_5

    .line 91
    .line 92
    iget-object v0, v1, Lh0/j;->C:Lh0/b;

    .line 93
    .line 94
    sget-object v7, Lh0/b;->f:LV/r;

    .line 95
    .line 96
    iget-object v0, v0, Lh0/b;->a:Lv0/n;

    .line 97
    .line 98
    invoke-interface {v0, v6, v7}, Lv0/n;->c(Lv0/o;LV/r;)I

    .line 99
    .line 100
    .line 101
    move-result v0
    :try_end_1
    .catch Ljava/io/EOFException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 102
    if-nez v0, :cond_5

    .line 103
    .line 104
    goto :goto_4

    .line 105
    :catchall_1
    move-exception v0

    .line 106
    goto :goto_8

    .line 107
    :catch_0
    move-exception v0

    .line 108
    goto :goto_6

    .line 109
    :cond_5
    :try_start_2
    iget-wide v3, v6, Lv0/k;->j:J

    .line 110
    .line 111
    iget-wide v6, v2, La0/k;->e:J

    .line 112
    .line 113
    :goto_5
    sub-long/2addr v3, v6

    .line 114
    long-to-int v0, v3

    .line 115
    iput v0, v1, Lh0/j;->E:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 116
    .line 117
    goto :goto_7

    .line 118
    :goto_6
    :try_start_3
    iget-object v7, v1, Lo0/a;->d:LV/o;

    .line 119
    .line 120
    iget v7, v7, LV/o;->f:I

    .line 121
    .line 122
    and-int/lit16 v7, v7, 0x4000

    .line 123
    .line 124
    if-eqz v7, :cond_6

    .line 125
    .line 126
    iget-object v0, v1, Lh0/j;->C:Lh0/b;

    .line 127
    .line 128
    iget-object v0, v0, Lh0/b;->a:Lv0/n;

    .line 129
    .line 130
    invoke-interface {v0, v3, v4, v3, v4}, Lv0/n;->i(JJ)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 131
    .line 132
    .line 133
    :try_start_4
    iget-wide v3, v6, Lv0/k;->j:J

    .line 134
    .line 135
    iget-wide v6, v2, La0/k;->e:J
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 136
    .line 137
    goto :goto_5

    .line 138
    :goto_7
    invoke-static/range {p1 .. p1}, Ly2/d;->h(La0/h;)V

    .line 139
    .line 140
    .line 141
    return-void

    .line 142
    :cond_6
    :try_start_5
    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 143
    :goto_8
    :try_start_6
    iget-wide v3, v6, Lv0/k;->j:J

    .line 144
    .line 145
    iget-wide v6, v2, La0/k;->e:J

    .line 146
    .line 147
    sub-long/2addr v3, v6

    .line 148
    long-to-int v2, v3

    .line 149
    iput v2, v1, Lh0/j;->E:I

    .line 150
    .line 151
    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 152
    :goto_9
    invoke-static/range {p1 .. p1}, Ly2/d;->h(La0/h;)V

    .line 153
    .line 154
    .line 155
    throw v0
.end method

.method public final e(I)I
    .locals 1

    .line 1
    iget-boolean v0, p0, Lh0/j;->n:Z

    .line 2
    .line 3
    xor-int/lit8 v0, v0, 0x1

    .line 4
    .line 5
    invoke-static {v0}, LY/l;->i(Z)V

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Lh0/j;->I:LG1/Y;

    .line 9
    .line 10
    invoke-virtual {v0}, LG1/Y;->size()I

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    if-lt p1, v0, :cond_0

    .line 15
    .line 16
    const/4 p1, 0x0

    .line 17
    return p1

    .line 18
    :cond_0
    iget-object v0, p0, Lh0/j;->I:LG1/Y;

    .line 19
    .line 20
    invoke-virtual {v0, p1}, LG1/Y;->get(I)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    check-cast p1, Ljava/lang/Integer;

    .line 25
    .line 26
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 27
    .line 28
    .line 29
    move-result p1

    .line 30
    return p1
.end method

.method public final f(La0/h;La0/k;Z)Lv0/k;
    .locals 33

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v0, p2

    .line 4
    .line 5
    const/16 v4, 0xa

    .line 6
    .line 7
    const/4 v5, 0x1

    .line 8
    invoke-interface/range {p1 .. p2}, La0/h;->i(La0/k;)J

    .line 9
    .line 10
    .line 11
    move-result-wide v10

    .line 12
    iget-wide v12, v1, Lo0/a;->g:J

    .line 13
    .line 14
    iget-object v14, v1, Lh0/j;->u:LY/v;

    .line 15
    .line 16
    if-eqz p3, :cond_0

    .line 17
    .line 18
    :try_start_0
    iget-boolean v6, v1, Lh0/j;->s:Z

    .line 19
    .line 20
    invoke-virtual {v14, v12, v13, v6}, LY/v;->h(JZ)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_0 .. :try_end_0} :catch_0

    .line 21
    .line 22
    .line 23
    goto :goto_0

    .line 24
    :catch_0
    move-exception v0

    .line 25
    new-instance v2, Ljava/io/IOException;

    .line 26
    .line 27
    invoke-direct {v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    .line 28
    .line 29
    .line 30
    throw v2

    .line 31
    :catch_1
    new-instance v0, Ljava/io/InterruptedIOException;

    .line 32
    .line 33
    invoke-direct {v0}, Ljava/io/InterruptedIOException;-><init>()V

    .line 34
    .line 35
    .line 36
    throw v0

    .line 37
    :cond_0
    :goto_0
    new-instance v15, Lv0/k;

    .line 38
    .line 39
    iget-wide v8, v0, La0/k;->e:J

    .line 40
    .line 41
    move-object v6, v15

    .line 42
    move-object/from16 v7, p1

    .line 43
    .line 44
    invoke-direct/range {v6 .. v11}, Lv0/k;-><init>(La0/h;JJ)V

    .line 45
    .line 46
    .line 47
    iget-object v6, v1, Lh0/j;->C:Lh0/b;

    .line 48
    .line 49
    const/4 v7, 0x0

    .line 50
    if-nez v6, :cond_2f

    .line 51
    .line 52
    iget-object v6, v1, Lh0/j;->z:LY/q;

    .line 53
    .line 54
    iput v7, v15, Lv0/k;->l:I

    .line 55
    .line 56
    const/16 v8, 0x8

    .line 57
    .line 58
    :try_start_1
    invoke-virtual {v6, v4}, LY/q;->D(I)V

    .line 59
    .line 60
    .line 61
    iget-object v11, v6, LY/q;->a:[B

    .line 62
    .line 63
    invoke-virtual {v15, v11, v7, v4, v7}, Lv0/k;->g([BIIZ)Z
    :try_end_1
    .catch Ljava/io/EOFException; {:try_start_1 .. :try_end_1} :catch_2

    .line 64
    .line 65
    .line 66
    invoke-virtual {v6}, LY/q;->x()I

    .line 67
    .line 68
    .line 69
    move-result v11

    .line 70
    const v9, 0x494433

    .line 71
    .line 72
    .line 73
    if-eq v11, v9, :cond_2

    .line 74
    .line 75
    :catch_2
    :cond_1
    :goto_1
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    .line 76
    .line 77
    .line 78
    .line 79
    .line 80
    goto :goto_3

    .line 81
    :cond_2
    const/4 v9, 0x3

    .line 82
    invoke-virtual {v6, v9}, LY/q;->H(I)V

    .line 83
    .line 84
    .line 85
    invoke-virtual {v6}, LY/q;->t()I

    .line 86
    .line 87
    .line 88
    move-result v9

    .line 89
    add-int/lit8 v10, v9, 0xa

    .line 90
    .line 91
    iget-object v11, v6, LY/q;->a:[B

    .line 92
    .line 93
    array-length v2, v11

    .line 94
    if-le v10, v2, :cond_3

    .line 95
    .line 96
    invoke-virtual {v6, v10}, LY/q;->D(I)V

    .line 97
    .line 98
    .line 99
    iget-object v2, v6, LY/q;->a:[B

    .line 100
    .line 101
    invoke-static {v11, v7, v2, v7, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 102
    .line 103
    .line 104
    :cond_3
    iget-object v2, v6, LY/q;->a:[B

    .line 105
    .line 106
    invoke-virtual {v15, v2, v4, v9, v7}, Lv0/k;->g([BIIZ)Z

    .line 107
    .line 108
    .line 109
    iget-object v2, v6, LY/q;->a:[B

    .line 110
    .line 111
    iget-object v4, v1, Lh0/j;->y:LJ0/h;

    .line 112
    .line 113
    invoke-virtual {v4, v2, v9}, LJ0/h;->P([BI)LV/E;

    .line 114
    .line 115
    .line 116
    move-result-object v2

    .line 117
    if-nez v2, :cond_4

    .line 118
    .line 119
    goto :goto_1

    .line 120
    :cond_4
    iget-object v2, v2, LV/E;->g:[LV/D;

    .line 121
    .line 122
    array-length v4, v2

    .line 123
    const/4 v9, 0x0

    .line 124
    :goto_2
    if-ge v9, v4, :cond_1

    .line 125
    .line 126
    aget-object v10, v2, v9

    .line 127
    .line 128
    instance-of v11, v10, LJ0/m;

    .line 129
    .line 130
    if-eqz v11, :cond_5

    .line 131
    .line 132
    check-cast v10, LJ0/m;

    .line 133
    .line 134
    iget-object v11, v10, LJ0/m;->h:Ljava/lang/String;

    .line 135
    .line 136
    const-string v3, "com.apple.streaming.transportStreamTimestamp"

    .line 137
    .line 138
    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 139
    .line 140
    .line 141
    move-result v3

    .line 142
    if-eqz v3, :cond_5

    .line 143
    .line 144
    iget-object v2, v6, LY/q;->a:[B

    .line 145
    .line 146
    iget-object v3, v10, LJ0/m;->i:[B

    .line 147
    .line 148
    invoke-static {v3, v7, v2, v7, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 149
    .line 150
    .line 151
    invoke-virtual {v6, v7}, LY/q;->G(I)V

    .line 152
    .line 153
    .line 154
    invoke-virtual {v6, v8}, LY/q;->F(I)V

    .line 155
    .line 156
    .line 157
    invoke-virtual {v6}, LY/q;->o()J

    .line 158
    .line 159
    .line 160
    move-result-wide v2

    .line 161
    const-wide v9, 0x1ffffffffL

    .line 162
    .line 163
    .line 164
    .line 165
    .line 166
    and-long/2addr v2, v9

    .line 167
    goto :goto_3

    .line 168
    :cond_5
    add-int/2addr v9, v5

    .line 169
    goto :goto_2

    .line 170
    :goto_3
    iput v7, v15, Lv0/k;->l:I

    .line 171
    .line 172
    iget-object v4, v1, Lh0/j;->r:Lh0/b;

    .line 173
    .line 174
    if-eqz v4, :cond_e

    .line 175
    .line 176
    iget-object v0, v4, Lh0/b;->a:Lv0/n;

    .line 177
    .line 178
    invoke-interface {v0}, Lv0/n;->e()Lv0/n;

    .line 179
    .line 180
    .line 181
    move-result-object v6

    .line 182
    instance-of v8, v6, Lb1/D;

    .line 183
    .line 184
    if-nez v8, :cond_7

    .line 185
    .line 186
    instance-of v6, v6, LP0/m;

    .line 187
    .line 188
    if-eqz v6, :cond_6

    .line 189
    .line 190
    goto :goto_4

    .line 191
    :cond_6
    const/4 v6, 0x0

    .line 192
    goto :goto_5

    .line 193
    :cond_7
    :goto_4
    const/4 v6, 0x1

    .line 194
    :goto_5
    xor-int/2addr v6, v5

    .line 195
    invoke-static {v6}, LY/l;->i(Z)V

    .line 196
    .line 197
    .line 198
    invoke-interface {v0}, Lv0/n;->e()Lv0/n;

    .line 199
    .line 200
    .line 201
    move-result-object v6

    .line 202
    if-ne v6, v0, :cond_8

    .line 203
    .line 204
    const/4 v6, 0x1

    .line 205
    goto :goto_6

    .line 206
    :cond_8
    const/4 v6, 0x0

    .line 207
    :goto_6
    new-instance v8, Ljava/lang/StringBuilder;

    .line 208
    .line 209
    const-string v11, "Can\'t recreate wrapped extractors. Outer type: "

    .line 210
    .line 211
    invoke-direct {v8, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 212
    .line 213
    .line 214
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 215
    .line 216
    .line 217
    move-result-object v11

    .line 218
    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 219
    .line 220
    .line 221
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 222
    .line 223
    .line 224
    move-result-object v8

    .line 225
    invoke-static {v8, v6}, LY/l;->h(Ljava/lang/String;Z)V

    .line 226
    .line 227
    .line 228
    instance-of v6, v0, Lh0/u;

    .line 229
    .line 230
    if-eqz v6, :cond_9

    .line 231
    .line 232
    new-instance v0, Lh0/u;

    .line 233
    .line 234
    iget-object v6, v4, Lh0/b;->b:LV/o;

    .line 235
    .line 236
    iget-object v6, v6, LV/o;->d:Ljava/lang/String;

    .line 237
    .line 238
    iget-object v8, v4, Lh0/b;->c:LY/v;

    .line 239
    .line 240
    iget-object v11, v4, Lh0/b;->d:LB2/a;

    .line 241
    .line 242
    iget-boolean v9, v4, Lh0/b;->e:Z

    .line 243
    .line 244
    invoke-direct {v0, v6, v8, v11, v9}, Lh0/u;-><init>(Ljava/lang/String;LY/v;LB2/a;Z)V

    .line 245
    .line 246
    .line 247
    :goto_7
    move-object/from16 v17, v0

    .line 248
    .line 249
    goto :goto_8

    .line 250
    :cond_9
    instance-of v6, v0, Lb1/d;

    .line 251
    .line 252
    if-eqz v6, :cond_a

    .line 253
    .line 254
    new-instance v0, Lb1/d;

    .line 255
    .line 256
    invoke-direct {v0, v7}, Lb1/d;-><init>(I)V

    .line 257
    .line 258
    .line 259
    goto :goto_7

    .line 260
    :cond_a
    instance-of v6, v0, Lb1/a;

    .line 261
    .line 262
    if-eqz v6, :cond_b

    .line 263
    .line 264
    new-instance v0, Lb1/a;

    .line 265
    .line 266
    invoke-direct {v0}, Lb1/a;-><init>()V

    .line 267
    .line 268
    .line 269
    goto :goto_7

    .line 270
    :cond_b
    instance-of v6, v0, Lb1/c;

    .line 271
    .line 272
    if-eqz v6, :cond_c

    .line 273
    .line 274
    new-instance v0, Lb1/c;

    .line 275
    .line 276
    invoke-direct {v0}, Lb1/c;-><init>()V

    .line 277
    .line 278
    .line 279
    goto :goto_7

    .line 280
    :cond_c
    instance-of v6, v0, LO0/d;

    .line 281
    .line 282
    if-eqz v6, :cond_d

    .line 283
    .line 284
    new-instance v0, LO0/d;

    .line 285
    .line 286
    invoke-direct {v0, v7}, LO0/d;-><init>(I)V

    .line 287
    .line 288
    .line 289
    goto :goto_7

    .line 290
    :goto_8
    new-instance v0, Lh0/b;

    .line 291
    .line 292
    iget-object v6, v4, Lh0/b;->d:LB2/a;

    .line 293
    .line 294
    iget-boolean v8, v4, Lh0/b;->e:Z

    .line 295
    .line 296
    iget-object v9, v4, Lh0/b;->b:LV/o;

    .line 297
    .line 298
    iget-object v4, v4, Lh0/b;->c:LY/v;

    .line 299
    .line 300
    move-object/from16 v16, v0

    .line 301
    .line 302
    move-object/from16 v18, v9

    .line 303
    .line 304
    move-object/from16 v19, v4

    .line 305
    .line 306
    move-object/from16 v20, v6

    .line 307
    .line 308
    move/from16 v21, v8

    .line 309
    .line 310
    invoke-direct/range {v16 .. v21}, Lh0/b;-><init>(Lv0/n;LV/o;LY/v;LB2/a;Z)V

    .line 311
    .line 312
    .line 313
    move-wide/from16 v31, v2

    .line 314
    .line 315
    move-wide/from16 v28, v12

    .line 316
    .line 317
    move-object/from16 v30, v14

    .line 318
    .line 319
    const/4 v11, 0x0

    .line 320
    goto/16 :goto_1c

    .line 321
    .line 322
    :cond_d
    new-instance v2, Ljava/lang/IllegalStateException;

    .line 323
    .line 324
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 325
    .line 326
    .line 327
    move-result-object v0

    .line 328
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 329
    .line 330
    .line 331
    move-result-object v0

    .line 332
    const-string v3, "Unexpected extractor type for recreation: "

    .line 333
    .line 334
    invoke-virtual {v3, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 335
    .line 336
    .line 337
    move-result-object v0

    .line 338
    invoke-direct {v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 339
    .line 340
    .line 341
    throw v2

    .line 342
    :cond_e
    invoke-interface/range {p1 .. p1}, La0/h;->j()Ljava/util/Map;

    .line 343
    .line 344
    .line 345
    move-result-object v4

    .line 346
    iget-object v6, v1, Lh0/j;->v:Lh0/c;

    .line 347
    .line 348
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 349
    .line 350
    .line 351
    iget-object v9, v1, Lo0/a;->d:LV/o;

    .line 352
    .line 353
    iget-object v10, v9, LV/o;->n:Ljava/lang/String;

    .line 354
    .line 355
    invoke-static {v10}, Ly2/l;->J(Ljava/lang/String;)I

    .line 356
    .line 357
    .line 358
    move-result v10

    .line 359
    const-string v11, "Content-Type"

    .line 360
    .line 361
    invoke-interface {v4, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 362
    .line 363
    .line 364
    move-result-object v4

    .line 365
    check-cast v4, Ljava/util/List;

    .line 366
    .line 367
    if-eqz v4, :cond_10

    .line 368
    .line 369
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    .line 370
    .line 371
    .line 372
    move-result v16

    .line 373
    if-eqz v16, :cond_f

    .line 374
    .line 375
    goto :goto_9

    .line 376
    :cond_f
    invoke-interface {v4, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 377
    .line 378
    .line 379
    move-result-object v4

    .line 380
    check-cast v4, Ljava/lang/String;

    .line 381
    .line 382
    goto :goto_a

    .line 383
    :cond_10
    :goto_9
    const/4 v4, 0x0

    .line 384
    :goto_a
    invoke-static {v4}, Ly2/l;->J(Ljava/lang/String;)I

    .line 385
    .line 386
    .line 387
    move-result v4

    .line 388
    iget-object v0, v0, La0/k;->a:Landroid/net/Uri;

    .line 389
    .line 390
    invoke-static {v0}, Ly2/l;->K(Landroid/net/Uri;)I

    .line 391
    .line 392
    .line 393
    move-result v0

    .line 394
    new-instance v11, Ljava/util/ArrayList;

    .line 395
    .line 396
    const/4 v8, 0x7

    .line 397
    invoke-direct {v11, v8}, Ljava/util/ArrayList;-><init>(I)V

    .line 398
    .line 399
    .line 400
    invoke-static {v10, v11}, Lh0/c;->a(ILjava/util/ArrayList;)V

    .line 401
    .line 402
    .line 403
    invoke-static {v4, v11}, Lh0/c;->a(ILjava/util/ArrayList;)V

    .line 404
    .line 405
    .line 406
    invoke-static {v0, v11}, Lh0/c;->a(ILjava/util/ArrayList;)V

    .line 407
    .line 408
    .line 409
    sget-object v16, Lh0/c;->c:[I

    .line 410
    .line 411
    :goto_b
    if-ge v7, v8, :cond_11

    .line 412
    .line 413
    aget v8, v16, v7

    .line 414
    .line 415
    invoke-static {v8, v11}, Lh0/c;->a(ILjava/util/ArrayList;)V

    .line 416
    .line 417
    .line 418
    add-int/2addr v7, v5

    .line 419
    const/4 v8, 0x7

    .line 420
    goto :goto_b

    .line 421
    :cond_11
    const/4 v7, 0x0

    .line 422
    iput v7, v15, Lv0/k;->l:I

    .line 423
    .line 424
    const/4 v7, 0x0

    .line 425
    const/16 v17, 0x0

    .line 426
    .line 427
    :goto_c
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    .line 428
    .line 429
    .line 430
    move-result v8

    .line 431
    iget-object v5, v1, Lh0/j;->u:LY/v;

    .line 432
    .line 433
    if-ge v7, v8, :cond_27

    .line 434
    .line 435
    invoke-virtual {v11, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 436
    .line 437
    .line 438
    move-result-object v8

    .line 439
    check-cast v8, Ljava/lang/Integer;

    .line 440
    .line 441
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    .line 442
    .line 443
    .line 444
    move-result v8

    .line 445
    move-object/from16 v16, v11

    .line 446
    .line 447
    if-eqz v8, :cond_23

    .line 448
    .line 449
    const/4 v11, 0x1

    .line 450
    if-eq v8, v11, :cond_22

    .line 451
    .line 452
    const/4 v11, 0x2

    .line 453
    if-eq v8, v11, :cond_21

    .line 454
    .line 455
    const/4 v11, 0x7

    .line 456
    if-eq v8, v11, :cond_20

    .line 457
    .line 458
    sget-object v19, LS0/h;->a:LB2/a;

    .line 459
    .line 460
    iget-object v11, v1, Lh0/j;->w:Ljava/util/List;

    .line 461
    .line 462
    move-wide/from16 v28, v12

    .line 463
    .line 464
    const/16 v12, 0x8

    .line 465
    .line 466
    if-eq v8, v12, :cond_19

    .line 467
    .line 468
    const/16 v13, 0xb

    .line 469
    .line 470
    if-eq v8, v13, :cond_13

    .line 471
    .line 472
    const/16 v11, 0xd

    .line 473
    .line 474
    if-eq v8, v11, :cond_12

    .line 475
    .line 476
    move-wide/from16 v31, v2

    .line 477
    .line 478
    move-object/from16 v30, v14

    .line 479
    .line 480
    const/4 v2, 0x0

    .line 481
    goto/16 :goto_1a

    .line 482
    .line 483
    :cond_12
    new-instance v11, Lh0/u;

    .line 484
    .line 485
    iget-object v13, v6, Lh0/c;->a:LB2/a;

    .line 486
    .line 487
    iget-boolean v12, v6, Lh0/c;->b:Z

    .line 488
    .line 489
    move-object/from16 v30, v14

    .line 490
    .line 491
    iget-object v14, v9, LV/o;->d:Ljava/lang/String;

    .line 492
    .line 493
    invoke-direct {v11, v14, v5, v13, v12}, Lh0/u;-><init>(Ljava/lang/String;LY/v;LB2/a;Z)V

    .line 494
    .line 495
    .line 496
    move-wide/from16 v31, v2

    .line 497
    .line 498
    move-object v2, v11

    .line 499
    goto/16 :goto_1a

    .line 500
    .line 501
    :cond_13
    move-object/from16 v30, v14

    .line 502
    .line 503
    iget-object v12, v6, Lh0/c;->a:LB2/a;

    .line 504
    .line 505
    iget-boolean v13, v6, Lh0/c;->b:Z

    .line 506
    .line 507
    if-eqz v11, :cond_14

    .line 508
    .line 509
    const/16 v14, 0x30

    .line 510
    .line 511
    :goto_d
    move-object/from16 v20, v12

    .line 512
    .line 513
    goto :goto_e

    .line 514
    :cond_14
    new-instance v11, LV/n;

    .line 515
    .line 516
    invoke-direct {v11}, LV/n;-><init>()V

    .line 517
    .line 518
    .line 519
    const-string v14, "application/cea-608"

    .line 520
    .line 521
    invoke-static {v14}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    .line 522
    .line 523
    .line 524
    move-result-object v14

    .line 525
    iput-object v14, v11, LV/n;->m:Ljava/lang/String;

    .line 526
    .line 527
    new-instance v14, LV/o;

    .line 528
    .line 529
    invoke-direct {v14, v11}, LV/o;-><init>(LV/n;)V

    .line 530
    .line 531
    .line 532
    invoke-static {v14}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 533
    .line 534
    .line 535
    move-result-object v11

    .line 536
    const/16 v14, 0x10

    .line 537
    .line 538
    goto :goto_d

    .line 539
    :goto_e
    iget-object v12, v9, LV/o;->k:Ljava/lang/String;

    .line 540
    .line 541
    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 542
    .line 543
    .line 544
    move-result v21

    .line 545
    move-wide/from16 v31, v2

    .line 546
    .line 547
    if-nez v21, :cond_17

    .line 548
    .line 549
    const-string v2, "audio/mp4a-latm"

    .line 550
    .line 551
    invoke-static {v12, v2}, LV/F;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 552
    .line 553
    .line 554
    move-result-object v2

    .line 555
    if-eqz v2, :cond_15

    .line 556
    .line 557
    const/4 v2, 0x2

    .line 558
    goto :goto_f

    .line 559
    :cond_15
    const/4 v2, 0x2

    .line 560
    or-int/2addr v14, v2

    .line 561
    :goto_f
    const-string v3, "video/avc"

    .line 562
    .line 563
    invoke-static {v12, v3}, LV/F;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 564
    .line 565
    .line 566
    move-result-object v3

    .line 567
    if-eqz v3, :cond_16

    .line 568
    .line 569
    :goto_10
    const/4 v3, 0x4

    .line 570
    goto :goto_11

    .line 571
    :cond_16
    const/4 v3, 0x4

    .line 572
    or-int/2addr v14, v3

    .line 573
    goto :goto_11

    .line 574
    :cond_17
    const/4 v2, 0x2

    .line 575
    goto :goto_10

    .line 576
    :goto_11
    if-nez v13, :cond_18

    .line 577
    .line 578
    move-object/from16 v25, v19

    .line 579
    .line 580
    :goto_12
    const/4 v12, 0x1

    .line 581
    goto :goto_13

    .line 582
    :cond_18
    move-object/from16 v25, v20

    .line 583
    .line 584
    goto :goto_12

    .line 585
    :goto_13
    xor-int/lit8 v24, v13, 0x1

    .line 586
    .line 587
    new-instance v12, Lb1/D;

    .line 588
    .line 589
    new-instance v13, LB/l;

    .line 590
    .line 591
    invoke-direct {v13, v14, v11}, LB/l;-><init>(ILjava/lang/Object;)V

    .line 592
    .line 593
    .line 594
    const/16 v23, 0x2

    .line 595
    .line 596
    move-object/from16 v22, v12

    .line 597
    .line 598
    move-object/from16 v26, v5

    .line 599
    .line 600
    move-object/from16 v27, v13

    .line 601
    .line 602
    invoke-direct/range {v22 .. v27}, Lb1/D;-><init>(IILS0/h;LY/v;LB/l;)V

    .line 603
    .line 604
    .line 605
    :goto_14
    move-object v2, v12

    .line 606
    goto/16 :goto_1a

    .line 607
    .line 608
    :cond_19
    move-wide/from16 v31, v2

    .line 609
    .line 610
    move-object/from16 v30, v14

    .line 611
    .line 612
    const/4 v2, 0x2

    .line 613
    const/4 v3, 0x4

    .line 614
    iget-object v12, v6, Lh0/c;->a:LB2/a;

    .line 615
    .line 616
    iget-boolean v13, v6, Lh0/c;->b:Z

    .line 617
    .line 618
    iget-object v14, v9, LV/o;->l:LV/E;

    .line 619
    .line 620
    if-nez v14, :cond_1b

    .line 621
    .line 622
    move-object/from16 v20, v12

    .line 623
    .line 624
    :cond_1a
    const/4 v2, 0x0

    .line 625
    goto :goto_16

    .line 626
    :cond_1b
    const/4 v2, 0x0

    .line 627
    :goto_15
    iget-object v3, v14, LV/E;->g:[LV/D;

    .line 628
    .line 629
    move-object/from16 v20, v12

    .line 630
    .line 631
    array-length v12, v3

    .line 632
    if-ge v2, v12, :cond_1a

    .line 633
    .line 634
    aget-object v3, v3, v2

    .line 635
    .line 636
    instance-of v12, v3, Lh0/s;

    .line 637
    .line 638
    if-eqz v12, :cond_1c

    .line 639
    .line 640
    check-cast v3, Lh0/s;

    .line 641
    .line 642
    iget-object v2, v3, Lh0/s;->i:Ljava/util/List;

    .line 643
    .line 644
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    .line 645
    .line 646
    .line 647
    move-result v2

    .line 648
    const/4 v3, 0x1

    .line 649
    xor-int/2addr v2, v3

    .line 650
    goto :goto_16

    .line 651
    :cond_1c
    const/4 v3, 0x1

    .line 652
    add-int/2addr v2, v3

    .line 653
    move-object/from16 v12, v20

    .line 654
    .line 655
    goto :goto_15

    .line 656
    :goto_16
    if-eqz v2, :cond_1d

    .line 657
    .line 658
    const/4 v2, 0x4

    .line 659
    goto :goto_17

    .line 660
    :cond_1d
    const/4 v2, 0x0

    .line 661
    :goto_17
    if-nez v13, :cond_1e

    .line 662
    .line 663
    or-int/lit8 v2, v2, 0x20

    .line 664
    .line 665
    move-object/from16 v3, v19

    .line 666
    .line 667
    goto :goto_18

    .line 668
    :cond_1e
    move-object/from16 v3, v20

    .line 669
    .line 670
    :goto_18
    new-instance v12, LP0/m;

    .line 671
    .line 672
    if-eqz v11, :cond_1f

    .line 673
    .line 674
    goto :goto_19

    .line 675
    :cond_1f
    sget-object v11, LG1/Y;->k:LG1/Y;

    .line 676
    .line 677
    :goto_19
    invoke-direct {v12, v3, v2, v5, v11}, LP0/m;-><init>(LS0/h;ILY/v;Ljava/util/List;)V

    .line 678
    .line 679
    .line 680
    goto :goto_14

    .line 681
    :cond_20
    move-wide/from16 v31, v2

    .line 682
    .line 683
    move-wide/from16 v28, v12

    .line 684
    .line 685
    move-object/from16 v30, v14

    .line 686
    .line 687
    new-instance v2, LO0/d;

    .line 688
    .line 689
    const/4 v3, 0x0

    .line 690
    const-wide/16 v11, 0x0

    .line 691
    .line 692
    invoke-direct {v2, v3, v11, v12}, LO0/d;-><init>(IJ)V

    .line 693
    .line 694
    .line 695
    goto :goto_1a

    .line 696
    :cond_21
    move-wide/from16 v31, v2

    .line 697
    .line 698
    move-wide/from16 v28, v12

    .line 699
    .line 700
    move-object/from16 v30, v14

    .line 701
    .line 702
    const/4 v3, 0x0

    .line 703
    new-instance v2, Lb1/d;

    .line 704
    .line 705
    invoke-direct {v2, v3}, Lb1/d;-><init>(I)V

    .line 706
    .line 707
    .line 708
    goto :goto_1a

    .line 709
    :cond_22
    move-wide/from16 v31, v2

    .line 710
    .line 711
    move-wide/from16 v28, v12

    .line 712
    .line 713
    move-object/from16 v30, v14

    .line 714
    .line 715
    new-instance v2, Lb1/c;

    .line 716
    .line 717
    invoke-direct {v2}, Lb1/c;-><init>()V

    .line 718
    .line 719
    .line 720
    goto :goto_1a

    .line 721
    :cond_23
    move-wide/from16 v31, v2

    .line 722
    .line 723
    move-wide/from16 v28, v12

    .line 724
    .line 725
    move-object/from16 v30, v14

    .line 726
    .line 727
    new-instance v2, Lb1/a;

    .line 728
    .line 729
    invoke-direct {v2}, Lb1/a;-><init>()V

    .line 730
    .line 731
    .line 732
    :goto_1a
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 733
    .line 734
    .line 735
    :try_start_2
    invoke-interface {v2, v15}, Lv0/n;->l(Lv0/o;)Z

    .line 736
    .line 737
    .line 738
    move-result v3
    :try_end_2
    .catch Ljava/io/EOFException; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 739
    const/4 v11, 0x0

    .line 740
    iput v11, v15, Lv0/k;->l:I

    .line 741
    .line 742
    goto :goto_1b

    .line 743
    :catchall_0
    move-exception v0

    .line 744
    const/4 v11, 0x0

    .line 745
    move-object v2, v0

    .line 746
    iput v11, v15, Lv0/k;->l:I

    .line 747
    .line 748
    throw v2

    .line 749
    :catch_3
    const/4 v11, 0x0

    .line 750
    iput v11, v15, Lv0/k;->l:I

    .line 751
    .line 752
    const/4 v3, 0x0

    .line 753
    :goto_1b
    if-eqz v3, :cond_24

    .line 754
    .line 755
    new-instance v0, Lh0/b;

    .line 756
    .line 757
    iget-object v3, v6, Lh0/c;->a:LB2/a;

    .line 758
    .line 759
    iget-boolean v4, v6, Lh0/c;->b:Z

    .line 760
    .line 761
    move-object/from16 v16, v0

    .line 762
    .line 763
    move-object/from16 v17, v2

    .line 764
    .line 765
    move-object/from16 v18, v9

    .line 766
    .line 767
    move-object/from16 v19, v5

    .line 768
    .line 769
    move-object/from16 v20, v3

    .line 770
    .line 771
    move/from16 v21, v4

    .line 772
    .line 773
    invoke-direct/range {v16 .. v21}, Lh0/b;-><init>(Lv0/n;LV/o;LY/v;LB2/a;Z)V

    .line 774
    .line 775
    .line 776
    goto :goto_1c

    .line 777
    :cond_24
    if-nez v17, :cond_26

    .line 778
    .line 779
    if-eq v8, v10, :cond_25

    .line 780
    .line 781
    if-eq v8, v4, :cond_25

    .line 782
    .line 783
    if-eq v8, v0, :cond_25

    .line 784
    .line 785
    const/16 v3, 0xb

    .line 786
    .line 787
    if-ne v8, v3, :cond_26

    .line 788
    .line 789
    :cond_25
    move-object/from16 v17, v2

    .line 790
    .line 791
    :cond_26
    const/4 v2, 0x1

    .line 792
    add-int/2addr v7, v2

    .line 793
    move-object/from16 v11, v16

    .line 794
    .line 795
    move-wide/from16 v12, v28

    .line 796
    .line 797
    move-object/from16 v14, v30

    .line 798
    .line 799
    move-wide/from16 v2, v31

    .line 800
    .line 801
    const/4 v5, 0x1

    .line 802
    goto/16 :goto_c

    .line 803
    .line 804
    :cond_27
    move-wide/from16 v31, v2

    .line 805
    .line 806
    move-wide/from16 v28, v12

    .line 807
    .line 808
    move-object/from16 v30, v14

    .line 809
    .line 810
    const/4 v11, 0x0

    .line 811
    new-instance v0, Lh0/b;

    .line 812
    .line 813
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 814
    .line 815
    .line 816
    iget-object v2, v6, Lh0/c;->a:LB2/a;

    .line 817
    .line 818
    iget-boolean v3, v6, Lh0/c;->b:Z

    .line 819
    .line 820
    move-object/from16 v16, v0

    .line 821
    .line 822
    move-object/from16 v18, v9

    .line 823
    .line 824
    move-object/from16 v19, v5

    .line 825
    .line 826
    move-object/from16 v20, v2

    .line 827
    .line 828
    move/from16 v21, v3

    .line 829
    .line 830
    invoke-direct/range {v16 .. v21}, Lh0/b;-><init>(Lv0/n;LV/o;LY/v;LB2/a;Z)V

    .line 831
    .line 832
    .line 833
    :goto_1c
    iput-object v0, v1, Lh0/j;->C:Lh0/b;

    .line 834
    .line 835
    iget-object v0, v0, Lh0/b;->a:Lv0/n;

    .line 836
    .line 837
    invoke-interface {v0}, Lv0/n;->e()Lv0/n;

    .line 838
    .line 839
    .line 840
    move-result-object v0

    .line 841
    instance-of v2, v0, Lb1/d;

    .line 842
    .line 843
    if-nez v2, :cond_29

    .line 844
    .line 845
    instance-of v2, v0, Lb1/a;

    .line 846
    .line 847
    if-nez v2, :cond_29

    .line 848
    .line 849
    instance-of v2, v0, Lb1/c;

    .line 850
    .line 851
    if-nez v2, :cond_29

    .line 852
    .line 853
    instance-of v0, v0, LO0/d;

    .line 854
    .line 855
    if-eqz v0, :cond_28

    .line 856
    .line 857
    goto :goto_1d

    .line 858
    :cond_28
    const/4 v7, 0x0

    .line 859
    goto :goto_1e

    .line 860
    :cond_29
    :goto_1d
    const/4 v7, 0x1

    .line 861
    :goto_1e
    if-eqz v7, :cond_2c

    .line 862
    .line 863
    iget-object v0, v1, Lh0/j;->D:Lh0/q;

    .line 864
    .line 865
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    .line 866
    .line 867
    .line 868
    .line 869
    .line 870
    cmp-long v4, v31, v2

    .line 871
    .line 872
    if-eqz v4, :cond_2a

    .line 873
    .line 874
    move-object/from16 v2, v30

    .line 875
    .line 876
    move-wide/from16 v3, v31

    .line 877
    .line 878
    invoke-virtual {v2, v3, v4}, LY/v;->b(J)J

    .line 879
    .line 880
    .line 881
    move-result-wide v12

    .line 882
    goto :goto_1f

    .line 883
    :cond_2a
    move-wide/from16 v12, v28

    .line 884
    .line 885
    :goto_1f
    iget-wide v2, v0, Lh0/q;->b0:J

    .line 886
    .line 887
    cmp-long v4, v2, v12

    .line 888
    .line 889
    if-eqz v4, :cond_2e

    .line 890
    .line 891
    iput-wide v12, v0, Lh0/q;->b0:J

    .line 892
    .line 893
    iget-object v0, v0, Lh0/q;->B:[Lh0/p;

    .line 894
    .line 895
    array-length v2, v0

    .line 896
    const/4 v7, 0x0

    .line 897
    :goto_20
    if-ge v7, v2, :cond_2e

    .line 898
    .line 899
    aget-object v3, v0, v7

    .line 900
    .line 901
    iget-wide v4, v3, Ln0/X;->F:J

    .line 902
    .line 903
    cmp-long v6, v4, v12

    .line 904
    .line 905
    if-eqz v6, :cond_2b

    .line 906
    .line 907
    iput-wide v12, v3, Ln0/X;->F:J

    .line 908
    .line 909
    const/4 v4, 0x1

    .line 910
    iput-boolean v4, v3, Ln0/X;->z:Z

    .line 911
    .line 912
    goto :goto_21

    .line 913
    :cond_2b
    const/4 v4, 0x1

    .line 914
    :goto_21
    add-int/2addr v7, v4

    .line 915
    goto :goto_20

    .line 916
    :cond_2c
    iget-object v0, v1, Lh0/j;->D:Lh0/q;

    .line 917
    .line 918
    iget-wide v2, v0, Lh0/q;->b0:J

    .line 919
    .line 920
    const-wide/16 v4, 0x0

    .line 921
    .line 922
    cmp-long v6, v2, v4

    .line 923
    .line 924
    if-eqz v6, :cond_2e

    .line 925
    .line 926
    iput-wide v4, v0, Lh0/q;->b0:J

    .line 927
    .line 928
    iget-object v0, v0, Lh0/q;->B:[Lh0/p;

    .line 929
    .line 930
    array-length v2, v0

    .line 931
    const/4 v7, 0x0

    .line 932
    :goto_22
    if-ge v7, v2, :cond_2e

    .line 933
    .line 934
    aget-object v3, v0, v7

    .line 935
    .line 936
    iget-wide v8, v3, Ln0/X;->F:J

    .line 937
    .line 938
    cmp-long v6, v8, v4

    .line 939
    .line 940
    if-eqz v6, :cond_2d

    .line 941
    .line 942
    iput-wide v4, v3, Ln0/X;->F:J

    .line 943
    .line 944
    const/4 v6, 0x1

    .line 945
    iput-boolean v6, v3, Ln0/X;->z:Z

    .line 946
    .line 947
    goto :goto_23

    .line 948
    :cond_2d
    const/4 v6, 0x1

    .line 949
    :goto_23
    add-int/2addr v7, v6

    .line 950
    goto :goto_22

    .line 951
    :cond_2e
    iget-object v0, v1, Lh0/j;->D:Lh0/q;

    .line 952
    .line 953
    iget-object v0, v0, Lh0/q;->D:Ljava/util/HashSet;

    .line 954
    .line 955
    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    .line 956
    .line 957
    .line 958
    iget-object v0, v1, Lh0/j;->C:Lh0/b;

    .line 959
    .line 960
    iget-object v2, v1, Lh0/j;->D:Lh0/q;

    .line 961
    .line 962
    iget-object v0, v0, Lh0/b;->a:Lv0/n;

    .line 963
    .line 964
    invoke-interface {v0, v2}, Lv0/n;->d(Lv0/p;)V

    .line 965
    .line 966
    .line 967
    goto :goto_24

    .line 968
    :cond_2f
    const/4 v11, 0x0

    .line 969
    :goto_24
    iget-object v0, v1, Lh0/j;->D:Lh0/q;

    .line 970
    .line 971
    iget-object v2, v0, Lh0/q;->c0:LV/j;

    .line 972
    .line 973
    sget v3, LY/x;->a:I

    .line 974
    .line 975
    iget-object v3, v1, Lh0/j;->x:LV/j;

    .line 976
    .line 977
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 978
    .line 979
    .line 980
    move-result v2

    .line 981
    if-nez v2, :cond_31

    .line 982
    .line 983
    iput-object v3, v0, Lh0/q;->c0:LV/j;

    .line 984
    .line 985
    const/4 v7, 0x0

    .line 986
    :goto_25
    iget-object v2, v0, Lh0/q;->B:[Lh0/p;

    .line 987
    .line 988
    array-length v4, v2

    .line 989
    if-ge v7, v4, :cond_31

    .line 990
    .line 991
    iget-object v4, v0, Lh0/q;->U:[Z

    .line 992
    .line 993
    aget-boolean v4, v4, v7

    .line 994
    .line 995
    if-eqz v4, :cond_30

    .line 996
    .line 997
    aget-object v2, v2, v7

    .line 998
    .line 999
    iput-object v3, v2, Lh0/p;->I:LV/j;

    .line 1000
    .line 1001
    const/4 v4, 0x1

    .line 1002
    iput-boolean v4, v2, Ln0/X;->z:Z

    .line 1003
    .line 1004
    goto :goto_26

    .line 1005
    :cond_30
    const/4 v4, 0x1

    .line 1006
    :goto_26
    add-int/2addr v7, v4

    .line 1007
    goto :goto_25

    .line 1008
    :cond_31
    return-object v15
.end method
