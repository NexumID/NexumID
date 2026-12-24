.class public Landroidx/media3/ui/PlayerView;
.super Landroid/widget/FrameLayout;
.source "SourceFile"


# static fields
.field public static final synthetic N:I


# instance fields
.field public A:Le1/A;

.field public B:Le1/q;

.field public C:I

.field public D:I

.field public E:Landroid/graphics/drawable/Drawable;

.field public F:I

.field public G:Z

.field public H:Ljava/lang/CharSequence;

.field public I:I

.field public J:Z

.field public K:Z

.field public L:Z

.field public M:Z

.field public final g:Le1/z;

.field public final h:Landroidx/media3/ui/AspectRatioFrameLayout;

.field public final i:Landroid/view/View;

.field public final j:Landroid/view/View;

.field public final k:Z

.field public final l:LE/d;

.field public final m:Landroid/widget/ImageView;

.field public final n:Landroid/widget/ImageView;

.field public final o:Landroidx/media3/ui/SubtitleView;

.field public final p:Landroid/view/View;

.field public final q:Landroid/widget/TextView;

.field public final r:Le1/r;

.field public final s:Landroid/widget/FrameLayout;

.field public final t:Landroid/widget/FrameLayout;

.field public final u:Landroid/os/Handler;

.field public final v:Ljava/lang/Class;

.field public final w:Ljava/lang/reflect/Method;

.field public final x:Ljava/lang/Object;

.field public y:LV/N;

.field public z:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 24

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v0, p1

    .line 4
    .line 5
    move-object/from16 v2, p2

    .line 6
    .line 7
    const/16 v3, 0x17

    .line 8
    .line 9
    const/4 v4, 0x1

    .line 10
    const/4 v5, 0x0

    .line 11
    invoke-direct {v1, v0, v2, v5}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 12
    .line 13
    .line 14
    new-instance v6, Le1/z;

    .line 15
    .line 16
    invoke-direct {v6, v1}, Le1/z;-><init>(Landroidx/media3/ui/PlayerView;)V

    .line 17
    .line 18
    .line 19
    iput-object v6, v1, Landroidx/media3/ui/PlayerView;->g:Le1/z;

    .line 20
    .line 21
    new-instance v7, Landroid/os/Handler;

    .line 22
    .line 23
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 24
    .line 25
    .line 26
    move-result-object v8

    .line 27
    invoke-direct {v7, v8}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 28
    .line 29
    .line 30
    iput-object v7, v1, Landroidx/media3/ui/PlayerView;->u:Landroid/os/Handler;

    .line 31
    .line 32
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->isInEditMode()Z

    .line 33
    .line 34
    .line 35
    move-result v7

    .line 36
    const/4 v8, 0x0

    .line 37
    if-eqz v7, :cond_1

    .line 38
    .line 39
    iput-object v8, v1, Landroidx/media3/ui/PlayerView;->h:Landroidx/media3/ui/AspectRatioFrameLayout;

    .line 40
    .line 41
    iput-object v8, v1, Landroidx/media3/ui/PlayerView;->i:Landroid/view/View;

    .line 42
    .line 43
    iput-object v8, v1, Landroidx/media3/ui/PlayerView;->j:Landroid/view/View;

    .line 44
    .line 45
    iput-boolean v5, v1, Landroidx/media3/ui/PlayerView;->k:Z

    .line 46
    .line 47
    iput-object v8, v1, Landroidx/media3/ui/PlayerView;->l:LE/d;

    .line 48
    .line 49
    iput-object v8, v1, Landroidx/media3/ui/PlayerView;->m:Landroid/widget/ImageView;

    .line 50
    .line 51
    iput-object v8, v1, Landroidx/media3/ui/PlayerView;->n:Landroid/widget/ImageView;

    .line 52
    .line 53
    iput-object v8, v1, Landroidx/media3/ui/PlayerView;->o:Landroidx/media3/ui/SubtitleView;

    .line 54
    .line 55
    iput-object v8, v1, Landroidx/media3/ui/PlayerView;->p:Landroid/view/View;

    .line 56
    .line 57
    iput-object v8, v1, Landroidx/media3/ui/PlayerView;->q:Landroid/widget/TextView;

    .line 58
    .line 59
    iput-object v8, v1, Landroidx/media3/ui/PlayerView;->r:Le1/r;

    .line 60
    .line 61
    iput-object v8, v1, Landroidx/media3/ui/PlayerView;->s:Landroid/widget/FrameLayout;

    .line 62
    .line 63
    iput-object v8, v1, Landroidx/media3/ui/PlayerView;->t:Landroid/widget/FrameLayout;

    .line 64
    .line 65
    iput-object v8, v1, Landroidx/media3/ui/PlayerView;->v:Ljava/lang/Class;

    .line 66
    .line 67
    iput-object v8, v1, Landroidx/media3/ui/PlayerView;->w:Ljava/lang/reflect/Method;

    .line 68
    .line 69
    iput-object v8, v1, Landroidx/media3/ui/PlayerView;->x:Ljava/lang/Object;

    .line 70
    .line 71
    new-instance v2, Landroid/widget/ImageView;

    .line 72
    .line 73
    invoke-direct {v2, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 74
    .line 75
    .line 76
    sget v4, LY/x;->a:I

    .line 77
    .line 78
    const v5, 0x7f080067

    .line 79
    .line 80
    .line 81
    if-lt v4, v3, :cond_0

    .line 82
    .line 83
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    .line 84
    .line 85
    .line 86
    move-result-object v3

    .line 87
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 88
    .line 89
    .line 90
    move-result-object v0

    .line 91
    invoke-virtual {v3, v5, v0}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    .line 92
    .line 93
    .line 94
    move-result-object v0

    .line 95
    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 96
    .line 97
    .line 98
    invoke-static {v3}, LF/b;->c(Landroid/content/res/Resources;)I

    .line 99
    .line 100
    .line 101
    move-result v0

    .line 102
    invoke-virtual {v2, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 103
    .line 104
    .line 105
    goto :goto_0

    .line 106
    :cond_0
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    .line 107
    .line 108
    .line 109
    move-result-object v3

    .line 110
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 111
    .line 112
    .line 113
    move-result-object v0

    .line 114
    invoke-virtual {v3, v5, v0}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    .line 115
    .line 116
    .line 117
    move-result-object v0

    .line 118
    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 119
    .line 120
    .line 121
    const v0, 0x7f060037

    .line 122
    .line 123
    .line 124
    invoke-virtual {v3, v0}, Landroid/content/res/Resources;->getColor(I)I

    .line 125
    .line 126
    .line 127
    move-result v0

    .line 128
    invoke-virtual {v2, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 129
    .line 130
    .line 131
    :goto_0
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 132
    .line 133
    .line 134
    goto/16 :goto_e

    .line 135
    .line 136
    :cond_1
    const/4 v9, 0x3

    .line 137
    const v10, 0x7f0d002e

    .line 138
    .line 139
    .line 140
    const/16 v11, 0x1388

    .line 141
    .line 142
    if-eqz v2, :cond_2

    .line 143
    .line 144
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 145
    .line 146
    .line 147
    move-result-object v12

    .line 148
    sget-object v13, Le1/D;->d:[I

    .line 149
    .line 150
    invoke-virtual {v12, v2, v13, v5, v5}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    .line 151
    .line 152
    .line 153
    move-result-object v12

    .line 154
    const/16 v13, 0x2a

    .line 155
    .line 156
    :try_start_0
    invoke-virtual {v12, v13}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 157
    .line 158
    .line 159
    move-result v14

    .line 160
    invoke-virtual {v12, v13, v5}, Landroid/content/res/TypedArray;->getColor(II)I

    .line 161
    .line 162
    .line 163
    move-result v13

    .line 164
    const/16 v15, 0x16

    .line 165
    .line 166
    invoke-virtual {v12, v15, v10}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 167
    .line 168
    .line 169
    move-result v10

    .line 170
    const/16 v15, 0x31

    .line 171
    .line 172
    invoke-virtual {v12, v15, v4}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 173
    .line 174
    .line 175
    move-result v15

    .line 176
    invoke-virtual {v12, v9, v4}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 177
    .line 178
    .line 179
    move-result v16

    .line 180
    const/16 v3, 0x9

    .line 181
    .line 182
    invoke-virtual {v12, v3, v5}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 183
    .line 184
    .line 185
    move-result v3

    .line 186
    const/16 v8, 0xf

    .line 187
    .line 188
    invoke-virtual {v12, v8, v5}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 189
    .line 190
    .line 191
    move-result v8

    .line 192
    const/16 v9, 0x32

    .line 193
    .line 194
    invoke-virtual {v12, v9, v4}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 195
    .line 196
    .line 197
    move-result v9

    .line 198
    const/16 v7, 0x2d

    .line 199
    .line 200
    invoke-virtual {v12, v7, v4}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 201
    .line 202
    .line 203
    move-result v7

    .line 204
    const/16 v4, 0x1c

    .line 205
    .line 206
    invoke-virtual {v12, v4, v5}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 207
    .line 208
    .line 209
    move-result v4

    .line 210
    const/16 v5, 0x26

    .line 211
    .line 212
    invoke-virtual {v12, v5, v11}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 213
    .line 214
    .line 215
    move-result v11

    .line 216
    const/16 v5, 0xe

    .line 217
    .line 218
    move/from16 v19, v3

    .line 219
    .line 220
    const/4 v3, 0x1

    .line 221
    invoke-virtual {v12, v5, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 222
    .line 223
    .line 224
    move-result v5

    .line 225
    move/from16 v20, v4

    .line 226
    .line 227
    const/4 v4, 0x4

    .line 228
    invoke-virtual {v12, v4, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 229
    .line 230
    .line 231
    move-result v21

    .line 232
    const/16 v3, 0x23

    .line 233
    .line 234
    const/4 v4, 0x0

    .line 235
    invoke-virtual {v12, v3, v4}, Landroid/content/res/TypedArray;->getInteger(II)I

    .line 236
    .line 237
    .line 238
    move-result v3

    .line 239
    iget-boolean v4, v1, Landroidx/media3/ui/PlayerView;->G:Z

    .line 240
    .line 241
    move/from16 v22, v3

    .line 242
    .line 243
    const/16 v3, 0x10

    .line 244
    .line 245
    invoke-virtual {v12, v3, v4}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 246
    .line 247
    .line 248
    move-result v3

    .line 249
    iput-boolean v3, v1, Landroidx/media3/ui/PlayerView;->G:Z

    .line 250
    .line 251
    const/16 v3, 0xd

    .line 252
    .line 253
    const/4 v4, 0x1

    .line 254
    invoke-virtual {v12, v3, v4}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 255
    .line 256
    .line 257
    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 258
    invoke-virtual {v12}, Landroid/content/res/TypedArray;->recycle()V

    .line 259
    .line 260
    .line 261
    move v12, v9

    .line 262
    move/from16 v4, v21

    .line 263
    .line 264
    move/from16 v9, v22

    .line 265
    .line 266
    move/from16 v21, v11

    .line 267
    .line 268
    move v11, v8

    .line 269
    move/from16 v8, v20

    .line 270
    .line 271
    move/from16 v20, v16

    .line 272
    .line 273
    move/from16 v16, v14

    .line 274
    .line 275
    move/from16 v23, v7

    .line 276
    .line 277
    move v7, v3

    .line 278
    move/from16 v3, v19

    .line 279
    .line 280
    move/from16 v19, v15

    .line 281
    .line 282
    move v15, v13

    .line 283
    move v13, v10

    .line 284
    move/from16 v10, v23

    .line 285
    .line 286
    goto :goto_1

    .line 287
    :catchall_0
    move-exception v0

    .line 288
    invoke-virtual {v12}, Landroid/content/res/TypedArray;->recycle()V

    .line 289
    .line 290
    .line 291
    throw v0

    .line 292
    :cond_2
    const/4 v3, 0x0

    .line 293
    const/4 v4, 0x1

    .line 294
    const/4 v5, 0x1

    .line 295
    const/4 v7, 0x1

    .line 296
    const/4 v8, 0x0

    .line 297
    const/4 v9, 0x0

    .line 298
    const/4 v10, 0x1

    .line 299
    const/4 v11, 0x0

    .line 300
    const/4 v12, 0x1

    .line 301
    const v13, 0x7f0d002e

    .line 302
    .line 303
    .line 304
    const/4 v15, 0x0

    .line 305
    const/16 v16, 0x0

    .line 306
    .line 307
    const/16 v19, 0x1

    .line 308
    .line 309
    const/16 v20, 0x1

    .line 310
    .line 311
    const/16 v21, 0x1388

    .line 312
    .line 313
    :goto_1
    invoke-static/range {p1 .. p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    .line 314
    .line 315
    .line 316
    move-result-object v14

    .line 317
    invoke-virtual {v14, v13, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 318
    .line 319
    .line 320
    const/high16 v13, 0x40000

    .line 321
    .line 322
    invoke-virtual {v1, v13}, Landroid/view/ViewGroup;->setDescendantFocusability(I)V

    .line 323
    .line 324
    .line 325
    const v13, 0x7f0a0072

    .line 326
    .line 327
    .line 328
    invoke-virtual {v1, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 329
    .line 330
    .line 331
    move-result-object v13

    .line 332
    check-cast v13, Landroidx/media3/ui/AspectRatioFrameLayout;

    .line 333
    .line 334
    iput-object v13, v1, Landroidx/media3/ui/PlayerView;->h:Landroidx/media3/ui/AspectRatioFrameLayout;

    .line 335
    .line 336
    if-eqz v13, :cond_3

    .line 337
    .line 338
    invoke-virtual {v13, v8}, Landroidx/media3/ui/AspectRatioFrameLayout;->setResizeMode(I)V

    .line 339
    .line 340
    .line 341
    :cond_3
    const v8, 0x7f0a0094

    .line 342
    .line 343
    .line 344
    invoke-virtual {v1, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 345
    .line 346
    .line 347
    move-result-object v8

    .line 348
    iput-object v8, v1, Landroidx/media3/ui/PlayerView;->i:Landroid/view/View;

    .line 349
    .line 350
    if-eqz v8, :cond_4

    .line 351
    .line 352
    if-eqz v16, :cond_4

    .line 353
    .line 354
    invoke-virtual {v8, v15}, Landroid/view/View;->setBackgroundColor(I)V

    .line 355
    .line 356
    .line 357
    :cond_4
    const/4 v14, 0x2

    .line 358
    if-eqz v13, :cond_9

    .line 359
    .line 360
    if-eqz v10, :cond_9

    .line 361
    .line 362
    new-instance v15, Landroid/view/ViewGroup$LayoutParams;

    .line 363
    .line 364
    const/4 v8, -0x1

    .line 365
    invoke-direct {v15, v8, v8}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 366
    .line 367
    .line 368
    if-eq v10, v14, :cond_8

    .line 369
    .line 370
    const-class v8, Landroid/content/Context;

    .line 371
    .line 372
    const/4 v14, 0x3

    .line 373
    if-eq v10, v14, :cond_7

    .line 374
    .line 375
    const/4 v14, 0x4

    .line 376
    if-eq v10, v14, :cond_6

    .line 377
    .line 378
    new-instance v8, Landroid/view/SurfaceView;

    .line 379
    .line 380
    invoke-direct {v8, v0}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    .line 381
    .line 382
    .line 383
    sget v10, LY/x;->a:I

    .line 384
    .line 385
    const/16 v14, 0x22

    .line 386
    .line 387
    if-lt v10, v14, :cond_5

    .line 388
    .line 389
    invoke-static {v8}, Le1/y;->b(Landroid/view/SurfaceView;)V

    .line 390
    .line 391
    .line 392
    :cond_5
    iput-object v8, v1, Landroidx/media3/ui/PlayerView;->j:Landroid/view/View;

    .line 393
    .line 394
    move/from16 v17, v12

    .line 395
    .line 396
    goto :goto_2

    .line 397
    :cond_6
    :try_start_1
    const-class v10, Lt0/q;

    .line 398
    .line 399
    sget v14, Lt0/q;->h:I

    .line 400
    .line 401
    move/from16 v17, v12

    .line 402
    .line 403
    const/4 v14, 0x1

    .line 404
    new-array v12, v14, [Ljava/lang/Class;

    .line 405
    .line 406
    const/16 v18, 0x0

    .line 407
    .line 408
    aput-object v8, v12, v18

    .line 409
    .line 410
    invoke-virtual {v10, v12}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    .line 411
    .line 412
    .line 413
    move-result-object v8

    .line 414
    new-array v10, v14, [Ljava/lang/Object;

    .line 415
    .line 416
    aput-object v0, v10, v18

    .line 417
    .line 418
    invoke-virtual {v8, v10}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    .line 419
    .line 420
    .line 421
    move-result-object v8

    .line 422
    check-cast v8, Landroid/view/View;

    .line 423
    .line 424
    iput-object v8, v1, Landroidx/media3/ui/PlayerView;->j:Landroid/view/View;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 425
    .line 426
    goto :goto_2

    .line 427
    :catch_0
    move-exception v0

    .line 428
    new-instance v2, Ljava/lang/IllegalStateException;

    .line 429
    .line 430
    const-string v3, "video_decoder_gl_surface_view requires an ExoPlayer dependency"

    .line 431
    .line 432
    invoke-direct {v2, v3, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 433
    .line 434
    .line 435
    throw v2

    .line 436
    :cond_7
    move/from16 v17, v12

    .line 437
    .line 438
    :try_start_2
    const-class v10, Lu0/k;

    .line 439
    .line 440
    sget v12, Lu0/k;->r:I

    .line 441
    .line 442
    const/4 v12, 0x1

    .line 443
    new-array v14, v12, [Ljava/lang/Class;

    .line 444
    .line 445
    const/16 v18, 0x0

    .line 446
    .line 447
    aput-object v8, v14, v18

    .line 448
    .line 449
    invoke-virtual {v10, v14}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    .line 450
    .line 451
    .line 452
    move-result-object v8

    .line 453
    new-array v10, v12, [Ljava/lang/Object;

    .line 454
    .line 455
    aput-object v0, v10, v18

    .line 456
    .line 457
    invoke-virtual {v8, v10}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    .line 458
    .line 459
    .line 460
    move-result-object v8

    .line 461
    check-cast v8, Landroid/view/View;

    .line 462
    .line 463
    iput-object v8, v1, Landroidx/media3/ui/PlayerView;->j:Landroid/view/View;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 464
    .line 465
    const/4 v8, 0x1

    .line 466
    goto :goto_3

    .line 467
    :catch_1
    move-exception v0

    .line 468
    new-instance v2, Ljava/lang/IllegalStateException;

    .line 469
    .line 470
    const-string v3, "spherical_gl_surface_view requires an ExoPlayer dependency"

    .line 471
    .line 472
    invoke-direct {v2, v3, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 473
    .line 474
    .line 475
    throw v2

    .line 476
    :cond_8
    move/from16 v17, v12

    .line 477
    .line 478
    new-instance v8, Landroid/view/TextureView;

    .line 479
    .line 480
    invoke-direct {v8, v0}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    .line 481
    .line 482
    .line 483
    iput-object v8, v1, Landroidx/media3/ui/PlayerView;->j:Landroid/view/View;

    .line 484
    .line 485
    :goto_2
    const/4 v8, 0x0

    .line 486
    :goto_3
    iget-object v10, v1, Landroidx/media3/ui/PlayerView;->j:Landroid/view/View;

    .line 487
    .line 488
    invoke-virtual {v10, v15}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 489
    .line 490
    .line 491
    iget-object v10, v1, Landroidx/media3/ui/PlayerView;->j:Landroid/view/View;

    .line 492
    .line 493
    invoke-virtual {v10, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 494
    .line 495
    .line 496
    iget-object v6, v1, Landroidx/media3/ui/PlayerView;->j:Landroid/view/View;

    .line 497
    .line 498
    const/4 v10, 0x0

    .line 499
    invoke-virtual {v6, v10}, Landroid/view/View;->setClickable(Z)V

    .line 500
    .line 501
    .line 502
    iget-object v6, v1, Landroidx/media3/ui/PlayerView;->j:Landroid/view/View;

    .line 503
    .line 504
    invoke-virtual {v13, v6, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 505
    .line 506
    .line 507
    goto :goto_4

    .line 508
    :cond_9
    move/from16 v17, v12

    .line 509
    .line 510
    const/4 v6, 0x0

    .line 511
    iput-object v6, v1, Landroidx/media3/ui/PlayerView;->j:Landroid/view/View;

    .line 512
    .line 513
    const/4 v8, 0x0

    .line 514
    :goto_4
    iput-boolean v8, v1, Landroidx/media3/ui/PlayerView;->k:Z

    .line 515
    .line 516
    sget v6, LY/x;->a:I

    .line 517
    .line 518
    const/16 v8, 0x22

    .line 519
    .line 520
    if-ne v6, v8, :cond_a

    .line 521
    .line 522
    new-instance v6, LE/d;

    .line 523
    .line 524
    const/16 v8, 0x17

    .line 525
    .line 526
    invoke-direct {v6, v8}, LE/d;-><init>(I)V

    .line 527
    .line 528
    .line 529
    goto :goto_5

    .line 530
    :cond_a
    const/4 v6, 0x0

    .line 531
    :goto_5
    iput-object v6, v1, Landroidx/media3/ui/PlayerView;->l:LE/d;

    .line 532
    .line 533
    const v6, 0x7f0a006a

    .line 534
    .line 535
    .line 536
    invoke-virtual {v1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 537
    .line 538
    .line 539
    move-result-object v6

    .line 540
    check-cast v6, Landroid/widget/FrameLayout;

    .line 541
    .line 542
    iput-object v6, v1, Landroidx/media3/ui/PlayerView;->s:Landroid/widget/FrameLayout;

    .line 543
    .line 544
    const v6, 0x7f0a0085

    .line 545
    .line 546
    .line 547
    invoke-virtual {v1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 548
    .line 549
    .line 550
    move-result-object v6

    .line 551
    check-cast v6, Landroid/widget/FrameLayout;

    .line 552
    .line 553
    iput-object v6, v1, Landroidx/media3/ui/PlayerView;->t:Landroid/widget/FrameLayout;

    .line 554
    .line 555
    const v6, 0x7f0a007e

    .line 556
    .line 557
    .line 558
    invoke-virtual {v1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 559
    .line 560
    .line 561
    move-result-object v6

    .line 562
    check-cast v6, Landroid/widget/ImageView;

    .line 563
    .line 564
    iput-object v6, v1, Landroidx/media3/ui/PlayerView;->m:Landroid/widget/ImageView;

    .line 565
    .line 566
    iput v11, v1, Landroidx/media3/ui/PlayerView;->D:I

    .line 567
    .line 568
    :try_start_3
    const-class v6, Landroidx/media3/exoplayer/ExoPlayer;

    .line 569
    .line 570
    const-class v8, Landroidx/media3/exoplayer/image/ImageOutput;

    .line 571
    .line 572
    const-string v10, "setImageOutput"

    .line 573
    .line 574
    const/4 v11, 0x1

    .line 575
    new-array v12, v11, [Ljava/lang/Class;
    :try_end_3
    .catch Ljava/lang/ClassNotFoundException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/lang/NoSuchMethodException; {:try_start_3 .. :try_end_3} :catch_3

    .line 576
    .line 577
    const/4 v13, 0x0

    .line 578
    :try_start_4
    aput-object v8, v12, v13

    .line 579
    .line 580
    invoke-virtual {v6, v10, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 581
    .line 582
    .line 583
    move-result-object v10

    .line 584
    invoke-virtual {v8}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    .line 585
    .line 586
    .line 587
    move-result-object v12

    .line 588
    new-array v14, v11, [Ljava/lang/Class;

    .line 589
    .line 590
    aput-object v8, v14, v13

    .line 591
    .line 592
    new-instance v8, Le1/x;

    .line 593
    .line 594
    invoke-direct {v8, v1}, Le1/x;-><init>(Landroidx/media3/ui/PlayerView;)V

    .line 595
    .line 596
    .line 597
    invoke-static {v12, v14, v8}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    .line 598
    .line 599
    .line 600
    move-result-object v8
    :try_end_4
    .catch Ljava/lang/ClassNotFoundException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljava/lang/NoSuchMethodException; {:try_start_4 .. :try_end_4} :catch_2

    .line 601
    goto :goto_8

    .line 602
    :catch_2
    :goto_6
    nop

    .line 603
    goto :goto_7

    .line 604
    :catch_3
    const/4 v13, 0x0

    .line 605
    goto :goto_6

    .line 606
    :goto_7
    const/4 v6, 0x0

    .line 607
    const/4 v8, 0x0

    .line 608
    const/4 v10, 0x0

    .line 609
    :goto_8
    iput-object v6, v1, Landroidx/media3/ui/PlayerView;->v:Ljava/lang/Class;

    .line 610
    .line 611
    iput-object v10, v1, Landroidx/media3/ui/PlayerView;->w:Ljava/lang/reflect/Method;

    .line 612
    .line 613
    iput-object v8, v1, Landroidx/media3/ui/PlayerView;->x:Ljava/lang/Object;

    .line 614
    .line 615
    const v6, 0x7f0a006b

    .line 616
    .line 617
    .line 618
    invoke-virtual {v1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 619
    .line 620
    .line 621
    move-result-object v6

    .line 622
    check-cast v6, Landroid/widget/ImageView;

    .line 623
    .line 624
    iput-object v6, v1, Landroidx/media3/ui/PlayerView;->n:Landroid/widget/ImageView;

    .line 625
    .line 626
    if-eqz v19, :cond_b

    .line 627
    .line 628
    if-eqz v20, :cond_b

    .line 629
    .line 630
    if-eqz v6, :cond_b

    .line 631
    .line 632
    move/from16 v6, v20

    .line 633
    .line 634
    goto :goto_9

    .line 635
    :cond_b
    const/4 v6, 0x0

    .line 636
    :goto_9
    iput v6, v1, Landroidx/media3/ui/PlayerView;->C:I

    .line 637
    .line 638
    if-eqz v3, :cond_c

    .line 639
    .line 640
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 641
    .line 642
    .line 643
    move-result-object v6

    .line 644
    invoke-static {v6, v3}, Lv/a;->b(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 645
    .line 646
    .line 647
    move-result-object v3

    .line 648
    iput-object v3, v1, Landroidx/media3/ui/PlayerView;->E:Landroid/graphics/drawable/Drawable;

    .line 649
    .line 650
    :cond_c
    const v3, 0x7f0a0097

    .line 651
    .line 652
    .line 653
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 654
    .line 655
    .line 656
    move-result-object v3

    .line 657
    check-cast v3, Landroidx/media3/ui/SubtitleView;

    .line 658
    .line 659
    iput-object v3, v1, Landroidx/media3/ui/PlayerView;->o:Landroidx/media3/ui/SubtitleView;

    .line 660
    .line 661
    if-eqz v3, :cond_d

    .line 662
    .line 663
    invoke-virtual {v3}, Landroidx/media3/ui/SubtitleView;->a()V

    .line 664
    .line 665
    .line 666
    invoke-virtual {v3}, Landroidx/media3/ui/SubtitleView;->b()V

    .line 667
    .line 668
    .line 669
    :cond_d
    const v3, 0x7f0a006f

    .line 670
    .line 671
    .line 672
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 673
    .line 674
    .line 675
    move-result-object v3

    .line 676
    iput-object v3, v1, Landroidx/media3/ui/PlayerView;->p:Landroid/view/View;

    .line 677
    .line 678
    const/16 v6, 0x8

    .line 679
    .line 680
    if-eqz v3, :cond_e

    .line 681
    .line 682
    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V

    .line 683
    .line 684
    .line 685
    :cond_e
    iput v9, v1, Landroidx/media3/ui/PlayerView;->F:I

    .line 686
    .line 687
    const v3, 0x7f0a0077

    .line 688
    .line 689
    .line 690
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 691
    .line 692
    .line 693
    move-result-object v3

    .line 694
    check-cast v3, Landroid/widget/TextView;

    .line 695
    .line 696
    iput-object v3, v1, Landroidx/media3/ui/PlayerView;->q:Landroid/widget/TextView;

    .line 697
    .line 698
    if-eqz v3, :cond_f

    .line 699
    .line 700
    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V

    .line 701
    .line 702
    .line 703
    :cond_f
    const v3, 0x7f0a0073

    .line 704
    .line 705
    .line 706
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 707
    .line 708
    .line 709
    move-result-object v6

    .line 710
    check-cast v6, Le1/r;

    .line 711
    .line 712
    const v8, 0x7f0a0074

    .line 713
    .line 714
    .line 715
    invoke-virtual {v1, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 716
    .line 717
    .line 718
    move-result-object v8

    .line 719
    if-eqz v6, :cond_10

    .line 720
    .line 721
    iput-object v6, v1, Landroidx/media3/ui/PlayerView;->r:Le1/r;

    .line 722
    .line 723
    goto :goto_a

    .line 724
    :cond_10
    if-eqz v8, :cond_11

    .line 725
    .line 726
    new-instance v6, Le1/r;

    .line 727
    .line 728
    invoke-direct {v6, v0, v2}, Le1/r;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 729
    .line 730
    .line 731
    iput-object v6, v1, Landroidx/media3/ui/PlayerView;->r:Le1/r;

    .line 732
    .line 733
    invoke-virtual {v6, v3}, Landroid/view/View;->setId(I)V

    .line 734
    .line 735
    .line 736
    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 737
    .line 738
    .line 739
    move-result-object v0

    .line 740
    invoke-virtual {v6, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 741
    .line 742
    .line 743
    invoke-virtual {v8}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 744
    .line 745
    .line 746
    move-result-object v0

    .line 747
    check-cast v0, Landroid/view/ViewGroup;

    .line 748
    .line 749
    invoke-virtual {v0, v8}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    .line 750
    .line 751
    .line 752
    move-result v2

    .line 753
    invoke-virtual {v0, v8}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 754
    .line 755
    .line 756
    invoke-virtual {v0, v6, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 757
    .line 758
    .line 759
    goto :goto_a

    .line 760
    :cond_11
    const/4 v0, 0x0

    .line 761
    iput-object v0, v1, Landroidx/media3/ui/PlayerView;->r:Le1/r;

    .line 762
    .line 763
    :goto_a
    iget-object v0, v1, Landroidx/media3/ui/PlayerView;->r:Le1/r;

    .line 764
    .line 765
    if-eqz v0, :cond_12

    .line 766
    .line 767
    move/from16 v2, v21

    .line 768
    .line 769
    goto :goto_b

    .line 770
    :cond_12
    const/4 v2, 0x0

    .line 771
    :goto_b
    iput v2, v1, Landroidx/media3/ui/PlayerView;->I:I

    .line 772
    .line 773
    iput-boolean v5, v1, Landroidx/media3/ui/PlayerView;->L:Z

    .line 774
    .line 775
    iput-boolean v4, v1, Landroidx/media3/ui/PlayerView;->J:Z

    .line 776
    .line 777
    iput-boolean v7, v1, Landroidx/media3/ui/PlayerView;->K:Z

    .line 778
    .line 779
    if-eqz v17, :cond_13

    .line 780
    .line 781
    if-eqz v0, :cond_13

    .line 782
    .line 783
    const/4 v5, 0x1

    .line 784
    goto :goto_c

    .line 785
    :cond_13
    const/4 v5, 0x0

    .line 786
    :goto_c
    iput-boolean v5, v1, Landroidx/media3/ui/PlayerView;->z:Z

    .line 787
    .line 788
    if-eqz v0, :cond_16

    .line 789
    .line 790
    iget-object v0, v0, Le1/r;->g:Le1/w;

    .line 791
    .line 792
    iget v2, v0, Le1/w;->z:I

    .line 793
    .line 794
    const/4 v3, 0x3

    .line 795
    if-eq v2, v3, :cond_15

    .line 796
    .line 797
    const/4 v3, 0x2

    .line 798
    if-ne v2, v3, :cond_14

    .line 799
    .line 800
    goto :goto_d

    .line 801
    :cond_14
    invoke-virtual {v0}, Le1/w;->f()V

    .line 802
    .line 803
    .line 804
    invoke-virtual {v0, v3}, Le1/w;->i(I)V

    .line 805
    .line 806
    .line 807
    :cond_15
    :goto_d
    iget-object v0, v1, Landroidx/media3/ui/PlayerView;->r:Le1/r;

    .line 808
    .line 809
    iget-object v2, v1, Landroidx/media3/ui/PlayerView;->g:Le1/z;

    .line 810
    .line 811
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 812
    .line 813
    .line 814
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 815
    .line 816
    .line 817
    iget-object v0, v0, Le1/r;->j:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 818
    .line 819
    invoke-virtual {v0, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 820
    .line 821
    .line 822
    :cond_16
    if-eqz v17, :cond_17

    .line 823
    .line 824
    const/4 v0, 0x1

    .line 825
    invoke-virtual {v1, v0}, Landroid/view/View;->setClickable(Z)V

    .line 826
    .line 827
    .line 828
    :cond_17
    invoke-virtual/range {p0 .. p0}, Landroidx/media3/ui/PlayerView;->m()V

    .line 829
    .line 830
    .line 831
    :goto_e
    return-void
.end method

.method public static a(Landroidx/media3/ui/PlayerView;Landroid/graphics/Bitmap;)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    .line 5
    .line 6
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    invoke-direct {v0, v1, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 11
    .line 12
    .line 13
    invoke-direct {p0, v0}, Landroidx/media3/ui/PlayerView;->setImage(Landroid/graphics/drawable/Drawable;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerView;->c()Z

    .line 17
    .line 18
    .line 19
    move-result p1

    .line 20
    if-nez p1, :cond_1

    .line 21
    .line 22
    const/4 p1, 0x0

    .line 23
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->m:Landroid/widget/ImageView;

    .line 24
    .line 25
    if-eqz v0, :cond_0

    .line 26
    .line 27
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerView;->p()V

    .line 31
    .line 32
    .line 33
    :cond_0
    iget-object p0, p0, Landroidx/media3/ui/PlayerView;->i:Landroid/view/View;

    .line 34
    .line 35
    if-eqz p0, :cond_1

    .line 36
    .line 37
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 38
    .line 39
    .line 40
    :cond_1
    return-void
.end method

.method private setImage(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->m:Landroid/widget/ImageView;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 7
    .line 8
    .line 9
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerView;->p()V

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method private setImageOutput(LV/N;)V
    .locals 4

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->v:Ljava/lang/Class;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    invoke-virtual {v0, v1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    :try_start_0
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->w:Ljava/lang/reflect/Method;

    .line 16
    .line 17
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    .line 19
    .line 20
    iget-object v1, p0, Landroidx/media3/ui/PlayerView;->x:Ljava/lang/Object;

    .line 21
    .line 22
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 23
    .line 24
    .line 25
    const/4 v2, 0x1

    .line 26
    new-array v2, v2, [Ljava/lang/Object;

    .line 27
    .line 28
    const/4 v3, 0x0

    .line 29
    aput-object v1, v2, v3

    .line 30
    .line 31
    invoke-virtual {v0, p1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    .line 32
    .line 33
    .line 34
    goto :goto_1

    .line 35
    :catch_0
    move-exception p1

    .line 36
    goto :goto_0

    .line 37
    :catch_1
    move-exception p1

    .line 38
    :goto_0
    new-instance v0, Ljava/lang/RuntimeException;

    .line 39
    .line 40
    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 41
    .line 42
    .line 43
    throw v0

    .line 44
    :cond_0
    :goto_1
    return-void
.end method


# virtual methods
.method public final b()Z
    .locals 3

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->y:LV/N;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object v1, p0, Landroidx/media3/ui/PlayerView;->x:Ljava/lang/Object;

    .line 6
    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    const/16 v1, 0x1e

    .line 10
    .line 11
    move-object v2, v0

    .line 12
    check-cast v2, LB0/e;

    .line 13
    .line 14
    invoke-virtual {v2, v1}, LB0/e;->e(I)Z

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    if-eqz v1, :cond_0

    .line 19
    .line 20
    check-cast v0, Ld0/D;

    .line 21
    .line 22
    invoke-virtual {v0}, Ld0/D;->C()LV/a0;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    const/4 v1, 0x4

    .line 27
    invoke-virtual {v0, v1}, LV/a0;->a(I)Z

    .line 28
    .line 29
    .line 30
    move-result v0

    .line 31
    if-eqz v0, :cond_0

    .line 32
    .line 33
    const/4 v0, 0x1

    .line 34
    goto :goto_0

    .line 35
    :cond_0
    const/4 v0, 0x0

    .line 36
    :goto_0
    return v0
.end method

.method public final c()Z
    .locals 3

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->y:LV/N;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    const/16 v1, 0x1e

    .line 6
    .line 7
    move-object v2, v0

    .line 8
    check-cast v2, LB0/e;

    .line 9
    .line 10
    invoke-virtual {v2, v1}, LB0/e;->e(I)Z

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    if-eqz v1, :cond_0

    .line 15
    .line 16
    check-cast v0, Ld0/D;

    .line 17
    .line 18
    invoke-virtual {v0}, Ld0/D;->C()LV/a0;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    const/4 v1, 0x2

    .line 23
    invoke-virtual {v0, v1}, LV/a0;->a(I)Z

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    if-eqz v0, :cond_0

    .line 28
    .line 29
    const/4 v0, 0x1

    .line 30
    goto :goto_0

    .line 31
    :cond_0
    const/4 v0, 0x0

    .line 32
    :goto_0
    return v0
.end method

.method public final d()V
    .locals 2

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->m:Landroid/widget/ImageView;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    const/4 v1, 0x4

    .line 6
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 7
    .line 8
    .line 9
    :cond_0
    if-eqz v0, :cond_1

    .line 10
    .line 11
    const v1, 0x106000d

    .line 12
    .line 13
    .line 14
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 15
    .line 16
    .line 17
    :cond_1
    return-void
.end method

.method public final dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 1
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 2
    .line 3
    .line 4
    sget p1, LY/x;->a:I

    .line 5
    .line 6
    const/16 v0, 0x22

    .line 7
    .line 8
    if-ne p1, v0, :cond_0

    .line 9
    .line 10
    iget-object p1, p0, Landroidx/media3/ui/PlayerView;->l:LE/d;

    .line 11
    .line 12
    if-eqz p1, :cond_0

    .line 13
    .line 14
    iget-boolean v0, p0, Landroidx/media3/ui/PlayerView;->M:Z

    .line 15
    .line 16
    if-eqz v0, :cond_0

    .line 17
    .line 18
    iget-object v0, p1, LE/d;->h:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast v0, Landroid/window/SurfaceSyncGroup;

    .line 21
    .line 22
    if-eqz v0, :cond_0

    .line 23
    .line 24
    invoke-static {v0}, Le1/y;->c(Landroid/window/SurfaceSyncGroup;)V

    .line 25
    .line 26
    .line 27
    const/4 v0, 0x0

    .line 28
    iput-object v0, p1, LE/d;->h:Ljava/lang/Object;

    .line 29
    .line 30
    :cond_0
    return-void
.end method

.method public final dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 5

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->y:LV/N;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    const/16 v1, 0x10

    .line 6
    .line 7
    check-cast v0, LB0/e;

    .line 8
    .line 9
    invoke-virtual {v0, v1}, LB0/e;->e(I)Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->y:LV/N;

    .line 16
    .line 17
    check-cast v0, Ld0/D;

    .line 18
    .line 19
    invoke-virtual {v0}, Ld0/D;->J()Z

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    if-eqz v0, :cond_0

    .line 24
    .line 25
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    .line 26
    .line 27
    .line 28
    move-result p1

    .line 29
    return p1

    .line 30
    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    const/16 v1, 0x13

    .line 35
    .line 36
    const/4 v2, 0x0

    .line 37
    const/4 v3, 0x1

    .line 38
    if-eq v0, v1, :cond_2

    .line 39
    .line 40
    const/16 v1, 0x10e

    .line 41
    .line 42
    if-eq v0, v1, :cond_2

    .line 43
    .line 44
    const/16 v1, 0x16

    .line 45
    .line 46
    if-eq v0, v1, :cond_2

    .line 47
    .line 48
    const/16 v1, 0x10f

    .line 49
    .line 50
    if-eq v0, v1, :cond_2

    .line 51
    .line 52
    const/16 v1, 0x14

    .line 53
    .line 54
    if-eq v0, v1, :cond_2

    .line 55
    .line 56
    const/16 v1, 0x10d

    .line 57
    .line 58
    if-eq v0, v1, :cond_2

    .line 59
    .line 60
    const/16 v1, 0x15

    .line 61
    .line 62
    if-eq v0, v1, :cond_2

    .line 63
    .line 64
    const/16 v1, 0x10c

    .line 65
    .line 66
    if-eq v0, v1, :cond_2

    .line 67
    .line 68
    const/16 v1, 0x17

    .line 69
    .line 70
    if-ne v0, v1, :cond_1

    .line 71
    .line 72
    goto :goto_0

    .line 73
    :cond_1
    const/4 v0, 0x0

    .line 74
    goto :goto_1

    .line 75
    :cond_2
    :goto_0
    const/4 v0, 0x1

    .line 76
    :goto_1
    iget-object v1, p0, Landroidx/media3/ui/PlayerView;->r:Le1/r;

    .line 77
    .line 78
    if-eqz v0, :cond_3

    .line 79
    .line 80
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerView;->q()Z

    .line 81
    .line 82
    .line 83
    move-result v4

    .line 84
    if-eqz v4, :cond_3

    .line 85
    .line 86
    invoke-virtual {v1}, Le1/r;->g()Z

    .line 87
    .line 88
    .line 89
    move-result v4

    .line 90
    if-nez v4, :cond_3

    .line 91
    .line 92
    invoke-virtual {p0, v3}, Landroidx/media3/ui/PlayerView;->f(Z)V

    .line 93
    .line 94
    .line 95
    :goto_2
    const/4 v2, 0x1

    .line 96
    goto :goto_4

    .line 97
    :cond_3
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerView;->q()Z

    .line 98
    .line 99
    .line 100
    move-result v4

    .line 101
    if-eqz v4, :cond_4

    .line 102
    .line 103
    invoke-virtual {v1, p1}, Le1/r;->c(Landroid/view/KeyEvent;)Z

    .line 104
    .line 105
    .line 106
    move-result v1

    .line 107
    if-eqz v1, :cond_4

    .line 108
    .line 109
    goto :goto_3

    .line 110
    :cond_4
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    .line 111
    .line 112
    .line 113
    move-result p1

    .line 114
    if-eqz p1, :cond_5

    .line 115
    .line 116
    :goto_3
    invoke-virtual {p0, v3}, Landroidx/media3/ui/PlayerView;->f(Z)V

    .line 117
    .line 118
    .line 119
    goto :goto_2

    .line 120
    :cond_5
    if-eqz v0, :cond_6

    .line 121
    .line 122
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerView;->q()Z

    .line 123
    .line 124
    .line 125
    move-result p1

    .line 126
    if-eqz p1, :cond_6

    .line 127
    .line 128
    invoke-virtual {p0, v3}, Landroidx/media3/ui/PlayerView;->f(Z)V

    .line 129
    .line 130
    .line 131
    :cond_6
    :goto_4
    return v2
.end method

.method public final e()Z
    .locals 2

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->y:LV/N;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    const/16 v1, 0x10

    .line 6
    .line 7
    check-cast v0, LB0/e;

    .line 8
    .line 9
    invoke-virtual {v0, v1}, LB0/e;->e(I)Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->y:LV/N;

    .line 16
    .line 17
    check-cast v0, Ld0/D;

    .line 18
    .line 19
    invoke-virtual {v0}, Ld0/D;->J()Z

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    if-eqz v0, :cond_0

    .line 24
    .line 25
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->y:LV/N;

    .line 26
    .line 27
    check-cast v0, Ld0/D;

    .line 28
    .line 29
    invoke-virtual {v0}, Ld0/D;->F()Z

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    if-eqz v0, :cond_0

    .line 34
    .line 35
    const/4 v0, 0x1

    .line 36
    goto :goto_0

    .line 37
    :cond_0
    const/4 v0, 0x0

    .line 38
    :goto_0
    return v0
.end method

.method public final f(Z)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerView;->e()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    iget-boolean v0, p0, Landroidx/media3/ui/PlayerView;->K:Z

    .line 8
    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    return-void

    .line 12
    :cond_0
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerView;->q()Z

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    if-eqz v0, :cond_3

    .line 17
    .line 18
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->r:Le1/r;

    .line 19
    .line 20
    invoke-virtual {v0}, Le1/r;->g()Z

    .line 21
    .line 22
    .line 23
    move-result v1

    .line 24
    if-eqz v1, :cond_1

    .line 25
    .line 26
    invoke-virtual {v0}, Le1/r;->getShowTimeoutMs()I

    .line 27
    .line 28
    .line 29
    move-result v0

    .line 30
    if-gtz v0, :cond_1

    .line 31
    .line 32
    const/4 v0, 0x1

    .line 33
    goto :goto_0

    .line 34
    :cond_1
    const/4 v0, 0x0

    .line 35
    :goto_0
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerView;->h()Z

    .line 36
    .line 37
    .line 38
    move-result v1

    .line 39
    if-nez p1, :cond_2

    .line 40
    .line 41
    if-nez v0, :cond_2

    .line 42
    .line 43
    if-eqz v1, :cond_3

    .line 44
    .line 45
    :cond_2
    invoke-virtual {p0, v1}, Landroidx/media3/ui/PlayerView;->i(Z)V

    .line 46
    .line 47
    .line 48
    :cond_3
    return-void
.end method

.method public final g(Landroid/graphics/drawable/Drawable;)Z
    .locals 6

    .line 1
    const/4 v0, 0x0

    .line 2
    iget-object v1, p0, Landroidx/media3/ui/PlayerView;->n:Landroid/widget/ImageView;

    .line 3
    .line 4
    if-eqz v1, :cond_2

    .line 5
    .line 6
    if-eqz p1, :cond_2

    .line 7
    .line 8
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    .line 9
    .line 10
    .line 11
    move-result v2

    .line 12
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    .line 13
    .line 14
    .line 15
    move-result v3

    .line 16
    if-lez v2, :cond_2

    .line 17
    .line 18
    if-lez v3, :cond_2

    .line 19
    .line 20
    int-to-float v2, v2

    .line 21
    int-to-float v3, v3

    .line 22
    div-float/2addr v2, v3

    .line 23
    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    .line 24
    .line 25
    iget v4, p0, Landroidx/media3/ui/PlayerView;->C:I

    .line 26
    .line 27
    const/4 v5, 0x2

    .line 28
    if-ne v4, v5, :cond_0

    .line 29
    .line 30
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    .line 31
    .line 32
    .line 33
    move-result v2

    .line 34
    int-to-float v2, v2

    .line 35
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    .line 36
    .line 37
    .line 38
    move-result v3

    .line 39
    int-to-float v3, v3

    .line 40
    div-float/2addr v2, v3

    .line 41
    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    .line 42
    .line 43
    :cond_0
    iget-object v4, p0, Landroidx/media3/ui/PlayerView;->h:Landroidx/media3/ui/AspectRatioFrameLayout;

    .line 44
    .line 45
    if-eqz v4, :cond_1

    .line 46
    .line 47
    invoke-virtual {v4, v2}, Landroidx/media3/ui/AspectRatioFrameLayout;->setAspectRatio(F)V

    .line 48
    .line 49
    .line 50
    :cond_1
    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 54
    .line 55
    .line 56
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 57
    .line 58
    .line 59
    const/4 p1, 0x1

    .line 60
    return p1

    .line 61
    :cond_2
    return v0
.end method

.method public getAdOverlayInfos()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "LE/y;",
            ">;"
        }
    .end annotation

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Landroidx/media3/ui/PlayerView;->t:Landroid/widget/FrameLayout;

    .line 7
    .line 8
    if-eqz v1, :cond_0

    .line 9
    .line 10
    new-instance v2, LE/y;

    .line 11
    .line 12
    invoke-direct {v2, v1}, LE/y;-><init>(Landroid/view/View;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    :cond_0
    iget-object v1, p0, Landroidx/media3/ui/PlayerView;->r:Le1/r;

    .line 19
    .line 20
    if-eqz v1, :cond_1

    .line 21
    .line 22
    new-instance v2, LE/y;

    .line 23
    .line 24
    invoke-direct {v2, v1}, LE/y;-><init>(Landroid/view/View;)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    :cond_1
    invoke-static {v0}, LG1/G;->j(Ljava/util/Collection;)LG1/G;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    return-object v0
.end method

.method public getAdViewGroup()Landroid/view/ViewGroup;
    .locals 2

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->s:Landroid/widget/FrameLayout;

    .line 2
    .line 3
    const-string v1, "exo_ad_overlay must be present for ad playback"

    .line 4
    .line 5
    invoke-static {v0, v1}, LY/l;->k(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-object v0
.end method

.method public getArtworkDisplayMode()I
    .locals 1

    .line 1
    iget v0, p0, Landroidx/media3/ui/PlayerView;->C:I

    .line 2
    .line 3
    return v0
.end method

.method public getControllerAutoShow()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Landroidx/media3/ui/PlayerView;->J:Z

    .line 2
    .line 3
    return v0
.end method

.method public getControllerHideOnTouch()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Landroidx/media3/ui/PlayerView;->L:Z

    .line 2
    .line 3
    return v0
.end method

.method public getControllerShowTimeoutMs()I
    .locals 1

    .line 1
    iget v0, p0, Landroidx/media3/ui/PlayerView;->I:I

    .line 2
    .line 3
    return v0
.end method

.method public getDefaultArtwork()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->E:Landroid/graphics/drawable/Drawable;

    .line 2
    .line 3
    return-object v0
.end method

.method public getImageDisplayMode()I
    .locals 1

    .line 1
    iget v0, p0, Landroidx/media3/ui/PlayerView;->D:I

    .line 2
    .line 3
    return v0
.end method

.method public getOverlayFrameLayout()Landroid/widget/FrameLayout;
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->t:Landroid/widget/FrameLayout;

    .line 2
    .line 3
    return-object v0
.end method

.method public getPlayer()LV/N;
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->y:LV/N;

    .line 2
    .line 3
    return-object v0
.end method

.method public getResizeMode()I
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->h:Landroidx/media3/ui/AspectRatioFrameLayout;

    .line 2
    .line 3
    invoke-static {v0}, LY/l;->j(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0}, Landroidx/media3/ui/AspectRatioFrameLayout;->getResizeMode()I

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    return v0
.end method

.method public getSubtitleView()Landroidx/media3/ui/SubtitleView;
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->o:Landroidx/media3/ui/SubtitleView;

    .line 2
    .line 3
    return-object v0
.end method

.method public getUseArtwork()Z
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    iget v0, p0, Landroidx/media3/ui/PlayerView;->C:I

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    const/4 v0, 0x1

    .line 6
    goto :goto_0

    .line 7
    :cond_0
    const/4 v0, 0x0

    .line 8
    :goto_0
    return v0
.end method

.method public getUseController()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Landroidx/media3/ui/PlayerView;->z:Z

    .line 2
    .line 3
    return v0
.end method

.method public getVideoSurfaceView()Landroid/view/View;
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->j:Landroid/view/View;

    .line 2
    .line 3
    return-object v0
.end method

.method public final h()Z
    .locals 4

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->y:LV/N;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    return v1

    .line 7
    :cond_0
    check-cast v0, Ld0/D;

    .line 8
    .line 9
    invoke-virtual {v0}, Ld0/D;->G()I

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    iget-boolean v2, p0, Landroidx/media3/ui/PlayerView;->J:Z

    .line 14
    .line 15
    if-eqz v2, :cond_2

    .line 16
    .line 17
    iget-object v2, p0, Landroidx/media3/ui/PlayerView;->y:LV/N;

    .line 18
    .line 19
    const/16 v3, 0x11

    .line 20
    .line 21
    check-cast v2, LB0/e;

    .line 22
    .line 23
    invoke-virtual {v2, v3}, LB0/e;->e(I)Z

    .line 24
    .line 25
    .line 26
    move-result v2

    .line 27
    if-eqz v2, :cond_1

    .line 28
    .line 29
    iget-object v2, p0, Landroidx/media3/ui/PlayerView;->y:LV/N;

    .line 30
    .line 31
    check-cast v2, Ld0/D;

    .line 32
    .line 33
    invoke-virtual {v2}, Ld0/D;->B()LV/T;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    invoke-virtual {v2}, LV/T;->p()Z

    .line 38
    .line 39
    .line 40
    move-result v2

    .line 41
    if-nez v2, :cond_2

    .line 42
    .line 43
    :cond_1
    if-eq v0, v1, :cond_3

    .line 44
    .line 45
    const/4 v2, 0x4

    .line 46
    if-eq v0, v2, :cond_3

    .line 47
    .line 48
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->y:LV/N;

    .line 49
    .line 50
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 51
    .line 52
    .line 53
    check-cast v0, Ld0/D;

    .line 54
    .line 55
    invoke-virtual {v0}, Ld0/D;->F()Z

    .line 56
    .line 57
    .line 58
    move-result v0

    .line 59
    if-nez v0, :cond_2

    .line 60
    .line 61
    goto :goto_0

    .line 62
    :cond_2
    const/4 v1, 0x0

    .line 63
    :cond_3
    :goto_0
    return v1
.end method

.method public final i(Z)V
    .locals 3

    .line 1
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerView;->q()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    const/4 v0, 0x0

    .line 9
    if-eqz p1, :cond_1

    .line 10
    .line 11
    const/4 p1, 0x0

    .line 12
    goto :goto_0

    .line 13
    :cond_1
    iget p1, p0, Landroidx/media3/ui/PlayerView;->I:I

    .line 14
    .line 15
    :goto_0
    iget-object v1, p0, Landroidx/media3/ui/PlayerView;->r:Le1/r;

    .line 16
    .line 17
    invoke-virtual {v1, p1}, Le1/r;->setShowTimeoutMs(I)V

    .line 18
    .line 19
    .line 20
    iget-object p1, v1, Le1/r;->g:Le1/w;

    .line 21
    .line 22
    iget-object v1, p1, Le1/w;->a:Le1/r;

    .line 23
    .line 24
    invoke-virtual {v1}, Le1/r;->h()Z

    .line 25
    .line 26
    .line 27
    move-result v2

    .line 28
    if-nez v2, :cond_2

    .line 29
    .line 30
    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {v1}, Le1/r;->i()V

    .line 34
    .line 35
    .line 36
    iget-object v0, v1, Le1/r;->u:Landroid/widget/ImageView;

    .line 37
    .line 38
    if-eqz v0, :cond_2

    .line 39
    .line 40
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    .line 41
    .line 42
    .line 43
    :cond_2
    invoke-virtual {p1}, Le1/w;->k()V

    .line 44
    .line 45
    .line 46
    return-void
.end method

.method public final j()V
    .locals 2

    .line 1
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerView;->q()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_2

    .line 6
    .line 7
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->y:LV/N;

    .line 8
    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->r:Le1/r;

    .line 13
    .line 14
    invoke-virtual {v0}, Le1/r;->g()Z

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    if-nez v1, :cond_1

    .line 19
    .line 20
    const/4 v0, 0x1

    .line 21
    invoke-virtual {p0, v0}, Landroidx/media3/ui/PlayerView;->f(Z)V

    .line 22
    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_1
    iget-boolean v1, p0, Landroidx/media3/ui/PlayerView;->L:Z

    .line 26
    .line 27
    if-eqz v1, :cond_2

    .line 28
    .line 29
    invoke-virtual {v0}, Le1/r;->f()V

    .line 30
    .line 31
    .line 32
    :cond_2
    :goto_0
    return-void
.end method

.method public final k()V
    .locals 4

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->y:LV/N;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    check-cast v0, Ld0/D;

    .line 6
    .line 7
    invoke-virtual {v0}, Ld0/D;->d0()V

    .line 8
    .line 9
    .line 10
    iget-object v0, v0, Ld0/D;->e0:LV/d0;

    .line 11
    .line 12
    goto :goto_0

    .line 13
    :cond_0
    sget-object v0, LV/d0;->d:LV/d0;

    .line 14
    .line 15
    :goto_0
    iget v1, v0, LV/d0;->a:I

    .line 16
    .line 17
    const/4 v2, 0x0

    .line 18
    iget v3, v0, LV/d0;->b:I

    .line 19
    .line 20
    if-eqz v3, :cond_2

    .line 21
    .line 22
    if-nez v1, :cond_1

    .line 23
    .line 24
    goto :goto_1

    .line 25
    :cond_1
    int-to-float v1, v1

    .line 26
    iget v0, v0, LV/d0;->c:F

    .line 27
    .line 28
    mul-float v1, v1, v0

    .line 29
    .line 30
    int-to-float v0, v3

    .line 31
    div-float/2addr v1, v0

    .line 32
    goto :goto_2

    .line 33
    :cond_2
    :goto_1
    const/4 v1, 0x0

    .line 34
    :goto_2
    iget-boolean v0, p0, Landroidx/media3/ui/PlayerView;->k:Z

    .line 35
    .line 36
    if-eqz v0, :cond_3

    .line 37
    .line 38
    goto :goto_3

    .line 39
    :cond_3
    move v2, v1

    .line 40
    :goto_3
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->h:Landroidx/media3/ui/AspectRatioFrameLayout;

    .line 41
    .line 42
    if-eqz v0, :cond_4

    .line 43
    .line 44
    invoke-virtual {v0, v2}, Landroidx/media3/ui/AspectRatioFrameLayout;->setAspectRatio(F)V

    .line 45
    .line 46
    .line 47
    :cond_4
    return-void
.end method

.method public final l()V
    .locals 5

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->p:Landroid/view/View;

    .line 2
    .line 3
    if-eqz v0, :cond_3

    .line 4
    .line 5
    iget-object v1, p0, Landroidx/media3/ui/PlayerView;->y:LV/N;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    if-eqz v1, :cond_0

    .line 9
    .line 10
    check-cast v1, Ld0/D;

    .line 11
    .line 12
    invoke-virtual {v1}, Ld0/D;->G()I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    const/4 v3, 0x2

    .line 17
    if-ne v1, v3, :cond_0

    .line 18
    .line 19
    iget v1, p0, Landroidx/media3/ui/PlayerView;->F:I

    .line 20
    .line 21
    const/4 v4, 0x1

    .line 22
    if-eq v1, v3, :cond_1

    .line 23
    .line 24
    if-ne v1, v4, :cond_0

    .line 25
    .line 26
    iget-object v1, p0, Landroidx/media3/ui/PlayerView;->y:LV/N;

    .line 27
    .line 28
    check-cast v1, Ld0/D;

    .line 29
    .line 30
    invoke-virtual {v1}, Ld0/D;->F()Z

    .line 31
    .line 32
    .line 33
    move-result v1

    .line 34
    if-eqz v1, :cond_0

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_0
    const/4 v4, 0x0

    .line 38
    :cond_1
    :goto_0
    if-eqz v4, :cond_2

    .line 39
    .line 40
    goto :goto_1

    .line 41
    :cond_2
    const/16 v2, 0x8

    .line 42
    .line 43
    :goto_1
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 44
    .line 45
    .line 46
    :cond_3
    return-void
.end method

.method public final m()V
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    iget-object v1, p0, Landroidx/media3/ui/PlayerView;->r:Le1/r;

    .line 3
    .line 4
    if-eqz v1, :cond_3

    .line 5
    .line 6
    iget-boolean v2, p0, Landroidx/media3/ui/PlayerView;->z:Z

    .line 7
    .line 8
    if-nez v2, :cond_0

    .line 9
    .line 10
    goto :goto_0

    .line 11
    :cond_0
    invoke-virtual {v1}, Le1/r;->g()Z

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    if-eqz v1, :cond_2

    .line 16
    .line 17
    iget-boolean v1, p0, Landroidx/media3/ui/PlayerView;->L:Z

    .line 18
    .line 19
    if-eqz v1, :cond_1

    .line 20
    .line 21
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    const v1, 0x7f11002a

    .line 26
    .line 27
    .line 28
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    :cond_1
    invoke-virtual {p0, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 33
    .line 34
    .line 35
    goto :goto_1

    .line 36
    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    const v1, 0x7f110038

    .line 41
    .line 42
    .line 43
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    invoke-virtual {p0, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 48
    .line 49
    .line 50
    goto :goto_1

    .line 51
    :cond_3
    :goto_0
    invoke-virtual {p0, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 52
    .line 53
    .line 54
    :goto_1
    return-void
.end method

.method public final n()V
    .locals 2

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->q:Landroid/widget/TextView;

    .line 2
    .line 3
    if-eqz v0, :cond_2

    .line 4
    .line 5
    iget-object v1, p0, Landroidx/media3/ui/PlayerView;->H:Ljava/lang/CharSequence;

    .line 6
    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 10
    .line 11
    .line 12
    const/4 v1, 0x0

    .line 13
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 14
    .line 15
    .line 16
    return-void

    .line 17
    :cond_0
    iget-object v1, p0, Landroidx/media3/ui/PlayerView;->y:LV/N;

    .line 18
    .line 19
    if-eqz v1, :cond_1

    .line 20
    .line 21
    check-cast v1, Ld0/D;

    .line 22
    .line 23
    invoke-virtual {v1}, Ld0/D;->d0()V

    .line 24
    .line 25
    .line 26
    iget-object v1, v1, Ld0/D;->g0:Ld0/a0;

    .line 27
    .line 28
    iget-object v1, v1, Ld0/a0;->f:Ld0/n;

    .line 29
    .line 30
    :cond_1
    const/16 v1, 0x8

    .line 31
    .line 32
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 33
    .line 34
    .line 35
    :cond_2
    return-void
.end method

.method public final o(Z)V
    .locals 10

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->y:LV/N;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    const/4 v2, 0x0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    const/16 v3, 0x1e

    .line 8
    .line 9
    move-object v4, v0

    .line 10
    check-cast v4, LB0/e;

    .line 11
    .line 12
    invoke-virtual {v4, v3}, LB0/e;->e(I)Z

    .line 13
    .line 14
    .line 15
    move-result v3

    .line 16
    if-eqz v3, :cond_0

    .line 17
    .line 18
    move-object v3, v0

    .line 19
    check-cast v3, Ld0/D;

    .line 20
    .line 21
    invoke-virtual {v3}, Ld0/D;->C()LV/a0;

    .line 22
    .line 23
    .line 24
    move-result-object v3

    .line 25
    iget-object v3, v3, LV/a0;->a:LG1/G;

    .line 26
    .line 27
    invoke-virtual {v3}, Ljava/util/AbstractCollection;->isEmpty()Z

    .line 28
    .line 29
    .line 30
    move-result v3

    .line 31
    if-nez v3, :cond_0

    .line 32
    .line 33
    const/4 v3, 0x1

    .line 34
    goto :goto_0

    .line 35
    :cond_0
    const/4 v3, 0x0

    .line 36
    :goto_0
    iget-boolean v4, p0, Landroidx/media3/ui/PlayerView;->G:Z

    .line 37
    .line 38
    const v5, 0x106000d

    .line 39
    .line 40
    .line 41
    const/4 v6, 0x4

    .line 42
    iget-object v7, p0, Landroidx/media3/ui/PlayerView;->n:Landroid/widget/ImageView;

    .line 43
    .line 44
    iget-object v8, p0, Landroidx/media3/ui/PlayerView;->i:Landroid/view/View;

    .line 45
    .line 46
    if-nez v4, :cond_4

    .line 47
    .line 48
    if-eqz v3, :cond_1

    .line 49
    .line 50
    if-eqz p1, :cond_4

    .line 51
    .line 52
    :cond_1
    if-eqz v7, :cond_2

    .line 53
    .line 54
    invoke-virtual {v7, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {v7, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 58
    .line 59
    .line 60
    :cond_2
    if-eqz v8, :cond_3

    .line 61
    .line 62
    invoke-virtual {v8, v2}, Landroid/view/View;->setVisibility(I)V

    .line 63
    .line 64
    .line 65
    :cond_3
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerView;->d()V

    .line 66
    .line 67
    .line 68
    :cond_4
    if-nez v3, :cond_5

    .line 69
    .line 70
    return-void

    .line 71
    :cond_5
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerView;->c()Z

    .line 72
    .line 73
    .line 74
    move-result p1

    .line 75
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerView;->b()Z

    .line 76
    .line 77
    .line 78
    move-result v3

    .line 79
    if-nez p1, :cond_7

    .line 80
    .line 81
    if-nez v3, :cond_7

    .line 82
    .line 83
    if-eqz v8, :cond_6

    .line 84
    .line 85
    invoke-virtual {v8, v2}, Landroid/view/View;->setVisibility(I)V

    .line 86
    .line 87
    .line 88
    :cond_6
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerView;->d()V

    .line 89
    .line 90
    .line 91
    :cond_7
    iget-object v4, p0, Landroidx/media3/ui/PlayerView;->m:Landroid/widget/ImageView;

    .line 92
    .line 93
    if-eqz v8, :cond_9

    .line 94
    .line 95
    invoke-virtual {v8}, Landroid/view/View;->getVisibility()I

    .line 96
    .line 97
    .line 98
    move-result v9

    .line 99
    if-ne v9, v6, :cond_9

    .line 100
    .line 101
    if-nez v4, :cond_8

    .line 102
    .line 103
    goto :goto_1

    .line 104
    :cond_8
    invoke-virtual {v4}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    .line 105
    .line 106
    .line 107
    move-result-object v9

    .line 108
    if-eqz v9, :cond_9

    .line 109
    .line 110
    invoke-virtual {v9}, Landroid/graphics/drawable/Drawable;->getAlpha()I

    .line 111
    .line 112
    .line 113
    move-result v9

    .line 114
    if-eqz v9, :cond_9

    .line 115
    .line 116
    goto :goto_2

    .line 117
    :cond_9
    :goto_1
    const/4 v1, 0x0

    .line 118
    :goto_2
    if-eqz v3, :cond_b

    .line 119
    .line 120
    if-nez p1, :cond_b

    .line 121
    .line 122
    if-eqz v1, :cond_b

    .line 123
    .line 124
    if-eqz v8, :cond_a

    .line 125
    .line 126
    invoke-virtual {v8, v2}, Landroid/view/View;->setVisibility(I)V

    .line 127
    .line 128
    .line 129
    :cond_a
    if-eqz v4, :cond_c

    .line 130
    .line 131
    invoke-virtual {v4, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 132
    .line 133
    .line 134
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerView;->p()V

    .line 135
    .line 136
    .line 137
    goto :goto_3

    .line 138
    :cond_b
    if-eqz p1, :cond_c

    .line 139
    .line 140
    if-nez v3, :cond_c

    .line 141
    .line 142
    if-eqz v1, :cond_c

    .line 143
    .line 144
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerView;->d()V

    .line 145
    .line 146
    .line 147
    :cond_c
    :goto_3
    if-nez p1, :cond_11

    .line 148
    .line 149
    if-nez v3, :cond_11

    .line 150
    .line 151
    iget p1, p0, Landroidx/media3/ui/PlayerView;->C:I

    .line 152
    .line 153
    if-eqz p1, :cond_11

    .line 154
    .line 155
    invoke-static {v7}, LY/l;->j(Ljava/lang/Object;)V

    .line 156
    .line 157
    .line 158
    if-eqz v0, :cond_f

    .line 159
    .line 160
    const/16 p1, 0x12

    .line 161
    .line 162
    move-object v1, v0

    .line 163
    check-cast v1, LB0/e;

    .line 164
    .line 165
    invoke-virtual {v1, p1}, LB0/e;->e(I)Z

    .line 166
    .line 167
    .line 168
    move-result p1

    .line 169
    if-nez p1, :cond_d

    .line 170
    .line 171
    goto :goto_4

    .line 172
    :cond_d
    check-cast v0, Ld0/D;

    .line 173
    .line 174
    invoke-virtual {v0}, Ld0/D;->d0()V

    .line 175
    .line 176
    .line 177
    iget-object p1, v0, Ld0/D;->O:LV/C;

    .line 178
    .line 179
    iget-object p1, p1, LV/C;->f:[B

    .line 180
    .line 181
    if-nez p1, :cond_e

    .line 182
    .line 183
    goto :goto_4

    .line 184
    :cond_e
    array-length v0, p1

    .line 185
    invoke-static {p1, v2, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    .line 186
    .line 187
    .line 188
    move-result-object p1

    .line 189
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    .line 190
    .line 191
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    .line 192
    .line 193
    .line 194
    move-result-object v1

    .line 195
    invoke-direct {v0, v1, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 196
    .line 197
    .line 198
    invoke-virtual {p0, v0}, Landroidx/media3/ui/PlayerView;->g(Landroid/graphics/drawable/Drawable;)Z

    .line 199
    .line 200
    .line 201
    move-result v2

    .line 202
    :cond_f
    :goto_4
    if-eqz v2, :cond_10

    .line 203
    .line 204
    return-void

    .line 205
    :cond_10
    iget-object p1, p0, Landroidx/media3/ui/PlayerView;->E:Landroid/graphics/drawable/Drawable;

    .line 206
    .line 207
    invoke-virtual {p0, p1}, Landroidx/media3/ui/PlayerView;->g(Landroid/graphics/drawable/Drawable;)Z

    .line 208
    .line 209
    .line 210
    move-result p1

    .line 211
    if-eqz p1, :cond_11

    .line 212
    .line 213
    return-void

    .line 214
    :cond_11
    if-eqz v7, :cond_12

    .line 215
    .line 216
    invoke-virtual {v7, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 217
    .line 218
    .line 219
    invoke-virtual {v7, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 220
    .line 221
    .line 222
    :cond_12
    return-void
.end method

.method public final onTrackballEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 1
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerView;->q()Z

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    if-eqz p1, :cond_1

    .line 6
    .line 7
    iget-object p1, p0, Landroidx/media3/ui/PlayerView;->y:LV/N;

    .line 8
    .line 9
    if-nez p1, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    const/4 p1, 0x1

    .line 13
    invoke-virtual {p0, p1}, Landroidx/media3/ui/PlayerView;->f(Z)V

    .line 14
    .line 15
    .line 16
    return p1

    .line 17
    :cond_1
    :goto_0
    const/4 p1, 0x0

    .line 18
    return p1
.end method

.method public final p()V
    .locals 5

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->m:Landroid/widget/ImageView;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    if-nez v1, :cond_1

    .line 11
    .line 12
    return-void

    .line 13
    :cond_1
    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    .line 14
    .line 15
    .line 16
    move-result v2

    .line 17
    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    .line 18
    .line 19
    .line 20
    move-result v1

    .line 21
    if-lez v2, :cond_5

    .line 22
    .line 23
    if-gtz v1, :cond_2

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_2
    int-to-float v2, v2

    .line 27
    int-to-float v1, v1

    .line 28
    div-float/2addr v2, v1

    .line 29
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    .line 30
    .line 31
    iget v3, p0, Landroidx/media3/ui/PlayerView;->D:I

    .line 32
    .line 33
    const/4 v4, 0x1

    .line 34
    if-ne v3, v4, :cond_3

    .line 35
    .line 36
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    .line 37
    .line 38
    .line 39
    move-result v1

    .line 40
    int-to-float v1, v1

    .line 41
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    .line 42
    .line 43
    .line 44
    move-result v2

    .line 45
    int-to-float v2, v2

    .line 46
    div-float v2, v1, v2

    .line 47
    .line 48
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    .line 49
    .line 50
    :cond_3
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    .line 51
    .line 52
    .line 53
    move-result v3

    .line 54
    if-nez v3, :cond_4

    .line 55
    .line 56
    iget-object v3, p0, Landroidx/media3/ui/PlayerView;->h:Landroidx/media3/ui/AspectRatioFrameLayout;

    .line 57
    .line 58
    if-eqz v3, :cond_4

    .line 59
    .line 60
    invoke-virtual {v3, v2}, Landroidx/media3/ui/AspectRatioFrameLayout;->setAspectRatio(F)V

    .line 61
    .line 62
    .line 63
    :cond_4
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 64
    .line 65
    .line 66
    :cond_5
    :goto_0
    return-void
.end method

.method public final performClick()Z
    .locals 1

    .line 1
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerView;->j()V

    .line 2
    .line 3
    .line 4
    invoke-super {p0}, Landroid/widget/FrameLayout;->performClick()Z

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    return v0
.end method

.method public final q()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Landroidx/media3/ui/PlayerView;->z:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->r:Le1/r;

    .line 6
    .line 7
    invoke-static {v0}, LY/l;->j(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    const/4 v0, 0x1

    .line 11
    return v0

    .line 12
    :cond_0
    const/4 v0, 0x0

    .line 13
    return v0
.end method

.method public setArtworkDisplayMode(I)V
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    if-eqz p1, :cond_1

    .line 3
    .line 4
    iget-object v1, p0, Landroidx/media3/ui/PlayerView;->n:Landroid/widget/ImageView;

    .line 5
    .line 6
    if-eqz v1, :cond_0

    .line 7
    .line 8
    goto :goto_0

    .line 9
    :cond_0
    const/4 v1, 0x0

    .line 10
    goto :goto_1

    .line 11
    :cond_1
    :goto_0
    const/4 v1, 0x1

    .line 12
    :goto_1
    invoke-static {v1}, LY/l;->i(Z)V

    .line 13
    .line 14
    .line 15
    iget v1, p0, Landroidx/media3/ui/PlayerView;->C:I

    .line 16
    .line 17
    if-eq v1, p1, :cond_2

    .line 18
    .line 19
    iput p1, p0, Landroidx/media3/ui/PlayerView;->C:I

    .line 20
    .line 21
    invoke-virtual {p0, v0}, Landroidx/media3/ui/PlayerView;->o(Z)V

    .line 22
    .line 23
    .line 24
    :cond_2
    return-void
.end method

.method public setAspectRatioListener(Le1/a;)V
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->h:Landroidx/media3/ui/AspectRatioFrameLayout;

    .line 2
    .line 3
    invoke-static {v0}, LY/l;->j(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p1}, Landroidx/media3/ui/AspectRatioFrameLayout;->setAspectRatioListener(Le1/a;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public setControllerAnimationEnabled(Z)V
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->r:Le1/r;

    .line 2
    .line 3
    invoke-static {v0}, LY/l;->j(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p1}, Le1/r;->setAnimationEnabled(Z)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public setControllerAutoShow(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Landroidx/media3/ui/PlayerView;->J:Z

    .line 2
    .line 3
    return-void
.end method

.method public setControllerHideDuringAds(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Landroidx/media3/ui/PlayerView;->K:Z

    .line 2
    .line 3
    return-void
.end method

.method public setControllerHideOnTouch(Z)V
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->r:Le1/r;

    .line 2
    .line 3
    invoke-static {v0}, LY/l;->j(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    iput-boolean p1, p0, Landroidx/media3/ui/PlayerView;->L:Z

    .line 7
    .line 8
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerView;->m()V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public setControllerOnFullScreenModeChangedListener(Le1/h;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->r:Le1/r;

    .line 2
    .line 3
    invoke-static {v0}, LY/l;->j(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p1}, Le1/r;->setOnFullScreenModeChangedListener(Le1/h;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public setControllerShowTimeoutMs(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->r:Le1/r;

    .line 2
    .line 3
    invoke-static {v0}, LY/l;->j(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    iput p1, p0, Landroidx/media3/ui/PlayerView;->I:I

    .line 7
    .line 8
    invoke-virtual {v0}, Le1/r;->g()Z

    .line 9
    .line 10
    .line 11
    move-result p1

    .line 12
    if-eqz p1, :cond_0

    .line 13
    .line 14
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerView;->h()Z

    .line 15
    .line 16
    .line 17
    move-result p1

    .line 18
    invoke-virtual {p0, p1}, Landroidx/media3/ui/PlayerView;->i(Z)V

    .line 19
    .line 20
    .line 21
    :cond_0
    return-void
.end method

.method public setControllerVisibilityListener(Le1/A;)V
    .locals 0

    .line 1
    iput-object p1, p0, Landroidx/media3/ui/PlayerView;->A:Le1/A;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 2
    invoke-virtual {p0, p1}, Landroidx/media3/ui/PlayerView;->setControllerVisibilityListener(Le1/q;)V

    :cond_0
    return-void
.end method

.method public setControllerVisibilityListener(Le1/q;)V
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->r:Le1/r;

    invoke-static {v0}, LY/l;->j(Ljava/lang/Object;)V

    .line 4
    iget-object v1, p0, Landroidx/media3/ui/PlayerView;->B:Le1/q;

    if-ne v1, p1, :cond_0

    return-void

    .line 5
    :cond_0
    iget-object v0, v0, Le1/r;->j:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-eqz v1, :cond_1

    .line 6
    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 7
    :cond_1
    iput-object p1, p0, Landroidx/media3/ui/PlayerView;->B:Le1/q;

    if-eqz p1, :cond_2

    .line 8
    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    .line 9
    invoke-virtual {p0, p1}, Landroidx/media3/ui/PlayerView;->setControllerVisibilityListener(Le1/A;)V

    :cond_2
    return-void
.end method

.method public setCustomErrorMessage(Ljava/lang/CharSequence;)V
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->q:Landroid/widget/TextView;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    const/4 v0, 0x1

    .line 6
    goto :goto_0

    .line 7
    :cond_0
    const/4 v0, 0x0

    .line 8
    :goto_0
    invoke-static {v0}, LY/l;->i(Z)V

    .line 9
    .line 10
    .line 11
    iput-object p1, p0, Landroidx/media3/ui/PlayerView;->H:Ljava/lang/CharSequence;

    .line 12
    .line 13
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerView;->n()V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public setDefaultArtwork(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->E:Landroid/graphics/drawable/Drawable;

    .line 2
    .line 3
    if-eq v0, p1, :cond_0

    .line 4
    .line 5
    iput-object p1, p0, Landroidx/media3/ui/PlayerView;->E:Landroid/graphics/drawable/Drawable;

    .line 6
    .line 7
    const/4 p1, 0x0

    .line 8
    invoke-virtual {p0, p1}, Landroidx/media3/ui/PlayerView;->o(Z)V

    .line 9
    .line 10
    .line 11
    :cond_0
    return-void
.end method

.method public setEnableComposeSurfaceSyncWorkaround(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Landroidx/media3/ui/PlayerView;->M:Z

    .line 2
    .line 3
    return-void
.end method

.method public setErrorMessageProvider(LV/k;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "LV/k;",
            ")V"
        }
    .end annotation

    .line 1
    if-eqz p1, :cond_0

    .line 2
    .line 3
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerView;->n()V

    .line 4
    .line 5
    .line 6
    :cond_0
    return-void
.end method

.method public setFullscreenButtonClickListener(Le1/B;)V
    .locals 1

    .line 1
    iget-object p1, p0, Landroidx/media3/ui/PlayerView;->r:Le1/r;

    .line 2
    .line 3
    invoke-static {p1}, LY/l;->j(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->g:Le1/z;

    .line 7
    .line 8
    invoke-virtual {p1, v0}, Le1/r;->setOnFullScreenModeChangedListener(Le1/h;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public setFullscreenButtonState(Z)V
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->r:Le1/r;

    .line 2
    .line 3
    invoke-static {v0}, LY/l;->j(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p1}, Le1/r;->k(Z)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public setImageDisplayMode(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->m:Landroid/widget/ImageView;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    const/4 v0, 0x1

    .line 6
    goto :goto_0

    .line 7
    :cond_0
    const/4 v0, 0x0

    .line 8
    :goto_0
    invoke-static {v0}, LY/l;->i(Z)V

    .line 9
    .line 10
    .line 11
    iget v0, p0, Landroidx/media3/ui/PlayerView;->D:I

    .line 12
    .line 13
    if-eq v0, p1, :cond_1

    .line 14
    .line 15
    iput p1, p0, Landroidx/media3/ui/PlayerView;->D:I

    .line 16
    .line 17
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerView;->p()V

    .line 18
    .line 19
    .line 20
    :cond_1
    return-void
.end method

.method public setKeepContentOnPlayerReset(Z)V
    .locals 1

    .line 1
    iget-boolean v0, p0, Landroidx/media3/ui/PlayerView;->G:Z

    .line 2
    .line 3
    if-eq v0, p1, :cond_0

    .line 4
    .line 5
    iput-boolean p1, p0, Landroidx/media3/ui/PlayerView;->G:Z

    .line 6
    .line 7
    const/4 p1, 0x0

    .line 8
    invoke-virtual {p0, p1}, Landroidx/media3/ui/PlayerView;->o(Z)V

    .line 9
    .line 10
    .line 11
    :cond_0
    return-void
.end method

.method public setPlayer(LV/N;)V
    .locals 11

    .line 1
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    const/4 v2, 0x1

    .line 10
    const/4 v3, 0x0

    .line 11
    if-ne v0, v1, :cond_0

    .line 12
    .line 13
    const/4 v0, 0x1

    .line 14
    goto :goto_0

    .line 15
    :cond_0
    const/4 v0, 0x0

    .line 16
    :goto_0
    invoke-static {v0}, LY/l;->i(Z)V

    .line 17
    .line 18
    .line 19
    if-eqz p1, :cond_2

    .line 20
    .line 21
    move-object v0, p1

    .line 22
    check-cast v0, Ld0/D;

    .line 23
    .line 24
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    iget-object v0, v0, Ld0/D;->s:Landroid/os/Looper;

    .line 29
    .line 30
    if-ne v0, v1, :cond_1

    .line 31
    .line 32
    goto :goto_1

    .line 33
    :cond_1
    const/4 v0, 0x0

    .line 34
    goto :goto_2

    .line 35
    :cond_2
    :goto_1
    const/4 v0, 0x1

    .line 36
    :goto_2
    invoke-static {v0}, LY/l;->d(Z)V

    .line 37
    .line 38
    .line 39
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->y:LV/N;

    .line 40
    .line 41
    if-ne v0, p1, :cond_3

    .line 42
    .line 43
    return-void

    .line 44
    :cond_3
    iget-object v1, p0, Landroidx/media3/ui/PlayerView;->j:Landroid/view/View;

    .line 45
    .line 46
    const/16 v4, 0x1b

    .line 47
    .line 48
    iget-object v5, p0, Landroidx/media3/ui/PlayerView;->g:Le1/z;

    .line 49
    .line 50
    const/4 v6, 0x0

    .line 51
    if-eqz v0, :cond_7

    .line 52
    .line 53
    move-object v7, v0

    .line 54
    check-cast v7, Ld0/D;

    .line 55
    .line 56
    invoke-virtual {v7, v5}, Ld0/D;->P(LV/L;)V

    .line 57
    .line 58
    .line 59
    move-object v8, v0

    .line 60
    check-cast v8, LB0/e;

    .line 61
    .line 62
    invoke-virtual {v8, v4}, LB0/e;->e(I)Z

    .line 63
    .line 64
    .line 65
    move-result v8

    .line 66
    if-eqz v8, :cond_6

    .line 67
    .line 68
    instance-of v8, v1, Landroid/view/TextureView;

    .line 69
    .line 70
    if-eqz v8, :cond_4

    .line 71
    .line 72
    move-object v8, v1

    .line 73
    check-cast v8, Landroid/view/TextureView;

    .line 74
    .line 75
    invoke-virtual {v7}, Ld0/D;->d0()V

    .line 76
    .line 77
    .line 78
    if-eqz v8, :cond_6

    .line 79
    .line 80
    iget-object v9, v7, Ld0/D;->U:Landroid/view/TextureView;

    .line 81
    .line 82
    if-ne v8, v9, :cond_6

    .line 83
    .line 84
    invoke-virtual {v7}, Ld0/D;->r()V

    .line 85
    .line 86
    .line 87
    goto :goto_4

    .line 88
    :cond_4
    instance-of v8, v1, Landroid/view/SurfaceView;

    .line 89
    .line 90
    if-eqz v8, :cond_6

    .line 91
    .line 92
    move-object v8, v1

    .line 93
    check-cast v8, Landroid/view/SurfaceView;

    .line 94
    .line 95
    invoke-virtual {v7}, Ld0/D;->d0()V

    .line 96
    .line 97
    .line 98
    if-nez v8, :cond_5

    .line 99
    .line 100
    move-object v8, v6

    .line 101
    goto :goto_3

    .line 102
    :cond_5
    invoke-virtual {v8}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    .line 103
    .line 104
    .line 105
    move-result-object v8

    .line 106
    :goto_3
    invoke-virtual {v7}, Ld0/D;->d0()V

    .line 107
    .line 108
    .line 109
    if-eqz v8, :cond_6

    .line 110
    .line 111
    iget-object v9, v7, Ld0/D;->R:Landroid/view/SurfaceHolder;

    .line 112
    .line 113
    if-ne v8, v9, :cond_6

    .line 114
    .line 115
    invoke-virtual {v7}, Ld0/D;->r()V

    .line 116
    .line 117
    .line 118
    :cond_6
    :goto_4
    iget-object v7, p0, Landroidx/media3/ui/PlayerView;->v:Ljava/lang/Class;

    .line 119
    .line 120
    if-eqz v7, :cond_7

    .line 121
    .line 122
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 123
    .line 124
    .line 125
    move-result-object v8

    .line 126
    invoke-virtual {v7, v8}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 127
    .line 128
    .line 129
    move-result v7

    .line 130
    if-eqz v7, :cond_7

    .line 131
    .line 132
    :try_start_0
    iget-object v7, p0, Landroidx/media3/ui/PlayerView;->w:Ljava/lang/reflect/Method;

    .line 133
    .line 134
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 135
    .line 136
    .line 137
    new-array v8, v2, [Ljava/lang/Object;

    .line 138
    .line 139
    aput-object v6, v8, v3

    .line 140
    .line 141
    invoke-virtual {v7, v0, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    .line 142
    .line 143
    .line 144
    goto :goto_6

    .line 145
    :catch_0
    move-exception p1

    .line 146
    goto :goto_5

    .line 147
    :catch_1
    move-exception p1

    .line 148
    :goto_5
    new-instance v0, Ljava/lang/RuntimeException;

    .line 149
    .line 150
    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 151
    .line 152
    .line 153
    throw v0

    .line 154
    :cond_7
    :goto_6
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->o:Landroidx/media3/ui/SubtitleView;

    .line 155
    .line 156
    if-eqz v0, :cond_8

    .line 157
    .line 158
    invoke-virtual {v0, v6}, Landroidx/media3/ui/SubtitleView;->setCues(Ljava/util/List;)V

    .line 159
    .line 160
    .line 161
    :cond_8
    iput-object p1, p0, Landroidx/media3/ui/PlayerView;->y:LV/N;

    .line 162
    .line 163
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerView;->q()Z

    .line 164
    .line 165
    .line 166
    move-result v7

    .line 167
    iget-object v8, p0, Landroidx/media3/ui/PlayerView;->r:Le1/r;

    .line 168
    .line 169
    if-eqz v7, :cond_9

    .line 170
    .line 171
    invoke-virtual {v8, p1}, Le1/r;->setPlayer(LV/N;)V

    .line 172
    .line 173
    .line 174
    :cond_9
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerView;->l()V

    .line 175
    .line 176
    .line 177
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerView;->n()V

    .line 178
    .line 179
    .line 180
    invoke-virtual {p0, v2}, Landroidx/media3/ui/PlayerView;->o(Z)V

    .line 181
    .line 182
    .line 183
    if-eqz p1, :cond_1c

    .line 184
    .line 185
    move-object v7, p1

    .line 186
    check-cast v7, LB0/e;

    .line 187
    .line 188
    invoke-virtual {v7, v4}, LB0/e;->e(I)Z

    .line 189
    .line 190
    .line 191
    move-result v4

    .line 192
    if-eqz v4, :cond_1a

    .line 193
    .line 194
    instance-of v4, v1, Landroid/view/TextureView;

    .line 195
    .line 196
    if-eqz v4, :cond_e

    .line 197
    .line 198
    check-cast v1, Landroid/view/TextureView;

    .line 199
    .line 200
    move-object v4, p1

    .line 201
    check-cast v4, Ld0/D;

    .line 202
    .line 203
    invoke-virtual {v4}, Ld0/D;->d0()V

    .line 204
    .line 205
    .line 206
    if-nez v1, :cond_a

    .line 207
    .line 208
    invoke-virtual {v4}, Ld0/D;->r()V

    .line 209
    .line 210
    .line 211
    goto/16 :goto_9

    .line 212
    .line 213
    :cond_a
    invoke-virtual {v4}, Ld0/D;->Q()V

    .line 214
    .line 215
    .line 216
    iput-object v1, v4, Ld0/D;->U:Landroid/view/TextureView;

    .line 217
    .line 218
    invoke-virtual {v1}, Landroid/view/TextureView;->getSurfaceTextureListener()Landroid/view/TextureView$SurfaceTextureListener;

    .line 219
    .line 220
    .line 221
    move-result-object v8

    .line 222
    if-eqz v8, :cond_b

    .line 223
    .line 224
    const-string v8, "ExoPlayerImpl"

    .line 225
    .line 226
    const-string v9, "Replacing existing SurfaceTextureListener."

    .line 227
    .line 228
    invoke-static {v8, v9}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V

    .line 229
    .line 230
    .line 231
    :cond_b
    iget-object v8, v4, Ld0/D;->y:Ld0/A;

    .line 232
    .line 233
    invoke-virtual {v1, v8}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 234
    .line 235
    .line 236
    invoke-virtual {v1}, Landroid/view/TextureView;->isAvailable()Z

    .line 237
    .line 238
    .line 239
    move-result v8

    .line 240
    if-eqz v8, :cond_c

    .line 241
    .line 242
    invoke-virtual {v1}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    .line 243
    .line 244
    .line 245
    move-result-object v8

    .line 246
    goto :goto_7

    .line 247
    :cond_c
    move-object v8, v6

    .line 248
    :goto_7
    if-nez v8, :cond_d

    .line 249
    .line 250
    invoke-virtual {v4, v6}, Ld0/D;->X(Ljava/lang/Object;)V

    .line 251
    .line 252
    .line 253
    invoke-virtual {v4, v3, v3}, Ld0/D;->M(II)V

    .line 254
    .line 255
    .line 256
    goto/16 :goto_9

    .line 257
    .line 258
    :cond_d
    new-instance v6, Landroid/view/Surface;

    .line 259
    .line 260
    invoke-direct {v6, v8}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    .line 261
    .line 262
    .line 263
    invoke-virtual {v4, v6}, Ld0/D;->X(Ljava/lang/Object;)V

    .line 264
    .line 265
    .line 266
    iput-object v6, v4, Ld0/D;->Q:Landroid/view/Surface;

    .line 267
    .line 268
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    .line 269
    .line 270
    .line 271
    move-result v6

    .line 272
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    .line 273
    .line 274
    .line 275
    move-result v1

    .line 276
    invoke-virtual {v4, v6, v1}, Ld0/D;->M(II)V

    .line 277
    .line 278
    .line 279
    goto/16 :goto_9

    .line 280
    .line 281
    :cond_e
    instance-of v4, v1, Landroid/view/SurfaceView;

    .line 282
    .line 283
    if-eqz v4, :cond_14

    .line 284
    .line 285
    check-cast v1, Landroid/view/SurfaceView;

    .line 286
    .line 287
    move-object v4, p1

    .line 288
    check-cast v4, Ld0/D;

    .line 289
    .line 290
    invoke-virtual {v4}, Ld0/D;->d0()V

    .line 291
    .line 292
    .line 293
    instance-of v8, v1, Lt0/r;

    .line 294
    .line 295
    if-eqz v8, :cond_f

    .line 296
    .line 297
    invoke-virtual {v4}, Ld0/D;->Q()V

    .line 298
    .line 299
    .line 300
    invoke-virtual {v4, v1}, Ld0/D;->X(Ljava/lang/Object;)V

    .line 301
    .line 302
    .line 303
    invoke-virtual {v1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    .line 304
    .line 305
    .line 306
    move-result-object v1

    .line 307
    invoke-virtual {v4, v1}, Ld0/D;->T(Landroid/view/SurfaceHolder;)V

    .line 308
    .line 309
    .line 310
    goto/16 :goto_9

    .line 311
    .line 312
    :cond_f
    instance-of v8, v1, Lu0/k;

    .line 313
    .line 314
    iget-object v9, v4, Ld0/D;->y:Ld0/A;

    .line 315
    .line 316
    if-eqz v8, :cond_10

    .line 317
    .line 318
    invoke-virtual {v4}, Ld0/D;->Q()V

    .line 319
    .line 320
    .line 321
    move-object v6, v1

    .line 322
    check-cast v6, Lu0/k;

    .line 323
    .line 324
    iput-object v6, v4, Ld0/D;->S:Lu0/k;

    .line 325
    .line 326
    iget-object v6, v4, Ld0/D;->z:Ld0/B;

    .line 327
    .line 328
    invoke-virtual {v4, v6}, Ld0/D;->t(Ld0/c0;)Ld0/d0;

    .line 329
    .line 330
    .line 331
    move-result-object v6

    .line 332
    iget-boolean v8, v6, Ld0/d0;->g:Z

    .line 333
    .line 334
    xor-int/2addr v8, v2

    .line 335
    invoke-static {v8}, LY/l;->i(Z)V

    .line 336
    .line 337
    .line 338
    const/16 v8, 0x2710

    .line 339
    .line 340
    iput v8, v6, Ld0/d0;->d:I

    .line 341
    .line 342
    iget-object v8, v4, Ld0/D;->S:Lu0/k;

    .line 343
    .line 344
    iget-boolean v10, v6, Ld0/d0;->g:Z

    .line 345
    .line 346
    xor-int/2addr v10, v2

    .line 347
    invoke-static {v10}, LY/l;->i(Z)V

    .line 348
    .line 349
    .line 350
    iput-object v8, v6, Ld0/d0;->e:Ljava/lang/Object;

    .line 351
    .line 352
    invoke-virtual {v6}, Ld0/d0;->c()V

    .line 353
    .line 354
    .line 355
    iget-object v6, v4, Ld0/D;->S:Lu0/k;

    .line 356
    .line 357
    iget-object v6, v6, Lu0/k;->g:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 358
    .line 359
    invoke-virtual {v6, v9}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 360
    .line 361
    .line 362
    iget-object v6, v4, Ld0/D;->S:Lu0/k;

    .line 363
    .line 364
    invoke-virtual {v6}, Lu0/k;->getVideoSurface()Landroid/view/Surface;

    .line 365
    .line 366
    .line 367
    move-result-object v6

    .line 368
    invoke-virtual {v4, v6}, Ld0/D;->X(Ljava/lang/Object;)V

    .line 369
    .line 370
    .line 371
    invoke-virtual {v1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    .line 372
    .line 373
    .line 374
    move-result-object v1

    .line 375
    invoke-virtual {v4, v1}, Ld0/D;->T(Landroid/view/SurfaceHolder;)V

    .line 376
    .line 377
    .line 378
    goto :goto_9

    .line 379
    :cond_10
    if-nez v1, :cond_11

    .line 380
    .line 381
    move-object v1, v6

    .line 382
    goto :goto_8

    .line 383
    :cond_11
    invoke-virtual {v1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    .line 384
    .line 385
    .line 386
    move-result-object v1

    .line 387
    :goto_8
    invoke-virtual {v4}, Ld0/D;->d0()V

    .line 388
    .line 389
    .line 390
    if-nez v1, :cond_12

    .line 391
    .line 392
    invoke-virtual {v4}, Ld0/D;->r()V

    .line 393
    .line 394
    .line 395
    goto :goto_9

    .line 396
    :cond_12
    invoke-virtual {v4}, Ld0/D;->Q()V

    .line 397
    .line 398
    .line 399
    iput-boolean v2, v4, Ld0/D;->T:Z

    .line 400
    .line 401
    iput-object v1, v4, Ld0/D;->R:Landroid/view/SurfaceHolder;

    .line 402
    .line 403
    invoke-interface {v1, v9}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 404
    .line 405
    .line 406
    invoke-interface {v1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    .line 407
    .line 408
    .line 409
    move-result-object v8

    .line 410
    if-eqz v8, :cond_13

    .line 411
    .line 412
    invoke-virtual {v8}, Landroid/view/Surface;->isValid()Z

    .line 413
    .line 414
    .line 415
    move-result v9

    .line 416
    if-eqz v9, :cond_13

    .line 417
    .line 418
    invoke-virtual {v4, v8}, Ld0/D;->X(Ljava/lang/Object;)V

    .line 419
    .line 420
    .line 421
    invoke-interface {v1}, Landroid/view/SurfaceHolder;->getSurfaceFrame()Landroid/graphics/Rect;

    .line 422
    .line 423
    .line 424
    move-result-object v1

    .line 425
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    .line 426
    .line 427
    .line 428
    move-result v6

    .line 429
    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    .line 430
    .line 431
    .line 432
    move-result v1

    .line 433
    invoke-virtual {v4, v6, v1}, Ld0/D;->M(II)V

    .line 434
    .line 435
    .line 436
    goto :goto_9

    .line 437
    :cond_13
    invoke-virtual {v4, v6}, Ld0/D;->X(Ljava/lang/Object;)V

    .line 438
    .line 439
    .line 440
    invoke-virtual {v4, v3, v3}, Ld0/D;->M(II)V

    .line 441
    .line 442
    .line 443
    :cond_14
    :goto_9
    const/16 v1, 0x1e

    .line 444
    .line 445
    invoke-virtual {v7, v1}, LB0/e;->e(I)Z

    .line 446
    .line 447
    .line 448
    move-result v1

    .line 449
    if-eqz v1, :cond_19

    .line 450
    .line 451
    move-object v1, p1

    .line 452
    check-cast v1, Ld0/D;

    .line 453
    .line 454
    invoke-virtual {v1}, Ld0/D;->C()LV/a0;

    .line 455
    .line 456
    .line 457
    move-result-object v1

    .line 458
    const/4 v4, 0x0

    .line 459
    :goto_a
    iget-object v6, v1, LV/a0;->a:LG1/G;

    .line 460
    .line 461
    invoke-virtual {v6}, Ljava/util/AbstractCollection;->size()I

    .line 462
    .line 463
    .line 464
    move-result v8

    .line 465
    if-ge v4, v8, :cond_18

    .line 466
    .line 467
    invoke-interface {v6, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 468
    .line 469
    .line 470
    move-result-object v8

    .line 471
    check-cast v8, LV/Z;

    .line 472
    .line 473
    invoke-virtual {v8}, LV/Z;->a()I

    .line 474
    .line 475
    .line 476
    move-result v8

    .line 477
    const/4 v9, 0x2

    .line 478
    if-ne v8, v9, :cond_17

    .line 479
    .line 480
    invoke-interface {v6, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 481
    .line 482
    .line 483
    move-result-object v6

    .line 484
    check-cast v6, LV/Z;

    .line 485
    .line 486
    const/4 v8, 0x0

    .line 487
    :goto_b
    iget-object v9, v6, LV/Z;->d:[I

    .line 488
    .line 489
    array-length v9, v9

    .line 490
    if-ge v8, v9, :cond_16

    .line 491
    .line 492
    invoke-virtual {v6, v8}, LV/Z;->b(I)Z

    .line 493
    .line 494
    .line 495
    move-result v9

    .line 496
    if-eqz v9, :cond_15

    .line 497
    .line 498
    const/4 v6, 0x1

    .line 499
    goto :goto_c

    .line 500
    :cond_15
    add-int/2addr v8, v2

    .line 501
    goto :goto_b

    .line 502
    :cond_16
    const/4 v6, 0x0

    .line 503
    :goto_c
    if-eqz v6, :cond_17

    .line 504
    .line 505
    goto :goto_d

    .line 506
    :cond_17
    add-int/2addr v4, v2

    .line 507
    goto :goto_a

    .line 508
    :cond_18
    const/4 v2, 0x0

    .line 509
    :goto_d
    if-eqz v2, :cond_1a

    .line 510
    .line 511
    :cond_19
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerView;->k()V

    .line 512
    .line 513
    .line 514
    :cond_1a
    if-eqz v0, :cond_1b

    .line 515
    .line 516
    const/16 v1, 0x1c

    .line 517
    .line 518
    invoke-virtual {v7, v1}, LB0/e;->e(I)Z

    .line 519
    .line 520
    .line 521
    move-result v1

    .line 522
    if-eqz v1, :cond_1b

    .line 523
    .line 524
    move-object v1, p1

    .line 525
    check-cast v1, Ld0/D;

    .line 526
    .line 527
    invoke-virtual {v1}, Ld0/D;->d0()V

    .line 528
    .line 529
    .line 530
    iget-object v1, v1, Ld0/D;->a0:LX/c;

    .line 531
    .line 532
    iget-object v1, v1, LX/c;->a:LG1/G;

    .line 533
    .line 534
    invoke-virtual {v0, v1}, Landroidx/media3/ui/SubtitleView;->setCues(Ljava/util/List;)V

    .line 535
    .line 536
    .line 537
    :cond_1b
    move-object v0, p1

    .line 538
    check-cast v0, Ld0/D;

    .line 539
    .line 540
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 541
    .line 542
    .line 543
    iget-object v0, v0, Ld0/D;->l:LY/k;

    .line 544
    .line 545
    invoke-virtual {v0, v5}, LY/k;->a(Ljava/lang/Object;)V

    .line 546
    .line 547
    .line 548
    invoke-direct {p0, p1}, Landroidx/media3/ui/PlayerView;->setImageOutput(LV/N;)V

    .line 549
    .line 550
    .line 551
    invoke-virtual {p0, v3}, Landroidx/media3/ui/PlayerView;->f(Z)V

    .line 552
    .line 553
    .line 554
    goto :goto_e

    .line 555
    :cond_1c
    if-eqz v8, :cond_1d

    .line 556
    .line 557
    invoke-virtual {v8}, Le1/r;->f()V

    .line 558
    .line 559
    .line 560
    :cond_1d
    :goto_e
    return-void
.end method

.method public setRepeatToggleModes(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->r:Le1/r;

    .line 2
    .line 3
    invoke-static {v0}, LY/l;->j(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p1}, Le1/r;->setRepeatToggleModes(I)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public setResizeMode(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->h:Landroidx/media3/ui/AspectRatioFrameLayout;

    .line 2
    .line 3
    invoke-static {v0}, LY/l;->j(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p1}, Landroidx/media3/ui/AspectRatioFrameLayout;->setResizeMode(I)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public setShowBuffering(I)V
    .locals 1

    .line 1
    iget v0, p0, Landroidx/media3/ui/PlayerView;->F:I

    .line 2
    .line 3
    if-eq v0, p1, :cond_0

    .line 4
    .line 5
    iput p1, p0, Landroidx/media3/ui/PlayerView;->F:I

    .line 6
    .line 7
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerView;->l()V

    .line 8
    .line 9
    .line 10
    :cond_0
    return-void
.end method

.method public setShowFastForwardButton(Z)V
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->r:Le1/r;

    .line 2
    .line 3
    invoke-static {v0}, LY/l;->j(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p1}, Le1/r;->setShowFastForwardButton(Z)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public setShowMultiWindowTimeBar(Z)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->r:Le1/r;

    .line 2
    .line 3
    invoke-static {v0}, LY/l;->j(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p1}, Le1/r;->setShowMultiWindowTimeBar(Z)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public setShowNextButton(Z)V
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->r:Le1/r;

    .line 2
    .line 3
    invoke-static {v0}, LY/l;->j(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p1}, Le1/r;->setShowNextButton(Z)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public setShowPlayButtonIfPlaybackIsSuppressed(Z)V
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->r:Le1/r;

    .line 2
    .line 3
    invoke-static {v0}, LY/l;->j(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p1}, Le1/r;->setShowPlayButtonIfPlaybackIsSuppressed(Z)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public setShowPreviousButton(Z)V
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->r:Le1/r;

    .line 2
    .line 3
    invoke-static {v0}, LY/l;->j(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p1}, Le1/r;->setShowPreviousButton(Z)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public setShowRewindButton(Z)V
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->r:Le1/r;

    .line 2
    .line 3
    invoke-static {v0}, LY/l;->j(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p1}, Le1/r;->setShowRewindButton(Z)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public setShowShuffleButton(Z)V
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->r:Le1/r;

    .line 2
    .line 3
    invoke-static {v0}, LY/l;->j(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p1}, Le1/r;->setShowShuffleButton(Z)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public setShowSubtitleButton(Z)V
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->r:Le1/r;

    .line 2
    .line 3
    invoke-static {v0}, LY/l;->j(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p1}, Le1/r;->setShowSubtitleButton(Z)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public setShowVrButton(Z)V
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->r:Le1/r;

    .line 2
    .line 3
    invoke-static {v0}, LY/l;->j(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p1}, Le1/r;->setShowVrButton(Z)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public setShutterBackgroundColor(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->i:Landroid/view/View;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 6
    .line 7
    .line 8
    :cond_0
    return-void
.end method

.method public setUseArtwork(Z)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    xor-int/lit8 p1, p1, 0x1

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Landroidx/media3/ui/PlayerView;->setArtworkDisplayMode(I)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public setUseController(Z)V
    .locals 4

    .line 1
    const/4 v0, 0x1

    .line 2
    const/4 v1, 0x0

    .line 3
    iget-object v2, p0, Landroidx/media3/ui/PlayerView;->r:Le1/r;

    .line 4
    .line 5
    if-eqz p1, :cond_1

    .line 6
    .line 7
    if-eqz v2, :cond_0

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    const/4 v3, 0x0

    .line 11
    goto :goto_1

    .line 12
    :cond_1
    :goto_0
    const/4 v3, 0x1

    .line 13
    :goto_1
    invoke-static {v3}, LY/l;->i(Z)V

    .line 14
    .line 15
    .line 16
    if-nez p1, :cond_3

    .line 17
    .line 18
    invoke-virtual {p0}, Landroid/view/View;->hasOnClickListeners()Z

    .line 19
    .line 20
    .line 21
    move-result v3

    .line 22
    if-eqz v3, :cond_2

    .line 23
    .line 24
    goto :goto_2

    .line 25
    :cond_2
    const/4 v0, 0x0

    .line 26
    :cond_3
    :goto_2
    invoke-virtual {p0, v0}, Landroid/view/View;->setClickable(Z)V

    .line 27
    .line 28
    .line 29
    iget-boolean v0, p0, Landroidx/media3/ui/PlayerView;->z:Z

    .line 30
    .line 31
    if-ne v0, p1, :cond_4

    .line 32
    .line 33
    return-void

    .line 34
    :cond_4
    iput-boolean p1, p0, Landroidx/media3/ui/PlayerView;->z:Z

    .line 35
    .line 36
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerView;->q()Z

    .line 37
    .line 38
    .line 39
    move-result p1

    .line 40
    if-eqz p1, :cond_5

    .line 41
    .line 42
    iget-object p1, p0, Landroidx/media3/ui/PlayerView;->y:LV/N;

    .line 43
    .line 44
    invoke-virtual {v2, p1}, Le1/r;->setPlayer(LV/N;)V

    .line 45
    .line 46
    .line 47
    goto :goto_3

    .line 48
    :cond_5
    if-eqz v2, :cond_6

    .line 49
    .line 50
    invoke-virtual {v2}, Le1/r;->f()V

    .line 51
    .line 52
    .line 53
    const/4 p1, 0x0

    .line 54
    invoke-virtual {v2, p1}, Le1/r;->setPlayer(LV/N;)V

    .line 55
    .line 56
    .line 57
    :cond_6
    :goto_3
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerView;->m()V

    .line 58
    .line 59
    .line 60
    return-void
.end method

.method public setVisibility(I)V
    .locals 2

    .line 1
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Landroidx/media3/ui/PlayerView;->j:Landroid/view/View;

    .line 5
    .line 6
    instance-of v1, v0, Landroid/view/SurfaceView;

    .line 7
    .line 8
    if-eqz v1, :cond_0

    .line 9
    .line 10
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 11
    .line 12
    .line 13
    :cond_0
    return-void
.end method
