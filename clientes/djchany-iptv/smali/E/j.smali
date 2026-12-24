.class public final synthetic LE/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LF1/d;
.implements LY/h;
.implements LY/i;


# instance fields
.field public final synthetic g:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, LE/j;->g:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 34

    .line 1
    const/4 v2, 0x3

    .line 2
    const/4 v3, 0x2

    .line 3
    const/4 v4, 0x0

    .line 4
    const/4 v5, 0x1

    .line 5
    move-object/from16 v6, p0

    .line 6
    .line 7
    iget v7, v6, LE/j;->g:I

    .line 8
    .line 9
    packed-switch v7, :pswitch_data_0

    .line 10
    .line 11
    .line 12
    new-instance v0, Le0/e;

    .line 13
    .line 14
    move-object/from16 v1, p1

    .line 15
    .line 16
    check-cast v1, LY/s;

    .line 17
    .line 18
    invoke-direct {v0, v1}, Le0/e;-><init>(LY/s;)V

    .line 19
    .line 20
    .line 21
    return-object v0

    .line 22
    :pswitch_0
    move-object/from16 v0, p1

    .line 23
    .line 24
    check-cast v0, LV/q;

    .line 25
    .line 26
    new-instance v1, Ljava/lang/StringBuilder;

    .line 27
    .line 28
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 29
    .line 30
    .line 31
    iget-object v2, v0, LV/q;->a:Ljava/lang/String;

    .line 32
    .line 33
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 34
    .line 35
    .line 36
    const-string v2, ": "

    .line 37
    .line 38
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 39
    .line 40
    .line 41
    iget-object v0, v0, LV/q;->b:Ljava/lang/String;

    .line 42
    .line 43
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 44
    .line 45
    .line 46
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    return-object v0

    .line 51
    :pswitch_1
    move-object/from16 v0, p1

    .line 52
    .line 53
    check-cast v0, LS0/a;

    .line 54
    .line 55
    iget-wide v0, v0, LS0/a;->b:J

    .line 56
    .line 57
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    .line 58
    .line 59
    .line 60
    .line 61
    .line 62
    cmp-long v4, v0, v2

    .line 63
    .line 64
    if-nez v4, :cond_0

    .line 65
    .line 66
    const-wide/16 v0, 0x0

    .line 67
    .line 68
    :cond_0
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 69
    .line 70
    .line 71
    move-result-object v0

    .line 72
    return-object v0

    .line 73
    :pswitch_2
    move-object/from16 v7, p1

    .line 74
    .line 75
    check-cast v7, LX/b;

    .line 76
    .line 77
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 78
    .line 79
    .line 80
    new-instance v8, Landroid/os/Bundle;

    .line 81
    .line 82
    invoke-direct {v8}, Landroid/os/Bundle;-><init>()V

    .line 83
    .line 84
    .line 85
    iget-object v9, v7, LX/b;->a:Ljava/lang/CharSequence;

    .line 86
    .line 87
    if-eqz v9, :cond_5

    .line 88
    .line 89
    sget-object v10, LX/b;->r:Ljava/lang/String;

    .line 90
    .line 91
    invoke-virtual {v8, v10, v9}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 92
    .line 93
    .line 94
    instance-of v10, v9, Landroid/text/Spanned;

    .line 95
    .line 96
    if-eqz v10, :cond_5

    .line 97
    .line 98
    check-cast v9, Landroid/text/Spanned;

    .line 99
    .line 100
    sget-object v10, LX/d;->a:Ljava/lang/String;

    .line 101
    .line 102
    new-instance v10, Ljava/util/ArrayList;

    .line 103
    .line 104
    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 105
    .line 106
    .line 107
    invoke-interface {v9}, Ljava/lang/CharSequence;->length()I

    .line 108
    .line 109
    .line 110
    move-result v11

    .line 111
    const-class v12, LX/g;

    .line 112
    .line 113
    invoke-interface {v9, v4, v11, v12}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    .line 114
    .line 115
    .line 116
    move-result-object v11

    .line 117
    check-cast v11, [LX/g;

    .line 118
    .line 119
    array-length v12, v11

    .line 120
    const/4 v13, 0x0

    .line 121
    :goto_0
    if-ge v13, v12, :cond_1

    .line 122
    .line 123
    aget-object v14, v11, v13

    .line 124
    .line 125
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 126
    .line 127
    .line 128
    new-instance v15, Landroid/os/Bundle;

    .line 129
    .line 130
    invoke-direct {v15}, Landroid/os/Bundle;-><init>()V

    .line 131
    .line 132
    .line 133
    sget-object v0, LX/g;->c:Ljava/lang/String;

    .line 134
    .line 135
    iget-object v1, v14, LX/g;->a:Ljava/lang/String;

    .line 136
    .line 137
    invoke-virtual {v15, v0, v1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 138
    .line 139
    .line 140
    sget-object v0, LX/g;->d:Ljava/lang/String;

    .line 141
    .line 142
    iget v1, v14, LX/g;->b:I

    .line 143
    .line 144
    invoke-virtual {v15, v0, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 145
    .line 146
    .line 147
    invoke-static {v9, v14, v5, v15}, LX/d;->a(Landroid/text/Spanned;Ljava/lang/Object;ILandroid/os/Bundle;)Landroid/os/Bundle;

    .line 148
    .line 149
    .line 150
    move-result-object v0

    .line 151
    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 152
    .line 153
    .line 154
    add-int/2addr v13, v5

    .line 155
    goto :goto_0

    .line 156
    :cond_1
    invoke-interface {v9}, Ljava/lang/CharSequence;->length()I

    .line 157
    .line 158
    .line 159
    move-result v0

    .line 160
    const-class v1, LX/h;

    .line 161
    .line 162
    invoke-interface {v9, v4, v0, v1}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    .line 163
    .line 164
    .line 165
    move-result-object v0

    .line 166
    check-cast v0, [LX/h;

    .line 167
    .line 168
    array-length v1, v0

    .line 169
    const/4 v11, 0x0

    .line 170
    :goto_1
    if-ge v11, v1, :cond_2

    .line 171
    .line 172
    aget-object v12, v0, v11

    .line 173
    .line 174
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 175
    .line 176
    .line 177
    new-instance v13, Landroid/os/Bundle;

    .line 178
    .line 179
    invoke-direct {v13}, Landroid/os/Bundle;-><init>()V

    .line 180
    .line 181
    .line 182
    sget-object v14, LX/h;->d:Ljava/lang/String;

    .line 183
    .line 184
    iget v15, v12, LX/h;->a:I

    .line 185
    .line 186
    invoke-virtual {v13, v14, v15}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 187
    .line 188
    .line 189
    sget-object v14, LX/h;->e:Ljava/lang/String;

    .line 190
    .line 191
    iget v15, v12, LX/h;->b:I

    .line 192
    .line 193
    invoke-virtual {v13, v14, v15}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 194
    .line 195
    .line 196
    sget-object v14, LX/h;->f:Ljava/lang/String;

    .line 197
    .line 198
    iget v15, v12, LX/h;->c:I

    .line 199
    .line 200
    invoke-virtual {v13, v14, v15}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 201
    .line 202
    .line 203
    invoke-static {v9, v12, v3, v13}, LX/d;->a(Landroid/text/Spanned;Ljava/lang/Object;ILandroid/os/Bundle;)Landroid/os/Bundle;

    .line 204
    .line 205
    .line 206
    move-result-object v12

    .line 207
    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 208
    .line 209
    .line 210
    add-int/2addr v11, v5

    .line 211
    goto :goto_1

    .line 212
    :cond_2
    invoke-interface {v9}, Ljava/lang/CharSequence;->length()I

    .line 213
    .line 214
    .line 215
    move-result v0

    .line 216
    const-class v1, LX/e;

    .line 217
    .line 218
    invoke-interface {v9, v4, v0, v1}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    .line 219
    .line 220
    .line 221
    move-result-object v0

    .line 222
    check-cast v0, [LX/e;

    .line 223
    .line 224
    array-length v1, v0

    .line 225
    const/4 v3, 0x0

    .line 226
    :goto_2
    if-ge v3, v1, :cond_3

    .line 227
    .line 228
    aget-object v11, v0, v3

    .line 229
    .line 230
    const/4 v12, 0x0

    .line 231
    invoke-static {v9, v11, v2, v12}, LX/d;->a(Landroid/text/Spanned;Ljava/lang/Object;ILandroid/os/Bundle;)Landroid/os/Bundle;

    .line 232
    .line 233
    .line 234
    move-result-object v11

    .line 235
    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 236
    .line 237
    .line 238
    add-int/2addr v3, v5

    .line 239
    goto :goto_2

    .line 240
    :cond_3
    invoke-interface {v9}, Ljava/lang/CharSequence;->length()I

    .line 241
    .line 242
    .line 243
    move-result v0

    .line 244
    const-class v1, LX/i;

    .line 245
    .line 246
    invoke-interface {v9, v4, v0, v1}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    .line 247
    .line 248
    .line 249
    move-result-object v0

    .line 250
    check-cast v0, [LX/i;

    .line 251
    .line 252
    array-length v1, v0

    .line 253
    const/4 v2, 0x0

    .line 254
    :goto_3
    if-ge v2, v1, :cond_4

    .line 255
    .line 256
    aget-object v3, v0, v2

    .line 257
    .line 258
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 259
    .line 260
    .line 261
    new-instance v11, Landroid/os/Bundle;

    .line 262
    .line 263
    invoke-direct {v11}, Landroid/os/Bundle;-><init>()V

    .line 264
    .line 265
    .line 266
    sget-object v12, LX/i;->b:Ljava/lang/String;

    .line 267
    .line 268
    iget-object v13, v3, LX/i;->a:Ljava/lang/String;

    .line 269
    .line 270
    invoke-virtual {v11, v12, v13}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 271
    .line 272
    .line 273
    const/4 v12, 0x4

    .line 274
    invoke-static {v9, v3, v12, v11}, LX/d;->a(Landroid/text/Spanned;Ljava/lang/Object;ILandroid/os/Bundle;)Landroid/os/Bundle;

    .line 275
    .line 276
    .line 277
    move-result-object v3

    .line 278
    invoke-virtual {v10, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 279
    .line 280
    .line 281
    add-int/2addr v2, v5

    .line 282
    goto :goto_3

    .line 283
    :cond_4
    invoke-virtual {v10}, Ljava/util/ArrayList;->isEmpty()Z

    .line 284
    .line 285
    .line 286
    move-result v0

    .line 287
    if-nez v0, :cond_5

    .line 288
    .line 289
    sget-object v0, LX/b;->s:Ljava/lang/String;

    .line 290
    .line 291
    invoke-virtual {v8, v0, v10}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 292
    .line 293
    .line 294
    :cond_5
    sget-object v0, LX/b;->t:Ljava/lang/String;

    .line 295
    .line 296
    iget-object v1, v7, LX/b;->b:Landroid/text/Layout$Alignment;

    .line 297
    .line 298
    invoke-virtual {v8, v0, v1}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 299
    .line 300
    .line 301
    sget-object v0, LX/b;->u:Ljava/lang/String;

    .line 302
    .line 303
    iget-object v1, v7, LX/b;->c:Landroid/text/Layout$Alignment;

    .line 304
    .line 305
    invoke-virtual {v8, v0, v1}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 306
    .line 307
    .line 308
    sget-object v0, LX/b;->x:Ljava/lang/String;

    .line 309
    .line 310
    iget v1, v7, LX/b;->e:F

    .line 311
    .line 312
    invoke-virtual {v8, v0, v1}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 313
    .line 314
    .line 315
    sget-object v0, LX/b;->y:Ljava/lang/String;

    .line 316
    .line 317
    iget v1, v7, LX/b;->f:I

    .line 318
    .line 319
    invoke-virtual {v8, v0, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 320
    .line 321
    .line 322
    sget-object v0, LX/b;->z:Ljava/lang/String;

    .line 323
    .line 324
    iget v1, v7, LX/b;->g:I

    .line 325
    .line 326
    invoke-virtual {v8, v0, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 327
    .line 328
    .line 329
    sget-object v0, LX/b;->A:Ljava/lang/String;

    .line 330
    .line 331
    iget v1, v7, LX/b;->h:F

    .line 332
    .line 333
    invoke-virtual {v8, v0, v1}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 334
    .line 335
    .line 336
    sget-object v0, LX/b;->B:Ljava/lang/String;

    .line 337
    .line 338
    iget v1, v7, LX/b;->i:I

    .line 339
    .line 340
    invoke-virtual {v8, v0, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 341
    .line 342
    .line 343
    sget-object v0, LX/b;->C:Ljava/lang/String;

    .line 344
    .line 345
    iget v1, v7, LX/b;->n:I

    .line 346
    .line 347
    invoke-virtual {v8, v0, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 348
    .line 349
    .line 350
    sget-object v0, LX/b;->D:Ljava/lang/String;

    .line 351
    .line 352
    iget v1, v7, LX/b;->o:F

    .line 353
    .line 354
    invoke-virtual {v8, v0, v1}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 355
    .line 356
    .line 357
    sget-object v0, LX/b;->E:Ljava/lang/String;

    .line 358
    .line 359
    iget v1, v7, LX/b;->j:F

    .line 360
    .line 361
    invoke-virtual {v8, v0, v1}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 362
    .line 363
    .line 364
    sget-object v0, LX/b;->F:Ljava/lang/String;

    .line 365
    .line 366
    iget v1, v7, LX/b;->k:F

    .line 367
    .line 368
    invoke-virtual {v8, v0, v1}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 369
    .line 370
    .line 371
    sget-object v0, LX/b;->H:Ljava/lang/String;

    .line 372
    .line 373
    iget-boolean v1, v7, LX/b;->l:Z

    .line 374
    .line 375
    invoke-virtual {v8, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 376
    .line 377
    .line 378
    sget-object v0, LX/b;->G:Ljava/lang/String;

    .line 379
    .line 380
    iget v1, v7, LX/b;->m:I

    .line 381
    .line 382
    invoke-virtual {v8, v0, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 383
    .line 384
    .line 385
    sget-object v0, LX/b;->I:Ljava/lang/String;

    .line 386
    .line 387
    iget v1, v7, LX/b;->p:I

    .line 388
    .line 389
    invoke-virtual {v8, v0, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 390
    .line 391
    .line 392
    sget-object v0, LX/b;->J:Ljava/lang/String;

    .line 393
    .line 394
    iget v1, v7, LX/b;->q:F

    .line 395
    .line 396
    invoke-virtual {v8, v0, v1}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 397
    .line 398
    .line 399
    iget-object v0, v7, LX/b;->d:Landroid/graphics/Bitmap;

    .line 400
    .line 401
    if-eqz v0, :cond_6

    .line 402
    .line 403
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    .line 404
    .line 405
    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 406
    .line 407
    .line 408
    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    .line 409
    .line 410
    invoke-virtual {v0, v2, v4, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 411
    .line 412
    .line 413
    move-result v0

    .line 414
    invoke-static {v0}, LY/l;->i(Z)V

    .line 415
    .line 416
    .line 417
    sget-object v0, LX/b;->w:Ljava/lang/String;

    .line 418
    .line 419
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 420
    .line 421
    .line 422
    move-result-object v1

    .line 423
    invoke-virtual {v8, v0, v1}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 424
    .line 425
    .line 426
    :cond_6
    return-object v8

    .line 427
    :pswitch_3
    const/4 v12, 0x0

    .line 428
    move-object/from16 v0, p1

    .line 429
    .line 430
    check-cast v0, Landroid/os/Bundle;

    .line 431
    .line 432
    sget-object v1, LX/b;->r:Ljava/lang/String;

    .line 433
    .line 434
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    .line 435
    .line 436
    .line 437
    move-result-object v1

    .line 438
    if-eqz v1, :cond_c

    .line 439
    .line 440
    sget-object v7, LX/b;->s:Ljava/lang/String;

    .line 441
    .line 442
    invoke-virtual {v0, v7}, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    .line 443
    .line 444
    .line 445
    move-result-object v7

    .line 446
    if-eqz v7, :cond_b

    .line 447
    .line 448
    invoke-static {v1}, Landroid/text/SpannableString;->valueOf(Ljava/lang/CharSequence;)Landroid/text/SpannableString;

    .line 449
    .line 450
    .line 451
    move-result-object v1

    .line 452
    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 453
    .line 454
    .line 455
    move-result-object v7

    .line 456
    :goto_4
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    .line 457
    .line 458
    .line 459
    move-result v8

    .line 460
    if-eqz v8, :cond_b

    .line 461
    .line 462
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 463
    .line 464
    .line 465
    move-result-object v8

    .line 466
    check-cast v8, Landroid/os/Bundle;

    .line 467
    .line 468
    sget-object v9, LX/d;->a:Ljava/lang/String;

    .line 469
    .line 470
    invoke-virtual {v8, v9}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    .line 471
    .line 472
    .line 473
    move-result v9

    .line 474
    sget-object v10, LX/d;->b:Ljava/lang/String;

    .line 475
    .line 476
    invoke-virtual {v8, v10}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    .line 477
    .line 478
    .line 479
    move-result v10

    .line 480
    sget-object v11, LX/d;->c:Ljava/lang/String;

    .line 481
    .line 482
    invoke-virtual {v8, v11}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    .line 483
    .line 484
    .line 485
    move-result v11

    .line 486
    sget-object v13, LX/d;->d:Ljava/lang/String;

    .line 487
    .line 488
    const/4 v14, -0x1

    .line 489
    invoke-virtual {v8, v13, v14}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    .line 490
    .line 491
    .line 492
    move-result v13

    .line 493
    sget-object v14, LX/d;->e:Ljava/lang/String;

    .line 494
    .line 495
    invoke-virtual {v8, v14}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    .line 496
    .line 497
    .line 498
    move-result-object v8

    .line 499
    if-eq v13, v5, :cond_a

    .line 500
    .line 501
    if-eq v13, v3, :cond_9

    .line 502
    .line 503
    if-eq v13, v2, :cond_8

    .line 504
    .line 505
    const/4 v14, 0x4

    .line 506
    if-eq v13, v14, :cond_7

    .line 507
    .line 508
    goto :goto_5

    .line 509
    :cond_7
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 510
    .line 511
    .line 512
    new-instance v13, LX/i;

    .line 513
    .line 514
    sget-object v15, LX/i;->b:Ljava/lang/String;

    .line 515
    .line 516
    invoke-virtual {v8, v15}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 517
    .line 518
    .line 519
    move-result-object v8

    .line 520
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 521
    .line 522
    .line 523
    invoke-direct {v13, v8}, LX/i;-><init>(Ljava/lang/String;)V

    .line 524
    .line 525
    .line 526
    invoke-interface {v1, v13, v9, v10, v11}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    .line 527
    .line 528
    .line 529
    goto :goto_5

    .line 530
    :cond_8
    const/4 v14, 0x4

    .line 531
    new-instance v8, LX/e;

    .line 532
    .line 533
    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 534
    .line 535
    .line 536
    invoke-interface {v1, v8, v9, v10, v11}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    .line 537
    .line 538
    .line 539
    goto :goto_5

    .line 540
    :cond_9
    const/4 v14, 0x4

    .line 541
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 542
    .line 543
    .line 544
    new-instance v13, LX/h;

    .line 545
    .line 546
    sget-object v15, LX/h;->d:Ljava/lang/String;

    .line 547
    .line 548
    invoke-virtual {v8, v15}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    .line 549
    .line 550
    .line 551
    move-result v15

    .line 552
    sget-object v2, LX/h;->e:Ljava/lang/String;

    .line 553
    .line 554
    invoke-virtual {v8, v2}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    .line 555
    .line 556
    .line 557
    move-result v2

    .line 558
    sget-object v3, LX/h;->f:Ljava/lang/String;

    .line 559
    .line 560
    invoke-virtual {v8, v3}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    .line 561
    .line 562
    .line 563
    move-result v3

    .line 564
    invoke-direct {v13, v15, v2, v3}, LX/h;-><init>(III)V

    .line 565
    .line 566
    .line 567
    invoke-interface {v1, v13, v9, v10, v11}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    .line 568
    .line 569
    .line 570
    goto :goto_5

    .line 571
    :cond_a
    const/4 v14, 0x4

    .line 572
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 573
    .line 574
    .line 575
    new-instance v2, LX/g;

    .line 576
    .line 577
    sget-object v3, LX/g;->c:Ljava/lang/String;

    .line 578
    .line 579
    invoke-virtual {v8, v3}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 580
    .line 581
    .line 582
    move-result-object v3

    .line 583
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 584
    .line 585
    .line 586
    sget-object v13, LX/g;->d:Ljava/lang/String;

    .line 587
    .line 588
    invoke-virtual {v8, v13}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    .line 589
    .line 590
    .line 591
    move-result v8

    .line 592
    invoke-direct {v2, v8, v3}, LX/g;-><init>(ILjava/lang/String;)V

    .line 593
    .line 594
    .line 595
    invoke-interface {v1, v2, v9, v10, v11}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    .line 596
    .line 597
    .line 598
    :goto_5
    const/4 v2, 0x3

    .line 599
    const/4 v3, 0x2

    .line 600
    goto/16 :goto_4

    .line 601
    .line 602
    :cond_b
    move-object/from16 v17, v1

    .line 603
    .line 604
    goto :goto_6

    .line 605
    :cond_c
    move-object/from16 v17, v12

    .line 606
    .line 607
    :goto_6
    sget-object v1, LX/b;->t:Ljava/lang/String;

    .line 608
    .line 609
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    .line 610
    .line 611
    .line 612
    move-result-object v1

    .line 613
    check-cast v1, Landroid/text/Layout$Alignment;

    .line 614
    .line 615
    if-eqz v1, :cond_d

    .line 616
    .line 617
    move-object/from16 v18, v1

    .line 618
    .line 619
    goto :goto_7

    .line 620
    :cond_d
    move-object/from16 v18, v12

    .line 621
    .line 622
    :goto_7
    sget-object v1, LX/b;->u:Ljava/lang/String;

    .line 623
    .line 624
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    .line 625
    .line 626
    .line 627
    move-result-object v1

    .line 628
    check-cast v1, Landroid/text/Layout$Alignment;

    .line 629
    .line 630
    if-eqz v1, :cond_e

    .line 631
    .line 632
    move-object/from16 v19, v1

    .line 633
    .line 634
    goto :goto_8

    .line 635
    :cond_e
    move-object/from16 v19, v12

    .line 636
    .line 637
    :goto_8
    sget-object v1, LX/b;->v:Ljava/lang/String;

    .line 638
    .line 639
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    .line 640
    .line 641
    .line 642
    move-result-object v1

    .line 643
    check-cast v1, Landroid/graphics/Bitmap;

    .line 644
    .line 645
    if-eqz v1, :cond_f

    .line 646
    .line 647
    :goto_9
    move-object/from16 v20, v1

    .line 648
    .line 649
    goto :goto_a

    .line 650
    :cond_f
    sget-object v1, LX/b;->w:Ljava/lang/String;

    .line 651
    .line 652
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    .line 653
    .line 654
    .line 655
    move-result-object v1

    .line 656
    if-eqz v1, :cond_10

    .line 657
    .line 658
    array-length v2, v1

    .line 659
    invoke-static {v1, v4, v2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    .line 660
    .line 661
    .line 662
    move-result-object v1

    .line 663
    goto :goto_9

    .line 664
    :cond_10
    move-object/from16 v20, v12

    .line 665
    .line 666
    :goto_a
    sget-object v1, LX/b;->x:Ljava/lang/String;

    .line 667
    .line 668
    invoke-virtual {v0, v1}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    .line 669
    .line 670
    .line 671
    move-result v2

    .line 672
    const v3, -0x800001

    .line 673
    .line 674
    .line 675
    const/high16 v7, -0x80000000

    .line 676
    .line 677
    if-eqz v2, :cond_11

    .line 678
    .line 679
    sget-object v2, LX/b;->y:Ljava/lang/String;

    .line 680
    .line 681
    invoke-virtual {v0, v2}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    .line 682
    .line 683
    .line 684
    move-result v8

    .line 685
    if-eqz v8, :cond_11

    .line 686
    .line 687
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;)F

    .line 688
    .line 689
    .line 690
    move-result v1

    .line 691
    invoke-virtual {v0, v2}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    .line 692
    .line 693
    .line 694
    move-result v2

    .line 695
    move/from16 v21, v1

    .line 696
    .line 697
    move/from16 v22, v2

    .line 698
    .line 699
    goto :goto_b

    .line 700
    :cond_11
    const v21, -0x800001

    .line 701
    .line 702
    .line 703
    const/high16 v22, -0x80000000

    .line 704
    .line 705
    :goto_b
    sget-object v1, LX/b;->z:Ljava/lang/String;

    .line 706
    .line 707
    invoke-virtual {v0, v1}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    .line 708
    .line 709
    .line 710
    move-result v2

    .line 711
    if-eqz v2, :cond_12

    .line 712
    .line 713
    invoke-virtual {v0, v1}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    .line 714
    .line 715
    .line 716
    move-result v1

    .line 717
    move/from16 v23, v1

    .line 718
    .line 719
    goto :goto_c

    .line 720
    :cond_12
    const/high16 v23, -0x80000000

    .line 721
    .line 722
    :goto_c
    sget-object v1, LX/b;->A:Ljava/lang/String;

    .line 723
    .line 724
    invoke-virtual {v0, v1}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    .line 725
    .line 726
    .line 727
    move-result v2

    .line 728
    if-eqz v2, :cond_13

    .line 729
    .line 730
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;)F

    .line 731
    .line 732
    .line 733
    move-result v1

    .line 734
    move/from16 v24, v1

    .line 735
    .line 736
    goto :goto_d

    .line 737
    :cond_13
    const v24, -0x800001

    .line 738
    .line 739
    .line 740
    :goto_d
    sget-object v1, LX/b;->B:Ljava/lang/String;

    .line 741
    .line 742
    invoke-virtual {v0, v1}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    .line 743
    .line 744
    .line 745
    move-result v2

    .line 746
    if-eqz v2, :cond_14

    .line 747
    .line 748
    invoke-virtual {v0, v1}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    .line 749
    .line 750
    .line 751
    move-result v1

    .line 752
    move/from16 v25, v1

    .line 753
    .line 754
    goto :goto_e

    .line 755
    :cond_14
    const/high16 v25, -0x80000000

    .line 756
    .line 757
    :goto_e
    sget-object v1, LX/b;->D:Ljava/lang/String;

    .line 758
    .line 759
    invoke-virtual {v0, v1}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    .line 760
    .line 761
    .line 762
    move-result v2

    .line 763
    if-eqz v2, :cond_15

    .line 764
    .line 765
    sget-object v2, LX/b;->C:Ljava/lang/String;

    .line 766
    .line 767
    invoke-virtual {v0, v2}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    .line 768
    .line 769
    .line 770
    move-result v8

    .line 771
    if-eqz v8, :cond_15

    .line 772
    .line 773
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;)F

    .line 774
    .line 775
    .line 776
    move-result v1

    .line 777
    invoke-virtual {v0, v2}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    .line 778
    .line 779
    .line 780
    move-result v2

    .line 781
    move/from16 v27, v1

    .line 782
    .line 783
    move/from16 v26, v2

    .line 784
    .line 785
    goto :goto_f

    .line 786
    :cond_15
    const/high16 v26, -0x80000000

    .line 787
    .line 788
    const v27, -0x800001

    .line 789
    .line 790
    .line 791
    :goto_f
    sget-object v1, LX/b;->E:Ljava/lang/String;

    .line 792
    .line 793
    invoke-virtual {v0, v1}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    .line 794
    .line 795
    .line 796
    move-result v2

    .line 797
    if-eqz v2, :cond_16

    .line 798
    .line 799
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;)F

    .line 800
    .line 801
    .line 802
    move-result v1

    .line 803
    move/from16 v28, v1

    .line 804
    .line 805
    goto :goto_10

    .line 806
    :cond_16
    const v28, -0x800001

    .line 807
    .line 808
    .line 809
    :goto_10
    sget-object v1, LX/b;->F:Ljava/lang/String;

    .line 810
    .line 811
    invoke-virtual {v0, v1}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    .line 812
    .line 813
    .line 814
    move-result v2

    .line 815
    if-eqz v2, :cond_17

    .line 816
    .line 817
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;)F

    .line 818
    .line 819
    .line 820
    move-result v1

    .line 821
    move/from16 v29, v1

    .line 822
    .line 823
    goto :goto_11

    .line 824
    :cond_17
    const v29, -0x800001

    .line 825
    .line 826
    .line 827
    :goto_11
    sget-object v1, LX/b;->G:Ljava/lang/String;

    .line 828
    .line 829
    invoke-virtual {v0, v1}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    .line 830
    .line 831
    .line 832
    move-result v2

    .line 833
    if-eqz v2, :cond_18

    .line 834
    .line 835
    invoke-virtual {v0, v1}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    .line 836
    .line 837
    .line 838
    move-result v1

    .line 839
    move/from16 v31, v1

    .line 840
    .line 841
    goto :goto_12

    .line 842
    :cond_18
    const/high16 v1, -0x1000000

    .line 843
    .line 844
    const/4 v5, 0x0

    .line 845
    const/high16 v31, -0x1000000

    .line 846
    .line 847
    :goto_12
    sget-object v1, LX/b;->H:Ljava/lang/String;

    .line 848
    .line 849
    invoke-virtual {v0, v1, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    .line 850
    .line 851
    .line 852
    move-result v1

    .line 853
    if-nez v1, :cond_19

    .line 854
    .line 855
    const/16 v30, 0x0

    .line 856
    .line 857
    goto :goto_13

    .line 858
    :cond_19
    move/from16 v30, v5

    .line 859
    .line 860
    :goto_13
    sget-object v1, LX/b;->I:Ljava/lang/String;

    .line 861
    .line 862
    invoke-virtual {v0, v1}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    .line 863
    .line 864
    .line 865
    move-result v2

    .line 866
    if-eqz v2, :cond_1a

    .line 867
    .line 868
    invoke-virtual {v0, v1}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    .line 869
    .line 870
    .line 871
    move-result v1

    .line 872
    move/from16 v32, v1

    .line 873
    .line 874
    goto :goto_14

    .line 875
    :cond_1a
    const/high16 v32, -0x80000000

    .line 876
    .line 877
    :goto_14
    sget-object v1, LX/b;->J:Ljava/lang/String;

    .line 878
    .line 879
    invoke-virtual {v0, v1}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    .line 880
    .line 881
    .line 882
    move-result v2

    .line 883
    if-eqz v2, :cond_1b

    .line 884
    .line 885
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;)F

    .line 886
    .line 887
    .line 888
    move-result v0

    .line 889
    move/from16 v33, v0

    .line 890
    .line 891
    goto :goto_15

    .line 892
    :cond_1b
    const/4 v0, 0x0

    .line 893
    const/16 v33, 0x0

    .line 894
    .line 895
    :goto_15
    new-instance v0, LX/b;

    .line 896
    .line 897
    move-object/from16 v16, v0

    .line 898
    .line 899
    invoke-direct/range {v16 .. v33}, LX/b;-><init>(Ljava/lang/CharSequence;Landroid/text/Layout$Alignment;Landroid/text/Layout$Alignment;Landroid/graphics/Bitmap;FIIFIIFFFZIIF)V

    .line 900
    .line 901
    .line 902
    return-object v0

    .line 903
    :pswitch_4
    move-object/from16 v0, p1

    .line 904
    .line 905
    check-cast v0, LP0/t;

    .line 906
    .line 907
    return-object v0

    .line 908
    nop

    .line 909
    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public b(Ljava/lang/Object;)V
    .locals 4

    .line 1
    iget v0, p0, LE/j;->g:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    check-cast p1, Le0/j;

    .line 7
    .line 8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    .line 10
    .line 11
    return-void

    .line 12
    :pswitch_0
    check-cast p1, Le0/j;

    .line 13
    .line 14
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 15
    .line 16
    .line 17
    return-void

    .line 18
    :pswitch_1
    check-cast p1, Le0/j;

    .line 19
    .line 20
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :pswitch_2
    check-cast p1, Le0/j;

    .line 25
    .line 26
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 27
    .line 28
    .line 29
    return-void

    .line 30
    :pswitch_3
    check-cast p1, Le0/j;

    .line 31
    .line 32
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 33
    .line 34
    .line 35
    return-void

    .line 36
    :pswitch_4
    check-cast p1, Le0/j;

    .line 37
    .line 38
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 39
    .line 40
    .line 41
    return-void

    .line 42
    :pswitch_5
    check-cast p1, Le0/j;

    .line 43
    .line 44
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 45
    .line 46
    .line 47
    return-void

    .line 48
    :pswitch_6
    check-cast p1, Le0/j;

    .line 49
    .line 50
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 51
    .line 52
    .line 53
    return-void

    .line 54
    :pswitch_7
    check-cast p1, Le0/j;

    .line 55
    .line 56
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 57
    .line 58
    .line 59
    return-void

    .line 60
    :pswitch_8
    check-cast p1, Le0/j;

    .line 61
    .line 62
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 63
    .line 64
    .line 65
    return-void

    .line 66
    :pswitch_9
    check-cast p1, Le0/j;

    .line 67
    .line 68
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 69
    .line 70
    .line 71
    return-void

    .line 72
    :pswitch_a
    check-cast p1, Le0/j;

    .line 73
    .line 74
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 75
    .line 76
    .line 77
    return-void

    .line 78
    :pswitch_b
    check-cast p1, Le0/j;

    .line 79
    .line 80
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 81
    .line 82
    .line 83
    return-void

    .line 84
    :pswitch_c
    check-cast p1, Le0/j;

    .line 85
    .line 86
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 87
    .line 88
    .line 89
    return-void

    .line 90
    :pswitch_d
    check-cast p1, Le0/j;

    .line 91
    .line 92
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 93
    .line 94
    .line 95
    return-void

    .line 96
    :pswitch_e
    check-cast p1, Le0/j;

    .line 97
    .line 98
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 99
    .line 100
    .line 101
    return-void

    .line 102
    :pswitch_f
    check-cast p1, Le0/j;

    .line 103
    .line 104
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 105
    .line 106
    .line 107
    return-void

    .line 108
    :pswitch_10
    check-cast p1, LV/L;

    .line 109
    .line 110
    invoke-interface {p1}, LV/L;->o()V

    .line 111
    .line 112
    .line 113
    return-void

    .line 114
    :pswitch_11
    check-cast p1, LV/L;

    .line 115
    .line 116
    new-instance v0, LM1/d;

    .line 117
    .line 118
    const-string v1, "Player release timed out."

    .line 119
    .line 120
    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 121
    .line 122
    .line 123
    new-instance v1, Ld0/n;

    .line 124
    .line 125
    const/4 v2, 0x2

    .line 126
    const/16 v3, 0x3eb

    .line 127
    .line 128
    invoke-direct {v1, v2, v0, v3}, Ld0/n;-><init>(ILjava/lang/Exception;I)V

    .line 129
    .line 130
    .line 131
    invoke-interface {p1, v1}, LV/L;->t(LV/H;)V

    .line 132
    .line 133
    .line 134
    return-void

    .line 135
    :pswitch_data_0
    .packed-switch 0xa
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public c(Ljava/lang/Object;LV/m;)V
    .locals 0

    .line 1
    check-cast p1, Le0/j;

    return-void
.end method
