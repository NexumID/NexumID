.class public final Lt0/t;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lt0/g;

.field public final b:Lt0/w;

.field public c:Z

.field public d:I

.field public e:J

.field public f:J

.field public g:J

.field public h:J

.field public i:Z

.field public j:F

.field public k:LY/s;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lt0/g;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p2, p0, Lt0/t;->a:Lt0/g;

    .line 5
    .line 6
    new-instance p2, Lt0/w;

    .line 7
    .line 8
    invoke-direct {p2, p1}, Lt0/w;-><init>(Landroid/content/Context;)V

    .line 9
    .line 10
    .line 11
    iput-object p2, p0, Lt0/t;->b:Lt0/w;

    .line 12
    .line 13
    const/4 p1, 0x0

    .line 14
    iput p1, p0, Lt0/t;->d:I

    .line 15
    .line 16
    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    iput-wide p1, p0, Lt0/t;->e:J

    .line 22
    .line 23
    iput-wide p1, p0, Lt0/t;->g:J

    .line 24
    .line 25
    iput-wide p1, p0, Lt0/t;->h:J

    .line 26
    .line 27
    const/high16 p1, 0x3f800000    # 1.0f

    .line 28
    .line 29
    iput p1, p0, Lt0/t;->j:F

    .line 30
    .line 31
    sget-object p1, LY/s;->a:LY/s;

    .line 32
    .line 33
    iput-object p1, p0, Lt0/t;->k:LY/s;

    .line 34
    .line 35
    return-void
.end method


# virtual methods
.method public final a(JJJJZLE2/d;)I
    .locals 24

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-wide/from16 v1, p1

    .line 4
    .line 5
    move-wide/from16 v3, p3

    .line 6
    .line 7
    move-object/from16 v5, p10

    .line 8
    .line 9
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    .line 10
    .line 11
    .line 12
    .line 13
    .line 14
    iput-wide v6, v5, LE2/d;->a:J

    .line 15
    .line 16
    iput-wide v6, v5, LE2/d;->b:J

    .line 17
    .line 18
    iget-wide v8, v0, Lt0/t;->e:J

    .line 19
    .line 20
    cmp-long v10, v8, v6

    .line 21
    .line 22
    if-nez v10, :cond_0

    .line 23
    .line 24
    iput-wide v3, v0, Lt0/t;->e:J

    .line 25
    .line 26
    :cond_0
    iget-wide v8, v0, Lt0/t;->g:J

    .line 27
    .line 28
    const-wide/16 v10, -0x1

    .line 29
    .line 30
    const-wide/16 v14, 0x3e8

    .line 31
    .line 32
    const/4 v12, 0x0

    .line 33
    const/4 v13, 0x1

    .line 34
    cmp-long v18, v8, v1

    .line 35
    .line 36
    if-eqz v18, :cond_9

    .line 37
    .line 38
    iget-object v8, v0, Lt0/t;->b:Lt0/w;

    .line 39
    .line 40
    iget-wide v6, v8, Lt0/w;->n:J

    .line 41
    .line 42
    cmp-long v9, v6, v10

    .line 43
    .line 44
    if-eqz v9, :cond_1

    .line 45
    .line 46
    iput-wide v6, v8, Lt0/w;->p:J

    .line 47
    .line 48
    iget-wide v6, v8, Lt0/w;->o:J

    .line 49
    .line 50
    iput-wide v6, v8, Lt0/w;->q:J

    .line 51
    .line 52
    :cond_1
    iget-wide v6, v8, Lt0/w;->m:J

    .line 53
    .line 54
    const-wide/16 v20, 0x1

    .line 55
    .line 56
    add-long v6, v6, v20

    .line 57
    .line 58
    iput-wide v6, v8, Lt0/w;->m:J

    .line 59
    .line 60
    mul-long v6, v1, v14

    .line 61
    .line 62
    iget-object v9, v8, Lt0/w;->a:Lt0/b;

    .line 63
    .line 64
    iget-object v10, v9, Lt0/b;->a:Lt0/a;

    .line 65
    .line 66
    invoke-virtual {v10, v6, v7}, Lt0/a;->b(J)V

    .line 67
    .line 68
    .line 69
    iget-object v10, v9, Lt0/b;->a:Lt0/a;

    .line 70
    .line 71
    invoke-virtual {v10}, Lt0/a;->a()Z

    .line 72
    .line 73
    .line 74
    move-result v10

    .line 75
    if-eqz v10, :cond_2

    .line 76
    .line 77
    iput-boolean v12, v9, Lt0/b;->c:Z

    .line 78
    .line 79
    goto :goto_1

    .line 80
    :cond_2
    iget-wide v10, v9, Lt0/b;->d:J

    .line 81
    .line 82
    const-wide v18, -0x7fffffffffffffffL    # -4.9E-324

    .line 83
    .line 84
    .line 85
    .line 86
    .line 87
    cmp-long v22, v10, v18

    .line 88
    .line 89
    if-eqz v22, :cond_6

    .line 90
    .line 91
    iget-boolean v10, v9, Lt0/b;->c:Z

    .line 92
    .line 93
    if-eqz v10, :cond_4

    .line 94
    .line 95
    iget-object v10, v9, Lt0/b;->b:Lt0/a;

    .line 96
    .line 97
    iget-wide v14, v10, Lt0/a;->d:J

    .line 98
    .line 99
    const-wide/16 v16, 0x0

    .line 100
    .line 101
    cmp-long v11, v14, v16

    .line 102
    .line 103
    if-nez v11, :cond_3

    .line 104
    .line 105
    const/4 v10, 0x0

    .line 106
    goto :goto_0

    .line 107
    :cond_3
    sub-long v14, v14, v20

    .line 108
    .line 109
    const-wide/16 v20, 0xf

    .line 110
    .line 111
    rem-long v14, v14, v20

    .line 112
    .line 113
    long-to-int v11, v14

    .line 114
    iget-object v10, v10, Lt0/a;->g:[Z

    .line 115
    .line 116
    aget-boolean v10, v10, v11

    .line 117
    .line 118
    :goto_0
    if-eqz v10, :cond_5

    .line 119
    .line 120
    :cond_4
    iget-object v10, v9, Lt0/b;->b:Lt0/a;

    .line 121
    .line 122
    invoke-virtual {v10}, Lt0/a;->c()V

    .line 123
    .line 124
    .line 125
    iget-object v10, v9, Lt0/b;->b:Lt0/a;

    .line 126
    .line 127
    iget-wide v14, v9, Lt0/b;->d:J

    .line 128
    .line 129
    invoke-virtual {v10, v14, v15}, Lt0/a;->b(J)V

    .line 130
    .line 131
    .line 132
    :cond_5
    iput-boolean v13, v9, Lt0/b;->c:Z

    .line 133
    .line 134
    iget-object v10, v9, Lt0/b;->b:Lt0/a;

    .line 135
    .line 136
    invoke-virtual {v10, v6, v7}, Lt0/a;->b(J)V

    .line 137
    .line 138
    .line 139
    :cond_6
    :goto_1
    iget-boolean v10, v9, Lt0/b;->c:Z

    .line 140
    .line 141
    if-eqz v10, :cond_7

    .line 142
    .line 143
    iget-object v10, v9, Lt0/b;->b:Lt0/a;

    .line 144
    .line 145
    invoke-virtual {v10}, Lt0/a;->a()Z

    .line 146
    .line 147
    .line 148
    move-result v10

    .line 149
    if-eqz v10, :cond_7

    .line 150
    .line 151
    iget-object v10, v9, Lt0/b;->a:Lt0/a;

    .line 152
    .line 153
    iget-object v11, v9, Lt0/b;->b:Lt0/a;

    .line 154
    .line 155
    iput-object v11, v9, Lt0/b;->a:Lt0/a;

    .line 156
    .line 157
    iput-object v10, v9, Lt0/b;->b:Lt0/a;

    .line 158
    .line 159
    iput-boolean v12, v9, Lt0/b;->c:Z

    .line 160
    .line 161
    :cond_7
    iput-wide v6, v9, Lt0/b;->d:J

    .line 162
    .line 163
    iget-object v6, v9, Lt0/b;->a:Lt0/a;

    .line 164
    .line 165
    invoke-virtual {v6}, Lt0/a;->a()Z

    .line 166
    .line 167
    .line 168
    move-result v6

    .line 169
    if-eqz v6, :cond_8

    .line 170
    .line 171
    const/4 v6, 0x0

    .line 172
    goto :goto_2

    .line 173
    :cond_8
    iget v6, v9, Lt0/b;->e:I

    .line 174
    .line 175
    add-int/2addr v6, v13

    .line 176
    :goto_2
    iput v6, v9, Lt0/b;->e:I

    .line 177
    .line 178
    invoke-virtual {v8}, Lt0/w;->c()V

    .line 179
    .line 180
    .line 181
    iput-wide v1, v0, Lt0/t;->g:J

    .line 182
    .line 183
    :cond_9
    sub-long/2addr v1, v3

    .line 184
    long-to-double v1, v1

    .line 185
    iget v6, v0, Lt0/t;->j:F

    .line 186
    .line 187
    float-to-double v6, v6

    .line 188
    div-double/2addr v1, v6

    .line 189
    double-to-long v1, v1

    .line 190
    iget-boolean v6, v0, Lt0/t;->c:Z

    .line 191
    .line 192
    if-eqz v6, :cond_a

    .line 193
    .line 194
    iget-object v6, v0, Lt0/t;->k:LY/s;

    .line 195
    .line 196
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 197
    .line 198
    .line 199
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 200
    .line 201
    .line 202
    move-result-wide v6

    .line 203
    invoke-static {v6, v7}, LY/x;->L(J)J

    .line 204
    .line 205
    .line 206
    move-result-wide v6

    .line 207
    sub-long v6, v6, p5

    .line 208
    .line 209
    sub-long/2addr v1, v6

    .line 210
    :cond_a
    iput-wide v1, v5, LE2/d;->a:J

    .line 211
    .line 212
    iget-wide v6, v0, Lt0/t;->h:J

    .line 213
    .line 214
    const-wide/16 v8, -0x7530

    .line 215
    .line 216
    const/4 v10, 0x3

    .line 217
    const/4 v11, 0x2

    .line 218
    const-wide v14, -0x7fffffffffffffffL    # -4.9E-324

    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    cmp-long v20, v6, v14

    .line 224
    .line 225
    if-eqz v20, :cond_c

    .line 226
    .line 227
    iget-boolean v6, v0, Lt0/t;->i:Z

    .line 228
    .line 229
    if-nez v6, :cond_c

    .line 230
    .line 231
    :cond_b
    const/4 v1, 0x0

    .line 232
    goto :goto_4

    .line 233
    :cond_c
    iget v6, v0, Lt0/t;->d:I

    .line 234
    .line 235
    if-eqz v6, :cond_10

    .line 236
    .line 237
    if-eq v6, v13, :cond_f

    .line 238
    .line 239
    if-eq v6, v11, :cond_e

    .line 240
    .line 241
    if-ne v6, v10, :cond_d

    .line 242
    .line 243
    iget-object v6, v0, Lt0/t;->k:LY/s;

    .line 244
    .line 245
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 246
    .line 247
    .line 248
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 249
    .line 250
    .line 251
    move-result-wide v6

    .line 252
    invoke-static {v6, v7}, LY/x;->L(J)J

    .line 253
    .line 254
    .line 255
    move-result-wide v6

    .line 256
    iget-wide v14, v0, Lt0/t;->f:J

    .line 257
    .line 258
    sub-long/2addr v6, v14

    .line 259
    iget-boolean v14, v0, Lt0/t;->c:Z

    .line 260
    .line 261
    if-eqz v14, :cond_b

    .line 262
    .line 263
    cmp-long v14, v1, v8

    .line 264
    .line 265
    if-gez v14, :cond_b

    .line 266
    .line 267
    const-wide/32 v1, 0x186a0

    .line 268
    .line 269
    .line 270
    cmp-long v14, v6, v1

    .line 271
    .line 272
    if-lez v14, :cond_b

    .line 273
    .line 274
    goto :goto_3

    .line 275
    :cond_d
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 276
    .line 277
    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    .line 278
    .line 279
    .line 280
    throw v1

    .line 281
    :cond_e
    cmp-long v1, v3, p7

    .line 282
    .line 283
    if-ltz v1, :cond_b

    .line 284
    .line 285
    :cond_f
    :goto_3
    const/4 v1, 0x1

    .line 286
    goto :goto_4

    .line 287
    :cond_10
    iget-boolean v1, v0, Lt0/t;->c:Z

    .line 288
    .line 289
    :goto_4
    if-eqz v1, :cond_11

    .line 290
    .line 291
    return v12

    .line 292
    :cond_11
    iget-boolean v1, v0, Lt0/t;->c:Z

    .line 293
    .line 294
    if-eqz v1, :cond_12

    .line 295
    .line 296
    iget-wide v6, v0, Lt0/t;->e:J

    .line 297
    .line 298
    cmp-long v1, v3, v6

    .line 299
    .line 300
    if-nez v1, :cond_13

    .line 301
    .line 302
    :cond_12
    const/4 v1, 0x5

    .line 303
    goto/16 :goto_10

    .line 304
    .line 305
    :cond_13
    iget-object v1, v0, Lt0/t;->k:LY/s;

    .line 306
    .line 307
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 308
    .line 309
    .line 310
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    .line 311
    .line 312
    .line 313
    move-result-wide v6

    .line 314
    iget-object v1, v0, Lt0/t;->b:Lt0/w;

    .line 315
    .line 316
    iget-wide v14, v5, LE2/d;->a:J

    .line 317
    .line 318
    invoke-static {v14, v15}, Ljava/lang/Long;->signum(J)I

    .line 319
    .line 320
    .line 321
    const-wide/16 v20, 0x3e8

    .line 322
    .line 323
    mul-long v14, v14, v20

    .line 324
    .line 325
    add-long/2addr v14, v6

    .line 326
    iget-wide v10, v1, Lt0/w;->p:J

    .line 327
    .line 328
    const-wide/16 v20, -0x1

    .line 329
    .line 330
    cmp-long v23, v10, v20

    .line 331
    .line 332
    if-eqz v23, :cond_17

    .line 333
    .line 334
    iget-object v10, v1, Lt0/w;->a:Lt0/b;

    .line 335
    .line 336
    iget-object v10, v10, Lt0/b;->a:Lt0/a;

    .line 337
    .line 338
    invoke-virtual {v10}, Lt0/a;->a()Z

    .line 339
    .line 340
    .line 341
    move-result v10

    .line 342
    if-eqz v10, :cond_17

    .line 343
    .line 344
    iget-object v10, v1, Lt0/w;->a:Lt0/b;

    .line 345
    .line 346
    iget-object v11, v10, Lt0/b;->a:Lt0/a;

    .line 347
    .line 348
    invoke-virtual {v11}, Lt0/a;->a()Z

    .line 349
    .line 350
    .line 351
    move-result v11

    .line 352
    if-eqz v11, :cond_15

    .line 353
    .line 354
    iget-object v10, v10, Lt0/b;->a:Lt0/a;

    .line 355
    .line 356
    iget-wide v8, v10, Lt0/a;->e:J

    .line 357
    .line 358
    const-wide/16 v16, 0x0

    .line 359
    .line 360
    cmp-long v11, v8, v16

    .line 361
    .line 362
    if-nez v11, :cond_14

    .line 363
    .line 364
    const-wide/16 v10, 0x0

    .line 365
    .line 366
    goto :goto_5

    .line 367
    :cond_14
    iget-wide v10, v10, Lt0/a;->f:J

    .line 368
    .line 369
    div-long/2addr v10, v8

    .line 370
    goto :goto_5

    .line 371
    :cond_15
    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    .line 372
    .line 373
    .line 374
    .line 375
    .line 376
    :goto_5
    iget-wide v8, v1, Lt0/w;->q:J

    .line 377
    .line 378
    iget-wide v12, v1, Lt0/w;->m:J

    .line 379
    .line 380
    iget-wide v2, v1, Lt0/w;->p:J

    .line 381
    .line 382
    sub-long/2addr v12, v2

    .line 383
    mul-long v12, v12, v10

    .line 384
    .line 385
    long-to-float v2, v12

    .line 386
    iget v3, v1, Lt0/w;->i:F

    .line 387
    .line 388
    div-float/2addr v2, v3

    .line 389
    float-to-long v2, v2

    .line 390
    add-long/2addr v8, v2

    .line 391
    sub-long v2, v14, v8

    .line 392
    .line 393
    invoke-static {v2, v3}, Ljava/lang/Math;->abs(J)J

    .line 394
    .line 395
    .line 396
    move-result-wide v2

    .line 397
    const-wide/32 v10, 0x1312d00

    .line 398
    .line 399
    .line 400
    cmp-long v4, v2, v10

    .line 401
    .line 402
    if-gtz v4, :cond_16

    .line 403
    .line 404
    move-wide v14, v8

    .line 405
    goto :goto_6

    .line 406
    :cond_16
    const-wide/16 v2, 0x0

    .line 407
    .line 408
    iput-wide v2, v1, Lt0/w;->m:J

    .line 409
    .line 410
    const-wide/16 v2, -0x1

    .line 411
    .line 412
    iput-wide v2, v1, Lt0/w;->p:J

    .line 413
    .line 414
    iput-wide v2, v1, Lt0/w;->n:J

    .line 415
    .line 416
    :cond_17
    :goto_6
    iget-wide v2, v1, Lt0/w;->m:J

    .line 417
    .line 418
    iput-wide v2, v1, Lt0/w;->n:J

    .line 419
    .line 420
    iput-wide v14, v1, Lt0/w;->o:J

    .line 421
    .line 422
    iget-object v2, v1, Lt0/w;->c:Lt0/v;

    .line 423
    .line 424
    if-eqz v2, :cond_1c

    .line 425
    .line 426
    iget-wide v3, v1, Lt0/w;->k:J

    .line 427
    .line 428
    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    .line 429
    .line 430
    .line 431
    .line 432
    .line 433
    cmp-long v10, v3, v8

    .line 434
    .line 435
    if-nez v10, :cond_18

    .line 436
    .line 437
    goto :goto_9

    .line 438
    :cond_18
    iget-wide v2, v2, Lt0/v;->g:J

    .line 439
    .line 440
    cmp-long v4, v2, v8

    .line 441
    .line 442
    if-nez v4, :cond_19

    .line 443
    .line 444
    goto :goto_9

    .line 445
    :cond_19
    iget-wide v8, v1, Lt0/w;->k:J

    .line 446
    .line 447
    sub-long v10, v14, v2

    .line 448
    .line 449
    div-long/2addr v10, v8

    .line 450
    mul-long v10, v10, v8

    .line 451
    .line 452
    add-long/2addr v10, v2

    .line 453
    cmp-long v2, v14, v10

    .line 454
    .line 455
    if-gtz v2, :cond_1a

    .line 456
    .line 457
    sub-long v2, v10, v8

    .line 458
    .line 459
    goto :goto_7

    .line 460
    :cond_1a
    add-long/2addr v8, v10

    .line 461
    move-wide v2, v10

    .line 462
    move-wide v10, v8

    .line 463
    :goto_7
    sub-long v8, v10, v14

    .line 464
    .line 465
    sub-long/2addr v14, v2

    .line 466
    cmp-long v4, v8, v14

    .line 467
    .line 468
    if-gez v4, :cond_1b

    .line 469
    .line 470
    goto :goto_8

    .line 471
    :cond_1b
    move-wide v10, v2

    .line 472
    :goto_8
    iget-wide v1, v1, Lt0/w;->l:J

    .line 473
    .line 474
    sub-long v14, v10, v1

    .line 475
    .line 476
    :cond_1c
    :goto_9
    iput-wide v14, v5, LE2/d;->b:J

    .line 477
    .line 478
    sub-long/2addr v14, v6

    .line 479
    const-wide/16 v1, 0x3e8

    .line 480
    .line 481
    div-long/2addr v14, v1

    .line 482
    iput-wide v14, v5, LE2/d;->a:J

    .line 483
    .line 484
    iget-wide v1, v0, Lt0/t;->h:J

    .line 485
    .line 486
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    .line 487
    .line 488
    .line 489
    .line 490
    .line 491
    cmp-long v6, v1, v3

    .line 492
    .line 493
    if-eqz v6, :cond_1d

    .line 494
    .line 495
    iget-boolean v1, v0, Lt0/t;->i:Z

    .line 496
    .line 497
    if-nez v1, :cond_1d

    .line 498
    .line 499
    const/4 v1, 0x1

    .line 500
    goto :goto_a

    .line 501
    :cond_1d
    const/4 v1, 0x0

    .line 502
    :goto_a
    iget-object v2, v0, Lt0/t;->a:Lt0/g;

    .line 503
    .line 504
    const-wide/32 v3, -0x7a120

    .line 505
    .line 506
    .line 507
    cmp-long v6, v14, v3

    .line 508
    .line 509
    if-gez v6, :cond_1e

    .line 510
    .line 511
    if-nez p9, :cond_1e

    .line 512
    .line 513
    iget-object v3, v2, Ld0/f;->o:Ln0/Y;

    .line 514
    .line 515
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 516
    .line 517
    .line 518
    iget-wide v6, v2, Ld0/f;->q:J

    .line 519
    .line 520
    sub-long v6, p3, v6

    .line 521
    .line 522
    invoke-interface {v3, v6, v7}, Ln0/Y;->B(J)I

    .line 523
    .line 524
    .line 525
    move-result v3

    .line 526
    if-nez v3, :cond_1f

    .line 527
    .line 528
    :cond_1e
    const/4 v7, 0x0

    .line 529
    goto :goto_c

    .line 530
    :cond_1f
    if-eqz v1, :cond_20

    .line 531
    .line 532
    iget-object v4, v2, Lk0/s;->E0:Ld0/g;

    .line 533
    .line 534
    iget v6, v4, Ld0/g;->d:I

    .line 535
    .line 536
    add-int/2addr v6, v3

    .line 537
    iput v6, v4, Ld0/g;->d:I

    .line 538
    .line 539
    iget v3, v4, Ld0/g;->f:I

    .line 540
    .line 541
    iget v6, v2, Lt0/g;->f1:I

    .line 542
    .line 543
    add-int/2addr v3, v6

    .line 544
    iput v3, v4, Ld0/g;->f:I

    .line 545
    .line 546
    goto :goto_b

    .line 547
    :cond_20
    iget-object v4, v2, Lk0/s;->E0:Ld0/g;

    .line 548
    .line 549
    iget v6, v4, Ld0/g;->j:I

    .line 550
    .line 551
    const/4 v7, 0x1

    .line 552
    add-int/2addr v6, v7

    .line 553
    iput v6, v4, Ld0/g;->j:I

    .line 554
    .line 555
    iget v4, v2, Lt0/g;->f1:I

    .line 556
    .line 557
    invoke-virtual {v2, v3, v4}, Lt0/g;->F0(II)V

    .line 558
    .line 559
    .line 560
    :goto_b
    invoke-virtual {v2}, Lk0/s;->J()Z

    .line 561
    .line 562
    .line 563
    move-result v3

    .line 564
    if-eqz v3, :cond_21

    .line 565
    .line 566
    invoke-virtual {v2}, Lk0/s;->T()V

    .line 567
    .line 568
    .line 569
    :cond_21
    iget-object v2, v2, Lt0/g;->T0:Lt0/l;

    .line 570
    .line 571
    const/4 v7, 0x0

    .line 572
    if-eqz v2, :cond_22

    .line 573
    .line 574
    invoke-virtual {v2, v7}, Lt0/l;->a(Z)V

    .line 575
    .line 576
    .line 577
    :cond_22
    const/4 v2, 0x1

    .line 578
    goto :goto_d

    .line 579
    :goto_c
    const/4 v2, 0x0

    .line 580
    :goto_d
    if-eqz v2, :cond_23

    .line 581
    .line 582
    const/4 v1, 0x4

    .line 583
    return v1

    .line 584
    :cond_23
    iget-wide v2, v5, LE2/d;->a:J

    .line 585
    .line 586
    const-wide/16 v4, -0x7530

    .line 587
    .line 588
    cmp-long v6, v2, v4

    .line 589
    .line 590
    if-gez v6, :cond_24

    .line 591
    .line 592
    if-nez p9, :cond_24

    .line 593
    .line 594
    const/4 v12, 0x1

    .line 595
    goto :goto_e

    .line 596
    :cond_24
    const/4 v12, 0x0

    .line 597
    :goto_e
    if-eqz v12, :cond_26

    .line 598
    .line 599
    if-eqz v1, :cond_25

    .line 600
    .line 601
    const/4 v10, 0x3

    .line 602
    goto :goto_f

    .line 603
    :cond_25
    const/4 v10, 0x2

    .line 604
    :goto_f
    return v10

    .line 605
    :cond_26
    const-wide/32 v4, 0xc350

    .line 606
    .line 607
    .line 608
    cmp-long v1, v2, v4

    .line 609
    .line 610
    if-lez v1, :cond_27

    .line 611
    .line 612
    const/4 v1, 0x5

    .line 613
    return v1

    .line 614
    :cond_27
    const/4 v1, 0x1

    .line 615
    :goto_10
    return v1
.end method

.method public final b(Z)Z
    .locals 8

    .line 1
    const/4 v0, 0x1

    .line 2
    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    .line 3
    .line 4
    .line 5
    .line 6
    .line 7
    if-eqz p1, :cond_0

    .line 8
    .line 9
    iget p1, p0, Lt0/t;->d:I

    .line 10
    .line 11
    const/4 v3, 0x3

    .line 12
    if-ne p1, v3, :cond_0

    .line 13
    .line 14
    iput-wide v1, p0, Lt0/t;->h:J

    .line 15
    .line 16
    return v0

    .line 17
    :cond_0
    iget-wide v3, p0, Lt0/t;->h:J

    .line 18
    .line 19
    const/4 p1, 0x0

    .line 20
    cmp-long v5, v3, v1

    .line 21
    .line 22
    if-nez v5, :cond_1

    .line 23
    .line 24
    return p1

    .line 25
    :cond_1
    iget-object v3, p0, Lt0/t;->k:LY/s;

    .line 26
    .line 27
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 28
    .line 29
    .line 30
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 31
    .line 32
    .line 33
    move-result-wide v3

    .line 34
    iget-wide v5, p0, Lt0/t;->h:J

    .line 35
    .line 36
    cmp-long v7, v3, v5

    .line 37
    .line 38
    if-gez v7, :cond_2

    .line 39
    .line 40
    return v0

    .line 41
    :cond_2
    iput-wide v1, p0, Lt0/t;->h:J

    .line 42
    .line 43
    return p1
.end method

.method public final c(Z)V
    .locals 4

    .line 1
    iput-boolean p1, p0, Lt0/t;->i:Z

    .line 2
    .line 3
    iget-object p1, p0, Lt0/t;->k:LY/s;

    .line 4
    .line 5
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 9
    .line 10
    .line 11
    move-result-wide v0

    .line 12
    const-wide/16 v2, 0x1388

    .line 13
    .line 14
    add-long/2addr v0, v2

    .line 15
    iput-wide v0, p0, Lt0/t;->h:J

    .line 16
    .line 17
    return-void
.end method

.method public final d(I)V
    .locals 1

    .line 1
    iget v0, p0, Lt0/t;->d:I

    .line 2
    .line 3
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    iput p1, p0, Lt0/t;->d:I

    .line 8
    .line 9
    return-void
.end method

.method public final e()V
    .locals 5

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lt0/t;->c:Z

    .line 3
    .line 4
    iget-object v1, p0, Lt0/t;->k:LY/s;

    .line 5
    .line 6
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    .line 8
    .line 9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 10
    .line 11
    .line 12
    move-result-wide v1

    .line 13
    invoke-static {v1, v2}, LY/x;->L(J)J

    .line 14
    .line 15
    .line 16
    move-result-wide v1

    .line 17
    iput-wide v1, p0, Lt0/t;->f:J

    .line 18
    .line 19
    iget-object v1, p0, Lt0/t;->b:Lt0/w;

    .line 20
    .line 21
    iput-boolean v0, v1, Lt0/w;->d:Z

    .line 22
    .line 23
    const-wide/16 v2, 0x0

    .line 24
    .line 25
    iput-wide v2, v1, Lt0/w;->m:J

    .line 26
    .line 27
    const-wide/16 v2, -0x1

    .line 28
    .line 29
    iput-wide v2, v1, Lt0/w;->p:J

    .line 30
    .line 31
    iput-wide v2, v1, Lt0/w;->n:J

    .line 32
    .line 33
    const/4 v0, 0x0

    .line 34
    iget-object v2, v1, Lt0/w;->b:Lt0/u;

    .line 35
    .line 36
    if-eqz v2, :cond_0

    .line 37
    .line 38
    iget-object v3, v1, Lt0/w;->c:Lt0/v;

    .line 39
    .line 40
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 41
    .line 42
    .line 43
    iget-object v3, v3, Lt0/v;->h:Landroid/os/Handler;

    .line 44
    .line 45
    const/4 v4, 0x2

    .line 46
    invoke-virtual {v3, v4}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 47
    .line 48
    .line 49
    const/4 v3, 0x0

    .line 50
    invoke-static {v3}, LY/x;->m(Lt0/f;)Landroid/os/Handler;

    .line 51
    .line 52
    .line 53
    move-result-object v3

    .line 54
    iget-object v4, v2, Lt0/u;->a:Landroid/hardware/display/DisplayManager;

    .line 55
    .line 56
    invoke-virtual {v4, v2, v3}, Landroid/hardware/display/DisplayManager;->registerDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;Landroid/os/Handler;)V

    .line 57
    .line 58
    .line 59
    invoke-virtual {v4, v0}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    .line 60
    .line 61
    .line 62
    move-result-object v3

    .line 63
    iget-object v2, v2, Lt0/u;->b:Lt0/w;

    .line 64
    .line 65
    invoke-static {v2, v3}, Lt0/w;->a(Lt0/w;Landroid/view/Display;)V

    .line 66
    .line 67
    .line 68
    :cond_0
    invoke-virtual {v1, v0}, Lt0/w;->d(Z)V

    .line 69
    .line 70
    .line 71
    return-void
.end method

.method public final f()V
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lt0/t;->c:Z

    .line 3
    .line 4
    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    .line 5
    .line 6
    .line 7
    .line 8
    .line 9
    iput-wide v1, p0, Lt0/t;->h:J

    .line 10
    .line 11
    iget-object v1, p0, Lt0/t;->b:Lt0/w;

    .line 12
    .line 13
    iput-boolean v0, v1, Lt0/w;->d:Z

    .line 14
    .line 15
    iget-object v0, v1, Lt0/w;->b:Lt0/u;

    .line 16
    .line 17
    if-eqz v0, :cond_0

    .line 18
    .line 19
    iget-object v2, v0, Lt0/u;->a:Landroid/hardware/display/DisplayManager;

    .line 20
    .line 21
    invoke-virtual {v2, v0}, Landroid/hardware/display/DisplayManager;->unregisterDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;)V

    .line 22
    .line 23
    .line 24
    iget-object v0, v1, Lt0/w;->c:Lt0/v;

    .line 25
    .line 26
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 27
    .line 28
    .line 29
    iget-object v0, v0, Lt0/v;->h:Landroid/os/Handler;

    .line 30
    .line 31
    const/4 v2, 0x3

    .line 32
    invoke-virtual {v0, v2}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 33
    .line 34
    .line 35
    :cond_0
    invoke-virtual {v1}, Lt0/w;->b()V

    .line 36
    .line 37
    .line 38
    return-void
.end method

.method public final g(F)V
    .locals 4

    .line 1
    iget-object v0, p0, Lt0/t;->b:Lt0/w;

    .line 2
    .line 3
    iput p1, v0, Lt0/w;->f:F

    .line 4
    .line 5
    iget-object p1, v0, Lt0/w;->a:Lt0/b;

    .line 6
    .line 7
    iget-object v1, p1, Lt0/b;->a:Lt0/a;

    .line 8
    .line 9
    invoke-virtual {v1}, Lt0/a;->c()V

    .line 10
    .line 11
    .line 12
    iget-object v1, p1, Lt0/b;->b:Lt0/a;

    .line 13
    .line 14
    invoke-virtual {v1}, Lt0/a;->c()V

    .line 15
    .line 16
    .line 17
    const/4 v1, 0x0

    .line 18
    iput-boolean v1, p1, Lt0/b;->c:Z

    .line 19
    .line 20
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    iput-wide v2, p1, Lt0/b;->d:J

    .line 26
    .line 27
    iput v1, p1, Lt0/b;->e:I

    .line 28
    .line 29
    invoke-virtual {v0}, Lt0/w;->c()V

    .line 30
    .line 31
    .line 32
    return-void
.end method

.method public final h(F)V
    .locals 4

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x0

    .line 3
    cmpl-float v0, p1, v0

    .line 4
    .line 5
    if-lez v0, :cond_0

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
    iget v0, p0, Lt0/t;->j:F

    .line 14
    .line 15
    cmpl-float v0, p1, v0

    .line 16
    .line 17
    if-nez v0, :cond_1

    .line 18
    .line 19
    return-void

    .line 20
    :cond_1
    iput p1, p0, Lt0/t;->j:F

    .line 21
    .line 22
    iget-object v0, p0, Lt0/t;->b:Lt0/w;

    .line 23
    .line 24
    iput p1, v0, Lt0/w;->i:F

    .line 25
    .line 26
    const-wide/16 v2, 0x0

    .line 27
    .line 28
    iput-wide v2, v0, Lt0/w;->m:J

    .line 29
    .line 30
    const-wide/16 v2, -0x1

    .line 31
    .line 32
    iput-wide v2, v0, Lt0/w;->p:J

    .line 33
    .line 34
    iput-wide v2, v0, Lt0/w;->n:J

    .line 35
    .line 36
    invoke-virtual {v0, v1}, Lt0/w;->d(Z)V

    .line 37
    .line 38
    .line 39
    return-void
.end method
