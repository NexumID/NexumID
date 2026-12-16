.class public final Le1/c;
.super Landroid/view/View;
.source "SourceFile"

# interfaces
.implements Le1/I;


# instance fields
.field public final g:Ljava/util/ArrayList;

.field public h:Ljava/util/List;

.field public i:F

.field public j:Le1/d;

.field public k:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, p1, v0}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 3
    .line 4
    .line 5
    new-instance p1, Ljava/util/ArrayList;

    .line 6
    .line 7
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object p1, p0, Le1/c;->g:Ljava/util/ArrayList;

    .line 11
    .line 12
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    iput-object p1, p0, Le1/c;->h:Ljava/util/List;

    .line 17
    .line 18
    const p1, 0x3d5a511a    # 0.0533f

    .line 19
    .line 20
    .line 21
    iput p1, p0, Le1/c;->i:F

    .line 22
    .line 23
    sget-object p1, Le1/d;->g:Le1/d;

    .line 24
    .line 25
    iput-object p1, p0, Le1/c;->j:Le1/d;

    .line 26
    .line 27
    const p1, 0x3da3d70a    # 0.08f

    .line 28
    .line 29
    .line 30
    iput p1, p0, Le1/c;->k:F

    .line 31
    .line 32
    return-void
.end method


# virtual methods
.method public final a(Ljava/util/List;Le1/d;FF)V
    .locals 0

    .line 1
    iput-object p1, p0, Le1/c;->h:Ljava/util/List;

    .line 2
    .line 3
    iput-object p2, p0, Le1/c;->j:Le1/d;

    .line 4
    .line 5
    iput p3, p0, Le1/c;->i:F

    .line 6
    .line 7
    iput p4, p0, Le1/c;->k:F

    .line 8
    .line 9
    :goto_0
    iget-object p2, p0, Le1/c;->g:Ljava/util/ArrayList;

    .line 10
    .line 11
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    .line 12
    .line 13
    .line 14
    move-result p3

    .line 15
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 16
    .line 17
    .line 18
    move-result p4

    .line 19
    if-ge p3, p4, :cond_0

    .line 20
    .line 21
    new-instance p3, Le1/H;

    .line 22
    .line 23
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 24
    .line 25
    .line 26
    move-result-object p4

    .line 27
    invoke-direct {p3, p4}, Le1/H;-><init>(Landroid/content/Context;)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 31
    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 35
    .line 36
    .line 37
    return-void
.end method

.method public final dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 39

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-object v4, v0, Le1/c;->h:Ljava/util/List;

    .line 6
    .line 7
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    .line 8
    .line 9
    .line 10
    move-result v5

    .line 11
    if-eqz v5, :cond_0

    .line 12
    .line 13
    return-void

    .line 14
    :cond_0
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getHeight()I

    .line 15
    .line 16
    .line 17
    move-result v5

    .line 18
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getPaddingLeft()I

    .line 19
    .line 20
    .line 21
    move-result v6

    .line 22
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getPaddingTop()I

    .line 23
    .line 24
    .line 25
    move-result v7

    .line 26
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    .line 27
    .line 28
    .line 29
    move-result v8

    .line 30
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getPaddingRight()I

    .line 31
    .line 32
    .line 33
    move-result v9

    .line 34
    sub-int/2addr v8, v9

    .line 35
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getPaddingBottom()I

    .line 36
    .line 37
    .line 38
    move-result v9

    .line 39
    sub-int v9, v5, v9

    .line 40
    .line 41
    if-le v9, v7, :cond_2e

    .line 42
    .line 43
    if-gt v8, v6, :cond_1

    .line 44
    .line 45
    goto/16 :goto_21

    .line 46
    .line 47
    :cond_1
    sub-int v10, v9, v7

    .line 48
    .line 49
    iget v11, v0, Le1/c;->i:F

    .line 50
    .line 51
    const/4 v12, 0x0

    .line 52
    invoke-static {v12, v11, v5, v10}, Landroid/support/v4/media/session/b;->R(IFII)F

    .line 53
    .line 54
    .line 55
    move-result v11

    .line 56
    const/4 v13, 0x0

    .line 57
    cmpg-float v14, v11, v13

    .line 58
    .line 59
    if-gtz v14, :cond_2

    .line 60
    .line 61
    return-void

    .line 62
    :cond_2
    invoke-interface {v4}, Ljava/util/List;->size()I

    .line 63
    .line 64
    .line 65
    move-result v14

    .line 66
    const/4 v15, 0x0

    .line 67
    :goto_0
    if-ge v15, v14, :cond_2e

    .line 68
    .line 69
    invoke-interface {v4, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    move-result-object v16

    .line 73
    move-object/from16 v13, v16

    .line 74
    .line 75
    check-cast v13, LX/b;

    .line 76
    .line 77
    iget v3, v13, LX/b;->p:I

    .line 78
    .line 79
    const/high16 v18, 0x3f800000    # 1.0f

    .line 80
    .line 81
    const v2, -0x800001

    .line 82
    .line 83
    .line 84
    const/high16 v12, -0x80000000

    .line 85
    .line 86
    if-eq v3, v12, :cond_6

    .line 87
    .line 88
    invoke-virtual {v13}, LX/b;->a()LX/a;

    .line 89
    .line 90
    .line 91
    move-result-object v3

    .line 92
    iput v2, v3, LX/a;->h:F

    .line 93
    .line 94
    iput v12, v3, LX/a;->i:I

    .line 95
    .line 96
    const/4 v12, 0x0

    .line 97
    iput-object v12, v3, LX/a;->c:Landroid/text/Layout$Alignment;

    .line 98
    .line 99
    iget v12, v13, LX/b;->f:I

    .line 100
    .line 101
    iget v2, v13, LX/b;->e:F

    .line 102
    .line 103
    if-nez v12, :cond_3

    .line 104
    .line 105
    sub-float v2, v18, v2

    .line 106
    .line 107
    iput v2, v3, LX/a;->e:F

    .line 108
    .line 109
    const/4 v2, 0x0

    .line 110
    iput v2, v3, LX/a;->f:I

    .line 111
    .line 112
    goto :goto_1

    .line 113
    :cond_3
    neg-float v2, v2

    .line 114
    sub-float v2, v2, v18

    .line 115
    .line 116
    iput v2, v3, LX/a;->e:F

    .line 117
    .line 118
    const/4 v2, 0x1

    .line 119
    iput v2, v3, LX/a;->f:I

    .line 120
    .line 121
    :goto_1
    iget v2, v13, LX/b;->g:I

    .line 122
    .line 123
    if-eqz v2, :cond_5

    .line 124
    .line 125
    const/4 v12, 0x2

    .line 126
    if-eq v2, v12, :cond_4

    .line 127
    .line 128
    goto :goto_2

    .line 129
    :cond_4
    const/4 v2, 0x0

    .line 130
    iput v2, v3, LX/a;->g:I

    .line 131
    .line 132
    goto :goto_2

    .line 133
    :cond_5
    const/4 v12, 0x2

    .line 134
    iput v12, v3, LX/a;->g:I

    .line 135
    .line 136
    :goto_2
    invoke-virtual {v3}, LX/a;->a()LX/b;

    .line 137
    .line 138
    .line 139
    move-result-object v13

    .line 140
    :cond_6
    iget v2, v13, LX/b;->n:I

    .line 141
    .line 142
    iget v3, v13, LX/b;->o:F

    .line 143
    .line 144
    invoke-static {v2, v3, v5, v10}, Landroid/support/v4/media/session/b;->R(IFII)F

    .line 145
    .line 146
    .line 147
    move-result v2

    .line 148
    iget-object v3, v0, Le1/c;->g:Ljava/util/ArrayList;

    .line 149
    .line 150
    invoke-virtual {v3, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 151
    .line 152
    .line 153
    move-result-object v3

    .line 154
    check-cast v3, Le1/H;

    .line 155
    .line 156
    iget-object v12, v0, Le1/c;->j:Le1/d;

    .line 157
    .line 158
    move-object/from16 v20, v4

    .line 159
    .line 160
    iget v4, v0, Le1/c;->k:F

    .line 161
    .line 162
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 163
    .line 164
    .line 165
    iget-object v0, v13, LX/b;->d:Landroid/graphics/Bitmap;

    .line 166
    .line 167
    move/from16 v21, v5

    .line 168
    .line 169
    move/from16 v22, v10

    .line 170
    .line 171
    if-nez v0, :cond_7

    .line 172
    .line 173
    const/4 v5, 0x1

    .line 174
    goto :goto_3

    .line 175
    :cond_7
    const/4 v5, 0x0

    .line 176
    :goto_3
    iget-object v10, v13, LX/b;->a:Ljava/lang/CharSequence;

    .line 177
    .line 178
    if-eqz v5, :cond_a

    .line 179
    .line 180
    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 181
    .line 182
    .line 183
    move-result v23

    .line 184
    if-eqz v23, :cond_8

    .line 185
    .line 186
    move-object v0, v1

    .line 187
    move/from16 v37, v6

    .line 188
    .line 189
    move/from16 v36, v7

    .line 190
    .line 191
    move/from16 v35, v8

    .line 192
    .line 193
    move/from16 v34, v9

    .line 194
    .line 195
    move/from16 v33, v11

    .line 196
    .line 197
    move/from16 v23, v14

    .line 198
    .line 199
    move/from16 v24, v15

    .line 200
    .line 201
    :goto_4
    const/4 v1, 0x1

    .line 202
    const/4 v4, 0x2

    .line 203
    const/4 v7, 0x0

    .line 204
    const/4 v11, 0x0

    .line 205
    goto/16 :goto_20

    .line 206
    .line 207
    :cond_8
    move/from16 v23, v14

    .line 208
    .line 209
    iget-boolean v14, v13, LX/b;->l:Z

    .line 210
    .line 211
    if-eqz v14, :cond_9

    .line 212
    .line 213
    iget v14, v13, LX/b;->m:I

    .line 214
    .line 215
    goto :goto_5

    .line 216
    :cond_9
    iget v14, v12, Le1/d;->c:I

    .line 217
    .line 218
    :goto_5
    move/from16 v24, v15

    .line 219
    .line 220
    goto :goto_6

    .line 221
    :cond_a
    move/from16 v23, v14

    .line 222
    .line 223
    const/high16 v14, -0x1000000

    .line 224
    .line 225
    goto :goto_5

    .line 226
    :goto_6
    iget-object v15, v3, Le1/H;->i:Ljava/lang/CharSequence;

    .line 227
    .line 228
    iget-object v1, v3, Le1/H;->f:Landroid/text/TextPaint;

    .line 229
    .line 230
    move/from16 v33, v5

    .line 231
    .line 232
    iget v5, v13, LX/b;->k:F

    .line 233
    .line 234
    move/from16 v34, v9

    .line 235
    .line 236
    iget v9, v13, LX/b;->j:F

    .line 237
    .line 238
    move/from16 v35, v8

    .line 239
    .line 240
    iget v8, v13, LX/b;->i:I

    .line 241
    .line 242
    move/from16 v36, v7

    .line 243
    .line 244
    iget v7, v13, LX/b;->h:F

    .line 245
    .line 246
    move/from16 v37, v6

    .line 247
    .line 248
    iget v6, v13, LX/b;->g:I

    .line 249
    .line 250
    move/from16 v25, v4

    .line 251
    .line 252
    iget v4, v13, LX/b;->f:I

    .line 253
    .line 254
    move/from16 v26, v2

    .line 255
    .line 256
    iget v2, v13, LX/b;->e:F

    .line 257
    .line 258
    iget-object v13, v13, LX/b;->b:Landroid/text/Layout$Alignment;

    .line 259
    .line 260
    if-eq v15, v10, :cond_c

    .line 261
    .line 262
    if-eqz v15, :cond_b

    .line 263
    .line 264
    invoke-virtual {v15, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 265
    .line 266
    .line 267
    move-result v15

    .line 268
    if-eqz v15, :cond_b

    .line 269
    .line 270
    goto :goto_7

    .line 271
    :cond_b
    move-object v15, v1

    .line 272
    move/from16 v27, v4

    .line 273
    .line 274
    move/from16 v1, v33

    .line 275
    .line 276
    move-object/from16 v4, p1

    .line 277
    .line 278
    goto/16 :goto_b

    .line 279
    .line 280
    :cond_c
    :goto_7
    iget-object v15, v3, Le1/H;->j:Landroid/text/Layout$Alignment;

    .line 281
    .line 282
    sget v27, LY/x;->a:I

    .line 283
    .line 284
    invoke-static {v15, v13}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 285
    .line 286
    .line 287
    move-result v15

    .line 288
    if-eqz v15, :cond_b

    .line 289
    .line 290
    iget-object v15, v3, Le1/H;->k:Landroid/graphics/Bitmap;

    .line 291
    .line 292
    if-ne v15, v0, :cond_b

    .line 293
    .line 294
    iget v15, v3, Le1/H;->l:F

    .line 295
    .line 296
    cmpl-float v15, v15, v2

    .line 297
    .line 298
    if-nez v15, :cond_b

    .line 299
    .line 300
    iget v15, v3, Le1/H;->m:I

    .line 301
    .line 302
    if-ne v15, v4, :cond_b

    .line 303
    .line 304
    iget v15, v3, Le1/H;->n:I

    .line 305
    .line 306
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 307
    .line 308
    .line 309
    move-result-object v15

    .line 310
    move/from16 v27, v4

    .line 311
    .line 312
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 313
    .line 314
    .line 315
    move-result-object v4

    .line 316
    invoke-virtual {v15, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 317
    .line 318
    .line 319
    move-result v4

    .line 320
    if-eqz v4, :cond_11

    .line 321
    .line 322
    iget v4, v3, Le1/H;->o:F

    .line 323
    .line 324
    cmpl-float v4, v4, v7

    .line 325
    .line 326
    if-nez v4, :cond_11

    .line 327
    .line 328
    iget v4, v3, Le1/H;->p:I

    .line 329
    .line 330
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 331
    .line 332
    .line 333
    move-result-object v4

    .line 334
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 335
    .line 336
    .line 337
    move-result-object v15

    .line 338
    invoke-virtual {v4, v15}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 339
    .line 340
    .line 341
    move-result v4

    .line 342
    if-eqz v4, :cond_11

    .line 343
    .line 344
    iget v4, v3, Le1/H;->q:F

    .line 345
    .line 346
    cmpl-float v4, v4, v9

    .line 347
    .line 348
    if-nez v4, :cond_11

    .line 349
    .line 350
    iget v4, v3, Le1/H;->r:F

    .line 351
    .line 352
    cmpl-float v4, v4, v5

    .line 353
    .line 354
    if-nez v4, :cond_11

    .line 355
    .line 356
    iget v4, v3, Le1/H;->s:I

    .line 357
    .line 358
    iget v15, v12, Le1/d;->a:I

    .line 359
    .line 360
    if-ne v4, v15, :cond_11

    .line 361
    .line 362
    iget v4, v3, Le1/H;->t:I

    .line 363
    .line 364
    iget v15, v12, Le1/d;->b:I

    .line 365
    .line 366
    if-ne v4, v15, :cond_11

    .line 367
    .line 368
    iget v4, v3, Le1/H;->u:I

    .line 369
    .line 370
    if-ne v4, v14, :cond_11

    .line 371
    .line 372
    iget v4, v3, Le1/H;->w:I

    .line 373
    .line 374
    iget v15, v12, Le1/d;->d:I

    .line 375
    .line 376
    if-ne v4, v15, :cond_11

    .line 377
    .line 378
    iget v4, v3, Le1/H;->v:I

    .line 379
    .line 380
    iget v15, v12, Le1/d;->e:I

    .line 381
    .line 382
    if-ne v4, v15, :cond_11

    .line 383
    .line 384
    invoke-virtual {v1}, Landroid/graphics/Paint;->getTypeface()Landroid/graphics/Typeface;

    .line 385
    .line 386
    .line 387
    move-result-object v4

    .line 388
    iget-object v15, v12, Le1/d;->f:Landroid/graphics/Typeface;

    .line 389
    .line 390
    invoke-static {v4, v15}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 391
    .line 392
    .line 393
    move-result v4

    .line 394
    if-eqz v4, :cond_11

    .line 395
    .line 396
    iget v4, v3, Le1/H;->x:F

    .line 397
    .line 398
    cmpl-float v4, v4, v11

    .line 399
    .line 400
    if-nez v4, :cond_11

    .line 401
    .line 402
    iget v4, v3, Le1/H;->y:F

    .line 403
    .line 404
    cmpl-float v4, v4, v26

    .line 405
    .line 406
    if-nez v4, :cond_11

    .line 407
    .line 408
    iget v4, v3, Le1/H;->z:F

    .line 409
    .line 410
    cmpl-float v4, v4, v25

    .line 411
    .line 412
    if-nez v4, :cond_11

    .line 413
    .line 414
    iget v4, v3, Le1/H;->A:I

    .line 415
    .line 416
    move/from16 v15, v37

    .line 417
    .line 418
    if-ne v4, v15, :cond_10

    .line 419
    .line 420
    iget v4, v3, Le1/H;->B:I

    .line 421
    .line 422
    move-object/from16 v28, v1

    .line 423
    .line 424
    move/from16 v1, v36

    .line 425
    .line 426
    if-ne v4, v1, :cond_f

    .line 427
    .line 428
    iget v4, v3, Le1/H;->C:I

    .line 429
    .line 430
    move/from16 v36, v1

    .line 431
    .line 432
    move/from16 v1, v35

    .line 433
    .line 434
    if-ne v4, v1, :cond_e

    .line 435
    .line 436
    iget v4, v3, Le1/H;->D:I

    .line 437
    .line 438
    move/from16 v35, v1

    .line 439
    .line 440
    move/from16 v1, v34

    .line 441
    .line 442
    if-ne v4, v1, :cond_d

    .line 443
    .line 444
    move-object/from16 v4, p1

    .line 445
    .line 446
    move/from16 v34, v1

    .line 447
    .line 448
    move/from16 v37, v15

    .line 449
    .line 450
    move/from16 v1, v33

    .line 451
    .line 452
    invoke-virtual {v3, v4, v1}, Le1/H;->a(Landroid/graphics/Canvas;Z)V

    .line 453
    .line 454
    .line 455
    move-object v0, v4

    .line 456
    move/from16 v33, v11

    .line 457
    .line 458
    goto/16 :goto_4

    .line 459
    .line 460
    :cond_d
    move-object/from16 v4, p1

    .line 461
    .line 462
    move/from16 v34, v1

    .line 463
    .line 464
    :goto_8
    move/from16 v37, v15

    .line 465
    .line 466
    move-object/from16 v15, v28

    .line 467
    .line 468
    :goto_9
    move/from16 v1, v33

    .line 469
    .line 470
    goto :goto_b

    .line 471
    :cond_e
    move-object/from16 v4, p1

    .line 472
    .line 473
    move/from16 v35, v1

    .line 474
    .line 475
    goto :goto_8

    .line 476
    :cond_f
    move-object/from16 v4, p1

    .line 477
    .line 478
    move/from16 v36, v1

    .line 479
    .line 480
    goto :goto_8

    .line 481
    :cond_10
    move-object/from16 v4, p1

    .line 482
    .line 483
    move/from16 v37, v15

    .line 484
    .line 485
    :goto_a
    move-object v15, v1

    .line 486
    goto :goto_9

    .line 487
    :cond_11
    move-object/from16 v4, p1

    .line 488
    .line 489
    goto :goto_a

    .line 490
    :goto_b
    iput-object v10, v3, Le1/H;->i:Ljava/lang/CharSequence;

    .line 491
    .line 492
    iput-object v13, v3, Le1/H;->j:Landroid/text/Layout$Alignment;

    .line 493
    .line 494
    iput-object v0, v3, Le1/H;->k:Landroid/graphics/Bitmap;

    .line 495
    .line 496
    iput v2, v3, Le1/H;->l:F

    .line 497
    .line 498
    move/from16 v0, v27

    .line 499
    .line 500
    iput v0, v3, Le1/H;->m:I

    .line 501
    .line 502
    iput v6, v3, Le1/H;->n:I

    .line 503
    .line 504
    iput v7, v3, Le1/H;->o:F

    .line 505
    .line 506
    iput v8, v3, Le1/H;->p:I

    .line 507
    .line 508
    iput v9, v3, Le1/H;->q:F

    .line 509
    .line 510
    iput v5, v3, Le1/H;->r:F

    .line 511
    .line 512
    iget v0, v12, Le1/d;->a:I

    .line 513
    .line 514
    iput v0, v3, Le1/H;->s:I

    .line 515
    .line 516
    iget v0, v12, Le1/d;->b:I

    .line 517
    .line 518
    iput v0, v3, Le1/H;->t:I

    .line 519
    .line 520
    iput v14, v3, Le1/H;->u:I

    .line 521
    .line 522
    iget v0, v12, Le1/d;->d:I

    .line 523
    .line 524
    iput v0, v3, Le1/H;->w:I

    .line 525
    .line 526
    iget v0, v12, Le1/d;->e:I

    .line 527
    .line 528
    iput v0, v3, Le1/H;->v:I

    .line 529
    .line 530
    iget-object v0, v12, Le1/d;->f:Landroid/graphics/Typeface;

    .line 531
    .line 532
    invoke-virtual {v15, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 533
    .line 534
    .line 535
    iput v11, v3, Le1/H;->x:F

    .line 536
    .line 537
    move/from16 v0, v26

    .line 538
    .line 539
    iput v0, v3, Le1/H;->y:F

    .line 540
    .line 541
    move/from16 v0, v25

    .line 542
    .line 543
    iput v0, v3, Le1/H;->z:F

    .line 544
    .line 545
    move/from16 v0, v37

    .line 546
    .line 547
    iput v0, v3, Le1/H;->A:I

    .line 548
    .line 549
    move/from16 v2, v36

    .line 550
    .line 551
    iput v2, v3, Le1/H;->B:I

    .line 552
    .line 553
    move/from16 v8, v35

    .line 554
    .line 555
    iput v8, v3, Le1/H;->C:I

    .line 556
    .line 557
    move/from16 v5, v34

    .line 558
    .line 559
    iput v5, v3, Le1/H;->D:I

    .line 560
    .line 561
    if-eqz v1, :cond_28

    .line 562
    .line 563
    iget-object v6, v3, Le1/H;->i:Ljava/lang/CharSequence;

    .line 564
    .line 565
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 566
    .line 567
    .line 568
    iget-object v6, v3, Le1/H;->i:Ljava/lang/CharSequence;

    .line 569
    .line 570
    instance-of v7, v6, Landroid/text/SpannableStringBuilder;

    .line 571
    .line 572
    if-eqz v7, :cond_12

    .line 573
    .line 574
    check-cast v6, Landroid/text/SpannableStringBuilder;

    .line 575
    .line 576
    goto :goto_c

    .line 577
    :cond_12
    new-instance v6, Landroid/text/SpannableStringBuilder;

    .line 578
    .line 579
    iget-object v7, v3, Le1/H;->i:Ljava/lang/CharSequence;

    .line 580
    .line 581
    invoke-direct {v6, v7}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 582
    .line 583
    .line 584
    :goto_c
    iget v7, v3, Le1/H;->C:I

    .line 585
    .line 586
    iget v9, v3, Le1/H;->A:I

    .line 587
    .line 588
    sub-int/2addr v7, v9

    .line 589
    iget v9, v3, Le1/H;->D:I

    .line 590
    .line 591
    iget v10, v3, Le1/H;->B:I

    .line 592
    .line 593
    sub-int/2addr v9, v10

    .line 594
    iget v10, v3, Le1/H;->x:F

    .line 595
    .line 596
    invoke-virtual {v15, v10}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 597
    .line 598
    .line 599
    iget v10, v3, Le1/H;->x:F

    .line 600
    .line 601
    const/high16 v12, 0x3e000000    # 0.125f

    .line 602
    .line 603
    mul-float v10, v10, v12

    .line 604
    .line 605
    const/high16 v12, 0x3f000000    # 0.5f

    .line 606
    .line 607
    add-float/2addr v10, v12

    .line 608
    float-to-int v10, v10

    .line 609
    const/4 v12, 0x2

    .line 610
    mul-int/lit8 v13, v10, 0x2

    .line 611
    .line 612
    sub-int v12, v7, v13

    .line 613
    .line 614
    iget v14, v3, Le1/H;->q:F

    .line 615
    .line 616
    const v19, -0x800001

    .line 617
    .line 618
    .line 619
    cmpl-float v25, v14, v19

    .line 620
    .line 621
    if-eqz v25, :cond_13

    .line 622
    .line 623
    int-to-float v12, v12

    .line 624
    mul-float v12, v12, v14

    .line 625
    .line 626
    float-to-int v12, v12

    .line 627
    :cond_13
    const-string v14, "SubtitlePainter"

    .line 628
    .line 629
    if-gtz v12, :cond_14

    .line 630
    .line 631
    const-string v6, "Skipped drawing subtitle cue (insufficient space)"

    .line 632
    .line 633
    invoke-static {v14, v6}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V

    .line 634
    .line 635
    .line 636
    move/from16 v37, v0

    .line 637
    .line 638
    move/from16 v38, v1

    .line 639
    .line 640
    move/from16 v36, v2

    .line 641
    .line 642
    move/from16 v34, v5

    .line 643
    .line 644
    move/from16 v35, v8

    .line 645
    .line 646
    move/from16 v33, v11

    .line 647
    .line 648
    :goto_d
    const/4 v7, 0x0

    .line 649
    const/4 v11, 0x0

    .line 650
    goto/16 :goto_19

    .line 651
    .line 652
    :cond_14
    move/from16 v37, v0

    .line 653
    .line 654
    iget v0, v3, Le1/H;->y:F

    .line 655
    .line 656
    move/from16 v36, v2

    .line 657
    .line 658
    const/16 v17, 0x0

    .line 659
    .line 660
    cmpl-float v0, v0, v17

    .line 661
    .line 662
    if-lez v0, :cond_15

    .line 663
    .line 664
    new-instance v0, Landroid/text/style/AbsoluteSizeSpan;

    .line 665
    .line 666
    iget v2, v3, Le1/H;->y:F

    .line 667
    .line 668
    float-to-int v2, v2

    .line 669
    invoke-direct {v0, v2}, Landroid/text/style/AbsoluteSizeSpan;-><init>(I)V

    .line 670
    .line 671
    .line 672
    invoke-virtual {v6}, Landroid/text/SpannableStringBuilder;->length()I

    .line 673
    .line 674
    .line 675
    move-result v2

    .line 676
    move/from16 v34, v5

    .line 677
    .line 678
    move/from16 v35, v8

    .line 679
    .line 680
    const/4 v5, 0x0

    .line 681
    const/high16 v8, 0xff0000

    .line 682
    .line 683
    invoke-virtual {v6, v0, v5, v2, v8}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 684
    .line 685
    .line 686
    goto :goto_e

    .line 687
    :cond_15
    move/from16 v34, v5

    .line 688
    .line 689
    move/from16 v35, v8

    .line 690
    .line 691
    const/4 v5, 0x0

    .line 692
    :goto_e
    new-instance v0, Landroid/text/SpannableStringBuilder;

    .line 693
    .line 694
    invoke-direct {v0, v6}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 695
    .line 696
    .line 697
    iget v2, v3, Le1/H;->w:I

    .line 698
    .line 699
    const/4 v8, 0x1

    .line 700
    if-ne v2, v8, :cond_16

    .line 701
    .line 702
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    .line 703
    .line 704
    .line 705
    move-result v2

    .line 706
    const-class v8, Landroid/text/style/ForegroundColorSpan;

    .line 707
    .line 708
    invoke-virtual {v0, v5, v2, v8}, Landroid/text/SpannableStringBuilder;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    .line 709
    .line 710
    .line 711
    move-result-object v2

    .line 712
    check-cast v2, [Landroid/text/style/ForegroundColorSpan;

    .line 713
    .line 714
    array-length v5, v2

    .line 715
    const/4 v8, 0x0

    .line 716
    :goto_f
    if-ge v8, v5, :cond_16

    .line 717
    .line 718
    move/from16 v26, v5

    .line 719
    .line 720
    aget-object v5, v2, v8

    .line 721
    .line 722
    invoke-virtual {v0, v5}, Landroid/text/SpannableStringBuilder;->removeSpan(Ljava/lang/Object;)V

    .line 723
    .line 724
    .line 725
    const/4 v5, 0x1

    .line 726
    add-int/2addr v8, v5

    .line 727
    move/from16 v5, v26

    .line 728
    .line 729
    goto :goto_f

    .line 730
    :cond_16
    iget v2, v3, Le1/H;->t:I

    .line 731
    .line 732
    invoke-static {v2}, Landroid/graphics/Color;->alpha(I)I

    .line 733
    .line 734
    .line 735
    move-result v2

    .line 736
    if-lez v2, :cond_19

    .line 737
    .line 738
    iget v2, v3, Le1/H;->w:I

    .line 739
    .line 740
    if-eqz v2, :cond_17

    .line 741
    .line 742
    const/4 v5, 0x2

    .line 743
    if-ne v2, v5, :cond_18

    .line 744
    .line 745
    :cond_17
    move/from16 v33, v11

    .line 746
    .line 747
    const/4 v8, 0x0

    .line 748
    const/high16 v11, 0xff0000

    .line 749
    .line 750
    goto :goto_10

    .line 751
    :cond_18
    new-instance v2, Landroid/text/style/BackgroundColorSpan;

    .line 752
    .line 753
    iget v5, v3, Le1/H;->t:I

    .line 754
    .line 755
    invoke-direct {v2, v5}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    .line 756
    .line 757
    .line 758
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    .line 759
    .line 760
    .line 761
    move-result v5

    .line 762
    move/from16 v33, v11

    .line 763
    .line 764
    const/4 v8, 0x0

    .line 765
    const/high16 v11, 0xff0000

    .line 766
    .line 767
    invoke-virtual {v0, v2, v8, v5, v11}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 768
    .line 769
    .line 770
    goto :goto_11

    .line 771
    :goto_10
    new-instance v2, Landroid/text/style/BackgroundColorSpan;

    .line 772
    .line 773
    iget v5, v3, Le1/H;->t:I

    .line 774
    .line 775
    invoke-direct {v2, v5}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    .line 776
    .line 777
    .line 778
    invoke-virtual {v6}, Landroid/text/SpannableStringBuilder;->length()I

    .line 779
    .line 780
    .line 781
    move-result v5

    .line 782
    invoke-virtual {v6, v2, v8, v5, v11}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 783
    .line 784
    .line 785
    goto :goto_11

    .line 786
    :cond_19
    move/from16 v33, v11

    .line 787
    .line 788
    :goto_11
    iget-object v2, v3, Le1/H;->j:Landroid/text/Layout$Alignment;

    .line 789
    .line 790
    if-nez v2, :cond_1a

    .line 791
    .line 792
    sget-object v2, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    .line 793
    .line 794
    :cond_1a
    new-instance v5, Landroid/text/StaticLayout;

    .line 795
    .line 796
    iget v8, v3, Le1/H;->e:F

    .line 797
    .line 798
    const/16 v32, 0x1

    .line 799
    .line 800
    iget v11, v3, Le1/H;->d:F

    .line 801
    .line 802
    move-object/from16 v25, v5

    .line 803
    .line 804
    move-object/from16 v26, v6

    .line 805
    .line 806
    move-object/from16 v27, v15

    .line 807
    .line 808
    move/from16 v28, v12

    .line 809
    .line 810
    move-object/from16 v29, v2

    .line 811
    .line 812
    move/from16 v30, v11

    .line 813
    .line 814
    move/from16 v31, v8

    .line 815
    .line 816
    invoke-direct/range {v25 .. v32}, Landroid/text/StaticLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)V

    .line 817
    .line 818
    .line 819
    iput-object v5, v3, Le1/H;->E:Landroid/text/StaticLayout;

    .line 820
    .line 821
    invoke-virtual {v5}, Landroid/text/Layout;->getHeight()I

    .line 822
    .line 823
    .line 824
    move-result v5

    .line 825
    iget-object v8, v3, Le1/H;->E:Landroid/text/StaticLayout;

    .line 826
    .line 827
    invoke-virtual {v8}, Landroid/text/StaticLayout;->getLineCount()I

    .line 828
    .line 829
    .line 830
    move-result v8

    .line 831
    move/from16 v38, v1

    .line 832
    .line 833
    const/4 v1, 0x0

    .line 834
    const/4 v11, 0x0

    .line 835
    :goto_12
    if-ge v11, v8, :cond_1b

    .line 836
    .line 837
    move/from16 v25, v8

    .line 838
    .line 839
    iget-object v8, v3, Le1/H;->E:Landroid/text/StaticLayout;

    .line 840
    .line 841
    invoke-virtual {v8, v11}, Landroid/text/Layout;->getLineWidth(I)F

    .line 842
    .line 843
    .line 844
    move-result v8

    .line 845
    move/from16 v26, v5

    .line 846
    .line 847
    float-to-double v4, v8

    .line 848
    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    .line 849
    .line 850
    .line 851
    move-result-wide v4

    .line 852
    double-to-int v4, v4

    .line 853
    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    .line 854
    .line 855
    .line 856
    move-result v1

    .line 857
    const/4 v4, 0x1

    .line 858
    add-int/2addr v11, v4

    .line 859
    move-object/from16 v4, p1

    .line 860
    .line 861
    move/from16 v8, v25

    .line 862
    .line 863
    move/from16 v5, v26

    .line 864
    .line 865
    goto :goto_12

    .line 866
    :cond_1b
    move/from16 v26, v5

    .line 867
    .line 868
    iget v4, v3, Le1/H;->q:F

    .line 869
    .line 870
    const v5, -0x800001

    .line 871
    .line 872
    .line 873
    cmpl-float v4, v4, v5

    .line 874
    .line 875
    if-eqz v4, :cond_1c

    .line 876
    .line 877
    if-ge v1, v12, :cond_1c

    .line 878
    .line 879
    goto :goto_13

    .line 880
    :cond_1c
    move v12, v1

    .line 881
    :goto_13
    add-int/2addr v12, v13

    .line 882
    iget v1, v3, Le1/H;->o:F

    .line 883
    .line 884
    cmpl-float v4, v1, v5

    .line 885
    .line 886
    if-eqz v4, :cond_1f

    .line 887
    .line 888
    int-to-float v4, v7

    .line 889
    mul-float v4, v4, v1

    .line 890
    .line 891
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    .line 892
    .line 893
    .line 894
    move-result v1

    .line 895
    iget v4, v3, Le1/H;->A:I

    .line 896
    .line 897
    add-int/2addr v1, v4

    .line 898
    iget v5, v3, Le1/H;->p:I

    .line 899
    .line 900
    const/4 v7, 0x1

    .line 901
    if-eq v5, v7, :cond_1e

    .line 902
    .line 903
    const/4 v8, 0x2

    .line 904
    if-eq v5, v8, :cond_1d

    .line 905
    .line 906
    goto :goto_14

    .line 907
    :cond_1d
    sub-int/2addr v1, v12

    .line 908
    goto :goto_14

    .line 909
    :cond_1e
    const/4 v8, 0x2

    .line 910
    mul-int/lit8 v1, v1, 0x2

    .line 911
    .line 912
    sub-int/2addr v1, v12

    .line 913
    div-int/2addr v1, v8

    .line 914
    :goto_14
    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    .line 915
    .line 916
    .line 917
    move-result v1

    .line 918
    add-int/2addr v12, v1

    .line 919
    iget v4, v3, Le1/H;->C:I

    .line 920
    .line 921
    invoke-static {v12, v4}, Ljava/lang/Math;->min(II)I

    .line 922
    .line 923
    .line 924
    move-result v4

    .line 925
    goto :goto_15

    .line 926
    :cond_1f
    const/4 v8, 0x2

    .line 927
    sub-int/2addr v7, v12

    .line 928
    div-int/2addr v7, v8

    .line 929
    iget v1, v3, Le1/H;->A:I

    .line 930
    .line 931
    add-int/2addr v1, v7

    .line 932
    add-int v4, v1, v12

    .line 933
    .line 934
    :goto_15
    sub-int/2addr v4, v1

    .line 935
    if-gtz v4, :cond_20

    .line 936
    .line 937
    const-string v0, "Skipped drawing subtitle cue (invalid horizontal positioning)"

    .line 938
    .line 939
    invoke-static {v14, v0}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V

    .line 940
    .line 941
    .line 942
    goto/16 :goto_d

    .line 943
    .line 944
    :cond_20
    iget v5, v3, Le1/H;->l:F

    .line 945
    .line 946
    const v7, -0x800001

    .line 947
    .line 948
    .line 949
    cmpl-float v7, v5, v7

    .line 950
    .line 951
    if-eqz v7, :cond_26

    .line 952
    .line 953
    iget v7, v3, Le1/H;->m:I

    .line 954
    .line 955
    if-nez v7, :cond_23

    .line 956
    .line 957
    int-to-float v7, v9

    .line 958
    mul-float v7, v7, v5

    .line 959
    .line 960
    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    .line 961
    .line 962
    .line 963
    move-result v5

    .line 964
    iget v7, v3, Le1/H;->B:I

    .line 965
    .line 966
    add-int/2addr v5, v7

    .line 967
    iget v7, v3, Le1/H;->n:I

    .line 968
    .line 969
    const/4 v8, 0x2

    .line 970
    if-ne v7, v8, :cond_21

    .line 971
    .line 972
    sub-int v5, v5, v26

    .line 973
    .line 974
    goto :goto_16

    .line 975
    :cond_21
    const/4 v9, 0x1

    .line 976
    if-ne v7, v9, :cond_22

    .line 977
    .line 978
    mul-int/lit8 v5, v5, 0x2

    .line 979
    .line 980
    sub-int v5, v5, v26

    .line 981
    .line 982
    div-int/2addr v5, v8

    .line 983
    :cond_22
    :goto_16
    const/4 v7, 0x0

    .line 984
    const/4 v11, 0x0

    .line 985
    goto :goto_17

    .line 986
    :cond_23
    iget-object v5, v3, Le1/H;->E:Landroid/text/StaticLayout;

    .line 987
    .line 988
    const/4 v7, 0x0

    .line 989
    invoke-virtual {v5, v7}, Landroid/text/Layout;->getLineBottom(I)I

    .line 990
    .line 991
    .line 992
    move-result v5

    .line 993
    iget-object v8, v3, Le1/H;->E:Landroid/text/StaticLayout;

    .line 994
    .line 995
    invoke-virtual {v8, v7}, Landroid/text/StaticLayout;->getLineTop(I)I

    .line 996
    .line 997
    .line 998
    move-result v8

    .line 999
    sub-int/2addr v5, v8

    .line 1000
    iget v8, v3, Le1/H;->l:F

    .line 1001
    .line 1002
    const/4 v11, 0x0

    .line 1003
    cmpl-float v9, v8, v11

    .line 1004
    .line 1005
    if-ltz v9, :cond_24

    .line 1006
    .line 1007
    int-to-float v5, v5

    .line 1008
    mul-float v8, v8, v5

    .line 1009
    .line 1010
    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    .line 1011
    .line 1012
    .line 1013
    move-result v5

    .line 1014
    iget v8, v3, Le1/H;->B:I

    .line 1015
    .line 1016
    add-int/2addr v5, v8

    .line 1017
    goto :goto_17

    .line 1018
    :cond_24
    add-float v8, v8, v18

    .line 1019
    .line 1020
    int-to-float v5, v5

    .line 1021
    mul-float v8, v8, v5

    .line 1022
    .line 1023
    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    .line 1024
    .line 1025
    .line 1026
    move-result v5

    .line 1027
    iget v8, v3, Le1/H;->D:I

    .line 1028
    .line 1029
    add-int/2addr v5, v8

    .line 1030
    sub-int v5, v5, v26

    .line 1031
    .line 1032
    :goto_17
    add-int v8, v5, v26

    .line 1033
    .line 1034
    iget v9, v3, Le1/H;->D:I

    .line 1035
    .line 1036
    if-le v8, v9, :cond_25

    .line 1037
    .line 1038
    sub-int v5, v9, v26

    .line 1039
    .line 1040
    goto :goto_18

    .line 1041
    :cond_25
    iget v8, v3, Le1/H;->B:I

    .line 1042
    .line 1043
    if-ge v5, v8, :cond_27

    .line 1044
    .line 1045
    move v5, v8

    .line 1046
    goto :goto_18

    .line 1047
    :cond_26
    const/4 v7, 0x0

    .line 1048
    const/4 v11, 0x0

    .line 1049
    iget v5, v3, Le1/H;->D:I

    .line 1050
    .line 1051
    sub-int v5, v5, v26

    .line 1052
    .line 1053
    int-to-float v8, v9

    .line 1054
    iget v9, v3, Le1/H;->z:F

    .line 1055
    .line 1056
    mul-float v8, v8, v9

    .line 1057
    .line 1058
    float-to-int v8, v8

    .line 1059
    sub-int/2addr v5, v8

    .line 1060
    :cond_27
    :goto_18
    new-instance v8, Landroid/text/StaticLayout;

    .line 1061
    .line 1062
    iget v9, v3, Le1/H;->e:F

    .line 1063
    .line 1064
    const/16 v32, 0x1

    .line 1065
    .line 1066
    iget v12, v3, Le1/H;->d:F

    .line 1067
    .line 1068
    move-object/from16 v25, v8

    .line 1069
    .line 1070
    move-object/from16 v26, v6

    .line 1071
    .line 1072
    move-object/from16 v27, v15

    .line 1073
    .line 1074
    move/from16 v28, v4

    .line 1075
    .line 1076
    move-object/from16 v29, v2

    .line 1077
    .line 1078
    move/from16 v30, v12

    .line 1079
    .line 1080
    move/from16 v31, v9

    .line 1081
    .line 1082
    invoke-direct/range {v25 .. v32}, Landroid/text/StaticLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)V

    .line 1083
    .line 1084
    .line 1085
    iput-object v8, v3, Le1/H;->E:Landroid/text/StaticLayout;

    .line 1086
    .line 1087
    new-instance v6, Landroid/text/StaticLayout;

    .line 1088
    .line 1089
    iget v8, v3, Le1/H;->e:F

    .line 1090
    .line 1091
    iget v9, v3, Le1/H;->d:F

    .line 1092
    .line 1093
    move-object/from16 v25, v6

    .line 1094
    .line 1095
    move-object/from16 v26, v0

    .line 1096
    .line 1097
    move/from16 v30, v9

    .line 1098
    .line 1099
    move/from16 v31, v8

    .line 1100
    .line 1101
    invoke-direct/range {v25 .. v32}, Landroid/text/StaticLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)V

    .line 1102
    .line 1103
    .line 1104
    iput-object v6, v3, Le1/H;->F:Landroid/text/StaticLayout;

    .line 1105
    .line 1106
    iput v1, v3, Le1/H;->G:I

    .line 1107
    .line 1108
    iput v5, v3, Le1/H;->H:I

    .line 1109
    .line 1110
    iput v10, v3, Le1/H;->I:I

    .line 1111
    .line 1112
    :goto_19
    move-object/from16 v0, p1

    .line 1113
    .line 1114
    move/from16 v1, v38

    .line 1115
    .line 1116
    const/4 v4, 0x2

    .line 1117
    goto/16 :goto_1f

    .line 1118
    .line 1119
    :cond_28
    move/from16 v37, v0

    .line 1120
    .line 1121
    move/from16 v38, v1

    .line 1122
    .line 1123
    move/from16 v36, v2

    .line 1124
    .line 1125
    move/from16 v34, v5

    .line 1126
    .line 1127
    move/from16 v35, v8

    .line 1128
    .line 1129
    move/from16 v33, v11

    .line 1130
    .line 1131
    const/4 v7, 0x0

    .line 1132
    const/4 v11, 0x0

    .line 1133
    iget-object v0, v3, Le1/H;->k:Landroid/graphics/Bitmap;

    .line 1134
    .line 1135
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1136
    .line 1137
    .line 1138
    iget-object v0, v3, Le1/H;->k:Landroid/graphics/Bitmap;

    .line 1139
    .line 1140
    iget v1, v3, Le1/H;->C:I

    .line 1141
    .line 1142
    iget v2, v3, Le1/H;->A:I

    .line 1143
    .line 1144
    sub-int/2addr v1, v2

    .line 1145
    iget v4, v3, Le1/H;->D:I

    .line 1146
    .line 1147
    iget v5, v3, Le1/H;->B:I

    .line 1148
    .line 1149
    sub-int/2addr v4, v5

    .line 1150
    int-to-float v2, v2

    .line 1151
    int-to-float v1, v1

    .line 1152
    iget v6, v3, Le1/H;->o:F

    .line 1153
    .line 1154
    mul-float v6, v6, v1

    .line 1155
    .line 1156
    add-float/2addr v6, v2

    .line 1157
    int-to-float v2, v5

    .line 1158
    int-to-float v4, v4

    .line 1159
    iget v5, v3, Le1/H;->l:F

    .line 1160
    .line 1161
    mul-float v5, v5, v4

    .line 1162
    .line 1163
    add-float/2addr v5, v2

    .line 1164
    iget v2, v3, Le1/H;->q:F

    .line 1165
    .line 1166
    mul-float v1, v1, v2

    .line 1167
    .line 1168
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    .line 1169
    .line 1170
    .line 1171
    move-result v1

    .line 1172
    iget v2, v3, Le1/H;->r:F

    .line 1173
    .line 1174
    const v8, -0x800001

    .line 1175
    .line 1176
    .line 1177
    cmpl-float v8, v2, v8

    .line 1178
    .line 1179
    if-eqz v8, :cond_29

    .line 1180
    .line 1181
    mul-float v4, v4, v2

    .line 1182
    .line 1183
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    .line 1184
    .line 1185
    .line 1186
    move-result v0

    .line 1187
    goto :goto_1a

    .line 1188
    :cond_29
    int-to-float v2, v1

    .line 1189
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    .line 1190
    .line 1191
    .line 1192
    move-result v4

    .line 1193
    int-to-float v4, v4

    .line 1194
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    .line 1195
    .line 1196
    .line 1197
    move-result v0

    .line 1198
    int-to-float v0, v0

    .line 1199
    div-float/2addr v4, v0

    .line 1200
    mul-float v4, v4, v2

    .line 1201
    .line 1202
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    .line 1203
    .line 1204
    .line 1205
    move-result v0

    .line 1206
    :goto_1a
    iget v2, v3, Le1/H;->p:I

    .line 1207
    .line 1208
    const/4 v4, 0x2

    .line 1209
    if-ne v2, v4, :cond_2a

    .line 1210
    .line 1211
    int-to-float v2, v1

    .line 1212
    :goto_1b
    sub-float/2addr v6, v2

    .line 1213
    goto :goto_1c

    .line 1214
    :cond_2a
    const/4 v8, 0x1

    .line 1215
    if-ne v2, v8, :cond_2b

    .line 1216
    .line 1217
    div-int/lit8 v2, v1, 0x2

    .line 1218
    .line 1219
    int-to-float v2, v2

    .line 1220
    goto :goto_1b

    .line 1221
    :cond_2b
    :goto_1c
    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    .line 1222
    .line 1223
    .line 1224
    move-result v2

    .line 1225
    iget v6, v3, Le1/H;->n:I

    .line 1226
    .line 1227
    if-ne v6, v4, :cond_2c

    .line 1228
    .line 1229
    int-to-float v6, v0

    .line 1230
    :goto_1d
    sub-float/2addr v5, v6

    .line 1231
    goto :goto_1e

    .line 1232
    :cond_2c
    const/4 v8, 0x1

    .line 1233
    if-ne v6, v8, :cond_2d

    .line 1234
    .line 1235
    div-int/lit8 v6, v0, 0x2

    .line 1236
    .line 1237
    int-to-float v6, v6

    .line 1238
    goto :goto_1d

    .line 1239
    :cond_2d
    :goto_1e
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    .line 1240
    .line 1241
    .line 1242
    move-result v5

    .line 1243
    new-instance v6, Landroid/graphics/Rect;

    .line 1244
    .line 1245
    add-int/2addr v1, v2

    .line 1246
    add-int/2addr v0, v5

    .line 1247
    invoke-direct {v6, v2, v5, v1, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1248
    .line 1249
    .line 1250
    iput-object v6, v3, Le1/H;->J:Landroid/graphics/Rect;

    .line 1251
    .line 1252
    move-object/from16 v0, p1

    .line 1253
    .line 1254
    move/from16 v1, v38

    .line 1255
    .line 1256
    :goto_1f
    invoke-virtual {v3, v0, v1}, Le1/H;->a(Landroid/graphics/Canvas;Z)V

    .line 1257
    .line 1258
    .line 1259
    const/4 v1, 0x1

    .line 1260
    :goto_20
    add-int/lit8 v15, v24, 0x1

    .line 1261
    .line 1262
    move-object v1, v0

    .line 1263
    move-object/from16 v4, v20

    .line 1264
    .line 1265
    move/from16 v5, v21

    .line 1266
    .line 1267
    move/from16 v10, v22

    .line 1268
    .line 1269
    move/from16 v14, v23

    .line 1270
    .line 1271
    move/from16 v11, v33

    .line 1272
    .line 1273
    move/from16 v9, v34

    .line 1274
    .line 1275
    move/from16 v8, v35

    .line 1276
    .line 1277
    move/from16 v7, v36

    .line 1278
    .line 1279
    move/from16 v6, v37

    .line 1280
    .line 1281
    const/4 v12, 0x0

    .line 1282
    const/4 v13, 0x0

    .line 1283
    move-object/from16 v0, p0

    .line 1284
    .line 1285
    goto/16 :goto_0

    .line 1286
    .line 1287
    :cond_2e
    :goto_21
    return-void
.end method
