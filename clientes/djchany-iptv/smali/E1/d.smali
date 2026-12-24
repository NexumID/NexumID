.class public final synthetic LE1/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LY1/a;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, LE1/d;->g:I

    iput-object p2, p0, LE1/d;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .locals 18

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    iget-object v0, v1, LE1/d;->h:Ljava/lang/Object;

    .line 4
    .line 5
    const/4 v2, 0x1

    .line 6
    iget v3, v1, LE1/d;->g:I

    .line 7
    .line 8
    packed-switch v3, :pswitch_data_0

    .line 9
    .line 10
    .line 11
    new-instance v3, Landroid/graphics/BitmapFactory$Options;

    .line 12
    .line 13
    invoke-direct {v3}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 14
    .line 15
    .line 16
    new-instance v4, Lo1/b;

    .line 17
    .line 18
    check-cast v0, Lo1/e;

    .line 19
    .line 20
    iget-object v5, v0, Lo1/e;->a:Lo1/n;

    .line 21
    .line 22
    invoke-virtual {v5}, Lo1/n;->f()LD2/j;

    .line 23
    .line 24
    .line 25
    move-result-object v6

    .line 26
    invoke-direct {v4, v6}, LD2/p;-><init>(LD2/H;)V

    .line 27
    .line 28
    .line 29
    invoke-static {v4}, Ly2/l;->i(LD2/H;)LD2/B;

    .line 30
    .line 31
    .line 32
    move-result-object v6

    .line 33
    iput-boolean v2, v3, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 34
    .line 35
    new-instance v7, LD2/z;

    .line 36
    .line 37
    invoke-direct {v7, v6}, LD2/z;-><init>(LD2/j;)V

    .line 38
    .line 39
    .line 40
    invoke-static {v7}, Ly2/l;->i(LD2/H;)LD2/B;

    .line 41
    .line 42
    .line 43
    move-result-object v7

    .line 44
    new-instance v8, LD2/g;

    .line 45
    .line 46
    invoke-direct {v8, v7, v2}, LD2/g;-><init>(LD2/j;I)V

    .line 47
    .line 48
    .line 49
    const/4 v7, 0x0

    .line 50
    invoke-static {v8, v7, v3}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 51
    .line 52
    .line 53
    iget-object v8, v4, Lo1/b;->h:Ljava/lang/Exception;

    .line 54
    .line 55
    if-nez v8, :cond_2c

    .line 56
    .line 57
    const/4 v8, 0x0

    .line 58
    iput-boolean v8, v3, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 59
    .line 60
    sget-object v9, Lo1/k;->a:Landroid/graphics/Paint;

    .line 61
    .line 62
    iget-object v9, v3, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    .line 63
    .line 64
    sget-object v10, Lo1/l;->a:Ljava/util/Set;

    .line 65
    .line 66
    iget-object v10, v0, Lo1/e;->d:Lo1/j;

    .line 67
    .line 68
    invoke-virtual {v10}, Ljava/lang/Enum;->ordinal()I

    .line 69
    .line 70
    .line 71
    move-result v10

    .line 72
    const/16 v11, 0x10e

    .line 73
    .line 74
    const/16 v12, 0x5a

    .line 75
    .line 76
    if-eqz v10, :cond_5

    .line 77
    .line 78
    const/4 v13, 0x2

    .line 79
    if-eq v10, v2, :cond_1

    .line 80
    .line 81
    if-ne v10, v13, :cond_0

    .line 82
    .line 83
    goto :goto_0

    .line 84
    :cond_0
    new-instance v0, LM1/d;

    .line 85
    .line 86
    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    .line 87
    .line 88
    .line 89
    throw v0

    .line 90
    :cond_1
    if-eqz v9, :cond_5

    .line 91
    .line 92
    sget-object v10, Lo1/l;->a:Ljava/util/Set;

    .line 93
    .line 94
    invoke-interface {v10, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 95
    .line 96
    .line 97
    move-result v9

    .line 98
    if-eqz v9, :cond_5

    .line 99
    .line 100
    :goto_0
    new-instance v9, LP/g;

    .line 101
    .line 102
    new-instance v10, Lo1/i;

    .line 103
    .line 104
    new-instance v14, LD2/z;

    .line 105
    .line 106
    invoke-direct {v14, v6}, LD2/z;-><init>(LD2/j;)V

    .line 107
    .line 108
    .line 109
    invoke-static {v14}, Ly2/l;->i(LD2/H;)LD2/B;

    .line 110
    .line 111
    .line 112
    move-result-object v14

    .line 113
    new-instance v15, LD2/g;

    .line 114
    .line 115
    invoke-direct {v15, v14, v2}, LD2/g;-><init>(LD2/j;I)V

    .line 116
    .line 117
    .line 118
    invoke-direct {v10, v15}, Lo1/i;-><init>(Ljava/io/InputStream;)V

    .line 119
    .line 120
    .line 121
    invoke-direct {v9, v10}, LP/g;-><init>(Ljava/io/InputStream;)V

    .line 122
    .line 123
    .line 124
    new-instance v10, Lo1/h;

    .line 125
    .line 126
    const-string v14, "Orientation"

    .line 127
    .line 128
    invoke-virtual {v9, v14}, LP/g;->c(Ljava/lang/String;)LP/c;

    .line 129
    .line 130
    .line 131
    move-result-object v15

    .line 132
    if-nez v15, :cond_2

    .line 133
    .line 134
    :goto_1
    const/4 v7, 0x1

    .line 135
    goto :goto_2

    .line 136
    :cond_2
    :try_start_0
    iget-object v7, v9, LP/g;->f:Ljava/nio/ByteOrder;

    .line 137
    .line 138
    invoke-virtual {v15, v7}, LP/c;->e(Ljava/nio/ByteOrder;)I

    .line 139
    .line 140
    .line 141
    move-result v7
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 142
    goto :goto_2

    .line 143
    :catch_0
    nop

    .line 144
    goto :goto_1

    .line 145
    :goto_2
    if-eq v7, v13, :cond_3

    .line 146
    .line 147
    const/4 v13, 0x7

    .line 148
    if-eq v7, v13, :cond_3

    .line 149
    .line 150
    const/4 v13, 0x4

    .line 151
    if-eq v7, v13, :cond_3

    .line 152
    .line 153
    const/4 v13, 0x5

    .line 154
    if-eq v7, v13, :cond_3

    .line 155
    .line 156
    const/4 v7, 0x0

    .line 157
    goto :goto_3

    .line 158
    :cond_3
    const/4 v7, 0x1

    .line 159
    :goto_3
    invoke-virtual {v9, v14}, LP/g;->c(Ljava/lang/String;)LP/c;

    .line 160
    .line 161
    .line 162
    move-result-object v13

    .line 163
    if-nez v13, :cond_4

    .line 164
    .line 165
    :goto_4
    const/4 v9, 0x1

    .line 166
    goto :goto_5

    .line 167
    :cond_4
    :try_start_1
    iget-object v9, v9, LP/g;->f:Ljava/nio/ByteOrder;

    .line 168
    .line 169
    invoke-virtual {v13, v9}, LP/c;->e(Ljava/nio/ByteOrder;)I

    .line 170
    .line 171
    .line 172
    move-result v9
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    .line 173
    goto :goto_5

    .line 174
    :catch_1
    nop

    .line 175
    goto :goto_4

    .line 176
    :goto_5
    packed-switch v9, :pswitch_data_1

    .line 177
    .line 178
    .line 179
    const/4 v9, 0x0

    .line 180
    goto :goto_6

    .line 181
    :pswitch_0
    const/16 v9, 0x5a

    .line 182
    .line 183
    goto :goto_6

    .line 184
    :pswitch_1
    const/16 v9, 0x10e

    .line 185
    .line 186
    goto :goto_6

    .line 187
    :pswitch_2
    const/16 v9, 0xb4

    .line 188
    .line 189
    :goto_6
    invoke-direct {v10, v9, v7}, Lo1/h;-><init>(IZ)V

    .line 190
    .line 191
    .line 192
    goto :goto_7

    .line 193
    :cond_5
    sget-object v10, Lo1/h;->c:Lo1/h;

    .line 194
    .line 195
    :goto_7
    iget-object v7, v4, Lo1/b;->h:Ljava/lang/Exception;

    .line 196
    .line 197
    if-nez v7, :cond_2b

    .line 198
    .line 199
    iput-boolean v8, v3, Landroid/graphics/BitmapFactory$Options;->inMutable:Z

    .line 200
    .line 201
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 202
    .line 203
    const/16 v9, 0x1a

    .line 204
    .line 205
    iget-object v0, v0, Lo1/e;->b:Lx1/m;

    .line 206
    .line 207
    if-lt v7, v9, :cond_6

    .line 208
    .line 209
    iget-object v13, v0, Lx1/m;->c:Landroid/graphics/ColorSpace;

    .line 210
    .line 211
    if-eqz v13, :cond_6

    .line 212
    .line 213
    invoke-static {v3, v13}, LC/e;->m(Landroid/graphics/BitmapFactory$Options;Landroid/graphics/ColorSpace;)V

    .line 214
    .line 215
    .line 216
    :cond_6
    iget-boolean v13, v0, Lx1/m;->h:Z

    .line 217
    .line 218
    iput-boolean v13, v3, Landroid/graphics/BitmapFactory$Options;->inPremultiplied:Z

    .line 219
    .line 220
    iget v13, v10, Lo1/h;->b:I

    .line 221
    .line 222
    iget-object v14, v0, Lx1/m;->b:Landroid/graphics/Bitmap$Config;

    .line 223
    .line 224
    iget-boolean v10, v10, Lo1/h;->a:Z

    .line 225
    .line 226
    if-nez v10, :cond_7

    .line 227
    .line 228
    if-lez v13, :cond_9

    .line 229
    .line 230
    :cond_7
    if-eqz v14, :cond_8

    .line 231
    .line 232
    invoke-static {v14}, Landroid/support/v4/media/session/b;->E(Landroid/graphics/Bitmap$Config;)Z

    .line 233
    .line 234
    .line 235
    move-result v15

    .line 236
    if-eqz v15, :cond_9

    .line 237
    .line 238
    :cond_8
    sget-object v14, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 239
    .line 240
    :cond_9
    iget-boolean v15, v0, Lx1/m;->g:Z

    .line 241
    .line 242
    if-eqz v15, :cond_a

    .line 243
    .line 244
    sget-object v15, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 245
    .line 246
    if-ne v14, v15, :cond_a

    .line 247
    .line 248
    iget-object v15, v3, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    .line 249
    .line 250
    const-string v8, "image/jpeg"

    .line 251
    .line 252
    invoke-static {v15, v8}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 253
    .line 254
    .line 255
    move-result v8

    .line 256
    if-eqz v8, :cond_a

    .line 257
    .line 258
    sget-object v14, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    .line 259
    .line 260
    :cond_a
    if-lt v7, v9, :cond_b

    .line 261
    .line 262
    invoke-static {v3}, LC/e;->e(Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap$Config;

    .line 263
    .line 264
    .line 265
    move-result-object v7

    .line 266
    invoke-static {}, LC/e;->d()Landroid/graphics/Bitmap$Config;

    .line 267
    .line 268
    .line 269
    move-result-object v8

    .line 270
    if-ne v7, v8, :cond_b

    .line 271
    .line 272
    invoke-static {}, LC/e;->q()Landroid/graphics/Bitmap$Config;

    .line 273
    .line 274
    .line 275
    move-result-object v7

    .line 276
    if-eq v14, v7, :cond_b

    .line 277
    .line 278
    invoke-static {}, LC/e;->d()Landroid/graphics/Bitmap$Config;

    .line 279
    .line 280
    .line 281
    move-result-object v14

    .line 282
    :cond_b
    iput-object v14, v3, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 283
    .line 284
    invoke-virtual {v5}, Lo1/n;->d()Lj/e;

    .line 285
    .line 286
    .line 287
    move-result-object v5

    .line 288
    instance-of v7, v5, Lo1/o;

    .line 289
    .line 290
    iget-object v8, v0, Lx1/m;->a:Landroid/content/Context;

    .line 291
    .line 292
    iget-object v9, v0, Lx1/m;->d:Ly1/h;

    .line 293
    .line 294
    if-eqz v7, :cond_d

    .line 295
    .line 296
    sget-object v7, Ly1/h;->c:Ly1/h;

    .line 297
    .line 298
    invoke-static {v9, v7}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 299
    .line 300
    .line 301
    move-result v7

    .line 302
    if-eqz v7, :cond_d

    .line 303
    .line 304
    iput v2, v3, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 305
    .line 306
    iput-boolean v2, v3, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 307
    .line 308
    check-cast v5, Lo1/o;

    .line 309
    .line 310
    iget v0, v5, Lo1/o;->g:I

    .line 311
    .line 312
    iput v0, v3, Landroid/graphics/BitmapFactory$Options;->inDensity:I

    .line 313
    .line 314
    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 315
    .line 316
    .line 317
    move-result-object v0

    .line 318
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 319
    .line 320
    .line 321
    move-result-object v0

    .line 322
    iget v0, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    .line 323
    .line 324
    iput v0, v3, Landroid/graphics/BitmapFactory$Options;->inTargetDensity:I

    .line 325
    .line 326
    move v5, v10

    .line 327
    move/from16 v17, v13

    .line 328
    .line 329
    :cond_c
    :goto_8
    const/4 v0, 0x1

    .line 330
    const/4 v1, 0x0

    .line 331
    goto/16 :goto_13

    .line 332
    .line 333
    :cond_d
    iget v5, v3, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 334
    .line 335
    if-lez v5, :cond_e

    .line 336
    .line 337
    iget v7, v3, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 338
    .line 339
    if-gtz v7, :cond_f

    .line 340
    .line 341
    :cond_e
    move v5, v10

    .line 342
    move/from16 v17, v13

    .line 343
    .line 344
    const/4 v0, 0x1

    .line 345
    goto/16 :goto_12

    .line 346
    .line 347
    :cond_f
    if-eq v13, v12, :cond_11

    .line 348
    .line 349
    if-ne v13, v11, :cond_10

    .line 350
    .line 351
    goto :goto_9

    .line 352
    :cond_10
    move v14, v5

    .line 353
    goto :goto_a

    .line 354
    :cond_11
    :goto_9
    move v14, v7

    .line 355
    :goto_a
    if-eq v13, v12, :cond_13

    .line 356
    .line 357
    if-ne v13, v11, :cond_12

    .line 358
    .line 359
    goto :goto_b

    .line 360
    :cond_12
    move v5, v7

    .line 361
    :cond_13
    :goto_b
    sget-object v7, Ly1/h;->c:Ly1/h;

    .line 362
    .line 363
    invoke-static {v9, v7}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 364
    .line 365
    .line 366
    move-result v15

    .line 367
    iget-object v11, v0, Lx1/m;->e:Ly1/g;

    .line 368
    .line 369
    if-eqz v15, :cond_14

    .line 370
    .line 371
    move v15, v14

    .line 372
    goto :goto_c

    .line 373
    :cond_14
    iget-object v15, v9, Ly1/h;->a:Lk0/p;

    .line 374
    .line 375
    invoke-static {v15, v11}, LB1/f;->e(Lk0/p;Ly1/g;)I

    .line 376
    .line 377
    .line 378
    move-result v15

    .line 379
    :goto_c
    invoke-static {v9, v7}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 380
    .line 381
    .line 382
    move-result v7

    .line 383
    if-eqz v7, :cond_15

    .line 384
    .line 385
    move v7, v5

    .line 386
    goto :goto_d

    .line 387
    :cond_15
    iget-object v7, v9, Ly1/h;->b:Lk0/p;

    .line 388
    .line 389
    invoke-static {v7, v11}, LB1/f;->e(Lk0/p;Ly1/g;)I

    .line 390
    .line 391
    .line 392
    move-result v7

    .line 393
    :goto_d
    div-int v9, v14, v15

    .line 394
    .line 395
    invoke-static {v9}, Ljava/lang/Integer;->highestOneBit(I)I

    .line 396
    .line 397
    .line 398
    move-result v9

    .line 399
    div-int v16, v5, v7

    .line 400
    .line 401
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->highestOneBit(I)I

    .line 402
    .line 403
    .line 404
    move-result v12

    .line 405
    invoke-virtual {v11}, Ljava/lang/Enum;->ordinal()I

    .line 406
    .line 407
    .line 408
    move-result v2

    .line 409
    if-eqz v2, :cond_17

    .line 410
    .line 411
    const/4 v1, 0x1

    .line 412
    if-ne v2, v1, :cond_16

    .line 413
    .line 414
    invoke-static {v9, v12}, Ljava/lang/Math;->max(II)I

    .line 415
    .line 416
    .line 417
    move-result v2

    .line 418
    goto :goto_e

    .line 419
    :cond_16
    new-instance v0, LM1/d;

    .line 420
    .line 421
    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    .line 422
    .line 423
    .line 424
    throw v0

    .line 425
    :cond_17
    const/4 v1, 0x1

    .line 426
    invoke-static {v9, v12}, Ljava/lang/Math;->min(II)I

    .line 427
    .line 428
    .line 429
    move-result v2

    .line 430
    :goto_e
    if-ge v2, v1, :cond_18

    .line 431
    .line 432
    const/4 v2, 0x1

    .line 433
    :cond_18
    iput v2, v3, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 434
    .line 435
    move v1, v13

    .line 436
    int-to-double v12, v14

    .line 437
    move v9, v1

    .line 438
    int-to-double v1, v2

    .line 439
    div-double/2addr v12, v1

    .line 440
    move/from16 v17, v9

    .line 441
    .line 442
    move v14, v10

    .line 443
    int-to-double v9, v5

    .line 444
    div-double/2addr v9, v1

    .line 445
    int-to-double v1, v15

    .line 446
    move v5, v14

    .line 447
    int-to-double v14, v7

    .line 448
    div-double/2addr v1, v12

    .line 449
    div-double/2addr v14, v9

    .line 450
    invoke-virtual {v11}, Ljava/lang/Enum;->ordinal()I

    .line 451
    .line 452
    .line 453
    move-result v7

    .line 454
    if-eqz v7, :cond_1a

    .line 455
    .line 456
    const/4 v9, 0x1

    .line 457
    if-ne v7, v9, :cond_19

    .line 458
    .line 459
    invoke-static {v1, v2, v14, v15}, Ljava/lang/Math;->min(DD)D

    .line 460
    .line 461
    .line 462
    move-result-wide v1

    .line 463
    goto :goto_f

    .line 464
    :cond_19
    new-instance v0, LM1/d;

    .line 465
    .line 466
    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    .line 467
    .line 468
    .line 469
    throw v0

    .line 470
    :cond_1a
    invoke-static {v1, v2, v14, v15}, Ljava/lang/Math;->max(DD)D

    .line 471
    .line 472
    .line 473
    move-result-wide v1

    .line 474
    :goto_f
    iget-boolean v0, v0, Lx1/m;->f:Z

    .line 475
    .line 476
    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    .line 477
    .line 478
    if-eqz v0, :cond_1b

    .line 479
    .line 480
    cmpl-double v0, v1, v9

    .line 481
    .line 482
    if-lez v0, :cond_1b

    .line 483
    .line 484
    move-wide v1, v9

    .line 485
    :cond_1b
    cmpg-double v0, v1, v9

    .line 486
    .line 487
    if-nez v0, :cond_1c

    .line 488
    .line 489
    const/4 v0, 0x1

    .line 490
    :goto_10
    const/4 v7, 0x1

    .line 491
    goto :goto_11

    .line 492
    :cond_1c
    const/4 v0, 0x0

    .line 493
    goto :goto_10

    .line 494
    :goto_11
    xor-int/lit8 v11, v0, 0x1

    .line 495
    .line 496
    iput-boolean v11, v3, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 497
    .line 498
    if-nez v0, :cond_c

    .line 499
    .line 500
    const v0, 0x7fffffff

    .line 501
    .line 502
    .line 503
    cmpl-double v7, v1, v9

    .line 504
    .line 505
    if-lez v7, :cond_1d

    .line 506
    .line 507
    int-to-double v9, v0

    .line 508
    div-double/2addr v9, v1

    .line 509
    invoke-static {v9, v10}, Ly2/d;->G(D)I

    .line 510
    .line 511
    .line 512
    move-result v1

    .line 513
    iput v1, v3, Landroid/graphics/BitmapFactory$Options;->inDensity:I

    .line 514
    .line 515
    iput v0, v3, Landroid/graphics/BitmapFactory$Options;->inTargetDensity:I

    .line 516
    .line 517
    goto/16 :goto_8

    .line 518
    .line 519
    :cond_1d
    iput v0, v3, Landroid/graphics/BitmapFactory$Options;->inDensity:I

    .line 520
    .line 521
    int-to-double v9, v0

    .line 522
    mul-double v9, v9, v1

    .line 523
    .line 524
    invoke-static {v9, v10}, Ly2/d;->G(D)I

    .line 525
    .line 526
    .line 527
    move-result v0

    .line 528
    iput v0, v3, Landroid/graphics/BitmapFactory$Options;->inTargetDensity:I

    .line 529
    .line 530
    goto/16 :goto_8

    .line 531
    .line 532
    :goto_12
    iput v0, v3, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 533
    .line 534
    const/4 v1, 0x0

    .line 535
    iput-boolean v1, v3, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 536
    .line 537
    :goto_13
    :try_start_2
    new-instance v2, LD2/g;

    .line 538
    .line 539
    invoke-direct {v2, v6, v0}, LD2/g;-><init>(LD2/j;I)V

    .line 540
    .line 541
    .line 542
    const/4 v0, 0x0

    .line 543
    invoke-static {v2, v0, v3}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 544
    .line 545
    .line 546
    move-result-object v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 547
    invoke-static {v6, v0}, Ly2/d;->g(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 548
    .line 549
    .line 550
    iget-object v0, v4, Lo1/b;->h:Ljava/lang/Exception;

    .line 551
    .line 552
    if-nez v0, :cond_2a

    .line 553
    .line 554
    if-eqz v2, :cond_29

    .line 555
    .line 556
    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 557
    .line 558
    .line 559
    move-result-object v0

    .line 560
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 561
    .line 562
    .line 563
    move-result-object v0

    .line 564
    iget v0, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    .line 565
    .line 566
    invoke-virtual {v2, v0}, Landroid/graphics/Bitmap;->setDensity(I)V

    .line 567
    .line 568
    .line 569
    if-nez v5, :cond_1e

    .line 570
    .line 571
    if-lez v17, :cond_26

    .line 572
    .line 573
    :cond_1e
    new-instance v0, Landroid/graphics/Matrix;

    .line 574
    .line 575
    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    .line 576
    .line 577
    .line 578
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    .line 579
    .line 580
    .line 581
    move-result v4

    .line 582
    int-to-float v4, v4

    .line 583
    const/high16 v6, 0x40000000    # 2.0f

    .line 584
    .line 585
    div-float/2addr v4, v6

    .line 586
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    .line 587
    .line 588
    .line 589
    move-result v7

    .line 590
    int-to-float v7, v7

    .line 591
    div-float/2addr v7, v6

    .line 592
    if-eqz v5, :cond_1f

    .line 593
    .line 594
    const/high16 v5, -0x40800000    # -1.0f

    .line 595
    .line 596
    const/high16 v6, 0x3f800000    # 1.0f

    .line 597
    .line 598
    invoke-virtual {v0, v5, v6, v4, v7}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    .line 599
    .line 600
    .line 601
    :cond_1f
    if-lez v17, :cond_20

    .line 602
    .line 603
    move/from16 v5, v17

    .line 604
    .line 605
    int-to-float v6, v5

    .line 606
    invoke-virtual {v0, v6, v4, v7}, Landroid/graphics/Matrix;->postRotate(FFF)Z

    .line 607
    .line 608
    .line 609
    goto :goto_14

    .line 610
    :cond_20
    move/from16 v5, v17

    .line 611
    .line 612
    :goto_14
    new-instance v4, Landroid/graphics/RectF;

    .line 613
    .line 614
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    .line 615
    .line 616
    .line 617
    move-result v6

    .line 618
    int-to-float v6, v6

    .line 619
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    .line 620
    .line 621
    .line 622
    move-result v7

    .line 623
    int-to-float v7, v7

    .line 624
    const/4 v9, 0x0

    .line 625
    invoke-direct {v4, v9, v9, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 626
    .line 627
    .line 628
    invoke-virtual {v0, v4}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 629
    .line 630
    .line 631
    iget v6, v4, Landroid/graphics/RectF;->left:F

    .line 632
    .line 633
    cmpg-float v7, v6, v9

    .line 634
    .line 635
    if-nez v7, :cond_21

    .line 636
    .line 637
    iget v7, v4, Landroid/graphics/RectF;->top:F

    .line 638
    .line 639
    cmpg-float v7, v7, v9

    .line 640
    .line 641
    if-nez v7, :cond_21

    .line 642
    .line 643
    :goto_15
    const/16 v4, 0x5a

    .line 644
    .line 645
    goto :goto_16

    .line 646
    :cond_21
    neg-float v6, v6

    .line 647
    iget v4, v4, Landroid/graphics/RectF;->top:F

    .line 648
    .line 649
    neg-float v4, v4

    .line 650
    invoke-virtual {v0, v6, v4}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 651
    .line 652
    .line 653
    goto :goto_15

    .line 654
    :goto_16
    if-eq v5, v4, :cond_24

    .line 655
    .line 656
    const/16 v4, 0x10e

    .line 657
    .line 658
    if-ne v5, v4, :cond_22

    .line 659
    .line 660
    goto :goto_17

    .line 661
    :cond_22
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    .line 662
    .line 663
    .line 664
    move-result v4

    .line 665
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    .line 666
    .line 667
    .line 668
    move-result v5

    .line 669
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    .line 670
    .line 671
    .line 672
    move-result-object v6

    .line 673
    if-nez v6, :cond_23

    .line 674
    .line 675
    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 676
    .line 677
    :cond_23
    invoke-static {v4, v5, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    .line 678
    .line 679
    .line 680
    move-result-object v4

    .line 681
    goto :goto_18

    .line 682
    :cond_24
    :goto_17
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    .line 683
    .line 684
    .line 685
    move-result v4

    .line 686
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    .line 687
    .line 688
    .line 689
    move-result v5

    .line 690
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    .line 691
    .line 692
    .line 693
    move-result-object v6

    .line 694
    if-nez v6, :cond_25

    .line 695
    .line 696
    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 697
    .line 698
    :cond_25
    invoke-static {v4, v5, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    .line 699
    .line 700
    .line 701
    move-result-object v4

    .line 702
    :goto_18
    new-instance v5, Landroid/graphics/Canvas;

    .line 703
    .line 704
    invoke-direct {v5, v4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 705
    .line 706
    .line 707
    sget-object v6, Lo1/k;->a:Landroid/graphics/Paint;

    .line 708
    .line 709
    invoke-virtual {v5, v2, v0, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 710
    .line 711
    .line 712
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 713
    .line 714
    .line 715
    move-object v2, v4

    .line 716
    :cond_26
    new-instance v0, Lo1/g;

    .line 717
    .line 718
    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 719
    .line 720
    .line 721
    move-result-object v4

    .line 722
    new-instance v5, Landroid/graphics/drawable/BitmapDrawable;

    .line 723
    .line 724
    invoke-direct {v5, v4, v2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 725
    .line 726
    .line 727
    iget v2, v3, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 728
    .line 729
    const/4 v4, 0x1

    .line 730
    if-gt v2, v4, :cond_28

    .line 731
    .line 732
    iget-boolean v2, v3, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 733
    .line 734
    if-eqz v2, :cond_27

    .line 735
    .line 736
    goto :goto_19

    .line 737
    :cond_27
    const/4 v2, 0x0

    .line 738
    goto :goto_1a

    .line 739
    :cond_28
    :goto_19
    const/4 v2, 0x1

    .line 740
    :goto_1a
    invoke-direct {v0, v5, v2}, Lo1/g;-><init>(Landroid/graphics/drawable/BitmapDrawable;Z)V

    .line 741
    .line 742
    .line 743
    return-object v0

    .line 744
    :cond_29
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 745
    .line 746
    const-string v1, "BitmapFactory returned a null bitmap. Often this means BitmapFactory could not decode the image data read from the input source (e.g. network, disk, or memory) as it\'s not encoded as a valid image format."

    .line 747
    .line 748
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 749
    .line 750
    .line 751
    throw v0

    .line 752
    :cond_2a
    throw v0

    .line 753
    :catchall_0
    move-exception v0

    .line 754
    move-object v1, v0

    .line 755
    :try_start_3
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 756
    :catchall_1
    move-exception v0

    .line 757
    move-object v2, v0

    .line 758
    invoke-static {v6, v1}, Ly2/d;->g(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 759
    .line 760
    .line 761
    throw v2

    .line 762
    :cond_2b
    throw v7

    .line 763
    :cond_2c
    throw v8

    .line 764
    :pswitch_3
    sget v1, Lcom/djchany/iptv/ui/SearchActivity;->O:I

    .line 765
    .line 766
    new-instance v1, LE1/m;

    .line 767
    .line 768
    check-cast v0, Lcom/djchany/iptv/ui/SearchActivity;

    .line 769
    .line 770
    invoke-static {v0}, Landroidx/lifecycle/H;->d(Landroidx/lifecycle/u;)Landroidx/lifecycle/p;

    .line 771
    .line 772
    .line 773
    move-result-object v0

    .line 774
    const-wide/16 v2, 0x15e

    .line 775
    .line 776
    invoke-direct {v1, v0, v2, v3}, LE1/m;-><init>(Landroidx/lifecycle/p;J)V

    .line 777
    .line 778
    .line 779
    return-object v1

    .line 780
    :pswitch_4
    sget-object v1, Lcom/djchany/iptv/ui/BrowseActivity;->T:Ljava/util/List;

    .line 781
    .line 782
    new-instance v1, LE1/m;

    .line 783
    .line 784
    check-cast v0, Lcom/djchany/iptv/ui/BrowseActivity;

    .line 785
    .line 786
    invoke-static {v0}, Landroidx/lifecycle/H;->d(Landroidx/lifecycle/u;)Landroidx/lifecycle/p;

    .line 787
    .line 788
    .line 789
    move-result-object v0

    .line 790
    const-wide/16 v2, 0xfa

    .line 791
    .line 792
    invoke-direct {v1, v0, v2, v3}, LE1/m;-><init>(Landroidx/lifecycle/p;J)V

    .line 793
    .line 794
    .line 795
    return-object v1

    .line 796
    nop

    .line 797
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
    .end packed-switch

    .line 798
    .line 799
    .line 800
    .line 801
    .line 802
    .line 803
    .line 804
    .line 805
    :pswitch_data_1
    .packed-switch 0x3
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
