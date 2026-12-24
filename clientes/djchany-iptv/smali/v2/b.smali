.class public final Lv2/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lq2/o;


# virtual methods
.method public final a(Lv2/f;)Lq2/v;
    .locals 18

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    const-string v1, "Connection"

    .line 4
    .line 5
    const-string v2, "close"

    .line 6
    .line 7
    const-string v3, "call"

    .line 8
    .line 9
    const-string v4, "HTTP "

    .line 10
    .line 11
    iget-object v5, v0, Lv2/f;->d:Lu2/e;

    .line 12
    .line 13
    invoke-static {v5}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    iget-object v6, v5, Lu2/e;->a:Lu2/j;

    .line 17
    .line 18
    iget-object v7, v5, Lu2/e;->c:Lv2/d;

    .line 19
    .line 20
    iget-object v8, v5, Lu2/e;->e:Lu2/m;

    .line 21
    .line 22
    iget-object v9, v0, Lv2/f;->e:Le0/d;

    .line 23
    .line 24
    iget-object v0, v9, Le0/d;->e:Ljava/lang/Object;

    .line 25
    .line 26
    check-cast v0, Lq2/t;

    .line 27
    .line 28
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 29
    .line 30
    .line 31
    move-result-wide v10

    .line 32
    const/4 v14, 0x1

    .line 33
    :try_start_0
    invoke-static {v6, v3}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    invoke-interface {v7, v9}, Lv2/d;->d(Le0/d;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_a

    .line 37
    .line 38
    .line 39
    :try_start_1
    iget-object v15, v9, Le0/d;->c:Ljava/lang/Object;

    .line 40
    .line 41
    check-cast v15, Ljava/lang/String;

    .line 42
    .line 43
    invoke-static {v15}, Li/a;->q(Ljava/lang/String;)Z

    .line 44
    .line 45
    .line 46
    move-result v15
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_9

    .line 47
    if-eqz v15, :cond_5

    .line 48
    .line 49
    if-eqz v0, :cond_5

    .line 50
    .line 51
    :try_start_2
    const-string v15, "100-continue"

    .line 52
    .line 53
    const-string v12, "Expect"

    .line 54
    .line 55
    iget-object v13, v9, Le0/d;->d:Ljava/lang/Object;

    .line 56
    .line 57
    check-cast v13, Lq2/l;

    .line 58
    .line 59
    invoke-virtual {v13, v12}, Lq2/l;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v12

    .line 63
    invoke-virtual {v15, v12}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 64
    .line 65
    .line 66
    move-result v12
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    .line 67
    if-eqz v12, :cond_0

    .line 68
    .line 69
    :try_start_3
    invoke-interface {v7}, Lv2/d;->f()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    .line 70
    .line 71
    .line 72
    :try_start_4
    invoke-virtual {v5, v14}, Lu2/e;->c(Z)Lq2/u;

    .line 73
    .line 74
    .line 75
    move-result-object v12
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    .line 76
    :try_start_5
    invoke-static {v6, v3}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    .line 77
    .line 78
    .line 79
    const/4 v13, 0x0

    .line 80
    goto :goto_1

    .line 81
    :catch_0
    move-exception v0

    .line 82
    move-object/from16 v16, v12

    .line 83
    .line 84
    :goto_0
    const/4 v12, 0x0

    .line 85
    goto/16 :goto_8

    .line 86
    .line 87
    :catch_1
    move-exception v0

    .line 88
    const/4 v12, 0x0

    .line 89
    const/16 v16, 0x0

    .line 90
    .line 91
    goto/16 :goto_8

    .line 92
    .line 93
    :catch_2
    move-exception v0

    .line 94
    move-object v12, v0

    .line 95
    :try_start_6
    invoke-static {v6, v3}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 96
    .line 97
    .line 98
    invoke-virtual {v5, v12}, Lu2/e;->d(Ljava/io/IOException;)V

    .line 99
    .line 100
    .line 101
    throw v12
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1

    .line 102
    :cond_0
    const/4 v12, 0x0

    .line 103
    const/4 v13, 0x1

    .line 104
    :goto_1
    if-nez v12, :cond_2

    .line 105
    .line 106
    :try_start_7
    iget-object v14, v9, Le0/d;->e:Ljava/lang/Object;

    .line 107
    .line 108
    check-cast v14, Lq2/t;

    .line 109
    .line 110
    invoke-static {v14}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 111
    .line 112
    .line 113
    iget v14, v14, Lq2/t;->b:I

    .line 114
    .line 115
    int-to-long v14, v14

    .line 116
    invoke-static {v6, v3}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_5

    .line 117
    .line 118
    .line 119
    move-object/from16 v16, v12

    .line 120
    .line 121
    :try_start_8
    invoke-interface {v7, v9, v14, v15}, Lv2/d;->b(Le0/d;J)LD2/F;

    .line 122
    .line 123
    .line 124
    move-result-object v12
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_4

    .line 125
    move/from16 v17, v13

    .line 126
    .line 127
    :try_start_9
    new-instance v13, Lu2/c;

    .line 128
    .line 129
    invoke-direct {v13, v5, v12, v14, v15}, Lu2/c;-><init>(Lu2/e;LD2/F;J)V

    .line 130
    .line 131
    .line 132
    invoke-static {v13}, Ly2/l;->h(LD2/F;)LD2/A;

    .line 133
    .line 134
    .line 135
    move-result-object v12

    .line 136
    const-string v13, "source"

    .line 137
    .line 138
    iget-object v14, v0, Lq2/t;->c:[B

    .line 139
    .line 140
    invoke-static {v14, v13}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 141
    .line 142
    .line 143
    iget-boolean v13, v12, LD2/A;->i:Z

    .line 144
    .line 145
    if-nez v13, :cond_1

    .line 146
    .line 147
    iget-object v13, v12, LD2/A;->h:LD2/h;

    .line 148
    .line 149
    iget v15, v0, Lq2/t;->d:I

    .line 150
    .line 151
    iget v0, v0, Lq2/t;->b:I

    .line 152
    .line 153
    invoke-virtual {v13, v14, v15, v0}, LD2/h;->E([BII)V

    .line 154
    .line 155
    .line 156
    invoke-virtual {v12}, LD2/A;->a()LD2/i;

    .line 157
    .line 158
    .line 159
    invoke-virtual {v12}, LD2/A;->close()V

    .line 160
    .line 161
    .line 162
    goto :goto_5

    .line 163
    :goto_2
    move/from16 v14, v17

    .line 164
    .line 165
    goto :goto_0

    .line 166
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 167
    .line 168
    const-string v12, "closed"

    .line 169
    .line 170
    invoke-direct {v0, v12}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 171
    .line 172
    .line 173
    throw v0

    .line 174
    :catch_3
    move-exception v0

    .line 175
    goto :goto_2

    .line 176
    :catch_4
    move-exception v0

    .line 177
    :goto_3
    move/from16 v17, v13

    .line 178
    .line 179
    goto :goto_2

    .line 180
    :catch_5
    move-exception v0

    .line 181
    move-object/from16 v16, v12

    .line 182
    .line 183
    goto :goto_3

    .line 184
    :cond_2
    move-object/from16 v16, v12

    .line 185
    .line 186
    move/from16 v17, v13

    .line 187
    .line 188
    const/4 v12, 0x0

    .line 189
    const/4 v13, 0x0

    .line 190
    invoke-virtual {v6, v5, v14, v13, v12}, Lu2/j;->i(Lu2/e;ZZLjava/io/IOException;)Ljava/io/IOException;

    .line 191
    .line 192
    .line 193
    iget-object v0, v8, Lu2/m;->g:Lx2/o;

    .line 194
    .line 195
    if-eqz v0, :cond_3

    .line 196
    .line 197
    goto :goto_4

    .line 198
    :cond_3
    const/4 v14, 0x0

    .line 199
    :goto_4
    if-nez v14, :cond_4

    .line 200
    .line 201
    invoke-interface {v7}, Lv2/d;->h()Lu2/m;

    .line 202
    .line 203
    .line 204
    move-result-object v0

    .line 205
    invoke-virtual {v0}, Lu2/m;->l()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_3

    .line 206
    .line 207
    .line 208
    :cond_4
    :goto_5
    move/from16 v14, v17

    .line 209
    .line 210
    const/4 v12, 0x0

    .line 211
    goto :goto_6

    .line 212
    :cond_5
    const/4 v12, 0x0

    .line 213
    const/4 v13, 0x0

    .line 214
    :try_start_a
    invoke-virtual {v6, v5, v14, v13, v12}, Lu2/j;->i(Lu2/e;ZZLjava/io/IOException;)Ljava/io/IOException;
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_8

    .line 215
    .line 216
    .line 217
    move-object/from16 v16, v12

    .line 218
    .line 219
    :goto_6
    :try_start_b
    invoke-interface {v7}, Lv2/d;->e()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_6

    .line 220
    .line 221
    .line 222
    move-object v13, v12

    .line 223
    goto :goto_9

    .line 224
    :catch_6
    move-exception v0

    .line 225
    move-object v13, v0

    .line 226
    :try_start_c
    invoke-virtual {v5, v13}, Lu2/e;->d(Ljava/io/IOException;)V

    .line 227
    .line 228
    .line 229
    throw v13
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_7

    .line 230
    :catch_7
    move-exception v0

    .line 231
    goto :goto_8

    .line 232
    :catch_8
    move-exception v0

    .line 233
    :goto_7
    move-object/from16 v16, v12

    .line 234
    .line 235
    goto :goto_8

    .line 236
    :catch_9
    move-exception v0

    .line 237
    const/4 v12, 0x0

    .line 238
    goto :goto_7

    .line 239
    :catch_a
    move-exception v0

    .line 240
    const/4 v12, 0x0

    .line 241
    :try_start_d
    invoke-static {v6, v3}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 242
    .line 243
    .line 244
    invoke-virtual {v5, v0}, Lu2/e;->d(Ljava/io/IOException;)V

    .line 245
    .line 246
    .line 247
    throw v0
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_8

    .line 248
    :goto_8
    instance-of v13, v0, Lx2/a;

    .line 249
    .line 250
    if-nez v13, :cond_12

    .line 251
    .line 252
    iget-boolean v13, v5, Lu2/e;->d:Z

    .line 253
    .line 254
    if-eqz v13, :cond_11

    .line 255
    .line 256
    move-object v13, v0

    .line 257
    :goto_9
    if-nez v16, :cond_6

    .line 258
    .line 259
    const/4 v15, 0x0

    .line 260
    :try_start_e
    invoke-virtual {v5, v15}, Lu2/e;->c(Z)Lq2/u;

    .line 261
    .line 262
    .line 263
    move-result-object v16

    .line 264
    invoke-static/range {v16 .. v16}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 265
    .line 266
    .line 267
    if-eqz v14, :cond_6

    .line 268
    .line 269
    invoke-static {v6, v3}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 270
    .line 271
    .line 272
    move-object/from16 v0, v16

    .line 273
    .line 274
    const/4 v14, 0x0

    .line 275
    goto :goto_b

    .line 276
    :goto_a
    move-object v15, v13

    .line 277
    goto/16 :goto_11

    .line 278
    .line 279
    :cond_6
    move-object/from16 v0, v16

    .line 280
    .line 281
    goto :goto_b

    .line 282
    :catch_b
    move-exception v0

    .line 283
    goto :goto_a

    .line 284
    :goto_b
    iput-object v9, v0, Lq2/u;->a:Le0/d;

    .line 285
    .line 286
    iget-object v15, v8, Lu2/m;->e:Lq2/k;

    .line 287
    .line 288
    iput-object v15, v0, Lq2/u;->e:Lq2/k;

    .line 289
    .line 290
    iput-wide v10, v0, Lq2/u;->k:J
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_b

    .line 291
    .line 292
    move-object v15, v13

    .line 293
    :try_start_f
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 294
    .line 295
    .line 296
    move-result-wide v12

    .line 297
    iput-wide v12, v0, Lq2/u;->l:J

    .line 298
    .line 299
    invoke-virtual {v0}, Lq2/u;->a()Lq2/v;

    .line 300
    .line 301
    .line 302
    move-result-object v0

    .line 303
    iget v12, v0, Lq2/v;->j:I

    .line 304
    .line 305
    const/16 v13, 0x64

    .line 306
    .line 307
    if-ne v12, v13, :cond_7

    .line 308
    .line 309
    :goto_c
    const/4 v12, 0x0

    .line 310
    goto :goto_d

    .line 311
    :cond_7
    const/16 v13, 0x66

    .line 312
    .line 313
    if-gt v13, v12, :cond_9

    .line 314
    .line 315
    const/16 v13, 0xc8

    .line 316
    .line 317
    if-ge v12, v13, :cond_9

    .line 318
    .line 319
    goto :goto_c

    .line 320
    :goto_d
    invoke-virtual {v5, v12}, Lu2/e;->c(Z)Lq2/u;

    .line 321
    .line 322
    .line 323
    move-result-object v0

    .line 324
    invoke-static {v0}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 325
    .line 326
    .line 327
    if-eqz v14, :cond_8

    .line 328
    .line 329
    invoke-static {v6, v3}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 330
    .line 331
    .line 332
    :cond_8
    iput-object v9, v0, Lq2/u;->a:Le0/d;

    .line 333
    .line 334
    iget-object v8, v8, Lu2/m;->e:Lq2/k;

    .line 335
    .line 336
    iput-object v8, v0, Lq2/u;->e:Lq2/k;

    .line 337
    .line 338
    iput-wide v10, v0, Lq2/u;->k:J

    .line 339
    .line 340
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 341
    .line 342
    .line 343
    move-result-wide v8

    .line 344
    iput-wide v8, v0, Lq2/u;->l:J

    .line 345
    .line 346
    invoke-virtual {v0}, Lq2/u;->a()Lq2/v;

    .line 347
    .line 348
    .line 349
    move-result-object v0

    .line 350
    iget v12, v0, Lq2/v;->j:I

    .line 351
    .line 352
    goto :goto_e

    .line 353
    :catch_c
    move-exception v0

    .line 354
    goto/16 :goto_11

    .line 355
    .line 356
    :cond_9
    :goto_e
    invoke-static {v6, v3}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 357
    .line 358
    .line 359
    invoke-virtual {v0}, Lq2/v;->d()Lq2/u;

    .line 360
    .line 361
    .line 362
    move-result-object v3

    .line 363
    invoke-virtual {v5, v0}, Lu2/e;->b(Lq2/v;)Lq2/w;

    .line 364
    .line 365
    .line 366
    move-result-object v0

    .line 367
    iput-object v0, v3, Lq2/u;->g:Lo1/n;

    .line 368
    .line 369
    invoke-virtual {v3}, Lq2/u;->a()Lq2/v;

    .line 370
    .line 371
    .line 372
    move-result-object v0

    .line 373
    iget-object v3, v0, Lq2/v;->g:Le0/d;

    .line 374
    .line 375
    iget-object v3, v3, Le0/d;->d:Ljava/lang/Object;

    .line 376
    .line 377
    check-cast v3, Lq2/l;

    .line 378
    .line 379
    invoke-virtual {v3, v1}, Lq2/l;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 380
    .line 381
    .line 382
    move-result-object v3

    .line 383
    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 384
    .line 385
    .line 386
    move-result v3

    .line 387
    if-nez v3, :cond_a

    .line 388
    .line 389
    invoke-static {v1, v0}, Lq2/v;->a(Ljava/lang/String;Lq2/v;)Ljava/lang/String;

    .line 390
    .line 391
    .line 392
    move-result-object v1

    .line 393
    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 394
    .line 395
    .line 396
    move-result v1

    .line 397
    if-eqz v1, :cond_b

    .line 398
    .line 399
    :cond_a
    invoke-interface {v7}, Lv2/d;->h()Lu2/m;

    .line 400
    .line 401
    .line 402
    move-result-object v1

    .line 403
    invoke-virtual {v1}, Lu2/m;->l()V
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_f} :catch_c

    .line 404
    .line 405
    .line 406
    :cond_b
    const/16 v1, 0xcc

    .line 407
    .line 408
    if-eq v12, v1, :cond_c

    .line 409
    .line 410
    const/16 v1, 0xcd

    .line 411
    .line 412
    if-ne v12, v1, :cond_f

    .line 413
    .line 414
    :cond_c
    iget-object v1, v0, Lq2/v;->m:Lo1/n;

    .line 415
    .line 416
    if-eqz v1, :cond_d

    .line 417
    .line 418
    :try_start_10
    invoke-virtual {v1}, Lo1/n;->a()J

    .line 419
    .line 420
    .line 421
    move-result-wide v2

    .line 422
    goto :goto_f

    .line 423
    :cond_d
    const-wide/16 v2, -0x1

    .line 424
    .line 425
    :goto_f
    const-wide/16 v5, 0x0

    .line 426
    .line 427
    cmp-long v7, v2, v5

    .line 428
    .line 429
    if-lez v7, :cond_f

    .line 430
    .line 431
    new-instance v0, Ljava/net/ProtocolException;

    .line 432
    .line 433
    new-instance v2, Ljava/lang/StringBuilder;

    .line 434
    .line 435
    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 436
    .line 437
    .line 438
    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 439
    .line 440
    .line 441
    const-string v3, " had non-zero Content-Length: "

    .line 442
    .line 443
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 444
    .line 445
    .line 446
    if-eqz v1, :cond_e

    .line 447
    .line 448
    invoke-virtual {v1}, Lo1/n;->a()J

    .line 449
    .line 450
    .line 451
    move-result-wide v3

    .line 452
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 453
    .line 454
    .line 455
    move-result-object v12

    .line 456
    goto :goto_10

    .line 457
    :cond_e
    const/4 v12, 0x0

    .line 458
    :goto_10
    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 459
    .line 460
    .line 461
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 462
    .line 463
    .line 464
    move-result-object v1

    .line 465
    invoke-direct {v0, v1}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    .line 466
    .line 467
    .line 468
    throw v0
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_10} :catch_c

    .line 469
    :cond_f
    return-object v0

    .line 470
    :goto_11
    if-eqz v15, :cond_10

    .line 471
    .line 472
    move-object v12, v15

    .line 473
    invoke-static {v12, v0}, Landroid/support/v4/media/session/b;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    .line 474
    .line 475
    .line 476
    throw v12

    .line 477
    :cond_10
    throw v0

    .line 478
    :cond_11
    throw v0

    .line 479
    :cond_12
    throw v0
.end method
