.class public final Lh0/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ln0/y;
.implements Li0/r;


# instance fields
.field public A:[Lh0/q;

.field public B:I

.field public C:Ln0/m;

.field public final g:Lh0/c;

.field public final h:Li0/d;

.field public final i:Lh/M;

.field public final j:La0/z;

.field public final k:Lg0/g;

.field public final l:Lg0/d;

.field public final m:Lf1/d;

.field public final n:Lg0/d;

.field public final o:Lr0/e;

.field public final p:Ljava/util/IdentityHashMap;

.field public final q:Lh/M;

.field public final r:Lf1/d;

.field public final s:Z

.field public final t:I

.field public final u:Le0/l;

.field public final v:Lh/M;

.field public w:Ln0/x;

.field public x:I

.field public y:Ln0/f0;

.field public z:[Lh0/q;


# direct methods
.method public constructor <init>(Lh0/c;Li0/d;Lh/M;La0/z;Lg0/g;Lg0/d;Lf1/d;Lg0/d;Lr0/e;Lf1/d;ZILe0/l;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lh0/k;->g:Lh0/c;

    .line 5
    .line 6
    iput-object p2, p0, Lh0/k;->h:Li0/d;

    .line 7
    .line 8
    iput-object p3, p0, Lh0/k;->i:Lh/M;

    .line 9
    .line 10
    iput-object p4, p0, Lh0/k;->j:La0/z;

    .line 11
    .line 12
    iput-object p5, p0, Lh0/k;->k:Lg0/g;

    .line 13
    .line 14
    iput-object p6, p0, Lh0/k;->l:Lg0/d;

    .line 15
    .line 16
    iput-object p7, p0, Lh0/k;->m:Lf1/d;

    .line 17
    .line 18
    iput-object p8, p0, Lh0/k;->n:Lg0/d;

    .line 19
    .line 20
    iput-object p9, p0, Lh0/k;->o:Lr0/e;

    .line 21
    .line 22
    iput-object p10, p0, Lh0/k;->r:Lf1/d;

    .line 23
    .line 24
    iput-boolean p11, p0, Lh0/k;->s:Z

    .line 25
    .line 26
    iput p12, p0, Lh0/k;->t:I

    .line 27
    .line 28
    iput-object p13, p0, Lh0/k;->u:Le0/l;

    .line 29
    .line 30
    new-instance p1, Lh/M;

    .line 31
    .line 32
    invoke-direct {p1, p0}, Lh/M;-><init>(Ljava/lang/Object;)V

    .line 33
    .line 34
    .line 35
    iput-object p1, p0, Lh0/k;->v:Lh/M;

    .line 36
    .line 37
    invoke-virtual {p10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 38
    .line 39
    .line 40
    new-instance p1, Ln0/m;

    .line 41
    .line 42
    sget-object p2, LG1/G;->h:LG1/E;

    .line 43
    .line 44
    sget-object p2, LG1/Y;->k:LG1/Y;

    .line 45
    .line 46
    invoke-direct {p1, p2, p2}, Ln0/m;-><init>(Ljava/util/List;Ljava/util/List;)V

    .line 47
    .line 48
    .line 49
    iput-object p1, p0, Lh0/k;->C:Ln0/m;

    .line 50
    .line 51
    new-instance p1, Ljava/util/IdentityHashMap;

    .line 52
    .line 53
    invoke-direct {p1}, Ljava/util/IdentityHashMap;-><init>()V

    .line 54
    .line 55
    .line 56
    iput-object p1, p0, Lh0/k;->p:Ljava/util/IdentityHashMap;

    .line 57
    .line 58
    new-instance p1, Lh/M;

    .line 59
    .line 60
    const/4 p2, 0x4

    .line 61
    invoke-direct {p1, p2}, Lh/M;-><init>(I)V

    .line 62
    .line 63
    .line 64
    iput-object p1, p0, Lh0/k;->q:Lh/M;

    .line 65
    .line 66
    const/4 p1, 0x0

    .line 67
    new-array p2, p1, [Lh0/q;

    .line 68
    .line 69
    iput-object p2, p0, Lh0/k;->z:[Lh0/q;

    .line 70
    .line 71
    new-array p1, p1, [Lh0/q;

    .line 72
    .line 73
    iput-object p1, p0, Lh0/k;->A:[Lh0/q;

    .line 74
    .line 75
    return-void
.end method

.method public static j(LV/o;LV/o;Z)LV/o;
    .locals 12

    .line 1
    sget-object v0, LG1/G;->h:LG1/E;

    .line 2
    .line 3
    sget-object v0, LG1/Y;->k:LG1/Y;

    .line 4
    .line 5
    const/4 v1, -0x1

    .line 6
    if-eqz p1, :cond_0

    .line 7
    .line 8
    iget-object v0, p1, LV/o;->k:Ljava/lang/String;

    .line 9
    .line 10
    iget-object v2, p1, LV/o;->l:LV/E;

    .line 11
    .line 12
    iget v3, p1, LV/o;->C:I

    .line 13
    .line 14
    iget v4, p1, LV/o;->e:I

    .line 15
    .line 16
    iget v5, p1, LV/o;->f:I

    .line 17
    .line 18
    iget-object v6, p1, LV/o;->d:Ljava/lang/String;

    .line 19
    .line 20
    iget-object v7, p1, LV/o;->b:Ljava/lang/String;

    .line 21
    .line 22
    iget-object p1, p1, LV/o;->c:LG1/G;

    .line 23
    .line 24
    goto :goto_1

    .line 25
    :cond_0
    iget-object p1, p0, LV/o;->k:Ljava/lang/String;

    .line 26
    .line 27
    const/4 v2, 0x1

    .line 28
    invoke-static {v2, p1}, LY/x;->s(ILjava/lang/String;)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    iget-object v2, p0, LV/o;->l:LV/E;

    .line 33
    .line 34
    if-eqz p2, :cond_1

    .line 35
    .line 36
    iget v3, p0, LV/o;->C:I

    .line 37
    .line 38
    iget v4, p0, LV/o;->e:I

    .line 39
    .line 40
    iget v5, p0, LV/o;->f:I

    .line 41
    .line 42
    iget-object v6, p0, LV/o;->d:Ljava/lang/String;

    .line 43
    .line 44
    iget-object v7, p0, LV/o;->b:Ljava/lang/String;

    .line 45
    .line 46
    iget-object v0, p0, LV/o;->c:LG1/G;

    .line 47
    .line 48
    :goto_0
    move-object v11, v0

    .line 49
    move-object v0, p1

    .line 50
    move-object p1, v11

    .line 51
    goto :goto_1

    .line 52
    :cond_1
    const/4 v4, 0x0

    .line 53
    const/4 v6, 0x0

    .line 54
    move-object v7, v6

    .line 55
    const/4 v3, -0x1

    .line 56
    const/4 v5, 0x0

    .line 57
    goto :goto_0

    .line 58
    :goto_1
    invoke-static {v0}, LV/F;->c(Ljava/lang/String;)Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object v8

    .line 62
    if-eqz p2, :cond_2

    .line 63
    .line 64
    iget v9, p0, LV/o;->h:I

    .line 65
    .line 66
    goto :goto_2

    .line 67
    :cond_2
    const/4 v9, -0x1

    .line 68
    :goto_2
    if-eqz p2, :cond_3

    .line 69
    .line 70
    iget v1, p0, LV/o;->i:I

    .line 71
    .line 72
    :cond_3
    new-instance p2, LV/n;

    .line 73
    .line 74
    invoke-direct {p2}, LV/n;-><init>()V

    .line 75
    .line 76
    .line 77
    iget-object v10, p0, LV/o;->a:Ljava/lang/String;

    .line 78
    .line 79
    iput-object v10, p2, LV/n;->a:Ljava/lang/String;

    .line 80
    .line 81
    iput-object v7, p2, LV/n;->b:Ljava/lang/String;

    .line 82
    .line 83
    invoke-static {p1}, LG1/G;->j(Ljava/util/Collection;)LG1/G;

    .line 84
    .line 85
    .line 86
    move-result-object p1

    .line 87
    iput-object p1, p2, LV/n;->c:LG1/G;

    .line 88
    .line 89
    iget-object p0, p0, LV/o;->m:Ljava/lang/String;

    .line 90
    .line 91
    invoke-static {p0}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    .line 92
    .line 93
    .line 94
    move-result-object p0

    .line 95
    iput-object p0, p2, LV/n;->l:Ljava/lang/String;

    .line 96
    .line 97
    invoke-static {v8}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object p0

    .line 101
    iput-object p0, p2, LV/n;->m:Ljava/lang/String;

    .line 102
    .line 103
    iput-object v0, p2, LV/n;->j:Ljava/lang/String;

    .line 104
    .line 105
    iput-object v2, p2, LV/n;->k:LV/E;

    .line 106
    .line 107
    iput v9, p2, LV/n;->h:I

    .line 108
    .line 109
    iput v1, p2, LV/n;->i:I

    .line 110
    .line 111
    iput v3, p2, LV/n;->B:I

    .line 112
    .line 113
    iput v4, p2, LV/n;->e:I

    .line 114
    .line 115
    iput v5, p2, LV/n;->f:I

    .line 116
    .line 117
    iput-object v6, p2, LV/n;->d:Ljava/lang/String;

    .line 118
    .line 119
    new-instance p0, LV/o;

    .line 120
    .line 121
    invoke-direct {p0, p2}, LV/o;-><init>(LV/n;)V

    .line 122
    .line 123
    .line 124
    return-object p0
.end method


# virtual methods
.method public final a()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lh0/k;->C:Ln0/m;

    .line 2
    .line 3
    invoke-virtual {v0}, Ln0/m;->a()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    return v0
.end method

.method public final b(Landroid/net/Uri;LB/l;Z)Z
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-object v2, v0, Lh0/k;->z:[Lh0/q;

    .line 6
    .line 7
    array-length v3, v2

    .line 8
    const/4 v6, 0x0

    .line 9
    const/4 v7, 0x1

    .line 10
    :goto_0
    if-ge v6, v3, :cond_c

    .line 11
    .line 12
    aget-object v8, v2, v6

    .line 13
    .line 14
    iget-object v9, v8, Lh0/q;->j:Lh0/i;

    .line 15
    .line 16
    iget-object v10, v9, Lh0/i;->e:[Landroid/net/Uri;

    .line 17
    .line 18
    invoke-static {v10, v1}, LY/x;->k([Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 19
    .line 20
    .line 21
    move-result v11

    .line 22
    if-nez v11, :cond_0

    .line 23
    .line 24
    move-object/from16 v8, p2

    .line 25
    .line 26
    const/4 v4, 0x1

    .line 27
    const/4 v5, 0x1

    .line 28
    goto/16 :goto_8

    .line 29
    .line 30
    :cond_0
    const-wide v11, -0x7fffffffffffffffL    # -4.9E-324

    .line 31
    .line 32
    .line 33
    .line 34
    .line 35
    if-nez p3, :cond_1

    .line 36
    .line 37
    iget-object v13, v9, Lh0/i;->q:Lq0/r;

    .line 38
    .line 39
    invoke-static {v13}, Lk0/p;->d(Lq0/r;)LE/t;

    .line 40
    .line 41
    .line 42
    move-result-object v13

    .line 43
    iget-object v8, v8, Lh0/q;->o:Lf1/d;

    .line 44
    .line 45
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 46
    .line 47
    .line 48
    move-object/from16 v8, p2

    .line 49
    .line 50
    invoke-static {v13, v8}, Lf1/d;->N(LE/t;LB/l;)Lc1/e;

    .line 51
    .line 52
    .line 53
    move-result-object v13

    .line 54
    if-eqz v13, :cond_2

    .line 55
    .line 56
    iget v14, v13, Lc1/e;->a:I

    .line 57
    .line 58
    const/4 v15, 0x2

    .line 59
    if-ne v14, v15, :cond_2

    .line 60
    .line 61
    iget-wide v13, v13, Lc1/e;->b:J

    .line 62
    .line 63
    goto :goto_1

    .line 64
    :cond_1
    move-object/from16 v8, p2

    .line 65
    .line 66
    :cond_2
    move-wide v13, v11

    .line 67
    :goto_1
    const/4 v15, 0x0

    .line 68
    :goto_2
    array-length v5, v10

    .line 69
    const/4 v4, -0x1

    .line 70
    if-ge v15, v5, :cond_4

    .line 71
    .line 72
    aget-object v5, v10, v15

    .line 73
    .line 74
    invoke-virtual {v5, v1}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    .line 75
    .line 76
    .line 77
    move-result v5

    .line 78
    if-eqz v5, :cond_3

    .line 79
    .line 80
    goto :goto_3

    .line 81
    :cond_3
    add-int/lit8 v15, v15, 0x1

    .line 82
    .line 83
    goto :goto_2

    .line 84
    :cond_4
    const/4 v15, -0x1

    .line 85
    :goto_3
    if-ne v15, v4, :cond_5

    .line 86
    .line 87
    :goto_4
    const/4 v4, 0x1

    .line 88
    const/4 v5, 0x1

    .line 89
    goto :goto_7

    .line 90
    :cond_5
    iget-object v5, v9, Lh0/i;->q:Lq0/r;

    .line 91
    .line 92
    invoke-interface {v5, v15}, Lq0/r;->t(I)I

    .line 93
    .line 94
    .line 95
    move-result v5

    .line 96
    if-ne v5, v4, :cond_6

    .line 97
    .line 98
    goto :goto_4

    .line 99
    :cond_6
    iget-boolean v4, v9, Lh0/i;->s:Z

    .line 100
    .line 101
    iget-object v10, v9, Lh0/i;->o:Landroid/net/Uri;

    .line 102
    .line 103
    invoke-virtual {v1, v10}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    .line 104
    .line 105
    .line 106
    move-result v10

    .line 107
    or-int/2addr v4, v10

    .line 108
    iput-boolean v4, v9, Lh0/i;->s:Z

    .line 109
    .line 110
    cmp-long v4, v13, v11

    .line 111
    .line 112
    if-eqz v4, :cond_a

    .line 113
    .line 114
    iget-object v4, v9, Lh0/i;->q:Lq0/r;

    .line 115
    .line 116
    invoke-interface {v4, v5, v13, v14}, Lq0/r;->k(IJ)Z

    .line 117
    .line 118
    .line 119
    move-result v4

    .line 120
    if-eqz v4, :cond_8

    .line 121
    .line 122
    iget-object v4, v9, Lh0/i;->g:Li0/d;

    .line 123
    .line 124
    iget-object v4, v4, Li0/d;->j:Ljava/util/HashMap;

    .line 125
    .line 126
    invoke-virtual {v4, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 127
    .line 128
    .line 129
    move-result-object v4

    .line 130
    check-cast v4, Li0/c;

    .line 131
    .line 132
    if-eqz v4, :cond_7

    .line 133
    .line 134
    invoke-static {v4, v13, v14}, Li0/c;->a(Li0/c;J)Z

    .line 135
    .line 136
    .line 137
    move-result v4

    .line 138
    const/4 v5, 0x1

    .line 139
    xor-int/2addr v4, v5

    .line 140
    goto :goto_5

    .line 141
    :cond_7
    const/4 v5, 0x1

    .line 142
    const/4 v4, 0x0

    .line 143
    :goto_5
    if-eqz v4, :cond_9

    .line 144
    .line 145
    goto :goto_6

    .line 146
    :cond_8
    const/4 v5, 0x1

    .line 147
    :cond_9
    const/4 v4, 0x0

    .line 148
    goto :goto_7

    .line 149
    :cond_a
    const/4 v5, 0x1

    .line 150
    :goto_6
    const/4 v4, 0x1

    .line 151
    :goto_7
    if-eqz v4, :cond_b

    .line 152
    .line 153
    cmp-long v4, v13, v11

    .line 154
    .line 155
    if-eqz v4, :cond_b

    .line 156
    .line 157
    const/4 v4, 0x1

    .line 158
    goto :goto_8

    .line 159
    :cond_b
    const/4 v4, 0x0

    .line 160
    :goto_8
    and-int/2addr v7, v4

    .line 161
    add-int/lit8 v6, v6, 0x1

    .line 162
    .line 163
    goto/16 :goto_0

    .line 164
    .line 165
    :cond_c
    iget-object v1, v0, Lh0/k;->w:Ln0/x;

    .line 166
    .line 167
    invoke-interface {v1, v0}, Ln0/Z;->o(Ln0/a0;)V

    .line 168
    .line 169
    .line 170
    return v7
.end method

.method public final c()Ln0/f0;
    .locals 1

    .line 1
    iget-object v0, p0, Lh0/k;->y:Ln0/f0;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    return-object v0
.end method

.method public final d()V
    .locals 8

    .line 1
    iget-object v0, p0, Lh0/k;->z:[Lh0/q;

    .line 2
    .line 3
    array-length v1, v0

    .line 4
    const/4 v2, 0x0

    .line 5
    :goto_0
    if-ge v2, v1, :cond_4

    .line 6
    .line 7
    aget-object v3, v0, v2

    .line 8
    .line 9
    iget-object v4, v3, Lh0/q;->t:Ljava/util/ArrayList;

    .line 10
    .line 11
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    .line 12
    .line 13
    .line 14
    move-result v5

    .line 15
    if-eqz v5, :cond_0

    .line 16
    .line 17
    goto :goto_1

    .line 18
    :cond_0
    invoke-static {v4}, LG1/q;->i(Ljava/lang/Iterable;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v4

    .line 22
    check-cast v4, Lh0/j;

    .line 23
    .line 24
    iget-object v5, v3, Lh0/q;->j:Lh0/i;

    .line 25
    .line 26
    invoke-virtual {v5, v4}, Lh0/i;->b(Lh0/j;)I

    .line 27
    .line 28
    .line 29
    move-result v5

    .line 30
    const/4 v6, 0x1

    .line 31
    if-ne v5, v6, :cond_1

    .line 32
    .line 33
    iput-boolean v6, v4, Lh0/j;->K:Z

    .line 34
    .line 35
    goto :goto_1

    .line 36
    :cond_1
    if-nez v5, :cond_2

    .line 37
    .line 38
    iget-object v5, v3, Lh0/q;->x:Landroid/os/Handler;

    .line 39
    .line 40
    new-instance v6, LY/m;

    .line 41
    .line 42
    const/16 v7, 0x9

    .line 43
    .line 44
    invoke-direct {v6, v3, v7, v4}, LY/m;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 48
    .line 49
    .line 50
    goto :goto_1

    .line 51
    :cond_2
    const/4 v4, 0x2

    .line 52
    if-ne v5, v4, :cond_3

    .line 53
    .line 54
    iget-boolean v4, v3, Lh0/q;->Z:Z

    .line 55
    .line 56
    if-nez v4, :cond_3

    .line 57
    .line 58
    iget-object v3, v3, Lh0/q;->p:Lr0/n;

    .line 59
    .line 60
    invoke-virtual {v3}, Lr0/n;->b()Z

    .line 61
    .line 62
    .line 63
    move-result v4

    .line 64
    if-eqz v4, :cond_3

    .line 65
    .line 66
    invoke-virtual {v3}, Lr0/n;->a()V

    .line 67
    .line 68
    .line 69
    :cond_3
    :goto_1
    add-int/lit8 v2, v2, 0x1

    .line 70
    .line 71
    goto :goto_0

    .line 72
    :cond_4
    iget-object v0, p0, Lh0/k;->w:Ln0/x;

    .line 73
    .line 74
    invoke-interface {v0, p0}, Ln0/Z;->o(Ln0/a0;)V

    .line 75
    .line 76
    .line 77
    return-void
.end method

.method public final e(Ljava/lang/String;I[Landroid/net/Uri;[LV/o;LV/o;Ljava/util/List;Ljava/util/Map;J)Lh0/q;
    .locals 18

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    new-instance v11, Lh0/i;

    .line 4
    .line 5
    iget-object v7, v0, Lh0/k;->j:La0/z;

    .line 6
    .line 7
    iget-object v8, v0, Lh0/k;->q:Lh/M;

    .line 8
    .line 9
    iget-object v2, v0, Lh0/k;->g:Lh0/c;

    .line 10
    .line 11
    iget-object v3, v0, Lh0/k;->h:Li0/d;

    .line 12
    .line 13
    iget-object v6, v0, Lh0/k;->i:Lh/M;

    .line 14
    .line 15
    iget-object v10, v0, Lh0/k;->u:Le0/l;

    .line 16
    .line 17
    move-object v1, v11

    .line 18
    move-object/from16 v4, p3

    .line 19
    .line 20
    move-object/from16 v5, p4

    .line 21
    .line 22
    move-object/from16 v9, p6

    .line 23
    .line 24
    invoke-direct/range {v1 .. v10}, Lh0/i;-><init>(Lh0/c;Li0/d;[Landroid/net/Uri;[LV/o;Lh/M;La0/z;Lh/M;Ljava/util/List;Le0/l;)V

    .line 25
    .line 26
    .line 27
    new-instance v16, Lh0/q;

    .line 28
    .line 29
    iget-object v14, v0, Lh0/k;->n:Lg0/d;

    .line 30
    .line 31
    iget-object v4, v0, Lh0/k;->v:Lh/M;

    .line 32
    .line 33
    iget-object v12, v0, Lh0/k;->l:Lg0/d;

    .line 34
    .line 35
    iget-object v13, v0, Lh0/k;->m:Lf1/d;

    .line 36
    .line 37
    iget-object v7, v0, Lh0/k;->o:Lr0/e;

    .line 38
    .line 39
    iget-object v15, v0, Lh0/k;->k:Lg0/g;

    .line 40
    .line 41
    iget v10, v0, Lh0/k;->t:I

    .line 42
    .line 43
    move-object/from16 v1, v16

    .line 44
    .line 45
    move-object/from16 v2, p1

    .line 46
    .line 47
    move/from16 v3, p2

    .line 48
    .line 49
    move-object v5, v11

    .line 50
    move-object/from16 v6, p7

    .line 51
    .line 52
    move-wide/from16 v8, p8

    .line 53
    .line 54
    move/from16 v17, v10

    .line 55
    .line 56
    move-object/from16 v10, p5

    .line 57
    .line 58
    move-object v11, v15

    .line 59
    move/from16 v15, v17

    .line 60
    .line 61
    invoke-direct/range {v1 .. v15}, Lh0/q;-><init>(Ljava/lang/String;ILh/M;Lh0/i;Ljava/util/Map;Lr0/e;JLV/o;Lg0/g;Lg0/d;Lf1/d;Lg0/d;I)V

    .line 62
    .line 63
    .line 64
    return-object v16
.end method

.method public final f()J
    .locals 2

    .line 1
    iget-object v0, p0, Lh0/k;->C:Ln0/m;

    .line 2
    .line 3
    invoke-virtual {v0}, Ln0/m;->f()J

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    return-wide v0
.end method

.method public final g()V
    .locals 5

    .line 1
    iget-object v0, p0, Lh0/k;->z:[Lh0/q;

    .line 2
    .line 3
    array-length v1, v0

    .line 4
    const/4 v2, 0x0

    .line 5
    :goto_0
    if-ge v2, v1, :cond_2

    .line 6
    .line 7
    aget-object v3, v0, v2

    .line 8
    .line 9
    invoke-virtual {v3}, Lh0/q;->E()V

    .line 10
    .line 11
    .line 12
    iget-boolean v4, v3, Lh0/q;->Z:Z

    .line 13
    .line 14
    if-eqz v4, :cond_1

    .line 15
    .line 16
    iget-boolean v3, v3, Lh0/q;->J:Z

    .line 17
    .line 18
    if-eqz v3, :cond_0

    .line 19
    .line 20
    goto :goto_1

    .line 21
    :cond_0
    const-string v0, "Loading finished before preparation is complete."

    .line 22
    .line 23
    const/4 v1, 0x0

    .line 24
    invoke-static {v1, v0}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    throw v0

    .line 29
    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_2
    return-void
.end method

.method public final h(Ld0/L;)Z
    .locals 7

    .line 1
    iget-object v0, p0, Lh0/k;->y:Ln0/f0;

    .line 2
    .line 3
    if-nez v0, :cond_2

    .line 4
    .line 5
    iget-object p1, p0, Lh0/k;->z:[Lh0/q;

    .line 6
    .line 7
    array-length v0, p1

    .line 8
    const/4 v1, 0x0

    .line 9
    const/4 v2, 0x0

    .line 10
    :goto_0
    if-ge v2, v0, :cond_1

    .line 11
    .line 12
    aget-object v3, p1, v2

    .line 13
    .line 14
    iget-boolean v4, v3, Lh0/q;->J:Z

    .line 15
    .line 16
    if-nez v4, :cond_0

    .line 17
    .line 18
    new-instance v4, Ld0/K;

    .line 19
    .line 20
    invoke-direct {v4}, Ld0/K;-><init>()V

    .line 21
    .line 22
    .line 23
    iget-wide v5, v3, Lh0/q;->V:J

    .line 24
    .line 25
    iput-wide v5, v4, Ld0/K;->a:J

    .line 26
    .line 27
    new-instance v5, Ld0/L;

    .line 28
    .line 29
    invoke-direct {v5, v4}, Ld0/L;-><init>(Ld0/K;)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {v3, v5}, Lh0/q;->h(Ld0/L;)Z

    .line 33
    .line 34
    .line 35
    :cond_0
    add-int/lit8 v2, v2, 0x1

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_1
    return v1

    .line 39
    :cond_2
    iget-object v0, p0, Lh0/k;->C:Ln0/m;

    .line 40
    .line 41
    invoke-virtual {v0, p1}, Ln0/m;->h(Ld0/L;)Z

    .line 42
    .line 43
    .line 44
    move-result p1

    .line 45
    return p1
.end method

.method public final i(JLd0/h0;)J
    .locals 15

    .line 1
    move-object v0, p0

    .line 2
    iget-object v1, v0, Lh0/k;->A:[Lh0/q;

    .line 3
    .line 4
    array-length v2, v1

    .line 5
    const/4 v3, 0x0

    .line 6
    :goto_0
    if-ge v3, v2, :cond_4

    .line 7
    .line 8
    aget-object v4, v1, v3

    .line 9
    .line 10
    iget v5, v4, Lh0/q;->G:I

    .line 11
    .line 12
    const/4 v6, 0x2

    .line 13
    if-ne v5, v6, :cond_3

    .line 14
    .line 15
    iget-object v1, v4, Lh0/q;->j:Lh0/i;

    .line 16
    .line 17
    iget-object v2, v1, Lh0/i;->q:Lq0/r;

    .line 18
    .line 19
    invoke-interface {v2}, Lq0/r;->i()I

    .line 20
    .line 21
    .line 22
    move-result v2

    .line 23
    iget-object v3, v1, Lh0/i;->e:[Landroid/net/Uri;

    .line 24
    .line 25
    array-length v4, v3

    .line 26
    const/4 v5, 0x1

    .line 27
    iget-object v6, v1, Lh0/i;->g:Li0/d;

    .line 28
    .line 29
    if-ge v2, v4, :cond_0

    .line 30
    .line 31
    const/4 v4, -0x1

    .line 32
    if-eq v2, v4, :cond_0

    .line 33
    .line 34
    iget-object v1, v1, Lh0/i;->q:Lq0/r;

    .line 35
    .line 36
    invoke-interface {v1}, Lq0/r;->a()I

    .line 37
    .line 38
    .line 39
    move-result v1

    .line 40
    aget-object v1, v3, v1

    .line 41
    .line 42
    invoke-virtual {v6, v1, v5}, Li0/d;->a(Landroid/net/Uri;Z)Li0/j;

    .line 43
    .line 44
    .line 45
    move-result-object v1

    .line 46
    goto :goto_1

    .line 47
    :cond_0
    const/4 v1, 0x0

    .line 48
    :goto_1
    if-eqz v1, :cond_4

    .line 49
    .line 50
    iget-object v2, v1, Li0/j;->r:LG1/G;

    .line 51
    .line 52
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    .line 53
    .line 54
    .line 55
    move-result v3

    .line 56
    if-nez v3, :cond_4

    .line 57
    .line 58
    iget-boolean v3, v1, Li0/n;->c:Z

    .line 59
    .line 60
    if-nez v3, :cond_1

    .line 61
    .line 62
    goto :goto_3

    .line 63
    :cond_1
    iget-wide v3, v6, Li0/d;->t:J

    .line 64
    .line 65
    iget-wide v6, v1, Li0/j;->h:J

    .line 66
    .line 67
    sub-long/2addr v6, v3

    .line 68
    sub-long v9, p1, v6

    .line 69
    .line 70
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 71
    .line 72
    .line 73
    move-result-object v1

    .line 74
    invoke-static {v2, v1, v5}, LY/x;->c(LG1/G;Ljava/lang/Long;Z)I

    .line 75
    .line 76
    .line 77
    move-result v1

    .line 78
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    move-result-object v3

    .line 82
    check-cast v3, Li0/g;

    .line 83
    .line 84
    iget-wide v11, v3, Li0/h;->k:J

    .line 85
    .line 86
    invoke-interface {v2}, Ljava/util/List;->size()I

    .line 87
    .line 88
    .line 89
    move-result v3

    .line 90
    sub-int/2addr v3, v5

    .line 91
    if-eq v1, v3, :cond_2

    .line 92
    .line 93
    add-int/2addr v1, v5

    .line 94
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    move-result-object v1

    .line 98
    check-cast v1, Li0/g;

    .line 99
    .line 100
    iget-wide v1, v1, Li0/h;->k:J

    .line 101
    .line 102
    move-wide v13, v1

    .line 103
    goto :goto_2

    .line 104
    :cond_2
    move-wide v13, v11

    .line 105
    :goto_2
    move-object/from16 v8, p3

    .line 106
    .line 107
    invoke-virtual/range {v8 .. v14}, Ld0/h0;->a(JJJ)J

    .line 108
    .line 109
    .line 110
    move-result-wide v1

    .line 111
    add-long/2addr v1, v6

    .line 112
    goto :goto_4

    .line 113
    :cond_3
    add-int/lit8 v3, v3, 0x1

    .line 114
    .line 115
    goto :goto_0

    .line 116
    :cond_4
    :goto_3
    move-wide/from16 v1, p1

    .line 117
    .line 118
    :goto_4
    return-wide v1
.end method

.method public final k(J)J
    .locals 4

    .line 1
    iget-object v0, p0, Lh0/k;->A:[Lh0/q;

    .line 2
    .line 3
    array-length v1, v0

    .line 4
    if-lez v1, :cond_1

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    aget-object v0, v0, v1

    .line 8
    .line 9
    invoke-virtual {v0, p1, p2, v1}, Lh0/q;->H(JZ)Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    const/4 v1, 0x1

    .line 14
    :goto_0
    iget-object v2, p0, Lh0/k;->A:[Lh0/q;

    .line 15
    .line 16
    array-length v3, v2

    .line 17
    if-ge v1, v3, :cond_0

    .line 18
    .line 19
    aget-object v2, v2, v1

    .line 20
    .line 21
    invoke-virtual {v2, p1, p2, v0}, Lh0/q;->H(JZ)Z

    .line 22
    .line 23
    .line 24
    add-int/lit8 v1, v1, 0x1

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_0
    if-eqz v0, :cond_1

    .line 28
    .line 29
    iget-object v0, p0, Lh0/k;->q:Lh/M;

    .line 30
    .line 31
    iget-object v0, v0, Lh/M;->g:Ljava/lang/Object;

    .line 32
    .line 33
    check-cast v0, Landroid/util/SparseArray;

    .line 34
    .line 35
    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 36
    .line 37
    .line 38
    :cond_1
    return-wide p1
.end method

.method public final l(J)V
    .locals 9

    .line 1
    iget-object v0, p0, Lh0/k;->A:[Lh0/q;

    .line 2
    .line 3
    array-length v1, v0

    .line 4
    const/4 v2, 0x0

    .line 5
    const/4 v3, 0x0

    .line 6
    :goto_0
    if-ge v3, v1, :cond_2

    .line 7
    .line 8
    aget-object v4, v0, v3

    .line 9
    .line 10
    iget-boolean v5, v4, Lh0/q;->I:Z

    .line 11
    .line 12
    if-eqz v5, :cond_1

    .line 13
    .line 14
    invoke-virtual {v4}, Lh0/q;->C()Z

    .line 15
    .line 16
    .line 17
    move-result v5

    .line 18
    if-eqz v5, :cond_0

    .line 19
    .line 20
    goto :goto_2

    .line 21
    :cond_0
    iget-object v5, v4, Lh0/q;->B:[Lh0/p;

    .line 22
    .line 23
    array-length v5, v5

    .line 24
    const/4 v6, 0x0

    .line 25
    :goto_1
    if-ge v6, v5, :cond_1

    .line 26
    .line 27
    iget-object v7, v4, Lh0/q;->B:[Lh0/p;

    .line 28
    .line 29
    aget-object v7, v7, v6

    .line 30
    .line 31
    iget-object v8, v4, Lh0/q;->T:[Z

    .line 32
    .line 33
    aget-boolean v8, v8, v6

    .line 34
    .line 35
    invoke-virtual {v7, p1, p2, v8}, Ln0/X;->i(JZ)V

    .line 36
    .line 37
    .line 38
    add-int/lit8 v6, v6, 0x1

    .line 39
    .line 40
    goto :goto_1

    .line 41
    :cond_1
    :goto_2
    add-int/lit8 v3, v3, 0x1

    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_2
    return-void
.end method

.method public final m([Lq0/r;[Z[Ln0/Y;[ZJ)J
    .locals 37

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p3

    .line 6
    .line 7
    move-wide/from16 v12, p5

    .line 8
    .line 9
    const/4 v14, 0x1

    .line 10
    array-length v3, v1

    .line 11
    new-array v15, v3, [I

    .line 12
    .line 13
    array-length v3, v1

    .line 14
    new-array v11, v3, [I

    .line 15
    .line 16
    const/4 v3, 0x0

    .line 17
    :goto_0
    array-length v4, v1

    .line 18
    iget-object v8, v0, Lh0/k;->p:Ljava/util/IdentityHashMap;

    .line 19
    .line 20
    const/4 v9, -0x1

    .line 21
    if-ge v3, v4, :cond_3

    .line 22
    .line 23
    aget-object v4, v2, v3

    .line 24
    .line 25
    if-nez v4, :cond_0

    .line 26
    .line 27
    const/4 v4, -0x1

    .line 28
    goto :goto_1

    .line 29
    :cond_0
    invoke-virtual {v8, v4}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object v4

    .line 33
    check-cast v4, Ljava/lang/Integer;

    .line 34
    .line 35
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 36
    .line 37
    .line 38
    move-result v4

    .line 39
    :goto_1
    aput v4, v15, v3

    .line 40
    .line 41
    aput v9, v11, v3

    .line 42
    .line 43
    aget-object v4, v1, v3

    .line 44
    .line 45
    if-eqz v4, :cond_2

    .line 46
    .line 47
    invoke-interface {v4}, Lq0/r;->c()LV/U;

    .line 48
    .line 49
    .line 50
    move-result-object v4

    .line 51
    const/4 v5, 0x0

    .line 52
    :goto_2
    iget-object v6, v0, Lh0/k;->z:[Lh0/q;

    .line 53
    .line 54
    array-length v7, v6

    .line 55
    if-ge v5, v7, :cond_2

    .line 56
    .line 57
    aget-object v6, v6, v5

    .line 58
    .line 59
    invoke-virtual {v6}, Lh0/q;->u()V

    .line 60
    .line 61
    .line 62
    iget-object v6, v6, Lh0/q;->O:Ln0/f0;

    .line 63
    .line 64
    invoke-virtual {v6, v4}, Ln0/f0;->b(LV/U;)I

    .line 65
    .line 66
    .line 67
    move-result v6

    .line 68
    if-eq v6, v9, :cond_1

    .line 69
    .line 70
    aput v5, v11, v3

    .line 71
    .line 72
    goto :goto_3

    .line 73
    :cond_1
    add-int/2addr v5, v14

    .line 74
    goto :goto_2

    .line 75
    :cond_2
    :goto_3
    add-int/2addr v3, v14

    .line 76
    goto :goto_0

    .line 77
    :cond_3
    invoke-virtual {v8}, Ljava/util/IdentityHashMap;->clear()V

    .line 78
    .line 79
    .line 80
    array-length v6, v1

    .line 81
    new-array v7, v6, [Ln0/Y;

    .line 82
    .line 83
    array-length v4, v1

    .line 84
    new-array v5, v4, [Ln0/Y;

    .line 85
    .line 86
    array-length v3, v1

    .line 87
    move-object/from16 v16, v8

    .line 88
    .line 89
    new-array v8, v3, [Lq0/r;

    .line 90
    .line 91
    iget-object v10, v0, Lh0/k;->z:[Lh0/q;

    .line 92
    .line 93
    array-length v10, v10

    .line 94
    new-array v10, v10, [Lh0/q;

    .line 95
    .line 96
    const/4 v9, 0x0

    .line 97
    const/16 v19, 0x0

    .line 98
    .line 99
    const/16 v20, 0x0

    .line 100
    .line 101
    :goto_4
    iget-object v14, v0, Lh0/k;->z:[Lh0/q;

    .line 102
    .line 103
    array-length v14, v14

    .line 104
    if-ge v9, v14, :cond_2d

    .line 105
    .line 106
    move/from16 v22, v4

    .line 107
    .line 108
    const/4 v14, 0x0

    .line 109
    :goto_5
    array-length v4, v1

    .line 110
    move/from16 v23, v6

    .line 111
    .line 112
    if-ge v14, v4, :cond_6

    .line 113
    .line 114
    aget v4, v15, v14

    .line 115
    .line 116
    if-ne v4, v9, :cond_4

    .line 117
    .line 118
    aget-object v4, v2, v14

    .line 119
    .line 120
    goto :goto_6

    .line 121
    :cond_4
    const/4 v4, 0x0

    .line 122
    :goto_6
    aput-object v4, v5, v14

    .line 123
    .line 124
    aget v4, v11, v14

    .line 125
    .line 126
    if-ne v4, v9, :cond_5

    .line 127
    .line 128
    aget-object v6, v1, v14

    .line 129
    .line 130
    goto :goto_7

    .line 131
    :cond_5
    const/4 v6, 0x0

    .line 132
    :goto_7
    aput-object v6, v8, v14

    .line 133
    .line 134
    const/4 v4, 0x1

    .line 135
    add-int/2addr v14, v4

    .line 136
    move/from16 v6, v23

    .line 137
    .line 138
    goto :goto_5

    .line 139
    :cond_6
    iget-object v4, v0, Lh0/k;->z:[Lh0/q;

    .line 140
    .line 141
    aget-object v14, v4, v9

    .line 142
    .line 143
    invoke-virtual {v14}, Lh0/q;->u()V

    .line 144
    .line 145
    .line 146
    iget v4, v14, Lh0/q;->K:I

    .line 147
    .line 148
    const/4 v6, 0x0

    .line 149
    :goto_8
    if-ge v6, v3, :cond_b

    .line 150
    .line 151
    aget-object v25, v5, v6

    .line 152
    .line 153
    move-object/from16 v26, v7

    .line 154
    .line 155
    move-object/from16 v7, v25

    .line 156
    .line 157
    check-cast v7, Lh0/m;

    .line 158
    .line 159
    if-eqz v7, :cond_a

    .line 160
    .line 161
    aget-object v25, v8, v6

    .line 162
    .line 163
    if-eqz v25, :cond_7

    .line 164
    .line 165
    aget-boolean v25, p2, v6

    .line 166
    .line 167
    if-nez v25, :cond_8

    .line 168
    .line 169
    :cond_7
    move/from16 v25, v9

    .line 170
    .line 171
    goto :goto_9

    .line 172
    :cond_8
    move/from16 v25, v9

    .line 173
    .line 174
    move-object/from16 v27, v10

    .line 175
    .line 176
    move-object/from16 v28, v11

    .line 177
    .line 178
    const/4 v7, 0x1

    .line 179
    const/4 v9, -0x1

    .line 180
    goto :goto_d

    .line 181
    :goto_9
    iget v9, v14, Lh0/q;->K:I

    .line 182
    .line 183
    const/16 v21, 0x1

    .line 184
    .line 185
    add-int/lit8 v9, v9, -0x1

    .line 186
    .line 187
    iput v9, v14, Lh0/q;->K:I

    .line 188
    .line 189
    iget v9, v7, Lh0/m;->i:I

    .line 190
    .line 191
    move-object/from16 v27, v10

    .line 192
    .line 193
    const/4 v10, -0x1

    .line 194
    if-eq v9, v10, :cond_9

    .line 195
    .line 196
    iget-object v9, v7, Lh0/m;->h:Lh0/q;

    .line 197
    .line 198
    invoke-virtual {v9}, Lh0/q;->u()V

    .line 199
    .line 200
    .line 201
    iget-object v10, v9, Lh0/q;->Q:[I

    .line 202
    .line 203
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 204
    .line 205
    .line 206
    iget-object v10, v9, Lh0/q;->Q:[I

    .line 207
    .line 208
    move-object/from16 v28, v11

    .line 209
    .line 210
    iget v11, v7, Lh0/m;->g:I

    .line 211
    .line 212
    aget v10, v10, v11

    .line 213
    .line 214
    iget-object v11, v9, Lh0/q;->T:[Z

    .line 215
    .line 216
    aget-boolean v11, v11, v10

    .line 217
    .line 218
    invoke-static {v11}, LY/l;->i(Z)V

    .line 219
    .line 220
    .line 221
    iget-object v9, v9, Lh0/q;->T:[Z

    .line 222
    .line 223
    const/4 v11, 0x0

    .line 224
    aput-boolean v11, v9, v10

    .line 225
    .line 226
    const/4 v9, -0x1

    .line 227
    iput v9, v7, Lh0/m;->i:I

    .line 228
    .line 229
    :goto_a
    const/4 v7, 0x0

    .line 230
    goto :goto_b

    .line 231
    :cond_9
    move-object/from16 v28, v11

    .line 232
    .line 233
    const/4 v9, -0x1

    .line 234
    goto :goto_a

    .line 235
    :goto_b
    aput-object v7, v5, v6

    .line 236
    .line 237
    :goto_c
    const/4 v7, 0x1

    .line 238
    goto :goto_d

    .line 239
    :cond_a
    move/from16 v25, v9

    .line 240
    .line 241
    move-object/from16 v27, v10

    .line 242
    .line 243
    move-object/from16 v28, v11

    .line 244
    .line 245
    const/4 v9, -0x1

    .line 246
    goto :goto_c

    .line 247
    :goto_d
    add-int/2addr v6, v7

    .line 248
    move/from16 v9, v25

    .line 249
    .line 250
    move-object/from16 v7, v26

    .line 251
    .line 252
    move-object/from16 v10, v27

    .line 253
    .line 254
    move-object/from16 v11, v28

    .line 255
    .line 256
    goto :goto_8

    .line 257
    :cond_b
    move-object/from16 v26, v7

    .line 258
    .line 259
    move/from16 v25, v9

    .line 260
    .line 261
    move-object/from16 v27, v10

    .line 262
    .line 263
    move-object/from16 v28, v11

    .line 264
    .line 265
    const/4 v9, -0x1

    .line 266
    if-nez v20, :cond_e

    .line 267
    .line 268
    iget-boolean v6, v14, Lh0/q;->Y:Z

    .line 269
    .line 270
    if-eqz v6, :cond_c

    .line 271
    .line 272
    if-nez v4, :cond_d

    .line 273
    .line 274
    goto :goto_e

    .line 275
    :cond_c
    iget-wide v6, v14, Lh0/q;->V:J

    .line 276
    .line 277
    cmp-long v4, v12, v6

    .line 278
    .line 279
    if-eqz v4, :cond_d

    .line 280
    .line 281
    goto :goto_e

    .line 282
    :cond_d
    const/4 v4, 0x0

    .line 283
    goto :goto_f

    .line 284
    :cond_e
    :goto_e
    const/4 v4, 0x1

    .line 285
    :goto_f
    iget-object v11, v14, Lh0/q;->j:Lh0/i;

    .line 286
    .line 287
    iget-object v6, v11, Lh0/i;->q:Lq0/r;

    .line 288
    .line 289
    move/from16 v18, v4

    .line 290
    .line 291
    move-object v10, v6

    .line 292
    const/4 v4, 0x0

    .line 293
    :goto_10
    iget-object v7, v11, Lh0/i;->g:Li0/d;

    .line 294
    .line 295
    iget-object v9, v11, Lh0/i;->e:[Landroid/net/Uri;

    .line 296
    .line 297
    if-ge v4, v3, :cond_15

    .line 298
    .line 299
    move/from16 v30, v3

    .line 300
    .line 301
    aget-object v3, v8, v4

    .line 302
    .line 303
    if-nez v3, :cond_10

    .line 304
    .line 305
    move-object/from16 v31, v8

    .line 306
    .line 307
    :cond_f
    const/4 v7, 0x1

    .line 308
    goto :goto_12

    .line 309
    :cond_10
    move-object/from16 v31, v8

    .line 310
    .line 311
    iget-object v8, v14, Lh0/q;->O:Ln0/f0;

    .line 312
    .line 313
    invoke-interface {v3}, Lq0/r;->c()LV/U;

    .line 314
    .line 315
    .line 316
    move-result-object v2

    .line 317
    invoke-virtual {v8, v2}, Ln0/f0;->b(LV/U;)I

    .line 318
    .line 319
    .line 320
    move-result v2

    .line 321
    iget v8, v14, Lh0/q;->R:I

    .line 322
    .line 323
    if-ne v2, v8, :cond_12

    .line 324
    .line 325
    iget-object v8, v11, Lh0/i;->q:Lq0/r;

    .line 326
    .line 327
    invoke-interface {v8}, Lq0/r;->a()I

    .line 328
    .line 329
    .line 330
    move-result v8

    .line 331
    aget-object v8, v9, v8

    .line 332
    .line 333
    iget-object v7, v7, Li0/d;->j:Ljava/util/HashMap;

    .line 334
    .line 335
    invoke-virtual {v7, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 336
    .line 337
    .line 338
    move-result-object v7

    .line 339
    check-cast v7, Li0/c;

    .line 340
    .line 341
    if-eqz v7, :cond_11

    .line 342
    .line 343
    const/4 v8, 0x0

    .line 344
    iput-boolean v8, v7, Li0/c;->q:Z

    .line 345
    .line 346
    :cond_11
    iput-object v3, v11, Lh0/i;->q:Lq0/r;

    .line 347
    .line 348
    move-object v10, v3

    .line 349
    :cond_12
    aget-object v3, v5, v4

    .line 350
    .line 351
    if-nez v3, :cond_f

    .line 352
    .line 353
    iget v3, v14, Lh0/q;->K:I

    .line 354
    .line 355
    const/4 v7, 0x1

    .line 356
    add-int/2addr v3, v7

    .line 357
    iput v3, v14, Lh0/q;->K:I

    .line 358
    .line 359
    new-instance v3, Lh0/m;

    .line 360
    .line 361
    invoke-direct {v3, v14, v2}, Lh0/m;-><init>(Lh0/q;I)V

    .line 362
    .line 363
    .line 364
    aput-object v3, v5, v4

    .line 365
    .line 366
    aput-boolean v7, p4, v4

    .line 367
    .line 368
    iget-object v8, v14, Lh0/q;->Q:[I

    .line 369
    .line 370
    if-eqz v8, :cond_14

    .line 371
    .line 372
    invoke-virtual {v3}, Lh0/m;->a()V

    .line 373
    .line 374
    .line 375
    if-nez v18, :cond_14

    .line 376
    .line 377
    iget-object v3, v14, Lh0/q;->B:[Lh0/p;

    .line 378
    .line 379
    iget-object v8, v14, Lh0/q;->Q:[I

    .line 380
    .line 381
    aget v2, v8, v2

    .line 382
    .line 383
    aget-object v2, v3, v2

    .line 384
    .line 385
    invoke-virtual {v2}, Ln0/X;->q()I

    .line 386
    .line 387
    .line 388
    move-result v3

    .line 389
    if-eqz v3, :cond_13

    .line 390
    .line 391
    invoke-virtual {v2, v12, v13, v7}, Ln0/X;->D(JZ)Z

    .line 392
    .line 393
    .line 394
    move-result v2

    .line 395
    if-nez v2, :cond_13

    .line 396
    .line 397
    const/16 v21, 0x1

    .line 398
    .line 399
    goto :goto_11

    .line 400
    :cond_13
    const/16 v21, 0x0

    .line 401
    .line 402
    :goto_11
    move/from16 v18, v21

    .line 403
    .line 404
    :cond_14
    :goto_12
    add-int/2addr v4, v7

    .line 405
    move-object/from16 v2, p3

    .line 406
    .line 407
    move/from16 v3, v30

    .line 408
    .line 409
    move-object/from16 v8, v31

    .line 410
    .line 411
    const/4 v9, -0x1

    .line 412
    goto :goto_10

    .line 413
    :cond_15
    move/from16 v30, v3

    .line 414
    .line 415
    move-object/from16 v31, v8

    .line 416
    .line 417
    iget v2, v14, Lh0/q;->K:I

    .line 418
    .line 419
    iget-object v3, v14, Lh0/q;->t:Ljava/util/ArrayList;

    .line 420
    .line 421
    if-nez v2, :cond_19

    .line 422
    .line 423
    iget-object v2, v11, Lh0/i;->q:Lq0/r;

    .line 424
    .line 425
    invoke-interface {v2}, Lq0/r;->a()I

    .line 426
    .line 427
    .line 428
    move-result v2

    .line 429
    aget-object v2, v9, v2

    .line 430
    .line 431
    iget-object v4, v7, Li0/d;->j:Ljava/util/HashMap;

    .line 432
    .line 433
    invoke-virtual {v4, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 434
    .line 435
    .line 436
    move-result-object v2

    .line 437
    check-cast v2, Li0/c;

    .line 438
    .line 439
    const/4 v8, 0x0

    .line 440
    if-eqz v2, :cond_16

    .line 441
    .line 442
    iput-boolean v8, v2, Li0/c;->q:Z

    .line 443
    .line 444
    :cond_16
    const/4 v2, 0x0

    .line 445
    iput-object v2, v11, Lh0/i;->n:Ln0/b;

    .line 446
    .line 447
    iput-object v2, v14, Lh0/q;->M:LV/o;

    .line 448
    .line 449
    const/4 v2, 0x1

    .line 450
    iput-boolean v2, v14, Lh0/q;->X:Z

    .line 451
    .line 452
    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    .line 453
    .line 454
    .line 455
    iget-object v2, v14, Lh0/q;->p:Lr0/n;

    .line 456
    .line 457
    invoke-virtual {v2}, Lr0/n;->b()Z

    .line 458
    .line 459
    .line 460
    move-result v3

    .line 461
    if-eqz v3, :cond_18

    .line 462
    .line 463
    iget-boolean v3, v14, Lh0/q;->I:Z

    .line 464
    .line 465
    if-eqz v3, :cond_17

    .line 466
    .line 467
    iget-object v3, v14, Lh0/q;->B:[Lh0/p;

    .line 468
    .line 469
    array-length v4, v3

    .line 470
    const/4 v6, 0x0

    .line 471
    :goto_13
    if-ge v6, v4, :cond_17

    .line 472
    .line 473
    aget-object v7, v3, v6

    .line 474
    .line 475
    invoke-virtual {v7}, Ln0/X;->j()V

    .line 476
    .line 477
    .line 478
    const/4 v7, 0x1

    .line 479
    add-int/2addr v6, v7

    .line 480
    goto :goto_13

    .line 481
    :cond_17
    invoke-virtual {v2}, Lr0/n;->a()V

    .line 482
    .line 483
    .line 484
    goto :goto_14

    .line 485
    :cond_18
    invoke-virtual {v14}, Lh0/q;->G()V

    .line 486
    .line 487
    .line 488
    :goto_14
    move-object v0, v11

    .line 489
    move-object/from16 v29, v16

    .line 490
    .line 491
    move/from16 v3, v22

    .line 492
    .line 493
    move/from16 v35, v23

    .line 494
    .line 495
    move-object/from16 v36, v27

    .line 496
    .line 497
    move-object/from16 v27, v28

    .line 498
    .line 499
    move/from16 v24, v30

    .line 500
    .line 501
    move-object/from16 v22, v5

    .line 502
    .line 503
    move-object/from16 v23, v15

    .line 504
    .line 505
    move/from16 v15, v25

    .line 506
    .line 507
    move-object/from16 v28, v26

    .line 508
    .line 509
    move-object/from16 v26, v31

    .line 510
    .line 511
    const/16 v25, -0x1

    .line 512
    .line 513
    goto/16 :goto_1a

    .line 514
    .line 515
    :cond_19
    const/4 v8, 0x0

    .line 516
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    .line 517
    .line 518
    .line 519
    move-result v2

    .line 520
    if-nez v2, :cond_1d

    .line 521
    .line 522
    sget v2, LY/x;->a:I

    .line 523
    .line 524
    invoke-static {v10, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 525
    .line 526
    .line 527
    move-result v2

    .line 528
    if-nez v2, :cond_1d

    .line 529
    .line 530
    iget-boolean v2, v14, Lh0/q;->Y:Z

    .line 531
    .line 532
    if-nez v2, :cond_1c

    .line 533
    .line 534
    const-wide/16 v2, 0x0

    .line 535
    .line 536
    cmp-long v4, v12, v2

    .line 537
    .line 538
    if-gez v4, :cond_1a

    .line 539
    .line 540
    neg-long v2, v12

    .line 541
    :cond_1a
    move-wide v6, v2

    .line 542
    invoke-virtual {v14}, Lh0/q;->A()Lh0/j;

    .line 543
    .line 544
    .line 545
    move-result-object v2

    .line 546
    invoke-virtual {v11, v2, v12, v13}, Lh0/i;->a(Lh0/j;J)[Lo0/c;

    .line 547
    .line 548
    .line 549
    move-result-object v17

    .line 550
    const-wide v32, -0x7fffffffffffffffL    # -4.9E-324

    .line 551
    .line 552
    .line 553
    .line 554
    .line 555
    iget-object v9, v14, Lh0/q;->u:Ljava/util/List;

    .line 556
    .line 557
    move/from16 v24, v30

    .line 558
    .line 559
    move-object v3, v10

    .line 560
    move/from16 v34, v22

    .line 561
    .line 562
    move-object/from16 v22, v5

    .line 563
    .line 564
    move-wide/from16 v4, p5

    .line 565
    .line 566
    move/from16 v35, v23

    .line 567
    .line 568
    move-object/from16 v0, v26

    .line 569
    .line 570
    move-object/from16 v30, v9

    .line 571
    .line 572
    move-object/from16 v23, v15

    .line 573
    .line 574
    move-object/from16 v29, v16

    .line 575
    .line 576
    move/from16 v15, v25

    .line 577
    .line 578
    move-object/from16 v26, v31

    .line 579
    .line 580
    const/16 v16, 0x0

    .line 581
    .line 582
    const/16 v25, -0x1

    .line 583
    .line 584
    move-wide/from16 v8, v32

    .line 585
    .line 586
    move-object/from16 v16, v10

    .line 587
    .line 588
    move-object/from16 v36, v27

    .line 589
    .line 590
    move-object/from16 v10, v30

    .line 591
    .line 592
    move-object/from16 v27, v28

    .line 593
    .line 594
    move-object/from16 v28, v0

    .line 595
    .line 596
    move-object v0, v11

    .line 597
    move-object/from16 v11, v17

    .line 598
    .line 599
    invoke-interface/range {v3 .. v11}, Lq0/r;->h(JJJLjava/util/List;[Lo0/c;)V

    .line 600
    .line 601
    .line 602
    iget-object v2, v2, Lo0/a;->d:LV/o;

    .line 603
    .line 604
    iget-object v3, v0, Lh0/i;->h:LV/U;

    .line 605
    .line 606
    invoke-virtual {v3, v2}, LV/U;->a(LV/o;)I

    .line 607
    .line 608
    .line 609
    move-result v2

    .line 610
    invoke-interface/range {v16 .. v16}, Lq0/r;->a()I

    .line 611
    .line 612
    .line 613
    move-result v3

    .line 614
    if-eq v3, v2, :cond_1b

    .line 615
    .line 616
    :goto_15
    const/4 v2, 0x1

    .line 617
    goto :goto_16

    .line 618
    :cond_1b
    const/4 v2, 0x1

    .line 619
    goto :goto_17

    .line 620
    :cond_1c
    move-object v0, v11

    .line 621
    move-object/from16 v29, v16

    .line 622
    .line 623
    move/from16 v34, v22

    .line 624
    .line 625
    move/from16 v35, v23

    .line 626
    .line 627
    move-object/from16 v36, v27

    .line 628
    .line 629
    move-object/from16 v27, v28

    .line 630
    .line 631
    move/from16 v24, v30

    .line 632
    .line 633
    move-object/from16 v22, v5

    .line 634
    .line 635
    move-object/from16 v23, v15

    .line 636
    .line 637
    move/from16 v15, v25

    .line 638
    .line 639
    move-object/from16 v28, v26

    .line 640
    .line 641
    move-object/from16 v26, v31

    .line 642
    .line 643
    const/16 v25, -0x1

    .line 644
    .line 645
    goto :goto_15

    .line 646
    :goto_16
    iput-boolean v2, v14, Lh0/q;->X:Z

    .line 647
    .line 648
    const/4 v3, 0x1

    .line 649
    const/16 v18, 0x1

    .line 650
    .line 651
    goto :goto_18

    .line 652
    :cond_1d
    move-object v0, v11

    .line 653
    move-object/from16 v29, v16

    .line 654
    .line 655
    move/from16 v34, v22

    .line 656
    .line 657
    move/from16 v35, v23

    .line 658
    .line 659
    move-object/from16 v36, v27

    .line 660
    .line 661
    move-object/from16 v27, v28

    .line 662
    .line 663
    move/from16 v24, v30

    .line 664
    .line 665
    const/4 v2, 0x1

    .line 666
    move-object/from16 v22, v5

    .line 667
    .line 668
    move-object/from16 v23, v15

    .line 669
    .line 670
    move/from16 v15, v25

    .line 671
    .line 672
    move-object/from16 v28, v26

    .line 673
    .line 674
    move-object/from16 v26, v31

    .line 675
    .line 676
    const/16 v25, -0x1

    .line 677
    .line 678
    :goto_17
    move/from16 v3, v20

    .line 679
    .line 680
    :goto_18
    if-eqz v18, :cond_1f

    .line 681
    .line 682
    invoke-virtual {v14, v12, v13, v3}, Lh0/q;->H(JZ)Z

    .line 683
    .line 684
    .line 685
    move/from16 v3, v34

    .line 686
    .line 687
    const/4 v10, 0x0

    .line 688
    :goto_19
    if-ge v10, v3, :cond_20

    .line 689
    .line 690
    aget-object v4, v22, v10

    .line 691
    .line 692
    if-eqz v4, :cond_1e

    .line 693
    .line 694
    aput-boolean v2, p4, v10

    .line 695
    .line 696
    :cond_1e
    add-int/2addr v10, v2

    .line 697
    goto :goto_19

    .line 698
    :cond_1f
    move/from16 v3, v34

    .line 699
    .line 700
    :cond_20
    :goto_1a
    iget-object v2, v14, Lh0/q;->y:Ljava/util/ArrayList;

    .line 701
    .line 702
    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 703
    .line 704
    .line 705
    const/4 v10, 0x0

    .line 706
    :goto_1b
    if-ge v10, v3, :cond_22

    .line 707
    .line 708
    aget-object v4, v22, v10

    .line 709
    .line 710
    if-eqz v4, :cond_21

    .line 711
    .line 712
    check-cast v4, Lh0/m;

    .line 713
    .line 714
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 715
    .line 716
    .line 717
    :cond_21
    const/4 v4, 0x1

    .line 718
    add-int/2addr v10, v4

    .line 719
    goto :goto_1b

    .line 720
    :cond_22
    const/4 v4, 0x1

    .line 721
    iput-boolean v4, v14, Lh0/q;->Y:Z

    .line 722
    .line 723
    const/4 v2, 0x0

    .line 724
    const/4 v10, 0x0

    .line 725
    :goto_1c
    array-length v4, v1

    .line 726
    if-ge v10, v4, :cond_26

    .line 727
    .line 728
    aget-object v4, v22, v10

    .line 729
    .line 730
    aget v5, v27, v10

    .line 731
    .line 732
    if-ne v5, v15, :cond_24

    .line 733
    .line 734
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 735
    .line 736
    .line 737
    aput-object v4, v28, v10

    .line 738
    .line 739
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 740
    .line 741
    .line 742
    move-result-object v2

    .line 743
    move-object/from16 v5, v29

    .line 744
    .line 745
    invoke-virtual {v5, v4, v2}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 746
    .line 747
    .line 748
    const/4 v2, 0x1

    .line 749
    :cond_23
    :goto_1d
    const/4 v4, 0x1

    .line 750
    goto :goto_1f

    .line 751
    :cond_24
    move-object/from16 v5, v29

    .line 752
    .line 753
    aget v6, v23, v10

    .line 754
    .line 755
    if-ne v6, v15, :cond_23

    .line 756
    .line 757
    if-nez v4, :cond_25

    .line 758
    .line 759
    const/4 v4, 0x1

    .line 760
    goto :goto_1e

    .line 761
    :cond_25
    const/4 v4, 0x0

    .line 762
    :goto_1e
    invoke-static {v4}, LY/l;->i(Z)V

    .line 763
    .line 764
    .line 765
    goto :goto_1d

    .line 766
    :goto_1f
    add-int/2addr v10, v4

    .line 767
    move-object/from16 v29, v5

    .line 768
    .line 769
    goto :goto_1c

    .line 770
    :cond_26
    move-object/from16 v5, v29

    .line 771
    .line 772
    const/4 v4, 0x1

    .line 773
    if-eqz v2, :cond_2c

    .line 774
    .line 775
    move/from16 v6, v19

    .line 776
    .line 777
    move-object/from16 v2, v36

    .line 778
    .line 779
    aput-object v14, v2, v6

    .line 780
    .line 781
    add-int/lit8 v19, v6, 0x1

    .line 782
    .line 783
    if-nez v6, :cond_29

    .line 784
    .line 785
    iput-boolean v4, v0, Lh0/i;->l:Z

    .line 786
    .line 787
    if-nez v18, :cond_27

    .line 788
    .line 789
    move-object/from16 v4, p0

    .line 790
    .line 791
    move-object/from16 v7, v28

    .line 792
    .line 793
    iget-object v0, v4, Lh0/k;->A:[Lh0/q;

    .line 794
    .line 795
    array-length v6, v0

    .line 796
    const/4 v8, 0x0

    .line 797
    if-eqz v6, :cond_28

    .line 798
    .line 799
    aget-object v0, v0, v8

    .line 800
    .line 801
    if-eq v14, v0, :cond_2b

    .line 802
    .line 803
    goto :goto_20

    .line 804
    :cond_27
    const/4 v8, 0x0

    .line 805
    move-object/from16 v4, p0

    .line 806
    .line 807
    move-object/from16 v7, v28

    .line 808
    .line 809
    :cond_28
    :goto_20
    iget-object v0, v4, Lh0/k;->q:Lh/M;

    .line 810
    .line 811
    iget-object v0, v0, Lh/M;->g:Ljava/lang/Object;

    .line 812
    .line 813
    check-cast v0, Landroid/util/SparseArray;

    .line 814
    .line 815
    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 816
    .line 817
    .line 818
    const/4 v0, 0x1

    .line 819
    const/16 v20, 0x1

    .line 820
    .line 821
    goto :goto_23

    .line 822
    :cond_29
    const/4 v8, 0x0

    .line 823
    move-object/from16 v4, p0

    .line 824
    .line 825
    move-object/from16 v7, v28

    .line 826
    .line 827
    iget v6, v4, Lh0/k;->B:I

    .line 828
    .line 829
    if-ge v15, v6, :cond_2a

    .line 830
    .line 831
    const/4 v10, 0x1

    .line 832
    goto :goto_21

    .line 833
    :cond_2a
    const/4 v10, 0x0

    .line 834
    :goto_21
    iput-boolean v10, v0, Lh0/i;->l:Z

    .line 835
    .line 836
    :cond_2b
    :goto_22
    const/4 v0, 0x1

    .line 837
    goto :goto_23

    .line 838
    :cond_2c
    move-object/from16 v4, p0

    .line 839
    .line 840
    move/from16 v6, v19

    .line 841
    .line 842
    move-object/from16 v7, v28

    .line 843
    .line 844
    move-object/from16 v2, v36

    .line 845
    .line 846
    const/4 v8, 0x0

    .line 847
    goto :goto_22

    .line 848
    :goto_23
    add-int/lit8 v9, v15, 0x1

    .line 849
    .line 850
    move-object v10, v2

    .line 851
    move-object v0, v4

    .line 852
    move-object/from16 v16, v5

    .line 853
    .line 854
    move-object/from16 v5, v22

    .line 855
    .line 856
    move-object/from16 v15, v23

    .line 857
    .line 858
    move-object/from16 v8, v26

    .line 859
    .line 860
    move-object/from16 v11, v27

    .line 861
    .line 862
    move/from16 v6, v35

    .line 863
    .line 864
    move-object/from16 v2, p3

    .line 865
    .line 866
    move v4, v3

    .line 867
    move/from16 v3, v24

    .line 868
    .line 869
    goto/16 :goto_4

    .line 870
    .line 871
    :cond_2d
    move-object v4, v0

    .line 872
    move-object v9, v2

    .line 873
    move-object v2, v10

    .line 874
    const/4 v8, 0x0

    .line 875
    move v10, v6

    .line 876
    move/from16 v6, v19

    .line 877
    .line 878
    invoke-static {v7, v8, v9, v8, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 879
    .line 880
    .line 881
    invoke-static {v6, v2}, LY/x;->N(I[Ljava/lang/Object;)[Ljava/lang/Object;

    .line 882
    .line 883
    .line 884
    move-result-object v0

    .line 885
    check-cast v0, [Lh0/q;

    .line 886
    .line 887
    iput-object v0, v4, Lh0/k;->A:[Lh0/q;

    .line 888
    .line 889
    invoke-static {v0}, LG1/G;->k([Ljava/lang/Object;)LG1/Y;

    .line 890
    .line 891
    .line 892
    move-result-object v0

    .line 893
    new-instance v1, Le0/c;

    .line 894
    .line 895
    const/16 v2, 0x1d

    .line 896
    .line 897
    invoke-direct {v1, v2}, Le0/c;-><init>(I)V

    .line 898
    .line 899
    .line 900
    invoke-static {v0, v1}, LG1/q;->s(Ljava/util/List;LF1/d;)Ljava/util/AbstractList;

    .line 901
    .line 902
    .line 903
    move-result-object v1

    .line 904
    iget-object v2, v4, Lh0/k;->r:Lf1/d;

    .line 905
    .line 906
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 907
    .line 908
    .line 909
    new-instance v2, Ln0/m;

    .line 910
    .line 911
    invoke-direct {v2, v0, v1}, Ln0/m;-><init>(Ljava/util/List;Ljava/util/List;)V

    .line 912
    .line 913
    .line 914
    iput-object v2, v4, Lh0/k;->C:Ln0/m;

    .line 915
    .line 916
    return-wide v12
.end method

.method public final n(Ln0/x;J)V
    .locals 26

    .line 1
    move-object/from16 v10, p0

    .line 2
    .line 3
    const/4 v11, 0x0

    .line 4
    move-object/from16 v0, p1

    .line 5
    .line 6
    iput-object v0, v10, Lh0/k;->w:Ln0/x;

    .line 7
    .line 8
    iget-object v0, v10, Lh0/k;->h:Li0/d;

    .line 9
    .line 10
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    iget-object v1, v0, Li0/d;->k:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 14
    .line 15
    invoke-virtual {v1, v10}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    iget-object v13, v0, Li0/d;->p:Li0/m;

    .line 19
    .line 20
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    .line 22
    .line 23
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    .line 24
    .line 25
    .line 26
    move-result-object v14

    .line 27
    iget-object v0, v13, Li0/m;->e:Ljava/util/List;

    .line 28
    .line 29
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 30
    .line 31
    .line 32
    move-result v1

    .line 33
    iput v11, v10, Lh0/k;->x:I

    .line 34
    .line 35
    new-instance v15, Ljava/util/ArrayList;

    .line 36
    .line 37
    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 38
    .line 39
    .line 40
    new-instance v8, Ljava/util/ArrayList;

    .line 41
    .line 42
    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 43
    .line 44
    .line 45
    iget-object v9, v10, Lh0/k;->g:Lh0/c;

    .line 46
    .line 47
    iget-boolean v7, v10, Lh0/k;->s:Z

    .line 48
    .line 49
    iget-object v6, v13, Li0/m;->f:Ljava/util/List;

    .line 50
    .line 51
    if-nez v1, :cond_15

    .line 52
    .line 53
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 54
    .line 55
    .line 56
    move-result v1

    .line 57
    new-array v2, v1, [I

    .line 58
    .line 59
    const/4 v3, 0x0

    .line 60
    const/4 v4, 0x0

    .line 61
    const/4 v5, 0x0

    .line 62
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 63
    .line 64
    .line 65
    move-result v11

    .line 66
    if-ge v3, v11, :cond_3

    .line 67
    .line 68
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    move-result-object v11

    .line 72
    check-cast v11, Li0/l;

    .line 73
    .line 74
    iget-object v11, v11, Li0/l;->b:LV/o;

    .line 75
    .line 76
    iget v12, v11, LV/o;->v:I

    .line 77
    .line 78
    if-gtz v12, :cond_2

    .line 79
    .line 80
    iget-object v11, v11, LV/o;->k:Ljava/lang/String;

    .line 81
    .line 82
    const/4 v12, 0x2

    .line 83
    invoke-static {v12, v11}, LY/x;->s(ILjava/lang/String;)Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object v16

    .line 87
    if-eqz v16, :cond_0

    .line 88
    .line 89
    const/4 v11, 0x2

    .line 90
    const/4 v12, 0x1

    .line 91
    goto :goto_1

    .line 92
    :cond_0
    const/4 v12, 0x1

    .line 93
    invoke-static {v12, v11}, LY/x;->s(ILjava/lang/String;)Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object v11

    .line 97
    if-eqz v11, :cond_1

    .line 98
    .line 99
    aput v12, v2, v3

    .line 100
    .line 101
    add-int/2addr v5, v12

    .line 102
    goto :goto_2

    .line 103
    :cond_1
    const/4 v11, -0x1

    .line 104
    aput v11, v2, v3

    .line 105
    .line 106
    goto :goto_2

    .line 107
    :cond_2
    const/4 v12, 0x1

    .line 108
    const/4 v11, 0x2

    .line 109
    :goto_1
    aput v11, v2, v3

    .line 110
    .line 111
    add-int/2addr v4, v12

    .line 112
    :goto_2
    add-int/2addr v3, v12

    .line 113
    goto :goto_0

    .line 114
    :cond_3
    if-lez v4, :cond_4

    .line 115
    .line 116
    move v11, v4

    .line 117
    const/4 v1, 0x1

    .line 118
    :goto_3
    const/4 v3, 0x0

    .line 119
    goto :goto_4

    .line 120
    :cond_4
    if-ge v5, v1, :cond_5

    .line 121
    .line 122
    sub-int/2addr v1, v5

    .line 123
    move v11, v1

    .line 124
    const/4 v1, 0x0

    .line 125
    const/4 v3, 0x1

    .line 126
    goto :goto_4

    .line 127
    :cond_5
    move v11, v1

    .line 128
    const/4 v1, 0x0

    .line 129
    goto :goto_3

    .line 130
    :goto_4
    new-array v4, v11, [Landroid/net/Uri;

    .line 131
    .line 132
    new-array v12, v11, [LV/o;

    .line 133
    .line 134
    new-array v5, v11, [I

    .line 135
    .line 136
    move/from16 v16, v7

    .line 137
    .line 138
    move-object/from16 v18, v8

    .line 139
    .line 140
    const/4 v7, 0x0

    .line 141
    const/16 v17, 0x0

    .line 142
    .line 143
    :goto_5
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 144
    .line 145
    .line 146
    move-result v8

    .line 147
    if-ge v7, v8, :cond_a

    .line 148
    .line 149
    if-eqz v1, :cond_7

    .line 150
    .line 151
    aget v8, v2, v7

    .line 152
    .line 153
    move-object/from16 v19, v9

    .line 154
    .line 155
    const/4 v9, 0x2

    .line 156
    if-ne v8, v9, :cond_6

    .line 157
    .line 158
    goto :goto_6

    .line 159
    :cond_6
    const/4 v9, 0x1

    .line 160
    goto :goto_7

    .line 161
    :cond_7
    move-object/from16 v19, v9

    .line 162
    .line 163
    :goto_6
    if-eqz v3, :cond_9

    .line 164
    .line 165
    aget v8, v2, v7

    .line 166
    .line 167
    const/4 v9, 0x1

    .line 168
    if-eq v8, v9, :cond_8

    .line 169
    .line 170
    goto :goto_8

    .line 171
    :cond_8
    :goto_7
    const/4 v8, 0x1

    .line 172
    goto :goto_9

    .line 173
    :cond_9
    const/4 v9, 0x1

    .line 174
    :goto_8
    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 175
    .line 176
    .line 177
    move-result-object v8

    .line 178
    check-cast v8, Li0/l;

    .line 179
    .line 180
    iget-object v9, v8, Li0/l;->a:Landroid/net/Uri;

    .line 181
    .line 182
    aput-object v9, v4, v17

    .line 183
    .line 184
    iget-object v8, v8, Li0/l;->b:LV/o;

    .line 185
    .line 186
    aput-object v8, v12, v17

    .line 187
    .line 188
    const/4 v8, 0x1

    .line 189
    add-int/lit8 v9, v17, 0x1

    .line 190
    .line 191
    aput v7, v5, v17

    .line 192
    .line 193
    move/from16 v17, v9

    .line 194
    .line 195
    :goto_9
    add-int/2addr v7, v8

    .line 196
    move-object/from16 v9, v19

    .line 197
    .line 198
    goto :goto_5

    .line 199
    :cond_a
    move-object/from16 v19, v9

    .line 200
    .line 201
    const/4 v7, 0x0

    .line 202
    const/4 v8, 0x1

    .line 203
    aget-object v0, v12, v7

    .line 204
    .line 205
    iget-object v0, v0, LV/o;->k:Ljava/lang/String;

    .line 206
    .line 207
    const/4 v2, 0x2

    .line 208
    invoke-static {v2, v0}, LY/x;->r(ILjava/lang/String;)I

    .line 209
    .line 210
    .line 211
    move-result v9

    .line 212
    invoke-static {v8, v0}, LY/x;->r(ILjava/lang/String;)I

    .line 213
    .line 214
    .line 215
    move-result v7

    .line 216
    if-eq v7, v8, :cond_b

    .line 217
    .line 218
    if-nez v7, :cond_c

    .line 219
    .line 220
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    .line 221
    .line 222
    .line 223
    move-result v0

    .line 224
    if-eqz v0, :cond_c

    .line 225
    .line 226
    :cond_b
    if-gt v9, v8, :cond_c

    .line 227
    .line 228
    add-int v0, v7, v9

    .line 229
    .line 230
    if-lez v0, :cond_c

    .line 231
    .line 232
    const/16 v17, 0x1

    .line 233
    .line 234
    goto :goto_a

    .line 235
    :cond_c
    const/16 v17, 0x0

    .line 236
    .line 237
    :goto_a
    if-nez v1, :cond_d

    .line 238
    .line 239
    if-lez v7, :cond_d

    .line 240
    .line 241
    const/4 v2, 0x1

    .line 242
    goto :goto_b

    .line 243
    :cond_d
    const/4 v2, 0x0

    .line 244
    :goto_b
    const-string v8, "main"

    .line 245
    .line 246
    iget-object v3, v13, Li0/m;->h:LV/o;

    .line 247
    .line 248
    iget-object v1, v13, Li0/m;->i:Ljava/util/List;

    .line 249
    .line 250
    move-object/from16 v0, p0

    .line 251
    .line 252
    move-object/from16 v20, v1

    .line 253
    .line 254
    move-object v1, v8

    .line 255
    move-object/from16 v21, v3

    .line 256
    .line 257
    move-object v3, v4

    .line 258
    move-object v4, v12

    .line 259
    move-object v10, v5

    .line 260
    move-object/from16 v5, v21

    .line 261
    .line 262
    move-object/from16 v21, v6

    .line 263
    .line 264
    move-object/from16 v6, v20

    .line 265
    .line 266
    move/from16 v20, v7

    .line 267
    .line 268
    move-object v7, v14

    .line 269
    move-object/from16 v24, v8

    .line 270
    .line 271
    move-object/from16 v22, v14

    .line 272
    .line 273
    move-object/from16 v14, v18

    .line 274
    .line 275
    move-object/from16 v23, v19

    .line 276
    .line 277
    move/from16 v18, v9

    .line 278
    .line 279
    move-wide/from16 v8, p2

    .line 280
    .line 281
    invoke-virtual/range {v0 .. v9}, Lh0/k;->e(Ljava/lang/String;I[Landroid/net/Uri;[LV/o;LV/o;Ljava/util/List;Ljava/util/Map;J)Lh0/q;

    .line 282
    .line 283
    .line 284
    move-result-object v0

    .line 285
    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 286
    .line 287
    .line 288
    invoke-virtual {v14, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 289
    .line 290
    .line 291
    if-eqz v16, :cond_14

    .line 292
    .line 293
    if-eqz v17, :cond_14

    .line 294
    .line 295
    new-instance v1, Ljava/util/ArrayList;

    .line 296
    .line 297
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 298
    .line 299
    .line 300
    iget-object v2, v13, Li0/m;->h:LV/o;

    .line 301
    .line 302
    if-lez v18, :cond_12

    .line 303
    .line 304
    new-array v3, v11, [LV/o;

    .line 305
    .line 306
    const/4 v4, 0x0

    .line 307
    :goto_c
    if-ge v4, v11, :cond_e

    .line 308
    .line 309
    aget-object v5, v12, v4

    .line 310
    .line 311
    iget-object v6, v5, LV/o;->k:Ljava/lang/String;

    .line 312
    .line 313
    const/4 v7, 0x2

    .line 314
    invoke-static {v7, v6}, LY/x;->s(ILjava/lang/String;)Ljava/lang/String;

    .line 315
    .line 316
    .line 317
    move-result-object v6

    .line 318
    invoke-static {v6}, LV/F;->c(Ljava/lang/String;)Ljava/lang/String;

    .line 319
    .line 320
    .line 321
    move-result-object v8

    .line 322
    new-instance v9, LV/n;

    .line 323
    .line 324
    invoke-direct {v9}, LV/n;-><init>()V

    .line 325
    .line 326
    .line 327
    iget-object v10, v5, LV/o;->a:Ljava/lang/String;

    .line 328
    .line 329
    iput-object v10, v9, LV/n;->a:Ljava/lang/String;

    .line 330
    .line 331
    iget-object v10, v5, LV/o;->b:Ljava/lang/String;

    .line 332
    .line 333
    iput-object v10, v9, LV/n;->b:Ljava/lang/String;

    .line 334
    .line 335
    iget-object v10, v5, LV/o;->c:LG1/G;

    .line 336
    .line 337
    invoke-static {v10}, LG1/G;->j(Ljava/util/Collection;)LG1/G;

    .line 338
    .line 339
    .line 340
    move-result-object v10

    .line 341
    iput-object v10, v9, LV/n;->c:LG1/G;

    .line 342
    .line 343
    iget-object v10, v5, LV/o;->m:Ljava/lang/String;

    .line 344
    .line 345
    invoke-static {v10}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    .line 346
    .line 347
    .line 348
    move-result-object v10

    .line 349
    iput-object v10, v9, LV/n;->l:Ljava/lang/String;

    .line 350
    .line 351
    invoke-static {v8}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    .line 352
    .line 353
    .line 354
    move-result-object v8

    .line 355
    iput-object v8, v9, LV/n;->m:Ljava/lang/String;

    .line 356
    .line 357
    iput-object v6, v9, LV/n;->j:Ljava/lang/String;

    .line 358
    .line 359
    iget-object v6, v5, LV/o;->l:LV/E;

    .line 360
    .line 361
    iput-object v6, v9, LV/n;->k:LV/E;

    .line 362
    .line 363
    iget v6, v5, LV/o;->h:I

    .line 364
    .line 365
    iput v6, v9, LV/n;->h:I

    .line 366
    .line 367
    iget v6, v5, LV/o;->i:I

    .line 368
    .line 369
    iput v6, v9, LV/n;->i:I

    .line 370
    .line 371
    iget v6, v5, LV/o;->u:I

    .line 372
    .line 373
    iput v6, v9, LV/n;->t:I

    .line 374
    .line 375
    iget v6, v5, LV/o;->v:I

    .line 376
    .line 377
    iput v6, v9, LV/n;->u:I

    .line 378
    .line 379
    iget v6, v5, LV/o;->w:F

    .line 380
    .line 381
    iput v6, v9, LV/n;->v:F

    .line 382
    .line 383
    iget v6, v5, LV/o;->e:I

    .line 384
    .line 385
    iput v6, v9, LV/n;->e:I

    .line 386
    .line 387
    iget v5, v5, LV/o;->f:I

    .line 388
    .line 389
    iput v5, v9, LV/n;->f:I

    .line 390
    .line 391
    new-instance v5, LV/o;

    .line 392
    .line 393
    invoke-direct {v5, v9}, LV/o;-><init>(LV/n;)V

    .line 394
    .line 395
    .line 396
    aput-object v5, v3, v4

    .line 397
    .line 398
    const/4 v5, 0x1

    .line 399
    add-int/2addr v4, v5

    .line 400
    goto :goto_c

    .line 401
    :cond_e
    new-instance v4, LV/U;

    .line 402
    .line 403
    move-object/from16 v5, v24

    .line 404
    .line 405
    invoke-direct {v4, v5, v3}, LV/U;-><init>(Ljava/lang/String;[LV/o;)V

    .line 406
    .line 407
    .line 408
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 409
    .line 410
    .line 411
    if-lez v20, :cond_10

    .line 412
    .line 413
    if-nez v2, :cond_f

    .line 414
    .line 415
    invoke-interface/range {v21 .. v21}, Ljava/util/List;->isEmpty()Z

    .line 416
    .line 417
    .line 418
    move-result v3

    .line 419
    if-eqz v3, :cond_10

    .line 420
    .line 421
    :cond_f
    new-instance v3, LV/U;

    .line 422
    .line 423
    const/4 v4, 0x0

    .line 424
    aget-object v5, v12, v4

    .line 425
    .line 426
    invoke-static {v5, v2, v4}, Lh0/k;->j(LV/o;LV/o;Z)LV/o;

    .line 427
    .line 428
    .line 429
    move-result-object v2

    .line 430
    const/4 v5, 0x1

    .line 431
    new-array v6, v5, [LV/o;

    .line 432
    .line 433
    aput-object v2, v6, v4

    .line 434
    .line 435
    const-string v2, "main:audio"

    .line 436
    .line 437
    invoke-direct {v3, v2, v6}, LV/U;-><init>(Ljava/lang/String;[LV/o;)V

    .line 438
    .line 439
    .line 440
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 441
    .line 442
    .line 443
    :cond_10
    iget-object v2, v13, Li0/m;->i:Ljava/util/List;

    .line 444
    .line 445
    if-eqz v2, :cond_11

    .line 446
    .line 447
    const/4 v3, 0x0

    .line 448
    :goto_d
    invoke-interface {v2}, Ljava/util/List;->size()I

    .line 449
    .line 450
    .line 451
    move-result v4

    .line 452
    if-ge v3, v4, :cond_11

    .line 453
    .line 454
    const-string v4, "main:cc:"

    .line 455
    .line 456
    invoke-static {v3, v4}, LE/h;->k(ILjava/lang/String;)Ljava/lang/String;

    .line 457
    .line 458
    .line 459
    move-result-object v4

    .line 460
    new-instance v5, LV/U;

    .line 461
    .line 462
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 463
    .line 464
    .line 465
    move-result-object v6

    .line 466
    check-cast v6, LV/o;

    .line 467
    .line 468
    move-object/from16 v10, v23

    .line 469
    .line 470
    invoke-virtual {v10, v6}, Lh0/c;->b(LV/o;)LV/o;

    .line 471
    .line 472
    .line 473
    move-result-object v6

    .line 474
    const/4 v7, 0x1

    .line 475
    new-array v8, v7, [LV/o;

    .line 476
    .line 477
    const/4 v9, 0x0

    .line 478
    aput-object v6, v8, v9

    .line 479
    .line 480
    invoke-direct {v5, v4, v8}, LV/U;-><init>(Ljava/lang/String;[LV/o;)V

    .line 481
    .line 482
    .line 483
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 484
    .line 485
    .line 486
    add-int/2addr v3, v7

    .line 487
    goto :goto_d

    .line 488
    :cond_11
    move-object/from16 v10, v23

    .line 489
    .line 490
    const/4 v7, 0x1

    .line 491
    goto :goto_f

    .line 492
    :cond_12
    move-object/from16 v10, v23

    .line 493
    .line 494
    move-object/from16 v5, v24

    .line 495
    .line 496
    const/4 v7, 0x1

    .line 497
    new-array v3, v11, [LV/o;

    .line 498
    .line 499
    const/4 v4, 0x0

    .line 500
    :goto_e
    if-ge v4, v11, :cond_13

    .line 501
    .line 502
    aget-object v6, v12, v4

    .line 503
    .line 504
    invoke-static {v6, v2, v7}, Lh0/k;->j(LV/o;LV/o;Z)LV/o;

    .line 505
    .line 506
    .line 507
    move-result-object v6

    .line 508
    aput-object v6, v3, v4

    .line 509
    .line 510
    add-int/2addr v4, v7

    .line 511
    goto :goto_e

    .line 512
    :cond_13
    new-instance v2, LV/U;

    .line 513
    .line 514
    invoke-direct {v2, v5, v3}, LV/U;-><init>(Ljava/lang/String;[LV/o;)V

    .line 515
    .line 516
    .line 517
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 518
    .line 519
    .line 520
    :goto_f
    new-instance v2, LV/U;

    .line 521
    .line 522
    new-instance v3, LV/n;

    .line 523
    .line 524
    invoke-direct {v3}, LV/n;-><init>()V

    .line 525
    .line 526
    .line 527
    const-string v4, "ID3"

    .line 528
    .line 529
    iput-object v4, v3, LV/n;->a:Ljava/lang/String;

    .line 530
    .line 531
    const-string v4, "application/id3"

    .line 532
    .line 533
    invoke-static {v4}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    .line 534
    .line 535
    .line 536
    move-result-object v4

    .line 537
    iput-object v4, v3, LV/n;->m:Ljava/lang/String;

    .line 538
    .line 539
    new-instance v4, LV/o;

    .line 540
    .line 541
    invoke-direct {v4, v3}, LV/o;-><init>(LV/n;)V

    .line 542
    .line 543
    .line 544
    const/4 v3, 0x1

    .line 545
    new-array v5, v3, [LV/o;

    .line 546
    .line 547
    const/4 v3, 0x0

    .line 548
    aput-object v4, v5, v3

    .line 549
    .line 550
    const-string v4, "main:id3"

    .line 551
    .line 552
    invoke-direct {v2, v4, v5}, LV/U;-><init>(Ljava/lang/String;[LV/o;)V

    .line 553
    .line 554
    .line 555
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 556
    .line 557
    .line 558
    new-array v4, v3, [LV/U;

    .line 559
    .line 560
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 561
    .line 562
    .line 563
    move-result-object v3

    .line 564
    check-cast v3, [LV/U;

    .line 565
    .line 566
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    .line 567
    .line 568
    .line 569
    move-result v1

    .line 570
    filled-new-array {v1}, [I

    .line 571
    .line 572
    .line 573
    move-result-object v1

    .line 574
    invoke-virtual {v0, v3, v1}, Lh0/q;->F([LV/U;[I)V

    .line 575
    .line 576
    .line 577
    goto :goto_10

    .line 578
    :cond_14
    move-object/from16 v10, v23

    .line 579
    .line 580
    goto :goto_10

    .line 581
    :cond_15
    move-object/from16 v21, v6

    .line 582
    .line 583
    move/from16 v16, v7

    .line 584
    .line 585
    move-object v10, v9

    .line 586
    move-object/from16 v22, v14

    .line 587
    .line 588
    move-object v14, v8

    .line 589
    :goto_10
    new-instance v11, Ljava/util/ArrayList;

    .line 590
    .line 591
    invoke-interface/range {v21 .. v21}, Ljava/util/List;->size()I

    .line 592
    .line 593
    .line 594
    move-result v0

    .line 595
    invoke-direct {v11, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 596
    .line 597
    .line 598
    new-instance v12, Ljava/util/ArrayList;

    .line 599
    .line 600
    invoke-interface/range {v21 .. v21}, Ljava/util/List;->size()I

    .line 601
    .line 602
    .line 603
    move-result v0

    .line 604
    invoke-direct {v12, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 605
    .line 606
    .line 607
    new-instance v8, Ljava/util/ArrayList;

    .line 608
    .line 609
    invoke-interface/range {v21 .. v21}, Ljava/util/List;->size()I

    .line 610
    .line 611
    .line 612
    move-result v0

    .line 613
    invoke-direct {v8, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 614
    .line 615
    .line 616
    new-instance v9, Ljava/util/HashSet;

    .line 617
    .line 618
    invoke-direct {v9}, Ljava/util/HashSet;-><init>()V

    .line 619
    .line 620
    .line 621
    const/4 v7, 0x0

    .line 622
    :goto_11
    invoke-interface/range {v21 .. v21}, Ljava/util/List;->size()I

    .line 623
    .line 624
    .line 625
    move-result v0

    .line 626
    if-ge v7, v0, :cond_1b

    .line 627
    .line 628
    move-object/from16 v6, v21

    .line 629
    .line 630
    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 631
    .line 632
    .line 633
    move-result-object v0

    .line 634
    check-cast v0, Li0/k;

    .line 635
    .line 636
    iget-object v0, v0, Li0/k;->c:Ljava/lang/String;

    .line 637
    .line 638
    invoke-virtual {v9, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 639
    .line 640
    .line 641
    move-result v1

    .line 642
    if-nez v1, :cond_17

    .line 643
    .line 644
    move-object/from16 v19, v6

    .line 645
    .line 646
    move/from16 v18, v7

    .line 647
    .line 648
    move-object/from16 v20, v8

    .line 649
    .line 650
    move-object/from16 v21, v9

    .line 651
    .line 652
    :cond_16
    const/4 v2, 0x1

    .line 653
    goto/16 :goto_15

    .line 654
    .line 655
    :cond_17
    invoke-virtual {v11}, Ljava/util/ArrayList;->clear()V

    .line 656
    .line 657
    .line 658
    invoke-virtual {v12}, Ljava/util/ArrayList;->clear()V

    .line 659
    .line 660
    .line 661
    invoke-virtual {v8}, Ljava/util/ArrayList;->clear()V

    .line 662
    .line 663
    .line 664
    const/4 v1, 0x0

    .line 665
    const/16 v17, 0x1

    .line 666
    .line 667
    :goto_12
    invoke-interface {v6}, Ljava/util/List;->size()I

    .line 668
    .line 669
    .line 670
    move-result v2

    .line 671
    if-ge v1, v2, :cond_1a

    .line 672
    .line 673
    invoke-interface {v6, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 674
    .line 675
    .line 676
    move-result-object v2

    .line 677
    check-cast v2, Li0/k;

    .line 678
    .line 679
    iget-object v2, v2, Li0/k;->c:Ljava/lang/String;

    .line 680
    .line 681
    sget v3, LY/x;->a:I

    .line 682
    .line 683
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 684
    .line 685
    .line 686
    move-result v2

    .line 687
    if-eqz v2, :cond_19

    .line 688
    .line 689
    invoke-interface {v6, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 690
    .line 691
    .line 692
    move-result-object v2

    .line 693
    check-cast v2, Li0/k;

    .line 694
    .line 695
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 696
    .line 697
    .line 698
    move-result-object v3

    .line 699
    invoke-virtual {v8, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 700
    .line 701
    .line 702
    iget-object v3, v2, Li0/k;->a:Landroid/net/Uri;

    .line 703
    .line 704
    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 705
    .line 706
    .line 707
    iget-object v2, v2, Li0/k;->b:LV/o;

    .line 708
    .line 709
    invoke-virtual {v12, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 710
    .line 711
    .line 712
    iget-object v2, v2, LV/o;->k:Ljava/lang/String;

    .line 713
    .line 714
    const/4 v3, 0x1

    .line 715
    invoke-static {v3, v2}, LY/x;->r(ILjava/lang/String;)I

    .line 716
    .line 717
    .line 718
    move-result v2

    .line 719
    if-ne v2, v3, :cond_18

    .line 720
    .line 721
    const/4 v2, 0x1

    .line 722
    goto :goto_13

    .line 723
    :cond_18
    const/4 v2, 0x0

    .line 724
    :goto_13
    and-int v2, v17, v2

    .line 725
    .line 726
    move/from16 v17, v2

    .line 727
    .line 728
    goto :goto_14

    .line 729
    :cond_19
    const/4 v3, 0x1

    .line 730
    :goto_14
    add-int/2addr v1, v3

    .line 731
    goto :goto_12

    .line 732
    :cond_1a
    const-string v1, "audio:"

    .line 733
    .line 734
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 735
    .line 736
    .line 737
    move-result-object v5

    .line 738
    const/4 v0, 0x0

    .line 739
    new-array v1, v0, [Landroid/net/Uri;

    .line 740
    .line 741
    sget v2, LY/x;->a:I

    .line 742
    .line 743
    invoke-virtual {v11, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 744
    .line 745
    .line 746
    move-result-object v1

    .line 747
    move-object v3, v1

    .line 748
    check-cast v3, [Landroid/net/Uri;

    .line 749
    .line 750
    new-array v1, v0, [LV/o;

    .line 751
    .line 752
    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 753
    .line 754
    .line 755
    move-result-object v0

    .line 756
    move-object v4, v0

    .line 757
    check-cast v4, [LV/o;

    .line 758
    .line 759
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    .line 760
    .line 761
    .line 762
    move-result-object v18

    .line 763
    const/4 v2, 0x1

    .line 764
    const/16 v19, 0x0

    .line 765
    .line 766
    move-object/from16 v0, p0

    .line 767
    .line 768
    move-object v1, v5

    .line 769
    move-object/from16 v25, v5

    .line 770
    .line 771
    move-object/from16 v5, v19

    .line 772
    .line 773
    move-object/from16 v19, v6

    .line 774
    .line 775
    move-object/from16 v6, v18

    .line 776
    .line 777
    move/from16 v18, v7

    .line 778
    .line 779
    move-object/from16 v7, v22

    .line 780
    .line 781
    move-object/from16 v20, v8

    .line 782
    .line 783
    move-object/from16 v21, v9

    .line 784
    .line 785
    move-wide/from16 v8, p2

    .line 786
    .line 787
    invoke-virtual/range {v0 .. v9}, Lh0/k;->e(Ljava/lang/String;I[Landroid/net/Uri;[LV/o;LV/o;Ljava/util/List;Ljava/util/Map;J)Lh0/q;

    .line 788
    .line 789
    .line 790
    move-result-object v0

    .line 791
    invoke-static/range {v20 .. v20}, Landroid/support/v4/media/session/b;->Y(Ljava/util/Collection;)[I

    .line 792
    .line 793
    .line 794
    move-result-object v1

    .line 795
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 796
    .line 797
    .line 798
    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 799
    .line 800
    .line 801
    if-eqz v16, :cond_16

    .line 802
    .line 803
    if-eqz v17, :cond_16

    .line 804
    .line 805
    const/4 v1, 0x0

    .line 806
    new-array v2, v1, [LV/o;

    .line 807
    .line 808
    invoke-virtual {v12, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 809
    .line 810
    .line 811
    move-result-object v2

    .line 812
    check-cast v2, [LV/o;

    .line 813
    .line 814
    new-instance v3, LV/U;

    .line 815
    .line 816
    move-object/from16 v4, v25

    .line 817
    .line 818
    invoke-direct {v3, v4, v2}, LV/U;-><init>(Ljava/lang/String;[LV/o;)V

    .line 819
    .line 820
    .line 821
    const/4 v2, 0x1

    .line 822
    new-array v4, v2, [LV/U;

    .line 823
    .line 824
    aput-object v3, v4, v1

    .line 825
    .line 826
    new-array v3, v1, [I

    .line 827
    .line 828
    invoke-virtual {v0, v4, v3}, Lh0/q;->F([LV/U;[I)V

    .line 829
    .line 830
    .line 831
    :goto_15
    add-int/lit8 v7, v18, 0x1

    .line 832
    .line 833
    move-object/from16 v8, v20

    .line 834
    .line 835
    move-object/from16 v9, v21

    .line 836
    .line 837
    move-object/from16 v21, v19

    .line 838
    .line 839
    goto/16 :goto_11

    .line 840
    .line 841
    :cond_1b
    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    .line 842
    .line 843
    .line 844
    move-result v0

    .line 845
    move-object/from16 v11, p0

    .line 846
    .line 847
    iput v0, v11, Lh0/k;->B:I

    .line 848
    .line 849
    const/4 v12, 0x0

    .line 850
    :goto_16
    iget-object v0, v13, Li0/m;->g:Ljava/util/List;

    .line 851
    .line 852
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 853
    .line 854
    .line 855
    move-result v1

    .line 856
    if-ge v12, v1, :cond_1c

    .line 857
    .line 858
    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 859
    .line 860
    .line 861
    move-result-object v0

    .line 862
    check-cast v0, Li0/k;

    .line 863
    .line 864
    new-instance v1, Ljava/lang/StringBuilder;

    .line 865
    .line 866
    const-string v2, "subtitle:"

    .line 867
    .line 868
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 869
    .line 870
    .line 871
    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 872
    .line 873
    .line 874
    const-string v2, ":"

    .line 875
    .line 876
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 877
    .line 878
    .line 879
    iget-object v2, v0, Li0/k;->c:Ljava/lang/String;

    .line 880
    .line 881
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 882
    .line 883
    .line 884
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 885
    .line 886
    .line 887
    move-result-object v8

    .line 888
    iget-object v1, v0, Li0/k;->a:Landroid/net/Uri;

    .line 889
    .line 890
    const/4 v2, 0x1

    .line 891
    new-array v3, v2, [Landroid/net/Uri;

    .line 892
    .line 893
    const/4 v4, 0x0

    .line 894
    aput-object v1, v3, v4

    .line 895
    .line 896
    iget-object v9, v0, Li0/k;->b:LV/o;

    .line 897
    .line 898
    new-array v5, v2, [LV/o;

    .line 899
    .line 900
    aput-object v9, v5, v4

    .line 901
    .line 902
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    .line 903
    .line 904
    .line 905
    move-result-object v6

    .line 906
    const/4 v2, 0x3

    .line 907
    const/4 v7, 0x0

    .line 908
    move-object/from16 v0, p0

    .line 909
    .line 910
    move-object v1, v8

    .line 911
    move-object v4, v5

    .line 912
    move-object v5, v7

    .line 913
    move-object/from16 v7, v22

    .line 914
    .line 915
    move-object v11, v9

    .line 916
    move-object/from16 v16, v13

    .line 917
    .line 918
    move-object v13, v8

    .line 919
    move-wide/from16 v8, p2

    .line 920
    .line 921
    invoke-virtual/range {v0 .. v9}, Lh0/k;->e(Ljava/lang/String;I[Landroid/net/Uri;[LV/o;LV/o;Ljava/util/List;Ljava/util/Map;J)Lh0/q;

    .line 922
    .line 923
    .line 924
    move-result-object v0

    .line 925
    filled-new-array {v12}, [I

    .line 926
    .line 927
    .line 928
    move-result-object v1

    .line 929
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 930
    .line 931
    .line 932
    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 933
    .line 934
    .line 935
    new-instance v1, LV/U;

    .line 936
    .line 937
    invoke-virtual {v10, v11}, Lh0/c;->b(LV/o;)LV/o;

    .line 938
    .line 939
    .line 940
    move-result-object v2

    .line 941
    const/4 v3, 0x1

    .line 942
    new-array v4, v3, [LV/o;

    .line 943
    .line 944
    const/4 v7, 0x0

    .line 945
    aput-object v2, v4, v7

    .line 946
    .line 947
    invoke-direct {v1, v13, v4}, LV/U;-><init>(Ljava/lang/String;[LV/o;)V

    .line 948
    .line 949
    .line 950
    new-array v2, v3, [LV/U;

    .line 951
    .line 952
    aput-object v1, v2, v7

    .line 953
    .line 954
    new-array v1, v7, [I

    .line 955
    .line 956
    invoke-virtual {v0, v2, v1}, Lh0/q;->F([LV/U;[I)V

    .line 957
    .line 958
    .line 959
    add-int/2addr v12, v3

    .line 960
    move-object/from16 v11, p0

    .line 961
    .line 962
    move-object/from16 v13, v16

    .line 963
    .line 964
    goto :goto_16

    .line 965
    :cond_1c
    const/4 v7, 0x0

    .line 966
    new-array v0, v7, [Lh0/q;

    .line 967
    .line 968
    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 969
    .line 970
    .line 971
    move-result-object v0

    .line 972
    check-cast v0, [Lh0/q;

    .line 973
    .line 974
    move-object/from16 v1, p0

    .line 975
    .line 976
    iput-object v0, v1, Lh0/k;->z:[Lh0/q;

    .line 977
    .line 978
    new-array v0, v7, [[I

    .line 979
    .line 980
    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 981
    .line 982
    .line 983
    move-result-object v0

    .line 984
    check-cast v0, [[I

    .line 985
    .line 986
    iget-object v0, v1, Lh0/k;->z:[Lh0/q;

    .line 987
    .line 988
    array-length v0, v0

    .line 989
    iput v0, v1, Lh0/k;->x:I

    .line 990
    .line 991
    const/4 v0, 0x0

    .line 992
    :goto_17
    iget v2, v1, Lh0/k;->B:I

    .line 993
    .line 994
    if-ge v0, v2, :cond_1d

    .line 995
    .line 996
    iget-object v2, v1, Lh0/k;->z:[Lh0/q;

    .line 997
    .line 998
    aget-object v2, v2, v0

    .line 999
    .line 1000
    iget-object v2, v2, Lh0/q;->j:Lh0/i;

    .line 1001
    .line 1002
    const/4 v3, 0x1

    .line 1003
    iput-boolean v3, v2, Lh0/i;->l:Z

    .line 1004
    .line 1005
    add-int/2addr v0, v3

    .line 1006
    goto :goto_17

    .line 1007
    :cond_1d
    iget-object v0, v1, Lh0/k;->z:[Lh0/q;

    .line 1008
    .line 1009
    array-length v2, v0

    .line 1010
    const/4 v11, 0x0

    .line 1011
    :goto_18
    if-ge v11, v2, :cond_1f

    .line 1012
    .line 1013
    aget-object v3, v0, v11

    .line 1014
    .line 1015
    iget-boolean v4, v3, Lh0/q;->J:Z

    .line 1016
    .line 1017
    if-nez v4, :cond_1e

    .line 1018
    .line 1019
    new-instance v4, Ld0/K;

    .line 1020
    .line 1021
    invoke-direct {v4}, Ld0/K;-><init>()V

    .line 1022
    .line 1023
    .line 1024
    iget-wide v5, v3, Lh0/q;->V:J

    .line 1025
    .line 1026
    iput-wide v5, v4, Ld0/K;->a:J

    .line 1027
    .line 1028
    new-instance v5, Ld0/L;

    .line 1029
    .line 1030
    invoke-direct {v5, v4}, Ld0/L;-><init>(Ld0/K;)V

    .line 1031
    .line 1032
    .line 1033
    invoke-virtual {v3, v5}, Lh0/q;->h(Ld0/L;)Z

    .line 1034
    .line 1035
    .line 1036
    :cond_1e
    const/4 v3, 0x1

    .line 1037
    add-int/2addr v11, v3

    .line 1038
    goto :goto_18

    .line 1039
    :cond_1f
    iget-object v0, v1, Lh0/k;->z:[Lh0/q;

    .line 1040
    .line 1041
    iput-object v0, v1, Lh0/k;->A:[Lh0/q;

    .line 1042
    .line 1043
    return-void
.end method

.method public final p()J
    .locals 2

    .line 1
    iget-object v0, p0, Lh0/k;->C:Ln0/m;

    .line 2
    .line 3
    invoke-virtual {v0}, Ln0/m;->p()J

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    return-wide v0
.end method

.method public final q()J
    .locals 2

    .line 1
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 2
    .line 3
    .line 4
    .line 5
    .line 6
    return-wide v0
.end method

.method public final t(J)V
    .locals 1

    .line 1
    iget-object v0, p0, Lh0/k;->C:Ln0/m;

    .line 2
    .line 3
    invoke-virtual {v0, p1, p2}, Ln0/m;->t(J)V

    .line 4
    .line 5
    .line 6
    return-void
.end method
