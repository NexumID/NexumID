.class public final LE1/Y;
.super LS1/h;
.source "SourceFile"

# interfaces
.implements LY1/p;


# instance fields
.field public k:I

.field public final synthetic l:Lcom/djchany/iptv/ui/SearchActivity;


# direct methods
.method public constructor <init>(Lcom/djchany/iptv/ui/SearchActivity;LQ1/d;)V
    .locals 0

    .line 1
    iput-object p1, p0, LE1/Y;->l:Lcom/djchany/iptv/ui/SearchActivity;

    .line 2
    .line 3
    const/4 p1, 0x2

    .line 4
    invoke-direct {p0, p1, p2}, LS1/h;-><init>(ILQ1/d;)V

    .line 5
    .line 6
    .line 7
    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Li2/r;

    .line 2
    .line 3
    check-cast p2, LQ1/d;

    .line 4
    .line 5
    invoke-virtual {p0, p2, p1}, LE1/Y;->k(LQ1/d;Ljava/lang/Object;)LQ1/d;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    check-cast p1, LE1/Y;

    .line 10
    .line 11
    sget-object p2, LM1/k;->a:LM1/k;

    .line 12
    .line 13
    invoke-virtual {p1, p2}, LE1/Y;->l(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    return-object p1
.end method

.method public final k(LQ1/d;Ljava/lang/Object;)LQ1/d;
    .locals 1

    .line 1
    new-instance p2, LE1/Y;

    .line 2
    .line 3
    iget-object v0, p0, LE1/Y;->l:Lcom/djchany/iptv/ui/SearchActivity;

    .line 4
    .line 5
    invoke-direct {p2, v0, p1}, LE1/Y;-><init>(Lcom/djchany/iptv/ui/SearchActivity;LQ1/d;)V

    .line 6
    .line 7
    .line 8
    return-object p2
.end method

.method public final l(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x1

    .line 3
    sget-object v2, LR1/a;->g:LR1/a;

    .line 4
    .line 5
    iget v3, p0, LE1/Y;->k:I

    .line 6
    .line 7
    iget-object v4, p0, LE1/Y;->l:Lcom/djchany/iptv/ui/SearchActivity;

    .line 8
    .line 9
    if-eqz v3, :cond_1

    .line 10
    .line 11
    if-ne v3, v1, :cond_0

    .line 12
    .line 13
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 18
    .line 19
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 20
    .line 21
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    throw p1

    .line 25
    :cond_1
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 26
    .line 27
    .line 28
    iput v1, p0, LE1/Y;->k:I

    .line 29
    .line 30
    invoke-static {v4, p0}, Lcom/djchany/iptv/ui/SearchActivity;->n(Lcom/djchany/iptv/ui/SearchActivity;LS1/h;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    if-ne p1, v2, :cond_2

    .line 35
    .line 36
    return-object v2

    .line 37
    :cond_2
    :goto_0
    const-string p1, "live"

    .line 38
    .line 39
    invoke-static {p1}, Ly2/l;->z(Ljava/lang/String;)Ljava/util/Set;

    .line 40
    .line 41
    .line 42
    move-result-object p1

    .line 43
    const-string v2, "vod"

    .line 44
    .line 45
    invoke-static {v2}, Ly2/l;->z(Ljava/lang/String;)Ljava/util/Set;

    .line 46
    .line 47
    .line 48
    move-result-object v2

    .line 49
    const-string v3, "series"

    .line 50
    .line 51
    invoke-static {v3}, Ly2/l;->z(Ljava/lang/String;)Ljava/util/Set;

    .line 52
    .line 53
    .line 54
    move-result-object v3

    .line 55
    iget-object v5, v4, Lcom/djchany/iptv/ui/SearchActivity;->L:Ljava/util/ArrayList;

    .line 56
    .line 57
    sget-object v6, LN1/r;->g:LN1/r;

    .line 58
    .line 59
    if-nez v5, :cond_3

    .line 60
    .line 61
    move-object v5, v6

    .line 62
    :cond_3
    new-instance v7, Ljava/util/ArrayList;

    .line 63
    .line 64
    const/16 v8, 0xa

    .line 65
    .line 66
    invoke-static {v5, v8}, LN1/k;->u0(Ljava/lang/Iterable;I)I

    .line 67
    .line 68
    .line 69
    move-result v9

    .line 70
    invoke-direct {v7, v9}, Ljava/util/ArrayList;-><init>(I)V

    .line 71
    .line 72
    .line 73
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 74
    .line 75
    .line 76
    move-result-object v5

    .line 77
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 78
    .line 79
    .line 80
    move-result v9

    .line 81
    if-eqz v9, :cond_4

    .line 82
    .line 83
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    move-result-object v9

    .line 87
    check-cast v9, LM1/e;

    .line 88
    .line 89
    iget-object v9, v9, LM1/e;->h:Ljava/lang/Object;

    .line 90
    .line 91
    check-cast v9, LD1/n;

    .line 92
    .line 93
    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 94
    .line 95
    .line 96
    goto :goto_1

    .line 97
    :cond_4
    new-instance v5, Ljava/util/ArrayList;

    .line 98
    .line 99
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 100
    .line 101
    .line 102
    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 103
    .line 104
    .line 105
    move-result-object v7

    .line 106
    :cond_5
    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    .line 107
    .line 108
    .line 109
    move-result v9

    .line 110
    if-eqz v9, :cond_6

    .line 111
    .line 112
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 113
    .line 114
    .line 115
    move-result-object v9

    .line 116
    move-object v10, v9

    .line 117
    check-cast v10, LD1/n;

    .line 118
    .line 119
    iget v10, v10, LD1/n;->a:I

    .line 120
    .line 121
    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object v10

    .line 125
    invoke-interface {p1, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 126
    .line 127
    .line 128
    move-result v10

    .line 129
    if-eqz v10, :cond_5

    .line 130
    .line 131
    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 132
    .line 133
    .line 134
    goto :goto_2

    .line 135
    :cond_6
    iget-object p1, v4, Lcom/djchany/iptv/ui/SearchActivity;->M:Ljava/util/ArrayList;

    .line 136
    .line 137
    if-nez p1, :cond_7

    .line 138
    .line 139
    move-object p1, v6

    .line 140
    :cond_7
    new-instance v7, Ljava/util/ArrayList;

    .line 141
    .line 142
    invoke-static {p1, v8}, LN1/k;->u0(Ljava/lang/Iterable;I)I

    .line 143
    .line 144
    .line 145
    move-result v9

    .line 146
    invoke-direct {v7, v9}, Ljava/util/ArrayList;-><init>(I)V

    .line 147
    .line 148
    .line 149
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 150
    .line 151
    .line 152
    move-result-object p1

    .line 153
    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 154
    .line 155
    .line 156
    move-result v9

    .line 157
    if-eqz v9, :cond_8

    .line 158
    .line 159
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 160
    .line 161
    .line 162
    move-result-object v9

    .line 163
    check-cast v9, LM1/e;

    .line 164
    .line 165
    iget-object v9, v9, LM1/e;->h:Ljava/lang/Object;

    .line 166
    .line 167
    check-cast v9, LD1/q;

    .line 168
    .line 169
    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 170
    .line 171
    .line 172
    goto :goto_3

    .line 173
    :cond_8
    new-instance p1, Ljava/util/ArrayList;

    .line 174
    .line 175
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 176
    .line 177
    .line 178
    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 179
    .line 180
    .line 181
    move-result-object v7

    .line 182
    :cond_9
    :goto_4
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    .line 183
    .line 184
    .line 185
    move-result v9

    .line 186
    if-eqz v9, :cond_a

    .line 187
    .line 188
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 189
    .line 190
    .line 191
    move-result-object v9

    .line 192
    move-object v10, v9

    .line 193
    check-cast v10, LD1/q;

    .line 194
    .line 195
    iget v10, v10, LD1/q;->a:I

    .line 196
    .line 197
    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 198
    .line 199
    .line 200
    move-result-object v10

    .line 201
    invoke-interface {v2, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 202
    .line 203
    .line 204
    move-result v10

    .line 205
    if-eqz v10, :cond_9

    .line 206
    .line 207
    invoke-virtual {p1, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 208
    .line 209
    .line 210
    goto :goto_4

    .line 211
    :cond_a
    iget-object v2, v4, Lcom/djchany/iptv/ui/SearchActivity;->N:Ljava/util/ArrayList;

    .line 212
    .line 213
    if-nez v2, :cond_b

    .line 214
    .line 215
    goto :goto_5

    .line 216
    :cond_b
    move-object v6, v2

    .line 217
    :goto_5
    new-instance v2, Ljava/util/ArrayList;

    .line 218
    .line 219
    invoke-static {v6, v8}, LN1/k;->u0(Ljava/lang/Iterable;I)I

    .line 220
    .line 221
    .line 222
    move-result v7

    .line 223
    invoke-direct {v2, v7}, Ljava/util/ArrayList;-><init>(I)V

    .line 224
    .line 225
    .line 226
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 227
    .line 228
    .line 229
    move-result-object v6

    .line 230
    :goto_6
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 231
    .line 232
    .line 233
    move-result v7

    .line 234
    if-eqz v7, :cond_c

    .line 235
    .line 236
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 237
    .line 238
    .line 239
    move-result-object v7

    .line 240
    check-cast v7, LM1/e;

    .line 241
    .line 242
    iget-object v7, v7, LM1/e;->h:Ljava/lang/Object;

    .line 243
    .line 244
    check-cast v7, LD1/q;

    .line 245
    .line 246
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 247
    .line 248
    .line 249
    goto :goto_6

    .line 250
    :cond_c
    new-instance v6, Ljava/util/ArrayList;

    .line 251
    .line 252
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 253
    .line 254
    .line 255
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 256
    .line 257
    .line 258
    move-result-object v2

    .line 259
    :cond_d
    :goto_7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 260
    .line 261
    .line 262
    move-result v7

    .line 263
    if-eqz v7, :cond_e

    .line 264
    .line 265
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 266
    .line 267
    .line 268
    move-result-object v7

    .line 269
    move-object v9, v7

    .line 270
    check-cast v9, LD1/q;

    .line 271
    .line 272
    iget v9, v9, LD1/q;->a:I

    .line 273
    .line 274
    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 275
    .line 276
    .line 277
    move-result-object v9

    .line 278
    invoke-interface {v3, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 279
    .line 280
    .line 281
    move-result v9

    .line 282
    if-eqz v9, :cond_d

    .line 283
    .line 284
    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 285
    .line 286
    .line 287
    goto :goto_7

    .line 288
    :cond_e
    invoke-virtual {v4, v5, p1, v6}, Lcom/djchany/iptv/ui/SearchActivity;->q(Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    .line 289
    .line 290
    .line 291
    iget-object v2, v4, Lcom/djchany/iptv/ui/SearchActivity;->G:Landroid/widget/TextView;

    .line 292
    .line 293
    const/4 v3, 0x0

    .line 294
    if-eqz v2, :cond_1b

    .line 295
    .line 296
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    .line 297
    .line 298
    .line 299
    move-result v5

    .line 300
    if-eqz v5, :cond_13

    .line 301
    .line 302
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 303
    .line 304
    .line 305
    move-result p1

    .line 306
    if-eqz p1, :cond_13

    .line 307
    .line 308
    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    .line 309
    .line 310
    .line 311
    move-result p1

    .line 312
    if-eqz p1, :cond_13

    .line 313
    .line 314
    sget-object p1, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 315
    .line 316
    const-string v5, "sp"

    .line 317
    .line 318
    if-eqz p1, :cond_12

    .line 319
    .line 320
    const-string v6, "device_mode"

    .line 321
    .line 322
    invoke-interface {p1, v6, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 323
    .line 324
    .line 325
    move-result-object p1

    .line 326
    const-string v7, "mobile"

    .line 327
    .line 328
    invoke-static {p1, v7}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 329
    .line 330
    .line 331
    move-result p1

    .line 332
    if-nez p1, :cond_11

    .line 333
    .line 334
    sget-object p1, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 335
    .line 336
    if-eqz p1, :cond_10

    .line 337
    .line 338
    invoke-interface {p1, v6, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 339
    .line 340
    .line 341
    move-result-object p1

    .line 342
    const-string v5, "tablet"

    .line 343
    .line 344
    invoke-static {p1, v5}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 345
    .line 346
    .line 347
    move-result p1

    .line 348
    if-eqz p1, :cond_f

    .line 349
    .line 350
    goto :goto_8

    .line 351
    :cond_f
    const-string p1, "A\u00fan no tienes favoritos. Mant\u00e9n OK (o pulsa MEN\u00da) sobre un canal, pel\u00edcula o serie para agregarlo."

    .line 352
    .line 353
    goto :goto_a

    .line 354
    :cond_10
    invoke-static {v5}, LZ1/g;->h(Ljava/lang/String;)V

    .line 355
    .line 356
    .line 357
    throw v3

    .line 358
    :cond_11
    :goto_8
    const-string p1, "A\u00fan no tienes favoritos. Mant\u00e9n presionado un canal, pel\u00edcula o serie para agregarlo."

    .line 359
    .line 360
    goto :goto_a

    .line 361
    :cond_12
    invoke-static {v5}, LZ1/g;->h(Ljava/lang/String;)V

    .line 362
    .line 363
    .line 364
    throw v3

    .line 365
    :cond_13
    invoke-static {}, Ly2/l;->N()Z

    .line 366
    .line 367
    .line 368
    move-result p1

    .line 369
    if-eqz p1, :cond_14

    .line 370
    .line 371
    const-string p1, "Mant\u00e9n presionado"

    .line 372
    .line 373
    goto :goto_9

    .line 374
    :cond_14
    const-string p1, "Mant\u00e9n OK"

    .line 375
    .line 376
    :goto_9
    const-string v5, " sobre un elemento para quitarlo"

    .line 377
    .line 378
    invoke-virtual {p1, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 379
    .line 380
    .line 381
    move-result-object p1

    .line 382
    :goto_a
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 383
    .line 384
    .line 385
    invoke-virtual {v4}, Landroid/app/Activity;->getCurrentFocus()Landroid/view/View;

    .line 386
    .line 387
    .line 388
    move-result-object p1

    .line 389
    if-nez p1, :cond_1a

    .line 390
    .line 391
    new-instance p1, Ljava/lang/Integer;

    .line 392
    .line 393
    const v2, 0x7f0a00e8

    .line 394
    .line 395
    .line 396
    invoke-direct {p1, v2}, Ljava/lang/Integer;-><init>(I)V

    .line 397
    .line 398
    .line 399
    new-instance v2, Ljava/lang/Integer;

    .line 400
    .line 401
    const v5, 0x7f0a00ef

    .line 402
    .line 403
    .line 404
    invoke-direct {v2, v5}, Ljava/lang/Integer;-><init>(I)V

    .line 405
    .line 406
    .line 407
    new-instance v5, Ljava/lang/Integer;

    .line 408
    .line 409
    const v6, 0x7f0a00ed

    .line 410
    .line 411
    .line 412
    invoke-direct {v5, v6}, Ljava/lang/Integer;-><init>(I)V

    .line 413
    .line 414
    .line 415
    const/4 v6, 0x3

    .line 416
    new-array v6, v6, [Ljava/lang/Integer;

    .line 417
    .line 418
    aput-object p1, v6, v0

    .line 419
    .line 420
    aput-object v2, v6, v1

    .line 421
    .line 422
    const/4 p1, 0x2

    .line 423
    aput-object v5, v6, p1

    .line 424
    .line 425
    invoke-static {v6}, LN1/j;->s0([Ljava/lang/Object;)Ljava/util/List;

    .line 426
    .line 427
    .line 428
    move-result-object p1

    .line 429
    new-instance v2, Ljava/util/ArrayList;

    .line 430
    .line 431
    invoke-static {p1, v8}, LN1/k;->u0(Ljava/lang/Iterable;I)I

    .line 432
    .line 433
    .line 434
    move-result v5

    .line 435
    invoke-direct {v2, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 436
    .line 437
    .line 438
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 439
    .line 440
    .line 441
    move-result-object p1

    .line 442
    :goto_b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 443
    .line 444
    .line 445
    move-result v5

    .line 446
    if-eqz v5, :cond_15

    .line 447
    .line 448
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 449
    .line 450
    .line 451
    move-result-object v5

    .line 452
    check-cast v5, Ljava/lang/Number;

    .line 453
    .line 454
    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    .line 455
    .line 456
    .line 457
    move-result v5

    .line 458
    invoke-virtual {v4, v5}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 459
    .line 460
    .line 461
    move-result-object v5

    .line 462
    check-cast v5, Landroidx/recyclerview/widget/RecyclerView;

    .line 463
    .line 464
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 465
    .line 466
    .line 467
    goto :goto_b

    .line 468
    :cond_15
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 469
    .line 470
    .line 471
    move-result-object p1

    .line 472
    :cond_16
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 473
    .line 474
    .line 475
    move-result v2

    .line 476
    if-eqz v2, :cond_19

    .line 477
    .line 478
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 479
    .line 480
    .line 481
    move-result-object v2

    .line 482
    move-object v4, v2

    .line 483
    check-cast v4, Landroidx/recyclerview/widget/RecyclerView;

    .line 484
    .line 485
    invoke-virtual {v4}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Lh1/y;

    .line 486
    .line 487
    .line 488
    move-result-object v4

    .line 489
    if-eqz v4, :cond_17

    .line 490
    .line 491
    invoke-virtual {v4}, Lh1/y;->a()I

    .line 492
    .line 493
    .line 494
    move-result v4

    .line 495
    goto :goto_c

    .line 496
    :cond_17
    const/4 v4, 0x0

    .line 497
    :goto_c
    if-lez v4, :cond_18

    .line 498
    .line 499
    const/4 v4, 0x1

    .line 500
    goto :goto_d

    .line 501
    :cond_18
    const/4 v4, 0x0

    .line 502
    :goto_d
    if-eqz v4, :cond_16

    .line 503
    .line 504
    move-object v3, v2

    .line 505
    :cond_19
    check-cast v3, Landroidx/recyclerview/widget/RecyclerView;

    .line 506
    .line 507
    if-eqz v3, :cond_1a

    .line 508
    .line 509
    invoke-static {v3, v0}, Landroid/support/v4/media/session/b;->t(Landroidx/recyclerview/widget/RecyclerView;I)V

    .line 510
    .line 511
    .line 512
    :cond_1a
    sget-object p1, LM1/k;->a:LM1/k;

    .line 513
    .line 514
    return-object p1

    .line 515
    :cond_1b
    const-string p1, "tvStatus"

    .line 516
    .line 517
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 518
    .line 519
    .line 520
    throw v3
.end method
