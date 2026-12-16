.class public final LA0/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/n;


# instance fields
.field public final a:[B

.field public final b:LY/q;

.field public final c:Z

.field public final d:LV/r;

.field public e:Lv0/p;

.field public f:Lv0/F;

.field public g:I

.field public h:LV/E;

.field public i:Lv0/s;

.field public j:I

.field public k:I

.field public l:LA0/c;

.field public m:I

.field public n:J


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/16 v0, 0x2a

    .line 5
    .line 6
    new-array v0, v0, [B

    .line 7
    .line 8
    iput-object v0, p0, LA0/d;->a:[B

    .line 9
    .line 10
    new-instance v0, LY/q;

    .line 11
    .line 12
    const v1, 0x8000

    .line 13
    .line 14
    .line 15
    new-array v1, v1, [B

    .line 16
    .line 17
    const/4 v2, 0x0

    .line 18
    invoke-direct {v0, v1, v2}, LY/q;-><init>([BI)V

    .line 19
    .line 20
    .line 21
    iput-object v0, p0, LA0/d;->b:LY/q;

    .line 22
    .line 23
    iput-boolean v2, p0, LA0/d;->c:Z

    .line 24
    .line 25
    new-instance v0, LV/r;

    .line 26
    .line 27
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 28
    .line 29
    .line 30
    iput-object v0, p0, LA0/d;->d:LV/r;

    .line 31
    .line 32
    iput v2, p0, LA0/d;->g:I

    .line 33
    .line 34
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 0

    .line 1
    return-void
.end method

.method public final c(Lv0/o;LV/r;)I
    .locals 29

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    const/4 v1, 0x2

    .line 4
    const/4 v2, 0x0

    .line 5
    const/4 v3, 0x1

    .line 6
    iget v4, v0, LA0/d;->g:I

    .line 7
    .line 8
    const/4 v5, 0x0

    .line 9
    if-eqz v4, :cond_28

    .line 10
    .line 11
    iget-object v6, v0, LA0/d;->a:[B

    .line 12
    .line 13
    if-eq v4, v3, :cond_27

    .line 14
    .line 15
    const/4 v7, 0x4

    .line 16
    const/4 v8, 0x3

    .line 17
    if-eq v4, v1, :cond_25

    .line 18
    .line 19
    const/4 v9, 0x7

    .line 20
    const/4 v10, 0x6

    .line 21
    if-eq v4, v8, :cond_1c

    .line 22
    .line 23
    const-wide/16 v11, 0x0

    .line 24
    .line 25
    const-wide/16 v13, -0x1

    .line 26
    .line 27
    const/4 v6, 0x5

    .line 28
    if-eq v4, v7, :cond_16

    .line 29
    .line 30
    if-ne v4, v6, :cond_15

    .line 31
    .line 32
    iget-object v4, v0, LA0/d;->f:Lv0/F;

    .line 33
    .line 34
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 35
    .line 36
    .line 37
    iget-object v4, v0, LA0/d;->i:Lv0/s;

    .line 38
    .line 39
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 40
    .line 41
    .line 42
    iget-object v4, v0, LA0/d;->l:LA0/c;

    .line 43
    .line 44
    if-eqz v4, :cond_0

    .line 45
    .line 46
    iget-object v6, v4, LA0/c;->c:Lv0/e;

    .line 47
    .line 48
    if-eqz v6, :cond_0

    .line 49
    .line 50
    move-object/from16 v1, p1

    .line 51
    .line 52
    check-cast v1, Lv0/k;

    .line 53
    .line 54
    move-object/from16 v2, p2

    .line 55
    .line 56
    invoke-virtual {v4, v1, v2}, LA0/c;->b(Lv0/k;LV/r;)I

    .line 57
    .line 58
    .line 59
    move-result v2

    .line 60
    goto/16 :goto_d

    .line 61
    .line 62
    :cond_0
    iget-wide v6, v0, LA0/d;->n:J

    .line 63
    .line 64
    const/4 v4, -0x1

    .line 65
    cmp-long v8, v6, v13

    .line 66
    .line 67
    if-nez v8, :cond_7

    .line 68
    .line 69
    iget-object v6, v0, LA0/d;->i:Lv0/s;

    .line 70
    .line 71
    move-object/from16 v7, p1

    .line 72
    .line 73
    check-cast v7, Lv0/k;

    .line 74
    .line 75
    iput v2, v7, Lv0/k;->l:I

    .line 76
    .line 77
    move-object/from16 v7, p1

    .line 78
    .line 79
    check-cast v7, Lv0/k;

    .line 80
    .line 81
    invoke-virtual {v7, v3, v2}, Lv0/k;->o(IZ)Z

    .line 82
    .line 83
    .line 84
    new-array v8, v3, [B

    .line 85
    .line 86
    invoke-virtual {v7, v8, v2, v3, v2}, Lv0/k;->g([BIIZ)Z

    .line 87
    .line 88
    .line 89
    aget-byte v8, v8, v2

    .line 90
    .line 91
    and-int/2addr v8, v3

    .line 92
    if-ne v8, v3, :cond_1

    .line 93
    .line 94
    const/4 v8, 0x1

    .line 95
    goto :goto_0

    .line 96
    :cond_1
    const/4 v8, 0x0

    .line 97
    :goto_0
    invoke-virtual {v7, v1, v2}, Lv0/k;->o(IZ)Z

    .line 98
    .line 99
    .line 100
    if-eqz v8, :cond_2

    .line 101
    .line 102
    goto :goto_1

    .line 103
    :cond_2
    const/4 v9, 0x6

    .line 104
    :goto_1
    new-instance v1, LY/q;

    .line 105
    .line 106
    invoke-direct {v1, v9}, LY/q;-><init>(I)V

    .line 107
    .line 108
    .line 109
    iget-object v10, v1, LY/q;->a:[B

    .line 110
    .line 111
    const/4 v13, 0x0

    .line 112
    :goto_2
    if-ge v13, v9, :cond_4

    .line 113
    .line 114
    sub-int v14, v9, v13

    .line 115
    .line 116
    invoke-virtual {v7, v10, v13, v14}, Lv0/k;->q([BII)I

    .line 117
    .line 118
    .line 119
    move-result v14

    .line 120
    if-ne v14, v4, :cond_3

    .line 121
    .line 122
    goto :goto_3

    .line 123
    :cond_3
    add-int/2addr v13, v14

    .line 124
    goto :goto_2

    .line 125
    :cond_4
    :goto_3
    invoke-virtual {v1, v13}, LY/q;->F(I)V

    .line 126
    .line 127
    .line 128
    iput v2, v7, Lv0/k;->l:I

    .line 129
    .line 130
    :try_start_0
    invoke-virtual {v1}, LY/q;->B()J

    .line 131
    .line 132
    .line 133
    move-result-wide v9
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 134
    if-eqz v8, :cond_5

    .line 135
    .line 136
    :goto_4
    move-wide v11, v9

    .line 137
    goto :goto_5

    .line 138
    :cond_5
    iget v1, v6, Lv0/s;->b:I

    .line 139
    .line 140
    int-to-long v6, v1

    .line 141
    mul-long v9, v9, v6

    .line 142
    .line 143
    goto :goto_4

    .line 144
    :catch_0
    nop

    .line 145
    const/4 v3, 0x0

    .line 146
    :goto_5
    if-eqz v3, :cond_6

    .line 147
    .line 148
    iput-wide v11, v0, LA0/d;->n:J

    .line 149
    .line 150
    goto/16 :goto_d

    .line 151
    .line 152
    :cond_6
    invoke-static {v5, v5}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 153
    .line 154
    .line 155
    move-result-object v1

    .line 156
    throw v1

    .line 157
    :cond_7
    iget-object v1, v0, LA0/d;->b:LY/q;

    .line 158
    .line 159
    iget v5, v1, LY/q;->c:I

    .line 160
    .line 161
    const-wide/32 v6, 0xf4240

    .line 162
    .line 163
    .line 164
    const v8, 0x8000

    .line 165
    .line 166
    .line 167
    if-ge v5, v8, :cond_a

    .line 168
    .line 169
    iget-object v9, v1, LY/q;->a:[B

    .line 170
    .line 171
    sub-int/2addr v8, v5

    .line 172
    move-object/from16 v10, p1

    .line 173
    .line 174
    check-cast v10, Lv0/k;

    .line 175
    .line 176
    invoke-virtual {v10, v9, v5, v8}, Lv0/k;->m([BII)I

    .line 177
    .line 178
    .line 179
    move-result v8

    .line 180
    if-ne v8, v4, :cond_8

    .line 181
    .line 182
    const/4 v9, 0x1

    .line 183
    goto :goto_6

    .line 184
    :cond_8
    const/4 v9, 0x0

    .line 185
    :goto_6
    if-nez v9, :cond_9

    .line 186
    .line 187
    add-int/2addr v5, v8

    .line 188
    invoke-virtual {v1, v5}, LY/q;->F(I)V

    .line 189
    .line 190
    .line 191
    goto :goto_7

    .line 192
    :cond_9
    invoke-virtual {v1}, LY/q;->a()I

    .line 193
    .line 194
    .line 195
    move-result v5

    .line 196
    if-nez v5, :cond_b

    .line 197
    .line 198
    iget-wide v1, v0, LA0/d;->n:J

    .line 199
    .line 200
    mul-long v1, v1, v6

    .line 201
    .line 202
    iget-object v3, v0, LA0/d;->i:Lv0/s;

    .line 203
    .line 204
    sget v5, LY/x;->a:I

    .line 205
    .line 206
    iget v3, v3, Lv0/s;->e:I

    .line 207
    .line 208
    int-to-long v5, v3

    .line 209
    div-long v8, v1, v5

    .line 210
    .line 211
    iget-object v7, v0, LA0/d;->f:Lv0/F;

    .line 212
    .line 213
    iget v11, v0, LA0/d;->m:I

    .line 214
    .line 215
    const/4 v13, 0x0

    .line 216
    const/4 v10, 0x1

    .line 217
    const/4 v12, 0x0

    .line 218
    invoke-interface/range {v7 .. v13}, Lv0/F;->e(JIIILv0/E;)V

    .line 219
    .line 220
    .line 221
    const/4 v2, -0x1

    .line 222
    goto/16 :goto_d

    .line 223
    .line 224
    :cond_a
    const/4 v9, 0x0

    .line 225
    :cond_b
    :goto_7
    iget v4, v1, LY/q;->b:I

    .line 226
    .line 227
    iget v5, v0, LA0/d;->m:I

    .line 228
    .line 229
    iget v8, v0, LA0/d;->j:I

    .line 230
    .line 231
    if-ge v5, v8, :cond_c

    .line 232
    .line 233
    sub-int/2addr v8, v5

    .line 234
    invoke-virtual {v1}, LY/q;->a()I

    .line 235
    .line 236
    .line 237
    move-result v5

    .line 238
    invoke-static {v8, v5}, Ljava/lang/Math;->min(II)I

    .line 239
    .line 240
    .line 241
    move-result v5

    .line 242
    invoke-virtual {v1, v5}, LY/q;->H(I)V

    .line 243
    .line 244
    .line 245
    :cond_c
    iget-object v5, v0, LA0/d;->i:Lv0/s;

    .line 246
    .line 247
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 248
    .line 249
    .line 250
    iget v5, v1, LY/q;->b:I

    .line 251
    .line 252
    :goto_8
    iget v8, v1, LY/q;->c:I

    .line 253
    .line 254
    const/16 v10, 0x10

    .line 255
    .line 256
    sub-int/2addr v8, v10

    .line 257
    iget-object v11, v0, LA0/d;->d:LV/r;

    .line 258
    .line 259
    if-gt v5, v8, :cond_e

    .line 260
    .line 261
    invoke-virtual {v1, v5}, LY/q;->G(I)V

    .line 262
    .line 263
    .line 264
    iget-object v8, v0, LA0/d;->i:Lv0/s;

    .line 265
    .line 266
    iget v12, v0, LA0/d;->k:I

    .line 267
    .line 268
    invoke-static {v1, v8, v12, v11}, Lv0/b;->b(LY/q;Lv0/s;ILV/r;)Z

    .line 269
    .line 270
    .line 271
    move-result v8

    .line 272
    if-eqz v8, :cond_d

    .line 273
    .line 274
    invoke-virtual {v1, v5}, LY/q;->G(I)V

    .line 275
    .line 276
    .line 277
    iget-wide v8, v11, LV/r;->a:J

    .line 278
    .line 279
    goto :goto_c

    .line 280
    :cond_d
    add-int/2addr v5, v3

    .line 281
    goto :goto_8

    .line 282
    :cond_e
    if-eqz v9, :cond_12

    .line 283
    .line 284
    :goto_9
    iget v8, v1, LY/q;->c:I

    .line 285
    .line 286
    iget v9, v0, LA0/d;->j:I

    .line 287
    .line 288
    sub-int v9, v8, v9

    .line 289
    .line 290
    if-gt v5, v9, :cond_11

    .line 291
    .line 292
    invoke-virtual {v1, v5}, LY/q;->G(I)V

    .line 293
    .line 294
    .line 295
    :try_start_1
    iget-object v8, v0, LA0/d;->i:Lv0/s;

    .line 296
    .line 297
    iget v9, v0, LA0/d;->k:I

    .line 298
    .line 299
    invoke-static {v1, v8, v9, v11}, Lv0/b;->b(LY/q;Lv0/s;ILV/r;)Z

    .line 300
    .line 301
    .line 302
    move-result v8
    :try_end_1
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_1 .. :try_end_1} :catch_1

    .line 303
    goto :goto_a

    .line 304
    :catch_1
    const/4 v8, 0x0

    .line 305
    :goto_a
    iget v9, v1, LY/q;->b:I

    .line 306
    .line 307
    iget v12, v1, LY/q;->c:I

    .line 308
    .line 309
    if-le v9, v12, :cond_f

    .line 310
    .line 311
    const/4 v8, 0x0

    .line 312
    :cond_f
    if-eqz v8, :cond_10

    .line 313
    .line 314
    invoke-virtual {v1, v5}, LY/q;->G(I)V

    .line 315
    .line 316
    .line 317
    iget-wide v8, v11, LV/r;->a:J

    .line 318
    .line 319
    goto :goto_c

    .line 320
    :cond_10
    add-int/2addr v5, v3

    .line 321
    goto :goto_9

    .line 322
    :cond_11
    invoke-virtual {v1, v8}, LY/q;->G(I)V

    .line 323
    .line 324
    .line 325
    goto :goto_b

    .line 326
    :cond_12
    invoke-virtual {v1, v5}, LY/q;->G(I)V

    .line 327
    .line 328
    .line 329
    :goto_b
    move-wide v8, v13

    .line 330
    :goto_c
    iget v3, v1, LY/q;->b:I

    .line 331
    .line 332
    sub-int/2addr v3, v4

    .line 333
    invoke-virtual {v1, v4}, LY/q;->G(I)V

    .line 334
    .line 335
    .line 336
    iget-object v4, v0, LA0/d;->f:Lv0/F;

    .line 337
    .line 338
    invoke-interface {v4, v3, v1}, Lv0/F;->a(ILY/q;)V

    .line 339
    .line 340
    .line 341
    iget v4, v0, LA0/d;->m:I

    .line 342
    .line 343
    add-int/2addr v3, v4

    .line 344
    iput v3, v0, LA0/d;->m:I

    .line 345
    .line 346
    cmp-long v4, v8, v13

    .line 347
    .line 348
    if-eqz v4, :cond_13

    .line 349
    .line 350
    iget-wide v4, v0, LA0/d;->n:J

    .line 351
    .line 352
    mul-long v4, v4, v6

    .line 353
    .line 354
    iget-object v6, v0, LA0/d;->i:Lv0/s;

    .line 355
    .line 356
    sget v7, LY/x;->a:I

    .line 357
    .line 358
    iget v6, v6, Lv0/s;->e:I

    .line 359
    .line 360
    int-to-long v6, v6

    .line 361
    div-long v16, v4, v6

    .line 362
    .line 363
    iget-object v15, v0, LA0/d;->f:Lv0/F;

    .line 364
    .line 365
    const/16 v21, 0x0

    .line 366
    .line 367
    const/16 v18, 0x1

    .line 368
    .line 369
    const/16 v20, 0x0

    .line 370
    .line 371
    move/from16 v19, v3

    .line 372
    .line 373
    invoke-interface/range {v15 .. v21}, Lv0/F;->e(JIIILv0/E;)V

    .line 374
    .line 375
    .line 376
    iput v2, v0, LA0/d;->m:I

    .line 377
    .line 378
    iput-wide v8, v0, LA0/d;->n:J

    .line 379
    .line 380
    :cond_13
    invoke-virtual {v1}, LY/q;->a()I

    .line 381
    .line 382
    .line 383
    move-result v3

    .line 384
    if-ge v3, v10, :cond_14

    .line 385
    .line 386
    invoke-virtual {v1}, LY/q;->a()I

    .line 387
    .line 388
    .line 389
    move-result v3

    .line 390
    iget-object v4, v1, LY/q;->a:[B

    .line 391
    .line 392
    iget v5, v1, LY/q;->b:I

    .line 393
    .line 394
    invoke-static {v4, v5, v4, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 395
    .line 396
    .line 397
    invoke-virtual {v1, v2}, LY/q;->G(I)V

    .line 398
    .line 399
    .line 400
    invoke-virtual {v1, v3}, LY/q;->F(I)V

    .line 401
    .line 402
    .line 403
    :cond_14
    :goto_d
    return v2

    .line 404
    :cond_15
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 405
    .line 406
    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    .line 407
    .line 408
    .line 409
    throw v1

    .line 410
    :cond_16
    move-object/from16 v3, p1

    .line 411
    .line 412
    check-cast v3, Lv0/k;

    .line 413
    .line 414
    iput v2, v3, Lv0/k;->l:I

    .line 415
    .line 416
    new-instance v3, LY/q;

    .line 417
    .line 418
    invoke-direct {v3, v1}, LY/q;-><init>(I)V

    .line 419
    .line 420
    .line 421
    iget-object v4, v3, LY/q;->a:[B

    .line 422
    .line 423
    move-object/from16 v7, p1

    .line 424
    .line 425
    check-cast v7, Lv0/k;

    .line 426
    .line 427
    invoke-virtual {v7, v4, v2, v1, v2}, Lv0/k;->g([BIIZ)Z

    .line 428
    .line 429
    .line 430
    invoke-virtual {v3}, LY/q;->A()I

    .line 431
    .line 432
    .line 433
    move-result v3

    .line 434
    shr-int/lit8 v1, v3, 0x2

    .line 435
    .line 436
    const/16 v4, 0x3ffe

    .line 437
    .line 438
    if-ne v1, v4, :cond_1b

    .line 439
    .line 440
    iput v2, v7, Lv0/k;->l:I

    .line 441
    .line 442
    iput v3, v0, LA0/d;->k:I

    .line 443
    .line 444
    iget-object v1, v0, LA0/d;->e:Lv0/p;

    .line 445
    .line 446
    sget v3, LY/x;->a:I

    .line 447
    .line 448
    iget-wide v3, v7, Lv0/k;->j:J

    .line 449
    .line 450
    iget-object v5, v0, LA0/d;->i:Lv0/s;

    .line 451
    .line 452
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 453
    .line 454
    .line 455
    iget-object v5, v0, LA0/d;->i:Lv0/s;

    .line 456
    .line 457
    iget-object v8, v5, Lv0/s;->k:LB/c;

    .line 458
    .line 459
    if-eqz v8, :cond_17

    .line 460
    .line 461
    new-instance v7, Lv0/r;

    .line 462
    .line 463
    invoke-direct {v7, v2, v3, v4, v5}, Lv0/r;-><init>(IJLjava/lang/Object;)V

    .line 464
    .line 465
    .line 466
    goto/16 :goto_10

    .line 467
    .line 468
    :cond_17
    iget-wide v7, v7, Lv0/k;->i:J

    .line 469
    .line 470
    cmp-long v9, v7, v13

    .line 471
    .line 472
    if-eqz v9, :cond_1a

    .line 473
    .line 474
    iget-wide v13, v5, Lv0/s;->j:J

    .line 475
    .line 476
    cmp-long v9, v13, v11

    .line 477
    .line 478
    if-lez v9, :cond_1a

    .line 479
    .line 480
    new-instance v9, LA0/c;

    .line 481
    .line 482
    iget v11, v0, LA0/d;->k:I

    .line 483
    .line 484
    new-instance v12, LA0/a;

    .line 485
    .line 486
    invoke-direct {v12, v2, v5}, LA0/a;-><init>(ILjava/lang/Object;)V

    .line 487
    .line 488
    .line 489
    new-instance v13, LA0/b;

    .line 490
    .line 491
    invoke-direct {v13, v5, v11}, LA0/b;-><init>(Lv0/s;I)V

    .line 492
    .line 493
    .line 494
    invoke-virtual {v5}, Lv0/s;->b()J

    .line 495
    .line 496
    .line 497
    move-result-wide v18

    .line 498
    iget v11, v5, Lv0/s;->c:I

    .line 499
    .line 500
    iget v14, v5, Lv0/s;->d:I

    .line 501
    .line 502
    if-lez v14, :cond_18

    .line 503
    .line 504
    int-to-long v14, v14

    .line 505
    move-wide/from16 v24, v7

    .line 506
    .line 507
    int-to-long v6, v11

    .line 508
    add-long/2addr v14, v6

    .line 509
    const-wide/16 v6, 0x2

    .line 510
    .line 511
    div-long/2addr v14, v6

    .line 512
    const-wide/16 v6, 0x1

    .line 513
    .line 514
    add-long/2addr v14, v6

    .line 515
    move-wide/from16 v26, v14

    .line 516
    .line 517
    goto :goto_f

    .line 518
    :cond_18
    move-wide/from16 v24, v7

    .line 519
    .line 520
    iget v6, v5, Lv0/s;->b:I

    .line 521
    .line 522
    iget v7, v5, Lv0/s;->a:I

    .line 523
    .line 524
    if-ne v7, v6, :cond_19

    .line 525
    .line 526
    if-lez v7, :cond_19

    .line 527
    .line 528
    int-to-long v6, v7

    .line 529
    goto :goto_e

    .line 530
    :cond_19
    const-wide/16 v6, 0x1000

    .line 531
    .line 532
    :goto_e
    iget v8, v5, Lv0/s;->g:I

    .line 533
    .line 534
    int-to-long v14, v8

    .line 535
    mul-long v6, v6, v14

    .line 536
    .line 537
    iget v8, v5, Lv0/s;->h:I

    .line 538
    .line 539
    int-to-long v14, v8

    .line 540
    mul-long v6, v6, v14

    .line 541
    .line 542
    const-wide/16 v14, 0x8

    .line 543
    .line 544
    div-long/2addr v6, v14

    .line 545
    const-wide/16 v14, 0x40

    .line 546
    .line 547
    add-long/2addr v6, v14

    .line 548
    move-wide/from16 v26, v6

    .line 549
    .line 550
    :goto_f
    invoke-static {v10, v11}, Ljava/lang/Math;->max(II)I

    .line 551
    .line 552
    .line 553
    move-result v28

    .line 554
    iget-wide v5, v5, Lv0/s;->j:J

    .line 555
    .line 556
    move-object v15, v9

    .line 557
    move-object/from16 v16, v12

    .line 558
    .line 559
    move-object/from16 v17, v13

    .line 560
    .line 561
    move-wide/from16 v20, v5

    .line 562
    .line 563
    move-wide/from16 v22, v3

    .line 564
    .line 565
    invoke-direct/range {v15 .. v28}, LA0/c;-><init>(Lv0/f;Lv0/h;JJJJJI)V

    .line 566
    .line 567
    .line 568
    iput-object v9, v0, LA0/d;->l:LA0/c;

    .line 569
    .line 570
    iget-object v7, v9, LA0/c;->a:Lv0/d;

    .line 571
    .line 572
    goto :goto_10

    .line 573
    :cond_1a
    new-instance v7, Lv0/r;

    .line 574
    .line 575
    invoke-virtual {v5}, Lv0/s;->b()J

    .line 576
    .line 577
    .line 578
    move-result-wide v3

    .line 579
    invoke-direct {v7, v3, v4}, Lv0/r;-><init>(J)V

    .line 580
    .line 581
    .line 582
    :goto_10
    invoke-interface {v1, v7}, Lv0/p;->v(Lv0/z;)V

    .line 583
    .line 584
    .line 585
    const/4 v1, 0x5

    .line 586
    iput v1, v0, LA0/d;->g:I

    .line 587
    .line 588
    return v2

    .line 589
    :cond_1b
    iput v2, v7, Lv0/k;->l:I

    .line 590
    .line 591
    const-string v1, "First frame does not start with sync code."

    .line 592
    .line 593
    invoke-static {v5, v1}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 594
    .line 595
    .line 596
    move-result-object v1

    .line 597
    throw v1

    .line 598
    :cond_1c
    iget-object v1, v0, LA0/d;->i:Lv0/s;

    .line 599
    .line 600
    const/4 v3, 0x0

    .line 601
    :goto_11
    if-nez v3, :cond_24

    .line 602
    .line 603
    move-object/from16 v3, p1

    .line 604
    .line 605
    check-cast v3, Lv0/k;

    .line 606
    .line 607
    iput v2, v3, Lv0/k;->l:I

    .line 608
    .line 609
    new-instance v3, LT0/f;

    .line 610
    .line 611
    new-array v4, v7, [B

    .line 612
    .line 613
    invoke-direct {v3, v4, v7}, LT0/f;-><init>([BI)V

    .line 614
    .line 615
    .line 616
    move-object/from16 v5, p1

    .line 617
    .line 618
    check-cast v5, Lv0/k;

    .line 619
    .line 620
    invoke-virtual {v5, v4, v2, v7, v2}, Lv0/k;->g([BIIZ)Z

    .line 621
    .line 622
    .line 623
    invoke-virtual {v3}, LT0/f;->h()Z

    .line 624
    .line 625
    .line 626
    move-result v4

    .line 627
    invoke-virtual {v3, v9}, LT0/f;->i(I)I

    .line 628
    .line 629
    .line 630
    move-result v11

    .line 631
    const/16 v12, 0x18

    .line 632
    .line 633
    invoke-virtual {v3, v12}, LT0/f;->i(I)I

    .line 634
    .line 635
    .line 636
    move-result v3

    .line 637
    add-int/2addr v3, v7

    .line 638
    if-nez v11, :cond_1d

    .line 639
    .line 640
    const/16 v1, 0x26

    .line 641
    .line 642
    new-array v3, v1, [B

    .line 643
    .line 644
    invoke-virtual {v5, v3, v2, v1, v2}, Lv0/k;->c([BIIZ)Z

    .line 645
    .line 646
    .line 647
    new-instance v1, Lv0/s;

    .line 648
    .line 649
    invoke-direct {v1, v3, v7}, Lv0/s;-><init>([BI)V

    .line 650
    .line 651
    .line 652
    goto/16 :goto_17

    .line 653
    .line 654
    :cond_1d
    if-eqz v1, :cond_23

    .line 655
    .line 656
    if-ne v11, v8, :cond_1e

    .line 657
    .line 658
    new-instance v11, LY/q;

    .line 659
    .line 660
    invoke-direct {v11, v3}, LY/q;-><init>(I)V

    .line 661
    .line 662
    .line 663
    iget-object v12, v11, LY/q;->a:[B

    .line 664
    .line 665
    invoke-virtual {v5, v12, v2, v3, v2}, Lv0/k;->c([BIIZ)Z

    .line 666
    .line 667
    .line 668
    invoke-static {v11}, Lv0/b;->t(LY/q;)LB/c;

    .line 669
    .line 670
    .line 671
    move-result-object v23

    .line 672
    new-instance v3, Lv0/s;

    .line 673
    .line 674
    iget-wide v11, v1, Lv0/s;->j:J

    .line 675
    .line 676
    iget-object v5, v1, Lv0/s;->l:LV/E;

    .line 677
    .line 678
    iget v14, v1, Lv0/s;->a:I

    .line 679
    .line 680
    iget v15, v1, Lv0/s;->b:I

    .line 681
    .line 682
    iget v13, v1, Lv0/s;->c:I

    .line 683
    .line 684
    iget v9, v1, Lv0/s;->d:I

    .line 685
    .line 686
    iget v8, v1, Lv0/s;->e:I

    .line 687
    .line 688
    iget v10, v1, Lv0/s;->g:I

    .line 689
    .line 690
    iget v1, v1, Lv0/s;->h:I

    .line 691
    .line 692
    move/from16 v16, v13

    .line 693
    .line 694
    move-object v13, v3

    .line 695
    move/from16 v17, v9

    .line 696
    .line 697
    move/from16 v18, v8

    .line 698
    .line 699
    move/from16 v19, v10

    .line 700
    .line 701
    move/from16 v20, v1

    .line 702
    .line 703
    move-wide/from16 v21, v11

    .line 704
    .line 705
    move-object/from16 v24, v5

    .line 706
    .line 707
    invoke-direct/range {v13 .. v24}, Lv0/s;-><init>(IIIIIIIJLB/c;LV/E;)V

    .line 708
    .line 709
    .line 710
    :goto_12
    move-object v1, v3

    .line 711
    goto/16 :goto_17

    .line 712
    .line 713
    :cond_1e
    iget-object v8, v1, Lv0/s;->l:LV/E;

    .line 714
    .line 715
    if-ne v11, v7, :cond_20

    .line 716
    .line 717
    new-instance v9, LY/q;

    .line 718
    .line 719
    invoke-direct {v9, v3}, LY/q;-><init>(I)V

    .line 720
    .line 721
    .line 722
    iget-object v10, v9, LY/q;->a:[B

    .line 723
    .line 724
    invoke-virtual {v5, v10, v2, v3, v2}, Lv0/k;->c([BIIZ)Z

    .line 725
    .line 726
    .line 727
    invoke-virtual {v9, v7}, LY/q;->H(I)V

    .line 728
    .line 729
    .line 730
    invoke-static {v9, v2, v2}, Lv0/b;->u(LY/q;ZZ)Lh/M;

    .line 731
    .line 732
    .line 733
    move-result-object v3

    .line 734
    iget-object v3, v3, Lh/M;->g:Ljava/lang/Object;

    .line 735
    .line 736
    check-cast v3, [Ljava/lang/String;

    .line 737
    .line 738
    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 739
    .line 740
    .line 741
    move-result-object v3

    .line 742
    invoke-static {v3}, Lv0/b;->r(Ljava/util/List;)LV/E;

    .line 743
    .line 744
    .line 745
    move-result-object v3

    .line 746
    if-nez v8, :cond_1f

    .line 747
    .line 748
    :goto_13
    move-object/from16 v19, v3

    .line 749
    .line 750
    goto :goto_14

    .line 751
    :cond_1f
    invoke-virtual {v8, v3}, LV/E;->e(LV/E;)LV/E;

    .line 752
    .line 753
    .line 754
    move-result-object v3

    .line 755
    goto :goto_13

    .line 756
    :goto_14
    new-instance v3, Lv0/s;

    .line 757
    .line 758
    iget-wide v14, v1, Lv0/s;->j:J

    .line 759
    .line 760
    iget-object v5, v1, Lv0/s;->k:LB/c;

    .line 761
    .line 762
    iget v9, v1, Lv0/s;->a:I

    .line 763
    .line 764
    iget v10, v1, Lv0/s;->b:I

    .line 765
    .line 766
    iget v11, v1, Lv0/s;->c:I

    .line 767
    .line 768
    iget v12, v1, Lv0/s;->d:I

    .line 769
    .line 770
    iget v13, v1, Lv0/s;->e:I

    .line 771
    .line 772
    iget v8, v1, Lv0/s;->g:I

    .line 773
    .line 774
    iget v1, v1, Lv0/s;->h:I

    .line 775
    .line 776
    move/from16 v16, v8

    .line 777
    .line 778
    move-object v8, v3

    .line 779
    move-wide/from16 v17, v14

    .line 780
    .line 781
    move/from16 v14, v16

    .line 782
    .line 783
    move v15, v1

    .line 784
    move-wide/from16 v16, v17

    .line 785
    .line 786
    move-object/from16 v18, v5

    .line 787
    .line 788
    invoke-direct/range {v8 .. v19}, Lv0/s;-><init>(IIIIIIIJLB/c;LV/E;)V

    .line 789
    .line 790
    .line 791
    goto :goto_12

    .line 792
    :cond_20
    const/4 v9, 0x6

    .line 793
    if-ne v11, v9, :cond_22

    .line 794
    .line 795
    new-instance v9, LY/q;

    .line 796
    .line 797
    invoke-direct {v9, v3}, LY/q;-><init>(I)V

    .line 798
    .line 799
    .line 800
    iget-object v10, v9, LY/q;->a:[B

    .line 801
    .line 802
    invoke-virtual {v5, v10, v2, v3, v2}, Lv0/k;->c([BIIZ)Z

    .line 803
    .line 804
    .line 805
    invoke-virtual {v9, v7}, LY/q;->H(I)V

    .line 806
    .line 807
    .line 808
    invoke-static {v9}, LH0/a;->d(LY/q;)LH0/a;

    .line 809
    .line 810
    .line 811
    move-result-object v3

    .line 812
    invoke-static {v3}, LG1/G;->o(Ljava/lang/Object;)LG1/Y;

    .line 813
    .line 814
    .line 815
    move-result-object v3

    .line 816
    new-instance v5, LV/E;

    .line 817
    .line 818
    invoke-direct {v5, v3}, LV/E;-><init>(Ljava/util/List;)V

    .line 819
    .line 820
    .line 821
    if-nez v8, :cond_21

    .line 822
    .line 823
    :goto_15
    move-object/from16 v19, v5

    .line 824
    .line 825
    goto :goto_16

    .line 826
    :cond_21
    invoke-virtual {v8, v5}, LV/E;->e(LV/E;)LV/E;

    .line 827
    .line 828
    .line 829
    move-result-object v5

    .line 830
    goto :goto_15

    .line 831
    :goto_16
    new-instance v3, Lv0/s;

    .line 832
    .line 833
    iget-wide v14, v1, Lv0/s;->j:J

    .line 834
    .line 835
    iget-object v5, v1, Lv0/s;->k:LB/c;

    .line 836
    .line 837
    iget v9, v1, Lv0/s;->a:I

    .line 838
    .line 839
    iget v10, v1, Lv0/s;->b:I

    .line 840
    .line 841
    iget v11, v1, Lv0/s;->c:I

    .line 842
    .line 843
    iget v12, v1, Lv0/s;->d:I

    .line 844
    .line 845
    iget v13, v1, Lv0/s;->e:I

    .line 846
    .line 847
    iget v8, v1, Lv0/s;->g:I

    .line 848
    .line 849
    iget v1, v1, Lv0/s;->h:I

    .line 850
    .line 851
    move/from16 v16, v8

    .line 852
    .line 853
    move-object v8, v3

    .line 854
    move-wide/from16 v17, v14

    .line 855
    .line 856
    move/from16 v14, v16

    .line 857
    .line 858
    move v15, v1

    .line 859
    move-wide/from16 v16, v17

    .line 860
    .line 861
    move-object/from16 v18, v5

    .line 862
    .line 863
    invoke-direct/range {v8 .. v19}, Lv0/s;-><init>(IIIIIIIJLB/c;LV/E;)V

    .line 864
    .line 865
    .line 866
    goto/16 :goto_12

    .line 867
    .line 868
    :cond_22
    invoke-virtual {v5, v3}, Lv0/k;->b(I)V

    .line 869
    .line 870
    .line 871
    :goto_17
    sget v3, LY/x;->a:I

    .line 872
    .line 873
    iput-object v1, v0, LA0/d;->i:Lv0/s;

    .line 874
    .line 875
    move v3, v4

    .line 876
    const/4 v8, 0x3

    .line 877
    const/4 v9, 0x7

    .line 878
    const/4 v10, 0x6

    .line 879
    goto/16 :goto_11

    .line 880
    .line 881
    :cond_23
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 882
    .line 883
    invoke-direct {v1}, Ljava/lang/IllegalArgumentException;-><init>()V

    .line 884
    .line 885
    .line 886
    throw v1

    .line 887
    :cond_24
    iget-object v1, v0, LA0/d;->i:Lv0/s;

    .line 888
    .line 889
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 890
    .line 891
    .line 892
    iget-object v1, v0, LA0/d;->i:Lv0/s;

    .line 893
    .line 894
    iget v1, v1, Lv0/s;->c:I

    .line 895
    .line 896
    const/4 v3, 0x6

    .line 897
    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    .line 898
    .line 899
    .line 900
    move-result v1

    .line 901
    iput v1, v0, LA0/d;->j:I

    .line 902
    .line 903
    iget-object v1, v0, LA0/d;->f:Lv0/F;

    .line 904
    .line 905
    sget v3, LY/x;->a:I

    .line 906
    .line 907
    iget-object v3, v0, LA0/d;->i:Lv0/s;

    .line 908
    .line 909
    iget-object v4, v0, LA0/d;->h:LV/E;

    .line 910
    .line 911
    invoke-virtual {v3, v6, v4}, Lv0/s;->c([BLV/E;)LV/o;

    .line 912
    .line 913
    .line 914
    move-result-object v3

    .line 915
    invoke-interface {v1, v3}, Lv0/F;->b(LV/o;)V

    .line 916
    .line 917
    .line 918
    iput v7, v0, LA0/d;->g:I

    .line 919
    .line 920
    return v2

    .line 921
    :cond_25
    new-instance v1, LY/q;

    .line 922
    .line 923
    invoke-direct {v1, v7}, LY/q;-><init>(I)V

    .line 924
    .line 925
    .line 926
    iget-object v3, v1, LY/q;->a:[B

    .line 927
    .line 928
    move-object/from16 v4, p1

    .line 929
    .line 930
    check-cast v4, Lv0/k;

    .line 931
    .line 932
    invoke-virtual {v4, v3, v2, v7, v2}, Lv0/k;->c([BIIZ)Z

    .line 933
    .line 934
    .line 935
    invoke-virtual {v1}, LY/q;->w()J

    .line 936
    .line 937
    .line 938
    move-result-wide v3

    .line 939
    const-wide/32 v6, 0x664c6143

    .line 940
    .line 941
    .line 942
    cmp-long v1, v3, v6

    .line 943
    .line 944
    if-nez v1, :cond_26

    .line 945
    .line 946
    const/4 v1, 0x3

    .line 947
    iput v1, v0, LA0/d;->g:I

    .line 948
    .line 949
    return v2

    .line 950
    :cond_26
    const-string v1, "Failed to read FLAC stream marker."

    .line 951
    .line 952
    invoke-static {v5, v1}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 953
    .line 954
    .line 955
    move-result-object v1

    .line 956
    throw v1

    .line 957
    :cond_27
    array-length v3, v6

    .line 958
    move-object/from16 v4, p1

    .line 959
    .line 960
    check-cast v4, Lv0/k;

    .line 961
    .line 962
    invoke-virtual {v4, v6, v2, v3, v2}, Lv0/k;->g([BIIZ)Z

    .line 963
    .line 964
    .line 965
    move-object/from16 v3, p1

    .line 966
    .line 967
    check-cast v3, Lv0/k;

    .line 968
    .line 969
    iput v2, v3, Lv0/k;->l:I

    .line 970
    .line 971
    iput v1, v0, LA0/d;->g:I

    .line 972
    .line 973
    return v2

    .line 974
    :cond_28
    move-object/from16 v1, p1

    .line 975
    .line 976
    check-cast v1, Lv0/k;

    .line 977
    .line 978
    iput v2, v1, Lv0/k;->l:I

    .line 979
    .line 980
    move-object/from16 v1, p1

    .line 981
    .line 982
    check-cast v1, Lv0/k;

    .line 983
    .line 984
    invoke-virtual {v1}, Lv0/k;->h()J

    .line 985
    .line 986
    .line 987
    move-result-wide v6

    .line 988
    iget-boolean v4, v0, LA0/d;->c:Z

    .line 989
    .line 990
    if-nez v4, :cond_29

    .line 991
    .line 992
    move-object v4, v5

    .line 993
    goto :goto_18

    .line 994
    :cond_29
    sget-object v4, LJ0/h;->k:LE/j;

    .line 995
    .line 996
    :goto_18
    new-instance v8, La1/a;

    .line 997
    .line 998
    invoke-direct {v8, v3}, La1/a;-><init>(I)V

    .line 999
    .line 1000
    .line 1001
    invoke-virtual {v8, v1, v4}, La1/a;->a(Lv0/k;LE/j;)LV/E;

    .line 1002
    .line 1003
    .line 1004
    move-result-object v4

    .line 1005
    if-eqz v4, :cond_2b

    .line 1006
    .line 1007
    iget-object v8, v4, LV/E;->g:[LV/D;

    .line 1008
    .line 1009
    array-length v8, v8

    .line 1010
    if-nez v8, :cond_2a

    .line 1011
    .line 1012
    goto :goto_19

    .line 1013
    :cond_2a
    move-object v5, v4

    .line 1014
    :cond_2b
    :goto_19
    invoke-virtual {v1}, Lv0/k;->h()J

    .line 1015
    .line 1016
    .line 1017
    move-result-wide v8

    .line 1018
    sub-long/2addr v8, v6

    .line 1019
    long-to-int v4, v8

    .line 1020
    invoke-virtual {v1, v4}, Lv0/k;->b(I)V

    .line 1021
    .line 1022
    .line 1023
    iput-object v5, v0, LA0/d;->h:LV/E;

    .line 1024
    .line 1025
    iput v3, v0, LA0/d;->g:I

    .line 1026
    .line 1027
    return v2
.end method

.method public final d(Lv0/p;)V
    .locals 2

    .line 1
    iput-object p1, p0, LA0/d;->e:Lv0/p;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    const/4 v1, 0x1

    .line 5
    invoke-interface {p1, v0, v1}, Lv0/p;->s(II)Lv0/F;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    iput-object v0, p0, LA0/d;->f:Lv0/F;

    .line 10
    .line 11
    invoke-interface {p1}, Lv0/p;->o()V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method public final e()Lv0/n;
    .locals 0

    .line 1
    return-object p0
.end method

.method public final i(JJ)V
    .locals 4

    .line 1
    const/4 v0, 0x0

    .line 2
    const-wide/16 v1, 0x0

    .line 3
    .line 4
    cmp-long v3, p1, v1

    .line 5
    .line 6
    if-nez v3, :cond_0

    .line 7
    .line 8
    iput v0, p0, LA0/d;->g:I

    .line 9
    .line 10
    goto :goto_0

    .line 11
    :cond_0
    iget-object p1, p0, LA0/d;->l:LA0/c;

    .line 12
    .line 13
    if-eqz p1, :cond_1

    .line 14
    .line 15
    invoke-virtual {p1, p3, p4}, LA0/c;->d(J)V

    .line 16
    .line 17
    .line 18
    :cond_1
    :goto_0
    cmp-long p1, p3, v1

    .line 19
    .line 20
    if-nez p1, :cond_2

    .line 21
    .line 22
    goto :goto_1

    .line 23
    :cond_2
    const-wide/16 v1, -0x1

    .line 24
    .line 25
    :goto_1
    iput-wide v1, p0, LA0/d;->n:J

    .line 26
    .line 27
    iput v0, p0, LA0/d;->m:I

    .line 28
    .line 29
    iget-object p1, p0, LA0/d;->b:LY/q;

    .line 30
    .line 31
    invoke-virtual {p1, v0}, LY/q;->D(I)V

    .line 32
    .line 33
    .line 34
    return-void
.end method

.method public final l(Lv0/o;)Z
    .locals 6

    .line 1
    check-cast p1, Lv0/k;

    .line 2
    .line 3
    sget-object v0, LJ0/h;->k:LE/j;

    .line 4
    .line 5
    new-instance v1, La1/a;

    .line 6
    .line 7
    const/4 v2, 0x1

    .line 8
    invoke-direct {v1, v2}, La1/a;-><init>(I)V

    .line 9
    .line 10
    .line 11
    invoke-virtual {v1, p1, v0}, La1/a;->a(Lv0/k;LE/j;)LV/E;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    if-eqz v0, :cond_0

    .line 16
    .line 17
    iget-object v0, v0, LV/E;->g:[LV/D;

    .line 18
    .line 19
    array-length v0, v0

    .line 20
    :cond_0
    new-instance v0, LY/q;

    .line 21
    .line 22
    const/4 v1, 0x4

    .line 23
    invoke-direct {v0, v1}, LY/q;-><init>(I)V

    .line 24
    .line 25
    .line 26
    iget-object v2, v0, LY/q;->a:[B

    .line 27
    .line 28
    const/4 v3, 0x0

    .line 29
    invoke-virtual {p1, v2, v3, v1, v3}, Lv0/k;->g([BIIZ)Z

    .line 30
    .line 31
    .line 32
    invoke-virtual {v0}, LY/q;->w()J

    .line 33
    .line 34
    .line 35
    move-result-wide v0

    .line 36
    const-wide/32 v4, 0x664c6143

    .line 37
    .line 38
    .line 39
    cmp-long p1, v0, v4

    .line 40
    .line 41
    if-nez p1, :cond_1

    .line 42
    .line 43
    const/4 v3, 0x1

    .line 44
    :cond_1
    return v3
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
