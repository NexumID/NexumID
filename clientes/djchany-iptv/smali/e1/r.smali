.class public final Le1/r;
.super Landroid/widget/FrameLayout;
.source "SourceFile"


# static fields
.field public static final G0:[F


# instance fields
.field public final A:Landroid/widget/ImageView;

.field public A0:[J

.field public final B:Landroid/widget/ImageView;

.field public B0:[Z

.field public final C:Landroid/widget/ImageView;

.field public final C0:[J

.field public final D:Landroid/widget/ImageView;

.field public final D0:[Z

.field public final E:Landroid/widget/ImageView;

.field public E0:J

.field public final F:Landroid/view/View;

.field public F0:Z

.field public final G:Landroid/view/View;

.field public final H:Landroid/view/View;

.field public final I:Landroid/widget/TextView;

.field public final J:Landroid/widget/TextView;

.field public final K:Le1/J;

.field public final L:Ljava/lang/StringBuilder;

.field public final M:Ljava/util/Formatter;

.field public final N:LV/Q;

.field public final O:LV/S;

.field public final P:LE/x;

.field public final Q:Landroid/graphics/drawable/Drawable;

.field public final R:Landroid/graphics/drawable/Drawable;

.field public final S:Landroid/graphics/drawable/Drawable;

.field public final T:Landroid/graphics/drawable/Drawable;

.field public final U:Landroid/graphics/drawable/Drawable;

.field public final V:Ljava/lang/String;

.field public final W:Ljava/lang/String;

.field public final a0:Ljava/lang/String;

.field public final b0:Landroid/graphics/drawable/Drawable;

.field public final c0:Landroid/graphics/drawable/Drawable;

.field public final d0:F

.field public final e0:F

.field public final f0:Ljava/lang/String;

.field public final g:Le1/w;

.field public final g0:Ljava/lang/String;

.field public final h:Landroid/content/res/Resources;

.field public final h0:Landroid/graphics/drawable/Drawable;

.field public final i:Le1/g;

.field public final i0:Landroid/graphics/drawable/Drawable;

.field public final j:Ljava/util/concurrent/CopyOnWriteArrayList;

.field public final j0:Ljava/lang/String;

.field public final k:Landroidx/recyclerview/widget/RecyclerView;

.field public final k0:Ljava/lang/String;

.field public final l:Le1/m;

.field public final l0:Landroid/graphics/drawable/Drawable;

.field public final m:Le1/j;

.field public final m0:Landroid/graphics/drawable/Drawable;

.field public final n:Le1/f;

.field public final n0:Ljava/lang/String;

.field public final o:Le1/f;

.field public final o0:Ljava/lang/String;

.field public final p:LE/d;

.field public p0:LV/N;

.field public final q:Landroid/widget/PopupWindow;

.field public q0:Le1/h;

.field public final r:I

.field public r0:Z

.field public final s:Landroid/widget/ImageView;

.field public s0:Z

.field public final t:Landroid/widget/ImageView;

.field public t0:Z

.field public final u:Landroid/widget/ImageView;

.field public u0:Z

.field public final v:Landroid/view/View;

.field public v0:Z

.field public final w:Landroid/view/View;

.field public w0:Z

.field public final x:Landroid/widget/TextView;

.field public x0:I

.field public final y:Landroid/widget/TextView;

.field public y0:I

.field public final z:Landroid/widget/ImageView;

.field public z0:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    const-string v0, "media3.ui"

    .line 2
    .line 3
    invoke-static {v0}, LV/A;->a(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    const/4 v0, 0x7

    .line 7
    new-array v0, v0, [F

    .line 8
    .line 9
    fill-array-data v0, :array_0

    .line 10
    .line 11
    .line 12
    sput-object v0, Le1/r;->G0:[F

    .line 13
    .line 14
    return-void

    .line 15
    :array_0
    .array-data 4
        0x3e800000    # 0.25f
        0x3f000000    # 0.5f
        0x3f400000    # 0.75f
        0x3f800000    # 1.0f
        0x3fa00000    # 1.25f
        0x3fc00000    # 1.5f
        0x40000000    # 2.0f
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 48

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
    const/16 v4, 0x9

    .line 8
    .line 9
    const/4 v9, 0x0

    .line 10
    const/4 v10, 0x0

    .line 11
    invoke-direct {v1, v0, v9, v10}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 12
    .line 13
    .line 14
    const/4 v11, 0x1

    .line 15
    iput-boolean v11, v1, Le1/r;->u0:Z

    .line 16
    .line 17
    const/16 v5, 0x1388

    .line 18
    .line 19
    iput v5, v1, Le1/r;->x0:I

    .line 20
    .line 21
    iput v10, v1, Le1/r;->z0:I

    .line 22
    .line 23
    const/16 v5, 0xc8

    .line 24
    .line 25
    iput v5, v1, Le1/r;->y0:I

    .line 26
    .line 27
    const v6, 0x7f0d002d

    .line 28
    .line 29
    .line 30
    const v7, 0x7f0800a9

    .line 31
    .line 32
    .line 33
    const v12, 0x7f0800a8

    .line 34
    .line 35
    .line 36
    const v13, 0x7f0800a5

    .line 37
    .line 38
    .line 39
    const v14, 0x7f0800b2

    .line 40
    .line 41
    .line 42
    const v15, 0x7f0800aa

    .line 43
    .line 44
    .line 45
    const v9, 0x7f0800b3

    .line 46
    .line 47
    .line 48
    const v3, 0x7f0800a4

    .line 49
    .line 50
    .line 51
    const v8, 0x7f0800a3

    .line 52
    .line 53
    .line 54
    if-eqz v2, :cond_0

    .line 55
    .line 56
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 57
    .line 58
    .line 59
    move-result-object v11

    .line 60
    sget-object v5, Le1/D;->c:[I

    .line 61
    .line 62
    invoke-virtual {v11, v2, v5, v10, v10}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    .line 63
    .line 64
    .line 65
    move-result-object v5

    .line 66
    const/4 v11, 0x6

    .line 67
    :try_start_0
    invoke-virtual {v5, v11, v6}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 68
    .line 69
    .line 70
    move-result v6

    .line 71
    const/16 v11, 0xc

    .line 72
    .line 73
    invoke-virtual {v5, v11, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 74
    .line 75
    .line 76
    move-result v7

    .line 77
    const/16 v11, 0xb

    .line 78
    .line 79
    invoke-virtual {v5, v11, v12}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 80
    .line 81
    .line 82
    move-result v12

    .line 83
    const/16 v11, 0xa

    .line 84
    .line 85
    invoke-virtual {v5, v11, v13}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 86
    .line 87
    .line 88
    move-result v13

    .line 89
    const/4 v11, 0x7

    .line 90
    invoke-virtual {v5, v11, v14}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 91
    .line 92
    .line 93
    move-result v14

    .line 94
    const/16 v11, 0xf

    .line 95
    .line 96
    invoke-virtual {v5, v11, v15}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 97
    .line 98
    .line 99
    move-result v15

    .line 100
    const/16 v11, 0x14

    .line 101
    .line 102
    invoke-virtual {v5, v11, v9}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 103
    .line 104
    .line 105
    move-result v9

    .line 106
    invoke-virtual {v5, v4, v3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 107
    .line 108
    .line 109
    move-result v3

    .line 110
    const/16 v11, 0x8

    .line 111
    .line 112
    invoke-virtual {v5, v11, v8}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 113
    .line 114
    .line 115
    move-result v8

    .line 116
    const/16 v11, 0x11

    .line 117
    .line 118
    const v4, 0x7f0800ac

    .line 119
    .line 120
    .line 121
    invoke-virtual {v5, v11, v4}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 122
    .line 123
    .line 124
    move-result v11

    .line 125
    const/16 v4, 0x12

    .line 126
    .line 127
    const v10, 0x7f0800ad

    .line 128
    .line 129
    .line 130
    invoke-virtual {v5, v4, v10}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 131
    .line 132
    .line 133
    move-result v4

    .line 134
    const/16 v10, 0x10

    .line 135
    .line 136
    move/from16 v18, v3

    .line 137
    .line 138
    const v3, 0x7f0800ab

    .line 139
    .line 140
    .line 141
    invoke-virtual {v5, v10, v3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 142
    .line 143
    .line 144
    move-result v3

    .line 145
    const/16 v10, 0x23

    .line 146
    .line 147
    move/from16 v19, v3

    .line 148
    .line 149
    const v3, 0x7f0800b1

    .line 150
    .line 151
    .line 152
    invoke-virtual {v5, v10, v3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 153
    .line 154
    .line 155
    move-result v3

    .line 156
    const/16 v10, 0x22

    .line 157
    .line 158
    move/from16 v20, v3

    .line 159
    .line 160
    const v3, 0x7f0800b0

    .line 161
    .line 162
    .line 163
    invoke-virtual {v5, v10, v3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 164
    .line 165
    .line 166
    move-result v3

    .line 167
    const/16 v10, 0x25

    .line 168
    .line 169
    move/from16 v21, v3

    .line 170
    .line 171
    const v3, 0x7f0800b6

    .line 172
    .line 173
    .line 174
    invoke-virtual {v5, v10, v3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 175
    .line 176
    .line 177
    move-result v3

    .line 178
    const/16 v10, 0x24

    .line 179
    .line 180
    move/from16 v22, v3

    .line 181
    .line 182
    const v3, 0x7f0800b5

    .line 183
    .line 184
    .line 185
    invoke-virtual {v5, v10, v3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 186
    .line 187
    .line 188
    move-result v3

    .line 189
    const/16 v10, 0x29

    .line 190
    .line 191
    move/from16 v23, v3

    .line 192
    .line 193
    const v3, 0x7f0800b7

    .line 194
    .line 195
    .line 196
    invoke-virtual {v5, v10, v3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 197
    .line 198
    .line 199
    move-result v3

    .line 200
    iget v10, v1, Le1/r;->x0:I

    .line 201
    .line 202
    move/from16 v24, v3

    .line 203
    .line 204
    const/16 v3, 0x20

    .line 205
    .line 206
    invoke-virtual {v5, v3, v10}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 207
    .line 208
    .line 209
    move-result v3

    .line 210
    iput v3, v1, Le1/r;->x0:I

    .line 211
    .line 212
    iget v3, v1, Le1/r;->z0:I

    .line 213
    .line 214
    const/16 v10, 0x13

    .line 215
    .line 216
    invoke-virtual {v5, v10, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 217
    .line 218
    .line 219
    move-result v3

    .line 220
    iput v3, v1, Le1/r;->z0:I

    .line 221
    .line 222
    const/16 v3, 0x1d

    .line 223
    .line 224
    const/4 v10, 0x1

    .line 225
    invoke-virtual {v5, v3, v10}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 226
    .line 227
    .line 228
    move-result v3

    .line 229
    move/from16 v25, v3

    .line 230
    .line 231
    const/16 v3, 0x1a

    .line 232
    .line 233
    invoke-virtual {v5, v3, v10}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 234
    .line 235
    .line 236
    move-result v3

    .line 237
    move/from16 v26, v3

    .line 238
    .line 239
    const/16 v3, 0x1c

    .line 240
    .line 241
    invoke-virtual {v5, v3, v10}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 242
    .line 243
    .line 244
    move-result v3

    .line 245
    move/from16 v27, v3

    .line 246
    .line 247
    const/16 v3, 0x1b

    .line 248
    .line 249
    invoke-virtual {v5, v3, v10}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 250
    .line 251
    .line 252
    move-result v3

    .line 253
    const/16 v10, 0x1e

    .line 254
    .line 255
    move/from16 v28, v3

    .line 256
    .line 257
    const/4 v3, 0x0

    .line 258
    invoke-virtual {v5, v10, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 259
    .line 260
    .line 261
    move-result v10

    .line 262
    move/from16 v29, v4

    .line 263
    .line 264
    const/16 v4, 0x1f

    .line 265
    .line 266
    invoke-virtual {v5, v4, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 267
    .line 268
    .line 269
    move-result v4

    .line 270
    move/from16 v30, v4

    .line 271
    .line 272
    const/16 v4, 0x21

    .line 273
    .line 274
    invoke-virtual {v5, v4, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 275
    .line 276
    .line 277
    move-result v4

    .line 278
    iget v3, v1, Le1/r;->y0:I

    .line 279
    .line 280
    move/from16 v31, v4

    .line 281
    .line 282
    const/16 v4, 0x26

    .line 283
    .line 284
    invoke-virtual {v5, v4, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 285
    .line 286
    .line 287
    move-result v3

    .line 288
    invoke-virtual {v1, v3}, Le1/r;->setTimeBarMinUpdateInterval(I)V

    .line 289
    .line 290
    .line 291
    const/4 v3, 0x1

    .line 292
    const/4 v4, 0x2

    .line 293
    invoke-virtual {v5, v4, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 294
    .line 295
    .line 296
    move-result v32
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 297
    invoke-virtual {v5}, Landroid/content/res/TypedArray;->recycle()V

    .line 298
    .line 299
    .line 300
    move/from16 v33, v11

    .line 301
    .line 302
    move/from16 v40, v12

    .line 303
    .line 304
    move v3, v13

    .line 305
    move/from16 v41, v14

    .line 306
    .line 307
    move v4, v15

    .line 308
    move/from16 v35, v19

    .line 309
    .line 310
    move/from16 v36, v20

    .line 311
    .line 312
    move/from16 v37, v21

    .line 313
    .line 314
    move/from16 v38, v22

    .line 315
    .line 316
    move/from16 v39, v23

    .line 317
    .line 318
    move/from16 v15, v25

    .line 319
    .line 320
    move/from16 v20, v27

    .line 321
    .line 322
    move/from16 v19, v28

    .line 323
    .line 324
    move/from16 v34, v29

    .line 325
    .line 326
    move/from16 v11, v31

    .line 327
    .line 328
    move/from16 v42, v32

    .line 329
    .line 330
    move v12, v7

    .line 331
    move v13, v8

    .line 332
    move v14, v9

    .line 333
    move/from16 v8, v18

    .line 334
    .line 335
    move/from16 v18, v24

    .line 336
    .line 337
    move/from16 v7, v26

    .line 338
    .line 339
    move/from16 v9, v30

    .line 340
    .line 341
    goto :goto_0

    .line 342
    :catchall_0
    move-exception v0

    .line 343
    invoke-virtual {v5}, Landroid/content/res/TypedArray;->recycle()V

    .line 344
    .line 345
    .line 346
    throw v0

    .line 347
    :cond_0
    const v3, 0x7f0800b7

    .line 348
    .line 349
    .line 350
    const v4, 0x7f0800ac

    .line 351
    .line 352
    .line 353
    const v5, 0x7f0800a4

    .line 354
    .line 355
    .line 356
    const v10, 0x7f0800ad

    .line 357
    .line 358
    .line 359
    const v11, 0x7f0800ab

    .line 360
    .line 361
    .line 362
    const v18, 0x7f0800b1

    .line 363
    .line 364
    .line 365
    const v19, 0x7f0800b0

    .line 366
    .line 367
    .line 368
    const v20, 0x7f0800b6

    .line 369
    .line 370
    .line 371
    const v21, 0x7f0800b5

    .line 372
    .line 373
    .line 374
    const v3, 0x7f0800a5

    .line 375
    .line 376
    .line 377
    const v4, 0x7f0800aa

    .line 378
    .line 379
    .line 380
    const/4 v7, 0x1

    .line 381
    const v8, 0x7f0800a4

    .line 382
    .line 383
    .line 384
    const/4 v9, 0x0

    .line 385
    const/4 v10, 0x0

    .line 386
    const/4 v11, 0x0

    .line 387
    const v12, 0x7f0800a9

    .line 388
    .line 389
    .line 390
    const v13, 0x7f0800a3

    .line 391
    .line 392
    .line 393
    const v14, 0x7f0800b3

    .line 394
    .line 395
    .line 396
    const/4 v15, 0x1

    .line 397
    const v18, 0x7f0800b7

    .line 398
    .line 399
    .line 400
    const/16 v19, 0x1

    .line 401
    .line 402
    const/16 v20, 0x1

    .line 403
    .line 404
    const v33, 0x7f0800ac

    .line 405
    .line 406
    .line 407
    const v34, 0x7f0800ad

    .line 408
    .line 409
    .line 410
    const v35, 0x7f0800ab

    .line 411
    .line 412
    .line 413
    const v36, 0x7f0800b1

    .line 414
    .line 415
    .line 416
    const v37, 0x7f0800b0

    .line 417
    .line 418
    .line 419
    const v38, 0x7f0800b6

    .line 420
    .line 421
    .line 422
    const v39, 0x7f0800b5

    .line 423
    .line 424
    .line 425
    const v40, 0x7f0800a8

    .line 426
    .line 427
    .line 428
    const v41, 0x7f0800b2

    .line 429
    .line 430
    .line 431
    const/16 v42, 0x1

    .line 432
    .line 433
    :goto_0
    invoke-static/range {p1 .. p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    .line 434
    .line 435
    .line 436
    move-result-object v5

    .line 437
    invoke-virtual {v5, v6, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 438
    .line 439
    .line 440
    const/high16 v5, 0x40000

    .line 441
    .line 442
    invoke-virtual {v1, v5}, Landroid/view/ViewGroup;->setDescendantFocusability(I)V

    .line 443
    .line 444
    .line 445
    new-instance v6, Le1/g;

    .line 446
    .line 447
    invoke-direct {v6, v1}, Le1/g;-><init>(Le1/r;)V

    .line 448
    .line 449
    .line 450
    iput-object v6, v1, Le1/r;->i:Le1/g;

    .line 451
    .line 452
    new-instance v5, Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 453
    .line 454
    invoke-direct {v5}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    .line 455
    .line 456
    .line 457
    iput-object v5, v1, Le1/r;->j:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 458
    .line 459
    new-instance v5, LV/Q;

    .line 460
    .line 461
    invoke-direct {v5}, LV/Q;-><init>()V

    .line 462
    .line 463
    .line 464
    iput-object v5, v1, Le1/r;->N:LV/Q;

    .line 465
    .line 466
    new-instance v5, LV/S;

    .line 467
    .line 468
    invoke-direct {v5}, LV/S;-><init>()V

    .line 469
    .line 470
    .line 471
    iput-object v5, v1, Le1/r;->O:LV/S;

    .line 472
    .line 473
    new-instance v5, Ljava/lang/StringBuilder;

    .line 474
    .line 475
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 476
    .line 477
    .line 478
    iput-object v5, v1, Le1/r;->L:Ljava/lang/StringBuilder;

    .line 479
    .line 480
    move/from16 v21, v7

    .line 481
    .line 482
    new-instance v7, Ljava/util/Formatter;

    .line 483
    .line 484
    move/from16 v22, v11

    .line 485
    .line 486
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    .line 487
    .line 488
    .line 489
    move-result-object v11

    .line 490
    invoke-direct {v7, v5, v11}, Ljava/util/Formatter;-><init>(Ljava/lang/Appendable;Ljava/util/Locale;)V

    .line 491
    .line 492
    .line 493
    iput-object v7, v1, Le1/r;->M:Ljava/util/Formatter;

    .line 494
    .line 495
    const/4 v5, 0x0

    .line 496
    new-array v7, v5, [J

    .line 497
    .line 498
    iput-object v7, v1, Le1/r;->A0:[J

    .line 499
    .line 500
    new-array v7, v5, [Z

    .line 501
    .line 502
    iput-object v7, v1, Le1/r;->B0:[Z

    .line 503
    .line 504
    new-array v7, v5, [J

    .line 505
    .line 506
    iput-object v7, v1, Le1/r;->C0:[J

    .line 507
    .line 508
    new-array v7, v5, [Z

    .line 509
    .line 510
    iput-object v7, v1, Le1/r;->D0:[Z

    .line 511
    .line 512
    new-instance v5, LE/x;

    .line 513
    .line 514
    const/16 v7, 0x9

    .line 515
    .line 516
    invoke-direct {v5, v7, v1}, LE/x;-><init>(ILjava/lang/Object;)V

    .line 517
    .line 518
    .line 519
    iput-object v5, v1, Le1/r;->P:LE/x;

    .line 520
    .line 521
    const v5, 0x7f0a0076

    .line 522
    .line 523
    .line 524
    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 525
    .line 526
    .line 527
    move-result-object v5

    .line 528
    check-cast v5, Landroid/widget/TextView;

    .line 529
    .line 530
    iput-object v5, v1, Le1/r;->I:Landroid/widget/TextView;

    .line 531
    .line 532
    const v5, 0x7f0a008a

    .line 533
    .line 534
    .line 535
    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 536
    .line 537
    .line 538
    move-result-object v5

    .line 539
    check-cast v5, Landroid/widget/TextView;

    .line 540
    .line 541
    iput-object v5, v1, Le1/r;->J:Landroid/widget/TextView;

    .line 542
    .line 543
    const v5, 0x7f0a0096

    .line 544
    .line 545
    .line 546
    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 547
    .line 548
    .line 549
    move-result-object v5

    .line 550
    check-cast v5, Landroid/widget/ImageView;

    .line 551
    .line 552
    iput-object v5, v1, Le1/r;->C:Landroid/widget/ImageView;

    .line 553
    .line 554
    if-eqz v5, :cond_1

    .line 555
    .line 556
    invoke-virtual {v5, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 557
    .line 558
    .line 559
    :cond_1
    const v5, 0x7f0a007c

    .line 560
    .line 561
    .line 562
    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 563
    .line 564
    .line 565
    move-result-object v5

    .line 566
    check-cast v5, Landroid/widget/ImageView;

    .line 567
    .line 568
    iput-object v5, v1, Le1/r;->D:Landroid/widget/ImageView;

    .line 569
    .line 570
    new-instance v7, LE1/b;

    .line 571
    .line 572
    const/4 v11, 0x4

    .line 573
    invoke-direct {v7, v11, v1}, LE1/b;-><init>(ILjava/lang/Object;)V

    .line 574
    .line 575
    .line 576
    if-nez v5, :cond_2

    .line 577
    .line 578
    goto :goto_1

    .line 579
    :cond_2
    const/16 v11, 0x8

    .line 580
    .line 581
    invoke-virtual {v5, v11}, Landroid/view/View;->setVisibility(I)V

    .line 582
    .line 583
    .line 584
    invoke-virtual {v5, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 585
    .line 586
    .line 587
    :goto_1
    const v5, 0x7f0a0081

    .line 588
    .line 589
    .line 590
    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 591
    .line 592
    .line 593
    move-result-object v5

    .line 594
    check-cast v5, Landroid/widget/ImageView;

    .line 595
    .line 596
    iput-object v5, v1, Le1/r;->E:Landroid/widget/ImageView;

    .line 597
    .line 598
    new-instance v7, LE1/b;

    .line 599
    .line 600
    const/4 v11, 0x4

    .line 601
    invoke-direct {v7, v11, v1}, LE1/b;-><init>(ILjava/lang/Object;)V

    .line 602
    .line 603
    .line 604
    if-nez v5, :cond_3

    .line 605
    .line 606
    goto :goto_2

    .line 607
    :cond_3
    const/16 v11, 0x8

    .line 608
    .line 609
    invoke-virtual {v5, v11}, Landroid/view/View;->setVisibility(I)V

    .line 610
    .line 611
    .line 612
    invoke-virtual {v5, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 613
    .line 614
    .line 615
    :goto_2
    const v5, 0x7f0a0091

    .line 616
    .line 617
    .line 618
    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 619
    .line 620
    .line 621
    move-result-object v5

    .line 622
    iput-object v5, v1, Le1/r;->F:Landroid/view/View;

    .line 623
    .line 624
    if-eqz v5, :cond_4

    .line 625
    .line 626
    invoke-virtual {v5, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 627
    .line 628
    .line 629
    :cond_4
    const v5, 0x7f0a0089

    .line 630
    .line 631
    .line 632
    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 633
    .line 634
    .line 635
    move-result-object v5

    .line 636
    iput-object v5, v1, Le1/r;->G:Landroid/view/View;

    .line 637
    .line 638
    if-eqz v5, :cond_5

    .line 639
    .line 640
    invoke-virtual {v5, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 641
    .line 642
    .line 643
    :cond_5
    const v5, 0x7f0a006c

    .line 644
    .line 645
    .line 646
    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 647
    .line 648
    .line 649
    move-result-object v5

    .line 650
    iput-object v5, v1, Le1/r;->H:Landroid/view/View;

    .line 651
    .line 652
    if-eqz v5, :cond_6

    .line 653
    .line 654
    invoke-virtual {v5, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 655
    .line 656
    .line 657
    :cond_6
    const v5, 0x7f0a008c

    .line 658
    .line 659
    .line 660
    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 661
    .line 662
    .line 663
    move-result-object v7

    .line 664
    check-cast v7, Le1/J;

    .line 665
    .line 666
    const v11, 0x7f0a008d

    .line 667
    .line 668
    .line 669
    invoke-virtual {v1, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 670
    .line 671
    .line 672
    move-result-object v11

    .line 673
    if-eqz v7, :cond_7

    .line 674
    .line 675
    iput-object v7, v1, Le1/r;->K:Le1/J;

    .line 676
    .line 677
    goto :goto_3

    .line 678
    :cond_7
    if-eqz v11, :cond_8

    .line 679
    .line 680
    new-instance v7, Le1/e;

    .line 681
    .line 682
    invoke-direct {v7, v0, v2}, Le1/e;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 683
    .line 684
    .line 685
    invoke-virtual {v7, v5}, Landroid/view/View;->setId(I)V

    .line 686
    .line 687
    .line 688
    invoke-virtual {v11}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 689
    .line 690
    .line 691
    move-result-object v2

    .line 692
    invoke-virtual {v7, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 693
    .line 694
    .line 695
    invoke-virtual {v11}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 696
    .line 697
    .line 698
    move-result-object v2

    .line 699
    check-cast v2, Landroid/view/ViewGroup;

    .line 700
    .line 701
    invoke-virtual {v2, v11}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    .line 702
    .line 703
    .line 704
    move-result v5

    .line 705
    invoke-virtual {v2, v11}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 706
    .line 707
    .line 708
    invoke-virtual {v2, v7, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 709
    .line 710
    .line 711
    iput-object v7, v1, Le1/r;->K:Le1/J;

    .line 712
    .line 713
    goto :goto_3

    .line 714
    :cond_8
    const/4 v2, 0x0

    .line 715
    iput-object v2, v1, Le1/r;->K:Le1/J;

    .line 716
    .line 717
    :goto_3
    iget-object v2, v1, Le1/r;->K:Le1/J;

    .line 718
    .line 719
    if-eqz v2, :cond_9

    .line 720
    .line 721
    check-cast v2, Le1/e;

    .line 722
    .line 723
    iget-object v2, v2, Le1/e;->D:Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 724
    .line 725
    invoke-virtual {v2, v6}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    .line 726
    .line 727
    .line 728
    :cond_9
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 729
    .line 730
    .line 731
    move-result-object v11

    .line 732
    iput-object v11, v1, Le1/r;->h:Landroid/content/res/Resources;

    .line 733
    .line 734
    const v2, 0x7f0a0088

    .line 735
    .line 736
    .line 737
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 738
    .line 739
    .line 740
    move-result-object v2

    .line 741
    check-cast v2, Landroid/widget/ImageView;

    .line 742
    .line 743
    iput-object v2, v1, Le1/r;->u:Landroid/widget/ImageView;

    .line 744
    .line 745
    if-eqz v2, :cond_a

    .line 746
    .line 747
    invoke-virtual {v2, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 748
    .line 749
    .line 750
    :cond_a
    const v2, 0x7f0a008b

    .line 751
    .line 752
    .line 753
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 754
    .line 755
    .line 756
    move-result-object v2

    .line 757
    move-object v7, v2

    .line 758
    check-cast v7, Landroid/widget/ImageView;

    .line 759
    .line 760
    iput-object v7, v1, Le1/r;->s:Landroid/widget/ImageView;

    .line 761
    .line 762
    if-eqz v7, :cond_b

    .line 763
    .line 764
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 765
    .line 766
    .line 767
    move-result-object v2

    .line 768
    invoke-virtual {v11, v4, v2}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    .line 769
    .line 770
    .line 771
    move-result-object v2

    .line 772
    invoke-virtual {v7, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 773
    .line 774
    .line 775
    invoke-virtual {v7, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 776
    .line 777
    .line 778
    :cond_b
    const v2, 0x7f0a0082

    .line 779
    .line 780
    .line 781
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 782
    .line 783
    .line 784
    move-result-object v2

    .line 785
    move-object v5, v2

    .line 786
    check-cast v5, Landroid/widget/ImageView;

    .line 787
    .line 788
    iput-object v5, v1, Le1/r;->t:Landroid/widget/ImageView;

    .line 789
    .line 790
    if-eqz v5, :cond_c

    .line 791
    .line 792
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 793
    .line 794
    .line 795
    move-result-object v2

    .line 796
    invoke-virtual {v11, v3, v2}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    .line 797
    .line 798
    .line 799
    move-result-object v2

    .line 800
    invoke-virtual {v5, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 801
    .line 802
    .line 803
    invoke-virtual {v5, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 804
    .line 805
    .line 806
    :cond_c
    sget-object v2, Lw/n;->a:Ljava/lang/ThreadLocal;

    .line 807
    .line 808
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->isRestricted()Z

    .line 809
    .line 810
    .line 811
    move-result v2

    .line 812
    if-eqz v2, :cond_d

    .line 813
    .line 814
    move-object/from16 v46, v5

    .line 815
    .line 816
    move-object/from16 v47, v6

    .line 817
    .line 818
    move/from16 v16, v9

    .line 819
    .line 820
    move/from16 v43, v18

    .line 821
    .line 822
    move/from16 v44, v19

    .line 823
    .line 824
    move/from16 v45, v20

    .line 825
    .line 826
    move/from16 v0, v21

    .line 827
    .line 828
    const/4 v2, 0x0

    .line 829
    move-object v9, v7

    .line 830
    goto :goto_4

    .line 831
    :cond_d
    new-instance v4, Landroid/util/TypedValue;

    .line 832
    .line 833
    invoke-direct {v4}, Landroid/util/TypedValue;-><init>()V

    .line 834
    .line 835
    .line 836
    const/16 v16, 0x0

    .line 837
    .line 838
    const/16 v23, 0x0

    .line 839
    .line 840
    const/high16 v3, 0x7f090000

    .line 841
    .line 842
    const/16 v24, 0x0

    .line 843
    .line 844
    move-object/from16 v2, p1

    .line 845
    .line 846
    move/from16 v43, v18

    .line 847
    .line 848
    move/from16 v44, v19

    .line 849
    .line 850
    move-object/from16 v46, v5

    .line 851
    .line 852
    move/from16 v45, v20

    .line 853
    .line 854
    move/from16 v5, v16

    .line 855
    .line 856
    move-object/from16 v47, v6

    .line 857
    .line 858
    move-object/from16 v6, v24

    .line 859
    .line 860
    move/from16 v16, v9

    .line 861
    .line 862
    move/from16 v0, v21

    .line 863
    .line 864
    move-object v9, v7

    .line 865
    move/from16 v7, v23

    .line 866
    .line 867
    invoke-static/range {v2 .. v7}, Lw/n;->b(Landroid/content/Context;ILandroid/util/TypedValue;ILP0/e;Z)Landroid/graphics/Typeface;

    .line 868
    .line 869
    .line 870
    move-result-object v2

    .line 871
    :goto_4
    const v3, 0x7f0a008f

    .line 872
    .line 873
    .line 874
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 875
    .line 876
    .line 877
    move-result-object v3

    .line 878
    check-cast v3, Landroid/widget/ImageView;

    .line 879
    .line 880
    const v4, 0x7f0a0090

    .line 881
    .line 882
    .line 883
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 884
    .line 885
    .line 886
    move-result-object v4

    .line 887
    check-cast v4, Landroid/widget/TextView;

    .line 888
    .line 889
    if-eqz v3, :cond_e

    .line 890
    .line 891
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 892
    .line 893
    .line 894
    move-result-object v4

    .line 895
    invoke-virtual {v11, v14, v4}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    .line 896
    .line 897
    .line 898
    move-result-object v4

    .line 899
    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 900
    .line 901
    .line 902
    iput-object v3, v1, Le1/r;->w:Landroid/view/View;

    .line 903
    .line 904
    const/4 v3, 0x0

    .line 905
    iput-object v3, v1, Le1/r;->y:Landroid/widget/TextView;

    .line 906
    .line 907
    goto :goto_5

    .line 908
    :cond_e
    const/4 v3, 0x0

    .line 909
    if-eqz v4, :cond_f

    .line 910
    .line 911
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 912
    .line 913
    .line 914
    iput-object v4, v1, Le1/r;->y:Landroid/widget/TextView;

    .line 915
    .line 916
    iput-object v4, v1, Le1/r;->w:Landroid/view/View;

    .line 917
    .line 918
    goto :goto_5

    .line 919
    :cond_f
    iput-object v3, v1, Le1/r;->y:Landroid/widget/TextView;

    .line 920
    .line 921
    iput-object v3, v1, Le1/r;->w:Landroid/view/View;

    .line 922
    .line 923
    :goto_5
    iget-object v3, v1, Le1/r;->w:Landroid/view/View;

    .line 924
    .line 925
    move-object/from16 v4, v47

    .line 926
    .line 927
    if-eqz v3, :cond_10

    .line 928
    .line 929
    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 930
    .line 931
    .line 932
    :cond_10
    const v3, 0x7f0a007a

    .line 933
    .line 934
    .line 935
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 936
    .line 937
    .line 938
    move-result-object v3

    .line 939
    check-cast v3, Landroid/widget/ImageView;

    .line 940
    .line 941
    const v5, 0x7f0a007b

    .line 942
    .line 943
    .line 944
    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 945
    .line 946
    .line 947
    move-result-object v5

    .line 948
    check-cast v5, Landroid/widget/TextView;

    .line 949
    .line 950
    if-eqz v3, :cond_11

    .line 951
    .line 952
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 953
    .line 954
    .line 955
    move-result-object v2

    .line 956
    move/from16 v14, v41

    .line 957
    .line 958
    invoke-virtual {v11, v14, v2}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    .line 959
    .line 960
    .line 961
    move-result-object v2

    .line 962
    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 963
    .line 964
    .line 965
    iput-object v3, v1, Le1/r;->v:Landroid/view/View;

    .line 966
    .line 967
    const/4 v3, 0x0

    .line 968
    iput-object v3, v1, Le1/r;->x:Landroid/widget/TextView;

    .line 969
    .line 970
    goto :goto_6

    .line 971
    :cond_11
    const/4 v3, 0x0

    .line 972
    if-eqz v5, :cond_12

    .line 973
    .line 974
    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 975
    .line 976
    .line 977
    iput-object v5, v1, Le1/r;->x:Landroid/widget/TextView;

    .line 978
    .line 979
    iput-object v5, v1, Le1/r;->v:Landroid/view/View;

    .line 980
    .line 981
    goto :goto_6

    .line 982
    :cond_12
    iput-object v3, v1, Le1/r;->x:Landroid/widget/TextView;

    .line 983
    .line 984
    iput-object v3, v1, Le1/r;->v:Landroid/view/View;

    .line 985
    .line 986
    :goto_6
    iget-object v2, v1, Le1/r;->v:Landroid/view/View;

    .line 987
    .line 988
    if-eqz v2, :cond_13

    .line 989
    .line 990
    invoke-virtual {v2, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 991
    .line 992
    .line 993
    :cond_13
    const v2, 0x7f0a008e

    .line 994
    .line 995
    .line 996
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 997
    .line 998
    .line 999
    move-result-object v2

    .line 1000
    check-cast v2, Landroid/widget/ImageView;

    .line 1001
    .line 1002
    iput-object v2, v1, Le1/r;->z:Landroid/widget/ImageView;

    .line 1003
    .line 1004
    if-eqz v2, :cond_14

    .line 1005
    .line 1006
    invoke-virtual {v2, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1007
    .line 1008
    .line 1009
    :cond_14
    const v3, 0x7f0a0093

    .line 1010
    .line 1011
    .line 1012
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 1013
    .line 1014
    .line 1015
    move-result-object v3

    .line 1016
    check-cast v3, Landroid/widget/ImageView;

    .line 1017
    .line 1018
    iput-object v3, v1, Le1/r;->A:Landroid/widget/ImageView;

    .line 1019
    .line 1020
    if-eqz v3, :cond_15

    .line 1021
    .line 1022
    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1023
    .line 1024
    .line 1025
    :cond_15
    const v5, 0x7f0b0005

    .line 1026
    .line 1027
    .line 1028
    invoke-virtual {v11, v5}, Landroid/content/res/Resources;->getInteger(I)I

    .line 1029
    .line 1030
    .line 1031
    move-result v5

    .line 1032
    int-to-float v5, v5

    .line 1033
    const/high16 v6, 0x42c80000    # 100.0f

    .line 1034
    .line 1035
    div-float/2addr v5, v6

    .line 1036
    iput v5, v1, Le1/r;->d0:F

    .line 1037
    .line 1038
    const v5, 0x7f0b0004

    .line 1039
    .line 1040
    .line 1041
    invoke-virtual {v11, v5}, Landroid/content/res/Resources;->getInteger(I)I

    .line 1042
    .line 1043
    .line 1044
    move-result v5

    .line 1045
    int-to-float v5, v5

    .line 1046
    div-float/2addr v5, v6

    .line 1047
    iput v5, v1, Le1/r;->e0:F

    .line 1048
    .line 1049
    const v5, 0x7f0a009b

    .line 1050
    .line 1051
    .line 1052
    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 1053
    .line 1054
    .line 1055
    move-result-object v5

    .line 1056
    check-cast v5, Landroid/widget/ImageView;

    .line 1057
    .line 1058
    iput-object v5, v1, Le1/r;->B:Landroid/widget/ImageView;

    .line 1059
    .line 1060
    if-eqz v5, :cond_16

    .line 1061
    .line 1062
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 1063
    .line 1064
    .line 1065
    move-result-object v6

    .line 1066
    move/from16 v7, v43

    .line 1067
    .line 1068
    invoke-virtual {v11, v7, v6}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    .line 1069
    .line 1070
    .line 1071
    move-result-object v6

    .line 1072
    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1073
    .line 1074
    .line 1075
    const/4 v6, 0x0

    .line 1076
    invoke-virtual {v1, v5, v6}, Le1/r;->j(Landroid/view/View;Z)V

    .line 1077
    .line 1078
    .line 1079
    :cond_16
    new-instance v6, Le1/w;

    .line 1080
    .line 1081
    invoke-direct {v6, v1}, Le1/w;-><init>(Le1/r;)V

    .line 1082
    .line 1083
    .line 1084
    iput-object v6, v1, Le1/r;->g:Le1/w;

    .line 1085
    .line 1086
    move/from16 v7, v42

    .line 1087
    .line 1088
    iput-boolean v7, v6, Le1/w;->C:Z

    .line 1089
    .line 1090
    const v7, 0x7f110030

    .line 1091
    .line 1092
    .line 1093
    invoke-virtual {v11, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 1094
    .line 1095
    .line 1096
    move-result-object v7

    .line 1097
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 1098
    .line 1099
    .line 1100
    move-result-object v14

    .line 1101
    move-object/from16 p2, v2

    .line 1102
    .line 1103
    const v2, 0x7f0800b4

    .line 1104
    .line 1105
    .line 1106
    invoke-virtual {v11, v2, v14}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    .line 1107
    .line 1108
    .line 1109
    move-result-object v2

    .line 1110
    const v14, 0x7f110051

    .line 1111
    .line 1112
    .line 1113
    invoke-virtual {v11, v14}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 1114
    .line 1115
    .line 1116
    move-result-object v14

    .line 1117
    filled-new-array {v7, v14}, [Ljava/lang/String;

    .line 1118
    .line 1119
    .line 1120
    move-result-object v7

    .line 1121
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 1122
    .line 1123
    .line 1124
    move-result-object v14

    .line 1125
    move-object/from16 v18, v5

    .line 1126
    .line 1127
    const v5, 0x7f0800a0

    .line 1128
    .line 1129
    .line 1130
    invoke-virtual {v11, v5, v14}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    .line 1131
    .line 1132
    .line 1133
    move-result-object v5

    .line 1134
    const/4 v14, 0x2

    .line 1135
    new-array v14, v14, [Landroid/graphics/drawable/Drawable;

    .line 1136
    .line 1137
    const/16 v17, 0x0

    .line 1138
    .line 1139
    aput-object v2, v14, v17

    .line 1140
    .line 1141
    const/4 v2, 0x1

    .line 1142
    aput-object v5, v14, v2

    .line 1143
    .line 1144
    new-instance v2, Le1/m;

    .line 1145
    .line 1146
    invoke-direct {v2, v1, v7, v14}, Le1/m;-><init>(Le1/r;[Ljava/lang/String;[Landroid/graphics/drawable/Drawable;)V

    .line 1147
    .line 1148
    .line 1149
    iput-object v2, v1, Le1/r;->l:Le1/m;

    .line 1150
    .line 1151
    const v5, 0x7f07006a

    .line 1152
    .line 1153
    .line 1154
    invoke-virtual {v11, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    .line 1155
    .line 1156
    .line 1157
    move-result v5

    .line 1158
    iput v5, v1, Le1/r;->r:I

    .line 1159
    .line 1160
    invoke-static/range {p1 .. p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    .line 1161
    .line 1162
    .line 1163
    move-result-object v5

    .line 1164
    const v7, 0x7f0d002f

    .line 1165
    .line 1166
    .line 1167
    const/4 v14, 0x0

    .line 1168
    invoke-virtual {v5, v7, v14}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 1169
    .line 1170
    .line 1171
    move-result-object v5

    .line 1172
    check-cast v5, Landroidx/recyclerview/widget/RecyclerView;

    .line 1173
    .line 1174
    iput-object v5, v1, Le1/r;->k:Landroidx/recyclerview/widget/RecyclerView;

    .line 1175
    .line 1176
    invoke-virtual {v5, v2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Lh1/y;)V

    .line 1177
    .line 1178
    .line 1179
    new-instance v2, Landroidx/recyclerview/widget/LinearLayoutManager;

    .line 1180
    .line 1181
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 1182
    .line 1183
    .line 1184
    const/4 v7, 0x1

    .line 1185
    invoke-direct {v2, v7}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(I)V

    .line 1186
    .line 1187
    .line 1188
    invoke-virtual {v5, v2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Lh1/F;)V

    .line 1189
    .line 1190
    .line 1191
    new-instance v2, Landroid/widget/PopupWindow;

    .line 1192
    .line 1193
    const/4 v14, -0x2

    .line 1194
    invoke-direct {v2, v5, v14, v14, v7}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V

    .line 1195
    .line 1196
    .line 1197
    iput-object v2, v1, Le1/r;->q:Landroid/widget/PopupWindow;

    .line 1198
    .line 1199
    sget v5, LY/x;->a:I

    .line 1200
    .line 1201
    const/16 v14, 0x17

    .line 1202
    .line 1203
    if-ge v5, v14, :cond_17

    .line 1204
    .line 1205
    new-instance v5, Landroid/graphics/drawable/ColorDrawable;

    .line 1206
    .line 1207
    const/4 v14, 0x0

    .line 1208
    invoke-direct {v5, v14}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 1209
    .line 1210
    .line 1211
    invoke-virtual {v2, v5}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1212
    .line 1213
    .line 1214
    :cond_17
    invoke-virtual {v2, v4}, Landroid/widget/PopupWindow;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    .line 1215
    .line 1216
    .line 1217
    iput-boolean v7, v1, Le1/r;->F0:Z

    .line 1218
    .line 1219
    new-instance v2, LE/d;

    .line 1220
    .line 1221
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    .line 1222
    .line 1223
    .line 1224
    move-result-object v4

    .line 1225
    invoke-direct {v2, v4}, LE/d;-><init>(Landroid/content/res/Resources;)V

    .line 1226
    .line 1227
    .line 1228
    iput-object v2, v1, Le1/r;->p:LE/d;

    .line 1229
    .line 1230
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 1231
    .line 1232
    .line 1233
    move-result-object v2

    .line 1234
    move/from16 v4, v38

    .line 1235
    .line 1236
    invoke-virtual {v11, v4, v2}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    .line 1237
    .line 1238
    .line 1239
    move-result-object v2

    .line 1240
    iput-object v2, v1, Le1/r;->h0:Landroid/graphics/drawable/Drawable;

    .line 1241
    .line 1242
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 1243
    .line 1244
    .line 1245
    move-result-object v2

    .line 1246
    move/from16 v4, v39

    .line 1247
    .line 1248
    invoke-virtual {v11, v4, v2}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    .line 1249
    .line 1250
    .line 1251
    move-result-object v2

    .line 1252
    iput-object v2, v1, Le1/r;->i0:Landroid/graphics/drawable/Drawable;

    .line 1253
    .line 1254
    const v2, 0x7f110025

    .line 1255
    .line 1256
    .line 1257
    invoke-virtual {v11, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 1258
    .line 1259
    .line 1260
    move-result-object v2

    .line 1261
    iput-object v2, v1, Le1/r;->j0:Ljava/lang/String;

    .line 1262
    .line 1263
    const v2, 0x7f110024

    .line 1264
    .line 1265
    .line 1266
    invoke-virtual {v11, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 1267
    .line 1268
    .line 1269
    move-result-object v2

    .line 1270
    iput-object v2, v1, Le1/r;->k0:Ljava/lang/String;

    .line 1271
    .line 1272
    new-instance v2, Le1/f;

    .line 1273
    .line 1274
    const/4 v4, 0x1

    .line 1275
    invoke-direct {v2, v1, v4}, Le1/f;-><init>(Le1/r;I)V

    .line 1276
    .line 1277
    .line 1278
    iput-object v2, v1, Le1/r;->n:Le1/f;

    .line 1279
    .line 1280
    new-instance v2, Le1/f;

    .line 1281
    .line 1282
    const/4 v4, 0x0

    .line 1283
    invoke-direct {v2, v1, v4}, Le1/f;-><init>(Le1/r;I)V

    .line 1284
    .line 1285
    .line 1286
    iput-object v2, v1, Le1/r;->o:Le1/f;

    .line 1287
    .line 1288
    new-instance v2, Le1/j;

    .line 1289
    .line 1290
    const/high16 v5, 0x7f030000

    .line 1291
    .line 1292
    invoke-virtual {v11, v5}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    .line 1293
    .line 1294
    .line 1295
    move-result-object v5

    .line 1296
    sget-object v7, Le1/r;->G0:[F

    .line 1297
    .line 1298
    invoke-direct {v2, v1, v5, v7}, Le1/j;-><init>(Le1/r;[Ljava/lang/String;[F)V

    .line 1299
    .line 1300
    .line 1301
    iput-object v2, v1, Le1/r;->m:Le1/j;

    .line 1302
    .line 1303
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 1304
    .line 1305
    .line 1306
    move-result-object v2

    .line 1307
    invoke-virtual {v11, v12, v2}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    .line 1308
    .line 1309
    .line 1310
    move-result-object v2

    .line 1311
    iput-object v2, v1, Le1/r;->Q:Landroid/graphics/drawable/Drawable;

    .line 1312
    .line 1313
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 1314
    .line 1315
    .line 1316
    move-result-object v2

    .line 1317
    move/from16 v12, v40

    .line 1318
    .line 1319
    invoke-virtual {v11, v12, v2}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    .line 1320
    .line 1321
    .line 1322
    move-result-object v2

    .line 1323
    iput-object v2, v1, Le1/r;->R:Landroid/graphics/drawable/Drawable;

    .line 1324
    .line 1325
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 1326
    .line 1327
    .line 1328
    move-result-object v2

    .line 1329
    invoke-virtual {v11, v8, v2}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    .line 1330
    .line 1331
    .line 1332
    move-result-object v2

    .line 1333
    iput-object v2, v1, Le1/r;->l0:Landroid/graphics/drawable/Drawable;

    .line 1334
    .line 1335
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 1336
    .line 1337
    .line 1338
    move-result-object v2

    .line 1339
    invoke-virtual {v11, v13, v2}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    .line 1340
    .line 1341
    .line 1342
    move-result-object v2

    .line 1343
    iput-object v2, v1, Le1/r;->m0:Landroid/graphics/drawable/Drawable;

    .line 1344
    .line 1345
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 1346
    .line 1347
    .line 1348
    move-result-object v2

    .line 1349
    move/from16 v5, v33

    .line 1350
    .line 1351
    invoke-virtual {v11, v5, v2}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    .line 1352
    .line 1353
    .line 1354
    move-result-object v2

    .line 1355
    iput-object v2, v1, Le1/r;->S:Landroid/graphics/drawable/Drawable;

    .line 1356
    .line 1357
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 1358
    .line 1359
    .line 1360
    move-result-object v2

    .line 1361
    move/from16 v5, v34

    .line 1362
    .line 1363
    invoke-virtual {v11, v5, v2}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    .line 1364
    .line 1365
    .line 1366
    move-result-object v2

    .line 1367
    iput-object v2, v1, Le1/r;->T:Landroid/graphics/drawable/Drawable;

    .line 1368
    .line 1369
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 1370
    .line 1371
    .line 1372
    move-result-object v2

    .line 1373
    move/from16 v5, v35

    .line 1374
    .line 1375
    invoke-virtual {v11, v5, v2}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    .line 1376
    .line 1377
    .line 1378
    move-result-object v2

    .line 1379
    iput-object v2, v1, Le1/r;->U:Landroid/graphics/drawable/Drawable;

    .line 1380
    .line 1381
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 1382
    .line 1383
    .line 1384
    move-result-object v2

    .line 1385
    move/from16 v5, v36

    .line 1386
    .line 1387
    invoke-virtual {v11, v5, v2}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    .line 1388
    .line 1389
    .line 1390
    move-result-object v2

    .line 1391
    iput-object v2, v1, Le1/r;->b0:Landroid/graphics/drawable/Drawable;

    .line 1392
    .line 1393
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 1394
    .line 1395
    .line 1396
    move-result-object v2

    .line 1397
    move/from16 v5, v37

    .line 1398
    .line 1399
    invoke-virtual {v11, v5, v2}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    .line 1400
    .line 1401
    .line 1402
    move-result-object v2

    .line 1403
    iput-object v2, v1, Le1/r;->c0:Landroid/graphics/drawable/Drawable;

    .line 1404
    .line 1405
    const v2, 0x7f110029

    .line 1406
    .line 1407
    .line 1408
    invoke-virtual {v11, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 1409
    .line 1410
    .line 1411
    move-result-object v2

    .line 1412
    iput-object v2, v1, Le1/r;->n0:Ljava/lang/String;

    .line 1413
    .line 1414
    const v2, 0x7f110028

    .line 1415
    .line 1416
    .line 1417
    invoke-virtual {v11, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 1418
    .line 1419
    .line 1420
    move-result-object v2

    .line 1421
    iput-object v2, v1, Le1/r;->o0:Ljava/lang/String;

    .line 1422
    .line 1423
    const v2, 0x7f110033

    .line 1424
    .line 1425
    .line 1426
    invoke-virtual {v11, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 1427
    .line 1428
    .line 1429
    move-result-object v2

    .line 1430
    iput-object v2, v1, Le1/r;->V:Ljava/lang/String;

    .line 1431
    .line 1432
    const v2, 0x7f110034

    .line 1433
    .line 1434
    .line 1435
    invoke-virtual {v11, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 1436
    .line 1437
    .line 1438
    move-result-object v2

    .line 1439
    iput-object v2, v1, Le1/r;->W:Ljava/lang/String;

    .line 1440
    .line 1441
    const v2, 0x7f110032

    .line 1442
    .line 1443
    .line 1444
    invoke-virtual {v11, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 1445
    .line 1446
    .line 1447
    move-result-object v2

    .line 1448
    iput-object v2, v1, Le1/r;->a0:Ljava/lang/String;

    .line 1449
    .line 1450
    const v2, 0x7f11003a

    .line 1451
    .line 1452
    .line 1453
    invoke-virtual {v11, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 1454
    .line 1455
    .line 1456
    move-result-object v2

    .line 1457
    iput-object v2, v1, Le1/r;->f0:Ljava/lang/String;

    .line 1458
    .line 1459
    const v2, 0x7f110039

    .line 1460
    .line 1461
    .line 1462
    invoke-virtual {v11, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 1463
    .line 1464
    .line 1465
    move-result-object v2

    .line 1466
    iput-object v2, v1, Le1/r;->g0:Ljava/lang/String;

    .line 1467
    .line 1468
    const v2, 0x7f0a006e

    .line 1469
    .line 1470
    .line 1471
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 1472
    .line 1473
    .line 1474
    move-result-object v2

    .line 1475
    check-cast v2, Landroid/view/ViewGroup;

    .line 1476
    .line 1477
    const/4 v5, 0x1

    .line 1478
    invoke-virtual {v6, v2, v5}, Le1/w;->h(Landroid/view/View;Z)V

    .line 1479
    .line 1480
    .line 1481
    iget-object v2, v1, Le1/r;->v:Landroid/view/View;

    .line 1482
    .line 1483
    invoke-virtual {v6, v2, v0}, Le1/w;->h(Landroid/view/View;Z)V

    .line 1484
    .line 1485
    .line 1486
    iget-object v0, v1, Le1/r;->w:Landroid/view/View;

    .line 1487
    .line 1488
    invoke-virtual {v6, v0, v15}, Le1/w;->h(Landroid/view/View;Z)V

    .line 1489
    .line 1490
    .line 1491
    move/from16 v0, v45

    .line 1492
    .line 1493
    invoke-virtual {v6, v9, v0}, Le1/w;->h(Landroid/view/View;Z)V

    .line 1494
    .line 1495
    .line 1496
    move/from16 v0, v44

    .line 1497
    .line 1498
    move-object/from16 v2, v46

    .line 1499
    .line 1500
    invoke-virtual {v6, v2, v0}, Le1/w;->h(Landroid/view/View;Z)V

    .line 1501
    .line 1502
    .line 1503
    invoke-virtual {v6, v3, v10}, Le1/w;->h(Landroid/view/View;Z)V

    .line 1504
    .line 1505
    .line 1506
    iget-object v0, v1, Le1/r;->C:Landroid/widget/ImageView;

    .line 1507
    .line 1508
    move/from16 v2, v16

    .line 1509
    .line 1510
    invoke-virtual {v6, v0, v2}, Le1/w;->h(Landroid/view/View;Z)V

    .line 1511
    .line 1512
    .line 1513
    move-object/from16 v5, v18

    .line 1514
    .line 1515
    move/from16 v0, v22

    .line 1516
    .line 1517
    invoke-virtual {v6, v5, v0}, Le1/w;->h(Landroid/view/View;Z)V

    .line 1518
    .line 1519
    .line 1520
    iget v0, v1, Le1/r;->z0:I

    .line 1521
    .line 1522
    move-object/from16 v2, p2

    .line 1523
    .line 1524
    if-eqz v0, :cond_18

    .line 1525
    .line 1526
    const/4 v10, 0x1

    .line 1527
    goto :goto_7

    .line 1528
    :cond_18
    const/4 v10, 0x0

    .line 1529
    :goto_7
    invoke-virtual {v6, v2, v10}, Le1/w;->h(Landroid/view/View;Z)V

    .line 1530
    .line 1531
    .line 1532
    new-instance v0, LE1/A;

    .line 1533
    .line 1534
    const/4 v2, 0x1

    .line 1535
    invoke-direct {v0, v2, v1}, LE1/A;-><init>(ILjava/lang/Object;)V

    .line 1536
    .line 1537
    .line 1538
    invoke-virtual {v1, v0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 1539
    .line 1540
    .line 1541
    return-void
.end method

.method public static synthetic a(Le1/r;F)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Le1/r;->setPlaybackSpeed(F)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static b(LV/N;LV/S;)Z
    .locals 9

    .line 1
    check-cast p0, LB0/e;

    .line 2
    .line 3
    const/16 v0, 0x11

    .line 4
    .line 5
    invoke-virtual {p0, v0}, LB0/e;->e(I)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    const/4 v1, 0x0

    .line 10
    if-nez v0, :cond_0

    .line 11
    .line 12
    return v1

    .line 13
    :cond_0
    check-cast p0, Ld0/D;

    .line 14
    .line 15
    invoke-virtual {p0}, Ld0/D;->B()LV/T;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    invoke-virtual {p0}, LV/T;->o()I

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    const/4 v2, 0x1

    .line 24
    if-le v0, v2, :cond_4

    .line 25
    .line 26
    const/16 v3, 0x64

    .line 27
    .line 28
    if-le v0, v3, :cond_1

    .line 29
    .line 30
    goto :goto_1

    .line 31
    :cond_1
    const/4 v3, 0x0

    .line 32
    :goto_0
    if-ge v3, v0, :cond_3

    .line 33
    .line 34
    const-wide/16 v4, 0x0

    .line 35
    .line 36
    invoke-virtual {p0, v3, p1, v4, v5}, LV/T;->m(ILV/S;J)LV/S;

    .line 37
    .line 38
    .line 39
    move-result-object v4

    .line 40
    iget-wide v4, v4, LV/S;->m:J

    .line 41
    .line 42
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    .line 43
    .line 44
    .line 45
    .line 46
    .line 47
    cmp-long v8, v4, v6

    .line 48
    .line 49
    if-nez v8, :cond_2

    .line 50
    .line 51
    return v1

    .line 52
    :cond_2
    add-int/lit8 v3, v3, 0x1

    .line 53
    .line 54
    goto :goto_0

    .line 55
    :cond_3
    return v2

    .line 56
    :cond_4
    :goto_1
    return v1
.end method

.method private setPlaybackSpeed(F)V
    .locals 10

    .line 1
    iget-object v0, p0, Le1/r;->p0:LV/N;

    .line 2
    .line 3
    if-eqz v0, :cond_2

    .line 4
    .line 5
    const/16 v1, 0xd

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
    if-nez v0, :cond_0

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    iget-object v0, p0, Le1/r;->p0:LV/N;

    .line 17
    .line 18
    move-object v1, v0

    .line 19
    check-cast v1, Ld0/D;

    .line 20
    .line 21
    invoke-virtual {v1}, Ld0/D;->d0()V

    .line 22
    .line 23
    .line 24
    iget-object v0, v1, Ld0/D;->g0:Ld0/a0;

    .line 25
    .line 26
    iget-object v0, v0, Ld0/a0;->o:LV/I;

    .line 27
    .line 28
    new-instance v2, LV/I;

    .line 29
    .line 30
    iget v0, v0, LV/I;->b:F

    .line 31
    .line 32
    invoke-direct {v2, p1, v0}, LV/I;-><init>(FF)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {v1}, Ld0/D;->d0()V

    .line 36
    .line 37
    .line 38
    iget-object p1, v1, Ld0/D;->g0:Ld0/a0;

    .line 39
    .line 40
    iget-object p1, p1, Ld0/a0;->o:LV/I;

    .line 41
    .line 42
    invoke-virtual {p1, v2}, LV/I;->equals(Ljava/lang/Object;)Z

    .line 43
    .line 44
    .line 45
    move-result p1

    .line 46
    if-eqz p1, :cond_1

    .line 47
    .line 48
    goto :goto_0

    .line 49
    :cond_1
    iget-object p1, v1, Ld0/D;->g0:Ld0/a0;

    .line 50
    .line 51
    invoke-virtual {p1, v2}, Ld0/a0;->f(LV/I;)Ld0/a0;

    .line 52
    .line 53
    .line 54
    move-result-object p1

    .line 55
    iget v0, v1, Ld0/D;->H:I

    .line 56
    .line 57
    add-int/lit8 v0, v0, 0x1

    .line 58
    .line 59
    iput v0, v1, Ld0/D;->H:I

    .line 60
    .line 61
    iget-object v0, v1, Ld0/D;->k:Ld0/I;

    .line 62
    .line 63
    iget-object v0, v0, Ld0/I;->o:LY/u;

    .line 64
    .line 65
    const/4 v3, 0x4

    .line 66
    invoke-virtual {v0, v3, v2}, LY/u;->a(ILjava/lang/Object;)LY/t;

    .line 67
    .line 68
    .line 69
    move-result-object v0

    .line 70
    invoke-virtual {v0}, LY/t;->b()V

    .line 71
    .line 72
    .line 73
    const/4 v8, -0x1

    .line 74
    const/4 v9, 0x0

    .line 75
    const/4 v3, 0x0

    .line 76
    const/4 v4, 0x0

    .line 77
    const/4 v5, 0x5

    .line 78
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    .line 79
    .line 80
    .line 81
    .line 82
    .line 83
    move-object v2, p1

    .line 84
    invoke-virtual/range {v1 .. v9}, Ld0/D;->b0(Ld0/a0;IZIJIZ)V

    .line 85
    .line 86
    .line 87
    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method public final c(Landroid/view/KeyEvent;)Z
    .locals 12

    .line 1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    iget-object v1, p0, Le1/r;->p0:LV/N;

    .line 6
    .line 7
    if-eqz v1, :cond_a

    .line 8
    .line 9
    const/16 v2, 0x58

    .line 10
    .line 11
    const/16 v3, 0x57

    .line 12
    .line 13
    const/16 v4, 0x7f

    .line 14
    .line 15
    const/16 v5, 0x7e

    .line 16
    .line 17
    const/16 v6, 0x4f

    .line 18
    .line 19
    const/16 v7, 0x55

    .line 20
    .line 21
    const/16 v8, 0x59

    .line 22
    .line 23
    const/16 v9, 0x5a

    .line 24
    .line 25
    if-eq v0, v9, :cond_0

    .line 26
    .line 27
    if-eq v0, v8, :cond_0

    .line 28
    .line 29
    if-eq v0, v7, :cond_0

    .line 30
    .line 31
    if-eq v0, v6, :cond_0

    .line 32
    .line 33
    if-eq v0, v5, :cond_0

    .line 34
    .line 35
    if-eq v0, v4, :cond_0

    .line 36
    .line 37
    if-eq v0, v3, :cond_0

    .line 38
    .line 39
    if-ne v0, v2, :cond_a

    .line 40
    .line 41
    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    .line 42
    .line 43
    .line 44
    move-result v10

    .line 45
    const/4 v11, 0x1

    .line 46
    if-nez v10, :cond_9

    .line 47
    .line 48
    if-ne v0, v9, :cond_1

    .line 49
    .line 50
    move-object p1, v1

    .line 51
    check-cast p1, Ld0/D;

    .line 52
    .line 53
    invoke-virtual {p1}, Ld0/D;->G()I

    .line 54
    .line 55
    .line 56
    move-result p1

    .line 57
    const/4 v0, 0x4

    .line 58
    if-eq p1, v0, :cond_9

    .line 59
    .line 60
    check-cast v1, LB0/e;

    .line 61
    .line 62
    const/16 p1, 0xc

    .line 63
    .line 64
    invoke-virtual {v1, p1}, LB0/e;->e(I)Z

    .line 65
    .line 66
    .line 67
    move-result v0

    .line 68
    if-eqz v0, :cond_9

    .line 69
    .line 70
    move-object v0, v1

    .line 71
    check-cast v0, Ld0/D;

    .line 72
    .line 73
    invoke-virtual {v0}, Ld0/D;->d0()V

    .line 74
    .line 75
    .line 76
    iget-wide v2, v0, Ld0/D;->v:J

    .line 77
    .line 78
    invoke-virtual {v1, p1, v2, v3}, LB0/e;->n(IJ)V

    .line 79
    .line 80
    .line 81
    goto/16 :goto_0

    .line 82
    .line 83
    :cond_1
    if-ne v0, v8, :cond_2

    .line 84
    .line 85
    move-object v8, v1

    .line 86
    check-cast v8, LB0/e;

    .line 87
    .line 88
    const/16 v9, 0xb

    .line 89
    .line 90
    invoke-virtual {v8, v9}, LB0/e;->e(I)Z

    .line 91
    .line 92
    .line 93
    move-result v10

    .line 94
    if-eqz v10, :cond_2

    .line 95
    .line 96
    move-object p1, v8

    .line 97
    check-cast p1, Ld0/D;

    .line 98
    .line 99
    invoke-virtual {p1}, Ld0/D;->d0()V

    .line 100
    .line 101
    .line 102
    iget-wide v0, p1, Ld0/D;->u:J

    .line 103
    .line 104
    neg-long v0, v0

    .line 105
    invoke-virtual {v8, v9, v0, v1}, LB0/e;->n(IJ)V

    .line 106
    .line 107
    .line 108
    goto :goto_0

    .line 109
    :cond_2
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    .line 110
    .line 111
    .line 112
    move-result p1

    .line 113
    if-nez p1, :cond_9

    .line 114
    .line 115
    if-eq v0, v6, :cond_7

    .line 116
    .line 117
    if-eq v0, v7, :cond_7

    .line 118
    .line 119
    if-eq v0, v3, :cond_6

    .line 120
    .line 121
    if-eq v0, v2, :cond_5

    .line 122
    .line 123
    if-eq v0, v5, :cond_4

    .line 124
    .line 125
    if-eq v0, v4, :cond_3

    .line 126
    .line 127
    goto :goto_0

    .line 128
    :cond_3
    sget p1, LY/x;->a:I

    .line 129
    .line 130
    check-cast v1, LB0/e;

    .line 131
    .line 132
    invoke-virtual {v1, v11}, LB0/e;->e(I)Z

    .line 133
    .line 134
    .line 135
    move-result p1

    .line 136
    if-eqz p1, :cond_9

    .line 137
    .line 138
    invoke-virtual {v1}, LB0/e;->i()V

    .line 139
    .line 140
    .line 141
    goto :goto_0

    .line 142
    :cond_4
    invoke-static {v1}, LY/x;->D(LV/N;)Z

    .line 143
    .line 144
    .line 145
    goto :goto_0

    .line 146
    :cond_5
    check-cast v1, LB0/e;

    .line 147
    .line 148
    const/4 p1, 0x7

    .line 149
    invoke-virtual {v1, p1}, LB0/e;->e(I)Z

    .line 150
    .line 151
    .line 152
    move-result p1

    .line 153
    if-eqz p1, :cond_9

    .line 154
    .line 155
    invoke-virtual {v1}, LB0/e;->o()V

    .line 156
    .line 157
    .line 158
    goto :goto_0

    .line 159
    :cond_6
    check-cast v1, LB0/e;

    .line 160
    .line 161
    const/16 p1, 0x9

    .line 162
    .line 163
    invoke-virtual {v1, p1}, LB0/e;->e(I)Z

    .line 164
    .line 165
    .line 166
    move-result p1

    .line 167
    if-eqz p1, :cond_9

    .line 168
    .line 169
    invoke-virtual {v1}, LB0/e;->m()V

    .line 170
    .line 171
    .line 172
    goto :goto_0

    .line 173
    :cond_7
    iget-boolean p1, p0, Le1/r;->u0:Z

    .line 174
    .line 175
    invoke-static {v1, p1}, LY/x;->T(LV/N;Z)Z

    .line 176
    .line 177
    .line 178
    move-result p1

    .line 179
    if-eqz p1, :cond_8

    .line 180
    .line 181
    invoke-static {v1}, LY/x;->D(LV/N;)Z

    .line 182
    .line 183
    .line 184
    goto :goto_0

    .line 185
    :cond_8
    check-cast v1, LB0/e;

    .line 186
    .line 187
    invoke-virtual {v1, v11}, LB0/e;->e(I)Z

    .line 188
    .line 189
    .line 190
    move-result p1

    .line 191
    if-eqz p1, :cond_9

    .line 192
    .line 193
    invoke-virtual {v1}, LB0/e;->i()V

    .line 194
    .line 195
    .line 196
    :cond_9
    :goto_0
    return v11

    .line 197
    :cond_a
    const/4 p1, 0x0

    .line 198
    return p1
.end method

.method public final d(Lh1/y;Landroid/view/View;)V
    .locals 3

    .line 1
    iget-object v0, p0, Le1/r;->k:Landroidx/recyclerview/widget/RecyclerView;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Lh1/y;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Le1/r;->q()V

    .line 7
    .line 8
    .line 9
    const/4 p1, 0x0

    .line 10
    iput-boolean p1, p0, Le1/r;->F0:Z

    .line 11
    .line 12
    iget-object p1, p0, Le1/r;->q:Landroid/widget/PopupWindow;

    .line 13
    .line 14
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    .line 15
    .line 16
    .line 17
    const/4 v0, 0x1

    .line 18
    iput-boolean v0, p0, Le1/r;->F0:Z

    .line 19
    .line 20
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->getWidth()I

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    sub-int/2addr v0, v1

    .line 29
    iget v1, p0, Le1/r;->r:I

    .line 30
    .line 31
    sub-int/2addr v0, v1

    .line 32
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->getHeight()I

    .line 33
    .line 34
    .line 35
    move-result v2

    .line 36
    neg-int v2, v2

    .line 37
    sub-int/2addr v2, v1

    .line 38
    invoke-virtual {p1, p2, v0, v2}, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;II)V

    .line 39
    .line 40
    .line 41
    return-void
.end method

.method public final dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1

    .line 1
    invoke-virtual {p0, p1}, Le1/r;->c(Landroid/view/KeyEvent;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_1

    .line 6
    .line 7
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    .line 8
    .line 9
    .line 10
    move-result p1

    .line 11
    if-eqz p1, :cond_0

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    const/4 p1, 0x0

    .line 15
    goto :goto_1

    .line 16
    :cond_1
    :goto_0
    const/4 p1, 0x1

    .line 17
    :goto_1
    return p1
.end method

.method public final e(LV/a0;I)LG1/Y;
    .locals 11

    .line 1
    const/4 v0, 0x4

    .line 2
    const-string v1, "initialCapacity"

    .line 3
    .line 4
    invoke-static {v0, v1}, LG1/q;->c(ILjava/lang/String;)V

    .line 5
    .line 6
    .line 7
    new-array v0, v0, [Ljava/lang/Object;

    .line 8
    .line 9
    iget-object v1, p1, LV/a0;->a:LG1/G;

    .line 10
    .line 11
    const/4 v2, 0x0

    .line 12
    const/4 v3, 0x0

    .line 13
    const/4 v4, 0x0

    .line 14
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 15
    .line 16
    .line 17
    move-result v5

    .line 18
    if-ge v3, v5, :cond_5

    .line 19
    .line 20
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v5

    .line 24
    check-cast v5, LV/Z;

    .line 25
    .line 26
    iget-object v6, v5, LV/Z;->b:LV/U;

    .line 27
    .line 28
    iget v6, v6, LV/U;->c:I

    .line 29
    .line 30
    if-eq v6, p2, :cond_0

    .line 31
    .line 32
    goto :goto_4

    .line 33
    :cond_0
    const/4 v6, 0x0

    .line 34
    :goto_1
    iget v7, v5, LV/Z;->a:I

    .line 35
    .line 36
    if-ge v6, v7, :cond_4

    .line 37
    .line 38
    invoke-virtual {v5, v6}, LV/Z;->b(I)Z

    .line 39
    .line 40
    .line 41
    move-result v7

    .line 42
    if-nez v7, :cond_1

    .line 43
    .line 44
    goto :goto_3

    .line 45
    :cond_1
    iget-object v7, v5, LV/Z;->b:LV/U;

    .line 46
    .line 47
    iget-object v7, v7, LV/U;->d:[LV/o;

    .line 48
    .line 49
    aget-object v7, v7, v6

    .line 50
    .line 51
    iget v8, v7, LV/o;->e:I

    .line 52
    .line 53
    and-int/lit8 v8, v8, 0x2

    .line 54
    .line 55
    if-eqz v8, :cond_2

    .line 56
    .line 57
    goto :goto_3

    .line 58
    :cond_2
    iget-object v8, p0, Le1/r;->p:LE/d;

    .line 59
    .line 60
    invoke-virtual {v8, v7}, LE/d;->E(LV/o;)Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v7

    .line 64
    new-instance v8, Le1/o;

    .line 65
    .line 66
    invoke-direct {v8, p1, v3, v6, v7}, Le1/o;-><init>(LV/a0;IILjava/lang/String;)V

    .line 67
    .line 68
    .line 69
    array-length v7, v0

    .line 70
    add-int/lit8 v9, v4, 0x1

    .line 71
    .line 72
    invoke-static {v7, v9}, LG1/A;->f(II)I

    .line 73
    .line 74
    .line 75
    move-result v7

    .line 76
    array-length v10, v0

    .line 77
    if-gt v7, v10, :cond_3

    .line 78
    .line 79
    goto :goto_2

    .line 80
    :cond_3
    invoke-static {v0, v7}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object v0

    .line 84
    :goto_2
    aput-object v8, v0, v4

    .line 85
    .line 86
    move v4, v9

    .line 87
    :goto_3
    add-int/lit8 v6, v6, 0x1

    .line 88
    .line 89
    goto :goto_1

    .line 90
    :cond_4
    :goto_4
    add-int/lit8 v3, v3, 0x1

    .line 91
    .line 92
    goto :goto_0

    .line 93
    :cond_5
    invoke-static {v4, v0}, LG1/G;->g(I[Ljava/lang/Object;)LG1/Y;

    .line 94
    .line 95
    .line 96
    move-result-object p1

    .line 97
    return-object p1
.end method

.method public final f()V
    .locals 3

    .line 1
    iget-object v0, p0, Le1/r;->g:Le1/w;

    .line 2
    .line 3
    iget v1, v0, Le1/w;->z:I

    .line 4
    .line 5
    const/4 v2, 0x3

    .line 6
    if-eq v1, v2, :cond_3

    .line 7
    .line 8
    const/4 v2, 0x2

    .line 9
    if-ne v1, v2, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    invoke-virtual {v0}, Le1/w;->f()V

    .line 13
    .line 14
    .line 15
    iget-boolean v1, v0, Le1/w;->C:Z

    .line 16
    .line 17
    if-nez v1, :cond_1

    .line 18
    .line 19
    invoke-virtual {v0, v2}, Le1/w;->i(I)V

    .line 20
    .line 21
    .line 22
    goto :goto_0

    .line 23
    :cond_1
    iget v1, v0, Le1/w;->z:I

    .line 24
    .line 25
    const/4 v2, 0x1

    .line 26
    if-ne v1, v2, :cond_2

    .line 27
    .line 28
    iget-object v0, v0, Le1/w;->m:Landroid/animation/AnimatorSet;

    .line 29
    .line 30
    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    .line 31
    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_2
    iget-object v0, v0, Le1/w;->n:Landroid/animation/AnimatorSet;

    .line 35
    .line 36
    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    .line 37
    .line 38
    .line 39
    :cond_3
    :goto_0
    return-void
.end method

.method public final g()Z
    .locals 2

    .line 1
    iget-object v0, p0, Le1/r;->g:Le1/w;

    .line 2
    .line 3
    iget v1, v0, Le1/w;->z:I

    .line 4
    .line 5
    if-nez v1, :cond_0

    .line 6
    .line 7
    iget-object v0, v0, Le1/w;->a:Le1/r;

    .line 8
    .line 9
    invoke-virtual {v0}, Le1/r;->h()Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    const/4 v0, 0x1

    .line 16
    goto :goto_0

    .line 17
    :cond_0
    const/4 v0, 0x0

    .line 18
    :goto_0
    return v0
.end method

.method public getPlayer()LV/N;
    .locals 1

    .line 1
    iget-object v0, p0, Le1/r;->p0:LV/N;

    .line 2
    .line 3
    return-object v0
.end method

.method public getRepeatToggleModes()I
    .locals 1

    .line 1
    iget v0, p0, Le1/r;->z0:I

    .line 2
    .line 3
    return v0
.end method

.method public getShowShuffleButton()Z
    .locals 2

    .line 1
    iget-object v0, p0, Le1/r;->g:Le1/w;

    .line 2
    .line 3
    iget-object v1, p0, Le1/r;->A:Landroid/widget/ImageView;

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Le1/w;->b(Landroid/view/View;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    return v0
.end method

.method public getShowSubtitleButton()Z
    .locals 2

    .line 1
    iget-object v0, p0, Le1/r;->g:Le1/w;

    .line 2
    .line 3
    iget-object v1, p0, Le1/r;->C:Landroid/widget/ImageView;

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Le1/w;->b(Landroid/view/View;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    return v0
.end method

.method public getShowTimeoutMs()I
    .locals 1

    .line 1
    iget v0, p0, Le1/r;->x0:I

    .line 2
    .line 3
    return v0
.end method

.method public getShowVrButton()Z
    .locals 2

    .line 1
    iget-object v0, p0, Le1/r;->g:Le1/w;

    .line 2
    .line 3
    iget-object v1, p0, Le1/r;->B:Landroid/widget/ImageView;

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Le1/w;->b(Landroid/view/View;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    return v0
.end method

.method public final h()Z
    .locals 1

    .line 1
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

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
    return v0
.end method

.method public final i()V
    .locals 0

    .line 1
    invoke-virtual {p0}, Le1/r;->m()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Le1/r;->l()V

    .line 5
    .line 6
    .line 7
    invoke-virtual {p0}, Le1/r;->p()V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0}, Le1/r;->r()V

    .line 11
    .line 12
    .line 13
    invoke-virtual {p0}, Le1/r;->t()V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p0}, Le1/r;->n()V

    .line 17
    .line 18
    .line 19
    invoke-virtual {p0}, Le1/r;->s()V

    .line 20
    .line 21
    .line 22
    return-void
.end method

.method public final j(Landroid/view/View;Z)V
    .locals 0

    .line 1
    if-nez p1, :cond_0

    .line 2
    .line 3
    return-void

    .line 4
    :cond_0
    invoke-virtual {p1, p2}, Landroid/view/View;->setEnabled(Z)V

    .line 5
    .line 6
    .line 7
    if-eqz p2, :cond_1

    .line 8
    .line 9
    iget p2, p0, Le1/r;->d0:F

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_1
    iget p2, p0, Le1/r;->e0:F

    .line 13
    .line 14
    :goto_0
    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method public final k(Z)V
    .locals 5

    .line 1
    iget-boolean v0, p0, Le1/r;->r0:Z

    .line 2
    .line 3
    if-ne v0, p1, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    iput-boolean p1, p0, Le1/r;->r0:Z

    .line 7
    .line 8
    iget-object v0, p0, Le1/r;->o0:Ljava/lang/String;

    .line 9
    .line 10
    iget-object v1, p0, Le1/r;->m0:Landroid/graphics/drawable/Drawable;

    .line 11
    .line 12
    iget-object v2, p0, Le1/r;->n0:Ljava/lang/String;

    .line 13
    .line 14
    iget-object v3, p0, Le1/r;->l0:Landroid/graphics/drawable/Drawable;

    .line 15
    .line 16
    iget-object v4, p0, Le1/r;->D:Landroid/widget/ImageView;

    .line 17
    .line 18
    if-nez v4, :cond_1

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_1
    if-eqz p1, :cond_2

    .line 22
    .line 23
    invoke-virtual {v4, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {v4, v2}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 27
    .line 28
    .line 29
    goto :goto_0

    .line 30
    :cond_2
    invoke-virtual {v4, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {v4, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 34
    .line 35
    .line 36
    :goto_0
    iget-object v4, p0, Le1/r;->E:Landroid/widget/ImageView;

    .line 37
    .line 38
    if-nez v4, :cond_3

    .line 39
    .line 40
    goto :goto_1

    .line 41
    :cond_3
    if-eqz p1, :cond_4

    .line 42
    .line 43
    invoke-virtual {v4, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {v4, v2}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 47
    .line 48
    .line 49
    goto :goto_1

    .line 50
    :cond_4
    invoke-virtual {v4, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {v4, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 54
    .line 55
    .line 56
    :goto_1
    iget-object p1, p0, Le1/r;->q0:Le1/h;

    .line 57
    .line 58
    if-eqz p1, :cond_5

    .line 59
    .line 60
    check-cast p1, Le1/z;

    .line 61
    .line 62
    iget-object p1, p1, Le1/z;->i:Landroidx/media3/ui/PlayerView;

    .line 63
    .line 64
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 65
    .line 66
    .line 67
    :cond_5
    return-void
.end method

.method public final l()V
    .locals 14

    .line 1
    const/4 v0, 0x1

    .line 2
    const/4 v1, 0x0

    .line 3
    invoke-virtual {p0}, Le1/r;->h()Z

    .line 4
    .line 5
    .line 6
    move-result v2

    .line 7
    if-eqz v2, :cond_9

    .line 8
    .line 9
    iget-boolean v2, p0, Le1/r;->s0:Z

    .line 10
    .line 11
    if-nez v2, :cond_0

    .line 12
    .line 13
    goto/16 :goto_4

    .line 14
    .line 15
    :cond_0
    iget-object v2, p0, Le1/r;->p0:LV/N;

    .line 16
    .line 17
    if-eqz v2, :cond_2

    .line 18
    .line 19
    iget-boolean v3, p0, Le1/r;->t0:Z

    .line 20
    .line 21
    if-eqz v3, :cond_1

    .line 22
    .line 23
    iget-object v3, p0, Le1/r;->O:LV/S;

    .line 24
    .line 25
    invoke-static {v2, v3}, Le1/r;->b(LV/N;LV/S;)Z

    .line 26
    .line 27
    .line 28
    move-result v3

    .line 29
    if-eqz v3, :cond_1

    .line 30
    .line 31
    const/16 v3, 0xa

    .line 32
    .line 33
    move-object v4, v2

    .line 34
    check-cast v4, LB0/e;

    .line 35
    .line 36
    invoke-virtual {v4, v3}, LB0/e;->e(I)Z

    .line 37
    .line 38
    .line 39
    move-result v3

    .line 40
    goto :goto_0

    .line 41
    :cond_1
    const/4 v3, 0x5

    .line 42
    move-object v4, v2

    .line 43
    check-cast v4, LB0/e;

    .line 44
    .line 45
    invoke-virtual {v4, v3}, LB0/e;->e(I)Z

    .line 46
    .line 47
    .line 48
    move-result v3

    .line 49
    :goto_0
    check-cast v2, LB0/e;

    .line 50
    .line 51
    const/4 v4, 0x7

    .line 52
    invoke-virtual {v2, v4}, LB0/e;->e(I)Z

    .line 53
    .line 54
    .line 55
    move-result v4

    .line 56
    const/16 v5, 0xb

    .line 57
    .line 58
    invoke-virtual {v2, v5}, LB0/e;->e(I)Z

    .line 59
    .line 60
    .line 61
    move-result v5

    .line 62
    const/16 v6, 0xc

    .line 63
    .line 64
    invoke-virtual {v2, v6}, LB0/e;->e(I)Z

    .line 65
    .line 66
    .line 67
    move-result v6

    .line 68
    const/16 v7, 0x9

    .line 69
    .line 70
    invoke-virtual {v2, v7}, LB0/e;->e(I)Z

    .line 71
    .line 72
    .line 73
    move-result v2

    .line 74
    goto :goto_1

    .line 75
    :cond_2
    const/4 v2, 0x0

    .line 76
    const/4 v3, 0x0

    .line 77
    const/4 v4, 0x0

    .line 78
    const/4 v5, 0x0

    .line 79
    const/4 v6, 0x0

    .line 80
    :goto_1
    iget-object v7, p0, Le1/r;->h:Landroid/content/res/Resources;

    .line 81
    .line 82
    iget-object v8, p0, Le1/r;->w:Landroid/view/View;

    .line 83
    .line 84
    const-wide/16 v9, 0x3e8

    .line 85
    .line 86
    if-eqz v5, :cond_5

    .line 87
    .line 88
    iget-object v11, p0, Le1/r;->p0:LV/N;

    .line 89
    .line 90
    if-eqz v11, :cond_3

    .line 91
    .line 92
    check-cast v11, Ld0/D;

    .line 93
    .line 94
    invoke-virtual {v11}, Ld0/D;->d0()V

    .line 95
    .line 96
    .line 97
    iget-wide v11, v11, Ld0/D;->u:J

    .line 98
    .line 99
    goto :goto_2

    .line 100
    :cond_3
    const-wide/16 v11, 0x1388

    .line 101
    .line 102
    :goto_2
    div-long/2addr v11, v9

    .line 103
    long-to-int v12, v11

    .line 104
    iget-object v11, p0, Le1/r;->y:Landroid/widget/TextView;

    .line 105
    .line 106
    if-eqz v11, :cond_4

    .line 107
    .line 108
    invoke-static {v12}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 109
    .line 110
    .line 111
    move-result-object v13

    .line 112
    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 113
    .line 114
    .line 115
    :cond_4
    if-eqz v8, :cond_5

    .line 116
    .line 117
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 118
    .line 119
    .line 120
    move-result-object v11

    .line 121
    new-array v13, v0, [Ljava/lang/Object;

    .line 122
    .line 123
    aput-object v11, v13, v1

    .line 124
    .line 125
    const v11, 0x7f0f0001

    .line 126
    .line 127
    .line 128
    invoke-virtual {v7, v11, v12, v13}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    .line 129
    .line 130
    .line 131
    move-result-object v11

    .line 132
    invoke-virtual {v8, v11}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 133
    .line 134
    .line 135
    :cond_5
    iget-object v11, p0, Le1/r;->v:Landroid/view/View;

    .line 136
    .line 137
    if-eqz v6, :cond_8

    .line 138
    .line 139
    iget-object v12, p0, Le1/r;->p0:LV/N;

    .line 140
    .line 141
    if-eqz v12, :cond_6

    .line 142
    .line 143
    check-cast v12, Ld0/D;

    .line 144
    .line 145
    invoke-virtual {v12}, Ld0/D;->d0()V

    .line 146
    .line 147
    .line 148
    iget-wide v12, v12, Ld0/D;->v:J

    .line 149
    .line 150
    goto :goto_3

    .line 151
    :cond_6
    const-wide/16 v12, 0x3a98

    .line 152
    .line 153
    :goto_3
    div-long/2addr v12, v9

    .line 154
    long-to-int v9, v12

    .line 155
    iget-object v10, p0, Le1/r;->x:Landroid/widget/TextView;

    .line 156
    .line 157
    if-eqz v10, :cond_7

    .line 158
    .line 159
    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 160
    .line 161
    .line 162
    move-result-object v12

    .line 163
    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 164
    .line 165
    .line 166
    :cond_7
    if-eqz v11, :cond_8

    .line 167
    .line 168
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 169
    .line 170
    .line 171
    move-result-object v10

    .line 172
    new-array v0, v0, [Ljava/lang/Object;

    .line 173
    .line 174
    aput-object v10, v0, v1

    .line 175
    .line 176
    const/high16 v1, 0x7f0f0000

    .line 177
    .line 178
    invoke-virtual {v7, v1, v9, v0}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    .line 179
    .line 180
    .line 181
    move-result-object v0

    .line 182
    invoke-virtual {v11, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 183
    .line 184
    .line 185
    :cond_8
    iget-object v0, p0, Le1/r;->s:Landroid/widget/ImageView;

    .line 186
    .line 187
    invoke-virtual {p0, v0, v4}, Le1/r;->j(Landroid/view/View;Z)V

    .line 188
    .line 189
    .line 190
    invoke-virtual {p0, v8, v5}, Le1/r;->j(Landroid/view/View;Z)V

    .line 191
    .line 192
    .line 193
    invoke-virtual {p0, v11, v6}, Le1/r;->j(Landroid/view/View;Z)V

    .line 194
    .line 195
    .line 196
    iget-object v0, p0, Le1/r;->t:Landroid/widget/ImageView;

    .line 197
    .line 198
    invoke-virtual {p0, v0, v2}, Le1/r;->j(Landroid/view/View;Z)V

    .line 199
    .line 200
    .line 201
    iget-object v0, p0, Le1/r;->K:Le1/J;

    .line 202
    .line 203
    if-eqz v0, :cond_9

    .line 204
    .line 205
    check-cast v0, Le1/e;

    .line 206
    .line 207
    invoke-virtual {v0, v3}, Le1/e;->setEnabled(Z)V

    .line 208
    .line 209
    .line 210
    :cond_9
    :goto_4
    return-void
.end method

.method public final m()V
    .locals 4

    .line 1
    invoke-virtual {p0}, Le1/r;->h()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_5

    .line 6
    .line 7
    iget-boolean v0, p0, Le1/r;->s0:Z

    .line 8
    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    goto :goto_3

    .line 12
    :cond_0
    iget-object v0, p0, Le1/r;->u:Landroid/widget/ImageView;

    .line 13
    .line 14
    if-eqz v0, :cond_5

    .line 15
    .line 16
    iget-object v1, p0, Le1/r;->p0:LV/N;

    .line 17
    .line 18
    iget-boolean v2, p0, Le1/r;->u0:Z

    .line 19
    .line 20
    invoke-static {v1, v2}, LY/x;->T(LV/N;Z)Z

    .line 21
    .line 22
    .line 23
    move-result v1

    .line 24
    if-eqz v1, :cond_1

    .line 25
    .line 26
    iget-object v2, p0, Le1/r;->Q:Landroid/graphics/drawable/Drawable;

    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_1
    iget-object v2, p0, Le1/r;->R:Landroid/graphics/drawable/Drawable;

    .line 30
    .line 31
    :goto_0
    if-eqz v1, :cond_2

    .line 32
    .line 33
    const v1, 0x7f11002f

    .line 34
    .line 35
    .line 36
    goto :goto_1

    .line 37
    :cond_2
    const v1, 0x7f11002e

    .line 38
    .line 39
    .line 40
    :goto_1
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 41
    .line 42
    .line 43
    iget-object v2, p0, Le1/r;->h:Landroid/content/res/Resources;

    .line 44
    .line 45
    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v1

    .line 49
    invoke-virtual {v0, v1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 50
    .line 51
    .line 52
    iget-object v1, p0, Le1/r;->p0:LV/N;

    .line 53
    .line 54
    if-eqz v1, :cond_3

    .line 55
    .line 56
    check-cast v1, LB0/e;

    .line 57
    .line 58
    const/4 v2, 0x1

    .line 59
    invoke-virtual {v1, v2}, LB0/e;->e(I)Z

    .line 60
    .line 61
    .line 62
    move-result v1

    .line 63
    if-eqz v1, :cond_3

    .line 64
    .line 65
    iget-object v1, p0, Le1/r;->p0:LV/N;

    .line 66
    .line 67
    const/16 v3, 0x11

    .line 68
    .line 69
    check-cast v1, LB0/e;

    .line 70
    .line 71
    invoke-virtual {v1, v3}, LB0/e;->e(I)Z

    .line 72
    .line 73
    .line 74
    move-result v1

    .line 75
    if-eqz v1, :cond_4

    .line 76
    .line 77
    iget-object v1, p0, Le1/r;->p0:LV/N;

    .line 78
    .line 79
    check-cast v1, Ld0/D;

    .line 80
    .line 81
    invoke-virtual {v1}, Ld0/D;->B()LV/T;

    .line 82
    .line 83
    .line 84
    move-result-object v1

    .line 85
    invoke-virtual {v1}, LV/T;->p()Z

    .line 86
    .line 87
    .line 88
    move-result v1

    .line 89
    if-nez v1, :cond_3

    .line 90
    .line 91
    goto :goto_2

    .line 92
    :cond_3
    const/4 v2, 0x0

    .line 93
    :cond_4
    :goto_2
    invoke-virtual {p0, v0, v2}, Le1/r;->j(Landroid/view/View;Z)V

    .line 94
    .line 95
    .line 96
    :cond_5
    :goto_3
    return-void
.end method

.method public final n()V
    .locals 8

    .line 1
    iget-object v0, p0, Le1/r;->p0:LV/N;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    check-cast v0, Ld0/D;

    .line 7
    .line 8
    invoke-virtual {v0}, Ld0/D;->d0()V

    .line 9
    .line 10
    .line 11
    iget-object v0, v0, Ld0/D;->g0:Ld0/a0;

    .line 12
    .line 13
    iget-object v0, v0, Ld0/a0;->o:LV/I;

    .line 14
    .line 15
    iget v0, v0, LV/I;->a:F

    .line 16
    .line 17
    const/4 v1, 0x0

    .line 18
    const v2, 0x7f7fffff    # Float.MAX_VALUE

    .line 19
    .line 20
    .line 21
    const/4 v3, 0x0

    .line 22
    const/4 v4, 0x0

    .line 23
    :goto_0
    iget-object v5, p0, Le1/r;->m:Le1/j;

    .line 24
    .line 25
    iget-object v6, v5, Le1/j;->d:[F

    .line 26
    .line 27
    array-length v7, v6

    .line 28
    if-ge v3, v7, :cond_2

    .line 29
    .line 30
    aget v5, v6, v3

    .line 31
    .line 32
    sub-float v5, v0, v5

    .line 33
    .line 34
    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    .line 35
    .line 36
    .line 37
    move-result v5

    .line 38
    cmpg-float v6, v5, v2

    .line 39
    .line 40
    if-gez v6, :cond_1

    .line 41
    .line 42
    move v4, v3

    .line 43
    move v2, v5

    .line 44
    :cond_1
    add-int/lit8 v3, v3, 0x1

    .line 45
    .line 46
    goto :goto_0

    .line 47
    :cond_2
    iput v4, v5, Le1/j;->e:I

    .line 48
    .line 49
    iget-object v0, v5, Le1/j;->c:[Ljava/lang/String;

    .line 50
    .line 51
    aget-object v0, v0, v4

    .line 52
    .line 53
    iget-object v2, p0, Le1/r;->l:Le1/m;

    .line 54
    .line 55
    iget-object v3, v2, Le1/m;->d:[Ljava/lang/String;

    .line 56
    .line 57
    aput-object v0, v3, v1

    .line 58
    .line 59
    const/4 v0, 0x1

    .line 60
    invoke-virtual {v2, v0}, Le1/m;->d(I)Z

    .line 61
    .line 62
    .line 63
    move-result v3

    .line 64
    if-nez v3, :cond_3

    .line 65
    .line 66
    invoke-virtual {v2, v1}, Le1/m;->d(I)Z

    .line 67
    .line 68
    .line 69
    move-result v2

    .line 70
    if-eqz v2, :cond_4

    .line 71
    .line 72
    :cond_3
    const/4 v1, 0x1

    .line 73
    :cond_4
    iget-object v0, p0, Le1/r;->F:Landroid/view/View;

    .line 74
    .line 75
    invoke-virtual {p0, v0, v1}, Le1/r;->j(Landroid/view/View;Z)V

    .line 76
    .line 77
    .line 78
    return-void
.end method

.method public final o()V
    .locals 14

    .line 1
    invoke-virtual {p0}, Le1/r;->h()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_b

    .line 6
    .line 7
    iget-boolean v0, p0, Le1/r;->s0:Z

    .line 8
    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    goto/16 :goto_5

    .line 12
    .line 13
    :cond_0
    iget-object v0, p0, Le1/r;->p0:LV/N;

    .line 14
    .line 15
    const-wide/16 v1, 0x0

    .line 16
    .line 17
    if-eqz v0, :cond_4

    .line 18
    .line 19
    const/16 v3, 0x10

    .line 20
    .line 21
    move-object v4, v0

    .line 22
    check-cast v4, LB0/e;

    .line 23
    .line 24
    invoke-virtual {v4, v3}, LB0/e;->e(I)Z

    .line 25
    .line 26
    .line 27
    move-result v3

    .line 28
    if-eqz v3, :cond_4

    .line 29
    .line 30
    iget-wide v3, p0, Le1/r;->E0:J

    .line 31
    .line 32
    move-object v5, v0

    .line 33
    check-cast v5, Ld0/D;

    .line 34
    .line 35
    invoke-virtual {v5}, Ld0/D;->d0()V

    .line 36
    .line 37
    .line 38
    iget-object v6, v5, Ld0/D;->g0:Ld0/a0;

    .line 39
    .line 40
    invoke-virtual {v5, v6}, Ld0/D;->u(Ld0/a0;)J

    .line 41
    .line 42
    .line 43
    move-result-wide v6

    .line 44
    add-long/2addr v6, v3

    .line 45
    iget-wide v3, p0, Le1/r;->E0:J

    .line 46
    .line 47
    invoke-virtual {v5}, Ld0/D;->d0()V

    .line 48
    .line 49
    .line 50
    iget-object v8, v5, Ld0/D;->g0:Ld0/a0;

    .line 51
    .line 52
    iget-object v8, v8, Ld0/a0;->a:LV/T;

    .line 53
    .line 54
    invoke-virtual {v8}, LV/T;->p()Z

    .line 55
    .line 56
    .line 57
    move-result v8

    .line 58
    if-eqz v8, :cond_1

    .line 59
    .line 60
    iget-wide v1, v5, Ld0/D;->i0:J

    .line 61
    .line 62
    goto :goto_1

    .line 63
    :cond_1
    iget-object v8, v5, Ld0/D;->g0:Ld0/a0;

    .line 64
    .line 65
    iget-object v9, v8, Ld0/a0;->k:Ln0/A;

    .line 66
    .line 67
    iget-wide v9, v9, Ln0/A;->d:J

    .line 68
    .line 69
    iget-object v11, v8, Ld0/a0;->b:Ln0/A;

    .line 70
    .line 71
    iget-wide v11, v11, Ln0/A;->d:J

    .line 72
    .line 73
    cmp-long v13, v9, v11

    .line 74
    .line 75
    if-eqz v13, :cond_2

    .line 76
    .line 77
    iget-object v8, v8, Ld0/a0;->a:LV/T;

    .line 78
    .line 79
    invoke-virtual {v5}, Ld0/D;->x()I

    .line 80
    .line 81
    .line 82
    move-result v9

    .line 83
    iget-object v5, v5, LB0/e;->a:Ljava/lang/Object;

    .line 84
    .line 85
    check-cast v5, LV/S;

    .line 86
    .line 87
    invoke-virtual {v8, v9, v5, v1, v2}, LV/T;->m(ILV/S;J)LV/S;

    .line 88
    .line 89
    .line 90
    move-result-object v1

    .line 91
    iget-wide v1, v1, LV/S;->m:J

    .line 92
    .line 93
    invoke-static {v1, v2}, LY/x;->W(J)J

    .line 94
    .line 95
    .line 96
    move-result-wide v1

    .line 97
    goto :goto_1

    .line 98
    :cond_2
    iget-wide v8, v8, Ld0/a0;->q:J

    .line 99
    .line 100
    iget-object v10, v5, Ld0/D;->g0:Ld0/a0;

    .line 101
    .line 102
    iget-object v10, v10, Ld0/a0;->k:Ln0/A;

    .line 103
    .line 104
    invoke-virtual {v10}, Ln0/A;->b()Z

    .line 105
    .line 106
    .line 107
    move-result v10

    .line 108
    if-eqz v10, :cond_3

    .line 109
    .line 110
    iget-object v8, v5, Ld0/D;->g0:Ld0/a0;

    .line 111
    .line 112
    iget-object v9, v8, Ld0/a0;->a:LV/T;

    .line 113
    .line 114
    iget-object v8, v8, Ld0/a0;->k:Ln0/A;

    .line 115
    .line 116
    iget-object v8, v8, Ln0/A;->a:Ljava/lang/Object;

    .line 117
    .line 118
    iget-object v10, v5, Ld0/D;->n:LV/Q;

    .line 119
    .line 120
    invoke-virtual {v9, v8, v10}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 121
    .line 122
    .line 123
    move-result-object v8

    .line 124
    iget-object v9, v5, Ld0/D;->g0:Ld0/a0;

    .line 125
    .line 126
    iget-object v9, v9, Ld0/a0;->k:Ln0/A;

    .line 127
    .line 128
    iget v9, v9, Ln0/A;->b:I

    .line 129
    .line 130
    invoke-virtual {v8, v9}, LV/Q;->d(I)J

    .line 131
    .line 132
    .line 133
    goto :goto_0

    .line 134
    :cond_3
    move-wide v1, v8

    .line 135
    :goto_0
    iget-object v8, v5, Ld0/D;->g0:Ld0/a0;

    .line 136
    .line 137
    iget-object v9, v8, Ld0/a0;->a:LV/T;

    .line 138
    .line 139
    iget-object v8, v8, Ld0/a0;->k:Ln0/A;

    .line 140
    .line 141
    iget-object v8, v8, Ln0/A;->a:Ljava/lang/Object;

    .line 142
    .line 143
    iget-object v5, v5, Ld0/D;->n:LV/Q;

    .line 144
    .line 145
    invoke-virtual {v9, v8, v5}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 146
    .line 147
    .line 148
    iget-wide v8, v5, LV/Q;->e:J

    .line 149
    .line 150
    add-long/2addr v1, v8

    .line 151
    invoke-static {v1, v2}, LY/x;->W(J)J

    .line 152
    .line 153
    .line 154
    move-result-wide v1

    .line 155
    :goto_1
    add-long/2addr v1, v3

    .line 156
    move-wide v3, v1

    .line 157
    move-wide v1, v6

    .line 158
    goto :goto_2

    .line 159
    :cond_4
    move-wide v3, v1

    .line 160
    :goto_2
    iget-object v5, p0, Le1/r;->J:Landroid/widget/TextView;

    .line 161
    .line 162
    if-eqz v5, :cond_5

    .line 163
    .line 164
    iget-boolean v6, p0, Le1/r;->w0:Z

    .line 165
    .line 166
    if-nez v6, :cond_5

    .line 167
    .line 168
    iget-object v6, p0, Le1/r;->L:Ljava/lang/StringBuilder;

    .line 169
    .line 170
    iget-object v7, p0, Le1/r;->M:Ljava/util/Formatter;

    .line 171
    .line 172
    invoke-static {v6, v7, v1, v2}, LY/x;->z(Ljava/lang/StringBuilder;Ljava/util/Formatter;J)Ljava/lang/String;

    .line 173
    .line 174
    .line 175
    move-result-object v6

    .line 176
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 177
    .line 178
    .line 179
    :cond_5
    iget-object v5, p0, Le1/r;->K:Le1/J;

    .line 180
    .line 181
    if-eqz v5, :cond_6

    .line 182
    .line 183
    check-cast v5, Le1/e;

    .line 184
    .line 185
    invoke-virtual {v5, v1, v2}, Le1/e;->setPosition(J)V

    .line 186
    .line 187
    .line 188
    iget-object v5, p0, Le1/r;->K:Le1/J;

    .line 189
    .line 190
    check-cast v5, Le1/e;

    .line 191
    .line 192
    invoke-virtual {v5, v3, v4}, Le1/e;->setBufferedPosition(J)V

    .line 193
    .line 194
    .line 195
    :cond_6
    iget-object v3, p0, Le1/r;->P:LE/x;

    .line 196
    .line 197
    invoke-virtual {p0, v3}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 198
    .line 199
    .line 200
    const/4 v3, 0x1

    .line 201
    if-nez v0, :cond_7

    .line 202
    .line 203
    const/4 v4, 0x1

    .line 204
    goto :goto_3

    .line 205
    :cond_7
    move-object v4, v0

    .line 206
    check-cast v4, Ld0/D;

    .line 207
    .line 208
    invoke-virtual {v4}, Ld0/D;->G()I

    .line 209
    .line 210
    .line 211
    move-result v4

    .line 212
    :goto_3
    const-wide/16 v5, 0x3e8

    .line 213
    .line 214
    if-eqz v0, :cond_a

    .line 215
    .line 216
    move-object v7, v0

    .line 217
    check-cast v7, LB0/e;

    .line 218
    .line 219
    check-cast v7, Ld0/D;

    .line 220
    .line 221
    invoke-virtual {v7}, Ld0/D;->G()I

    .line 222
    .line 223
    .line 224
    move-result v8

    .line 225
    const/4 v9, 0x3

    .line 226
    if-ne v8, v9, :cond_a

    .line 227
    .line 228
    invoke-virtual {v7}, Ld0/D;->F()Z

    .line 229
    .line 230
    .line 231
    move-result v8

    .line 232
    if-eqz v8, :cond_a

    .line 233
    .line 234
    invoke-virtual {v7}, Ld0/D;->d0()V

    .line 235
    .line 236
    .line 237
    iget-object v7, v7, Ld0/D;->g0:Ld0/a0;

    .line 238
    .line 239
    iget v7, v7, Ld0/a0;->n:I

    .line 240
    .line 241
    if-nez v7, :cond_a

    .line 242
    .line 243
    iget-object v3, p0, Le1/r;->K:Le1/J;

    .line 244
    .line 245
    if-eqz v3, :cond_8

    .line 246
    .line 247
    check-cast v3, Le1/e;

    .line 248
    .line 249
    invoke-virtual {v3}, Le1/e;->getPreferredUpdateDelay()J

    .line 250
    .line 251
    .line 252
    move-result-wide v3

    .line 253
    goto :goto_4

    .line 254
    :cond_8
    move-wide v3, v5

    .line 255
    :goto_4
    rem-long/2addr v1, v5

    .line 256
    sub-long v1, v5, v1

    .line 257
    .line 258
    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(JJ)J

    .line 259
    .line 260
    .line 261
    move-result-wide v1

    .line 262
    check-cast v0, Ld0/D;

    .line 263
    .line 264
    invoke-virtual {v0}, Ld0/D;->d0()V

    .line 265
    .line 266
    .line 267
    iget-object v0, v0, Ld0/D;->g0:Ld0/a0;

    .line 268
    .line 269
    iget-object v0, v0, Ld0/a0;->o:LV/I;

    .line 270
    .line 271
    iget v0, v0, LV/I;->a:F

    .line 272
    .line 273
    const/4 v3, 0x0

    .line 274
    cmpl-float v3, v0, v3

    .line 275
    .line 276
    if-lez v3, :cond_9

    .line 277
    .line 278
    long-to-float v1, v1

    .line 279
    div-float/2addr v1, v0

    .line 280
    float-to-long v5, v1

    .line 281
    :cond_9
    move-wide v7, v5

    .line 282
    iget v0, p0, Le1/r;->y0:I

    .line 283
    .line 284
    int-to-long v9, v0

    .line 285
    const-wide/16 v11, 0x3e8

    .line 286
    .line 287
    invoke-static/range {v7 .. v12}, LY/x;->j(JJJ)J

    .line 288
    .line 289
    .line 290
    move-result-wide v0

    .line 291
    iget-object v2, p0, Le1/r;->P:LE/x;

    .line 292
    .line 293
    invoke-virtual {p0, v2, v0, v1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 294
    .line 295
    .line 296
    goto :goto_5

    .line 297
    :cond_a
    const/4 v0, 0x4

    .line 298
    if-eq v4, v0, :cond_b

    .line 299
    .line 300
    if-eq v4, v3, :cond_b

    .line 301
    .line 302
    iget-object v0, p0, Le1/r;->P:LE/x;

    .line 303
    .line 304
    invoke-virtual {p0, v0, v5, v6}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 305
    .line 306
    .line 307
    :cond_b
    :goto_5
    return-void
.end method

.method public final onAttachedToWindow()V
    .locals 3

    .line 1
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Le1/r;->g:Le1/w;

    .line 5
    .line 6
    iget-object v1, v0, Le1/w;->x:LE1/A;

    .line 7
    .line 8
    iget-object v2, v0, Le1/w;->a:Le1/r;

    .line 9
    .line 10
    invoke-virtual {v2, v1}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 11
    .line 12
    .line 13
    const/4 v1, 0x1

    .line 14
    iput-boolean v1, p0, Le1/r;->s0:Z

    .line 15
    .line 16
    invoke-virtual {p0}, Le1/r;->g()Z

    .line 17
    .line 18
    .line 19
    move-result v1

    .line 20
    if-eqz v1, :cond_0

    .line 21
    .line 22
    invoke-virtual {v0}, Le1/w;->g()V

    .line 23
    .line 24
    .line 25
    :cond_0
    invoke-virtual {p0}, Le1/r;->i()V

    .line 26
    .line 27
    .line 28
    return-void
.end method

.method public final onDetachedFromWindow()V
    .locals 3

    .line 1
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Le1/r;->g:Le1/w;

    .line 5
    .line 6
    iget-object v1, v0, Le1/w;->x:LE1/A;

    .line 7
    .line 8
    iget-object v2, v0, Le1/w;->a:Le1/r;

    .line 9
    .line 10
    invoke-virtual {v2, v1}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 11
    .line 12
    .line 13
    const/4 v1, 0x0

    .line 14
    iput-boolean v1, p0, Le1/r;->s0:Z

    .line 15
    .line 16
    iget-object v1, p0, Le1/r;->P:LE/x;

    .line 17
    .line 18
    invoke-virtual {p0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0}, Le1/w;->f()V

    .line 22
    .line 23
    .line 24
    return-void
.end method

.method public final onLayout(ZIIII)V
    .locals 0

    .line 1
    invoke-super/range {p0 .. p5}, Landroid/widget/FrameLayout;->onLayout(ZIIII)V

    .line 2
    .line 3
    .line 4
    iget-object p1, p0, Le1/r;->g:Le1/w;

    .line 5
    .line 6
    iget-object p1, p1, Le1/w;->b:Landroid/view/View;

    .line 7
    .line 8
    if-eqz p1, :cond_0

    .line 9
    .line 10
    sub-int/2addr p4, p2

    .line 11
    sub-int/2addr p5, p3

    .line 12
    const/4 p2, 0x0

    .line 13
    invoke-virtual {p1, p2, p2, p4, p5}, Landroid/view/View;->layout(IIII)V

    .line 14
    .line 15
    .line 16
    :cond_0
    return-void
.end method

.method public final p()V
    .locals 7

    .line 1
    invoke-virtual {p0}, Le1/r;->h()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_7

    .line 6
    .line 7
    iget-boolean v0, p0, Le1/r;->s0:Z

    .line 8
    .line 9
    if-eqz v0, :cond_7

    .line 10
    .line 11
    iget-object v0, p0, Le1/r;->z:Landroid/widget/ImageView;

    .line 12
    .line 13
    if-nez v0, :cond_0

    .line 14
    .line 15
    goto :goto_2

    .line 16
    :cond_0
    iget v1, p0, Le1/r;->z0:I

    .line 17
    .line 18
    const/4 v2, 0x0

    .line 19
    if-nez v1, :cond_1

    .line 20
    .line 21
    invoke-virtual {p0, v0, v2}, Le1/r;->j(Landroid/view/View;Z)V

    .line 22
    .line 23
    .line 24
    return-void

    .line 25
    :cond_1
    iget-object v1, p0, Le1/r;->p0:LV/N;

    .line 26
    .line 27
    iget-object v3, p0, Le1/r;->V:Ljava/lang/String;

    .line 28
    .line 29
    iget-object v4, p0, Le1/r;->S:Landroid/graphics/drawable/Drawable;

    .line 30
    .line 31
    if-eqz v1, :cond_6

    .line 32
    .line 33
    const/16 v5, 0xf

    .line 34
    .line 35
    move-object v6, v1

    .line 36
    check-cast v6, LB0/e;

    .line 37
    .line 38
    invoke-virtual {v6, v5}, LB0/e;->e(I)Z

    .line 39
    .line 40
    .line 41
    move-result v5

    .line 42
    if-nez v5, :cond_2

    .line 43
    .line 44
    goto :goto_1

    .line 45
    :cond_2
    const/4 v2, 0x1

    .line 46
    invoke-virtual {p0, v0, v2}, Le1/r;->j(Landroid/view/View;Z)V

    .line 47
    .line 48
    .line 49
    check-cast v1, Ld0/D;

    .line 50
    .line 51
    invoke-virtual {v1}, Ld0/D;->d0()V

    .line 52
    .line 53
    .line 54
    iget v1, v1, Ld0/D;->F:I

    .line 55
    .line 56
    if-eqz v1, :cond_5

    .line 57
    .line 58
    if-eq v1, v2, :cond_4

    .line 59
    .line 60
    const/4 v2, 0x2

    .line 61
    if-eq v1, v2, :cond_3

    .line 62
    .line 63
    goto :goto_0

    .line 64
    :cond_3
    iget-object v1, p0, Le1/r;->U:Landroid/graphics/drawable/Drawable;

    .line 65
    .line 66
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 67
    .line 68
    .line 69
    iget-object v1, p0, Le1/r;->a0:Ljava/lang/String;

    .line 70
    .line 71
    invoke-virtual {v0, v1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 72
    .line 73
    .line 74
    goto :goto_0

    .line 75
    :cond_4
    iget-object v1, p0, Le1/r;->T:Landroid/graphics/drawable/Drawable;

    .line 76
    .line 77
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 78
    .line 79
    .line 80
    iget-object v1, p0, Le1/r;->W:Ljava/lang/String;

    .line 81
    .line 82
    invoke-virtual {v0, v1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 83
    .line 84
    .line 85
    goto :goto_0

    .line 86
    :cond_5
    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 87
    .line 88
    .line 89
    invoke-virtual {v0, v3}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 90
    .line 91
    .line 92
    :goto_0
    return-void

    .line 93
    :cond_6
    :goto_1
    invoke-virtual {p0, v0, v2}, Le1/r;->j(Landroid/view/View;Z)V

    .line 94
    .line 95
    .line 96
    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 97
    .line 98
    .line 99
    invoke-virtual {v0, v3}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 100
    .line 101
    .line 102
    :cond_7
    :goto_2
    return-void
.end method

.method public final q()V
    .locals 4

    .line 1
    const/4 v0, 0x0

    .line 2
    iget-object v1, p0, Le1/r;->k:Landroidx/recyclerview/widget/RecyclerView;

    .line 3
    .line 4
    invoke-virtual {v1, v0, v0}, Landroid/view/View;->measure(II)V

    .line 5
    .line 6
    .line 7
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    iget v2, p0, Le1/r;->r:I

    .line 12
    .line 13
    mul-int/lit8 v3, v2, 0x2

    .line 14
    .line 15
    sub-int/2addr v0, v3

    .line 16
    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    .line 17
    .line 18
    .line 19
    move-result v3

    .line 20
    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    iget-object v3, p0, Le1/r;->q:Landroid/widget/PopupWindow;

    .line 25
    .line 26
    invoke-virtual {v3, v0}, Landroid/widget/PopupWindow;->setWidth(I)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    mul-int/lit8 v2, v2, 0x2

    .line 34
    .line 35
    sub-int/2addr v0, v2

    .line 36
    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    .line 37
    .line 38
    .line 39
    move-result v1

    .line 40
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    .line 41
    .line 42
    .line 43
    move-result v0

    .line 44
    invoke-virtual {v3, v0}, Landroid/widget/PopupWindow;->setHeight(I)V

    .line 45
    .line 46
    .line 47
    return-void
.end method

.method public final r()V
    .locals 7

    .line 1
    invoke-virtual {p0}, Le1/r;->h()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_6

    .line 6
    .line 7
    iget-boolean v0, p0, Le1/r;->s0:Z

    .line 8
    .line 9
    if-eqz v0, :cond_6

    .line 10
    .line 11
    iget-object v0, p0, Le1/r;->A:Landroid/widget/ImageView;

    .line 12
    .line 13
    if-nez v0, :cond_0

    .line 14
    .line 15
    goto :goto_1

    .line 16
    :cond_0
    iget-object v1, p0, Le1/r;->p0:LV/N;

    .line 17
    .line 18
    iget-object v2, p0, Le1/r;->g:Le1/w;

    .line 19
    .line 20
    invoke-virtual {v2, v0}, Le1/w;->b(Landroid/view/View;)Z

    .line 21
    .line 22
    .line 23
    move-result v2

    .line 24
    const/4 v3, 0x0

    .line 25
    if-nez v2, :cond_1

    .line 26
    .line 27
    invoke-virtual {p0, v0, v3}, Le1/r;->j(Landroid/view/View;Z)V

    .line 28
    .line 29
    .line 30
    goto :goto_1

    .line 31
    :cond_1
    iget-object v2, p0, Le1/r;->g0:Ljava/lang/String;

    .line 32
    .line 33
    iget-object v4, p0, Le1/r;->c0:Landroid/graphics/drawable/Drawable;

    .line 34
    .line 35
    if-eqz v1, :cond_5

    .line 36
    .line 37
    const/16 v5, 0xe

    .line 38
    .line 39
    move-object v6, v1

    .line 40
    check-cast v6, LB0/e;

    .line 41
    .line 42
    invoke-virtual {v6, v5}, LB0/e;->e(I)Z

    .line 43
    .line 44
    .line 45
    move-result v5

    .line 46
    if-nez v5, :cond_2

    .line 47
    .line 48
    goto :goto_0

    .line 49
    :cond_2
    const/4 v3, 0x1

    .line 50
    invoke-virtual {p0, v0, v3}, Le1/r;->j(Landroid/view/View;Z)V

    .line 51
    .line 52
    .line 53
    check-cast v1, Ld0/D;

    .line 54
    .line 55
    invoke-virtual {v1}, Ld0/D;->d0()V

    .line 56
    .line 57
    .line 58
    iget-boolean v3, v1, Ld0/D;->G:Z

    .line 59
    .line 60
    if-eqz v3, :cond_3

    .line 61
    .line 62
    iget-object v4, p0, Le1/r;->b0:Landroid/graphics/drawable/Drawable;

    .line 63
    .line 64
    :cond_3
    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 65
    .line 66
    .line 67
    invoke-virtual {v1}, Ld0/D;->d0()V

    .line 68
    .line 69
    .line 70
    iget-boolean v1, v1, Ld0/D;->G:Z

    .line 71
    .line 72
    if-eqz v1, :cond_4

    .line 73
    .line 74
    iget-object v2, p0, Le1/r;->f0:Ljava/lang/String;

    .line 75
    .line 76
    :cond_4
    invoke-virtual {v0, v2}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 77
    .line 78
    .line 79
    goto :goto_1

    .line 80
    :cond_5
    :goto_0
    invoke-virtual {p0, v0, v3}, Le1/r;->j(Landroid/view/View;Z)V

    .line 81
    .line 82
    .line 83
    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 84
    .line 85
    .line 86
    invoke-virtual {v0, v2}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 87
    .line 88
    .line 89
    :cond_6
    :goto_1
    return-void
.end method

.method public final s()V
    .locals 22

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Le1/r;->p0:LV/N;

    .line 4
    .line 5
    if-nez v1, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    iget-boolean v2, v0, Le1/r;->t0:Z

    .line 9
    .line 10
    const/4 v3, 0x0

    .line 11
    const/4 v4, 0x1

    .line 12
    iget-object v5, v0, Le1/r;->O:LV/S;

    .line 13
    .line 14
    if-eqz v2, :cond_1

    .line 15
    .line 16
    invoke-static {v1, v5}, Le1/r;->b(LV/N;LV/S;)Z

    .line 17
    .line 18
    .line 19
    move-result v2

    .line 20
    if-eqz v2, :cond_1

    .line 21
    .line 22
    const/4 v2, 0x1

    .line 23
    goto :goto_0

    .line 24
    :cond_1
    const/4 v2, 0x0

    .line 25
    :goto_0
    iput-boolean v2, v0, Le1/r;->v0:Z

    .line 26
    .line 27
    const-wide/16 v6, 0x0

    .line 28
    .line 29
    iput-wide v6, v0, Le1/r;->E0:J

    .line 30
    .line 31
    move-object v2, v1

    .line 32
    check-cast v2, LB0/e;

    .line 33
    .line 34
    const/16 v8, 0x11

    .line 35
    .line 36
    invoke-virtual {v2, v8}, LB0/e;->e(I)Z

    .line 37
    .line 38
    .line 39
    move-result v8

    .line 40
    if-eqz v8, :cond_2

    .line 41
    .line 42
    move-object v8, v1

    .line 43
    check-cast v8, Ld0/D;

    .line 44
    .line 45
    invoke-virtual {v8}, Ld0/D;->B()LV/T;

    .line 46
    .line 47
    .line 48
    move-result-object v8

    .line 49
    goto :goto_1

    .line 50
    :cond_2
    sget-object v8, LV/T;->a:LV/P;

    .line 51
    .line 52
    :goto_1
    invoke-virtual {v8}, LV/T;->p()Z

    .line 53
    .line 54
    .line 55
    move-result v9

    .line 56
    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    .line 57
    .line 58
    .line 59
    .line 60
    .line 61
    if-nez v9, :cond_11

    .line 62
    .line 63
    check-cast v1, Ld0/D;

    .line 64
    .line 65
    invoke-virtual {v1}, Ld0/D;->x()I

    .line 66
    .line 67
    .line 68
    move-result v1

    .line 69
    iget-boolean v2, v0, Le1/r;->v0:Z

    .line 70
    .line 71
    if-eqz v2, :cond_3

    .line 72
    .line 73
    const/4 v9, 0x0

    .line 74
    goto :goto_2

    .line 75
    :cond_3
    move v9, v1

    .line 76
    :goto_2
    if-eqz v2, :cond_4

    .line 77
    .line 78
    invoke-virtual {v8}, LV/T;->o()I

    .line 79
    .line 80
    .line 81
    move-result v2

    .line 82
    sub-int/2addr v2, v4

    .line 83
    goto :goto_3

    .line 84
    :cond_4
    move v2, v1

    .line 85
    :goto_3
    move-wide v12, v6

    .line 86
    const/4 v14, 0x0

    .line 87
    :goto_4
    if-gt v9, v2, :cond_10

    .line 88
    .line 89
    if-ne v9, v1, :cond_5

    .line 90
    .line 91
    invoke-static {v12, v13}, LY/x;->W(J)J

    .line 92
    .line 93
    .line 94
    move-result-wide v6

    .line 95
    iput-wide v6, v0, Le1/r;->E0:J

    .line 96
    .line 97
    :cond_5
    invoke-virtual {v8, v9, v5}, LV/T;->n(ILV/S;)V

    .line 98
    .line 99
    .line 100
    iget-wide v6, v5, LV/S;->m:J

    .line 101
    .line 102
    cmp-long v16, v6, v10

    .line 103
    .line 104
    if-nez v16, :cond_6

    .line 105
    .line 106
    iget-boolean v1, v0, Le1/r;->v0:Z

    .line 107
    .line 108
    xor-int/2addr v1, v4

    .line 109
    invoke-static {v1}, LY/l;->i(Z)V

    .line 110
    .line 111
    .line 112
    goto/16 :goto_c

    .line 113
    .line 114
    :cond_6
    iget v6, v5, LV/S;->n:I

    .line 115
    .line 116
    :goto_5
    iget v7, v5, LV/S;->o:I

    .line 117
    .line 118
    if-gt v6, v7, :cond_f

    .line 119
    .line 120
    iget-object v7, v0, Le1/r;->N:LV/Q;

    .line 121
    .line 122
    invoke-virtual {v8, v6, v7, v3}, LV/T;->f(ILV/Q;Z)LV/Q;

    .line 123
    .line 124
    .line 125
    iget-object v15, v7, LV/Q;->g:LV/b;

    .line 126
    .line 127
    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 128
    .line 129
    .line 130
    :goto_6
    iget v10, v15, LV/b;->a:I

    .line 131
    .line 132
    if-ge v3, v10, :cond_e

    .line 133
    .line 134
    invoke-virtual {v7, v3}, LV/Q;->d(I)J

    .line 135
    .line 136
    .line 137
    iget-wide v10, v7, LV/Q;->e:J

    .line 138
    .line 139
    const-wide/16 v16, 0x0

    .line 140
    .line 141
    cmp-long v18, v10, v16

    .line 142
    .line 143
    if-ltz v18, :cond_d

    .line 144
    .line 145
    iget-object v4, v0, Le1/r;->A0:[J

    .line 146
    .line 147
    move/from16 v19, v1

    .line 148
    .line 149
    array-length v1, v4

    .line 150
    if-ne v14, v1, :cond_8

    .line 151
    .line 152
    array-length v1, v4

    .line 153
    if-nez v1, :cond_7

    .line 154
    .line 155
    const/4 v1, 0x1

    .line 156
    goto :goto_7

    .line 157
    :cond_7
    array-length v1, v4

    .line 158
    mul-int/lit8 v1, v1, 0x2

    .line 159
    .line 160
    :goto_7
    invoke-static {v4, v1}, Ljava/util/Arrays;->copyOf([JI)[J

    .line 161
    .line 162
    .line 163
    move-result-object v4

    .line 164
    iput-object v4, v0, Le1/r;->A0:[J

    .line 165
    .line 166
    iget-object v4, v0, Le1/r;->B0:[Z

    .line 167
    .line 168
    invoke-static {v4, v1}, Ljava/util/Arrays;->copyOf([ZI)[Z

    .line 169
    .line 170
    .line 171
    move-result-object v1

    .line 172
    iput-object v1, v0, Le1/r;->B0:[Z

    .line 173
    .line 174
    :cond_8
    iget-object v1, v0, Le1/r;->A0:[J

    .line 175
    .line 176
    add-long/2addr v10, v12

    .line 177
    invoke-static {v10, v11}, LY/x;->W(J)J

    .line 178
    .line 179
    .line 180
    move-result-wide v10

    .line 181
    aput-wide v10, v1, v14

    .line 182
    .line 183
    iget-object v1, v0, Le1/r;->B0:[Z

    .line 184
    .line 185
    iget-object v4, v7, LV/Q;->g:LV/b;

    .line 186
    .line 187
    invoke-virtual {v4, v3}, LV/b;->a(I)LV/a;

    .line 188
    .line 189
    .line 190
    move-result-object v4

    .line 191
    iget v10, v4, LV/a;->a:I

    .line 192
    .line 193
    const/4 v11, -0x1

    .line 194
    if-ne v10, v11, :cond_a

    .line 195
    .line 196
    move/from16 v20, v2

    .line 197
    .line 198
    :cond_9
    const/4 v4, 0x1

    .line 199
    :goto_8
    const/16 v18, 0x1

    .line 200
    .line 201
    goto :goto_a

    .line 202
    :cond_a
    const/4 v11, 0x0

    .line 203
    :goto_9
    if-ge v11, v10, :cond_c

    .line 204
    .line 205
    move/from16 v20, v2

    .line 206
    .line 207
    iget-object v2, v4, LV/a;->e:[I

    .line 208
    .line 209
    aget v2, v2, v11

    .line 210
    .line 211
    if-eqz v2, :cond_9

    .line 212
    .line 213
    move-object/from16 v21, v4

    .line 214
    .line 215
    const/4 v4, 0x1

    .line 216
    if-ne v2, v4, :cond_b

    .line 217
    .line 218
    goto :goto_8

    .line 219
    :cond_b
    add-int/lit8 v11, v11, 0x1

    .line 220
    .line 221
    move/from16 v2, v20

    .line 222
    .line 223
    move-object/from16 v4, v21

    .line 224
    .line 225
    goto :goto_9

    .line 226
    :cond_c
    move/from16 v20, v2

    .line 227
    .line 228
    const/4 v4, 0x1

    .line 229
    const/16 v18, 0x0

    .line 230
    .line 231
    :goto_a
    xor-int/lit8 v2, v18, 0x1

    .line 232
    .line 233
    aput-boolean v2, v1, v14

    .line 234
    .line 235
    add-int/lit8 v14, v14, 0x1

    .line 236
    .line 237
    goto :goto_b

    .line 238
    :cond_d
    move/from16 v19, v1

    .line 239
    .line 240
    move/from16 v20, v2

    .line 241
    .line 242
    :goto_b
    add-int/lit8 v3, v3, 0x1

    .line 243
    .line 244
    move/from16 v1, v19

    .line 245
    .line 246
    move/from16 v2, v20

    .line 247
    .line 248
    goto :goto_6

    .line 249
    :cond_e
    move/from16 v19, v1

    .line 250
    .line 251
    move/from16 v20, v2

    .line 252
    .line 253
    const-wide/16 v16, 0x0

    .line 254
    .line 255
    add-int/lit8 v6, v6, 0x1

    .line 256
    .line 257
    const/4 v3, 0x0

    .line 258
    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    .line 259
    .line 260
    .line 261
    .line 262
    .line 263
    goto/16 :goto_5

    .line 264
    .line 265
    :cond_f
    move/from16 v19, v1

    .line 266
    .line 267
    move/from16 v20, v2

    .line 268
    .line 269
    const-wide/16 v16, 0x0

    .line 270
    .line 271
    iget-wide v1, v5, LV/S;->m:J

    .line 272
    .line 273
    add-long/2addr v12, v1

    .line 274
    add-int/lit8 v9, v9, 0x1

    .line 275
    .line 276
    move-wide/from16 v6, v16

    .line 277
    .line 278
    move/from16 v1, v19

    .line 279
    .line 280
    move/from16 v2, v20

    .line 281
    .line 282
    const/4 v3, 0x0

    .line 283
    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    .line 284
    .line 285
    .line 286
    .line 287
    .line 288
    goto/16 :goto_4

    .line 289
    .line 290
    :cond_10
    :goto_c
    move-wide v6, v12

    .line 291
    goto :goto_e

    .line 292
    :cond_11
    move-wide/from16 v16, v6

    .line 293
    .line 294
    const/16 v1, 0x10

    .line 295
    .line 296
    invoke-virtual {v2, v1}, LB0/e;->e(I)Z

    .line 297
    .line 298
    .line 299
    move-result v1

    .line 300
    if-eqz v1, :cond_12

    .line 301
    .line 302
    invoke-virtual {v2}, LB0/e;->b()J

    .line 303
    .line 304
    .line 305
    move-result-wide v1

    .line 306
    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    .line 307
    .line 308
    .line 309
    .line 310
    .line 311
    cmp-long v3, v1, v5

    .line 312
    .line 313
    if-eqz v3, :cond_12

    .line 314
    .line 315
    invoke-static {v1, v2}, LY/x;->L(J)J

    .line 316
    .line 317
    .line 318
    move-result-wide v6

    .line 319
    :goto_d
    const/4 v14, 0x0

    .line 320
    goto :goto_e

    .line 321
    :cond_12
    move-wide/from16 v6, v16

    .line 322
    .line 323
    goto :goto_d

    .line 324
    :goto_e
    invoke-static {v6, v7}, LY/x;->W(J)J

    .line 325
    .line 326
    .line 327
    move-result-wide v1

    .line 328
    iget-object v3, v0, Le1/r;->I:Landroid/widget/TextView;

    .line 329
    .line 330
    if-eqz v3, :cond_13

    .line 331
    .line 332
    iget-object v5, v0, Le1/r;->L:Ljava/lang/StringBuilder;

    .line 333
    .line 334
    iget-object v6, v0, Le1/r;->M:Ljava/util/Formatter;

    .line 335
    .line 336
    invoke-static {v5, v6, v1, v2}, LY/x;->z(Ljava/lang/StringBuilder;Ljava/util/Formatter;J)Ljava/lang/String;

    .line 337
    .line 338
    .line 339
    move-result-object v5

    .line 340
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 341
    .line 342
    .line 343
    :cond_13
    iget-object v3, v0, Le1/r;->K:Le1/J;

    .line 344
    .line 345
    if-eqz v3, :cond_17

    .line 346
    .line 347
    check-cast v3, Le1/e;

    .line 348
    .line 349
    invoke-virtual {v3, v1, v2}, Le1/e;->setDuration(J)V

    .line 350
    .line 351
    .line 352
    iget-object v1, v0, Le1/r;->C0:[J

    .line 353
    .line 354
    array-length v2, v1

    .line 355
    add-int v5, v14, v2

    .line 356
    .line 357
    iget-object v6, v0, Le1/r;->A0:[J

    .line 358
    .line 359
    array-length v7, v6

    .line 360
    if-le v5, v7, :cond_14

    .line 361
    .line 362
    invoke-static {v6, v5}, Ljava/util/Arrays;->copyOf([JI)[J

    .line 363
    .line 364
    .line 365
    move-result-object v6

    .line 366
    iput-object v6, v0, Le1/r;->A0:[J

    .line 367
    .line 368
    iget-object v6, v0, Le1/r;->B0:[Z

    .line 369
    .line 370
    invoke-static {v6, v5}, Ljava/util/Arrays;->copyOf([ZI)[Z

    .line 371
    .line 372
    .line 373
    move-result-object v6

    .line 374
    iput-object v6, v0, Le1/r;->B0:[Z

    .line 375
    .line 376
    :cond_14
    iget-object v6, v0, Le1/r;->A0:[J

    .line 377
    .line 378
    const/4 v7, 0x0

    .line 379
    invoke-static {v1, v7, v6, v14, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 380
    .line 381
    .line 382
    iget-object v1, v0, Le1/r;->D0:[Z

    .line 383
    .line 384
    iget-object v6, v0, Le1/r;->B0:[Z

    .line 385
    .line 386
    invoke-static {v1, v7, v6, v14, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 387
    .line 388
    .line 389
    iget-object v1, v0, Le1/r;->A0:[J

    .line 390
    .line 391
    iget-object v2, v0, Le1/r;->B0:[Z

    .line 392
    .line 393
    if-eqz v5, :cond_16

    .line 394
    .line 395
    if-eqz v1, :cond_15

    .line 396
    .line 397
    if-eqz v2, :cond_15

    .line 398
    .line 399
    goto :goto_f

    .line 400
    :cond_15
    const/4 v4, 0x0

    .line 401
    :cond_16
    :goto_f
    invoke-static {v4}, LY/l;->d(Z)V

    .line 402
    .line 403
    .line 404
    iput v5, v3, Le1/e;->S:I

    .line 405
    .line 406
    iput-object v1, v3, Le1/e;->T:[J

    .line 407
    .line 408
    iput-object v2, v3, Le1/e;->U:[Z

    .line 409
    .line 410
    invoke-virtual {v3}, Le1/e;->e()V

    .line 411
    .line 412
    .line 413
    :cond_17
    invoke-virtual/range {p0 .. p0}, Le1/r;->o()V

    .line 414
    .line 415
    .line 416
    return-void
.end method

.method public setAnimationEnabled(Z)V
    .locals 1

    .line 1
    iget-object v0, p0, Le1/r;->g:Le1/w;

    .line 2
    .line 3
    iput-boolean p1, v0, Le1/w;->C:Z

    .line 4
    .line 5
    return-void
.end method

.method public setOnFullScreenModeChangedListener(Le1/h;)V
    .locals 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    iput-object p1, p0, Le1/r;->q0:Le1/h;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    const/4 v1, 0x1

    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    const/4 v2, 0x1

    .line 8
    goto :goto_0

    .line 9
    :cond_0
    const/4 v2, 0x0

    .line 10
    :goto_0
    const/16 v3, 0x8

    .line 11
    .line 12
    iget-object v4, p0, Le1/r;->D:Landroid/widget/ImageView;

    .line 13
    .line 14
    if-nez v4, :cond_1

    .line 15
    .line 16
    goto :goto_1

    .line 17
    :cond_1
    if-eqz v2, :cond_2

    .line 18
    .line 19
    invoke-virtual {v4, v0}, Landroid/view/View;->setVisibility(I)V

    .line 20
    .line 21
    .line 22
    goto :goto_1

    .line 23
    :cond_2
    invoke-virtual {v4, v3}, Landroid/view/View;->setVisibility(I)V

    .line 24
    .line 25
    .line 26
    :goto_1
    if-eqz p1, :cond_3

    .line 27
    .line 28
    goto :goto_2

    .line 29
    :cond_3
    const/4 v1, 0x0

    .line 30
    :goto_2
    iget-object p1, p0, Le1/r;->E:Landroid/widget/ImageView;

    .line 31
    .line 32
    if-nez p1, :cond_4

    .line 33
    .line 34
    goto :goto_3

    .line 35
    :cond_4
    if-eqz v1, :cond_5

    .line 36
    .line 37
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 38
    .line 39
    .line 40
    goto :goto_3

    .line 41
    :cond_5
    invoke-virtual {p1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 42
    .line 43
    .line 44
    :goto_3
    return-void
.end method

.method public setPlayer(LV/N;)V
    .locals 4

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
    const/4 v2, 0x0

    .line 10
    const/4 v3, 0x1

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
    if-eqz p1, :cond_1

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
    if-ne v0, v1, :cond_2

    .line 31
    .line 32
    :cond_1
    const/4 v2, 0x1

    .line 33
    :cond_2
    invoke-static {v2}, LY/l;->d(Z)V

    .line 34
    .line 35
    .line 36
    iget-object v0, p0, Le1/r;->p0:LV/N;

    .line 37
    .line 38
    if-ne v0, p1, :cond_3

    .line 39
    .line 40
    return-void

    .line 41
    :cond_3
    iget-object v1, p0, Le1/r;->i:Le1/g;

    .line 42
    .line 43
    if-eqz v0, :cond_4

    .line 44
    .line 45
    check-cast v0, Ld0/D;

    .line 46
    .line 47
    invoke-virtual {v0, v1}, Ld0/D;->P(LV/L;)V

    .line 48
    .line 49
    .line 50
    :cond_4
    iput-object p1, p0, Le1/r;->p0:LV/N;

    .line 51
    .line 52
    if-eqz p1, :cond_5

    .line 53
    .line 54
    check-cast p1, Ld0/D;

    .line 55
    .line 56
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 57
    .line 58
    .line 59
    iget-object p1, p1, Ld0/D;->l:LY/k;

    .line 60
    .line 61
    invoke-virtual {p1, v1}, LY/k;->a(Ljava/lang/Object;)V

    .line 62
    .line 63
    .line 64
    :cond_5
    invoke-virtual {p0}, Le1/r;->i()V

    .line 65
    .line 66
    .line 67
    return-void
.end method

.method public setProgressUpdateListener(Le1/k;)V
    .locals 0

    .line 1
    return-void
.end method

.method public setRepeatToggleModes(I)V
    .locals 4

    .line 1
    iput p1, p0, Le1/r;->z0:I

    .line 2
    .line 3
    iget-object v0, p0, Le1/r;->p0:LV/N;

    .line 4
    .line 5
    const/4 v1, 0x0

    .line 6
    const/4 v2, 0x1

    .line 7
    if-eqz v0, :cond_2

    .line 8
    .line 9
    const/16 v3, 0xf

    .line 10
    .line 11
    check-cast v0, LB0/e;

    .line 12
    .line 13
    invoke-virtual {v0, v3}, LB0/e;->e(I)Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-eqz v0, :cond_2

    .line 18
    .line 19
    iget-object v0, p0, Le1/r;->p0:LV/N;

    .line 20
    .line 21
    check-cast v0, Ld0/D;

    .line 22
    .line 23
    invoke-virtual {v0}, Ld0/D;->d0()V

    .line 24
    .line 25
    .line 26
    iget v0, v0, Ld0/D;->F:I

    .line 27
    .line 28
    if-nez p1, :cond_0

    .line 29
    .line 30
    if-eqz v0, :cond_0

    .line 31
    .line 32
    iget-object v0, p0, Le1/r;->p0:LV/N;

    .line 33
    .line 34
    check-cast v0, Ld0/D;

    .line 35
    .line 36
    invoke-virtual {v0, v1}, Ld0/D;->V(I)V

    .line 37
    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_0
    const/4 v3, 0x2

    .line 41
    if-ne p1, v2, :cond_1

    .line 42
    .line 43
    if-ne v0, v3, :cond_1

    .line 44
    .line 45
    iget-object v0, p0, Le1/r;->p0:LV/N;

    .line 46
    .line 47
    check-cast v0, Ld0/D;

    .line 48
    .line 49
    invoke-virtual {v0, v2}, Ld0/D;->V(I)V

    .line 50
    .line 51
    .line 52
    goto :goto_0

    .line 53
    :cond_1
    if-ne p1, v3, :cond_2

    .line 54
    .line 55
    if-ne v0, v2, :cond_2

    .line 56
    .line 57
    iget-object v0, p0, Le1/r;->p0:LV/N;

    .line 58
    .line 59
    check-cast v0, Ld0/D;

    .line 60
    .line 61
    invoke-virtual {v0, v3}, Ld0/D;->V(I)V

    .line 62
    .line 63
    .line 64
    :cond_2
    :goto_0
    if-eqz p1, :cond_3

    .line 65
    .line 66
    const/4 v1, 0x1

    .line 67
    :cond_3
    iget-object p1, p0, Le1/r;->g:Le1/w;

    .line 68
    .line 69
    iget-object v0, p0, Le1/r;->z:Landroid/widget/ImageView;

    .line 70
    .line 71
    invoke-virtual {p1, v0, v1}, Le1/w;->h(Landroid/view/View;Z)V

    .line 72
    .line 73
    .line 74
    invoke-virtual {p0}, Le1/r;->p()V

    .line 75
    .line 76
    .line 77
    return-void
.end method

.method public setShowFastForwardButton(Z)V
    .locals 2

    .line 1
    iget-object v0, p0, Le1/r;->g:Le1/w;

    .line 2
    .line 3
    iget-object v1, p0, Le1/r;->v:Landroid/view/View;

    .line 4
    .line 5
    invoke-virtual {v0, v1, p1}, Le1/w;->h(Landroid/view/View;Z)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0}, Le1/r;->l()V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public setShowMultiWindowTimeBar(Z)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    iput-boolean p1, p0, Le1/r;->t0:Z

    .line 2
    .line 3
    invoke-virtual {p0}, Le1/r;->s()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public setShowNextButton(Z)V
    .locals 2

    .line 1
    iget-object v0, p0, Le1/r;->g:Le1/w;

    .line 2
    .line 3
    iget-object v1, p0, Le1/r;->t:Landroid/widget/ImageView;

    .line 4
    .line 5
    invoke-virtual {v0, v1, p1}, Le1/w;->h(Landroid/view/View;Z)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0}, Le1/r;->l()V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public setShowPlayButtonIfPlaybackIsSuppressed(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Le1/r;->u0:Z

    .line 2
    .line 3
    invoke-virtual {p0}, Le1/r;->m()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public setShowPreviousButton(Z)V
    .locals 2

    .line 1
    iget-object v0, p0, Le1/r;->g:Le1/w;

    .line 2
    .line 3
    iget-object v1, p0, Le1/r;->s:Landroid/widget/ImageView;

    .line 4
    .line 5
    invoke-virtual {v0, v1, p1}, Le1/w;->h(Landroid/view/View;Z)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0}, Le1/r;->l()V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public setShowRewindButton(Z)V
    .locals 2

    .line 1
    iget-object v0, p0, Le1/r;->g:Le1/w;

    .line 2
    .line 3
    iget-object v1, p0, Le1/r;->w:Landroid/view/View;

    .line 4
    .line 5
    invoke-virtual {v0, v1, p1}, Le1/w;->h(Landroid/view/View;Z)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0}, Le1/r;->l()V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public setShowShuffleButton(Z)V
    .locals 2

    .line 1
    iget-object v0, p0, Le1/r;->g:Le1/w;

    .line 2
    .line 3
    iget-object v1, p0, Le1/r;->A:Landroid/widget/ImageView;

    .line 4
    .line 5
    invoke-virtual {v0, v1, p1}, Le1/w;->h(Landroid/view/View;Z)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0}, Le1/r;->r()V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public setShowSubtitleButton(Z)V
    .locals 2

    .line 1
    iget-object v0, p0, Le1/r;->g:Le1/w;

    .line 2
    .line 3
    iget-object v1, p0, Le1/r;->C:Landroid/widget/ImageView;

    .line 4
    .line 5
    invoke-virtual {v0, v1, p1}, Le1/w;->h(Landroid/view/View;Z)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public setShowTimeoutMs(I)V
    .locals 0

    .line 1
    iput p1, p0, Le1/r;->x0:I

    .line 2
    .line 3
    invoke-virtual {p0}, Le1/r;->g()Z

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    if-eqz p1, :cond_0

    .line 8
    .line 9
    iget-object p1, p0, Le1/r;->g:Le1/w;

    .line 10
    .line 11
    invoke-virtual {p1}, Le1/w;->g()V

    .line 12
    .line 13
    .line 14
    :cond_0
    return-void
.end method

.method public setShowVrButton(Z)V
    .locals 2

    .line 1
    iget-object v0, p0, Le1/r;->g:Le1/w;

    .line 2
    .line 3
    iget-object v1, p0, Le1/r;->B:Landroid/widget/ImageView;

    .line 4
    .line 5
    invoke-virtual {v0, v1, p1}, Le1/w;->h(Landroid/view/View;Z)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public setTimeBarMinUpdateInterval(I)V
    .locals 2

    .line 1
    const/16 v0, 0x10

    .line 2
    .line 3
    const/16 v1, 0x3e8

    .line 4
    .line 5
    invoke-static {p1, v0, v1}, LY/x;->i(III)I

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    iput p1, p0, Le1/r;->y0:I

    .line 10
    .line 11
    return-void
.end method

.method public setVrButtonListener(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 1
    iget-object v0, p0, Le1/r;->B:Landroid/widget/ImageView;

    .line 2
    .line 3
    if-eqz v0, :cond_1

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 6
    .line 7
    .line 8
    if-eqz p1, :cond_0

    .line 9
    .line 10
    const/4 p1, 0x1

    .line 11
    goto :goto_0

    .line 12
    :cond_0
    const/4 p1, 0x0

    .line 13
    :goto_0
    invoke-virtual {p0, v0, p1}, Le1/r;->j(Landroid/view/View;Z)V

    .line 14
    .line 15
    .line 16
    :cond_1
    return-void
.end method

.method public final t()V
    .locals 11

    .line 1
    iget-object v0, p0, Le1/r;->n:Le1/f;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    iput-object v1, v0, Le1/f;->c:Ljava/util/List;

    .line 11
    .line 12
    iget-object v1, p0, Le1/r;->o:Le1/f;

    .line 13
    .line 14
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 15
    .line 16
    .line 17
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    iput-object v2, v1, Le1/f;->c:Ljava/util/List;

    .line 22
    .line 23
    iget-object v2, p0, Le1/r;->p0:LV/N;

    .line 24
    .line 25
    const/4 v3, 0x0

    .line 26
    const/4 v4, 0x1

    .line 27
    iget-object v5, p0, Le1/r;->C:Landroid/widget/ImageView;

    .line 28
    .line 29
    if-eqz v2, :cond_6

    .line 30
    .line 31
    const/16 v6, 0x1e

    .line 32
    .line 33
    check-cast v2, LB0/e;

    .line 34
    .line 35
    invoke-virtual {v2, v6}, LB0/e;->e(I)Z

    .line 36
    .line 37
    .line 38
    move-result v2

    .line 39
    if-eqz v2, :cond_6

    .line 40
    .line 41
    iget-object v2, p0, Le1/r;->p0:LV/N;

    .line 42
    .line 43
    const/16 v6, 0x1d

    .line 44
    .line 45
    check-cast v2, LB0/e;

    .line 46
    .line 47
    invoke-virtual {v2, v6}, LB0/e;->e(I)Z

    .line 48
    .line 49
    .line 50
    move-result v2

    .line 51
    if-nez v2, :cond_0

    .line 52
    .line 53
    goto/16 :goto_2

    .line 54
    .line 55
    :cond_0
    iget-object v2, p0, Le1/r;->p0:LV/N;

    .line 56
    .line 57
    check-cast v2, Ld0/D;

    .line 58
    .line 59
    invoke-virtual {v2}, Ld0/D;->C()LV/a0;

    .line 60
    .line 61
    .line 62
    move-result-object v2

    .line 63
    invoke-virtual {p0, v2, v4}, Le1/r;->e(LV/a0;I)LG1/Y;

    .line 64
    .line 65
    .line 66
    move-result-object v6

    .line 67
    iput-object v6, v1, Le1/f;->c:Ljava/util/List;

    .line 68
    .line 69
    iget-object v7, v1, Le1/f;->f:Le1/r;

    .line 70
    .line 71
    iget-object v8, v7, Le1/r;->p0:LV/N;

    .line 72
    .line 73
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 74
    .line 75
    .line 76
    check-cast v8, Ld0/D;

    .line 77
    .line 78
    invoke-virtual {v8}, Ld0/D;->I()Lq0/j;

    .line 79
    .line 80
    .line 81
    move-result-object v8

    .line 82
    invoke-virtual {v6}, Ljava/util/AbstractCollection;->isEmpty()Z

    .line 83
    .line 84
    .line 85
    move-result v9

    .line 86
    iget-object v10, v7, Le1/r;->l:Le1/m;

    .line 87
    .line 88
    if-eqz v9, :cond_1

    .line 89
    .line 90
    invoke-virtual {v7}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    .line 91
    .line 92
    .line 93
    move-result-object v1

    .line 94
    const v6, 0x7f110050

    .line 95
    .line 96
    .line 97
    invoke-virtual {v1, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object v1

    .line 101
    iget-object v6, v10, Le1/m;->d:[Ljava/lang/String;

    .line 102
    .line 103
    aput-object v1, v6, v4

    .line 104
    .line 105
    goto :goto_1

    .line 106
    :cond_1
    invoke-virtual {v1, v8}, Le1/f;->d(Lq0/j;)Z

    .line 107
    .line 108
    .line 109
    move-result v1

    .line 110
    if-nez v1, :cond_2

    .line 111
    .line 112
    invoke-virtual {v7}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    .line 113
    .line 114
    .line 115
    move-result-object v1

    .line 116
    const v6, 0x7f11004f

    .line 117
    .line 118
    .line 119
    invoke-virtual {v1, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object v1

    .line 123
    iget-object v6, v10, Le1/m;->d:[Ljava/lang/String;

    .line 124
    .line 125
    aput-object v1, v6, v4

    .line 126
    .line 127
    goto :goto_1

    .line 128
    :cond_2
    const/4 v1, 0x0

    .line 129
    :goto_0
    iget v7, v6, LG1/Y;->j:I

    .line 130
    .line 131
    if-ge v1, v7, :cond_4

    .line 132
    .line 133
    invoke-virtual {v6, v1}, LG1/Y;->get(I)Ljava/lang/Object;

    .line 134
    .line 135
    .line 136
    move-result-object v7

    .line 137
    check-cast v7, Le1/o;

    .line 138
    .line 139
    iget-object v8, v7, Le1/o;->a:LV/Z;

    .line 140
    .line 141
    iget-object v8, v8, LV/Z;->e:[Z

    .line 142
    .line 143
    iget v9, v7, Le1/o;->b:I

    .line 144
    .line 145
    aget-boolean v8, v8, v9

    .line 146
    .line 147
    if-eqz v8, :cond_3

    .line 148
    .line 149
    iget-object v1, v10, Le1/m;->d:[Ljava/lang/String;

    .line 150
    .line 151
    iget-object v6, v7, Le1/o;->c:Ljava/lang/String;

    .line 152
    .line 153
    aput-object v6, v1, v4

    .line 154
    .line 155
    goto :goto_1

    .line 156
    :cond_3
    add-int/lit8 v1, v1, 0x1

    .line 157
    .line 158
    goto :goto_0

    .line 159
    :cond_4
    :goto_1
    iget-object v1, p0, Le1/r;->g:Le1/w;

    .line 160
    .line 161
    invoke-virtual {v1, v5}, Le1/w;->b(Landroid/view/View;)Z

    .line 162
    .line 163
    .line 164
    move-result v1

    .line 165
    if-eqz v1, :cond_5

    .line 166
    .line 167
    const/4 v1, 0x3

    .line 168
    invoke-virtual {p0, v2, v1}, Le1/r;->e(LV/a0;I)LG1/Y;

    .line 169
    .line 170
    .line 171
    move-result-object v1

    .line 172
    invoke-virtual {v0, v1}, Le1/f;->e(Ljava/util/List;)V

    .line 173
    .line 174
    .line 175
    goto :goto_2

    .line 176
    :cond_5
    sget-object v1, LG1/Y;->k:LG1/Y;

    .line 177
    .line 178
    invoke-virtual {v0, v1}, Le1/f;->e(Ljava/util/List;)V

    .line 179
    .line 180
    .line 181
    :cond_6
    :goto_2
    invoke-virtual {v0}, Le1/f;->a()I

    .line 182
    .line 183
    .line 184
    move-result v0

    .line 185
    if-lez v0, :cond_7

    .line 186
    .line 187
    const/4 v0, 0x1

    .line 188
    goto :goto_3

    .line 189
    :cond_7
    const/4 v0, 0x0

    .line 190
    :goto_3
    invoke-virtual {p0, v5, v0}, Le1/r;->j(Landroid/view/View;Z)V

    .line 191
    .line 192
    .line 193
    iget-object v0, p0, Le1/r;->l:Le1/m;

    .line 194
    .line 195
    invoke-virtual {v0, v4}, Le1/m;->d(I)Z

    .line 196
    .line 197
    .line 198
    move-result v1

    .line 199
    if-nez v1, :cond_8

    .line 200
    .line 201
    invoke-virtual {v0, v3}, Le1/m;->d(I)Z

    .line 202
    .line 203
    .line 204
    move-result v0

    .line 205
    if-eqz v0, :cond_9

    .line 206
    .line 207
    :cond_8
    const/4 v3, 0x1

    .line 208
    :cond_9
    iget-object v0, p0, Le1/r;->F:Landroid/view/View;

    .line 209
    .line 210
    invoke-virtual {p0, v0, v3}, Le1/r;->j(Landroid/view/View;Z)V

    .line 211
    .line 212
    .line 213
    return-void
.end method
