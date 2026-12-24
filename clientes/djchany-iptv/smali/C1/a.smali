.class public final synthetic LC1/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LY1/a;


# instance fields
.field public final synthetic g:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, LC1/a;->g:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .locals 16

    .line 1
    const-string v0, "show_splash"

    .line 2
    .line 3
    const/4 v1, 0x2

    .line 4
    const-string v2, "autoplay_next"

    .line 5
    .line 6
    const-string v3, "Desactivado"

    .line 7
    .line 8
    const-string v4, "Activado"

    .line 9
    .line 10
    const/4 v5, 0x0

    .line 11
    const-string v6, "sp"

    .line 12
    .line 13
    const/4 v7, 0x0

    .line 14
    const/4 v8, 0x1

    .line 15
    move-object/from16 v9, p0

    .line 16
    .line 17
    iget v10, v9, LC1/a;->g:I

    .line 18
    .line 19
    packed-switch v10, :pswitch_data_0

    .line 20
    .line 21
    .line 22
    new-instance v0, Lq2/r;

    .line 23
    .line 24
    new-instance v1, Lq2/q;

    .line 25
    .line 26
    invoke-direct {v1}, Lq2/q;-><init>()V

    .line 27
    .line 28
    .line 29
    invoke-direct {v0, v1}, Lq2/r;-><init>(Lq2/q;)V

    .line 30
    .line 31
    .line 32
    return-object v0

    .line 33
    :pswitch_0
    sget v0, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 34
    .line 35
    sget-object v0, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 36
    .line 37
    if-eqz v0, :cond_1

    .line 38
    .line 39
    const-string v1, "hide_adult"

    .line 40
    .line 41
    invoke-interface {v0, v1, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 42
    .line 43
    .line 44
    move-result v0

    .line 45
    if-eqz v0, :cond_0

    .line 46
    .line 47
    move-object v3, v4

    .line 48
    :cond_0
    return-object v3

    .line 49
    :cond_1
    invoke-static {v6}, LZ1/g;->h(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    throw v7

    .line 53
    :pswitch_1
    sget v0, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 54
    .line 55
    sget-object v0, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 56
    .line 57
    if-eqz v0, :cond_6

    .line 58
    .line 59
    const-string v1, "ua"

    .line 60
    .line 61
    invoke-interface {v0, v1, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object v0

    .line 65
    const-string v1, "Mozilla/5.0 (Linux; Android 10) AppleWebKit/537.36 (KHTML, like Gecko) DJChanyIPTV/1.0"

    .line 66
    .line 67
    if-eqz v0, :cond_3

    .line 68
    .line 69
    invoke-static {v0}, Lh2/g;->J0(Ljava/lang/CharSequence;)Z

    .line 70
    .line 71
    .line 72
    move-result v2

    .line 73
    if-nez v2, :cond_2

    .line 74
    .line 75
    move-object v7, v0

    .line 76
    :cond_2
    if-nez v7, :cond_4

    .line 77
    .line 78
    :cond_3
    move-object v7, v1

    .line 79
    :cond_4
    invoke-virtual {v7, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 80
    .line 81
    .line 82
    move-result v0

    .line 83
    if-eqz v0, :cond_5

    .line 84
    .line 85
    const-string v0, "Predeterminado"

    .line 86
    .line 87
    goto :goto_0

    .line 88
    :cond_5
    const-string v0, "Personalizado"

    .line 89
    .line 90
    :goto_0
    return-object v0

    .line 91
    :cond_6
    invoke-static {v6}, LZ1/g;->h(Ljava/lang/String;)V

    .line 92
    .line 93
    .line 94
    throw v7

    .line 95
    :pswitch_2
    sget v0, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 96
    .line 97
    sget-object v0, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 98
    .line 99
    if-eqz v0, :cond_8

    .line 100
    .line 101
    invoke-interface {v0, v2, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 102
    .line 103
    .line 104
    move-result v0

    .line 105
    xor-int/2addr v0, v8

    .line 106
    sget-object v1, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 107
    .line 108
    if-eqz v1, :cond_7

    .line 109
    .line 110
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 111
    .line 112
    .line 113
    move-result-object v1

    .line 114
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 115
    .line 116
    .line 117
    move-result-object v0

    .line 118
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 119
    .line 120
    .line 121
    sget-object v0, LM1/k;->a:LM1/k;

    .line 122
    .line 123
    return-object v0

    .line 124
    :cond_7
    invoke-static {v6}, LZ1/g;->h(Ljava/lang/String;)V

    .line 125
    .line 126
    .line 127
    throw v7

    .line 128
    :cond_8
    invoke-static {v6}, LZ1/g;->h(Ljava/lang/String;)V

    .line 129
    .line 130
    .line 131
    throw v7

    .line 132
    :pswitch_3
    sget v0, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 133
    .line 134
    sget-object v0, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 135
    .line 136
    if-eqz v0, :cond_a

    .line 137
    .line 138
    invoke-interface {v0, v2, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 139
    .line 140
    .line 141
    move-result v0

    .line 142
    if-eqz v0, :cond_9

    .line 143
    .line 144
    const-string v0, "S\u00ed"

    .line 145
    .line 146
    goto :goto_1

    .line 147
    :cond_9
    const-string v0, "No"

    .line 148
    .line 149
    :goto_1
    return-object v0

    .line 150
    :cond_a
    invoke-static {v6}, LZ1/g;->h(Ljava/lang/String;)V

    .line 151
    .line 152
    .line 153
    throw v7

    .line 154
    :pswitch_4
    sget v0, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 155
    .line 156
    const-string v0, "Alto"

    .line 157
    .line 158
    const-string v2, "M\u00e1ximo"

    .line 159
    .line 160
    const-string v3, "Normal"

    .line 161
    .line 162
    filled-new-array {v3, v0, v2}, [Ljava/lang/String;

    .line 163
    .line 164
    .line 165
    move-result-object v0

    .line 166
    invoke-static {v0}, LN1/j;->s0([Ljava/lang/Object;)Ljava/util/List;

    .line 167
    .line 168
    .line 169
    move-result-object v0

    .line 170
    sget-object v2, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 171
    .line 172
    if-eqz v2, :cond_b

    .line 173
    .line 174
    const-string v3, "buffer"

    .line 175
    .line 176
    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 177
    .line 178
    .line 179
    move-result v2

    .line 180
    invoke-static {v2, v5, v1}, Ly2/d;->i(III)I

    .line 181
    .line 182
    .line 183
    move-result v1

    .line 184
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 185
    .line 186
    .line 187
    move-result-object v0

    .line 188
    check-cast v0, Ljava/lang/String;

    .line 189
    .line 190
    return-object v0

    .line 191
    :cond_b
    invoke-static {v6}, LZ1/g;->h(Ljava/lang/String;)V

    .line 192
    .line 193
    .line 194
    throw v7

    .line 195
    :pswitch_5
    sget v0, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 196
    .line 197
    new-instance v0, Lorg/json/JSONObject;

    .line 198
    .line 199
    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 200
    .line 201
    .line 202
    invoke-static {v0}, Ly2/l;->Z(Lorg/json/JSONObject;)V

    .line 203
    .line 204
    .line 205
    sget-object v0, LM1/k;->a:LM1/k;

    .line 206
    .line 207
    return-object v0

    .line 208
    :pswitch_6
    sget v0, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 209
    .line 210
    invoke-static {}, Ly2/l;->E()Ljava/util/List;

    .line 211
    .line 212
    .line 213
    move-result-object v0

    .line 214
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 215
    .line 216
    .line 217
    move-result v0

    .line 218
    new-instance v1, Ljava/lang/StringBuilder;

    .line 219
    .line 220
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 221
    .line 222
    .line 223
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 224
    .line 225
    .line 226
    const-string v0, " guardada(s)"

    .line 227
    .line 228
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 229
    .line 230
    .line 231
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 232
    .line 233
    .line 234
    move-result-object v0

    .line 235
    return-object v0

    .line 236
    :pswitch_7
    sget v1, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 237
    .line 238
    sget-object v1, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 239
    .line 240
    if-eqz v1, :cond_d

    .line 241
    .line 242
    invoke-interface {v1, v0, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 243
    .line 244
    .line 245
    move-result v1

    .line 246
    xor-int/2addr v1, v8

    .line 247
    sget-object v2, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 248
    .line 249
    if-eqz v2, :cond_c

    .line 250
    .line 251
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 252
    .line 253
    .line 254
    move-result-object v2

    .line 255
    invoke-interface {v2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 256
    .line 257
    .line 258
    move-result-object v0

    .line 259
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 260
    .line 261
    .line 262
    sget-object v0, LM1/k;->a:LM1/k;

    .line 263
    .line 264
    return-object v0

    .line 265
    :cond_c
    invoke-static {v6}, LZ1/g;->h(Ljava/lang/String;)V

    .line 266
    .line 267
    .line 268
    throw v7

    .line 269
    :cond_d
    invoke-static {v6}, LZ1/g;->h(Ljava/lang/String;)V

    .line 270
    .line 271
    .line 272
    throw v7

    .line 273
    :pswitch_8
    sget v1, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 274
    .line 275
    sget-object v1, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 276
    .line 277
    if-eqz v1, :cond_f

    .line 278
    .line 279
    invoke-interface {v1, v0, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 280
    .line 281
    .line 282
    move-result v0

    .line 283
    if-eqz v0, :cond_e

    .line 284
    .line 285
    move-object v3, v4

    .line 286
    :cond_e
    return-object v3

    .line 287
    :cond_f
    invoke-static {v6}, LZ1/g;->h(Ljava/lang/String;)V

    .line 288
    .line 289
    .line 290
    throw v7

    .line 291
    :pswitch_9
    sget v0, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 292
    .line 293
    sget-object v0, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 294
    .line 295
    if-eqz v0, :cond_12

    .line 296
    .line 297
    const-string v1, "device_mode"

    .line 298
    .line 299
    invoke-interface {v0, v1, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 300
    .line 301
    .line 302
    move-result-object v0

    .line 303
    const-string v1, "mobile"

    .line 304
    .line 305
    invoke-static {v0, v1}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 306
    .line 307
    .line 308
    move-result v1

    .line 309
    if-eqz v1, :cond_10

    .line 310
    .line 311
    const-string v0, "Celular"

    .line 312
    .line 313
    goto :goto_2

    .line 314
    :cond_10
    const-string v1, "tablet"

    .line 315
    .line 316
    invoke-static {v0, v1}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 317
    .line 318
    .line 319
    move-result v0

    .line 320
    if-eqz v0, :cond_11

    .line 321
    .line 322
    const-string v0, "Tablet"

    .line 323
    .line 324
    goto :goto_2

    .line 325
    :cond_11
    const-string v0, "Android TV / TV Box"

    .line 326
    .line 327
    :goto_2
    return-object v0

    .line 328
    :cond_12
    invoke-static {v6}, LZ1/g;->h(Ljava/lang/String;)V

    .line 329
    .line 330
    .line 331
    throw v7

    .line 332
    :pswitch_a
    sget v0, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 333
    .line 334
    invoke-static {}, LD1/j;->c()Ljava/lang/String;

    .line 335
    .line 336
    .line 337
    move-result-object v0

    .line 338
    return-object v0

    .line 339
    :pswitch_b
    sget v0, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 340
    .line 341
    sget-object v0, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 342
    .line 343
    if-eqz v0, :cond_15

    .line 344
    .line 345
    const-string v1, "live_fmt"

    .line 346
    .line 347
    const-string v2, "ts"

    .line 348
    .line 349
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 350
    .line 351
    .line 352
    move-result-object v0

    .line 353
    if-nez v0, :cond_13

    .line 354
    .line 355
    goto :goto_3

    .line 356
    :cond_13
    move-object v2, v0

    .line 357
    :goto_3
    const-string v0, "m3u8"

    .line 358
    .line 359
    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 360
    .line 361
    .line 362
    move-result v0

    .line 363
    if-eqz v0, :cond_14

    .line 364
    .line 365
    const-string v0, "HLS (.m3u8)"

    .line 366
    .line 367
    goto :goto_4

    .line 368
    :cond_14
    const-string v0, "MPEG-TS (.ts)"

    .line 369
    .line 370
    :goto_4
    return-object v0

    .line 371
    :cond_15
    invoke-static {v6}, LZ1/g;->h(Ljava/lang/String;)V

    .line 372
    .line 373
    .line 374
    throw v7

    .line 375
    :pswitch_c
    sget v0, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 376
    .line 377
    const-string v0, "v1.4.0"

    .line 378
    .line 379
    return-object v0

    .line 380
    :pswitch_d
    sget v0, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 381
    .line 382
    invoke-static {}, Ly2/l;->W()Ljava/util/List;

    .line 383
    .line 384
    .line 385
    move-result-object v0

    .line 386
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 387
    .line 388
    .line 389
    move-result v0

    .line 390
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 391
    .line 392
    .line 393
    move-result-object v0

    .line 394
    return-object v0

    .line 395
    :pswitch_e
    sget v0, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 396
    .line 397
    const-string v0, ""

    .line 398
    .line 399
    return-object v0

    .line 400
    :pswitch_f
    sget v0, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 401
    .line 402
    const-string v0, "\u2022\u2022\u2022\u2022"

    .line 403
    .line 404
    return-object v0

    .line 405
    :pswitch_10
    sget v0, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 406
    .line 407
    sget-object v0, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 408
    .line 409
    if-eqz v0, :cond_1b

    .line 410
    .line 411
    const-string v1, "active"

    .line 412
    .line 413
    invoke-interface {v0, v1, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 414
    .line 415
    .line 416
    move-result-object v0

    .line 417
    if-eqz v0, :cond_18

    .line 418
    .line 419
    invoke-static {}, Ly2/l;->E()Ljava/util/List;

    .line 420
    .line 421
    .line 422
    move-result-object v1

    .line 423
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 424
    .line 425
    .line 426
    move-result-object v1

    .line 427
    :cond_16
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 428
    .line 429
    .line 430
    move-result v2

    .line 431
    if-eqz v2, :cond_17

    .line 432
    .line 433
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 434
    .line 435
    .line 436
    move-result-object v2

    .line 437
    move-object v3, v2

    .line 438
    check-cast v3, LD1/s;

    .line 439
    .line 440
    invoke-virtual {v3}, LD1/s;->b()Ljava/lang/String;

    .line 441
    .line 442
    .line 443
    move-result-object v3

    .line 444
    invoke-static {v3, v0}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 445
    .line 446
    .line 447
    move-result v3

    .line 448
    if-eqz v3, :cond_16

    .line 449
    .line 450
    move-object v7, v2

    .line 451
    :cond_17
    check-cast v7, LD1/s;

    .line 452
    .line 453
    :cond_18
    if-eqz v7, :cond_19

    .line 454
    .line 455
    new-instance v0, Ljava/lang/StringBuilder;

    .line 456
    .line 457
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 458
    .line 459
    .line 460
    iget-object v1, v7, LD1/s;->c:Ljava/lang/String;

    .line 461
    .line 462
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 463
    .line 464
    .line 465
    const-string v1, " \u00b7 "

    .line 466
    .line 467
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 468
    .line 469
    .line 470
    iget-object v1, v7, LD1/s;->a:Ljava/lang/String;

    .line 471
    .line 472
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 473
    .line 474
    .line 475
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 476
    .line 477
    .line 478
    move-result-object v0

    .line 479
    if-nez v0, :cond_1a

    .line 480
    .line 481
    :cond_19
    const-string v0, "-"

    .line 482
    .line 483
    :cond_1a
    return-object v0

    .line 484
    :cond_1b
    invoke-static {v6}, LZ1/g;->h(Ljava/lang/String;)V

    .line 485
    .line 486
    .line 487
    throw v7

    .line 488
    :pswitch_11
    new-instance v2, Lq2/q;

    .line 489
    .line 490
    invoke-direct {v2}, Lq2/q;-><init>()V

    .line 491
    .line 492
    .line 493
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 494
    .line 495
    const-string v3, "unit"

    .line 496
    .line 497
    invoke-static {v0, v3}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 498
    .line 499
    .line 500
    const-wide/16 v3, 0xf

    .line 501
    .line 502
    invoke-static {v3, v4, v0}, Lr2/b;->b(JLjava/util/concurrent/TimeUnit;)I

    .line 503
    .line 504
    .line 505
    move-result v3

    .line 506
    iput v3, v2, Lq2/q;->u:I

    .line 507
    .line 508
    const-wide/16 v3, 0x3c

    .line 509
    .line 510
    invoke-static {v3, v4, v0}, Lr2/b;->b(JLjava/util/concurrent/TimeUnit;)I

    .line 511
    .line 512
    .line 513
    move-result v0

    .line 514
    iput v0, v2, Lq2/q;->v:I

    .line 515
    .line 516
    iput-boolean v8, v2, Lq2/q;->h:Z

    .line 517
    .line 518
    iput-boolean v8, v2, Lq2/q;->i:Z

    .line 519
    .line 520
    iput-boolean v8, v2, Lq2/q;->f:Z

    .line 521
    .line 522
    new-instance v0, LD1/o;

    .line 523
    .line 524
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 525
    .line 526
    .line 527
    iget-object v3, v2, Lq2/q;->c:Ljava/util/ArrayList;

    .line 528
    .line 529
    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 530
    .line 531
    .line 532
    const-string v0, "getTrustManagers(...)"

    .line 533
    .line 534
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 535
    .line 536
    const/16 v4, 0x19

    .line 537
    .line 538
    if-lt v3, v4, :cond_1c

    .line 539
    .line 540
    goto/16 :goto_b

    .line 541
    .line 542
    :cond_1c
    sget-object v3, LD1/p;->a:Landroid/content/Context;

    .line 543
    .line 544
    if-nez v3, :cond_1d

    .line 545
    .line 546
    goto/16 :goto_b

    .line 547
    .line 548
    :cond_1d
    :try_start_0
    invoke-static {}, Ljavax/net/ssl/TrustManagerFactory;->getDefaultAlgorithm()Ljava/lang/String;

    .line 549
    .line 550
    .line 551
    move-result-object v4

    .line 552
    invoke-static {v4}, Ljavax/net/ssl/TrustManagerFactory;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/TrustManagerFactory;

    .line 553
    .line 554
    .line 555
    move-result-object v4

    .line 556
    invoke-virtual {v4, v7}, Ljavax/net/ssl/TrustManagerFactory;->init(Ljava/security/KeyStore;)V

    .line 557
    .line 558
    .line 559
    invoke-virtual {v4}, Ljavax/net/ssl/TrustManagerFactory;->getTrustManagers()[Ljavax/net/ssl/TrustManager;

    .line 560
    .line 561
    .line 562
    move-result-object v4

    .line 563
    invoke-static {v4, v0}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 564
    .line 565
    .line 566
    new-instance v6, Ljava/util/ArrayList;

    .line 567
    .line 568
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 569
    .line 570
    .line 571
    array-length v10, v4

    .line 572
    const/4 v11, 0x0

    .line 573
    :goto_5
    if-ge v11, v10, :cond_1f

    .line 574
    .line 575
    aget-object v12, v4, v11

    .line 576
    .line 577
    instance-of v13, v12, Ljavax/net/ssl/X509TrustManager;

    .line 578
    .line 579
    if-eqz v13, :cond_1e

    .line 580
    .line 581
    invoke-virtual {v6, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 582
    .line 583
    .line 584
    goto :goto_6

    .line 585
    :catch_0
    nop

    .line 586
    goto/16 :goto_a

    .line 587
    .line 588
    :cond_1e
    :goto_6
    add-int/2addr v11, v8

    .line 589
    goto :goto_5

    .line 590
    :cond_1f
    invoke-static {v6}, LN1/i;->z0(Ljava/util/List;)Ljava/lang/Object;

    .line 591
    .line 592
    .line 593
    move-result-object v4

    .line 594
    check-cast v4, Ljavax/net/ssl/X509TrustManager;

    .line 595
    .line 596
    invoke-static {}, Ljava/security/KeyStore;->getDefaultType()Ljava/lang/String;

    .line 597
    .line 598
    .line 599
    move-result-object v6

    .line 600
    invoke-static {v6}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    .line 601
    .line 602
    .line 603
    move-result-object v6

    .line 604
    invoke-virtual {v6, v7, v7}, Ljava/security/KeyStore;->load(Ljava/io/InputStream;[C)V

    .line 605
    .line 606
    .line 607
    invoke-interface {v4}, Ljavax/net/ssl/X509TrustManager;->getAcceptedIssuers()[Ljava/security/cert/X509Certificate;

    .line 608
    .line 609
    .line 610
    move-result-object v4

    .line 611
    const-string v10, "getAcceptedIssuers(...)"

    .line 612
    .line 613
    invoke-static {v4, v10}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 614
    .line 615
    .line 616
    array-length v10, v4

    .line 617
    const/4 v11, 0x0

    .line 618
    const/4 v12, 0x0

    .line 619
    :goto_7
    if-ge v11, v10, :cond_20

    .line 620
    .line 621
    aget-object v13, v4, v11

    .line 622
    .line 623
    add-int/lit8 v14, v12, 0x1

    .line 624
    .line 625
    new-instance v15, Ljava/lang/StringBuilder;

    .line 626
    .line 627
    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    .line 628
    .line 629
    .line 630
    const-string v7, "system"

    .line 631
    .line 632
    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 633
    .line 634
    .line 635
    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 636
    .line 637
    .line 638
    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 639
    .line 640
    .line 641
    move-result-object v7

    .line 642
    invoke-virtual {v6, v7, v13}, Ljava/security/KeyStore;->setCertificateEntry(Ljava/lang/String;Ljava/security/cert/Certificate;)V

    .line 643
    .line 644
    .line 645
    add-int/2addr v11, v8

    .line 646
    move v12, v14

    .line 647
    const/4 v7, 0x0

    .line 648
    goto :goto_7

    .line 649
    :cond_20
    const-string v4, "X.509"

    .line 650
    .line 651
    invoke-static {v4}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    .line 652
    .line 653
    .line 654
    move-result-object v4

    .line 655
    const/high16 v7, 0x7f100000

    .line 656
    .line 657
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 658
    .line 659
    .line 660
    move-result-object v7

    .line 661
    const v10, 0x7f100001

    .line 662
    .line 663
    .line 664
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 665
    .line 666
    .line 667
    move-result-object v10

    .line 668
    new-array v1, v1, [Ljava/lang/Integer;

    .line 669
    .line 670
    aput-object v7, v1, v5

    .line 671
    .line 672
    aput-object v10, v1, v8

    .line 673
    .line 674
    invoke-static {v1}, LN1/j;->s0([Ljava/lang/Object;)Ljava/util/List;

    .line 675
    .line 676
    .line 677
    move-result-object v1

    .line 678
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 679
    .line 680
    .line 681
    move-result-object v1

    .line 682
    const/4 v7, 0x0

    .line 683
    :goto_8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 684
    .line 685
    .line 686
    move-result v10

    .line 687
    if-eqz v10, :cond_22

    .line 688
    .line 689
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 690
    .line 691
    .line 692
    move-result-object v10

    .line 693
    add-int/lit8 v11, v7, 0x1

    .line 694
    .line 695
    if-ltz v7, :cond_21

    .line 696
    .line 697
    check-cast v10, Ljava/lang/Number;

    .line 698
    .line 699
    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    .line 700
    .line 701
    .line 702
    move-result v10

    .line 703
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 704
    .line 705
    .line 706
    move-result-object v12

    .line 707
    invoke-virtual {v12, v10}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    .line 708
    .line 709
    .line 710
    move-result-object v10
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 711
    :try_start_1
    new-instance v12, Ljava/lang/StringBuilder;

    .line 712
    .line 713
    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    .line 714
    .line 715
    .line 716
    const-string v13, "isrg"

    .line 717
    .line 718
    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 719
    .line 720
    .line 721
    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 722
    .line 723
    .line 724
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 725
    .line 726
    .line 727
    move-result-object v7

    .line 728
    invoke-virtual {v4, v10}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    .line 729
    .line 730
    .line 731
    move-result-object v12

    .line 732
    invoke-virtual {v6, v7, v12}, Ljava/security/KeyStore;->setCertificateEntry(Ljava/lang/String;Ljava/security/cert/Certificate;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 733
    .line 734
    .line 735
    const/4 v7, 0x0

    .line 736
    :try_start_2
    invoke-static {v10, v7}, Ly2/d;->g(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 737
    .line 738
    .line 739
    move v7, v11

    .line 740
    goto :goto_8

    .line 741
    :catchall_0
    move-exception v0

    .line 742
    move-object v1, v0

    .line 743
    :try_start_3
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 744
    :catchall_1
    move-exception v0

    .line 745
    move-object v3, v0

    .line 746
    :try_start_4
    invoke-static {v10, v1}, Ly2/d;->g(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 747
    .line 748
    .line 749
    throw v3

    .line 750
    :cond_21
    new-instance v0, Ljava/lang/ArithmeticException;

    .line 751
    .line 752
    const-string v1, "Index overflow has happened."

    .line 753
    .line 754
    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    .line 755
    .line 756
    .line 757
    throw v0

    .line 758
    :cond_22
    invoke-static {}, Ljavax/net/ssl/TrustManagerFactory;->getDefaultAlgorithm()Ljava/lang/String;

    .line 759
    .line 760
    .line 761
    move-result-object v1

    .line 762
    invoke-static {v1}, Ljavax/net/ssl/TrustManagerFactory;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/TrustManagerFactory;

    .line 763
    .line 764
    .line 765
    move-result-object v1

    .line 766
    invoke-virtual {v1, v6}, Ljavax/net/ssl/TrustManagerFactory;->init(Ljava/security/KeyStore;)V

    .line 767
    .line 768
    .line 769
    invoke-virtual {v1}, Ljavax/net/ssl/TrustManagerFactory;->getTrustManagers()[Ljavax/net/ssl/TrustManager;

    .line 770
    .line 771
    .line 772
    move-result-object v1

    .line 773
    invoke-static {v1, v0}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 774
    .line 775
    .line 776
    new-instance v0, Ljava/util/ArrayList;

    .line 777
    .line 778
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 779
    .line 780
    .line 781
    array-length v3, v1

    .line 782
    const/4 v4, 0x0

    .line 783
    :goto_9
    if-ge v4, v3, :cond_24

    .line 784
    .line 785
    aget-object v6, v1, v4

    .line 786
    .line 787
    instance-of v7, v6, Ljavax/net/ssl/X509TrustManager;

    .line 788
    .line 789
    if-eqz v7, :cond_23

    .line 790
    .line 791
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 792
    .line 793
    .line 794
    :cond_23
    add-int/2addr v4, v8

    .line 795
    goto :goto_9

    .line 796
    :cond_24
    invoke-static {v0}, LN1/i;->z0(Ljava/util/List;)Ljava/lang/Object;

    .line 797
    .line 798
    .line 799
    move-result-object v0

    .line 800
    move-object v7, v0

    .line 801
    check-cast v7, Ljavax/net/ssl/X509TrustManager;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 802
    .line 803
    goto :goto_b

    .line 804
    :goto_a
    const/4 v7, 0x0

    .line 805
    :goto_b
    if-eqz v7, :cond_26

    .line 806
    .line 807
    const-string v0, "TLS"

    .line 808
    .line 809
    invoke-static {v0}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    .line 810
    .line 811
    .line 812
    move-result-object v0

    .line 813
    new-array v1, v8, [Ljavax/net/ssl/X509TrustManager;

    .line 814
    .line 815
    aput-object v7, v1, v5

    .line 816
    .line 817
    check-cast v1, [Ljavax/net/ssl/TrustManager;

    .line 818
    .line 819
    const/4 v3, 0x0

    .line 820
    invoke-virtual {v0, v3, v1, v3}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 821
    .line 822
    .line 823
    invoke-virtual {v0}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    .line 824
    .line 825
    .line 826
    move-result-object v0

    .line 827
    const-string v1, "getSocketFactory(...)"

    .line 828
    .line 829
    invoke-static {v0, v1}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 830
    .line 831
    .line 832
    iget-object v1, v2, Lq2/q;->n:Ljavax/net/ssl/SSLSocketFactory;

    .line 833
    .line 834
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 835
    .line 836
    .line 837
    move-result v1

    .line 838
    if-eqz v1, :cond_25

    .line 839
    .line 840
    iget-object v1, v2, Lq2/q;->o:Ljavax/net/ssl/X509TrustManager;

    .line 841
    .line 842
    invoke-virtual {v7, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 843
    .line 844
    .line 845
    move-result v1

    .line 846
    :cond_25
    iput-object v0, v2, Lq2/q;->n:Ljavax/net/ssl/SSLSocketFactory;

    .line 847
    .line 848
    sget-object v0, Ly2/n;->a:Ly2/n;

    .line 849
    .line 850
    sget-object v0, Ly2/n;->a:Ly2/n;

    .line 851
    .line 852
    invoke-virtual {v0, v7}, Ly2/n;->b(Ljavax/net/ssl/X509TrustManager;)Ly2/l;

    .line 853
    .line 854
    .line 855
    move-result-object v0

    .line 856
    iput-object v0, v2, Lq2/q;->t:Ly2/l;

    .line 857
    .line 858
    iput-object v7, v2, Lq2/q;->o:Ljavax/net/ssl/X509TrustManager;

    .line 859
    .line 860
    :cond_26
    new-instance v0, Lq2/r;

    .line 861
    .line 862
    invoke-direct {v0, v2}, Lq2/r;-><init>(Lq2/q;)V

    .line 863
    .line 864
    .line 865
    return-object v0

    .line 866
    :pswitch_12
    sget v0, Lcom/djchany/iptv/App;->g:I

    .line 867
    .line 868
    invoke-static {}, LD1/p;->a()Lq2/r;

    .line 869
    .line 870
    .line 871
    move-result-object v0

    .line 872
    return-object v0

    .line 873
    :pswitch_data_0
    .packed-switch 0x0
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
