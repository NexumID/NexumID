.class public final Lcom/djchany/iptv/ui/PlayerActivity;
.super Lh/l;
.source "SourceFile"


# static fields
.field public static final synthetic Q:I


# instance fields
.field public E:Landroidx/media3/ui/PlayerView;

.field public F:Landroid/widget/TextView;

.field public G:Landroid/widget/TextView;

.field public H:Ld0/D;

.field public I:Ljava/lang/Object;

.field public J:I

.field public K:I

.field public L:I

.field public final M:Landroid/os/Handler;

.field public final N:LB/b;

.field public final O:LE1/O;

.field public final P:LE1/F;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Lh/l;-><init>()V

    .line 2
    .line 3
    .line 4
    sget-object v0, LN1/r;->g:LN1/r;

    .line 5
    .line 6
    iput-object v0, p0, Lcom/djchany/iptv/ui/PlayerActivity;->I:Ljava/lang/Object;

    .line 7
    .line 8
    new-instance v0, Landroid/os/Handler;

    .line 9
    .line 10
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 15
    .line 16
    .line 17
    iput-object v0, p0, Lcom/djchany/iptv/ui/PlayerActivity;->M:Landroid/os/Handler;

    .line 18
    .line 19
    new-instance v0, LB/b;

    .line 20
    .line 21
    const/4 v1, 0x1

    .line 22
    invoke-direct {v0, v1, p0}, LB/b;-><init>(ILjava/lang/Object;)V

    .line 23
    .line 24
    .line 25
    iput-object v0, p0, Lcom/djchany/iptv/ui/PlayerActivity;->N:LB/b;

    .line 26
    .line 27
    new-instance v0, LE1/O;

    .line 28
    .line 29
    const/4 v1, 0x0

    .line 30
    invoke-direct {v0, p0, v1}, LE1/O;-><init>(Lcom/djchany/iptv/ui/PlayerActivity;I)V

    .line 31
    .line 32
    .line 33
    iput-object v0, p0, Lcom/djchany/iptv/ui/PlayerActivity;->O:LE1/O;

    .line 34
    .line 35
    new-instance v0, LE1/F;

    .line 36
    .line 37
    const/4 v1, 0x1

    .line 38
    invoke-direct {v0, p0, v1}, LE1/F;-><init>(Lh/l;I)V

    .line 39
    .line 40
    .line 41
    iput-object v0, p0, Lcom/djchany/iptv/ui/PlayerActivity;->P:LE1/F;

    .line 42
    .line 43
    return-void
.end method


# virtual methods
.method public final dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 10

    .line 1
    const-string v0, "event"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/djchany/iptv/ui/PlayerActivity;->H:Ld0/D;

    .line 7
    .line 8
    if-nez v0, :cond_0

    .line 9
    .line 10
    invoke-super {p0, p1}, Lh/l;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    .line 11
    .line 12
    .line 13
    move-result p1

    .line 14
    return p1

    .line 15
    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    if-nez v0, :cond_28

    .line 20
    .line 21
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    const/4 v1, 0x3

    .line 26
    const-wide/16 v2, 0x7530

    .line 27
    .line 28
    if-le v0, v1, :cond_1

    .line 29
    .line 30
    move-wide v4, v2

    .line 31
    goto :goto_0

    .line 32
    :cond_1
    const-wide/16 v4, 0x2710

    .line 33
    .line 34
    :goto_0
    iget-object v0, p0, Lcom/djchany/iptv/ui/PlayerActivity;->E:Landroidx/media3/ui/PlayerView;

    .line 35
    .line 36
    const/4 v6, 0x0

    .line 37
    const-string v7, "playerView"

    .line 38
    .line 39
    if-eqz v0, :cond_27

    .line 40
    .line 41
    const/4 v8, 0x1

    .line 42
    iget-object v0, v0, Landroidx/media3/ui/PlayerView;->r:Le1/r;

    .line 43
    .line 44
    if-eqz v0, :cond_2

    .line 45
    .line 46
    invoke-virtual {v0}, Le1/r;->g()Z

    .line 47
    .line 48
    .line 49
    move-result v0

    .line 50
    if-eqz v0, :cond_2

    .line 51
    .line 52
    goto :goto_1

    .line 53
    :cond_2
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 54
    .line 55
    .line 56
    move-result v0

    .line 57
    const/16 v9, 0x15

    .line 58
    .line 59
    if-eq v0, v9, :cond_26

    .line 60
    .line 61
    const/16 v9, 0x16

    .line 62
    .line 63
    if-eq v0, v9, :cond_25

    .line 64
    .line 65
    :goto_1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 66
    .line 67
    .line 68
    move-result v0

    .line 69
    const/4 v4, 0x0

    .line 70
    const/16 v5, 0x3e

    .line 71
    .line 72
    const-string v9, "player"

    .line 73
    .line 74
    if-eq v0, v5, :cond_1e

    .line 75
    .line 76
    const/16 v5, 0x52

    .line 77
    .line 78
    if-eq v0, v5, :cond_18

    .line 79
    .line 80
    const/16 v5, 0x55

    .line 81
    .line 82
    if-eq v0, v5, :cond_1e

    .line 83
    .line 84
    const/16 v1, 0x7e

    .line 85
    .line 86
    if-eq v0, v1, :cond_16

    .line 87
    .line 88
    const/16 v1, 0x7f

    .line 89
    .line 90
    if-eq v0, v1, :cond_13

    .line 91
    .line 92
    const/4 v1, -0x1

    .line 93
    packed-switch v0, :pswitch_data_0

    .line 94
    .line 95
    .line 96
    goto/16 :goto_b

    .line 97
    .line 98
    :pswitch_0
    invoke-virtual {p0, v2, v3}, Lcom/djchany/iptv/ui/PlayerActivity;->p(J)V

    .line 99
    .line 100
    .line 101
    return v8

    .line 102
    :pswitch_1
    const-wide/16 v0, -0x7530

    .line 103
    .line 104
    invoke-virtual {p0, v0, v1}, Lcom/djchany/iptv/ui/PlayerActivity;->p(J)V

    .line 105
    .line 106
    .line 107
    return v8

    .line 108
    :pswitch_2
    iget-object p1, p0, Lcom/djchany/iptv/ui/PlayerActivity;->H:Ld0/D;

    .line 109
    .line 110
    if-eqz p1, :cond_8

    .line 111
    .line 112
    invoke-virtual {p1}, Ld0/D;->B()LV/T;

    .line 113
    .line 114
    .line 115
    move-result-object v0

    .line 116
    invoke-virtual {v0}, LV/T;->p()Z

    .line 117
    .line 118
    .line 119
    move-result v2

    .line 120
    if-eqz v2, :cond_3

    .line 121
    .line 122
    const/4 p1, -0x1

    .line 123
    goto :goto_2

    .line 124
    :cond_3
    invoke-virtual {p1}, Ld0/D;->x()I

    .line 125
    .line 126
    .line 127
    move-result v2

    .line 128
    invoke-virtual {p1}, Ld0/D;->d0()V

    .line 129
    .line 130
    .line 131
    iget v3, p1, Ld0/D;->F:I

    .line 132
    .line 133
    if-ne v3, v8, :cond_4

    .line 134
    .line 135
    const/4 v3, 0x0

    .line 136
    :cond_4
    invoke-virtual {p1}, Ld0/D;->d0()V

    .line 137
    .line 138
    .line 139
    iget-boolean p1, p1, Ld0/D;->G:Z

    .line 140
    .line 141
    invoke-virtual {v0, v2, v3, p1}, LV/T;->k(IIZ)I

    .line 142
    .line 143
    .line 144
    move-result p1

    .line 145
    :goto_2
    if-eq p1, v1, :cond_5

    .line 146
    .line 147
    const/4 v4, 0x1

    .line 148
    :cond_5
    if-eqz v4, :cond_7

    .line 149
    .line 150
    iget-object p1, p0, Lcom/djchany/iptv/ui/PlayerActivity;->H:Ld0/D;

    .line 151
    .line 152
    if-eqz p1, :cond_6

    .line 153
    .line 154
    const/4 v0, 0x6

    .line 155
    invoke-virtual {p1, v0}, LB0/e;->p(I)V

    .line 156
    .line 157
    .line 158
    goto :goto_3

    .line 159
    :cond_6
    invoke-static {v9}, LZ1/g;->h(Ljava/lang/String;)V

    .line 160
    .line 161
    .line 162
    throw v6

    .line 163
    :cond_7
    :goto_3
    return v8

    .line 164
    :cond_8
    invoke-static {v9}, LZ1/g;->h(Ljava/lang/String;)V

    .line 165
    .line 166
    .line 167
    throw v6

    .line 168
    :pswitch_3
    iget-object p1, p0, Lcom/djchany/iptv/ui/PlayerActivity;->H:Ld0/D;

    .line 169
    .line 170
    if-eqz p1, :cond_12

    .line 171
    .line 172
    invoke-virtual {p1}, Ld0/D;->B()LV/T;

    .line 173
    .line 174
    .line 175
    move-result-object v0

    .line 176
    invoke-virtual {v0}, LV/T;->p()Z

    .line 177
    .line 178
    .line 179
    move-result v2

    .line 180
    if-eqz v2, :cond_9

    .line 181
    .line 182
    const/4 p1, -0x1

    .line 183
    goto :goto_4

    .line 184
    :cond_9
    invoke-virtual {p1}, Ld0/D;->x()I

    .line 185
    .line 186
    .line 187
    move-result v2

    .line 188
    invoke-virtual {p1}, Ld0/D;->d0()V

    .line 189
    .line 190
    .line 191
    iget v3, p1, Ld0/D;->F:I

    .line 192
    .line 193
    if-ne v3, v8, :cond_a

    .line 194
    .line 195
    const/4 v3, 0x0

    .line 196
    :cond_a
    invoke-virtual {p1}, Ld0/D;->d0()V

    .line 197
    .line 198
    .line 199
    iget-boolean p1, p1, Ld0/D;->G:Z

    .line 200
    .line 201
    invoke-virtual {v0, v2, v3, p1}, LV/T;->e(IIZ)I

    .line 202
    .line 203
    .line 204
    move-result p1

    .line 205
    :goto_4
    if-eq p1, v1, :cond_b

    .line 206
    .line 207
    const/4 p1, 0x1

    .line 208
    goto :goto_5

    .line 209
    :cond_b
    const/4 p1, 0x0

    .line 210
    :goto_5
    if-eqz p1, :cond_11

    .line 211
    .line 212
    iget-object p1, p0, Lcom/djchany/iptv/ui/PlayerActivity;->H:Ld0/D;

    .line 213
    .line 214
    if-eqz p1, :cond_10

    .line 215
    .line 216
    invoke-virtual {p1}, Ld0/D;->B()LV/T;

    .line 217
    .line 218
    .line 219
    move-result-object v0

    .line 220
    invoke-virtual {v0}, LV/T;->p()Z

    .line 221
    .line 222
    .line 223
    move-result v2

    .line 224
    if-eqz v2, :cond_c

    .line 225
    .line 226
    const/4 v0, -0x1

    .line 227
    goto :goto_6

    .line 228
    :cond_c
    invoke-virtual {p1}, Ld0/D;->x()I

    .line 229
    .line 230
    .line 231
    move-result v2

    .line 232
    invoke-virtual {p1}, Ld0/D;->d0()V

    .line 233
    .line 234
    .line 235
    iget v3, p1, Ld0/D;->F:I

    .line 236
    .line 237
    if-ne v3, v8, :cond_d

    .line 238
    .line 239
    const/4 v3, 0x0

    .line 240
    :cond_d
    invoke-virtual {p1}, Ld0/D;->d0()V

    .line 241
    .line 242
    .line 243
    iget-boolean v5, p1, Ld0/D;->G:Z

    .line 244
    .line 245
    invoke-virtual {v0, v2, v3, v5}, LV/T;->e(IIZ)I

    .line 246
    .line 247
    .line 248
    move-result v0

    .line 249
    :goto_6
    if-ne v0, v1, :cond_e

    .line 250
    .line 251
    invoke-virtual {p1}, LB0/e;->d()V

    .line 252
    .line 253
    .line 254
    goto :goto_7

    .line 255
    :cond_e
    invoke-virtual {p1}, Ld0/D;->x()I

    .line 256
    .line 257
    .line 258
    move-result v1

    .line 259
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    .line 260
    .line 261
    .line 262
    .line 263
    .line 264
    if-ne v0, v1, :cond_f

    .line 265
    .line 266
    invoke-virtual {p1}, Ld0/D;->x()I

    .line 267
    .line 268
    .line 269
    move-result v0

    .line 270
    invoke-virtual {p1, v0, v2, v3, v8}, LB0/e;->l(IJZ)V

    .line 271
    .line 272
    .line 273
    goto :goto_7

    .line 274
    :cond_f
    invoke-virtual {p1, v0, v2, v3, v4}, LB0/e;->l(IJZ)V

    .line 275
    .line 276
    .line 277
    goto :goto_7

    .line 278
    :cond_10
    invoke-static {v9}, LZ1/g;->h(Ljava/lang/String;)V

    .line 279
    .line 280
    .line 281
    throw v6

    .line 282
    :cond_11
    :goto_7
    return v8

    .line 283
    :cond_12
    invoke-static {v9}, LZ1/g;->h(Ljava/lang/String;)V

    .line 284
    .line 285
    .line 286
    throw v6

    .line 287
    :cond_13
    iget-object p1, p0, Lcom/djchany/iptv/ui/PlayerActivity;->H:Ld0/D;

    .line 288
    .line 289
    if-eqz p1, :cond_15

    .line 290
    .line 291
    invoke-virtual {p1}, LB0/e;->i()V

    .line 292
    .line 293
    .line 294
    iget-object p1, p0, Lcom/djchany/iptv/ui/PlayerActivity;->E:Landroidx/media3/ui/PlayerView;

    .line 295
    .line 296
    if-eqz p1, :cond_14

    .line 297
    .line 298
    invoke-virtual {p1}, Landroidx/media3/ui/PlayerView;->h()Z

    .line 299
    .line 300
    .line 301
    move-result v0

    .line 302
    invoke-virtual {p1, v0}, Landroidx/media3/ui/PlayerView;->i(Z)V

    .line 303
    .line 304
    .line 305
    return v8

    .line 306
    :cond_14
    invoke-static {v7}, LZ1/g;->h(Ljava/lang/String;)V

    .line 307
    .line 308
    .line 309
    throw v6

    .line 310
    :cond_15
    invoke-static {v9}, LZ1/g;->h(Ljava/lang/String;)V

    .line 311
    .line 312
    .line 313
    throw v6

    .line 314
    :cond_16
    iget-object p1, p0, Lcom/djchany/iptv/ui/PlayerActivity;->H:Ld0/D;

    .line 315
    .line 316
    if-eqz p1, :cond_17

    .line 317
    .line 318
    invoke-virtual {p1}, LB0/e;->j()V

    .line 319
    .line 320
    .line 321
    return v8

    .line 322
    :cond_17
    invoke-static {v9}, LZ1/g;->h(Ljava/lang/String;)V

    .line 323
    .line 324
    .line 325
    throw v6

    .line 326
    :cond_18
    iget p1, p0, Lcom/djchany/iptv/ui/PlayerActivity;->L:I

    .line 327
    .line 328
    const/4 v0, 0x4

    .line 329
    if-eqz p1, :cond_1a

    .line 330
    .line 331
    if-eq p1, v1, :cond_19

    .line 332
    .line 333
    goto :goto_8

    .line 334
    :cond_19
    const/4 v4, 0x4

    .line 335
    goto :goto_8

    .line 336
    :cond_1a
    const/4 v4, 0x3

    .line 337
    :goto_8
    iput v4, p0, Lcom/djchany/iptv/ui/PlayerActivity;->L:I

    .line 338
    .line 339
    iget-object p1, p0, Lcom/djchany/iptv/ui/PlayerActivity;->E:Landroidx/media3/ui/PlayerView;

    .line 340
    .line 341
    if-eqz p1, :cond_1d

    .line 342
    .line 343
    invoke-virtual {p1, v4}, Landroidx/media3/ui/PlayerView;->setResizeMode(I)V

    .line 344
    .line 345
    .line 346
    iget p1, p0, Lcom/djchany/iptv/ui/PlayerActivity;->L:I

    .line 347
    .line 348
    if-eq p1, v1, :cond_1c

    .line 349
    .line 350
    if-eq p1, v0, :cond_1b

    .line 351
    .line 352
    const-string p1, "Imagen: ajustar"

    .line 353
    .line 354
    goto :goto_9

    .line 355
    :cond_1b
    const-string p1, "Imagen: zoom"

    .line 356
    .line 357
    goto :goto_9

    .line 358
    :cond_1c
    const-string p1, "Imagen: estirar"

    .line 359
    .line 360
    :goto_9
    invoke-static {p0, p1}, LE1/r0;->h(Landroid/content/Context;Ljava/lang/String;)V

    .line 361
    .line 362
    .line 363
    return v8

    .line 364
    :cond_1d
    invoke-static {v7}, LZ1/g;->h(Ljava/lang/String;)V

    .line 365
    .line 366
    .line 367
    throw v6

    .line 368
    :cond_1e
    iget-object p1, p0, Lcom/djchany/iptv/ui/PlayerActivity;->H:Ld0/D;

    .line 369
    .line 370
    if-eqz p1, :cond_24

    .line 371
    .line 372
    invoke-virtual {p1}, Ld0/D;->G()I

    .line 373
    .line 374
    .line 375
    move-result v0

    .line 376
    if-ne v0, v1, :cond_1f

    .line 377
    .line 378
    invoke-virtual {p1}, Ld0/D;->F()Z

    .line 379
    .line 380
    .line 381
    move-result v0

    .line 382
    if-eqz v0, :cond_1f

    .line 383
    .line 384
    invoke-virtual {p1}, Ld0/D;->d0()V

    .line 385
    .line 386
    .line 387
    iget-object p1, p1, Ld0/D;->g0:Ld0/a0;

    .line 388
    .line 389
    iget p1, p1, Ld0/a0;->n:I

    .line 390
    .line 391
    if-nez p1, :cond_1f

    .line 392
    .line 393
    const/4 v4, 0x1

    .line 394
    :cond_1f
    iget-object p1, p0, Lcom/djchany/iptv/ui/PlayerActivity;->H:Ld0/D;

    .line 395
    .line 396
    if-eqz v4, :cond_21

    .line 397
    .line 398
    if-eqz p1, :cond_20

    .line 399
    .line 400
    invoke-virtual {p1}, LB0/e;->i()V

    .line 401
    .line 402
    .line 403
    goto :goto_a

    .line 404
    :cond_20
    invoke-static {v9}, LZ1/g;->h(Ljava/lang/String;)V

    .line 405
    .line 406
    .line 407
    throw v6

    .line 408
    :cond_21
    if-eqz p1, :cond_23

    .line 409
    .line 410
    invoke-virtual {p1}, LB0/e;->j()V

    .line 411
    .line 412
    .line 413
    :goto_a
    iget-object p1, p0, Lcom/djchany/iptv/ui/PlayerActivity;->E:Landroidx/media3/ui/PlayerView;

    .line 414
    .line 415
    if-eqz p1, :cond_22

    .line 416
    .line 417
    invoke-virtual {p1}, Landroidx/media3/ui/PlayerView;->h()Z

    .line 418
    .line 419
    .line 420
    move-result v0

    .line 421
    invoke-virtual {p1, v0}, Landroidx/media3/ui/PlayerView;->i(Z)V

    .line 422
    .line 423
    .line 424
    return v8

    .line 425
    :cond_22
    invoke-static {v7}, LZ1/g;->h(Ljava/lang/String;)V

    .line 426
    .line 427
    .line 428
    throw v6

    .line 429
    :cond_23
    invoke-static {v9}, LZ1/g;->h(Ljava/lang/String;)V

    .line 430
    .line 431
    .line 432
    throw v6

    .line 433
    :cond_24
    invoke-static {v9}, LZ1/g;->h(Ljava/lang/String;)V

    .line 434
    .line 435
    .line 436
    throw v6

    .line 437
    :cond_25
    invoke-virtual {p0, v4, v5}, Lcom/djchany/iptv/ui/PlayerActivity;->p(J)V

    .line 438
    .line 439
    .line 440
    return v8

    .line 441
    :cond_26
    neg-long v0, v4

    .line 442
    invoke-virtual {p0, v0, v1}, Lcom/djchany/iptv/ui/PlayerActivity;->p(J)V

    .line 443
    .line 444
    .line 445
    return v8

    .line 446
    :cond_27
    invoke-static {v7}, LZ1/g;->h(Ljava/lang/String;)V

    .line 447
    .line 448
    .line 449
    throw v6

    .line 450
    :cond_28
    :goto_b
    invoke-super {p0, p1}, Lh/l;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    .line 451
    .line 452
    .line 453
    move-result p1

    .line 454
    return p1

    .line 455
    :pswitch_data_0
    .packed-switch 0x57
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final n(LE1/N;)V
    .locals 4

    .line 1
    invoke-virtual {p1}, LE1/N;->b()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const-string v1, "key"

    .line 6
    .line 7
    invoke-static {v0, v1}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    invoke-static {}, Ly2/l;->V()Lorg/json/JSONObject;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    invoke-static {v1}, Ly2/l;->Z(Lorg/json/JSONObject;)V

    .line 18
    .line 19
    .line 20
    iget-object v0, p1, LE1/N;->a:Ljava/lang/String;

    .line 21
    .line 22
    const-string v1, "ep"

    .line 23
    .line 24
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 25
    .line 26
    .line 27
    move-result v0

    .line 28
    if-eqz v0, :cond_0

    .line 29
    .line 30
    iget-object v0, p0, Lcom/djchany/iptv/ui/PlayerActivity;->I:Ljava/lang/Object;

    .line 31
    .line 32
    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    .line 33
    .line 34
    .line 35
    move-result p1

    .line 36
    add-int/lit8 p1, p1, 0x1

    .line 37
    .line 38
    invoke-static {p1, v0}, LN1/i;->B0(ILjava/util/List;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    check-cast p1, LE1/N;

    .line 43
    .line 44
    if-eqz p1, :cond_0

    .line 45
    .line 46
    const-wide/16 v0, 0x1

    .line 47
    .line 48
    const-wide/16 v2, 0x0

    .line 49
    .line 50
    invoke-virtual {p1, v0, v1, v2, v3}, LE1/N;->c(JJ)LD1/t;

    .line 51
    .line 52
    .line 53
    move-result-object p1

    .line 54
    invoke-static {p1}, Ly2/l;->Y(LD1/t;)V

    .line 55
    .line 56
    .line 57
    :cond_0
    return-void
.end method

.method public final o()V
    .locals 12

    .line 1
    iget-object v0, p0, Lcom/djchany/iptv/ui/PlayerActivity;->H:Ld0/D;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    iget-object v1, p0, Lcom/djchany/iptv/ui/PlayerActivity;->I:Ljava/lang/Object;

    .line 7
    .line 8
    invoke-virtual {v0}, Ld0/D;->x()I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    invoke-static {v0, v1}, LN1/i;->B0(ILjava/util/List;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    check-cast v0, LE1/N;

    .line 17
    .line 18
    if-nez v0, :cond_1

    .line 19
    .line 20
    return-void

    .line 21
    :cond_1
    iget-object v1, p0, Lcom/djchany/iptv/ui/PlayerActivity;->H:Ld0/D;

    .line 22
    .line 23
    const/4 v2, 0x0

    .line 24
    const-string v3, "player"

    .line 25
    .line 26
    if-eqz v1, :cond_6

    .line 27
    .line 28
    invoke-virtual {v1}, Ld0/D;->z()J

    .line 29
    .line 30
    .line 31
    move-result-wide v4

    .line 32
    iget-object v1, p0, Lcom/djchany/iptv/ui/PlayerActivity;->H:Ld0/D;

    .line 33
    .line 34
    if-eqz v1, :cond_5

    .line 35
    .line 36
    invoke-virtual {v1}, Ld0/D;->E()J

    .line 37
    .line 38
    .line 39
    move-result-wide v1

    .line 40
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    .line 41
    .line 42
    .line 43
    .line 44
    .line 45
    cmp-long v3, v1, v6

    .line 46
    .line 47
    if-eqz v3, :cond_4

    .line 48
    .line 49
    const-wide/16 v6, 0x0

    .line 50
    .line 51
    cmp-long v3, v1, v6

    .line 52
    .line 53
    if-lez v3, :cond_4

    .line 54
    .line 55
    const-wide/16 v6, 0x3a98

    .line 56
    .line 57
    cmp-long v3, v4, v6

    .line 58
    .line 59
    if-gez v3, :cond_2

    .line 60
    .line 61
    goto :goto_0

    .line 62
    :cond_2
    long-to-double v6, v4

    .line 63
    long-to-double v8, v1

    .line 64
    const-wide v10, 0x3fedc28f5c28f5c3L    # 0.93

    .line 65
    .line 66
    .line 67
    .line 68
    .line 69
    mul-double v8, v8, v10

    .line 70
    .line 71
    cmpl-double v3, v6, v8

    .line 72
    .line 73
    if-lez v3, :cond_3

    .line 74
    .line 75
    invoke-virtual {p0, v0}, Lcom/djchany/iptv/ui/PlayerActivity;->n(LE1/N;)V

    .line 76
    .line 77
    .line 78
    goto :goto_0

    .line 79
    :cond_3
    invoke-virtual {v0, v4, v5, v1, v2}, LE1/N;->c(JJ)LD1/t;

    .line 80
    .line 81
    .line 82
    move-result-object v0

    .line 83
    invoke-static {v0}, Ly2/l;->Y(LD1/t;)V

    .line 84
    .line 85
    .line 86
    :cond_4
    :goto_0
    return-void

    .line 87
    :cond_5
    invoke-static {v3}, LZ1/g;->h(Ljava/lang/String;)V

    .line 88
    .line 89
    .line 90
    throw v2

    .line 91
    :cond_6
    invoke-static {v3}, LZ1/g;->h(Ljava/lang/String;)V

    .line 92
    .line 93
    .line 94
    throw v2
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 27

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-super/range {p0 .. p1}, Lh/l;->onCreate(Landroid/os/Bundle;)V

    .line 5
    .line 6
    .line 7
    const/4 v2, 0x6

    .line 8
    invoke-virtual {v0, v2}, Landroid/app/Activity;->setRequestedOrientation(I)V

    .line 9
    .line 10
    .line 11
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 16
    .line 17
    .line 18
    move-result-object v3

    .line 19
    invoke-virtual {v3}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 20
    .line 21
    .line 22
    move-result-object v3

    .line 23
    new-instance v4, LE/d;

    .line 24
    .line 25
    invoke-direct {v4, v3}, LE/d;-><init>(Landroid/view/View;)V

    .line 26
    .line 27
    .line 28
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 29
    .line 30
    const/16 v5, 0x1e

    .line 31
    .line 32
    if-lt v3, v5, :cond_0

    .line 33
    .line 34
    new-instance v3, LE/z0;

    .line 35
    .line 36
    invoke-direct {v3, v2, v4}, LE/z0;-><init>(Landroid/view/Window;LE/d;)V

    .line 37
    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_0
    const/16 v5, 0x1a

    .line 41
    .line 42
    if-lt v3, v5, :cond_1

    .line 43
    .line 44
    new-instance v3, LE/y0;

    .line 45
    .line 46
    invoke-direct {v3, v2, v4}, LE/w0;-><init>(Landroid/view/Window;LE/d;)V

    .line 47
    .line 48
    .line 49
    goto :goto_0

    .line 50
    :cond_1
    const/16 v5, 0x17

    .line 51
    .line 52
    if-lt v3, v5, :cond_2

    .line 53
    .line 54
    new-instance v3, LE/x0;

    .line 55
    .line 56
    invoke-direct {v3, v2, v4}, LE/w0;-><init>(Landroid/view/Window;LE/d;)V

    .line 57
    .line 58
    .line 59
    goto :goto_0

    .line 60
    :cond_2
    new-instance v3, LE/w0;

    .line 61
    .line 62
    invoke-direct {v3, v2, v4}, LE/w0;-><init>(Landroid/view/Window;LE/d;)V

    .line 63
    .line 64
    .line 65
    :goto_0
    invoke-virtual {v3}, Landroid/support/v4/media/session/b;->W()V

    .line 66
    .line 67
    .line 68
    invoke-virtual {v3}, Landroid/support/v4/media/session/b;->C()V

    .line 69
    .line 70
    .line 71
    sget-object v2, LD1/F;->a:LD1/F;

    .line 72
    .line 73
    sget-object v2, LD1/F;->b:LB/g;

    .line 74
    .line 75
    if-nez v2, :cond_3

    .line 76
    .line 77
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->finish()V

    .line 78
    .line 79
    .line 80
    return-void

    .line 81
    :cond_3
    const v2, 0x7f0d0022

    .line 82
    .line 83
    .line 84
    invoke-virtual {v0, v2}, Lh/l;->setContentView(I)V

    .line 85
    .line 86
    .line 87
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 88
    .line 89
    .line 90
    move-result-object v2

    .line 91
    const/16 v3, 0x80

    .line 92
    .line 93
    invoke-virtual {v2, v3}, Landroid/view/Window;->addFlags(I)V

    .line 94
    .line 95
    .line 96
    const v2, 0x7f0a00d8

    .line 97
    .line 98
    .line 99
    invoke-virtual {v0, v2}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 100
    .line 101
    .line 102
    move-result-object v2

    .line 103
    check-cast v2, Landroidx/media3/ui/PlayerView;

    .line 104
    .line 105
    iput-object v2, v0, Lcom/djchany/iptv/ui/PlayerActivity;->E:Landroidx/media3/ui/PlayerView;

    .line 106
    .line 107
    const v2, 0x7f0a0157

    .line 108
    .line 109
    .line 110
    invoke-virtual {v0, v2}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 111
    .line 112
    .line 113
    move-result-object v2

    .line 114
    check-cast v2, Landroid/widget/TextView;

    .line 115
    .line 116
    iput-object v2, v0, Lcom/djchany/iptv/ui/PlayerActivity;->F:Landroid/widget/TextView;

    .line 117
    .line 118
    const v2, 0x7f0a0152

    .line 119
    .line 120
    .line 121
    invoke-virtual {v0, v2}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 122
    .line 123
    .line 124
    move-result-object v2

    .line 125
    check-cast v2, Landroid/widget/TextView;

    .line 126
    .line 127
    iput-object v2, v0, Lcom/djchany/iptv/ui/PlayerActivity;->G:Landroid/widget/TextView;

    .line 128
    .line 129
    const/16 v2, 0xa

    .line 130
    .line 131
    const/4 v3, 0x0

    .line 132
    :try_start_0
    new-instance v4, Lorg/json/JSONArray;

    .line 133
    .line 134
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 135
    .line 136
    .line 137
    move-result-object v5

    .line 138
    const-string v6, "items"

    .line 139
    .line 140
    invoke-virtual {v5, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 141
    .line 142
    .line 143
    move-result-object v5

    .line 144
    if-nez v5, :cond_4

    .line 145
    .line 146
    const-string v5, "[]"

    .line 147
    .line 148
    :cond_4
    invoke-direct {v4, v5}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 149
    .line 150
    .line 151
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    .line 152
    .line 153
    .line 154
    move-result v5

    .line 155
    invoke-static {v3, v5}, Ly2/d;->O(II)Le2/c;

    .line 156
    .line 157
    .line 158
    move-result-object v5

    .line 159
    new-instance v6, Ljava/util/ArrayList;

    .line 160
    .line 161
    invoke-static {v5, v2}, LN1/k;->u0(Ljava/lang/Iterable;I)I

    .line 162
    .line 163
    .line 164
    move-result v7

    .line 165
    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    .line 166
    .line 167
    .line 168
    invoke-virtual {v5}, Le2/a;->iterator()Ljava/util/Iterator;

    .line 169
    .line 170
    .line 171
    move-result-object v5

    .line 172
    :goto_1
    move-object v7, v5

    .line 173
    check-cast v7, Le2/b;

    .line 174
    .line 175
    iget-boolean v7, v7, Le2/b;->i:Z

    .line 176
    .line 177
    if-eqz v7, :cond_5

    .line 178
    .line 179
    move-object v7, v5

    .line 180
    check-cast v7, Le2/b;

    .line 181
    .line 182
    invoke-virtual {v7}, Le2/b;->a()I

    .line 183
    .line 184
    .line 185
    move-result v7

    .line 186
    invoke-virtual {v4, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    .line 187
    .line 188
    .line 189
    move-result-object v7

    .line 190
    const-string v8, "getJSONObject(...)"

    .line 191
    .line 192
    invoke-static {v7, v8}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 193
    .line 194
    .line 195
    invoke-static {v7}, Landroid/support/v4/media/session/b;->u(Lorg/json/JSONObject;)LE1/N;

    .line 196
    .line 197
    .line 198
    move-result-object v7

    .line 199
    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 200
    .line 201
    .line 202
    goto :goto_1

    .line 203
    :catch_0
    sget-object v6, LN1/r;->g:LN1/r;

    .line 204
    .line 205
    :cond_5
    iput-object v6, v0, Lcom/djchany/iptv/ui/PlayerActivity;->I:Ljava/lang/Object;

    .line 206
    .line 207
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    .line 208
    .line 209
    .line 210
    move-result v4

    .line 211
    if-eqz v4, :cond_6

    .line 212
    .line 213
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->finish()V

    .line 214
    .line 215
    .line 216
    return-void

    .line 217
    :cond_6
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 218
    .line 219
    .line 220
    move-result-object v4

    .line 221
    const-string v5, "index"

    .line 222
    .line 223
    invoke-virtual {v4, v5, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    .line 224
    .line 225
    .line 226
    move-result v4

    .line 227
    iget-object v5, v0, Lcom/djchany/iptv/ui/PlayerActivity;->I:Ljava/lang/Object;

    .line 228
    .line 229
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 230
    .line 231
    .line 232
    move-result v5

    .line 233
    sub-int/2addr v5, v1

    .line 234
    invoke-static {v4, v3, v5}, Ly2/d;->i(III)I

    .line 235
    .line 236
    .line 237
    move-result v4

    .line 238
    iput v4, v0, Lcom/djchany/iptv/ui/PlayerActivity;->J:I

    .line 239
    .line 240
    invoke-static/range {p0 .. p0}, Ly2/l;->k(Lh/l;)Ld0/D;

    .line 241
    .line 242
    .line 243
    move-result-object v5

    .line 244
    iput-object v5, v0, Lcom/djchany/iptv/ui/PlayerActivity;->H:Ld0/D;

    .line 245
    .line 246
    iget-object v6, v0, Lcom/djchany/iptv/ui/PlayerActivity;->E:Landroidx/media3/ui/PlayerView;

    .line 247
    .line 248
    const-string v7, "playerView"

    .line 249
    .line 250
    if-eqz v6, :cond_1f

    .line 251
    .line 252
    invoke-virtual {v6, v5}, Landroidx/media3/ui/PlayerView;->setPlayer(LV/N;)V

    .line 253
    .line 254
    .line 255
    iget-object v5, v0, Lcom/djchany/iptv/ui/PlayerActivity;->E:Landroidx/media3/ui/PlayerView;

    .line 256
    .line 257
    if-eqz v5, :cond_1e

    .line 258
    .line 259
    invoke-virtual {v5, v1}, Landroidx/media3/ui/PlayerView;->setUseController(Z)V

    .line 260
    .line 261
    .line 262
    iget-object v5, v0, Lcom/djchany/iptv/ui/PlayerActivity;->E:Landroidx/media3/ui/PlayerView;

    .line 263
    .line 264
    if-eqz v5, :cond_1d

    .line 265
    .line 266
    const/16 v6, 0xfa0

    .line 267
    .line 268
    invoke-virtual {v5, v6}, Landroidx/media3/ui/PlayerView;->setControllerShowTimeoutMs(I)V

    .line 269
    .line 270
    .line 271
    iget-object v5, v0, Lcom/djchany/iptv/ui/PlayerActivity;->E:Landroidx/media3/ui/PlayerView;

    .line 272
    .line 273
    if-eqz v5, :cond_1c

    .line 274
    .line 275
    invoke-virtual {v5, v1}, Landroidx/media3/ui/PlayerView;->setShowBuffering(I)V

    .line 276
    .line 277
    .line 278
    iget-object v5, v0, Lcom/djchany/iptv/ui/PlayerActivity;->E:Landroidx/media3/ui/PlayerView;

    .line 279
    .line 280
    if-eqz v5, :cond_1b

    .line 281
    .line 282
    invoke-virtual {v5, v1}, Landroidx/media3/ui/PlayerView;->setShowSubtitleButton(Z)V

    .line 283
    .line 284
    .line 285
    iget-object v5, v0, Lcom/djchany/iptv/ui/PlayerActivity;->E:Landroidx/media3/ui/PlayerView;

    .line 286
    .line 287
    if-eqz v5, :cond_1a

    .line 288
    .line 289
    iget-object v6, v0, Lcom/djchany/iptv/ui/PlayerActivity;->I:Ljava/lang/Object;

    .line 290
    .line 291
    invoke-interface {v6}, Ljava/util/List;->size()I

    .line 292
    .line 293
    .line 294
    move-result v6

    .line 295
    if-le v6, v1, :cond_7

    .line 296
    .line 297
    const/4 v6, 0x1

    .line 298
    goto :goto_2

    .line 299
    :cond_7
    const/4 v6, 0x0

    .line 300
    :goto_2
    invoke-virtual {v5, v6}, Landroidx/media3/ui/PlayerView;->setShowNextButton(Z)V

    .line 301
    .line 302
    .line 303
    iget-object v5, v0, Lcom/djchany/iptv/ui/PlayerActivity;->E:Landroidx/media3/ui/PlayerView;

    .line 304
    .line 305
    if-eqz v5, :cond_19

    .line 306
    .line 307
    iget-object v6, v0, Lcom/djchany/iptv/ui/PlayerActivity;->I:Ljava/lang/Object;

    .line 308
    .line 309
    invoke-interface {v6}, Ljava/util/List;->size()I

    .line 310
    .line 311
    .line 312
    move-result v6

    .line 313
    if-le v6, v1, :cond_8

    .line 314
    .line 315
    const/4 v6, 0x1

    .line 316
    goto :goto_3

    .line 317
    :cond_8
    const/4 v6, 0x0

    .line 318
    :goto_3
    invoke-virtual {v5, v6}, Landroidx/media3/ui/PlayerView;->setShowPreviousButton(Z)V

    .line 319
    .line 320
    .line 321
    iget-object v5, v0, Lcom/djchany/iptv/ui/PlayerActivity;->E:Landroidx/media3/ui/PlayerView;

    .line 322
    .line 323
    if-eqz v5, :cond_18

    .line 324
    .line 325
    iget v6, v0, Lcom/djchany/iptv/ui/PlayerActivity;->L:I

    .line 326
    .line 327
    invoke-virtual {v5, v6}, Landroidx/media3/ui/PlayerView;->setResizeMode(I)V

    .line 328
    .line 329
    .line 330
    iget-object v5, v0, Lcom/djchany/iptv/ui/PlayerActivity;->E:Landroidx/media3/ui/PlayerView;

    .line 331
    .line 332
    if-eqz v5, :cond_17

    .line 333
    .line 334
    new-instance v6, LA0/a;

    .line 335
    .line 336
    invoke-direct {v6, v1, v0}, LA0/a;-><init>(ILjava/lang/Object;)V

    .line 337
    .line 338
    .line 339
    invoke-virtual {v5, v6}, Landroidx/media3/ui/PlayerView;->setControllerVisibilityListener(Le1/A;)V

    .line 340
    .line 341
    .line 342
    iget-object v1, v0, Lcom/djchany/iptv/ui/PlayerActivity;->I:Ljava/lang/Object;

    .line 343
    .line 344
    new-instance v5, Ljava/util/ArrayList;

    .line 345
    .line 346
    invoke-static {v1, v2}, LN1/k;->u0(Ljava/lang/Iterable;I)I

    .line 347
    .line 348
    .line 349
    move-result v2

    .line 350
    invoke-direct {v5, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 351
    .line 352
    .line 353
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 354
    .line 355
    .line 356
    move-result-object v1

    .line 357
    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 358
    .line 359
    .line 360
    move-result v2

    .line 361
    if-eqz v2, :cond_c

    .line 362
    .line 363
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 364
    .line 365
    .line 366
    move-result-object v2

    .line 367
    check-cast v2, LE1/N;

    .line 368
    .line 369
    new-instance v6, LV/r;

    .line 370
    .line 371
    invoke-direct {v6}, LV/r;-><init>()V

    .line 372
    .line 373
    .line 374
    new-instance v7, LB2/a;

    .line 375
    .line 376
    invoke-direct {v7}, LB2/a;-><init>()V

    .line 377
    .line 378
    .line 379
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    .line 380
    .line 381
    .line 382
    move-result-object v17

    .line 383
    sget-object v18, LG1/Y;->k:LG1/Y;

    .line 384
    .line 385
    new-instance v7, LV/u;

    .line 386
    .line 387
    invoke-direct {v7}, LV/u;-><init>()V

    .line 388
    .line 389
    .line 390
    sget-object v25, LV/x;->a:LV/x;

    .line 391
    .line 392
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 393
    .line 394
    .line 395
    sget-object v8, LD1/F;->a:LD1/F;

    .line 396
    .line 397
    invoke-static {}, LD1/F;->g()LB/g;

    .line 398
    .line 399
    .line 400
    move-result-object v8

    .line 401
    iget-object v9, v2, LE1/N;->a:Ljava/lang/String;

    .line 402
    .line 403
    const-string v10, "ep"

    .line 404
    .line 405
    invoke-virtual {v9, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 406
    .line 407
    .line 408
    move-result v9

    .line 409
    iget-object v10, v2, LE1/N;->c:Ljava/lang/String;

    .line 410
    .line 411
    iget-object v11, v2, LE1/N;->b:Ljava/lang/String;

    .line 412
    .line 413
    iget-object v13, v8, LB/g;->j:Ljava/lang/Object;

    .line 414
    .line 415
    check-cast v13, Ljava/lang/String;

    .line 416
    .line 417
    iget-object v14, v8, LB/g;->i:Ljava/lang/Object;

    .line 418
    .line 419
    check-cast v14, Ljava/lang/String;

    .line 420
    .line 421
    iget-object v8, v8, LB/g;->h:Ljava/lang/Object;

    .line 422
    .line 423
    check-cast v8, Ljava/lang/String;

    .line 424
    .line 425
    const-string v15, "."

    .line 426
    .line 427
    const-string v12, "/"

    .line 428
    .line 429
    const-string v3, "ext"

    .line 430
    .line 431
    move-object/from16 v26, v1

    .line 432
    .line 433
    const-string v1, "id"

    .line 434
    .line 435
    if-eqz v9, :cond_9

    .line 436
    .line 437
    invoke-static {v11, v1}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 438
    .line 439
    .line 440
    invoke-static {v10, v3}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 441
    .line 442
    .line 443
    invoke-static {v8}, LB/g;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 444
    .line 445
    .line 446
    move-result-object v1

    .line 447
    invoke-static {v14}, LB/g;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 448
    .line 449
    .line 450
    move-result-object v3

    .line 451
    new-instance v8, Ljava/lang/StringBuilder;

    .line 452
    .line 453
    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 454
    .line 455
    .line 456
    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 457
    .line 458
    .line 459
    const-string v9, "/series/"

    .line 460
    .line 461
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 462
    .line 463
    .line 464
    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 465
    .line 466
    .line 467
    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 468
    .line 469
    .line 470
    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 471
    .line 472
    .line 473
    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 474
    .line 475
    .line 476
    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 477
    .line 478
    .line 479
    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 480
    .line 481
    .line 482
    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 483
    .line 484
    .line 485
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 486
    .line 487
    .line 488
    move-result-object v1

    .line 489
    goto :goto_5

    .line 490
    :cond_9
    invoke-static {v11, v1}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 491
    .line 492
    .line 493
    invoke-static {v10, v3}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 494
    .line 495
    .line 496
    invoke-static {v8}, LB/g;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 497
    .line 498
    .line 499
    move-result-object v1

    .line 500
    invoke-static {v14}, LB/g;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 501
    .line 502
    .line 503
    move-result-object v3

    .line 504
    new-instance v8, Ljava/lang/StringBuilder;

    .line 505
    .line 506
    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 507
    .line 508
    .line 509
    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 510
    .line 511
    .line 512
    const-string v9, "/movie/"

    .line 513
    .line 514
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 515
    .line 516
    .line 517
    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 518
    .line 519
    .line 520
    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 521
    .line 522
    .line 523
    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 524
    .line 525
    .line 526
    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 527
    .line 528
    .line 529
    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 530
    .line 531
    .line 532
    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 533
    .line 534
    .line 535
    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 536
    .line 537
    .line 538
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 539
    .line 540
    .line 541
    move-result-object v1

    .line 542
    :goto_5
    if-nez v1, :cond_a

    .line 543
    .line 544
    const/4 v14, 0x0

    .line 545
    goto :goto_6

    .line 546
    :cond_a
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 547
    .line 548
    .line 549
    move-result-object v1

    .line 550
    move-object v14, v1

    .line 551
    :goto_6
    invoke-virtual {v2}, LE1/N;->b()Ljava/lang/String;

    .line 552
    .line 553
    .line 554
    move-result-object v1

    .line 555
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 556
    .line 557
    .line 558
    new-instance v3, LV/B;

    .line 559
    .line 560
    invoke-direct {v3}, LV/B;-><init>()V

    .line 561
    .line 562
    .line 563
    invoke-virtual {v2}, LE1/N;->a()Ljava/lang/String;

    .line 564
    .line 565
    .line 566
    move-result-object v2

    .line 567
    iput-object v2, v3, LV/B;->a:Ljava/lang/CharSequence;

    .line 568
    .line 569
    new-instance v2, LV/C;

    .line 570
    .line 571
    invoke-direct {v2, v3}, LV/C;-><init>(LV/B;)V

    .line 572
    .line 573
    .line 574
    const/16 v16, 0x0

    .line 575
    .line 576
    if-eqz v14, :cond_b

    .line 577
    .line 578
    new-instance v3, LV/w;

    .line 579
    .line 580
    const/4 v15, 0x0

    .line 581
    const-wide v19, -0x7fffffffffffffffL    # -4.9E-324

    .line 582
    .line 583
    .line 584
    .line 585
    .line 586
    move-object v13, v3

    .line 587
    invoke-direct/range {v13 .. v20}, LV/w;-><init>(Landroid/net/Uri;Ljava/lang/String;Landroid/support/v4/media/session/b;Ljava/util/List;LG1/G;J)V

    .line 588
    .line 589
    .line 590
    move-object/from16 v22, v3

    .line 591
    .line 592
    goto :goto_7

    .line 593
    :cond_b
    move-object/from16 v22, v16

    .line 594
    .line 595
    :goto_7
    new-instance v3, LV/z;

    .line 596
    .line 597
    new-instance v8, LV/t;

    .line 598
    .line 599
    invoke-direct {v8, v6}, LV/s;-><init>(LV/r;)V

    .line 600
    .line 601
    .line 602
    new-instance v6, LV/v;

    .line 603
    .line 604
    invoke-direct {v6, v7}, LV/v;-><init>(LV/u;)V

    .line 605
    .line 606
    .line 607
    move-object/from16 v19, v3

    .line 608
    .line 609
    move-object/from16 v20, v1

    .line 610
    .line 611
    move-object/from16 v21, v8

    .line 612
    .line 613
    move-object/from16 v23, v6

    .line 614
    .line 615
    move-object/from16 v24, v2

    .line 616
    .line 617
    invoke-direct/range {v19 .. v25}, LV/z;-><init>(Ljava/lang/String;LV/t;LV/w;LV/v;LV/C;LV/x;)V

    .line 618
    .line 619
    .line 620
    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 621
    .line 622
    .line 623
    move-object/from16 v1, v26

    .line 624
    .line 625
    const/4 v3, 0x0

    .line 626
    goto/16 :goto_4

    .line 627
    .line 628
    :cond_c
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 629
    .line 630
    .line 631
    move-result-object v1

    .line 632
    const-string v2, "from_start"

    .line 633
    .line 634
    const/4 v3, 0x0

    .line 635
    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    .line 636
    .line 637
    .line 638
    move-result v1

    .line 639
    if-eqz v1, :cond_d

    .line 640
    .line 641
    const/4 v1, 0x0

    .line 642
    goto :goto_8

    .line 643
    :cond_d
    iget-object v1, v0, Lcom/djchany/iptv/ui/PlayerActivity;->I:Ljava/lang/Object;

    .line 644
    .line 645
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 646
    .line 647
    .line 648
    move-result-object v1

    .line 649
    check-cast v1, LE1/N;

    .line 650
    .line 651
    invoke-virtual {v1}, LE1/N;->b()Ljava/lang/String;

    .line 652
    .line 653
    .line 654
    move-result-object v1

    .line 655
    invoke-static {v1}, Ly2/l;->U(Ljava/lang/String;)LD1/t;

    .line 656
    .line 657
    .line 658
    move-result-object v1

    .line 659
    :goto_8
    const-wide/16 v2, 0x0

    .line 660
    .line 661
    if-eqz v1, :cond_10

    .line 662
    .line 663
    iget-wide v6, v1, LD1/t;->g:J

    .line 664
    .line 665
    const-wide/16 v8, 0x7530

    .line 666
    .line 667
    cmp-long v10, v6, v8

    .line 668
    .line 669
    if-lez v10, :cond_e

    .line 670
    .line 671
    iget-wide v8, v1, LD1/t;->h:J

    .line 672
    .line 673
    cmp-long v10, v8, v2

    .line 674
    .line 675
    if-lez v10, :cond_f

    .line 676
    .line 677
    const v10, 0xea60

    .line 678
    .line 679
    .line 680
    int-to-long v10, v10

    .line 681
    sub-long/2addr v8, v10

    .line 682
    cmp-long v10, v6, v8

    .line 683
    .line 684
    if-gez v10, :cond_e

    .line 685
    .line 686
    goto :goto_9

    .line 687
    :cond_e
    const/4 v1, 0x0

    .line 688
    :cond_f
    :goto_9
    if-eqz v1, :cond_10

    .line 689
    .line 690
    iget-wide v6, v1, LD1/t;->g:J

    .line 691
    .line 692
    move-wide v9, v6

    .line 693
    goto :goto_a

    .line 694
    :cond_10
    move-wide v9, v2

    .line 695
    :goto_a
    cmp-long v1, v9, v2

    .line 696
    .line 697
    if-lez v1, :cond_11

    .line 698
    .line 699
    invoke-static {v9, v10}, LE1/r0;->b(J)Ljava/lang/String;

    .line 700
    .line 701
    .line 702
    move-result-object v1

    .line 703
    const-string v2, "Continuando desde "

    .line 704
    .line 705
    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 706
    .line 707
    .line 708
    move-result-object v1

    .line 709
    invoke-static {v0, v1}, LE1/r0;->h(Landroid/content/Context;Ljava/lang/String;)V

    .line 710
    .line 711
    .line 712
    :cond_11
    iget-object v1, v0, Lcom/djchany/iptv/ui/PlayerActivity;->H:Ld0/D;

    .line 713
    .line 714
    const-string v2, "player"

    .line 715
    .line 716
    if-eqz v1, :cond_16

    .line 717
    .line 718
    iget-object v3, v0, Lcom/djchany/iptv/ui/PlayerActivity;->P:LE1/F;

    .line 719
    .line 720
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 721
    .line 722
    .line 723
    iget-object v1, v1, Ld0/D;->l:LY/k;

    .line 724
    .line 725
    invoke-virtual {v1, v3}, LY/k;->a(Ljava/lang/Object;)V

    .line 726
    .line 727
    .line 728
    iget-object v6, v0, Lcom/djchany/iptv/ui/PlayerActivity;->H:Ld0/D;

    .line 729
    .line 730
    if-eqz v6, :cond_15

    .line 731
    .line 732
    invoke-virtual {v6}, Ld0/D;->d0()V

    .line 733
    .line 734
    .line 735
    invoke-virtual {v6, v5}, Ld0/D;->s(Ljava/util/List;)Ljava/util/ArrayList;

    .line 736
    .line 737
    .line 738
    move-result-object v7

    .line 739
    invoke-virtual {v6}, Ld0/D;->d0()V

    .line 740
    .line 741
    .line 742
    const/4 v11, 0x0

    .line 743
    move v8, v4

    .line 744
    invoke-virtual/range {v6 .. v11}, Ld0/D;->S(Ljava/util/ArrayList;IJZ)V

    .line 745
    .line 746
    .line 747
    iget-object v1, v0, Lcom/djchany/iptv/ui/PlayerActivity;->H:Ld0/D;

    .line 748
    .line 749
    if-eqz v1, :cond_14

    .line 750
    .line 751
    invoke-virtual {v1}, Ld0/D;->N()V

    .line 752
    .line 753
    .line 754
    iget-object v1, v0, Lcom/djchany/iptv/ui/PlayerActivity;->H:Ld0/D;

    .line 755
    .line 756
    if-eqz v1, :cond_13

    .line 757
    .line 758
    invoke-virtual {v1}, LB0/e;->j()V

    .line 759
    .line 760
    .line 761
    iget-object v1, v0, Lcom/djchany/iptv/ui/PlayerActivity;->F:Landroid/widget/TextView;

    .line 762
    .line 763
    if-eqz v1, :cond_12

    .line 764
    .line 765
    iget-object v2, v0, Lcom/djchany/iptv/ui/PlayerActivity;->I:Ljava/lang/Object;

    .line 766
    .line 767
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 768
    .line 769
    .line 770
    move-result-object v2

    .line 771
    check-cast v2, LE1/N;

    .line 772
    .line 773
    invoke-virtual {v2}, LE1/N;->a()Ljava/lang/String;

    .line 774
    .line 775
    .line 776
    move-result-object v2

    .line 777
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 778
    .line 779
    .line 780
    return-void

    .line 781
    :cond_12
    const-string v1, "tvTitle"

    .line 782
    .line 783
    invoke-static {v1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 784
    .line 785
    .line 786
    const/4 v1, 0x0

    .line 787
    throw v1

    .line 788
    :cond_13
    const/4 v1, 0x0

    .line 789
    invoke-static {v2}, LZ1/g;->h(Ljava/lang/String;)V

    .line 790
    .line 791
    .line 792
    throw v1

    .line 793
    :cond_14
    const/4 v1, 0x0

    .line 794
    invoke-static {v2}, LZ1/g;->h(Ljava/lang/String;)V

    .line 795
    .line 796
    .line 797
    throw v1

    .line 798
    :cond_15
    const/4 v1, 0x0

    .line 799
    invoke-static {v2}, LZ1/g;->h(Ljava/lang/String;)V

    .line 800
    .line 801
    .line 802
    throw v1

    .line 803
    :cond_16
    const/4 v1, 0x0

    .line 804
    invoke-static {v2}, LZ1/g;->h(Ljava/lang/String;)V

    .line 805
    .line 806
    .line 807
    throw v1

    .line 808
    :cond_17
    const/4 v1, 0x0

    .line 809
    invoke-static {v7}, LZ1/g;->h(Ljava/lang/String;)V

    .line 810
    .line 811
    .line 812
    throw v1

    .line 813
    :cond_18
    const/4 v1, 0x0

    .line 814
    invoke-static {v7}, LZ1/g;->h(Ljava/lang/String;)V

    .line 815
    .line 816
    .line 817
    throw v1

    .line 818
    :cond_19
    const/4 v1, 0x0

    .line 819
    invoke-static {v7}, LZ1/g;->h(Ljava/lang/String;)V

    .line 820
    .line 821
    .line 822
    throw v1

    .line 823
    :cond_1a
    const/4 v1, 0x0

    .line 824
    invoke-static {v7}, LZ1/g;->h(Ljava/lang/String;)V

    .line 825
    .line 826
    .line 827
    throw v1

    .line 828
    :cond_1b
    const/4 v1, 0x0

    .line 829
    invoke-static {v7}, LZ1/g;->h(Ljava/lang/String;)V

    .line 830
    .line 831
    .line 832
    throw v1

    .line 833
    :cond_1c
    const/4 v1, 0x0

    .line 834
    invoke-static {v7}, LZ1/g;->h(Ljava/lang/String;)V

    .line 835
    .line 836
    .line 837
    throw v1

    .line 838
    :cond_1d
    const/4 v1, 0x0

    .line 839
    invoke-static {v7}, LZ1/g;->h(Ljava/lang/String;)V

    .line 840
    .line 841
    .line 842
    throw v1

    .line 843
    :cond_1e
    const/4 v1, 0x0

    .line 844
    invoke-static {v7}, LZ1/g;->h(Ljava/lang/String;)V

    .line 845
    .line 846
    .line 847
    throw v1

    .line 848
    :cond_1f
    const/4 v1, 0x0

    .line 849
    invoke-static {v7}, LZ1/g;->h(Ljava/lang/String;)V

    .line 850
    .line 851
    .line 852
    throw v1
.end method

.method public final onDestroy()V
    .locals 2

    .line 1
    invoke-super {p0}, Lh/l;->onDestroy()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/djchany/iptv/ui/PlayerActivity;->M:Landroid/os/Handler;

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    iget-object v0, p0, Lcom/djchany/iptv/ui/PlayerActivity;->H:Ld0/D;

    .line 11
    .line 12
    if-eqz v0, :cond_0

    .line 13
    .line 14
    invoke-virtual {v0}, Ld0/D;->O()V

    .line 15
    .line 16
    .line 17
    :cond_0
    return-void
.end method

.method public final onStart()V
    .locals 4

    .line 1
    invoke-super {p0}, Lh/l;->onStart()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/djchany/iptv/ui/PlayerActivity;->H:Ld0/D;

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    iget-object v0, p0, Lcom/djchany/iptv/ui/PlayerActivity;->M:Landroid/os/Handler;

    .line 9
    .line 10
    iget-object v1, p0, Lcom/djchany/iptv/ui/PlayerActivity;->N:LB/b;

    .line 11
    .line 12
    const-wide/16 v2, 0x2710

    .line 13
    .line 14
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 15
    .line 16
    .line 17
    :cond_0
    return-void
.end method

.method public final onStop()V
    .locals 2

    .line 1
    invoke-super {p0}, Lh/l;->onStop()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/djchany/iptv/ui/PlayerActivity;->M:Landroid/os/Handler;

    .line 5
    .line 6
    iget-object v1, p0, Lcom/djchany/iptv/ui/PlayerActivity;->N:LB/b;

    .line 7
    .line 8
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 9
    .line 10
    .line 11
    iget-object v0, p0, Lcom/djchany/iptv/ui/PlayerActivity;->H:Ld0/D;

    .line 12
    .line 13
    if-eqz v0, :cond_1

    .line 14
    .line 15
    invoke-virtual {p0}, Lcom/djchany/iptv/ui/PlayerActivity;->o()V

    .line 16
    .line 17
    .line 18
    iget-object v0, p0, Lcom/djchany/iptv/ui/PlayerActivity;->H:Ld0/D;

    .line 19
    .line 20
    if-eqz v0, :cond_0

    .line 21
    .line 22
    invoke-virtual {v0}, LB0/e;->i()V

    .line 23
    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    const-string v0, "player"

    .line 27
    .line 28
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    const/4 v0, 0x0

    .line 32
    throw v0

    .line 33
    :cond_1
    :goto_0
    return-void
.end method

.method public final p(J)V
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lcom/djchany/iptv/ui/PlayerActivity;->H:Ld0/D;

    .line 4
    .line 5
    const-string v2, "player"

    .line 6
    .line 7
    const/4 v3, 0x0

    .line 8
    if-eqz v1, :cond_8

    .line 9
    .line 10
    invoke-virtual {v1}, Ld0/D;->E()J

    .line 11
    .line 12
    .line 13
    move-result-wide v4

    .line 14
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    const-wide/16 v8, 0x0

    .line 24
    .line 25
    cmp-long v10, v4, v6

    .line 26
    .line 27
    if-eqz v10, :cond_0

    .line 28
    .line 29
    cmp-long v6, v4, v8

    .line 30
    .line 31
    if-lez v6, :cond_0

    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_0
    move-object v1, v3

    .line 35
    :goto_0
    const-wide v4, 0x7fffffffffffffffL

    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
    if-eqz v1, :cond_1

    .line 41
    .line 42
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    .line 43
    .line 44
    .line 45
    move-result-wide v6

    .line 46
    goto :goto_1

    .line 47
    :cond_1
    move-wide v6, v4

    .line 48
    :goto_1
    iget-object v1, v0, Lcom/djchany/iptv/ui/PlayerActivity;->H:Ld0/D;

    .line 49
    .line 50
    if-eqz v1, :cond_7

    .line 51
    .line 52
    invoke-virtual {v1}, Ld0/D;->z()J

    .line 53
    .line 54
    .line 55
    move-result-wide v10

    .line 56
    add-long v10, v10, p1

    .line 57
    .line 58
    const-wide/16 v12, 0x0

    .line 59
    .line 60
    move-wide v14, v6

    .line 61
    invoke-static/range {v10 .. v15}, Ly2/d;->j(JJJ)J

    .line 62
    .line 63
    .line 64
    move-result-wide v10

    .line 65
    iget-object v1, v0, Lcom/djchany/iptv/ui/PlayerActivity;->H:Ld0/D;

    .line 66
    .line 67
    if-eqz v1, :cond_6

    .line 68
    .line 69
    invoke-virtual {v1}, Ld0/D;->x()I

    .line 70
    .line 71
    .line 72
    move-result v2

    .line 73
    const/4 v12, 0x0

    .line 74
    invoke-virtual {v1, v2, v10, v11, v12}, LB0/e;->l(IJZ)V

    .line 75
    .line 76
    .line 77
    cmp-long v1, p1, v8

    .line 78
    .line 79
    if-ltz v1, :cond_2

    .line 80
    .line 81
    const-string v1, "+"

    .line 82
    .line 83
    goto :goto_2

    .line 84
    :cond_2
    const-string v1, "\u2212"

    .line 85
    .line 86
    :goto_2
    cmp-long v2, v6, v4

    .line 87
    .line 88
    if-nez v2, :cond_3

    .line 89
    .line 90
    const-string v2, ""

    .line 91
    .line 92
    goto :goto_3

    .line 93
    :cond_3
    invoke-static {v6, v7}, LE1/r0;->b(J)Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object v2

    .line 97
    const-string v4, " / "

    .line 98
    .line 99
    invoke-virtual {v4, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object v2

    .line 103
    :goto_3
    iget-object v4, v0, Lcom/djchany/iptv/ui/PlayerActivity;->G:Landroid/widget/TextView;

    .line 104
    .line 105
    const-string v5, "tvSeek"

    .line 106
    .line 107
    if-eqz v4, :cond_5

    .line 108
    .line 109
    invoke-static/range {p1 .. p2}, Ljava/lang/Math;->abs(J)J

    .line 110
    .line 111
    .line 112
    move-result-wide v6

    .line 113
    const/16 v8, 0x3e8

    .line 114
    .line 115
    int-to-long v8, v8

    .line 116
    div-long/2addr v6, v8

    .line 117
    invoke-static {v10, v11}, LE1/r0;->b(J)Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object v8

    .line 121
    new-instance v9, Ljava/lang/StringBuilder;

    .line 122
    .line 123
    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    .line 124
    .line 125
    .line 126
    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 127
    .line 128
    .line 129
    invoke-virtual {v9, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 130
    .line 131
    .line 132
    const-string v1, " s   "

    .line 133
    .line 134
    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 135
    .line 136
    .line 137
    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 138
    .line 139
    .line 140
    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 141
    .line 142
    .line 143
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 144
    .line 145
    .line 146
    move-result-object v1

    .line 147
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 148
    .line 149
    .line 150
    iget-object v1, v0, Lcom/djchany/iptv/ui/PlayerActivity;->G:Landroid/widget/TextView;

    .line 151
    .line 152
    if-eqz v1, :cond_4

    .line 153
    .line 154
    invoke-virtual {v1, v12}, Landroid/view/View;->setVisibility(I)V

    .line 155
    .line 156
    .line 157
    iget-object v1, v0, Lcom/djchany/iptv/ui/PlayerActivity;->M:Landroid/os/Handler;

    .line 158
    .line 159
    iget-object v2, v0, Lcom/djchany/iptv/ui/PlayerActivity;->O:LE1/O;

    .line 160
    .line 161
    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 162
    .line 163
    .line 164
    const-wide/16 v3, 0x4b0

    .line 165
    .line 166
    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 167
    .line 168
    .line 169
    return-void

    .line 170
    :cond_4
    invoke-static {v5}, LZ1/g;->h(Ljava/lang/String;)V

    .line 171
    .line 172
    .line 173
    throw v3

    .line 174
    :cond_5
    invoke-static {v5}, LZ1/g;->h(Ljava/lang/String;)V

    .line 175
    .line 176
    .line 177
    throw v3

    .line 178
    :cond_6
    invoke-static {v2}, LZ1/g;->h(Ljava/lang/String;)V

    .line 179
    .line 180
    .line 181
    throw v3

    .line 182
    :cond_7
    invoke-static {v2}, LZ1/g;->h(Ljava/lang/String;)V

    .line 183
    .line 184
    .line 185
    throw v3

    .line 186
    :cond_8
    invoke-static {v2}, LZ1/g;->h(Ljava/lang/String;)V

    .line 187
    .line 188
    .line 189
    throw v3
.end method
