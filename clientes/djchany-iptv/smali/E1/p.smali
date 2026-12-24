.class public final synthetic LE1/p;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LY1/q;


# instance fields
.field public final synthetic g:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, LE1/p;->g:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final f(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 15

    .line 1
    const v0, 0x7f0800c9

    .line 2
    .line 3
    .line 4
    const v1, 0x7f0a00b1

    .line 5
    .line 6
    .line 7
    const-string v2, "ch"

    .line 8
    .line 9
    const/4 v3, 0x0

    .line 10
    const/16 v4, 0x8

    .line 11
    .line 12
    const v5, 0x7f0800c2

    .line 13
    .line 14
    .line 15
    const v6, 0x7f0a00b3

    .line 16
    .line 17
    .line 18
    const-string v7, "p"

    .line 19
    .line 20
    const-string v8, "r"

    .line 21
    .line 22
    const-string v9, "findViewById(...)"

    .line 23
    .line 24
    sget-object v10, LM1/k;->a:LM1/k;

    .line 25
    .line 26
    const v11, 0x7f0a0141

    .line 27
    .line 28
    .line 29
    const-string v12, "v"

    .line 30
    .line 31
    move-object v13, p0

    .line 32
    iget v14, v13, LE1/p;->g:I

    .line 33
    .line 34
    packed-switch v14, :pswitch_data_0

    .line 35
    .line 36
    .line 37
    move-object/from16 v0, p1

    .line 38
    .line 39
    check-cast v0, Landroid/view/View;

    .line 40
    .line 41
    move-object/from16 v1, p2

    .line 42
    .line 43
    check-cast v1, LE1/i0;

    .line 44
    .line 45
    move-object/from16 v2, p3

    .line 46
    .line 47
    check-cast v2, Ljava/lang/Integer;

    .line 48
    .line 49
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 50
    .line 51
    .line 52
    sget v2, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 53
    .line 54
    invoke-static {v0, v12}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    invoke-static {v1, v8}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    invoke-virtual {v0, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 61
    .line 62
    .line 63
    move-result-object v2

    .line 64
    check-cast v2, Landroid/widget/TextView;

    .line 65
    .line 66
    iget-object v3, v1, LE1/i0;->a:Ljava/lang/String;

    .line 67
    .line 68
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 69
    .line 70
    .line 71
    const v2, 0x7f0a0158

    .line 72
    .line 73
    .line 74
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 75
    .line 76
    .line 77
    move-result-object v0

    .line 78
    check-cast v0, Landroid/widget/TextView;

    .line 79
    .line 80
    iget-object v1, v1, LE1/i0;->b:LY1/a;

    .line 81
    .line 82
    invoke-interface {v1}, LY1/a;->a()Ljava/lang/Object;

    .line 83
    .line 84
    .line 85
    move-result-object v1

    .line 86
    check-cast v1, Ljava/lang/CharSequence;

    .line 87
    .line 88
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 89
    .line 90
    .line 91
    return-object v10

    .line 92
    :pswitch_0
    move-object/from16 v0, p1

    .line 93
    .line 94
    check-cast v0, Landroid/view/View;

    .line 95
    .line 96
    move-object/from16 v1, p2

    .line 97
    .line 98
    check-cast v1, LD1/q;

    .line 99
    .line 100
    move-object/from16 v2, p3

    .line 101
    .line 102
    check-cast v2, Ljava/lang/Integer;

    .line 103
    .line 104
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 105
    .line 106
    .line 107
    sget v2, Lcom/djchany/iptv/ui/SearchActivity;->O:I

    .line 108
    .line 109
    invoke-static {v0, v12}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 110
    .line 111
    .line 112
    invoke-static {v1, v7}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 113
    .line 114
    .line 115
    invoke-virtual {v0, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 116
    .line 117
    .line 118
    move-result-object v2

    .line 119
    invoke-static {v2, v9}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 120
    .line 121
    .line 122
    check-cast v2, Landroid/widget/ImageView;

    .line 123
    .line 124
    iget-object v6, v1, LD1/q;->c:Ljava/lang/String;

    .line 125
    .line 126
    invoke-static {v2, v6, v5}, LE1/r0;->d(Landroid/widget/ImageView;Ljava/lang/String;I)V

    .line 127
    .line 128
    .line 129
    invoke-virtual {v0, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 130
    .line 131
    .line 132
    move-result-object v2

    .line 133
    check-cast v2, Landroid/widget/TextView;

    .line 134
    .line 135
    iget-object v5, v1, LD1/q;->b:Ljava/lang/String;

    .line 136
    .line 137
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 138
    .line 139
    .line 140
    iget-wide v1, v1, LD1/q;->e:D

    .line 141
    .line 142
    invoke-static {v1, v2}, LE1/r0;->g(D)Ljava/lang/String;

    .line 143
    .line 144
    .line 145
    move-result-object v1

    .line 146
    const v2, 0x7f0a014b

    .line 147
    .line 148
    .line 149
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 150
    .line 151
    .line 152
    move-result-object v0

    .line 153
    check-cast v0, Landroid/widget/TextView;

    .line 154
    .line 155
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 156
    .line 157
    .line 158
    if-nez v1, :cond_0

    .line 159
    .line 160
    const/16 v3, 0x8

    .line 161
    .line 162
    :cond_0
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 163
    .line 164
    .line 165
    return-object v10

    .line 166
    :pswitch_1
    move-object/from16 v3, p1

    .line 167
    .line 168
    check-cast v3, Landroid/view/View;

    .line 169
    .line 170
    move-object/from16 v4, p2

    .line 171
    .line 172
    check-cast v4, LD1/n;

    .line 173
    .line 174
    move-object/from16 v5, p3

    .line 175
    .line 176
    check-cast v5, Ljava/lang/Integer;

    .line 177
    .line 178
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 179
    .line 180
    .line 181
    sget v5, Lcom/djchany/iptv/ui/SearchActivity;->O:I

    .line 182
    .line 183
    invoke-static {v3, v12}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 184
    .line 185
    .line 186
    invoke-static {v4, v2}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 187
    .line 188
    .line 189
    invoke-virtual {v3, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 190
    .line 191
    .line 192
    move-result-object v1

    .line 193
    invoke-static {v1, v9}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 194
    .line 195
    .line 196
    check-cast v1, Landroid/widget/ImageView;

    .line 197
    .line 198
    iget-object v2, v4, LD1/n;->d:Ljava/lang/String;

    .line 199
    .line 200
    invoke-static {v1, v2, v0}, LE1/r0;->d(Landroid/widget/ImageView;Ljava/lang/String;I)V

    .line 201
    .line 202
    .line 203
    invoke-virtual {v3, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 204
    .line 205
    .line 206
    move-result-object v0

    .line 207
    check-cast v0, Landroid/widget/TextView;

    .line 208
    .line 209
    iget-object v1, v4, LD1/n;->c:Ljava/lang/String;

    .line 210
    .line 211
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 212
    .line 213
    .line 214
    return-object v10

    .line 215
    :pswitch_2
    move-object/from16 v0, p1

    .line 216
    .line 217
    check-cast v0, Landroid/view/View;

    .line 218
    .line 219
    move-object/from16 v1, p2

    .line 220
    .line 221
    check-cast v1, LD1/s;

    .line 222
    .line 223
    move-object/from16 v2, p3

    .line 224
    .line 225
    check-cast v2, Ljava/lang/Integer;

    .line 226
    .line 227
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 228
    .line 229
    .line 230
    sget v2, Lcom/djchany/iptv/ui/LoginActivity;->O:I

    .line 231
    .line 232
    invoke-static {v0, v12}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 233
    .line 234
    .line 235
    invoke-static {v1, v7}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 236
    .line 237
    .line 238
    invoke-virtual {v0, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 239
    .line 240
    .line 241
    move-result-object v2

    .line 242
    check-cast v2, Landroid/widget/TextView;

    .line 243
    .line 244
    invoke-virtual {v1}, LD1/s;->b()Ljava/lang/String;

    .line 245
    .line 246
    .line 247
    move-result-object v3

    .line 248
    sget-object v4, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 249
    .line 250
    const/4 v5, 0x0

    .line 251
    if-eqz v4, :cond_2

    .line 252
    .line 253
    const-string v6, "active"

    .line 254
    .line 255
    invoke-interface {v4, v6, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 256
    .line 257
    .line 258
    move-result-object v4

    .line 259
    invoke-static {v3, v4}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 260
    .line 261
    .line 262
    move-result v3

    .line 263
    if-eqz v3, :cond_1

    .line 264
    .line 265
    const-string v3, "\u25cf "

    .line 266
    .line 267
    goto :goto_0

    .line 268
    :cond_1
    const-string v3, ""

    .line 269
    .line 270
    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    .line 271
    .line 272
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 273
    .line 274
    .line 275
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 276
    .line 277
    .line 278
    iget-object v3, v1, LD1/s;->a:Ljava/lang/String;

    .line 279
    .line 280
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 281
    .line 282
    .line 283
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 284
    .line 285
    .line 286
    move-result-object v3

    .line 287
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 288
    .line 289
    .line 290
    const v2, 0x7f0a0156

    .line 291
    .line 292
    .line 293
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 294
    .line 295
    .line 296
    move-result-object v0

    .line 297
    check-cast v0, Landroid/widget/TextView;

    .line 298
    .line 299
    const-string v2, "http://"

    .line 300
    .line 301
    iget-object v3, v1, LD1/s;->b:Ljava/lang/String;

    .line 302
    .line 303
    invoke-static {v3, v2}, Lh2/g;->O0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 304
    .line 305
    .line 306
    move-result-object v2

    .line 307
    const-string v3, "https://"

    .line 308
    .line 309
    invoke-static {v2, v3}, Lh2/g;->O0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 310
    .line 311
    .line 312
    move-result-object v2

    .line 313
    new-instance v3, Ljava/lang/StringBuilder;

    .line 314
    .line 315
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 316
    .line 317
    .line 318
    iget-object v1, v1, LD1/s;->c:Ljava/lang/String;

    .line 319
    .line 320
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 321
    .line 322
    .line 323
    const-string v1, " \u00b7 "

    .line 324
    .line 325
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 326
    .line 327
    .line 328
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 329
    .line 330
    .line 331
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 332
    .line 333
    .line 334
    move-result-object v1

    .line 335
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 336
    .line 337
    .line 338
    return-object v10

    .line 339
    :cond_2
    const-string v0, "sp"

    .line 340
    .line 341
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 342
    .line 343
    .line 344
    throw v5

    .line 345
    :pswitch_3
    move-object/from16 v0, p1

    .line 346
    .line 347
    check-cast v0, Landroid/view/View;

    .line 348
    .line 349
    move-object/from16 v1, p2

    .line 350
    .line 351
    check-cast v1, LD1/t;

    .line 352
    .line 353
    move-object/from16 v2, p3

    .line 354
    .line 355
    check-cast v2, Ljava/lang/Integer;

    .line 356
    .line 357
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 358
    .line 359
    .line 360
    sget v2, Lcom/djchany/iptv/ui/HomeActivity;->I:I

    .line 361
    .line 362
    invoke-static {v0, v12}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 363
    .line 364
    .line 365
    invoke-static {v1, v8}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 366
    .line 367
    .line 368
    invoke-virtual {v0, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 369
    .line 370
    .line 371
    move-result-object v2

    .line 372
    invoke-static {v2, v9}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 373
    .line 374
    .line 375
    check-cast v2, Landroid/widget/ImageView;

    .line 376
    .line 377
    iget-object v6, v1, LD1/t;->f:Ljava/lang/String;

    .line 378
    .line 379
    invoke-static {v2, v6, v5}, LE1/r0;->d(Landroid/widget/ImageView;Ljava/lang/String;I)V

    .line 380
    .line 381
    .line 382
    invoke-virtual {v0, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 383
    .line 384
    .line 385
    move-result-object v2

    .line 386
    check-cast v2, Landroid/widget/TextView;

    .line 387
    .line 388
    const-string v5, "ep"

    .line 389
    .line 390
    iget-object v6, v1, LD1/t;->b:Ljava/lang/String;

    .line 391
    .line 392
    invoke-static {v6, v5}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 393
    .line 394
    .line 395
    move-result v5

    .line 396
    iget-object v6, v1, LD1/t;->e:Ljava/lang/String;

    .line 397
    .line 398
    if-eqz v5, :cond_4

    .line 399
    .line 400
    iget-object v5, v1, LD1/t;->k:Ljava/lang/String;

    .line 401
    .line 402
    if-nez v5, :cond_3

    .line 403
    .line 404
    goto :goto_1

    .line 405
    :cond_3
    move-object v6, v5

    .line 406
    :goto_1
    new-instance v5, Ljava/lang/StringBuilder;

    .line 407
    .line 408
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 409
    .line 410
    .line 411
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 412
    .line 413
    .line 414
    const-string v6, "\nT"

    .line 415
    .line 416
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 417
    .line 418
    .line 419
    iget v6, v1, LD1/t;->l:I

    .line 420
    .line 421
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 422
    .line 423
    .line 424
    const-string v6, " \u00b7 E"

    .line 425
    .line 426
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 427
    .line 428
    .line 429
    iget v6, v1, LD1/t;->m:I

    .line 430
    .line 431
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 432
    .line 433
    .line 434
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 435
    .line 436
    .line 437
    move-result-object v6

    .line 438
    :cond_4
    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 439
    .line 440
    .line 441
    const v2, 0x7f0a00d5

    .line 442
    .line 443
    .line 444
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 445
    .line 446
    .line 447
    move-result-object v0

    .line 448
    check-cast v0, Landroid/widget/ProgressBar;

    .line 449
    .line 450
    const-wide/16 v5, 0x0

    .line 451
    .line 452
    iget-wide v7, v1, LD1/t;->h:J

    .line 453
    .line 454
    cmp-long v2, v7, v5

    .line 455
    .line 456
    if-lez v2, :cond_5

    .line 457
    .line 458
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 459
    .line 460
    .line 461
    const/16 v2, 0x3e8

    .line 462
    .line 463
    int-to-long v2, v2

    .line 464
    iget-wide v4, v1, LD1/t;->g:J

    .line 465
    .line 466
    mul-long v4, v4, v2

    .line 467
    .line 468
    div-long/2addr v4, v7

    .line 469
    long-to-int v1, v4

    .line 470
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 471
    .line 472
    .line 473
    goto :goto_2

    .line 474
    :cond_5
    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    .line 475
    .line 476
    .line 477
    :goto_2
    return-object v10

    .line 478
    :pswitch_4
    move-object/from16 v3, p1

    .line 479
    .line 480
    check-cast v3, Landroid/view/View;

    .line 481
    .line 482
    move-object/from16 v4, p2

    .line 483
    .line 484
    check-cast v4, LD1/n;

    .line 485
    .line 486
    move-object/from16 v5, p3

    .line 487
    .line 488
    check-cast v5, Ljava/lang/Integer;

    .line 489
    .line 490
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 491
    .line 492
    .line 493
    sget v5, Lcom/djchany/iptv/ui/HomeActivity;->I:I

    .line 494
    .line 495
    invoke-static {v3, v12}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 496
    .line 497
    .line 498
    invoke-static {v4, v2}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 499
    .line 500
    .line 501
    invoke-virtual {v3, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 502
    .line 503
    .line 504
    move-result-object v1

    .line 505
    invoke-static {v1, v9}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 506
    .line 507
    .line 508
    check-cast v1, Landroid/widget/ImageView;

    .line 509
    .line 510
    iget-object v2, v4, LD1/n;->d:Ljava/lang/String;

    .line 511
    .line 512
    invoke-static {v1, v2, v0}, LE1/r0;->d(Landroid/widget/ImageView;Ljava/lang/String;I)V

    .line 513
    .line 514
    .line 515
    invoke-virtual {v3, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 516
    .line 517
    .line 518
    move-result-object v0

    .line 519
    check-cast v0, Landroid/widget/TextView;

    .line 520
    .line 521
    iget-object v1, v4, LD1/n;->c:Ljava/lang/String;

    .line 522
    .line 523
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 524
    .line 525
    .line 526
    return-object v10

    .line 527
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
