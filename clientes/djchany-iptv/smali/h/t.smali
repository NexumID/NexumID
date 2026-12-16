.class public final Lh/t;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LE/u;
.implements Ln/j0;
.implements Lm/y;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Lh/D;


# direct methods
.method public synthetic constructor <init>(Lh/D;I)V
    .locals 0

    .line 1
    iput p2, p0, Lh/t;->g:I

    iput-object p1, p0, Lh/t;->h:Lh/D;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;LE/v0;)LE/v0;
    .locals 18

    .line 1
    move-object/from16 v1, p1

    .line 2
    .line 3
    move-object/from16 v2, p2

    .line 4
    .line 5
    const/4 v3, 0x1

    .line 6
    iget-object v5, v2, LE/v0;->a:LE/u0;

    .line 7
    .line 8
    invoke-virtual {v5}, LE/u0;->g()Lx/c;

    .line 9
    .line 10
    .line 11
    move-result-object v6

    .line 12
    iget v6, v6, Lx/c;->b:I

    .line 13
    .line 14
    move-object/from16 v7, p0

    .line 15
    .line 16
    iget-object v8, v7, Lh/t;->h:Lh/D;

    .line 17
    .line 18
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 19
    .line 20
    .line 21
    invoke-virtual {v5}, LE/u0;->g()Lx/c;

    .line 22
    .line 23
    .line 24
    move-result-object v9

    .line 25
    iget v9, v9, Lx/c;->b:I

    .line 26
    .line 27
    iget-object v10, v8, Lh/D;->B:Landroidx/appcompat/widget/ActionBarContextView;

    .line 28
    .line 29
    const/16 v11, 0x1d

    .line 30
    .line 31
    if-eqz v10, :cond_12

    .line 32
    .line 33
    invoke-virtual {v10}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 34
    .line 35
    .line 36
    move-result-object v10

    .line 37
    instance-of v10, v10, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 38
    .line 39
    if-eqz v10, :cond_12

    .line 40
    .line 41
    iget-object v10, v8, Lh/D;->B:Landroidx/appcompat/widget/ActionBarContextView;

    .line 42
    .line 43
    invoke-virtual {v10}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 44
    .line 45
    .line 46
    move-result-object v10

    .line 47
    check-cast v10, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 48
    .line 49
    iget-object v13, v8, Lh/D;->B:Landroidx/appcompat/widget/ActionBarContextView;

    .line 50
    .line 51
    invoke-virtual {v13}, Landroid/view/View;->isShown()Z

    .line 52
    .line 53
    .line 54
    move-result v13

    .line 55
    if-eqz v13, :cond_10

    .line 56
    .line 57
    iget-object v13, v8, Lh/D;->i0:Landroid/graphics/Rect;

    .line 58
    .line 59
    if-nez v13, :cond_0

    .line 60
    .line 61
    new-instance v13, Landroid/graphics/Rect;

    .line 62
    .line 63
    invoke-direct {v13}, Landroid/graphics/Rect;-><init>()V

    .line 64
    .line 65
    .line 66
    iput-object v13, v8, Lh/D;->i0:Landroid/graphics/Rect;

    .line 67
    .line 68
    new-instance v13, Landroid/graphics/Rect;

    .line 69
    .line 70
    invoke-direct {v13}, Landroid/graphics/Rect;-><init>()V

    .line 71
    .line 72
    .line 73
    iput-object v13, v8, Lh/D;->j0:Landroid/graphics/Rect;

    .line 74
    .line 75
    :cond_0
    iget-object v13, v8, Lh/D;->i0:Landroid/graphics/Rect;

    .line 76
    .line 77
    iget-object v14, v8, Lh/D;->j0:Landroid/graphics/Rect;

    .line 78
    .line 79
    invoke-virtual {v5}, LE/u0;->g()Lx/c;

    .line 80
    .line 81
    .line 82
    move-result-object v15

    .line 83
    iget v15, v15, Lx/c;->a:I

    .line 84
    .line 85
    invoke-virtual {v5}, LE/u0;->g()Lx/c;

    .line 86
    .line 87
    .line 88
    move-result-object v12

    .line 89
    iget v12, v12, Lx/c;->b:I

    .line 90
    .line 91
    invoke-virtual {v5}, LE/u0;->g()Lx/c;

    .line 92
    .line 93
    .line 94
    move-result-object v4

    .line 95
    iget v4, v4, Lx/c;->c:I

    .line 96
    .line 97
    invoke-virtual {v5}, LE/u0;->g()Lx/c;

    .line 98
    .line 99
    .line 100
    move-result-object v0

    .line 101
    iget v0, v0, Lx/c;->d:I

    .line 102
    .line 103
    invoke-virtual {v13, v15, v12, v4, v0}, Landroid/graphics/Rect;->set(IIII)V

    .line 104
    .line 105
    .line 106
    iget-object v0, v8, Lh/D;->G:Landroid/view/ViewGroup;

    .line 107
    .line 108
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 109
    .line 110
    if-lt v4, v11, :cond_2

    .line 111
    .line 112
    sget-boolean v4, Ln/m1;->a:Z

    .line 113
    .line 114
    invoke-static {v0, v13, v14}, Ln/l1;->a(Landroid/view/View;Landroid/graphics/Rect;Landroid/graphics/Rect;)V

    .line 115
    .line 116
    .line 117
    :cond_1
    const/4 v7, 0x1

    .line 118
    goto :goto_2

    .line 119
    :cond_2
    sget-boolean v4, Ln/m1;->a:Z

    .line 120
    .line 121
    const-string v12, "ViewUtils"

    .line 122
    .line 123
    if-nez v4, :cond_3

    .line 124
    .line 125
    sput-boolean v3, Ln/m1;->a:Z

    .line 126
    .line 127
    :try_start_0
    const-class v4, Landroid/view/View;

    .line 128
    .line 129
    const-string v15, "computeFitSystemWindows"

    .line 130
    .line 131
    const/4 v11, 0x2

    .line 132
    new-array v3, v11, [Ljava/lang/Class;

    .line 133
    .line 134
    const-class v11, Landroid/graphics/Rect;

    .line 135
    .line 136
    const/16 v16, 0x0

    .line 137
    .line 138
    aput-object v11, v3, v16

    .line 139
    .line 140
    const/4 v7, 0x1

    .line 141
    aput-object v11, v3, v7

    .line 142
    .line 143
    invoke-virtual {v4, v15, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 144
    .line 145
    .line 146
    move-result-object v3

    .line 147
    sput-object v3, Ln/m1;->b:Ljava/lang/reflect/Method;

    .line 148
    .line 149
    invoke-virtual {v3}, Ljava/lang/reflect/AccessibleObject;->isAccessible()Z

    .line 150
    .line 151
    .line 152
    move-result v3

    .line 153
    if-nez v3, :cond_3

    .line 154
    .line 155
    sget-object v3, Ln/m1;->b:Ljava/lang/reflect/Method;

    .line 156
    .line 157
    invoke-virtual {v3, v7}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    .line 158
    .line 159
    .line 160
    goto :goto_0

    .line 161
    :catch_0
    const-string v3, "Could not find method computeFitSystemWindows. Oh well."

    .line 162
    .line 163
    invoke-static {v12, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    .line 165
    .line 166
    :cond_3
    :goto_0
    sget-object v3, Ln/m1;->b:Ljava/lang/reflect/Method;

    .line 167
    .line 168
    if-eqz v3, :cond_1

    .line 169
    .line 170
    const/4 v4, 0x2

    .line 171
    :try_start_1
    new-array v4, v4, [Ljava/lang/Object;

    .line 172
    .line 173
    const/4 v7, 0x0

    .line 174
    aput-object v13, v4, v7
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    .line 175
    .line 176
    const/4 v7, 0x1

    .line 177
    :try_start_2
    aput-object v14, v4, v7

    .line 178
    .line 179
    invoke-virtual {v3, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 180
    .line 181
    .line 182
    goto :goto_2

    .line 183
    :catch_1
    move-exception v0

    .line 184
    goto :goto_1

    .line 185
    :catch_2
    move-exception v0

    .line 186
    const/4 v7, 0x1

    .line 187
    :goto_1
    const-string v3, "Could not invoke computeFitSystemWindows"

    .line 188
    .line 189
    invoke-static {v12, v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 190
    .line 191
    .line 192
    :goto_2
    iget v0, v13, Landroid/graphics/Rect;->top:I

    .line 193
    .line 194
    iget v3, v13, Landroid/graphics/Rect;->left:I

    .line 195
    .line 196
    iget v4, v13, Landroid/graphics/Rect;->right:I

    .line 197
    .line 198
    iget-object v11, v8, Lh/D;->G:Landroid/view/ViewGroup;

    .line 199
    .line 200
    sget-object v12, LE/Y;->a:Ljava/util/WeakHashMap;

    .line 201
    .line 202
    sget v12, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 203
    .line 204
    const/16 v13, 0x17

    .line 205
    .line 206
    if-lt v12, v13, :cond_4

    .line 207
    .line 208
    invoke-static {v11}, LE/N;->a(Landroid/view/View;)LE/v0;

    .line 209
    .line 210
    .line 211
    move-result-object v11

    .line 212
    goto :goto_3

    .line 213
    :cond_4
    invoke-static {v11}, LE/M;->j(Landroid/view/View;)LE/v0;

    .line 214
    .line 215
    .line 216
    move-result-object v11

    .line 217
    :goto_3
    if-nez v11, :cond_5

    .line 218
    .line 219
    const/4 v12, 0x0

    .line 220
    goto :goto_4

    .line 221
    :cond_5
    iget-object v12, v11, LE/v0;->a:LE/u0;

    .line 222
    .line 223
    invoke-virtual {v12}, LE/u0;->g()Lx/c;

    .line 224
    .line 225
    .line 226
    move-result-object v12

    .line 227
    iget v12, v12, Lx/c;->a:I

    .line 228
    .line 229
    :goto_4
    if-nez v11, :cond_6

    .line 230
    .line 231
    const/4 v11, 0x0

    .line 232
    goto :goto_5

    .line 233
    :cond_6
    iget-object v11, v11, LE/v0;->a:LE/u0;

    .line 234
    .line 235
    invoke-virtual {v11}, LE/u0;->g()Lx/c;

    .line 236
    .line 237
    .line 238
    move-result-object v11

    .line 239
    iget v11, v11, Lx/c;->c:I

    .line 240
    .line 241
    :goto_5
    iget v13, v10, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 242
    .line 243
    if-ne v13, v0, :cond_8

    .line 244
    .line 245
    iget v13, v10, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 246
    .line 247
    if-ne v13, v3, :cond_8

    .line 248
    .line 249
    iget v13, v10, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 250
    .line 251
    if-eq v13, v4, :cond_7

    .line 252
    .line 253
    goto :goto_6

    .line 254
    :cond_7
    const/4 v3, 0x0

    .line 255
    goto :goto_7

    .line 256
    :cond_8
    :goto_6
    iput v0, v10, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 257
    .line 258
    iput v3, v10, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 259
    .line 260
    iput v4, v10, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 261
    .line 262
    const/4 v3, 0x1

    .line 263
    :goto_7
    iget-object v4, v8, Lh/D;->q:Landroid/content/Context;

    .line 264
    .line 265
    if-lez v0, :cond_9

    .line 266
    .line 267
    iget-object v0, v8, Lh/D;->I:Landroid/view/View;

    .line 268
    .line 269
    if-nez v0, :cond_9

    .line 270
    .line 271
    new-instance v0, Landroid/view/View;

    .line 272
    .line 273
    invoke-direct {v0, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 274
    .line 275
    .line 276
    iput-object v0, v8, Lh/D;->I:Landroid/view/View;

    .line 277
    .line 278
    const/16 v13, 0x8

    .line 279
    .line 280
    invoke-virtual {v0, v13}, Landroid/view/View;->setVisibility(I)V

    .line 281
    .line 282
    .line 283
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 284
    .line 285
    iget v14, v10, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 286
    .line 287
    const/16 v15, 0x33

    .line 288
    .line 289
    const/4 v7, -0x1

    .line 290
    invoke-direct {v0, v7, v14, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 291
    .line 292
    .line 293
    iput v12, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 294
    .line 295
    iput v11, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 296
    .line 297
    iget-object v11, v8, Lh/D;->G:Landroid/view/ViewGroup;

    .line 298
    .line 299
    iget-object v12, v8, Lh/D;->I:Landroid/view/View;

    .line 300
    .line 301
    invoke-virtual {v11, v12, v7, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 302
    .line 303
    .line 304
    goto :goto_8

    .line 305
    :cond_9
    const/16 v13, 0x8

    .line 306
    .line 307
    iget-object v0, v8, Lh/D;->I:Landroid/view/View;

    .line 308
    .line 309
    if-eqz v0, :cond_b

    .line 310
    .line 311
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 312
    .line 313
    .line 314
    move-result-object v0

    .line 315
    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 316
    .line 317
    iget v7, v0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    .line 318
    .line 319
    iget v14, v10, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 320
    .line 321
    if-ne v7, v14, :cond_a

    .line 322
    .line 323
    iget v7, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 324
    .line 325
    if-ne v7, v12, :cond_a

    .line 326
    .line 327
    iget v7, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 328
    .line 329
    if-eq v7, v11, :cond_b

    .line 330
    .line 331
    :cond_a
    iput v14, v0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    .line 332
    .line 333
    iput v12, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 334
    .line 335
    iput v11, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 336
    .line 337
    iget-object v7, v8, Lh/D;->I:Landroid/view/View;

    .line 338
    .line 339
    invoke-virtual {v7, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 340
    .line 341
    .line 342
    :cond_b
    :goto_8
    iget-object v0, v8, Lh/D;->I:Landroid/view/View;

    .line 343
    .line 344
    if-eqz v0, :cond_c

    .line 345
    .line 346
    const/16 v17, 0x1

    .line 347
    .line 348
    goto :goto_9

    .line 349
    :cond_c
    const/16 v17, 0x0

    .line 350
    .line 351
    :goto_9
    if-eqz v17, :cond_e

    .line 352
    .line 353
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    .line 354
    .line 355
    .line 356
    move-result v0

    .line 357
    if-eqz v0, :cond_e

    .line 358
    .line 359
    iget-object v0, v8, Lh/D;->I:Landroid/view/View;

    .line 360
    .line 361
    invoke-virtual {v0}, Landroid/view/View;->getWindowSystemUiVisibility()I

    .line 362
    .line 363
    .line 364
    move-result v7

    .line 365
    and-int/lit16 v7, v7, 0x2000

    .line 366
    .line 367
    if-eqz v7, :cond_d

    .line 368
    .line 369
    const v7, 0x7f060006

    .line 370
    .line 371
    .line 372
    invoke-static {v4, v7}, Lj/e;->j(Landroid/content/Context;I)I

    .line 373
    .line 374
    .line 375
    move-result v4

    .line 376
    goto :goto_a

    .line 377
    :cond_d
    const v7, 0x7f060005

    .line 378
    .line 379
    .line 380
    invoke-static {v4, v7}, Lj/e;->j(Landroid/content/Context;I)I

    .line 381
    .line 382
    .line 383
    move-result v4

    .line 384
    :goto_a
    invoke-virtual {v0, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 385
    .line 386
    .line 387
    :cond_e
    iget-boolean v0, v8, Lh/D;->N:Z

    .line 388
    .line 389
    if-nez v0, :cond_f

    .line 390
    .line 391
    if-eqz v17, :cond_f

    .line 392
    .line 393
    const/4 v9, 0x0

    .line 394
    :cond_f
    move/from16 v16, v17

    .line 395
    .line 396
    move/from16 v17, v3

    .line 397
    .line 398
    const/4 v3, 0x0

    .line 399
    goto :goto_b

    .line 400
    :cond_10
    const/16 v13, 0x8

    .line 401
    .line 402
    iget v0, v10, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 403
    .line 404
    const/4 v3, 0x0

    .line 405
    if-eqz v0, :cond_11

    .line 406
    .line 407
    iput v3, v10, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 408
    .line 409
    const/16 v16, 0x0

    .line 410
    .line 411
    const/16 v17, 0x1

    .line 412
    .line 413
    goto :goto_b

    .line 414
    :cond_11
    const/16 v16, 0x0

    .line 415
    .line 416
    const/16 v17, 0x0

    .line 417
    .line 418
    :goto_b
    if-eqz v17, :cond_13

    .line 419
    .line 420
    iget-object v0, v8, Lh/D;->B:Landroidx/appcompat/widget/ActionBarContextView;

    .line 421
    .line 422
    invoke-virtual {v0, v10}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 423
    .line 424
    .line 425
    goto :goto_c

    .line 426
    :cond_12
    const/4 v3, 0x0

    .line 427
    const/16 v13, 0x8

    .line 428
    .line 429
    const/16 v16, 0x0

    .line 430
    .line 431
    :cond_13
    :goto_c
    iget-object v0, v8, Lh/D;->I:Landroid/view/View;

    .line 432
    .line 433
    if-eqz v0, :cond_15

    .line 434
    .line 435
    if-eqz v16, :cond_14

    .line 436
    .line 437
    const/4 v4, 0x0

    .line 438
    goto :goto_d

    .line 439
    :cond_14
    const/16 v4, 0x8

    .line 440
    .line 441
    :goto_d
    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    .line 442
    .line 443
    .line 444
    :cond_15
    if-eq v6, v9, :cond_18

    .line 445
    .line 446
    invoke-virtual {v5}, LE/u0;->g()Lx/c;

    .line 447
    .line 448
    .line 449
    move-result-object v0

    .line 450
    iget v0, v0, Lx/c;->a:I

    .line 451
    .line 452
    invoke-virtual {v5}, LE/u0;->g()Lx/c;

    .line 453
    .line 454
    .line 455
    move-result-object v3

    .line 456
    iget v3, v3, Lx/c;->c:I

    .line 457
    .line 458
    invoke-virtual {v5}, LE/u0;->g()Lx/c;

    .line 459
    .line 460
    .line 461
    move-result-object v4

    .line 462
    iget v4, v4, Lx/c;->d:I

    .line 463
    .line 464
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 465
    .line 466
    const/16 v6, 0x1e

    .line 467
    .line 468
    if-lt v5, v6, :cond_16

    .line 469
    .line 470
    new-instance v5, LE/n0;

    .line 471
    .line 472
    invoke-direct {v5, v2}, LE/n0;-><init>(LE/v0;)V

    .line 473
    .line 474
    .line 475
    goto :goto_e

    .line 476
    :cond_16
    const/16 v6, 0x1d

    .line 477
    .line 478
    if-lt v5, v6, :cond_17

    .line 479
    .line 480
    new-instance v5, LE/m0;

    .line 481
    .line 482
    invoke-direct {v5, v2}, LE/m0;-><init>(LE/v0;)V

    .line 483
    .line 484
    .line 485
    goto :goto_e

    .line 486
    :cond_17
    new-instance v5, LE/k0;

    .line 487
    .line 488
    invoke-direct {v5, v2}, LE/k0;-><init>(LE/v0;)V

    .line 489
    .line 490
    .line 491
    :goto_e
    invoke-static {v0, v9, v3, v4}, Lx/c;->a(IIII)Lx/c;

    .line 492
    .line 493
    .line 494
    move-result-object v0

    .line 495
    invoke-virtual {v5, v0}, LE/o0;->d(Lx/c;)V

    .line 496
    .line 497
    .line 498
    invoke-virtual {v5}, LE/o0;->b()LE/v0;

    .line 499
    .line 500
    .line 501
    move-result-object v0

    .line 502
    goto :goto_f

    .line 503
    :cond_18
    move-object v0, v2

    .line 504
    :goto_f
    sget-object v2, LE/Y;->a:Ljava/util/WeakHashMap;

    .line 505
    .line 506
    invoke-virtual {v0}, LE/v0;->b()Landroid/view/WindowInsets;

    .line 507
    .line 508
    .line 509
    move-result-object v2

    .line 510
    if-eqz v2, :cond_19

    .line 511
    .line 512
    invoke-static {v1, v2}, LE/K;->b(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    .line 513
    .line 514
    .line 515
    move-result-object v3

    .line 516
    invoke-virtual {v3, v2}, Landroid/view/WindowInsets;->equals(Ljava/lang/Object;)Z

    .line 517
    .line 518
    .line 519
    move-result v2

    .line 520
    if-nez v2, :cond_19

    .line 521
    .line 522
    invoke-static {v3, v1}, LE/v0;->c(Landroid/view/WindowInsets;Landroid/view/View;)LE/v0;

    .line 523
    .line 524
    .line 525
    move-result-object v0

    .line 526
    :cond_19
    return-object v0
.end method

.method public c(Lm/n;Z)V
    .locals 9

    .line 1
    iget v0, p0, Lh/t;->g:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    invoke-virtual {p1}, Lm/n;->k()Lm/n;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    const/4 v1, 0x0

    .line 11
    const/4 v2, 0x1

    .line 12
    if-eq v0, p1, :cond_0

    .line 13
    .line 14
    const/4 v3, 0x1

    .line 15
    goto :goto_0

    .line 16
    :cond_0
    const/4 v3, 0x0

    .line 17
    :goto_0
    if-eqz v3, :cond_1

    .line 18
    .line 19
    move-object p1, v0

    .line 20
    :cond_1
    iget-object v4, p0, Lh/t;->h:Lh/D;

    .line 21
    .line 22
    iget-object v5, v4, Lh/D;->R:[Lh/C;

    .line 23
    .line 24
    if-eqz v5, :cond_2

    .line 25
    .line 26
    array-length v6, v5

    .line 27
    goto :goto_1

    .line 28
    :cond_2
    const/4 v6, 0x0

    .line 29
    :goto_1
    if-ge v1, v6, :cond_4

    .line 30
    .line 31
    aget-object v7, v5, v1

    .line 32
    .line 33
    if-eqz v7, :cond_3

    .line 34
    .line 35
    iget-object v8, v7, Lh/C;->h:Lm/n;

    .line 36
    .line 37
    if-ne v8, p1, :cond_3

    .line 38
    .line 39
    goto :goto_2

    .line 40
    :cond_3
    add-int/lit8 v1, v1, 0x1

    .line 41
    .line 42
    goto :goto_1

    .line 43
    :cond_4
    const/4 v7, 0x0

    .line 44
    :goto_2
    if-eqz v7, :cond_6

    .line 45
    .line 46
    if-eqz v3, :cond_5

    .line 47
    .line 48
    iget p1, v7, Lh/C;->a:I

    .line 49
    .line 50
    invoke-virtual {v4, p1, v7, v0}, Lh/D;->p(ILh/C;Lm/n;)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {v4, v7, v2}, Lh/D;->r(Lh/C;Z)V

    .line 54
    .line 55
    .line 56
    goto :goto_3

    .line 57
    :cond_5
    invoke-virtual {v4, v7, p2}, Lh/D;->r(Lh/C;Z)V

    .line 58
    .line 59
    .line 60
    :cond_6
    :goto_3
    return-void

    .line 61
    :pswitch_0
    iget-object p2, p0, Lh/t;->h:Lh/D;

    .line 62
    .line 63
    invoke-virtual {p2, p1}, Lh/D;->q(Lm/n;)V

    .line 64
    .line 65
    .line 66
    return-void

    .line 67
    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
    .end packed-switch
.end method

.method public l(Lm/n;)Z
    .locals 2

    .line 1
    iget v0, p0, Lh/t;->g:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    invoke-virtual {p1}, Lm/n;->k()Lm/n;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    if-ne p1, v0, :cond_0

    .line 11
    .line 12
    iget-object v0, p0, Lh/t;->h:Lh/D;

    .line 13
    .line 14
    iget-boolean v1, v0, Lh/D;->L:Z

    .line 15
    .line 16
    if-eqz v1, :cond_0

    .line 17
    .line 18
    iget-object v1, v0, Lh/D;->r:Landroid/view/Window;

    .line 19
    .line 20
    invoke-virtual {v1}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    if-eqz v1, :cond_0

    .line 25
    .line 26
    iget-boolean v0, v0, Lh/D;->W:Z

    .line 27
    .line 28
    if-nez v0, :cond_0

    .line 29
    .line 30
    const/16 v0, 0x6c

    .line 31
    .line 32
    invoke-interface {v1, v0, p1}, Landroid/view/Window$Callback;->onMenuOpened(ILandroid/view/Menu;)Z

    .line 33
    .line 34
    .line 35
    :cond_0
    const/4 p1, 0x1

    .line 36
    return p1

    .line 37
    :pswitch_0
    iget-object v0, p0, Lh/t;->h:Lh/D;

    .line 38
    .line 39
    iget-object v0, v0, Lh/D;->r:Landroid/view/Window;

    .line 40
    .line 41
    invoke-virtual {v0}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    if-eqz v0, :cond_1

    .line 46
    .line 47
    const/16 v1, 0x6c

    .line 48
    .line 49
    invoke-interface {v0, v1, p1}, Landroid/view/Window$Callback;->onMenuOpened(ILandroid/view/Menu;)Z

    .line 50
    .line 51
    .line 52
    :cond_1
    const/4 p1, 0x1

    .line 53
    return p1

    .line 54
    nop

    .line 55
    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
    .end packed-switch
.end method
