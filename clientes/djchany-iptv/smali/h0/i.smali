.class public final Lh0/i;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lh0/c;

.field public final b:La0/h;

.field public final c:La0/h;

.field public final d:Lh/M;

.field public final e:[Landroid/net/Uri;

.field public final f:[LV/o;

.field public final g:Li0/d;

.field public final h:LV/U;

.field public final i:Ljava/util/List;

.field public final j:Lh/M;

.field public final k:Le0/l;

.field public l:Z

.field public m:[B

.field public n:Ln0/b;

.field public o:Landroid/net/Uri;

.field public p:Z

.field public q:Lq0/r;

.field public r:J

.field public s:Z


# direct methods
.method public constructor <init>(Lh0/c;Li0/d;[Landroid/net/Uri;[LV/o;Lh/M;La0/z;Lh/M;Ljava/util/List;Le0/l;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lh0/i;->a:Lh0/c;

    .line 5
    .line 6
    iput-object p2, p0, Lh0/i;->g:Li0/d;

    .line 7
    .line 8
    iput-object p3, p0, Lh0/i;->e:[Landroid/net/Uri;

    .line 9
    .line 10
    iput-object p4, p0, Lh0/i;->f:[LV/o;

    .line 11
    .line 12
    iput-object p7, p0, Lh0/i;->d:Lh/M;

    .line 13
    .line 14
    iput-object p8, p0, Lh0/i;->i:Ljava/util/List;

    .line 15
    .line 16
    iput-object p9, p0, Lh0/i;->k:Le0/l;

    .line 17
    .line 18
    new-instance p1, Lh/M;

    .line 19
    .line 20
    const/4 p2, 0x2

    .line 21
    invoke-direct {p1, p2}, Lh/M;-><init>(I)V

    .line 22
    .line 23
    .line 24
    iput-object p1, p0, Lh0/i;->j:Lh/M;

    .line 25
    .line 26
    sget-object p1, LY/x;->f:[B

    .line 27
    .line 28
    iput-object p1, p0, Lh0/i;->m:[B

    .line 29
    .line 30
    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    .line 31
    .line 32
    .line 33
    .line 34
    .line 35
    iput-wide p1, p0, Lh0/i;->r:J

    .line 36
    .line 37
    iget-object p1, p5, Lh/M;->g:Ljava/lang/Object;

    .line 38
    .line 39
    check-cast p1, La0/g;

    .line 40
    .line 41
    invoke-interface {p1}, La0/g;->n()La0/h;

    .line 42
    .line 43
    .line 44
    move-result-object p1

    .line 45
    iput-object p1, p0, Lh0/i;->b:La0/h;

    .line 46
    .line 47
    if-eqz p6, :cond_0

    .line 48
    .line 49
    invoke-interface {p1, p6}, La0/h;->d(La0/z;)V

    .line 50
    .line 51
    .line 52
    :cond_0
    iget-object p1, p5, Lh/M;->g:Ljava/lang/Object;

    .line 53
    .line 54
    check-cast p1, La0/g;

    .line 55
    .line 56
    invoke-interface {p1}, La0/g;->n()La0/h;

    .line 57
    .line 58
    .line 59
    move-result-object p1

    .line 60
    iput-object p1, p0, Lh0/i;->c:La0/h;

    .line 61
    .line 62
    new-instance p1, LV/U;

    .line 63
    .line 64
    const-string p2, ""

    .line 65
    .line 66
    invoke-direct {p1, p2, p4}, LV/U;-><init>(Ljava/lang/String;[LV/o;)V

    .line 67
    .line 68
    .line 69
    iput-object p1, p0, Lh0/i;->h:LV/U;

    .line 70
    .line 71
    new-instance p1, Ljava/util/ArrayList;

    .line 72
    .line 73
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 74
    .line 75
    .line 76
    const/4 p2, 0x0

    .line 77
    const/4 p5, 0x0

    .line 78
    :goto_0
    array-length p6, p3

    .line 79
    if-ge p5, p6, :cond_2

    .line 80
    .line 81
    aget-object p6, p4, p5

    .line 82
    .line 83
    iget p6, p6, LV/o;->f:I

    .line 84
    .line 85
    and-int/lit16 p6, p6, 0x4000

    .line 86
    .line 87
    if-nez p6, :cond_1

    .line 88
    .line 89
    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 90
    .line 91
    .line 92
    move-result-object p6

    .line 93
    invoke-virtual {p1, p6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 94
    .line 95
    .line 96
    :cond_1
    add-int/lit8 p5, p5, 0x1

    .line 97
    .line 98
    goto :goto_0

    .line 99
    :cond_2
    new-instance p3, Lh0/g;

    .line 100
    .line 101
    iget-object p4, p0, Lh0/i;->h:LV/U;

    .line 102
    .line 103
    invoke-static {p1}, Landroid/support/v4/media/session/b;->Y(Ljava/util/Collection;)[I

    .line 104
    .line 105
    .line 106
    move-result-object p1

    .line 107
    invoke-direct {p3, p4, p1}, Lq0/c;-><init>(LV/U;[I)V

    .line 108
    .line 109
    .line 110
    aget p1, p1, p2

    .line 111
    .line 112
    iget-object p4, p4, LV/U;->d:[LV/o;

    .line 113
    .line 114
    aget-object p1, p4, p1

    .line 115
    .line 116
    :goto_1
    iget p4, p3, Lq0/c;->b:I

    .line 117
    .line 118
    if-ge p2, p4, :cond_4

    .line 119
    .line 120
    iget-object p4, p3, Lq0/c;->d:[LV/o;

    .line 121
    .line 122
    aget-object p4, p4, p2

    .line 123
    .line 124
    if-ne p4, p1, :cond_3

    .line 125
    .line 126
    goto :goto_2

    .line 127
    :cond_3
    add-int/lit8 p2, p2, 0x1

    .line 128
    .line 129
    goto :goto_1

    .line 130
    :cond_4
    const/4 p2, -0x1

    .line 131
    :goto_2
    iput p2, p3, Lh0/g;->g:I

    .line 132
    .line 133
    iput-object p3, p0, Lh0/i;->q:Lq0/r;

    .line 134
    .line 135
    return-void
.end method


# virtual methods
.method public final a(Lh0/j;J)[Lo0/c;
    .locals 19

    .line 1
    move-object/from16 v8, p0

    .line 2
    .line 3
    move-object/from16 v9, p1

    .line 4
    .line 5
    const/4 v10, 0x1

    .line 6
    const/4 v11, -0x1

    .line 7
    if-nez v9, :cond_0

    .line 8
    .line 9
    const/4 v12, -0x1

    .line 10
    goto :goto_0

    .line 11
    :cond_0
    iget-object v0, v8, Lh0/i;->h:LV/U;

    .line 12
    .line 13
    iget-object v1, v9, Lo0/a;->d:LV/o;

    .line 14
    .line 15
    invoke-virtual {v0, v1}, LV/U;->a(LV/o;)I

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    move v12, v0

    .line 20
    :goto_0
    iget-object v0, v8, Lh0/i;->q:Lq0/r;

    .line 21
    .line 22
    invoke-interface {v0}, Lq0/r;->length()I

    .line 23
    .line 24
    .line 25
    move-result v13

    .line 26
    new-array v14, v13, [Lo0/c;

    .line 27
    .line 28
    const/4 v15, 0x0

    .line 29
    const/4 v6, 0x0

    .line 30
    :goto_1
    if-ge v6, v13, :cond_b

    .line 31
    .line 32
    iget-object v0, v8, Lh0/i;->q:Lq0/r;

    .line 33
    .line 34
    invoke-interface {v0, v6}, Lq0/r;->n(I)I

    .line 35
    .line 36
    .line 37
    move-result v0

    .line 38
    iget-object v1, v8, Lh0/i;->e:[Landroid/net/Uri;

    .line 39
    .line 40
    aget-object v1, v1, v0

    .line 41
    .line 42
    iget-object v2, v8, Lh0/i;->g:Li0/d;

    .line 43
    .line 44
    invoke-virtual {v2, v1}, Li0/d;->e(Landroid/net/Uri;)Z

    .line 45
    .line 46
    .line 47
    move-result v3

    .line 48
    if-nez v3, :cond_1

    .line 49
    .line 50
    sget-object v0, Lo0/c;->c:Lf1/d;

    .line 51
    .line 52
    aput-object v0, v14, v6

    .line 53
    .line 54
    move/from16 v18, v6

    .line 55
    .line 56
    goto/16 :goto_7

    .line 57
    .line 58
    :cond_1
    invoke-virtual {v2, v1, v15}, Li0/d;->a(Landroid/net/Uri;Z)Li0/j;

    .line 59
    .line 60
    .line 61
    move-result-object v7

    .line 62
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 63
    .line 64
    .line 65
    iget-wide v1, v2, Li0/d;->t:J

    .line 66
    .line 67
    iget-wide v3, v7, Li0/j;->h:J

    .line 68
    .line 69
    sub-long v4, v3, v1

    .line 70
    .line 71
    if-eq v0, v12, :cond_2

    .line 72
    .line 73
    const/4 v2, 0x1

    .line 74
    goto :goto_2

    .line 75
    :cond_2
    const/4 v2, 0x0

    .line 76
    :goto_2
    move-object/from16 v0, p0

    .line 77
    .line 78
    move-object/from16 v1, p1

    .line 79
    .line 80
    move-object v3, v7

    .line 81
    move-wide/from16 v16, v4

    .line 82
    .line 83
    move/from16 v18, v6

    .line 84
    .line 85
    move-object v15, v7

    .line 86
    move-wide/from16 v6, p2

    .line 87
    .line 88
    invoke-virtual/range {v0 .. v7}, Lh0/i;->c(Lh0/j;ZLi0/j;JJ)Landroid/util/Pair;

    .line 89
    .line 90
    .line 91
    move-result-object v0

    .line 92
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 93
    .line 94
    check-cast v1, Ljava/lang/Long;

    .line 95
    .line 96
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    .line 97
    .line 98
    .line 99
    move-result-wide v1

    .line 100
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 101
    .line 102
    check-cast v0, Ljava/lang/Integer;

    .line 103
    .line 104
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 105
    .line 106
    .line 107
    move-result v0

    .line 108
    new-instance v3, Lh0/f;

    .line 109
    .line 110
    iget-wide v4, v15, Li0/j;->k:J

    .line 111
    .line 112
    sub-long/2addr v1, v4

    .line 113
    long-to-int v2, v1

    .line 114
    if-ltz v2, :cond_a

    .line 115
    .line 116
    iget-object v1, v15, Li0/j;->r:LG1/G;

    .line 117
    .line 118
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 119
    .line 120
    .line 121
    move-result v4

    .line 122
    if-ge v4, v2, :cond_3

    .line 123
    .line 124
    goto :goto_5

    .line 125
    :cond_3
    new-instance v4, Ljava/util/ArrayList;

    .line 126
    .line 127
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 128
    .line 129
    .line 130
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 131
    .line 132
    .line 133
    move-result v5

    .line 134
    if-ge v2, v5, :cond_7

    .line 135
    .line 136
    if-eq v0, v11, :cond_6

    .line 137
    .line 138
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 139
    .line 140
    .line 141
    move-result-object v5

    .line 142
    check-cast v5, Li0/g;

    .line 143
    .line 144
    if-nez v0, :cond_4

    .line 145
    .line 146
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 147
    .line 148
    .line 149
    goto :goto_3

    .line 150
    :cond_4
    iget-object v6, v5, Li0/g;->s:LG1/G;

    .line 151
    .line 152
    invoke-interface {v6}, Ljava/util/List;->size()I

    .line 153
    .line 154
    .line 155
    move-result v6

    .line 156
    if-ge v0, v6, :cond_5

    .line 157
    .line 158
    iget-object v5, v5, Li0/g;->s:LG1/G;

    .line 159
    .line 160
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 161
    .line 162
    .line 163
    move-result v6

    .line 164
    invoke-interface {v5, v0, v6}, Ljava/util/List;->subList(II)Ljava/util/List;

    .line 165
    .line 166
    .line 167
    move-result-object v0

    .line 168
    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 169
    .line 170
    .line 171
    :cond_5
    :goto_3
    add-int/2addr v2, v10

    .line 172
    :cond_6
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 173
    .line 174
    .line 175
    move-result v0

    .line 176
    invoke-interface {v1, v2, v0}, Ljava/util/List;->subList(II)Ljava/util/List;

    .line 177
    .line 178
    .line 179
    move-result-object v0

    .line 180
    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 181
    .line 182
    .line 183
    const/4 v0, 0x0

    .line 184
    :cond_7
    iget-wide v1, v15, Li0/j;->n:J

    .line 185
    .line 186
    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    cmp-long v7, v1, v5

    .line 192
    .line 193
    if-eqz v7, :cond_9

    .line 194
    .line 195
    if-ne v0, v11, :cond_8

    .line 196
    .line 197
    const/4 v0, 0x0

    .line 198
    :cond_8
    iget-object v1, v15, Li0/j;->s:LG1/G;

    .line 199
    .line 200
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 201
    .line 202
    .line 203
    move-result v2

    .line 204
    if-ge v0, v2, :cond_9

    .line 205
    .line 206
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 207
    .line 208
    .line 209
    move-result v2

    .line 210
    invoke-interface {v1, v0, v2}, Ljava/util/List;->subList(II)Ljava/util/List;

    .line 211
    .line 212
    .line 213
    move-result-object v0

    .line 214
    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 215
    .line 216
    .line 217
    :cond_9
    invoke-static {v4}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 218
    .line 219
    .line 220
    move-result-object v0

    .line 221
    :goto_4
    move-wide/from16 v1, v16

    .line 222
    .line 223
    goto :goto_6

    .line 224
    :cond_a
    :goto_5
    sget-object v0, LG1/G;->h:LG1/E;

    .line 225
    .line 226
    sget-object v0, LG1/Y;->k:LG1/Y;

    .line 227
    .line 228
    goto :goto_4

    .line 229
    :goto_6
    invoke-direct {v3, v1, v2, v0}, Lh0/f;-><init>(JLjava/util/List;)V

    .line 230
    .line 231
    .line 232
    aput-object v3, v14, v18

    .line 233
    .line 234
    :goto_7
    add-int/lit8 v6, v18, 0x1

    .line 235
    .line 236
    const/4 v15, 0x0

    .line 237
    goto/16 :goto_1

    .line 238
    .line 239
    :cond_b
    return-object v14
.end method

.method public final b(Lh0/j;)I
    .locals 8

    .line 1
    iget v0, p1, Lh0/j;->o:I

    .line 2
    .line 3
    const/4 v1, -0x1

    .line 4
    const/4 v2, 0x1

    .line 5
    if-ne v0, v1, :cond_0

    .line 6
    .line 7
    return v2

    .line 8
    :cond_0
    iget-object v0, p0, Lh0/i;->h:LV/U;

    .line 9
    .line 10
    iget-object v1, p1, Lo0/a;->d:LV/o;

    .line 11
    .line 12
    invoke-virtual {v0, v1}, LV/U;->a(LV/o;)I

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    iget-object v1, p0, Lh0/i;->e:[Landroid/net/Uri;

    .line 17
    .line 18
    aget-object v0, v1, v0

    .line 19
    .line 20
    iget-object v1, p0, Lh0/i;->g:Li0/d;

    .line 21
    .line 22
    const/4 v3, 0x0

    .line 23
    invoke-virtual {v1, v0, v3}, Li0/d;->a(Landroid/net/Uri;Z)Li0/j;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 28
    .line 29
    .line 30
    iget-wide v4, p1, Lo0/b;->j:J

    .line 31
    .line 32
    iget-wide v6, v0, Li0/j;->k:J

    .line 33
    .line 34
    sub-long/2addr v4, v6

    .line 35
    long-to-int v1, v4

    .line 36
    if-gez v1, :cond_1

    .line 37
    .line 38
    return v2

    .line 39
    :cond_1
    iget-object v4, v0, Li0/j;->r:LG1/G;

    .line 40
    .line 41
    invoke-interface {v4}, Ljava/util/List;->size()I

    .line 42
    .line 43
    .line 44
    move-result v5

    .line 45
    if-ge v1, v5, :cond_2

    .line 46
    .line 47
    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object v1

    .line 51
    check-cast v1, Li0/g;

    .line 52
    .line 53
    iget-object v1, v1, Li0/g;->s:LG1/G;

    .line 54
    .line 55
    goto :goto_0

    .line 56
    :cond_2
    iget-object v1, v0, Li0/j;->s:LG1/G;

    .line 57
    .line 58
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 59
    .line 60
    .line 61
    move-result v4

    .line 62
    const/4 v5, 0x2

    .line 63
    iget v6, p1, Lh0/j;->o:I

    .line 64
    .line 65
    if-lt v6, v4, :cond_3

    .line 66
    .line 67
    return v5

    .line 68
    :cond_3
    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    move-result-object v1

    .line 72
    check-cast v1, Li0/e;

    .line 73
    .line 74
    iget-boolean v4, v1, Li0/e;->s:Z

    .line 75
    .line 76
    if-eqz v4, :cond_4

    .line 77
    .line 78
    return v3

    .line 79
    :cond_4
    iget-object v0, v0, Li0/n;->a:Ljava/lang/String;

    .line 80
    .line 81
    iget-object v1, v1, Li0/h;->g:Ljava/lang/String;

    .line 82
    .line 83
    invoke-static {v0, v1}, LY/l;->w(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object v0

    .line 87
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 88
    .line 89
    .line 90
    move-result-object v0

    .line 91
    iget-object p1, p1, Lo0/a;->b:La0/k;

    .line 92
    .line 93
    iget-object p1, p1, La0/k;->a:Landroid/net/Uri;

    .line 94
    .line 95
    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 96
    .line 97
    .line 98
    move-result p1

    .line 99
    if-eqz p1, :cond_5

    .line 100
    .line 101
    goto :goto_1

    .line 102
    :cond_5
    const/4 v2, 0x2

    .line 103
    :goto_1
    return v2
.end method

.method public final c(Lh0/j;ZLi0/j;JJ)Landroid/util/Pair;
    .locals 16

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
    const-wide/16 v3, 0x1

    .line 8
    .line 9
    const/4 v5, 0x1

    .line 10
    const/4 v6, -0x1

    .line 11
    if-eqz v1, :cond_5

    .line 12
    .line 13
    if-eqz p2, :cond_0

    .line 14
    .line 15
    goto :goto_3

    .line 16
    :cond_0
    iget-boolean v2, v1, Lh0/j;->H:Z

    .line 17
    .line 18
    iget-wide v7, v1, Lo0/b;->j:J

    .line 19
    .line 20
    iget v1, v1, Lh0/j;->o:I

    .line 21
    .line 22
    if-eqz v2, :cond_4

    .line 23
    .line 24
    new-instance v2, Landroid/util/Pair;

    .line 25
    .line 26
    if-ne v1, v6, :cond_2

    .line 27
    .line 28
    const-wide/16 v9, -0x1

    .line 29
    .line 30
    cmp-long v11, v7, v9

    .line 31
    .line 32
    if-eqz v11, :cond_1

    .line 33
    .line 34
    add-long/2addr v7, v3

    .line 35
    goto :goto_0

    .line 36
    :cond_1
    move-wide v7, v9

    .line 37
    :cond_2
    :goto_0
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 38
    .line 39
    .line 40
    move-result-object v3

    .line 41
    if-ne v1, v6, :cond_3

    .line 42
    .line 43
    goto :goto_1

    .line 44
    :cond_3
    add-int/lit8 v6, v1, 0x1

    .line 45
    .line 46
    :goto_1
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 47
    .line 48
    .line 49
    move-result-object v1

    .line 50
    invoke-direct {v2, v3, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 51
    .line 52
    .line 53
    goto :goto_2

    .line 54
    :cond_4
    new-instance v2, Landroid/util/Pair;

    .line 55
    .line 56
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 57
    .line 58
    .line 59
    move-result-object v3

    .line 60
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 61
    .line 62
    .line 63
    move-result-object v1

    .line 64
    invoke-direct {v2, v3, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 65
    .line 66
    .line 67
    :goto_2
    return-object v2

    .line 68
    :cond_5
    :goto_3
    iget-wide v7, v2, Li0/j;->u:J

    .line 69
    .line 70
    add-long v7, p4, v7

    .line 71
    .line 72
    if-eqz v1, :cond_7

    .line 73
    .line 74
    iget-boolean v9, v0, Lh0/i;->p:Z

    .line 75
    .line 76
    if-eqz v9, :cond_6

    .line 77
    .line 78
    goto :goto_4

    .line 79
    :cond_6
    iget-wide v9, v1, Lo0/a;->g:J

    .line 80
    .line 81
    goto :goto_5

    .line 82
    :cond_7
    :goto_4
    move-wide/from16 v9, p6

    .line 83
    .line 84
    :goto_5
    iget-boolean v11, v2, Li0/j;->o:Z

    .line 85
    .line 86
    iget-wide v12, v2, Li0/j;->k:J

    .line 87
    .line 88
    iget-object v14, v2, Li0/j;->r:LG1/G;

    .line 89
    .line 90
    if-nez v11, :cond_8

    .line 91
    .line 92
    cmp-long v11, v9, v7

    .line 93
    .line 94
    if-ltz v11, :cond_8

    .line 95
    .line 96
    new-instance v1, Landroid/util/Pair;

    .line 97
    .line 98
    invoke-interface {v14}, Ljava/util/List;->size()I

    .line 99
    .line 100
    .line 101
    move-result v2

    .line 102
    int-to-long v2, v2

    .line 103
    add-long/2addr v12, v2

    .line 104
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 105
    .line 106
    .line 107
    move-result-object v2

    .line 108
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 109
    .line 110
    .line 111
    move-result-object v3

    .line 112
    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 113
    .line 114
    .line 115
    return-object v1

    .line 116
    :cond_8
    sub-long v9, v9, p4

    .line 117
    .line 118
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 119
    .line 120
    .line 121
    move-result-object v7

    .line 122
    iget-object v8, v0, Lh0/i;->g:Li0/d;

    .line 123
    .line 124
    iget-boolean v8, v8, Li0/d;->s:Z

    .line 125
    .line 126
    const/4 v11, 0x0

    .line 127
    if-eqz v8, :cond_a

    .line 128
    .line 129
    if-nez v1, :cond_9

    .line 130
    .line 131
    goto :goto_6

    .line 132
    :cond_9
    const/4 v5, 0x0

    .line 133
    :cond_a
    :goto_6
    invoke-static {v14, v7, v5}, LY/x;->c(LG1/G;Ljava/lang/Long;Z)I

    .line 134
    .line 135
    .line 136
    move-result v1

    .line 137
    int-to-long v7, v1

    .line 138
    add-long/2addr v7, v12

    .line 139
    if-ltz v1, :cond_e

    .line 140
    .line 141
    invoke-interface {v14, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 142
    .line 143
    .line 144
    move-result-object v1

    .line 145
    check-cast v1, Li0/g;

    .line 146
    .line 147
    iget-wide v12, v1, Li0/h;->k:J

    .line 148
    .line 149
    iget-wide v14, v1, Li0/h;->i:J

    .line 150
    .line 151
    add-long/2addr v12, v14

    .line 152
    iget-object v2, v2, Li0/j;->s:LG1/G;

    .line 153
    .line 154
    cmp-long v5, v9, v12

    .line 155
    .line 156
    if-gez v5, :cond_b

    .line 157
    .line 158
    iget-object v1, v1, Li0/g;->s:LG1/G;

    .line 159
    .line 160
    goto :goto_7

    .line 161
    :cond_b
    move-object v1, v2

    .line 162
    :goto_7
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 163
    .line 164
    .line 165
    move-result v5

    .line 166
    if-ge v11, v5, :cond_e

    .line 167
    .line 168
    invoke-interface {v1, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 169
    .line 170
    .line 171
    move-result-object v5

    .line 172
    check-cast v5, Li0/e;

    .line 173
    .line 174
    iget-wide v12, v5, Li0/h;->k:J

    .line 175
    .line 176
    iget-wide v14, v5, Li0/h;->i:J

    .line 177
    .line 178
    add-long/2addr v12, v14

    .line 179
    cmp-long v14, v9, v12

    .line 180
    .line 181
    if-gez v14, :cond_d

    .line 182
    .line 183
    iget-boolean v5, v5, Li0/e;->r:Z

    .line 184
    .line 185
    if-eqz v5, :cond_e

    .line 186
    .line 187
    if-ne v1, v2, :cond_c

    .line 188
    .line 189
    goto :goto_8

    .line 190
    :cond_c
    const-wide/16 v3, 0x0

    .line 191
    .line 192
    :goto_8
    add-long/2addr v7, v3

    .line 193
    move v6, v11

    .line 194
    goto :goto_9

    .line 195
    :cond_d
    add-int/lit8 v11, v11, 0x1

    .line 196
    .line 197
    goto :goto_7

    .line 198
    :cond_e
    :goto_9
    new-instance v1, Landroid/util/Pair;

    .line 199
    .line 200
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 201
    .line 202
    .line 203
    move-result-object v2

    .line 204
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 205
    .line 206
    .line 207
    move-result-object v3

    .line 208
    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 209
    .line 210
    .line 211
    return-object v1
.end method

.method public final d(Landroid/net/Uri;IZ)Lh0/e;
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v2, p1

    .line 4
    .line 5
    const/4 v1, 0x0

    .line 6
    if-nez v2, :cond_0

    .line 7
    .line 8
    return-object v1

    .line 9
    :cond_0
    iget-object v3, v0, Lh0/i;->j:Lh/M;

    .line 10
    .line 11
    iget-object v4, v3, Lh/M;->g:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast v4, Lh0/d;

    .line 14
    .line 15
    invoke-virtual {v4, v2}, Ljava/util/AbstractMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v4

    .line 19
    check-cast v4, [B

    .line 20
    .line 21
    if-eqz v4, :cond_1

    .line 22
    .line 23
    iget-object v3, v3, Lh/M;->g:Ljava/lang/Object;

    .line 24
    .line 25
    check-cast v3, Lh0/d;

    .line 26
    .line 27
    invoke-virtual {v3, v2, v4}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    check-cast v2, [B

    .line 32
    .line 33
    return-object v1

    .line 34
    :cond_1
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    .line 35
    .line 36
    .line 37
    move-result-object v5

    .line 38
    new-instance v11, La0/k;

    .line 39
    .line 40
    const-wide/16 v8, -0x1

    .line 41
    .line 42
    const/4 v10, 0x1

    .line 43
    const/4 v3, 0x1

    .line 44
    const/4 v4, 0x0

    .line 45
    const-wide/16 v6, 0x0

    .line 46
    .line 47
    move-object v1, v11

    .line 48
    move-object/from16 v2, p1

    .line 49
    .line 50
    invoke-direct/range {v1 .. v10}, La0/k;-><init>(Landroid/net/Uri;I[BLjava/util/Map;JJI)V

    .line 51
    .line 52
    .line 53
    new-instance v1, Lh0/e;

    .line 54
    .line 55
    iget-object v2, v0, Lh0/i;->f:[LV/o;

    .line 56
    .line 57
    aget-object v10, v2, p2

    .line 58
    .line 59
    iget-object v2, v0, Lh0/i;->q:Lq0/r;

    .line 60
    .line 61
    invoke-interface {v2}, Lq0/r;->g()I

    .line 62
    .line 63
    .line 64
    move-result v2

    .line 65
    iget-object v3, v0, Lh0/i;->q:Lq0/r;

    .line 66
    .line 67
    invoke-interface {v3}, Lq0/r;->o()Ljava/lang/Object;

    .line 68
    .line 69
    .line 70
    move-result-object v12

    .line 71
    iget-object v3, v0, Lh0/i;->m:[B

    .line 72
    .line 73
    iget-object v7, v0, Lh0/i;->c:La0/h;

    .line 74
    .line 75
    const-wide v13, -0x7fffffffffffffffL    # -4.9E-324

    .line 76
    .line 77
    .line 78
    .line 79
    .line 80
    const/4 v9, 0x3

    .line 81
    const-wide v15, -0x7fffffffffffffffL    # -4.9E-324

    .line 82
    .line 83
    .line 84
    .line 85
    .line 86
    move-object v6, v1

    .line 87
    move-object v8, v11

    .line 88
    move v11, v2

    .line 89
    invoke-direct/range {v6 .. v16}, Lo0/a;-><init>(La0/h;La0/k;ILV/o;ILjava/lang/Object;JJ)V

    .line 90
    .line 91
    .line 92
    if-nez v3, :cond_2

    .line 93
    .line 94
    sget-object v3, LY/x;->f:[B

    .line 95
    .line 96
    :cond_2
    iput-object v3, v1, Lh0/e;->j:[B

    .line 97
    .line 98
    return-object v1
.end method
