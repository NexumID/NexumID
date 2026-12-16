.class public final synthetic LR/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lc/b;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lh/l;


# direct methods
.method public synthetic constructor <init>(Lh/l;I)V
    .locals 0

    .line 1
    iput p2, p0, LR/g;->a:I

    iput-object p1, p0, LR/g;->b:Lh/l;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lb/l;)V
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, LR/g;->a:I

    .line 4
    .line 5
    packed-switch v1, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    iget-object v1, v0, LR/g;->b:Lh/l;

    .line 9
    .line 10
    const-string v2, "it"

    .line 11
    .line 12
    move-object/from16 v3, p1

    .line 13
    .line 14
    invoke-static {v3, v2}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    iget-object v2, v1, Lb/l;->j:Ld0/b;

    .line 18
    .line 19
    iget-object v2, v2, Ld0/b;->c:Ljava/lang/Object;

    .line 20
    .line 21
    check-cast v2, Li1/d;

    .line 22
    .line 23
    const-string v3, "android:support:activity-result"

    .line 24
    .line 25
    invoke-virtual {v2, v3}, Li1/d;->c(Ljava/lang/String;)Landroid/os/Bundle;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    if-eqz v2, :cond_5

    .line 30
    .line 31
    iget-object v1, v1, Lb/l;->n:Lb/j;

    .line 32
    .line 33
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 34
    .line 35
    .line 36
    const-string v3, "KEY_COMPONENT_ACTIVITY_REGISTERED_RCS"

    .line 37
    .line 38
    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getIntegerArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    .line 39
    .line 40
    .line 41
    move-result-object v3

    .line 42
    const-string v4, "KEY_COMPONENT_ACTIVITY_REGISTERED_KEYS"

    .line 43
    .line 44
    invoke-virtual {v2, v4}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    .line 45
    .line 46
    .line 47
    move-result-object v4

    .line 48
    if-eqz v4, :cond_5

    .line 49
    .line 50
    if-nez v3, :cond_0

    .line 51
    .line 52
    goto/16 :goto_2

    .line 53
    .line 54
    :cond_0
    const-string v5, "KEY_COMPONENT_ACTIVITY_LAUNCHED_KEYS"

    .line 55
    .line 56
    invoke-virtual {v2, v5}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    .line 57
    .line 58
    .line 59
    move-result-object v5

    .line 60
    if-eqz v5, :cond_1

    .line 61
    .line 62
    iget-object v6, v1, Lb/j;->d:Ljava/util/ArrayList;

    .line 63
    .line 64
    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 65
    .line 66
    .line 67
    :cond_1
    const-string v5, "KEY_COMPONENT_ACTIVITY_PENDING_RESULT"

    .line 68
    .line 69
    invoke-virtual {v2, v5}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    .line 70
    .line 71
    .line 72
    move-result-object v2

    .line 73
    iget-object v5, v1, Lb/j;->g:Landroid/os/Bundle;

    .line 74
    .line 75
    if-eqz v2, :cond_2

    .line 76
    .line 77
    invoke-virtual {v5, v2}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    .line 78
    .line 79
    .line 80
    :cond_2
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 81
    .line 82
    .line 83
    move-result v2

    .line 84
    const/4 v6, 0x0

    .line 85
    :goto_0
    if-ge v6, v2, :cond_5

    .line 86
    .line 87
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    move-result-object v7

    .line 91
    check-cast v7, Ljava/lang/String;

    .line 92
    .line 93
    iget-object v8, v1, Lb/j;->b:Ljava/util/LinkedHashMap;

    .line 94
    .line 95
    invoke-interface {v8, v7}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 96
    .line 97
    .line 98
    move-result v9

    .line 99
    iget-object v10, v1, Lb/j;->a:Ljava/util/LinkedHashMap;

    .line 100
    .line 101
    if-eqz v9, :cond_4

    .line 102
    .line 103
    invoke-interface {v8, v7}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    move-result-object v9

    .line 107
    check-cast v9, Ljava/lang/Integer;

    .line 108
    .line 109
    invoke-virtual {v5, v7}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    .line 110
    .line 111
    .line 112
    move-result v7

    .line 113
    if-nez v7, :cond_4

    .line 114
    .line 115
    instance-of v7, v10, La2/a;

    .line 116
    .line 117
    if-nez v7, :cond_3

    .line 118
    .line 119
    invoke-interface {v10, v9}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 120
    .line 121
    .line 122
    goto :goto_1

    .line 123
    :cond_3
    const-string v1, "kotlin.collections.MutableMap"

    .line 124
    .line 125
    invoke-static {v10, v1}, LZ1/p;->c(Ljava/lang/Object;Ljava/lang/String;)V

    .line 126
    .line 127
    .line 128
    const/4 v1, 0x0

    .line 129
    throw v1

    .line 130
    :cond_4
    :goto_1
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 131
    .line 132
    .line 133
    move-result-object v7

    .line 134
    const-string v9, "rcs[i]"

    .line 135
    .line 136
    invoke-static {v7, v9}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 137
    .line 138
    .line 139
    check-cast v7, Ljava/lang/Number;

    .line 140
    .line 141
    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    .line 142
    .line 143
    .line 144
    move-result v7

    .line 145
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 146
    .line 147
    .line 148
    move-result-object v9

    .line 149
    const-string v11, "keys[i]"

    .line 150
    .line 151
    invoke-static {v9, v11}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 152
    .line 153
    .line 154
    check-cast v9, Ljava/lang/String;

    .line 155
    .line 156
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 157
    .line 158
    .line 159
    move-result-object v11

    .line 160
    invoke-interface {v10, v11, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 161
    .line 162
    .line 163
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 164
    .line 165
    .line 166
    move-result-object v7

    .line 167
    invoke-interface {v8, v9, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 168
    .line 169
    .line 170
    add-int/lit8 v6, v6, 0x1

    .line 171
    .line 172
    goto :goto_0

    .line 173
    :cond_5
    :goto_2
    return-void

    .line 174
    :pswitch_0
    iget-object v1, v0, LR/g;->b:Lh/l;

    .line 175
    .line 176
    iget-object v1, v1, Lh/l;->y:LE/d;

    .line 177
    .line 178
    iget-object v1, v1, LE/d;->h:Ljava/lang/Object;

    .line 179
    .line 180
    check-cast v1, LR/h;

    .line 181
    .line 182
    iget-object v2, v1, LR/h;->i:LR/s;

    .line 183
    .line 184
    iget-object v3, v2, LR/s;->r:LR/h;

    .line 185
    .line 186
    if-nez v3, :cond_24

    .line 187
    .line 188
    iput-object v1, v2, LR/s;->r:LR/h;

    .line 189
    .line 190
    iput-object v1, v2, LR/s;->s:LR/h;

    .line 191
    .line 192
    iget-object v3, v2, LR/s;->k:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 193
    .line 194
    invoke-virtual {v3, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 195
    .line 196
    .line 197
    iget-object v3, v1, LR/h;->j:Lh/l;

    .line 198
    .line 199
    iget-object v4, v3, Lb/l;->w:LM1/h;

    .line 200
    .line 201
    invoke-virtual {v4}, LM1/h;->getValue()Ljava/lang/Object;

    .line 202
    .line 203
    .line 204
    move-result-object v4

    .line 205
    check-cast v4, Lb/B;

    .line 206
    .line 207
    iput-object v4, v2, LR/s;->f:Lb/B;

    .line 208
    .line 209
    iget-object v5, v2, LR/s;->g:LR/m;

    .line 210
    .line 211
    invoke-virtual {v4, v1, v5}, Lb/B;->a(Landroidx/lifecycle/u;LR/m;)V

    .line 212
    .line 213
    .line 214
    invoke-virtual {v3}, Lb/l;->c()Landroidx/lifecycle/N;

    .line 215
    .line 216
    .line 217
    move-result-object v1

    .line 218
    new-instance v3, LE/d;

    .line 219
    .line 220
    sget-object v4, LR/u;->f:LB2/a;

    .line 221
    .line 222
    invoke-direct {v3, v1, v4}, LE/d;-><init>(Landroidx/lifecycle/N;Landroidx/lifecycle/M;)V

    .line 223
    .line 224
    .line 225
    const-class v1, LR/u;

    .line 226
    .line 227
    invoke-virtual {v3, v1}, LE/d;->y(Ljava/lang/Class;)Landroidx/lifecycle/L;

    .line 228
    .line 229
    .line 230
    move-result-object v1

    .line 231
    check-cast v1, LR/u;

    .line 232
    .line 233
    iput-object v1, v2, LR/s;->E:LR/u;

    .line 234
    .line 235
    iget-object v3, v2, LR/s;->c:LM/v;

    .line 236
    .line 237
    iput-object v1, v3, LM/v;->j:Ljava/lang/Object;

    .line 238
    .line 239
    iget-object v1, v2, LR/s;->r:LR/h;

    .line 240
    .line 241
    instance-of v4, v1, Li1/e;

    .line 242
    .line 243
    if-eqz v4, :cond_1d

    .line 244
    .line 245
    invoke-virtual {v1}, LR/h;->a()Li1/d;

    .line 246
    .line 247
    .line 248
    move-result-object v1

    .line 249
    new-instance v4, LR/e;

    .line 250
    .line 251
    const/4 v5, 0x2

    .line 252
    invoke-direct {v4, v5, v2}, LR/e;-><init>(ILjava/lang/Object;)V

    .line 253
    .line 254
    .line 255
    const-string v5, "android:support:fragments"

    .line 256
    .line 257
    invoke-virtual {v1, v5, v4}, Li1/d;->e(Ljava/lang/String;Li1/c;)V

    .line 258
    .line 259
    .line 260
    invoke-virtual {v1, v5}, Li1/d;->c(Ljava/lang/String;)Landroid/os/Bundle;

    .line 261
    .line 262
    .line 263
    move-result-object v1

    .line 264
    if-eqz v1, :cond_1d

    .line 265
    .line 266
    invoke-virtual {v1}, Landroid/os/BaseBundle;->keySet()Ljava/util/Set;

    .line 267
    .line 268
    .line 269
    move-result-object v4

    .line 270
    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 271
    .line 272
    .line 273
    move-result-object v4

    .line 274
    :cond_6
    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 275
    .line 276
    .line 277
    move-result v5

    .line 278
    if-eqz v5, :cond_7

    .line 279
    .line 280
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 281
    .line 282
    .line 283
    move-result-object v5

    .line 284
    check-cast v5, Ljava/lang/String;

    .line 285
    .line 286
    const-string v6, "result_"

    .line 287
    .line 288
    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 289
    .line 290
    .line 291
    move-result v6

    .line 292
    if-eqz v6, :cond_6

    .line 293
    .line 294
    invoke-virtual {v1, v5}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    .line 295
    .line 296
    .line 297
    move-result-object v6

    .line 298
    if-eqz v6, :cond_6

    .line 299
    .line 300
    iget-object v7, v2, LR/s;->r:LR/h;

    .line 301
    .line 302
    iget-object v7, v7, LR/h;->g:Lh/l;

    .line 303
    .line 304
    invoke-virtual {v7}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    .line 305
    .line 306
    .line 307
    move-result-object v7

    .line 308
    invoke-virtual {v6, v7}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    .line 309
    .line 310
    .line 311
    const/4 v7, 0x7

    .line 312
    invoke-virtual {v5, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 313
    .line 314
    .line 315
    move-result-object v5

    .line 316
    iget-object v7, v2, LR/s;->j:Ljava/util/Map;

    .line 317
    .line 318
    invoke-interface {v7, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 319
    .line 320
    .line 321
    goto :goto_3

    .line 322
    :cond_7
    new-instance v4, Ljava/util/ArrayList;

    .line 323
    .line 324
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 325
    .line 326
    .line 327
    invoke-virtual {v1}, Landroid/os/BaseBundle;->keySet()Ljava/util/Set;

    .line 328
    .line 329
    .line 330
    move-result-object v5

    .line 331
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 332
    .line 333
    .line 334
    move-result-object v5

    .line 335
    :cond_8
    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 336
    .line 337
    .line 338
    move-result v6

    .line 339
    const-string v7, "state"

    .line 340
    .line 341
    if-eqz v6, :cond_9

    .line 342
    .line 343
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 344
    .line 345
    .line 346
    move-result-object v6

    .line 347
    check-cast v6, Ljava/lang/String;

    .line 348
    .line 349
    const-string v8, "fragment_"

    .line 350
    .line 351
    invoke-virtual {v6, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 352
    .line 353
    .line 354
    move-result v8

    .line 355
    if-eqz v8, :cond_8

    .line 356
    .line 357
    invoke-virtual {v1, v6}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    .line 358
    .line 359
    .line 360
    move-result-object v6

    .line 361
    if-eqz v6, :cond_8

    .line 362
    .line 363
    iget-object v8, v2, LR/s;->r:LR/h;

    .line 364
    .line 365
    iget-object v8, v8, LR/h;->g:Lh/l;

    .line 366
    .line 367
    invoke-virtual {v8}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    .line 368
    .line 369
    .line 370
    move-result-object v8

    .line 371
    invoke-virtual {v6, v8}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    .line 372
    .line 373
    .line 374
    invoke-virtual {v6, v7}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    .line 375
    .line 376
    .line 377
    move-result-object v6

    .line 378
    check-cast v6, LR/v;

    .line 379
    .line 380
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 381
    .line 382
    .line 383
    goto :goto_4

    .line 384
    :cond_9
    iget-object v5, v3, LM/v;->i:Ljava/lang/Object;

    .line 385
    .line 386
    check-cast v5, Ljava/util/HashMap;

    .line 387
    .line 388
    invoke-virtual {v5}, Ljava/util/HashMap;->clear()V

    .line 389
    .line 390
    .line 391
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 392
    .line 393
    .line 394
    move-result-object v4

    .line 395
    :goto_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 396
    .line 397
    .line 398
    move-result v6

    .line 399
    if-eqz v6, :cond_a

    .line 400
    .line 401
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 402
    .line 403
    .line 404
    move-result-object v6

    .line 405
    check-cast v6, LR/v;

    .line 406
    .line 407
    iget-object v8, v6, LR/v;->h:Ljava/lang/String;

    .line 408
    .line 409
    invoke-virtual {v5, v8, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 410
    .line 411
    .line 412
    goto :goto_5

    .line 413
    :cond_a
    invoke-virtual {v1, v7}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    .line 414
    .line 415
    .line 416
    move-result-object v1

    .line 417
    check-cast v1, LR/t;

    .line 418
    .line 419
    if-nez v1, :cond_b

    .line 420
    .line 421
    goto/16 :goto_f

    .line 422
    .line 423
    :cond_b
    iget-object v4, v3, LM/v;->h:Ljava/lang/Object;

    .line 424
    .line 425
    check-cast v4, Ljava/util/HashMap;

    .line 426
    .line 427
    invoke-virtual {v4}, Ljava/util/HashMap;->clear()V

    .line 428
    .line 429
    .line 430
    iget-object v6, v1, LR/t;->g:Ljava/util/ArrayList;

    .line 431
    .line 432
    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 433
    .line 434
    .line 435
    move-result-object v6

    .line 436
    :goto_6
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 437
    .line 438
    .line 439
    move-result v7

    .line 440
    const/4 v8, 0x0

    .line 441
    if-eqz v7, :cond_f

    .line 442
    .line 443
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 444
    .line 445
    .line 446
    move-result-object v7

    .line 447
    check-cast v7, Ljava/lang/String;

    .line 448
    .line 449
    invoke-virtual {v5, v7}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 450
    .line 451
    .line 452
    move-result-object v7

    .line 453
    check-cast v7, LR/v;

    .line 454
    .line 455
    if-nez v7, :cond_c

    .line 456
    .line 457
    goto :goto_6

    .line 458
    :cond_c
    iget-object v1, v2, LR/s;->E:LR/u;

    .line 459
    .line 460
    iget-object v1, v1, LR/u;->b:Ljava/util/HashMap;

    .line 461
    .line 462
    iget-object v3, v7, LR/v;->h:Ljava/lang/String;

    .line 463
    .line 464
    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 465
    .line 466
    .line 467
    move-result-object v1

    .line 468
    if-nez v1, :cond_e

    .line 469
    .line 470
    iget-object v1, v2, LR/s;->r:LR/h;

    .line 471
    .line 472
    iget-object v1, v1, LR/h;->g:Lh/l;

    .line 473
    .line 474
    invoke-virtual {v1}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    .line 475
    .line 476
    .line 477
    move-result-object v1

    .line 478
    iget-object v3, v7, LR/v;->g:Ljava/lang/String;

    .line 479
    .line 480
    iget-object v2, v2, LR/s;->t:LR/o;

    .line 481
    .line 482
    invoke-virtual {v2, v3}, LR/o;->a(Ljava/lang/String;)V

    .line 483
    .line 484
    .line 485
    iget-object v2, v7, LR/v;->p:Landroid/os/Bundle;

    .line 486
    .line 487
    if-eqz v2, :cond_d

    .line 488
    .line 489
    invoke-virtual {v2, v1}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    .line 490
    .line 491
    .line 492
    :cond_d
    throw v8

    .line 493
    :cond_e
    new-instance v1, Ljava/lang/ClassCastException;

    .line 494
    .line 495
    invoke-direct {v1}, Ljava/lang/ClassCastException;-><init>()V

    .line 496
    .line 497
    .line 498
    throw v1

    .line 499
    :cond_f
    iget-object v5, v2, LR/s;->E:LR/u;

    .line 500
    .line 501
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 502
    .line 503
    .line 504
    new-instance v6, Ljava/util/ArrayList;

    .line 505
    .line 506
    iget-object v5, v5, LR/u;->b:Ljava/util/HashMap;

    .line 507
    .line 508
    invoke-virtual {v5}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 509
    .line 510
    .line 511
    move-result-object v5

    .line 512
    invoke-direct {v6, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 513
    .line 514
    .line 515
    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 516
    .line 517
    .line 518
    move-result-object v5

    .line 519
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 520
    .line 521
    .line 522
    move-result v6

    .line 523
    if-nez v6, :cond_1c

    .line 524
    .line 525
    iget-object v5, v1, LR/t;->h:Ljava/util/ArrayList;

    .line 526
    .line 527
    iget-object v6, v3, LM/v;->g:Ljava/lang/Object;

    .line 528
    .line 529
    check-cast v6, Ljava/util/ArrayList;

    .line 530
    .line 531
    invoke-virtual {v6}, Ljava/util/ArrayList;->clear()V

    .line 532
    .line 533
    .line 534
    if-eqz v5, :cond_11

    .line 535
    .line 536
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 537
    .line 538
    .line 539
    move-result-object v5

    .line 540
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 541
    .line 542
    .line 543
    move-result v6

    .line 544
    if-nez v6, :cond_10

    .line 545
    .line 546
    goto :goto_7

    .line 547
    :cond_10
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 548
    .line 549
    .line 550
    move-result-object v1

    .line 551
    check-cast v1, Ljava/lang/String;

    .line 552
    .line 553
    invoke-virtual {v4, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 554
    .line 555
    .line 556
    move-result-object v2

    .line 557
    invoke-static {v2}, LR/y;->a(Ljava/lang/Object;)V

    .line 558
    .line 559
    .line 560
    new-instance v2, Ljava/lang/IllegalStateException;

    .line 561
    .line 562
    const-string v3, "No instantiated fragment for ("

    .line 563
    .line 564
    const-string v4, ")"

    .line 565
    .line 566
    invoke-static {v3, v1, v4}, LE/h;->n(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 567
    .line 568
    .line 569
    move-result-object v1

    .line 570
    invoke-direct {v2, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 571
    .line 572
    .line 573
    throw v2

    .line 574
    :cond_11
    :goto_7
    iget-object v4, v1, LR/t;->i:[LR/b;

    .line 575
    .line 576
    if-eqz v4, :cond_19

    .line 577
    .line 578
    new-instance v4, Ljava/util/ArrayList;

    .line 579
    .line 580
    iget-object v6, v1, LR/t;->i:[LR/b;

    .line 581
    .line 582
    array-length v6, v6

    .line 583
    invoke-direct {v4, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 584
    .line 585
    .line 586
    iput-object v4, v2, LR/s;->d:Ljava/util/ArrayList;

    .line 587
    .line 588
    const/4 v4, 0x0

    .line 589
    :goto_8
    iget-object v6, v1, LR/t;->i:[LR/b;

    .line 590
    .line 591
    array-length v7, v6

    .line 592
    if-ge v4, v7, :cond_18

    .line 593
    .line 594
    aget-object v6, v6, v4

    .line 595
    .line 596
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 597
    .line 598
    .line 599
    new-instance v7, LR/a;

    .line 600
    .line 601
    invoke-direct {v7, v2}, LR/a;-><init>(LR/s;)V

    .line 602
    .line 603
    .line 604
    const/4 v8, 0x0

    .line 605
    const/4 v9, 0x0

    .line 606
    :goto_9
    iget-object v10, v6, LR/b;->g:[I

    .line 607
    .line 608
    array-length v11, v10

    .line 609
    const/4 v12, 0x2

    .line 610
    const/4 v13, 0x1

    .line 611
    const-string v14, "FragmentManager"

    .line 612
    .line 613
    if-ge v8, v11, :cond_14

    .line 614
    .line 615
    new-instance v11, LR/w;

    .line 616
    .line 617
    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    .line 618
    .line 619
    .line 620
    add-int/lit8 v15, v8, 0x1

    .line 621
    .line 622
    aget v5, v10, v8

    .line 623
    .line 624
    iput v5, v11, LR/w;->a:I

    .line 625
    .line 626
    invoke-static {v14, v12}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    .line 627
    .line 628
    .line 629
    move-result v5

    .line 630
    if-eqz v5, :cond_12

    .line 631
    .line 632
    new-instance v5, Ljava/lang/StringBuilder;

    .line 633
    .line 634
    const-string v12, "Instantiate "

    .line 635
    .line 636
    invoke-direct {v5, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 637
    .line 638
    .line 639
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 640
    .line 641
    .line 642
    const-string v12, " op #"

    .line 643
    .line 644
    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 645
    .line 646
    .line 647
    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 648
    .line 649
    .line 650
    const-string v12, " base fragment #"

    .line 651
    .line 652
    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 653
    .line 654
    .line 655
    aget v12, v10, v15

    .line 656
    .line 657
    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 658
    .line 659
    .line 660
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 661
    .line 662
    .line 663
    move-result-object v5

    .line 664
    invoke-static {v14, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 665
    .line 666
    .line 667
    :cond_12
    invoke-static {}, Landroidx/lifecycle/n;->values()[Landroidx/lifecycle/n;

    .line 668
    .line 669
    .line 670
    move-result-object v5

    .line 671
    iget-object v12, v6, LR/b;->i:[I

    .line 672
    .line 673
    aget v12, v12, v9

    .line 674
    .line 675
    aget-object v5, v5, v12

    .line 676
    .line 677
    iput-object v5, v11, LR/w;->g:Landroidx/lifecycle/n;

    .line 678
    .line 679
    invoke-static {}, Landroidx/lifecycle/n;->values()[Landroidx/lifecycle/n;

    .line 680
    .line 681
    .line 682
    move-result-object v5

    .line 683
    iget-object v12, v6, LR/b;->j:[I

    .line 684
    .line 685
    aget v12, v12, v9

    .line 686
    .line 687
    aget-object v5, v5, v12

    .line 688
    .line 689
    iput-object v5, v11, LR/w;->h:Landroidx/lifecycle/n;

    .line 690
    .line 691
    add-int/lit8 v5, v8, 0x2

    .line 692
    .line 693
    aget v12, v10, v15

    .line 694
    .line 695
    if-eqz v12, :cond_13

    .line 696
    .line 697
    goto :goto_a

    .line 698
    :cond_13
    const/4 v13, 0x0

    .line 699
    :goto_a
    iput-boolean v13, v11, LR/w;->b:Z

    .line 700
    .line 701
    add-int/lit8 v12, v8, 0x3

    .line 702
    .line 703
    aget v5, v10, v5

    .line 704
    .line 705
    iput v5, v11, LR/w;->c:I

    .line 706
    .line 707
    add-int/lit8 v13, v8, 0x4

    .line 708
    .line 709
    aget v12, v10, v12

    .line 710
    .line 711
    iput v12, v11, LR/w;->d:I

    .line 712
    .line 713
    add-int/lit8 v14, v8, 0x5

    .line 714
    .line 715
    aget v13, v10, v13

    .line 716
    .line 717
    iput v13, v11, LR/w;->e:I

    .line 718
    .line 719
    add-int/lit8 v8, v8, 0x6

    .line 720
    .line 721
    aget v10, v10, v14

    .line 722
    .line 723
    iput v10, v11, LR/w;->f:I

    .line 724
    .line 725
    iput v5, v7, LR/a;->b:I

    .line 726
    .line 727
    iput v12, v7, LR/a;->c:I

    .line 728
    .line 729
    iput v13, v7, LR/a;->d:I

    .line 730
    .line 731
    iput v10, v7, LR/a;->e:I

    .line 732
    .line 733
    iget-object v5, v7, LR/a;->a:Ljava/util/ArrayList;

    .line 734
    .line 735
    invoke-virtual {v5, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 736
    .line 737
    .line 738
    iget v5, v7, LR/a;->b:I

    .line 739
    .line 740
    iput v5, v11, LR/w;->c:I

    .line 741
    .line 742
    iget v5, v7, LR/a;->c:I

    .line 743
    .line 744
    iput v5, v11, LR/w;->d:I

    .line 745
    .line 746
    iget v5, v7, LR/a;->d:I

    .line 747
    .line 748
    iput v5, v11, LR/w;->e:I

    .line 749
    .line 750
    iget v5, v7, LR/a;->e:I

    .line 751
    .line 752
    iput v5, v11, LR/w;->f:I

    .line 753
    .line 754
    add-int/lit8 v9, v9, 0x1

    .line 755
    .line 756
    goto/16 :goto_9

    .line 757
    .line 758
    :cond_14
    iget v5, v6, LR/b;->k:I

    .line 759
    .line 760
    iput v5, v7, LR/a;->f:I

    .line 761
    .line 762
    iget-object v5, v6, LR/b;->l:Ljava/lang/String;

    .line 763
    .line 764
    iput-object v5, v7, LR/a;->h:Ljava/lang/String;

    .line 765
    .line 766
    iput-boolean v13, v7, LR/a;->g:Z

    .line 767
    .line 768
    iget v5, v6, LR/b;->n:I

    .line 769
    .line 770
    iput v5, v7, LR/a;->i:I

    .line 771
    .line 772
    iget-object v5, v6, LR/b;->o:Ljava/lang/CharSequence;

    .line 773
    .line 774
    iput-object v5, v7, LR/a;->j:Ljava/lang/CharSequence;

    .line 775
    .line 776
    iget v5, v6, LR/b;->p:I

    .line 777
    .line 778
    iput v5, v7, LR/a;->k:I

    .line 779
    .line 780
    iget-object v5, v6, LR/b;->q:Ljava/lang/CharSequence;

    .line 781
    .line 782
    iput-object v5, v7, LR/a;->l:Ljava/lang/CharSequence;

    .line 783
    .line 784
    iget-object v5, v6, LR/b;->r:Ljava/util/ArrayList;

    .line 785
    .line 786
    iput-object v5, v7, LR/a;->m:Ljava/util/ArrayList;

    .line 787
    .line 788
    iget-object v5, v6, LR/b;->s:Ljava/util/ArrayList;

    .line 789
    .line 790
    iput-object v5, v7, LR/a;->n:Ljava/util/ArrayList;

    .line 791
    .line 792
    iget-boolean v5, v6, LR/b;->t:Z

    .line 793
    .line 794
    iput-boolean v5, v7, LR/a;->o:Z

    .line 795
    .line 796
    iget v5, v6, LR/b;->m:I

    .line 797
    .line 798
    iput v5, v7, LR/a;->q:I

    .line 799
    .line 800
    const/4 v5, 0x0

    .line 801
    :goto_b
    iget-object v8, v6, LR/b;->h:Ljava/util/ArrayList;

    .line 802
    .line 803
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 804
    .line 805
    .line 806
    move-result v9

    .line 807
    if-ge v5, v9, :cond_16

    .line 808
    .line 809
    invoke-virtual {v8, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 810
    .line 811
    .line 812
    move-result-object v8

    .line 813
    check-cast v8, Ljava/lang/String;

    .line 814
    .line 815
    if-eqz v8, :cond_15

    .line 816
    .line 817
    iget-object v9, v7, LR/a;->a:Ljava/util/ArrayList;

    .line 818
    .line 819
    invoke-virtual {v9, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 820
    .line 821
    .line 822
    move-result-object v9

    .line 823
    check-cast v9, LR/w;

    .line 824
    .line 825
    iget-object v10, v3, LM/v;->h:Ljava/lang/Object;

    .line 826
    .line 827
    check-cast v10, Ljava/util/HashMap;

    .line 828
    .line 829
    invoke-virtual {v10, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 830
    .line 831
    .line 832
    move-result-object v8

    .line 833
    invoke-static {v8}, LR/y;->a(Ljava/lang/Object;)V

    .line 834
    .line 835
    .line 836
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 837
    .line 838
    .line 839
    :cond_15
    add-int/lit8 v5, v5, 0x1

    .line 840
    .line 841
    goto :goto_b

    .line 842
    :cond_16
    invoke-virtual {v7, v13}, LR/a;->a(I)V

    .line 843
    .line 844
    .line 845
    invoke-static {v14, v12}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    .line 846
    .line 847
    .line 848
    move-result v5

    .line 849
    if-eqz v5, :cond_17

    .line 850
    .line 851
    new-instance v5, Ljava/lang/StringBuilder;

    .line 852
    .line 853
    const-string v6, "restoreAllState: back stack #"

    .line 854
    .line 855
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 856
    .line 857
    .line 858
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 859
    .line 860
    .line 861
    const-string v6, " (index "

    .line 862
    .line 863
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 864
    .line 865
    .line 866
    iget v6, v7, LR/a;->q:I

    .line 867
    .line 868
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 869
    .line 870
    .line 871
    const-string v6, "): "

    .line 872
    .line 873
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 874
    .line 875
    .line 876
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 877
    .line 878
    .line 879
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 880
    .line 881
    .line 882
    move-result-object v5

    .line 883
    invoke-static {v14, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 884
    .line 885
    .line 886
    new-instance v5, LR/x;

    .line 887
    .line 888
    invoke-direct {v5}, LR/x;-><init>()V

    .line 889
    .line 890
    .line 891
    new-instance v6, Ljava/io/PrintWriter;

    .line 892
    .line 893
    invoke-direct {v6, v5}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    .line 894
    .line 895
    .line 896
    const-string v5, "  "

    .line 897
    .line 898
    const/4 v9, 0x0

    .line 899
    invoke-virtual {v7, v5, v6, v9}, LR/a;->b(Ljava/lang/String;Ljava/io/PrintWriter;Z)V

    .line 900
    .line 901
    .line 902
    invoke-virtual {v6}, Ljava/io/PrintWriter;->close()V

    .line 903
    .line 904
    .line 905
    goto :goto_c

    .line 906
    :cond_17
    const/4 v9, 0x0

    .line 907
    :goto_c
    iget-object v5, v2, LR/s;->d:Ljava/util/ArrayList;

    .line 908
    .line 909
    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 910
    .line 911
    .line 912
    add-int/lit8 v4, v4, 0x1

    .line 913
    .line 914
    goto/16 :goto_8

    .line 915
    .line 916
    :cond_18
    const/4 v9, 0x0

    .line 917
    goto :goto_d

    .line 918
    :cond_19
    const/4 v9, 0x0

    .line 919
    iput-object v8, v2, LR/s;->d:Ljava/util/ArrayList;

    .line 920
    .line 921
    :goto_d
    iget-object v4, v2, LR/s;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 922
    .line 923
    iget v5, v1, LR/t;->j:I

    .line 924
    .line 925
    invoke-virtual {v4, v5}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 926
    .line 927
    .line 928
    iget-object v4, v1, LR/t;->k:Ljava/lang/String;

    .line 929
    .line 930
    if-eqz v4, :cond_1a

    .line 931
    .line 932
    iget-object v3, v3, LM/v;->h:Ljava/lang/Object;

    .line 933
    .line 934
    check-cast v3, Ljava/util/HashMap;

    .line 935
    .line 936
    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 937
    .line 938
    .line 939
    move-result-object v3

    .line 940
    invoke-static {v3}, LR/y;->a(Ljava/lang/Object;)V

    .line 941
    .line 942
    .line 943
    :cond_1a
    iget-object v3, v1, LR/t;->l:Ljava/util/ArrayList;

    .line 944
    .line 945
    if-eqz v3, :cond_1b

    .line 946
    .line 947
    const/4 v5, 0x0

    .line 948
    :goto_e
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 949
    .line 950
    .line 951
    move-result v4

    .line 952
    if-ge v5, v4, :cond_1b

    .line 953
    .line 954
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 955
    .line 956
    .line 957
    move-result-object v4

    .line 958
    check-cast v4, Ljava/lang/String;

    .line 959
    .line 960
    iget-object v6, v1, LR/t;->m:Ljava/util/ArrayList;

    .line 961
    .line 962
    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 963
    .line 964
    .line 965
    move-result-object v6

    .line 966
    check-cast v6, LR/c;

    .line 967
    .line 968
    iget-object v7, v2, LR/s;->i:Ljava/util/Map;

    .line 969
    .line 970
    invoke-interface {v7, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 971
    .line 972
    .line 973
    add-int/lit8 v5, v5, 0x1

    .line 974
    .line 975
    goto :goto_e

    .line 976
    :cond_1b
    new-instance v3, Ljava/util/ArrayDeque;

    .line 977
    .line 978
    iget-object v1, v1, LR/t;->n:Ljava/util/ArrayList;

    .line 979
    .line 980
    invoke-direct {v3, v1}, Ljava/util/ArrayDeque;-><init>(Ljava/util/Collection;)V

    .line 981
    .line 982
    .line 983
    iput-object v3, v2, LR/s;->x:Ljava/util/ArrayDeque;

    .line 984
    .line 985
    goto :goto_f

    .line 986
    :cond_1c
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 987
    .line 988
    .line 989
    move-result-object v1

    .line 990
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 991
    .line 992
    .line 993
    new-instance v1, Ljava/lang/ClassCastException;

    .line 994
    .line 995
    invoke-direct {v1}, Ljava/lang/ClassCastException;-><init>()V

    .line 996
    .line 997
    .line 998
    throw v1

    .line 999
    :cond_1d
    :goto_f
    iget-object v1, v2, LR/s;->r:LR/h;

    .line 1000
    .line 1001
    instance-of v3, v1, Ld/d;

    .line 1002
    .line 1003
    if-eqz v3, :cond_1e

    .line 1004
    .line 1005
    iget-object v1, v1, LR/h;->j:Lh/l;

    .line 1006
    .line 1007
    new-instance v3, LR/p;

    .line 1008
    .line 1009
    const/4 v4, 0x2

    .line 1010
    invoke-direct {v3, v4}, LR/p;-><init>(I)V

    .line 1011
    .line 1012
    .line 1013
    new-instance v4, LR/l;

    .line 1014
    .line 1015
    const/4 v5, 0x1

    .line 1016
    invoke-direct {v4, v2, v5}, LR/l;-><init>(LR/s;I)V

    .line 1017
    .line 1018
    .line 1019
    const-string v5, "FragmentManager:StartActivityForResult"

    .line 1020
    .line 1021
    iget-object v1, v1, Lb/l;->n:Lb/j;

    .line 1022
    .line 1023
    invoke-virtual {v1, v5, v3, v4}, Lb/j;->b(Ljava/lang/String;Ly2/d;LR/l;)LB/c;

    .line 1024
    .line 1025
    .line 1026
    move-result-object v3

    .line 1027
    iput-object v3, v2, LR/s;->u:LB/c;

    .line 1028
    .line 1029
    new-instance v3, LR/p;

    .line 1030
    .line 1031
    const/4 v4, 0x0

    .line 1032
    invoke-direct {v3, v4}, LR/p;-><init>(I)V

    .line 1033
    .line 1034
    .line 1035
    new-instance v4, LR/l;

    .line 1036
    .line 1037
    const/4 v5, 0x2

    .line 1038
    invoke-direct {v4, v2, v5}, LR/l;-><init>(LR/s;I)V

    .line 1039
    .line 1040
    .line 1041
    const-string v5, "FragmentManager:StartIntentSenderForResult"

    .line 1042
    .line 1043
    invoke-virtual {v1, v5, v3, v4}, Lb/j;->b(Ljava/lang/String;Ly2/d;LR/l;)LB/c;

    .line 1044
    .line 1045
    .line 1046
    move-result-object v3

    .line 1047
    iput-object v3, v2, LR/s;->v:LB/c;

    .line 1048
    .line 1049
    new-instance v3, LR/p;

    .line 1050
    .line 1051
    const/4 v4, 0x1

    .line 1052
    invoke-direct {v3, v4}, LR/p;-><init>(I)V

    .line 1053
    .line 1054
    .line 1055
    new-instance v4, LR/l;

    .line 1056
    .line 1057
    const/4 v5, 0x0

    .line 1058
    invoke-direct {v4, v2, v5}, LR/l;-><init>(LR/s;I)V

    .line 1059
    .line 1060
    .line 1061
    const-string v5, "FragmentManager:RequestPermissions"

    .line 1062
    .line 1063
    invoke-virtual {v1, v5, v3, v4}, Lb/j;->b(Ljava/lang/String;Ly2/d;LR/l;)LB/c;

    .line 1064
    .line 1065
    .line 1066
    move-result-object v1

    .line 1067
    iput-object v1, v2, LR/s;->w:LB/c;

    .line 1068
    .line 1069
    :cond_1e
    iget-object v1, v2, LR/s;->r:LR/h;

    .line 1070
    .line 1071
    instance-of v3, v1, Lv/g;

    .line 1072
    .line 1073
    const-string v4, "listener"

    .line 1074
    .line 1075
    if-eqz v3, :cond_1f

    .line 1076
    .line 1077
    iget-object v1, v1, LR/h;->j:Lh/l;

    .line 1078
    .line 1079
    iget-object v3, v2, LR/s;->l:LR/k;

    .line 1080
    .line 1081
    invoke-static {v3, v4}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1082
    .line 1083
    .line 1084
    iget-object v1, v1, Lb/l;->o:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 1085
    .line 1086
    invoke-virtual {v1, v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 1087
    .line 1088
    .line 1089
    :cond_1f
    iget-object v1, v2, LR/s;->r:LR/h;

    .line 1090
    .line 1091
    instance-of v3, v1, Lv/h;

    .line 1092
    .line 1093
    if-eqz v3, :cond_20

    .line 1094
    .line 1095
    iget-object v1, v1, LR/h;->j:Lh/l;

    .line 1096
    .line 1097
    iget-object v3, v2, LR/s;->m:LR/k;

    .line 1098
    .line 1099
    invoke-static {v3, v4}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1100
    .line 1101
    .line 1102
    iget-object v1, v1, Lb/l;->p:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 1103
    .line 1104
    invoke-virtual {v1, v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 1105
    .line 1106
    .line 1107
    :cond_20
    iget-object v1, v2, LR/s;->r:LR/h;

    .line 1108
    .line 1109
    instance-of v3, v1, Lu/j;

    .line 1110
    .line 1111
    if-eqz v3, :cond_21

    .line 1112
    .line 1113
    iget-object v1, v1, LR/h;->j:Lh/l;

    .line 1114
    .line 1115
    iget-object v3, v2, LR/s;->n:LR/k;

    .line 1116
    .line 1117
    invoke-static {v3, v4}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1118
    .line 1119
    .line 1120
    iget-object v1, v1, Lb/l;->r:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 1121
    .line 1122
    invoke-virtual {v1, v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 1123
    .line 1124
    .line 1125
    :cond_21
    iget-object v1, v2, LR/s;->r:LR/h;

    .line 1126
    .line 1127
    instance-of v3, v1, Lu/k;

    .line 1128
    .line 1129
    if-eqz v3, :cond_22

    .line 1130
    .line 1131
    iget-object v1, v1, LR/h;->j:Lh/l;

    .line 1132
    .line 1133
    iget-object v3, v2, LR/s;->o:LR/k;

    .line 1134
    .line 1135
    invoke-static {v3, v4}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1136
    .line 1137
    .line 1138
    iget-object v1, v1, Lb/l;->s:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 1139
    .line 1140
    invoke-virtual {v1, v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 1141
    .line 1142
    .line 1143
    :cond_22
    iget-object v1, v2, LR/s;->r:LR/h;

    .line 1144
    .line 1145
    instance-of v3, v1, LE/n;

    .line 1146
    .line 1147
    if-eqz v3, :cond_23

    .line 1148
    .line 1149
    iget-object v1, v1, LR/h;->j:Lh/l;

    .line 1150
    .line 1151
    const-string v3, "provider"

    .line 1152
    .line 1153
    iget-object v2, v2, LR/s;->p:LR/n;

    .line 1154
    .line 1155
    invoke-static {v2, v3}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1156
    .line 1157
    .line 1158
    iget-object v1, v1, Lb/l;->i:LE/o;

    .line 1159
    .line 1160
    iget-object v3, v1, LE/o;->h:Ljava/lang/Object;

    .line 1161
    .line 1162
    check-cast v3, Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 1163
    .line 1164
    invoke-virtual {v3, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 1165
    .line 1166
    .line 1167
    iget-object v1, v1, LE/o;->g:Ljava/lang/Object;

    .line 1168
    .line 1169
    check-cast v1, Ljava/lang/Runnable;

    .line 1170
    .line 1171
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 1172
    .line 1173
    .line 1174
    :cond_23
    return-void

    .line 1175
    :cond_24
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 1176
    .line 1177
    const-string v2, "Already attached"

    .line 1178
    .line 1179
    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 1180
    .line 1181
    .line 1182
    throw v1

    .line 1183
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
