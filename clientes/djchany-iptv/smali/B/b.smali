.class public final LB/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic g:I

.field public final h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, LB/b;->g:I

    iput-object p2, p0, LB/b;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lh/M;I)V
    .locals 0

    const/4 p2, 0x0

    iput p2, p0, LB/b;->g:I

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LB/b;->h:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 17

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    const/4 v0, 0x2

    .line 4
    const-wide/16 v2, -0x1

    .line 5
    .line 6
    const/4 v4, 0x0

    .line 7
    const/4 v5, 0x1

    .line 8
    iget v6, v1, LB/b;->g:I

    .line 9
    .line 10
    packed-switch v6, :pswitch_data_0

    .line 11
    .line 12
    .line 13
    :cond_0
    :goto_0
    iget-object v0, v1, LB/b;->h:Ljava/lang/Object;

    .line 14
    .line 15
    move-object v4, v0

    .line 16
    check-cast v4, Lt2/d;

    .line 17
    .line 18
    monitor-enter v4

    .line 19
    :try_start_0
    invoke-virtual {v4}, Lt2/d;->c()Lt2/a;

    .line 20
    .line 21
    .line 22
    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 23
    monitor-exit v4

    .line 24
    if-nez v5, :cond_1

    .line 25
    .line 26
    return-void

    .line 27
    :cond_1
    iget-object v4, v5, Lt2/a;->c:Lt2/c;

    .line 28
    .line 29
    invoke-static {v4}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 30
    .line 31
    .line 32
    iget-object v0, v1, LB/b;->h:Ljava/lang/Object;

    .line 33
    .line 34
    move-object v6, v0

    .line 35
    check-cast v6, Lt2/d;

    .line 36
    .line 37
    sget-object v0, Lt2/d;->i:Ljava/util/logging/Logger;

    .line 38
    .line 39
    sget-object v7, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    .line 40
    .line 41
    invoke-virtual {v0, v7}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    .line 42
    .line 43
    .line 44
    move-result v7

    .line 45
    if-eqz v7, :cond_2

    .line 46
    .line 47
    iget-object v0, v4, Lt2/c;->a:Lt2/d;

    .line 48
    .line 49
    iget-object v0, v0, Lt2/d;->a:Lh/M;

    .line 50
    .line 51
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    .line 52
    .line 53
    .line 54
    move-result-wide v8

    .line 55
    const-string v0, "starting"

    .line 56
    .line 57
    invoke-static {v5, v4, v0}, Lk0/p;->a(Lt2/a;Lt2/c;Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    goto :goto_1

    .line 61
    :cond_2
    move-wide v8, v2

    .line 62
    :goto_1
    :try_start_1
    invoke-static {v6, v5}, Lt2/d;->a(Lt2/d;Lt2/a;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 63
    .line 64
    .line 65
    if-eqz v7, :cond_0

    .line 66
    .line 67
    iget-object v0, v4, Lt2/c;->a:Lt2/d;

    .line 68
    .line 69
    iget-object v0, v0, Lt2/d;->a:Lh/M;

    .line 70
    .line 71
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    .line 72
    .line 73
    .line 74
    move-result-wide v6

    .line 75
    sub-long/2addr v6, v8

    .line 76
    invoke-static {v6, v7}, Lk0/p;->m(J)Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object v0

    .line 80
    const-string v6, "finished run in "

    .line 81
    .line 82
    invoke-virtual {v6, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 83
    .line 84
    .line 85
    move-result-object v0

    .line 86
    invoke-static {v5, v4, v0}, Lk0/p;->a(Lt2/a;Lt2/c;Ljava/lang/String;)V

    .line 87
    .line 88
    .line 89
    goto :goto_0

    .line 90
    :catchall_0
    move-exception v0

    .line 91
    move-object v2, v0

    .line 92
    :try_start_2
    iget-object v0, v6, Lt2/d;->a:Lh/M;

    .line 93
    .line 94
    iget-object v0, v0, Lh/M;->g:Ljava/lang/Object;

    .line 95
    .line 96
    check-cast v0, Ljava/util/concurrent/ThreadPoolExecutor;

    .line 97
    .line 98
    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    .line 99
    .line 100
    .line 101
    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 102
    :catchall_1
    move-exception v0

    .line 103
    if-eqz v7, :cond_3

    .line 104
    .line 105
    iget-object v2, v4, Lt2/c;->a:Lt2/d;

    .line 106
    .line 107
    iget-object v2, v2, Lt2/d;->a:Lh/M;

    .line 108
    .line 109
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    .line 110
    .line 111
    .line 112
    move-result-wide v2

    .line 113
    sub-long/2addr v2, v8

    .line 114
    invoke-static {v2, v3}, Lk0/p;->m(J)Ljava/lang/String;

    .line 115
    .line 116
    .line 117
    move-result-object v2

    .line 118
    const-string v3, "failed a run in "

    .line 119
    .line 120
    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 121
    .line 122
    .line 123
    move-result-object v2

    .line 124
    invoke-static {v5, v4, v2}, Lk0/p;->a(Lt2/a;Lt2/c;Ljava/lang/String;)V

    .line 125
    .line 126
    .line 127
    :cond_3
    throw v0

    .line 128
    :catchall_2
    move-exception v0

    .line 129
    move-object v2, v0

    .line 130
    monitor-exit v4

    .line 131
    throw v2

    .line 132
    :pswitch_0
    iget-object v0, v1, LB/b;->h:Ljava/lang/Object;

    .line 133
    .line 134
    invoke-interface {v0}, Lr0/l;->e()V

    .line 135
    .line 136
    .line 137
    return-void

    .line 138
    :pswitch_1
    iget-object v0, v1, LB/b;->h:Ljava/lang/Object;

    .line 139
    .line 140
    check-cast v0, Landroidx/appcompat/widget/Toolbar;

    .line 141
    .line 142
    iget-object v0, v0, Landroidx/appcompat/widget/Toolbar;->g:Landroidx/appcompat/widget/ActionMenuView;

    .line 143
    .line 144
    if-eqz v0, :cond_4

    .line 145
    .line 146
    iget-object v0, v0, Landroidx/appcompat/widget/ActionMenuView;->z:Ln/k;

    .line 147
    .line 148
    if-eqz v0, :cond_4

    .line 149
    .line 150
    invoke-virtual {v0}, Ln/k;->l()Z

    .line 151
    .line 152
    .line 153
    :cond_4
    return-void

    .line 154
    :pswitch_2
    iget-object v0, v1, LB/b;->h:Ljava/lang/Object;

    .line 155
    .line 156
    check-cast v0, Landroidx/appcompat/widget/SearchView$SearchAutoComplete;

    .line 157
    .line 158
    iget-boolean v2, v0, Landroidx/appcompat/widget/SearchView$SearchAutoComplete;->l:Z

    .line 159
    .line 160
    if-eqz v2, :cond_5

    .line 161
    .line 162
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 163
    .line 164
    .line 165
    move-result-object v2

    .line 166
    const-string v3, "input_method"

    .line 167
    .line 168
    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 169
    .line 170
    .line 171
    move-result-object v2

    .line 172
    check-cast v2, Landroid/view/inputmethod/InputMethodManager;

    .line 173
    .line 174
    invoke-virtual {v2, v0, v4}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    .line 175
    .line 176
    .line 177
    iput-boolean v4, v0, Landroidx/appcompat/widget/SearchView$SearchAutoComplete;->l:Z

    .line 178
    .line 179
    :cond_5
    return-void

    .line 180
    :pswitch_3
    const/4 v0, 0x0

    .line 181
    iget-object v2, v1, LB/b;->h:Ljava/lang/Object;

    .line 182
    .line 183
    check-cast v2, Ln/s0;

    .line 184
    .line 185
    iput-object v0, v2, Ln/s0;->r:LB/b;

    .line 186
    .line 187
    invoke-virtual {v2}, Ln/s0;->drawableStateChanged()V

    .line 188
    .line 189
    .line 190
    return-void

    .line 191
    :pswitch_4
    iget-object v0, v1, LB/b;->h:Ljava/lang/Object;

    .line 192
    .line 193
    check-cast v0, Lj/f;

    .line 194
    .line 195
    invoke-virtual {v0, v5}, Lj/h;->a(Z)V

    .line 196
    .line 197
    .line 198
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    .line 199
    .line 200
    .line 201
    return-void

    .line 202
    :pswitch_5
    iget-object v0, v1, LB/b;->h:Ljava/lang/Object;

    .line 203
    .line 204
    check-cast v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;

    .line 205
    .line 206
    invoke-virtual {v0}, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->u0()Z

    .line 207
    .line 208
    .line 209
    return-void

    .line 210
    :pswitch_6
    iget-object v2, v1, LB/b;->h:Ljava/lang/Object;

    .line 211
    .line 212
    check-cast v2, Lh1/l;

    .line 213
    .line 214
    iget v3, v2, Lh1/l;->A:I

    .line 215
    .line 216
    iget-object v6, v2, Lh1/l;->z:Landroid/animation/ValueAnimator;

    .line 217
    .line 218
    if-eq v3, v5, :cond_6

    .line 219
    .line 220
    if-eq v3, v0, :cond_7

    .line 221
    .line 222
    goto :goto_2

    .line 223
    :cond_6
    invoke-virtual {v6}, Landroid/animation/ValueAnimator;->cancel()V

    .line 224
    .line 225
    .line 226
    :cond_7
    const/4 v3, 0x3

    .line 227
    iput v3, v2, Lh1/l;->A:I

    .line 228
    .line 229
    invoke-virtual {v6}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    .line 230
    .line 231
    .line 232
    move-result-object v2

    .line 233
    check-cast v2, Ljava/lang/Float;

    .line 234
    .line 235
    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    .line 236
    .line 237
    .line 238
    move-result v2

    .line 239
    new-array v0, v0, [F

    .line 240
    .line 241
    aput v2, v0, v4

    .line 242
    .line 243
    const/4 v2, 0x0

    .line 244
    aput v2, v0, v5

    .line 245
    .line 246
    invoke-virtual {v6, v0}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    .line 247
    .line 248
    .line 249
    const/16 v0, 0x1f4

    .line 250
    .line 251
    int-to-long v2, v0

    .line 252
    invoke-virtual {v6, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 253
    .line 254
    .line 255
    invoke-virtual {v6}, Landroid/animation/ValueAnimator;->start()V

    .line 256
    .line 257
    .line 258
    :goto_2
    return-void

    .line 259
    :pswitch_7
    iget-object v0, v1, LB/b;->h:Ljava/lang/Object;

    .line 260
    .line 261
    check-cast v0, LR/s;

    .line 262
    .line 263
    invoke-virtual {v0, v5}, LR/s;->e(Z)Z

    .line 264
    .line 265
    .line 266
    return-void

    .line 267
    :pswitch_8
    iget-object v0, v1, LB/b;->h:Ljava/lang/Object;

    .line 268
    .line 269
    check-cast v0, LJ/g;

    .line 270
    .line 271
    iget-boolean v5, v0, LJ/g;->u:Z

    .line 272
    .line 273
    if-nez v5, :cond_8

    .line 274
    .line 275
    goto/16 :goto_4

    .line 276
    .line 277
    :cond_8
    iget-boolean v5, v0, LJ/g;->s:Z

    .line 278
    .line 279
    iget-object v6, v0, LJ/g;->g:LJ/a;

    .line 280
    .line 281
    if-eqz v5, :cond_9

    .line 282
    .line 283
    iput-boolean v4, v0, LJ/g;->s:Z

    .line 284
    .line 285
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    .line 286
    .line 287
    .line 288
    move-result-wide v7

    .line 289
    iput-wide v7, v6, LJ/a;->e:J

    .line 290
    .line 291
    iput-wide v2, v6, LJ/a;->g:J

    .line 292
    .line 293
    iput-wide v7, v6, LJ/a;->f:J

    .line 294
    .line 295
    const/high16 v2, 0x3f000000    # 0.5f

    .line 296
    .line 297
    iput v2, v6, LJ/a;->h:F

    .line 298
    .line 299
    :cond_9
    iget-wide v2, v6, LJ/a;->g:J

    .line 300
    .line 301
    const-wide/16 v7, 0x0

    .line 302
    .line 303
    cmp-long v5, v2, v7

    .line 304
    .line 305
    if-lez v5, :cond_a

    .line 306
    .line 307
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    .line 308
    .line 309
    .line 310
    move-result-wide v2

    .line 311
    iget-wide v9, v6, LJ/a;->g:J

    .line 312
    .line 313
    iget v5, v6, LJ/a;->i:I

    .line 314
    .line 315
    int-to-long v11, v5

    .line 316
    add-long/2addr v9, v11

    .line 317
    cmp-long v5, v2, v9

    .line 318
    .line 319
    if-lez v5, :cond_a

    .line 320
    .line 321
    goto :goto_3

    .line 322
    :cond_a
    invoke-virtual {v0}, LJ/g;->e()Z

    .line 323
    .line 324
    .line 325
    move-result v2

    .line 326
    if-nez v2, :cond_b

    .line 327
    .line 328
    :goto_3
    iput-boolean v4, v0, LJ/g;->u:Z

    .line 329
    .line 330
    goto :goto_4

    .line 331
    :cond_b
    iget-boolean v2, v0, LJ/g;->t:Z

    .line 332
    .line 333
    iget-object v3, v0, LJ/g;->i:Landroid/widget/ListView;

    .line 334
    .line 335
    if-eqz v2, :cond_c

    .line 336
    .line 337
    iput-boolean v4, v0, LJ/g;->t:Z

    .line 338
    .line 339
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 340
    .line 341
    .line 342
    move-result-wide v11

    .line 343
    const/4 v15, 0x0

    .line 344
    const/16 v16, 0x0

    .line 345
    .line 346
    const/4 v13, 0x3

    .line 347
    const/4 v14, 0x0

    .line 348
    move-wide v9, v11

    .line 349
    invoke-static/range {v9 .. v16}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    .line 350
    .line 351
    .line 352
    move-result-object v2

    .line 353
    invoke-virtual {v3, v2}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 354
    .line 355
    .line 356
    invoke-virtual {v2}, Landroid/view/MotionEvent;->recycle()V

    .line 357
    .line 358
    .line 359
    :cond_c
    iget-wide v4, v6, LJ/a;->f:J

    .line 360
    .line 361
    cmp-long v2, v4, v7

    .line 362
    .line 363
    if-eqz v2, :cond_d

    .line 364
    .line 365
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    .line 366
    .line 367
    .line 368
    move-result-wide v4

    .line 369
    invoke-virtual {v6, v4, v5}, LJ/a;->a(J)F

    .line 370
    .line 371
    .line 372
    move-result v2

    .line 373
    const/high16 v7, -0x3f800000    # -4.0f

    .line 374
    .line 375
    mul-float v7, v7, v2

    .line 376
    .line 377
    mul-float v7, v7, v2

    .line 378
    .line 379
    const/high16 v8, 0x40800000    # 4.0f

    .line 380
    .line 381
    mul-float v2, v2, v8

    .line 382
    .line 383
    add-float/2addr v2, v7

    .line 384
    iget-wide v7, v6, LJ/a;->f:J

    .line 385
    .line 386
    sub-long v7, v4, v7

    .line 387
    .line 388
    iput-wide v4, v6, LJ/a;->f:J

    .line 389
    .line 390
    long-to-float v4, v7

    .line 391
    mul-float v4, v4, v2

    .line 392
    .line 393
    iget v2, v6, LJ/a;->d:F

    .line 394
    .line 395
    mul-float v4, v4, v2

    .line 396
    .line 397
    float-to-int v2, v4

    .line 398
    iget-object v0, v0, LJ/g;->w:Ln/s0;

    .line 399
    .line 400
    invoke-virtual {v0, v2}, Landroid/widget/AbsListView;->scrollListBy(I)V

    .line 401
    .line 402
    .line 403
    sget-object v0, LE/Y;->a:Ljava/util/WeakHashMap;

    .line 404
    .line 405
    invoke-virtual {v3, v1}, Landroid/view/View;->postOnAnimation(Ljava/lang/Runnable;)V

    .line 406
    .line 407
    .line 408
    :goto_4
    return-void

    .line 409
    :cond_d
    new-instance v0, Ljava/lang/RuntimeException;

    .line 410
    .line 411
    const-string v2, "Cannot compute scroll delta before calling start()"

    .line 412
    .line 413
    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 414
    .line 415
    .line 416
    throw v0

    .line 417
    :pswitch_9
    sget v0, Lcom/djchany/iptv/ui/PlayerActivity;->Q:I

    .line 418
    .line 419
    iget-object v0, v1, LB/b;->h:Ljava/lang/Object;

    .line 420
    .line 421
    check-cast v0, Lcom/djchany/iptv/ui/PlayerActivity;

    .line 422
    .line 423
    invoke-virtual {v0}, Lcom/djchany/iptv/ui/PlayerActivity;->o()V

    .line 424
    .line 425
    .line 426
    iget-object v0, v0, Lcom/djchany/iptv/ui/PlayerActivity;->M:Landroid/os/Handler;

    .line 427
    .line 428
    const-wide/16 v2, 0x2710

    .line 429
    .line 430
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 431
    .line 432
    .line 433
    return-void

    .line 434
    :pswitch_a
    iget-object v0, v1, LB/b;->h:Ljava/lang/Object;

    .line 435
    .line 436
    check-cast v0, Lh/M;

    .line 437
    .line 438
    iget-object v0, v0, Lh/M;->g:Ljava/lang/Object;

    .line 439
    .line 440
    return-void

    .line 441
    :pswitch_data_0
    .packed-switch 0x0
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
