.class public final synthetic LE/x;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, LE/x;->g:I

    iput-object p2, p0, LE/x;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final a()V
    .locals 7

    .line 1
    iget-object v0, p0, LE/x;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lk0/g;

    .line 4
    .line 5
    iget-object v1, v0, Lk0/g;->a:Ljava/lang/Object;

    .line 6
    .line 7
    monitor-enter v1

    .line 8
    :try_start_0
    iget-boolean v2, v0, Lk0/g;->m:Z

    .line 9
    .line 10
    if-eqz v2, :cond_0

    .line 11
    .line 12
    monitor-exit v1

    .line 13
    goto :goto_0

    .line 14
    :catchall_0
    move-exception v0

    .line 15
    goto :goto_1

    .line 16
    :cond_0
    iget-wide v2, v0, Lk0/g;->l:J

    .line 17
    .line 18
    const-wide/16 v4, 0x1

    .line 19
    .line 20
    sub-long/2addr v2, v4

    .line 21
    iput-wide v2, v0, Lk0/g;->l:J

    .line 22
    .line 23
    const-wide/16 v4, 0x0

    .line 24
    .line 25
    cmp-long v6, v2, v4

    .line 26
    .line 27
    if-lez v6, :cond_1

    .line 28
    .line 29
    monitor-exit v1

    .line 30
    goto :goto_0

    .line 31
    :cond_1
    if-gez v6, :cond_2

    .line 32
    .line 33
    new-instance v2, Ljava/lang/IllegalStateException;

    .line 34
    .line 35
    invoke-direct {v2}, Ljava/lang/IllegalStateException;-><init>()V

    .line 36
    .line 37
    .line 38
    invoke-virtual {v0, v2}, Lk0/g;->b(Ljava/lang/IllegalStateException;)V

    .line 39
    .line 40
    .line 41
    monitor-exit v1

    .line 42
    goto :goto_0

    .line 43
    :cond_2
    invoke-virtual {v0}, Lk0/g;->a()V

    .line 44
    .line 45
    .line 46
    monitor-exit v1

    .line 47
    :goto_0
    return-void

    .line 48
    :goto_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 49
    throw v0
.end method


# virtual methods
.method public final run()V
    .locals 16

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    const/4 v2, 0x4

    .line 4
    const/4 v4, 0x1

    .line 5
    const/4 v5, 0x0

    .line 6
    const/4 v6, 0x0

    .line 7
    iget v7, v1, LE/x;->g:I

    .line 8
    .line 9
    packed-switch v7, :pswitch_data_0

    .line 10
    .line 11
    .line 12
    iget-object v0, v1, LE/x;->h:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast v0, LP0/e;

    .line 15
    .line 16
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    :pswitch_0
    iget-object v0, v1, LE/x;->h:Ljava/lang/Object;

    .line 21
    .line 22
    check-cast v0, Lu0/k;

    .line 23
    .line 24
    iget-object v2, v0, Lu0/k;->n:Landroid/view/Surface;

    .line 25
    .line 26
    if-eqz v2, :cond_0

    .line 27
    .line 28
    iget-object v3, v0, Lu0/k;->g:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 29
    .line 30
    invoke-virtual {v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    .line 31
    .line 32
    .line 33
    move-result-object v3

    .line 34
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 35
    .line 36
    .line 37
    move-result v4

    .line 38
    if-eqz v4, :cond_0

    .line 39
    .line 40
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object v4

    .line 44
    check-cast v4, Ld0/A;

    .line 45
    .line 46
    iget-object v4, v4, Ld0/A;->g:Ld0/D;

    .line 47
    .line 48
    invoke-virtual {v4, v5}, Ld0/D;->X(Ljava/lang/Object;)V

    .line 49
    .line 50
    .line 51
    goto :goto_0

    .line 52
    :cond_0
    iget-object v3, v0, Lu0/k;->m:Landroid/graphics/SurfaceTexture;

    .line 53
    .line 54
    if-eqz v3, :cond_1

    .line 55
    .line 56
    invoke-virtual {v3}, Landroid/graphics/SurfaceTexture;->release()V

    .line 57
    .line 58
    .line 59
    :cond_1
    if-eqz v2, :cond_2

    .line 60
    .line 61
    invoke-virtual {v2}, Landroid/view/Surface;->release()V

    .line 62
    .line 63
    .line 64
    :cond_2
    iput-object v5, v0, Lu0/k;->m:Landroid/graphics/SurfaceTexture;

    .line 65
    .line 66
    iput-object v5, v0, Lu0/k;->n:Landroid/view/Surface;

    .line 67
    .line 68
    return-void

    .line 69
    :pswitch_1
    iget-object v7, v1, LE/x;->h:Ljava/lang/Object;

    .line 70
    .line 71
    check-cast v7, Landroid/app/Activity;

    .line 72
    .line 73
    invoke-virtual {v7}, Landroid/app/Activity;->isFinishing()Z

    .line 74
    .line 75
    .line 76
    move-result v8

    .line 77
    if-nez v8, :cond_d

    .line 78
    .line 79
    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 80
    .line 81
    const/16 v9, 0x1c

    .line 82
    .line 83
    if-lt v8, v9, :cond_3

    .line 84
    .line 85
    sget-object v0, Lu/b;->a:Ljava/lang/Class;

    .line 86
    .line 87
    invoke-virtual {v7}, Landroid/app/Activity;->recreate()V

    .line 88
    .line 89
    .line 90
    goto/16 :goto_8

    .line 91
    .line 92
    :cond_3
    sget-object v9, Lu/b;->a:Ljava/lang/Class;

    .line 93
    .line 94
    const/16 v9, 0x1b

    .line 95
    .line 96
    const/16 v10, 0x1a

    .line 97
    .line 98
    if-eq v8, v10, :cond_5

    .line 99
    .line 100
    if-ne v8, v9, :cond_4

    .line 101
    .line 102
    goto :goto_1

    .line 103
    :cond_4
    const/4 v11, 0x0

    .line 104
    goto :goto_2

    .line 105
    :cond_5
    :goto_1
    const/4 v11, 0x1

    .line 106
    :goto_2
    sget-object v12, Lu/b;->f:Ljava/lang/reflect/Method;

    .line 107
    .line 108
    if-eqz v11, :cond_6

    .line 109
    .line 110
    if-nez v12, :cond_6

    .line 111
    .line 112
    goto/16 :goto_7

    .line 113
    .line 114
    :cond_6
    sget-object v11, Lu/b;->e:Ljava/lang/reflect/Method;

    .line 115
    .line 116
    if-nez v11, :cond_7

    .line 117
    .line 118
    sget-object v11, Lu/b;->d:Ljava/lang/reflect/Method;

    .line 119
    .line 120
    if-nez v11, :cond_7

    .line 121
    .line 122
    goto/16 :goto_7

    .line 123
    .line 124
    :cond_7
    :try_start_0
    sget-object v11, Lu/b;->c:Ljava/lang/reflect/Field;

    .line 125
    .line 126
    invoke-virtual {v11, v7}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 127
    .line 128
    .line 129
    move-result-object v11

    .line 130
    if-nez v11, :cond_8

    .line 131
    .line 132
    goto :goto_7

    .line 133
    :cond_8
    sget-object v13, Lu/b;->b:Ljava/lang/reflect/Field;

    .line 134
    .line 135
    invoke-virtual {v13, v7}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 136
    .line 137
    .line 138
    move-result-object v13

    .line 139
    if-nez v13, :cond_9

    .line 140
    .line 141
    goto :goto_7

    .line 142
    :cond_9
    invoke-virtual {v7}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    .line 143
    .line 144
    .line 145
    move-result-object v14

    .line 146
    new-instance v15, Lu/a;

    .line 147
    .line 148
    invoke-direct {v15, v7}, Lu/a;-><init>(Landroid/app/Activity;)V

    .line 149
    .line 150
    .line 151
    invoke-virtual {v14, v15}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 152
    .line 153
    .line 154
    sget-object v3, Lu/b;->g:Landroid/os/Handler;

    .line 155
    .line 156
    :try_start_1
    new-instance v0, LB/a;

    .line 157
    .line 158
    invoke-direct {v0, v15, v2, v11}, LB/a;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 159
    .line 160
    .line 161
    invoke-virtual {v3, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 162
    .line 163
    .line 164
    if-eq v8, v10, :cond_b

    .line 165
    .line 166
    if-ne v8, v9, :cond_a

    .line 167
    .line 168
    goto :goto_3

    .line 169
    :cond_a
    const/4 v0, 0x0

    .line 170
    goto :goto_4

    .line 171
    :cond_b
    :goto_3
    const/4 v0, 0x1

    .line 172
    :goto_4
    if-eqz v0, :cond_c

    .line 173
    .line 174
    :try_start_2
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 175
    .line 176
    .line 177
    move-result-object v0

    .line 178
    const/16 v8, 0x9

    .line 179
    .line 180
    new-array v8, v8, [Ljava/lang/Object;

    .line 181
    .line 182
    aput-object v11, v8, v6

    .line 183
    .line 184
    aput-object v5, v8, v4

    .line 185
    .line 186
    const/4 v4, 0x2

    .line 187
    aput-object v5, v8, v4

    .line 188
    .line 189
    const/4 v4, 0x3

    .line 190
    aput-object v0, v8, v4

    .line 191
    .line 192
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 193
    .line 194
    aput-object v0, v8, v2

    .line 195
    .line 196
    const/4 v2, 0x5

    .line 197
    aput-object v5, v8, v2

    .line 198
    .line 199
    const/4 v2, 0x6

    .line 200
    aput-object v5, v8, v2

    .line 201
    .line 202
    const/4 v2, 0x7

    .line 203
    aput-object v0, v8, v2

    .line 204
    .line 205
    const/16 v2, 0x8

    .line 206
    .line 207
    aput-object v0, v8, v2

    .line 208
    .line 209
    invoke-virtual {v12, v13, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 210
    .line 211
    .line 212
    goto :goto_5

    .line 213
    :catchall_0
    move-exception v0

    .line 214
    goto :goto_6

    .line 215
    :cond_c
    invoke-virtual {v7}, Landroid/app/Activity;->recreate()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 216
    .line 217
    .line 218
    :goto_5
    :try_start_3
    new-instance v0, LB/a;

    .line 219
    .line 220
    const/4 v2, 0x5

    .line 221
    invoke-direct {v0, v14, v2, v15}, LB/a;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 222
    .line 223
    .line 224
    invoke-virtual {v3, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 225
    .line 226
    .line 227
    goto :goto_8

    .line 228
    :goto_6
    new-instance v2, LB/a;

    .line 229
    .line 230
    const/4 v4, 0x5

    .line 231
    invoke-direct {v2, v14, v4, v15}, LB/a;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 232
    .line 233
    .line 234
    invoke-virtual {v3, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 235
    .line 236
    .line 237
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 238
    :catchall_1
    :goto_7
    invoke-virtual {v7}, Landroid/app/Activity;->recreate()V

    .line 239
    .line 240
    .line 241
    :cond_d
    :goto_8
    return-void

    .line 242
    :pswitch_2
    iget-object v0, v1, LE/x;->h:Ljava/lang/Object;

    .line 243
    .line 244
    check-cast v0, Lt0/o;

    .line 245
    .line 246
    iget v2, v0, Lt0/o;->m:I

    .line 247
    .line 248
    sub-int/2addr v2, v4

    .line 249
    iput v2, v0, Lt0/o;->m:I

    .line 250
    .line 251
    return-void

    .line 252
    :pswitch_3
    invoke-direct/range {p0 .. p0}, LE/x;->a()V

    .line 253
    .line 254
    .line 255
    return-void

    .line 256
    :pswitch_4
    iget-object v0, v1, LE/x;->h:Ljava/lang/Object;

    .line 257
    .line 258
    check-cast v0, Lh/M;

    .line 259
    .line 260
    invoke-virtual {v0}, Lh/M;->t()V

    .line 261
    .line 262
    .line 263
    return-void

    .line 264
    :pswitch_5
    iget-object v0, v1, LE/x;->h:Ljava/lang/Object;

    .line 265
    .line 266
    check-cast v0, Lf0/A;

    .line 267
    .line 268
    iget-wide v2, v0, Lf0/A;->h0:J

    .line 269
    .line 270
    const-wide/32 v5, 0x493e0

    .line 271
    .line 272
    .line 273
    cmp-long v7, v2, v5

    .line 274
    .line 275
    if-ltz v7, :cond_e

    .line 276
    .line 277
    iget-object v2, v0, Lf0/A;->r:LE/d;

    .line 278
    .line 279
    iget-object v2, v2, LE/d;->h:Ljava/lang/Object;

    .line 280
    .line 281
    check-cast v2, Lf0/C;

    .line 282
    .line 283
    iput-boolean v4, v2, Lf0/C;->V0:Z

    .line 284
    .line 285
    const-wide/16 v2, 0x0

    .line 286
    .line 287
    iput-wide v2, v0, Lf0/A;->h0:J

    .line 288
    .line 289
    :cond_e
    return-void

    .line 290
    :pswitch_6
    iget-object v0, v1, LE/x;->h:Ljava/lang/Object;

    .line 291
    .line 292
    check-cast v0, Landroidx/media3/ui/PlayerView;

    .line 293
    .line 294
    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 295
    .line 296
    .line 297
    return-void

    .line 298
    :pswitch_7
    iget-object v0, v1, LE/x;->h:Ljava/lang/Object;

    .line 299
    .line 300
    check-cast v0, Le1/r;

    .line 301
    .line 302
    invoke-virtual {v0}, Le1/r;->o()V

    .line 303
    .line 304
    .line 305
    return-void

    .line 306
    :pswitch_8
    iget-object v0, v1, LE/x;->h:Ljava/lang/Object;

    .line 307
    .line 308
    check-cast v0, Le1/e;

    .line 309
    .line 310
    invoke-virtual {v0, v6}, Le1/e;->d(Z)V

    .line 311
    .line 312
    .line 313
    return-void

    .line 314
    :pswitch_9
    iget-object v0, v1, LE/x;->h:Ljava/lang/Object;

    .line 315
    .line 316
    check-cast v0, Le0/e;

    .line 317
    .line 318
    invoke-virtual {v0}, Le0/e;->G()Le0/a;

    .line 319
    .line 320
    .line 321
    move-result-object v2

    .line 322
    new-instance v3, Le0/c;

    .line 323
    .line 324
    const/16 v4, 0xe

    .line 325
    .line 326
    invoke-direct {v3, v4}, Le0/c;-><init>(I)V

    .line 327
    .line 328
    .line 329
    const/16 v4, 0x404

    .line 330
    .line 331
    invoke-virtual {v0, v2, v4, v3}, Le0/e;->L(Le0/a;ILY/h;)V

    .line 332
    .line 333
    .line 334
    iget-object v0, v0, Le0/e;->l:LY/k;

    .line 335
    .line 336
    invoke-virtual {v0}, LY/k;->d()V

    .line 337
    .line 338
    .line 339
    return-void

    .line 340
    :pswitch_a
    iget-object v0, v1, LE/x;->h:Ljava/lang/Object;

    .line 341
    .line 342
    check-cast v0, Lh/i;

    .line 343
    .line 344
    invoke-static {v0}, Lh/i;->b(Lh/i;)V

    .line 345
    .line 346
    .line 347
    return-void

    .line 348
    :pswitch_b
    const-string v0, "this$0"

    .line 349
    .line 350
    iget-object v2, v1, LE/x;->h:Ljava/lang/Object;

    .line 351
    .line 352
    check-cast v2, Lb/i;

    .line 353
    .line 354
    invoke-static {v2, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 355
    .line 356
    .line 357
    iget-object v0, v2, Lb/i;->h:Ljava/lang/Runnable;

    .line 358
    .line 359
    if-eqz v0, :cond_f

    .line 360
    .line 361
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 362
    .line 363
    .line 364
    iput-object v5, v2, Lb/i;->h:Ljava/lang/Runnable;

    .line 365
    .line 366
    :cond_f
    return-void

    .line 367
    :pswitch_c
    iget-object v0, v1, LE/x;->h:Ljava/lang/Object;

    .line 368
    .line 369
    check-cast v0, Landroidx/lifecycle/B;

    .line 370
    .line 371
    const-string v2, "this$0"

    .line 372
    .line 373
    invoke-static {v0, v2}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 374
    .line 375
    .line 376
    iget v2, v0, Landroidx/lifecycle/B;->h:I

    .line 377
    .line 378
    iget-object v3, v0, Landroidx/lifecycle/B;->l:Landroidx/lifecycle/w;

    .line 379
    .line 380
    if-nez v2, :cond_10

    .line 381
    .line 382
    iput-boolean v4, v0, Landroidx/lifecycle/B;->i:Z

    .line 383
    .line 384
    sget-object v2, Landroidx/lifecycle/m;->ON_PAUSE:Landroidx/lifecycle/m;

    .line 385
    .line 386
    invoke-virtual {v3, v2}, Landroidx/lifecycle/w;->s(Landroidx/lifecycle/m;)V

    .line 387
    .line 388
    .line 389
    :cond_10
    iget v2, v0, Landroidx/lifecycle/B;->g:I

    .line 390
    .line 391
    if-nez v2, :cond_11

    .line 392
    .line 393
    iget-boolean v2, v0, Landroidx/lifecycle/B;->i:Z

    .line 394
    .line 395
    if-eqz v2, :cond_11

    .line 396
    .line 397
    sget-object v2, Landroidx/lifecycle/m;->ON_STOP:Landroidx/lifecycle/m;

    .line 398
    .line 399
    invoke-virtual {v3, v2}, Landroidx/lifecycle/w;->s(Landroidx/lifecycle/m;)V

    .line 400
    .line 401
    .line 402
    iput-boolean v4, v0, Landroidx/lifecycle/B;->j:Z

    .line 403
    .line 404
    :cond_11
    return-void

    .line 405
    :pswitch_d
    iget-object v0, v1, LE/x;->h:Ljava/lang/Object;

    .line 406
    .line 407
    move-object v2, v0

    .line 408
    check-cast v2, LM/s;

    .line 409
    .line 410
    const-string v0, "fetchFonts result is not OK. ("

    .line 411
    .line 412
    iget-object v3, v2, LM/s;->j:Ljava/lang/Object;

    .line 413
    .line 414
    monitor-enter v3

    .line 415
    :try_start_4
    iget-object v5, v2, LM/s;->n:Landroid/support/v4/media/session/b;

    .line 416
    .line 417
    if-nez v5, :cond_12

    .line 418
    .line 419
    monitor-exit v3

    .line 420
    goto/16 :goto_e

    .line 421
    .line 422
    :catchall_2
    move-exception v0

    .line 423
    goto/16 :goto_10

    .line 424
    .line 425
    :cond_12
    monitor-exit v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 426
    :try_start_5
    invoke-virtual {v2}, LM/s;->d()LB/m;

    .line 427
    .line 428
    .line 429
    move-result-object v3

    .line 430
    iget v5, v3, LB/m;->e:I

    .line 431
    .line 432
    const/4 v7, 0x2

    .line 433
    if-ne v5, v7, :cond_13

    .line 434
    .line 435
    iget-object v7, v2, LM/s;->j:Ljava/lang/Object;

    .line 436
    .line 437
    monitor-enter v7
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 438
    :try_start_6
    monitor-exit v7

    .line 439
    goto :goto_9

    .line 440
    :catchall_3
    move-exception v0

    .line 441
    monitor-exit v7
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 442
    :try_start_7
    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 443
    :catchall_4
    move-exception v0

    .line 444
    goto/16 :goto_c

    .line 445
    .line 446
    :cond_13
    :goto_9
    if-nez v5, :cond_16

    .line 447
    .line 448
    :try_start_8
    const-string v0, "EmojiCompat.FontRequestEmojiCompatConfig.buildTypeface"

    .line 449
    .line 450
    sget v5, LA/i;->a:I

    .line 451
    .line 452
    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 453
    .line 454
    .line 455
    iget-object v0, v2, LM/s;->i:LB2/a;

    .line 456
    .line 457
    iget-object v5, v2, LM/s;->g:Landroid/content/Context;

    .line 458
    .line 459
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 460
    .line 461
    .line 462
    new-array v0, v4, [LB/m;

    .line 463
    .line 464
    aput-object v3, v0, v6

    .line 465
    .line 466
    sget-object v4, Lx/g;->a:Lk0/p;

    .line 467
    .line 468
    invoke-virtual {v4, v5, v0, v6}, Lk0/p;->f(Landroid/content/Context;[LB/m;I)Landroid/graphics/Typeface;

    .line 469
    .line 470
    .line 471
    move-result-object v0

    .line 472
    iget-object v4, v2, LM/s;->g:Landroid/content/Context;

    .line 473
    .line 474
    iget-object v3, v3, LB/m;->a:Landroid/net/Uri;

    .line 475
    .line 476
    invoke-static {v4, v3}, Li/a;->n(Landroid/content/Context;Landroid/net/Uri;)Ljava/nio/MappedByteBuffer;

    .line 477
    .line 478
    .line 479
    move-result-object v3
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    .line 480
    if-eqz v3, :cond_15

    .line 481
    .line 482
    if-eqz v0, :cond_15

    .line 483
    .line 484
    :try_start_9
    const-string v4, "EmojiCompat.MetadataRepo.create"

    .line 485
    .line 486
    invoke-static {v4}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 487
    .line 488
    .line 489
    new-instance v4, LM/v;

    .line 490
    .line 491
    invoke-static {v3}, Ly2/l;->P(Ljava/nio/MappedByteBuffer;)LN/b;

    .line 492
    .line 493
    .line 494
    move-result-object v3

    .line 495
    invoke-direct {v4, v0, v3}, LM/v;-><init>(Landroid/graphics/Typeface;LN/b;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    .line 496
    .line 497
    .line 498
    :try_start_a
    invoke-static {}, Landroid/os/Trace;->endSection()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    .line 499
    .line 500
    .line 501
    :try_start_b
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 502
    .line 503
    .line 504
    iget-object v3, v2, LM/s;->j:Ljava/lang/Object;

    .line 505
    .line 506
    monitor-enter v3
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 507
    :try_start_c
    iget-object v0, v2, LM/s;->n:Landroid/support/v4/media/session/b;

    .line 508
    .line 509
    if-eqz v0, :cond_14

    .line 510
    .line 511
    invoke-virtual {v0, v4}, Landroid/support/v4/media/session/b;->I(LM/v;)V

    .line 512
    .line 513
    .line 514
    goto :goto_a

    .line 515
    :catchall_5
    move-exception v0

    .line 516
    goto :goto_b

    .line 517
    :cond_14
    :goto_a
    monitor-exit v3
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    .line 518
    :try_start_d
    invoke-virtual {v2}, LM/s;->a()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    .line 519
    .line 520
    .line 521
    goto :goto_e

    .line 522
    :goto_b
    :try_start_e
    monitor-exit v3
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    .line 523
    :try_start_f
    throw v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_4

    .line 524
    :catchall_6
    move-exception v0

    .line 525
    :try_start_10
    sget v3, LA/i;->a:I

    .line 526
    .line 527
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 528
    .line 529
    .line 530
    throw v0

    .line 531
    :cond_15
    new-instance v0, Ljava/lang/RuntimeException;

    .line 532
    .line 533
    const-string v3, "Unable to open file."

    .line 534
    .line 535
    invoke-direct {v0, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 536
    .line 537
    .line 538
    throw v0
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    .line 539
    :catchall_7
    move-exception v0

    .line 540
    :try_start_11
    sget v3, LA/i;->a:I

    .line 541
    .line 542
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 543
    .line 544
    .line 545
    throw v0

    .line 546
    :cond_16
    new-instance v3, Ljava/lang/RuntimeException;

    .line 547
    .line 548
    new-instance v4, Ljava/lang/StringBuilder;

    .line 549
    .line 550
    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 551
    .line 552
    .line 553
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 554
    .line 555
    .line 556
    const-string v0, ")"

    .line 557
    .line 558
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 559
    .line 560
    .line 561
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 562
    .line 563
    .line 564
    move-result-object v0

    .line 565
    invoke-direct {v3, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 566
    .line 567
    .line 568
    throw v3
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_4

    .line 569
    :goto_c
    iget-object v4, v2, LM/s;->j:Ljava/lang/Object;

    .line 570
    .line 571
    monitor-enter v4

    .line 572
    :try_start_12
    iget-object v3, v2, LM/s;->n:Landroid/support/v4/media/session/b;

    .line 573
    .line 574
    if-eqz v3, :cond_17

    .line 575
    .line 576
    invoke-virtual {v3, v0}, Landroid/support/v4/media/session/b;->H(Ljava/lang/Throwable;)V

    .line 577
    .line 578
    .line 579
    goto :goto_d

    .line 580
    :catchall_8
    move-exception v0

    .line 581
    goto :goto_f

    .line 582
    :cond_17
    :goto_d
    monitor-exit v4
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_8

    .line 583
    invoke-virtual {v2}, LM/s;->a()V

    .line 584
    .line 585
    .line 586
    :goto_e
    return-void

    .line 587
    :goto_f
    :try_start_13
    monitor-exit v4
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_8

    .line 588
    throw v0

    .line 589
    :goto_10
    :try_start_14
    monitor-exit v3
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_2

    .line 590
    throw v0

    .line 591
    :pswitch_e
    sget v0, Lcom/djchany/iptv/ui/LoginActivity;->O:I

    .line 592
    .line 593
    const v0, 0x7f0a00e9

    .line 594
    .line 595
    .line 596
    iget-object v2, v1, LE/x;->h:Ljava/lang/Object;

    .line 597
    .line 598
    check-cast v2, Lcom/djchany/iptv/ui/LoginActivity;

    .line 599
    .line 600
    invoke-virtual {v2, v0}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 601
    .line 602
    .line 603
    move-result-object v0

    .line 604
    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    .line 605
    .line 606
    invoke-virtual {v0, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 607
    .line 608
    .line 609
    move-result-object v0

    .line 610
    if-eqz v0, :cond_18

    .line 611
    .line 612
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    .line 613
    .line 614
    .line 615
    :cond_18
    return-void

    .line 616
    :pswitch_f
    iget-object v0, v1, LE/x;->h:Ljava/lang/Object;

    .line 617
    .line 618
    check-cast v0, Lcom/djchany/iptv/ui/BrowseActivity;

    .line 619
    .line 620
    iget-object v0, v0, Lcom/djchany/iptv/ui/BrowseActivity;->G:Landroidx/recyclerview/widget/RecyclerView;

    .line 621
    .line 622
    if-eqz v0, :cond_19

    .line 623
    .line 624
    invoke-static {v0, v6}, Landroid/support/v4/media/session/b;->t(Landroidx/recyclerview/widget/RecyclerView;I)V

    .line 625
    .line 626
    .line 627
    return-void

    .line 628
    :cond_19
    const-string v0, "rvGrid"

    .line 629
    .line 630
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 631
    .line 632
    .line 633
    throw v5

    .line 634
    :pswitch_10
    iget-object v0, v1, LE/x;->h:Ljava/lang/Object;

    .line 635
    .line 636
    check-cast v0, Landroid/view/View;

    .line 637
    .line 638
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 639
    .line 640
    .line 641
    move-result-object v2

    .line 642
    const-string v3, "input_method"

    .line 643
    .line 644
    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 645
    .line 646
    .line 647
    move-result-object v2

    .line 648
    check-cast v2, Landroid/view/inputmethod/InputMethodManager;

    .line 649
    .line 650
    invoke-virtual {v2, v0, v6}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    .line 651
    .line 652
    .line 653
    return-void

    .line 654
    nop

    .line 655
    :pswitch_data_0
    .packed-switch 0x0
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
