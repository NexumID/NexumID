.class public final Lx0/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/n;


# instance fields
.field public final a:LY/q;

.field public final b:Lt0/e;

.field public final c:Z

.field public final d:LB2/a;

.field public e:I

.field public f:Lv0/p;

.field public g:Lx0/c;

.field public h:J

.field public i:[Lx0/e;

.field public j:J

.field public k:Lx0/e;

.field public l:I

.field public m:J

.field public n:J

.field public o:I

.field public p:Z


# direct methods
.method public constructor <init>(ILB2/a;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p2, p0, Lx0/b;->d:LB2/a;

    .line 5
    .line 6
    const/4 p2, 0x1

    .line 7
    and-int/2addr p1, p2

    .line 8
    const/4 v0, 0x0

    .line 9
    if-nez p1, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    const/4 p2, 0x0

    .line 13
    :goto_0
    iput-boolean p2, p0, Lx0/b;->c:Z

    .line 14
    .line 15
    new-instance p1, LY/q;

    .line 16
    .line 17
    const/16 p2, 0xc

    .line 18
    .line 19
    invoke-direct {p1, p2}, LY/q;-><init>(I)V

    .line 20
    .line 21
    .line 22
    iput-object p1, p0, Lx0/b;->a:LY/q;

    .line 23
    .line 24
    new-instance p1, Lt0/e;

    .line 25
    .line 26
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 27
    .line 28
    .line 29
    iput-object p1, p0, Lx0/b;->b:Lt0/e;

    .line 30
    .line 31
    new-instance p1, Lf1/d;

    .line 32
    .line 33
    const/16 p2, 0x13

    .line 34
    .line 35
    invoke-direct {p1, p2}, Lf1/d;-><init>(I)V

    .line 36
    .line 37
    .line 38
    iput-object p1, p0, Lx0/b;->f:Lv0/p;

    .line 39
    .line 40
    new-array p1, v0, [Lx0/e;

    .line 41
    .line 42
    iput-object p1, p0, Lx0/b;->i:[Lx0/e;

    .line 43
    .line 44
    const-wide/16 p1, -0x1

    .line 45
    .line 46
    iput-wide p1, p0, Lx0/b;->m:J

    .line 47
    .line 48
    iput-wide p1, p0, Lx0/b;->n:J

    .line 49
    .line 50
    const/4 p1, -0x1

    .line 51
    iput p1, p0, Lx0/b;->l:I

    .line 52
    .line 53
    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    .line 54
    .line 55
    .line 56
    .line 57
    .line 58
    iput-wide p1, p0, Lx0/b;->h:J

    .line 59
    .line 60
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 0

    .line 1
    return-void
.end method

.method public final c(Lv0/o;LV/r;)I
    .locals 20

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    const/4 v3, 0x1

    .line 6
    iget-wide v4, v0, Lx0/b;->j:J

    .line 7
    .line 8
    const/4 v6, 0x0

    .line 9
    const-wide/16 v7, -0x1

    .line 10
    .line 11
    cmp-long v9, v4, v7

    .line 12
    .line 13
    if-eqz v9, :cond_2

    .line 14
    .line 15
    move-object v9, v1

    .line 16
    check-cast v9, Lv0/k;

    .line 17
    .line 18
    iget-wide v9, v9, Lv0/k;->j:J

    .line 19
    .line 20
    cmp-long v11, v4, v9

    .line 21
    .line 22
    if-ltz v11, :cond_0

    .line 23
    .line 24
    const-wide/32 v11, 0x40000

    .line 25
    .line 26
    .line 27
    add-long/2addr v11, v9

    .line 28
    cmp-long v13, v4, v11

    .line 29
    .line 30
    if-lez v13, :cond_1

    .line 31
    .line 32
    :cond_0
    move-object/from16 v9, p2

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_1
    sub-long/2addr v4, v9

    .line 36
    long-to-int v5, v4

    .line 37
    move-object v4, v1

    .line 38
    check-cast v4, Lv0/k;

    .line 39
    .line 40
    invoke-virtual {v4, v5}, Lv0/k;->b(I)V

    .line 41
    .line 42
    .line 43
    goto :goto_1

    .line 44
    :goto_0
    iput-wide v4, v9, LV/r;->a:J

    .line 45
    .line 46
    const/4 v4, 0x1

    .line 47
    goto :goto_2

    .line 48
    :cond_2
    :goto_1
    const/4 v4, 0x0

    .line 49
    :goto_2
    iput-wide v7, v0, Lx0/b;->j:J

    .line 50
    .line 51
    if-eqz v4, :cond_3

    .line 52
    .line 53
    return v3

    .line 54
    :cond_3
    iget v4, v0, Lx0/b;->e:I

    .line 55
    .line 56
    const/4 v5, 0x0

    .line 57
    const/16 v13, 0x10

    .line 58
    .line 59
    const v14, 0x69766f6d

    .line 60
    .line 61
    .line 62
    const/16 v15, 0x8

    .line 63
    .line 64
    const v9, 0x5453494c

    .line 65
    .line 66
    .line 67
    const-wide/16 v16, 0x8

    .line 68
    .line 69
    const/16 v10, 0xc

    .line 70
    .line 71
    iget-object v11, v0, Lx0/b;->b:Lt0/e;

    .line 72
    .line 73
    iget-object v2, v0, Lx0/b;->a:LY/q;

    .line 74
    .line 75
    packed-switch v4, :pswitch_data_0

    .line 76
    .line 77
    .line 78
    new-instance v1, Ljava/lang/AssertionError;

    .line 79
    .line 80
    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    .line 81
    .line 82
    .line 83
    throw v1

    .line 84
    :pswitch_0
    move-object v4, v1

    .line 85
    check-cast v4, Lv0/k;

    .line 86
    .line 87
    iget-wide v7, v4, Lv0/k;->j:J

    .line 88
    .line 89
    iget-wide v11, v0, Lx0/b;->n:J

    .line 90
    .line 91
    cmp-long v4, v7, v11

    .line 92
    .line 93
    if-ltz v4, :cond_4

    .line 94
    .line 95
    const/4 v6, -0x1

    .line 96
    goto/16 :goto_7

    .line 97
    .line 98
    :cond_4
    iget-object v4, v0, Lx0/b;->k:Lx0/e;

    .line 99
    .line 100
    if-eqz v4, :cond_9

    .line 101
    .line 102
    iget v2, v4, Lx0/e;->g:I

    .line 103
    .line 104
    iget-object v7, v4, Lx0/e;->a:Lv0/F;

    .line 105
    .line 106
    invoke-interface {v7, v1, v2, v6}, Lv0/F;->c(LV/g;IZ)I

    .line 107
    .line 108
    .line 109
    move-result v1

    .line 110
    sub-int/2addr v2, v1

    .line 111
    iput v2, v4, Lx0/e;->g:I

    .line 112
    .line 113
    if-nez v2, :cond_5

    .line 114
    .line 115
    const/4 v1, 0x1

    .line 116
    goto :goto_3

    .line 117
    :cond_5
    const/4 v1, 0x0

    .line 118
    :goto_3
    if-eqz v1, :cond_8

    .line 119
    .line 120
    iget v2, v4, Lx0/e;->f:I

    .line 121
    .line 122
    if-lez v2, :cond_7

    .line 123
    .line 124
    iget v2, v4, Lx0/e;->h:I

    .line 125
    .line 126
    iget-wide v7, v4, Lx0/e;->d:J

    .line 127
    .line 128
    int-to-long v9, v2

    .line 129
    mul-long v7, v7, v9

    .line 130
    .line 131
    iget v9, v4, Lx0/e;->e:I

    .line 132
    .line 133
    int-to-long v9, v9

    .line 134
    div-long v12, v7, v9

    .line 135
    .line 136
    iget-object v7, v4, Lx0/e;->m:[I

    .line 137
    .line 138
    invoke-static {v7, v2}, Ljava/util/Arrays;->binarySearch([II)I

    .line 139
    .line 140
    .line 141
    move-result v2

    .line 142
    if-ltz v2, :cond_6

    .line 143
    .line 144
    const/4 v14, 0x1

    .line 145
    goto :goto_4

    .line 146
    :cond_6
    const/4 v14, 0x0

    .line 147
    :goto_4
    iget v15, v4, Lx0/e;->f:I

    .line 148
    .line 149
    const/16 v16, 0x0

    .line 150
    .line 151
    const/16 v17, 0x0

    .line 152
    .line 153
    iget-object v11, v4, Lx0/e;->a:Lv0/F;

    .line 154
    .line 155
    invoke-interface/range {v11 .. v17}, Lv0/F;->e(JIIILv0/E;)V

    .line 156
    .line 157
    .line 158
    :cond_7
    iget v2, v4, Lx0/e;->h:I

    .line 159
    .line 160
    add-int/2addr v2, v3

    .line 161
    iput v2, v4, Lx0/e;->h:I

    .line 162
    .line 163
    :cond_8
    if-eqz v1, :cond_12

    .line 164
    .line 165
    iput-object v5, v0, Lx0/b;->k:Lx0/e;

    .line 166
    .line 167
    goto :goto_7

    .line 168
    :cond_9
    check-cast v1, Lv0/k;

    .line 169
    .line 170
    iget-wide v7, v1, Lv0/k;->j:J

    .line 171
    .line 172
    const-wide/16 v11, 0x1

    .line 173
    .line 174
    and-long/2addr v7, v11

    .line 175
    cmp-long v4, v7, v11

    .line 176
    .line 177
    if-nez v4, :cond_a

    .line 178
    .line 179
    invoke-virtual {v1, v3}, Lv0/k;->b(I)V

    .line 180
    .line 181
    .line 182
    :cond_a
    iget-object v4, v2, LY/q;->a:[B

    .line 183
    .line 184
    invoke-virtual {v1, v4, v6, v10, v6}, Lv0/k;->g([BIIZ)Z

    .line 185
    .line 186
    .line 187
    invoke-virtual {v2, v6}, LY/q;->G(I)V

    .line 188
    .line 189
    .line 190
    invoke-virtual {v2}, LY/q;->j()I

    .line 191
    .line 192
    .line 193
    move-result v4

    .line 194
    if-ne v4, v9, :cond_c

    .line 195
    .line 196
    invoke-virtual {v2, v15}, LY/q;->G(I)V

    .line 197
    .line 198
    .line 199
    invoke-virtual {v2}, LY/q;->j()I

    .line 200
    .line 201
    .line 202
    move-result v2

    .line 203
    if-ne v2, v14, :cond_b

    .line 204
    .line 205
    const/16 v15, 0xc

    .line 206
    .line 207
    :cond_b
    invoke-virtual {v1, v15}, Lv0/k;->b(I)V

    .line 208
    .line 209
    .line 210
    iput v6, v1, Lv0/k;->l:I

    .line 211
    .line 212
    goto :goto_7

    .line 213
    :cond_c
    invoke-virtual {v2}, LY/q;->j()I

    .line 214
    .line 215
    .line 216
    move-result v2

    .line 217
    const v7, 0x4b4e554a    # 1.352225E7f

    .line 218
    .line 219
    .line 220
    if-ne v4, v7, :cond_d

    .line 221
    .line 222
    iget-wide v3, v1, Lv0/k;->j:J

    .line 223
    .line 224
    int-to-long v1, v2

    .line 225
    add-long/2addr v3, v1

    .line 226
    add-long v3, v3, v16

    .line 227
    .line 228
    iput-wide v3, v0, Lx0/b;->j:J

    .line 229
    .line 230
    goto :goto_7

    .line 231
    :cond_d
    invoke-virtual {v1, v15}, Lv0/k;->b(I)V

    .line 232
    .line 233
    .line 234
    iput v6, v1, Lv0/k;->l:I

    .line 235
    .line 236
    iget-object v7, v0, Lx0/b;->i:[Lx0/e;

    .line 237
    .line 238
    array-length v8, v7

    .line 239
    const/4 v9, 0x0

    .line 240
    :goto_5
    if-ge v9, v8, :cond_10

    .line 241
    .line 242
    aget-object v10, v7, v9

    .line 243
    .line 244
    iget v11, v10, Lx0/e;->b:I

    .line 245
    .line 246
    if-eq v11, v4, :cond_f

    .line 247
    .line 248
    iget v11, v10, Lx0/e;->c:I

    .line 249
    .line 250
    if-ne v11, v4, :cond_e

    .line 251
    .line 252
    goto :goto_6

    .line 253
    :cond_e
    add-int/2addr v9, v3

    .line 254
    goto :goto_5

    .line 255
    :cond_f
    :goto_6
    move-object v5, v10

    .line 256
    :cond_10
    if-nez v5, :cond_11

    .line 257
    .line 258
    iget-wide v3, v1, Lv0/k;->j:J

    .line 259
    .line 260
    int-to-long v1, v2

    .line 261
    add-long/2addr v3, v1

    .line 262
    iput-wide v3, v0, Lx0/b;->j:J

    .line 263
    .line 264
    goto :goto_7

    .line 265
    :cond_11
    iput v2, v5, Lx0/e;->f:I

    .line 266
    .line 267
    iput v2, v5, Lx0/e;->g:I

    .line 268
    .line 269
    iput-object v5, v0, Lx0/b;->k:Lx0/e;

    .line 270
    .line 271
    :cond_12
    :goto_7
    return v6

    .line 272
    :pswitch_1
    new-instance v2, LY/q;

    .line 273
    .line 274
    iget v4, v0, Lx0/b;->o:I

    .line 275
    .line 276
    invoke-direct {v2, v4}, LY/q;-><init>(I)V

    .line 277
    .line 278
    .line 279
    iget-object v4, v2, LY/q;->a:[B

    .line 280
    .line 281
    iget v9, v0, Lx0/b;->o:I

    .line 282
    .line 283
    check-cast v1, Lv0/k;

    .line 284
    .line 285
    invoke-virtual {v1, v4, v6, v9, v6}, Lv0/k;->c([BIIZ)Z

    .line 286
    .line 287
    .line 288
    invoke-virtual {v2}, LY/q;->a()I

    .line 289
    .line 290
    .line 291
    move-result v1

    .line 292
    if-ge v1, v13, :cond_13

    .line 293
    .line 294
    const-wide/16 v9, 0x0

    .line 295
    .line 296
    goto :goto_9

    .line 297
    :cond_13
    iget v1, v2, LY/q;->b:I

    .line 298
    .line 299
    invoke-virtual {v2, v15}, LY/q;->H(I)V

    .line 300
    .line 301
    .line 302
    invoke-virtual {v2}, LY/q;->j()I

    .line 303
    .line 304
    .line 305
    move-result v4

    .line 306
    int-to-long v14, v4

    .line 307
    iget-wide v9, v0, Lx0/b;->m:J

    .line 308
    .line 309
    cmp-long v4, v14, v9

    .line 310
    .line 311
    if-lez v4, :cond_14

    .line 312
    .line 313
    const-wide/16 v9, 0x0

    .line 314
    .line 315
    goto :goto_8

    .line 316
    :cond_14
    add-long v9, v9, v16

    .line 317
    .line 318
    :goto_8
    invoke-virtual {v2, v1}, LY/q;->G(I)V

    .line 319
    .line 320
    .line 321
    :goto_9
    invoke-virtual {v2}, LY/q;->a()I

    .line 322
    .line 323
    .line 324
    move-result v1

    .line 325
    if-lt v1, v13, :cond_1d

    .line 326
    .line 327
    invoke-virtual {v2}, LY/q;->j()I

    .line 328
    .line 329
    .line 330
    move-result v1

    .line 331
    invoke-virtual {v2}, LY/q;->j()I

    .line 332
    .line 333
    .line 334
    move-result v4

    .line 335
    invoke-virtual {v2}, LY/q;->j()I

    .line 336
    .line 337
    .line 338
    move-result v11

    .line 339
    int-to-long v14, v11

    .line 340
    add-long/2addr v14, v9

    .line 341
    invoke-virtual {v2}, LY/q;->j()I

    .line 342
    .line 343
    .line 344
    iget-object v11, v0, Lx0/b;->i:[Lx0/e;

    .line 345
    .line 346
    array-length v5, v11

    .line 347
    :goto_a
    if-ge v6, v5, :cond_16

    .line 348
    .line 349
    aget-object v12, v11, v6

    .line 350
    .line 351
    iget v7, v12, Lx0/e;->b:I

    .line 352
    .line 353
    if-eq v7, v1, :cond_17

    .line 354
    .line 355
    iget v7, v12, Lx0/e;->c:I

    .line 356
    .line 357
    if-ne v7, v1, :cond_15

    .line 358
    .line 359
    goto :goto_b

    .line 360
    :cond_15
    add-int/2addr v6, v3

    .line 361
    const-wide/16 v7, -0x1

    .line 362
    .line 363
    goto :goto_a

    .line 364
    :cond_16
    const/4 v12, 0x0

    .line 365
    :cond_17
    :goto_b
    if-nez v12, :cond_18

    .line 366
    .line 367
    :goto_c
    const/4 v5, 0x0

    .line 368
    const/4 v6, 0x0

    .line 369
    const-wide/16 v7, -0x1

    .line 370
    .line 371
    goto :goto_9

    .line 372
    :cond_18
    and-int/lit8 v1, v4, 0x10

    .line 373
    .line 374
    if-ne v1, v13, :cond_19

    .line 375
    .line 376
    const/4 v1, 0x1

    .line 377
    goto :goto_d

    .line 378
    :cond_19
    const/4 v1, 0x0

    .line 379
    :goto_d
    iget-wide v4, v12, Lx0/e;->k:J

    .line 380
    .line 381
    const-wide/16 v6, -0x1

    .line 382
    .line 383
    cmp-long v8, v4, v6

    .line 384
    .line 385
    if-nez v8, :cond_1a

    .line 386
    .line 387
    iput-wide v14, v12, Lx0/e;->k:J

    .line 388
    .line 389
    :cond_1a
    if-eqz v1, :cond_1c

    .line 390
    .line 391
    iget v1, v12, Lx0/e;->j:I

    .line 392
    .line 393
    iget-object v4, v12, Lx0/e;->m:[I

    .line 394
    .line 395
    array-length v4, v4

    .line 396
    if-ne v1, v4, :cond_1b

    .line 397
    .line 398
    iget-object v1, v12, Lx0/e;->l:[J

    .line 399
    .line 400
    array-length v4, v1

    .line 401
    const/4 v5, 0x3

    .line 402
    mul-int/lit8 v4, v4, 0x3

    .line 403
    .line 404
    const/4 v6, 0x2

    .line 405
    div-int/2addr v4, v6

    .line 406
    invoke-static {v1, v4}, Ljava/util/Arrays;->copyOf([JI)[J

    .line 407
    .line 408
    .line 409
    move-result-object v1

    .line 410
    iput-object v1, v12, Lx0/e;->l:[J

    .line 411
    .line 412
    iget-object v1, v12, Lx0/e;->m:[I

    .line 413
    .line 414
    array-length v4, v1

    .line 415
    mul-int/lit8 v4, v4, 0x3

    .line 416
    .line 417
    div-int/2addr v4, v6

    .line 418
    invoke-static {v1, v4}, Ljava/util/Arrays;->copyOf([II)[I

    .line 419
    .line 420
    .line 421
    move-result-object v1

    .line 422
    iput-object v1, v12, Lx0/e;->m:[I

    .line 423
    .line 424
    :cond_1b
    iget-object v1, v12, Lx0/e;->l:[J

    .line 425
    .line 426
    iget v4, v12, Lx0/e;->j:I

    .line 427
    .line 428
    aput-wide v14, v1, v4

    .line 429
    .line 430
    iget-object v1, v12, Lx0/e;->m:[I

    .line 431
    .line 432
    iget v5, v12, Lx0/e;->i:I

    .line 433
    .line 434
    aput v5, v1, v4

    .line 435
    .line 436
    add-int/2addr v4, v3

    .line 437
    iput v4, v12, Lx0/e;->j:I

    .line 438
    .line 439
    :cond_1c
    iget v1, v12, Lx0/e;->i:I

    .line 440
    .line 441
    add-int/2addr v1, v3

    .line 442
    iput v1, v12, Lx0/e;->i:I

    .line 443
    .line 444
    goto :goto_c

    .line 445
    :cond_1d
    iget-object v1, v0, Lx0/b;->i:[Lx0/e;

    .line 446
    .line 447
    array-length v2, v1

    .line 448
    const/4 v4, 0x0

    .line 449
    :goto_e
    if-ge v4, v2, :cond_1e

    .line 450
    .line 451
    aget-object v5, v1, v4

    .line 452
    .line 453
    iget-object v6, v5, Lx0/e;->l:[J

    .line 454
    .line 455
    iget v7, v5, Lx0/e;->j:I

    .line 456
    .line 457
    invoke-static {v6, v7}, Ljava/util/Arrays;->copyOf([JI)[J

    .line 458
    .line 459
    .line 460
    move-result-object v6

    .line 461
    iput-object v6, v5, Lx0/e;->l:[J

    .line 462
    .line 463
    iget-object v6, v5, Lx0/e;->m:[I

    .line 464
    .line 465
    iget v7, v5, Lx0/e;->j:I

    .line 466
    .line 467
    invoke-static {v6, v7}, Ljava/util/Arrays;->copyOf([II)[I

    .line 468
    .line 469
    .line 470
    move-result-object v6

    .line 471
    iput-object v6, v5, Lx0/e;->m:[I

    .line 472
    .line 473
    add-int/2addr v4, v3

    .line 474
    goto :goto_e

    .line 475
    :cond_1e
    iput-boolean v3, v0, Lx0/b;->p:Z

    .line 476
    .line 477
    iget-object v1, v0, Lx0/b;->f:Lv0/p;

    .line 478
    .line 479
    new-instance v2, Lv0/r;

    .line 480
    .line 481
    iget-wide v3, v0, Lx0/b;->h:J

    .line 482
    .line 483
    const/4 v5, 0x2

    .line 484
    invoke-direct {v2, v5, v3, v4, v0}, Lv0/r;-><init>(IJLjava/lang/Object;)V

    .line 485
    .line 486
    .line 487
    invoke-interface {v1, v2}, Lv0/p;->v(Lv0/z;)V

    .line 488
    .line 489
    .line 490
    const/4 v1, 0x6

    .line 491
    iput v1, v0, Lx0/b;->e:I

    .line 492
    .line 493
    iget-wide v1, v0, Lx0/b;->m:J

    .line 494
    .line 495
    iput-wide v1, v0, Lx0/b;->j:J

    .line 496
    .line 497
    const/4 v3, 0x0

    .line 498
    return v3

    .line 499
    :pswitch_2
    const/4 v3, 0x0

    .line 500
    iget-object v4, v2, LY/q;->a:[B

    .line 501
    .line 502
    move-object v5, v1

    .line 503
    check-cast v5, Lv0/k;

    .line 504
    .line 505
    invoke-virtual {v5, v4, v3, v15, v3}, Lv0/k;->c([BIIZ)Z

    .line 506
    .line 507
    .line 508
    invoke-virtual {v2, v3}, LY/q;->G(I)V

    .line 509
    .line 510
    .line 511
    invoke-virtual {v2}, LY/q;->j()I

    .line 512
    .line 513
    .line 514
    move-result v3

    .line 515
    invoke-virtual {v2}, LY/q;->j()I

    .line 516
    .line 517
    .line 518
    move-result v2

    .line 519
    const v4, 0x31786469

    .line 520
    .line 521
    .line 522
    if-ne v3, v4, :cond_1f

    .line 523
    .line 524
    const/4 v1, 0x5

    .line 525
    iput v1, v0, Lx0/b;->e:I

    .line 526
    .line 527
    iput v2, v0, Lx0/b;->o:I

    .line 528
    .line 529
    :goto_f
    const/4 v4, 0x0

    .line 530
    goto :goto_10

    .line 531
    :cond_1f
    check-cast v1, Lv0/k;

    .line 532
    .line 533
    iget-wide v3, v1, Lv0/k;->j:J

    .line 534
    .line 535
    int-to-long v1, v2

    .line 536
    add-long/2addr v3, v1

    .line 537
    iput-wide v3, v0, Lx0/b;->j:J

    .line 538
    .line 539
    goto :goto_f

    .line 540
    :goto_10
    return v4

    .line 541
    :pswitch_3
    const/4 v4, 0x0

    .line 542
    iget-wide v5, v0, Lx0/b;->m:J

    .line 543
    .line 544
    const-wide/16 v7, -0x1

    .line 545
    .line 546
    cmp-long v12, v5, v7

    .line 547
    .line 548
    if-eqz v12, :cond_20

    .line 549
    .line 550
    move-object v7, v1

    .line 551
    check-cast v7, Lv0/k;

    .line 552
    .line 553
    iget-wide v7, v7, Lv0/k;->j:J

    .line 554
    .line 555
    cmp-long v12, v7, v5

    .line 556
    .line 557
    if-eqz v12, :cond_20

    .line 558
    .line 559
    iput-wide v5, v0, Lx0/b;->j:J

    .line 560
    .line 561
    return v4

    .line 562
    :cond_20
    iget-object v5, v2, LY/q;->a:[B

    .line 563
    .line 564
    move-object v6, v1

    .line 565
    check-cast v6, Lv0/k;

    .line 566
    .line 567
    invoke-virtual {v6, v5, v4, v10, v4}, Lv0/k;->g([BIIZ)Z

    .line 568
    .line 569
    .line 570
    check-cast v1, Lv0/k;

    .line 571
    .line 572
    iput v4, v1, Lv0/k;->l:I

    .line 573
    .line 574
    invoke-virtual {v2, v4}, LY/q;->G(I)V

    .line 575
    .line 576
    .line 577
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 578
    .line 579
    .line 580
    invoke-virtual {v2}, LY/q;->j()I

    .line 581
    .line 582
    .line 583
    move-result v5

    .line 584
    iput v5, v11, Lt0/e;->a:I

    .line 585
    .line 586
    invoke-virtual {v2}, LY/q;->j()I

    .line 587
    .line 588
    .line 589
    move-result v5

    .line 590
    iput v5, v11, Lt0/e;->b:I

    .line 591
    .line 592
    iput v4, v11, Lt0/e;->c:I

    .line 593
    .line 594
    invoke-virtual {v2}, LY/q;->j()I

    .line 595
    .line 596
    .line 597
    move-result v2

    .line 598
    iget v5, v11, Lt0/e;->a:I

    .line 599
    .line 600
    const v6, 0x46464952

    .line 601
    .line 602
    .line 603
    if-ne v5, v6, :cond_21

    .line 604
    .line 605
    invoke-virtual {v1, v10}, Lv0/k;->b(I)V

    .line 606
    .line 607
    .line 608
    return v4

    .line 609
    :cond_21
    if-ne v5, v9, :cond_22

    .line 610
    .line 611
    if-eq v2, v14, :cond_23

    .line 612
    .line 613
    :cond_22
    const/4 v2, 0x0

    .line 614
    goto :goto_12

    .line 615
    :cond_23
    iget-wide v4, v1, Lv0/k;->j:J

    .line 616
    .line 617
    iput-wide v4, v0, Lx0/b;->m:J

    .line 618
    .line 619
    iget v2, v11, Lt0/e;->b:I

    .line 620
    .line 621
    int-to-long v6, v2

    .line 622
    add-long/2addr v4, v6

    .line 623
    add-long v4, v4, v16

    .line 624
    .line 625
    iput-wide v4, v0, Lx0/b;->n:J

    .line 626
    .line 627
    iget-boolean v2, v0, Lx0/b;->p:Z

    .line 628
    .line 629
    if-nez v2, :cond_25

    .line 630
    .line 631
    iget-object v2, v0, Lx0/b;->g:Lx0/c;

    .line 632
    .line 633
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 634
    .line 635
    .line 636
    iget v2, v2, Lx0/c;->b:I

    .line 637
    .line 638
    and-int/2addr v2, v13

    .line 639
    if-ne v2, v13, :cond_24

    .line 640
    .line 641
    const/4 v2, 0x4

    .line 642
    iput v2, v0, Lx0/b;->e:I

    .line 643
    .line 644
    iget-wide v1, v0, Lx0/b;->n:J

    .line 645
    .line 646
    iput-wide v1, v0, Lx0/b;->j:J

    .line 647
    .line 648
    :goto_11
    const/4 v1, 0x0

    .line 649
    return v1

    .line 650
    :cond_24
    iget-object v2, v0, Lx0/b;->f:Lv0/p;

    .line 651
    .line 652
    new-instance v4, Lv0/r;

    .line 653
    .line 654
    iget-wide v5, v0, Lx0/b;->h:J

    .line 655
    .line 656
    invoke-direct {v4, v5, v6}, Lv0/r;-><init>(J)V

    .line 657
    .line 658
    .line 659
    invoke-interface {v2, v4}, Lv0/p;->v(Lv0/z;)V

    .line 660
    .line 661
    .line 662
    iput-boolean v3, v0, Lx0/b;->p:Z

    .line 663
    .line 664
    :cond_25
    iget-wide v1, v1, Lv0/k;->j:J

    .line 665
    .line 666
    const-wide/16 v3, 0xc

    .line 667
    .line 668
    add-long/2addr v1, v3

    .line 669
    iput-wide v1, v0, Lx0/b;->j:J

    .line 670
    .line 671
    const/4 v1, 0x6

    .line 672
    iput v1, v0, Lx0/b;->e:I

    .line 673
    .line 674
    const/4 v2, 0x0

    .line 675
    return v2

    .line 676
    :goto_12
    iget-wide v3, v1, Lv0/k;->j:J

    .line 677
    .line 678
    iget v1, v11, Lt0/e;->b:I

    .line 679
    .line 680
    int-to-long v5, v1

    .line 681
    add-long/2addr v3, v5

    .line 682
    add-long v3, v3, v16

    .line 683
    .line 684
    iput-wide v3, v0, Lx0/b;->j:J

    .line 685
    .line 686
    return v2

    .line 687
    :pswitch_4
    const/4 v2, 0x0

    .line 688
    iget v4, v0, Lx0/b;->l:I

    .line 689
    .line 690
    const/4 v5, 0x4

    .line 691
    sub-int/2addr v4, v5

    .line 692
    new-instance v5, LY/q;

    .line 693
    .line 694
    invoke-direct {v5, v4}, LY/q;-><init>(I)V

    .line 695
    .line 696
    .line 697
    iget-object v6, v5, LY/q;->a:[B

    .line 698
    .line 699
    check-cast v1, Lv0/k;

    .line 700
    .line 701
    invoke-virtual {v1, v6, v2, v4, v2}, Lv0/k;->c([BIIZ)Z

    .line 702
    .line 703
    .line 704
    const v1, 0x6c726468

    .line 705
    .line 706
    .line 707
    invoke-static {v1, v5}, Lx0/f;->c(ILY/q;)Lx0/f;

    .line 708
    .line 709
    .line 710
    move-result-object v2

    .line 711
    iget v4, v2, Lx0/f;->b:I

    .line 712
    .line 713
    if-ne v4, v1, :cond_30

    .line 714
    .line 715
    const-class v1, Lx0/c;

    .line 716
    .line 717
    invoke-virtual {v2, v1}, Lx0/f;->b(Ljava/lang/Class;)Lx0/a;

    .line 718
    .line 719
    .line 720
    move-result-object v1

    .line 721
    check-cast v1, Lx0/c;

    .line 722
    .line 723
    if-eqz v1, :cond_2f

    .line 724
    .line 725
    iput-object v1, v0, Lx0/b;->g:Lx0/c;

    .line 726
    .line 727
    iget v4, v1, Lx0/c;->c:I

    .line 728
    .line 729
    int-to-long v4, v4

    .line 730
    iget v1, v1, Lx0/c;->a:I

    .line 731
    .line 732
    int-to-long v6, v1

    .line 733
    mul-long v4, v4, v6

    .line 734
    .line 735
    iput-wide v4, v0, Lx0/b;->h:J

    .line 736
    .line 737
    new-instance v1, Ljava/util/ArrayList;

    .line 738
    .line 739
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 740
    .line 741
    .line 742
    iget-object v2, v2, Lx0/f;->a:LG1/Y;

    .line 743
    .line 744
    const/4 v4, 0x0

    .line 745
    invoke-virtual {v2, v4}, LG1/G;->l(I)LG1/E;

    .line 746
    .line 747
    .line 748
    move-result-object v2

    .line 749
    const/4 v6, 0x0

    .line 750
    :cond_26
    :goto_13
    invoke-virtual {v2}, LG1/E;->hasNext()Z

    .line 751
    .line 752
    .line 753
    move-result v4

    .line 754
    if-eqz v4, :cond_2e

    .line 755
    .line 756
    invoke-virtual {v2}, LG1/E;->next()Ljava/lang/Object;

    .line 757
    .line 758
    .line 759
    move-result-object v4

    .line 760
    check-cast v4, Lx0/a;

    .line 761
    .line 762
    invoke-interface {v4}, Lx0/a;->a()I

    .line 763
    .line 764
    .line 765
    move-result v5

    .line 766
    const v7, 0x6c727473

    .line 767
    .line 768
    .line 769
    if-ne v5, v7, :cond_26

    .line 770
    .line 771
    check-cast v4, Lx0/f;

    .line 772
    .line 773
    add-int/lit8 v12, v6, 0x1

    .line 774
    .line 775
    const-class v5, Lx0/d;

    .line 776
    .line 777
    invoke-virtual {v4, v5}, Lx0/f;->b(Ljava/lang/Class;)Lx0/a;

    .line 778
    .line 779
    .line 780
    move-result-object v5

    .line 781
    check-cast v5, Lx0/d;

    .line 782
    .line 783
    const-class v7, Lx0/g;

    .line 784
    .line 785
    invoke-virtual {v4, v7}, Lx0/f;->b(Ljava/lang/Class;)Lx0/a;

    .line 786
    .line 787
    .line 788
    move-result-object v7

    .line 789
    check-cast v7, Lx0/g;

    .line 790
    .line 791
    const-string v8, "AviExtractor"

    .line 792
    .line 793
    if-nez v5, :cond_28

    .line 794
    .line 795
    const-string v4, "Missing Stream Header"

    .line 796
    .line 797
    invoke-static {v8, v4}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V

    .line 798
    .line 799
    .line 800
    :cond_27
    :goto_14
    const/4 v4, 0x0

    .line 801
    goto :goto_15

    .line 802
    :cond_28
    if-nez v7, :cond_29

    .line 803
    .line 804
    const-string v4, "Missing Stream Format"

    .line 805
    .line 806
    invoke-static {v8, v4}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V

    .line 807
    .line 808
    .line 809
    goto :goto_14

    .line 810
    :cond_29
    iget v8, v5, Lx0/d;->d:I

    .line 811
    .line 812
    int-to-long v13, v8

    .line 813
    iget v8, v5, Lx0/d;->b:I

    .line 814
    .line 815
    int-to-long v8, v8

    .line 816
    const-wide/32 v10, 0xf4240

    .line 817
    .line 818
    .line 819
    mul-long v15, v8, v10

    .line 820
    .line 821
    iget v8, v5, Lx0/d;->c:I

    .line 822
    .line 823
    int-to-long v8, v8

    .line 824
    sget v10, LY/x;->a:I

    .line 825
    .line 826
    sget-object v19, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    .line 827
    .line 828
    move-wide/from16 v17, v8

    .line 829
    .line 830
    invoke-static/range {v13 .. v19}, LY/x;->R(JJJLjava/math/RoundingMode;)J

    .line 831
    .line 832
    .line 833
    move-result-wide v13

    .line 834
    iget-object v7, v7, Lx0/g;->a:LV/o;

    .line 835
    .line 836
    invoke-virtual {v7}, LV/o;->a()LV/n;

    .line 837
    .line 838
    .line 839
    move-result-object v8

    .line 840
    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    .line 841
    .line 842
    .line 843
    move-result-object v9

    .line 844
    iput-object v9, v8, LV/n;->a:Ljava/lang/String;

    .line 845
    .line 846
    iget v9, v5, Lx0/d;->e:I

    .line 847
    .line 848
    if-eqz v9, :cond_2a

    .line 849
    .line 850
    iput v9, v8, LV/n;->n:I

    .line 851
    .line 852
    :cond_2a
    const-class v9, Lx0/h;

    .line 853
    .line 854
    invoke-virtual {v4, v9}, Lx0/f;->b(Ljava/lang/Class;)Lx0/a;

    .line 855
    .line 856
    .line 857
    move-result-object v4

    .line 858
    check-cast v4, Lx0/h;

    .line 859
    .line 860
    if-eqz v4, :cond_2b

    .line 861
    .line 862
    iget-object v4, v4, Lx0/h;->a:Ljava/lang/String;

    .line 863
    .line 864
    iput-object v4, v8, LV/n;->b:Ljava/lang/String;

    .line 865
    .line 866
    :cond_2b
    iget-object v4, v7, LV/o;->n:Ljava/lang/String;

    .line 867
    .line 868
    invoke-static {v4}, LV/F;->g(Ljava/lang/String;)I

    .line 869
    .line 870
    .line 871
    move-result v7

    .line 872
    if-eq v7, v3, :cond_2c

    .line 873
    .line 874
    const/4 v4, 0x2

    .line 875
    if-ne v7, v4, :cond_27

    .line 876
    .line 877
    :cond_2c
    iget-object v4, v0, Lx0/b;->f:Lv0/p;

    .line 878
    .line 879
    invoke-interface {v4, v6, v7}, Lv0/p;->s(II)Lv0/F;

    .line 880
    .line 881
    .line 882
    move-result-object v11

    .line 883
    new-instance v4, LV/o;

    .line 884
    .line 885
    invoke-direct {v4, v8}, LV/o;-><init>(LV/n;)V

    .line 886
    .line 887
    .line 888
    invoke-interface {v11, v4}, Lv0/F;->b(LV/o;)V

    .line 889
    .line 890
    .line 891
    new-instance v4, Lx0/e;

    .line 892
    .line 893
    iget v10, v5, Lx0/d;->d:I

    .line 894
    .line 895
    move-object v5, v4

    .line 896
    move-wide v8, v13

    .line 897
    invoke-direct/range {v5 .. v11}, Lx0/e;-><init>(IIJILv0/F;)V

    .line 898
    .line 899
    .line 900
    iget-wide v5, v0, Lx0/b;->h:J

    .line 901
    .line 902
    invoke-static {v5, v6, v13, v14}, Ljava/lang/Math;->max(JJ)J

    .line 903
    .line 904
    .line 905
    move-result-wide v5

    .line 906
    iput-wide v5, v0, Lx0/b;->h:J

    .line 907
    .line 908
    :goto_15
    if-eqz v4, :cond_2d

    .line 909
    .line 910
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 911
    .line 912
    .line 913
    :cond_2d
    move v6, v12

    .line 914
    goto/16 :goto_13

    .line 915
    .line 916
    :cond_2e
    const/4 v4, 0x0

    .line 917
    new-array v2, v4, [Lx0/e;

    .line 918
    .line 919
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 920
    .line 921
    .line 922
    move-result-object v1

    .line 923
    check-cast v1, [Lx0/e;

    .line 924
    .line 925
    iput-object v1, v0, Lx0/b;->i:[Lx0/e;

    .line 926
    .line 927
    iget-object v1, v0, Lx0/b;->f:Lv0/p;

    .line 928
    .line 929
    invoke-interface {v1}, Lv0/p;->o()V

    .line 930
    .line 931
    .line 932
    const/4 v1, 0x3

    .line 933
    iput v1, v0, Lx0/b;->e:I

    .line 934
    .line 935
    return v4

    .line 936
    :cond_2f
    const-string v1, "AviHeader not found"

    .line 937
    .line 938
    const/4 v2, 0x0

    .line 939
    invoke-static {v2, v1}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 940
    .line 941
    .line 942
    move-result-object v1

    .line 943
    throw v1

    .line 944
    :cond_30
    const/4 v2, 0x0

    .line 945
    new-instance v1, Ljava/lang/StringBuilder;

    .line 946
    .line 947
    const-string v3, "Unexpected header list type "

    .line 948
    .line 949
    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 950
    .line 951
    .line 952
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 953
    .line 954
    .line 955
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 956
    .line 957
    .line 958
    move-result-object v1

    .line 959
    invoke-static {v2, v1}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 960
    .line 961
    .line 962
    move-result-object v1

    .line 963
    throw v1

    .line 964
    :pswitch_5
    iget-object v3, v2, LY/q;->a:[B

    .line 965
    .line 966
    check-cast v1, Lv0/k;

    .line 967
    .line 968
    const/4 v4, 0x0

    .line 969
    invoke-virtual {v1, v3, v4, v10, v4}, Lv0/k;->c([BIIZ)Z

    .line 970
    .line 971
    .line 972
    invoke-virtual {v2, v4}, LY/q;->G(I)V

    .line 973
    .line 974
    .line 975
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 976
    .line 977
    .line 978
    invoke-virtual {v2}, LY/q;->j()I

    .line 979
    .line 980
    .line 981
    move-result v1

    .line 982
    iput v1, v11, Lt0/e;->a:I

    .line 983
    .line 984
    invoke-virtual {v2}, LY/q;->j()I

    .line 985
    .line 986
    .line 987
    move-result v1

    .line 988
    iput v1, v11, Lt0/e;->b:I

    .line 989
    .line 990
    iput v4, v11, Lt0/e;->c:I

    .line 991
    .line 992
    iget v1, v11, Lt0/e;->a:I

    .line 993
    .line 994
    if-ne v1, v9, :cond_32

    .line 995
    .line 996
    invoke-virtual {v2}, LY/q;->j()I

    .line 997
    .line 998
    .line 999
    move-result v1

    .line 1000
    iput v1, v11, Lt0/e;->c:I

    .line 1001
    .line 1002
    const v2, 0x6c726468

    .line 1003
    .line 1004
    .line 1005
    if-ne v1, v2, :cond_31

    .line 1006
    .line 1007
    iget v1, v11, Lt0/e;->b:I

    .line 1008
    .line 1009
    iput v1, v0, Lx0/b;->l:I

    .line 1010
    .line 1011
    const/4 v1, 0x2

    .line 1012
    iput v1, v0, Lx0/b;->e:I

    .line 1013
    .line 1014
    return v4

    .line 1015
    :cond_31
    new-instance v1, Ljava/lang/StringBuilder;

    .line 1016
    .line 1017
    const-string v2, "hdrl expected, found: "

    .line 1018
    .line 1019
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1020
    .line 1021
    .line 1022
    iget v2, v11, Lt0/e;->c:I

    .line 1023
    .line 1024
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1025
    .line 1026
    .line 1027
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1028
    .line 1029
    .line 1030
    move-result-object v1

    .line 1031
    const/4 v2, 0x0

    .line 1032
    invoke-static {v2, v1}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 1033
    .line 1034
    .line 1035
    move-result-object v1

    .line 1036
    throw v1

    .line 1037
    :cond_32
    const/4 v2, 0x0

    .line 1038
    new-instance v1, Ljava/lang/StringBuilder;

    .line 1039
    .line 1040
    const-string v3, "LIST expected, found: "

    .line 1041
    .line 1042
    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1043
    .line 1044
    .line 1045
    iget v3, v11, Lt0/e;->a:I

    .line 1046
    .line 1047
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1048
    .line 1049
    .line 1050
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1051
    .line 1052
    .line 1053
    move-result-object v1

    .line 1054
    invoke-static {v2, v1}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 1055
    .line 1056
    .line 1057
    move-result-object v1

    .line 1058
    throw v1

    .line 1059
    :pswitch_6
    move-object v2, v5

    .line 1060
    invoke-virtual/range {p0 .. p1}, Lx0/b;->l(Lv0/o;)Z

    .line 1061
    .line 1062
    .line 1063
    move-result v4

    .line 1064
    if-eqz v4, :cond_33

    .line 1065
    .line 1066
    check-cast v1, Lv0/k;

    .line 1067
    .line 1068
    invoke-virtual {v1, v10}, Lv0/k;->b(I)V

    .line 1069
    .line 1070
    .line 1071
    iput v3, v0, Lx0/b;->e:I

    .line 1072
    .line 1073
    goto/16 :goto_11

    .line 1074
    .line 1075
    :cond_33
    const-string v1, "AVI Header List not found"

    .line 1076
    .line 1077
    invoke-static {v2, v1}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 1078
    .line 1079
    .line 1080
    move-result-object v1

    .line 1081
    throw v1

    .line 1082
    nop

    .line 1083
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final d(Lv0/p;)V
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lx0/b;->e:I

    .line 3
    .line 4
    iget-boolean v0, p0, Lx0/b;->c:Z

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    new-instance v0, LE/o;

    .line 9
    .line 10
    iget-object v1, p0, Lx0/b;->d:LB2/a;

    .line 11
    .line 12
    invoke-direct {v0, p1, v1}, LE/o;-><init>(Lv0/p;LS0/h;)V

    .line 13
    .line 14
    .line 15
    move-object p1, v0

    .line 16
    :cond_0
    iput-object p1, p0, Lx0/b;->f:Lv0/p;

    .line 17
    .line 18
    const-wide/16 v0, -0x1

    .line 19
    .line 20
    iput-wide v0, p0, Lx0/b;->j:J

    .line 21
    .line 22
    return-void
.end method

.method public final e()Lv0/n;
    .locals 0

    .line 1
    return-object p0
.end method

.method public final i(JJ)V
    .locals 5

    .line 1
    const-wide/16 p3, -0x1

    .line 2
    .line 3
    iput-wide p3, p0, Lx0/b;->j:J

    .line 4
    .line 5
    const/4 p3, 0x0

    .line 6
    iput-object p3, p0, Lx0/b;->k:Lx0/e;

    .line 7
    .line 8
    iget-object p3, p0, Lx0/b;->i:[Lx0/e;

    .line 9
    .line 10
    array-length p4, p3

    .line 11
    const/4 v0, 0x0

    .line 12
    const/4 v1, 0x0

    .line 13
    :goto_0
    if-ge v1, p4, :cond_1

    .line 14
    .line 15
    aget-object v2, p3, v1

    .line 16
    .line 17
    iget v3, v2, Lx0/e;->j:I

    .line 18
    .line 19
    if-nez v3, :cond_0

    .line 20
    .line 21
    iput v0, v2, Lx0/e;->h:I

    .line 22
    .line 23
    goto :goto_1

    .line 24
    :cond_0
    iget-object v3, v2, Lx0/e;->l:[J

    .line 25
    .line 26
    const/4 v4, 0x1

    .line 27
    invoke-static {v3, p1, p2, v4}, LY/x;->e([JJZ)I

    .line 28
    .line 29
    .line 30
    move-result v3

    .line 31
    iget-object v4, v2, Lx0/e;->m:[I

    .line 32
    .line 33
    aget v3, v4, v3

    .line 34
    .line 35
    iput v3, v2, Lx0/e;->h:I

    .line 36
    .line 37
    :goto_1
    add-int/lit8 v1, v1, 0x1

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_1
    const-wide/16 p3, 0x0

    .line 41
    .line 42
    cmp-long v1, p1, p3

    .line 43
    .line 44
    if-nez v1, :cond_3

    .line 45
    .line 46
    iget-object p1, p0, Lx0/b;->i:[Lx0/e;

    .line 47
    .line 48
    array-length p1, p1

    .line 49
    if-nez p1, :cond_2

    .line 50
    .line 51
    iput v0, p0, Lx0/b;->e:I

    .line 52
    .line 53
    goto :goto_2

    .line 54
    :cond_2
    const/4 p1, 0x3

    .line 55
    iput p1, p0, Lx0/b;->e:I

    .line 56
    .line 57
    :goto_2
    return-void

    .line 58
    :cond_3
    const/4 p1, 0x6

    .line 59
    iput p1, p0, Lx0/b;->e:I

    .line 60
    .line 61
    return-void
.end method

.method public final l(Lv0/o;)Z
    .locals 4

    .line 1
    iget-object v0, p0, Lx0/b;->a:LY/q;

    .line 2
    .line 3
    iget-object v1, v0, LY/q;->a:[B

    .line 4
    .line 5
    check-cast p1, Lv0/k;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    const/16 v3, 0xc

    .line 9
    .line 10
    invoke-virtual {p1, v1, v2, v3, v2}, Lv0/k;->g([BIIZ)Z

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0, v2}, LY/q;->G(I)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0}, LY/q;->j()I

    .line 17
    .line 18
    .line 19
    move-result p1

    .line 20
    const v1, 0x46464952

    .line 21
    .line 22
    .line 23
    if-eq p1, v1, :cond_0

    .line 24
    .line 25
    return v2

    .line 26
    :cond_0
    const/4 p1, 0x4

    .line 27
    invoke-virtual {v0, p1}, LY/q;->H(I)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0}, LY/q;->j()I

    .line 31
    .line 32
    .line 33
    move-result p1

    .line 34
    const v0, 0x20495641

    .line 35
    .line 36
    .line 37
    if-ne p1, v0, :cond_1

    .line 38
    .line 39
    const/4 v2, 0x1

    .line 40
    :cond_1
    return v2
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
