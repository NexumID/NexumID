.class public final Lh0/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ln0/Y;


# instance fields
.field public final g:I

.field public final h:Lh0/q;

.field public i:I


# direct methods
.method public constructor <init>(Lh0/q;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lh0/m;->h:Lh0/q;

    .line 5
    .line 6
    iput p2, p0, Lh0/m;->g:I

    .line 7
    .line 8
    const/4 p1, -0x1

    .line 9
    iput p1, p0, Lh0/m;->i:I

    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public final B(J)I
    .locals 4

    .line 1
    invoke-virtual {p0}, Lh0/m;->b()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-eqz v0, :cond_6

    .line 7
    .line 8
    iget v0, p0, Lh0/m;->i:I

    .line 9
    .line 10
    iget-object v2, p0, Lh0/m;->h:Lh0/q;

    .line 11
    .line 12
    invoke-virtual {v2}, Lh0/q;->C()Z

    .line 13
    .line 14
    .line 15
    move-result v3

    .line 16
    if-eqz v3, :cond_0

    .line 17
    .line 18
    goto :goto_1

    .line 19
    :cond_0
    iget-object v1, v2, Lh0/q;->B:[Lh0/p;

    .line 20
    .line 21
    aget-object v1, v1, v0

    .line 22
    .line 23
    iget-boolean v3, v2, Lh0/q;->Z:Z

    .line 24
    .line 25
    invoke-virtual {v1, p1, p2, v3}, Ln0/X;->s(JZ)I

    .line 26
    .line 27
    .line 28
    move-result p1

    .line 29
    iget-object p2, v2, Lh0/q;->t:Ljava/util/ArrayList;

    .line 30
    .line 31
    instance-of v2, p2, Ljava/util/Collection;

    .line 32
    .line 33
    const/4 v3, 0x0

    .line 34
    if-eqz v2, :cond_2

    .line 35
    .line 36
    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    .line 37
    .line 38
    .line 39
    move-result v2

    .line 40
    if-eqz v2, :cond_1

    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_1
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    .line 44
    .line 45
    .line 46
    move-result v2

    .line 47
    add-int/lit8 v2, v2, -0x1

    .line 48
    .line 49
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    move-result-object v3

    .line 53
    goto :goto_0

    .line 54
    :cond_2
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 55
    .line 56
    .line 57
    move-result-object p2

    .line 58
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 59
    .line 60
    .line 61
    move-result v2

    .line 62
    if-eqz v2, :cond_4

    .line 63
    .line 64
    :cond_3
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    move-result-object v3

    .line 68
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 69
    .line 70
    .line 71
    move-result v2

    .line 72
    if-nez v2, :cond_3

    .line 73
    .line 74
    :cond_4
    :goto_0
    check-cast v3, Lh0/j;

    .line 75
    .line 76
    if-eqz v3, :cond_5

    .line 77
    .line 78
    iget-boolean p2, v3, Lh0/j;->K:Z

    .line 79
    .line 80
    if-nez p2, :cond_5

    .line 81
    .line 82
    invoke-virtual {v1}, Ln0/X;->q()I

    .line 83
    .line 84
    .line 85
    move-result p2

    .line 86
    invoke-virtual {v3, v0}, Lh0/j;->e(I)I

    .line 87
    .line 88
    .line 89
    move-result v0

    .line 90
    sub-int/2addr v0, p2

    .line 91
    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    .line 92
    .line 93
    .line 94
    move-result p1

    .line 95
    :cond_5
    invoke-virtual {v1, p1}, Ln0/X;->E(I)V

    .line 96
    .line 97
    .line 98
    move v1, p1

    .line 99
    :cond_6
    :goto_1
    return v1
.end method

.method public final a()V
    .locals 6

    .line 1
    iget v0, p0, Lh0/m;->i:I

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    const/4 v2, -0x1

    .line 5
    if-ne v0, v2, :cond_0

    .line 6
    .line 7
    const/4 v0, 0x1

    .line 8
    goto :goto_0

    .line 9
    :cond_0
    const/4 v0, 0x0

    .line 10
    :goto_0
    invoke-static {v0}, LY/l;->d(Z)V

    .line 11
    .line 12
    .line 13
    iget-object v0, p0, Lh0/m;->h:Lh0/q;

    .line 14
    .line 15
    invoke-virtual {v0}, Lh0/q;->u()V

    .line 16
    .line 17
    .line 18
    iget-object v3, v0, Lh0/q;->Q:[I

    .line 19
    .line 20
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    .line 22
    .line 23
    iget-object v3, v0, Lh0/q;->Q:[I

    .line 24
    .line 25
    iget v4, p0, Lh0/m;->g:I

    .line 26
    .line 27
    aget v3, v3, v4

    .line 28
    .line 29
    const/4 v5, -0x2

    .line 30
    if-ne v3, v2, :cond_1

    .line 31
    .line 32
    iget-object v1, v0, Lh0/q;->P:Ljava/util/Set;

    .line 33
    .line 34
    iget-object v0, v0, Lh0/q;->O:Ln0/f0;

    .line 35
    .line 36
    invoke-virtual {v0, v4}, Ln0/f0;->a(I)LV/U;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 41
    .line 42
    .line 43
    move-result v0

    .line 44
    if-eqz v0, :cond_2

    .line 45
    .line 46
    const/4 v0, -0x3

    .line 47
    const/4 v3, -0x3

    .line 48
    goto :goto_1

    .line 49
    :cond_1
    iget-object v0, v0, Lh0/q;->T:[Z

    .line 50
    .line 51
    aget-boolean v2, v0, v3

    .line 52
    .line 53
    if-eqz v2, :cond_3

    .line 54
    .line 55
    :cond_2
    const/4 v3, -0x2

    .line 56
    goto :goto_1

    .line 57
    :cond_3
    aput-boolean v1, v0, v3

    .line 58
    .line 59
    :goto_1
    iput v3, p0, Lh0/m;->i:I

    .line 60
    .line 61
    return-void
.end method

.method public final b()Z
    .locals 2

    .line 1
    iget v0, p0, Lh0/m;->i:I

    .line 2
    .line 3
    const/4 v1, -0x1

    .line 4
    if-eq v0, v1, :cond_0

    .line 5
    .line 6
    const/4 v1, -0x3

    .line 7
    if-eq v0, v1, :cond_0

    .line 8
    .line 9
    const/4 v1, -0x2

    .line 10
    if-eq v0, v1, :cond_0

    .line 11
    .line 12
    const/4 v0, 0x1

    .line 13
    goto :goto_0

    .line 14
    :cond_0
    const/4 v0, 0x0

    .line 15
    :goto_0
    return v0
.end method

.method public final k()Z
    .locals 3

    .line 1
    iget v0, p0, Lh0/m;->i:I

    .line 2
    .line 3
    const/4 v1, -0x3

    .line 4
    if-eq v0, v1, :cond_1

    .line 5
    .line 6
    invoke-virtual {p0}, Lh0/m;->b()Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    iget v0, p0, Lh0/m;->i:I

    .line 13
    .line 14
    iget-object v1, p0, Lh0/m;->h:Lh0/q;

    .line 15
    .line 16
    invoke-virtual {v1}, Lh0/q;->C()Z

    .line 17
    .line 18
    .line 19
    move-result v2

    .line 20
    if-nez v2, :cond_0

    .line 21
    .line 22
    iget-object v2, v1, Lh0/q;->B:[Lh0/p;

    .line 23
    .line 24
    aget-object v0, v2, v0

    .line 25
    .line 26
    iget-boolean v1, v1, Lh0/q;->Z:Z

    .line 27
    .line 28
    invoke-virtual {v0, v1}, Ln0/X;->v(Z)Z

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    if-eqz v0, :cond_0

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_0
    const/4 v0, 0x0

    .line 36
    goto :goto_1

    .line 37
    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 38
    :goto_1
    return v0
.end method

.method public final t(LB/c;Lc0/f;I)I
    .locals 21

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p2

    .line 6
    .line 7
    iget v3, v0, Lh0/m;->i:I

    .line 8
    .line 9
    const/4 v4, -0x3

    .line 10
    if-ne v3, v4, :cond_0

    .line 11
    .line 12
    const/4 v1, 0x4

    .line 13
    invoke-virtual {v2, v1}, LZ/d;->b(I)V

    .line 14
    .line 15
    .line 16
    const/4 v1, -0x4

    .line 17
    return v1

    .line 18
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lh0/m;->b()Z

    .line 19
    .line 20
    .line 21
    move-result v3

    .line 22
    if-eqz v3, :cond_f

    .line 23
    .line 24
    iget v3, v0, Lh0/m;->i:I

    .line 25
    .line 26
    iget-object v5, v0, Lh0/m;->h:Lh0/q;

    .line 27
    .line 28
    invoke-virtual {v5}, Lh0/q;->C()Z

    .line 29
    .line 30
    .line 31
    move-result v6

    .line 32
    if-eqz v6, :cond_1

    .line 33
    .line 34
    goto/16 :goto_8

    .line 35
    .line 36
    :cond_1
    iget-object v6, v5, Lh0/q;->t:Ljava/util/ArrayList;

    .line 37
    .line 38
    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    .line 39
    .line 40
    .line 41
    move-result v7

    .line 42
    const/4 v8, 0x0

    .line 43
    if-nez v7, :cond_8

    .line 44
    .line 45
    const/4 v7, 0x0

    .line 46
    :goto_0
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    .line 47
    .line 48
    .line 49
    move-result v9

    .line 50
    add-int/lit8 v9, v9, -0x1

    .line 51
    .line 52
    if-ge v7, v9, :cond_4

    .line 53
    .line 54
    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object v9

    .line 58
    check-cast v9, Lh0/j;

    .line 59
    .line 60
    iget v9, v9, Lh0/j;->k:I

    .line 61
    .line 62
    iget-object v10, v5, Lh0/q;->B:[Lh0/p;

    .line 63
    .line 64
    array-length v10, v10

    .line 65
    const/4 v11, 0x0

    .line 66
    :goto_1
    if-ge v11, v10, :cond_3

    .line 67
    .line 68
    iget-object v12, v5, Lh0/q;->T:[Z

    .line 69
    .line 70
    aget-boolean v12, v12, v11

    .line 71
    .line 72
    if-eqz v12, :cond_2

    .line 73
    .line 74
    iget-object v12, v5, Lh0/q;->B:[Lh0/p;

    .line 75
    .line 76
    aget-object v12, v12, v11

    .line 77
    .line 78
    invoke-virtual {v12}, Ln0/X;->y()J

    .line 79
    .line 80
    .line 81
    move-result-wide v12

    .line 82
    int-to-long v14, v9

    .line 83
    cmp-long v16, v12, v14

    .line 84
    .line 85
    if-nez v16, :cond_2

    .line 86
    .line 87
    goto :goto_2

    .line 88
    :cond_2
    add-int/lit8 v11, v11, 0x1

    .line 89
    .line 90
    goto :goto_1

    .line 91
    :cond_3
    add-int/lit8 v7, v7, 0x1

    .line 92
    .line 93
    goto :goto_0

    .line 94
    :cond_4
    :goto_2
    sget v9, LY/x;->a:I

    .line 95
    .line 96
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    .line 97
    .line 98
    .line 99
    move-result v9

    .line 100
    if-gt v7, v9, :cond_7

    .line 101
    .line 102
    if-ltz v7, :cond_7

    .line 103
    .line 104
    if-eqz v7, :cond_5

    .line 105
    .line 106
    invoke-virtual {v6, v8, v7}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    .line 107
    .line 108
    .line 109
    move-result-object v7

    .line 110
    invoke-interface {v7}, Ljava/util/List;->clear()V

    .line 111
    .line 112
    .line 113
    :cond_5
    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 114
    .line 115
    .line 116
    move-result-object v7

    .line 117
    check-cast v7, Lh0/j;

    .line 118
    .line 119
    iget-object v15, v7, Lo0/a;->d:LV/o;

    .line 120
    .line 121
    iget-object v9, v5, Lh0/q;->M:LV/o;

    .line 122
    .line 123
    invoke-virtual {v15, v9}, LV/o;->equals(Ljava/lang/Object;)Z

    .line 124
    .line 125
    .line 126
    move-result v9

    .line 127
    if-nez v9, :cond_6

    .line 128
    .line 129
    iget-object v14, v5, Lh0/q;->q:Lg0/d;

    .line 130
    .line 131
    new-instance v13, Ln0/w;

    .line 132
    .line 133
    iget-wide v9, v7, Lo0/a;->g:J

    .line 134
    .line 135
    invoke-static {v9, v10}, LY/x;->W(J)J

    .line 136
    .line 137
    .line 138
    move-result-wide v16

    .line 139
    const-wide v18, -0x7fffffffffffffffL    # -4.9E-324

    .line 140
    .line 141
    .line 142
    .line 143
    .line 144
    const/4 v10, 0x1

    .line 145
    iget v11, v5, Lh0/q;->h:I

    .line 146
    .line 147
    iget v12, v7, Lo0/a;->e:I

    .line 148
    .line 149
    iget-object v7, v7, Lo0/a;->f:Ljava/lang/Object;

    .line 150
    .line 151
    move-object v9, v13

    .line 152
    move/from16 v20, v12

    .line 153
    .line 154
    move-object v12, v15

    .line 155
    move-object v4, v13

    .line 156
    move/from16 v13, v20

    .line 157
    .line 158
    move-object v8, v14

    .line 159
    move-object v14, v7

    .line 160
    move-object v7, v15

    .line 161
    move-wide/from16 v15, v16

    .line 162
    .line 163
    move-wide/from16 v17, v18

    .line 164
    .line 165
    invoke-direct/range {v9 .. v18}, Ln0/w;-><init>(IILV/o;ILjava/lang/Object;JJ)V

    .line 166
    .line 167
    .line 168
    new-instance v9, Le0/b;

    .line 169
    .line 170
    const/4 v10, 0x2

    .line 171
    invoke-direct {v9, v8, v10, v4}, Le0/b;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 172
    .line 173
    .line 174
    invoke-virtual {v8, v9}, Lg0/d;->a(LY/c;)V

    .line 175
    .line 176
    .line 177
    goto :goto_3

    .line 178
    :cond_6
    move-object v7, v15

    .line 179
    :goto_3
    iput-object v7, v5, Lh0/q;->M:LV/o;

    .line 180
    .line 181
    goto :goto_4

    .line 182
    :cond_7
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 183
    .line 184
    invoke-direct {v1}, Ljava/lang/IllegalArgumentException;-><init>()V

    .line 185
    .line 186
    .line 187
    throw v1

    .line 188
    :cond_8
    :goto_4
    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    .line 189
    .line 190
    .line 191
    move-result v4

    .line 192
    if-nez v4, :cond_9

    .line 193
    .line 194
    const/4 v4, 0x0

    .line 195
    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 196
    .line 197
    .line 198
    move-result-object v7

    .line 199
    check-cast v7, Lh0/j;

    .line 200
    .line 201
    iget-boolean v7, v7, Lh0/j;->K:Z

    .line 202
    .line 203
    if-nez v7, :cond_a

    .line 204
    .line 205
    goto :goto_7

    .line 206
    :cond_9
    const/4 v4, 0x0

    .line 207
    :cond_a
    iget-object v7, v5, Lh0/q;->B:[Lh0/p;

    .line 208
    .line 209
    aget-object v7, v7, v3

    .line 210
    .line 211
    iget-boolean v8, v5, Lh0/q;->Z:Z

    .line 212
    .line 213
    move/from16 v9, p3

    .line 214
    .line 215
    invoke-virtual {v7, v1, v2, v9, v8}, Ln0/X;->z(LB/c;Lc0/f;IZ)I

    .line 216
    .line 217
    .line 218
    move-result v2

    .line 219
    const/4 v7, -0x5

    .line 220
    if-ne v2, v7, :cond_e

    .line 221
    .line 222
    iget-object v7, v1, LB/c;->i:Ljava/lang/Object;

    .line 223
    .line 224
    check-cast v7, LV/o;

    .line 225
    .line 226
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 227
    .line 228
    .line 229
    iget v8, v5, Lh0/q;->H:I

    .line 230
    .line 231
    if-ne v3, v8, :cond_d

    .line 232
    .line 233
    iget-object v8, v5, Lh0/q;->B:[Lh0/p;

    .line 234
    .line 235
    aget-object v3, v8, v3

    .line 236
    .line 237
    invoke-virtual {v3}, Ln0/X;->y()J

    .line 238
    .line 239
    .line 240
    move-result-wide v8

    .line 241
    invoke-static {v8, v9}, Landroid/support/v4/media/session/b;->k(J)I

    .line 242
    .line 243
    .line 244
    move-result v3

    .line 245
    const/4 v8, 0x0

    .line 246
    :goto_5
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    .line 247
    .line 248
    .line 249
    move-result v4

    .line 250
    if-ge v8, v4, :cond_b

    .line 251
    .line 252
    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 253
    .line 254
    .line 255
    move-result-object v4

    .line 256
    check-cast v4, Lh0/j;

    .line 257
    .line 258
    iget v4, v4, Lh0/j;->k:I

    .line 259
    .line 260
    if-eq v4, v3, :cond_b

    .line 261
    .line 262
    add-int/lit8 v8, v8, 0x1

    .line 263
    .line 264
    goto :goto_5

    .line 265
    :cond_b
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    .line 266
    .line 267
    .line 268
    move-result v3

    .line 269
    if-ge v8, v3, :cond_c

    .line 270
    .line 271
    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 272
    .line 273
    .line 274
    move-result-object v3

    .line 275
    check-cast v3, Lh0/j;

    .line 276
    .line 277
    iget-object v3, v3, Lo0/a;->d:LV/o;

    .line 278
    .line 279
    goto :goto_6

    .line 280
    :cond_c
    iget-object v3, v5, Lh0/q;->L:LV/o;

    .line 281
    .line 282
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 283
    .line 284
    .line 285
    :goto_6
    invoke-virtual {v7, v3}, LV/o;->e(LV/o;)LV/o;

    .line 286
    .line 287
    .line 288
    move-result-object v7

    .line 289
    :cond_d
    iput-object v7, v1, LB/c;->i:Ljava/lang/Object;

    .line 290
    .line 291
    :cond_e
    move v4, v2

    .line 292
    goto :goto_8

    .line 293
    :cond_f
    :goto_7
    const/4 v4, -0x3

    .line 294
    :goto_8
    return v4
.end method

.method public final z()V
    .locals 4

    .line 1
    iget v0, p0, Lh0/m;->i:I

    .line 2
    .line 3
    iget-object v1, p0, Lh0/m;->h:Lh0/q;

    .line 4
    .line 5
    const/4 v2, -0x2

    .line 6
    if-eq v0, v2, :cond_3

    .line 7
    .line 8
    const/4 v2, -0x1

    .line 9
    if-ne v0, v2, :cond_0

    .line 10
    .line 11
    invoke-virtual {v1}, Lh0/q;->E()V

    .line 12
    .line 13
    .line 14
    goto :goto_0

    .line 15
    :cond_0
    const/4 v2, -0x3

    .line 16
    if-eq v0, v2, :cond_2

    .line 17
    .line 18
    invoke-virtual {v1}, Lh0/q;->E()V

    .line 19
    .line 20
    .line 21
    iget-object v1, v1, Lh0/q;->B:[Lh0/p;

    .line 22
    .line 23
    aget-object v0, v1, v0

    .line 24
    .line 25
    iget-object v1, v0, Ln0/X;->h:LE/d;

    .line 26
    .line 27
    if-eqz v1, :cond_2

    .line 28
    .line 29
    invoke-virtual {v1}, LE/d;->D()I

    .line 30
    .line 31
    .line 32
    move-result v1

    .line 33
    const/4 v2, 0x1

    .line 34
    if-eq v1, v2, :cond_1

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_1
    iget-object v0, v0, Ln0/X;->h:LE/d;

    .line 38
    .line 39
    invoke-virtual {v0}, LE/d;->B()Lg0/b;

    .line 40
    .line 41
    .line 42
    move-result-object v0

    .line 43
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 44
    .line 45
    .line 46
    throw v0

    .line 47
    :cond_2
    :goto_0
    return-void

    .line 48
    :cond_3
    new-instance v0, Lh0/t;

    .line 49
    .line 50
    invoke-virtual {v1}, Lh0/q;->u()V

    .line 51
    .line 52
    .line 53
    iget-object v1, v1, Lh0/q;->O:Ln0/f0;

    .line 54
    .line 55
    iget v2, p0, Lh0/m;->g:I

    .line 56
    .line 57
    invoke-virtual {v1, v2}, Ln0/f0;->a(I)LV/U;

    .line 58
    .line 59
    .line 60
    move-result-object v1

    .line 61
    iget-object v1, v1, LV/U;->d:[LV/o;

    .line 62
    .line 63
    const/4 v2, 0x0

    .line 64
    aget-object v1, v1, v2

    .line 65
    .line 66
    iget-object v1, v1, LV/o;->n:Ljava/lang/String;

    .line 67
    .line 68
    const-string v2, "Unable to bind a sample queue to TrackGroup with MIME type "

    .line 69
    .line 70
    const-string v3, "."

    .line 71
    .line 72
    invoke-static {v2, v1, v3}, LE/h;->n(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object v1

    .line 76
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 77
    .line 78
    .line 79
    throw v0
.end method
