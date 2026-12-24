.class public final LP/g;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final A:[B

.field public static final B:[Ljava/lang/String;

.field public static final C:[I

.field public static final D:[B

.field public static final E:LP/d;

.field public static final F:[[LP/d;

.field public static final G:[LP/d;

.field public static final H:[Ljava/util/HashMap;

.field public static final I:[Ljava/util/HashMap;

.field public static final J:Ljava/util/HashSet;

.field public static final K:Ljava/util/HashMap;

.field public static final L:Ljava/nio/charset/Charset;

.field public static final M:[B

.field public static final N:[B

.field public static final l:Z

.field public static final m:[I

.field public static final n:[I

.field public static final o:[B

.field public static final p:[B

.field public static final q:[B

.field public static final r:[B

.field public static final s:[B

.field public static final t:[B

.field public static final u:[B

.field public static final v:[B

.field public static final w:[B

.field public static final x:[B

.field public static final y:[B

.field public static final z:[B


# instance fields
.field public final a:Ljava/io/FileDescriptor;

.field public final b:Landroid/content/res/AssetManager$AssetInputStream;

.field public c:I

.field public final d:[Ljava/util/HashMap;

.field public final e:Ljava/util/HashSet;

.field public f:Ljava/nio/ByteOrder;

.field public g:Z

.field public h:I

.field public i:I

.field public j:I

.field public k:I


# direct methods
.method static constructor <clinit>()V
    .locals 119

    .line 1
    const/4 v0, 0x3

    .line 2
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 3
    .line 4
    .line 5
    move-result-object v1

    .line 6
    const-string v2, "ExifInterface"

    .line 7
    .line 8
    invoke-static {v2, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    .line 9
    .line 10
    .line 11
    move-result v2

    .line 12
    sput-boolean v2, LP/g;->l:Z

    .line 13
    .line 14
    const/4 v2, 0x1

    .line 15
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 16
    .line 17
    .line 18
    move-result-object v3

    .line 19
    const/4 v4, 0x6

    .line 20
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 21
    .line 22
    .line 23
    move-result-object v5

    .line 24
    const/16 v6, 0x8

    .line 25
    .line 26
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 27
    .line 28
    .line 29
    move-result-object v7

    .line 30
    const/4 v8, 0x4

    .line 31
    new-array v9, v8, [Ljava/lang/Integer;

    .line 32
    .line 33
    const/4 v10, 0x0

    .line 34
    aput-object v3, v9, v10

    .line 35
    .line 36
    aput-object v5, v9, v2

    .line 37
    .line 38
    const/4 v5, 0x2

    .line 39
    aput-object v1, v9, v5

    .line 40
    .line 41
    aput-object v7, v9, v0

    .line 42
    .line 43
    invoke-static {v9}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 44
    .line 45
    .line 46
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 47
    .line 48
    .line 49
    move-result-object v9

    .line 50
    const/4 v11, 0x7

    .line 51
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 52
    .line 53
    .line 54
    move-result-object v12

    .line 55
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 56
    .line 57
    .line 58
    move-result-object v13

    .line 59
    const/4 v14, 0x5

    .line 60
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 61
    .line 62
    .line 63
    move-result-object v15

    .line 64
    new-array v11, v8, [Ljava/lang/Integer;

    .line 65
    .line 66
    aput-object v9, v11, v10

    .line 67
    .line 68
    aput-object v12, v11, v2

    .line 69
    .line 70
    aput-object v13, v11, v5

    .line 71
    .line 72
    aput-object v15, v11, v0

    .line 73
    .line 74
    invoke-static {v11}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 75
    .line 76
    .line 77
    filled-new-array {v6, v6, v6}, [I

    .line 78
    .line 79
    .line 80
    move-result-object v11

    .line 81
    sput-object v11, LP/g;->m:[I

    .line 82
    .line 83
    filled-new-array {v6}, [I

    .line 84
    .line 85
    .line 86
    move-result-object v11

    .line 87
    sput-object v11, LP/g;->n:[I

    .line 88
    .line 89
    new-array v11, v0, [B

    .line 90
    .line 91
    fill-array-data v11, :array_0

    .line 92
    .line 93
    .line 94
    sput-object v11, LP/g;->o:[B

    .line 95
    .line 96
    new-array v11, v8, [B

    .line 97
    .line 98
    fill-array-data v11, :array_1

    .line 99
    .line 100
    .line 101
    sput-object v11, LP/g;->p:[B

    .line 102
    .line 103
    new-array v11, v8, [B

    .line 104
    .line 105
    fill-array-data v11, :array_2

    .line 106
    .line 107
    .line 108
    sput-object v11, LP/g;->q:[B

    .line 109
    .line 110
    new-array v11, v8, [B

    .line 111
    .line 112
    fill-array-data v11, :array_3

    .line 113
    .line 114
    .line 115
    sput-object v11, LP/g;->r:[B

    .line 116
    .line 117
    new-array v11, v4, [B

    .line 118
    .line 119
    fill-array-data v11, :array_4

    .line 120
    .line 121
    .line 122
    sput-object v11, LP/g;->s:[B

    .line 123
    .line 124
    const/16 v13, 0xa

    .line 125
    .line 126
    new-array v11, v13, [B

    .line 127
    .line 128
    fill-array-data v11, :array_5

    .line 129
    .line 130
    .line 131
    sput-object v11, LP/g;->t:[B

    .line 132
    .line 133
    new-array v11, v6, [B

    .line 134
    .line 135
    fill-array-data v11, :array_6

    .line 136
    .line 137
    .line 138
    sput-object v11, LP/g;->u:[B

    .line 139
    .line 140
    new-array v11, v8, [B

    .line 141
    .line 142
    fill-array-data v11, :array_7

    .line 143
    .line 144
    .line 145
    sput-object v11, LP/g;->v:[B

    .line 146
    .line 147
    new-array v11, v8, [B

    .line 148
    .line 149
    fill-array-data v11, :array_8

    .line 150
    .line 151
    .line 152
    sput-object v11, LP/g;->w:[B

    .line 153
    .line 154
    new-array v11, v8, [B

    .line 155
    .line 156
    fill-array-data v11, :array_9

    .line 157
    .line 158
    .line 159
    sput-object v11, LP/g;->x:[B

    .line 160
    .line 161
    new-array v11, v8, [B

    .line 162
    .line 163
    fill-array-data v11, :array_a

    .line 164
    .line 165
    .line 166
    sput-object v11, LP/g;->y:[B

    .line 167
    .line 168
    new-array v11, v8, [B

    .line 169
    .line 170
    fill-array-data v11, :array_b

    .line 171
    .line 172
    .line 173
    sput-object v11, LP/g;->z:[B

    .line 174
    .line 175
    new-array v11, v8, [B

    .line 176
    .line 177
    fill-array-data v11, :array_c

    .line 178
    .line 179
    .line 180
    sput-object v11, LP/g;->A:[B

    .line 181
    .line 182
    const-string v11, "VP8X"

    .line 183
    .line 184
    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    .line 185
    .line 186
    .line 187
    move-result-object v13

    .line 188
    invoke-virtual {v11, v13}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 189
    .line 190
    .line 191
    const-string v11, "VP8L"

    .line 192
    .line 193
    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    .line 194
    .line 195
    .line 196
    move-result-object v13

    .line 197
    invoke-virtual {v11, v13}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 198
    .line 199
    .line 200
    const-string v11, "VP8 "

    .line 201
    .line 202
    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    .line 203
    .line 204
    .line 205
    move-result-object v13

    .line 206
    invoke-virtual {v11, v13}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 207
    .line 208
    .line 209
    const-string v11, "ANIM"

    .line 210
    .line 211
    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    .line 212
    .line 213
    .line 214
    move-result-object v13

    .line 215
    invoke-virtual {v11, v13}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 216
    .line 217
    .line 218
    const-string v11, "ANMF"

    .line 219
    .line 220
    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    .line 221
    .line 222
    .line 223
    move-result-object v13

    .line 224
    invoke-virtual {v11, v13}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 225
    .line 226
    .line 227
    const-string v27, "SRATIONAL"

    .line 228
    .line 229
    const-string v28, "SINGLE"

    .line 230
    .line 231
    const-string v17, ""

    .line 232
    .line 233
    const-string v18, "BYTE"

    .line 234
    .line 235
    const-string v19, "STRING"

    .line 236
    .line 237
    const-string v20, "USHORT"

    .line 238
    .line 239
    const-string v21, "ULONG"

    .line 240
    .line 241
    const-string v22, "URATIONAL"

    .line 242
    .line 243
    const-string v23, "SBYTE"

    .line 244
    .line 245
    const-string v24, "UNDEFINED"

    .line 246
    .line 247
    const-string v25, "SSHORT"

    .line 248
    .line 249
    const-string v26, "SLONG"

    .line 250
    .line 251
    const-string v29, "DOUBLE"

    .line 252
    .line 253
    const-string v30, "IFD"

    .line 254
    .line 255
    filled-new-array/range {v17 .. v30}, [Ljava/lang/String;

    .line 256
    .line 257
    .line 258
    move-result-object v11

    .line 259
    sput-object v11, LP/g;->B:[Ljava/lang/String;

    .line 260
    .line 261
    const/16 v11, 0xe

    .line 262
    .line 263
    new-array v13, v11, [I

    .line 264
    .line 265
    fill-array-data v13, :array_d

    .line 266
    .line 267
    .line 268
    sput-object v13, LP/g;->C:[I

    .line 269
    .line 270
    new-array v13, v6, [B

    .line 271
    .line 272
    fill-array-data v13, :array_e

    .line 273
    .line 274
    .line 275
    sput-object v13, LP/g;->D:[B

    .line 276
    .line 277
    new-instance v13, LP/d;

    .line 278
    .line 279
    const-string v11, "NewSubfileType"

    .line 280
    .line 281
    const/16 v6, 0xfe

    .line 282
    .line 283
    invoke-direct {v13, v6, v8, v11}, LP/d;-><init>(IILjava/lang/String;)V

    .line 284
    .line 285
    .line 286
    new-instance v6, LP/d;

    .line 287
    .line 288
    const-string v10, "SubfileType"

    .line 289
    .line 290
    const/16 v2, 0xff

    .line 291
    .line 292
    invoke-direct {v6, v2, v8, v10}, LP/d;-><init>(IILjava/lang/String;)V

    .line 293
    .line 294
    .line 295
    new-instance v2, LP/d;

    .line 296
    .line 297
    const-string v4, "ImageWidth"

    .line 298
    .line 299
    const/16 v14, 0x100

    .line 300
    .line 301
    invoke-direct {v2, v4, v14, v0, v8}, LP/d;-><init>(Ljava/lang/String;III)V

    .line 302
    .line 303
    .line 304
    new-instance v4, LP/d;

    .line 305
    .line 306
    const-string v14, "ImageLength"

    .line 307
    .line 308
    const/16 v5, 0x101

    .line 309
    .line 310
    invoke-direct {v4, v14, v5, v0, v8}, LP/d;-><init>(Ljava/lang/String;III)V

    .line 311
    .line 312
    .line 313
    new-instance v14, LP/d;

    .line 314
    .line 315
    const-string v5, "BitsPerSample"

    .line 316
    .line 317
    const/16 v8, 0x102

    .line 318
    .line 319
    invoke-direct {v14, v8, v0, v5}, LP/d;-><init>(IILjava/lang/String;)V

    .line 320
    .line 321
    .line 322
    new-instance v8, LP/d;

    .line 323
    .line 324
    move-object/from16 v30, v7

    .line 325
    .line 326
    const-string v7, "Compression"

    .line 327
    .line 328
    move-object/from16 v31, v12

    .line 329
    .line 330
    const/16 v12, 0x103

    .line 331
    .line 332
    invoke-direct {v8, v12, v0, v7}, LP/d;-><init>(IILjava/lang/String;)V

    .line 333
    .line 334
    .line 335
    new-instance v12, LP/d;

    .line 336
    .line 337
    move-object/from16 v33, v1

    .line 338
    .line 339
    const-string v1, "PhotometricInterpretation"

    .line 340
    .line 341
    move-object/from16 v34, v9

    .line 342
    .line 343
    const/16 v9, 0x106

    .line 344
    .line 345
    invoke-direct {v12, v9, v0, v1}, LP/d;-><init>(IILjava/lang/String;)V

    .line 346
    .line 347
    .line 348
    new-instance v9, LP/d;

    .line 349
    .line 350
    const-string v0, "ImageDescription"

    .line 351
    .line 352
    move-object/from16 v36, v3

    .line 353
    .line 354
    const/16 v3, 0x10e

    .line 355
    .line 356
    move-object/from16 v37, v15

    .line 357
    .line 358
    const/4 v15, 0x2

    .line 359
    invoke-direct {v9, v3, v15, v0}, LP/d;-><init>(IILjava/lang/String;)V

    .line 360
    .line 361
    .line 362
    new-instance v3, LP/d;

    .line 363
    .line 364
    move-object/from16 v39, v0

    .line 365
    .line 366
    const-string v0, "Make"

    .line 367
    .line 368
    move-object/from16 v40, v1

    .line 369
    .line 370
    const/16 v1, 0x10f

    .line 371
    .line 372
    invoke-direct {v3, v1, v15, v0}, LP/d;-><init>(IILjava/lang/String;)V

    .line 373
    .line 374
    .line 375
    new-instance v0, LP/d;

    .line 376
    .line 377
    const-string v1, "Model"

    .line 378
    .line 379
    move-object/from16 v41, v7

    .line 380
    .line 381
    const/16 v7, 0x110

    .line 382
    .line 383
    invoke-direct {v0, v7, v15, v1}, LP/d;-><init>(IILjava/lang/String;)V

    .line 384
    .line 385
    .line 386
    new-instance v1, LP/d;

    .line 387
    .line 388
    const-string v7, "StripOffsets"

    .line 389
    .line 390
    const/16 v15, 0x111

    .line 391
    .line 392
    move-object/from16 v42, v5

    .line 393
    .line 394
    move-object/from16 v43, v10

    .line 395
    .line 396
    const/4 v5, 0x3

    .line 397
    const/4 v10, 0x4

    .line 398
    invoke-direct {v1, v7, v15, v5, v10}, LP/d;-><init>(Ljava/lang/String;III)V

    .line 399
    .line 400
    .line 401
    new-instance v10, LP/d;

    .line 402
    .line 403
    const-string v15, "Orientation"

    .line 404
    .line 405
    move-object/from16 v44, v7

    .line 406
    .line 407
    const/16 v7, 0x112

    .line 408
    .line 409
    invoke-direct {v10, v7, v5, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 410
    .line 411
    .line 412
    new-instance v7, LP/d;

    .line 413
    .line 414
    const-string v15, "SamplesPerPixel"

    .line 415
    .line 416
    move-object/from16 v45, v11

    .line 417
    .line 418
    const/16 v11, 0x115

    .line 419
    .line 420
    invoke-direct {v7, v11, v5, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 421
    .line 422
    .line 423
    new-instance v11, LP/d;

    .line 424
    .line 425
    const-string v15, "RowsPerStrip"

    .line 426
    .line 427
    move-object/from16 v46, v7

    .line 428
    .line 429
    const/16 v7, 0x116

    .line 430
    .line 431
    move-object/from16 v47, v10

    .line 432
    .line 433
    const/4 v10, 0x4

    .line 434
    invoke-direct {v11, v15, v7, v5, v10}, LP/d;-><init>(Ljava/lang/String;III)V

    .line 435
    .line 436
    .line 437
    new-instance v7, LP/d;

    .line 438
    .line 439
    const-string v15, "StripByteCounts"

    .line 440
    .line 441
    move-object/from16 v48, v11

    .line 442
    .line 443
    const/16 v11, 0x117

    .line 444
    .line 445
    invoke-direct {v7, v15, v11, v5, v10}, LP/d;-><init>(Ljava/lang/String;III)V

    .line 446
    .line 447
    .line 448
    new-instance v5, LP/d;

    .line 449
    .line 450
    const-string v10, "XResolution"

    .line 451
    .line 452
    const/16 v11, 0x11a

    .line 453
    .line 454
    const/4 v15, 0x5

    .line 455
    invoke-direct {v5, v11, v15, v10}, LP/d;-><init>(IILjava/lang/String;)V

    .line 456
    .line 457
    .line 458
    new-instance v10, LP/d;

    .line 459
    .line 460
    const-string v11, "YResolution"

    .line 461
    .line 462
    move-object/from16 v49, v5

    .line 463
    .line 464
    const/16 v5, 0x11b

    .line 465
    .line 466
    invoke-direct {v10, v5, v15, v11}, LP/d;-><init>(IILjava/lang/String;)V

    .line 467
    .line 468
    .line 469
    new-instance v5, LP/d;

    .line 470
    .line 471
    const-string v11, "PlanarConfiguration"

    .line 472
    .line 473
    const/16 v15, 0x11c

    .line 474
    .line 475
    move-object/from16 v50, v10

    .line 476
    .line 477
    const/4 v10, 0x3

    .line 478
    invoke-direct {v5, v15, v10, v11}, LP/d;-><init>(IILjava/lang/String;)V

    .line 479
    .line 480
    .line 481
    new-instance v11, LP/d;

    .line 482
    .line 483
    const-string v15, "ResolutionUnit"

    .line 484
    .line 485
    move-object/from16 v51, v5

    .line 486
    .line 487
    const/16 v5, 0x128

    .line 488
    .line 489
    invoke-direct {v11, v5, v10, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 490
    .line 491
    .line 492
    new-instance v5, LP/d;

    .line 493
    .line 494
    const-string v15, "TransferFunction"

    .line 495
    .line 496
    move-object/from16 v52, v11

    .line 497
    .line 498
    const/16 v11, 0x12d

    .line 499
    .line 500
    invoke-direct {v5, v11, v10, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 501
    .line 502
    .line 503
    new-instance v10, LP/d;

    .line 504
    .line 505
    const-string v11, "Software"

    .line 506
    .line 507
    const/16 v15, 0x131

    .line 508
    .line 509
    move-object/from16 v53, v5

    .line 510
    .line 511
    const/4 v5, 0x2

    .line 512
    invoke-direct {v10, v15, v5, v11}, LP/d;-><init>(IILjava/lang/String;)V

    .line 513
    .line 514
    .line 515
    new-instance v11, LP/d;

    .line 516
    .line 517
    const-string v15, "DateTime"

    .line 518
    .line 519
    move-object/from16 v54, v10

    .line 520
    .line 521
    const/16 v10, 0x132

    .line 522
    .line 523
    invoke-direct {v11, v10, v5, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 524
    .line 525
    .line 526
    new-instance v10, LP/d;

    .line 527
    .line 528
    const-string v15, "Artist"

    .line 529
    .line 530
    move-object/from16 v55, v11

    .line 531
    .line 532
    const/16 v11, 0x13b

    .line 533
    .line 534
    invoke-direct {v10, v11, v5, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 535
    .line 536
    .line 537
    new-instance v5, LP/d;

    .line 538
    .line 539
    const-string v11, "WhitePoint"

    .line 540
    .line 541
    const/16 v15, 0x13e

    .line 542
    .line 543
    move-object/from16 v56, v10

    .line 544
    .line 545
    const/4 v10, 0x5

    .line 546
    invoke-direct {v5, v15, v10, v11}, LP/d;-><init>(IILjava/lang/String;)V

    .line 547
    .line 548
    .line 549
    new-instance v11, LP/d;

    .line 550
    .line 551
    const-string v15, "PrimaryChromaticities"

    .line 552
    .line 553
    move-object/from16 v57, v5

    .line 554
    .line 555
    const/16 v5, 0x13f

    .line 556
    .line 557
    invoke-direct {v11, v5, v10, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 558
    .line 559
    .line 560
    new-instance v5, LP/d;

    .line 561
    .line 562
    const-string v10, "SubIFDPointer"

    .line 563
    .line 564
    const/16 v15, 0x14a

    .line 565
    .line 566
    move-object/from16 v58, v11

    .line 567
    .line 568
    const/4 v11, 0x4

    .line 569
    invoke-direct {v5, v15, v11, v10}, LP/d;-><init>(IILjava/lang/String;)V

    .line 570
    .line 571
    .line 572
    new-instance v15, LP/d;

    .line 573
    .line 574
    move-object/from16 v59, v10

    .line 575
    .line 576
    const-string v10, "JPEGInterchangeFormat"

    .line 577
    .line 578
    move-object/from16 v60, v5

    .line 579
    .line 580
    const/16 v5, 0x201

    .line 581
    .line 582
    invoke-direct {v15, v5, v11, v10}, LP/d;-><init>(IILjava/lang/String;)V

    .line 583
    .line 584
    .line 585
    new-instance v5, LP/d;

    .line 586
    .line 587
    const-string v10, "JPEGInterchangeFormatLength"

    .line 588
    .line 589
    move-object/from16 v61, v15

    .line 590
    .line 591
    const/16 v15, 0x202

    .line 592
    .line 593
    invoke-direct {v5, v15, v11, v10}, LP/d;-><init>(IILjava/lang/String;)V

    .line 594
    .line 595
    .line 596
    new-instance v10, LP/d;

    .line 597
    .line 598
    const-string v11, "YCbCrCoefficients"

    .line 599
    .line 600
    const/16 v15, 0x211

    .line 601
    .line 602
    move-object/from16 v62, v5

    .line 603
    .line 604
    const/4 v5, 0x5

    .line 605
    invoke-direct {v10, v15, v5, v11}, LP/d;-><init>(IILjava/lang/String;)V

    .line 606
    .line 607
    .line 608
    new-instance v5, LP/d;

    .line 609
    .line 610
    const-string v11, "YCbCrSubSampling"

    .line 611
    .line 612
    const/16 v15, 0x212

    .line 613
    .line 614
    move-object/from16 v63, v10

    .line 615
    .line 616
    const/4 v10, 0x3

    .line 617
    invoke-direct {v5, v15, v10, v11}, LP/d;-><init>(IILjava/lang/String;)V

    .line 618
    .line 619
    .line 620
    new-instance v11, LP/d;

    .line 621
    .line 622
    const-string v15, "YCbCrPositioning"

    .line 623
    .line 624
    move-object/from16 v64, v5

    .line 625
    .line 626
    const/16 v5, 0x213

    .line 627
    .line 628
    invoke-direct {v11, v5, v10, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 629
    .line 630
    .line 631
    new-instance v5, LP/d;

    .line 632
    .line 633
    const-string v10, "ReferenceBlackWhite"

    .line 634
    .line 635
    const/16 v15, 0x214

    .line 636
    .line 637
    move-object/from16 v65, v11

    .line 638
    .line 639
    const/4 v11, 0x5

    .line 640
    invoke-direct {v5, v15, v11, v10}, LP/d;-><init>(IILjava/lang/String;)V

    .line 641
    .line 642
    .line 643
    new-instance v10, LP/d;

    .line 644
    .line 645
    const-string v11, "Copyright"

    .line 646
    .line 647
    const v15, 0x8298

    .line 648
    .line 649
    .line 650
    move-object/from16 v66, v5

    .line 651
    .line 652
    const/4 v5, 0x2

    .line 653
    invoke-direct {v10, v15, v5, v11}, LP/d;-><init>(IILjava/lang/String;)V

    .line 654
    .line 655
    .line 656
    new-instance v5, LP/d;

    .line 657
    .line 658
    const-string v11, "ExifIFDPointer"

    .line 659
    .line 660
    const v15, 0x8769

    .line 661
    .line 662
    .line 663
    move-object/from16 v67, v10

    .line 664
    .line 665
    const/4 v10, 0x4

    .line 666
    invoke-direct {v5, v15, v10, v11}, LP/d;-><init>(IILjava/lang/String;)V

    .line 667
    .line 668
    .line 669
    new-instance v15, LP/d;

    .line 670
    .line 671
    move-object/from16 v68, v11

    .line 672
    .line 673
    const-string v11, "GPSInfoIFDPointer"

    .line 674
    .line 675
    move-object/from16 v69, v5

    .line 676
    .line 677
    const v5, 0x8825

    .line 678
    .line 679
    .line 680
    invoke-direct {v15, v5, v10, v11}, LP/d;-><init>(IILjava/lang/String;)V

    .line 681
    .line 682
    .line 683
    new-instance v5, LP/d;

    .line 684
    .line 685
    move-object/from16 v70, v11

    .line 686
    .line 687
    const-string v11, "SensorTopBorder"

    .line 688
    .line 689
    invoke-direct {v5, v10, v10, v11}, LP/d;-><init>(IILjava/lang/String;)V

    .line 690
    .line 691
    .line 692
    new-instance v11, LP/d;

    .line 693
    .line 694
    move-object/from16 v71, v5

    .line 695
    .line 696
    const-string v5, "SensorLeftBorder"

    .line 697
    .line 698
    move-object/from16 v72, v15

    .line 699
    .line 700
    const/4 v15, 0x5

    .line 701
    invoke-direct {v11, v15, v10, v5}, LP/d;-><init>(IILjava/lang/String;)V

    .line 702
    .line 703
    .line 704
    new-instance v5, LP/d;

    .line 705
    .line 706
    const-string v15, "SensorBottomBorder"

    .line 707
    .line 708
    move-object/from16 v73, v11

    .line 709
    .line 710
    const/4 v11, 0x6

    .line 711
    invoke-direct {v5, v11, v10, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 712
    .line 713
    .line 714
    new-instance v11, LP/d;

    .line 715
    .line 716
    const-string v15, "SensorRightBorder"

    .line 717
    .line 718
    move-object/from16 v74, v5

    .line 719
    .line 720
    const/4 v5, 0x7

    .line 721
    invoke-direct {v11, v5, v10, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 722
    .line 723
    .line 724
    new-instance v10, LP/d;

    .line 725
    .line 726
    const-string v15, "ISO"

    .line 727
    .line 728
    const/16 v5, 0x17

    .line 729
    .line 730
    move-object/from16 v75, v11

    .line 731
    .line 732
    const/4 v11, 0x3

    .line 733
    invoke-direct {v10, v5, v11, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 734
    .line 735
    .line 736
    new-instance v11, LP/d;

    .line 737
    .line 738
    const-string v15, "JpgFromRaw"

    .line 739
    .line 740
    const/16 v5, 0x2e

    .line 741
    .line 742
    move-object/from16 v76, v10

    .line 743
    .line 744
    const/4 v10, 0x7

    .line 745
    invoke-direct {v11, v5, v10, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 746
    .line 747
    .line 748
    new-instance v5, LP/d;

    .line 749
    .line 750
    const-string v10, "Xmp"

    .line 751
    .line 752
    const/16 v15, 0x2bc

    .line 753
    .line 754
    move-object/from16 v77, v11

    .line 755
    .line 756
    const/4 v11, 0x1

    .line 757
    invoke-direct {v5, v15, v11, v10}, LP/d;-><init>(IILjava/lang/String;)V

    .line 758
    .line 759
    .line 760
    const/16 v10, 0x2a

    .line 761
    .line 762
    new-array v10, v10, [LP/d;

    .line 763
    .line 764
    const/4 v15, 0x0

    .line 765
    aput-object v13, v10, v15

    .line 766
    .line 767
    aput-object v6, v10, v11

    .line 768
    .line 769
    const/4 v6, 0x2

    .line 770
    aput-object v2, v10, v6

    .line 771
    .line 772
    const/4 v2, 0x3

    .line 773
    aput-object v4, v10, v2

    .line 774
    .line 775
    const/4 v2, 0x4

    .line 776
    aput-object v14, v10, v2

    .line 777
    .line 778
    const/4 v2, 0x5

    .line 779
    aput-object v8, v10, v2

    .line 780
    .line 781
    const/4 v2, 0x6

    .line 782
    aput-object v12, v10, v2

    .line 783
    .line 784
    const/4 v2, 0x7

    .line 785
    aput-object v9, v10, v2

    .line 786
    .line 787
    const/16 v2, 0x8

    .line 788
    .line 789
    aput-object v3, v10, v2

    .line 790
    .line 791
    const/16 v2, 0x9

    .line 792
    .line 793
    aput-object v0, v10, v2

    .line 794
    .line 795
    const/16 v0, 0xa

    .line 796
    .line 797
    aput-object v1, v10, v0

    .line 798
    .line 799
    const/16 v0, 0xb

    .line 800
    .line 801
    aput-object v47, v10, v0

    .line 802
    .line 803
    const/16 v1, 0xc

    .line 804
    .line 805
    aput-object v46, v10, v1

    .line 806
    .line 807
    const/16 v3, 0xd

    .line 808
    .line 809
    aput-object v48, v10, v3

    .line 810
    .line 811
    const/16 v3, 0xe

    .line 812
    .line 813
    aput-object v7, v10, v3

    .line 814
    .line 815
    const/16 v3, 0xf

    .line 816
    .line 817
    aput-object v49, v10, v3

    .line 818
    .line 819
    const/16 v4, 0x10

    .line 820
    .line 821
    aput-object v50, v10, v4

    .line 822
    .line 823
    const/16 v6, 0x11

    .line 824
    .line 825
    aput-object v51, v10, v6

    .line 826
    .line 827
    const/16 v7, 0x12

    .line 828
    .line 829
    aput-object v52, v10, v7

    .line 830
    .line 831
    const/16 v8, 0x13

    .line 832
    .line 833
    aput-object v53, v10, v8

    .line 834
    .line 835
    const/16 v8, 0x14

    .line 836
    .line 837
    aput-object v54, v10, v8

    .line 838
    .line 839
    const/16 v8, 0x15

    .line 840
    .line 841
    aput-object v55, v10, v8

    .line 842
    .line 843
    const/16 v8, 0x16

    .line 844
    .line 845
    aput-object v56, v10, v8

    .line 846
    .line 847
    const/16 v8, 0x17

    .line 848
    .line 849
    aput-object v57, v10, v8

    .line 850
    .line 851
    const/16 v8, 0x18

    .line 852
    .line 853
    aput-object v58, v10, v8

    .line 854
    .line 855
    const/16 v8, 0x19

    .line 856
    .line 857
    aput-object v60, v10, v8

    .line 858
    .line 859
    const/16 v8, 0x1a

    .line 860
    .line 861
    aput-object v61, v10, v8

    .line 862
    .line 863
    const/16 v8, 0x1b

    .line 864
    .line 865
    aput-object v62, v10, v8

    .line 866
    .line 867
    const/16 v8, 0x1c

    .line 868
    .line 869
    aput-object v63, v10, v8

    .line 870
    .line 871
    const/16 v8, 0x1d

    .line 872
    .line 873
    aput-object v64, v10, v8

    .line 874
    .line 875
    const/16 v8, 0x1e

    .line 876
    .line 877
    aput-object v65, v10, v8

    .line 878
    .line 879
    const/16 v8, 0x1f

    .line 880
    .line 881
    aput-object v66, v10, v8

    .line 882
    .line 883
    const/16 v8, 0x20

    .line 884
    .line 885
    aput-object v67, v10, v8

    .line 886
    .line 887
    const/16 v8, 0x21

    .line 888
    .line 889
    aput-object v69, v10, v8

    .line 890
    .line 891
    const/16 v8, 0x22

    .line 892
    .line 893
    aput-object v72, v10, v8

    .line 894
    .line 895
    const/16 v8, 0x23

    .line 896
    .line 897
    aput-object v71, v10, v8

    .line 898
    .line 899
    const/16 v8, 0x24

    .line 900
    .line 901
    aput-object v73, v10, v8

    .line 902
    .line 903
    const/16 v8, 0x25

    .line 904
    .line 905
    aput-object v74, v10, v8

    .line 906
    .line 907
    const/16 v8, 0x26

    .line 908
    .line 909
    aput-object v75, v10, v8

    .line 910
    .line 911
    const/16 v8, 0x27

    .line 912
    .line 913
    aput-object v76, v10, v8

    .line 914
    .line 915
    const/16 v8, 0x28

    .line 916
    .line 917
    aput-object v77, v10, v8

    .line 918
    .line 919
    const/16 v8, 0x29

    .line 920
    .line 921
    aput-object v5, v10, v8

    .line 922
    .line 923
    new-instance v5, LP/d;

    .line 924
    .line 925
    const-string v8, "ExposureTime"

    .line 926
    .line 927
    const v9, 0x829a

    .line 928
    .line 929
    .line 930
    const/4 v11, 0x5

    .line 931
    invoke-direct {v5, v9, v11, v8}, LP/d;-><init>(IILjava/lang/String;)V

    .line 932
    .line 933
    .line 934
    new-instance v8, LP/d;

    .line 935
    .line 936
    const-string v9, "FNumber"

    .line 937
    .line 938
    const v12, 0x829d

    .line 939
    .line 940
    .line 941
    invoke-direct {v8, v12, v11, v9}, LP/d;-><init>(IILjava/lang/String;)V

    .line 942
    .line 943
    .line 944
    new-instance v9, LP/d;

    .line 945
    .line 946
    const-string v11, "ExposureProgram"

    .line 947
    .line 948
    const v12, 0x8822

    .line 949
    .line 950
    .line 951
    const/4 v13, 0x3

    .line 952
    invoke-direct {v9, v12, v13, v11}, LP/d;-><init>(IILjava/lang/String;)V

    .line 953
    .line 954
    .line 955
    new-instance v11, LP/d;

    .line 956
    .line 957
    const-string v12, "SpectralSensitivity"

    .line 958
    .line 959
    const v14, 0x8824

    .line 960
    .line 961
    .line 962
    const/4 v15, 0x2

    .line 963
    invoke-direct {v11, v14, v15, v12}, LP/d;-><init>(IILjava/lang/String;)V

    .line 964
    .line 965
    .line 966
    new-instance v12, LP/d;

    .line 967
    .line 968
    const-string v14, "PhotographicSensitivity"

    .line 969
    .line 970
    const v15, 0x8827

    .line 971
    .line 972
    .line 973
    invoke-direct {v12, v15, v13, v14}, LP/d;-><init>(IILjava/lang/String;)V

    .line 974
    .line 975
    .line 976
    new-instance v14, LP/d;

    .line 977
    .line 978
    const-string v15, "OECF"

    .line 979
    .line 980
    const v7, 0x8828

    .line 981
    .line 982
    .line 983
    const/4 v6, 0x7

    .line 984
    invoke-direct {v14, v7, v6, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 985
    .line 986
    .line 987
    new-instance v6, LP/d;

    .line 988
    .line 989
    const-string v7, "SensitivityType"

    .line 990
    .line 991
    const v15, 0x8830

    .line 992
    .line 993
    .line 994
    invoke-direct {v6, v15, v13, v7}, LP/d;-><init>(IILjava/lang/String;)V

    .line 995
    .line 996
    .line 997
    new-instance v7, LP/d;

    .line 998
    .line 999
    const-string v13, "StandardOutputSensitivity"

    .line 1000
    .line 1001
    const v15, 0x8831

    .line 1002
    .line 1003
    .line 1004
    const/4 v4, 0x4

    .line 1005
    invoke-direct {v7, v15, v4, v13}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1006
    .line 1007
    .line 1008
    new-instance v13, LP/d;

    .line 1009
    .line 1010
    const-string v15, "RecommendedExposureIndex"

    .line 1011
    .line 1012
    const v3, 0x8832

    .line 1013
    .line 1014
    .line 1015
    invoke-direct {v13, v3, v4, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1016
    .line 1017
    .line 1018
    new-instance v3, LP/d;

    .line 1019
    .line 1020
    const-string v15, "ISOSpeed"

    .line 1021
    .line 1022
    const v1, 0x8833

    .line 1023
    .line 1024
    .line 1025
    invoke-direct {v3, v1, v4, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1026
    .line 1027
    .line 1028
    new-instance v1, LP/d;

    .line 1029
    .line 1030
    const-string v15, "ISOSpeedLatitudeyyy"

    .line 1031
    .line 1032
    const v0, 0x8834

    .line 1033
    .line 1034
    .line 1035
    invoke-direct {v1, v0, v4, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1036
    .line 1037
    .line 1038
    new-instance v0, LP/d;

    .line 1039
    .line 1040
    const-string v15, "ISOSpeedLatitudezzz"

    .line 1041
    .line 1042
    const v2, 0x8835

    .line 1043
    .line 1044
    .line 1045
    invoke-direct {v0, v2, v4, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1046
    .line 1047
    .line 1048
    new-instance v2, LP/d;

    .line 1049
    .line 1050
    const-string v4, "ExifVersion"

    .line 1051
    .line 1052
    const v15, 0x9000

    .line 1053
    .line 1054
    .line 1055
    move-object/from16 v53, v10

    .line 1056
    .line 1057
    const/4 v10, 0x2

    .line 1058
    invoke-direct {v2, v15, v10, v4}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1059
    .line 1060
    .line 1061
    new-instance v4, LP/d;

    .line 1062
    .line 1063
    const-string v15, "DateTimeOriginal"

    .line 1064
    .line 1065
    move-object/from16 v54, v2

    .line 1066
    .line 1067
    const v2, 0x9003

    .line 1068
    .line 1069
    .line 1070
    invoke-direct {v4, v2, v10, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1071
    .line 1072
    .line 1073
    new-instance v2, LP/d;

    .line 1074
    .line 1075
    const-string v15, "DateTimeDigitized"

    .line 1076
    .line 1077
    move-object/from16 v55, v4

    .line 1078
    .line 1079
    const v4, 0x9004

    .line 1080
    .line 1081
    .line 1082
    invoke-direct {v2, v4, v10, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1083
    .line 1084
    .line 1085
    new-instance v4, LP/d;

    .line 1086
    .line 1087
    const-string v15, "OffsetTime"

    .line 1088
    .line 1089
    move-object/from16 v56, v2

    .line 1090
    .line 1091
    const v2, 0x9010

    .line 1092
    .line 1093
    .line 1094
    invoke-direct {v4, v2, v10, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1095
    .line 1096
    .line 1097
    new-instance v2, LP/d;

    .line 1098
    .line 1099
    const-string v15, "OffsetTimeOriginal"

    .line 1100
    .line 1101
    move-object/from16 v57, v4

    .line 1102
    .line 1103
    const v4, 0x9011

    .line 1104
    .line 1105
    .line 1106
    invoke-direct {v2, v4, v10, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1107
    .line 1108
    .line 1109
    new-instance v4, LP/d;

    .line 1110
    .line 1111
    const-string v15, "OffsetTimeDigitized"

    .line 1112
    .line 1113
    move-object/from16 v58, v2

    .line 1114
    .line 1115
    const v2, 0x9012

    .line 1116
    .line 1117
    .line 1118
    invoke-direct {v4, v2, v10, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1119
    .line 1120
    .line 1121
    new-instance v2, LP/d;

    .line 1122
    .line 1123
    const-string v10, "ComponentsConfiguration"

    .line 1124
    .line 1125
    const v15, 0x9101

    .line 1126
    .line 1127
    .line 1128
    move-object/from16 v60, v4

    .line 1129
    .line 1130
    const/4 v4, 0x7

    .line 1131
    invoke-direct {v2, v15, v4, v10}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1132
    .line 1133
    .line 1134
    new-instance v4, LP/d;

    .line 1135
    .line 1136
    const-string v10, "CompressedBitsPerPixel"

    .line 1137
    .line 1138
    const v15, 0x9102

    .line 1139
    .line 1140
    .line 1141
    move-object/from16 v61, v2

    .line 1142
    .line 1143
    const/4 v2, 0x5

    .line 1144
    invoke-direct {v4, v15, v2, v10}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1145
    .line 1146
    .line 1147
    new-instance v10, LP/d;

    .line 1148
    .line 1149
    const-string v15, "ShutterSpeedValue"

    .line 1150
    .line 1151
    const v2, 0x9201

    .line 1152
    .line 1153
    .line 1154
    move-object/from16 v62, v4

    .line 1155
    .line 1156
    const/16 v4, 0xa

    .line 1157
    .line 1158
    invoke-direct {v10, v2, v4, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1159
    .line 1160
    .line 1161
    new-instance v2, LP/d;

    .line 1162
    .line 1163
    const-string v15, "ApertureValue"

    .line 1164
    .line 1165
    const v4, 0x9202

    .line 1166
    .line 1167
    .line 1168
    move-object/from16 v63, v10

    .line 1169
    .line 1170
    const/4 v10, 0x5

    .line 1171
    invoke-direct {v2, v4, v10, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1172
    .line 1173
    .line 1174
    new-instance v4, LP/d;

    .line 1175
    .line 1176
    const-string v10, "BrightnessValue"

    .line 1177
    .line 1178
    const v15, 0x9203

    .line 1179
    .line 1180
    .line 1181
    move-object/from16 v64, v2

    .line 1182
    .line 1183
    const/16 v2, 0xa

    .line 1184
    .line 1185
    invoke-direct {v4, v15, v2, v10}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1186
    .line 1187
    .line 1188
    new-instance v10, LP/d;

    .line 1189
    .line 1190
    const-string v15, "ExposureBiasValue"

    .line 1191
    .line 1192
    move-object/from16 v65, v4

    .line 1193
    .line 1194
    const v4, 0x9204

    .line 1195
    .line 1196
    .line 1197
    invoke-direct {v10, v4, v2, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1198
    .line 1199
    .line 1200
    new-instance v2, LP/d;

    .line 1201
    .line 1202
    const-string v4, "MaxApertureValue"

    .line 1203
    .line 1204
    const v15, 0x9205

    .line 1205
    .line 1206
    .line 1207
    move-object/from16 v66, v10

    .line 1208
    .line 1209
    const/4 v10, 0x5

    .line 1210
    invoke-direct {v2, v15, v10, v4}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1211
    .line 1212
    .line 1213
    new-instance v4, LP/d;

    .line 1214
    .line 1215
    const-string v15, "SubjectDistance"

    .line 1216
    .line 1217
    move-object/from16 v67, v2

    .line 1218
    .line 1219
    const v2, 0x9206

    .line 1220
    .line 1221
    .line 1222
    invoke-direct {v4, v2, v10, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1223
    .line 1224
    .line 1225
    new-instance v2, LP/d;

    .line 1226
    .line 1227
    const-string v10, "MeteringMode"

    .line 1228
    .line 1229
    const v15, 0x9207

    .line 1230
    .line 1231
    .line 1232
    move-object/from16 v69, v4

    .line 1233
    .line 1234
    const/4 v4, 0x3

    .line 1235
    invoke-direct {v2, v15, v4, v10}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1236
    .line 1237
    .line 1238
    new-instance v10, LP/d;

    .line 1239
    .line 1240
    const-string v15, "LightSource"

    .line 1241
    .line 1242
    move-object/from16 v71, v2

    .line 1243
    .line 1244
    const v2, 0x9208

    .line 1245
    .line 1246
    .line 1247
    invoke-direct {v10, v2, v4, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1248
    .line 1249
    .line 1250
    new-instance v2, LP/d;

    .line 1251
    .line 1252
    const-string v15, "Flash"

    .line 1253
    .line 1254
    move-object/from16 v72, v10

    .line 1255
    .line 1256
    const v10, 0x9209

    .line 1257
    .line 1258
    .line 1259
    invoke-direct {v2, v10, v4, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1260
    .line 1261
    .line 1262
    new-instance v10, LP/d;

    .line 1263
    .line 1264
    const-string v15, "FocalLength"

    .line 1265
    .line 1266
    const v4, 0x920a

    .line 1267
    .line 1268
    .line 1269
    move-object/from16 v73, v2

    .line 1270
    .line 1271
    const/4 v2, 0x5

    .line 1272
    invoke-direct {v10, v4, v2, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1273
    .line 1274
    .line 1275
    new-instance v2, LP/d;

    .line 1276
    .line 1277
    const-string v4, "SubjectArea"

    .line 1278
    .line 1279
    const v15, 0x9214

    .line 1280
    .line 1281
    .line 1282
    move-object/from16 v74, v10

    .line 1283
    .line 1284
    const/4 v10, 0x3

    .line 1285
    invoke-direct {v2, v15, v10, v4}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1286
    .line 1287
    .line 1288
    new-instance v4, LP/d;

    .line 1289
    .line 1290
    const-string v10, "MakerNote"

    .line 1291
    .line 1292
    const v15, 0x927c

    .line 1293
    .line 1294
    .line 1295
    move-object/from16 v75, v2

    .line 1296
    .line 1297
    const/4 v2, 0x7

    .line 1298
    invoke-direct {v4, v15, v2, v10}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1299
    .line 1300
    .line 1301
    new-instance v10, LP/d;

    .line 1302
    .line 1303
    const-string v15, "UserComment"

    .line 1304
    .line 1305
    move-object/from16 v76, v4

    .line 1306
    .line 1307
    const v4, 0x9286

    .line 1308
    .line 1309
    .line 1310
    invoke-direct {v10, v4, v2, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1311
    .line 1312
    .line 1313
    new-instance v2, LP/d;

    .line 1314
    .line 1315
    const-string v4, "SubSecTime"

    .line 1316
    .line 1317
    const v15, 0x9290

    .line 1318
    .line 1319
    .line 1320
    move-object/from16 v77, v10

    .line 1321
    .line 1322
    const/4 v10, 0x2

    .line 1323
    invoke-direct {v2, v15, v10, v4}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1324
    .line 1325
    .line 1326
    new-instance v4, LP/d;

    .line 1327
    .line 1328
    const-string v15, "SubSecTimeOriginal"

    .line 1329
    .line 1330
    move-object/from16 v78, v2

    .line 1331
    .line 1332
    const v2, 0x9291

    .line 1333
    .line 1334
    .line 1335
    invoke-direct {v4, v2, v10, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1336
    .line 1337
    .line 1338
    new-instance v2, LP/d;

    .line 1339
    .line 1340
    const-string v15, "SubSecTimeDigitized"

    .line 1341
    .line 1342
    move-object/from16 v79, v4

    .line 1343
    .line 1344
    const v4, 0x9292

    .line 1345
    .line 1346
    .line 1347
    invoke-direct {v2, v4, v10, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1348
    .line 1349
    .line 1350
    new-instance v4, LP/d;

    .line 1351
    .line 1352
    const-string v10, "FlashpixVersion"

    .line 1353
    .line 1354
    const v15, 0xa000

    .line 1355
    .line 1356
    .line 1357
    move-object/from16 v80, v2

    .line 1358
    .line 1359
    const/4 v2, 0x7

    .line 1360
    invoke-direct {v4, v15, v2, v10}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1361
    .line 1362
    .line 1363
    new-instance v2, LP/d;

    .line 1364
    .line 1365
    const-string v10, "ColorSpace"

    .line 1366
    .line 1367
    const v15, 0xa001

    .line 1368
    .line 1369
    .line 1370
    move-object/from16 v81, v4

    .line 1371
    .line 1372
    const/4 v4, 0x3

    .line 1373
    invoke-direct {v2, v15, v4, v10}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1374
    .line 1375
    .line 1376
    new-instance v10, LP/d;

    .line 1377
    .line 1378
    const-string v15, "PixelXDimension"

    .line 1379
    .line 1380
    move-object/from16 v82, v2

    .line 1381
    .line 1382
    const v2, 0xa002

    .line 1383
    .line 1384
    .line 1385
    move-object/from16 v83, v0

    .line 1386
    .line 1387
    const/4 v0, 0x4

    .line 1388
    invoke-direct {v10, v15, v2, v4, v0}, LP/d;-><init>(Ljava/lang/String;III)V

    .line 1389
    .line 1390
    .line 1391
    new-instance v2, LP/d;

    .line 1392
    .line 1393
    const-string v15, "PixelYDimension"

    .line 1394
    .line 1395
    move-object/from16 v84, v10

    .line 1396
    .line 1397
    const v10, 0xa003

    .line 1398
    .line 1399
    .line 1400
    invoke-direct {v2, v15, v10, v4, v0}, LP/d;-><init>(Ljava/lang/String;III)V

    .line 1401
    .line 1402
    .line 1403
    new-instance v4, LP/d;

    .line 1404
    .line 1405
    const-string v10, "RelatedSoundFile"

    .line 1406
    .line 1407
    const v15, 0xa004

    .line 1408
    .line 1409
    .line 1410
    const/4 v0, 0x2

    .line 1411
    invoke-direct {v4, v15, v0, v10}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1412
    .line 1413
    .line 1414
    new-instance v0, LP/d;

    .line 1415
    .line 1416
    const-string v10, "InteroperabilityIFDPointer"

    .line 1417
    .line 1418
    const v15, 0xa005

    .line 1419
    .line 1420
    .line 1421
    move-object/from16 v85, v4

    .line 1422
    .line 1423
    const/4 v4, 0x4

    .line 1424
    invoke-direct {v0, v15, v4, v10}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1425
    .line 1426
    .line 1427
    new-instance v4, LP/d;

    .line 1428
    .line 1429
    const-string v10, "FlashEnergy"

    .line 1430
    .line 1431
    const v15, 0xa20b

    .line 1432
    .line 1433
    .line 1434
    move-object/from16 v86, v0

    .line 1435
    .line 1436
    const/4 v0, 0x5

    .line 1437
    invoke-direct {v4, v15, v0, v10}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1438
    .line 1439
    .line 1440
    new-instance v10, LP/d;

    .line 1441
    .line 1442
    const-string v15, "SpatialFrequencyResponse"

    .line 1443
    .line 1444
    const v0, 0xa20c

    .line 1445
    .line 1446
    .line 1447
    move-object/from16 v87, v4

    .line 1448
    .line 1449
    const/4 v4, 0x7

    .line 1450
    invoke-direct {v10, v0, v4, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1451
    .line 1452
    .line 1453
    new-instance v0, LP/d;

    .line 1454
    .line 1455
    const-string v4, "FocalPlaneXResolution"

    .line 1456
    .line 1457
    const v15, 0xa20e

    .line 1458
    .line 1459
    .line 1460
    move-object/from16 v88, v10

    .line 1461
    .line 1462
    const/4 v10, 0x5

    .line 1463
    invoke-direct {v0, v15, v10, v4}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1464
    .line 1465
    .line 1466
    new-instance v4, LP/d;

    .line 1467
    .line 1468
    const-string v15, "FocalPlaneYResolution"

    .line 1469
    .line 1470
    move-object/from16 v89, v0

    .line 1471
    .line 1472
    const v0, 0xa20f

    .line 1473
    .line 1474
    .line 1475
    invoke-direct {v4, v0, v10, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1476
    .line 1477
    .line 1478
    new-instance v0, LP/d;

    .line 1479
    .line 1480
    const-string v10, "FocalPlaneResolutionUnit"

    .line 1481
    .line 1482
    const v15, 0xa210

    .line 1483
    .line 1484
    .line 1485
    move-object/from16 v90, v4

    .line 1486
    .line 1487
    const/4 v4, 0x3

    .line 1488
    invoke-direct {v0, v15, v4, v10}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1489
    .line 1490
    .line 1491
    new-instance v10, LP/d;

    .line 1492
    .line 1493
    const-string v15, "SubjectLocation"

    .line 1494
    .line 1495
    move-object/from16 v91, v0

    .line 1496
    .line 1497
    const v0, 0xa214

    .line 1498
    .line 1499
    .line 1500
    invoke-direct {v10, v0, v4, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1501
    .line 1502
    .line 1503
    new-instance v0, LP/d;

    .line 1504
    .line 1505
    const-string v15, "ExposureIndex"

    .line 1506
    .line 1507
    const v4, 0xa215

    .line 1508
    .line 1509
    .line 1510
    move-object/from16 v92, v10

    .line 1511
    .line 1512
    const/4 v10, 0x5

    .line 1513
    invoke-direct {v0, v4, v10, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1514
    .line 1515
    .line 1516
    new-instance v4, LP/d;

    .line 1517
    .line 1518
    const-string v10, "SensingMethod"

    .line 1519
    .line 1520
    const v15, 0xa217

    .line 1521
    .line 1522
    .line 1523
    move-object/from16 v93, v0

    .line 1524
    .line 1525
    const/4 v0, 0x3

    .line 1526
    invoke-direct {v4, v15, v0, v10}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1527
    .line 1528
    .line 1529
    new-instance v0, LP/d;

    .line 1530
    .line 1531
    const-string v10, "FileSource"

    .line 1532
    .line 1533
    const v15, 0xa300

    .line 1534
    .line 1535
    .line 1536
    move-object/from16 v94, v4

    .line 1537
    .line 1538
    const/4 v4, 0x7

    .line 1539
    invoke-direct {v0, v15, v4, v10}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1540
    .line 1541
    .line 1542
    new-instance v10, LP/d;

    .line 1543
    .line 1544
    const-string v15, "SceneType"

    .line 1545
    .line 1546
    move-object/from16 v95, v0

    .line 1547
    .line 1548
    const v0, 0xa301

    .line 1549
    .line 1550
    .line 1551
    invoke-direct {v10, v0, v4, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1552
    .line 1553
    .line 1554
    new-instance v0, LP/d;

    .line 1555
    .line 1556
    const-string v15, "CFAPattern"

    .line 1557
    .line 1558
    move-object/from16 v96, v10

    .line 1559
    .line 1560
    const v10, 0xa302

    .line 1561
    .line 1562
    .line 1563
    invoke-direct {v0, v10, v4, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1564
    .line 1565
    .line 1566
    new-instance v4, LP/d;

    .line 1567
    .line 1568
    const-string v10, "CustomRendered"

    .line 1569
    .line 1570
    const v15, 0xa401

    .line 1571
    .line 1572
    .line 1573
    move-object/from16 v97, v0

    .line 1574
    .line 1575
    const/4 v0, 0x3

    .line 1576
    invoke-direct {v4, v15, v0, v10}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1577
    .line 1578
    .line 1579
    new-instance v10, LP/d;

    .line 1580
    .line 1581
    const-string v15, "ExposureMode"

    .line 1582
    .line 1583
    move-object/from16 v98, v4

    .line 1584
    .line 1585
    const v4, 0xa402

    .line 1586
    .line 1587
    .line 1588
    invoke-direct {v10, v4, v0, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1589
    .line 1590
    .line 1591
    new-instance v4, LP/d;

    .line 1592
    .line 1593
    const-string v15, "WhiteBalance"

    .line 1594
    .line 1595
    move-object/from16 v99, v10

    .line 1596
    .line 1597
    const v10, 0xa403

    .line 1598
    .line 1599
    .line 1600
    invoke-direct {v4, v10, v0, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1601
    .line 1602
    .line 1603
    new-instance v10, LP/d;

    .line 1604
    .line 1605
    const-string v15, "DigitalZoomRatio"

    .line 1606
    .line 1607
    const v0, 0xa404

    .line 1608
    .line 1609
    .line 1610
    move-object/from16 v100, v4

    .line 1611
    .line 1612
    const/4 v4, 0x5

    .line 1613
    invoke-direct {v10, v0, v4, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1614
    .line 1615
    .line 1616
    new-instance v0, LP/d;

    .line 1617
    .line 1618
    const-string v4, "FocalLengthIn35mmFilm"

    .line 1619
    .line 1620
    const v15, 0xa405

    .line 1621
    .line 1622
    .line 1623
    move-object/from16 v101, v10

    .line 1624
    .line 1625
    const/4 v10, 0x3

    .line 1626
    invoke-direct {v0, v15, v10, v4}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1627
    .line 1628
    .line 1629
    new-instance v4, LP/d;

    .line 1630
    .line 1631
    const-string v15, "SceneCaptureType"

    .line 1632
    .line 1633
    move-object/from16 v102, v0

    .line 1634
    .line 1635
    const v0, 0xa406

    .line 1636
    .line 1637
    .line 1638
    invoke-direct {v4, v0, v10, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1639
    .line 1640
    .line 1641
    new-instance v0, LP/d;

    .line 1642
    .line 1643
    const-string v15, "GainControl"

    .line 1644
    .line 1645
    move-object/from16 v103, v4

    .line 1646
    .line 1647
    const v4, 0xa407

    .line 1648
    .line 1649
    .line 1650
    invoke-direct {v0, v4, v10, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1651
    .line 1652
    .line 1653
    new-instance v4, LP/d;

    .line 1654
    .line 1655
    const-string v15, "Contrast"

    .line 1656
    .line 1657
    move-object/from16 v104, v0

    .line 1658
    .line 1659
    const v0, 0xa408

    .line 1660
    .line 1661
    .line 1662
    invoke-direct {v4, v0, v10, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1663
    .line 1664
    .line 1665
    new-instance v0, LP/d;

    .line 1666
    .line 1667
    const-string v15, "Saturation"

    .line 1668
    .line 1669
    move-object/from16 v105, v4

    .line 1670
    .line 1671
    const v4, 0xa409

    .line 1672
    .line 1673
    .line 1674
    invoke-direct {v0, v4, v10, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1675
    .line 1676
    .line 1677
    new-instance v4, LP/d;

    .line 1678
    .line 1679
    const-string v15, "Sharpness"

    .line 1680
    .line 1681
    move-object/from16 v106, v0

    .line 1682
    .line 1683
    const v0, 0xa40a

    .line 1684
    .line 1685
    .line 1686
    invoke-direct {v4, v0, v10, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1687
    .line 1688
    .line 1689
    new-instance v0, LP/d;

    .line 1690
    .line 1691
    const-string v15, "DeviceSettingDescription"

    .line 1692
    .line 1693
    const v10, 0xa40b

    .line 1694
    .line 1695
    .line 1696
    move-object/from16 v107, v4

    .line 1697
    .line 1698
    const/4 v4, 0x7

    .line 1699
    invoke-direct {v0, v10, v4, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1700
    .line 1701
    .line 1702
    new-instance v4, LP/d;

    .line 1703
    .line 1704
    const-string v10, "SubjectDistanceRange"

    .line 1705
    .line 1706
    const v15, 0xa40c

    .line 1707
    .line 1708
    .line 1709
    move-object/from16 v108, v0

    .line 1710
    .line 1711
    const/4 v0, 0x3

    .line 1712
    invoke-direct {v4, v15, v0, v10}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1713
    .line 1714
    .line 1715
    new-instance v0, LP/d;

    .line 1716
    .line 1717
    const-string v10, "ImageUniqueID"

    .line 1718
    .line 1719
    const v15, 0xa420

    .line 1720
    .line 1721
    .line 1722
    move-object/from16 v109, v4

    .line 1723
    .line 1724
    const/4 v4, 0x2

    .line 1725
    invoke-direct {v0, v15, v4, v10}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1726
    .line 1727
    .line 1728
    new-instance v10, LP/d;

    .line 1729
    .line 1730
    const-string v15, "CameraOwnerName"

    .line 1731
    .line 1732
    move-object/from16 v110, v0

    .line 1733
    .line 1734
    const v0, 0xa430

    .line 1735
    .line 1736
    .line 1737
    invoke-direct {v10, v0, v4, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1738
    .line 1739
    .line 1740
    new-instance v0, LP/d;

    .line 1741
    .line 1742
    const-string v15, "BodySerialNumber"

    .line 1743
    .line 1744
    move-object/from16 v111, v10

    .line 1745
    .line 1746
    const v10, 0xa431

    .line 1747
    .line 1748
    .line 1749
    invoke-direct {v0, v10, v4, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1750
    .line 1751
    .line 1752
    new-instance v10, LP/d;

    .line 1753
    .line 1754
    const-string v15, "LensSpecification"

    .line 1755
    .line 1756
    const v4, 0xa432

    .line 1757
    .line 1758
    .line 1759
    move-object/from16 v112, v0

    .line 1760
    .line 1761
    const/4 v0, 0x5

    .line 1762
    invoke-direct {v10, v4, v0, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1763
    .line 1764
    .line 1765
    new-instance v0, LP/d;

    .line 1766
    .line 1767
    const-string v4, "LensMake"

    .line 1768
    .line 1769
    const v15, 0xa433

    .line 1770
    .line 1771
    .line 1772
    move-object/from16 v113, v10

    .line 1773
    .line 1774
    const/4 v10, 0x2

    .line 1775
    invoke-direct {v0, v15, v10, v4}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1776
    .line 1777
    .line 1778
    new-instance v4, LP/d;

    .line 1779
    .line 1780
    const-string v15, "LensModel"

    .line 1781
    .line 1782
    move-object/from16 v114, v0

    .line 1783
    .line 1784
    const v0, 0xa434

    .line 1785
    .line 1786
    .line 1787
    invoke-direct {v4, v0, v10, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1788
    .line 1789
    .line 1790
    new-instance v0, LP/d;

    .line 1791
    .line 1792
    const-string v10, "Gamma"

    .line 1793
    .line 1794
    const v15, 0xa500

    .line 1795
    .line 1796
    .line 1797
    move-object/from16 v115, v4

    .line 1798
    .line 1799
    const/4 v4, 0x5

    .line 1800
    invoke-direct {v0, v15, v4, v10}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1801
    .line 1802
    .line 1803
    new-instance v4, LP/d;

    .line 1804
    .line 1805
    const-string v10, "DNGVersion"

    .line 1806
    .line 1807
    const v15, 0xc612

    .line 1808
    .line 1809
    .line 1810
    move-object/from16 v116, v0

    .line 1811
    .line 1812
    const/4 v0, 0x1

    .line 1813
    invoke-direct {v4, v15, v0, v10}, LP/d;-><init>(IILjava/lang/String;)V

    .line 1814
    .line 1815
    .line 1816
    new-instance v10, LP/d;

    .line 1817
    .line 1818
    const-string v15, "DefaultCropSize"

    .line 1819
    .line 1820
    const v0, 0xc620

    .line 1821
    .line 1822
    .line 1823
    move-object/from16 v118, v2

    .line 1824
    .line 1825
    move-object/from16 v117, v4

    .line 1826
    .line 1827
    const/4 v2, 0x4

    .line 1828
    const/4 v4, 0x3

    .line 1829
    invoke-direct {v10, v15, v0, v4, v2}, LP/d;-><init>(Ljava/lang/String;III)V

    .line 1830
    .line 1831
    .line 1832
    const/16 v0, 0x4a

    .line 1833
    .line 1834
    new-array v0, v0, [LP/d;

    .line 1835
    .line 1836
    const/4 v15, 0x0

    .line 1837
    aput-object v5, v0, v15

    .line 1838
    .line 1839
    const/4 v5, 0x1

    .line 1840
    aput-object v8, v0, v5

    .line 1841
    .line 1842
    const/4 v5, 0x2

    .line 1843
    aput-object v9, v0, v5

    .line 1844
    .line 1845
    aput-object v11, v0, v4

    .line 1846
    .line 1847
    aput-object v12, v0, v2

    .line 1848
    .line 1849
    const/4 v2, 0x5

    .line 1850
    aput-object v14, v0, v2

    .line 1851
    .line 1852
    const/4 v2, 0x6

    .line 1853
    aput-object v6, v0, v2

    .line 1854
    .line 1855
    const/4 v2, 0x7

    .line 1856
    aput-object v7, v0, v2

    .line 1857
    .line 1858
    const/16 v2, 0x8

    .line 1859
    .line 1860
    aput-object v13, v0, v2

    .line 1861
    .line 1862
    const/16 v2, 0x9

    .line 1863
    .line 1864
    aput-object v3, v0, v2

    .line 1865
    .line 1866
    const/16 v2, 0xa

    .line 1867
    .line 1868
    aput-object v1, v0, v2

    .line 1869
    .line 1870
    const/16 v1, 0xb

    .line 1871
    .line 1872
    aput-object v83, v0, v1

    .line 1873
    .line 1874
    const/16 v1, 0xc

    .line 1875
    .line 1876
    aput-object v54, v0, v1

    .line 1877
    .line 1878
    const/16 v1, 0xd

    .line 1879
    .line 1880
    aput-object v55, v0, v1

    .line 1881
    .line 1882
    const/16 v1, 0xe

    .line 1883
    .line 1884
    aput-object v56, v0, v1

    .line 1885
    .line 1886
    const/16 v1, 0xf

    .line 1887
    .line 1888
    aput-object v57, v0, v1

    .line 1889
    .line 1890
    const/16 v1, 0x10

    .line 1891
    .line 1892
    aput-object v58, v0, v1

    .line 1893
    .line 1894
    const/16 v1, 0x11

    .line 1895
    .line 1896
    aput-object v60, v0, v1

    .line 1897
    .line 1898
    const/16 v1, 0x12

    .line 1899
    .line 1900
    aput-object v61, v0, v1

    .line 1901
    .line 1902
    const/16 v1, 0x13

    .line 1903
    .line 1904
    aput-object v62, v0, v1

    .line 1905
    .line 1906
    const/16 v1, 0x14

    .line 1907
    .line 1908
    aput-object v63, v0, v1

    .line 1909
    .line 1910
    const/16 v1, 0x15

    .line 1911
    .line 1912
    aput-object v64, v0, v1

    .line 1913
    .line 1914
    const/16 v1, 0x16

    .line 1915
    .line 1916
    aput-object v65, v0, v1

    .line 1917
    .line 1918
    const/16 v1, 0x17

    .line 1919
    .line 1920
    aput-object v66, v0, v1

    .line 1921
    .line 1922
    const/16 v1, 0x18

    .line 1923
    .line 1924
    aput-object v67, v0, v1

    .line 1925
    .line 1926
    const/16 v1, 0x19

    .line 1927
    .line 1928
    aput-object v69, v0, v1

    .line 1929
    .line 1930
    const/16 v1, 0x1a

    .line 1931
    .line 1932
    aput-object v71, v0, v1

    .line 1933
    .line 1934
    const/16 v1, 0x1b

    .line 1935
    .line 1936
    aput-object v72, v0, v1

    .line 1937
    .line 1938
    const/16 v1, 0x1c

    .line 1939
    .line 1940
    aput-object v73, v0, v1

    .line 1941
    .line 1942
    const/16 v1, 0x1d

    .line 1943
    .line 1944
    aput-object v74, v0, v1

    .line 1945
    .line 1946
    const/16 v1, 0x1e

    .line 1947
    .line 1948
    aput-object v75, v0, v1

    .line 1949
    .line 1950
    const/16 v1, 0x1f

    .line 1951
    .line 1952
    aput-object v76, v0, v1

    .line 1953
    .line 1954
    const/16 v1, 0x20

    .line 1955
    .line 1956
    aput-object v77, v0, v1

    .line 1957
    .line 1958
    const/16 v1, 0x21

    .line 1959
    .line 1960
    aput-object v78, v0, v1

    .line 1961
    .line 1962
    const/16 v1, 0x22

    .line 1963
    .line 1964
    aput-object v79, v0, v1

    .line 1965
    .line 1966
    const/16 v1, 0x23

    .line 1967
    .line 1968
    aput-object v80, v0, v1

    .line 1969
    .line 1970
    const/16 v1, 0x24

    .line 1971
    .line 1972
    aput-object v81, v0, v1

    .line 1973
    .line 1974
    const/16 v1, 0x25

    .line 1975
    .line 1976
    aput-object v82, v0, v1

    .line 1977
    .line 1978
    const/16 v1, 0x26

    .line 1979
    .line 1980
    aput-object v84, v0, v1

    .line 1981
    .line 1982
    const/16 v1, 0x27

    .line 1983
    .line 1984
    aput-object v118, v0, v1

    .line 1985
    .line 1986
    const/16 v1, 0x28

    .line 1987
    .line 1988
    aput-object v85, v0, v1

    .line 1989
    .line 1990
    const/16 v1, 0x29

    .line 1991
    .line 1992
    aput-object v86, v0, v1

    .line 1993
    .line 1994
    const/16 v1, 0x2a

    .line 1995
    .line 1996
    aput-object v87, v0, v1

    .line 1997
    .line 1998
    const/16 v1, 0x2b

    .line 1999
    .line 2000
    aput-object v88, v0, v1

    .line 2001
    .line 2002
    const/16 v1, 0x2c

    .line 2003
    .line 2004
    aput-object v89, v0, v1

    .line 2005
    .line 2006
    const/16 v1, 0x2d

    .line 2007
    .line 2008
    aput-object v90, v0, v1

    .line 2009
    .line 2010
    const/16 v1, 0x2e

    .line 2011
    .line 2012
    aput-object v91, v0, v1

    .line 2013
    .line 2014
    const/16 v1, 0x2f

    .line 2015
    .line 2016
    aput-object v92, v0, v1

    .line 2017
    .line 2018
    const/16 v1, 0x30

    .line 2019
    .line 2020
    aput-object v93, v0, v1

    .line 2021
    .line 2022
    const/16 v1, 0x31

    .line 2023
    .line 2024
    aput-object v94, v0, v1

    .line 2025
    .line 2026
    const/16 v1, 0x32

    .line 2027
    .line 2028
    aput-object v95, v0, v1

    .line 2029
    .line 2030
    const/16 v1, 0x33

    .line 2031
    .line 2032
    aput-object v96, v0, v1

    .line 2033
    .line 2034
    const/16 v1, 0x34

    .line 2035
    .line 2036
    aput-object v97, v0, v1

    .line 2037
    .line 2038
    const/16 v1, 0x35

    .line 2039
    .line 2040
    aput-object v98, v0, v1

    .line 2041
    .line 2042
    const/16 v1, 0x36

    .line 2043
    .line 2044
    aput-object v99, v0, v1

    .line 2045
    .line 2046
    const/16 v1, 0x37

    .line 2047
    .line 2048
    aput-object v100, v0, v1

    .line 2049
    .line 2050
    const/16 v1, 0x38

    .line 2051
    .line 2052
    aput-object v101, v0, v1

    .line 2053
    .line 2054
    const/16 v1, 0x39

    .line 2055
    .line 2056
    aput-object v102, v0, v1

    .line 2057
    .line 2058
    const/16 v1, 0x3a

    .line 2059
    .line 2060
    aput-object v103, v0, v1

    .line 2061
    .line 2062
    const/16 v1, 0x3b

    .line 2063
    .line 2064
    aput-object v104, v0, v1

    .line 2065
    .line 2066
    const/16 v1, 0x3c

    .line 2067
    .line 2068
    aput-object v105, v0, v1

    .line 2069
    .line 2070
    const/16 v1, 0x3d

    .line 2071
    .line 2072
    aput-object v106, v0, v1

    .line 2073
    .line 2074
    const/16 v1, 0x3e

    .line 2075
    .line 2076
    aput-object v107, v0, v1

    .line 2077
    .line 2078
    const/16 v1, 0x3f

    .line 2079
    .line 2080
    aput-object v108, v0, v1

    .line 2081
    .line 2082
    const/16 v1, 0x40

    .line 2083
    .line 2084
    aput-object v109, v0, v1

    .line 2085
    .line 2086
    const/16 v1, 0x41

    .line 2087
    .line 2088
    aput-object v110, v0, v1

    .line 2089
    .line 2090
    const/16 v1, 0x42

    .line 2091
    .line 2092
    aput-object v111, v0, v1

    .line 2093
    .line 2094
    const/16 v1, 0x43

    .line 2095
    .line 2096
    aput-object v112, v0, v1

    .line 2097
    .line 2098
    const/16 v1, 0x44

    .line 2099
    .line 2100
    aput-object v113, v0, v1

    .line 2101
    .line 2102
    const/16 v1, 0x45

    .line 2103
    .line 2104
    aput-object v114, v0, v1

    .line 2105
    .line 2106
    const/16 v1, 0x46

    .line 2107
    .line 2108
    aput-object v115, v0, v1

    .line 2109
    .line 2110
    const/16 v1, 0x47

    .line 2111
    .line 2112
    aput-object v116, v0, v1

    .line 2113
    .line 2114
    const/16 v1, 0x48

    .line 2115
    .line 2116
    aput-object v117, v0, v1

    .line 2117
    .line 2118
    const/16 v1, 0x49

    .line 2119
    .line 2120
    aput-object v10, v0, v1

    .line 2121
    .line 2122
    new-instance v1, LP/d;

    .line 2123
    .line 2124
    const-string v2, "GPSVersionID"

    .line 2125
    .line 2126
    const/4 v3, 0x1

    .line 2127
    const/4 v4, 0x0

    .line 2128
    invoke-direct {v1, v4, v3, v2}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2129
    .line 2130
    .line 2131
    new-instance v2, LP/d;

    .line 2132
    .line 2133
    const-string v4, "GPSLatitudeRef"

    .line 2134
    .line 2135
    const/4 v5, 0x2

    .line 2136
    invoke-direct {v2, v3, v5, v4}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2137
    .line 2138
    .line 2139
    new-instance v3, LP/d;

    .line 2140
    .line 2141
    const-string v4, "GPSLatitude"

    .line 2142
    .line 2143
    const/4 v6, 0x5

    .line 2144
    const/16 v7, 0xa

    .line 2145
    .line 2146
    invoke-direct {v3, v4, v5, v6, v7}, LP/d;-><init>(Ljava/lang/String;III)V

    .line 2147
    .line 2148
    .line 2149
    new-instance v4, LP/d;

    .line 2150
    .line 2151
    const-string v8, "GPSLongitudeRef"

    .line 2152
    .line 2153
    const/4 v9, 0x3

    .line 2154
    invoke-direct {v4, v9, v5, v8}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2155
    .line 2156
    .line 2157
    new-instance v5, LP/d;

    .line 2158
    .line 2159
    const-string v8, "GPSLongitude"

    .line 2160
    .line 2161
    const/4 v9, 0x4

    .line 2162
    invoke-direct {v5, v8, v9, v6, v7}, LP/d;-><init>(Ljava/lang/String;III)V

    .line 2163
    .line 2164
    .line 2165
    new-instance v7, LP/d;

    .line 2166
    .line 2167
    const-string v8, "GPSAltitudeRef"

    .line 2168
    .line 2169
    const/4 v9, 0x1

    .line 2170
    invoke-direct {v7, v6, v9, v8}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2171
    .line 2172
    .line 2173
    new-instance v8, LP/d;

    .line 2174
    .line 2175
    const-string v9, "GPSAltitude"

    .line 2176
    .line 2177
    const/4 v10, 0x6

    .line 2178
    invoke-direct {v8, v10, v6, v9}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2179
    .line 2180
    .line 2181
    new-instance v9, LP/d;

    .line 2182
    .line 2183
    const-string v10, "GPSTimeStamp"

    .line 2184
    .line 2185
    const/4 v11, 0x7

    .line 2186
    invoke-direct {v9, v11, v6, v10}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2187
    .line 2188
    .line 2189
    new-instance v6, LP/d;

    .line 2190
    .line 2191
    const-string v10, "GPSSatellites"

    .line 2192
    .line 2193
    const/16 v11, 0x8

    .line 2194
    .line 2195
    const/4 v12, 0x2

    .line 2196
    invoke-direct {v6, v11, v12, v10}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2197
    .line 2198
    .line 2199
    new-instance v10, LP/d;

    .line 2200
    .line 2201
    const-string v11, "GPSStatus"

    .line 2202
    .line 2203
    const/16 v13, 0x9

    .line 2204
    .line 2205
    invoke-direct {v10, v13, v12, v11}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2206
    .line 2207
    .line 2208
    new-instance v11, LP/d;

    .line 2209
    .line 2210
    const-string v13, "GPSMeasureMode"

    .line 2211
    .line 2212
    const/16 v14, 0xa

    .line 2213
    .line 2214
    invoke-direct {v11, v14, v12, v13}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2215
    .line 2216
    .line 2217
    new-instance v13, LP/d;

    .line 2218
    .line 2219
    const-string v14, "GPSDOP"

    .line 2220
    .line 2221
    const/16 v12, 0xb

    .line 2222
    .line 2223
    const/4 v15, 0x5

    .line 2224
    invoke-direct {v13, v12, v15, v14}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2225
    .line 2226
    .line 2227
    new-instance v12, LP/d;

    .line 2228
    .line 2229
    const-string v14, "GPSSpeedRef"

    .line 2230
    .line 2231
    move-object/from16 v16, v0

    .line 2232
    .line 2233
    const/4 v15, 0x2

    .line 2234
    const/16 v0, 0xc

    .line 2235
    .line 2236
    invoke-direct {v12, v0, v15, v14}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2237
    .line 2238
    .line 2239
    new-instance v0, LP/d;

    .line 2240
    .line 2241
    const-string v14, "GPSSpeed"

    .line 2242
    .line 2243
    move-object/from16 v54, v12

    .line 2244
    .line 2245
    const/16 v12, 0xd

    .line 2246
    .line 2247
    const/4 v15, 0x5

    .line 2248
    invoke-direct {v0, v12, v15, v14}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2249
    .line 2250
    .line 2251
    new-instance v12, LP/d;

    .line 2252
    .line 2253
    const-string v14, "GPSTrackRef"

    .line 2254
    .line 2255
    move-object/from16 v55, v0

    .line 2256
    .line 2257
    const/16 v0, 0xe

    .line 2258
    .line 2259
    const/4 v15, 0x2

    .line 2260
    invoke-direct {v12, v0, v15, v14}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2261
    .line 2262
    .line 2263
    new-instance v0, LP/d;

    .line 2264
    .line 2265
    const-string v14, "GPSTrack"

    .line 2266
    .line 2267
    move-object/from16 v56, v12

    .line 2268
    .line 2269
    const/16 v12, 0xf

    .line 2270
    .line 2271
    const/4 v15, 0x5

    .line 2272
    invoke-direct {v0, v12, v15, v14}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2273
    .line 2274
    .line 2275
    new-instance v12, LP/d;

    .line 2276
    .line 2277
    const-string v14, "GPSImgDirectionRef"

    .line 2278
    .line 2279
    move-object/from16 v57, v0

    .line 2280
    .line 2281
    const/16 v0, 0x10

    .line 2282
    .line 2283
    const/4 v15, 0x2

    .line 2284
    invoke-direct {v12, v0, v15, v14}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2285
    .line 2286
    .line 2287
    new-instance v0, LP/d;

    .line 2288
    .line 2289
    const-string v14, "GPSImgDirection"

    .line 2290
    .line 2291
    move-object/from16 v58, v12

    .line 2292
    .line 2293
    const/16 v12, 0x11

    .line 2294
    .line 2295
    const/4 v15, 0x5

    .line 2296
    invoke-direct {v0, v12, v15, v14}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2297
    .line 2298
    .line 2299
    new-instance v12, LP/d;

    .line 2300
    .line 2301
    const-string v14, "GPSMapDatum"

    .line 2302
    .line 2303
    move-object/from16 v60, v0

    .line 2304
    .line 2305
    const/16 v0, 0x12

    .line 2306
    .line 2307
    const/4 v15, 0x2

    .line 2308
    invoke-direct {v12, v0, v15, v14}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2309
    .line 2310
    .line 2311
    new-instance v0, LP/d;

    .line 2312
    .line 2313
    const-string v14, "GPSDestLatitudeRef"

    .line 2314
    .line 2315
    move-object/from16 v61, v12

    .line 2316
    .line 2317
    const/16 v12, 0x13

    .line 2318
    .line 2319
    invoke-direct {v0, v12, v15, v14}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2320
    .line 2321
    .line 2322
    new-instance v12, LP/d;

    .line 2323
    .line 2324
    const-string v14, "GPSDestLatitude"

    .line 2325
    .line 2326
    const/16 v15, 0x14

    .line 2327
    .line 2328
    move-object/from16 v62, v0

    .line 2329
    .line 2330
    const/4 v0, 0x5

    .line 2331
    invoke-direct {v12, v15, v0, v14}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2332
    .line 2333
    .line 2334
    new-instance v14, LP/d;

    .line 2335
    .line 2336
    const-string v15, "GPSDestLongitudeRef"

    .line 2337
    .line 2338
    const/16 v0, 0x15

    .line 2339
    .line 2340
    move-object/from16 v63, v12

    .line 2341
    .line 2342
    const/4 v12, 0x2

    .line 2343
    invoke-direct {v14, v0, v12, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2344
    .line 2345
    .line 2346
    new-instance v0, LP/d;

    .line 2347
    .line 2348
    const-string v15, "GPSDestLongitude"

    .line 2349
    .line 2350
    const/16 v12, 0x16

    .line 2351
    .line 2352
    move-object/from16 v64, v14

    .line 2353
    .line 2354
    const/4 v14, 0x5

    .line 2355
    invoke-direct {v0, v12, v14, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2356
    .line 2357
    .line 2358
    new-instance v12, LP/d;

    .line 2359
    .line 2360
    const-string v15, "GPSDestBearingRef"

    .line 2361
    .line 2362
    move-object/from16 v65, v0

    .line 2363
    .line 2364
    const/4 v0, 0x2

    .line 2365
    const/16 v14, 0x17

    .line 2366
    .line 2367
    invoke-direct {v12, v14, v0, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2368
    .line 2369
    .line 2370
    new-instance v14, LP/d;

    .line 2371
    .line 2372
    const-string v15, "GPSDestBearing"

    .line 2373
    .line 2374
    const/16 v0, 0x18

    .line 2375
    .line 2376
    move-object/from16 v66, v12

    .line 2377
    .line 2378
    const/4 v12, 0x5

    .line 2379
    invoke-direct {v14, v0, v12, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2380
    .line 2381
    .line 2382
    new-instance v0, LP/d;

    .line 2383
    .line 2384
    const-string v15, "GPSDestDistanceRef"

    .line 2385
    .line 2386
    const/16 v12, 0x19

    .line 2387
    .line 2388
    move-object/from16 v67, v14

    .line 2389
    .line 2390
    const/4 v14, 0x2

    .line 2391
    invoke-direct {v0, v12, v14, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2392
    .line 2393
    .line 2394
    new-instance v12, LP/d;

    .line 2395
    .line 2396
    const-string v14, "GPSDestDistance"

    .line 2397
    .line 2398
    move-object/from16 v69, v0

    .line 2399
    .line 2400
    const/16 v0, 0x1a

    .line 2401
    .line 2402
    const/4 v15, 0x5

    .line 2403
    invoke-direct {v12, v0, v15, v14}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2404
    .line 2405
    .line 2406
    new-instance v0, LP/d;

    .line 2407
    .line 2408
    const-string v14, "GPSProcessingMethod"

    .line 2409
    .line 2410
    const/16 v15, 0x1b

    .line 2411
    .line 2412
    move-object/from16 v71, v12

    .line 2413
    .line 2414
    const/4 v12, 0x7

    .line 2415
    invoke-direct {v0, v15, v12, v14}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2416
    .line 2417
    .line 2418
    new-instance v14, LP/d;

    .line 2419
    .line 2420
    const-string v15, "GPSAreaInformation"

    .line 2421
    .line 2422
    move-object/from16 v72, v0

    .line 2423
    .line 2424
    const/16 v0, 0x1c

    .line 2425
    .line 2426
    invoke-direct {v14, v0, v12, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2427
    .line 2428
    .line 2429
    new-instance v0, LP/d;

    .line 2430
    .line 2431
    const-string v12, "GPSDateStamp"

    .line 2432
    .line 2433
    const/16 v15, 0x1d

    .line 2434
    .line 2435
    move-object/from16 v73, v14

    .line 2436
    .line 2437
    const/4 v14, 0x2

    .line 2438
    invoke-direct {v0, v15, v14, v12}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2439
    .line 2440
    .line 2441
    new-instance v12, LP/d;

    .line 2442
    .line 2443
    const-string v14, "GPSDifferential"

    .line 2444
    .line 2445
    const/16 v15, 0x1e

    .line 2446
    .line 2447
    move-object/from16 v74, v0

    .line 2448
    .line 2449
    const/4 v0, 0x3

    .line 2450
    invoke-direct {v12, v15, v0, v14}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2451
    .line 2452
    .line 2453
    new-instance v14, LP/d;

    .line 2454
    .line 2455
    const-string v15, "GPSHPositioningError"

    .line 2456
    .line 2457
    const/16 v0, 0x1f

    .line 2458
    .line 2459
    move-object/from16 v75, v12

    .line 2460
    .line 2461
    const/4 v12, 0x5

    .line 2462
    invoke-direct {v14, v0, v12, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2463
    .line 2464
    .line 2465
    const/16 v0, 0x20

    .line 2466
    .line 2467
    new-array v0, v0, [LP/d;

    .line 2468
    .line 2469
    const/4 v15, 0x0

    .line 2470
    aput-object v1, v0, v15

    .line 2471
    .line 2472
    const/4 v1, 0x1

    .line 2473
    aput-object v2, v0, v1

    .line 2474
    .line 2475
    const/4 v1, 0x2

    .line 2476
    aput-object v3, v0, v1

    .line 2477
    .line 2478
    const/4 v1, 0x3

    .line 2479
    aput-object v4, v0, v1

    .line 2480
    .line 2481
    const/4 v1, 0x4

    .line 2482
    aput-object v5, v0, v1

    .line 2483
    .line 2484
    aput-object v7, v0, v12

    .line 2485
    .line 2486
    const/4 v1, 0x6

    .line 2487
    aput-object v8, v0, v1

    .line 2488
    .line 2489
    const/4 v1, 0x7

    .line 2490
    aput-object v9, v0, v1

    .line 2491
    .line 2492
    const/16 v1, 0x8

    .line 2493
    .line 2494
    aput-object v6, v0, v1

    .line 2495
    .line 2496
    const/16 v1, 0x9

    .line 2497
    .line 2498
    aput-object v10, v0, v1

    .line 2499
    .line 2500
    const/16 v1, 0xa

    .line 2501
    .line 2502
    aput-object v11, v0, v1

    .line 2503
    .line 2504
    const/16 v1, 0xb

    .line 2505
    .line 2506
    aput-object v13, v0, v1

    .line 2507
    .line 2508
    const/16 v1, 0xc

    .line 2509
    .line 2510
    aput-object v54, v0, v1

    .line 2511
    .line 2512
    const/16 v1, 0xd

    .line 2513
    .line 2514
    aput-object v55, v0, v1

    .line 2515
    .line 2516
    const/16 v1, 0xe

    .line 2517
    .line 2518
    aput-object v56, v0, v1

    .line 2519
    .line 2520
    const/16 v1, 0xf

    .line 2521
    .line 2522
    aput-object v57, v0, v1

    .line 2523
    .line 2524
    const/16 v1, 0x10

    .line 2525
    .line 2526
    aput-object v58, v0, v1

    .line 2527
    .line 2528
    const/16 v1, 0x11

    .line 2529
    .line 2530
    aput-object v60, v0, v1

    .line 2531
    .line 2532
    const/16 v1, 0x12

    .line 2533
    .line 2534
    aput-object v61, v0, v1

    .line 2535
    .line 2536
    const/16 v1, 0x13

    .line 2537
    .line 2538
    aput-object v62, v0, v1

    .line 2539
    .line 2540
    const/16 v1, 0x14

    .line 2541
    .line 2542
    aput-object v63, v0, v1

    .line 2543
    .line 2544
    const/16 v1, 0x15

    .line 2545
    .line 2546
    aput-object v64, v0, v1

    .line 2547
    .line 2548
    const/16 v1, 0x16

    .line 2549
    .line 2550
    aput-object v65, v0, v1

    .line 2551
    .line 2552
    const/16 v1, 0x17

    .line 2553
    .line 2554
    aput-object v66, v0, v1

    .line 2555
    .line 2556
    const/16 v1, 0x18

    .line 2557
    .line 2558
    aput-object v67, v0, v1

    .line 2559
    .line 2560
    const/16 v1, 0x19

    .line 2561
    .line 2562
    aput-object v69, v0, v1

    .line 2563
    .line 2564
    const/16 v1, 0x1a

    .line 2565
    .line 2566
    aput-object v71, v0, v1

    .line 2567
    .line 2568
    const/16 v1, 0x1b

    .line 2569
    .line 2570
    aput-object v72, v0, v1

    .line 2571
    .line 2572
    const/16 v1, 0x1c

    .line 2573
    .line 2574
    aput-object v73, v0, v1

    .line 2575
    .line 2576
    const/16 v1, 0x1d

    .line 2577
    .line 2578
    aput-object v74, v0, v1

    .line 2579
    .line 2580
    const/16 v1, 0x1e

    .line 2581
    .line 2582
    aput-object v75, v0, v1

    .line 2583
    .line 2584
    const/16 v1, 0x1f

    .line 2585
    .line 2586
    aput-object v14, v0, v1

    .line 2587
    .line 2588
    new-instance v1, LP/d;

    .line 2589
    .line 2590
    const-string v2, "InteroperabilityIndex"

    .line 2591
    .line 2592
    const/4 v3, 0x1

    .line 2593
    const/4 v4, 0x2

    .line 2594
    invoke-direct {v1, v3, v4, v2}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2595
    .line 2596
    .line 2597
    new-array v2, v3, [LP/d;

    .line 2598
    .line 2599
    const/4 v3, 0x0

    .line 2600
    aput-object v1, v2, v3

    .line 2601
    .line 2602
    new-instance v1, LP/d;

    .line 2603
    .line 2604
    move-object/from16 v3, v45

    .line 2605
    .line 2606
    const/16 v4, 0xfe

    .line 2607
    .line 2608
    const/4 v5, 0x4

    .line 2609
    invoke-direct {v1, v4, v5, v3}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2610
    .line 2611
    .line 2612
    new-instance v3, LP/d;

    .line 2613
    .line 2614
    move-object/from16 v4, v43

    .line 2615
    .line 2616
    const/16 v6, 0xff

    .line 2617
    .line 2618
    invoke-direct {v3, v6, v5, v4}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2619
    .line 2620
    .line 2621
    new-instance v4, LP/d;

    .line 2622
    .line 2623
    const-string v6, "ThumbnailImageWidth"

    .line 2624
    .line 2625
    const/4 v7, 0x3

    .line 2626
    const/16 v8, 0x100

    .line 2627
    .line 2628
    invoke-direct {v4, v6, v8, v7, v5}, LP/d;-><init>(Ljava/lang/String;III)V

    .line 2629
    .line 2630
    .line 2631
    new-instance v6, LP/d;

    .line 2632
    .line 2633
    const-string v8, "ThumbnailImageLength"

    .line 2634
    .line 2635
    const/16 v9, 0x101

    .line 2636
    .line 2637
    invoke-direct {v6, v8, v9, v7, v5}, LP/d;-><init>(Ljava/lang/String;III)V

    .line 2638
    .line 2639
    .line 2640
    new-instance v5, LP/d;

    .line 2641
    .line 2642
    move-object/from16 v8, v42

    .line 2643
    .line 2644
    const/16 v9, 0x102

    .line 2645
    .line 2646
    invoke-direct {v5, v9, v7, v8}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2647
    .line 2648
    .line 2649
    new-instance v8, LP/d;

    .line 2650
    .line 2651
    move-object/from16 v9, v41

    .line 2652
    .line 2653
    const/16 v10, 0x103

    .line 2654
    .line 2655
    invoke-direct {v8, v10, v7, v9}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2656
    .line 2657
    .line 2658
    new-instance v9, LP/d;

    .line 2659
    .line 2660
    move-object/from16 v10, v40

    .line 2661
    .line 2662
    const/16 v11, 0x106

    .line 2663
    .line 2664
    invoke-direct {v9, v11, v7, v10}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2665
    .line 2666
    .line 2667
    new-instance v7, LP/d;

    .line 2668
    .line 2669
    move-object/from16 v10, v39

    .line 2670
    .line 2671
    const/16 v11, 0x10e

    .line 2672
    .line 2673
    const/4 v12, 0x2

    .line 2674
    invoke-direct {v7, v11, v12, v10}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2675
    .line 2676
    .line 2677
    new-instance v10, LP/d;

    .line 2678
    .line 2679
    const-string v11, "Make"

    .line 2680
    .line 2681
    const/16 v13, 0x10f

    .line 2682
    .line 2683
    invoke-direct {v10, v13, v12, v11}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2684
    .line 2685
    .line 2686
    new-instance v11, LP/d;

    .line 2687
    .line 2688
    const-string v13, "Model"

    .line 2689
    .line 2690
    const/16 v14, 0x110

    .line 2691
    .line 2692
    invoke-direct {v11, v14, v12, v13}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2693
    .line 2694
    .line 2695
    new-instance v12, LP/d;

    .line 2696
    .line 2697
    move-object/from16 v19, v2

    .line 2698
    .line 2699
    move-object/from16 v14, v44

    .line 2700
    .line 2701
    const/4 v2, 0x4

    .line 2702
    const/4 v13, 0x3

    .line 2703
    const/16 v15, 0x111

    .line 2704
    .line 2705
    invoke-direct {v12, v14, v15, v13, v2}, LP/d;-><init>(Ljava/lang/String;III)V

    .line 2706
    .line 2707
    .line 2708
    new-instance v2, LP/d;

    .line 2709
    .line 2710
    const-string v15, "ThumbnailOrientation"

    .line 2711
    .line 2712
    move-object/from16 v22, v0

    .line 2713
    .line 2714
    const/16 v0, 0x112

    .line 2715
    .line 2716
    invoke-direct {v2, v0, v13, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2717
    .line 2718
    .line 2719
    new-instance v0, LP/d;

    .line 2720
    .line 2721
    const-string v15, "SamplesPerPixel"

    .line 2722
    .line 2723
    const/16 v14, 0x115

    .line 2724
    .line 2725
    invoke-direct {v0, v14, v13, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2726
    .line 2727
    .line 2728
    new-instance v14, LP/d;

    .line 2729
    .line 2730
    const-string v15, "RowsPerStrip"

    .line 2731
    .line 2732
    move-object/from16 v32, v0

    .line 2733
    .line 2734
    const/16 v0, 0x116

    .line 2735
    .line 2736
    move-object/from16 v35, v2

    .line 2737
    .line 2738
    const/4 v2, 0x4

    .line 2739
    invoke-direct {v14, v15, v0, v13, v2}, LP/d;-><init>(Ljava/lang/String;III)V

    .line 2740
    .line 2741
    .line 2742
    new-instance v0, LP/d;

    .line 2743
    .line 2744
    const-string v15, "StripByteCounts"

    .line 2745
    .line 2746
    move-object/from16 v38, v14

    .line 2747
    .line 2748
    const/16 v14, 0x117

    .line 2749
    .line 2750
    invoke-direct {v0, v15, v14, v13, v2}, LP/d;-><init>(Ljava/lang/String;III)V

    .line 2751
    .line 2752
    .line 2753
    new-instance v2, LP/d;

    .line 2754
    .line 2755
    const-string v13, "XResolution"

    .line 2756
    .line 2757
    const/16 v14, 0x11a

    .line 2758
    .line 2759
    const/4 v15, 0x5

    .line 2760
    invoke-direct {v2, v14, v15, v13}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2761
    .line 2762
    .line 2763
    new-instance v13, LP/d;

    .line 2764
    .line 2765
    const-string v14, "YResolution"

    .line 2766
    .line 2767
    move-object/from16 v39, v2

    .line 2768
    .line 2769
    const/16 v2, 0x11b

    .line 2770
    .line 2771
    invoke-direct {v13, v2, v15, v14}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2772
    .line 2773
    .line 2774
    new-instance v2, LP/d;

    .line 2775
    .line 2776
    const-string v14, "PlanarConfiguration"

    .line 2777
    .line 2778
    const/16 v15, 0x11c

    .line 2779
    .line 2780
    move-object/from16 v40, v13

    .line 2781
    .line 2782
    const/4 v13, 0x3

    .line 2783
    invoke-direct {v2, v15, v13, v14}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2784
    .line 2785
    .line 2786
    new-instance v14, LP/d;

    .line 2787
    .line 2788
    const-string v15, "ResolutionUnit"

    .line 2789
    .line 2790
    move-object/from16 v41, v2

    .line 2791
    .line 2792
    const/16 v2, 0x128

    .line 2793
    .line 2794
    invoke-direct {v14, v2, v13, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2795
    .line 2796
    .line 2797
    new-instance v2, LP/d;

    .line 2798
    .line 2799
    const-string v15, "TransferFunction"

    .line 2800
    .line 2801
    move-object/from16 v42, v14

    .line 2802
    .line 2803
    const/16 v14, 0x12d

    .line 2804
    .line 2805
    invoke-direct {v2, v14, v13, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2806
    .line 2807
    .line 2808
    new-instance v13, LP/d;

    .line 2809
    .line 2810
    const-string v14, "Software"

    .line 2811
    .line 2812
    const/16 v15, 0x131

    .line 2813
    .line 2814
    move-object/from16 v43, v2

    .line 2815
    .line 2816
    const/4 v2, 0x2

    .line 2817
    invoke-direct {v13, v15, v2, v14}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2818
    .line 2819
    .line 2820
    new-instance v14, LP/d;

    .line 2821
    .line 2822
    const-string v15, "DateTime"

    .line 2823
    .line 2824
    move-object/from16 v45, v13

    .line 2825
    .line 2826
    const/16 v13, 0x132

    .line 2827
    .line 2828
    invoke-direct {v14, v13, v2, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2829
    .line 2830
    .line 2831
    new-instance v13, LP/d;

    .line 2832
    .line 2833
    const-string v15, "Artist"

    .line 2834
    .line 2835
    move-object/from16 v54, v14

    .line 2836
    .line 2837
    const/16 v14, 0x13b

    .line 2838
    .line 2839
    invoke-direct {v13, v14, v2, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2840
    .line 2841
    .line 2842
    new-instance v2, LP/d;

    .line 2843
    .line 2844
    const-string v14, "WhitePoint"

    .line 2845
    .line 2846
    const/16 v15, 0x13e

    .line 2847
    .line 2848
    move-object/from16 v55, v13

    .line 2849
    .line 2850
    const/4 v13, 0x5

    .line 2851
    invoke-direct {v2, v15, v13, v14}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2852
    .line 2853
    .line 2854
    new-instance v14, LP/d;

    .line 2855
    .line 2856
    const-string v15, "PrimaryChromaticities"

    .line 2857
    .line 2858
    move-object/from16 v56, v2

    .line 2859
    .line 2860
    const/16 v2, 0x13f

    .line 2861
    .line 2862
    invoke-direct {v14, v2, v13, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2863
    .line 2864
    .line 2865
    new-instance v2, LP/d;

    .line 2866
    .line 2867
    move-object/from16 v57, v14

    .line 2868
    .line 2869
    move-object/from16 v13, v59

    .line 2870
    .line 2871
    const/4 v14, 0x4

    .line 2872
    const/16 v15, 0x14a

    .line 2873
    .line 2874
    invoke-direct {v2, v15, v14, v13}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2875
    .line 2876
    .line 2877
    new-instance v15, LP/d;

    .line 2878
    .line 2879
    const-string v13, "JPEGInterchangeFormat"

    .line 2880
    .line 2881
    move-object/from16 v58, v2

    .line 2882
    .line 2883
    const/16 v2, 0x201

    .line 2884
    .line 2885
    invoke-direct {v15, v2, v14, v13}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2886
    .line 2887
    .line 2888
    new-instance v2, LP/d;

    .line 2889
    .line 2890
    const-string v13, "JPEGInterchangeFormatLength"

    .line 2891
    .line 2892
    move-object/from16 v60, v15

    .line 2893
    .line 2894
    const/16 v15, 0x202

    .line 2895
    .line 2896
    invoke-direct {v2, v15, v14, v13}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2897
    .line 2898
    .line 2899
    new-instance v13, LP/d;

    .line 2900
    .line 2901
    const-string v14, "YCbCrCoefficients"

    .line 2902
    .line 2903
    const/16 v15, 0x211

    .line 2904
    .line 2905
    move-object/from16 v61, v2

    .line 2906
    .line 2907
    const/4 v2, 0x5

    .line 2908
    invoke-direct {v13, v15, v2, v14}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2909
    .line 2910
    .line 2911
    new-instance v2, LP/d;

    .line 2912
    .line 2913
    const-string v14, "YCbCrSubSampling"

    .line 2914
    .line 2915
    const/16 v15, 0x212

    .line 2916
    .line 2917
    move-object/from16 v62, v13

    .line 2918
    .line 2919
    const/4 v13, 0x3

    .line 2920
    invoke-direct {v2, v15, v13, v14}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2921
    .line 2922
    .line 2923
    new-instance v14, LP/d;

    .line 2924
    .line 2925
    const-string v15, "YCbCrPositioning"

    .line 2926
    .line 2927
    move-object/from16 v63, v2

    .line 2928
    .line 2929
    const/16 v2, 0x213

    .line 2930
    .line 2931
    invoke-direct {v14, v2, v13, v15}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2932
    .line 2933
    .line 2934
    new-instance v2, LP/d;

    .line 2935
    .line 2936
    const-string v13, "ReferenceBlackWhite"

    .line 2937
    .line 2938
    const/16 v15, 0x214

    .line 2939
    .line 2940
    move-object/from16 v64, v14

    .line 2941
    .line 2942
    const/4 v14, 0x5

    .line 2943
    invoke-direct {v2, v15, v14, v13}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2944
    .line 2945
    .line 2946
    new-instance v13, LP/d;

    .line 2947
    .line 2948
    const-string v14, "Copyright"

    .line 2949
    .line 2950
    const v15, 0x8298

    .line 2951
    .line 2952
    .line 2953
    move-object/from16 v65, v2

    .line 2954
    .line 2955
    const/4 v2, 0x2

    .line 2956
    invoke-direct {v13, v15, v2, v14}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2957
    .line 2958
    .line 2959
    new-instance v2, LP/d;

    .line 2960
    .line 2961
    move-object/from16 v66, v13

    .line 2962
    .line 2963
    move-object/from16 v14, v68

    .line 2964
    .line 2965
    const/4 v13, 0x4

    .line 2966
    const v15, 0x8769

    .line 2967
    .line 2968
    .line 2969
    invoke-direct {v2, v15, v13, v14}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2970
    .line 2971
    .line 2972
    new-instance v15, LP/d;

    .line 2973
    .line 2974
    move-object/from16 v67, v2

    .line 2975
    .line 2976
    move-object/from16 v14, v70

    .line 2977
    .line 2978
    const v2, 0x8825

    .line 2979
    .line 2980
    .line 2981
    invoke-direct {v15, v2, v13, v14}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2982
    .line 2983
    .line 2984
    new-instance v2, LP/d;

    .line 2985
    .line 2986
    const-string v13, "DNGVersion"

    .line 2987
    .line 2988
    const v14, 0xc612

    .line 2989
    .line 2990
    .line 2991
    move-object/from16 v69, v15

    .line 2992
    .line 2993
    const/4 v15, 0x1

    .line 2994
    invoke-direct {v2, v14, v15, v13}, LP/d;-><init>(IILjava/lang/String;)V

    .line 2995
    .line 2996
    .line 2997
    new-instance v13, LP/d;

    .line 2998
    .line 2999
    const-string v14, "DefaultCropSize"

    .line 3000
    .line 3001
    const v15, 0xc620

    .line 3002
    .line 3003
    .line 3004
    move-object/from16 v72, v0

    .line 3005
    .line 3006
    move-object/from16 v71, v2

    .line 3007
    .line 3008
    const/4 v0, 0x4

    .line 3009
    const/4 v2, 0x3

    .line 3010
    invoke-direct {v13, v14, v15, v2, v0}, LP/d;-><init>(Ljava/lang/String;III)V

    .line 3011
    .line 3012
    .line 3013
    const/16 v14, 0x25

    .line 3014
    .line 3015
    new-array v14, v14, [LP/d;

    .line 3016
    .line 3017
    const/4 v15, 0x0

    .line 3018
    aput-object v1, v14, v15

    .line 3019
    .line 3020
    const/4 v1, 0x1

    .line 3021
    aput-object v3, v14, v1

    .line 3022
    .line 3023
    const/4 v1, 0x2

    .line 3024
    aput-object v4, v14, v1

    .line 3025
    .line 3026
    aput-object v6, v14, v2

    .line 3027
    .line 3028
    aput-object v5, v14, v0

    .line 3029
    .line 3030
    const/4 v0, 0x5

    .line 3031
    aput-object v8, v14, v0

    .line 3032
    .line 3033
    const/4 v0, 0x6

    .line 3034
    aput-object v9, v14, v0

    .line 3035
    .line 3036
    const/4 v0, 0x7

    .line 3037
    aput-object v7, v14, v0

    .line 3038
    .line 3039
    const/16 v0, 0x8

    .line 3040
    .line 3041
    aput-object v10, v14, v0

    .line 3042
    .line 3043
    const/16 v0, 0x9

    .line 3044
    .line 3045
    aput-object v11, v14, v0

    .line 3046
    .line 3047
    const/16 v0, 0xa

    .line 3048
    .line 3049
    aput-object v12, v14, v0

    .line 3050
    .line 3051
    const/16 v0, 0xb

    .line 3052
    .line 3053
    aput-object v35, v14, v0

    .line 3054
    .line 3055
    const/16 v0, 0xc

    .line 3056
    .line 3057
    aput-object v32, v14, v0

    .line 3058
    .line 3059
    const/16 v0, 0xd

    .line 3060
    .line 3061
    aput-object v38, v14, v0

    .line 3062
    .line 3063
    const/16 v0, 0xe

    .line 3064
    .line 3065
    aput-object v72, v14, v0

    .line 3066
    .line 3067
    const/16 v0, 0xf

    .line 3068
    .line 3069
    aput-object v39, v14, v0

    .line 3070
    .line 3071
    const/16 v0, 0x10

    .line 3072
    .line 3073
    aput-object v40, v14, v0

    .line 3074
    .line 3075
    const/16 v0, 0x11

    .line 3076
    .line 3077
    aput-object v41, v14, v0

    .line 3078
    .line 3079
    const/16 v0, 0x12

    .line 3080
    .line 3081
    aput-object v42, v14, v0

    .line 3082
    .line 3083
    const/16 v0, 0x13

    .line 3084
    .line 3085
    aput-object v43, v14, v0

    .line 3086
    .line 3087
    const/16 v0, 0x14

    .line 3088
    .line 3089
    aput-object v45, v14, v0

    .line 3090
    .line 3091
    const/16 v0, 0x15

    .line 3092
    .line 3093
    aput-object v54, v14, v0

    .line 3094
    .line 3095
    const/16 v0, 0x16

    .line 3096
    .line 3097
    aput-object v55, v14, v0

    .line 3098
    .line 3099
    const/16 v0, 0x17

    .line 3100
    .line 3101
    aput-object v56, v14, v0

    .line 3102
    .line 3103
    const/16 v0, 0x18

    .line 3104
    .line 3105
    aput-object v57, v14, v0

    .line 3106
    .line 3107
    const/16 v0, 0x19

    .line 3108
    .line 3109
    aput-object v58, v14, v0

    .line 3110
    .line 3111
    const/16 v0, 0x1a

    .line 3112
    .line 3113
    aput-object v60, v14, v0

    .line 3114
    .line 3115
    const/16 v0, 0x1b

    .line 3116
    .line 3117
    aput-object v61, v14, v0

    .line 3118
    .line 3119
    const/16 v0, 0x1c

    .line 3120
    .line 3121
    aput-object v62, v14, v0

    .line 3122
    .line 3123
    const/16 v0, 0x1d

    .line 3124
    .line 3125
    aput-object v63, v14, v0

    .line 3126
    .line 3127
    const/16 v0, 0x1e

    .line 3128
    .line 3129
    aput-object v64, v14, v0

    .line 3130
    .line 3131
    const/16 v0, 0x1f

    .line 3132
    .line 3133
    aput-object v65, v14, v0

    .line 3134
    .line 3135
    const/16 v0, 0x20

    .line 3136
    .line 3137
    aput-object v66, v14, v0

    .line 3138
    .line 3139
    const/16 v0, 0x21

    .line 3140
    .line 3141
    aput-object v67, v14, v0

    .line 3142
    .line 3143
    const/16 v0, 0x22

    .line 3144
    .line 3145
    aput-object v69, v14, v0

    .line 3146
    .line 3147
    const/16 v0, 0x23

    .line 3148
    .line 3149
    aput-object v71, v14, v0

    .line 3150
    .line 3151
    const/16 v0, 0x24

    .line 3152
    .line 3153
    aput-object v13, v14, v0

    .line 3154
    .line 3155
    new-instance v0, LP/d;

    .line 3156
    .line 3157
    move-object/from16 v2, v44

    .line 3158
    .line 3159
    const/4 v1, 0x3

    .line 3160
    const/16 v3, 0x111

    .line 3161
    .line 3162
    invoke-direct {v0, v3, v1, v2}, LP/d;-><init>(IILjava/lang/String;)V

    .line 3163
    .line 3164
    .line 3165
    sput-object v0, LP/g;->E:LP/d;

    .line 3166
    .line 3167
    new-instance v0, LP/d;

    .line 3168
    .line 3169
    const-string v1, "ThumbnailImage"

    .line 3170
    .line 3171
    const/4 v2, 0x7

    .line 3172
    const/16 v3, 0x100

    .line 3173
    .line 3174
    invoke-direct {v0, v3, v2, v1}, LP/d;-><init>(IILjava/lang/String;)V

    .line 3175
    .line 3176
    .line 3177
    new-instance v1, LP/d;

    .line 3178
    .line 3179
    const-string v2, "CameraSettingsIFDPointer"

    .line 3180
    .line 3181
    const/16 v3, 0x2020

    .line 3182
    .line 3183
    const/4 v4, 0x4

    .line 3184
    invoke-direct {v1, v3, v4, v2}, LP/d;-><init>(IILjava/lang/String;)V

    .line 3185
    .line 3186
    .line 3187
    new-instance v2, LP/d;

    .line 3188
    .line 3189
    const-string v3, "ImageProcessingIFDPointer"

    .line 3190
    .line 3191
    const/16 v5, 0x2040

    .line 3192
    .line 3193
    invoke-direct {v2, v5, v4, v3}, LP/d;-><init>(IILjava/lang/String;)V

    .line 3194
    .line 3195
    .line 3196
    const/4 v3, 0x3

    .line 3197
    new-array v5, v3, [LP/d;

    .line 3198
    .line 3199
    const/4 v3, 0x0

    .line 3200
    aput-object v0, v5, v3

    .line 3201
    .line 3202
    const/4 v0, 0x1

    .line 3203
    aput-object v1, v5, v0

    .line 3204
    .line 3205
    const/4 v1, 0x2

    .line 3206
    aput-object v2, v5, v1

    .line 3207
    .line 3208
    new-instance v2, LP/d;

    .line 3209
    .line 3210
    const-string v6, "PreviewImageStart"

    .line 3211
    .line 3212
    const/16 v7, 0x101

    .line 3213
    .line 3214
    invoke-direct {v2, v7, v4, v6}, LP/d;-><init>(IILjava/lang/String;)V

    .line 3215
    .line 3216
    .line 3217
    new-instance v6, LP/d;

    .line 3218
    .line 3219
    const-string v7, "PreviewImageLength"

    .line 3220
    .line 3221
    const/16 v8, 0x102

    .line 3222
    .line 3223
    invoke-direct {v6, v8, v4, v7}, LP/d;-><init>(IILjava/lang/String;)V

    .line 3224
    .line 3225
    .line 3226
    new-array v4, v1, [LP/d;

    .line 3227
    .line 3228
    aput-object v2, v4, v3

    .line 3229
    .line 3230
    aput-object v6, v4, v0

    .line 3231
    .line 3232
    new-instance v1, LP/d;

    .line 3233
    .line 3234
    const-string v2, "AspectFrame"

    .line 3235
    .line 3236
    const/16 v6, 0x1113

    .line 3237
    .line 3238
    const/4 v7, 0x3

    .line 3239
    invoke-direct {v1, v6, v7, v2}, LP/d;-><init>(IILjava/lang/String;)V

    .line 3240
    .line 3241
    .line 3242
    new-array v2, v0, [LP/d;

    .line 3243
    .line 3244
    aput-object v1, v2, v3

    .line 3245
    .line 3246
    new-instance v1, LP/d;

    .line 3247
    .line 3248
    const-string v6, "ColorSpace"

    .line 3249
    .line 3250
    const/16 v8, 0x37

    .line 3251
    .line 3252
    invoke-direct {v1, v8, v7, v6}, LP/d;-><init>(IILjava/lang/String;)V

    .line 3253
    .line 3254
    .line 3255
    new-array v6, v0, [LP/d;

    .line 3256
    .line 3257
    aput-object v1, v6, v3

    .line 3258
    .line 3259
    const/16 v1, 0xa

    .line 3260
    .line 3261
    new-array v8, v1, [[LP/d;

    .line 3262
    .line 3263
    aput-object v53, v8, v3

    .line 3264
    .line 3265
    aput-object v16, v8, v0

    .line 3266
    .line 3267
    const/4 v0, 0x2

    .line 3268
    aput-object v22, v8, v0

    .line 3269
    .line 3270
    aput-object v19, v8, v7

    .line 3271
    .line 3272
    const/4 v0, 0x4

    .line 3273
    aput-object v14, v8, v0

    .line 3274
    .line 3275
    const/4 v1, 0x5

    .line 3276
    aput-object v53, v8, v1

    .line 3277
    .line 3278
    const/4 v1, 0x6

    .line 3279
    aput-object v5, v8, v1

    .line 3280
    .line 3281
    const/4 v1, 0x7

    .line 3282
    aput-object v4, v8, v1

    .line 3283
    .line 3284
    const/16 v1, 0x8

    .line 3285
    .line 3286
    aput-object v2, v8, v1

    .line 3287
    .line 3288
    const/16 v1, 0x9

    .line 3289
    .line 3290
    aput-object v6, v8, v1

    .line 3291
    .line 3292
    sput-object v8, LP/g;->F:[[LP/d;

    .line 3293
    .line 3294
    new-instance v1, LP/d;

    .line 3295
    .line 3296
    move-object/from16 v2, v59

    .line 3297
    .line 3298
    const/16 v3, 0x14a

    .line 3299
    .line 3300
    invoke-direct {v1, v3, v0, v2}, LP/d;-><init>(IILjava/lang/String;)V

    .line 3301
    .line 3302
    .line 3303
    new-instance v2, LP/d;

    .line 3304
    .line 3305
    move-object/from16 v3, v68

    .line 3306
    .line 3307
    const v4, 0x8769

    .line 3308
    .line 3309
    .line 3310
    invoke-direct {v2, v4, v0, v3}, LP/d;-><init>(IILjava/lang/String;)V

    .line 3311
    .line 3312
    .line 3313
    new-instance v3, LP/d;

    .line 3314
    .line 3315
    move-object/from16 v4, v70

    .line 3316
    .line 3317
    const v5, 0x8825

    .line 3318
    .line 3319
    .line 3320
    invoke-direct {v3, v5, v0, v4}, LP/d;-><init>(IILjava/lang/String;)V

    .line 3321
    .line 3322
    .line 3323
    new-instance v4, LP/d;

    .line 3324
    .line 3325
    const-string v5, "InteroperabilityIFDPointer"

    .line 3326
    .line 3327
    const v6, 0xa005

    .line 3328
    .line 3329
    .line 3330
    invoke-direct {v4, v6, v0, v5}, LP/d;-><init>(IILjava/lang/String;)V

    .line 3331
    .line 3332
    .line 3333
    new-instance v0, LP/d;

    .line 3334
    .line 3335
    const-string v5, "CameraSettingsIFDPointer"

    .line 3336
    .line 3337
    const/16 v6, 0x2020

    .line 3338
    .line 3339
    const/4 v7, 0x1

    .line 3340
    invoke-direct {v0, v6, v7, v5}, LP/d;-><init>(IILjava/lang/String;)V

    .line 3341
    .line 3342
    .line 3343
    new-instance v5, LP/d;

    .line 3344
    .line 3345
    const-string v6, "ImageProcessingIFDPointer"

    .line 3346
    .line 3347
    const/16 v8, 0x2040

    .line 3348
    .line 3349
    invoke-direct {v5, v8, v7, v6}, LP/d;-><init>(IILjava/lang/String;)V

    .line 3350
    .line 3351
    .line 3352
    const/4 v6, 0x6

    .line 3353
    new-array v6, v6, [LP/d;

    .line 3354
    .line 3355
    const/4 v8, 0x0

    .line 3356
    aput-object v1, v6, v8

    .line 3357
    .line 3358
    aput-object v2, v6, v7

    .line 3359
    .line 3360
    const/4 v1, 0x2

    .line 3361
    aput-object v3, v6, v1

    .line 3362
    .line 3363
    const/4 v1, 0x3

    .line 3364
    aput-object v4, v6, v1

    .line 3365
    .line 3366
    const/4 v1, 0x4

    .line 3367
    aput-object v0, v6, v1

    .line 3368
    .line 3369
    const/4 v0, 0x5

    .line 3370
    aput-object v5, v6, v0

    .line 3371
    .line 3372
    sput-object v6, LP/g;->G:[LP/d;

    .line 3373
    .line 3374
    const/16 v0, 0xa

    .line 3375
    .line 3376
    new-array v1, v0, [Ljava/util/HashMap;

    .line 3377
    .line 3378
    sput-object v1, LP/g;->H:[Ljava/util/HashMap;

    .line 3379
    .line 3380
    new-array v0, v0, [Ljava/util/HashMap;

    .line 3381
    .line 3382
    sput-object v0, LP/g;->I:[Ljava/util/HashMap;

    .line 3383
    .line 3384
    new-instance v0, Ljava/util/HashSet;

    .line 3385
    .line 3386
    const-string v1, "DigitalZoomRatio"

    .line 3387
    .line 3388
    const-string v2, "ExposureTime"

    .line 3389
    .line 3390
    const-string v3, "FNumber"

    .line 3391
    .line 3392
    const-string v4, "SubjectDistance"

    .line 3393
    .line 3394
    const-string v5, "GPSTimeStamp"

    .line 3395
    .line 3396
    filled-new-array {v3, v1, v2, v4, v5}, [Ljava/lang/String;

    .line 3397
    .line 3398
    .line 3399
    move-result-object v1

    .line 3400
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 3401
    .line 3402
    .line 3403
    move-result-object v1

    .line 3404
    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 3405
    .line 3406
    .line 3407
    sput-object v0, LP/g;->J:Ljava/util/HashSet;

    .line 3408
    .line 3409
    new-instance v0, Ljava/util/HashMap;

    .line 3410
    .line 3411
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 3412
    .line 3413
    .line 3414
    sput-object v0, LP/g;->K:Ljava/util/HashMap;

    .line 3415
    .line 3416
    const-string v0, "US-ASCII"

    .line 3417
    .line 3418
    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    .line 3419
    .line 3420
    .line 3421
    move-result-object v0

    .line 3422
    sput-object v0, LP/g;->L:Ljava/nio/charset/Charset;

    .line 3423
    .line 3424
    const-string v1, "Exif\u0000\u0000"

    .line 3425
    .line 3426
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 3427
    .line 3428
    .line 3429
    move-result-object v1

    .line 3430
    sput-object v1, LP/g;->M:[B

    .line 3431
    .line 3432
    const-string v1, "http://ns.adobe.com/xap/1.0/\u0000"

    .line 3433
    .line 3434
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 3435
    .line 3436
    .line 3437
    move-result-object v0

    .line 3438
    sput-object v0, LP/g;->N:[B

    .line 3439
    .line 3440
    new-instance v0, Ljava/text/SimpleDateFormat;

    .line 3441
    .line 3442
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 3443
    .line 3444
    const-string v2, "yyyy:MM:dd HH:mm:ss"

    .line 3445
    .line 3446
    invoke-direct {v0, v2, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 3447
    .line 3448
    .line 3449
    const-string v2, "UTC"

    .line 3450
    .line 3451
    invoke-static {v2}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    .line 3452
    .line 3453
    .line 3454
    move-result-object v2

    .line 3455
    invoke-virtual {v0, v2}, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 3456
    .line 3457
    .line 3458
    new-instance v0, Ljava/text/SimpleDateFormat;

    .line 3459
    .line 3460
    const-string v2, "yyyy-MM-dd HH:mm:ss"

    .line 3461
    .line 3462
    invoke-direct {v0, v2, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 3463
    .line 3464
    .line 3465
    const-string v1, "UTC"

    .line 3466
    .line 3467
    invoke-static {v1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    .line 3468
    .line 3469
    .line 3470
    move-result-object v1

    .line 3471
    invoke-virtual {v0, v1}, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 3472
    .line 3473
    .line 3474
    const/4 v15, 0x0

    .line 3475
    :goto_0
    sget-object v0, LP/g;->F:[[LP/d;

    .line 3476
    .line 3477
    array-length v1, v0

    .line 3478
    if-ge v15, v1, :cond_1

    .line 3479
    .line 3480
    sget-object v1, LP/g;->H:[Ljava/util/HashMap;

    .line 3481
    .line 3482
    new-instance v2, Ljava/util/HashMap;

    .line 3483
    .line 3484
    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 3485
    .line 3486
    .line 3487
    aput-object v2, v1, v15

    .line 3488
    .line 3489
    sget-object v1, LP/g;->I:[Ljava/util/HashMap;

    .line 3490
    .line 3491
    new-instance v2, Ljava/util/HashMap;

    .line 3492
    .line 3493
    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 3494
    .line 3495
    .line 3496
    aput-object v2, v1, v15

    .line 3497
    .line 3498
    aget-object v0, v0, v15

    .line 3499
    .line 3500
    array-length v1, v0

    .line 3501
    const/4 v2, 0x0

    .line 3502
    :goto_1
    if-ge v2, v1, :cond_0

    .line 3503
    .line 3504
    aget-object v3, v0, v2

    .line 3505
    .line 3506
    sget-object v4, LP/g;->H:[Ljava/util/HashMap;

    .line 3507
    .line 3508
    aget-object v4, v4, v15

    .line 3509
    .line 3510
    iget v5, v3, LP/d;->a:I

    .line 3511
    .line 3512
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 3513
    .line 3514
    .line 3515
    move-result-object v5

    .line 3516
    invoke-virtual {v4, v5, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3517
    .line 3518
    .line 3519
    sget-object v4, LP/g;->I:[Ljava/util/HashMap;

    .line 3520
    .line 3521
    aget-object v4, v4, v15

    .line 3522
    .line 3523
    iget-object v5, v3, LP/d;->b:Ljava/lang/String;

    .line 3524
    .line 3525
    invoke-virtual {v4, v5, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3526
    .line 3527
    .line 3528
    const/4 v3, 0x1

    .line 3529
    add-int/2addr v2, v3

    .line 3530
    goto :goto_1

    .line 3531
    :cond_0
    const/4 v3, 0x1

    .line 3532
    add-int/2addr v15, v3

    .line 3533
    goto :goto_0

    .line 3534
    :cond_1
    const/4 v3, 0x1

    .line 3535
    sget-object v0, LP/g;->K:Ljava/util/HashMap;

    .line 3536
    .line 3537
    sget-object v1, LP/g;->G:[LP/d;

    .line 3538
    .line 3539
    const/4 v2, 0x0

    .line 3540
    aget-object v2, v1, v2

    .line 3541
    .line 3542
    iget v2, v2, LP/d;->a:I

    .line 3543
    .line 3544
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 3545
    .line 3546
    .line 3547
    move-result-object v2

    .line 3548
    move-object/from16 v4, v37

    .line 3549
    .line 3550
    invoke-virtual {v0, v2, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3551
    .line 3552
    .line 3553
    aget-object v2, v1, v3

    .line 3554
    .line 3555
    iget v2, v2, LP/d;->a:I

    .line 3556
    .line 3557
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 3558
    .line 3559
    .line 3560
    move-result-object v2

    .line 3561
    move-object/from16 v3, v36

    .line 3562
    .line 3563
    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3564
    .line 3565
    .line 3566
    const/4 v2, 0x2

    .line 3567
    aget-object v2, v1, v2

    .line 3568
    .line 3569
    iget v2, v2, LP/d;->a:I

    .line 3570
    .line 3571
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 3572
    .line 3573
    .line 3574
    move-result-object v2

    .line 3575
    move-object/from16 v3, v34

    .line 3576
    .line 3577
    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3578
    .line 3579
    .line 3580
    const/4 v2, 0x3

    .line 3581
    aget-object v2, v1, v2

    .line 3582
    .line 3583
    iget v2, v2, LP/d;->a:I

    .line 3584
    .line 3585
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 3586
    .line 3587
    .line 3588
    move-result-object v2

    .line 3589
    move-object/from16 v3, v33

    .line 3590
    .line 3591
    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3592
    .line 3593
    .line 3594
    const/4 v2, 0x4

    .line 3595
    aget-object v2, v1, v2

    .line 3596
    .line 3597
    iget v2, v2, LP/d;->a:I

    .line 3598
    .line 3599
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 3600
    .line 3601
    .line 3602
    move-result-object v2

    .line 3603
    move-object/from16 v3, v31

    .line 3604
    .line 3605
    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3606
    .line 3607
    .line 3608
    const/4 v2, 0x5

    .line 3609
    aget-object v1, v1, v2

    .line 3610
    .line 3611
    iget v1, v1, LP/d;->a:I

    .line 3612
    .line 3613
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 3614
    .line 3615
    .line 3616
    move-result-object v1

    .line 3617
    move-object/from16 v2, v30

    .line 3618
    .line 3619
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3620
    .line 3621
    .line 3622
    const-string v0, ".*[1-9].*"

    .line 3623
    .line 3624
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 3625
    .line 3626
    .line 3627
    const-string v0, "^(\\d{2}):(\\d{2}):(\\d{2})$"

    .line 3628
    .line 3629
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 3630
    .line 3631
    .line 3632
    const-string v0, "^(\\d{4}):(\\d{2}):(\\d{2})\\s(\\d{2}):(\\d{2}):(\\d{2})$"

    .line 3633
    .line 3634
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 3635
    .line 3636
    .line 3637
    const-string v0, "^(\\d{4})-(\\d{2})-(\\d{2})\\s(\\d{2}):(\\d{2}):(\\d{2})$"

    .line 3638
    .line 3639
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 3640
    .line 3641
    .line 3642
    return-void

    .line 3643
    :array_0
    .array-data 1
        -0x1t
        -0x28t
        -0x1t
    .end array-data

    .line 3644
    .line 3645
    .line 3646
    .line 3647
    .line 3648
    .line 3649
    :array_1
    .array-data 1
        0x66t
        0x74t
        0x79t
        0x70t
    .end array-data

    .line 3650
    .line 3651
    .line 3652
    .line 3653
    .line 3654
    .line 3655
    :array_2
    .array-data 1
        0x6dt
        0x69t
        0x66t
        0x31t
    .end array-data

    .line 3656
    .line 3657
    .line 3658
    .line 3659
    .line 3660
    .line 3661
    :array_3
    .array-data 1
        0x68t
        0x65t
        0x69t
        0x63t
    .end array-data

    .line 3662
    .line 3663
    .line 3664
    .line 3665
    .line 3666
    .line 3667
    :array_4
    .array-data 1
        0x4ft
        0x4ct
        0x59t
        0x4dt
        0x50t
        0x0t
    .end array-data

    .line 3668
    .line 3669
    .line 3670
    .line 3671
    .line 3672
    .line 3673
    .line 3674
    nop

    .line 3675
    :array_5
    .array-data 1
        0x4ft
        0x4ct
        0x59t
        0x4dt
        0x50t
        0x55t
        0x53t
        0x0t
        0x49t
        0x49t
    .end array-data

    .line 3676
    .line 3677
    .line 3678
    .line 3679
    .line 3680
    .line 3681
    .line 3682
    .line 3683
    .line 3684
    nop

    :array_6
    .array-data 1
        -0x77t
        0x50t
        0x4et
        0x47t
        0xdt
        0xat
        0x1at
        0xat
    .end array-data

    :array_7
    .array-data 1
        0x65t
        0x58t
        0x49t
        0x66t
    .end array-data

    :array_8
    .array-data 1
        0x49t
        0x48t
        0x44t
        0x52t
    .end array-data

    :array_9
    .array-data 1
        0x49t
        0x45t
        0x4et
        0x44t
    .end array-data

    :array_a
    .array-data 1
        0x52t
        0x49t
        0x46t
        0x46t
    .end array-data

    :array_b
    .array-data 1
        0x57t
        0x45t
        0x42t
        0x50t
    .end array-data

    :array_c
    .array-data 1
        0x45t
        0x58t
        0x49t
        0x46t
    .end array-data

    :array_d
    .array-data 4
        0x0
        0x1
        0x1
        0x2
        0x4
        0x8
        0x1
        0x1
        0x2
        0x4
        0x8
        0x4
        0x8
        0x1
    .end array-data

    :array_e
    .array-data 1
        0x41t
        0x53t
        0x43t
        0x49t
        0x49t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 9

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    sget-object v0, LP/g;->F:[[LP/d;

    .line 5
    .line 6
    array-length v1, v0

    .line 7
    new-array v1, v1, [Ljava/util/HashMap;

    .line 8
    .line 9
    iput-object v1, p0, LP/g;->d:[Ljava/util/HashMap;

    .line 10
    .line 11
    new-instance v1, Ljava/util/HashSet;

    .line 12
    .line 13
    array-length v2, v0

    .line 14
    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(I)V

    .line 15
    .line 16
    .line 17
    iput-object v1, p0, LP/g;->e:Ljava/util/HashSet;

    .line 18
    .line 19
    sget-object v1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    .line 20
    .line 21
    iput-object v1, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 22
    .line 23
    instance-of v1, p1, Landroid/content/res/AssetManager$AssetInputStream;

    .line 24
    .line 25
    const/4 v2, 0x0

    .line 26
    sget-boolean v3, LP/g;->l:Z

    .line 27
    .line 28
    const-string v4, "ExifInterface"

    .line 29
    .line 30
    if-eqz v1, :cond_0

    .line 31
    .line 32
    move-object v1, p1

    .line 33
    check-cast v1, Landroid/content/res/AssetManager$AssetInputStream;

    .line 34
    .line 35
    iput-object v1, p0, LP/g;->b:Landroid/content/res/AssetManager$AssetInputStream;

    .line 36
    .line 37
    iput-object v2, p0, LP/g;->a:Ljava/io/FileDescriptor;

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_0
    instance-of v1, p1, Ljava/io/FileInputStream;

    .line 41
    .line 42
    if-eqz v1, :cond_1

    .line 43
    .line 44
    move-object v1, p1

    .line 45
    check-cast v1, Ljava/io/FileInputStream;

    .line 46
    .line 47
    invoke-virtual {v1}, Ljava/io/FileInputStream;->getFD()Ljava/io/FileDescriptor;

    .line 48
    .line 49
    .line 50
    move-result-object v5

    .line 51
    :try_start_0
    sget v6, Landroid/system/OsConstants;->SEEK_CUR:I

    .line 52
    .line 53
    const-wide/16 v7, 0x0

    .line 54
    .line 55
    invoke-static {v5, v7, v8, v6}, LP/h;->c(Ljava/io/FileDescriptor;JI)J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 56
    .line 57
    .line 58
    iput-object v2, p0, LP/g;->b:Landroid/content/res/AssetManager$AssetInputStream;

    .line 59
    .line 60
    invoke-virtual {v1}, Ljava/io/FileInputStream;->getFD()Ljava/io/FileDescriptor;

    .line 61
    .line 62
    .line 63
    move-result-object v1

    .line 64
    iput-object v1, p0, LP/g;->a:Ljava/io/FileDescriptor;

    .line 65
    .line 66
    goto :goto_0

    .line 67
    :catch_0
    nop

    .line 68
    if-eqz v3, :cond_1

    .line 69
    .line 70
    const-string v1, "The file descriptor for the given input is not seekable"

    .line 71
    .line 72
    invoke-static {v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    .line 74
    .line 75
    :cond_1
    iput-object v2, p0, LP/g;->b:Landroid/content/res/AssetManager$AssetInputStream;

    .line 76
    .line 77
    iput-object v2, p0, LP/g;->a:Ljava/io/FileDescriptor;

    .line 78
    .line 79
    :goto_0
    const/4 v1, 0x0

    .line 80
    const/4 v2, 0x0

    .line 81
    :goto_1
    :try_start_1
    array-length v5, v0

    .line 82
    if-ge v2, v5, :cond_2

    .line 83
    .line 84
    iget-object v5, p0, LP/g;->d:[Ljava/util/HashMap;

    .line 85
    .line 86
    new-instance v6, Ljava/util/HashMap;

    .line 87
    .line 88
    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 89
    .line 90
    .line 91
    aput-object v6, v5, v2

    .line 92
    .line 93
    add-int/lit8 v2, v2, 0x1

    .line 94
    .line 95
    goto :goto_1

    .line 96
    :catchall_0
    move-exception p1

    .line 97
    goto/16 :goto_7

    .line 98
    .line 99
    :catch_1
    move-exception p1

    .line 100
    goto/16 :goto_6

    .line 101
    .line 102
    :catch_2
    move-exception p1

    .line 103
    goto/16 :goto_6

    .line 104
    .line 105
    :cond_2
    new-instance v0, Ljava/io/BufferedInputStream;

    .line 106
    .line 107
    const/16 v2, 0x1388

    .line 108
    .line 109
    invoke-direct {v0, p1, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 110
    .line 111
    .line 112
    invoke-virtual {p0, v0}, LP/g;->f(Ljava/io/BufferedInputStream;)I

    .line 113
    .line 114
    .line 115
    move-result p1

    .line 116
    iput p1, p0, LP/g;->c:I

    .line 117
    .line 118
    const/16 v2, 0xe

    .line 119
    .line 120
    const/16 v5, 0xd

    .line 121
    .line 122
    const/16 v6, 0x9

    .line 123
    .line 124
    const/4 v7, 0x4

    .line 125
    if-eq p1, v7, :cond_7

    .line 126
    .line 127
    if-eq p1, v6, :cond_7

    .line 128
    .line 129
    if-eq p1, v5, :cond_7

    .line 130
    .line 131
    if-ne p1, v2, :cond_3

    .line 132
    .line 133
    goto :goto_3

    .line 134
    :cond_3
    new-instance p1, LP/f;

    .line 135
    .line 136
    invoke-direct {p1, v0}, LP/f;-><init>(Ljava/io/InputStream;)V

    .line 137
    .line 138
    .line 139
    iget v0, p0, LP/g;->c:I

    .line 140
    .line 141
    const/16 v1, 0xc

    .line 142
    .line 143
    if-ne v0, v1, :cond_4

    .line 144
    .line 145
    invoke-virtual {p0, p1}, LP/g;->d(LP/f;)V

    .line 146
    .line 147
    .line 148
    goto :goto_2

    .line 149
    :cond_4
    const/4 v1, 0x7

    .line 150
    if-ne v0, v1, :cond_5

    .line 151
    .line 152
    invoke-virtual {p0, p1}, LP/g;->g(LP/f;)V

    .line 153
    .line 154
    .line 155
    goto :goto_2

    .line 156
    :cond_5
    const/16 v1, 0xa

    .line 157
    .line 158
    if-ne v0, v1, :cond_6

    .line 159
    .line 160
    invoke-virtual {p0, p1}, LP/g;->k(LP/f;)V

    .line 161
    .line 162
    .line 163
    goto :goto_2

    .line 164
    :cond_6
    invoke-virtual {p0, p1}, LP/g;->j(LP/f;)V

    .line 165
    .line 166
    .line 167
    :goto_2
    iget v0, p0, LP/g;->h:I

    .line 168
    .line 169
    int-to-long v0, v0

    .line 170
    invoke-virtual {p1, v0, v1}, LP/f;->c(J)V

    .line 171
    .line 172
    .line 173
    invoke-virtual {p0, p1}, LP/g;->u(LP/b;)V

    .line 174
    .line 175
    .line 176
    goto :goto_4

    .line 177
    :cond_7
    :goto_3
    new-instance p1, LP/b;

    .line 178
    .line 179
    invoke-direct {p1, v0}, LP/b;-><init>(Ljava/io/InputStream;)V

    .line 180
    .line 181
    .line 182
    iget v0, p0, LP/g;->c:I

    .line 183
    .line 184
    if-ne v0, v7, :cond_8

    .line 185
    .line 186
    invoke-virtual {p0, p1, v1, v1}, LP/g;->e(LP/b;II)V

    .line 187
    .line 188
    .line 189
    goto :goto_4

    .line 190
    :cond_8
    if-ne v0, v5, :cond_9

    .line 191
    .line 192
    invoke-virtual {p0, p1}, LP/g;->h(LP/b;)V

    .line 193
    .line 194
    .line 195
    goto :goto_4

    .line 196
    :cond_9
    if-ne v0, v6, :cond_a

    .line 197
    .line 198
    invoke-virtual {p0, p1}, LP/g;->i(LP/b;)V

    .line 199
    .line 200
    .line 201
    goto :goto_4

    .line 202
    :cond_a
    if-ne v0, v2, :cond_b

    .line 203
    .line 204
    invoke-virtual {p0, p1}, LP/g;->l(LP/b;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 205
    .line 206
    .line 207
    :cond_b
    :goto_4
    invoke-virtual {p0}, LP/g;->a()V

    .line 208
    .line 209
    .line 210
    if-eqz v3, :cond_e

    .line 211
    .line 212
    :goto_5
    invoke-virtual {p0}, LP/g;->p()V

    .line 213
    .line 214
    .line 215
    goto :goto_9

    .line 216
    :goto_6
    if-eqz v3, :cond_d

    .line 217
    .line 218
    :try_start_2
    const-string v0, "Invalid image: ExifInterface got an unsupported image format file(ExifInterface supports JPEG and some RAW image formats only) or a corrupted JPEG file to ExifInterface."

    .line 219
    .line 220
    invoke-static {v4, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 221
    .line 222
    .line 223
    goto :goto_8

    .line 224
    :goto_7
    invoke-virtual {p0}, LP/g;->a()V

    .line 225
    .line 226
    .line 227
    if-eqz v3, :cond_c

    .line 228
    .line 229
    invoke-virtual {p0}, LP/g;->p()V

    .line 230
    .line 231
    .line 232
    :cond_c
    throw p1

    .line 233
    :cond_d
    :goto_8
    invoke-virtual {p0}, LP/g;->a()V

    .line 234
    .line 235
    .line 236
    if-eqz v3, :cond_e

    .line 237
    .line 238
    goto :goto_5

    .line 239
    :cond_e
    :goto_9
    return-void
.end method

.method public static q(LP/b;)Ljava/nio/ByteOrder;
    .locals 3

    .line 1
    invoke-virtual {p0}, LP/b;->readShort()S

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    const/16 v0, 0x4949

    .line 6
    .line 7
    const-string v1, "ExifInterface"

    .line 8
    .line 9
    sget-boolean v2, LP/g;->l:Z

    .line 10
    .line 11
    if-eq p0, v0, :cond_2

    .line 12
    .line 13
    const/16 v0, 0x4d4d

    .line 14
    .line 15
    if-ne p0, v0, :cond_1

    .line 16
    .line 17
    if-eqz v2, :cond_0

    .line 18
    .line 19
    const-string p0, "readExifSegment: Byte Align MM"

    .line 20
    .line 21
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    .line 23
    .line 24
    :cond_0
    sget-object p0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    .line 25
    .line 26
    return-object p0

    .line 27
    :cond_1
    new-instance v0, Ljava/io/IOException;

    .line 28
    .line 29
    new-instance v1, Ljava/lang/StringBuilder;

    .line 30
    .line 31
    const-string v2, "Invalid byte order: "

    .line 32
    .line 33
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    throw v0

    .line 51
    :cond_2
    if-eqz v2, :cond_3

    .line 52
    .line 53
    const-string p0, "readExifSegment: Byte Align II"

    .line 54
    .line 55
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    .line 57
    .line 58
    :cond_3
    sget-object p0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    .line 59
    .line 60
    return-object p0
.end method


# virtual methods
.method public final a()V
    .locals 8

    .line 1
    const-string v0, "DateTimeOriginal"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, LP/g;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-object v1, p0, LP/g;->d:[Ljava/util/HashMap;

    .line 8
    .line 9
    const/4 v2, 0x0

    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    const-string v3, "DateTime"

    .line 13
    .line 14
    invoke-virtual {p0, v3}, LP/g;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v4

    .line 18
    if-nez v4, :cond_0

    .line 19
    .line 20
    aget-object v4, v1, v2

    .line 21
    .line 22
    const-string v5, "\u0000"

    .line 23
    .line 24
    invoke-virtual {v0, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    sget-object v5, LP/g;->L:Ljava/nio/charset/Charset;

    .line 29
    .line 30
    invoke-virtual {v0, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    new-instance v5, LP/c;

    .line 35
    .line 36
    array-length v6, v0

    .line 37
    const/4 v7, 0x2

    .line 38
    invoke-direct {v5, v0, v7, v6}, LP/c;-><init>([BII)V

    .line 39
    .line 40
    .line 41
    invoke-virtual {v4, v3, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    :cond_0
    const-string v0, "ImageWidth"

    .line 45
    .line 46
    invoke-virtual {p0, v0}, LP/g;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object v3

    .line 50
    const-wide/16 v4, 0x0

    .line 51
    .line 52
    if-nez v3, :cond_1

    .line 53
    .line 54
    aget-object v3, v1, v2

    .line 55
    .line 56
    iget-object v6, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 57
    .line 58
    invoke-static {v4, v5, v6}, LP/c;->a(JLjava/nio/ByteOrder;)LP/c;

    .line 59
    .line 60
    .line 61
    move-result-object v6

    .line 62
    invoke-virtual {v3, v0, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    :cond_1
    const-string v0, "ImageLength"

    .line 66
    .line 67
    invoke-virtual {p0, v0}, LP/g;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object v3

    .line 71
    if-nez v3, :cond_2

    .line 72
    .line 73
    aget-object v3, v1, v2

    .line 74
    .line 75
    iget-object v6, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 76
    .line 77
    invoke-static {v4, v5, v6}, LP/c;->a(JLjava/nio/ByteOrder;)LP/c;

    .line 78
    .line 79
    .line 80
    move-result-object v6

    .line 81
    invoke-virtual {v3, v0, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    .line 83
    .line 84
    :cond_2
    const-string v0, "Orientation"

    .line 85
    .line 86
    invoke-virtual {p0, v0}, LP/g;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object v3

    .line 90
    if-nez v3, :cond_3

    .line 91
    .line 92
    aget-object v2, v1, v2

    .line 93
    .line 94
    iget-object v3, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 95
    .line 96
    invoke-static {v4, v5, v3}, LP/c;->a(JLjava/nio/ByteOrder;)LP/c;

    .line 97
    .line 98
    .line 99
    move-result-object v3

    .line 100
    invoke-virtual {v2, v0, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    .line 102
    .line 103
    :cond_3
    const-string v0, "LightSource"

    .line 104
    .line 105
    invoke-virtual {p0, v0}, LP/g;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object v2

    .line 109
    if-nez v2, :cond_4

    .line 110
    .line 111
    const/4 v2, 0x1

    .line 112
    aget-object v1, v1, v2

    .line 113
    .line 114
    iget-object v2, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 115
    .line 116
    invoke-static {v4, v5, v2}, LP/c;->a(JLjava/nio/ByteOrder;)LP/c;

    .line 117
    .line 118
    .line 119
    move-result-object v2

    .line 120
    invoke-virtual {v1, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    .line 122
    .line 123
    :cond_4
    return-void
.end method

.method public final b(Ljava/lang/String;)Ljava/lang/String;
    .locals 9

    .line 1
    const/4 v0, 0x2

    .line 2
    const/4 v1, 0x1

    .line 3
    const/4 v2, 0x0

    .line 4
    const/4 v3, 0x3

    .line 5
    invoke-virtual {p0, p1}, LP/g;->c(Ljava/lang/String;)LP/c;

    .line 6
    .line 7
    .line 8
    move-result-object v4

    .line 9
    const/4 v5, 0x0

    .line 10
    if-eqz v4, :cond_5

    .line 11
    .line 12
    sget-object v6, LP/g;->J:Ljava/util/HashSet;

    .line 13
    .line 14
    invoke-virtual {v6, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    move-result v6

    .line 18
    if-nez v6, :cond_0

    .line 19
    .line 20
    iget-object p1, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 21
    .line 22
    invoke-virtual {v4, p1}, LP/c;->f(Ljava/nio/ByteOrder;)Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    return-object p1

    .line 27
    :cond_0
    const-string v6, "GPSTimeStamp"

    .line 28
    .line 29
    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 30
    .line 31
    .line 32
    move-result p1

    .line 33
    if-eqz p1, :cond_4

    .line 34
    .line 35
    const/4 p1, 0x5

    .line 36
    const-string v6, "ExifInterface"

    .line 37
    .line 38
    iget v7, v4, LP/c;->a:I

    .line 39
    .line 40
    if-eq v7, p1, :cond_1

    .line 41
    .line 42
    const/16 p1, 0xa

    .line 43
    .line 44
    if-eq v7, p1, :cond_1

    .line 45
    .line 46
    new-instance p1, Ljava/lang/StringBuilder;

    .line 47
    .line 48
    const-string v0, "GPS Timestamp format is not rational. format="

    .line 49
    .line 50
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 54
    .line 55
    .line 56
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object p1

    .line 60
    invoke-static {v6, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    .line 62
    .line 63
    return-object v5

    .line 64
    :cond_1
    iget-object p1, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 65
    .line 66
    invoke-virtual {v4, p1}, LP/c;->g(Ljava/nio/ByteOrder;)Ljava/io/Serializable;

    .line 67
    .line 68
    .line 69
    move-result-object p1

    .line 70
    check-cast p1, [LP/e;

    .line 71
    .line 72
    if-eqz p1, :cond_3

    .line 73
    .line 74
    array-length v4, p1

    .line 75
    if-eq v4, v3, :cond_2

    .line 76
    .line 77
    goto :goto_0

    .line 78
    :cond_2
    aget-object v4, p1, v2

    .line 79
    .line 80
    iget-wide v5, v4, LP/e;->a:J

    .line 81
    .line 82
    long-to-float v5, v5

    .line 83
    iget-wide v6, v4, LP/e;->b:J

    .line 84
    .line 85
    long-to-float v4, v6

    .line 86
    div-float/2addr v5, v4

    .line 87
    float-to-int v4, v5

    .line 88
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 89
    .line 90
    .line 91
    move-result-object v4

    .line 92
    aget-object v5, p1, v1

    .line 93
    .line 94
    iget-wide v6, v5, LP/e;->a:J

    .line 95
    .line 96
    long-to-float v6, v6

    .line 97
    iget-wide v7, v5, LP/e;->b:J

    .line 98
    .line 99
    long-to-float v5, v7

    .line 100
    div-float/2addr v6, v5

    .line 101
    float-to-int v5, v6

    .line 102
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 103
    .line 104
    .line 105
    move-result-object v5

    .line 106
    aget-object p1, p1, v0

    .line 107
    .line 108
    iget-wide v6, p1, LP/e;->a:J

    .line 109
    .line 110
    long-to-float v6, v6

    .line 111
    iget-wide v7, p1, LP/e;->b:J

    .line 112
    .line 113
    long-to-float p1, v7

    .line 114
    div-float/2addr v6, p1

    .line 115
    float-to-int p1, v6

    .line 116
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 117
    .line 118
    .line 119
    move-result-object p1

    .line 120
    new-array v3, v3, [Ljava/lang/Object;

    .line 121
    .line 122
    aput-object v4, v3, v2

    .line 123
    .line 124
    aput-object v5, v3, v1

    .line 125
    .line 126
    aput-object p1, v3, v0

    .line 127
    .line 128
    const-string p1, "%02d:%02d:%02d"

    .line 129
    .line 130
    invoke-static {p1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 131
    .line 132
    .line 133
    move-result-object p1

    .line 134
    return-object p1

    .line 135
    :cond_3
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    .line 136
    .line 137
    const-string v1, "Invalid GPS Timestamp array. array="

    .line 138
    .line 139
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 140
    .line 141
    .line 142
    invoke-static {p1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    .line 143
    .line 144
    .line 145
    move-result-object p1

    .line 146
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 147
    .line 148
    .line 149
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 150
    .line 151
    .line 152
    move-result-object p1

    .line 153
    invoke-static {v6, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 154
    .line 155
    .line 156
    return-object v5

    .line 157
    :cond_4
    :try_start_0
    iget-object p1, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 158
    .line 159
    invoke-virtual {v4, p1}, LP/c;->d(Ljava/nio/ByteOrder;)D

    .line 160
    .line 161
    .line 162
    move-result-wide v0

    .line 163
    invoke-static {v0, v1}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    .line 164
    .line 165
    .line 166
    move-result-object p1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 167
    return-object p1

    .line 168
    :catch_0
    :cond_5
    return-object v5
.end method

.method public final c(Ljava/lang/String;)LP/c;
    .locals 2

    .line 1
    const-string v0, "ISOSpeedRatings"

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_1

    .line 8
    .line 9
    sget-boolean p1, LP/g;->l:Z

    .line 10
    .line 11
    if-eqz p1, :cond_0

    .line 12
    .line 13
    const-string p1, "ExifInterface"

    .line 14
    .line 15
    const-string v0, "getExifAttribute: Replacing TAG_ISO_SPEED_RATINGS with TAG_PHOTOGRAPHIC_SENSITIVITY."

    .line 16
    .line 17
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 18
    .line 19
    .line 20
    :cond_0
    const-string p1, "PhotographicSensitivity"

    .line 21
    .line 22
    :cond_1
    const/4 v0, 0x0

    .line 23
    :goto_0
    sget-object v1, LP/g;->F:[[LP/d;

    .line 24
    .line 25
    array-length v1, v1

    .line 26
    if-ge v0, v1, :cond_3

    .line 27
    .line 28
    iget-object v1, p0, LP/g;->d:[Ljava/util/HashMap;

    .line 29
    .line 30
    aget-object v1, v1, v0

    .line 31
    .line 32
    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    check-cast v1, LP/c;

    .line 37
    .line 38
    if-eqz v1, :cond_2

    .line 39
    .line 40
    return-object v1

    .line 41
    :cond_2
    add-int/lit8 v0, v0, 0x1

    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_3
    const/4 p1, 0x0

    .line 45
    return-object p1
.end method

.method public final d(LP/f;)V
    .locals 13

    .line 1
    const-string v0, "yes"

    .line 2
    .line 3
    const-string v1, "Heif meta: "

    .line 4
    .line 5
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 6
    .line 7
    const/16 v3, 0x1c

    .line 8
    .line 9
    if-lt v2, v3, :cond_c

    .line 10
    .line 11
    new-instance v2, Landroid/media/MediaMetadataRetriever;

    .line 12
    .line 13
    invoke-direct {v2}, Landroid/media/MediaMetadataRetriever;-><init>()V

    .line 14
    .line 15
    .line 16
    :try_start_0
    new-instance v3, LP/a;

    .line 17
    .line 18
    invoke-direct {v3, p1}, LP/a;-><init>(LP/f;)V

    .line 19
    .line 20
    .line 21
    invoke-static {v2, v3}, LP/i;->a(Landroid/media/MediaMetadataRetriever;Landroid/media/MediaDataSource;)V

    .line 22
    .line 23
    .line 24
    const/16 v3, 0x21

    .line 25
    .line 26
    invoke-virtual {v2, v3}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v3

    .line 30
    const/16 v4, 0x22

    .line 31
    .line 32
    invoke-virtual {v2, v4}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v4

    .line 36
    const/16 v5, 0x1a

    .line 37
    .line 38
    invoke-virtual {v2, v5}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v5

    .line 42
    const/16 v6, 0x11

    .line 43
    .line 44
    invoke-virtual {v2, v6}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object v6

    .line 48
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 49
    .line 50
    .line 51
    move-result v5

    .line 52
    if-eqz v5, :cond_0

    .line 53
    .line 54
    const/16 v0, 0x1d

    .line 55
    .line 56
    invoke-virtual {v2, v0}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object v0

    .line 60
    const/16 v5, 0x1e

    .line 61
    .line 62
    invoke-virtual {v2, v5}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v5

    .line 66
    const/16 v6, 0x1f

    .line 67
    .line 68
    invoke-virtual {v2, v6}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object v6

    .line 72
    goto :goto_0

    .line 73
    :catchall_0
    move-exception p1

    .line 74
    goto/16 :goto_3

    .line 75
    .line 76
    :cond_0
    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 77
    .line 78
    .line 79
    move-result v0

    .line 80
    if-eqz v0, :cond_1

    .line 81
    .line 82
    const/16 v0, 0x12

    .line 83
    .line 84
    invoke-virtual {v2, v0}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    .line 85
    .line 86
    .line 87
    move-result-object v0

    .line 88
    const/16 v5, 0x13

    .line 89
    .line 90
    invoke-virtual {v2, v5}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object v5

    .line 94
    const/16 v6, 0x18

    .line 95
    .line 96
    invoke-virtual {v2, v6}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object v6
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 100
    goto :goto_0

    .line 101
    :cond_1
    const/4 v0, 0x0

    .line 102
    move-object v5, v0

    .line 103
    move-object v6, v5

    .line 104
    :goto_0
    iget-object v7, p0, LP/g;->d:[Ljava/util/HashMap;

    .line 105
    .line 106
    const/4 v8, 0x0

    .line 107
    if-eqz v0, :cond_2

    .line 108
    .line 109
    :try_start_1
    aget-object v9, v7, v8

    .line 110
    .line 111
    const-string v10, "ImageWidth"

    .line 112
    .line 113
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 114
    .line 115
    .line 116
    move-result v11

    .line 117
    iget-object v12, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 118
    .line 119
    invoke-static {v11, v12}, LP/c;->c(ILjava/nio/ByteOrder;)LP/c;

    .line 120
    .line 121
    .line 122
    move-result-object v11

    .line 123
    invoke-virtual {v9, v10, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    .line 125
    .line 126
    :cond_2
    if-eqz v5, :cond_3

    .line 127
    .line 128
    aget-object v9, v7, v8

    .line 129
    .line 130
    const-string v10, "ImageLength"

    .line 131
    .line 132
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 133
    .line 134
    .line 135
    move-result v11

    .line 136
    iget-object v12, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 137
    .line 138
    invoke-static {v11, v12}, LP/c;->c(ILjava/nio/ByteOrder;)LP/c;

    .line 139
    .line 140
    .line 141
    move-result-object v11

    .line 142
    invoke-virtual {v9, v10, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 143
    .line 144
    .line 145
    :cond_3
    const/4 v9, 0x6

    .line 146
    if-eqz v6, :cond_7

    .line 147
    .line 148
    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 149
    .line 150
    .line 151
    move-result v10

    .line 152
    const/16 v11, 0x5a

    .line 153
    .line 154
    if-eq v10, v11, :cond_6

    .line 155
    .line 156
    const/16 v11, 0xb4

    .line 157
    .line 158
    if-eq v10, v11, :cond_5

    .line 159
    .line 160
    const/16 v11, 0x10e

    .line 161
    .line 162
    if-eq v10, v11, :cond_4

    .line 163
    .line 164
    const/4 v10, 0x1

    .line 165
    goto :goto_1

    .line 166
    :cond_4
    const/16 v10, 0x8

    .line 167
    .line 168
    goto :goto_1

    .line 169
    :cond_5
    const/4 v10, 0x3

    .line 170
    goto :goto_1

    .line 171
    :cond_6
    const/4 v10, 0x6

    .line 172
    :goto_1
    aget-object v7, v7, v8

    .line 173
    .line 174
    const-string v11, "Orientation"

    .line 175
    .line 176
    iget-object v12, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 177
    .line 178
    invoke-static {v10, v12}, LP/c;->c(ILjava/nio/ByteOrder;)LP/c;

    .line 179
    .line 180
    .line 181
    move-result-object v10

    .line 182
    invoke-virtual {v7, v11, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 183
    .line 184
    .line 185
    :cond_7
    if-eqz v3, :cond_a

    .line 186
    .line 187
    if-eqz v4, :cond_a

    .line 188
    .line 189
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 190
    .line 191
    .line 192
    move-result v3

    .line 193
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 194
    .line 195
    .line 196
    move-result v4

    .line 197
    if-le v4, v9, :cond_9

    .line 198
    .line 199
    int-to-long v10, v3

    .line 200
    invoke-virtual {p1, v10, v11}, LP/f;->c(J)V

    .line 201
    .line 202
    .line 203
    new-array v7, v9, [B

    .line 204
    .line 205
    invoke-virtual {p1, v7}, LP/b;->readFully([B)V

    .line 206
    .line 207
    .line 208
    add-int/2addr v3, v9

    .line 209
    add-int/lit8 v4, v4, -0x6

    .line 210
    .line 211
    sget-object v9, LP/g;->M:[B

    .line 212
    .line 213
    invoke-static {v7, v9}, Ljava/util/Arrays;->equals([B[B)Z

    .line 214
    .line 215
    .line 216
    move-result v7

    .line 217
    if-eqz v7, :cond_8

    .line 218
    .line 219
    new-array v4, v4, [B

    .line 220
    .line 221
    invoke-virtual {p1, v4}, LP/b;->readFully([B)V

    .line 222
    .line 223
    .line 224
    iput v3, p0, LP/g;->h:I

    .line 225
    .line 226
    invoke-virtual {p0, v4, v8}, LP/g;->r([BI)V

    .line 227
    .line 228
    .line 229
    goto :goto_2

    .line 230
    :cond_8
    new-instance p1, Ljava/io/IOException;

    .line 231
    .line 232
    const-string v0, "Invalid identifier"

    .line 233
    .line 234
    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 235
    .line 236
    .line 237
    throw p1

    .line 238
    :cond_9
    new-instance p1, Ljava/io/IOException;

    .line 239
    .line 240
    const-string v0, "Invalid exif length"

    .line 241
    .line 242
    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 243
    .line 244
    .line 245
    throw p1

    .line 246
    :cond_a
    :goto_2
    sget-boolean p1, LP/g;->l:Z

    .line 247
    .line 248
    if-eqz p1, :cond_b

    .line 249
    .line 250
    const-string p1, "ExifInterface"

    .line 251
    .line 252
    new-instance v3, Ljava/lang/StringBuilder;

    .line 253
    .line 254
    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 255
    .line 256
    .line 257
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 258
    .line 259
    .line 260
    const-string v0, "x"

    .line 261
    .line 262
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 263
    .line 264
    .line 265
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 266
    .line 267
    .line 268
    const-string v0, ", rotation "

    .line 269
    .line 270
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 271
    .line 272
    .line 273
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 274
    .line 275
    .line 276
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 277
    .line 278
    .line 279
    move-result-object v0

    .line 280
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 281
    .line 282
    .line 283
    :cond_b
    invoke-virtual {v2}, Landroid/media/MediaMetadataRetriever;->release()V

    .line 284
    .line 285
    .line 286
    return-void

    .line 287
    :catch_0
    :try_start_2
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    .line 288
    .line 289
    const-string v0, "Failed to read EXIF from HEIF file. Given stream is either malformed or unsupported."

    .line 290
    .line 291
    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 292
    .line 293
    .line 294
    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 295
    :goto_3
    invoke-virtual {v2}, Landroid/media/MediaMetadataRetriever;->release()V

    .line 296
    .line 297
    .line 298
    throw p1

    .line 299
    :cond_c
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    .line 300
    .line 301
    const-string v0, "Reading EXIF from HEIF files is supported from SDK 28 and above"

    .line 302
    .line 303
    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 304
    .line 305
    .line 306
    throw p1
.end method

.method public final e(LP/b;II)V
    .locals 22

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move/from16 v2, p3

    .line 6
    .line 7
    const-string v3, "ExifInterface"

    .line 8
    .line 9
    sget-boolean v4, LP/g;->l:Z

    .line 10
    .line 11
    if-eqz v4, :cond_0

    .line 12
    .line 13
    new-instance v5, Ljava/lang/StringBuilder;

    .line 14
    .line 15
    const-string v6, "getJpegAttributes starting with: "

    .line 16
    .line 17
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v5

    .line 27
    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 28
    .line 29
    .line 30
    :cond_0
    sget-object v5, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    .line 31
    .line 32
    iput-object v5, v1, LP/b;->i:Ljava/nio/ByteOrder;

    .line 33
    .line 34
    invoke-virtual/range {p1 .. p1}, LP/b;->readByte()B

    .line 35
    .line 36
    .line 37
    move-result v5

    .line 38
    const-string v6, "Invalid marker: "

    .line 39
    .line 40
    const/4 v7, -0x1

    .line 41
    if-ne v5, v7, :cond_17

    .line 42
    .line 43
    invoke-virtual/range {p1 .. p1}, LP/b;->readByte()B

    .line 44
    .line 45
    .line 46
    move-result v8

    .line 47
    const/16 v9, -0x28

    .line 48
    .line 49
    if-ne v8, v9, :cond_16

    .line 50
    .line 51
    const/4 v5, 0x2

    .line 52
    const/4 v6, 0x2

    .line 53
    :goto_0
    invoke-virtual/range {p1 .. p1}, LP/b;->readByte()B

    .line 54
    .line 55
    .line 56
    move-result v8

    .line 57
    if-ne v8, v7, :cond_15

    .line 58
    .line 59
    invoke-virtual/range {p1 .. p1}, LP/b;->readByte()B

    .line 60
    .line 61
    .line 62
    move-result v8

    .line 63
    if-eqz v4, :cond_1

    .line 64
    .line 65
    new-instance v9, Ljava/lang/StringBuilder;

    .line 66
    .line 67
    const-string v10, "Found JPEG segment indicator: "

    .line 68
    .line 69
    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 70
    .line 71
    .line 72
    and-int/lit16 v10, v8, 0xff

    .line 73
    .line 74
    invoke-static {v10}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    move-result-object v10

    .line 78
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    .line 80
    .line 81
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 82
    .line 83
    .line 84
    move-result-object v9

    .line 85
    invoke-static {v3, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 86
    .line 87
    .line 88
    :cond_1
    const/16 v9, -0x27

    .line 89
    .line 90
    if-eq v8, v9, :cond_14

    .line 91
    .line 92
    const/16 v9, -0x26

    .line 93
    .line 94
    if-ne v8, v9, :cond_2

    .line 95
    .line 96
    goto/16 :goto_9

    .line 97
    .line 98
    :cond_2
    invoke-virtual/range {p1 .. p1}, LP/b;->readUnsignedShort()I

    .line 99
    .line 100
    .line 101
    move-result v9

    .line 102
    add-int/lit8 v10, v9, -0x2

    .line 103
    .line 104
    const/4 v11, 0x4

    .line 105
    add-int/2addr v6, v11

    .line 106
    if-eqz v4, :cond_3

    .line 107
    .line 108
    new-instance v12, Ljava/lang/StringBuilder;

    .line 109
    .line 110
    const-string v13, "JPEG segment: "

    .line 111
    .line 112
    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 113
    .line 114
    .line 115
    and-int/lit16 v13, v8, 0xff

    .line 116
    .line 117
    invoke-static {v13}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object v13

    .line 121
    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 122
    .line 123
    .line 124
    const-string v13, " (length: "

    .line 125
    .line 126
    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 127
    .line 128
    .line 129
    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 130
    .line 131
    .line 132
    const-string v13, ")"

    .line 133
    .line 134
    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 135
    .line 136
    .line 137
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 138
    .line 139
    .line 140
    move-result-object v12

    .line 141
    invoke-static {v3, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    .line 143
    .line 144
    :cond_3
    const-string v12, "Invalid length"

    .line 145
    .line 146
    if-ltz v10, :cond_13

    .line 147
    .line 148
    iget-object v13, v0, LP/g;->d:[Ljava/util/HashMap;

    .line 149
    .line 150
    const/4 v14, 0x0

    .line 151
    const/16 v15, -0x1f

    .line 152
    .line 153
    if-eq v8, v15, :cond_8

    .line 154
    .line 155
    const/4 v15, -0x2

    .line 156
    const/4 v7, 0x1

    .line 157
    if-eq v8, v15, :cond_6

    .line 158
    .line 159
    packed-switch v8, :pswitch_data_0

    .line 160
    .line 161
    .line 162
    packed-switch v8, :pswitch_data_1

    .line 163
    .line 164
    .line 165
    packed-switch v8, :pswitch_data_2

    .line 166
    .line 167
    .line 168
    packed-switch v8, :pswitch_data_3

    .line 169
    .line 170
    .line 171
    goto/16 :goto_8

    .line 172
    .line 173
    :pswitch_0
    invoke-virtual {v1, v7}, LP/b;->a(I)V

    .line 174
    .line 175
    .line 176
    aget-object v7, v13, v2

    .line 177
    .line 178
    if-eq v2, v11, :cond_4

    .line 179
    .line 180
    const-string v8, "ImageLength"

    .line 181
    .line 182
    goto :goto_1

    .line 183
    :cond_4
    const-string v8, "ThumbnailImageLength"

    .line 184
    .line 185
    :goto_1
    invoke-virtual/range {p1 .. p1}, LP/b;->readUnsignedShort()I

    .line 186
    .line 187
    .line 188
    move-result v10

    .line 189
    int-to-long v14, v10

    .line 190
    iget-object v10, v0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 191
    .line 192
    invoke-static {v14, v15, v10}, LP/c;->a(JLjava/nio/ByteOrder;)LP/c;

    .line 193
    .line 194
    .line 195
    move-result-object v10

    .line 196
    invoke-virtual {v7, v8, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 197
    .line 198
    .line 199
    aget-object v7, v13, v2

    .line 200
    .line 201
    if-eq v2, v11, :cond_5

    .line 202
    .line 203
    const-string v8, "ImageWidth"

    .line 204
    .line 205
    goto :goto_2

    .line 206
    :cond_5
    const-string v8, "ThumbnailImageWidth"

    .line 207
    .line 208
    :goto_2
    invoke-virtual/range {p1 .. p1}, LP/b;->readUnsignedShort()I

    .line 209
    .line 210
    .line 211
    move-result v10

    .line 212
    int-to-long v10, v10

    .line 213
    iget-object v13, v0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 214
    .line 215
    invoke-static {v10, v11, v13}, LP/c;->a(JLjava/nio/ByteOrder;)LP/c;

    .line 216
    .line 217
    .line 218
    move-result-object v10

    .line 219
    invoke-virtual {v7, v8, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 220
    .line 221
    .line 222
    add-int/lit8 v10, v9, -0x7

    .line 223
    .line 224
    goto/16 :goto_8

    .line 225
    .line 226
    :cond_6
    new-array v8, v10, [B

    .line 227
    .line 228
    invoke-virtual {v1, v8}, LP/b;->readFully([B)V

    .line 229
    .line 230
    .line 231
    const-string v9, "UserComment"

    .line 232
    .line 233
    invoke-virtual {v0, v9}, LP/g;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 234
    .line 235
    .line 236
    move-result-object v10

    .line 237
    if-nez v10, :cond_7

    .line 238
    .line 239
    aget-object v7, v13, v7

    .line 240
    .line 241
    new-instance v10, Ljava/lang/String;

    .line 242
    .line 243
    sget-object v11, LP/g;->L:Ljava/nio/charset/Charset;

    .line 244
    .line 245
    invoke-direct {v10, v8, v11}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 246
    .line 247
    .line 248
    const-string v8, "\u0000"

    .line 249
    .line 250
    invoke-virtual {v10, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 251
    .line 252
    .line 253
    move-result-object v8

    .line 254
    invoke-virtual {v8, v11}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 255
    .line 256
    .line 257
    move-result-object v8

    .line 258
    new-instance v10, LP/c;

    .line 259
    .line 260
    array-length v11, v8

    .line 261
    invoke-direct {v10, v8, v5, v11}, LP/c;-><init>([BII)V

    .line 262
    .line 263
    .line 264
    invoke-virtual {v7, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 265
    .line 266
    .line 267
    :cond_7
    :goto_3
    const/4 v10, 0x0

    .line 268
    goto/16 :goto_8

    .line 269
    .line 270
    :cond_8
    new-array v7, v10, [B

    .line 271
    .line 272
    invoke-virtual {v1, v7}, LP/b;->readFully([B)V

    .line 273
    .line 274
    .line 275
    add-int v8, v6, v10

    .line 276
    .line 277
    sget-object v9, LP/g;->M:[B

    .line 278
    .line 279
    if-nez v9, :cond_9

    .line 280
    .line 281
    goto :goto_5

    .line 282
    :cond_9
    array-length v11, v9

    .line 283
    if-ge v10, v11, :cond_a

    .line 284
    .line 285
    goto :goto_5

    .line 286
    :cond_a
    const/4 v11, 0x0

    .line 287
    :goto_4
    array-length v15, v9

    .line 288
    if-ge v11, v15, :cond_10

    .line 289
    .line 290
    aget-byte v15, v7, v11

    .line 291
    .line 292
    aget-byte v5, v9, v11

    .line 293
    .line 294
    if-eq v15, v5, :cond_f

    .line 295
    .line 296
    :goto_5
    sget-object v5, LP/g;->N:[B

    .line 297
    .line 298
    if-nez v5, :cond_b

    .line 299
    .line 300
    goto :goto_7

    .line 301
    :cond_b
    array-length v9, v5

    .line 302
    if-ge v10, v9, :cond_c

    .line 303
    .line 304
    goto :goto_7

    .line 305
    :cond_c
    const/4 v9, 0x0

    .line 306
    :goto_6
    array-length v11, v5

    .line 307
    if-ge v9, v11, :cond_e

    .line 308
    .line 309
    aget-byte v11, v7, v9

    .line 310
    .line 311
    aget-byte v15, v5, v9

    .line 312
    .line 313
    if-eq v11, v15, :cond_d

    .line 314
    .line 315
    goto :goto_7

    .line 316
    :cond_d
    add-int/lit8 v9, v9, 0x1

    .line 317
    .line 318
    goto :goto_6

    .line 319
    :cond_e
    array-length v9, v5

    .line 320
    add-int/2addr v6, v9

    .line 321
    array-length v5, v5

    .line 322
    invoke-static {v7, v5, v10}, Ljava/util/Arrays;->copyOfRange([BII)[B

    .line 323
    .line 324
    .line 325
    move-result-object v5

    .line 326
    const-string v7, "Xmp"

    .line 327
    .line 328
    invoke-virtual {v0, v7}, LP/g;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 329
    .line 330
    .line 331
    move-result-object v9

    .line 332
    if-nez v9, :cond_11

    .line 333
    .line 334
    aget-object v9, v13, v14

    .line 335
    .line 336
    new-instance v10, LP/c;

    .line 337
    .line 338
    array-length v11, v5

    .line 339
    int-to-long v14, v6

    .line 340
    const/16 v20, 0x1

    .line 341
    .line 342
    move-object/from16 v16, v10

    .line 343
    .line 344
    move-wide/from16 v17, v14

    .line 345
    .line 346
    move-object/from16 v19, v5

    .line 347
    .line 348
    move/from16 v21, v11

    .line 349
    .line 350
    invoke-direct/range {v16 .. v21}, LP/c;-><init>(J[BII)V

    .line 351
    .line 352
    .line 353
    invoke-virtual {v9, v7, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 354
    .line 355
    .line 356
    goto :goto_7

    .line 357
    :cond_f
    add-int/lit8 v11, v11, 0x1

    .line 358
    .line 359
    const/4 v5, 0x2

    .line 360
    const/4 v14, 0x0

    .line 361
    goto :goto_4

    .line 362
    :cond_10
    array-length v5, v9

    .line 363
    invoke-static {v7, v5, v10}, Ljava/util/Arrays;->copyOfRange([BII)[B

    .line 364
    .line 365
    .line 366
    move-result-object v5

    .line 367
    add-int v6, p2, v6

    .line 368
    .line 369
    array-length v7, v9

    .line 370
    add-int/2addr v6, v7

    .line 371
    iput v6, v0, LP/g;->h:I

    .line 372
    .line 373
    invoke-virtual {v0, v5, v2}, LP/g;->r([BI)V

    .line 374
    .line 375
    .line 376
    new-instance v6, LP/b;

    .line 377
    .line 378
    invoke-direct {v6, v5}, LP/b;-><init>([B)V

    .line 379
    .line 380
    .line 381
    invoke-virtual {v0, v6}, LP/g;->u(LP/b;)V

    .line 382
    .line 383
    .line 384
    :cond_11
    :goto_7
    move v6, v8

    .line 385
    goto :goto_3

    .line 386
    :goto_8
    if-ltz v10, :cond_12

    .line 387
    .line 388
    invoke-virtual {v1, v10}, LP/b;->a(I)V

    .line 389
    .line 390
    .line 391
    add-int/2addr v6, v10

    .line 392
    const/4 v5, 0x2

    .line 393
    const/4 v7, -0x1

    .line 394
    goto/16 :goto_0

    .line 395
    .line 396
    :cond_12
    new-instance v1, Ljava/io/IOException;

    .line 397
    .line 398
    invoke-direct {v1, v12}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 399
    .line 400
    .line 401
    throw v1

    .line 402
    :cond_13
    new-instance v1, Ljava/io/IOException;

    .line 403
    .line 404
    invoke-direct {v1, v12}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 405
    .line 406
    .line 407
    throw v1

    .line 408
    :cond_14
    :goto_9
    iget-object v2, v0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 409
    .line 410
    iput-object v2, v1, LP/b;->i:Ljava/nio/ByteOrder;

    .line 411
    .line 412
    return-void

    .line 413
    :cond_15
    new-instance v1, Ljava/io/IOException;

    .line 414
    .line 415
    new-instance v2, Ljava/lang/StringBuilder;

    .line 416
    .line 417
    const-string v3, "Invalid marker:"

    .line 418
    .line 419
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 420
    .line 421
    .line 422
    and-int/lit16 v3, v8, 0xff

    .line 423
    .line 424
    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 425
    .line 426
    .line 427
    move-result-object v3

    .line 428
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 429
    .line 430
    .line 431
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 432
    .line 433
    .line 434
    move-result-object v2

    .line 435
    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 436
    .line 437
    .line 438
    throw v1

    .line 439
    :cond_16
    new-instance v1, Ljava/io/IOException;

    .line 440
    .line 441
    new-instance v2, Ljava/lang/StringBuilder;

    .line 442
    .line 443
    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 444
    .line 445
    .line 446
    and-int/lit16 v3, v5, 0xff

    .line 447
    .line 448
    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 449
    .line 450
    .line 451
    move-result-object v3

    .line 452
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 453
    .line 454
    .line 455
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 456
    .line 457
    .line 458
    move-result-object v2

    .line 459
    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 460
    .line 461
    .line 462
    throw v1

    .line 463
    :cond_17
    new-instance v1, Ljava/io/IOException;

    .line 464
    .line 465
    new-instance v2, Ljava/lang/StringBuilder;

    .line 466
    .line 467
    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 468
    .line 469
    .line 470
    and-int/lit16 v3, v5, 0xff

    .line 471
    .line 472
    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 473
    .line 474
    .line 475
    move-result-object v3

    .line 476
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 477
    .line 478
    .line 479
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 480
    .line 481
    .line 482
    move-result-object v2

    .line 483
    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 484
    .line 485
    .line 486
    throw v1

    .line 487
    :pswitch_data_0
    .packed-switch -0x40
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    .line 488
    .line 489
    .line 490
    .line 491
    .line 492
    .line 493
    .line 494
    .line 495
    .line 496
    .line 497
    .line 498
    .line 499
    :pswitch_data_1
    .packed-switch -0x3b
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    .line 500
    .line 501
    .line 502
    .line 503
    .line 504
    .line 505
    .line 506
    .line 507
    .line 508
    .line 509
    :pswitch_data_2
    .packed-switch -0x37
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    .line 510
    .line 511
    .line 512
    .line 513
    .line 514
    .line 515
    .line 516
    .line 517
    .line 518
    .line 519
    :pswitch_data_3
    .packed-switch -0x33
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public final f(Ljava/io/BufferedInputStream;)I
    .locals 17

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v0, p1

    .line 4
    .line 5
    const/16 v2, 0x1388

    .line 6
    .line 7
    invoke-virtual {v0, v2}, Ljava/io/BufferedInputStream;->mark(I)V

    .line 8
    .line 9
    .line 10
    new-array v3, v2, [B

    .line 11
    .line 12
    invoke-virtual {v0, v3}, Ljava/io/InputStream;->read([B)I

    .line 13
    .line 14
    .line 15
    invoke-virtual/range {p1 .. p1}, Ljava/io/BufferedInputStream;->reset()V

    .line 16
    .line 17
    .line 18
    const/4 v4, 0x0

    .line 19
    const/4 v0, 0x0

    .line 20
    :goto_0
    sget-object v5, LP/g;->o:[B

    .line 21
    .line 22
    array-length v6, v5

    .line 23
    const/4 v7, 0x4

    .line 24
    if-ge v0, v6, :cond_21

    .line 25
    .line 26
    aget-byte v6, v3, v0

    .line 27
    .line 28
    aget-byte v5, v5, v0

    .line 29
    .line 30
    if-eq v6, v5, :cond_20

    .line 31
    .line 32
    const-string v0, "FUJIFILMCCD-RAW"

    .line 33
    .line 34
    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    .line 35
    .line 36
    .line 37
    move-result-object v5

    .line 38
    invoke-virtual {v0, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    const/4 v5, 0x0

    .line 43
    :goto_1
    array-length v6, v0

    .line 44
    if-ge v5, v6, :cond_1f

    .line 45
    .line 46
    aget-byte v6, v3, v5

    .line 47
    .line 48
    aget-byte v8, v0, v5

    .line 49
    .line 50
    if-eq v6, v8, :cond_1e

    .line 51
    .line 52
    :try_start_0
    new-instance v8, LP/b;

    .line 53
    .line 54
    invoke-direct {v8, v3}, LP/b;-><init>([B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 55
    .line 56
    .line 57
    :try_start_1
    invoke-virtual {v8}, LP/b;->readInt()I

    .line 58
    .line 59
    .line 60
    move-result v0

    .line 61
    int-to-long v9, v0

    .line 62
    new-array v0, v7, [B

    .line 63
    .line 64
    invoke-virtual {v8, v0}, LP/b;->readFully([B)V

    .line 65
    .line 66
    .line 67
    sget-object v11, LP/g;->p:[B

    .line 68
    .line 69
    invoke-static {v0, v11}, Ljava/util/Arrays;->equals([B[B)Z

    .line 70
    .line 71
    .line 72
    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 73
    if-nez v0, :cond_1

    .line 74
    .line 75
    :catch_0
    :cond_0
    :goto_2
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V

    .line 76
    .line 77
    .line 78
    goto/16 :goto_7

    .line 79
    .line 80
    :cond_1
    const-wide/16 v11, 0x8

    .line 81
    .line 82
    const-wide/16 v13, 0x1

    .line 83
    .line 84
    cmp-long v0, v9, v13

    .line 85
    .line 86
    if-nez v0, :cond_2

    .line 87
    .line 88
    :try_start_2
    invoke-virtual {v8}, LP/b;->readLong()J

    .line 89
    .line 90
    .line 91
    move-result-wide v9

    .line 92
    const-wide/16 v15, 0x10

    .line 93
    .line 94
    cmp-long v0, v9, v15

    .line 95
    .line 96
    if-gez v0, :cond_3

    .line 97
    .line 98
    goto :goto_2

    .line 99
    :catchall_0
    move-exception v0

    .line 100
    move-object v6, v8

    .line 101
    goto/16 :goto_17

    .line 102
    .line 103
    :catch_1
    move-exception v0

    .line 104
    goto :goto_6

    .line 105
    :cond_2
    move-wide v15, v11

    .line 106
    :cond_3
    int-to-long v5, v2

    .line 107
    cmp-long v0, v9, v5

    .line 108
    .line 109
    if-lez v0, :cond_4

    .line 110
    .line 111
    move-wide v9, v5

    .line 112
    :cond_4
    sub-long/2addr v9, v15

    .line 113
    cmp-long v0, v9, v11

    .line 114
    .line 115
    if-gez v0, :cond_5

    .line 116
    .line 117
    goto :goto_2

    .line 118
    :cond_5
    new-array v0, v7, [B

    .line 119
    .line 120
    const-wide/16 v5, 0x0

    .line 121
    .line 122
    const/4 v2, 0x0

    .line 123
    const/4 v11, 0x0

    .line 124
    :goto_3
    const-wide/16 v15, 0x4

    .line 125
    .line 126
    div-long v15, v9, v15
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 127
    .line 128
    cmp-long v12, v5, v15

    .line 129
    .line 130
    if-gez v12, :cond_0

    .line 131
    .line 132
    :try_start_3
    invoke-virtual {v8, v0}, LP/b;->readFully([B)V
    :try_end_3
    .catch Ljava/io/EOFException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 133
    .line 134
    .line 135
    cmp-long v12, v5, v13

    .line 136
    .line 137
    if-nez v12, :cond_6

    .line 138
    .line 139
    goto :goto_5

    .line 140
    :cond_6
    :try_start_4
    sget-object v12, LP/g;->q:[B

    .line 141
    .line 142
    invoke-static {v0, v12}, Ljava/util/Arrays;->equals([B[B)Z

    .line 143
    .line 144
    .line 145
    move-result v12

    .line 146
    if-eqz v12, :cond_7

    .line 147
    .line 148
    const/4 v2, 0x1

    .line 149
    goto :goto_4

    .line 150
    :cond_7
    sget-object v12, LP/g;->r:[B

    .line 151
    .line 152
    invoke-static {v0, v12}, Ljava/util/Arrays;->equals([B[B)Z

    .line 153
    .line 154
    .line 155
    move-result v12
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 156
    if-eqz v12, :cond_8

    .line 157
    .line 158
    const/4 v11, 0x1

    .line 159
    :cond_8
    :goto_4
    if-eqz v2, :cond_9

    .line 160
    .line 161
    if-eqz v11, :cond_9

    .line 162
    .line 163
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V

    .line 164
    .line 165
    .line 166
    const/16 v0, 0xc

    .line 167
    .line 168
    return v0

    .line 169
    :cond_9
    :goto_5
    add-long/2addr v5, v13

    .line 170
    goto :goto_3

    .line 171
    :catchall_1
    move-exception v0

    .line 172
    const/4 v6, 0x0

    .line 173
    goto/16 :goto_17

    .line 174
    .line 175
    :catch_2
    move-exception v0

    .line 176
    const/4 v8, 0x0

    .line 177
    :goto_6
    :try_start_5
    sget-boolean v2, LP/g;->l:Z

    .line 178
    .line 179
    if-eqz v2, :cond_a

    .line 180
    .line 181
    const-string v2, "ExifInterface"

    .line 182
    .line 183
    const-string v5, "Exception parsing HEIF file type box."

    .line 184
    .line 185
    invoke-static {v2, v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 186
    .line 187
    .line 188
    :cond_a
    if-eqz v8, :cond_b

    .line 189
    .line 190
    goto :goto_2

    .line 191
    :cond_b
    :goto_7
    :try_start_6
    new-instance v2, LP/b;

    .line 192
    .line 193
    invoke-direct {v2, v3}, LP/b;-><init>([B)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_4
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 194
    .line 195
    .line 196
    :try_start_7
    invoke-static {v2}, LP/g;->q(LP/b;)Ljava/nio/ByteOrder;

    .line 197
    .line 198
    .line 199
    move-result-object v0

    .line 200
    iput-object v0, v1, LP/g;->f:Ljava/nio/ByteOrder;

    .line 201
    .line 202
    iput-object v0, v2, LP/b;->i:Ljava/nio/ByteOrder;

    .line 203
    .line 204
    invoke-virtual {v2}, LP/b;->readShort()S

    .line 205
    .line 206
    .line 207
    move-result v0
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 208
    const/16 v5, 0x4f52

    .line 209
    .line 210
    if-eq v0, v5, :cond_d

    .line 211
    .line 212
    const/16 v5, 0x5352

    .line 213
    .line 214
    if-ne v0, v5, :cond_c

    .line 215
    .line 216
    goto :goto_8

    .line 217
    :cond_c
    const/4 v0, 0x0

    .line 218
    goto :goto_9

    .line 219
    :cond_d
    :goto_8
    const/4 v0, 0x1

    .line 220
    :goto_9
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 221
    .line 222
    .line 223
    goto :goto_c

    .line 224
    :catchall_2
    move-exception v0

    .line 225
    move-object v6, v2

    .line 226
    goto :goto_a

    .line 227
    :catch_3
    nop

    .line 228
    goto :goto_b

    .line 229
    :catchall_3
    move-exception v0

    .line 230
    const/4 v6, 0x0

    .line 231
    goto :goto_a

    .line 232
    :catch_4
    nop

    .line 233
    const/4 v2, 0x0

    .line 234
    goto :goto_b

    .line 235
    :goto_a
    if-eqz v6, :cond_e

    .line 236
    .line 237
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V

    .line 238
    .line 239
    .line 240
    :cond_e
    throw v0

    .line 241
    :goto_b
    if-eqz v2, :cond_f

    .line 242
    .line 243
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 244
    .line 245
    .line 246
    :cond_f
    const/4 v0, 0x0

    .line 247
    :goto_c
    if-eqz v0, :cond_10

    .line 248
    .line 249
    const/4 v0, 0x7

    .line 250
    return v0

    .line 251
    :cond_10
    :try_start_8
    new-instance v2, LP/b;

    .line 252
    .line 253
    invoke-direct {v2, v3}, LP/b;-><init>([B)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_6
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    .line 254
    .line 255
    .line 256
    :try_start_9
    invoke-static {v2}, LP/g;->q(LP/b;)Ljava/nio/ByteOrder;

    .line 257
    .line 258
    .line 259
    move-result-object v0

    .line 260
    iput-object v0, v1, LP/g;->f:Ljava/nio/ByteOrder;

    .line 261
    .line 262
    iput-object v0, v2, LP/b;->i:Ljava/nio/ByteOrder;

    .line 263
    .line 264
    invoke-virtual {v2}, LP/b;->readShort()S

    .line 265
    .line 266
    .line 267
    move-result v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_5
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 268
    const/16 v5, 0x55

    .line 269
    .line 270
    if-ne v0, v5, :cond_11

    .line 271
    .line 272
    const/4 v0, 0x1

    .line 273
    goto :goto_d

    .line 274
    :cond_11
    const/4 v0, 0x0

    .line 275
    :goto_d
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 276
    .line 277
    .line 278
    goto :goto_10

    .line 279
    :catchall_4
    move-exception v0

    .line 280
    move-object v6, v2

    .line 281
    goto :goto_e

    .line 282
    :catch_5
    nop

    .line 283
    move-object v6, v2

    .line 284
    goto :goto_f

    .line 285
    :catchall_5
    move-exception v0

    .line 286
    const/4 v6, 0x0

    .line 287
    goto :goto_e

    .line 288
    :catch_6
    nop

    .line 289
    const/4 v6, 0x0

    .line 290
    goto :goto_f

    .line 291
    :goto_e
    if-eqz v6, :cond_12

    .line 292
    .line 293
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V

    .line 294
    .line 295
    .line 296
    :cond_12
    throw v0

    .line 297
    :goto_f
    if-eqz v6, :cond_13

    .line 298
    .line 299
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V

    .line 300
    .line 301
    .line 302
    :cond_13
    const/4 v0, 0x0

    .line 303
    :goto_10
    if-eqz v0, :cond_14

    .line 304
    .line 305
    const/16 v0, 0xa

    .line 306
    .line 307
    return v0

    .line 308
    :cond_14
    const/4 v0, 0x0

    .line 309
    :goto_11
    sget-object v2, LP/g;->u:[B

    .line 310
    .line 311
    array-length v5, v2

    .line 312
    if-ge v0, v5, :cond_16

    .line 313
    .line 314
    aget-byte v5, v3, v0

    .line 315
    .line 316
    aget-byte v2, v2, v0

    .line 317
    .line 318
    if-eq v5, v2, :cond_15

    .line 319
    .line 320
    const/4 v0, 0x0

    .line 321
    goto :goto_12

    .line 322
    :cond_15
    add-int/lit8 v0, v0, 0x1

    .line 323
    .line 324
    goto :goto_11

    .line 325
    :cond_16
    const/4 v0, 0x1

    .line 326
    :goto_12
    if-eqz v0, :cond_17

    .line 327
    .line 328
    const/16 v0, 0xd

    .line 329
    .line 330
    return v0

    .line 331
    :cond_17
    const/4 v0, 0x0

    .line 332
    :goto_13
    sget-object v2, LP/g;->y:[B

    .line 333
    .line 334
    array-length v5, v2

    .line 335
    if-ge v0, v5, :cond_19

    .line 336
    .line 337
    aget-byte v5, v3, v0

    .line 338
    .line 339
    aget-byte v2, v2, v0

    .line 340
    .line 341
    if-eq v5, v2, :cond_18

    .line 342
    .line 343
    :goto_14
    const/4 v5, 0x0

    .line 344
    goto :goto_16

    .line 345
    :cond_18
    add-int/lit8 v0, v0, 0x1

    .line 346
    .line 347
    goto :goto_13

    .line 348
    :cond_19
    const/4 v0, 0x0

    .line 349
    :goto_15
    sget-object v5, LP/g;->z:[B

    .line 350
    .line 351
    array-length v6, v5

    .line 352
    if-ge v0, v6, :cond_1b

    .line 353
    .line 354
    array-length v6, v2

    .line 355
    add-int/2addr v6, v0

    .line 356
    add-int/2addr v6, v7

    .line 357
    aget-byte v6, v3, v6

    .line 358
    .line 359
    aget-byte v5, v5, v0

    .line 360
    .line 361
    if-eq v6, v5, :cond_1a

    .line 362
    .line 363
    goto :goto_14

    .line 364
    :cond_1a
    add-int/lit8 v0, v0, 0x1

    .line 365
    .line 366
    goto :goto_15

    .line 367
    :cond_1b
    const/4 v5, 0x1

    .line 368
    :goto_16
    if-eqz v5, :cond_1c

    .line 369
    .line 370
    const/16 v0, 0xe

    .line 371
    .line 372
    return v0

    .line 373
    :cond_1c
    return v4

    .line 374
    :goto_17
    if-eqz v6, :cond_1d

    .line 375
    .line 376
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V

    .line 377
    .line 378
    .line 379
    :cond_1d
    throw v0

    .line 380
    :cond_1e
    add-int/lit8 v5, v5, 0x1

    .line 381
    .line 382
    goto/16 :goto_1

    .line 383
    .line 384
    :cond_1f
    const/16 v0, 0x9

    .line 385
    .line 386
    return v0

    .line 387
    :cond_20
    add-int/lit8 v0, v0, 0x1

    .line 388
    .line 389
    goto/16 :goto_0

    .line 390
    .line 391
    :cond_21
    return v7
.end method

.method public final g(LP/f;)V
    .locals 6

    .line 1
    invoke-virtual {p0, p1}, LP/g;->j(LP/f;)V

    .line 2
    .line 3
    .line 4
    iget-object p1, p0, LP/g;->d:[Ljava/util/HashMap;

    .line 5
    .line 6
    const/4 v0, 0x1

    .line 7
    aget-object v1, p1, v0

    .line 8
    .line 9
    const-string v2, "MakerNote"

    .line 10
    .line 11
    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    check-cast v1, LP/c;

    .line 16
    .line 17
    if-eqz v1, :cond_6

    .line 18
    .line 19
    new-instance v2, LP/f;

    .line 20
    .line 21
    iget-object v1, v1, LP/c;->d:[B

    .line 22
    .line 23
    invoke-direct {v2, v1}, LP/f;-><init>([B)V

    .line 24
    .line 25
    .line 26
    iget-object v1, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 27
    .line 28
    iput-object v1, v2, LP/b;->i:Ljava/nio/ByteOrder;

    .line 29
    .line 30
    sget-object v1, LP/g;->s:[B

    .line 31
    .line 32
    array-length v3, v1

    .line 33
    new-array v3, v3, [B

    .line 34
    .line 35
    invoke-virtual {v2, v3}, LP/b;->readFully([B)V

    .line 36
    .line 37
    .line 38
    const-wide/16 v4, 0x0

    .line 39
    .line 40
    invoke-virtual {v2, v4, v5}, LP/f;->c(J)V

    .line 41
    .line 42
    .line 43
    sget-object v4, LP/g;->t:[B

    .line 44
    .line 45
    array-length v5, v4

    .line 46
    new-array v5, v5, [B

    .line 47
    .line 48
    invoke-virtual {v2, v5}, LP/b;->readFully([B)V

    .line 49
    .line 50
    .line 51
    invoke-static {v3, v1}, Ljava/util/Arrays;->equals([B[B)Z

    .line 52
    .line 53
    .line 54
    move-result v1

    .line 55
    if-eqz v1, :cond_0

    .line 56
    .line 57
    const-wide/16 v3, 0x8

    .line 58
    .line 59
    invoke-virtual {v2, v3, v4}, LP/f;->c(J)V

    .line 60
    .line 61
    .line 62
    goto :goto_0

    .line 63
    :cond_0
    invoke-static {v5, v4}, Ljava/util/Arrays;->equals([B[B)Z

    .line 64
    .line 65
    .line 66
    move-result v1

    .line 67
    if-eqz v1, :cond_1

    .line 68
    .line 69
    const-wide/16 v3, 0xc

    .line 70
    .line 71
    invoke-virtual {v2, v3, v4}, LP/f;->c(J)V

    .line 72
    .line 73
    .line 74
    :cond_1
    :goto_0
    const/4 v1, 0x6

    .line 75
    invoke-virtual {p0, v2, v1}, LP/g;->s(LP/f;I)V

    .line 76
    .line 77
    .line 78
    const/4 v1, 0x7

    .line 79
    aget-object v2, p1, v1

    .line 80
    .line 81
    const-string v3, "PreviewImageStart"

    .line 82
    .line 83
    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    move-result-object v2

    .line 87
    check-cast v2, LP/c;

    .line 88
    .line 89
    aget-object v1, p1, v1

    .line 90
    .line 91
    const-string v3, "PreviewImageLength"

    .line 92
    .line 93
    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    .line 95
    .line 96
    move-result-object v1

    .line 97
    check-cast v1, LP/c;

    .line 98
    .line 99
    if-eqz v2, :cond_2

    .line 100
    .line 101
    if-eqz v1, :cond_2

    .line 102
    .line 103
    const/4 v3, 0x5

    .line 104
    aget-object v4, p1, v3

    .line 105
    .line 106
    const-string v5, "JPEGInterchangeFormat"

    .line 107
    .line 108
    invoke-virtual {v4, v5, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 109
    .line 110
    .line 111
    aget-object v2, p1, v3

    .line 112
    .line 113
    const-string v3, "JPEGInterchangeFormatLength"

    .line 114
    .line 115
    invoke-virtual {v2, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    .line 117
    .line 118
    :cond_2
    const/16 v1, 0x8

    .line 119
    .line 120
    aget-object v1, p1, v1

    .line 121
    .line 122
    const-string v2, "AspectFrame"

    .line 123
    .line 124
    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 125
    .line 126
    .line 127
    move-result-object v1

    .line 128
    check-cast v1, LP/c;

    .line 129
    .line 130
    if-eqz v1, :cond_6

    .line 131
    .line 132
    iget-object v2, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 133
    .line 134
    invoke-virtual {v1, v2}, LP/c;->g(Ljava/nio/ByteOrder;)Ljava/io/Serializable;

    .line 135
    .line 136
    .line 137
    move-result-object v1

    .line 138
    check-cast v1, [I

    .line 139
    .line 140
    if-eqz v1, :cond_5

    .line 141
    .line 142
    array-length v2, v1

    .line 143
    const/4 v3, 0x4

    .line 144
    if-eq v2, v3, :cond_3

    .line 145
    .line 146
    goto :goto_1

    .line 147
    :cond_3
    const/4 v2, 0x2

    .line 148
    aget v2, v1, v2

    .line 149
    .line 150
    const/4 v3, 0x0

    .line 151
    aget v4, v1, v3

    .line 152
    .line 153
    if-le v2, v4, :cond_6

    .line 154
    .line 155
    const/4 v5, 0x3

    .line 156
    aget v5, v1, v5

    .line 157
    .line 158
    aget v1, v1, v0

    .line 159
    .line 160
    if-le v5, v1, :cond_6

    .line 161
    .line 162
    sub-int/2addr v2, v4

    .line 163
    add-int/2addr v2, v0

    .line 164
    sub-int/2addr v5, v1

    .line 165
    add-int/2addr v5, v0

    .line 166
    if-ge v2, v5, :cond_4

    .line 167
    .line 168
    add-int/2addr v2, v5

    .line 169
    sub-int v5, v2, v5

    .line 170
    .line 171
    sub-int/2addr v2, v5

    .line 172
    :cond_4
    iget-object v0, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 173
    .line 174
    invoke-static {v2, v0}, LP/c;->c(ILjava/nio/ByteOrder;)LP/c;

    .line 175
    .line 176
    .line 177
    move-result-object v0

    .line 178
    iget-object v1, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 179
    .line 180
    invoke-static {v5, v1}, LP/c;->c(ILjava/nio/ByteOrder;)LP/c;

    .line 181
    .line 182
    .line 183
    move-result-object v1

    .line 184
    aget-object v2, p1, v3

    .line 185
    .line 186
    const-string v4, "ImageWidth"

    .line 187
    .line 188
    invoke-virtual {v2, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 189
    .line 190
    .line 191
    aget-object p1, p1, v3

    .line 192
    .line 193
    const-string v0, "ImageLength"

    .line 194
    .line 195
    invoke-virtual {p1, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 196
    .line 197
    .line 198
    goto :goto_2

    .line 199
    :cond_5
    :goto_1
    new-instance p1, Ljava/lang/StringBuilder;

    .line 200
    .line 201
    const-string v0, "Invalid aspect frame values. frame="

    .line 202
    .line 203
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 204
    .line 205
    .line 206
    invoke-static {v1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    .line 207
    .line 208
    .line 209
    move-result-object v0

    .line 210
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 211
    .line 212
    .line 213
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 214
    .line 215
    .line 216
    move-result-object p1

    .line 217
    const-string v0, "ExifInterface"

    .line 218
    .line 219
    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    .line 221
    .line 222
    :cond_6
    :goto_2
    return-void
.end method

.method public final h(LP/b;)V
    .locals 6

    .line 1
    sget-boolean v0, LP/g;->l:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Ljava/lang/StringBuilder;

    .line 6
    .line 7
    const-string v1, "getPngAttributes starting with: "

    .line 8
    .line 9
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    const-string v1, "ExifInterface"

    .line 20
    .line 21
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    .line 23
    .line 24
    :cond_0
    sget-object v0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    .line 25
    .line 26
    iput-object v0, p1, LP/b;->i:Ljava/nio/ByteOrder;

    .line 27
    .line 28
    sget-object v0, LP/g;->u:[B

    .line 29
    .line 30
    array-length v1, v0

    .line 31
    invoke-virtual {p1, v1}, LP/b;->a(I)V

    .line 32
    .line 33
    .line 34
    array-length v0, v0

    .line 35
    :goto_0
    :try_start_0
    invoke-virtual {p1}, LP/b;->readInt()I

    .line 36
    .line 37
    .line 38
    move-result v1

    .line 39
    const/4 v2, 0x4

    .line 40
    new-array v2, v2, [B

    .line 41
    .line 42
    invoke-virtual {p1, v2}, LP/b;->readFully([B)V

    .line 43
    .line 44
    .line 45
    add-int/lit8 v0, v0, 0x8

    .line 46
    .line 47
    const/16 v3, 0x10

    .line 48
    .line 49
    if-ne v0, v3, :cond_2

    .line 50
    .line 51
    sget-object v3, LP/g;->w:[B

    .line 52
    .line 53
    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([B[B)Z

    .line 54
    .line 55
    .line 56
    move-result v3

    .line 57
    if-eqz v3, :cond_1

    .line 58
    .line 59
    goto :goto_1

    .line 60
    :cond_1
    new-instance p1, Ljava/io/IOException;

    .line 61
    .line 62
    const-string v0, "Encountered invalid PNG file--IHDR chunk should appearas the first chunk"

    .line 63
    .line 64
    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 65
    .line 66
    .line 67
    throw p1

    .line 68
    :cond_2
    :goto_1
    sget-object v3, LP/g;->x:[B

    .line 69
    .line 70
    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([B[B)Z

    .line 71
    .line 72
    .line 73
    move-result v3

    .line 74
    if-eqz v3, :cond_3

    .line 75
    .line 76
    goto :goto_2

    .line 77
    :cond_3
    sget-object v3, LP/g;->v:[B

    .line 78
    .line 79
    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([B[B)Z

    .line 80
    .line 81
    .line 82
    move-result v3

    .line 83
    if-eqz v3, :cond_5

    .line 84
    .line 85
    new-array v1, v1, [B

    .line 86
    .line 87
    invoke-virtual {p1, v1}, LP/b;->readFully([B)V

    .line 88
    .line 89
    .line 90
    invoke-virtual {p1}, LP/b;->readInt()I

    .line 91
    .line 92
    .line 93
    move-result p1

    .line 94
    new-instance v3, Ljava/util/zip/CRC32;

    .line 95
    .line 96
    invoke-direct {v3}, Ljava/util/zip/CRC32;-><init>()V

    .line 97
    .line 98
    .line 99
    invoke-virtual {v3, v2}, Ljava/util/zip/CRC32;->update([B)V

    .line 100
    .line 101
    .line 102
    invoke-virtual {v3, v1}, Ljava/util/zip/CRC32;->update([B)V

    .line 103
    .line 104
    .line 105
    invoke-virtual {v3}, Ljava/util/zip/CRC32;->getValue()J

    .line 106
    .line 107
    .line 108
    move-result-wide v4

    .line 109
    long-to-int v2, v4

    .line 110
    if-ne v2, p1, :cond_4

    .line 111
    .line 112
    iput v0, p0, LP/g;->h:I

    .line 113
    .line 114
    const/4 p1, 0x0

    .line 115
    invoke-virtual {p0, v1, p1}, LP/g;->r([BI)V

    .line 116
    .line 117
    .line 118
    invoke-virtual {p0}, LP/g;->x()V

    .line 119
    .line 120
    .line 121
    new-instance p1, LP/b;

    .line 122
    .line 123
    invoke-direct {p1, v1}, LP/b;-><init>([B)V

    .line 124
    .line 125
    .line 126
    invoke-virtual {p0, p1}, LP/g;->u(LP/b;)V

    .line 127
    .line 128
    .line 129
    :goto_2
    return-void

    .line 130
    :cond_4
    new-instance v0, Ljava/io/IOException;

    .line 131
    .line 132
    new-instance v1, Ljava/lang/StringBuilder;

    .line 133
    .line 134
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 135
    .line 136
    .line 137
    const-string v2, "Encountered invalid CRC value for PNG-EXIF chunk.\n recorded CRC value: "

    .line 138
    .line 139
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 140
    .line 141
    .line 142
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 143
    .line 144
    .line 145
    const-string p1, ", calculated CRC value: "

    .line 146
    .line 147
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 148
    .line 149
    .line 150
    invoke-virtual {v3}, Ljava/util/zip/CRC32;->getValue()J

    .line 151
    .line 152
    .line 153
    move-result-wide v2

    .line 154
    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 155
    .line 156
    .line 157
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 158
    .line 159
    .line 160
    move-result-object p1

    .line 161
    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 162
    .line 163
    .line 164
    throw v0

    .line 165
    :cond_5
    add-int/lit8 v1, v1, 0x4

    .line 166
    .line 167
    invoke-virtual {p1, v1}, LP/b;->a(I)V
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    .line 168
    .line 169
    .line 170
    add-int/2addr v0, v1

    .line 171
    goto/16 :goto_0

    .line 172
    .line 173
    :catch_0
    new-instance p1, Ljava/io/IOException;

    .line 174
    .line 175
    const-string v0, "Encountered corrupt PNG file."

    .line 176
    .line 177
    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 178
    .line 179
    .line 180
    throw p1
.end method

.method public final i(LP/b;)V
    .locals 9

    .line 1
    const-string v0, "ExifInterface"

    .line 2
    .line 3
    sget-boolean v1, LP/g;->l:Z

    .line 4
    .line 5
    if-eqz v1, :cond_0

    .line 6
    .line 7
    new-instance v2, Ljava/lang/StringBuilder;

    .line 8
    .line 9
    const-string v3, "getRafAttributes starting with: "

    .line 10
    .line 11
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 15
    .line 16
    .line 17
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    .line 23
    .line 24
    :cond_0
    const/16 v2, 0x54

    .line 25
    .line 26
    invoke-virtual {p1, v2}, LP/b;->a(I)V

    .line 27
    .line 28
    .line 29
    const/4 v2, 0x4

    .line 30
    new-array v3, v2, [B

    .line 31
    .line 32
    new-array v4, v2, [B

    .line 33
    .line 34
    new-array v2, v2, [B

    .line 35
    .line 36
    invoke-virtual {p1, v3}, LP/b;->readFully([B)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {p1, v4}, LP/b;->readFully([B)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {p1, v2}, LP/b;->readFully([B)V

    .line 43
    .line 44
    .line 45
    invoke-static {v3}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 46
    .line 47
    .line 48
    move-result-object v3

    .line 49
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->getInt()I

    .line 50
    .line 51
    .line 52
    move-result v3

    .line 53
    invoke-static {v4}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 54
    .line 55
    .line 56
    move-result-object v4

    .line 57
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->getInt()I

    .line 58
    .line 59
    .line 60
    move-result v4

    .line 61
    invoke-static {v2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 62
    .line 63
    .line 64
    move-result-object v2

    .line 65
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    .line 66
    .line 67
    .line 68
    move-result v2

    .line 69
    new-array v4, v4, [B

    .line 70
    .line 71
    iget v5, p1, LP/b;->h:I

    .line 72
    .line 73
    sub-int v5, v3, v5

    .line 74
    .line 75
    invoke-virtual {p1, v5}, LP/b;->a(I)V

    .line 76
    .line 77
    .line 78
    invoke-virtual {p1, v4}, LP/b;->readFully([B)V

    .line 79
    .line 80
    .line 81
    new-instance v5, LP/b;

    .line 82
    .line 83
    invoke-direct {v5, v4}, LP/b;-><init>([B)V

    .line 84
    .line 85
    .line 86
    const/4 v4, 0x5

    .line 87
    invoke-virtual {p0, v5, v3, v4}, LP/g;->e(LP/b;II)V

    .line 88
    .line 89
    .line 90
    iget v3, p1, LP/b;->h:I

    .line 91
    .line 92
    sub-int/2addr v2, v3

    .line 93
    invoke-virtual {p1, v2}, LP/b;->a(I)V

    .line 94
    .line 95
    .line 96
    sget-object v2, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    .line 97
    .line 98
    iput-object v2, p1, LP/b;->i:Ljava/nio/ByteOrder;

    .line 99
    .line 100
    invoke-virtual {p1}, LP/b;->readInt()I

    .line 101
    .line 102
    .line 103
    move-result v2

    .line 104
    if-eqz v1, :cond_1

    .line 105
    .line 106
    new-instance v3, Ljava/lang/StringBuilder;

    .line 107
    .line 108
    const-string v4, "numberOfDirectoryEntry: "

    .line 109
    .line 110
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 111
    .line 112
    .line 113
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 114
    .line 115
    .line 116
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 117
    .line 118
    .line 119
    move-result-object v3

    .line 120
    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    .line 122
    .line 123
    :cond_1
    const/4 v3, 0x0

    .line 124
    const/4 v4, 0x0

    .line 125
    :goto_0
    if-ge v4, v2, :cond_4

    .line 126
    .line 127
    invoke-virtual {p1}, LP/b;->readUnsignedShort()I

    .line 128
    .line 129
    .line 130
    move-result v5

    .line 131
    invoke-virtual {p1}, LP/b;->readUnsignedShort()I

    .line 132
    .line 133
    .line 134
    move-result v6

    .line 135
    sget-object v7, LP/g;->E:LP/d;

    .line 136
    .line 137
    iget v7, v7, LP/d;->a:I

    .line 138
    .line 139
    if-ne v5, v7, :cond_3

    .line 140
    .line 141
    invoke-virtual {p1}, LP/b;->readShort()S

    .line 142
    .line 143
    .line 144
    move-result v2

    .line 145
    invoke-virtual {p1}, LP/b;->readShort()S

    .line 146
    .line 147
    .line 148
    move-result p1

    .line 149
    iget-object v4, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 150
    .line 151
    invoke-static {v2, v4}, LP/c;->c(ILjava/nio/ByteOrder;)LP/c;

    .line 152
    .line 153
    .line 154
    move-result-object v4

    .line 155
    iget-object v5, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 156
    .line 157
    invoke-static {p1, v5}, LP/c;->c(ILjava/nio/ByteOrder;)LP/c;

    .line 158
    .line 159
    .line 160
    move-result-object v5

    .line 161
    iget-object v6, p0, LP/g;->d:[Ljava/util/HashMap;

    .line 162
    .line 163
    aget-object v7, v6, v3

    .line 164
    .line 165
    const-string v8, "ImageLength"

    .line 166
    .line 167
    invoke-virtual {v7, v8, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 168
    .line 169
    .line 170
    aget-object v3, v6, v3

    .line 171
    .line 172
    const-string v4, "ImageWidth"

    .line 173
    .line 174
    invoke-virtual {v3, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 175
    .line 176
    .line 177
    if-eqz v1, :cond_2

    .line 178
    .line 179
    new-instance v1, Ljava/lang/StringBuilder;

    .line 180
    .line 181
    const-string v3, "Updated to length: "

    .line 182
    .line 183
    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 184
    .line 185
    .line 186
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 187
    .line 188
    .line 189
    const-string v2, ", width: "

    .line 190
    .line 191
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 192
    .line 193
    .line 194
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 195
    .line 196
    .line 197
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 198
    .line 199
    .line 200
    move-result-object p1

    .line 201
    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    .line 203
    .line 204
    :cond_2
    return-void

    .line 205
    :cond_3
    invoke-virtual {p1, v6}, LP/b;->a(I)V

    .line 206
    .line 207
    .line 208
    add-int/lit8 v4, v4, 0x1

    .line 209
    .line 210
    goto :goto_0

    .line 211
    :cond_4
    return-void
.end method

.method public final j(LP/f;)V
    .locals 3

    .line 1
    invoke-virtual {p0, p1}, LP/g;->o(LP/f;)V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    invoke-virtual {p0, p1, v0}, LP/g;->s(LP/f;I)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0, p1, v0}, LP/g;->w(LP/f;I)V

    .line 9
    .line 10
    .line 11
    const/4 v0, 0x5

    .line 12
    invoke-virtual {p0, p1, v0}, LP/g;->w(LP/f;I)V

    .line 13
    .line 14
    .line 15
    const/4 v0, 0x4

    .line 16
    invoke-virtual {p0, p1, v0}, LP/g;->w(LP/f;I)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {p0}, LP/g;->x()V

    .line 20
    .line 21
    .line 22
    iget p1, p0, LP/g;->c:I

    .line 23
    .line 24
    const/16 v0, 0x8

    .line 25
    .line 26
    if-ne p1, v0, :cond_0

    .line 27
    .line 28
    iget-object p1, p0, LP/g;->d:[Ljava/util/HashMap;

    .line 29
    .line 30
    const/4 v0, 0x1

    .line 31
    aget-object v1, p1, v0

    .line 32
    .line 33
    const-string v2, "MakerNote"

    .line 34
    .line 35
    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object v1

    .line 39
    check-cast v1, LP/c;

    .line 40
    .line 41
    if-eqz v1, :cond_0

    .line 42
    .line 43
    new-instance v2, LP/f;

    .line 44
    .line 45
    iget-object v1, v1, LP/c;->d:[B

    .line 46
    .line 47
    invoke-direct {v2, v1}, LP/f;-><init>([B)V

    .line 48
    .line 49
    .line 50
    iget-object v1, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 51
    .line 52
    iput-object v1, v2, LP/b;->i:Ljava/nio/ByteOrder;

    .line 53
    .line 54
    const/4 v1, 0x6

    .line 55
    invoke-virtual {v2, v1}, LP/b;->a(I)V

    .line 56
    .line 57
    .line 58
    const/16 v1, 0x9

    .line 59
    .line 60
    invoke-virtual {p0, v2, v1}, LP/g;->s(LP/f;I)V

    .line 61
    .line 62
    .line 63
    aget-object v1, p1, v1

    .line 64
    .line 65
    const-string v2, "ColorSpace"

    .line 66
    .line 67
    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    .line 69
    .line 70
    move-result-object v1

    .line 71
    check-cast v1, LP/c;

    .line 72
    .line 73
    if-eqz v1, :cond_0

    .line 74
    .line 75
    aget-object p1, p1, v0

    .line 76
    .line 77
    invoke-virtual {p1, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    :cond_0
    return-void
.end method

.method public final k(LP/f;)V
    .locals 5

    .line 1
    sget-boolean v0, LP/g;->l:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Ljava/lang/StringBuilder;

    .line 6
    .line 7
    const-string v1, "getRw2Attributes starting with: "

    .line 8
    .line 9
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    const-string v1, "ExifInterface"

    .line 20
    .line 21
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    .line 23
    .line 24
    :cond_0
    invoke-virtual {p0, p1}, LP/g;->j(LP/f;)V

    .line 25
    .line 26
    .line 27
    iget-object p1, p0, LP/g;->d:[Ljava/util/HashMap;

    .line 28
    .line 29
    const/4 v0, 0x0

    .line 30
    aget-object v1, p1, v0

    .line 31
    .line 32
    const-string v2, "JpgFromRaw"

    .line 33
    .line 34
    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v1

    .line 38
    check-cast v1, LP/c;

    .line 39
    .line 40
    if-eqz v1, :cond_1

    .line 41
    .line 42
    new-instance v2, LP/b;

    .line 43
    .line 44
    iget-object v3, v1, LP/c;->d:[B

    .line 45
    .line 46
    invoke-direct {v2, v3}, LP/b;-><init>([B)V

    .line 47
    .line 48
    .line 49
    iget-wide v3, v1, LP/c;->c:J

    .line 50
    .line 51
    long-to-int v1, v3

    .line 52
    const/4 v3, 0x5

    .line 53
    invoke-virtual {p0, v2, v1, v3}, LP/g;->e(LP/b;II)V

    .line 54
    .line 55
    .line 56
    :cond_1
    aget-object v0, p1, v0

    .line 57
    .line 58
    const-string v1, "ISO"

    .line 59
    .line 60
    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    .line 62
    .line 63
    move-result-object v0

    .line 64
    check-cast v0, LP/c;

    .line 65
    .line 66
    const/4 v1, 0x1

    .line 67
    aget-object v2, p1, v1

    .line 68
    .line 69
    const-string v3, "PhotographicSensitivity"

    .line 70
    .line 71
    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    move-result-object v2

    .line 75
    check-cast v2, LP/c;

    .line 76
    .line 77
    if-eqz v0, :cond_2

    .line 78
    .line 79
    if-nez v2, :cond_2

    .line 80
    .line 81
    aget-object p1, p1, v1

    .line 82
    .line 83
    invoke-virtual {p1, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    :cond_2
    return-void
.end method

.method public final l(LP/b;)V
    .locals 5

    .line 1
    sget-boolean v0, LP/g;->l:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Ljava/lang/StringBuilder;

    .line 6
    .line 7
    const-string v1, "getWebpAttributes starting with: "

    .line 8
    .line 9
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    const-string v1, "ExifInterface"

    .line 20
    .line 21
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    .line 23
    .line 24
    :cond_0
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    .line 25
    .line 26
    iput-object v0, p1, LP/b;->i:Ljava/nio/ByteOrder;

    .line 27
    .line 28
    sget-object v0, LP/g;->y:[B

    .line 29
    .line 30
    array-length v0, v0

    .line 31
    invoke-virtual {p1, v0}, LP/b;->a(I)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {p1}, LP/b;->readInt()I

    .line 35
    .line 36
    .line 37
    move-result v0

    .line 38
    add-int/lit8 v0, v0, 0x8

    .line 39
    .line 40
    sget-object v1, LP/g;->z:[B

    .line 41
    .line 42
    array-length v2, v1

    .line 43
    invoke-virtual {p1, v2}, LP/b;->a(I)V

    .line 44
    .line 45
    .line 46
    array-length v1, v1

    .line 47
    add-int/lit8 v1, v1, 0x8

    .line 48
    .line 49
    :goto_0
    const/4 v2, 0x4

    .line 50
    :try_start_0
    new-array v2, v2, [B

    .line 51
    .line 52
    invoke-virtual {p1, v2}, LP/b;->readFully([B)V

    .line 53
    .line 54
    .line 55
    invoke-virtual {p1}, LP/b;->readInt()I

    .line 56
    .line 57
    .line 58
    move-result v3

    .line 59
    add-int/lit8 v1, v1, 0x8

    .line 60
    .line 61
    sget-object v4, LP/g;->A:[B

    .line 62
    .line 63
    invoke-static {v4, v2}, Ljava/util/Arrays;->equals([B[B)Z

    .line 64
    .line 65
    .line 66
    move-result v2

    .line 67
    if-eqz v2, :cond_1

    .line 68
    .line 69
    new-array v0, v3, [B

    .line 70
    .line 71
    invoke-virtual {p1, v0}, LP/b;->readFully([B)V

    .line 72
    .line 73
    .line 74
    iput v1, p0, LP/g;->h:I

    .line 75
    .line 76
    const/4 p1, 0x0

    .line 77
    invoke-virtual {p0, v0, p1}, LP/g;->r([BI)V

    .line 78
    .line 79
    .line 80
    new-instance p1, LP/b;

    .line 81
    .line 82
    invoke-direct {p1, v0}, LP/b;-><init>([B)V

    .line 83
    .line 84
    .line 85
    invoke-virtual {p0, p1}, LP/g;->u(LP/b;)V

    .line 86
    .line 87
    .line 88
    goto :goto_1

    .line 89
    :cond_1
    rem-int/lit8 v2, v3, 0x2

    .line 90
    .line 91
    const/4 v4, 0x1

    .line 92
    if-ne v2, v4, :cond_2

    .line 93
    .line 94
    add-int/lit8 v3, v3, 0x1

    .line 95
    .line 96
    :cond_2
    add-int/2addr v1, v3

    .line 97
    if-ne v1, v0, :cond_3

    .line 98
    .line 99
    :goto_1
    return-void

    .line 100
    :cond_3
    if-gt v1, v0, :cond_4

    .line 101
    .line 102
    invoke-virtual {p1, v3}, LP/b;->a(I)V

    .line 103
    .line 104
    .line 105
    goto :goto_0

    .line 106
    :cond_4
    new-instance p1, Ljava/io/IOException;

    .line 107
    .line 108
    const-string v0, "Encountered WebP file with invalid chunk size"

    .line 109
    .line 110
    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 111
    .line 112
    .line 113
    throw p1
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    .line 114
    :catch_0
    new-instance p1, Ljava/io/IOException;

    .line 115
    .line 116
    const-string v0, "Encountered corrupt WebP file."

    .line 117
    .line 118
    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 119
    .line 120
    .line 121
    throw p1
.end method

.method public final m(LP/b;Ljava/util/HashMap;)V
    .locals 3

    .line 1
    const-string v0, "JPEGInterchangeFormat"

    .line 2
    .line 3
    invoke-virtual {p2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, LP/c;

    .line 8
    .line 9
    const-string v1, "JPEGInterchangeFormatLength"

    .line 10
    .line 11
    invoke-virtual {p2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p2

    .line 15
    check-cast p2, LP/c;

    .line 16
    .line 17
    if-eqz v0, :cond_2

    .line 18
    .line 19
    if-eqz p2, :cond_2

    .line 20
    .line 21
    iget-object v1, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 22
    .line 23
    invoke-virtual {v0, v1}, LP/c;->e(Ljava/nio/ByteOrder;)I

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    iget-object v1, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 28
    .line 29
    invoke-virtual {p2, v1}, LP/c;->e(Ljava/nio/ByteOrder;)I

    .line 30
    .line 31
    .line 32
    move-result p2

    .line 33
    iget v1, p0, LP/g;->c:I

    .line 34
    .line 35
    const/4 v2, 0x7

    .line 36
    if-ne v1, v2, :cond_0

    .line 37
    .line 38
    iget v1, p0, LP/g;->i:I

    .line 39
    .line 40
    add-int/2addr v0, v1

    .line 41
    :cond_0
    if-lez v0, :cond_1

    .line 42
    .line 43
    if-lez p2, :cond_1

    .line 44
    .line 45
    iget-object v1, p0, LP/g;->b:Landroid/content/res/AssetManager$AssetInputStream;

    .line 46
    .line 47
    if-nez v1, :cond_1

    .line 48
    .line 49
    iget-object v1, p0, LP/g;->a:Ljava/io/FileDescriptor;

    .line 50
    .line 51
    if-nez v1, :cond_1

    .line 52
    .line 53
    new-array v1, p2, [B

    .line 54
    .line 55
    invoke-virtual {p1, v0}, LP/b;->a(I)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {p1, v1}, LP/b;->readFully([B)V

    .line 59
    .line 60
    .line 61
    :cond_1
    sget-boolean p1, LP/g;->l:Z

    .line 62
    .line 63
    if-eqz p1, :cond_2

    .line 64
    .line 65
    new-instance p1, Ljava/lang/StringBuilder;

    .line 66
    .line 67
    const-string v1, "Setting thumbnail attributes with offset: "

    .line 68
    .line 69
    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 70
    .line 71
    .line 72
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 73
    .line 74
    .line 75
    const-string v0, ", length: "

    .line 76
    .line 77
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 78
    .line 79
    .line 80
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 81
    .line 82
    .line 83
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object p1

    .line 87
    const-string p2, "ExifInterface"

    .line 88
    .line 89
    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    .line 91
    .line 92
    :cond_2
    return-void
.end method

.method public final n(Ljava/util/HashMap;)Z
    .locals 2

    .line 1
    const-string v0, "ImageLength"

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, LP/c;

    .line 8
    .line 9
    const-string v1, "ImageWidth"

    .line 10
    .line 11
    invoke-virtual {p1, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    check-cast p1, LP/c;

    .line 16
    .line 17
    if-eqz v0, :cond_0

    .line 18
    .line 19
    if-eqz p1, :cond_0

    .line 20
    .line 21
    iget-object v1, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 22
    .line 23
    invoke-virtual {v0, v1}, LP/c;->e(Ljava/nio/ByteOrder;)I

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    iget-object v1, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 28
    .line 29
    invoke-virtual {p1, v1}, LP/c;->e(Ljava/nio/ByteOrder;)I

    .line 30
    .line 31
    .line 32
    move-result p1

    .line 33
    const/16 v1, 0x200

    .line 34
    .line 35
    if-gt v0, v1, :cond_0

    .line 36
    .line 37
    if-gt p1, v1, :cond_0

    .line 38
    .line 39
    const/4 p1, 0x1

    .line 40
    return p1

    .line 41
    :cond_0
    const/4 p1, 0x0

    .line 42
    return p1
.end method

.method public final o(LP/f;)V
    .locals 3

    .line 1
    invoke-static {p1}, LP/g;->q(LP/b;)Ljava/nio/ByteOrder;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iput-object v0, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 6
    .line 7
    iput-object v0, p1, LP/b;->i:Ljava/nio/ByteOrder;

    .line 8
    .line 9
    invoke-virtual {p1}, LP/b;->readUnsignedShort()I

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    iget v1, p0, LP/g;->c:I

    .line 14
    .line 15
    const/4 v2, 0x7

    .line 16
    if-eq v1, v2, :cond_1

    .line 17
    .line 18
    const/16 v2, 0xa

    .line 19
    .line 20
    if-eq v1, v2, :cond_1

    .line 21
    .line 22
    const/16 v1, 0x2a

    .line 23
    .line 24
    if-ne v0, v1, :cond_0

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_0
    new-instance p1, Ljava/io/IOException;

    .line 28
    .line 29
    new-instance v1, Ljava/lang/StringBuilder;

    .line 30
    .line 31
    const-string v2, "Invalid start code: "

    .line 32
    .line 33
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    throw p1

    .line 51
    :cond_1
    :goto_0
    invoke-virtual {p1}, LP/b;->readInt()I

    .line 52
    .line 53
    .line 54
    move-result v0

    .line 55
    const/16 v1, 0x8

    .line 56
    .line 57
    if-lt v0, v1, :cond_3

    .line 58
    .line 59
    add-int/lit8 v0, v0, -0x8

    .line 60
    .line 61
    if-lez v0, :cond_2

    .line 62
    .line 63
    invoke-virtual {p1, v0}, LP/b;->a(I)V

    .line 64
    .line 65
    .line 66
    :cond_2
    return-void

    .line 67
    :cond_3
    new-instance p1, Ljava/io/IOException;

    .line 68
    .line 69
    const-string v1, "Invalid first Ifd offset: "

    .line 70
    .line 71
    invoke-static {v0, v1}, LE/h;->k(ILjava/lang/String;)Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object v0

    .line 75
    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 76
    .line 77
    .line 78
    throw p1
.end method

.method public final p()V
    .locals 7

    .line 1
    const/4 v0, 0x0

    .line 2
    :goto_0
    iget-object v1, p0, LP/g;->d:[Ljava/util/HashMap;

    .line 3
    .line 4
    array-length v2, v1

    .line 5
    if-ge v0, v2, :cond_1

    .line 6
    .line 7
    new-instance v2, Ljava/lang/StringBuilder;

    .line 8
    .line 9
    const-string v3, "The size of tag group["

    .line 10
    .line 11
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 15
    .line 16
    .line 17
    const-string v3, "]: "

    .line 18
    .line 19
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    .line 21
    .line 22
    aget-object v3, v1, v0

    .line 23
    .line 24
    invoke-virtual {v3}, Ljava/util/HashMap;->size()I

    .line 25
    .line 26
    .line 27
    move-result v3

    .line 28
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 29
    .line 30
    .line 31
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v2

    .line 35
    const-string v3, "ExifInterface"

    .line 36
    .line 37
    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 38
    .line 39
    .line 40
    aget-object v1, v1, v0

    .line 41
    .line 42
    invoke-virtual {v1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    .line 43
    .line 44
    .line 45
    move-result-object v1

    .line 46
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 47
    .line 48
    .line 49
    move-result-object v1

    .line 50
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 51
    .line 52
    .line 53
    move-result v2

    .line 54
    if-eqz v2, :cond_0

    .line 55
    .line 56
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    move-result-object v2

    .line 60
    check-cast v2, Ljava/util/Map$Entry;

    .line 61
    .line 62
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    move-result-object v4

    .line 66
    check-cast v4, LP/c;

    .line 67
    .line 68
    new-instance v5, Ljava/lang/StringBuilder;

    .line 69
    .line 70
    const-string v6, "tagName: "

    .line 71
    .line 72
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object v2

    .line 79
    check-cast v2, Ljava/lang/String;

    .line 80
    .line 81
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    .line 83
    .line 84
    const-string v2, ", tagType: "

    .line 85
    .line 86
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    .line 88
    .line 89
    invoke-virtual {v4}, LP/c;->toString()Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object v2

    .line 93
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    .line 95
    .line 96
    const-string v2, ", tagValue: \'"

    .line 97
    .line 98
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 99
    .line 100
    .line 101
    iget-object v2, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 102
    .line 103
    invoke-virtual {v4, v2}, LP/c;->f(Ljava/nio/ByteOrder;)Ljava/lang/String;

    .line 104
    .line 105
    .line 106
    move-result-object v2

    .line 107
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 108
    .line 109
    .line 110
    const-string v2, "\'"

    .line 111
    .line 112
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 113
    .line 114
    .line 115
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 116
    .line 117
    .line 118
    move-result-object v2

    .line 119
    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    .line 121
    .line 122
    goto :goto_1

    .line 123
    :cond_0
    add-int/lit8 v0, v0, 0x1

    .line 124
    .line 125
    goto :goto_0

    .line 126
    :cond_1
    return-void
.end method

.method public final r([BI)V
    .locals 1

    .line 1
    new-instance v0, LP/f;

    .line 2
    .line 3
    invoke-direct {v0, p1}, LP/f;-><init>([B)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, v0}, LP/g;->o(LP/f;)V

    .line 7
    .line 8
    .line 9
    invoke-virtual {p0, v0, p2}, LP/g;->s(LP/f;I)V

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method public final s(LP/f;I)V
    .locals 28

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move/from16 v2, p2

    .line 6
    .line 7
    iget v9, v1, LP/b;->h:I

    .line 8
    .line 9
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 10
    .line 11
    .line 12
    move-result-object v9

    .line 13
    iget-object v10, v0, LP/g;->e:Ljava/util/HashSet;

    .line 14
    .line 15
    invoke-virtual {v10, v9}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    invoke-virtual/range {p1 .. p1}, LP/b;->readShort()S

    .line 19
    .line 20
    .line 21
    move-result v9

    .line 22
    sget-boolean v11, LP/g;->l:Z

    .line 23
    .line 24
    const-string v12, "ExifInterface"

    .line 25
    .line 26
    if-eqz v11, :cond_0

    .line 27
    .line 28
    new-instance v13, Ljava/lang/StringBuilder;

    .line 29
    .line 30
    const-string v14, "numberOfDirectoryEntry: "

    .line 31
    .line 32
    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v13

    .line 42
    invoke-static {v12, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 43
    .line 44
    .line 45
    :cond_0
    if-gtz v9, :cond_1

    .line 46
    .line 47
    return-void

    .line 48
    :cond_1
    const/4 v13, 0x0

    .line 49
    :goto_0
    iget-object v14, v0, LP/g;->d:[Ljava/util/HashMap;

    .line 50
    .line 51
    if-ge v13, v9, :cond_2d

    .line 52
    .line 53
    invoke-virtual/range {p1 .. p1}, LP/b;->readUnsignedShort()I

    .line 54
    .line 55
    .line 56
    move-result v15

    .line 57
    invoke-virtual/range {p1 .. p1}, LP/b;->readUnsignedShort()I

    .line 58
    .line 59
    .line 60
    move-result v6

    .line 61
    invoke-virtual/range {p1 .. p1}, LP/b;->readInt()I

    .line 62
    .line 63
    .line 64
    move-result v3

    .line 65
    iget v4, v1, LP/b;->h:I

    .line 66
    .line 67
    move/from16 v22, v9

    .line 68
    .line 69
    int-to-long v8, v4

    .line 70
    const-wide/16 v16, 0x4

    .line 71
    .line 72
    add-long v8, v8, v16

    .line 73
    .line 74
    sget-object v4, LP/g;->H:[Ljava/util/HashMap;

    .line 75
    .line 76
    aget-object v4, v4, v2

    .line 77
    .line 78
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 79
    .line 80
    .line 81
    move-result-object v7

    .line 82
    invoke-virtual {v4, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    .line 84
    .line 85
    move-result-object v4

    .line 86
    check-cast v4, LP/d;

    .line 87
    .line 88
    if-eqz v11, :cond_3

    .line 89
    .line 90
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 91
    .line 92
    .line 93
    move-result-object v7

    .line 94
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 95
    .line 96
    .line 97
    move-result-object v18

    .line 98
    if-eqz v4, :cond_2

    .line 99
    .line 100
    iget-object v5, v4, LP/d;->b:Ljava/lang/String;

    .line 101
    .line 102
    goto :goto_1

    .line 103
    :cond_2
    const/4 v5, 0x0

    .line 104
    :goto_1
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 105
    .line 106
    .line 107
    move-result-object v19

    .line 108
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 109
    .line 110
    .line 111
    move-result-object v20

    .line 112
    move-object/from16 v24, v10

    .line 113
    .line 114
    move/from16 v23, v13

    .line 115
    .line 116
    const/4 v13, 0x5

    .line 117
    new-array v10, v13, [Ljava/lang/Object;

    .line 118
    .line 119
    const/4 v13, 0x0

    .line 120
    aput-object v7, v10, v13

    .line 121
    .line 122
    const/4 v7, 0x1

    .line 123
    aput-object v18, v10, v7

    .line 124
    .line 125
    const/4 v7, 0x2

    .line 126
    aput-object v5, v10, v7

    .line 127
    .line 128
    const/4 v5, 0x3

    .line 129
    aput-object v19, v10, v5

    .line 130
    .line 131
    const/4 v5, 0x4

    .line 132
    aput-object v20, v10, v5

    .line 133
    .line 134
    const-string v5, "ifdType: %d, tagNumber: %d, tagName: %s, dataFormat: %d, numberOfComponents: %d"

    .line 135
    .line 136
    invoke-static {v5, v10}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 137
    .line 138
    .line 139
    move-result-object v5

    .line 140
    invoke-static {v12, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 141
    .line 142
    .line 143
    goto :goto_2

    .line 144
    :cond_3
    move-object/from16 v24, v10

    .line 145
    .line 146
    move/from16 v23, v13

    .line 147
    .line 148
    :goto_2
    const/4 v10, 0x7

    .line 149
    if-nez v4, :cond_5

    .line 150
    .line 151
    if-eqz v11, :cond_4

    .line 152
    .line 153
    new-instance v13, Ljava/lang/StringBuilder;

    .line 154
    .line 155
    const-string v7, "Skip the tag entry since tag number is not defined: "

    .line 156
    .line 157
    invoke-direct {v13, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 158
    .line 159
    .line 160
    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 161
    .line 162
    .line 163
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 164
    .line 165
    .line 166
    move-result-object v7

    .line 167
    invoke-static {v12, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    .line 169
    .line 170
    :cond_4
    :goto_3
    move-object v5, v14

    .line 171
    goto/16 :goto_b

    .line 172
    .line 173
    :cond_5
    if-lez v6, :cond_6

    .line 174
    .line 175
    sget-object v7, LP/g;->C:[I

    .line 176
    .line 177
    array-length v13, v7

    .line 178
    if-lt v6, v13, :cond_7

    .line 179
    .line 180
    :cond_6
    move-object v5, v14

    .line 181
    goto/16 :goto_a

    .line 182
    .line 183
    :cond_7
    iget v13, v4, LP/d;->c:I

    .line 184
    .line 185
    if-eq v13, v10, :cond_c

    .line 186
    .line 187
    if-ne v6, v10, :cond_8

    .line 188
    .line 189
    goto :goto_5

    .line 190
    :cond_8
    if-eq v13, v6, :cond_c

    .line 191
    .line 192
    iget v10, v4, LP/d;->d:I

    .line 193
    .line 194
    if-ne v10, v6, :cond_9

    .line 195
    .line 196
    goto :goto_5

    .line 197
    :cond_9
    const/4 v5, 0x4

    .line 198
    if-eq v13, v5, :cond_a

    .line 199
    .line 200
    if-ne v10, v5, :cond_b

    .line 201
    .line 202
    :cond_a
    const/4 v5, 0x3

    .line 203
    goto :goto_4

    .line 204
    :cond_b
    const/16 v5, 0x9

    .line 205
    .line 206
    goto :goto_6

    .line 207
    :goto_4
    if-ne v6, v5, :cond_b

    .line 208
    .line 209
    :cond_c
    :goto_5
    const/4 v5, 0x7

    .line 210
    goto :goto_7

    .line 211
    :goto_6
    if-eq v13, v5, :cond_d

    .line 212
    .line 213
    if-ne v10, v5, :cond_e

    .line 214
    .line 215
    :cond_d
    const/16 v5, 0x8

    .line 216
    .line 217
    if-ne v6, v5, :cond_e

    .line 218
    .line 219
    goto :goto_5

    .line 220
    :cond_e
    const/16 v5, 0xc

    .line 221
    .line 222
    if-eq v13, v5, :cond_f

    .line 223
    .line 224
    if-ne v10, v5, :cond_10

    .line 225
    .line 226
    :cond_f
    const/16 v5, 0xb

    .line 227
    .line 228
    if-ne v6, v5, :cond_10

    .line 229
    .line 230
    goto :goto_5

    .line 231
    :cond_10
    if-eqz v11, :cond_4

    .line 232
    .line 233
    new-instance v5, Ljava/lang/StringBuilder;

    .line 234
    .line 235
    const-string v7, "Skip the tag entry since data format ("

    .line 236
    .line 237
    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 238
    .line 239
    .line 240
    sget-object v7, LP/g;->B:[Ljava/lang/String;

    .line 241
    .line 242
    aget-object v7, v7, v6

    .line 243
    .line 244
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 245
    .line 246
    .line 247
    const-string v7, ") is unexpected for tag: "

    .line 248
    .line 249
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 250
    .line 251
    .line 252
    iget-object v7, v4, LP/d;->b:Ljava/lang/String;

    .line 253
    .line 254
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 255
    .line 256
    .line 257
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 258
    .line 259
    .line 260
    move-result-object v5

    .line 261
    invoke-static {v12, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 262
    .line 263
    .line 264
    goto :goto_3

    .line 265
    :goto_7
    if-ne v6, v5, :cond_11

    .line 266
    .line 267
    move v6, v13

    .line 268
    :cond_11
    move-object v5, v14

    .line 269
    int-to-long v13, v3

    .line 270
    aget v7, v7, v6

    .line 271
    .line 272
    move v10, v6

    .line 273
    int-to-long v6, v7

    .line 274
    mul-long v6, v6, v13

    .line 275
    .line 276
    const-wide/16 v13, 0x0

    .line 277
    .line 278
    cmp-long v20, v6, v13

    .line 279
    .line 280
    if-ltz v20, :cond_13

    .line 281
    .line 282
    const-wide/32 v13, 0x7fffffff

    .line 283
    .line 284
    .line 285
    cmp-long v20, v6, v13

    .line 286
    .line 287
    if-lez v20, :cond_12

    .line 288
    .line 289
    goto :goto_8

    .line 290
    :cond_12
    const/4 v13, 0x1

    .line 291
    goto :goto_c

    .line 292
    :cond_13
    :goto_8
    if-eqz v11, :cond_14

    .line 293
    .line 294
    new-instance v13, Ljava/lang/StringBuilder;

    .line 295
    .line 296
    const-string v14, "Skip the tag entry since the number of components is invalid: "

    .line 297
    .line 298
    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 299
    .line 300
    .line 301
    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 302
    .line 303
    .line 304
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 305
    .line 306
    .line 307
    move-result-object v13

    .line 308
    invoke-static {v12, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 309
    .line 310
    .line 311
    :cond_14
    :goto_9
    const/4 v13, 0x0

    .line 312
    goto :goto_c

    .line 313
    :goto_a
    if-eqz v11, :cond_15

    .line 314
    .line 315
    new-instance v7, Ljava/lang/StringBuilder;

    .line 316
    .line 317
    const-string v10, "Skip the tag entry since data format is invalid: "

    .line 318
    .line 319
    invoke-direct {v7, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 320
    .line 321
    .line 322
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 323
    .line 324
    .line 325
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 326
    .line 327
    .line 328
    move-result-object v7

    .line 329
    invoke-static {v12, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 330
    .line 331
    .line 332
    :cond_15
    :goto_b
    move v10, v6

    .line 333
    const-wide/16 v6, 0x0

    .line 334
    .line 335
    goto :goto_9

    .line 336
    :goto_c
    if-nez v13, :cond_16

    .line 337
    .line 338
    invoke-virtual {v1, v8, v9}, LP/f;->c(J)V

    .line 339
    .line 340
    .line 341
    move-object/from16 v14, v24

    .line 342
    .line 343
    :goto_d
    const/4 v2, 0x1

    .line 344
    const/4 v6, 0x3

    .line 345
    goto/16 :goto_17

    .line 346
    .line 347
    :cond_16
    const-string v13, "Compression"

    .line 348
    .line 349
    cmp-long v14, v6, v16

    .line 350
    .line 351
    if-lez v14, :cond_1a

    .line 352
    .line 353
    invoke-virtual/range {p1 .. p1}, LP/b;->readInt()I

    .line 354
    .line 355
    .line 356
    move-result v14

    .line 357
    move-wide/from16 v25, v8

    .line 358
    .line 359
    if-eqz v11, :cond_17

    .line 360
    .line 361
    new-instance v8, Ljava/lang/StringBuilder;

    .line 362
    .line 363
    const-string v9, "seek to data offset: "

    .line 364
    .line 365
    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 366
    .line 367
    .line 368
    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 369
    .line 370
    .line 371
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 372
    .line 373
    .line 374
    move-result-object v8

    .line 375
    invoke-static {v12, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 376
    .line 377
    .line 378
    :cond_17
    iget v8, v0, LP/g;->c:I

    .line 379
    .line 380
    const/4 v9, 0x7

    .line 381
    if-ne v8, v9, :cond_18

    .line 382
    .line 383
    iget-object v8, v4, LP/d;->b:Ljava/lang/String;

    .line 384
    .line 385
    const-string v9, "MakerNote"

    .line 386
    .line 387
    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 388
    .line 389
    .line 390
    move-result v8

    .line 391
    if-eqz v8, :cond_19

    .line 392
    .line 393
    iput v14, v0, LP/g;->i:I

    .line 394
    .line 395
    :cond_18
    move/from16 v21, v3

    .line 396
    .line 397
    move-object/from16 v27, v4

    .line 398
    .line 399
    goto :goto_e

    .line 400
    :cond_19
    const/4 v8, 0x6

    .line 401
    if-ne v2, v8, :cond_18

    .line 402
    .line 403
    iget-object v9, v4, LP/d;->b:Ljava/lang/String;

    .line 404
    .line 405
    const-string v8, "ThumbnailImage"

    .line 406
    .line 407
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 408
    .line 409
    .line 410
    move-result v8

    .line 411
    if-eqz v8, :cond_18

    .line 412
    .line 413
    iput v14, v0, LP/g;->j:I

    .line 414
    .line 415
    iput v3, v0, LP/g;->k:I

    .line 416
    .line 417
    iget-object v8, v0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 418
    .line 419
    const/4 v9, 0x6

    .line 420
    invoke-static {v9, v8}, LP/c;->c(ILjava/nio/ByteOrder;)LP/c;

    .line 421
    .line 422
    .line 423
    move-result-object v8

    .line 424
    iget v9, v0, LP/g;->j:I

    .line 425
    .line 426
    move/from16 v21, v3

    .line 427
    .line 428
    int-to-long v2, v9

    .line 429
    iget-object v9, v0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 430
    .line 431
    invoke-static {v2, v3, v9}, LP/c;->a(JLjava/nio/ByteOrder;)LP/c;

    .line 432
    .line 433
    .line 434
    move-result-object v2

    .line 435
    iget v3, v0, LP/g;->k:I

    .line 436
    .line 437
    move-object v9, v4

    .line 438
    int-to-long v3, v3

    .line 439
    move-object/from16 v27, v9

    .line 440
    .line 441
    iget-object v9, v0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 442
    .line 443
    invoke-static {v3, v4, v9}, LP/c;->a(JLjava/nio/ByteOrder;)LP/c;

    .line 444
    .line 445
    .line 446
    move-result-object v3

    .line 447
    const/4 v4, 0x4

    .line 448
    aget-object v9, v5, v4

    .line 449
    .line 450
    invoke-virtual {v9, v13, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 451
    .line 452
    .line 453
    aget-object v8, v5, v4

    .line 454
    .line 455
    const-string v9, "JPEGInterchangeFormat"

    .line 456
    .line 457
    invoke-virtual {v8, v9, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 458
    .line 459
    .line 460
    aget-object v2, v5, v4

    .line 461
    .line 462
    const-string v4, "JPEGInterchangeFormatLength"

    .line 463
    .line 464
    invoke-virtual {v2, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 465
    .line 466
    .line 467
    :goto_e
    int-to-long v2, v14

    .line 468
    invoke-virtual {v1, v2, v3}, LP/f;->c(J)V

    .line 469
    .line 470
    .line 471
    goto :goto_f

    .line 472
    :cond_1a
    move/from16 v21, v3

    .line 473
    .line 474
    move-object/from16 v27, v4

    .line 475
    .line 476
    move-wide/from16 v25, v8

    .line 477
    .line 478
    :goto_f
    sget-object v2, LP/g;->K:Ljava/util/HashMap;

    .line 479
    .line 480
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 481
    .line 482
    .line 483
    move-result-object v3

    .line 484
    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 485
    .line 486
    .line 487
    move-result-object v2

    .line 488
    check-cast v2, Ljava/lang/Integer;

    .line 489
    .line 490
    if-eqz v11, :cond_1b

    .line 491
    .line 492
    new-instance v3, Ljava/lang/StringBuilder;

    .line 493
    .line 494
    const-string v4, "nextIfdType: "

    .line 495
    .line 496
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 497
    .line 498
    .line 499
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 500
    .line 501
    .line 502
    const-string v4, " byteCount: "

    .line 503
    .line 504
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 505
    .line 506
    .line 507
    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 508
    .line 509
    .line 510
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 511
    .line 512
    .line 513
    move-result-object v3

    .line 514
    invoke-static {v12, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 515
    .line 516
    .line 517
    :cond_1b
    if-eqz v2, :cond_26

    .line 518
    .line 519
    const/4 v3, 0x3

    .line 520
    if-eq v10, v3, :cond_1f

    .line 521
    .line 522
    const/4 v3, 0x4

    .line 523
    if-eq v10, v3, :cond_1e

    .line 524
    .line 525
    const/16 v3, 0x8

    .line 526
    .line 527
    if-eq v10, v3, :cond_1d

    .line 528
    .line 529
    const/16 v3, 0x9

    .line 530
    .line 531
    if-eq v10, v3, :cond_1c

    .line 532
    .line 533
    const/16 v3, 0xd

    .line 534
    .line 535
    if-eq v10, v3, :cond_1c

    .line 536
    .line 537
    const-wide/16 v3, -0x1

    .line 538
    .line 539
    goto :goto_11

    .line 540
    :cond_1c
    invoke-virtual/range {p1 .. p1}, LP/b;->readInt()I

    .line 541
    .line 542
    .line 543
    move-result v3

    .line 544
    :goto_10
    int-to-long v3, v3

    .line 545
    goto :goto_11

    .line 546
    :cond_1d
    invoke-virtual/range {p1 .. p1}, LP/b;->readShort()S

    .line 547
    .line 548
    .line 549
    move-result v3

    .line 550
    goto :goto_10

    .line 551
    :cond_1e
    invoke-virtual/range {p1 .. p1}, LP/b;->readInt()I

    .line 552
    .line 553
    .line 554
    move-result v3

    .line 555
    int-to-long v3, v3

    .line 556
    const-wide v5, 0xffffffffL

    .line 557
    .line 558
    .line 559
    .line 560
    .line 561
    and-long/2addr v3, v5

    .line 562
    goto :goto_11

    .line 563
    :cond_1f
    invoke-virtual/range {p1 .. p1}, LP/b;->readUnsignedShort()I

    .line 564
    .line 565
    .line 566
    move-result v3

    .line 567
    goto :goto_10

    .line 568
    :goto_11
    if-eqz v11, :cond_20

    .line 569
    .line 570
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 571
    .line 572
    .line 573
    move-result-object v5

    .line 574
    move-object/from16 v8, v27

    .line 575
    .line 576
    iget-object v6, v8, LP/d;->b:Ljava/lang/String;

    .line 577
    .line 578
    const/4 v9, 0x2

    .line 579
    new-array v7, v9, [Ljava/lang/Object;

    .line 580
    .line 581
    const/4 v8, 0x0

    .line 582
    aput-object v5, v7, v8

    .line 583
    .line 584
    const/4 v5, 0x1

    .line 585
    aput-object v6, v7, v5

    .line 586
    .line 587
    const-string v5, "Offset: %d, tagName: %s"

    .line 588
    .line 589
    invoke-static {v5, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 590
    .line 591
    .line 592
    move-result-object v5

    .line 593
    invoke-static {v12, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 594
    .line 595
    .line 596
    goto :goto_12

    .line 597
    :cond_20
    const/4 v9, 0x2

    .line 598
    :goto_12
    iget v5, v1, LP/b;->k:I

    .line 599
    .line 600
    const-string v6, ")"

    .line 601
    .line 602
    const/4 v7, -0x1

    .line 603
    const-wide/16 v13, 0x0

    .line 604
    .line 605
    cmp-long v8, v3, v13

    .line 606
    .line 607
    if-lez v8, :cond_21

    .line 608
    .line 609
    if-eq v5, v7, :cond_22

    .line 610
    .line 611
    int-to-long v13, v5

    .line 612
    cmp-long v8, v3, v13

    .line 613
    .line 614
    if-gez v8, :cond_21

    .line 615
    .line 616
    goto :goto_13

    .line 617
    :cond_21
    move-object/from16 v14, v24

    .line 618
    .line 619
    goto :goto_15

    .line 620
    :cond_22
    :goto_13
    long-to-int v5, v3

    .line 621
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 622
    .line 623
    .line 624
    move-result-object v5

    .line 625
    move-object/from16 v14, v24

    .line 626
    .line 627
    invoke-virtual {v14, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 628
    .line 629
    .line 630
    move-result v5

    .line 631
    if-nez v5, :cond_24

    .line 632
    .line 633
    invoke-virtual {v1, v3, v4}, LP/f;->c(J)V

    .line 634
    .line 635
    .line 636
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 637
    .line 638
    .line 639
    move-result v2

    .line 640
    invoke-virtual {v0, v1, v2}, LP/g;->s(LP/f;I)V

    .line 641
    .line 642
    .line 643
    :cond_23
    :goto_14
    move-wide/from16 v2, v25

    .line 644
    .line 645
    goto :goto_16

    .line 646
    :cond_24
    if-eqz v11, :cond_23

    .line 647
    .line 648
    new-instance v5, Ljava/lang/StringBuilder;

    .line 649
    .line 650
    const-string v7, "Skip jump into the IFD since it has already been read: IfdType "

    .line 651
    .line 652
    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 653
    .line 654
    .line 655
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 656
    .line 657
    .line 658
    const-string v2, " (at "

    .line 659
    .line 660
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 661
    .line 662
    .line 663
    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 664
    .line 665
    .line 666
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 667
    .line 668
    .line 669
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 670
    .line 671
    .line 672
    move-result-object v2

    .line 673
    invoke-static {v12, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 674
    .line 675
    .line 676
    goto :goto_14

    .line 677
    :goto_15
    if-eqz v11, :cond_23

    .line 678
    .line 679
    const-string v2, "Skip jump into the IFD since its offset is invalid: "

    .line 680
    .line 681
    invoke-static {v2, v3, v4}, LE/h;->m(Ljava/lang/String;J)Ljava/lang/String;

    .line 682
    .line 683
    .line 684
    move-result-object v2

    .line 685
    if-eq v5, v7, :cond_25

    .line 686
    .line 687
    new-instance v3, Ljava/lang/StringBuilder;

    .line 688
    .line 689
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 690
    .line 691
    .line 692
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 693
    .line 694
    .line 695
    const-string v2, " (total length: "

    .line 696
    .line 697
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 698
    .line 699
    .line 700
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 701
    .line 702
    .line 703
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 704
    .line 705
    .line 706
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 707
    .line 708
    .line 709
    move-result-object v2

    .line 710
    :cond_25
    invoke-static {v12, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 711
    .line 712
    .line 713
    goto :goto_14

    .line 714
    :goto_16
    invoke-virtual {v1, v2, v3}, LP/f;->c(J)V

    .line 715
    .line 716
    .line 717
    goto/16 :goto_d

    .line 718
    .line 719
    :cond_26
    move-object/from16 v14, v24

    .line 720
    .line 721
    move-wide/from16 v2, v25

    .line 722
    .line 723
    move-object/from16 v8, v27

    .line 724
    .line 725
    const/4 v9, 0x2

    .line 726
    iget v4, v1, LP/b;->h:I

    .line 727
    .line 728
    iget v15, v0, LP/g;->h:I

    .line 729
    .line 730
    add-int/2addr v4, v15

    .line 731
    long-to-int v7, v6

    .line 732
    new-array v6, v7, [B

    .line 733
    .line 734
    invoke-virtual {v1, v6}, LP/b;->readFully([B)V

    .line 735
    .line 736
    .line 737
    new-instance v7, LP/c;

    .line 738
    .line 739
    move v15, v10

    .line 740
    int-to-long v9, v4

    .line 741
    move-object/from16 v16, v7

    .line 742
    .line 743
    move-wide/from16 v17, v9

    .line 744
    .line 745
    move-object/from16 v19, v6

    .line 746
    .line 747
    move/from16 v20, v15

    .line 748
    .line 749
    invoke-direct/range {v16 .. v21}, LP/c;-><init>(J[BII)V

    .line 750
    .line 751
    .line 752
    aget-object v4, v5, p2

    .line 753
    .line 754
    iget-object v5, v8, LP/d;->b:Ljava/lang/String;

    .line 755
    .line 756
    invoke-virtual {v4, v5, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 757
    .line 758
    .line 759
    iget-object v4, v8, LP/d;->b:Ljava/lang/String;

    .line 760
    .line 761
    const-string v5, "DNGVersion"

    .line 762
    .line 763
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 764
    .line 765
    .line 766
    move-result v5

    .line 767
    const/4 v6, 0x3

    .line 768
    if-eqz v5, :cond_27

    .line 769
    .line 770
    iput v6, v0, LP/g;->c:I

    .line 771
    .line 772
    :cond_27
    const-string v5, "Make"

    .line 773
    .line 774
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 775
    .line 776
    .line 777
    move-result v5

    .line 778
    if-nez v5, :cond_28

    .line 779
    .line 780
    const-string v5, "Model"

    .line 781
    .line 782
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 783
    .line 784
    .line 785
    move-result v5

    .line 786
    if-eqz v5, :cond_29

    .line 787
    .line 788
    :cond_28
    iget-object v5, v0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 789
    .line 790
    invoke-virtual {v7, v5}, LP/c;->f(Ljava/nio/ByteOrder;)Ljava/lang/String;

    .line 791
    .line 792
    .line 793
    move-result-object v5

    .line 794
    const-string v8, "PENTAX"

    .line 795
    .line 796
    invoke-virtual {v5, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 797
    .line 798
    .line 799
    move-result v5

    .line 800
    if-nez v5, :cond_2a

    .line 801
    .line 802
    :cond_29
    invoke-virtual {v13, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 803
    .line 804
    .line 805
    move-result v4

    .line 806
    if-eqz v4, :cond_2b

    .line 807
    .line 808
    iget-object v4, v0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 809
    .line 810
    invoke-virtual {v7, v4}, LP/c;->e(Ljava/nio/ByteOrder;)I

    .line 811
    .line 812
    .line 813
    move-result v4

    .line 814
    const v5, 0xffff

    .line 815
    .line 816
    .line 817
    if-ne v4, v5, :cond_2b

    .line 818
    .line 819
    :cond_2a
    const/16 v4, 0x8

    .line 820
    .line 821
    iput v4, v0, LP/g;->c:I

    .line 822
    .line 823
    :cond_2b
    iget v4, v1, LP/b;->h:I

    .line 824
    .line 825
    int-to-long v4, v4

    .line 826
    cmp-long v7, v4, v2

    .line 827
    .line 828
    if-eqz v7, :cond_2c

    .line 829
    .line 830
    invoke-virtual {v1, v2, v3}, LP/f;->c(J)V

    .line 831
    .line 832
    .line 833
    :cond_2c
    const/4 v2, 0x1

    .line 834
    :goto_17
    add-int/lit8 v13, v23, 0x1

    .line 835
    .line 836
    int-to-short v13, v13

    .line 837
    move/from16 v2, p2

    .line 838
    .line 839
    move-object v10, v14

    .line 840
    move/from16 v9, v22

    .line 841
    .line 842
    goto/16 :goto_0

    .line 843
    .line 844
    :cond_2d
    move-object v5, v14

    .line 845
    const/4 v2, 0x1

    .line 846
    move-object v14, v10

    .line 847
    invoke-virtual/range {p1 .. p1}, LP/b;->readInt()I

    .line 848
    .line 849
    .line 850
    move-result v3

    .line 851
    if-eqz v11, :cond_2e

    .line 852
    .line 853
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 854
    .line 855
    .line 856
    move-result-object v4

    .line 857
    new-array v2, v2, [Ljava/lang/Object;

    .line 858
    .line 859
    const/4 v6, 0x0

    .line 860
    aput-object v4, v2, v6

    .line 861
    .line 862
    const-string v4, "nextIfdOffset: %d"

    .line 863
    .line 864
    invoke-static {v4, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 865
    .line 866
    .line 867
    move-result-object v2

    .line 868
    invoke-static {v12, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 869
    .line 870
    .line 871
    :cond_2e
    int-to-long v6, v3

    .line 872
    const-wide/16 v8, 0x0

    .line 873
    .line 874
    cmp-long v2, v6, v8

    .line 875
    .line 876
    if-lez v2, :cond_31

    .line 877
    .line 878
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 879
    .line 880
    .line 881
    move-result-object v2

    .line 882
    invoke-virtual {v14, v2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 883
    .line 884
    .line 885
    move-result v2

    .line 886
    if-nez v2, :cond_30

    .line 887
    .line 888
    invoke-virtual {v1, v6, v7}, LP/f;->c(J)V

    .line 889
    .line 890
    .line 891
    const/4 v2, 0x4

    .line 892
    aget-object v3, v5, v2

    .line 893
    .line 894
    invoke-virtual {v3}, Ljava/util/HashMap;->isEmpty()Z

    .line 895
    .line 896
    .line 897
    move-result v3

    .line 898
    if-eqz v3, :cond_2f

    .line 899
    .line 900
    invoke-virtual {v0, v1, v2}, LP/g;->s(LP/f;I)V

    .line 901
    .line 902
    .line 903
    goto :goto_18

    .line 904
    :cond_2f
    const/4 v2, 0x5

    .line 905
    aget-object v3, v5, v2

    .line 906
    .line 907
    invoke-virtual {v3}, Ljava/util/HashMap;->isEmpty()Z

    .line 908
    .line 909
    .line 910
    move-result v3

    .line 911
    if-eqz v3, :cond_32

    .line 912
    .line 913
    invoke-virtual {v0, v1, v2}, LP/g;->s(LP/f;I)V

    .line 914
    .line 915
    .line 916
    goto :goto_18

    .line 917
    :cond_30
    if-eqz v11, :cond_32

    .line 918
    .line 919
    new-instance v1, Ljava/lang/StringBuilder;

    .line 920
    .line 921
    const-string v2, "Stop reading file since re-reading an IFD may cause an infinite loop: "

    .line 922
    .line 923
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 924
    .line 925
    .line 926
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 927
    .line 928
    .line 929
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 930
    .line 931
    .line 932
    move-result-object v1

    .line 933
    invoke-static {v12, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 934
    .line 935
    .line 936
    goto :goto_18

    .line 937
    :cond_31
    if-eqz v11, :cond_32

    .line 938
    .line 939
    new-instance v1, Ljava/lang/StringBuilder;

    .line 940
    .line 941
    const-string v2, "Stop reading file since a wrong offset may cause an infinite loop: "

    .line 942
    .line 943
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 944
    .line 945
    .line 946
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 947
    .line 948
    .line 949
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 950
    .line 951
    .line 952
    move-result-object v1

    .line 953
    invoke-static {v12, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 954
    .line 955
    .line 956
    :cond_32
    :goto_18
    return-void
.end method

.method public final t(ILjava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 1
    iget-object v0, p0, LP/g;->d:[Ljava/util/HashMap;

    .line 2
    .line 3
    aget-object v1, v0, p1

    .line 4
    .line 5
    invoke-virtual {v1}, Ljava/util/HashMap;->isEmpty()Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    if-nez v1, :cond_0

    .line 10
    .line 11
    aget-object v1, v0, p1

    .line 12
    .line 13
    invoke-virtual {v1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    if-eqz v1, :cond_0

    .line 18
    .line 19
    aget-object v1, v0, p1

    .line 20
    .line 21
    invoke-virtual {v1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    invoke-virtual {v1, p3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    aget-object p1, v0, p1

    .line 29
    .line 30
    invoke-virtual {p1, p2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    :cond_0
    return-void
.end method

.method public final u(LP/b;)V
    .locals 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-object v2, v0, LP/g;->d:[Ljava/util/HashMap;

    .line 6
    .line 7
    const/4 v3, 0x4

    .line 8
    aget-object v2, v2, v3

    .line 9
    .line 10
    const-string v3, "Compression"

    .line 11
    .line 12
    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v3

    .line 16
    check-cast v3, LP/c;

    .line 17
    .line 18
    if-eqz v3, :cond_f

    .line 19
    .line 20
    iget-object v4, v0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 21
    .line 22
    invoke-virtual {v3, v4}, LP/c;->e(Ljava/nio/ByteOrder;)I

    .line 23
    .line 24
    .line 25
    move-result v3

    .line 26
    const/4 v4, 0x1

    .line 27
    const/4 v5, 0x6

    .line 28
    if-eq v3, v4, :cond_1

    .line 29
    .line 30
    if-eq v3, v5, :cond_0

    .line 31
    .line 32
    const/4 v6, 0x7

    .line 33
    if-eq v3, v6, :cond_1

    .line 34
    .line 35
    goto/16 :goto_5

    .line 36
    .line 37
    :cond_0
    invoke-virtual {v0, v1, v2}, LP/g;->m(LP/b;Ljava/util/HashMap;)V

    .line 38
    .line 39
    .line 40
    goto/16 :goto_5

    .line 41
    .line 42
    :cond_1
    const-string v3, "BitsPerSample"

    .line 43
    .line 44
    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    move-result-object v3

    .line 48
    check-cast v3, LP/c;

    .line 49
    .line 50
    const-string v6, "ExifInterface"

    .line 51
    .line 52
    if-eqz v3, :cond_e

    .line 53
    .line 54
    iget-object v7, v0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 55
    .line 56
    invoke-virtual {v3, v7}, LP/c;->g(Ljava/nio/ByteOrder;)Ljava/io/Serializable;

    .line 57
    .line 58
    .line 59
    move-result-object v3

    .line 60
    check-cast v3, [I

    .line 61
    .line 62
    sget-object v7, LP/g;->m:[I

    .line 63
    .line 64
    invoke-static {v7, v3}, Ljava/util/Arrays;->equals([I[I)Z

    .line 65
    .line 66
    .line 67
    move-result v8

    .line 68
    if-eqz v8, :cond_2

    .line 69
    .line 70
    goto :goto_0

    .line 71
    :cond_2
    iget v8, v0, LP/g;->c:I

    .line 72
    .line 73
    const/4 v9, 0x3

    .line 74
    if-ne v8, v9, :cond_e

    .line 75
    .line 76
    const-string v8, "PhotometricInterpretation"

    .line 77
    .line 78
    invoke-virtual {v2, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    move-result-object v8

    .line 82
    check-cast v8, LP/c;

    .line 83
    .line 84
    if-eqz v8, :cond_e

    .line 85
    .line 86
    iget-object v9, v0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 87
    .line 88
    invoke-virtual {v8, v9}, LP/c;->e(Ljava/nio/ByteOrder;)I

    .line 89
    .line 90
    .line 91
    move-result v8

    .line 92
    if-ne v8, v4, :cond_3

    .line 93
    .line 94
    sget-object v9, LP/g;->n:[I

    .line 95
    .line 96
    invoke-static {v3, v9}, Ljava/util/Arrays;->equals([I[I)Z

    .line 97
    .line 98
    .line 99
    move-result v9

    .line 100
    if-nez v9, :cond_4

    .line 101
    .line 102
    :cond_3
    if-ne v8, v5, :cond_e

    .line 103
    .line 104
    invoke-static {v3, v7}, Ljava/util/Arrays;->equals([I[I)Z

    .line 105
    .line 106
    .line 107
    move-result v3

    .line 108
    if-eqz v3, :cond_e

    .line 109
    .line 110
    :cond_4
    :goto_0
    const-string v3, " bytes."

    .line 111
    .line 112
    const-string v5, "StripOffsets"

    .line 113
    .line 114
    invoke-virtual {v2, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 115
    .line 116
    .line 117
    move-result-object v5

    .line 118
    check-cast v5, LP/c;

    .line 119
    .line 120
    const-string v7, "StripByteCounts"

    .line 121
    .line 122
    invoke-virtual {v2, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    .line 124
    .line 125
    move-result-object v2

    .line 126
    check-cast v2, LP/c;

    .line 127
    .line 128
    if-eqz v5, :cond_10

    .line 129
    .line 130
    if-eqz v2, :cond_10

    .line 131
    .line 132
    iget-object v7, v0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 133
    .line 134
    invoke-virtual {v5, v7}, LP/c;->g(Ljava/nio/ByteOrder;)Ljava/io/Serializable;

    .line 135
    .line 136
    .line 137
    move-result-object v5

    .line 138
    invoke-static {v5}, Ly2/l;->v(Ljava/io/Serializable;)[J

    .line 139
    .line 140
    .line 141
    move-result-object v5

    .line 142
    iget-object v7, v0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 143
    .line 144
    invoke-virtual {v2, v7}, LP/c;->g(Ljava/nio/ByteOrder;)Ljava/io/Serializable;

    .line 145
    .line 146
    .line 147
    move-result-object v2

    .line 148
    invoke-static {v2}, Ly2/l;->v(Ljava/io/Serializable;)[J

    .line 149
    .line 150
    .line 151
    move-result-object v2

    .line 152
    if-eqz v5, :cond_d

    .line 153
    .line 154
    array-length v7, v5

    .line 155
    if-nez v7, :cond_5

    .line 156
    .line 157
    goto/16 :goto_4

    .line 158
    .line 159
    :cond_5
    if-eqz v2, :cond_c

    .line 160
    .line 161
    array-length v7, v2

    .line 162
    if-nez v7, :cond_6

    .line 163
    .line 164
    goto/16 :goto_3

    .line 165
    .line 166
    :cond_6
    array-length v7, v5

    .line 167
    array-length v8, v2

    .line 168
    if-eq v7, v8, :cond_7

    .line 169
    .line 170
    const-string v1, "stripOffsets and stripByteCounts should have same length."

    .line 171
    .line 172
    invoke-static {v6, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    .line 174
    .line 175
    goto/16 :goto_5

    .line 176
    .line 177
    :cond_7
    array-length v7, v2

    .line 178
    const/4 v8, 0x0

    .line 179
    const-wide/16 v9, 0x0

    .line 180
    .line 181
    const/4 v11, 0x0

    .line 182
    :goto_1
    if-ge v11, v7, :cond_8

    .line 183
    .line 184
    aget-wide v12, v2, v11

    .line 185
    .line 186
    add-long/2addr v9, v12

    .line 187
    add-int/lit8 v11, v11, 0x1

    .line 188
    .line 189
    goto :goto_1

    .line 190
    :cond_8
    long-to-int v7, v9

    .line 191
    new-array v7, v7, [B

    .line 192
    .line 193
    iput-boolean v4, v0, LP/g;->g:Z

    .line 194
    .line 195
    const/4 v9, 0x0

    .line 196
    const/4 v10, 0x0

    .line 197
    const/4 v11, 0x0

    .line 198
    :goto_2
    array-length v12, v5

    .line 199
    if-ge v9, v12, :cond_b

    .line 200
    .line 201
    aget-wide v12, v5, v9

    .line 202
    .line 203
    long-to-int v13, v12

    .line 204
    aget-wide v14, v2, v9

    .line 205
    .line 206
    long-to-int v12, v14

    .line 207
    array-length v14, v5

    .line 208
    sub-int/2addr v14, v4

    .line 209
    if-ge v9, v14, :cond_9

    .line 210
    .line 211
    add-int v14, v13, v12

    .line 212
    .line 213
    int-to-long v14, v14

    .line 214
    add-int/lit8 v16, v9, 0x1

    .line 215
    .line 216
    aget-wide v16, v5, v16

    .line 217
    .line 218
    cmp-long v18, v14, v16

    .line 219
    .line 220
    if-eqz v18, :cond_9

    .line 221
    .line 222
    iput-boolean v8, v0, LP/g;->g:Z

    .line 223
    .line 224
    :cond_9
    sub-int/2addr v13, v10

    .line 225
    if-gez v13, :cond_a

    .line 226
    .line 227
    const-string v1, "Invalid strip offset value"

    .line 228
    .line 229
    invoke-static {v6, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    .line 231
    .line 232
    goto :goto_5

    .line 233
    :cond_a
    :try_start_0
    invoke-virtual {v1, v13}, LP/b;->a(I)V
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_1

    .line 234
    .line 235
    .line 236
    add-int/2addr v10, v13

    .line 237
    new-array v13, v12, [B

    .line 238
    .line 239
    :try_start_1
    invoke-virtual {v1, v13}, LP/b;->readFully([B)V
    :try_end_1
    .catch Ljava/io/EOFException; {:try_start_1 .. :try_end_1} :catch_0

    .line 240
    .line 241
    .line 242
    add-int/2addr v10, v12

    .line 243
    invoke-static {v13, v8, v7, v11, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 244
    .line 245
    .line 246
    add-int/2addr v11, v12

    .line 247
    add-int/lit8 v9, v9, 0x1

    .line 248
    .line 249
    goto :goto_2

    .line 250
    :catch_0
    new-instance v1, Ljava/lang/StringBuilder;

    .line 251
    .line 252
    const-string v2, "Failed to read "

    .line 253
    .line 254
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 255
    .line 256
    .line 257
    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 258
    .line 259
    .line 260
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 261
    .line 262
    .line 263
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 264
    .line 265
    .line 266
    move-result-object v1

    .line 267
    invoke-static {v6, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 268
    .line 269
    .line 270
    goto :goto_5

    .line 271
    :catch_1
    new-instance v1, Ljava/lang/StringBuilder;

    .line 272
    .line 273
    const-string v2, "Failed to skip "

    .line 274
    .line 275
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 276
    .line 277
    .line 278
    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 279
    .line 280
    .line 281
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 282
    .line 283
    .line 284
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 285
    .line 286
    .line 287
    move-result-object v1

    .line 288
    invoke-static {v6, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 289
    .line 290
    .line 291
    goto :goto_5

    .line 292
    :cond_b
    iget-boolean v1, v0, LP/g;->g:Z

    .line 293
    .line 294
    if-eqz v1, :cond_10

    .line 295
    .line 296
    aget-wide v1, v5, v8

    .line 297
    .line 298
    goto :goto_5

    .line 299
    :cond_c
    :goto_3
    const-string v1, "stripByteCounts should not be null or have zero length."

    .line 300
    .line 301
    invoke-static {v6, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 302
    .line 303
    .line 304
    goto :goto_5

    .line 305
    :cond_d
    :goto_4
    const-string v1, "stripOffsets should not be null or have zero length."

    .line 306
    .line 307
    invoke-static {v6, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 308
    .line 309
    .line 310
    goto :goto_5

    .line 311
    :cond_e
    sget-boolean v1, LP/g;->l:Z

    .line 312
    .line 313
    if-eqz v1, :cond_10

    .line 314
    .line 315
    const-string v1, "Unsupported data type value"

    .line 316
    .line 317
    invoke-static {v6, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 318
    .line 319
    .line 320
    goto :goto_5

    .line 321
    :cond_f
    invoke-virtual {v0, v1, v2}, LP/g;->m(LP/b;Ljava/util/HashMap;)V

    .line 322
    .line 323
    .line 324
    :cond_10
    :goto_5
    return-void
.end method

.method public final v(II)V
    .locals 8

    .line 1
    iget-object v0, p0, LP/g;->d:[Ljava/util/HashMap;

    .line 2
    .line 3
    aget-object v1, v0, p1

    .line 4
    .line 5
    invoke-virtual {v1}, Ljava/util/HashMap;->isEmpty()Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    const-string v2, "ExifInterface"

    .line 10
    .line 11
    sget-boolean v3, LP/g;->l:Z

    .line 12
    .line 13
    if-nez v1, :cond_6

    .line 14
    .line 15
    aget-object v1, v0, p2

    .line 16
    .line 17
    invoke-virtual {v1}, Ljava/util/HashMap;->isEmpty()Z

    .line 18
    .line 19
    .line 20
    move-result v1

    .line 21
    if-eqz v1, :cond_0

    .line 22
    .line 23
    goto :goto_3

    .line 24
    :cond_0
    aget-object v1, v0, p1

    .line 25
    .line 26
    const-string v4, "ImageLength"

    .line 27
    .line 28
    invoke-virtual {v1, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    check-cast v1, LP/c;

    .line 33
    .line 34
    aget-object v5, v0, p1

    .line 35
    .line 36
    const-string v6, "ImageWidth"

    .line 37
    .line 38
    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object v5

    .line 42
    check-cast v5, LP/c;

    .line 43
    .line 44
    aget-object v7, v0, p2

    .line 45
    .line 46
    invoke-virtual {v7, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object v4

    .line 50
    check-cast v4, LP/c;

    .line 51
    .line 52
    aget-object v7, v0, p2

    .line 53
    .line 54
    invoke-virtual {v7, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object v6

    .line 58
    check-cast v6, LP/c;

    .line 59
    .line 60
    if-eqz v1, :cond_4

    .line 61
    .line 62
    if-nez v5, :cond_1

    .line 63
    .line 64
    goto :goto_1

    .line 65
    :cond_1
    if-eqz v4, :cond_3

    .line 66
    .line 67
    if-nez v6, :cond_2

    .line 68
    .line 69
    goto :goto_0

    .line 70
    :cond_2
    iget-object v2, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 71
    .line 72
    invoke-virtual {v1, v2}, LP/c;->e(Ljava/nio/ByteOrder;)I

    .line 73
    .line 74
    .line 75
    move-result v1

    .line 76
    iget-object v2, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 77
    .line 78
    invoke-virtual {v5, v2}, LP/c;->e(Ljava/nio/ByteOrder;)I

    .line 79
    .line 80
    .line 81
    move-result v2

    .line 82
    iget-object v3, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 83
    .line 84
    invoke-virtual {v4, v3}, LP/c;->e(Ljava/nio/ByteOrder;)I

    .line 85
    .line 86
    .line 87
    move-result v3

    .line 88
    iget-object v4, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 89
    .line 90
    invoke-virtual {v6, v4}, LP/c;->e(Ljava/nio/ByteOrder;)I

    .line 91
    .line 92
    .line 93
    move-result v4

    .line 94
    if-ge v1, v3, :cond_5

    .line 95
    .line 96
    if-ge v2, v4, :cond_5

    .line 97
    .line 98
    aget-object v1, v0, p1

    .line 99
    .line 100
    aget-object v2, v0, p2

    .line 101
    .line 102
    aput-object v2, v0, p1

    .line 103
    .line 104
    aput-object v1, v0, p2

    .line 105
    .line 106
    goto :goto_2

    .line 107
    :cond_3
    :goto_0
    if-eqz v3, :cond_5

    .line 108
    .line 109
    const-string p1, "Second image does not contain valid size information"

    .line 110
    .line 111
    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    .line 113
    .line 114
    goto :goto_2

    .line 115
    :cond_4
    :goto_1
    if-eqz v3, :cond_5

    .line 116
    .line 117
    const-string p1, "First image does not contain valid size information"

    .line 118
    .line 119
    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    .line 121
    .line 122
    :cond_5
    :goto_2
    return-void

    .line 123
    :cond_6
    :goto_3
    if-eqz v3, :cond_7

    .line 124
    .line 125
    const-string p1, "Cannot perform swap since only one image data exists"

    .line 126
    .line 127
    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    .line 129
    .line 130
    :cond_7
    return-void
.end method

.method public final w(LP/f;I)V
    .locals 10

    .line 1
    iget-object v0, p0, LP/g;->d:[Ljava/util/HashMap;

    .line 2
    .line 3
    aget-object v1, v0, p2

    .line 4
    .line 5
    const-string v2, "DefaultCropSize"

    .line 6
    .line 7
    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    check-cast v1, LP/c;

    .line 12
    .line 13
    aget-object v2, v0, p2

    .line 14
    .line 15
    const-string v3, "SensorTopBorder"

    .line 16
    .line 17
    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    check-cast v2, LP/c;

    .line 22
    .line 23
    aget-object v3, v0, p2

    .line 24
    .line 25
    const-string v4, "SensorLeftBorder"

    .line 26
    .line 27
    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v3

    .line 31
    check-cast v3, LP/c;

    .line 32
    .line 33
    aget-object v4, v0, p2

    .line 34
    .line 35
    const-string v5, "SensorBottomBorder"

    .line 36
    .line 37
    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    move-result-object v4

    .line 41
    check-cast v4, LP/c;

    .line 42
    .line 43
    aget-object v5, v0, p2

    .line 44
    .line 45
    const-string v6, "SensorRightBorder"

    .line 46
    .line 47
    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object v5

    .line 51
    check-cast v5, LP/c;

    .line 52
    .line 53
    const-string v6, "ImageLength"

    .line 54
    .line 55
    const-string v7, "ImageWidth"

    .line 56
    .line 57
    if-eqz v1, :cond_5

    .line 58
    .line 59
    iget p1, v1, LP/c;->a:I

    .line 60
    .line 61
    const/4 v2, 0x5

    .line 62
    const-string v3, "Invalid crop size values. cropSize="

    .line 63
    .line 64
    const-string v4, "ExifInterface"

    .line 65
    .line 66
    const/4 v5, 0x1

    .line 67
    const/4 v8, 0x0

    .line 68
    const/4 v9, 0x2

    .line 69
    if-ne p1, v2, :cond_2

    .line 70
    .line 71
    iget-object p1, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 72
    .line 73
    invoke-virtual {v1, p1}, LP/c;->g(Ljava/nio/ByteOrder;)Ljava/io/Serializable;

    .line 74
    .line 75
    .line 76
    move-result-object p1

    .line 77
    check-cast p1, [LP/e;

    .line 78
    .line 79
    if-eqz p1, :cond_1

    .line 80
    .line 81
    array-length v1, p1

    .line 82
    if-eq v1, v9, :cond_0

    .line 83
    .line 84
    goto :goto_0

    .line 85
    :cond_0
    aget-object v1, p1, v8

    .line 86
    .line 87
    iget-object v2, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 88
    .line 89
    invoke-static {v1, v2}, LP/c;->b(LP/e;Ljava/nio/ByteOrder;)LP/c;

    .line 90
    .line 91
    .line 92
    move-result-object v1

    .line 93
    aget-object p1, p1, v5

    .line 94
    .line 95
    iget-object v2, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 96
    .line 97
    invoke-static {p1, v2}, LP/c;->b(LP/e;Ljava/nio/ByteOrder;)LP/c;

    .line 98
    .line 99
    .line 100
    move-result-object p1

    .line 101
    goto :goto_1

    .line 102
    :cond_1
    :goto_0
    new-instance p2, Ljava/lang/StringBuilder;

    .line 103
    .line 104
    invoke-direct {p2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 105
    .line 106
    .line 107
    invoke-static {p1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    .line 108
    .line 109
    .line 110
    move-result-object p1

    .line 111
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 112
    .line 113
    .line 114
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 115
    .line 116
    .line 117
    move-result-object p1

    .line 118
    invoke-static {v4, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    .line 120
    .line 121
    return-void

    .line 122
    :cond_2
    iget-object p1, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 123
    .line 124
    invoke-virtual {v1, p1}, LP/c;->g(Ljava/nio/ByteOrder;)Ljava/io/Serializable;

    .line 125
    .line 126
    .line 127
    move-result-object p1

    .line 128
    check-cast p1, [I

    .line 129
    .line 130
    if-eqz p1, :cond_4

    .line 131
    .line 132
    array-length v1, p1

    .line 133
    if-eq v1, v9, :cond_3

    .line 134
    .line 135
    goto :goto_2

    .line 136
    :cond_3
    aget v1, p1, v8

    .line 137
    .line 138
    iget-object v2, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 139
    .line 140
    invoke-static {v1, v2}, LP/c;->c(ILjava/nio/ByteOrder;)LP/c;

    .line 141
    .line 142
    .line 143
    move-result-object v1

    .line 144
    aget p1, p1, v5

    .line 145
    .line 146
    iget-object v2, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 147
    .line 148
    invoke-static {p1, v2}, LP/c;->c(ILjava/nio/ByteOrder;)LP/c;

    .line 149
    .line 150
    .line 151
    move-result-object p1

    .line 152
    :goto_1
    aget-object v2, v0, p2

    .line 153
    .line 154
    invoke-virtual {v2, v7, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 155
    .line 156
    .line 157
    aget-object p2, v0, p2

    .line 158
    .line 159
    invoke-virtual {p2, v6, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 160
    .line 161
    .line 162
    goto/16 :goto_3

    .line 163
    .line 164
    :cond_4
    :goto_2
    new-instance p2, Ljava/lang/StringBuilder;

    .line 165
    .line 166
    invoke-direct {p2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 167
    .line 168
    .line 169
    invoke-static {p1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    .line 170
    .line 171
    .line 172
    move-result-object p1

    .line 173
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 174
    .line 175
    .line 176
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 177
    .line 178
    .line 179
    move-result-object p1

    .line 180
    invoke-static {v4, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    .line 182
    .line 183
    return-void

    .line 184
    :cond_5
    if-eqz v2, :cond_6

    .line 185
    .line 186
    if-eqz v3, :cond_6

    .line 187
    .line 188
    if-eqz v4, :cond_6

    .line 189
    .line 190
    if-eqz v5, :cond_6

    .line 191
    .line 192
    iget-object p1, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 193
    .line 194
    invoke-virtual {v2, p1}, LP/c;->e(Ljava/nio/ByteOrder;)I

    .line 195
    .line 196
    .line 197
    move-result p1

    .line 198
    iget-object v1, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 199
    .line 200
    invoke-virtual {v4, v1}, LP/c;->e(Ljava/nio/ByteOrder;)I

    .line 201
    .line 202
    .line 203
    move-result v1

    .line 204
    iget-object v2, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 205
    .line 206
    invoke-virtual {v5, v2}, LP/c;->e(Ljava/nio/ByteOrder;)I

    .line 207
    .line 208
    .line 209
    move-result v2

    .line 210
    iget-object v4, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 211
    .line 212
    invoke-virtual {v3, v4}, LP/c;->e(Ljava/nio/ByteOrder;)I

    .line 213
    .line 214
    .line 215
    move-result v3

    .line 216
    if-le v1, p1, :cond_8

    .line 217
    .line 218
    if-le v2, v3, :cond_8

    .line 219
    .line 220
    sub-int/2addr v1, p1

    .line 221
    sub-int/2addr v2, v3

    .line 222
    iget-object p1, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 223
    .line 224
    invoke-static {v1, p1}, LP/c;->c(ILjava/nio/ByteOrder;)LP/c;

    .line 225
    .line 226
    .line 227
    move-result-object p1

    .line 228
    iget-object v1, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 229
    .line 230
    invoke-static {v2, v1}, LP/c;->c(ILjava/nio/ByteOrder;)LP/c;

    .line 231
    .line 232
    .line 233
    move-result-object v1

    .line 234
    aget-object v2, v0, p2

    .line 235
    .line 236
    invoke-virtual {v2, v6, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 237
    .line 238
    .line 239
    aget-object p1, v0, p2

    .line 240
    .line 241
    invoke-virtual {p1, v7, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 242
    .line 243
    .line 244
    goto :goto_3

    .line 245
    :cond_6
    aget-object v1, v0, p2

    .line 246
    .line 247
    invoke-virtual {v1, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 248
    .line 249
    .line 250
    move-result-object v1

    .line 251
    check-cast v1, LP/c;

    .line 252
    .line 253
    aget-object v2, v0, p2

    .line 254
    .line 255
    invoke-virtual {v2, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 256
    .line 257
    .line 258
    move-result-object v2

    .line 259
    check-cast v2, LP/c;

    .line 260
    .line 261
    if-eqz v1, :cond_7

    .line 262
    .line 263
    if-nez v2, :cond_8

    .line 264
    .line 265
    :cond_7
    aget-object v1, v0, p2

    .line 266
    .line 267
    const-string v2, "JPEGInterchangeFormat"

    .line 268
    .line 269
    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 270
    .line 271
    .line 272
    move-result-object v1

    .line 273
    check-cast v1, LP/c;

    .line 274
    .line 275
    aget-object v0, v0, p2

    .line 276
    .line 277
    const-string v2, "JPEGInterchangeFormatLength"

    .line 278
    .line 279
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 280
    .line 281
    .line 282
    move-result-object v0

    .line 283
    check-cast v0, LP/c;

    .line 284
    .line 285
    if-eqz v1, :cond_8

    .line 286
    .line 287
    if-eqz v0, :cond_8

    .line 288
    .line 289
    iget-object v0, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 290
    .line 291
    invoke-virtual {v1, v0}, LP/c;->e(Ljava/nio/ByteOrder;)I

    .line 292
    .line 293
    .line 294
    move-result v0

    .line 295
    iget-object v2, p0, LP/g;->f:Ljava/nio/ByteOrder;

    .line 296
    .line 297
    invoke-virtual {v1, v2}, LP/c;->e(Ljava/nio/ByteOrder;)I

    .line 298
    .line 299
    .line 300
    move-result v1

    .line 301
    int-to-long v2, v0

    .line 302
    invoke-virtual {p1, v2, v3}, LP/f;->c(J)V

    .line 303
    .line 304
    .line 305
    new-array v1, v1, [B

    .line 306
    .line 307
    invoke-virtual {p1, v1}, LP/b;->readFully([B)V

    .line 308
    .line 309
    .line 310
    new-instance p1, LP/b;

    .line 311
    .line 312
    invoke-direct {p1, v1}, LP/b;-><init>([B)V

    .line 313
    .line 314
    .line 315
    invoke-virtual {p0, p1, v0, p2}, LP/g;->e(LP/b;II)V

    .line 316
    .line 317
    .line 318
    :cond_8
    :goto_3
    return-void
.end method

.method public final x()V
    .locals 9

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x5

    .line 3
    invoke-virtual {p0, v0, v1}, LP/g;->v(II)V

    .line 4
    .line 5
    .line 6
    const/4 v2, 0x4

    .line 7
    invoke-virtual {p0, v0, v2}, LP/g;->v(II)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0, v1, v2}, LP/g;->v(II)V

    .line 11
    .line 12
    .line 13
    iget-object v3, p0, LP/g;->d:[Ljava/util/HashMap;

    .line 14
    .line 15
    const/4 v4, 0x1

    .line 16
    aget-object v5, v3, v4

    .line 17
    .line 18
    const-string v6, "PixelXDimension"

    .line 19
    .line 20
    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v5

    .line 24
    check-cast v5, LP/c;

    .line 25
    .line 26
    aget-object v4, v3, v4

    .line 27
    .line 28
    const-string v6, "PixelYDimension"

    .line 29
    .line 30
    invoke-virtual {v4, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object v4

    .line 34
    check-cast v4, LP/c;

    .line 35
    .line 36
    const-string v6, "ImageLength"

    .line 37
    .line 38
    const-string v7, "ImageWidth"

    .line 39
    .line 40
    if-eqz v5, :cond_0

    .line 41
    .line 42
    if-eqz v4, :cond_0

    .line 43
    .line 44
    aget-object v8, v3, v0

    .line 45
    .line 46
    invoke-virtual {v8, v7, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    aget-object v5, v3, v0

    .line 50
    .line 51
    invoke-virtual {v5, v6, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    :cond_0
    aget-object v4, v3, v2

    .line 55
    .line 56
    invoke-virtual {v4}, Ljava/util/HashMap;->isEmpty()Z

    .line 57
    .line 58
    .line 59
    move-result v4

    .line 60
    if-eqz v4, :cond_1

    .line 61
    .line 62
    aget-object v4, v3, v1

    .line 63
    .line 64
    invoke-virtual {p0, v4}, LP/g;->n(Ljava/util/HashMap;)Z

    .line 65
    .line 66
    .line 67
    move-result v4

    .line 68
    if-eqz v4, :cond_1

    .line 69
    .line 70
    aget-object v4, v3, v1

    .line 71
    .line 72
    aput-object v4, v3, v2

    .line 73
    .line 74
    new-instance v4, Ljava/util/HashMap;

    .line 75
    .line 76
    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 77
    .line 78
    .line 79
    aput-object v4, v3, v1

    .line 80
    .line 81
    :cond_1
    aget-object v3, v3, v2

    .line 82
    .line 83
    invoke-virtual {p0, v3}, LP/g;->n(Ljava/util/HashMap;)Z

    .line 84
    .line 85
    .line 86
    move-result v3

    .line 87
    if-nez v3, :cond_2

    .line 88
    .line 89
    const-string v3, "ExifInterface"

    .line 90
    .line 91
    const-string v4, "No image meets the size requirements of a thumbnail image."

    .line 92
    .line 93
    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    .line 95
    .line 96
    :cond_2
    const-string v3, "ThumbnailOrientation"

    .line 97
    .line 98
    const-string v4, "Orientation"

    .line 99
    .line 100
    invoke-virtual {p0, v0, v3, v4}, LP/g;->t(ILjava/lang/String;Ljava/lang/String;)V

    .line 101
    .line 102
    .line 103
    const-string v5, "ThumbnailImageLength"

    .line 104
    .line 105
    invoke-virtual {p0, v0, v5, v6}, LP/g;->t(ILjava/lang/String;Ljava/lang/String;)V

    .line 106
    .line 107
    .line 108
    const-string v8, "ThumbnailImageWidth"

    .line 109
    .line 110
    invoke-virtual {p0, v0, v8, v7}, LP/g;->t(ILjava/lang/String;Ljava/lang/String;)V

    .line 111
    .line 112
    .line 113
    invoke-virtual {p0, v1, v3, v4}, LP/g;->t(ILjava/lang/String;Ljava/lang/String;)V

    .line 114
    .line 115
    .line 116
    invoke-virtual {p0, v1, v5, v6}, LP/g;->t(ILjava/lang/String;Ljava/lang/String;)V

    .line 117
    .line 118
    .line 119
    invoke-virtual {p0, v1, v8, v7}, LP/g;->t(ILjava/lang/String;Ljava/lang/String;)V

    .line 120
    .line 121
    .line 122
    invoke-virtual {p0, v2, v4, v3}, LP/g;->t(ILjava/lang/String;Ljava/lang/String;)V

    .line 123
    .line 124
    .line 125
    invoke-virtual {p0, v2, v6, v5}, LP/g;->t(ILjava/lang/String;Ljava/lang/String;)V

    .line 126
    .line 127
    .line 128
    invoke-virtual {p0, v2, v7, v8}, LP/g;->t(ILjava/lang/String;Ljava/lang/String;)V

    .line 129
    .line 130
    .line 131
    return-void
.end method
