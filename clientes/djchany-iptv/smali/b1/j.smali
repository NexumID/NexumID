.class public final Lb1/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lb1/h;


# static fields
.field public static final q:[D


# instance fields
.field public a:Ljava/lang/String;

.field public b:Lv0/F;

.field public final c:LB/c;

.field public final d:LY/q;

.field public final e:Lb1/w;

.field public final f:[Z

.field public final g:Lb1/i;

.field public h:J

.field public i:Z

.field public j:Z

.field public k:J

.field public l:J

.field public m:J

.field public n:J

.field public o:Z

.field public p:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    const/16 v0, 0x8

    .line 2
    .line 3
    new-array v0, v0, [D

    .line 4
    .line 5
    fill-array-data v0, :array_0

    .line 6
    .line 7
    .line 8
    sput-object v0, Lb1/j;->q:[D

    .line 9
    .line 10
    return-void

    .line 11
    :array_0
    .array-data 8
        0x4037f9dcb5112287L    # 23.976023976023978
        0x4038000000000000L    # 24.0
        0x4039000000000000L    # 25.0
        0x403df853e2556b28L    # 29.97002997002997
        0x403e000000000000L    # 30.0
        0x4049000000000000L    # 50.0
        0x404df853e2556b28L    # 59.94005994005994
        0x404e000000000000L    # 60.0
    .end array-data
.end method

.method public constructor <init>(LB/c;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lb1/j;->c:LB/c;

    .line 5
    .line 6
    const/4 v0, 0x4

    .line 7
    new-array v0, v0, [Z

    .line 8
    .line 9
    iput-object v0, p0, Lb1/j;->f:[Z

    .line 10
    .line 11
    new-instance v0, Lb1/i;

    .line 12
    .line 13
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 14
    .line 15
    .line 16
    const/16 v1, 0x80

    .line 17
    .line 18
    new-array v1, v1, [B

    .line 19
    .line 20
    iput-object v1, v0, Lb1/i;->d:[B

    .line 21
    .line 22
    iput-object v0, p0, Lb1/j;->g:Lb1/i;

    .line 23
    .line 24
    if-eqz p1, :cond_0

    .line 25
    .line 26
    new-instance p1, Lb1/w;

    .line 27
    .line 28
    const/16 v0, 0xb2

    .line 29
    .line 30
    invoke-direct {p1, v0}, Lb1/w;-><init>(I)V

    .line 31
    .line 32
    .line 33
    iput-object p1, p0, Lb1/j;->e:Lb1/w;

    .line 34
    .line 35
    new-instance p1, LY/q;

    .line 36
    .line 37
    invoke-direct {p1}, LY/q;-><init>()V

    .line 38
    .line 39
    .line 40
    iput-object p1, p0, Lb1/j;->d:LY/q;

    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_0
    const/4 p1, 0x0

    .line 44
    iput-object p1, p0, Lb1/j;->e:Lb1/w;

    .line 45
    .line 46
    iput-object p1, p0, Lb1/j;->d:LY/q;

    .line 47
    .line 48
    :goto_0
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 49
    .line 50
    .line 51
    .line 52
    .line 53
    iput-wide v0, p0, Lb1/j;->l:J

    .line 54
    .line 55
    iput-wide v0, p0, Lb1/j;->n:J

    .line 56
    .line 57
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 4

    .line 1
    iget-object v0, p0, Lb1/j;->f:[Z

    .line 2
    .line 3
    invoke-static {v0}, LZ/p;->a([Z)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lb1/j;->g:Lb1/i;

    .line 7
    .line 8
    const/4 v1, 0x0

    .line 9
    iput-boolean v1, v0, Lb1/i;->a:Z

    .line 10
    .line 11
    iput v1, v0, Lb1/i;->b:I

    .line 12
    .line 13
    iput v1, v0, Lb1/i;->c:I

    .line 14
    .line 15
    iget-object v0, p0, Lb1/j;->e:Lb1/w;

    .line 16
    .line 17
    if-eqz v0, :cond_0

    .line 18
    .line 19
    invoke-virtual {v0}, Lb1/w;->g()V

    .line 20
    .line 21
    .line 22
    :cond_0
    const-wide/16 v2, 0x0

    .line 23
    .line 24
    iput-wide v2, p0, Lb1/j;->h:J

    .line 25
    .line 26
    iput-boolean v1, p0, Lb1/j;->i:Z

    .line 27
    .line 28
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    iput-wide v0, p0, Lb1/j;->l:J

    .line 34
    .line 35
    iput-wide v0, p0, Lb1/j;->n:J

    .line 36
    .line 37
    return-void
.end method

.method public final c(LY/q;)V
    .locals 26

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    const/4 v3, 0x4

    .line 6
    const/4 v5, 0x3

    .line 7
    iget-object v6, v0, Lb1/j;->b:Lv0/F;

    .line 8
    .line 9
    invoke-static {v6}, LY/l;->j(Ljava/lang/Object;)V

    .line 10
    .line 11
    .line 12
    iget v6, v1, LY/q;->b:I

    .line 13
    .line 14
    iget v7, v1, LY/q;->c:I

    .line 15
    .line 16
    iget-object v8, v1, LY/q;->a:[B

    .line 17
    .line 18
    iget-wide v9, v0, Lb1/j;->h:J

    .line 19
    .line 20
    invoke-virtual/range {p1 .. p1}, LY/q;->a()I

    .line 21
    .line 22
    .line 23
    move-result v11

    .line 24
    int-to-long v11, v11

    .line 25
    add-long/2addr v9, v11

    .line 26
    iput-wide v9, v0, Lb1/j;->h:J

    .line 27
    .line 28
    iget-object v9, v0, Lb1/j;->b:Lv0/F;

    .line 29
    .line 30
    invoke-virtual/range {p1 .. p1}, LY/q;->a()I

    .line 31
    .line 32
    .line 33
    move-result v10

    .line 34
    invoke-interface {v9, v10, v1}, Lv0/F;->a(ILY/q;)V

    .line 35
    .line 36
    .line 37
    :goto_0
    iget-object v9, v0, Lb1/j;->f:[Z

    .line 38
    .line 39
    invoke-static {v8, v6, v7, v9}, LZ/p;->b([BII[Z)I

    .line 40
    .line 41
    .line 42
    move-result v9

    .line 43
    iget-object v10, v0, Lb1/j;->g:Lb1/i;

    .line 44
    .line 45
    iget-object v11, v0, Lb1/j;->e:Lb1/w;

    .line 46
    .line 47
    if-ne v9, v7, :cond_2

    .line 48
    .line 49
    iget-boolean v1, v0, Lb1/j;->j:Z

    .line 50
    .line 51
    if-nez v1, :cond_0

    .line 52
    .line 53
    invoke-virtual {v10, v8, v6, v7}, Lb1/i;->a([BII)V

    .line 54
    .line 55
    .line 56
    :cond_0
    if-eqz v11, :cond_1

    .line 57
    .line 58
    invoke-virtual {v11, v8, v6, v7}, Lb1/w;->a([BII)V

    .line 59
    .line 60
    .line 61
    :cond_1
    return-void

    .line 62
    :cond_2
    iget-object v12, v1, LY/q;->a:[B

    .line 63
    .line 64
    add-int/lit8 v13, v9, 0x3

    .line 65
    .line 66
    aget-byte v12, v12, v13

    .line 67
    .line 68
    and-int/lit16 v12, v12, 0xff

    .line 69
    .line 70
    sub-int v14, v9, v6

    .line 71
    .line 72
    iget-boolean v15, v0, Lb1/j;->j:Z

    .line 73
    .line 74
    const/4 v4, 0x0

    .line 75
    if-nez v15, :cond_d

    .line 76
    .line 77
    if-lez v14, :cond_3

    .line 78
    .line 79
    invoke-virtual {v10, v8, v6, v9}, Lb1/i;->a([BII)V

    .line 80
    .line 81
    .line 82
    :cond_3
    if-gez v14, :cond_4

    .line 83
    .line 84
    neg-int v15, v14

    .line 85
    goto :goto_1

    .line 86
    :cond_4
    const/4 v15, 0x0

    .line 87
    :goto_1
    iget-boolean v5, v10, Lb1/i;->a:Z

    .line 88
    .line 89
    if-eqz v5, :cond_b

    .line 90
    .line 91
    iget v5, v10, Lb1/i;->b:I

    .line 92
    .line 93
    sub-int/2addr v5, v15

    .line 94
    iput v5, v10, Lb1/i;->b:I

    .line 95
    .line 96
    iget v15, v10, Lb1/i;->c:I

    .line 97
    .line 98
    if-nez v15, :cond_5

    .line 99
    .line 100
    const/16 v15, 0xb5

    .line 101
    .line 102
    if-ne v12, v15, :cond_5

    .line 103
    .line 104
    iput v5, v10, Lb1/i;->c:I

    .line 105
    .line 106
    move/from16 v17, v7

    .line 107
    .line 108
    move/from16 v18, v13

    .line 109
    .line 110
    move v13, v6

    .line 111
    goto/16 :goto_6

    .line 112
    .line 113
    :cond_5
    iput-boolean v4, v10, Lb1/i;->a:Z

    .line 114
    .line 115
    iget-object v5, v0, Lb1/j;->a:Ljava/lang/String;

    .line 116
    .line 117
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 118
    .line 119
    .line 120
    iget-object v15, v10, Lb1/i;->d:[B

    .line 121
    .line 122
    iget v4, v10, Lb1/i;->b:I

    .line 123
    .line 124
    invoke-static {v15, v4}, Ljava/util/Arrays;->copyOf([BI)[B

    .line 125
    .line 126
    .line 127
    move-result-object v4

    .line 128
    aget-byte v15, v4, v3

    .line 129
    .line 130
    and-int/lit16 v15, v15, 0xff

    .line 131
    .line 132
    const/16 v16, 0x5

    .line 133
    .line 134
    aget-byte v2, v4, v16

    .line 135
    .line 136
    and-int/lit16 v3, v2, 0xff

    .line 137
    .line 138
    const/16 v17, 0x6

    .line 139
    .line 140
    move/from16 v18, v13

    .line 141
    .line 142
    aget-byte v13, v4, v17

    .line 143
    .line 144
    and-int/lit16 v13, v13, 0xff

    .line 145
    .line 146
    move/from16 v17, v7

    .line 147
    .line 148
    const/4 v7, 0x4

    .line 149
    shl-int/2addr v15, v7

    .line 150
    shr-int/2addr v3, v7

    .line 151
    or-int/2addr v3, v15

    .line 152
    and-int/lit8 v2, v2, 0xf

    .line 153
    .line 154
    const/16 v15, 0x8

    .line 155
    .line 156
    shl-int/2addr v2, v15

    .line 157
    or-int/2addr v2, v13

    .line 158
    const/4 v13, 0x7

    .line 159
    aget-byte v15, v4, v13

    .line 160
    .line 161
    and-int/lit16 v15, v15, 0xf0

    .line 162
    .line 163
    shr-int/2addr v15, v7

    .line 164
    const/4 v13, 0x2

    .line 165
    if-eq v15, v13, :cond_8

    .line 166
    .line 167
    const/4 v13, 0x3

    .line 168
    if-eq v15, v13, :cond_7

    .line 169
    .line 170
    if-eq v15, v7, :cond_6

    .line 171
    .line 172
    const/high16 v7, 0x3f800000    # 1.0f

    .line 173
    .line 174
    goto :goto_3

    .line 175
    :cond_6
    mul-int/lit8 v7, v2, 0x79

    .line 176
    .line 177
    int-to-float v7, v7

    .line 178
    mul-int/lit8 v13, v3, 0x64

    .line 179
    .line 180
    :goto_2
    int-to-float v13, v13

    .line 181
    div-float/2addr v7, v13

    .line 182
    goto :goto_3

    .line 183
    :cond_7
    mul-int/lit8 v7, v2, 0x10

    .line 184
    .line 185
    int-to-float v7, v7

    .line 186
    mul-int/lit8 v13, v3, 0x9

    .line 187
    .line 188
    goto :goto_2

    .line 189
    :cond_8
    mul-int/lit8 v13, v2, 0x4

    .line 190
    .line 191
    int-to-float v13, v13

    .line 192
    const/4 v15, 0x3

    .line 193
    mul-int/lit8 v7, v3, 0x3

    .line 194
    .line 195
    int-to-float v7, v7

    .line 196
    div-float v7, v13, v7

    .line 197
    .line 198
    :goto_3
    new-instance v13, LV/n;

    .line 199
    .line 200
    invoke-direct {v13}, LV/n;-><init>()V

    .line 201
    .line 202
    .line 203
    iput-object v5, v13, LV/n;->a:Ljava/lang/String;

    .line 204
    .line 205
    const-string v5, "video/mpeg2"

    .line 206
    .line 207
    invoke-static {v5}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    .line 208
    .line 209
    .line 210
    move-result-object v5

    .line 211
    iput-object v5, v13, LV/n;->m:Ljava/lang/String;

    .line 212
    .line 213
    iput v3, v13, LV/n;->t:I

    .line 214
    .line 215
    iput v2, v13, LV/n;->u:I

    .line 216
    .line 217
    iput v7, v13, LV/n;->x:F

    .line 218
    .line 219
    invoke-static {v4}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 220
    .line 221
    .line 222
    move-result-object v2

    .line 223
    iput-object v2, v13, LV/n;->p:Ljava/util/List;

    .line 224
    .line 225
    new-instance v2, LV/o;

    .line 226
    .line 227
    invoke-direct {v2, v13}, LV/o;-><init>(LV/n;)V

    .line 228
    .line 229
    .line 230
    const/4 v3, 0x7

    .line 231
    aget-byte v3, v4, v3

    .line 232
    .line 233
    and-int/lit8 v3, v3, 0xf

    .line 234
    .line 235
    const/4 v5, 0x1

    .line 236
    sub-int/2addr v3, v5

    .line 237
    if-ltz v3, :cond_a

    .line 238
    .line 239
    const/16 v5, 0x8

    .line 240
    .line 241
    if-ge v3, v5, :cond_a

    .line 242
    .line 243
    sget-object v5, Lb1/j;->q:[D

    .line 244
    .line 245
    aget-wide v19, v5, v3

    .line 246
    .line 247
    iget v3, v10, Lb1/i;->c:I

    .line 248
    .line 249
    add-int/lit8 v3, v3, 0x9

    .line 250
    .line 251
    aget-byte v3, v4, v3

    .line 252
    .line 253
    and-int/lit8 v4, v3, 0x60

    .line 254
    .line 255
    shr-int/lit8 v4, v4, 0x5

    .line 256
    .line 257
    and-int/lit8 v3, v3, 0x1f

    .line 258
    .line 259
    if-eq v4, v3, :cond_9

    .line 260
    .line 261
    int-to-double v4, v4

    .line 262
    const-wide/high16 v21, 0x3ff0000000000000L    # 1.0

    .line 263
    .line 264
    add-double v4, v4, v21

    .line 265
    .line 266
    const/4 v7, 0x1

    .line 267
    add-int/2addr v3, v7

    .line 268
    move v13, v6

    .line 269
    int-to-double v6, v3

    .line 270
    div-double/2addr v4, v6

    .line 271
    mul-double v19, v19, v4

    .line 272
    .line 273
    goto :goto_4

    .line 274
    :cond_9
    move v13, v6

    .line 275
    :goto_4
    const-wide v3, 0x412e848000000000L    # 1000000.0

    .line 276
    .line 277
    .line 278
    .line 279
    .line 280
    div-double v3, v3, v19

    .line 281
    .line 282
    double-to-long v3, v3

    .line 283
    goto :goto_5

    .line 284
    :cond_a
    move v13, v6

    .line 285
    const-wide/16 v3, 0x0

    .line 286
    .line 287
    :goto_5
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 288
    .line 289
    .line 290
    move-result-object v3

    .line 291
    invoke-static {v2, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 292
    .line 293
    .line 294
    move-result-object v2

    .line 295
    iget-object v3, v0, Lb1/j;->b:Lv0/F;

    .line 296
    .line 297
    iget-object v4, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 298
    .line 299
    check-cast v4, LV/o;

    .line 300
    .line 301
    invoke-interface {v3, v4}, Lv0/F;->b(LV/o;)V

    .line 302
    .line 303
    .line 304
    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 305
    .line 306
    check-cast v2, Ljava/lang/Long;

    .line 307
    .line 308
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    .line 309
    .line 310
    .line 311
    move-result-wide v2

    .line 312
    iput-wide v2, v0, Lb1/j;->k:J

    .line 313
    .line 314
    const/4 v2, 0x1

    .line 315
    iput-boolean v2, v0, Lb1/j;->j:Z

    .line 316
    .line 317
    const/4 v4, 0x3

    .line 318
    goto :goto_7

    .line 319
    :cond_b
    move/from16 v17, v7

    .line 320
    .line 321
    move/from16 v18, v13

    .line 322
    .line 323
    const/4 v2, 0x1

    .line 324
    const/16 v3, 0xb3

    .line 325
    .line 326
    move v13, v6

    .line 327
    if-ne v12, v3, :cond_c

    .line 328
    .line 329
    iput-boolean v2, v10, Lb1/i;->a:Z

    .line 330
    .line 331
    :cond_c
    :goto_6
    sget-object v2, Lb1/i;->e:[B

    .line 332
    .line 333
    const/4 v3, 0x0

    .line 334
    const/4 v4, 0x3

    .line 335
    invoke-virtual {v10, v2, v3, v4}, Lb1/i;->a([BII)V

    .line 336
    .line 337
    .line 338
    goto :goto_7

    .line 339
    :cond_d
    move/from16 v17, v7

    .line 340
    .line 341
    move/from16 v18, v13

    .line 342
    .line 343
    const/4 v4, 0x3

    .line 344
    move v13, v6

    .line 345
    :goto_7
    if-eqz v11, :cond_10

    .line 346
    .line 347
    if-lez v14, :cond_e

    .line 348
    .line 349
    invoke-virtual {v11, v8, v13, v9}, Lb1/w;->a([BII)V

    .line 350
    .line 351
    .line 352
    const/4 v3, 0x0

    .line 353
    goto :goto_8

    .line 354
    :cond_e
    neg-int v3, v14

    .line 355
    :goto_8
    invoke-virtual {v11, v3}, Lb1/w;->e(I)Z

    .line 356
    .line 357
    .line 358
    move-result v2

    .line 359
    if-eqz v2, :cond_f

    .line 360
    .line 361
    iget-object v2, v11, Lb1/w;->f:Ljava/lang/Object;

    .line 362
    .line 363
    check-cast v2, [B

    .line 364
    .line 365
    iget v3, v11, Lb1/w;->e:I

    .line 366
    .line 367
    invoke-static {v2, v3}, LZ/p;->k([BI)I

    .line 368
    .line 369
    .line 370
    move-result v2

    .line 371
    sget v3, LY/x;->a:I

    .line 372
    .line 373
    iget-object v3, v11, Lb1/w;->f:Ljava/lang/Object;

    .line 374
    .line 375
    check-cast v3, [B

    .line 376
    .line 377
    iget-object v5, v0, Lb1/j;->d:LY/q;

    .line 378
    .line 379
    invoke-virtual {v5, v3, v2}, LY/q;->E([BI)V

    .line 380
    .line 381
    .line 382
    iget-wide v2, v0, Lb1/j;->n:J

    .line 383
    .line 384
    iget-object v6, v0, Lb1/j;->c:LB/c;

    .line 385
    .line 386
    invoke-virtual {v6, v2, v3, v5}, LB/c;->G(JLY/q;)V

    .line 387
    .line 388
    .line 389
    :cond_f
    const/16 v2, 0xb2

    .line 390
    .line 391
    if-ne v12, v2, :cond_10

    .line 392
    .line 393
    iget-object v2, v1, LY/q;->a:[B

    .line 394
    .line 395
    const/4 v3, 0x2

    .line 396
    add-int/lit8 v5, v9, 0x2

    .line 397
    .line 398
    aget-byte v2, v2, v5

    .line 399
    .line 400
    const/4 v5, 0x1

    .line 401
    if-ne v2, v5, :cond_11

    .line 402
    .line 403
    invoke-virtual {v11, v12}, Lb1/w;->h(I)V

    .line 404
    .line 405
    .line 406
    goto :goto_9

    .line 407
    :cond_10
    const/4 v3, 0x2

    .line 408
    const/4 v5, 0x1

    .line 409
    :cond_11
    :goto_9
    if-eqz v12, :cond_14

    .line 410
    .line 411
    const/16 v2, 0xb3

    .line 412
    .line 413
    if-ne v12, v2, :cond_12

    .line 414
    .line 415
    goto :goto_a

    .line 416
    :cond_12
    const/16 v2, 0xb8

    .line 417
    .line 418
    if-ne v12, v2, :cond_13

    .line 419
    .line 420
    iput-boolean v5, v0, Lb1/j;->o:Z

    .line 421
    .line 422
    :cond_13
    const/4 v3, 0x1

    .line 423
    goto :goto_f

    .line 424
    :cond_14
    :goto_a
    sub-int v7, v17, v9

    .line 425
    .line 426
    iget-boolean v2, v0, Lb1/j;->p:Z

    .line 427
    .line 428
    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    .line 429
    .line 430
    .line 431
    .line 432
    .line 433
    if-eqz v2, :cond_15

    .line 434
    .line 435
    iget-boolean v2, v0, Lb1/j;->j:Z

    .line 436
    .line 437
    if-eqz v2, :cond_15

    .line 438
    .line 439
    iget-wide v9, v0, Lb1/j;->n:J

    .line 440
    .line 441
    cmp-long v2, v9, v5

    .line 442
    .line 443
    if-eqz v2, :cond_15

    .line 444
    .line 445
    iget-boolean v2, v0, Lb1/j;->o:Z

    .line 446
    .line 447
    iget-wide v13, v0, Lb1/j;->h:J

    .line 448
    .line 449
    iget-wide v3, v0, Lb1/j;->m:J

    .line 450
    .line 451
    sub-long/2addr v13, v3

    .line 452
    long-to-int v3, v13

    .line 453
    sub-int v23, v3, v7

    .line 454
    .line 455
    iget-object v3, v0, Lb1/j;->b:Lv0/F;

    .line 456
    .line 457
    const/16 v25, 0x0

    .line 458
    .line 459
    move-object/from16 v19, v3

    .line 460
    .line 461
    move-wide/from16 v20, v9

    .line 462
    .line 463
    move/from16 v22, v2

    .line 464
    .line 465
    move/from16 v24, v7

    .line 466
    .line 467
    invoke-interface/range {v19 .. v25}, Lv0/F;->e(JIIILv0/E;)V

    .line 468
    .line 469
    .line 470
    :cond_15
    iget-boolean v2, v0, Lb1/j;->i:Z

    .line 471
    .line 472
    if-eqz v2, :cond_17

    .line 473
    .line 474
    iget-boolean v2, v0, Lb1/j;->p:Z

    .line 475
    .line 476
    if-eqz v2, :cond_16

    .line 477
    .line 478
    goto :goto_b

    .line 479
    :cond_16
    const/4 v2, 0x0

    .line 480
    const/4 v3, 0x1

    .line 481
    goto :goto_d

    .line 482
    :cond_17
    :goto_b
    iget-wide v2, v0, Lb1/j;->h:J

    .line 483
    .line 484
    int-to-long v9, v7

    .line 485
    sub-long/2addr v2, v9

    .line 486
    iput-wide v2, v0, Lb1/j;->m:J

    .line 487
    .line 488
    iget-wide v2, v0, Lb1/j;->l:J

    .line 489
    .line 490
    cmp-long v4, v2, v5

    .line 491
    .line 492
    if-eqz v4, :cond_18

    .line 493
    .line 494
    goto :goto_c

    .line 495
    :cond_18
    iget-wide v2, v0, Lb1/j;->n:J

    .line 496
    .line 497
    cmp-long v4, v2, v5

    .line 498
    .line 499
    if-eqz v4, :cond_19

    .line 500
    .line 501
    iget-wide v9, v0, Lb1/j;->k:J

    .line 502
    .line 503
    add-long/2addr v2, v9

    .line 504
    goto :goto_c

    .line 505
    :cond_19
    move-wide v2, v5

    .line 506
    :goto_c
    iput-wide v2, v0, Lb1/j;->n:J

    .line 507
    .line 508
    const/4 v2, 0x0

    .line 509
    iput-boolean v2, v0, Lb1/j;->o:Z

    .line 510
    .line 511
    iput-wide v5, v0, Lb1/j;->l:J

    .line 512
    .line 513
    const/4 v3, 0x1

    .line 514
    iput-boolean v3, v0, Lb1/j;->i:Z

    .line 515
    .line 516
    :goto_d
    if-nez v12, :cond_1a

    .line 517
    .line 518
    const/4 v4, 0x1

    .line 519
    goto :goto_e

    .line 520
    :cond_1a
    const/4 v4, 0x0

    .line 521
    :goto_e
    iput-boolean v4, v0, Lb1/j;->p:Z

    .line 522
    .line 523
    :goto_f
    move/from16 v7, v17

    .line 524
    .line 525
    move/from16 v6, v18

    .line 526
    .line 527
    const/4 v3, 0x4

    .line 528
    const/4 v5, 0x3

    .line 529
    goto/16 :goto_0
.end method

.method public final d(Lv0/p;Lb1/F;)V
    .locals 2

    .line 1
    invoke-virtual {p2}, Lb1/F;->a()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p2}, Lb1/F;->b()V

    .line 5
    .line 6
    .line 7
    iget-object v0, p2, Lb1/F;->e:Ljava/lang/String;

    .line 8
    .line 9
    iput-object v0, p0, Lb1/j;->a:Ljava/lang/String;

    .line 10
    .line 11
    invoke-virtual {p2}, Lb1/F;->b()V

    .line 12
    .line 13
    .line 14
    iget v0, p2, Lb1/F;->d:I

    .line 15
    .line 16
    const/4 v1, 0x2

    .line 17
    invoke-interface {p1, v0, v1}, Lv0/p;->s(II)Lv0/F;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    iput-object v0, p0, Lb1/j;->b:Lv0/F;

    .line 22
    .line 23
    iget-object v0, p0, Lb1/j;->c:LB/c;

    .line 24
    .line 25
    if-eqz v0, :cond_0

    .line 26
    .line 27
    invoke-virtual {v0, p1, p2}, LB/c;->I(Lv0/p;Lb1/F;)V

    .line 28
    .line 29
    .line 30
    :cond_0
    return-void
.end method

.method public final e(Z)V
    .locals 8

    .line 1
    iget-object v0, p0, Lb1/j;->b:Lv0/F;

    .line 2
    .line 3
    invoke-static {v0}, LY/l;->j(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    if-eqz p1, :cond_0

    .line 7
    .line 8
    iget-boolean v4, p0, Lb1/j;->o:Z

    .line 9
    .line 10
    iget-wide v0, p0, Lb1/j;->h:J

    .line 11
    .line 12
    iget-wide v2, p0, Lb1/j;->m:J

    .line 13
    .line 14
    sub-long/2addr v0, v2

    .line 15
    long-to-int v5, v0

    .line 16
    iget-object v1, p0, Lb1/j;->b:Lv0/F;

    .line 17
    .line 18
    iget-wide v2, p0, Lb1/j;->n:J

    .line 19
    .line 20
    const/4 v6, 0x0

    .line 21
    const/4 v7, 0x0

    .line 22
    invoke-interface/range {v1 .. v7}, Lv0/F;->e(JIIILv0/E;)V

    .line 23
    .line 24
    .line 25
    :cond_0
    return-void
.end method

.method public final f(IJ)V
    .locals 0

    .line 1
    iput-wide p2, p0, Lb1/j;->l:J

    .line 2
    .line 3
    return-void
.end method
