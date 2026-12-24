.class public final LR/q;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, LR/q;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 14

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x1

    .line 3
    const/4 v2, 0x0

    .line 4
    iget v3, p0, LR/q;->a:I

    .line 5
    .line 6
    packed-switch v3, :pswitch_data_0

    .line 7
    .line 8
    .line 9
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-static {v0}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 17
    .line 18
    .line 19
    move-result v3

    .line 20
    new-instance v4, Ljava/util/LinkedHashMap;

    .line 21
    .line 22
    invoke-direct {v4, v3}, Ljava/util/LinkedHashMap;-><init>(I)V

    .line 23
    .line 24
    .line 25
    :goto_0
    if-ge v2, v3, :cond_0

    .line 26
    .line 27
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v5

    .line 31
    invoke-static {v5}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v6

    .line 38
    invoke-static {v6}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 39
    .line 40
    .line 41
    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    add-int/2addr v2, v1

    .line 45
    goto :goto_0

    .line 46
    :cond_0
    new-instance p1, Lv1/b;

    .line 47
    .line 48
    invoke-direct {p1, v0, v4}, Lv1/b;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    .line 49
    .line 50
    .line 51
    return-object p1

    .line 52
    :pswitch_0
    new-instance v0, Ln/O;

    .line 53
    .line 54
    invoke-direct {v0, p1}, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcel;)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    .line 58
    .line 59
    .line 60
    move-result p1

    .line 61
    if-eqz p1, :cond_1

    .line 62
    .line 63
    goto :goto_1

    .line 64
    :cond_1
    const/4 v1, 0x0

    .line 65
    :goto_1
    iput-boolean v1, v0, Ln/O;->g:Z

    .line 66
    .line 67
    return-object v0

    .line 68
    :pswitch_1
    new-instance v0, Landroidx/versionedparcelable/ParcelImpl;

    .line 69
    .line 70
    invoke-direct {v0, p1}, Landroidx/versionedparcelable/ParcelImpl;-><init>(Landroid/os/Parcel;)V

    .line 71
    .line 72
    .line 73
    return-object v0

    .line 74
    :pswitch_2
    new-instance v0, Lh1/a0;

    .line 75
    .line 76
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 77
    .line 78
    .line 79
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 80
    .line 81
    .line 82
    move-result v3

    .line 83
    iput v3, v0, Lh1/a0;->g:I

    .line 84
    .line 85
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 86
    .line 87
    .line 88
    move-result v3

    .line 89
    iput v3, v0, Lh1/a0;->h:I

    .line 90
    .line 91
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 92
    .line 93
    .line 94
    move-result v3

    .line 95
    iput v3, v0, Lh1/a0;->i:I

    .line 96
    .line 97
    if-lez v3, :cond_2

    .line 98
    .line 99
    new-array v3, v3, [I

    .line 100
    .line 101
    iput-object v3, v0, Lh1/a0;->j:[I

    .line 102
    .line 103
    invoke-virtual {p1, v3}, Landroid/os/Parcel;->readIntArray([I)V

    .line 104
    .line 105
    .line 106
    :cond_2
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 107
    .line 108
    .line 109
    move-result v3

    .line 110
    iput v3, v0, Lh1/a0;->k:I

    .line 111
    .line 112
    if-lez v3, :cond_3

    .line 113
    .line 114
    new-array v3, v3, [I

    .line 115
    .line 116
    iput-object v3, v0, Lh1/a0;->l:[I

    .line 117
    .line 118
    invoke-virtual {p1, v3}, Landroid/os/Parcel;->readIntArray([I)V

    .line 119
    .line 120
    .line 121
    :cond_3
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 122
    .line 123
    .line 124
    move-result v3

    .line 125
    if-ne v3, v1, :cond_4

    .line 126
    .line 127
    const/4 v3, 0x1

    .line 128
    goto :goto_2

    .line 129
    :cond_4
    const/4 v3, 0x0

    .line 130
    :goto_2
    iput-boolean v3, v0, Lh1/a0;->n:Z

    .line 131
    .line 132
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 133
    .line 134
    .line 135
    move-result v3

    .line 136
    if-ne v3, v1, :cond_5

    .line 137
    .line 138
    const/4 v3, 0x1

    .line 139
    goto :goto_3

    .line 140
    :cond_5
    const/4 v3, 0x0

    .line 141
    :goto_3
    iput-boolean v3, v0, Lh1/a0;->o:Z

    .line 142
    .line 143
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 144
    .line 145
    .line 146
    move-result v3

    .line 147
    if-ne v3, v1, :cond_6

    .line 148
    .line 149
    goto :goto_4

    .line 150
    :cond_6
    const/4 v1, 0x0

    .line 151
    :goto_4
    iput-boolean v1, v0, Lh1/a0;->p:Z

    .line 152
    .line 153
    const-class v1, Lh1/Z;

    .line 154
    .line 155
    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    .line 156
    .line 157
    .line 158
    move-result-object v1

    .line 159
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readArrayList(Ljava/lang/ClassLoader;)Ljava/util/ArrayList;

    .line 160
    .line 161
    .line 162
    move-result-object p1

    .line 163
    iput-object p1, v0, Lh1/a0;->m:Ljava/util/ArrayList;

    .line 164
    .line 165
    return-object v0

    .line 166
    :pswitch_3
    new-instance v0, Lh1/Z;

    .line 167
    .line 168
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 169
    .line 170
    .line 171
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 172
    .line 173
    .line 174
    move-result v3

    .line 175
    iput v3, v0, Lh1/Z;->g:I

    .line 176
    .line 177
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 178
    .line 179
    .line 180
    move-result v3

    .line 181
    iput v3, v0, Lh1/Z;->h:I

    .line 182
    .line 183
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 184
    .line 185
    .line 186
    move-result v3

    .line 187
    if-ne v3, v1, :cond_7

    .line 188
    .line 189
    goto :goto_5

    .line 190
    :cond_7
    const/4 v1, 0x0

    .line 191
    :goto_5
    iput-boolean v1, v0, Lh1/Z;->j:Z

    .line 192
    .line 193
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 194
    .line 195
    .line 196
    move-result v1

    .line 197
    if-lez v1, :cond_8

    .line 198
    .line 199
    new-array v1, v1, [I

    .line 200
    .line 201
    iput-object v1, v0, Lh1/Z;->i:[I

    .line 202
    .line 203
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readIntArray([I)V

    .line 204
    .line 205
    .line 206
    :cond_8
    return-object v0

    .line 207
    :pswitch_4
    new-instance v0, Lh1/t;

    .line 208
    .line 209
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 210
    .line 211
    .line 212
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 213
    .line 214
    .line 215
    move-result v3

    .line 216
    iput v3, v0, Lh1/t;->g:I

    .line 217
    .line 218
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 219
    .line 220
    .line 221
    move-result v3

    .line 222
    iput v3, v0, Lh1/t;->h:I

    .line 223
    .line 224
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 225
    .line 226
    .line 227
    move-result p1

    .line 228
    if-ne p1, v1, :cond_9

    .line 229
    .line 230
    goto :goto_6

    .line 231
    :cond_9
    const/4 v1, 0x0

    .line 232
    :goto_6
    iput-boolean v1, v0, Lh1/t;->i:Z

    .line 233
    .line 234
    return-object v0

    .line 235
    :pswitch_5
    new-instance v0, Lh0/r;

    .line 236
    .line 237
    invoke-direct {v0, p1}, Lh0/r;-><init>(Landroid/os/Parcel;)V

    .line 238
    .line 239
    .line 240
    return-object v0

    .line 241
    :pswitch_6
    new-instance v0, Lh0/s;

    .line 242
    .line 243
    invoke-direct {v0, p1}, Lh0/s;-><init>(Landroid/os/Parcel;)V

    .line 244
    .line 245
    .line 246
    return-object v0

    .line 247
    :pswitch_7
    const-string v1, "parcel"

    .line 248
    .line 249
    invoke-static {p1, v1}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 250
    .line 251
    .line 252
    new-instance v1, Ld/a;

    .line 253
    .line 254
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 255
    .line 256
    .line 257
    move-result v2

    .line 258
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 259
    .line 260
    .line 261
    move-result v3

    .line 262
    if-nez v3, :cond_a

    .line 263
    .line 264
    goto :goto_7

    .line 265
    :cond_a
    sget-object v0, Landroid/content/Intent;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 266
    .line 267
    invoke-interface {v0, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    .line 268
    .line 269
    .line 270
    move-result-object p1

    .line 271
    move-object v0, p1

    .line 272
    check-cast v0, Landroid/content/Intent;

    .line 273
    .line 274
    :goto_7
    invoke-direct {v1, v0, v2}, Ld/a;-><init>(Landroid/content/Intent;I)V

    .line 275
    .line 276
    .line 277
    return-object v1

    .line 278
    :pswitch_8
    new-instance v0, Landroid/support/v4/media/RatingCompat;

    .line 279
    .line 280
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 281
    .line 282
    .line 283
    move-result v1

    .line 284
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    .line 285
    .line 286
    .line 287
    move-result p1

    .line 288
    invoke-direct {v0, v1, p1}, Landroid/support/v4/media/RatingCompat;-><init>(IF)V

    .line 289
    .line 290
    .line 291
    return-object v0

    .line 292
    :pswitch_9
    new-instance v0, Landroid/support/v4/media/MediaMetadataCompat;

    .line 293
    .line 294
    invoke-direct {v0, p1}, Landroid/support/v4/media/MediaMetadataCompat;-><init>(Landroid/os/Parcel;)V

    .line 295
    .line 296
    .line 297
    return-object v0

    .line 298
    :pswitch_a
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 299
    .line 300
    sget-object v2, Landroid/media/MediaDescription;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 301
    .line 302
    invoke-interface {v2, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    .line 303
    .line 304
    .line 305
    move-result-object p1

    .line 306
    if-eqz p1, :cond_11

    .line 307
    .line 308
    check-cast p1, Landroid/media/MediaDescription;

    .line 309
    .line 310
    invoke-static {p1}, Landroid/support/v4/media/a;->g(Landroid/media/MediaDescription;)Ljava/lang/String;

    .line 311
    .line 312
    .line 313
    move-result-object v3

    .line 314
    invoke-static {p1}, Landroid/support/v4/media/a;->i(Landroid/media/MediaDescription;)Ljava/lang/CharSequence;

    .line 315
    .line 316
    .line 317
    move-result-object v4

    .line 318
    invoke-static {p1}, Landroid/support/v4/media/a;->h(Landroid/media/MediaDescription;)Ljava/lang/CharSequence;

    .line 319
    .line 320
    .line 321
    move-result-object v5

    .line 322
    invoke-static {p1}, Landroid/support/v4/media/a;->c(Landroid/media/MediaDescription;)Ljava/lang/CharSequence;

    .line 323
    .line 324
    .line 325
    move-result-object v6

    .line 326
    invoke-static {p1}, Landroid/support/v4/media/a;->e(Landroid/media/MediaDescription;)Landroid/graphics/Bitmap;

    .line 327
    .line 328
    .line 329
    move-result-object v7

    .line 330
    invoke-static {p1}, Landroid/support/v4/media/a;->f(Landroid/media/MediaDescription;)Landroid/net/Uri;

    .line 331
    .line 332
    .line 333
    move-result-object v8

    .line 334
    invoke-static {p1}, Landroid/support/v4/media/a;->d(Landroid/media/MediaDescription;)Landroid/os/Bundle;

    .line 335
    .line 336
    .line 337
    move-result-object v2

    .line 338
    if-eqz v2, :cond_b

    .line 339
    .line 340
    invoke-static {v2}, Landroid/support/v4/media/session/b;->d0(Landroid/os/Bundle;)Landroid/os/Bundle;

    .line 341
    .line 342
    .line 343
    move-result-object v2

    .line 344
    :cond_b
    const-string v9, "android.support.v4.media.description.MEDIA_URI"

    .line 345
    .line 346
    if-eqz v2, :cond_c

    .line 347
    .line 348
    invoke-virtual {v2, v9}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    .line 349
    .line 350
    .line 351
    move-result-object v10

    .line 352
    check-cast v10, Landroid/net/Uri;

    .line 353
    .line 354
    goto :goto_8

    .line 355
    :cond_c
    move-object v10, v0

    .line 356
    :goto_8
    if-eqz v10, :cond_e

    .line 357
    .line 358
    const-string v11, "android.support.v4.media.description.NULL_BUNDLE_FLAG"

    .line 359
    .line 360
    invoke-virtual {v2, v11}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    .line 361
    .line 362
    .line 363
    move-result v12

    .line 364
    if-eqz v12, :cond_d

    .line 365
    .line 366
    invoke-virtual {v2}, Landroid/os/BaseBundle;->size()I

    .line 367
    .line 368
    .line 369
    move-result v12

    .line 370
    const/4 v13, 0x2

    .line 371
    if-ne v12, v13, :cond_d

    .line 372
    .line 373
    move-object v9, v0

    .line 374
    goto :goto_9

    .line 375
    :cond_d
    invoke-virtual {v2, v9}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    .line 376
    .line 377
    .line 378
    invoke-virtual {v2, v11}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    .line 379
    .line 380
    .line 381
    :cond_e
    move-object v9, v2

    .line 382
    :goto_9
    if-eqz v10, :cond_f

    .line 383
    .line 384
    goto :goto_a

    .line 385
    :cond_f
    const/16 v2, 0x17

    .line 386
    .line 387
    if-lt v1, v2, :cond_10

    .line 388
    .line 389
    invoke-static {p1}, Landroid/support/v4/media/b;->a(Landroid/media/MediaDescription;)Landroid/net/Uri;

    .line 390
    .line 391
    .line 392
    move-result-object v0

    .line 393
    :cond_10
    move-object v10, v0

    .line 394
    :goto_a
    new-instance v0, Landroid/support/v4/media/MediaDescriptionCompat;

    .line 395
    .line 396
    move-object v2, v0

    .line 397
    invoke-direct/range {v2 .. v10}, Landroid/support/v4/media/MediaDescriptionCompat;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/graphics/Bitmap;Landroid/net/Uri;Landroid/os/Bundle;Landroid/net/Uri;)V

    .line 398
    .line 399
    .line 400
    iput-object p1, v0, Landroid/support/v4/media/MediaDescriptionCompat;->o:Landroid/media/MediaDescription;

    .line 401
    .line 402
    :cond_11
    return-object v0

    .line 403
    :pswitch_b
    new-instance v0, Landroid/support/v4/media/MediaBrowserCompat$MediaItem;

    .line 404
    .line 405
    invoke-direct {v0, p1}, Landroid/support/v4/media/MediaBrowserCompat$MediaItem;-><init>(Landroid/os/Parcel;)V

    .line 406
    .line 407
    .line 408
    return-object v0

    .line 409
    :pswitch_c
    new-instance v1, La/d;

    .line 410
    .line 411
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 412
    .line 413
    .line 414
    invoke-virtual {p1}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    .line 415
    .line 416
    .line 417
    move-result-object p1

    .line 418
    sget v2, La/c;->c:I

    .line 419
    .line 420
    if-nez p1, :cond_12

    .line 421
    .line 422
    goto :goto_b

    .line 423
    :cond_12
    sget-object v0, La/b;->a:Ljava/lang/String;

    .line 424
    .line 425
    invoke-interface {p1, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    .line 426
    .line 427
    .line 428
    move-result-object v0

    .line 429
    if-eqz v0, :cond_13

    .line 430
    .line 431
    instance-of v2, v0, La/b;

    .line 432
    .line 433
    if-eqz v2, :cond_13

    .line 434
    .line 435
    check-cast v0, La/b;

    .line 436
    .line 437
    goto :goto_b

    .line 438
    :cond_13
    new-instance v0, La/a;

    .line 439
    .line 440
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 441
    .line 442
    .line 443
    iput-object p1, v0, La/a;->b:Landroid/os/IBinder;

    .line 444
    .line 445
    :goto_b
    iput-object v0, v1, La/d;->g:La/b;

    .line 446
    .line 447
    return-object v1

    .line 448
    :pswitch_d
    new-instance v0, LZ/f;

    .line 449
    .line 450
    invoke-direct {v0, p1}, LZ/f;-><init>(Landroid/os/Parcel;)V

    .line 451
    .line 452
    .line 453
    return-object v0

    .line 454
    :pswitch_e
    new-instance v0, LZ/e;

    .line 455
    .line 456
    invoke-direct {v0, p1}, LZ/e;-><init>(Landroid/os/Parcel;)V

    .line 457
    .line 458
    .line 459
    return-object v0

    .line 460
    :pswitch_f
    new-instance v0, LZ/a;

    .line 461
    .line 462
    invoke-direct {v0, p1}, LZ/a;-><init>(Landroid/os/Parcel;)V

    .line 463
    .line 464
    .line 465
    return-object v0

    .line 466
    :pswitch_10
    new-instance v0, LV/O;

    .line 467
    .line 468
    invoke-direct {v0, p1}, LV/O;-><init>(Landroid/os/Parcel;)V

    .line 469
    .line 470
    .line 471
    return-object v0

    .line 472
    :pswitch_11
    new-instance v0, LV/E;

    .line 473
    .line 474
    invoke-direct {v0, p1}, LV/E;-><init>(Landroid/os/Parcel;)V

    .line 475
    .line 476
    .line 477
    return-object v0

    .line 478
    :pswitch_12
    new-instance v0, LV/i;

    .line 479
    .line 480
    invoke-direct {v0, p1}, LV/i;-><init>(Landroid/os/Parcel;)V

    .line 481
    .line 482
    .line 483
    return-object v0

    .line 484
    :pswitch_13
    new-instance v0, LV/j;

    .line 485
    .line 486
    invoke-direct {v0, p1}, LV/j;-><init>(Landroid/os/Parcel;)V

    .line 487
    .line 488
    .line 489
    return-object v0

    .line 490
    :pswitch_14
    new-instance v0, LR/v;

    .line 491
    .line 492
    invoke-direct {v0, p1}, LR/v;-><init>(Landroid/os/Parcel;)V

    .line 493
    .line 494
    .line 495
    return-object v0

    .line 496
    :pswitch_15
    new-instance v1, LR/t;

    .line 497
    .line 498
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 499
    .line 500
    .line 501
    iput-object v0, v1, LR/t;->k:Ljava/lang/String;

    .line 502
    .line 503
    new-instance v0, Ljava/util/ArrayList;

    .line 504
    .line 505
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 506
    .line 507
    .line 508
    iput-object v0, v1, LR/t;->l:Ljava/util/ArrayList;

    .line 509
    .line 510
    new-instance v0, Ljava/util/ArrayList;

    .line 511
    .line 512
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 513
    .line 514
    .line 515
    iput-object v0, v1, LR/t;->m:Ljava/util/ArrayList;

    .line 516
    .line 517
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    .line 518
    .line 519
    .line 520
    move-result-object v0

    .line 521
    iput-object v0, v1, LR/t;->g:Ljava/util/ArrayList;

    .line 522
    .line 523
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    .line 524
    .line 525
    .line 526
    move-result-object v0

    .line 527
    iput-object v0, v1, LR/t;->h:Ljava/util/ArrayList;

    .line 528
    .line 529
    sget-object v0, LR/b;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 530
    .line 531
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    .line 532
    .line 533
    .line 534
    move-result-object v0

    .line 535
    check-cast v0, [LR/b;

    .line 536
    .line 537
    iput-object v0, v1, LR/t;->i:[LR/b;

    .line 538
    .line 539
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 540
    .line 541
    .line 542
    move-result v0

    .line 543
    iput v0, v1, LR/t;->j:I

    .line 544
    .line 545
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 546
    .line 547
    .line 548
    move-result-object v0

    .line 549
    iput-object v0, v1, LR/t;->k:Ljava/lang/String;

    .line 550
    .line 551
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    .line 552
    .line 553
    .line 554
    move-result-object v0

    .line 555
    iput-object v0, v1, LR/t;->l:Ljava/util/ArrayList;

    .line 556
    .line 557
    sget-object v0, LR/c;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 558
    .line 559
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 560
    .line 561
    .line 562
    move-result-object v0

    .line 563
    iput-object v0, v1, LR/t;->m:Ljava/util/ArrayList;

    .line 564
    .line 565
    sget-object v0, LR/r;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 566
    .line 567
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 568
    .line 569
    .line 570
    move-result-object p1

    .line 571
    iput-object p1, v1, LR/t;->n:Ljava/util/ArrayList;

    .line 572
    .line 573
    return-object v1

    .line 574
    :pswitch_16
    new-instance v0, LR/r;

    .line 575
    .line 576
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 577
    .line 578
    .line 579
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 580
    .line 581
    .line 582
    move-result-object v1

    .line 583
    iput-object v1, v0, LR/r;->g:Ljava/lang/String;

    .line 584
    .line 585
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 586
    .line 587
    .line 588
    move-result p1

    .line 589
    iput p1, v0, LR/r;->h:I

    .line 590
    .line 591
    return-object v0

    .line 592
    nop

    .line 593
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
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

.method public final newArray(I)[Ljava/lang/Object;
    .locals 1

    .line 1
    iget v0, p0, LR/q;->a:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    new-array p1, p1, [Lv1/b;

    .line 7
    .line 8
    return-object p1

    .line 9
    :pswitch_0
    new-array p1, p1, [Ln/O;

    .line 10
    .line 11
    return-object p1

    .line 12
    :pswitch_1
    new-array p1, p1, [Landroidx/versionedparcelable/ParcelImpl;

    .line 13
    .line 14
    return-object p1

    .line 15
    :pswitch_2
    new-array p1, p1, [Lh1/a0;

    .line 16
    .line 17
    return-object p1

    .line 18
    :pswitch_3
    new-array p1, p1, [Lh1/Z;

    .line 19
    .line 20
    return-object p1

    .line 21
    :pswitch_4
    new-array p1, p1, [Lh1/t;

    .line 22
    .line 23
    return-object p1

    .line 24
    :pswitch_5
    new-array p1, p1, [Lh0/r;

    .line 25
    .line 26
    return-object p1

    .line 27
    :pswitch_6
    new-array p1, p1, [Lh0/s;

    .line 28
    .line 29
    return-object p1

    .line 30
    :pswitch_7
    new-array p1, p1, [Ld/a;

    .line 31
    .line 32
    return-object p1

    .line 33
    :pswitch_8
    new-array p1, p1, [Landroid/support/v4/media/RatingCompat;

    .line 34
    .line 35
    return-object p1

    .line 36
    :pswitch_9
    new-array p1, p1, [Landroid/support/v4/media/MediaMetadataCompat;

    .line 37
    .line 38
    return-object p1

    .line 39
    :pswitch_a
    new-array p1, p1, [Landroid/support/v4/media/MediaDescriptionCompat;

    .line 40
    .line 41
    return-object p1

    .line 42
    :pswitch_b
    new-array p1, p1, [Landroid/support/v4/media/MediaBrowserCompat$MediaItem;

    .line 43
    .line 44
    return-object p1

    .line 45
    :pswitch_c
    new-array p1, p1, [La/d;

    .line 46
    .line 47
    return-object p1

    .line 48
    :pswitch_d
    new-array p1, p1, [LZ/f;

    .line 49
    .line 50
    return-object p1

    .line 51
    :pswitch_e
    new-array p1, p1, [LZ/e;

    .line 52
    .line 53
    return-object p1

    .line 54
    :pswitch_f
    new-array p1, p1, [LZ/a;

    .line 55
    .line 56
    return-object p1

    .line 57
    :pswitch_10
    new-array p1, p1, [LV/O;

    .line 58
    .line 59
    return-object p1

    .line 60
    :pswitch_11
    new-array p1, p1, [LV/E;

    .line 61
    .line 62
    return-object p1

    .line 63
    :pswitch_12
    new-array p1, p1, [LV/i;

    .line 64
    .line 65
    return-object p1

    .line 66
    :pswitch_13
    new-array p1, p1, [LV/j;

    .line 67
    .line 68
    return-object p1

    .line 69
    :pswitch_14
    new-array p1, p1, [LR/v;

    .line 70
    .line 71
    return-object p1

    .line 72
    :pswitch_15
    new-array p1, p1, [LR/t;

    .line 73
    .line 74
    return-object p1

    .line 75
    :pswitch_16
    new-array p1, p1, [LR/r;

    .line 76
    .line 77
    return-object p1

    .line 78
    nop

    .line 79
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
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
