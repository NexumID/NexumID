.class public final LE2/f;
.super LZ1/h;
.source "SourceFile"

# interfaces
.implements LY1/a;


# instance fields
.field public final synthetic h:I

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, LE2/f;->h:I

    iput-object p2, p0, LE2/f;->i:Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, LZ1/h;-><init>(I)V

    return-void
.end method

.method public constructor <init>(LY1/a;)V
    .locals 1

    const/4 v0, 0x3

    iput v0, p0, LE2/f;->h:I

    .line 2
    check-cast p1, LZ1/h;

    iput-object p1, p0, LE2/f;->i:Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, LZ1/h;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .locals 34

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    const/4 v2, 0x0

    .line 4
    iget-object v0, v1, LE2/f;->i:Ljava/lang/Object;

    .line 5
    .line 6
    iget v3, v1, LE2/f;->h:I

    .line 7
    .line 8
    packed-switch v3, :pswitch_data_0

    .line 9
    .line 10
    .line 11
    :try_start_0
    check-cast v0, LZ1/h;

    .line 12
    .line 13
    invoke-interface {v0}, LY1/a;->a()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    check-cast v0, Ljava/util/List;
    :try_end_0
    .catch Ljavax/net/ssl/SSLPeerUnverifiedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :catch_0
    sget-object v0, LN1/r;->g:LN1/r;

    .line 21
    .line 22
    :goto_0
    return-object v0

    .line 23
    :pswitch_0
    check-cast v0, Ljava/util/List;

    .line 24
    .line 25
    return-object v0

    .line 26
    :pswitch_1
    check-cast v0, Lb/l;

    .line 27
    .line 28
    invoke-static {v0}, Landroidx/lifecycle/H;->f(Landroidx/lifecycle/O;)Landroidx/lifecycle/J;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    return-object v0

    .line 33
    :pswitch_2
    check-cast v0, LE2/g;

    .line 34
    .line 35
    iget-object v3, v0, LE2/g;->b:Ljava/lang/ClassLoader;

    .line 36
    .line 37
    const-string v4, ""

    .line 38
    .line 39
    invoke-virtual {v3, v4}, Ljava/lang/ClassLoader;->getResources(Ljava/lang/String;)Ljava/util/Enumeration;

    .line 40
    .line 41
    .line 42
    move-result-object v4

    .line 43
    const-string v5, "getResources(...)"

    .line 44
    .line 45
    invoke-static {v4, v5}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    invoke-static {v4}, Ljava/util/Collections;->list(Ljava/util/Enumeration;)Ljava/util/ArrayList;

    .line 49
    .line 50
    .line 51
    move-result-object v4

    .line 52
    const-string v6, "list(...)"

    .line 53
    .line 54
    invoke-static {v4, v6}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    new-instance v7, Ljava/util/ArrayList;

    .line 58
    .line 59
    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 60
    .line 61
    .line 62
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 63
    .line 64
    .line 65
    move-result-object v4

    .line 66
    :cond_0
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 67
    .line 68
    .line 69
    move-result v8

    .line 70
    iget-object v9, v0, LE2/g;->c:LD2/n;

    .line 71
    .line 72
    if-eqz v8, :cond_2

    .line 73
    .line 74
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    move-result-object v8

    .line 78
    check-cast v8, Ljava/net/URL;

    .line 79
    .line 80
    invoke-static {v8}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 81
    .line 82
    .line 83
    invoke-virtual {v8}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object v11

    .line 87
    const-string v12, "file"

    .line 88
    .line 89
    invoke-static {v11, v12}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 90
    .line 91
    .line 92
    move-result v11

    .line 93
    if-nez v11, :cond_1

    .line 94
    .line 95
    const/4 v10, 0x0

    .line 96
    goto :goto_2

    .line 97
    :cond_1
    sget-object v10, LD2/y;->h:Ljava/lang/String;

    .line 98
    .line 99
    new-instance v10, Ljava/io/File;

    .line 100
    .line 101
    invoke-virtual {v8}, Ljava/net/URL;->toURI()Ljava/net/URI;

    .line 102
    .line 103
    .line 104
    move-result-object v8

    .line 105
    invoke-direct {v10, v8}, Ljava/io/File;-><init>(Ljava/net/URI;)V

    .line 106
    .line 107
    .line 108
    invoke-static {v10}, LB2/a;->q(Ljava/io/File;)LD2/y;

    .line 109
    .line 110
    .line 111
    move-result-object v8

    .line 112
    new-instance v10, LM1/e;

    .line 113
    .line 114
    invoke-direct {v10, v9, v8}, LM1/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 115
    .line 116
    .line 117
    :goto_2
    if-eqz v10, :cond_0

    .line 118
    .line 119
    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 120
    .line 121
    .line 122
    goto :goto_1

    .line 123
    :cond_2
    const-string v0, "META-INF/MANIFEST.MF"

    .line 124
    .line 125
    invoke-virtual {v3, v0}, Ljava/lang/ClassLoader;->getResources(Ljava/lang/String;)Ljava/util/Enumeration;

    .line 126
    .line 127
    .line 128
    move-result-object v0

    .line 129
    invoke-static {v0, v5}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 130
    .line 131
    .line 132
    invoke-static {v0}, Ljava/util/Collections;->list(Ljava/util/Enumeration;)Ljava/util/ArrayList;

    .line 133
    .line 134
    .line 135
    move-result-object v0

    .line 136
    invoke-static {v0, v6}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 137
    .line 138
    .line 139
    new-instance v3, Ljava/util/ArrayList;

    .line 140
    .line 141
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 142
    .line 143
    .line 144
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 145
    .line 146
    .line 147
    move-result-object v4

    .line 148
    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 149
    .line 150
    .line 151
    move-result v0

    .line 152
    if-eqz v0, :cond_17

    .line 153
    .line 154
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 155
    .line 156
    .line 157
    move-result-object v0

    .line 158
    check-cast v0, Ljava/net/URL;

    .line 159
    .line 160
    invoke-static {v0}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 161
    .line 162
    .line 163
    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    .line 164
    .line 165
    .line 166
    move-result-object v0

    .line 167
    const-string v5, "toString(...)"

    .line 168
    .line 169
    invoke-static {v0, v5}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 170
    .line 171
    .line 172
    const-string v5, "jar:file:"

    .line 173
    .line 174
    invoke-static {v0, v5, v2}, Lh2/o;->A0(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 175
    .line 176
    .line 177
    move-result v5

    .line 178
    if-nez v5, :cond_3

    .line 179
    .line 180
    :goto_4
    move-object/from16 v17, v3

    .line 181
    .line 182
    move-object v12, v7

    .line 183
    const/4 v0, 0x0

    .line 184
    goto/16 :goto_17

    .line 185
    .line 186
    :cond_3
    const/4 v5, 0x6

    .line 187
    const-string v6, "!"

    .line 188
    .line 189
    and-int/lit8 v5, v5, 0x2

    .line 190
    .line 191
    if-eqz v5, :cond_4

    .line 192
    .line 193
    invoke-static {v0}, Lh2/g;->E0(Ljava/lang/CharSequence;)I

    .line 194
    .line 195
    .line 196
    move-result v5

    .line 197
    goto :goto_5

    .line 198
    :cond_4
    const/4 v5, 0x0

    .line 199
    :goto_5
    const-string v8, "<this>"

    .line 200
    .line 201
    invoke-static {v0, v8}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 202
    .line 203
    .line 204
    const-string v8, "string"

    .line 205
    .line 206
    invoke-static {v6, v8}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 207
    .line 208
    .line 209
    invoke-virtual {v0, v6, v5}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;I)I

    .line 210
    .line 211
    .line 212
    move-result v5

    .line 213
    const/4 v6, -0x1

    .line 214
    if-ne v5, v6, :cond_5

    .line 215
    .line 216
    goto :goto_4

    .line 217
    :cond_5
    sget-object v6, LD2/y;->h:Ljava/lang/String;

    .line 218
    .line 219
    new-instance v6, Ljava/io/File;

    .line 220
    .line 221
    const/4 v8, 0x4

    .line 222
    invoke-virtual {v0, v8, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 223
    .line 224
    .line 225
    move-result-object v0

    .line 226
    const-string v5, "substring(...)"

    .line 227
    .line 228
    invoke-static {v0, v5}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 229
    .line 230
    .line 231
    invoke-static {v0}, Ljava/net/URI;->create(Ljava/lang/String;)Ljava/net/URI;

    .line 232
    .line 233
    .line 234
    move-result-object v0

    .line 235
    invoke-direct {v6, v0}, Ljava/io/File;-><init>(Ljava/net/URI;)V

    .line 236
    .line 237
    .line 238
    invoke-static {v6}, LB2/a;->q(Ljava/io/File;)LD2/y;

    .line 239
    .line 240
    .line 241
    move-result-object v5

    .line 242
    const-string v0, "not a zip: size="

    .line 243
    .line 244
    invoke-virtual {v9, v5}, LD2/n;->g(LD2/y;)LD2/t;

    .line 245
    .line 246
    .line 247
    move-result-object v6

    .line 248
    :try_start_1
    invoke-virtual {v6}, LD2/t;->a()J

    .line 249
    .line 250
    .line 251
    move-result-wide v11

    .line 252
    const/16 v8, 0x16

    .line 253
    .line 254
    int-to-long v13, v8

    .line 255
    sub-long/2addr v11, v13

    .line 256
    const-wide/16 v13, 0x0

    .line 257
    .line 258
    cmp-long v8, v11, v13

    .line 259
    .line 260
    if-ltz v8, :cond_15

    .line 261
    .line 262
    const-wide/32 v15, 0x10000

    .line 263
    .line 264
    .line 265
    move-object/from16 v17, v3

    .line 266
    .line 267
    sub-long v2, v11, v15

    .line 268
    .line 269
    invoke-static {v2, v3, v13, v14}, Ljava/lang/Math;->max(JJ)J

    .line 270
    .line 271
    .line 272
    move-result-wide v2

    .line 273
    :goto_6
    invoke-virtual {v6, v11, v12}, LD2/t;->c(J)LD2/l;

    .line 274
    .line 275
    .line 276
    move-result-object v0

    .line 277
    invoke-static {v0}, Ly2/l;->i(LD2/H;)LD2/B;

    .line 278
    .line 279
    .line 280
    move-result-object v15
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_d

    .line 281
    :try_start_2
    invoke-virtual {v15}, LD2/B;->j()I

    .line 282
    .line 283
    .line 284
    move-result v0

    .line 285
    const v8, 0x6054b50

    .line 286
    .line 287
    .line 288
    if-ne v0, v8, :cond_13

    .line 289
    .line 290
    invoke-virtual {v15}, LD2/B;->n()S

    .line 291
    .line 292
    .line 293
    move-result v0

    .line 294
    const v2, 0xffff

    .line 295
    .line 296
    .line 297
    and-int/2addr v0, v2

    .line 298
    invoke-virtual {v15}, LD2/B;->n()S

    .line 299
    .line 300
    .line 301
    move-result v3

    .line 302
    and-int/2addr v3, v2

    .line 303
    invoke-virtual {v15}, LD2/B;->n()S

    .line 304
    .line 305
    .line 306
    move-result v8

    .line 307
    and-int/2addr v8, v2

    .line 308
    int-to-long v13, v8

    .line 309
    invoke-virtual {v15}, LD2/B;->n()S

    .line 310
    .line 311
    .line 312
    move-result v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_e

    .line 313
    and-int/2addr v8, v2

    .line 314
    move-wide/from16 v24, v11

    .line 315
    .line 316
    int-to-long v10, v8

    .line 317
    const-string v8, "unsupported zip: spanned"

    .line 318
    .line 319
    cmp-long v12, v13, v10

    .line 320
    .line 321
    if-nez v12, :cond_12

    .line 322
    .line 323
    if-nez v0, :cond_12

    .line 324
    .line 325
    if-nez v3, :cond_12

    .line 326
    .line 327
    const-wide/16 v10, 0x4

    .line 328
    .line 329
    :try_start_3
    invoke-virtual {v15, v10, v11}, LD2/B;->x(J)V

    .line 330
    .line 331
    .line 332
    invoke-virtual {v15}, LD2/B;->j()I

    .line 333
    .line 334
    .line 335
    move-result v0

    .line 336
    int-to-long v10, v0

    .line 337
    const-wide v18, 0xffffffffL

    .line 338
    .line 339
    .line 340
    .line 341
    .line 342
    and-long v22, v10, v18

    .line 343
    .line 344
    invoke-virtual {v15}, LD2/B;->n()S

    .line 345
    .line 346
    .line 347
    move-result v0

    .line 348
    and-int/2addr v0, v2

    .line 349
    new-instance v2, LE2/d;

    .line 350
    .line 351
    move-object/from16 v18, v2

    .line 352
    .line 353
    move/from16 v19, v0

    .line 354
    .line 355
    move-wide/from16 v20, v13

    .line 356
    .line 357
    invoke-direct/range {v18 .. v23}, LE2/d;-><init>(IJJ)V

    .line 358
    .line 359
    .line 360
    int-to-long v10, v0

    .line 361
    invoke-virtual {v15, v10, v11}, LD2/B;->u(J)Ljava/lang/String;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_e

    .line 362
    .line 363
    .line 364
    :try_start_4
    invoke-virtual {v15}, LD2/B;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_d

    .line 365
    .line 366
    .line 367
    const/16 v3, 0x14

    .line 368
    .line 369
    int-to-long v10, v3

    .line 370
    sub-long v11, v24, v10

    .line 371
    .line 372
    const-wide/16 v13, 0x0

    .line 373
    .line 374
    cmp-long v3, v11, v13

    .line 375
    .line 376
    if-lez v3, :cond_c

    .line 377
    .line 378
    :try_start_5
    invoke-virtual {v6, v11, v12}, LD2/t;->c(J)LD2/l;

    .line 379
    .line 380
    .line 381
    move-result-object v3

    .line 382
    invoke-static {v3}, Ly2/l;->i(LD2/H;)LD2/B;

    .line 383
    .line 384
    .line 385
    move-result-object v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    .line 386
    :try_start_6
    invoke-virtual {v3}, LD2/B;->j()I

    .line 387
    .line 388
    .line 389
    move-result v10

    .line 390
    const v11, 0x7064b50

    .line 391
    .line 392
    .line 393
    if-ne v10, v11, :cond_a

    .line 394
    .line 395
    invoke-virtual {v3}, LD2/B;->j()I

    .line 396
    .line 397
    .line 398
    move-result v10

    .line 399
    invoke-virtual {v3}, LD2/B;->k()J

    .line 400
    .line 401
    .line 402
    move-result-wide v11

    .line 403
    invoke-virtual {v3}, LD2/B;->j()I

    .line 404
    .line 405
    .line 406
    move-result v15

    .line 407
    const/4 v13, 0x1

    .line 408
    if-ne v15, v13, :cond_9

    .line 409
    .line 410
    if-nez v10, :cond_9

    .line 411
    .line 412
    invoke-virtual {v6, v11, v12}, LD2/t;->c(J)LD2/l;

    .line 413
    .line 414
    .line 415
    move-result-object v10

    .line 416
    invoke-static {v10}, Ly2/l;->i(LD2/H;)LD2/B;

    .line 417
    .line 418
    .line 419
    move-result-object v10
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 420
    :try_start_7
    invoke-virtual {v10}, LD2/B;->j()I

    .line 421
    .line 422
    .line 423
    move-result v11

    .line 424
    const v12, 0x6064b50

    .line 425
    .line 426
    .line 427
    if-ne v11, v12, :cond_7

    .line 428
    .line 429
    const-wide/16 v11, 0xc

    .line 430
    .line 431
    invoke-virtual {v10, v11, v12}, LD2/B;->x(J)V

    .line 432
    .line 433
    .line 434
    invoke-virtual {v10}, LD2/B;->j()I

    .line 435
    .line 436
    .line 437
    move-result v11

    .line 438
    invoke-virtual {v10}, LD2/B;->j()I

    .line 439
    .line 440
    .line 441
    move-result v12

    .line 442
    invoke-virtual {v10}, LD2/B;->k()J

    .line 443
    .line 444
    .line 445
    move-result-wide v28

    .line 446
    invoke-virtual {v10}, LD2/B;->k()J

    .line 447
    .line 448
    .line 449
    move-result-wide v13

    .line 450
    cmp-long v15, v28, v13

    .line 451
    .line 452
    if-nez v15, :cond_6

    .line 453
    .line 454
    if-nez v11, :cond_6

    .line 455
    .line 456
    if-nez v12, :cond_6

    .line 457
    .line 458
    const-wide/16 v11, 0x8

    .line 459
    .line 460
    invoke-virtual {v10, v11, v12}, LD2/B;->x(J)V

    .line 461
    .line 462
    .line 463
    invoke-virtual {v10}, LD2/B;->k()J

    .line 464
    .line 465
    .line 466
    move-result-wide v30

    .line 467
    new-instance v8, LE2/d;

    .line 468
    .line 469
    move-object/from16 v26, v8

    .line 470
    .line 471
    move/from16 v27, v0

    .line 472
    .line 473
    invoke-direct/range {v26 .. v31}, LE2/d;-><init>(IJJ)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 474
    .line 475
    .line 476
    :try_start_8
    invoke-virtual {v10}, LD2/B;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 477
    .line 478
    .line 479
    const/4 v0, 0x0

    .line 480
    goto :goto_7

    .line 481
    :catchall_0
    move-exception v0

    .line 482
    :goto_7
    move-object v2, v8

    .line 483
    goto :goto_b

    .line 484
    :cond_6
    :try_start_9
    new-instance v0, Ljava/io/IOException;

    .line 485
    .line 486
    invoke-direct {v0, v8}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 487
    .line 488
    .line 489
    throw v0

    .line 490
    :goto_8
    move-object v8, v0

    .line 491
    goto :goto_9

    .line 492
    :cond_7
    new-instance v0, Ljava/io/IOException;

    .line 493
    .line 494
    new-instance v8, Ljava/lang/StringBuilder;

    .line 495
    .line 496
    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 497
    .line 498
    .line 499
    const-string v13, "bad zip: expected "

    .line 500
    .line 501
    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 502
    .line 503
    .line 504
    invoke-static {v12}, LE2/b;->c(I)Ljava/lang/String;

    .line 505
    .line 506
    .line 507
    move-result-object v12

    .line 508
    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 509
    .line 510
    .line 511
    const-string v12, " but was "

    .line 512
    .line 513
    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 514
    .line 515
    .line 516
    invoke-static {v11}, LE2/b;->c(I)Ljava/lang/String;

    .line 517
    .line 518
    .line 519
    move-result-object v11

    .line 520
    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 521
    .line 522
    .line 523
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 524
    .line 525
    .line 526
    move-result-object v8

    .line 527
    invoke-direct {v0, v8}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 528
    .line 529
    .line 530
    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 531
    :catchall_1
    move-exception v0

    .line 532
    goto :goto_8

    .line 533
    :goto_9
    :try_start_a
    invoke-virtual {v10}, LD2/B;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    .line 534
    .line 535
    .line 536
    goto :goto_a

    .line 537
    :catchall_2
    move-exception v0

    .line 538
    move-object v10, v0

    .line 539
    :try_start_b
    invoke-static {v8, v10}, Landroid/support/v4/media/session/b;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    .line 540
    .line 541
    .line 542
    :goto_a
    move-object v0, v8

    .line 543
    :goto_b
    if-nez v0, :cond_8

    .line 544
    .line 545
    goto :goto_c

    .line 546
    :cond_8
    throw v0

    .line 547
    :catchall_3
    move-exception v0

    .line 548
    move-object v8, v2

    .line 549
    move-object v2, v0

    .line 550
    goto :goto_d

    .line 551
    :cond_9
    new-instance v0, Ljava/io/IOException;

    .line 552
    .line 553
    invoke-direct {v0, v8}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 554
    .line 555
    .line 556
    throw v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    .line 557
    :cond_a
    :goto_c
    :try_start_c
    invoke-virtual {v3}, LD2/B;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    .line 558
    .line 559
    .line 560
    const/4 v0, 0x0

    .line 561
    goto :goto_f

    .line 562
    :catchall_4
    move-exception v0

    .line 563
    goto :goto_f

    .line 564
    :goto_d
    :try_start_d
    invoke-virtual {v3}, LD2/B;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    .line 565
    .line 566
    .line 567
    goto :goto_e

    .line 568
    :catchall_5
    move-exception v0

    .line 569
    move-object v3, v0

    .line 570
    :try_start_e
    invoke-static {v2, v3}, Landroid/support/v4/media/session/b;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    .line 571
    .line 572
    .line 573
    :goto_e
    move-object v0, v2

    .line 574
    move-object v2, v8

    .line 575
    :goto_f
    if-nez v0, :cond_b

    .line 576
    .line 577
    goto :goto_10

    .line 578
    :cond_b
    throw v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    .line 579
    :catchall_6
    move-exception v0

    .line 580
    move-object v2, v0

    .line 581
    move-object/from16 v20, v6

    .line 582
    .line 583
    goto/16 :goto_1a

    .line 584
    .line 585
    :cond_c
    :goto_10
    :try_start_f
    new-instance v3, Ljava/util/ArrayList;

    .line 586
    .line 587
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 588
    .line 589
    .line 590
    iget-wide v10, v2, LE2/d;->b:J

    .line 591
    .line 592
    invoke-virtual {v6, v10, v11}, LD2/t;->c(J)LD2/l;

    .line 593
    .line 594
    .line 595
    move-result-object v0

    .line 596
    invoke-static {v0}, Ly2/l;->i(LD2/H;)LD2/B;

    .line 597
    .line 598
    .line 599
    move-result-object v8
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_d

    .line 600
    :try_start_10
    iget-wide v10, v2, LE2/d;->a:J

    .line 601
    .line 602
    const-wide/16 v13, 0x0

    .line 603
    .line 604
    :goto_11
    cmp-long v0, v13, v10

    .line 605
    .line 606
    if-gez v0, :cond_f

    .line 607
    .line 608
    invoke-static {v8}, LE2/b;->d(LD2/B;)LE2/h;

    .line 609
    .line 610
    .line 611
    move-result-object v0

    .line 612
    move-wide/from16 v18, v10

    .line 613
    .line 614
    iget-wide v10, v0, LE2/h;->h:J
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_8

    .line 615
    .line 616
    move-object/from16 v20, v6

    .line 617
    .line 618
    move-object v12, v7

    .line 619
    :try_start_11
    iget-wide v6, v2, LE2/d;->b:J

    .line 620
    .line 621
    cmp-long v15, v10, v6

    .line 622
    .line 623
    if-gez v15, :cond_e

    .line 624
    .line 625
    sget-object v6, LE2/g;->e:LD2/y;

    .line 626
    .line 627
    iget-object v6, v0, LE2/h;->a:LD2/y;

    .line 628
    .line 629
    invoke-static {v6}, LB2/a;->l(LD2/y;)Z

    .line 630
    .line 631
    .line 632
    move-result v6

    .line 633
    if-eqz v6, :cond_d

    .line 634
    .line 635
    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 636
    .line 637
    .line 638
    goto :goto_13

    .line 639
    :catchall_7
    move-exception v0

    .line 640
    :goto_12
    move-object v2, v0

    .line 641
    goto :goto_14

    .line 642
    :cond_d
    :goto_13
    const-wide/16 v6, 0x1

    .line 643
    .line 644
    add-long/2addr v13, v6

    .line 645
    move-object v7, v12

    .line 646
    move-wide/from16 v10, v18

    .line 647
    .line 648
    move-object/from16 v6, v20

    .line 649
    .line 650
    goto :goto_11

    .line 651
    :cond_e
    new-instance v0, Ljava/io/IOException;

    .line 652
    .line 653
    const-string v2, "bad zip: local file header offset >= central directory offset"

    .line 654
    .line 655
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 656
    .line 657
    .line 658
    throw v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_7

    .line 659
    :catchall_8
    move-exception v0

    .line 660
    move-object/from16 v20, v6

    .line 661
    .line 662
    move-object v12, v7

    .line 663
    goto :goto_12

    .line 664
    :cond_f
    move-object/from16 v20, v6

    .line 665
    .line 666
    move-object v12, v7

    .line 667
    :try_start_12
    invoke-virtual {v8}, LD2/B;->close()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_9

    .line 668
    .line 669
    .line 670
    const/4 v0, 0x0

    .line 671
    goto :goto_16

    .line 672
    :catchall_9
    move-exception v0

    .line 673
    goto :goto_16

    .line 674
    :goto_14
    :try_start_13
    invoke-virtual {v8}, LD2/B;->close()V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_a

    .line 675
    .line 676
    .line 677
    goto :goto_15

    .line 678
    :catchall_a
    move-exception v0

    .line 679
    move-object v6, v0

    .line 680
    :try_start_14
    invoke-static {v2, v6}, Landroid/support/v4/media/session/b;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    .line 681
    .line 682
    .line 683
    :goto_15
    move-object v0, v2

    .line 684
    :goto_16
    if-nez v0, :cond_11

    .line 685
    .line 686
    invoke-static {v3}, LE2/b;->b(Ljava/util/ArrayList;)Ljava/util/LinkedHashMap;

    .line 687
    .line 688
    .line 689
    move-result-object v0

    .line 690
    new-instance v2, LD2/K;

    .line 691
    .line 692
    invoke-direct {v2, v5, v9, v0}, LD2/K;-><init>(LD2/y;LD2/n;Ljava/util/LinkedHashMap;)V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_c

    .line 693
    .line 694
    .line 695
    :try_start_15
    invoke-virtual/range {v20 .. v20}, LD2/t;->close()V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_b

    .line 696
    .line 697
    .line 698
    :catchall_b
    new-instance v0, LM1/e;

    .line 699
    .line 700
    sget-object v3, LE2/g;->e:LD2/y;

    .line 701
    .line 702
    invoke-direct {v0, v2, v3}, LM1/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 703
    .line 704
    .line 705
    :goto_17
    move-object/from16 v6, v17

    .line 706
    .line 707
    if-eqz v0, :cond_10

    .line 708
    .line 709
    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 710
    .line 711
    .line 712
    :cond_10
    move-object v3, v6

    .line 713
    move-object v7, v12

    .line 714
    const/4 v2, 0x0

    .line 715
    goto/16 :goto_3

    .line 716
    .line 717
    :goto_18
    move-object v2, v0

    .line 718
    goto :goto_1a

    .line 719
    :catchall_c
    move-exception v0

    .line 720
    goto :goto_18

    .line 721
    :cond_11
    :try_start_16
    throw v0
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_c

    .line 722
    :catchall_d
    move-exception v0

    .line 723
    move-object/from16 v20, v6

    .line 724
    .line 725
    goto :goto_18

    .line 726
    :catchall_e
    move-exception v0

    .line 727
    move-object/from16 v20, v6

    .line 728
    .line 729
    goto :goto_19

    .line 730
    :cond_12
    move-object/from16 v20, v6

    .line 731
    .line 732
    :try_start_17
    new-instance v0, Ljava/io/IOException;

    .line 733
    .line 734
    invoke-direct {v0, v8}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 735
    .line 736
    .line 737
    throw v0
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_f

    .line 738
    :catchall_f
    move-exception v0

    .line 739
    goto :goto_19

    .line 740
    :cond_13
    move-object/from16 v20, v6

    .line 741
    .line 742
    move-wide/from16 v24, v11

    .line 743
    .line 744
    move-object/from16 v6, v17

    .line 745
    .line 746
    move-object v12, v7

    .line 747
    :try_start_18
    invoke-virtual {v15}, LD2/B;->close()V

    .line 748
    .line 749
    .line 750
    const-wide/16 v7, -0x1

    .line 751
    .line 752
    add-long v7, v24, v7

    .line 753
    .line 754
    cmp-long v0, v7, v2

    .line 755
    .line 756
    if-ltz v0, :cond_14

    .line 757
    .line 758
    move-object/from16 v17, v6

    .line 759
    .line 760
    move-object/from16 v6, v20

    .line 761
    .line 762
    const-wide/16 v13, 0x0

    .line 763
    .line 764
    move-wide/from16 v32, v7

    .line 765
    .line 766
    move-object v7, v12

    .line 767
    move-wide/from16 v11, v32

    .line 768
    .line 769
    goto/16 :goto_6

    .line 770
    .line 771
    :cond_14
    new-instance v0, Ljava/io/IOException;

    .line 772
    .line 773
    const-string v2, "not a zip: end of central directory signature not found"

    .line 774
    .line 775
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 776
    .line 777
    .line 778
    throw v0

    .line 779
    :goto_19
    invoke-virtual {v15}, LD2/B;->close()V

    .line 780
    .line 781
    .line 782
    throw v0

    .line 783
    :cond_15
    move-object/from16 v20, v6

    .line 784
    .line 785
    new-instance v2, Ljava/io/IOException;

    .line 786
    .line 787
    new-instance v3, Ljava/lang/StringBuilder;

    .line 788
    .line 789
    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 790
    .line 791
    .line 792
    invoke-virtual/range {v20 .. v20}, LD2/t;->a()J

    .line 793
    .line 794
    .line 795
    move-result-wide v4

    .line 796
    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 797
    .line 798
    .line 799
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 800
    .line 801
    .line 802
    move-result-object v0

    .line 803
    invoke-direct {v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 804
    .line 805
    .line 806
    throw v2
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_c

    .line 807
    :goto_1a
    if-eqz v20, :cond_16

    .line 808
    .line 809
    :try_start_19
    invoke-virtual/range {v20 .. v20}, LD2/t;->close()V
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_10

    .line 810
    .line 811
    .line 812
    goto :goto_1b

    .line 813
    :catchall_10
    move-exception v0

    .line 814
    move-object v3, v0

    .line 815
    invoke-static {v2, v3}, Landroid/support/v4/media/session/b;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    .line 816
    .line 817
    .line 818
    :cond_16
    :goto_1b
    throw v2

    .line 819
    :cond_17
    move-object v6, v3

    .line 820
    move-object v12, v7

    .line 821
    invoke-static {v12, v6}, LN1/i;->F0(Ljava/util/List;Ljava/lang/Iterable;)Ljava/util/ArrayList;

    .line 822
    .line 823
    .line 824
    move-result-object v0

    .line 825
    return-object v0

    .line 826
    nop

    .line 827
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
