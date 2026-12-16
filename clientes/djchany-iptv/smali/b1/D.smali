.class public final Lb1/D;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/n;


# instance fields
.field public final a:I

.field public final b:I

.field public final c:Ljava/util/List;

.field public final d:LY/q;

.field public final e:Landroid/util/SparseIntArray;

.field public final f:LB/l;

.field public final g:LS0/h;

.field public final h:Landroid/util/SparseArray;

.field public final i:Landroid/util/SparseBooleanArray;

.field public final j:Landroid/util/SparseBooleanArray;

.field public final k:Lb1/y;

.field public l:LA0/c;

.field public m:Lv0/p;

.field public n:I

.field public o:Z

.field public p:Z

.field public q:Z

.field public r:Lb1/G;

.field public s:I

.field public t:I


# direct methods
.method public constructor <init>(IILS0/h;LY/v;LB/l;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p5, p0, Lb1/D;->f:LB/l;

    .line 5
    .line 6
    iput p1, p0, Lb1/D;->a:I

    .line 7
    .line 8
    iput p2, p0, Lb1/D;->b:I

    .line 9
    .line 10
    iput-object p3, p0, Lb1/D;->g:LS0/h;

    .line 11
    .line 12
    const/4 p2, 0x1

    .line 13
    if-eq p1, p2, :cond_1

    .line 14
    .line 15
    const/4 p2, 0x2

    .line 16
    if-ne p1, p2, :cond_0

    .line 17
    .line 18
    goto :goto_0

    .line 19
    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    .line 20
    .line 21
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 22
    .line 23
    .line 24
    iput-object p1, p0, Lb1/D;->c:Ljava/util/List;

    .line 25
    .line 26
    invoke-virtual {p1, p4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    goto :goto_1

    .line 30
    :cond_1
    :goto_0
    invoke-static {p4}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    iput-object p1, p0, Lb1/D;->c:Ljava/util/List;

    .line 35
    .line 36
    :goto_1
    new-instance p1, LY/q;

    .line 37
    .line 38
    const/16 p2, 0x24b8

    .line 39
    .line 40
    new-array p2, p2, [B

    .line 41
    .line 42
    const/4 p3, 0x0

    .line 43
    invoke-direct {p1, p2, p3}, LY/q;-><init>([BI)V

    .line 44
    .line 45
    .line 46
    iput-object p1, p0, Lb1/D;->d:LY/q;

    .line 47
    .line 48
    new-instance p1, Landroid/util/SparseBooleanArray;

    .line 49
    .line 50
    invoke-direct {p1}, Landroid/util/SparseBooleanArray;-><init>()V

    .line 51
    .line 52
    .line 53
    iput-object p1, p0, Lb1/D;->i:Landroid/util/SparseBooleanArray;

    .line 54
    .line 55
    new-instance p2, Landroid/util/SparseBooleanArray;

    .line 56
    .line 57
    invoke-direct {p2}, Landroid/util/SparseBooleanArray;-><init>()V

    .line 58
    .line 59
    .line 60
    iput-object p2, p0, Lb1/D;->j:Landroid/util/SparseBooleanArray;

    .line 61
    .line 62
    new-instance p2, Landroid/util/SparseArray;

    .line 63
    .line 64
    invoke-direct {p2}, Landroid/util/SparseArray;-><init>()V

    .line 65
    .line 66
    .line 67
    iput-object p2, p0, Lb1/D;->h:Landroid/util/SparseArray;

    .line 68
    .line 69
    new-instance p4, Landroid/util/SparseIntArray;

    .line 70
    .line 71
    invoke-direct {p4}, Landroid/util/SparseIntArray;-><init>()V

    .line 72
    .line 73
    .line 74
    iput-object p4, p0, Lb1/D;->e:Landroid/util/SparseIntArray;

    .line 75
    .line 76
    new-instance p4, Lb1/y;

    .line 77
    .line 78
    const/4 p5, 0x1

    .line 79
    invoke-direct {p4, p5}, Lb1/y;-><init>(I)V

    .line 80
    .line 81
    .line 82
    iput-object p4, p0, Lb1/D;->k:Lb1/y;

    .line 83
    .line 84
    sget-object p4, Lv0/p;->f:Lf1/d;

    .line 85
    .line 86
    iput-object p4, p0, Lb1/D;->m:Lv0/p;

    .line 87
    .line 88
    const/4 p4, -0x1

    .line 89
    iput p4, p0, Lb1/D;->t:I

    .line 90
    .line 91
    invoke-virtual {p1}, Landroid/util/SparseBooleanArray;->clear()V

    .line 92
    .line 93
    .line 94
    invoke-virtual {p2}, Landroid/util/SparseArray;->clear()V

    .line 95
    .line 96
    .line 97
    new-instance p1, Landroid/util/SparseArray;

    .line 98
    .line 99
    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    .line 100
    .line 101
    .line 102
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    .line 103
    .line 104
    .line 105
    move-result p4

    .line 106
    const/4 p5, 0x0

    .line 107
    :goto_2
    if-ge p5, p4, :cond_2

    .line 108
    .line 109
    invoke-virtual {p1, p5}, Landroid/util/SparseArray;->keyAt(I)I

    .line 110
    .line 111
    .line 112
    move-result v0

    .line 113
    invoke-virtual {p1, p5}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 114
    .line 115
    .line 116
    move-result-object v1

    .line 117
    check-cast v1, Lb1/G;

    .line 118
    .line 119
    invoke-virtual {p2, v0, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 120
    .line 121
    .line 122
    add-int/lit8 p5, p5, 0x1

    .line 123
    .line 124
    goto :goto_2

    .line 125
    :cond_2
    new-instance p1, Lb1/C;

    .line 126
    .line 127
    new-instance p4, LB/c;

    .line 128
    .line 129
    invoke-direct {p4, p0}, LB/c;-><init>(Lb1/D;)V

    .line 130
    .line 131
    .line 132
    invoke-direct {p1, p4}, Lb1/C;-><init>(Lb1/B;)V

    .line 133
    .line 134
    .line 135
    invoke-virtual {p2, p3, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 136
    .line 137
    .line 138
    const/4 p1, 0x0

    .line 139
    iput-object p1, p0, Lb1/D;->r:Lb1/G;

    .line 140
    .line 141
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 0

    .line 1
    return-void
.end method

.method public final c(Lv0/o;LV/r;)I
    .locals 27

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    move-object/from16 v2, p1

    .line 6
    .line 7
    check-cast v2, Lv0/k;

    .line 8
    .line 9
    iget-wide v14, v2, Lv0/k;->i:J

    .line 10
    .line 11
    const/4 v2, 0x0

    .line 12
    const/4 v12, 0x1

    .line 13
    iget v13, v0, Lb1/D;->a:I

    .line 14
    .line 15
    const/4 v10, 0x2

    .line 16
    if-ne v13, v10, :cond_0

    .line 17
    .line 18
    const/16 v17, 0x1

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_0
    const/16 v17, 0x0

    .line 22
    .line 23
    :goto_0
    iget-boolean v3, v0, Lb1/D;->o:Z

    .line 24
    .line 25
    const/16 v11, 0x47

    .line 26
    .line 27
    const-wide/16 v18, -0x1

    .line 28
    .line 29
    if-eqz v3, :cond_14

    .line 30
    .line 31
    iget-object v5, v0, Lb1/D;->k:Lb1/y;

    .line 32
    .line 33
    cmp-long v6, v14, v18

    .line 34
    .line 35
    if-eqz v6, :cond_10

    .line 36
    .line 37
    if-nez v17, :cond_10

    .line 38
    .line 39
    iget-boolean v6, v5, Lb1/y;->d:Z

    .line 40
    .line 41
    if-nez v6, :cond_10

    .line 42
    .line 43
    iget v6, v0, Lb1/D;->t:I

    .line 44
    .line 45
    if-gtz v6, :cond_1

    .line 46
    .line 47
    move-object/from16 v1, p1

    .line 48
    .line 49
    check-cast v1, Lv0/k;

    .line 50
    .line 51
    invoke-virtual {v5, v1}, Lb1/y;->a(Lv0/k;)V

    .line 52
    .line 53
    .line 54
    goto/16 :goto_9

    .line 55
    .line 56
    :cond_1
    iget-boolean v7, v5, Lb1/y;->f:Z

    .line 57
    .line 58
    iget-object v8, v5, Lb1/y;->c:LY/q;

    .line 59
    .line 60
    const v9, 0x1b8a0

    .line 61
    .line 62
    .line 63
    if-nez v7, :cond_8

    .line 64
    .line 65
    move-object/from16 v7, p1

    .line 66
    .line 67
    check-cast v7, Lv0/k;

    .line 68
    .line 69
    int-to-long v9, v9

    .line 70
    iget-wide v13, v7, Lv0/k;->i:J

    .line 71
    .line 72
    invoke-static {v9, v10, v13, v14}, Ljava/lang/Math;->min(JJ)J

    .line 73
    .line 74
    .line 75
    move-result-wide v9

    .line 76
    long-to-int v10, v9

    .line 77
    int-to-long v3, v10

    .line 78
    sub-long/2addr v13, v3

    .line 79
    iget-wide v3, v7, Lv0/k;->j:J

    .line 80
    .line 81
    cmp-long v9, v3, v13

    .line 82
    .line 83
    if-eqz v9, :cond_2

    .line 84
    .line 85
    iput-wide v13, v1, LV/r;->a:J

    .line 86
    .line 87
    :goto_1
    const/4 v2, 0x1

    .line 88
    goto/16 :goto_9

    .line 89
    .line 90
    :cond_2
    invoke-virtual {v8, v10}, LY/q;->D(I)V

    .line 91
    .line 92
    .line 93
    iput v2, v7, Lv0/k;->l:I

    .line 94
    .line 95
    iget-object v1, v8, LY/q;->a:[B

    .line 96
    .line 97
    invoke-virtual {v7, v1, v2, v10, v2}, Lv0/k;->g([BIIZ)Z

    .line 98
    .line 99
    .line 100
    iget v1, v8, LY/q;->b:I

    .line 101
    .line 102
    iget v3, v8, LY/q;->c:I

    .line 103
    .line 104
    add-int/lit16 v4, v3, -0xbc

    .line 105
    .line 106
    :goto_2
    if-lt v4, v1, :cond_7

    .line 107
    .line 108
    iget-object v7, v8, LY/q;->a:[B

    .line 109
    .line 110
    const/4 v9, -0x4

    .line 111
    const/4 v10, 0x0

    .line 112
    :goto_3
    const/4 v13, 0x4

    .line 113
    if-gt v9, v13, :cond_6

    .line 114
    .line 115
    mul-int/lit16 v13, v9, 0xbc

    .line 116
    .line 117
    add-int/2addr v13, v4

    .line 118
    if-lt v13, v1, :cond_4

    .line 119
    .line 120
    if-ge v13, v3, :cond_4

    .line 121
    .line 122
    aget-byte v13, v7, v13

    .line 123
    .line 124
    if-eq v13, v11, :cond_3

    .line 125
    .line 126
    goto :goto_4

    .line 127
    :cond_3
    add-int/2addr v10, v12

    .line 128
    const/4 v13, 0x5

    .line 129
    if-ne v10, v13, :cond_5

    .line 130
    .line 131
    invoke-static {v8, v4, v6}, Landroid/support/v4/media/session/b;->O(LY/q;II)J

    .line 132
    .line 133
    .line 134
    move-result-wide v9

    .line 135
    const-wide v13, -0x7fffffffffffffffL    # -4.9E-324

    .line 136
    .line 137
    .line 138
    .line 139
    .line 140
    cmp-long v7, v9, v13

    .line 141
    .line 142
    if-eqz v7, :cond_6

    .line 143
    .line 144
    move-wide v3, v9

    .line 145
    goto :goto_5

    .line 146
    :cond_4
    :goto_4
    const/4 v10, 0x0

    .line 147
    :cond_5
    add-int/lit8 v9, v9, 0x1

    .line 148
    .line 149
    goto :goto_3

    .line 150
    :cond_6
    add-int/lit8 v4, v4, -0x1

    .line 151
    .line 152
    goto :goto_2

    .line 153
    :cond_7
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    :goto_5
    iput-wide v3, v5, Lb1/y;->h:J

    .line 159
    .line 160
    iput-boolean v12, v5, Lb1/y;->f:Z

    .line 161
    .line 162
    goto/16 :goto_9

    .line 163
    .line 164
    :cond_8
    iget-wide v3, v5, Lb1/y;->h:J

    .line 165
    .line 166
    const-wide v13, -0x7fffffffffffffffL    # -4.9E-324

    .line 167
    .line 168
    .line 169
    .line 170
    .line 171
    cmp-long v7, v3, v13

    .line 172
    .line 173
    if-nez v7, :cond_9

    .line 174
    .line 175
    move-object/from16 v1, p1

    .line 176
    .line 177
    check-cast v1, Lv0/k;

    .line 178
    .line 179
    invoke-virtual {v5, v1}, Lb1/y;->a(Lv0/k;)V

    .line 180
    .line 181
    .line 182
    goto/16 :goto_9

    .line 183
    .line 184
    :cond_9
    iget-boolean v3, v5, Lb1/y;->e:Z

    .line 185
    .line 186
    if-nez v3, :cond_e

    .line 187
    .line 188
    int-to-long v3, v9

    .line 189
    move-object/from16 v7, p1

    .line 190
    .line 191
    check-cast v7, Lv0/k;

    .line 192
    .line 193
    iget-wide v9, v7, Lv0/k;->i:J

    .line 194
    .line 195
    invoke-static {v3, v4, v9, v10}, Ljava/lang/Math;->min(JJ)J

    .line 196
    .line 197
    .line 198
    move-result-wide v3

    .line 199
    long-to-int v4, v3

    .line 200
    iget-wide v9, v7, Lv0/k;->j:J

    .line 201
    .line 202
    int-to-long v13, v2

    .line 203
    cmp-long v3, v9, v13

    .line 204
    .line 205
    if-eqz v3, :cond_a

    .line 206
    .line 207
    iput-wide v13, v1, LV/r;->a:J

    .line 208
    .line 209
    goto :goto_1

    .line 210
    :cond_a
    invoke-virtual {v8, v4}, LY/q;->D(I)V

    .line 211
    .line 212
    .line 213
    iput v2, v7, Lv0/k;->l:I

    .line 214
    .line 215
    iget-object v1, v8, LY/q;->a:[B

    .line 216
    .line 217
    invoke-virtual {v7, v1, v2, v4, v2}, Lv0/k;->g([BIIZ)Z

    .line 218
    .line 219
    .line 220
    iget v1, v8, LY/q;->b:I

    .line 221
    .line 222
    iget v3, v8, LY/q;->c:I

    .line 223
    .line 224
    :goto_6
    if-ge v1, v3, :cond_d

    .line 225
    .line 226
    iget-object v4, v8, LY/q;->a:[B

    .line 227
    .line 228
    aget-byte v4, v4, v1

    .line 229
    .line 230
    if-eq v4, v11, :cond_b

    .line 231
    .line 232
    goto :goto_7

    .line 233
    :cond_b
    invoke-static {v8, v1, v6}, Landroid/support/v4/media/session/b;->O(LY/q;II)J

    .line 234
    .line 235
    .line 236
    move-result-wide v9

    .line 237
    const-wide v13, -0x7fffffffffffffffL    # -4.9E-324

    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    cmp-long v4, v9, v13

    .line 243
    .line 244
    if-eqz v4, :cond_c

    .line 245
    .line 246
    move-wide v3, v9

    .line 247
    goto :goto_8

    .line 248
    :cond_c
    :goto_7
    add-int/lit8 v1, v1, 0x1

    .line 249
    .line 250
    goto :goto_6

    .line 251
    :cond_d
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    :goto_8
    iput-wide v3, v5, Lb1/y;->g:J

    .line 257
    .line 258
    iput-boolean v12, v5, Lb1/y;->e:Z

    .line 259
    .line 260
    goto :goto_9

    .line 261
    :cond_e
    iget-wide v3, v5, Lb1/y;->g:J

    .line 262
    .line 263
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    .line 264
    .line 265
    .line 266
    .line 267
    .line 268
    cmp-long v1, v3, v6

    .line 269
    .line 270
    if-nez v1, :cond_f

    .line 271
    .line 272
    move-object/from16 v1, p1

    .line 273
    .line 274
    check-cast v1, Lv0/k;

    .line 275
    .line 276
    invoke-virtual {v5, v1}, Lb1/y;->a(Lv0/k;)V

    .line 277
    .line 278
    .line 279
    goto :goto_9

    .line 280
    :cond_f
    iget-object v1, v5, Lb1/y;->b:LY/v;

    .line 281
    .line 282
    invoke-virtual {v1, v3, v4}, LY/v;->b(J)J

    .line 283
    .line 284
    .line 285
    move-result-wide v3

    .line 286
    iget-wide v6, v5, Lb1/y;->h:J

    .line 287
    .line 288
    invoke-virtual {v1, v6, v7}, LY/v;->c(J)J

    .line 289
    .line 290
    .line 291
    move-result-wide v6

    .line 292
    sub-long/2addr v6, v3

    .line 293
    iput-wide v6, v5, Lb1/y;->i:J

    .line 294
    .line 295
    move-object/from16 v1, p1

    .line 296
    .line 297
    check-cast v1, Lv0/k;

    .line 298
    .line 299
    invoke-virtual {v5, v1}, Lb1/y;->a(Lv0/k;)V

    .line 300
    .line 301
    .line 302
    :goto_9
    return v2

    .line 303
    :cond_10
    iget-boolean v3, v0, Lb1/D;->p:Z

    .line 304
    .line 305
    if-nez v3, :cond_12

    .line 306
    .line 307
    iput-boolean v12, v0, Lb1/D;->p:Z

    .line 308
    .line 309
    iget-wide v6, v5, Lb1/y;->i:J

    .line 310
    .line 311
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    .line 312
    .line 313
    .line 314
    .line 315
    .line 316
    cmp-long v8, v6, v3

    .line 317
    .line 318
    if-eqz v8, :cond_11

    .line 319
    .line 320
    new-instance v8, LA0/c;

    .line 321
    .line 322
    iget v3, v0, Lb1/D;->t:I

    .line 323
    .line 324
    new-instance v4, Lf1/d;

    .line 325
    .line 326
    const/16 v9, 0x11

    .line 327
    .line 328
    invoke-direct {v4, v9}, Lf1/d;-><init>(I)V

    .line 329
    .line 330
    .line 331
    new-instance v9, LA0/b;

    .line 332
    .line 333
    iget-object v5, v5, Lb1/y;->b:LY/v;

    .line 334
    .line 335
    invoke-direct {v9, v3, v5}, LA0/b;-><init>(ILY/v;)V

    .line 336
    .line 337
    .line 338
    const-wide/16 v20, 0x1

    .line 339
    .line 340
    add-long v20, v6, v20

    .line 341
    .line 342
    const/16 v16, 0x3ac

    .line 343
    .line 344
    const-wide/16 v22, 0x0

    .line 345
    .line 346
    const-wide/16 v24, 0xbc

    .line 347
    .line 348
    move-object v3, v8

    .line 349
    move-object v5, v9

    .line 350
    move-object v2, v8

    .line 351
    move-wide/from16 v8, v20

    .line 352
    .line 353
    move-wide/from16 v10, v22

    .line 354
    .line 355
    move/from16 v26, v13

    .line 356
    .line 357
    move-wide v12, v14

    .line 358
    move-wide/from16 v20, v14

    .line 359
    .line 360
    move-wide/from16 v14, v24

    .line 361
    .line 362
    invoke-direct/range {v3 .. v16}, LA0/c;-><init>(Lv0/f;Lv0/h;JJJJJI)V

    .line 363
    .line 364
    .line 365
    iput-object v2, v0, Lb1/D;->l:LA0/c;

    .line 366
    .line 367
    iget-object v3, v0, Lb1/D;->m:Lv0/p;

    .line 368
    .line 369
    iget-object v2, v2, LA0/c;->a:Lv0/d;

    .line 370
    .line 371
    invoke-interface {v3, v2}, Lv0/p;->v(Lv0/z;)V

    .line 372
    .line 373
    .line 374
    goto :goto_a

    .line 375
    :cond_11
    move/from16 v26, v13

    .line 376
    .line 377
    move-wide/from16 v20, v14

    .line 378
    .line 379
    iget-object v2, v0, Lb1/D;->m:Lv0/p;

    .line 380
    .line 381
    new-instance v3, Lv0/r;

    .line 382
    .line 383
    invoke-direct {v3, v6, v7}, Lv0/r;-><init>(J)V

    .line 384
    .line 385
    .line 386
    invoke-interface {v2, v3}, Lv0/p;->v(Lv0/z;)V

    .line 387
    .line 388
    .line 389
    goto :goto_a

    .line 390
    :cond_12
    move/from16 v26, v13

    .line 391
    .line 392
    move-wide/from16 v20, v14

    .line 393
    .line 394
    :goto_a
    iget-boolean v2, v0, Lb1/D;->q:Z

    .line 395
    .line 396
    if-eqz v2, :cond_13

    .line 397
    .line 398
    const/4 v2, 0x0

    .line 399
    iput-boolean v2, v0, Lb1/D;->q:Z

    .line 400
    .line 401
    const-wide/16 v2, 0x0

    .line 402
    .line 403
    invoke-virtual {v0, v2, v3, v2, v3}, Lb1/D;->i(JJ)V

    .line 404
    .line 405
    .line 406
    move-object/from16 v4, p1

    .line 407
    .line 408
    check-cast v4, Lv0/k;

    .line 409
    .line 410
    iget-wide v4, v4, Lv0/k;->j:J

    .line 411
    .line 412
    cmp-long v6, v4, v2

    .line 413
    .line 414
    if-eqz v6, :cond_13

    .line 415
    .line 416
    iput-wide v2, v1, LV/r;->a:J

    .line 417
    .line 418
    const/4 v2, 0x1

    .line 419
    return v2

    .line 420
    :cond_13
    const/4 v2, 0x1

    .line 421
    iget-object v3, v0, Lb1/D;->l:LA0/c;

    .line 422
    .line 423
    if-eqz v3, :cond_15

    .line 424
    .line 425
    iget-object v4, v3, LA0/c;->c:Lv0/e;

    .line 426
    .line 427
    if-eqz v4, :cond_15

    .line 428
    .line 429
    move-object/from16 v2, p1

    .line 430
    .line 431
    check-cast v2, Lv0/k;

    .line 432
    .line 433
    invoke-virtual {v3, v2, v1}, LA0/c;->b(Lv0/k;LV/r;)I

    .line 434
    .line 435
    .line 436
    move-result v1

    .line 437
    return v1

    .line 438
    :cond_14
    move/from16 v26, v13

    .line 439
    .line 440
    move-wide/from16 v20, v14

    .line 441
    .line 442
    const/4 v2, 0x1

    .line 443
    :cond_15
    iget-object v1, v0, Lb1/D;->d:LY/q;

    .line 444
    .line 445
    iget-object v3, v1, LY/q;->a:[B

    .line 446
    .line 447
    iget v4, v1, LY/q;->b:I

    .line 448
    .line 449
    rsub-int v4, v4, 0x24b8

    .line 450
    .line 451
    const/16 v5, 0xbc

    .line 452
    .line 453
    if-ge v4, v5, :cond_17

    .line 454
    .line 455
    invoke-virtual {v1}, LY/q;->a()I

    .line 456
    .line 457
    .line 458
    move-result v4

    .line 459
    if-lez v4, :cond_16

    .line 460
    .line 461
    iget v6, v1, LY/q;->b:I

    .line 462
    .line 463
    const/4 v7, 0x0

    .line 464
    invoke-static {v3, v6, v3, v7, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 465
    .line 466
    .line 467
    :cond_16
    invoke-virtual {v1, v3, v4}, LY/q;->E([BI)V

    .line 468
    .line 469
    .line 470
    :cond_17
    :goto_b
    invoke-virtual {v1}, LY/q;->a()I

    .line 471
    .line 472
    .line 473
    move-result v4

    .line 474
    iget-object v6, v0, Lb1/D;->h:Landroid/util/SparseArray;

    .line 475
    .line 476
    if-ge v4, v5, :cond_1c

    .line 477
    .line 478
    iget v4, v1, LY/q;->c:I

    .line 479
    .line 480
    rsub-int v7, v4, 0x24b8

    .line 481
    .line 482
    move-object/from16 v8, p1

    .line 483
    .line 484
    check-cast v8, Lv0/k;

    .line 485
    .line 486
    invoke-virtual {v8, v3, v4, v7}, Lv0/k;->m([BII)I

    .line 487
    .line 488
    .line 489
    move-result v7

    .line 490
    const/4 v8, -0x1

    .line 491
    if-ne v7, v8, :cond_1b

    .line 492
    .line 493
    const/4 v1, 0x0

    .line 494
    :goto_c
    invoke-virtual {v6}, Landroid/util/SparseArray;->size()I

    .line 495
    .line 496
    .line 497
    move-result v3

    .line 498
    if-ge v1, v3, :cond_1a

    .line 499
    .line 500
    invoke-virtual {v6, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 501
    .line 502
    .line 503
    move-result-object v3

    .line 504
    check-cast v3, Lb1/G;

    .line 505
    .line 506
    instance-of v4, v3, Lb1/x;

    .line 507
    .line 508
    if-eqz v4, :cond_19

    .line 509
    .line 510
    check-cast v3, Lb1/x;

    .line 511
    .line 512
    iget v4, v3, Lb1/x;->c:I

    .line 513
    .line 514
    const/4 v5, 0x3

    .line 515
    if-ne v4, v5, :cond_19

    .line 516
    .line 517
    iget v4, v3, Lb1/x;->j:I

    .line 518
    .line 519
    if-ne v4, v8, :cond_19

    .line 520
    .line 521
    if-eqz v17, :cond_18

    .line 522
    .line 523
    iget-object v4, v3, Lb1/x;->a:Lb1/h;

    .line 524
    .line 525
    instance-of v4, v4, Lb1/j;

    .line 526
    .line 527
    if-nez v4, :cond_19

    .line 528
    .line 529
    :cond_18
    new-instance v4, LY/q;

    .line 530
    .line 531
    invoke-direct {v4}, LY/q;-><init>()V

    .line 532
    .line 533
    .line 534
    invoke-virtual {v3, v2, v4}, Lb1/x;->b(ILY/q;)V

    .line 535
    .line 536
    .line 537
    :cond_19
    add-int/lit8 v1, v1, 0x1

    .line 538
    .line 539
    goto :goto_c

    .line 540
    :cond_1a
    return v8

    .line 541
    :cond_1b
    add-int/2addr v4, v7

    .line 542
    invoke-virtual {v1, v4}, LY/q;->F(I)V

    .line 543
    .line 544
    .line 545
    goto :goto_b

    .line 546
    :cond_1c
    iget v3, v1, LY/q;->b:I

    .line 547
    .line 548
    iget v4, v1, LY/q;->c:I

    .line 549
    .line 550
    iget-object v5, v1, LY/q;->a:[B

    .line 551
    .line 552
    move v7, v3

    .line 553
    :goto_d
    if-ge v7, v4, :cond_1d

    .line 554
    .line 555
    aget-byte v8, v5, v7

    .line 556
    .line 557
    const/16 v9, 0x47

    .line 558
    .line 559
    if-eq v8, v9, :cond_1d

    .line 560
    .line 561
    add-int/lit8 v7, v7, 0x1

    .line 562
    .line 563
    goto :goto_d

    .line 564
    :cond_1d
    invoke-virtual {v1, v7}, LY/q;->G(I)V

    .line 565
    .line 566
    .line 567
    add-int/lit16 v5, v7, 0xbc

    .line 568
    .line 569
    const/4 v8, 0x0

    .line 570
    if-le v5, v4, :cond_20

    .line 571
    .line 572
    iget v4, v0, Lb1/D;->s:I

    .line 573
    .line 574
    sub-int/2addr v7, v3

    .line 575
    add-int/2addr v7, v4

    .line 576
    iput v7, v0, Lb1/D;->s:I

    .line 577
    .line 578
    move/from16 v3, v26

    .line 579
    .line 580
    const/4 v4, 0x2

    .line 581
    if-ne v3, v4, :cond_1e

    .line 582
    .line 583
    const/16 v9, 0x178

    .line 584
    .line 585
    if-gt v7, v9, :cond_1f

    .line 586
    .line 587
    :cond_1e
    const/4 v7, 0x0

    .line 588
    goto :goto_e

    .line 589
    :cond_1f
    const-string v1, "Cannot find sync byte. Most likely not a Transport Stream."

    .line 590
    .line 591
    invoke-static {v8, v1}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 592
    .line 593
    .line 594
    move-result-object v1

    .line 595
    throw v1

    .line 596
    :cond_20
    move/from16 v3, v26

    .line 597
    .line 598
    const/4 v4, 0x2

    .line 599
    const/4 v7, 0x0

    .line 600
    iput v7, v0, Lb1/D;->s:I

    .line 601
    .line 602
    :goto_e
    iget v9, v1, LY/q;->c:I

    .line 603
    .line 604
    if-le v5, v9, :cond_21

    .line 605
    .line 606
    return v7

    .line 607
    :cond_21
    invoke-virtual {v1}, LY/q;->h()I

    .line 608
    .line 609
    .line 610
    move-result v10

    .line 611
    const/high16 v11, 0x800000

    .line 612
    .line 613
    and-int/2addr v11, v10

    .line 614
    if-eqz v11, :cond_22

    .line 615
    .line 616
    invoke-virtual {v1, v5}, LY/q;->G(I)V

    .line 617
    .line 618
    .line 619
    return v7

    .line 620
    :cond_22
    const/high16 v7, 0x400000

    .line 621
    .line 622
    and-int/2addr v7, v10

    .line 623
    if-eqz v7, :cond_23

    .line 624
    .line 625
    const/4 v12, 0x1

    .line 626
    goto :goto_f

    .line 627
    :cond_23
    const/4 v12, 0x0

    .line 628
    :goto_f
    const v7, 0x1fff00

    .line 629
    .line 630
    .line 631
    and-int/2addr v7, v10

    .line 632
    shr-int/lit8 v7, v7, 0x8

    .line 633
    .line 634
    and-int/lit8 v11, v10, 0x20

    .line 635
    .line 636
    if-eqz v11, :cond_24

    .line 637
    .line 638
    const/4 v11, 0x1

    .line 639
    goto :goto_10

    .line 640
    :cond_24
    const/4 v11, 0x0

    .line 641
    :goto_10
    and-int/lit8 v13, v10, 0x10

    .line 642
    .line 643
    if-eqz v13, :cond_25

    .line 644
    .line 645
    invoke-virtual {v6, v7}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 646
    .line 647
    .line 648
    move-result-object v6

    .line 649
    move-object v8, v6

    .line 650
    check-cast v8, Lb1/G;

    .line 651
    .line 652
    :cond_25
    if-nez v8, :cond_26

    .line 653
    .line 654
    invoke-virtual {v1, v5}, LY/q;->G(I)V

    .line 655
    .line 656
    .line 657
    const/4 v6, 0x0

    .line 658
    return v6

    .line 659
    :cond_26
    const/4 v6, 0x0

    .line 660
    if-eq v3, v4, :cond_28

    .line 661
    .line 662
    and-int/lit8 v10, v10, 0xf

    .line 663
    .line 664
    iget-object v13, v0, Lb1/D;->e:Landroid/util/SparseIntArray;

    .line 665
    .line 666
    add-int/lit8 v14, v10, -0x1

    .line 667
    .line 668
    invoke-virtual {v13, v7, v14}, Landroid/util/SparseIntArray;->get(II)I

    .line 669
    .line 670
    .line 671
    move-result v14

    .line 672
    invoke-virtual {v13, v7, v10}, Landroid/util/SparseIntArray;->put(II)V

    .line 673
    .line 674
    .line 675
    if-ne v14, v10, :cond_27

    .line 676
    .line 677
    invoke-virtual {v1, v5}, LY/q;->G(I)V

    .line 678
    .line 679
    .line 680
    return v6

    .line 681
    :cond_27
    add-int/2addr v14, v2

    .line 682
    and-int/lit8 v6, v14, 0xf

    .line 683
    .line 684
    if-eq v10, v6, :cond_28

    .line 685
    .line 686
    invoke-interface {v8}, Lb1/G;->a()V

    .line 687
    .line 688
    .line 689
    :cond_28
    if-eqz v11, :cond_2a

    .line 690
    .line 691
    invoke-virtual {v1}, LY/q;->u()I

    .line 692
    .line 693
    .line 694
    move-result v6

    .line 695
    invoke-virtual {v1}, LY/q;->u()I

    .line 696
    .line 697
    .line 698
    move-result v10

    .line 699
    and-int/lit8 v10, v10, 0x40

    .line 700
    .line 701
    if-eqz v10, :cond_29

    .line 702
    .line 703
    const/4 v10, 0x2

    .line 704
    goto :goto_11

    .line 705
    :cond_29
    const/4 v10, 0x0

    .line 706
    :goto_11
    or-int/2addr v12, v10

    .line 707
    sub-int/2addr v6, v2

    .line 708
    invoke-virtual {v1, v6}, LY/q;->H(I)V

    .line 709
    .line 710
    .line 711
    :cond_2a
    iget-boolean v6, v0, Lb1/D;->o:Z

    .line 712
    .line 713
    if-eq v3, v4, :cond_2b

    .line 714
    .line 715
    if-nez v6, :cond_2b

    .line 716
    .line 717
    iget-object v10, v0, Lb1/D;->j:Landroid/util/SparseBooleanArray;

    .line 718
    .line 719
    const/4 v11, 0x0

    .line 720
    invoke-virtual {v10, v7, v11}, Landroid/util/SparseBooleanArray;->get(IZ)Z

    .line 721
    .line 722
    .line 723
    move-result v7

    .line 724
    if-nez v7, :cond_2c

    .line 725
    .line 726
    :cond_2b
    invoke-virtual {v1, v5}, LY/q;->F(I)V

    .line 727
    .line 728
    .line 729
    invoke-interface {v8, v12, v1}, Lb1/G;->b(ILY/q;)V

    .line 730
    .line 731
    .line 732
    invoke-virtual {v1, v9}, LY/q;->F(I)V

    .line 733
    .line 734
    .line 735
    :cond_2c
    if-eq v3, v4, :cond_2d

    .line 736
    .line 737
    if-nez v6, :cond_2d

    .line 738
    .line 739
    iget-boolean v3, v0, Lb1/D;->o:Z

    .line 740
    .line 741
    if-eqz v3, :cond_2d

    .line 742
    .line 743
    cmp-long v3, v20, v18

    .line 744
    .line 745
    if-eqz v3, :cond_2d

    .line 746
    .line 747
    iput-boolean v2, v0, Lb1/D;->q:Z

    .line 748
    .line 749
    :cond_2d
    invoke-virtual {v1, v5}, LY/q;->G(I)V

    .line 750
    .line 751
    .line 752
    const/4 v1, 0x0

    .line 753
    return v1
.end method

.method public final d(Lv0/p;)V
    .locals 2

    .line 1
    iget v0, p0, Lb1/D;->b:I

    .line 2
    .line 3
    and-int/lit8 v0, v0, 0x1

    .line 4
    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    new-instance v0, LE/o;

    .line 8
    .line 9
    iget-object v1, p0, Lb1/D;->g:LS0/h;

    .line 10
    .line 11
    invoke-direct {v0, p1, v1}, LE/o;-><init>(Lv0/p;LS0/h;)V

    .line 12
    .line 13
    .line 14
    move-object p1, v0

    .line 15
    :cond_0
    iput-object p1, p0, Lb1/D;->m:Lv0/p;

    .line 16
    .line 17
    return-void
.end method

.method public final e()Lv0/n;
    .locals 0

    .line 1
    return-object p0
.end method

.method public final i(JJ)V
    .locals 11

    .line 1
    iget p1, p0, Lb1/D;->a:I

    .line 2
    .line 3
    const/4 p2, 0x2

    .line 4
    const/4 v0, 0x1

    .line 5
    const/4 v1, 0x0

    .line 6
    if-eq p1, p2, :cond_0

    .line 7
    .line 8
    const/4 p1, 0x1

    .line 9
    goto :goto_0

    .line 10
    :cond_0
    const/4 p1, 0x0

    .line 11
    :goto_0
    invoke-static {p1}, LY/l;->i(Z)V

    .line 12
    .line 13
    .line 14
    iget-object p1, p0, Lb1/D;->c:Ljava/util/List;

    .line 15
    .line 16
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 17
    .line 18
    .line 19
    move-result p2

    .line 20
    const/4 v2, 0x0

    .line 21
    :goto_1
    const-wide/16 v3, 0x0

    .line 22
    .line 23
    if-ge v2, p2, :cond_5

    .line 24
    .line 25
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v5

    .line 29
    check-cast v5, LY/v;

    .line 30
    .line 31
    invoke-virtual {v5}, LY/v;->e()J

    .line 32
    .line 33
    .line 34
    move-result-wide v6

    .line 35
    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
    cmp-long v10, v6, v8

    .line 41
    .line 42
    if-nez v10, :cond_1

    .line 43
    .line 44
    const/4 v6, 0x1

    .line 45
    goto :goto_2

    .line 46
    :cond_1
    const/4 v6, 0x0

    .line 47
    :goto_2
    if-nez v6, :cond_3

    .line 48
    .line 49
    invoke-virtual {v5}, LY/v;->d()J

    .line 50
    .line 51
    .line 52
    move-result-wide v6

    .line 53
    cmp-long v10, v6, v8

    .line 54
    .line 55
    if-eqz v10, :cond_2

    .line 56
    .line 57
    cmp-long v8, v6, v3

    .line 58
    .line 59
    if-eqz v8, :cond_2

    .line 60
    .line 61
    cmp-long v3, v6, p3

    .line 62
    .line 63
    if-eqz v3, :cond_2

    .line 64
    .line 65
    const/4 v6, 0x1

    .line 66
    goto :goto_3

    .line 67
    :cond_2
    const/4 v6, 0x0

    .line 68
    :cond_3
    :goto_3
    if-eqz v6, :cond_4

    .line 69
    .line 70
    invoke-virtual {v5, p3, p4}, LY/v;->g(J)V

    .line 71
    .line 72
    .line 73
    :cond_4
    add-int/lit8 v2, v2, 0x1

    .line 74
    .line 75
    goto :goto_1

    .line 76
    :cond_5
    cmp-long p1, p3, v3

    .line 77
    .line 78
    if-eqz p1, :cond_6

    .line 79
    .line 80
    iget-object p1, p0, Lb1/D;->l:LA0/c;

    .line 81
    .line 82
    if-eqz p1, :cond_6

    .line 83
    .line 84
    invoke-virtual {p1, p3, p4}, LA0/c;->d(J)V

    .line 85
    .line 86
    .line 87
    :cond_6
    iget-object p1, p0, Lb1/D;->d:LY/q;

    .line 88
    .line 89
    invoke-virtual {p1, v1}, LY/q;->D(I)V

    .line 90
    .line 91
    .line 92
    iget-object p1, p0, Lb1/D;->e:Landroid/util/SparseIntArray;

    .line 93
    .line 94
    invoke-virtual {p1}, Landroid/util/SparseIntArray;->clear()V

    .line 95
    .line 96
    .line 97
    const/4 p1, 0x0

    .line 98
    :goto_4
    iget-object p2, p0, Lb1/D;->h:Landroid/util/SparseArray;

    .line 99
    .line 100
    invoke-virtual {p2}, Landroid/util/SparseArray;->size()I

    .line 101
    .line 102
    .line 103
    move-result p3

    .line 104
    if-ge p1, p3, :cond_7

    .line 105
    .line 106
    invoke-virtual {p2, p1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    move-result-object p2

    .line 110
    check-cast p2, Lb1/G;

    .line 111
    .line 112
    invoke-interface {p2}, Lb1/G;->a()V

    .line 113
    .line 114
    .line 115
    add-int/lit8 p1, p1, 0x1

    .line 116
    .line 117
    goto :goto_4

    .line 118
    :cond_7
    iput v1, p0, Lb1/D;->s:I

    .line 119
    .line 120
    return-void
.end method

.method public final l(Lv0/o;)Z
    .locals 6

    .line 1
    iget-object v0, p0, Lb1/D;->d:LY/q;

    .line 2
    .line 3
    iget-object v0, v0, LY/q;->a:[B

    .line 4
    .line 5
    check-cast p1, Lv0/k;

    .line 6
    .line 7
    const/4 v1, 0x0

    .line 8
    const/16 v2, 0x3ac

    .line 9
    .line 10
    invoke-virtual {p1, v0, v1, v2, v1}, Lv0/k;->g([BIIZ)Z

    .line 11
    .line 12
    .line 13
    const/4 v2, 0x0

    .line 14
    :goto_0
    const/16 v3, 0xbc

    .line 15
    .line 16
    if-ge v2, v3, :cond_2

    .line 17
    .line 18
    const/4 v3, 0x0

    .line 19
    :goto_1
    const/4 v4, 0x5

    .line 20
    if-ge v3, v4, :cond_1

    .line 21
    .line 22
    mul-int/lit16 v4, v3, 0xbc

    .line 23
    .line 24
    add-int/2addr v4, v2

    .line 25
    aget-byte v4, v0, v4

    .line 26
    .line 27
    const/16 v5, 0x47

    .line 28
    .line 29
    if-eq v4, v5, :cond_0

    .line 30
    .line 31
    add-int/lit8 v2, v2, 0x1

    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_0
    add-int/lit8 v3, v3, 0x1

    .line 35
    .line 36
    goto :goto_1

    .line 37
    :cond_1
    invoke-virtual {p1, v2}, Lv0/k;->b(I)V

    .line 38
    .line 39
    .line 40
    const/4 p1, 0x1

    .line 41
    return p1

    .line 42
    :cond_2
    return v1
.end method

.method public final m()Ljava/util/List;
    .locals 1

    .line 1
    sget-object v0, LG1/G;->h:LG1/E;

    .line 2
    .line 3
    sget-object v0, LG1/Y;->k:LG1/Y;

    .line 4
    .line 5
    return-object v0
.end method
