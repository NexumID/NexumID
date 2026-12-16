.class public final Lu2/f;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lu2/n;

.field public final b:Lq2/a;

.field public final c:Lu2/j;

.field public d:LB/l;

.field public e:Lu2/p;

.field public f:I

.field public g:I

.field public h:I

.field public i:Lq2/x;


# direct methods
.method public constructor <init>(Lu2/n;Lq2/a;Lu2/j;)V
    .locals 1

    .line 1
    const-string v0, "connectionPool"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    const-string v0, "call"

    .line 7
    .line 8
    invoke-static {p3, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    .line 13
    .line 14
    iput-object p1, p0, Lu2/f;->a:Lu2/n;

    .line 15
    .line 16
    iput-object p2, p0, Lu2/f;->b:Lq2/a;

    .line 17
    .line 18
    iput-object p3, p0, Lu2/f;->c:Lu2/j;

    .line 19
    .line 20
    return-void
.end method


# virtual methods
.method public final a(IIIZZ)Lu2/m;
    .locals 12

    .line 1
    move-object v1, p0

    .line 2
    const/4 v0, 0x1

    .line 3
    :cond_0
    :goto_0
    iget-object v2, v1, Lu2/f;->c:Lu2/j;

    .line 4
    .line 5
    iget-boolean v2, v2, Lu2/j;->s:Z

    .line 6
    .line 7
    if-nez v2, :cond_14

    .line 8
    .line 9
    iget-object v2, v1, Lu2/f;->c:Lu2/j;

    .line 10
    .line 11
    iget-object v2, v2, Lu2/j;->n:Lu2/m;

    .line 12
    .line 13
    const/4 v3, 0x0

    .line 14
    if-eqz v2, :cond_6

    .line 15
    .line 16
    monitor-enter v2

    .line 17
    :try_start_0
    iget-boolean v4, v2, Lu2/m;->j:Z

    .line 18
    .line 19
    if-nez v4, :cond_2

    .line 20
    .line 21
    iget-object v4, v2, Lu2/m;->b:Lq2/x;

    .line 22
    .line 23
    iget-object v4, v4, Lq2/x;->a:Lq2/a;

    .line 24
    .line 25
    iget-object v4, v4, Lq2/a;->h:Lq2/n;

    .line 26
    .line 27
    invoke-virtual {p0, v4}, Lu2/f;->b(Lq2/n;)Z

    .line 28
    .line 29
    .line 30
    move-result v4

    .line 31
    if-nez v4, :cond_1

    .line 32
    .line 33
    goto :goto_1

    .line 34
    :cond_1
    move-object v4, v3

    .line 35
    goto :goto_2

    .line 36
    :catchall_0
    move-exception v0

    .line 37
    goto :goto_4

    .line 38
    :cond_2
    :goto_1
    iget-object v4, v1, Lu2/f;->c:Lu2/j;

    .line 39
    .line 40
    invoke-virtual {v4}, Lu2/j;->k()Ljava/net/Socket;

    .line 41
    .line 42
    .line 43
    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 44
    :goto_2
    monitor-exit v2

    .line 45
    iget-object v5, v1, Lu2/f;->c:Lu2/j;

    .line 46
    .line 47
    iget-object v5, v5, Lu2/j;->n:Lu2/m;

    .line 48
    .line 49
    if-eqz v5, :cond_4

    .line 50
    .line 51
    if-nez v4, :cond_3

    .line 52
    .line 53
    :goto_3
    move/from16 v3, p5

    .line 54
    .line 55
    goto/16 :goto_8

    .line 56
    .line 57
    :cond_3
    const-string v0, "Check failed."

    .line 58
    .line 59
    new-instance v2, Ljava/lang/IllegalStateException;

    .line 60
    .line 61
    invoke-direct {v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    throw v2

    .line 65
    :cond_4
    if-eqz v4, :cond_5

    .line 66
    .line 67
    invoke-static {v4}, Lr2/b;->d(Ljava/net/Socket;)V

    .line 68
    .line 69
    .line 70
    :cond_5
    iget-object v2, v1, Lu2/f;->c:Lu2/j;

    .line 71
    .line 72
    const-string v4, "call"

    .line 73
    .line 74
    invoke-static {v2, v4}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 75
    .line 76
    .line 77
    goto :goto_5

    .line 78
    :goto_4
    monitor-exit v2

    .line 79
    throw v0

    .line 80
    :cond_6
    :goto_5
    const/4 v2, 0x0

    .line 81
    iput v2, v1, Lu2/f;->f:I

    .line 82
    .line 83
    iput v2, v1, Lu2/f;->g:I

    .line 84
    .line 85
    iput v2, v1, Lu2/f;->h:I

    .line 86
    .line 87
    iget-object v4, v1, Lu2/f;->a:Lu2/n;

    .line 88
    .line 89
    iget-object v5, v1, Lu2/f;->b:Lq2/a;

    .line 90
    .line 91
    iget-object v6, v1, Lu2/f;->c:Lu2/j;

    .line 92
    .line 93
    invoke-virtual {v4, v5, v6, v3, v2}, Lu2/n;->a(Lq2/a;Lu2/j;Ljava/util/List;Z)Z

    .line 94
    .line 95
    .line 96
    move-result v4

    .line 97
    if-eqz v4, :cond_7

    .line 98
    .line 99
    iget-object v2, v1, Lu2/f;->c:Lu2/j;

    .line 100
    .line 101
    iget-object v2, v2, Lu2/j;->n:Lu2/m;

    .line 102
    .line 103
    invoke-static {v2}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 104
    .line 105
    .line 106
    iget-object v3, v1, Lu2/f;->c:Lu2/j;

    .line 107
    .line 108
    const-string v4, "call"

    .line 109
    .line 110
    invoke-static {v3, v4}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 111
    .line 112
    .line 113
    goto :goto_3

    .line 114
    :cond_7
    iget-object v4, v1, Lu2/f;->i:Lq2/x;

    .line 115
    .line 116
    if-eqz v4, :cond_8

    .line 117
    .line 118
    iput-object v3, v1, Lu2/f;->i:Lq2/x;

    .line 119
    .line 120
    :goto_6
    move-object v5, v3

    .line 121
    goto/16 :goto_7

    .line 122
    .line 123
    :cond_8
    iget-object v4, v1, Lu2/f;->d:LB/l;

    .line 124
    .line 125
    if-eqz v4, :cond_a

    .line 126
    .line 127
    invoke-virtual {v4}, LB/l;->l()Z

    .line 128
    .line 129
    .line 130
    move-result v4

    .line 131
    if-eqz v4, :cond_a

    .line 132
    .line 133
    iget-object v2, v1, Lu2/f;->d:LB/l;

    .line 134
    .line 135
    invoke-static {v2}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 136
    .line 137
    .line 138
    invoke-virtual {v2}, LB/l;->l()Z

    .line 139
    .line 140
    .line 141
    move-result v4

    .line 142
    if-eqz v4, :cond_9

    .line 143
    .line 144
    iget v4, v2, LB/l;->g:I

    .line 145
    .line 146
    add-int/lit8 v5, v4, 0x1

    .line 147
    .line 148
    iput v5, v2, LB/l;->g:I

    .line 149
    .line 150
    iget-object v2, v2, LB/l;->h:Ljava/lang/Object;

    .line 151
    .line 152
    check-cast v2, Ljava/util/ArrayList;

    .line 153
    .line 154
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 155
    .line 156
    .line 157
    move-result-object v2

    .line 158
    move-object v4, v2

    .line 159
    check-cast v4, Lq2/x;

    .line 160
    .line 161
    goto :goto_6

    .line 162
    :cond_9
    new-instance v0, Ljava/util/NoSuchElementException;

    .line 163
    .line 164
    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    .line 165
    .line 166
    .line 167
    throw v0

    .line 168
    :cond_a
    iget-object v4, v1, Lu2/f;->e:Lu2/p;

    .line 169
    .line 170
    if-nez v4, :cond_b

    .line 171
    .line 172
    new-instance v4, Lu2/p;

    .line 173
    .line 174
    iget-object v5, v1, Lu2/f;->b:Lq2/a;

    .line 175
    .line 176
    iget-object v6, v1, Lu2/f;->c:Lu2/j;

    .line 177
    .line 178
    iget-object v7, v6, Lu2/j;->g:Lq2/r;

    .line 179
    .line 180
    iget-object v7, v7, Lq2/r;->E:Lh/M;

    .line 181
    .line 182
    invoke-direct {v4, v5, v7, v6}, Lu2/p;-><init>(Lq2/a;Lh/M;Lu2/j;)V

    .line 183
    .line 184
    .line 185
    iput-object v4, v1, Lu2/f;->e:Lu2/p;

    .line 186
    .line 187
    :cond_b
    invoke-virtual {v4}, Lu2/p;->k()LB/l;

    .line 188
    .line 189
    .line 190
    move-result-object v4

    .line 191
    iput-object v4, v1, Lu2/f;->d:LB/l;

    .line 192
    .line 193
    iget-object v5, v4, LB/l;->h:Ljava/lang/Object;

    .line 194
    .line 195
    check-cast v5, Ljava/util/ArrayList;

    .line 196
    .line 197
    iget-object v6, v1, Lu2/f;->c:Lu2/j;

    .line 198
    .line 199
    iget-boolean v6, v6, Lu2/j;->s:Z

    .line 200
    .line 201
    if-nez v6, :cond_13

    .line 202
    .line 203
    iget-object v6, v1, Lu2/f;->a:Lu2/n;

    .line 204
    .line 205
    iget-object v7, v1, Lu2/f;->b:Lq2/a;

    .line 206
    .line 207
    iget-object v8, v1, Lu2/f;->c:Lu2/j;

    .line 208
    .line 209
    invoke-virtual {v6, v7, v8, v5, v2}, Lu2/n;->a(Lq2/a;Lu2/j;Ljava/util/List;Z)Z

    .line 210
    .line 211
    .line 212
    move-result v2

    .line 213
    if-eqz v2, :cond_c

    .line 214
    .line 215
    iget-object v2, v1, Lu2/f;->c:Lu2/j;

    .line 216
    .line 217
    iget-object v2, v2, Lu2/j;->n:Lu2/m;

    .line 218
    .line 219
    invoke-static {v2}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 220
    .line 221
    .line 222
    iget-object v3, v1, Lu2/f;->c:Lu2/j;

    .line 223
    .line 224
    const-string v4, "call"

    .line 225
    .line 226
    invoke-static {v3, v4}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 227
    .line 228
    .line 229
    goto/16 :goto_3

    .line 230
    .line 231
    :cond_c
    invoke-virtual {v4}, LB/l;->l()Z

    .line 232
    .line 233
    .line 234
    move-result v2

    .line 235
    if-eqz v2, :cond_12

    .line 236
    .line 237
    iget v2, v4, LB/l;->g:I

    .line 238
    .line 239
    add-int/lit8 v6, v2, 0x1

    .line 240
    .line 241
    iput v6, v4, LB/l;->g:I

    .line 242
    .line 243
    iget-object v4, v4, LB/l;->h:Ljava/lang/Object;

    .line 244
    .line 245
    check-cast v4, Ljava/util/ArrayList;

    .line 246
    .line 247
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 248
    .line 249
    .line 250
    move-result-object v2

    .line 251
    move-object v4, v2

    .line 252
    check-cast v4, Lq2/x;

    .line 253
    .line 254
    :goto_7
    new-instance v2, Lu2/m;

    .line 255
    .line 256
    iget-object v6, v1, Lu2/f;->a:Lu2/n;

    .line 257
    .line 258
    invoke-direct {v2, v6, v4}, Lu2/m;-><init>(Lu2/n;Lq2/x;)V

    .line 259
    .line 260
    .line 261
    iget-object v6, v1, Lu2/f;->c:Lu2/j;

    .line 262
    .line 263
    iput-object v2, v6, Lu2/j;->u:Lu2/m;

    .line 264
    .line 265
    :try_start_1
    iget-object v11, v1, Lu2/f;->c:Lu2/j;

    .line 266
    .line 267
    move-object v6, v2

    .line 268
    move v7, p1

    .line 269
    move v8, p2

    .line 270
    move v9, p3

    .line 271
    move/from16 v10, p4

    .line 272
    .line 273
    invoke-virtual/range {v6 .. v11}, Lu2/m;->c(IIIZLu2/j;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 274
    .line 275
    .line 276
    iget-object v6, v1, Lu2/f;->c:Lu2/j;

    .line 277
    .line 278
    iput-object v3, v6, Lu2/j;->u:Lu2/m;

    .line 279
    .line 280
    iget-object v3, v1, Lu2/f;->c:Lu2/j;

    .line 281
    .line 282
    iget-object v3, v3, Lu2/j;->g:Lq2/r;

    .line 283
    .line 284
    iget-object v3, v3, Lq2/r;->E:Lh/M;

    .line 285
    .line 286
    invoke-virtual {v3, v4}, Lh/M;->p(Lq2/x;)V

    .line 287
    .line 288
    .line 289
    iget-object v3, v1, Lu2/f;->a:Lu2/n;

    .line 290
    .line 291
    iget-object v6, v1, Lu2/f;->b:Lq2/a;

    .line 292
    .line 293
    iget-object v7, v1, Lu2/f;->c:Lu2/j;

    .line 294
    .line 295
    invoke-virtual {v3, v6, v7, v5, v0}, Lu2/n;->a(Lq2/a;Lu2/j;Ljava/util/List;Z)Z

    .line 296
    .line 297
    .line 298
    move-result v3

    .line 299
    if-eqz v3, :cond_d

    .line 300
    .line 301
    iget-object v3, v1, Lu2/f;->c:Lu2/j;

    .line 302
    .line 303
    iget-object v3, v3, Lu2/j;->n:Lu2/m;

    .line 304
    .line 305
    invoke-static {v3}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 306
    .line 307
    .line 308
    iput-object v4, v1, Lu2/f;->i:Lq2/x;

    .line 309
    .line 310
    iget-object v2, v2, Lu2/m;->d:Ljava/net/Socket;

    .line 311
    .line 312
    invoke-static {v2}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 313
    .line 314
    .line 315
    invoke-static {v2}, Lr2/b;->d(Ljava/net/Socket;)V

    .line 316
    .line 317
    .line 318
    iget-object v2, v1, Lu2/f;->c:Lu2/j;

    .line 319
    .line 320
    const-string v4, "call"

    .line 321
    .line 322
    invoke-static {v2, v4}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 323
    .line 324
    .line 325
    move-object v2, v3

    .line 326
    goto/16 :goto_3

    .line 327
    .line 328
    :cond_d
    monitor-enter v2

    .line 329
    :try_start_2
    iget-object v3, v1, Lu2/f;->a:Lu2/n;

    .line 330
    .line 331
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 332
    .line 333
    .line 334
    sget-object v4, Lr2/b;->a:[B

    .line 335
    .line 336
    iget-object v4, v3, Lu2/n;->d:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 337
    .line 338
    invoke-virtual {v4, v2}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    .line 339
    .line 340
    .line 341
    iget-object v4, v3, Lu2/n;->b:Lt2/c;

    .line 342
    .line 343
    iget-object v3, v3, Lu2/n;->c:Lt2/b;

    .line 344
    .line 345
    const-wide/16 v5, 0x0

    .line 346
    .line 347
    invoke-virtual {v4, v3, v5, v6}, Lt2/c;->c(Lt2/a;J)V

    .line 348
    .line 349
    .line 350
    iget-object v3, v1, Lu2/f;->c:Lu2/j;

    .line 351
    .line 352
    invoke-virtual {v3, v2}, Lu2/j;->b(Lu2/m;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 353
    .line 354
    .line 355
    monitor-exit v2

    .line 356
    iget-object v3, v1, Lu2/f;->c:Lu2/j;

    .line 357
    .line 358
    const-string v4, "call"

    .line 359
    .line 360
    invoke-static {v3, v4}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 361
    .line 362
    .line 363
    goto/16 :goto_3

    .line 364
    .line 365
    :goto_8
    invoke-virtual {v2, v3}, Lu2/m;->j(Z)Z

    .line 366
    .line 367
    .line 368
    move-result v4

    .line 369
    if-eqz v4, :cond_e

    .line 370
    .line 371
    return-object v2

    .line 372
    :cond_e
    invoke-virtual {v2}, Lu2/m;->l()V

    .line 373
    .line 374
    .line 375
    iget-object v2, v1, Lu2/f;->i:Lq2/x;

    .line 376
    .line 377
    if-nez v2, :cond_0

    .line 378
    .line 379
    iget-object v2, v1, Lu2/f;->d:LB/l;

    .line 380
    .line 381
    if-eqz v2, :cond_f

    .line 382
    .line 383
    invoke-virtual {v2}, LB/l;->l()Z

    .line 384
    .line 385
    .line 386
    move-result v2

    .line 387
    goto :goto_9

    .line 388
    :cond_f
    const/4 v2, 0x1

    .line 389
    :goto_9
    if-nez v2, :cond_0

    .line 390
    .line 391
    iget-object v2, v1, Lu2/f;->e:Lu2/p;

    .line 392
    .line 393
    if-eqz v2, :cond_10

    .line 394
    .line 395
    invoke-virtual {v2}, Lu2/p;->i()Z

    .line 396
    .line 397
    .line 398
    move-result v2

    .line 399
    goto :goto_a

    .line 400
    :cond_10
    const/4 v2, 0x1

    .line 401
    :goto_a
    if-eqz v2, :cond_11

    .line 402
    .line 403
    goto/16 :goto_0

    .line 404
    .line 405
    :cond_11
    new-instance v0, Ljava/io/IOException;

    .line 406
    .line 407
    const-string v2, "exhausted all routes"

    .line 408
    .line 409
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 410
    .line 411
    .line 412
    throw v0

    .line 413
    :catchall_1
    move-exception v0

    .line 414
    monitor-exit v2

    .line 415
    throw v0

    .line 416
    :catchall_2
    move-exception v0

    .line 417
    iget-object v2, v1, Lu2/f;->c:Lu2/j;

    .line 418
    .line 419
    iput-object v3, v2, Lu2/j;->u:Lu2/m;

    .line 420
    .line 421
    throw v0

    .line 422
    :cond_12
    new-instance v0, Ljava/util/NoSuchElementException;

    .line 423
    .line 424
    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    .line 425
    .line 426
    .line 427
    throw v0

    .line 428
    :cond_13
    new-instance v0, Ljava/io/IOException;

    .line 429
    .line 430
    const-string v2, "Canceled"

    .line 431
    .line 432
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 433
    .line 434
    .line 435
    throw v0

    .line 436
    :cond_14
    new-instance v0, Ljava/io/IOException;

    .line 437
    .line 438
    const-string v2, "Canceled"

    .line 439
    .line 440
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 441
    .line 442
    .line 443
    throw v0
.end method

.method public final b(Lq2/n;)Z
    .locals 3

    .line 1
    const-string v0, "url"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lu2/f;->b:Lq2/a;

    .line 7
    .line 8
    iget-object v0, v0, Lq2/a;->h:Lq2/n;

    .line 9
    .line 10
    iget v1, v0, Lq2/n;->e:I

    .line 11
    .line 12
    iget v2, p1, Lq2/n;->e:I

    .line 13
    .line 14
    if-ne v2, v1, :cond_0

    .line 15
    .line 16
    iget-object p1, p1, Lq2/n;->d:Ljava/lang/String;

    .line 17
    .line 18
    iget-object v0, v0, Lq2/n;->d:Ljava/lang/String;

    .line 19
    .line 20
    invoke-static {p1, v0}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 21
    .line 22
    .line 23
    move-result p1

    .line 24
    if-eqz p1, :cond_0

    .line 25
    .line 26
    const/4 p1, 0x1

    .line 27
    goto :goto_0

    .line 28
    :cond_0
    const/4 p1, 0x0

    .line 29
    :goto_0
    return p1
.end method

.method public final c(Ljava/io/IOException;)V
    .locals 2

    .line 1
    const-string v0, "e"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    const/4 v0, 0x0

    .line 7
    iput-object v0, p0, Lu2/f;->i:Lq2/x;

    .line 8
    .line 9
    instance-of v0, p1, Lx2/B;

    .line 10
    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    move-object v0, p1

    .line 14
    check-cast v0, Lx2/B;

    .line 15
    .line 16
    const/16 v1, 0x8

    .line 17
    .line 18
    iget v0, v0, Lx2/B;->g:I

    .line 19
    .line 20
    if-ne v0, v1, :cond_0

    .line 21
    .line 22
    iget p1, p0, Lu2/f;->f:I

    .line 23
    .line 24
    add-int/lit8 p1, p1, 0x1

    .line 25
    .line 26
    iput p1, p0, Lu2/f;->f:I

    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_0
    instance-of p1, p1, Lx2/a;

    .line 30
    .line 31
    if-eqz p1, :cond_1

    .line 32
    .line 33
    iget p1, p0, Lu2/f;->g:I

    .line 34
    .line 35
    add-int/lit8 p1, p1, 0x1

    .line 36
    .line 37
    iput p1, p0, Lu2/f;->g:I

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_1
    iget p1, p0, Lu2/f;->h:I

    .line 41
    .line 42
    add-int/lit8 p1, p1, 0x1

    .line 43
    .line 44
    iput p1, p0, Lu2/f;->h:I

    .line 45
    .line 46
    :goto_0
    return-void
.end method
