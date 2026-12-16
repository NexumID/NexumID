.class public abstract Lx/g;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lk0/p;

.field public static final b:Lh1/b0;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x1d

    .line 4
    .line 5
    if-lt v0, v1, :cond_0

    .line 6
    .line 7
    new-instance v0, Lx/l;

    .line 8
    .line 9
    invoke-direct {v0}, Lk0/p;-><init>()V

    .line 10
    .line 11
    .line 12
    sput-object v0, Lx/g;->a:Lk0/p;

    .line 13
    .line 14
    goto :goto_0

    .line 15
    :cond_0
    const/16 v1, 0x1c

    .line 16
    .line 17
    if-lt v0, v1, :cond_1

    .line 18
    .line 19
    new-instance v0, Lx/k;

    .line 20
    .line 21
    invoke-direct {v0}, Lx/j;-><init>()V

    .line 22
    .line 23
    .line 24
    sput-object v0, Lx/g;->a:Lk0/p;

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_1
    const/16 v1, 0x1a

    .line 28
    .line 29
    if-lt v0, v1, :cond_2

    .line 30
    .line 31
    new-instance v0, Lx/j;

    .line 32
    .line 33
    invoke-direct {v0}, Lx/j;-><init>()V

    .line 34
    .line 35
    .line 36
    sput-object v0, Lx/g;->a:Lk0/p;

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_2
    const/16 v1, 0x18

    .line 40
    .line 41
    if-lt v0, v1, :cond_4

    .line 42
    .line 43
    sget-object v0, Lx/i;->c:Ljava/lang/reflect/Method;

    .line 44
    .line 45
    if-nez v0, :cond_3

    .line 46
    .line 47
    const-string v1, "TypefaceCompatApi24Impl"

    .line 48
    .line 49
    const-string v2, "Unable to collect necessary private methods.Fallback to legacy implementation."

    .line 50
    .line 51
    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 52
    .line 53
    .line 54
    :cond_3
    if-eqz v0, :cond_4

    .line 55
    .line 56
    new-instance v0, Lx/i;

    .line 57
    .line 58
    invoke-direct {v0}, Lk0/p;-><init>()V

    .line 59
    .line 60
    .line 61
    sput-object v0, Lx/g;->a:Lk0/p;

    .line 62
    .line 63
    goto :goto_0

    .line 64
    :cond_4
    new-instance v0, Lx/h;

    .line 65
    .line 66
    invoke-direct {v0}, Lk0/p;-><init>()V

    .line 67
    .line 68
    .line 69
    sput-object v0, Lx/g;->a:Lk0/p;

    .line 70
    .line 71
    :goto_0
    new-instance v0, Lh1/b0;

    .line 72
    .line 73
    const/16 v1, 0x10

    .line 74
    .line 75
    invoke-direct {v0, v1}, Lh1/b0;-><init>(I)V

    .line 76
    .line 77
    .line 78
    sput-object v0, Lx/g;->b:Lh1/b0;

    .line 79
    .line 80
    return-void
.end method

.method public static a(Landroid/content/Context;Lw/e;Landroid/content/res/Resources;ILjava/lang/String;IILP0/e;Z)Landroid/graphics/Typeface;
    .locals 14

    .line 1
    move-object v0, p0

    .line 2
    move-object v1, p1

    .line 3
    move/from16 v7, p6

    .line 4
    .line 5
    move-object/from16 v2, p7

    .line 6
    .line 7
    const/4 v8, 0x1

    .line 8
    const/16 v3, 0x10

    .line 9
    .line 10
    const/4 v4, 0x0

    .line 11
    instance-of v5, v1, Lw/h;

    .line 12
    .line 13
    if-eqz v5, :cond_d

    .line 14
    .line 15
    check-cast v1, Lw/h;

    .line 16
    .line 17
    iget-object v5, v1, Lw/h;->d:Ljava/lang/String;

    .line 18
    .line 19
    const/4 v9, 0x0

    .line 20
    if-eqz v5, :cond_1

    .line 21
    .line 22
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    .line 23
    .line 24
    .line 25
    move-result v6

    .line 26
    if-eqz v6, :cond_0

    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_0
    invoke-static {v5, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    .line 30
    .line 31
    .line 32
    move-result-object v5

    .line 33
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 34
    .line 35
    invoke-static {v6, v4}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    .line 36
    .line 37
    .line 38
    move-result-object v6

    .line 39
    if-eqz v5, :cond_1

    .line 40
    .line 41
    invoke-virtual {v5, v6}, Landroid/graphics/Typeface;->equals(Ljava/lang/Object;)Z

    .line 42
    .line 43
    .line 44
    move-result v6

    .line 45
    if-nez v6, :cond_1

    .line 46
    .line 47
    goto :goto_1

    .line 48
    :cond_1
    :goto_0
    move-object v5, v9

    .line 49
    :goto_1
    if-eqz v5, :cond_3

    .line 50
    .line 51
    if-eqz v2, :cond_2

    .line 52
    .line 53
    new-instance v0, Landroid/os/Handler;

    .line 54
    .line 55
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 56
    .line 57
    .line 58
    move-result-object v1

    .line 59
    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 60
    .line 61
    .line 62
    new-instance v1, LY/m;

    .line 63
    .line 64
    invoke-direct {v1, v2, v3, v5}, LY/m;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 65
    .line 66
    .line 67
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 68
    .line 69
    .line 70
    :cond_2
    return-object v5

    .line 71
    :cond_3
    if-eqz p8, :cond_5

    .line 72
    .line 73
    iget v3, v1, Lw/h;->c:I

    .line 74
    .line 75
    if-nez v3, :cond_4

    .line 76
    .line 77
    :goto_2
    const/4 v3, 0x1

    .line 78
    goto :goto_3

    .line 79
    :cond_4
    const/4 v3, 0x0

    .line 80
    goto :goto_3

    .line 81
    :cond_5
    if-nez v2, :cond_4

    .line 82
    .line 83
    goto :goto_2

    .line 84
    :goto_3
    const/4 v5, -0x1

    .line 85
    if-eqz p8, :cond_6

    .line 86
    .line 87
    iget v6, v1, Lw/h;->b:I

    .line 88
    .line 89
    move v10, v6

    .line 90
    goto :goto_4

    .line 91
    :cond_6
    const/4 v10, -0x1

    .line 92
    :goto_4
    new-instance v6, Landroid/os/Handler;

    .line 93
    .line 94
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 95
    .line 96
    .line 97
    move-result-object v11

    .line 98
    invoke-direct {v6, v11}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 99
    .line 100
    .line 101
    new-instance v11, Lh/M;

    .line 102
    .line 103
    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    .line 104
    .line 105
    .line 106
    iput-object v2, v11, Lh/M;->g:Ljava/lang/Object;

    .line 107
    .line 108
    iget-object v12, v1, Lw/h;->a:LB/g;

    .line 109
    .line 110
    new-instance v13, LB/c;

    .line 111
    .line 112
    invoke-direct {v13, v11, v4, v6}, LB/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 113
    .line 114
    .line 115
    if-eqz v3, :cond_9

    .line 116
    .line 117
    sget-object v1, LB/k;->a:Lh1/b0;

    .line 118
    .line 119
    new-instance v1, Ljava/lang/StringBuilder;

    .line 120
    .line 121
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 122
    .line 123
    .line 124
    iget-object v2, v12, LB/g;->k:Ljava/lang/Object;

    .line 125
    .line 126
    check-cast v2, Ljava/lang/String;

    .line 127
    .line 128
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 129
    .line 130
    .line 131
    const-string v2, "-"

    .line 132
    .line 133
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 134
    .line 135
    .line 136
    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 137
    .line 138
    .line 139
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 140
    .line 141
    .line 142
    move-result-object v2

    .line 143
    sget-object v1, LB/k;->a:Lh1/b0;

    .line 144
    .line 145
    invoke-virtual {v1, v2}, Lh1/b0;->g(Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    .line 147
    .line 148
    move-result-object v1

    .line 149
    check-cast v1, Landroid/graphics/Typeface;

    .line 150
    .line 151
    if-eqz v1, :cond_7

    .line 152
    .line 153
    new-instance v0, LB/a;

    .line 154
    .line 155
    invoke-direct {v0, v11, v4, v1}, LB/a;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 156
    .line 157
    .line 158
    invoke-virtual {v6, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 159
    .line 160
    .line 161
    :goto_5
    move-object v9, v1

    .line 162
    goto/16 :goto_9

    .line 163
    .line 164
    :cond_7
    if-ne v10, v5, :cond_8

    .line 165
    .line 166
    invoke-static {v2, p0, v12, v7}, LB/k;->a(Ljava/lang/String;Landroid/content/Context;LB/g;I)LB/j;

    .line 167
    .line 168
    .line 169
    move-result-object v0

    .line 170
    invoke-virtual {v13, v0}, LB/c;->U(LB/j;)V

    .line 171
    .line 172
    .line 173
    iget-object v9, v0, LB/j;->a:Landroid/graphics/Typeface;

    .line 174
    .line 175
    goto/16 :goto_9

    .line 176
    .line 177
    :cond_8
    new-instance v8, LB/h;

    .line 178
    .line 179
    const/4 v6, 0x0

    .line 180
    move-object v1, v8

    .line 181
    move-object v3, p0

    .line 182
    move-object v4, v12

    .line 183
    move/from16 v5, p6

    .line 184
    .line 185
    invoke-direct/range {v1 .. v6}, LB/h;-><init>(Ljava/lang/String;Landroid/content/Context;LB/g;II)V

    .line 186
    .line 187
    .line 188
    :try_start_0
    sget-object v0, LB/k;->b:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 189
    .line 190
    invoke-interface {v0, v8}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    .line 191
    .line 192
    .line 193
    move-result-object v0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_3

    .line 194
    int-to-long v1, v10

    .line 195
    :try_start_1
    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 196
    .line 197
    invoke-interface {v0, v1, v2, v3}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 198
    .line 199
    .line 200
    move-result-object v0
    :try_end_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_1 .. :try_end_1} :catch_2

    .line 201
    :try_start_2
    check-cast v0, LB/j;

    .line 202
    .line 203
    invoke-virtual {v13, v0}, LB/c;->U(LB/j;)V

    .line 204
    .line 205
    .line 206
    iget-object v9, v0, LB/j;->a:Landroid/graphics/Typeface;

    .line 207
    .line 208
    goto/16 :goto_9

    .line 209
    .line 210
    :catch_0
    move-exception v0

    .line 211
    goto :goto_6

    .line 212
    :catch_1
    move-exception v0

    .line 213
    goto :goto_7

    .line 214
    :catch_2
    new-instance v0, Ljava/lang/InterruptedException;

    .line 215
    .line 216
    const-string v1, "timeout"

    .line 217
    .line 218
    invoke-direct {v0, v1}, Ljava/lang/InterruptedException;-><init>(Ljava/lang/String;)V

    .line 219
    .line 220
    .line 221
    throw v0

    .line 222
    :goto_6
    throw v0

    .line 223
    :goto_7
    new-instance v1, Ljava/lang/RuntimeException;

    .line 224
    .line 225
    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 226
    .line 227
    .line 228
    throw v1
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_3

    .line 229
    :catch_3
    new-instance v0, LB/b;

    .line 230
    .line 231
    iget-object v1, v13, LB/c;->h:Ljava/lang/Object;

    .line 232
    .line 233
    check-cast v1, Lh/M;

    .line 234
    .line 235
    const/4 v2, -0x3

    .line 236
    invoke-direct {v0, v1, v2}, LB/b;-><init>(Lh/M;I)V

    .line 237
    .line 238
    .line 239
    iget-object v1, v13, LB/c;->i:Ljava/lang/Object;

    .line 240
    .line 241
    check-cast v1, Landroid/os/Handler;

    .line 242
    .line 243
    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 244
    .line 245
    .line 246
    goto/16 :goto_9

    .line 247
    .line 248
    :cond_9
    sget-object v1, LB/k;->a:Lh1/b0;

    .line 249
    .line 250
    new-instance v1, Ljava/lang/StringBuilder;

    .line 251
    .line 252
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 253
    .line 254
    .line 255
    iget-object v2, v12, LB/g;->k:Ljava/lang/Object;

    .line 256
    .line 257
    check-cast v2, Ljava/lang/String;

    .line 258
    .line 259
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 260
    .line 261
    .line 262
    const-string v2, "-"

    .line 263
    .line 264
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 265
    .line 266
    .line 267
    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 268
    .line 269
    .line 270
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 271
    .line 272
    .line 273
    move-result-object v10

    .line 274
    sget-object v1, LB/k;->a:Lh1/b0;

    .line 275
    .line 276
    invoke-virtual {v1, v10}, Lh1/b0;->g(Ljava/lang/Object;)Ljava/lang/Object;

    .line 277
    .line 278
    .line 279
    move-result-object v1

    .line 280
    check-cast v1, Landroid/graphics/Typeface;

    .line 281
    .line 282
    if-eqz v1, :cond_a

    .line 283
    .line 284
    new-instance v0, LB/a;

    .line 285
    .line 286
    invoke-direct {v0, v11, v4, v1}, LB/a;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 287
    .line 288
    .line 289
    invoke-virtual {v6, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 290
    .line 291
    .line 292
    goto/16 :goto_5

    .line 293
    .line 294
    :cond_a
    new-instance v1, LB/i;

    .line 295
    .line 296
    invoke-direct {v1, v4, v13}, LB/i;-><init>(ILjava/lang/Object;)V

    .line 297
    .line 298
    .line 299
    sget-object v4, LB/k;->c:Ljava/lang/Object;

    .line 300
    .line 301
    monitor-enter v4

    .line 302
    :try_start_3
    sget-object v2, LB/k;->d:Lq/i;

    .line 303
    .line 304
    invoke-virtual {v2, v10}, Lq/i;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 305
    .line 306
    .line 307
    move-result-object v3

    .line 308
    check-cast v3, Ljava/util/ArrayList;

    .line 309
    .line 310
    if-eqz v3, :cond_b

    .line 311
    .line 312
    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 313
    .line 314
    .line 315
    monitor-exit v4

    .line 316
    goto :goto_9

    .line 317
    :catchall_0
    move-exception v0

    .line 318
    goto :goto_a

    .line 319
    :cond_b
    new-instance v3, Ljava/util/ArrayList;

    .line 320
    .line 321
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 322
    .line 323
    .line 324
    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 325
    .line 326
    .line 327
    invoke-virtual {v2, v10, v3}, Lq/i;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 328
    .line 329
    .line 330
    monitor-exit v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 331
    new-instance v11, LB/h;

    .line 332
    .line 333
    const/4 v6, 0x1

    .line 334
    move-object v1, v11

    .line 335
    move-object v2, v10

    .line 336
    move-object v3, p0

    .line 337
    move-object v4, v12

    .line 338
    move/from16 v5, p6

    .line 339
    .line 340
    invoke-direct/range {v1 .. v6}, LB/h;-><init>(Ljava/lang/String;Landroid/content/Context;LB/g;II)V

    .line 341
    .line 342
    .line 343
    sget-object v0, LB/k;->b:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 344
    .line 345
    new-instance v1, LB/i;

    .line 346
    .line 347
    invoke-direct {v1, v8, v10}, LB/i;-><init>(ILjava/lang/Object;)V

    .line 348
    .line 349
    .line 350
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    .line 351
    .line 352
    .line 353
    move-result-object v2

    .line 354
    if-nez v2, :cond_c

    .line 355
    .line 356
    new-instance v2, Landroid/os/Handler;

    .line 357
    .line 358
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 359
    .line 360
    .line 361
    move-result-object v3

    .line 362
    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 363
    .line 364
    .line 365
    goto :goto_8

    .line 366
    :cond_c
    new-instance v2, Landroid/os/Handler;

    .line 367
    .line 368
    invoke-direct {v2}, Landroid/os/Handler;-><init>()V

    .line 369
    .line 370
    .line 371
    :goto_8
    new-instance v3, Lh/a;

    .line 372
    .line 373
    invoke-direct {v3}, Lh/a;-><init>()V

    .line 374
    .line 375
    .line 376
    iput-object v11, v3, Lh/a;->h:Ljava/lang/Object;

    .line 377
    .line 378
    iput-object v1, v3, Lh/a;->i:Ljava/lang/Object;

    .line 379
    .line 380
    iput-object v2, v3, Lh/a;->j:Ljava/lang/Object;

    .line 381
    .line 382
    invoke-virtual {v0, v3}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    .line 383
    .line 384
    .line 385
    :goto_9
    move-object/from16 v5, p2

    .line 386
    .line 387
    goto :goto_b

    .line 388
    :goto_a
    :try_start_4
    monitor-exit v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 389
    throw v0

    .line 390
    :cond_d
    sget-object v4, Lx/g;->a:Lk0/p;

    .line 391
    .line 392
    check-cast v1, Lw/f;

    .line 393
    .line 394
    move-object/from16 v5, p2

    .line 395
    .line 396
    invoke-virtual {v4, p0, v1, v5, v7}, Lk0/p;->e(Landroid/content/Context;Lw/f;Landroid/content/res/Resources;I)Landroid/graphics/Typeface;

    .line 397
    .line 398
    .line 399
    move-result-object v9

    .line 400
    if-eqz v2, :cond_f

    .line 401
    .line 402
    if-eqz v9, :cond_e

    .line 403
    .line 404
    new-instance v0, Landroid/os/Handler;

    .line 405
    .line 406
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 407
    .line 408
    .line 409
    move-result-object v1

    .line 410
    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 411
    .line 412
    .line 413
    new-instance v1, LY/m;

    .line 414
    .line 415
    invoke-direct {v1, v2, v3, v9}, LY/m;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 416
    .line 417
    .line 418
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 419
    .line 420
    .line 421
    goto :goto_b

    .line 422
    :cond_e
    invoke-virtual/range {p7 .. p7}, LP0/e;->b()V

    .line 423
    .line 424
    .line 425
    :cond_f
    :goto_b
    if-eqz v9, :cond_10

    .line 426
    .line 427
    sget-object v0, Lx/g;->b:Lh1/b0;

    .line 428
    .line 429
    invoke-static/range {p2 .. p6}, Lx/g;->b(Landroid/content/res/Resources;ILjava/lang/String;II)Ljava/lang/String;

    .line 430
    .line 431
    .line 432
    move-result-object v1

    .line 433
    invoke-virtual {v0, v1, v9}, Lh1/b0;->k(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 434
    .line 435
    .line 436
    :cond_10
    return-object v9
.end method

.method public static b(Landroid/content/res/Resources;ILjava/lang/String;II)Ljava/lang/String;
    .locals 1

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getResourcePackageName(I)Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const/16 p0, 0x2d

    .line 14
    .line 15
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 34
    .line 35
    .line 36
    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 37
    .line 38
    .line 39
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    return-object p0
.end method
