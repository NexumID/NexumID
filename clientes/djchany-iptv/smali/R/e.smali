.class public final synthetic LR/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Li1/c;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, LR/e;->a:I

    iput-object p2, p0, LR/e;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Landroid/os/Bundle;
    .locals 13

    .line 1
    iget v0, p0, LR/e;->a:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, LR/e;->b:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v0, LR/s;

    .line 9
    .line 10
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    new-instance v1, Landroid/os/Bundle;

    .line 14
    .line 15
    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0}, LR/s;->b()Ljava/util/HashSet;

    .line 19
    .line 20
    .line 21
    move-result-object v2

    .line 22
    invoke-virtual {v2}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 23
    .line 24
    .line 25
    move-result-object v2

    .line 26
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 27
    .line 28
    .line 29
    move-result v3

    .line 30
    if-eqz v3, :cond_0

    .line 31
    .line 32
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v3

    .line 36
    check-cast v3, LR/z;

    .line 37
    .line 38
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 39
    .line 40
    .line 41
    goto :goto_0

    .line 42
    :cond_0
    invoke-virtual {v0}, LR/s;->b()Ljava/util/HashSet;

    .line 43
    .line 44
    .line 45
    move-result-object v2

    .line 46
    invoke-virtual {v2}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 47
    .line 48
    .line 49
    move-result-object v2

    .line 50
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 51
    .line 52
    .line 53
    move-result v3

    .line 54
    const/4 v4, 0x0

    .line 55
    if-nez v3, :cond_c

    .line 56
    .line 57
    const/4 v2, 0x1

    .line 58
    invoke-virtual {v0, v2}, LR/s;->e(Z)Z

    .line 59
    .line 60
    .line 61
    iput-boolean v2, v0, LR/s;->y:Z

    .line 62
    .line 63
    iget-object v2, v0, LR/s;->E:LR/u;

    .line 64
    .line 65
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 66
    .line 67
    .line 68
    iget-object v2, v0, LR/s;->c:LM/v;

    .line 69
    .line 70
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 71
    .line 72
    .line 73
    new-instance v3, Ljava/util/ArrayList;

    .line 74
    .line 75
    iget-object v2, v2, LM/v;->h:Ljava/lang/Object;

    .line 76
    .line 77
    check-cast v2, Ljava/util/HashMap;

    .line 78
    .line 79
    invoke-virtual {v2}, Ljava/util/HashMap;->size()I

    .line 80
    .line 81
    .line 82
    move-result v5

    .line 83
    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 84
    .line 85
    .line 86
    invoke-virtual {v2}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 87
    .line 88
    .line 89
    move-result-object v2

    .line 90
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 91
    .line 92
    .line 93
    move-result-object v2

    .line 94
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 95
    .line 96
    .line 97
    move-result v5

    .line 98
    if-eqz v5, :cond_2

    .line 99
    .line 100
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 101
    .line 102
    .line 103
    move-result-object v5

    .line 104
    if-nez v5, :cond_1

    .line 105
    .line 106
    goto :goto_1

    .line 107
    :cond_1
    new-instance v0, Ljava/lang/ClassCastException;

    .line 108
    .line 109
    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    .line 110
    .line 111
    .line 112
    throw v0

    .line 113
    :cond_2
    iget-object v2, v0, LR/s;->c:LM/v;

    .line 114
    .line 115
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 116
    .line 117
    .line 118
    new-instance v5, Ljava/util/ArrayList;

    .line 119
    .line 120
    iget-object v2, v2, LM/v;->i:Ljava/lang/Object;

    .line 121
    .line 122
    check-cast v2, Ljava/util/HashMap;

    .line 123
    .line 124
    invoke-virtual {v2}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 125
    .line 126
    .line 127
    move-result-object v2

    .line 128
    invoke-direct {v5, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 129
    .line 130
    .line 131
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    .line 132
    .line 133
    .line 134
    move-result v2

    .line 135
    const/4 v6, 0x2

    .line 136
    if-eqz v2, :cond_3

    .line 137
    .line 138
    const-string v0, "FragmentManager"

    .line 139
    .line 140
    invoke-static {v0, v6}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    .line 141
    .line 142
    .line 143
    move-result v0

    .line 144
    if-eqz v0, :cond_9

    .line 145
    .line 146
    const-string v0, "FragmentManager"

    .line 147
    .line 148
    const-string v2, "saveAllState: no fragments!"

    .line 149
    .line 150
    invoke-static {v0, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    .line 152
    .line 153
    goto/16 :goto_6

    .line 154
    .line 155
    :cond_3
    iget-object v2, v0, LR/s;->c:LM/v;

    .line 156
    .line 157
    iget-object v7, v2, LM/v;->g:Ljava/lang/Object;

    .line 158
    .line 159
    check-cast v7, Ljava/util/ArrayList;

    .line 160
    .line 161
    monitor-enter v7

    .line 162
    :try_start_0
    iget-object v8, v2, LM/v;->g:Ljava/lang/Object;

    .line 163
    .line 164
    check-cast v8, Ljava/util/ArrayList;

    .line 165
    .line 166
    invoke-virtual {v8}, Ljava/util/ArrayList;->isEmpty()Z

    .line 167
    .line 168
    .line 169
    move-result v8

    .line 170
    if-eqz v8, :cond_4

    .line 171
    .line 172
    monitor-exit v7

    .line 173
    move-object v8, v4

    .line 174
    goto :goto_2

    .line 175
    :catchall_0
    move-exception v0

    .line 176
    goto/16 :goto_7

    .line 177
    .line 178
    :cond_4
    new-instance v8, Ljava/util/ArrayList;

    .line 179
    .line 180
    iget-object v9, v2, LM/v;->g:Ljava/lang/Object;

    .line 181
    .line 182
    check-cast v9, Ljava/util/ArrayList;

    .line 183
    .line 184
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    .line 185
    .line 186
    .line 187
    move-result v9

    .line 188
    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    .line 189
    .line 190
    .line 191
    iget-object v2, v2, LM/v;->g:Ljava/lang/Object;

    .line 192
    .line 193
    check-cast v2, Ljava/util/ArrayList;

    .line 194
    .line 195
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 196
    .line 197
    .line 198
    move-result-object v2

    .line 199
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 200
    .line 201
    .line 202
    move-result v9

    .line 203
    if-nez v9, :cond_a

    .line 204
    .line 205
    monitor-exit v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 206
    :goto_2
    iget-object v2, v0, LR/s;->d:Ljava/util/ArrayList;

    .line 207
    .line 208
    if-eqz v2, :cond_6

    .line 209
    .line 210
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 211
    .line 212
    .line 213
    move-result v2

    .line 214
    if-lez v2, :cond_6

    .line 215
    .line 216
    new-array v7, v2, [LR/b;

    .line 217
    .line 218
    const/4 v9, 0x0

    .line 219
    :goto_3
    if-ge v9, v2, :cond_7

    .line 220
    .line 221
    new-instance v10, LR/b;

    .line 222
    .line 223
    iget-object v11, v0, LR/s;->d:Ljava/util/ArrayList;

    .line 224
    .line 225
    invoke-virtual {v11, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 226
    .line 227
    .line 228
    move-result-object v11

    .line 229
    check-cast v11, LR/a;

    .line 230
    .line 231
    invoke-direct {v10, v11}, LR/b;-><init>(LR/a;)V

    .line 232
    .line 233
    .line 234
    aput-object v10, v7, v9

    .line 235
    .line 236
    const-string v10, "FragmentManager"

    .line 237
    .line 238
    invoke-static {v10, v6}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    .line 239
    .line 240
    .line 241
    move-result v10

    .line 242
    if-eqz v10, :cond_5

    .line 243
    .line 244
    const-string v10, "FragmentManager"

    .line 245
    .line 246
    new-instance v11, Ljava/lang/StringBuilder;

    .line 247
    .line 248
    const-string v12, "saveAllState: adding back stack #"

    .line 249
    .line 250
    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 251
    .line 252
    .line 253
    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 254
    .line 255
    .line 256
    const-string v12, ": "

    .line 257
    .line 258
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 259
    .line 260
    .line 261
    iget-object v12, v0, LR/s;->d:Ljava/util/ArrayList;

    .line 262
    .line 263
    invoke-virtual {v12, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 264
    .line 265
    .line 266
    move-result-object v12

    .line 267
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 268
    .line 269
    .line 270
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 271
    .line 272
    .line 273
    move-result-object v11

    .line 274
    invoke-static {v10, v11}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 275
    .line 276
    .line 277
    :cond_5
    add-int/lit8 v9, v9, 0x1

    .line 278
    .line 279
    goto :goto_3

    .line 280
    :cond_6
    move-object v7, v4

    .line 281
    :cond_7
    new-instance v2, LR/t;

    .line 282
    .line 283
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 284
    .line 285
    .line 286
    iput-object v4, v2, LR/t;->k:Ljava/lang/String;

    .line 287
    .line 288
    new-instance v4, Ljava/util/ArrayList;

    .line 289
    .line 290
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 291
    .line 292
    .line 293
    iput-object v4, v2, LR/t;->l:Ljava/util/ArrayList;

    .line 294
    .line 295
    new-instance v6, Ljava/util/ArrayList;

    .line 296
    .line 297
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 298
    .line 299
    .line 300
    iput-object v6, v2, LR/t;->m:Ljava/util/ArrayList;

    .line 301
    .line 302
    iput-object v3, v2, LR/t;->g:Ljava/util/ArrayList;

    .line 303
    .line 304
    iput-object v8, v2, LR/t;->h:Ljava/util/ArrayList;

    .line 305
    .line 306
    iput-object v7, v2, LR/t;->i:[LR/b;

    .line 307
    .line 308
    iget-object v3, v0, LR/s;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 309
    .line 310
    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    .line 311
    .line 312
    .line 313
    move-result v3

    .line 314
    iput v3, v2, LR/t;->j:I

    .line 315
    .line 316
    iget-object v3, v0, LR/s;->i:Ljava/util/Map;

    .line 317
    .line 318
    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 319
    .line 320
    .line 321
    move-result-object v3

    .line 322
    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 323
    .line 324
    .line 325
    iget-object v3, v0, LR/s;->i:Ljava/util/Map;

    .line 326
    .line 327
    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 328
    .line 329
    .line 330
    move-result-object v3

    .line 331
    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 332
    .line 333
    .line 334
    new-instance v3, Ljava/util/ArrayList;

    .line 335
    .line 336
    iget-object v4, v0, LR/s;->x:Ljava/util/ArrayDeque;

    .line 337
    .line 338
    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 339
    .line 340
    .line 341
    iput-object v3, v2, LR/t;->n:Ljava/util/ArrayList;

    .line 342
    .line 343
    const-string v3, "state"

    .line 344
    .line 345
    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 346
    .line 347
    .line 348
    iget-object v2, v0, LR/s;->j:Ljava/util/Map;

    .line 349
    .line 350
    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 351
    .line 352
    .line 353
    move-result-object v2

    .line 354
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 355
    .line 356
    .line 357
    move-result-object v2

    .line 358
    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 359
    .line 360
    .line 361
    move-result v3

    .line 362
    if-eqz v3, :cond_8

    .line 363
    .line 364
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 365
    .line 366
    .line 367
    move-result-object v3

    .line 368
    check-cast v3, Ljava/lang/String;

    .line 369
    .line 370
    new-instance v4, Ljava/lang/StringBuilder;

    .line 371
    .line 372
    const-string v6, "result_"

    .line 373
    .line 374
    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 375
    .line 376
    .line 377
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 378
    .line 379
    .line 380
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 381
    .line 382
    .line 383
    move-result-object v4

    .line 384
    iget-object v6, v0, LR/s;->j:Ljava/util/Map;

    .line 385
    .line 386
    invoke-interface {v6, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 387
    .line 388
    .line 389
    move-result-object v3

    .line 390
    check-cast v3, Landroid/os/Bundle;

    .line 391
    .line 392
    invoke-virtual {v1, v4, v3}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 393
    .line 394
    .line 395
    goto :goto_4

    .line 396
    :cond_8
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 397
    .line 398
    .line 399
    move-result-object v0

    .line 400
    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 401
    .line 402
    .line 403
    move-result v2

    .line 404
    if-eqz v2, :cond_9

    .line 405
    .line 406
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 407
    .line 408
    .line 409
    move-result-object v2

    .line 410
    check-cast v2, LR/v;

    .line 411
    .line 412
    new-instance v3, Landroid/os/Bundle;

    .line 413
    .line 414
    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 415
    .line 416
    .line 417
    const-string v4, "state"

    .line 418
    .line 419
    invoke-virtual {v3, v4, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 420
    .line 421
    .line 422
    new-instance v4, Ljava/lang/StringBuilder;

    .line 423
    .line 424
    const-string v5, "fragment_"

    .line 425
    .line 426
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 427
    .line 428
    .line 429
    iget-object v2, v2, LR/v;->h:Ljava/lang/String;

    .line 430
    .line 431
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 432
    .line 433
    .line 434
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 435
    .line 436
    .line 437
    move-result-object v2

    .line 438
    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 439
    .line 440
    .line 441
    goto :goto_5

    .line 442
    :cond_9
    :goto_6
    return-object v1

    .line 443
    :cond_a
    :try_start_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 444
    .line 445
    .line 446
    move-result-object v0

    .line 447
    if-nez v0, :cond_b

    .line 448
    .line 449
    throw v4

    .line 450
    :cond_b
    new-instance v0, Ljava/lang/ClassCastException;

    .line 451
    .line 452
    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    .line 453
    .line 454
    .line 455
    throw v0

    .line 456
    :goto_7
    monitor-exit v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 457
    throw v0

    .line 458
    :cond_c
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 459
    .line 460
    .line 461
    move-result-object v0

    .line 462
    check-cast v0, LR/z;

    .line 463
    .line 464
    invoke-virtual {v0}, LR/z;->a()V

    .line 465
    .line 466
    .line 467
    throw v4

    .line 468
    :pswitch_0
    iget-object v0, p0, LR/e;->b:Ljava/lang/Object;

    .line 469
    .line 470
    check-cast v0, Lh/l;

    .line 471
    .line 472
    new-instance v1, Landroid/os/Bundle;

    .line 473
    .line 474
    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 475
    .line 476
    .line 477
    iget-object v0, v0, Lb/l;->n:Lb/j;

    .line 478
    .line 479
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 480
    .line 481
    .line 482
    new-instance v2, Ljava/util/ArrayList;

    .line 483
    .line 484
    iget-object v3, v0, Lb/j;->b:Ljava/util/LinkedHashMap;

    .line 485
    .line 486
    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    .line 487
    .line 488
    .line 489
    move-result-object v4

    .line 490
    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 491
    .line 492
    .line 493
    const-string v4, "KEY_COMPONENT_ACTIVITY_REGISTERED_RCS"

    .line 494
    .line 495
    invoke-virtual {v1, v4, v2}, Landroid/os/Bundle;->putIntegerArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 496
    .line 497
    .line 498
    new-instance v2, Ljava/util/ArrayList;

    .line 499
    .line 500
    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    .line 501
    .line 502
    .line 503
    move-result-object v3

    .line 504
    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 505
    .line 506
    .line 507
    const-string v3, "KEY_COMPONENT_ACTIVITY_REGISTERED_KEYS"

    .line 508
    .line 509
    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 510
    .line 511
    .line 512
    new-instance v2, Ljava/util/ArrayList;

    .line 513
    .line 514
    iget-object v3, v0, Lb/j;->d:Ljava/util/ArrayList;

    .line 515
    .line 516
    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 517
    .line 518
    .line 519
    const-string v3, "KEY_COMPONENT_ACTIVITY_LAUNCHED_KEYS"

    .line 520
    .line 521
    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 522
    .line 523
    .line 524
    new-instance v2, Landroid/os/Bundle;

    .line 525
    .line 526
    iget-object v0, v0, Lb/j;->g:Landroid/os/Bundle;

    .line 527
    .line 528
    invoke-direct {v2, v0}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    .line 529
    .line 530
    .line 531
    const-string v0, "KEY_COMPONENT_ACTIVITY_PENDING_RESULT"

    .line 532
    .line 533
    invoke-virtual {v1, v0, v2}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 534
    .line 535
    .line 536
    return-object v1

    .line 537
    :pswitch_1
    iget-object v0, p0, LR/e;->b:Ljava/lang/Object;

    .line 538
    .line 539
    check-cast v0, Lh/l;

    .line 540
    .line 541
    iget-object v1, v0, Lh/l;->y:LE/d;

    .line 542
    .line 543
    iget-object v1, v1, LE/d;->h:Ljava/lang/Object;

    .line 544
    .line 545
    check-cast v1, LR/h;

    .line 546
    .line 547
    iget-object v1, v1, LR/h;->i:LR/s;

    .line 548
    .line 549
    iget-object v1, v1, LR/s;->c:LM/v;

    .line 550
    .line 551
    invoke-virtual {v1}, LM/v;->h()Ljava/util/List;

    .line 552
    .line 553
    .line 554
    move-result-object v1

    .line 555
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 556
    .line 557
    .line 558
    move-result-object v1

    .line 559
    :goto_8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 560
    .line 561
    .line 562
    move-result v2

    .line 563
    if-eqz v2, :cond_e

    .line 564
    .line 565
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 566
    .line 567
    .line 568
    move-result-object v2

    .line 569
    if-nez v2, :cond_d

    .line 570
    .line 571
    goto :goto_8

    .line 572
    :cond_d
    new-instance v0, Ljava/lang/ClassCastException;

    .line 573
    .line 574
    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    .line 575
    .line 576
    .line 577
    throw v0

    .line 578
    :cond_e
    iget-object v0, v0, Lh/l;->z:Landroidx/lifecycle/w;

    .line 579
    .line 580
    sget-object v1, Landroidx/lifecycle/m;->ON_STOP:Landroidx/lifecycle/m;

    .line 581
    .line 582
    invoke-virtual {v0, v1}, Landroidx/lifecycle/w;->s(Landroidx/lifecycle/m;)V

    .line 583
    .line 584
    .line 585
    new-instance v0, Landroid/os/Bundle;

    .line 586
    .line 587
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 588
    .line 589
    .line 590
    return-object v0

    .line 591
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
