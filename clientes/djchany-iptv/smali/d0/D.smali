.class public final Ld0/D;
.super LB0/e;
.source "SourceFile"

# interfaces
.implements Landroidx/media3/exoplayer/ExoPlayer;


# instance fields
.field public final A:Ld0/b;

.field public final B:Ld0/e;

.field public final C:LB2/a;

.field public final D:LB2/a;

.field public final E:J

.field public F:I

.field public G:Z

.field public H:I

.field public I:I

.field public J:Z

.field public final K:Ld0/h0;

.field public L:Ln0/b0;

.field public final M:Ld0/r;

.field public N:LV/J;

.field public O:LV/C;

.field public P:Ljava/lang/Object;

.field public Q:Landroid/view/Surface;

.field public R:Landroid/view/SurfaceHolder;

.field public S:Lu0/k;

.field public T:Z

.field public U:Landroid/view/TextureView;

.field public final V:I

.field public W:LY/r;

.field public final X:LV/c;

.field public final Y:F

.field public Z:Z

.field public a0:LX/c;

.field public final b:Lq0/u;

.field public final b0:Z

.field public final c:LV/J;

.field public c0:Z

.field public final d:LB1/k;

.field public final d0:I

.field public final e:Landroid/content/Context;

.field public e0:LV/d0;

.field public final f:LV/N;

.field public f0:LV/C;

.field public final g:[Ld0/f;

.field public g0:Ld0/a0;

.field public final h:Lq0/t;

.field public h0:I

.field public final i:LY/u;

.field public i0:J

.field public final j:Ld0/w;

.field public final k:Ld0/I;

.field public final l:LY/k;

.field public final m:Ljava/util/concurrent/CopyOnWriteArraySet;

.field public final n:LV/Q;

.field public final o:Ljava/util/ArrayList;

.field public final p:Z

.field public final q:Ln0/z;

.field public final r:Le0/e;

.field public final s:Landroid/os/Looper;

.field public final t:Lr0/d;

.field public final u:J

.field public final v:J

.field public final w:J

.field public final x:LY/s;

.field public final y:Ld0/A;

.field public final z:Ld0/B;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    const-string v0, "media3.exoplayer"

    .line 2
    .line 3
    invoke-static {v0}, LV/A;->a(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public constructor <init>(Ld0/q;)V
    .locals 32

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v0, p1

    .line 4
    .line 5
    const/16 v2, 0x1f

    .line 6
    .line 7
    const/16 v6, 0x14

    .line 8
    .line 9
    const/4 v7, 0x1

    .line 10
    const/4 v8, 0x0

    .line 11
    const-string v9, " [AndroidXMedia3/1.5.1] ["

    .line 12
    .line 13
    const-string v10, "Init "

    .line 14
    .line 15
    const/4 v11, 0x2

    .line 16
    invoke-direct {v1, v11}, LB0/e;-><init>(I)V

    .line 17
    .line 18
    .line 19
    new-instance v12, LB1/k;

    .line 20
    .line 21
    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    .line 22
    .line 23
    .line 24
    iput-object v12, v1, Ld0/D;->d:LB1/k;

    .line 25
    .line 26
    :try_start_0
    const-string v12, "ExoPlayerImpl"

    .line 27
    .line 28
    new-instance v13, Ljava/lang/StringBuilder;

    .line 29
    .line 30
    invoke-direct {v13, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    invoke-static/range {p0 .. p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    .line 34
    .line 35
    .line 36
    move-result v10

    .line 37
    invoke-static {v10}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v10

    .line 41
    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 42
    .line 43
    .line 44
    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 45
    .line 46
    .line 47
    sget-object v9, LY/x;->e:Ljava/lang/String;

    .line 48
    .line 49
    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 50
    .line 51
    .line 52
    const-string v9, "]"

    .line 53
    .line 54
    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    .line 56
    .line 57
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v9

    .line 61
    invoke-static {v12, v9}, LY/l;->r(Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    iget-object v9, v0, Ld0/q;->a:Lh/l;

    .line 65
    .line 66
    invoke-virtual {v9}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 67
    .line 68
    .line 69
    move-result-object v9

    .line 70
    iput-object v9, v1, Ld0/D;->e:Landroid/content/Context;

    .line 71
    .line 72
    iget-object v9, v0, Ld0/q;->h:LE/j;

    .line 73
    .line 74
    iget-object v10, v0, Ld0/q;->b:LY/s;

    .line 75
    .line 76
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 77
    .line 78
    .line 79
    new-instance v9, Le0/e;

    .line 80
    .line 81
    invoke-direct {v9, v10}, Le0/e;-><init>(LY/s;)V

    .line 82
    .line 83
    .line 84
    iput-object v9, v1, Ld0/D;->r:Le0/e;

    .line 85
    .line 86
    iget v9, v0, Ld0/q;->j:I

    .line 87
    .line 88
    iput v9, v1, Ld0/D;->d0:I

    .line 89
    .line 90
    iget-object v9, v0, Ld0/q;->k:LV/c;

    .line 91
    .line 92
    iput-object v9, v1, Ld0/D;->X:LV/c;

    .line 93
    .line 94
    iget v9, v0, Ld0/q;->m:I

    .line 95
    .line 96
    iput v9, v1, Ld0/D;->V:I

    .line 97
    .line 98
    iput-boolean v8, v1, Ld0/D;->Z:Z

    .line 99
    .line 100
    iget-wide v9, v0, Ld0/q;->u:J

    .line 101
    .line 102
    iput-wide v9, v1, Ld0/D;->E:J

    .line 103
    .line 104
    new-instance v9, Ld0/A;

    .line 105
    .line 106
    invoke-direct {v9, v1}, Ld0/A;-><init>(Ld0/D;)V

    .line 107
    .line 108
    .line 109
    iput-object v9, v1, Ld0/D;->y:Ld0/A;

    .line 110
    .line 111
    new-instance v10, Ld0/B;

    .line 112
    .line 113
    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    .line 114
    .line 115
    .line 116
    iput-object v10, v1, Ld0/D;->z:Ld0/B;

    .line 117
    .line 118
    new-instance v10, Landroid/os/Handler;

    .line 119
    .line 120
    iget-object v12, v0, Ld0/q;->i:Landroid/os/Looper;

    .line 121
    .line 122
    invoke-direct {v10, v12}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 123
    .line 124
    .line 125
    iget-object v12, v0, Ld0/q;->c:LF1/i;

    .line 126
    .line 127
    invoke-interface {v12}, LF1/i;->get()Ljava/lang/Object;

    .line 128
    .line 129
    .line 130
    move-result-object v12

    .line 131
    check-cast v12, Ld0/m;

    .line 132
    .line 133
    move-object v13, v10

    .line 134
    move-object v14, v9

    .line 135
    move-object v15, v9

    .line 136
    move-object/from16 v16, v9

    .line 137
    .line 138
    move-object/from16 v17, v9

    .line 139
    .line 140
    invoke-virtual/range {v12 .. v17}, Ld0/m;->a(Landroid/os/Handler;Ld0/A;Ld0/A;Ld0/A;Ld0/A;)[Ld0/f;

    .line 141
    .line 142
    .line 143
    move-result-object v9

    .line 144
    iput-object v9, v1, Ld0/D;->g:[Ld0/f;

    .line 145
    .line 146
    array-length v12, v9

    .line 147
    if-lez v12, :cond_0

    .line 148
    .line 149
    const/4 v12, 0x1

    .line 150
    goto :goto_0

    .line 151
    :cond_0
    const/4 v12, 0x0

    .line 152
    :goto_0
    invoke-static {v12}, LY/l;->i(Z)V

    .line 153
    .line 154
    .line 155
    iget-object v12, v0, Ld0/q;->e:Ld0/c;

    .line 156
    .line 157
    invoke-virtual {v12}, Ld0/c;->get()Ljava/lang/Object;

    .line 158
    .line 159
    .line 160
    move-result-object v12

    .line 161
    check-cast v12, Lq0/t;

    .line 162
    .line 163
    iput-object v12, v1, Ld0/D;->h:Lq0/t;

    .line 164
    .line 165
    iget-object v12, v0, Ld0/q;->d:LF1/i;

    .line 166
    .line 167
    invoke-interface {v12}, LF1/i;->get()Ljava/lang/Object;

    .line 168
    .line 169
    .line 170
    move-result-object v12

    .line 171
    check-cast v12, Ln0/z;

    .line 172
    .line 173
    iput-object v12, v1, Ld0/D;->q:Ln0/z;

    .line 174
    .line 175
    iget-object v12, v0, Ld0/q;->g:Ld0/c;

    .line 176
    .line 177
    invoke-virtual {v12}, Ld0/c;->get()Ljava/lang/Object;

    .line 178
    .line 179
    .line 180
    move-result-object v12

    .line 181
    check-cast v12, Lr0/d;

    .line 182
    .line 183
    iput-object v12, v1, Ld0/D;->t:Lr0/d;

    .line 184
    .line 185
    iget-boolean v12, v0, Ld0/q;->n:Z

    .line 186
    .line 187
    iput-boolean v12, v1, Ld0/D;->p:Z

    .line 188
    .line 189
    iget-object v12, v0, Ld0/q;->o:Ld0/h0;

    .line 190
    .line 191
    iput-object v12, v1, Ld0/D;->K:Ld0/h0;

    .line 192
    .line 193
    iget-wide v12, v0, Ld0/q;->p:J

    .line 194
    .line 195
    iput-wide v12, v1, Ld0/D;->u:J

    .line 196
    .line 197
    iget-wide v12, v0, Ld0/q;->q:J

    .line 198
    .line 199
    iput-wide v12, v1, Ld0/D;->v:J

    .line 200
    .line 201
    iget-wide v12, v0, Ld0/q;->r:J

    .line 202
    .line 203
    iput-wide v12, v1, Ld0/D;->w:J

    .line 204
    .line 205
    iget-object v12, v0, Ld0/q;->i:Landroid/os/Looper;

    .line 206
    .line 207
    iput-object v12, v1, Ld0/D;->s:Landroid/os/Looper;

    .line 208
    .line 209
    iget-object v13, v0, Ld0/q;->b:LY/s;

    .line 210
    .line 211
    iput-object v13, v1, Ld0/D;->x:LY/s;

    .line 212
    .line 213
    iput-object v1, v1, Ld0/D;->f:LV/N;

    .line 214
    .line 215
    new-instance v14, LY/k;

    .line 216
    .line 217
    new-instance v15, Ld0/w;

    .line 218
    .line 219
    invoke-direct {v15, v1}, Ld0/w;-><init>(Ld0/D;)V

    .line 220
    .line 221
    .line 222
    invoke-direct {v14, v12, v13, v15}, LY/k;-><init>(Landroid/os/Looper;LY/s;LY/i;)V

    .line 223
    .line 224
    .line 225
    iput-object v14, v1, Ld0/D;->l:LY/k;

    .line 226
    .line 227
    new-instance v12, Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 228
    .line 229
    invoke-direct {v12}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    .line 230
    .line 231
    .line 232
    iput-object v12, v1, Ld0/D;->m:Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 233
    .line 234
    new-instance v12, Ljava/util/ArrayList;

    .line 235
    .line 236
    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 237
    .line 238
    .line 239
    iput-object v12, v1, Ld0/D;->o:Ljava/util/ArrayList;

    .line 240
    .line 241
    new-instance v12, Ln0/b0;

    .line 242
    .line 243
    invoke-direct {v12}, Ln0/b0;-><init>()V

    .line 244
    .line 245
    .line 246
    iput-object v12, v1, Ld0/D;->L:Ln0/b0;

    .line 247
    .line 248
    sget-object v12, Ld0/r;->a:Ld0/r;

    .line 249
    .line 250
    iput-object v12, v1, Ld0/D;->M:Ld0/r;

    .line 251
    .line 252
    new-instance v12, Lq0/u;

    .line 253
    .line 254
    array-length v13, v9

    .line 255
    new-array v13, v13, [Ld0/g0;

    .line 256
    .line 257
    array-length v9, v9

    .line 258
    new-array v9, v9, [Lq0/r;

    .line 259
    .line 260
    sget-object v14, LV/a0;->b:LV/a0;

    .line 261
    .line 262
    const/4 v15, 0x0

    .line 263
    invoke-direct {v12, v13, v9, v14, v15}, Lq0/u;-><init>([Ld0/g0;[Lq0/r;LV/a0;LZ/s;)V

    .line 264
    .line 265
    .line 266
    iput-object v12, v1, Ld0/D;->b:Lq0/u;

    .line 267
    .line 268
    new-instance v9, LV/Q;

    .line 269
    .line 270
    invoke-direct {v9}, LV/Q;-><init>()V

    .line 271
    .line 272
    .line 273
    iput-object v9, v1, Ld0/D;->n:LV/Q;

    .line 274
    .line 275
    new-instance v9, Landroid/util/SparseBooleanArray;

    .line 276
    .line 277
    invoke-direct {v9}, Landroid/util/SparseBooleanArray;-><init>()V

    .line 278
    .line 279
    .line 280
    new-array v12, v6, [I

    .line 281
    .line 282
    fill-array-data v12, :array_0

    .line 283
    .line 284
    .line 285
    const/4 v13, 0x0

    .line 286
    :goto_1
    if-ge v13, v6, :cond_1

    .line 287
    .line 288
    aget v14, v12, v13

    .line 289
    .line 290
    xor-int/lit8 v16, v8, 0x1

    .line 291
    .line 292
    invoke-static/range {v16 .. v16}, LY/l;->i(Z)V

    .line 293
    .line 294
    .line 295
    invoke-virtual {v9, v14, v7}, Landroid/util/SparseBooleanArray;->append(IZ)V

    .line 296
    .line 297
    .line 298
    add-int/2addr v13, v7

    .line 299
    goto :goto_1

    .line 300
    :cond_1
    iget-object v6, v1, Ld0/D;->h:Lq0/t;

    .line 301
    .line 302
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 303
    .line 304
    .line 305
    xor-int/lit8 v6, v8, 0x1

    .line 306
    .line 307
    invoke-static {v6}, LY/l;->i(Z)V

    .line 308
    .line 309
    .line 310
    const/16 v6, 0x1d

    .line 311
    .line 312
    invoke-virtual {v9, v6, v7}, Landroid/util/SparseBooleanArray;->append(IZ)V

    .line 313
    .line 314
    .line 315
    new-instance v6, LV/J;

    .line 316
    .line 317
    xor-int/lit8 v12, v8, 0x1

    .line 318
    .line 319
    invoke-static {v12}, LY/l;->i(Z)V

    .line 320
    .line 321
    .line 322
    new-instance v12, LV/m;

    .line 323
    .line 324
    invoke-direct {v12, v9}, LV/m;-><init>(Landroid/util/SparseBooleanArray;)V

    .line 325
    .line 326
    .line 327
    invoke-direct {v6, v12}, LV/J;-><init>(LV/m;)V

    .line 328
    .line 329
    .line 330
    iput-object v6, v1, Ld0/D;->c:LV/J;

    .line 331
    .line 332
    new-instance v6, Landroid/util/SparseBooleanArray;

    .line 333
    .line 334
    invoke-direct {v6}, Landroid/util/SparseBooleanArray;-><init>()V

    .line 335
    .line 336
    .line 337
    const/4 v9, 0x0

    .line 338
    :goto_2
    iget-object v13, v12, LV/m;->a:Landroid/util/SparseBooleanArray;

    .line 339
    .line 340
    invoke-virtual {v13}, Landroid/util/SparseBooleanArray;->size()I

    .line 341
    .line 342
    .line 343
    move-result v13

    .line 344
    if-ge v9, v13, :cond_2

    .line 345
    .line 346
    invoke-virtual {v12, v9}, LV/m;->a(I)I

    .line 347
    .line 348
    .line 349
    move-result v13

    .line 350
    xor-int/lit8 v14, v8, 0x1

    .line 351
    .line 352
    invoke-static {v14}, LY/l;->i(Z)V

    .line 353
    .line 354
    .line 355
    invoke-virtual {v6, v13, v7}, Landroid/util/SparseBooleanArray;->append(IZ)V

    .line 356
    .line 357
    .line 358
    add-int/2addr v9, v7

    .line 359
    goto :goto_2

    .line 360
    :cond_2
    xor-int/lit8 v9, v8, 0x1

    .line 361
    .line 362
    invoke-static {v9}, LY/l;->i(Z)V

    .line 363
    .line 364
    .line 365
    const/4 v9, 0x4

    .line 366
    invoke-virtual {v6, v9, v7}, Landroid/util/SparseBooleanArray;->append(IZ)V

    .line 367
    .line 368
    .line 369
    xor-int/lit8 v12, v8, 0x1

    .line 370
    .line 371
    invoke-static {v12}, LY/l;->i(Z)V

    .line 372
    .line 373
    .line 374
    const/16 v12, 0xa

    .line 375
    .line 376
    invoke-virtual {v6, v12, v7}, Landroid/util/SparseBooleanArray;->append(IZ)V

    .line 377
    .line 378
    .line 379
    new-instance v13, LV/J;

    .line 380
    .line 381
    xor-int/lit8 v14, v8, 0x1

    .line 382
    .line 383
    invoke-static {v14}, LY/l;->i(Z)V

    .line 384
    .line 385
    .line 386
    new-instance v14, LV/m;

    .line 387
    .line 388
    invoke-direct {v14, v6}, LV/m;-><init>(Landroid/util/SparseBooleanArray;)V

    .line 389
    .line 390
    .line 391
    invoke-direct {v13, v14}, LV/J;-><init>(LV/m;)V

    .line 392
    .line 393
    .line 394
    iput-object v13, v1, Ld0/D;->N:LV/J;

    .line 395
    .line 396
    iget-object v6, v1, Ld0/D;->x:LY/s;

    .line 397
    .line 398
    iget-object v13, v1, Ld0/D;->s:Landroid/os/Looper;

    .line 399
    .line 400
    invoke-virtual {v6, v13, v15}, LY/s;->a(Landroid/os/Looper;Landroid/os/Handler$Callback;)LY/u;

    .line 401
    .line 402
    .line 403
    move-result-object v6

    .line 404
    iput-object v6, v1, Ld0/D;->i:LY/u;

    .line 405
    .line 406
    new-instance v6, Ld0/w;

    .line 407
    .line 408
    invoke-direct {v6, v1}, Ld0/w;-><init>(Ld0/D;)V

    .line 409
    .line 410
    .line 411
    iput-object v6, v1, Ld0/D;->j:Ld0/w;

    .line 412
    .line 413
    iget-object v13, v1, Ld0/D;->b:Lq0/u;

    .line 414
    .line 415
    invoke-static {v13}, Ld0/a0;->i(Lq0/u;)Ld0/a0;

    .line 416
    .line 417
    .line 418
    move-result-object v13

    .line 419
    iput-object v13, v1, Ld0/D;->g0:Ld0/a0;

    .line 420
    .line 421
    iget-object v13, v1, Ld0/D;->r:Le0/e;

    .line 422
    .line 423
    iget-object v14, v1, Ld0/D;->f:LV/N;

    .line 424
    .line 425
    iget-object v15, v1, Ld0/D;->s:Landroid/os/Looper;

    .line 426
    .line 427
    invoke-virtual {v13, v14, v15}, Le0/e;->M(LV/N;Landroid/os/Looper;)V

    .line 428
    .line 429
    .line 430
    sget v13, LY/x;->a:I

    .line 431
    .line 432
    if-ge v13, v2, :cond_3

    .line 433
    .line 434
    new-instance v2, Le0/l;

    .line 435
    .line 436
    iget-object v13, v0, Ld0/q;->x:Ljava/lang/String;

    .line 437
    .line 438
    invoke-direct {v2, v13}, Le0/l;-><init>(Ljava/lang/String;)V

    .line 439
    .line 440
    .line 441
    :goto_3
    move-object/from16 v29, v2

    .line 442
    .line 443
    goto :goto_4

    .line 444
    :catchall_0
    move-exception v0

    .line 445
    goto/16 :goto_7

    .line 446
    .line 447
    :cond_3
    iget-object v2, v1, Ld0/D;->e:Landroid/content/Context;

    .line 448
    .line 449
    iget-boolean v13, v0, Ld0/q;->v:Z

    .line 450
    .line 451
    iget-object v14, v0, Ld0/q;->x:Ljava/lang/String;

    .line 452
    .line 453
    invoke-static {v2, v1, v13, v14}, Landroid/support/v4/media/session/b;->P(Landroid/content/Context;Ld0/D;ZLjava/lang/String;)Le0/l;

    .line 454
    .line 455
    .line 456
    move-result-object v2

    .line 457
    goto :goto_3

    .line 458
    :goto_4
    new-instance v2, Ld0/I;

    .line 459
    .line 460
    iget-object v14, v1, Ld0/D;->g:[Ld0/f;

    .line 461
    .line 462
    iget-object v15, v1, Ld0/D;->h:Lq0/t;

    .line 463
    .line 464
    iget-object v13, v1, Ld0/D;->b:Lq0/u;

    .line 465
    .line 466
    iget-object v3, v0, Ld0/q;->f:LF1/i;

    .line 467
    .line 468
    invoke-interface {v3}, LF1/i;->get()Ljava/lang/Object;

    .line 469
    .line 470
    .line 471
    move-result-object v3

    .line 472
    move-object/from16 v17, v3

    .line 473
    .line 474
    check-cast v17, Ld0/k;

    .line 475
    .line 476
    iget-object v3, v1, Ld0/D;->t:Lr0/d;

    .line 477
    .line 478
    iget v9, v1, Ld0/D;->F:I

    .line 479
    .line 480
    iget-boolean v4, v1, Ld0/D;->G:Z

    .line 481
    .line 482
    iget-object v11, v1, Ld0/D;->r:Le0/e;

    .line 483
    .line 484
    iget-object v12, v1, Ld0/D;->K:Ld0/h0;

    .line 485
    .line 486
    iget-object v5, v0, Ld0/q;->s:Ld0/i;

    .line 487
    .line 488
    iget-wide v7, v0, Ld0/q;->t:J

    .line 489
    .line 490
    move-object/from16 v31, v10

    .line 491
    .line 492
    iget-object v10, v1, Ld0/D;->s:Landroid/os/Looper;

    .line 493
    .line 494
    iget-object v0, v1, Ld0/D;->x:LY/s;

    .line 495
    .line 496
    move-object/from16 v28, v6

    .line 497
    .line 498
    iget-object v6, v1, Ld0/D;->M:Ld0/r;

    .line 499
    .line 500
    move-object/from16 v16, v13

    .line 501
    .line 502
    move-object v13, v2

    .line 503
    move-object/from16 v18, v3

    .line 504
    .line 505
    move/from16 v19, v9

    .line 506
    .line 507
    move/from16 v20, v4

    .line 508
    .line 509
    move-object/from16 v21, v11

    .line 510
    .line 511
    move-object/from16 v22, v12

    .line 512
    .line 513
    move-object/from16 v23, v5

    .line 514
    .line 515
    move-wide/from16 v24, v7

    .line 516
    .line 517
    move-object/from16 v26, v10

    .line 518
    .line 519
    move-object/from16 v27, v0

    .line 520
    .line 521
    move-object/from16 v30, v6

    .line 522
    .line 523
    invoke-direct/range {v13 .. v30}, Ld0/I;-><init>([Ld0/f;Lq0/t;Lq0/u;Ld0/k;Lr0/d;IZLe0/e;Ld0/h0;Ld0/i;JLandroid/os/Looper;LY/s;Ld0/w;Le0/l;Ld0/r;)V

    .line 524
    .line 525
    .line 526
    iput-object v2, v1, Ld0/D;->k:Ld0/I;

    .line 527
    .line 528
    const/high16 v0, 0x3f800000    # 1.0f

    .line 529
    .line 530
    iput v0, v1, Ld0/D;->Y:F

    .line 531
    .line 532
    const/4 v0, 0x0

    .line 533
    iput v0, v1, Ld0/D;->F:I

    .line 534
    .line 535
    sget-object v0, LV/C;->B:LV/C;

    .line 536
    .line 537
    iput-object v0, v1, Ld0/D;->O:LV/C;

    .line 538
    .line 539
    iput-object v0, v1, Ld0/D;->f0:LV/C;

    .line 540
    .line 541
    const/4 v0, -0x1

    .line 542
    iput v0, v1, Ld0/D;->h0:I

    .line 543
    .line 544
    iget-object v2, v1, Ld0/D;->e:Landroid/content/Context;

    .line 545
    .line 546
    const-string v3, "audio"

    .line 547
    .line 548
    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 549
    .line 550
    .line 551
    move-result-object v2

    .line 552
    check-cast v2, Landroid/media/AudioManager;

    .line 553
    .line 554
    if-nez v2, :cond_4

    .line 555
    .line 556
    const/4 v2, -0x1

    .line 557
    goto :goto_5

    .line 558
    :cond_4
    invoke-virtual {v2}, Landroid/media/AudioManager;->generateAudioSessionId()I

    .line 559
    .line 560
    .line 561
    move-result v2

    .line 562
    :goto_5
    sget-object v3, LX/c;->b:LX/c;

    .line 563
    .line 564
    iput-object v3, v1, Ld0/D;->a0:LX/c;

    .line 565
    .line 566
    const/4 v3, 0x1

    .line 567
    iput-boolean v3, v1, Ld0/D;->b0:Z

    .line 568
    .line 569
    iget-object v3, v1, Ld0/D;->r:Le0/e;

    .line 570
    .line 571
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 572
    .line 573
    .line 574
    iget-object v4, v1, Ld0/D;->l:LY/k;

    .line 575
    .line 576
    invoke-virtual {v4, v3}, LY/k;->a(Ljava/lang/Object;)V

    .line 577
    .line 578
    .line 579
    iget-object v3, v1, Ld0/D;->t:Lr0/d;

    .line 580
    .line 581
    new-instance v4, Landroid/os/Handler;

    .line 582
    .line 583
    iget-object v5, v1, Ld0/D;->s:Landroid/os/Looper;

    .line 584
    .line 585
    invoke-direct {v4, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 586
    .line 587
    .line 588
    iget-object v5, v1, Ld0/D;->r:Le0/e;

    .line 589
    .line 590
    check-cast v3, Lr0/h;

    .line 591
    .line 592
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 593
    .line 594
    .line 595
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 596
    .line 597
    .line 598
    iget-object v3, v3, Lr0/h;->b:Lh/M;

    .line 599
    .line 600
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 601
    .line 602
    .line 603
    iget-object v6, v3, Lh/M;->g:Ljava/lang/Object;

    .line 604
    .line 605
    check-cast v6, Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 606
    .line 607
    invoke-virtual {v6}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    .line 608
    .line 609
    .line 610
    move-result-object v7

    .line 611
    :cond_5
    :goto_6
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    .line 612
    .line 613
    .line 614
    move-result v8

    .line 615
    if-eqz v8, :cond_6

    .line 616
    .line 617
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 618
    .line 619
    .line 620
    move-result-object v8

    .line 621
    check-cast v8, Lr0/c;

    .line 622
    .line 623
    iget-object v9, v8, Lr0/c;->b:Le0/e;

    .line 624
    .line 625
    if-ne v9, v5, :cond_5

    .line 626
    .line 627
    const/4 v9, 0x1

    .line 628
    iput-boolean v9, v8, Lr0/c;->c:Z

    .line 629
    .line 630
    invoke-virtual {v6, v8}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 631
    .line 632
    .line 633
    goto :goto_6

    .line 634
    :cond_6
    iget-object v3, v3, Lh/M;->g:Ljava/lang/Object;

    .line 635
    .line 636
    check-cast v3, Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 637
    .line 638
    new-instance v6, Lr0/c;

    .line 639
    .line 640
    invoke-direct {v6, v4, v5}, Lr0/c;-><init>(Landroid/os/Handler;Le0/e;)V

    .line 641
    .line 642
    .line 643
    invoke-virtual {v3, v6}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 644
    .line 645
    .line 646
    iget-object v3, v1, Ld0/D;->y:Ld0/A;

    .line 647
    .line 648
    iget-object v4, v1, Ld0/D;->m:Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 649
    .line 650
    invoke-virtual {v4, v3}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    .line 651
    .line 652
    .line 653
    new-instance v3, Ld0/b;

    .line 654
    .line 655
    move-object/from16 v4, p1

    .line 656
    .line 657
    iget-object v5, v4, Ld0/q;->a:Lh/l;

    .line 658
    .line 659
    iget-object v6, v1, Ld0/D;->y:Ld0/A;

    .line 660
    .line 661
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 662
    .line 663
    .line 664
    invoke-virtual {v5}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 665
    .line 666
    .line 667
    move-result-object v5

    .line 668
    iput-object v5, v3, Ld0/b;->b:Ljava/lang/Object;

    .line 669
    .line 670
    new-instance v5, Ld0/a;

    .line 671
    .line 672
    move-object/from16 v7, v31

    .line 673
    .line 674
    invoke-direct {v5, v3, v7, v6}, Ld0/a;-><init>(Ld0/b;Landroid/os/Handler;Ld0/A;)V

    .line 675
    .line 676
    .line 677
    iput-object v5, v3, Ld0/b;->c:Ljava/lang/Object;

    .line 678
    .line 679
    iput-object v3, v1, Ld0/D;->A:Ld0/b;

    .line 680
    .line 681
    iget-boolean v5, v4, Ld0/q;->l:Z

    .line 682
    .line 683
    invoke-virtual {v3, v5}, Ld0/b;->d(Z)V

    .line 684
    .line 685
    .line 686
    new-instance v3, Ld0/e;

    .line 687
    .line 688
    iget-object v5, v4, Ld0/q;->a:Lh/l;

    .line 689
    .line 690
    iget-object v6, v1, Ld0/D;->y:Ld0/A;

    .line 691
    .line 692
    invoke-direct {v3, v5, v7, v6}, Ld0/e;-><init>(Lh/l;Landroid/os/Handler;Ld0/A;)V

    .line 693
    .line 694
    .line 695
    iput-object v3, v1, Ld0/D;->B:Ld0/e;

    .line 696
    .line 697
    new-instance v3, LB2/a;

    .line 698
    .line 699
    iget-object v5, v4, Ld0/q;->a:Lh/l;

    .line 700
    .line 701
    const/16 v6, 0x1c

    .line 702
    .line 703
    invoke-direct {v3, v6}, LB2/a;-><init>(I)V

    .line 704
    .line 705
    .line 706
    invoke-virtual {v5}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 707
    .line 708
    .line 709
    iput-object v3, v1, Ld0/D;->C:LB2/a;

    .line 710
    .line 711
    new-instance v3, LB2/a;

    .line 712
    .line 713
    iget-object v4, v4, Ld0/q;->a:Lh/l;

    .line 714
    .line 715
    invoke-direct {v3, v4}, LB2/a;-><init>(Lh/l;)V

    .line 716
    .line 717
    .line 718
    iput-object v3, v1, Ld0/D;->D:LB2/a;

    .line 719
    .line 720
    new-instance v3, LE/t;

    .line 721
    .line 722
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 723
    .line 724
    .line 725
    const/4 v4, 0x0

    .line 726
    iput v4, v3, LE/t;->a:I

    .line 727
    .line 728
    iput v4, v3, LE/t;->b:I

    .line 729
    .line 730
    new-instance v4, LV/h;

    .line 731
    .line 732
    invoke-direct {v4, v3}, LV/h;-><init>(LE/t;)V

    .line 733
    .line 734
    .line 735
    sget-object v3, LV/d0;->d:LV/d0;

    .line 736
    .line 737
    iput-object v3, v1, Ld0/D;->e0:LV/d0;

    .line 738
    .line 739
    sget-object v3, LY/r;->c:LY/r;

    .line 740
    .line 741
    iput-object v3, v1, Ld0/D;->W:LY/r;

    .line 742
    .line 743
    iget-object v3, v1, Ld0/D;->h:Lq0/t;

    .line 744
    .line 745
    iget-object v4, v1, Ld0/D;->X:LV/c;

    .line 746
    .line 747
    check-cast v3, Lq0/p;

    .line 748
    .line 749
    iget-object v5, v3, Lq0/p;->c:Ljava/lang/Object;

    .line 750
    .line 751
    monitor-enter v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 752
    :try_start_1
    iget-object v6, v3, Lq0/p;->i:LV/c;

    .line 753
    .line 754
    invoke-virtual {v6, v4}, LV/c;->equals(Ljava/lang/Object;)Z

    .line 755
    .line 756
    .line 757
    move-result v6

    .line 758
    iput-object v4, v3, Lq0/p;->i:LV/c;

    .line 759
    .line 760
    monitor-exit v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 761
    if-nez v6, :cond_7

    .line 762
    .line 763
    :try_start_2
    invoke-virtual {v3}, Lq0/p;->f()V

    .line 764
    .line 765
    .line 766
    :cond_7
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 767
    .line 768
    .line 769
    move-result-object v3

    .line 770
    const/16 v4, 0xa

    .line 771
    .line 772
    const/4 v5, 0x1

    .line 773
    invoke-virtual {v1, v5, v4, v3}, Ld0/D;->R(IILjava/lang/Object;)V

    .line 774
    .line 775
    .line 776
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 777
    .line 778
    .line 779
    move-result-object v2

    .line 780
    const/4 v3, 0x2

    .line 781
    invoke-virtual {v1, v3, v4, v2}, Ld0/D;->R(IILjava/lang/Object;)V

    .line 782
    .line 783
    .line 784
    iget-object v2, v1, Ld0/D;->X:LV/c;

    .line 785
    .line 786
    const/4 v4, 0x3

    .line 787
    invoke-virtual {v1, v5, v4, v2}, Ld0/D;->R(IILjava/lang/Object;)V

    .line 788
    .line 789
    .line 790
    iget v2, v1, Ld0/D;->V:I

    .line 791
    .line 792
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 793
    .line 794
    .line 795
    move-result-object v2

    .line 796
    const/4 v4, 0x4

    .line 797
    invoke-virtual {v1, v3, v4, v2}, Ld0/D;->R(IILjava/lang/Object;)V

    .line 798
    .line 799
    .line 800
    const/4 v2, 0x0

    .line 801
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 802
    .line 803
    .line 804
    move-result-object v2

    .line 805
    const/4 v4, 0x5

    .line 806
    invoke-virtual {v1, v3, v4, v2}, Ld0/D;->R(IILjava/lang/Object;)V

    .line 807
    .line 808
    .line 809
    iget-boolean v2, v1, Ld0/D;->Z:Z

    .line 810
    .line 811
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 812
    .line 813
    .line 814
    move-result-object v2

    .line 815
    const/16 v3, 0x9

    .line 816
    .line 817
    const/4 v4, 0x1

    .line 818
    invoke-virtual {v1, v4, v3, v2}, Ld0/D;->R(IILjava/lang/Object;)V

    .line 819
    .line 820
    .line 821
    iget-object v2, v1, Ld0/D;->z:Ld0/B;

    .line 822
    .line 823
    const/4 v3, 0x7

    .line 824
    const/4 v4, 0x2

    .line 825
    invoke-virtual {v1, v4, v3, v2}, Ld0/D;->R(IILjava/lang/Object;)V

    .line 826
    .line 827
    .line 828
    iget-object v2, v1, Ld0/D;->z:Ld0/B;

    .line 829
    .line 830
    const/4 v3, 0x6

    .line 831
    const/16 v4, 0x8

    .line 832
    .line 833
    invoke-virtual {v1, v3, v4, v2}, Ld0/D;->R(IILjava/lang/Object;)V

    .line 834
    .line 835
    .line 836
    iget v2, v1, Ld0/D;->d0:I

    .line 837
    .line 838
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 839
    .line 840
    .line 841
    move-result-object v2

    .line 842
    const/16 v3, 0x10

    .line 843
    .line 844
    invoke-virtual {v1, v0, v3, v2}, Ld0/D;->R(IILjava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 845
    .line 846
    .line 847
    iget-object v0, v1, Ld0/D;->d:LB1/k;

    .line 848
    .line 849
    invoke-virtual {v0}, LB1/k;->e()Z

    .line 850
    .line 851
    .line 852
    return-void

    .line 853
    :catchall_1
    move-exception v0

    .line 854
    :try_start_3
    monitor-exit v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 855
    :try_start_4
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 856
    :goto_7
    iget-object v2, v1, Ld0/D;->d:LB1/k;

    .line 857
    .line 858
    invoke-virtual {v2}, LB1/k;->e()Z

    .line 859
    .line 860
    .line 861
    throw v0

    .line 862
    nop

    .line 863
    :array_0
    .array-data 4
        0x1
        0x2
        0x3
        0xd
        0xe
        0xf
        0x10
        0x11
        0x12
        0x13
        0x1f
        0x14
        0x1e
        0x15
        0x23
        0x16
        0x18
        0x1b
        0x1c
        0x20
    .end array-data
.end method

.method public static H(Ld0/a0;)J
    .locals 7

    .line 1
    new-instance v0, LV/S;

    .line 2
    .line 3
    invoke-direct {v0}, LV/S;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, LV/Q;

    .line 7
    .line 8
    invoke-direct {v1}, LV/Q;-><init>()V

    .line 9
    .line 10
    .line 11
    iget-object v2, p0, Ld0/a0;->a:LV/T;

    .line 12
    .line 13
    iget-object v3, p0, Ld0/a0;->b:Ln0/A;

    .line 14
    .line 15
    iget-object v3, v3, Ln0/A;->a:Ljava/lang/Object;

    .line 16
    .line 17
    invoke-virtual {v2, v3, v1}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 18
    .line 19
    .line 20
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    iget-wide v4, p0, Ld0/a0;->c:J

    .line 26
    .line 27
    cmp-long v6, v4, v2

    .line 28
    .line 29
    if-nez v6, :cond_0

    .line 30
    .line 31
    iget v1, v1, LV/Q;->c:I

    .line 32
    .line 33
    const-wide/16 v2, 0x0

    .line 34
    .line 35
    iget-object p0, p0, Ld0/a0;->a:LV/T;

    .line 36
    .line 37
    invoke-virtual {p0, v1, v0, v2, v3}, LV/T;->m(ILV/S;J)LV/S;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    iget-wide v0, p0, LV/S;->l:J

    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_0
    iget-wide v0, v1, LV/Q;->e:J

    .line 45
    .line 46
    add-long/2addr v0, v4

    .line 47
    :goto_0
    return-wide v0
.end method


# virtual methods
.method public final A(Ld0/a0;)J
    .locals 4

    .line 1
    iget-object v0, p1, Ld0/a0;->a:LV/T;

    .line 2
    .line 3
    invoke-virtual {v0}, LV/T;->p()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    iget-wide v0, p0, Ld0/D;->i0:J

    .line 10
    .line 11
    invoke-static {v0, v1}, LY/x;->L(J)J

    .line 12
    .line 13
    .line 14
    move-result-wide v0

    .line 15
    return-wide v0

    .line 16
    :cond_0
    iget-boolean v0, p1, Ld0/a0;->p:Z

    .line 17
    .line 18
    if-eqz v0, :cond_1

    .line 19
    .line 20
    invoke-virtual {p1}, Ld0/a0;->j()J

    .line 21
    .line 22
    .line 23
    move-result-wide v0

    .line 24
    goto :goto_0

    .line 25
    :cond_1
    iget-wide v0, p1, Ld0/a0;->s:J

    .line 26
    .line 27
    :goto_0
    iget-object v2, p1, Ld0/a0;->b:Ln0/A;

    .line 28
    .line 29
    invoke-virtual {v2}, Ln0/A;->b()Z

    .line 30
    .line 31
    .line 32
    move-result v2

    .line 33
    if-eqz v2, :cond_2

    .line 34
    .line 35
    return-wide v0

    .line 36
    :cond_2
    iget-object v2, p1, Ld0/a0;->a:LV/T;

    .line 37
    .line 38
    iget-object p1, p1, Ld0/a0;->b:Ln0/A;

    .line 39
    .line 40
    iget-object p1, p1, Ln0/A;->a:Ljava/lang/Object;

    .line 41
    .line 42
    iget-object v3, p0, Ld0/D;->n:LV/Q;

    .line 43
    .line 44
    invoke-virtual {v2, p1, v3}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 45
    .line 46
    .line 47
    iget-wide v2, v3, LV/Q;->e:J

    .line 48
    .line 49
    add-long/2addr v0, v2

    .line 50
    return-wide v0
.end method

.method public final B()LV/T;
    .locals 1

    .line 1
    invoke-virtual {p0}, Ld0/D;->d0()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Ld0/D;->g0:Ld0/a0;

    .line 5
    .line 6
    iget-object v0, v0, Ld0/a0;->a:LV/T;

    .line 7
    .line 8
    return-object v0
.end method

.method public final C()LV/a0;
    .locals 1

    .line 1
    invoke-virtual {p0}, Ld0/D;->d0()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Ld0/D;->g0:Ld0/a0;

    .line 5
    .line 6
    iget-object v0, v0, Ld0/a0;->i:Lq0/u;

    .line 7
    .line 8
    iget-object v0, v0, Lq0/u;->d:LV/a0;

    .line 9
    .line 10
    return-object v0
.end method

.method public final D(Ld0/a0;)I
    .locals 2

    .line 1
    iget-object v0, p1, Ld0/a0;->a:LV/T;

    .line 2
    .line 3
    invoke-virtual {v0}, LV/T;->p()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    iget p1, p0, Ld0/D;->h0:I

    .line 10
    .line 11
    return p1

    .line 12
    :cond_0
    iget-object v0, p1, Ld0/a0;->b:Ln0/A;

    .line 13
    .line 14
    iget-object v0, v0, Ln0/A;->a:Ljava/lang/Object;

    .line 15
    .line 16
    iget-object v1, p0, Ld0/D;->n:LV/Q;

    .line 17
    .line 18
    iget-object p1, p1, Ld0/a0;->a:LV/T;

    .line 19
    .line 20
    invoke-virtual {p1, v0, v1}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    iget p1, p1, LV/Q;->c:I

    .line 25
    .line 26
    return p1
.end method

.method public final E()J
    .locals 4

    .line 1
    invoke-virtual {p0}, Ld0/D;->d0()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Ld0/D;->J()Z

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    iget-object v0, p0, Ld0/D;->g0:Ld0/a0;

    .line 11
    .line 12
    iget-object v1, v0, Ld0/a0;->b:Ln0/A;

    .line 13
    .line 14
    iget-object v0, v0, Ld0/a0;->a:LV/T;

    .line 15
    .line 16
    iget-object v2, v1, Ln0/A;->a:Ljava/lang/Object;

    .line 17
    .line 18
    iget-object v3, p0, Ld0/D;->n:LV/Q;

    .line 19
    .line 20
    invoke-virtual {v0, v2, v3}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 21
    .line 22
    .line 23
    iget v0, v1, Ln0/A;->b:I

    .line 24
    .line 25
    iget v1, v1, Ln0/A;->c:I

    .line 26
    .line 27
    invoke-virtual {v3, v0, v1}, LV/Q;->a(II)J

    .line 28
    .line 29
    .line 30
    move-result-wide v0

    .line 31
    invoke-static {v0, v1}, LY/x;->W(J)J

    .line 32
    .line 33
    .line 34
    move-result-wide v0

    .line 35
    return-wide v0

    .line 36
    :cond_0
    invoke-virtual {p0}, LB0/e;->b()J

    .line 37
    .line 38
    .line 39
    move-result-wide v0

    .line 40
    return-wide v0
.end method

.method public final F()Z
    .locals 1

    .line 1
    invoke-virtual {p0}, Ld0/D;->d0()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Ld0/D;->g0:Ld0/a0;

    .line 5
    .line 6
    iget-boolean v0, v0, Ld0/a0;->l:Z

    .line 7
    .line 8
    return v0
.end method

.method public final G()I
    .locals 1

    .line 1
    invoke-virtual {p0}, Ld0/D;->d0()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Ld0/D;->g0:Ld0/a0;

    .line 5
    .line 6
    iget v0, v0, Ld0/a0;->e:I

    .line 7
    .line 8
    return v0
.end method

.method public final I()Lq0/j;
    .locals 1

    .line 1
    invoke-virtual {p0}, Ld0/D;->d0()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Ld0/D;->h:Lq0/t;

    .line 5
    .line 6
    check-cast v0, Lq0/p;

    .line 7
    .line 8
    invoke-virtual {v0}, Lq0/p;->e()Lq0/j;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    return-object v0
.end method

.method public final J()Z
    .locals 1

    .line 1
    invoke-virtual {p0}, Ld0/D;->d0()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Ld0/D;->g0:Ld0/a0;

    .line 5
    .line 6
    iget-object v0, v0, Ld0/a0;->b:Ln0/A;

    .line 7
    .line 8
    invoke-virtual {v0}, Ln0/A;->b()Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    return v0
.end method

.method public final K(Ld0/a0;LV/T;Landroid/util/Pair;)Ld0/a0;
    .locals 22

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    move-object/from16 v2, p3

    .line 6
    .line 7
    invoke-virtual/range {p2 .. p2}, LV/T;->p()Z

    .line 8
    .line 9
    .line 10
    move-result v3

    .line 11
    const/4 v4, 0x0

    .line 12
    const/4 v5, 0x1

    .line 13
    if-nez v3, :cond_1

    .line 14
    .line 15
    if-eqz v2, :cond_0

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_0
    const/4 v3, 0x0

    .line 19
    goto :goto_1

    .line 20
    :cond_1
    :goto_0
    const/4 v3, 0x1

    .line 21
    :goto_1
    invoke-static {v3}, LY/l;->d(Z)V

    .line 22
    .line 23
    .line 24
    move-object/from16 v3, p1

    .line 25
    .line 26
    iget-object v6, v3, Ld0/a0;->a:LV/T;

    .line 27
    .line 28
    invoke-virtual/range {p0 .. p1}, Ld0/D;->u(Ld0/a0;)J

    .line 29
    .line 30
    .line 31
    move-result-wide v7

    .line 32
    invoke-virtual/range {p1 .. p2}, Ld0/a0;->h(LV/T;)Ld0/a0;

    .line 33
    .line 34
    .line 35
    move-result-object v9

    .line 36
    invoke-virtual/range {p2 .. p2}, LV/T;->p()Z

    .line 37
    .line 38
    .line 39
    move-result v3

    .line 40
    if-eqz v3, :cond_2

    .line 41
    .line 42
    sget-object v1, Ld0/a0;->u:Ln0/A;

    .line 43
    .line 44
    iget-wide v2, v0, Ld0/D;->i0:J

    .line 45
    .line 46
    invoke-static {v2, v3}, LY/x;->L(J)J

    .line 47
    .line 48
    .line 49
    move-result-wide v15

    .line 50
    sget-object v19, Ln0/f0;->d:Ln0/f0;

    .line 51
    .line 52
    iget-object v2, v0, Ld0/D;->b:Lq0/u;

    .line 53
    .line 54
    sget-object v21, LG1/Y;->k:LG1/Y;

    .line 55
    .line 56
    const-wide/16 v17, 0x0

    .line 57
    .line 58
    move-object v10, v1

    .line 59
    move-wide v11, v15

    .line 60
    move-wide v13, v15

    .line 61
    move-object/from16 v20, v2

    .line 62
    .line 63
    invoke-virtual/range {v9 .. v21}, Ld0/a0;->c(Ln0/A;JJJJLn0/f0;Lq0/u;Ljava/util/List;)Ld0/a0;

    .line 64
    .line 65
    .line 66
    move-result-object v2

    .line 67
    invoke-virtual {v2, v1}, Ld0/a0;->b(Ln0/A;)Ld0/a0;

    .line 68
    .line 69
    .line 70
    move-result-object v1

    .line 71
    iget-wide v2, v1, Ld0/a0;->s:J

    .line 72
    .line 73
    iput-wide v2, v1, Ld0/a0;->q:J

    .line 74
    .line 75
    return-object v1

    .line 76
    :cond_2
    iget-object v3, v9, Ld0/a0;->b:Ln0/A;

    .line 77
    .line 78
    iget-object v3, v3, Ln0/A;->a:Ljava/lang/Object;

    .line 79
    .line 80
    iget-object v10, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 81
    .line 82
    invoke-virtual {v3, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 83
    .line 84
    .line 85
    move-result v10

    .line 86
    if-nez v10, :cond_3

    .line 87
    .line 88
    new-instance v11, Ln0/A;

    .line 89
    .line 90
    iget-object v12, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 91
    .line 92
    invoke-direct {v11, v12}, Ln0/A;-><init>(Ljava/lang/Object;)V

    .line 93
    .line 94
    .line 95
    :goto_2
    move-object v15, v11

    .line 96
    goto :goto_3

    .line 97
    :cond_3
    iget-object v11, v9, Ld0/a0;->b:Ln0/A;

    .line 98
    .line 99
    goto :goto_2

    .line 100
    :goto_3
    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 101
    .line 102
    check-cast v2, Ljava/lang/Long;

    .line 103
    .line 104
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    .line 105
    .line 106
    .line 107
    move-result-wide v13

    .line 108
    invoke-static {v7, v8}, LY/x;->L(J)J

    .line 109
    .line 110
    .line 111
    move-result-wide v7

    .line 112
    invoke-virtual {v6}, LV/T;->p()Z

    .line 113
    .line 114
    .line 115
    move-result v2

    .line 116
    if-nez v2, :cond_4

    .line 117
    .line 118
    iget-object v2, v0, Ld0/D;->n:LV/Q;

    .line 119
    .line 120
    invoke-virtual {v6, v3, v2}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 121
    .line 122
    .line 123
    move-result-object v2

    .line 124
    iget-wide v2, v2, LV/Q;->e:J

    .line 125
    .line 126
    sub-long/2addr v7, v2

    .line 127
    :cond_4
    if-eqz v10, :cond_5

    .line 128
    .line 129
    cmp-long v2, v13, v7

    .line 130
    .line 131
    if-gez v2, :cond_6

    .line 132
    .line 133
    :cond_5
    move-wide v7, v13

    .line 134
    move-object v1, v15

    .line 135
    goto/16 :goto_5

    .line 136
    .line 137
    :cond_6
    if-nez v2, :cond_9

    .line 138
    .line 139
    iget-object v2, v9, Ld0/a0;->k:Ln0/A;

    .line 140
    .line 141
    iget-object v2, v2, Ln0/A;->a:Ljava/lang/Object;

    .line 142
    .line 143
    invoke-virtual {v1, v2}, LV/T;->b(Ljava/lang/Object;)I

    .line 144
    .line 145
    .line 146
    move-result v2

    .line 147
    const/4 v3, -0x1

    .line 148
    if-eq v2, v3, :cond_7

    .line 149
    .line 150
    iget-object v3, v0, Ld0/D;->n:LV/Q;

    .line 151
    .line 152
    invoke-virtual {v1, v2, v3, v4}, LV/T;->f(ILV/Q;Z)LV/Q;

    .line 153
    .line 154
    .line 155
    move-result-object v2

    .line 156
    iget v2, v2, LV/Q;->c:I

    .line 157
    .line 158
    iget-object v3, v15, Ln0/A;->a:Ljava/lang/Object;

    .line 159
    .line 160
    iget-object v4, v0, Ld0/D;->n:LV/Q;

    .line 161
    .line 162
    invoke-virtual {v1, v3, v4}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 163
    .line 164
    .line 165
    move-result-object v3

    .line 166
    iget v3, v3, LV/Q;->c:I

    .line 167
    .line 168
    if-eq v2, v3, :cond_e

    .line 169
    .line 170
    :cond_7
    iget-object v2, v15, Ln0/A;->a:Ljava/lang/Object;

    .line 171
    .line 172
    iget-object v3, v0, Ld0/D;->n:LV/Q;

    .line 173
    .line 174
    invoke-virtual {v1, v2, v3}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 175
    .line 176
    .line 177
    invoke-virtual {v15}, Ln0/A;->b()Z

    .line 178
    .line 179
    .line 180
    move-result v1

    .line 181
    if-eqz v1, :cond_8

    .line 182
    .line 183
    iget-object v1, v0, Ld0/D;->n:LV/Q;

    .line 184
    .line 185
    iget v2, v15, Ln0/A;->b:I

    .line 186
    .line 187
    iget v3, v15, Ln0/A;->c:I

    .line 188
    .line 189
    invoke-virtual {v1, v2, v3}, LV/Q;->a(II)J

    .line 190
    .line 191
    .line 192
    move-result-wide v1

    .line 193
    goto :goto_4

    .line 194
    :cond_8
    iget-object v1, v0, Ld0/D;->n:LV/Q;

    .line 195
    .line 196
    iget-wide v1, v1, LV/Q;->d:J

    .line 197
    .line 198
    :goto_4
    iget-wide v11, v9, Ld0/a0;->s:J

    .line 199
    .line 200
    iget-wide v13, v9, Ld0/a0;->s:J

    .line 201
    .line 202
    iget-wide v3, v9, Ld0/a0;->d:J

    .line 203
    .line 204
    iget-wide v5, v9, Ld0/a0;->s:J

    .line 205
    .line 206
    sub-long v17, v1, v5

    .line 207
    .line 208
    iget-object v5, v9, Ld0/a0;->h:Ln0/f0;

    .line 209
    .line 210
    iget-object v6, v9, Ld0/a0;->i:Lq0/u;

    .line 211
    .line 212
    iget-object v7, v9, Ld0/a0;->j:Ljava/util/List;

    .line 213
    .line 214
    move-object v10, v15

    .line 215
    move-object v8, v15

    .line 216
    move-wide v15, v3

    .line 217
    move-object/from16 v19, v5

    .line 218
    .line 219
    move-object/from16 v20, v6

    .line 220
    .line 221
    move-object/from16 v21, v7

    .line 222
    .line 223
    invoke-virtual/range {v9 .. v21}, Ld0/a0;->c(Ln0/A;JJJJLn0/f0;Lq0/u;Ljava/util/List;)Ld0/a0;

    .line 224
    .line 225
    .line 226
    move-result-object v3

    .line 227
    invoke-virtual {v3, v8}, Ld0/a0;->b(Ln0/A;)Ld0/a0;

    .line 228
    .line 229
    .line 230
    move-result-object v9

    .line 231
    iput-wide v1, v9, Ld0/a0;->q:J

    .line 232
    .line 233
    goto/16 :goto_c

    .line 234
    .line 235
    :cond_9
    move-object v1, v15

    .line 236
    invoke-virtual {v1}, Ln0/A;->b()Z

    .line 237
    .line 238
    .line 239
    move-result v2

    .line 240
    xor-int/2addr v2, v5

    .line 241
    invoke-static {v2}, LY/l;->i(Z)V

    .line 242
    .line 243
    .line 244
    iget-wide v2, v9, Ld0/a0;->r:J

    .line 245
    .line 246
    sub-long v4, v13, v7

    .line 247
    .line 248
    sub-long/2addr v2, v4

    .line 249
    const-wide/16 v4, 0x0

    .line 250
    .line 251
    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    .line 252
    .line 253
    .line 254
    move-result-wide v17

    .line 255
    iget-wide v2, v9, Ld0/a0;->q:J

    .line 256
    .line 257
    iget-object v4, v9, Ld0/a0;->k:Ln0/A;

    .line 258
    .line 259
    iget-object v5, v9, Ld0/a0;->b:Ln0/A;

    .line 260
    .line 261
    invoke-virtual {v4, v5}, Ln0/A;->equals(Ljava/lang/Object;)Z

    .line 262
    .line 263
    .line 264
    move-result v4

    .line 265
    if-eqz v4, :cond_a

    .line 266
    .line 267
    add-long v2, v13, v17

    .line 268
    .line 269
    :cond_a
    iget-object v4, v9, Ld0/a0;->h:Ln0/f0;

    .line 270
    .line 271
    iget-object v5, v9, Ld0/a0;->i:Lq0/u;

    .line 272
    .line 273
    iget-object v6, v9, Ld0/a0;->j:Ljava/util/List;

    .line 274
    .line 275
    move-object v10, v1

    .line 276
    move-wide v11, v13

    .line 277
    move-wide v7, v13

    .line 278
    move-wide v15, v7

    .line 279
    move-object/from16 v19, v4

    .line 280
    .line 281
    move-object/from16 v20, v5

    .line 282
    .line 283
    move-object/from16 v21, v6

    .line 284
    .line 285
    invoke-virtual/range {v9 .. v21}, Ld0/a0;->c(Ln0/A;JJJJLn0/f0;Lq0/u;Ljava/util/List;)Ld0/a0;

    .line 286
    .line 287
    .line 288
    move-result-object v9

    .line 289
    iput-wide v2, v9, Ld0/a0;->q:J

    .line 290
    .line 291
    goto :goto_c

    .line 292
    :goto_5
    invoke-virtual {v1}, Ln0/A;->b()Z

    .line 293
    .line 294
    .line 295
    move-result v2

    .line 296
    xor-int/2addr v2, v5

    .line 297
    invoke-static {v2}, LY/l;->i(Z)V

    .line 298
    .line 299
    .line 300
    if-nez v10, :cond_b

    .line 301
    .line 302
    sget-object v2, Ln0/f0;->d:Ln0/f0;

    .line 303
    .line 304
    :goto_6
    move-object/from16 v19, v2

    .line 305
    .line 306
    goto :goto_7

    .line 307
    :cond_b
    iget-object v2, v9, Ld0/a0;->h:Ln0/f0;

    .line 308
    .line 309
    goto :goto_6

    .line 310
    :goto_7
    if-nez v10, :cond_c

    .line 311
    .line 312
    iget-object v2, v0, Ld0/D;->b:Lq0/u;

    .line 313
    .line 314
    :goto_8
    move-object/from16 v20, v2

    .line 315
    .line 316
    goto :goto_9

    .line 317
    :cond_c
    iget-object v2, v9, Ld0/a0;->i:Lq0/u;

    .line 318
    .line 319
    goto :goto_8

    .line 320
    :goto_9
    if-nez v10, :cond_d

    .line 321
    .line 322
    sget-object v2, LG1/G;->h:LG1/E;

    .line 323
    .line 324
    sget-object v2, LG1/Y;->k:LG1/Y;

    .line 325
    .line 326
    :goto_a
    move-object/from16 v21, v2

    .line 327
    .line 328
    goto :goto_b

    .line 329
    :cond_d
    iget-object v2, v9, Ld0/a0;->j:Ljava/util/List;

    .line 330
    .line 331
    goto :goto_a

    .line 332
    :goto_b
    const-wide/16 v17, 0x0

    .line 333
    .line 334
    move-object v10, v1

    .line 335
    move-wide v11, v7

    .line 336
    move-wide v13, v7

    .line 337
    move-wide v15, v7

    .line 338
    invoke-virtual/range {v9 .. v21}, Ld0/a0;->c(Ln0/A;JJJJLn0/f0;Lq0/u;Ljava/util/List;)Ld0/a0;

    .line 339
    .line 340
    .line 341
    move-result-object v2

    .line 342
    invoke-virtual {v2, v1}, Ld0/a0;->b(Ln0/A;)Ld0/a0;

    .line 343
    .line 344
    .line 345
    move-result-object v9

    .line 346
    iput-wide v7, v9, Ld0/a0;->q:J

    .line 347
    .line 348
    :cond_e
    :goto_c
    return-object v9
.end method

.method public final L(LV/T;IJ)Landroid/util/Pair;
    .locals 6

    .line 1
    invoke-virtual {p1}, LV/T;->p()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const-wide/16 v1, 0x0

    .line 6
    .line 7
    if-eqz v0, :cond_1

    .line 8
    .line 9
    iput p2, p0, Ld0/D;->h0:I

    .line 10
    .line 11
    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    cmp-long v0, p3, p1

    .line 17
    .line 18
    if-nez v0, :cond_0

    .line 19
    .line 20
    move-wide p3, v1

    .line 21
    :cond_0
    iput-wide p3, p0, Ld0/D;->i0:J

    .line 22
    .line 23
    const/4 p1, 0x0

    .line 24
    return-object p1

    .line 25
    :cond_1
    const/4 v0, -0x1

    .line 26
    if-eq p2, v0, :cond_3

    .line 27
    .line 28
    invoke-virtual {p1}, LV/T;->o()I

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    if-lt p2, v0, :cond_2

    .line 33
    .line 34
    goto :goto_1

    .line 35
    :cond_2
    :goto_0
    move v3, p2

    .line 36
    goto :goto_2

    .line 37
    :cond_3
    :goto_1
    iget-boolean p2, p0, Ld0/D;->G:Z

    .line 38
    .line 39
    invoke-virtual {p1, p2}, LV/T;->a(Z)I

    .line 40
    .line 41
    .line 42
    move-result p2

    .line 43
    iget-object p3, p0, LB0/e;->a:Ljava/lang/Object;

    .line 44
    .line 45
    check-cast p3, LV/S;

    .line 46
    .line 47
    invoke-virtual {p1, p2, p3, v1, v2}, LV/T;->m(ILV/S;J)LV/S;

    .line 48
    .line 49
    .line 50
    move-result-object p3

    .line 51
    iget-wide p3, p3, LV/S;->l:J

    .line 52
    .line 53
    invoke-static {p3, p4}, LY/x;->W(J)J

    .line 54
    .line 55
    .line 56
    move-result-wide p3

    .line 57
    goto :goto_0

    .line 58
    :goto_2
    invoke-static {p3, p4}, LY/x;->L(J)J

    .line 59
    .line 60
    .line 61
    move-result-wide v4

    .line 62
    iget-object p2, p0, LB0/e;->a:Ljava/lang/Object;

    .line 63
    .line 64
    move-object v1, p2

    .line 65
    check-cast v1, LV/S;

    .line 66
    .line 67
    iget-object v2, p0, Ld0/D;->n:LV/Q;

    .line 68
    .line 69
    move-object v0, p1

    .line 70
    invoke-virtual/range {v0 .. v5}, LV/T;->i(LV/S;LV/Q;IJ)Landroid/util/Pair;

    .line 71
    .line 72
    .line 73
    move-result-object p1

    .line 74
    return-object p1
.end method

.method public final M(II)V
    .locals 3

    .line 1
    iget-object v0, p0, Ld0/D;->W:LY/r;

    .line 2
    .line 3
    iget v1, v0, LY/r;->a:I

    .line 4
    .line 5
    if-ne p1, v1, :cond_0

    .line 6
    .line 7
    iget v0, v0, LY/r;->b:I

    .line 8
    .line 9
    if-eq p2, v0, :cond_1

    .line 10
    .line 11
    :cond_0
    new-instance v0, LY/r;

    .line 12
    .line 13
    invoke-direct {v0, p1, p2}, LY/r;-><init>(II)V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, Ld0/D;->W:LY/r;

    .line 17
    .line 18
    new-instance v0, Ld0/u;

    .line 19
    .line 20
    invoke-direct {v0, p1, p2}, Ld0/u;-><init>(II)V

    .line 21
    .line 22
    .line 23
    iget-object v1, p0, Ld0/D;->l:LY/k;

    .line 24
    .line 25
    const/16 v2, 0x18

    .line 26
    .line 27
    invoke-virtual {v1, v2, v0}, LY/k;->e(ILY/h;)V

    .line 28
    .line 29
    .line 30
    new-instance v0, LY/r;

    .line 31
    .line 32
    invoke-direct {v0, p1, p2}, LY/r;-><init>(II)V

    .line 33
    .line 34
    .line 35
    const/4 p1, 0x2

    .line 36
    const/16 p2, 0xe

    .line 37
    .line 38
    invoke-virtual {p0, p1, p2, v0}, Ld0/D;->R(IILjava/lang/Object;)V

    .line 39
    .line 40
    .line 41
    :cond_1
    return-void
.end method

.method public final N()V
    .locals 14

    .line 1
    invoke-virtual {p0}, Ld0/D;->d0()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Ld0/D;->F()Z

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    iget-object v1, p0, Ld0/D;->B:Ld0/e;

    .line 9
    .line 10
    const/4 v2, 0x2

    .line 11
    invoke-virtual {v1, v2, v0}, Ld0/e;->c(IZ)I

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    const/4 v3, -0x1

    .line 16
    const/4 v4, 0x1

    .line 17
    if-ne v1, v3, :cond_0

    .line 18
    .line 19
    const/4 v3, 0x2

    .line 20
    goto :goto_0

    .line 21
    :cond_0
    const/4 v3, 0x1

    .line 22
    :goto_0
    invoke-virtual {p0, v1, v3, v0}, Ld0/D;->a0(IIZ)V

    .line 23
    .line 24
    .line 25
    iget-object v0, p0, Ld0/D;->g0:Ld0/a0;

    .line 26
    .line 27
    iget v1, v0, Ld0/a0;->e:I

    .line 28
    .line 29
    if-eq v1, v4, :cond_1

    .line 30
    .line 31
    return-void

    .line 32
    :cond_1
    const/4 v1, 0x0

    .line 33
    invoke-virtual {v0, v1}, Ld0/a0;->e(Ld0/n;)Ld0/a0;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    iget-object v1, v0, Ld0/a0;->a:LV/T;

    .line 38
    .line 39
    invoke-virtual {v1}, LV/T;->p()Z

    .line 40
    .line 41
    .line 42
    move-result v1

    .line 43
    if-eqz v1, :cond_2

    .line 44
    .line 45
    const/4 v2, 0x4

    .line 46
    :cond_2
    invoke-virtual {v0, v2}, Ld0/a0;->g(I)Ld0/a0;

    .line 47
    .line 48
    .line 49
    move-result-object v6

    .line 50
    iget v0, p0, Ld0/D;->H:I

    .line 51
    .line 52
    add-int/2addr v0, v4

    .line 53
    iput v0, p0, Ld0/D;->H:I

    .line 54
    .line 55
    iget-object v0, p0, Ld0/D;->k:Ld0/I;

    .line 56
    .line 57
    iget-object v0, v0, Ld0/I;->o:LY/u;

    .line 58
    .line 59
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 60
    .line 61
    .line 62
    invoke-static {}, LY/u;->b()LY/t;

    .line 63
    .line 64
    .line 65
    move-result-object v1

    .line 66
    iget-object v0, v0, LY/u;->a:Landroid/os/Handler;

    .line 67
    .line 68
    const/16 v2, 0x1d

    .line 69
    .line 70
    invoke-virtual {v0, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    .line 71
    .line 72
    .line 73
    move-result-object v0

    .line 74
    iput-object v0, v1, LY/t;->a:Landroid/os/Message;

    .line 75
    .line 76
    invoke-virtual {v1}, LY/t;->b()V

    .line 77
    .line 78
    .line 79
    const/4 v9, 0x5

    .line 80
    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    .line 81
    .line 82
    .line 83
    .line 84
    .line 85
    const/4 v7, 0x1

    .line 86
    const/4 v8, 0x0

    .line 87
    const/4 v12, -0x1

    .line 88
    const/4 v13, 0x0

    .line 89
    move-object v5, p0

    .line 90
    invoke-virtual/range {v5 .. v13}, Ld0/D;->b0(Ld0/a0;IZIJIZ)V

    .line 91
    .line 92
    .line 93
    return-void
.end method

.method public final O()V
    .locals 7

    .line 1
    const/16 v0, 0xa

    .line 2
    .line 3
    const-string v1, "ExoPlayerImpl"

    .line 4
    .line 5
    new-instance v2, Ljava/lang/StringBuilder;

    .line 6
    .line 7
    const-string v3, "Release "

    .line 8
    .line 9
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    .line 13
    .line 14
    .line 15
    move-result v3

    .line 16
    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v3

    .line 20
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    const-string v3, " [AndroidXMedia3/1.5.1] ["

    .line 24
    .line 25
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    sget-object v3, LY/x;->e:Ljava/lang/String;

    .line 29
    .line 30
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    const-string v3, "] ["

    .line 34
    .line 35
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    sget-object v3, LV/A;->a:Ljava/util/HashSet;

    .line 39
    .line 40
    const-class v3, LV/A;

    .line 41
    .line 42
    monitor-enter v3

    .line 43
    :try_start_0
    sget-object v4, LV/A;->b:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 44
    .line 45
    monitor-exit v3

    .line 46
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    const-string v3, "]"

    .line 50
    .line 51
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object v2

    .line 58
    invoke-static {v1, v2}, LY/l;->r(Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    .line 60
    .line 61
    invoke-virtual {p0}, Ld0/D;->d0()V

    .line 62
    .line 63
    .line 64
    iget-object v1, p0, Ld0/D;->A:Ld0/b;

    .line 65
    .line 66
    const/4 v2, 0x0

    .line 67
    invoke-virtual {v1, v2}, Ld0/b;->d(Z)V

    .line 68
    .line 69
    .line 70
    iget-object v1, p0, Ld0/D;->C:LB2/a;

    .line 71
    .line 72
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 73
    .line 74
    .line 75
    iget-object v1, p0, Ld0/D;->D:LB2/a;

    .line 76
    .line 77
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 78
    .line 79
    .line 80
    iget-object v1, p0, Ld0/D;->B:Ld0/e;

    .line 81
    .line 82
    const/4 v3, 0x0

    .line 83
    iput-object v3, v1, Ld0/e;->c:Ld0/A;

    .line 84
    .line 85
    invoke-virtual {v1}, Ld0/e;->a()V

    .line 86
    .line 87
    .line 88
    invoke-virtual {v1, v2}, Ld0/e;->b(I)V

    .line 89
    .line 90
    .line 91
    iget-object v1, p0, Ld0/D;->k:Ld0/I;

    .line 92
    .line 93
    invoke-virtual {v1}, Ld0/I;->B()Z

    .line 94
    .line 95
    .line 96
    move-result v1

    .line 97
    if-nez v1, :cond_0

    .line 98
    .line 99
    iget-object v1, p0, Ld0/D;->l:LY/k;

    .line 100
    .line 101
    new-instance v2, LE/j;

    .line 102
    .line 103
    invoke-direct {v2, v0}, LE/j;-><init>(I)V

    .line 104
    .line 105
    .line 106
    invoke-virtual {v1, v0, v2}, LY/k;->e(ILY/h;)V

    .line 107
    .line 108
    .line 109
    :cond_0
    iget-object v0, p0, Ld0/D;->l:LY/k;

    .line 110
    .line 111
    invoke-virtual {v0}, LY/k;->d()V

    .line 112
    .line 113
    .line 114
    iget-object v0, p0, Ld0/D;->i:LY/u;

    .line 115
    .line 116
    iget-object v0, v0, LY/u;->a:Landroid/os/Handler;

    .line 117
    .line 118
    invoke-virtual {v0, v3}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 119
    .line 120
    .line 121
    iget-object v0, p0, Ld0/D;->t:Lr0/d;

    .line 122
    .line 123
    iget-object v1, p0, Ld0/D;->r:Le0/e;

    .line 124
    .line 125
    check-cast v0, Lr0/h;

    .line 126
    .line 127
    iget-object v0, v0, Lr0/h;->b:Lh/M;

    .line 128
    .line 129
    iget-object v0, v0, Lh/M;->g:Ljava/lang/Object;

    .line 130
    .line 131
    check-cast v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 132
    .line 133
    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    .line 134
    .line 135
    .line 136
    move-result-object v2

    .line 137
    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 138
    .line 139
    .line 140
    move-result v4

    .line 141
    const/4 v5, 0x1

    .line 142
    if-eqz v4, :cond_2

    .line 143
    .line 144
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 145
    .line 146
    .line 147
    move-result-object v4

    .line 148
    check-cast v4, Lr0/c;

    .line 149
    .line 150
    iget-object v6, v4, Lr0/c;->b:Le0/e;

    .line 151
    .line 152
    if-ne v6, v1, :cond_1

    .line 153
    .line 154
    iput-boolean v5, v4, Lr0/c;->c:Z

    .line 155
    .line 156
    invoke-virtual {v0, v4}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 157
    .line 158
    .line 159
    goto :goto_0

    .line 160
    :cond_2
    iget-object v0, p0, Ld0/D;->g0:Ld0/a0;

    .line 161
    .line 162
    iget-boolean v1, v0, Ld0/a0;->p:Z

    .line 163
    .line 164
    if-eqz v1, :cond_3

    .line 165
    .line 166
    invoke-virtual {v0}, Ld0/a0;->a()Ld0/a0;

    .line 167
    .line 168
    .line 169
    move-result-object v0

    .line 170
    iput-object v0, p0, Ld0/D;->g0:Ld0/a0;

    .line 171
    .line 172
    :cond_3
    iget-object v0, p0, Ld0/D;->g0:Ld0/a0;

    .line 173
    .line 174
    invoke-virtual {v0, v5}, Ld0/a0;->g(I)Ld0/a0;

    .line 175
    .line 176
    .line 177
    move-result-object v0

    .line 178
    iput-object v0, p0, Ld0/D;->g0:Ld0/a0;

    .line 179
    .line 180
    iget-object v1, v0, Ld0/a0;->b:Ln0/A;

    .line 181
    .line 182
    invoke-virtual {v0, v1}, Ld0/a0;->b(Ln0/A;)Ld0/a0;

    .line 183
    .line 184
    .line 185
    move-result-object v0

    .line 186
    iput-object v0, p0, Ld0/D;->g0:Ld0/a0;

    .line 187
    .line 188
    iget-wide v1, v0, Ld0/a0;->s:J

    .line 189
    .line 190
    iput-wide v1, v0, Ld0/a0;->q:J

    .line 191
    .line 192
    iget-object v0, p0, Ld0/D;->g0:Ld0/a0;

    .line 193
    .line 194
    const-wide/16 v1, 0x0

    .line 195
    .line 196
    iput-wide v1, v0, Ld0/a0;->r:J

    .line 197
    .line 198
    iget-object v0, p0, Ld0/D;->r:Le0/e;

    .line 199
    .line 200
    iget-object v1, v0, Le0/e;->n:LY/u;

    .line 201
    .line 202
    invoke-static {v1}, LY/l;->j(Ljava/lang/Object;)V

    .line 203
    .line 204
    .line 205
    new-instance v2, LE/x;

    .line 206
    .line 207
    const/4 v4, 0x7

    .line 208
    invoke-direct {v2, v4, v0}, LE/x;-><init>(ILjava/lang/Object;)V

    .line 209
    .line 210
    .line 211
    invoke-virtual {v1, v2}, LY/u;->c(Ljava/lang/Runnable;)Z

    .line 212
    .line 213
    .line 214
    iget-object v0, p0, Ld0/D;->h:Lq0/t;

    .line 215
    .line 216
    invoke-virtual {v0}, Lq0/t;->a()V

    .line 217
    .line 218
    .line 219
    invoke-virtual {p0}, Ld0/D;->Q()V

    .line 220
    .line 221
    .line 222
    iget-object v0, p0, Ld0/D;->Q:Landroid/view/Surface;

    .line 223
    .line 224
    if-eqz v0, :cond_4

    .line 225
    .line 226
    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 227
    .line 228
    .line 229
    iput-object v3, p0, Ld0/D;->Q:Landroid/view/Surface;

    .line 230
    .line 231
    :cond_4
    sget-object v0, LX/c;->b:LX/c;

    .line 232
    .line 233
    iput-object v0, p0, Ld0/D;->a0:LX/c;

    .line 234
    .line 235
    return-void

    .line 236
    :catchall_0
    move-exception v0

    .line 237
    :try_start_1
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 238
    throw v0
.end method

.method public final P(LV/L;)V
    .locals 7

    .line 1
    invoke-virtual {p0}, Ld0/D;->d0()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Ld0/D;->l:LY/k;

    .line 8
    .line 9
    invoke-virtual {v0}, LY/k;->f()V

    .line 10
    .line 11
    .line 12
    iget-object v1, v0, LY/k;->d:Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 13
    .line 14
    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 19
    .line 20
    .line 21
    move-result v3

    .line 22
    if-eqz v3, :cond_2

    .line 23
    .line 24
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v3

    .line 28
    check-cast v3, LY/j;

    .line 29
    .line 30
    iget-object v4, v3, LY/j;->a:Ljava/lang/Object;

    .line 31
    .line 32
    invoke-virtual {v4, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    move-result v4

    .line 36
    if-eqz v4, :cond_0

    .line 37
    .line 38
    const/4 v4, 0x1

    .line 39
    iput-boolean v4, v3, LY/j;->d:Z

    .line 40
    .line 41
    iget-boolean v4, v3, LY/j;->c:Z

    .line 42
    .line 43
    if-eqz v4, :cond_1

    .line 44
    .line 45
    const/4 v4, 0x0

    .line 46
    iput-boolean v4, v3, LY/j;->c:Z

    .line 47
    .line 48
    iget-object v4, v3, LY/j;->b:LV/l;

    .line 49
    .line 50
    invoke-virtual {v4}, LV/l;->b()LV/m;

    .line 51
    .line 52
    .line 53
    move-result-object v4

    .line 54
    iget-object v5, v3, LY/j;->a:Ljava/lang/Object;

    .line 55
    .line 56
    iget-object v6, v0, LY/k;->c:LY/i;

    .line 57
    .line 58
    invoke-interface {v6, v5, v4}, LY/i;->c(Ljava/lang/Object;LV/m;)V

    .line 59
    .line 60
    .line 61
    :cond_1
    invoke-virtual {v1, v3}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    .line 62
    .line 63
    .line 64
    goto :goto_0

    .line 65
    :cond_2
    return-void
.end method

.method public final Q()V
    .locals 4

    .line 1
    iget-object v0, p0, Ld0/D;->S:Lu0/k;

    .line 2
    .line 3
    iget-object v1, p0, Ld0/D;->y:Ld0/A;

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    iget-object v0, p0, Ld0/D;->z:Ld0/B;

    .line 9
    .line 10
    invoke-virtual {p0, v0}, Ld0/D;->t(Ld0/c0;)Ld0/d0;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    iget-boolean v3, v0, Ld0/d0;->g:Z

    .line 15
    .line 16
    xor-int/lit8 v3, v3, 0x1

    .line 17
    .line 18
    invoke-static {v3}, LY/l;->i(Z)V

    .line 19
    .line 20
    .line 21
    const/16 v3, 0x2710

    .line 22
    .line 23
    iput v3, v0, Ld0/d0;->d:I

    .line 24
    .line 25
    iget-boolean v3, v0, Ld0/d0;->g:Z

    .line 26
    .line 27
    xor-int/lit8 v3, v3, 0x1

    .line 28
    .line 29
    invoke-static {v3}, LY/l;->i(Z)V

    .line 30
    .line 31
    .line 32
    iput-object v2, v0, Ld0/d0;->e:Ljava/lang/Object;

    .line 33
    .line 34
    invoke-virtual {v0}, Ld0/d0;->c()V

    .line 35
    .line 36
    .line 37
    iget-object v0, p0, Ld0/D;->S:Lu0/k;

    .line 38
    .line 39
    iget-object v0, v0, Lu0/k;->g:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 40
    .line 41
    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 42
    .line 43
    .line 44
    iput-object v2, p0, Ld0/D;->S:Lu0/k;

    .line 45
    .line 46
    :cond_0
    iget-object v0, p0, Ld0/D;->U:Landroid/view/TextureView;

    .line 47
    .line 48
    if-eqz v0, :cond_2

    .line 49
    .line 50
    invoke-virtual {v0}, Landroid/view/TextureView;->getSurfaceTextureListener()Landroid/view/TextureView$SurfaceTextureListener;

    .line 51
    .line 52
    .line 53
    move-result-object v0

    .line 54
    if-eq v0, v1, :cond_1

    .line 55
    .line 56
    const-string v0, "ExoPlayerImpl"

    .line 57
    .line 58
    const-string v3, "SurfaceTextureListener already unset or replaced."

    .line 59
    .line 60
    invoke-static {v0, v3}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    .line 62
    .line 63
    goto :goto_0

    .line 64
    :cond_1
    iget-object v0, p0, Ld0/D;->U:Landroid/view/TextureView;

    .line 65
    .line 66
    invoke-virtual {v0, v2}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 67
    .line 68
    .line 69
    :goto_0
    iput-object v2, p0, Ld0/D;->U:Landroid/view/TextureView;

    .line 70
    .line 71
    :cond_2
    iget-object v0, p0, Ld0/D;->R:Landroid/view/SurfaceHolder;

    .line 72
    .line 73
    if-eqz v0, :cond_3

    .line 74
    .line 75
    invoke-interface {v0, v1}, Landroid/view/SurfaceHolder;->removeCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 76
    .line 77
    .line 78
    iput-object v2, p0, Ld0/D;->R:Landroid/view/SurfaceHolder;

    .line 79
    .line 80
    :cond_3
    return-void
.end method

.method public final R(IILjava/lang/Object;)V
    .locals 5

    .line 1
    iget-object v0, p0, Ld0/D;->g:[Ld0/f;

    .line 2
    .line 3
    array-length v1, v0

    .line 4
    const/4 v2, 0x0

    .line 5
    :goto_0
    if-ge v2, v1, :cond_2

    .line 6
    .line 7
    aget-object v3, v0, v2

    .line 8
    .line 9
    const/4 v4, -0x1

    .line 10
    if-eq p1, v4, :cond_0

    .line 11
    .line 12
    iget v4, v3, Ld0/f;->h:I

    .line 13
    .line 14
    if-ne v4, p1, :cond_1

    .line 15
    .line 16
    :cond_0
    invoke-virtual {p0, v3}, Ld0/D;->t(Ld0/c0;)Ld0/d0;

    .line 17
    .line 18
    .line 19
    move-result-object v3

    .line 20
    iget-boolean v4, v3, Ld0/d0;->g:Z

    .line 21
    .line 22
    xor-int/lit8 v4, v4, 0x1

    .line 23
    .line 24
    invoke-static {v4}, LY/l;->i(Z)V

    .line 25
    .line 26
    .line 27
    iput p2, v3, Ld0/d0;->d:I

    .line 28
    .line 29
    iget-boolean v4, v3, Ld0/d0;->g:Z

    .line 30
    .line 31
    xor-int/lit8 v4, v4, 0x1

    .line 32
    .line 33
    invoke-static {v4}, LY/l;->i(Z)V

    .line 34
    .line 35
    .line 36
    iput-object p3, v3, Ld0/d0;->e:Ljava/lang/Object;

    .line 37
    .line 38
    invoke-virtual {v3}, Ld0/d0;->c()V

    .line 39
    .line 40
    .line 41
    :cond_1
    add-int/lit8 v2, v2, 0x1

    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_2
    return-void
.end method

.method public final S(Ljava/util/ArrayList;IJZ)V
    .locals 20

    .line 1
    move-object/from16 v9, p0

    .line 2
    .line 3
    move/from16 v0, p2

    .line 4
    .line 5
    iget-object v1, v9, Ld0/D;->g0:Ld0/a0;

    .line 6
    .line 7
    invoke-virtual {v9, v1}, Ld0/D;->D(Ld0/a0;)I

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    invoke-virtual/range {p0 .. p0}, Ld0/D;->z()J

    .line 12
    .line 13
    .line 14
    move-result-wide v2

    .line 15
    iget v4, v9, Ld0/D;->H:I

    .line 16
    .line 17
    const/4 v5, 0x1

    .line 18
    add-int/2addr v4, v5

    .line 19
    iput v4, v9, Ld0/D;->H:I

    .line 20
    .line 21
    iget-object v4, v9, Ld0/D;->o:Ljava/util/ArrayList;

    .line 22
    .line 23
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    .line 24
    .line 25
    .line 26
    move-result v6

    .line 27
    const/4 v7, 0x0

    .line 28
    if-nez v6, :cond_4

    .line 29
    .line 30
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 31
    .line 32
    .line 33
    move-result v6

    .line 34
    add-int/lit8 v8, v6, -0x1

    .line 35
    .line 36
    :goto_0
    if-ltz v8, :cond_0

    .line 37
    .line 38
    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    add-int/lit8 v8, v8, -0x1

    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_0
    iget-object v8, v9, Ld0/D;->L:Ln0/b0;

    .line 45
    .line 46
    iget-object v10, v8, Ln0/b0;->b:[I

    .line 47
    .line 48
    array-length v11, v10

    .line 49
    sub-int/2addr v11, v6

    .line 50
    new-array v11, v11, [I

    .line 51
    .line 52
    const/4 v12, 0x0

    .line 53
    const/4 v13, 0x0

    .line 54
    :goto_1
    array-length v14, v10

    .line 55
    if-ge v12, v14, :cond_3

    .line 56
    .line 57
    aget v14, v10, v12

    .line 58
    .line 59
    if-ltz v14, :cond_1

    .line 60
    .line 61
    if-ge v14, v6, :cond_1

    .line 62
    .line 63
    add-int/lit8 v13, v13, 0x1

    .line 64
    .line 65
    goto :goto_2

    .line 66
    :cond_1
    sub-int v15, v12, v13

    .line 67
    .line 68
    if-ltz v14, :cond_2

    .line 69
    .line 70
    sub-int/2addr v14, v6

    .line 71
    :cond_2
    aput v14, v11, v15

    .line 72
    .line 73
    :goto_2
    add-int/lit8 v12, v12, 0x1

    .line 74
    .line 75
    goto :goto_1

    .line 76
    :cond_3
    new-instance v6, Ln0/b0;

    .line 77
    .line 78
    new-instance v10, Ljava/util/Random;

    .line 79
    .line 80
    iget-object v8, v8, Ln0/b0;->a:Ljava/util/Random;

    .line 81
    .line 82
    invoke-virtual {v8}, Ljava/util/Random;->nextLong()J

    .line 83
    .line 84
    .line 85
    move-result-wide v12

    .line 86
    invoke-direct {v10, v12, v13}, Ljava/util/Random;-><init>(J)V

    .line 87
    .line 88
    .line 89
    invoke-direct {v6, v11, v10}, Ln0/b0;-><init>([ILjava/util/Random;)V

    .line 90
    .line 91
    .line 92
    iput-object v6, v9, Ld0/D;->L:Ln0/b0;

    .line 93
    .line 94
    :cond_4
    new-instance v15, Ljava/util/ArrayList;

    .line 95
    .line 96
    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 97
    .line 98
    .line 99
    const/4 v6, 0x0

    .line 100
    :goto_3
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->size()I

    .line 101
    .line 102
    .line 103
    move-result v8

    .line 104
    if-ge v6, v8, :cond_5

    .line 105
    .line 106
    new-instance v8, Ld0/Y;

    .line 107
    .line 108
    move-object/from16 v10, p1

    .line 109
    .line 110
    invoke-virtual {v10, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 111
    .line 112
    .line 113
    move-result-object v11

    .line 114
    check-cast v11, Ln0/a;

    .line 115
    .line 116
    iget-boolean v12, v9, Ld0/D;->p:Z

    .line 117
    .line 118
    invoke-direct {v8, v11, v12}, Ld0/Y;-><init>(Ln0/a;Z)V

    .line 119
    .line 120
    .line 121
    invoke-virtual {v15, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 122
    .line 123
    .line 124
    new-instance v11, Ld0/C;

    .line 125
    .line 126
    iget-object v12, v8, Ld0/Y;->b:Ljava/lang/Object;

    .line 127
    .line 128
    iget-object v8, v8, Ld0/Y;->a:Ln0/v;

    .line 129
    .line 130
    invoke-direct {v11, v12, v8}, Ld0/C;-><init>(Ljava/lang/Object;Ln0/v;)V

    .line 131
    .line 132
    .line 133
    invoke-virtual {v4, v6, v11}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 134
    .line 135
    .line 136
    add-int/lit8 v6, v6, 0x1

    .line 137
    .line 138
    goto :goto_3

    .line 139
    :cond_5
    iget-object v6, v9, Ld0/D;->L:Ln0/b0;

    .line 140
    .line 141
    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    .line 142
    .line 143
    .line 144
    move-result v8

    .line 145
    invoke-virtual {v6, v8}, Ln0/b0;->a(I)Ln0/b0;

    .line 146
    .line 147
    .line 148
    move-result-object v6

    .line 149
    iput-object v6, v9, Ld0/D;->L:Ln0/b0;

    .line 150
    .line 151
    new-instance v6, Ld0/f0;

    .line 152
    .line 153
    iget-object v8, v9, Ld0/D;->L:Ln0/b0;

    .line 154
    .line 155
    invoke-direct {v6, v4, v8}, Ld0/f0;-><init>(Ljava/util/ArrayList;Ln0/b0;)V

    .line 156
    .line 157
    .line 158
    invoke-virtual {v6}, LV/T;->p()Z

    .line 159
    .line 160
    .line 161
    move-result v4

    .line 162
    iget v8, v6, Ld0/f0;->d:I

    .line 163
    .line 164
    if-nez v4, :cond_7

    .line 165
    .line 166
    if-ge v0, v8, :cond_6

    .line 167
    .line 168
    goto :goto_4

    .line 169
    :cond_6
    new-instance v0, LV/p;

    .line 170
    .line 171
    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    .line 172
    .line 173
    .line 174
    throw v0

    .line 175
    :cond_7
    :goto_4
    const/4 v4, -0x1

    .line 176
    if-eqz p5, :cond_8

    .line 177
    .line 178
    iget-boolean v0, v9, Ld0/D;->G:Z

    .line 179
    .line 180
    invoke-virtual {v6, v0}, Ld0/f0;->a(Z)I

    .line 181
    .line 182
    .line 183
    move-result v0

    .line 184
    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    .line 185
    .line 186
    .line 187
    .line 188
    .line 189
    goto :goto_5

    .line 190
    :cond_8
    if-ne v0, v4, :cond_9

    .line 191
    .line 192
    move v0, v1

    .line 193
    move-wide v1, v2

    .line 194
    goto :goto_5

    .line 195
    :cond_9
    move-wide/from16 v1, p3

    .line 196
    .line 197
    :goto_5
    iget-object v3, v9, Ld0/D;->g0:Ld0/a0;

    .line 198
    .line 199
    invoke-virtual {v9, v6, v0, v1, v2}, Ld0/D;->L(LV/T;IJ)Landroid/util/Pair;

    .line 200
    .line 201
    .line 202
    move-result-object v10

    .line 203
    invoke-virtual {v9, v3, v6, v10}, Ld0/D;->K(Ld0/a0;LV/T;Landroid/util/Pair;)Ld0/a0;

    .line 204
    .line 205
    .line 206
    move-result-object v3

    .line 207
    iget v10, v3, Ld0/a0;->e:I

    .line 208
    .line 209
    if-eq v0, v4, :cond_c

    .line 210
    .line 211
    if-eq v10, v5, :cond_c

    .line 212
    .line 213
    invoke-virtual {v6}, LV/T;->p()Z

    .line 214
    .line 215
    .line 216
    move-result v4

    .line 217
    if-nez v4, :cond_b

    .line 218
    .line 219
    if-lt v0, v8, :cond_a

    .line 220
    .line 221
    goto :goto_6

    .line 222
    :cond_a
    const/4 v10, 0x2

    .line 223
    goto :goto_7

    .line 224
    :cond_b
    :goto_6
    const/4 v10, 0x4

    .line 225
    :cond_c
    :goto_7
    invoke-virtual {v3, v10}, Ld0/a0;->g(I)Ld0/a0;

    .line 226
    .line 227
    .line 228
    move-result-object v3

    .line 229
    invoke-static {v1, v2}, LY/x;->L(J)J

    .line 230
    .line 231
    .line 232
    move-result-wide v18

    .line 233
    iget-object v1, v9, Ld0/D;->L:Ln0/b0;

    .line 234
    .line 235
    iget-object v2, v9, Ld0/D;->k:Ld0/I;

    .line 236
    .line 237
    iget-object v2, v2, Ld0/I;->o:LY/u;

    .line 238
    .line 239
    new-instance v4, Ld0/F;

    .line 240
    .line 241
    move-object v14, v4

    .line 242
    move-object/from16 v16, v1

    .line 243
    .line 244
    move/from16 v17, v0

    .line 245
    .line 246
    invoke-direct/range {v14 .. v19}, Ld0/F;-><init>(Ljava/util/ArrayList;Ln0/b0;IJ)V

    .line 247
    .line 248
    .line 249
    const/16 v0, 0x11

    .line 250
    .line 251
    invoke-virtual {v2, v0, v4}, LY/u;->a(ILjava/lang/Object;)LY/t;

    .line 252
    .line 253
    .line 254
    move-result-object v0

    .line 255
    invoke-virtual {v0}, LY/t;->b()V

    .line 256
    .line 257
    .line 258
    iget-object v0, v9, Ld0/D;->g0:Ld0/a0;

    .line 259
    .line 260
    iget-object v0, v0, Ld0/a0;->b:Ln0/A;

    .line 261
    .line 262
    iget-object v0, v0, Ln0/A;->a:Ljava/lang/Object;

    .line 263
    .line 264
    iget-object v1, v3, Ld0/a0;->b:Ln0/A;

    .line 265
    .line 266
    iget-object v1, v1, Ln0/A;->a:Ljava/lang/Object;

    .line 267
    .line 268
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 269
    .line 270
    .line 271
    move-result v0

    .line 272
    if-nez v0, :cond_d

    .line 273
    .line 274
    iget-object v0, v9, Ld0/D;->g0:Ld0/a0;

    .line 275
    .line 276
    iget-object v0, v0, Ld0/a0;->a:LV/T;

    .line 277
    .line 278
    invoke-virtual {v0}, LV/T;->p()Z

    .line 279
    .line 280
    .line 281
    move-result v0

    .line 282
    if-nez v0, :cond_d

    .line 283
    .line 284
    goto :goto_8

    .line 285
    :cond_d
    const/4 v5, 0x0

    .line 286
    :goto_8
    invoke-virtual {v9, v3}, Ld0/D;->A(Ld0/a0;)J

    .line 287
    .line 288
    .line 289
    move-result-wide v6

    .line 290
    const/4 v2, 0x0

    .line 291
    const/4 v4, 0x4

    .line 292
    const/4 v8, -0x1

    .line 293
    const/4 v10, 0x0

    .line 294
    move-object/from16 v0, p0

    .line 295
    .line 296
    move-object v1, v3

    .line 297
    move v3, v5

    .line 298
    move-wide v5, v6

    .line 299
    move v7, v8

    .line 300
    move v8, v10

    .line 301
    invoke-virtual/range {v0 .. v8}, Ld0/D;->b0(Ld0/a0;IZIJIZ)V

    .line 302
    .line 303
    .line 304
    return-void
.end method

.method public final T(Landroid/view/SurfaceHolder;)V
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Ld0/D;->T:Z

    .line 3
    .line 4
    iput-object p1, p0, Ld0/D;->R:Landroid/view/SurfaceHolder;

    .line 5
    .line 6
    iget-object v1, p0, Ld0/D;->y:Ld0/A;

    .line 7
    .line 8
    invoke-interface {p1, v1}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 9
    .line 10
    .line 11
    iget-object p1, p0, Ld0/D;->R:Landroid/view/SurfaceHolder;

    .line 12
    .line 13
    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    if-eqz p1, :cond_0

    .line 18
    .line 19
    invoke-virtual {p1}, Landroid/view/Surface;->isValid()Z

    .line 20
    .line 21
    .line 22
    move-result p1

    .line 23
    if-eqz p1, :cond_0

    .line 24
    .line 25
    iget-object p1, p0, Ld0/D;->R:Landroid/view/SurfaceHolder;

    .line 26
    .line 27
    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurfaceFrame()Landroid/graphics/Rect;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    .line 32
    .line 33
    .line 34
    move-result v0

    .line 35
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    .line 36
    .line 37
    .line 38
    move-result p1

    .line 39
    invoke-virtual {p0, v0, p1}, Ld0/D;->M(II)V

    .line 40
    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_0
    invoke-virtual {p0, v0, v0}, Ld0/D;->M(II)V

    .line 44
    .line 45
    .line 46
    :goto_0
    return-void
.end method

.method public final U(Z)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Ld0/D;->d0()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Ld0/D;->B:Ld0/e;

    .line 5
    .line 6
    invoke-virtual {p0}, Ld0/D;->G()I

    .line 7
    .line 8
    .line 9
    move-result v1

    .line 10
    invoke-virtual {v0, v1, p1}, Ld0/e;->c(IZ)I

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    const/4 v1, -0x1

    .line 15
    if-ne v0, v1, :cond_0

    .line 16
    .line 17
    const/4 v1, 0x2

    .line 18
    goto :goto_0

    .line 19
    :cond_0
    const/4 v1, 0x1

    .line 20
    :goto_0
    invoke-virtual {p0, v0, v1, p1}, Ld0/D;->a0(IIZ)V

    .line 21
    .line 22
    .line 23
    return-void
.end method

.method public final V(I)V
    .locals 4

    .line 1
    invoke-virtual {p0}, Ld0/D;->d0()V

    .line 2
    .line 3
    .line 4
    iget v0, p0, Ld0/D;->F:I

    .line 5
    .line 6
    if-eq v0, p1, :cond_0

    .line 7
    .line 8
    iput p1, p0, Ld0/D;->F:I

    .line 9
    .line 10
    iget-object v0, p0, Ld0/D;->k:Ld0/I;

    .line 11
    .line 12
    iget-object v0, v0, Ld0/I;->o:LY/u;

    .line 13
    .line 14
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 15
    .line 16
    .line 17
    invoke-static {}, LY/u;->b()LY/t;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    iget-object v0, v0, LY/u;->a:Landroid/os/Handler;

    .line 22
    .line 23
    const/16 v2, 0xb

    .line 24
    .line 25
    const/4 v3, 0x0

    .line 26
    invoke-virtual {v0, v2, p1, v3}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    iput-object v0, v1, LY/t;->a:Landroid/os/Message;

    .line 31
    .line 32
    invoke-virtual {v1}, LY/t;->b()V

    .line 33
    .line 34
    .line 35
    new-instance v0, Ld0/v;

    .line 36
    .line 37
    invoke-direct {v0, p1}, Ld0/v;-><init>(I)V

    .line 38
    .line 39
    .line 40
    const/16 p1, 0x8

    .line 41
    .line 42
    iget-object v1, p0, Ld0/D;->l:LY/k;

    .line 43
    .line 44
    invoke-virtual {v1, p1, v0}, LY/k;->c(ILY/h;)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {p0}, Ld0/D;->Z()V

    .line 48
    .line 49
    .line 50
    invoke-virtual {v1}, LY/k;->b()V

    .line 51
    .line 52
    .line 53
    :cond_0
    return-void
.end method

.method public final W(LV/Y;)V
    .locals 3

    .line 1
    invoke-virtual {p0}, Ld0/D;->d0()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Ld0/D;->h:Lq0/t;

    .line 5
    .line 6
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    .line 8
    .line 9
    check-cast v0, Lq0/p;

    .line 10
    .line 11
    invoke-virtual {v0}, Lq0/p;->e()Lq0/j;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    invoke-virtual {p1, v1}, LV/Y;->equals(Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    if-eqz v1, :cond_0

    .line 20
    .line 21
    return-void

    .line 22
    :cond_0
    instance-of v1, p1, Lq0/j;

    .line 23
    .line 24
    if-eqz v1, :cond_1

    .line 25
    .line 26
    move-object v1, p1

    .line 27
    check-cast v1, Lq0/j;

    .line 28
    .line 29
    invoke-virtual {v0, v1}, Lq0/p;->j(Lq0/j;)V

    .line 30
    .line 31
    .line 32
    :cond_1
    new-instance v1, Lq0/i;

    .line 33
    .line 34
    invoke-virtual {v0}, Lq0/p;->e()Lq0/j;

    .line 35
    .line 36
    .line 37
    move-result-object v2

    .line 38
    invoke-direct {v1, v2}, Lq0/i;-><init>(Lq0/j;)V

    .line 39
    .line 40
    .line 41
    invoke-virtual {v1, p1}, LV/X;->b(LV/Y;)V

    .line 42
    .line 43
    .line 44
    new-instance v2, Lq0/j;

    .line 45
    .line 46
    invoke-direct {v2, v1}, Lq0/j;-><init>(Lq0/i;)V

    .line 47
    .line 48
    .line 49
    invoke-virtual {v0, v2}, Lq0/p;->j(Lq0/j;)V

    .line 50
    .line 51
    .line 52
    new-instance v0, LA0/a;

    .line 53
    .line 54
    const/4 v1, 0x7

    .line 55
    invoke-direct {v0, v1, p1}, LA0/a;-><init>(ILjava/lang/Object;)V

    .line 56
    .line 57
    .line 58
    iget-object p1, p0, Ld0/D;->l:LY/k;

    .line 59
    .line 60
    const/16 v1, 0x13

    .line 61
    .line 62
    invoke-virtual {p1, v1, v0}, LY/k;->e(ILY/h;)V

    .line 63
    .line 64
    .line 65
    return-void
.end method

.method public final X(Ljava/lang/Object;)V
    .locals 9

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Ld0/D;->g:[Ld0/f;

    .line 7
    .line 8
    array-length v2, v1

    .line 9
    const/4 v3, 0x0

    .line 10
    const/4 v4, 0x0

    .line 11
    :goto_0
    const/4 v5, 0x2

    .line 12
    const/4 v6, 0x1

    .line 13
    if-ge v4, v2, :cond_1

    .line 14
    .line 15
    aget-object v7, v1, v4

    .line 16
    .line 17
    iget v8, v7, Ld0/f;->h:I

    .line 18
    .line 19
    if-ne v8, v5, :cond_0

    .line 20
    .line 21
    invoke-virtual {p0, v7}, Ld0/D;->t(Ld0/c0;)Ld0/d0;

    .line 22
    .line 23
    .line 24
    move-result-object v5

    .line 25
    iget-boolean v7, v5, Ld0/d0;->g:Z

    .line 26
    .line 27
    xor-int/2addr v7, v6

    .line 28
    invoke-static {v7}, LY/l;->i(Z)V

    .line 29
    .line 30
    .line 31
    iput v6, v5, Ld0/d0;->d:I

    .line 32
    .line 33
    iget-boolean v7, v5, Ld0/d0;->g:Z

    .line 34
    .line 35
    xor-int/2addr v6, v7

    .line 36
    invoke-static {v6}, LY/l;->i(Z)V

    .line 37
    .line 38
    .line 39
    iput-object p1, v5, Ld0/d0;->e:Ljava/lang/Object;

    .line 40
    .line 41
    invoke-virtual {v5}, Ld0/d0;->c()V

    .line 42
    .line 43
    .line 44
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 45
    .line 46
    .line 47
    :cond_0
    add-int/lit8 v4, v4, 0x1

    .line 48
    .line 49
    goto :goto_0

    .line 50
    :cond_1
    iget-object v1, p0, Ld0/D;->P:Ljava/lang/Object;

    .line 51
    .line 52
    if-eqz v1, :cond_3

    .line 53
    .line 54
    if-eq v1, p1, :cond_3

    .line 55
    .line 56
    :try_start_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 57
    .line 58
    .line 59
    move-result-object v0

    .line 60
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 61
    .line 62
    .line 63
    move-result v1

    .line 64
    if-eqz v1, :cond_2

    .line 65
    .line 66
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object v1

    .line 70
    check-cast v1, Ld0/d0;

    .line 71
    .line 72
    iget-wide v7, p0, Ld0/D;->E:J

    .line 73
    .line 74
    invoke-virtual {v1, v7, v8}, Ld0/d0;->a(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_0 .. :try_end_0} :catch_0

    .line 75
    .line 76
    .line 77
    goto :goto_1

    .line 78
    :catch_0
    nop

    .line 79
    const/4 v3, 0x1

    .line 80
    goto :goto_2

    .line 81
    :catch_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 82
    .line 83
    .line 84
    move-result-object v0

    .line 85
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 86
    .line 87
    .line 88
    :cond_2
    :goto_2
    iget-object v0, p0, Ld0/D;->P:Ljava/lang/Object;

    .line 89
    .line 90
    iget-object v1, p0, Ld0/D;->Q:Landroid/view/Surface;

    .line 91
    .line 92
    if-ne v0, v1, :cond_3

    .line 93
    .line 94
    invoke-virtual {v1}, Landroid/view/Surface;->release()V

    .line 95
    .line 96
    .line 97
    const/4 v0, 0x0

    .line 98
    iput-object v0, p0, Ld0/D;->Q:Landroid/view/Surface;

    .line 99
    .line 100
    :cond_3
    iput-object p1, p0, Ld0/D;->P:Ljava/lang/Object;

    .line 101
    .line 102
    if-eqz v3, :cond_4

    .line 103
    .line 104
    new-instance p1, LM1/d;

    .line 105
    .line 106
    const-string v0, "Detaching surface timed out."

    .line 107
    .line 108
    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 109
    .line 110
    .line 111
    new-instance v0, Ld0/n;

    .line 112
    .line 113
    const/16 v1, 0x3eb

    .line 114
    .line 115
    invoke-direct {v0, v5, p1, v1}, Ld0/n;-><init>(ILjava/lang/Exception;I)V

    .line 116
    .line 117
    .line 118
    invoke-virtual {p0, v0}, Ld0/D;->Y(Ld0/n;)V

    .line 119
    .line 120
    .line 121
    :cond_4
    return-void
.end method

.method public final Y(Ld0/n;)V
    .locals 11

    .line 1
    iget-object v0, p0, Ld0/D;->g0:Ld0/a0;

    .line 2
    .line 3
    iget-object v1, v0, Ld0/a0;->b:Ln0/A;

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Ld0/a0;->b(Ln0/A;)Ld0/a0;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    iget-wide v1, v0, Ld0/a0;->s:J

    .line 10
    .line 11
    iput-wide v1, v0, Ld0/a0;->q:J

    .line 12
    .line 13
    const-wide/16 v1, 0x0

    .line 14
    .line 15
    iput-wide v1, v0, Ld0/a0;->r:J

    .line 16
    .line 17
    const/4 v1, 0x1

    .line 18
    invoke-virtual {v0, v1}, Ld0/a0;->g(I)Ld0/a0;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    if-eqz p1, :cond_0

    .line 23
    .line 24
    invoke-virtual {v0, p1}, Ld0/a0;->e(Ld0/n;)Ld0/a0;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    :cond_0
    move-object v3, v0

    .line 29
    iget p1, p0, Ld0/D;->H:I

    .line 30
    .line 31
    add-int/2addr p1, v1

    .line 32
    iput p1, p0, Ld0/D;->H:I

    .line 33
    .line 34
    iget-object p1, p0, Ld0/D;->k:Ld0/I;

    .line 35
    .line 36
    iget-object p1, p1, Ld0/I;->o:LY/u;

    .line 37
    .line 38
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 39
    .line 40
    .line 41
    invoke-static {}, LY/u;->b()LY/t;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    iget-object p1, p1, LY/u;->a:Landroid/os/Handler;

    .line 46
    .line 47
    const/4 v1, 0x6

    .line 48
    invoke-virtual {p1, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    iput-object p1, v0, LY/t;->a:Landroid/os/Message;

    .line 53
    .line 54
    invoke-virtual {v0}, LY/t;->b()V

    .line 55
    .line 56
    .line 57
    const/4 v6, 0x5

    .line 58
    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    .line 59
    .line 60
    .line 61
    .line 62
    .line 63
    const/4 v4, 0x0

    .line 64
    const/4 v5, 0x0

    .line 65
    const/4 v9, -0x1

    .line 66
    const/4 v10, 0x0

    .line 67
    move-object v2, p0

    .line 68
    invoke-virtual/range {v2 .. v10}, Ld0/D;->b0(Ld0/a0;IZIJIZ)V

    .line 69
    .line 70
    .line 71
    return-void
.end method

.method public final Z()V
    .locals 15

    .line 1
    const/4 v0, 0x1

    .line 2
    iget-object v1, p0, Ld0/D;->N:LV/J;

    .line 3
    .line 4
    sget v2, LY/x;->a:I

    .line 5
    .line 6
    iget-object v2, p0, Ld0/D;->f:LV/N;

    .line 7
    .line 8
    check-cast v2, Ld0/D;

    .line 9
    .line 10
    invoke-virtual {v2}, Ld0/D;->J()Z

    .line 11
    .line 12
    .line 13
    move-result v3

    .line 14
    invoke-virtual {v2}, LB0/e;->h()Z

    .line 15
    .line 16
    .line 17
    move-result v4

    .line 18
    invoke-virtual {v2}, Ld0/D;->B()LV/T;

    .line 19
    .line 20
    .line 21
    move-result-object v5

    .line 22
    invoke-virtual {v5}, LV/T;->p()Z

    .line 23
    .line 24
    .line 25
    move-result v6

    .line 26
    const/4 v7, -0x1

    .line 27
    const/4 v8, 0x0

    .line 28
    if-eqz v6, :cond_0

    .line 29
    .line 30
    const/4 v5, -0x1

    .line 31
    goto :goto_0

    .line 32
    :cond_0
    invoke-virtual {v2}, Ld0/D;->x()I

    .line 33
    .line 34
    .line 35
    move-result v6

    .line 36
    invoke-virtual {v2}, Ld0/D;->d0()V

    .line 37
    .line 38
    .line 39
    iget v9, v2, Ld0/D;->F:I

    .line 40
    .line 41
    if-ne v9, v0, :cond_1

    .line 42
    .line 43
    const/4 v9, 0x0

    .line 44
    :cond_1
    invoke-virtual {v2}, Ld0/D;->d0()V

    .line 45
    .line 46
    .line 47
    iget-boolean v10, v2, Ld0/D;->G:Z

    .line 48
    .line 49
    invoke-virtual {v5, v6, v9, v10}, LV/T;->k(IIZ)I

    .line 50
    .line 51
    .line 52
    move-result v5

    .line 53
    :goto_0
    if-eq v5, v7, :cond_2

    .line 54
    .line 55
    const/4 v5, 0x1

    .line 56
    goto :goto_1

    .line 57
    :cond_2
    const/4 v5, 0x0

    .line 58
    :goto_1
    invoke-virtual {v2}, Ld0/D;->B()LV/T;

    .line 59
    .line 60
    .line 61
    move-result-object v6

    .line 62
    invoke-virtual {v6}, LV/T;->p()Z

    .line 63
    .line 64
    .line 65
    move-result v9

    .line 66
    if-eqz v9, :cond_3

    .line 67
    .line 68
    const/4 v6, -0x1

    .line 69
    goto :goto_2

    .line 70
    :cond_3
    invoke-virtual {v2}, Ld0/D;->x()I

    .line 71
    .line 72
    .line 73
    move-result v9

    .line 74
    invoke-virtual {v2}, Ld0/D;->d0()V

    .line 75
    .line 76
    .line 77
    iget v10, v2, Ld0/D;->F:I

    .line 78
    .line 79
    if-ne v10, v0, :cond_4

    .line 80
    .line 81
    const/4 v10, 0x0

    .line 82
    :cond_4
    invoke-virtual {v2}, Ld0/D;->d0()V

    .line 83
    .line 84
    .line 85
    iget-boolean v11, v2, Ld0/D;->G:Z

    .line 86
    .line 87
    invoke-virtual {v6, v9, v10, v11}, LV/T;->e(IIZ)I

    .line 88
    .line 89
    .line 90
    move-result v6

    .line 91
    :goto_2
    if-eq v6, v7, :cond_5

    .line 92
    .line 93
    const/4 v6, 0x1

    .line 94
    goto :goto_3

    .line 95
    :cond_5
    const/4 v6, 0x0

    .line 96
    :goto_3
    invoke-virtual {v2}, LB0/e;->g()Z

    .line 97
    .line 98
    .line 99
    move-result v7

    .line 100
    invoke-virtual {v2}, LB0/e;->f()Z

    .line 101
    .line 102
    .line 103
    move-result v9

    .line 104
    invoke-virtual {v2}, Ld0/D;->B()LV/T;

    .line 105
    .line 106
    .line 107
    move-result-object v2

    .line 108
    invoke-virtual {v2}, LV/T;->p()Z

    .line 109
    .line 110
    .line 111
    move-result v2

    .line 112
    new-instance v10, LE/d;

    .line 113
    .line 114
    const/16 v11, 0x12

    .line 115
    .line 116
    invoke-direct {v10, v11}, LE/d;-><init>(I)V

    .line 117
    .line 118
    .line 119
    iget-object v11, p0, Ld0/D;->c:LV/J;

    .line 120
    .line 121
    iget-object v11, v11, LV/J;->a:LV/m;

    .line 122
    .line 123
    iget-object v12, v10, LE/d;->h:Ljava/lang/Object;

    .line 124
    .line 125
    check-cast v12, LV/l;

    .line 126
    .line 127
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 128
    .line 129
    .line 130
    const/4 v13, 0x0

    .line 131
    :goto_4
    iget-object v14, v11, LV/m;->a:Landroid/util/SparseBooleanArray;

    .line 132
    .line 133
    invoke-virtual {v14}, Landroid/util/SparseBooleanArray;->size()I

    .line 134
    .line 135
    .line 136
    move-result v14

    .line 137
    if-ge v13, v14, :cond_6

    .line 138
    .line 139
    invoke-virtual {v11, v13}, LV/m;->a(I)I

    .line 140
    .line 141
    .line 142
    move-result v14

    .line 143
    invoke-virtual {v12, v14}, LV/l;->a(I)V

    .line 144
    .line 145
    .line 146
    add-int/2addr v13, v0

    .line 147
    goto :goto_4

    .line 148
    :cond_6
    xor-int/lit8 v11, v3, 0x1

    .line 149
    .line 150
    const/4 v13, 0x4

    .line 151
    invoke-virtual {v10, v13, v11}, LE/d;->s(IZ)V

    .line 152
    .line 153
    .line 154
    if-eqz v4, :cond_7

    .line 155
    .line 156
    if-nez v3, :cond_7

    .line 157
    .line 158
    const/4 v13, 0x1

    .line 159
    goto :goto_5

    .line 160
    :cond_7
    const/4 v13, 0x0

    .line 161
    :goto_5
    const/4 v14, 0x5

    .line 162
    invoke-virtual {v10, v14, v13}, LE/d;->s(IZ)V

    .line 163
    .line 164
    .line 165
    if-eqz v5, :cond_8

    .line 166
    .line 167
    if-nez v3, :cond_8

    .line 168
    .line 169
    const/4 v13, 0x1

    .line 170
    goto :goto_6

    .line 171
    :cond_8
    const/4 v13, 0x0

    .line 172
    :goto_6
    const/4 v14, 0x6

    .line 173
    invoke-virtual {v10, v14, v13}, LE/d;->s(IZ)V

    .line 174
    .line 175
    .line 176
    if-nez v2, :cond_a

    .line 177
    .line 178
    if-nez v5, :cond_9

    .line 179
    .line 180
    if-eqz v7, :cond_9

    .line 181
    .line 182
    if-eqz v4, :cond_a

    .line 183
    .line 184
    :cond_9
    if-nez v3, :cond_a

    .line 185
    .line 186
    const/4 v5, 0x1

    .line 187
    goto :goto_7

    .line 188
    :cond_a
    const/4 v5, 0x0

    .line 189
    :goto_7
    const/4 v13, 0x7

    .line 190
    invoke-virtual {v10, v13, v5}, LE/d;->s(IZ)V

    .line 191
    .line 192
    .line 193
    if-eqz v6, :cond_b

    .line 194
    .line 195
    if-nez v3, :cond_b

    .line 196
    .line 197
    const/4 v5, 0x1

    .line 198
    goto :goto_8

    .line 199
    :cond_b
    const/4 v5, 0x0

    .line 200
    :goto_8
    const/16 v13, 0x8

    .line 201
    .line 202
    invoke-virtual {v10, v13, v5}, LE/d;->s(IZ)V

    .line 203
    .line 204
    .line 205
    if-nez v2, :cond_d

    .line 206
    .line 207
    if-nez v6, :cond_c

    .line 208
    .line 209
    if-eqz v7, :cond_d

    .line 210
    .line 211
    if-eqz v9, :cond_d

    .line 212
    .line 213
    :cond_c
    if-nez v3, :cond_d

    .line 214
    .line 215
    const/4 v2, 0x1

    .line 216
    goto :goto_9

    .line 217
    :cond_d
    const/4 v2, 0x0

    .line 218
    :goto_9
    const/16 v5, 0x9

    .line 219
    .line 220
    invoke-virtual {v10, v5, v2}, LE/d;->s(IZ)V

    .line 221
    .line 222
    .line 223
    const/16 v2, 0xa

    .line 224
    .line 225
    invoke-virtual {v10, v2, v11}, LE/d;->s(IZ)V

    .line 226
    .line 227
    .line 228
    if-eqz v4, :cond_e

    .line 229
    .line 230
    if-nez v3, :cond_e

    .line 231
    .line 232
    const/4 v2, 0x1

    .line 233
    goto :goto_a

    .line 234
    :cond_e
    const/4 v2, 0x0

    .line 235
    :goto_a
    const/16 v5, 0xb

    .line 236
    .line 237
    invoke-virtual {v10, v5, v2}, LE/d;->s(IZ)V

    .line 238
    .line 239
    .line 240
    if-eqz v4, :cond_f

    .line 241
    .line 242
    if-nez v3, :cond_f

    .line 243
    .line 244
    goto :goto_b

    .line 245
    :cond_f
    const/4 v0, 0x0

    .line 246
    :goto_b
    const/16 v2, 0xc

    .line 247
    .line 248
    invoke-virtual {v10, v2, v0}, LE/d;->s(IZ)V

    .line 249
    .line 250
    .line 251
    new-instance v0, LV/J;

    .line 252
    .line 253
    invoke-virtual {v12}, LV/l;->b()LV/m;

    .line 254
    .line 255
    .line 256
    move-result-object v2

    .line 257
    invoke-direct {v0, v2}, LV/J;-><init>(LV/m;)V

    .line 258
    .line 259
    .line 260
    iput-object v0, p0, Ld0/D;->N:LV/J;

    .line 261
    .line 262
    invoke-virtual {v0, v1}, LV/J;->equals(Ljava/lang/Object;)Z

    .line 263
    .line 264
    .line 265
    move-result v0

    .line 266
    if-nez v0, :cond_10

    .line 267
    .line 268
    new-instance v0, Ld0/w;

    .line 269
    .line 270
    invoke-direct {v0, p0}, Ld0/w;-><init>(Ld0/D;)V

    .line 271
    .line 272
    .line 273
    iget-object v1, p0, Ld0/D;->l:LY/k;

    .line 274
    .line 275
    const/16 v2, 0xd

    .line 276
    .line 277
    invoke-virtual {v1, v2, v0}, LY/k;->c(ILY/h;)V

    .line 278
    .line 279
    .line 280
    :cond_10
    return-void
.end method

.method public final a0(IIZ)V
    .locals 11

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x1

    .line 3
    if-eqz p3, :cond_0

    .line 4
    .line 5
    const/4 p3, -0x1

    .line 6
    if-eq p1, p3, :cond_0

    .line 7
    .line 8
    const/4 p3, 0x1

    .line 9
    goto :goto_0

    .line 10
    :cond_0
    const/4 p3, 0x0

    .line 11
    :goto_0
    if-nez p1, :cond_1

    .line 12
    .line 13
    const/4 v0, 0x1

    .line 14
    :cond_1
    iget-object p1, p0, Ld0/D;->g0:Ld0/a0;

    .line 15
    .line 16
    iget-boolean v1, p1, Ld0/a0;->l:Z

    .line 17
    .line 18
    if-ne v1, p3, :cond_2

    .line 19
    .line 20
    iget v1, p1, Ld0/a0;->n:I

    .line 21
    .line 22
    if-ne v1, v0, :cond_2

    .line 23
    .line 24
    iget p1, p1, Ld0/a0;->m:I

    .line 25
    .line 26
    if-ne p1, p2, :cond_2

    .line 27
    .line 28
    return-void

    .line 29
    :cond_2
    iget p1, p0, Ld0/D;->H:I

    .line 30
    .line 31
    const/4 v1, 0x1

    .line 32
    add-int/2addr p1, v1

    .line 33
    iput p1, p0, Ld0/D;->H:I

    .line 34
    .line 35
    iget-object p1, p0, Ld0/D;->g0:Ld0/a0;

    .line 36
    .line 37
    iget-boolean v2, p1, Ld0/a0;->p:Z

    .line 38
    .line 39
    if-eqz v2, :cond_3

    .line 40
    .line 41
    invoke-virtual {p1}, Ld0/a0;->a()Ld0/a0;

    .line 42
    .line 43
    .line 44
    move-result-object p1

    .line 45
    :cond_3
    invoke-virtual {p1, p2, v0, p3}, Ld0/a0;->d(IIZ)Ld0/a0;

    .line 46
    .line 47
    .line 48
    move-result-object v3

    .line 49
    shl-int/lit8 p1, v0, 0x4

    .line 50
    .line 51
    or-int/2addr p1, p2

    .line 52
    iget-object p2, p0, Ld0/D;->k:Ld0/I;

    .line 53
    .line 54
    iget-object p2, p2, Ld0/I;->o:LY/u;

    .line 55
    .line 56
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 57
    .line 58
    .line 59
    invoke-static {}, LY/u;->b()LY/t;

    .line 60
    .line 61
    .line 62
    move-result-object v0

    .line 63
    iget-object p2, p2, LY/u;->a:Landroid/os/Handler;

    .line 64
    .line 65
    invoke-virtual {p2, v1, p3, p1}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    .line 66
    .line 67
    .line 68
    move-result-object p1

    .line 69
    iput-object p1, v0, LY/t;->a:Landroid/os/Message;

    .line 70
    .line 71
    invoke-virtual {v0}, LY/t;->b()V

    .line 72
    .line 73
    .line 74
    const/4 v6, 0x5

    .line 75
    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    .line 76
    .line 77
    .line 78
    .line 79
    .line 80
    const/4 v4, 0x0

    .line 81
    const/4 v5, 0x0

    .line 82
    const/4 v9, -0x1

    .line 83
    const/4 v10, 0x0

    .line 84
    move-object v2, p0

    .line 85
    invoke-virtual/range {v2 .. v10}, Ld0/D;->b0(Ld0/a0;IZIJIZ)V

    .line 86
    .line 87
    .line 88
    return-void
.end method

.method public final b0(Ld0/a0;IZIJIZ)V
    .locals 41

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move/from16 v2, p4

    .line 6
    .line 7
    iget-object v3, v0, Ld0/D;->g0:Ld0/a0;

    .line 8
    .line 9
    iput-object v1, v0, Ld0/D;->g0:Ld0/a0;

    .line 10
    .line 11
    iget-object v4, v3, Ld0/a0;->a:LV/T;

    .line 12
    .line 13
    iget-object v5, v1, Ld0/a0;->a:LV/T;

    .line 14
    .line 15
    invoke-virtual {v4, v5}, LV/T;->equals(Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    move-result v4

    .line 19
    iget-object v5, v3, Ld0/a0;->a:LV/T;

    .line 20
    .line 21
    iget-object v6, v1, Ld0/a0;->a:LV/T;

    .line 22
    .line 23
    invoke-virtual {v6}, LV/T;->p()Z

    .line 24
    .line 25
    .line 26
    move-result v7

    .line 27
    const/4 v8, -0x1

    .line 28
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 29
    .line 30
    .line 31
    move-result-object v9

    .line 32
    const/4 v10, 0x1

    .line 33
    const/4 v12, 0x3

    .line 34
    const-wide/16 v13, 0x0

    .line 35
    .line 36
    if-eqz v7, :cond_0

    .line 37
    .line 38
    invoke-virtual {v5}, LV/T;->p()Z

    .line 39
    .line 40
    .line 41
    move-result v7

    .line 42
    if-eqz v7, :cond_0

    .line 43
    .line 44
    new-instance v5, Landroid/util/Pair;

    .line 45
    .line 46
    sget-object v6, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 47
    .line 48
    invoke-direct {v5, v6, v9}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 49
    .line 50
    .line 51
    goto/16 :goto_1

    .line 52
    .line 53
    :cond_0
    invoke-virtual {v6}, LV/T;->p()Z

    .line 54
    .line 55
    .line 56
    move-result v7

    .line 57
    invoke-virtual {v5}, LV/T;->p()Z

    .line 58
    .line 59
    .line 60
    move-result v8

    .line 61
    if-eq v7, v8, :cond_1

    .line 62
    .line 63
    new-instance v5, Landroid/util/Pair;

    .line 64
    .line 65
    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 66
    .line 67
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 68
    .line 69
    .line 70
    move-result-object v7

    .line 71
    invoke-direct {v5, v6, v7}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 72
    .line 73
    .line 74
    goto/16 :goto_1

    .line 75
    .line 76
    :cond_1
    iget-object v7, v3, Ld0/a0;->b:Ln0/A;

    .line 77
    .line 78
    iget-object v8, v7, Ln0/A;->a:Ljava/lang/Object;

    .line 79
    .line 80
    iget-object v12, v0, Ld0/D;->n:LV/Q;

    .line 81
    .line 82
    invoke-virtual {v5, v8, v12}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 83
    .line 84
    .line 85
    move-result-object v8

    .line 86
    iget v8, v8, LV/Q;->c:I

    .line 87
    .line 88
    iget-object v11, v0, LB0/e;->a:Ljava/lang/Object;

    .line 89
    .line 90
    check-cast v11, LV/S;

    .line 91
    .line 92
    invoke-virtual {v5, v8, v11, v13, v14}, LV/T;->m(ILV/S;J)LV/S;

    .line 93
    .line 94
    .line 95
    move-result-object v5

    .line 96
    iget-object v5, v5, LV/S;->a:Ljava/lang/Object;

    .line 97
    .line 98
    iget-object v8, v1, Ld0/a0;->b:Ln0/A;

    .line 99
    .line 100
    iget-object v15, v8, Ln0/A;->a:Ljava/lang/Object;

    .line 101
    .line 102
    invoke-virtual {v6, v15, v12}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 103
    .line 104
    .line 105
    move-result-object v12

    .line 106
    iget v12, v12, LV/Q;->c:I

    .line 107
    .line 108
    invoke-virtual {v6, v12, v11, v13, v14}, LV/T;->m(ILV/S;J)LV/S;

    .line 109
    .line 110
    .line 111
    move-result-object v6

    .line 112
    iget-object v6, v6, LV/S;->a:Ljava/lang/Object;

    .line 113
    .line 114
    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 115
    .line 116
    .line 117
    move-result v5

    .line 118
    if-nez v5, :cond_5

    .line 119
    .line 120
    if-eqz p3, :cond_2

    .line 121
    .line 122
    if-nez v2, :cond_2

    .line 123
    .line 124
    const/4 v5, 0x1

    .line 125
    goto :goto_0

    .line 126
    :cond_2
    if-eqz p3, :cond_3

    .line 127
    .line 128
    if-ne v2, v10, :cond_3

    .line 129
    .line 130
    const/4 v5, 0x2

    .line 131
    goto :goto_0

    .line 132
    :cond_3
    if-nez v4, :cond_4

    .line 133
    .line 134
    const/4 v5, 0x3

    .line 135
    :goto_0
    new-instance v6, Landroid/util/Pair;

    .line 136
    .line 137
    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 138
    .line 139
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 140
    .line 141
    .line 142
    move-result-object v5

    .line 143
    invoke-direct {v6, v7, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 144
    .line 145
    .line 146
    move-object v5, v6

    .line 147
    goto :goto_1

    .line 148
    :cond_4
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 149
    .line 150
    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    .line 151
    .line 152
    .line 153
    throw v1

    .line 154
    :cond_5
    if-eqz p3, :cond_6

    .line 155
    .line 156
    if-nez v2, :cond_6

    .line 157
    .line 158
    iget-wide v5, v7, Ln0/A;->d:J

    .line 159
    .line 160
    iget-wide v7, v8, Ln0/A;->d:J

    .line 161
    .line 162
    cmp-long v11, v5, v7

    .line 163
    .line 164
    if-gez v11, :cond_6

    .line 165
    .line 166
    new-instance v5, Landroid/util/Pair;

    .line 167
    .line 168
    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 169
    .line 170
    const/4 v7, 0x0

    .line 171
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 172
    .line 173
    .line 174
    move-result-object v8

    .line 175
    invoke-direct {v5, v6, v8}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 176
    .line 177
    .line 178
    goto :goto_1

    .line 179
    :cond_6
    if-eqz p3, :cond_7

    .line 180
    .line 181
    if-ne v2, v10, :cond_7

    .line 182
    .line 183
    if-eqz p8, :cond_7

    .line 184
    .line 185
    new-instance v5, Landroid/util/Pair;

    .line 186
    .line 187
    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 188
    .line 189
    const/4 v7, 0x2

    .line 190
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 191
    .line 192
    .line 193
    move-result-object v8

    .line 194
    invoke-direct {v5, v6, v8}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 195
    .line 196
    .line 197
    goto :goto_1

    .line 198
    :cond_7
    new-instance v5, Landroid/util/Pair;

    .line 199
    .line 200
    sget-object v6, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 201
    .line 202
    invoke-direct {v5, v6, v9}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 203
    .line 204
    .line 205
    :goto_1
    iget-object v6, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 206
    .line 207
    check-cast v6, Ljava/lang/Boolean;

    .line 208
    .line 209
    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    .line 210
    .line 211
    .line 212
    move-result v6

    .line 213
    iget-object v5, v5, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 214
    .line 215
    check-cast v5, Ljava/lang/Integer;

    .line 216
    .line 217
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 218
    .line 219
    .line 220
    move-result v5

    .line 221
    if-eqz v6, :cond_9

    .line 222
    .line 223
    iget-object v8, v1, Ld0/a0;->a:LV/T;

    .line 224
    .line 225
    invoke-virtual {v8}, LV/T;->p()Z

    .line 226
    .line 227
    .line 228
    move-result v8

    .line 229
    if-nez v8, :cond_8

    .line 230
    .line 231
    iget-object v8, v1, Ld0/a0;->a:LV/T;

    .line 232
    .line 233
    iget-object v9, v1, Ld0/a0;->b:Ln0/A;

    .line 234
    .line 235
    iget-object v9, v9, Ln0/A;->a:Ljava/lang/Object;

    .line 236
    .line 237
    iget-object v11, v0, Ld0/D;->n:LV/Q;

    .line 238
    .line 239
    invoke-virtual {v8, v9, v11}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 240
    .line 241
    .line 242
    move-result-object v8

    .line 243
    iget v8, v8, LV/Q;->c:I

    .line 244
    .line 245
    iget-object v9, v1, Ld0/a0;->a:LV/T;

    .line 246
    .line 247
    iget-object v11, v0, LB0/e;->a:Ljava/lang/Object;

    .line 248
    .line 249
    check-cast v11, LV/S;

    .line 250
    .line 251
    invoke-virtual {v9, v8, v11, v13, v14}, LV/T;->m(ILV/S;J)LV/S;

    .line 252
    .line 253
    .line 254
    move-result-object v8

    .line 255
    iget-object v8, v8, LV/S;->c:LV/z;

    .line 256
    .line 257
    goto :goto_2

    .line 258
    :cond_8
    const/4 v8, 0x0

    .line 259
    :goto_2
    sget-object v9, LV/C;->B:LV/C;

    .line 260
    .line 261
    iput-object v9, v0, Ld0/D;->f0:LV/C;

    .line 262
    .line 263
    goto :goto_3

    .line 264
    :cond_9
    const/4 v8, 0x0

    .line 265
    :goto_3
    if-nez v6, :cond_a

    .line 266
    .line 267
    iget-object v9, v3, Ld0/a0;->j:Ljava/util/List;

    .line 268
    .line 269
    iget-object v11, v1, Ld0/a0;->j:Ljava/util/List;

    .line 270
    .line 271
    invoke-interface {v9, v11}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    .line 272
    .line 273
    .line 274
    move-result v9

    .line 275
    if-nez v9, :cond_d

    .line 276
    .line 277
    :cond_a
    iget-object v9, v0, Ld0/D;->f0:LV/C;

    .line 278
    .line 279
    invoke-virtual {v9}, LV/C;->a()LV/B;

    .line 280
    .line 281
    .line 282
    move-result-object v9

    .line 283
    iget-object v11, v1, Ld0/a0;->j:Ljava/util/List;

    .line 284
    .line 285
    const/4 v12, 0x0

    .line 286
    :goto_4
    invoke-interface {v11}, Ljava/util/List;->size()I

    .line 287
    .line 288
    .line 289
    move-result v15

    .line 290
    if-ge v12, v15, :cond_c

    .line 291
    .line 292
    invoke-interface {v11, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 293
    .line 294
    .line 295
    move-result-object v15

    .line 296
    check-cast v15, LV/E;

    .line 297
    .line 298
    const/4 v7, 0x0

    .line 299
    :goto_5
    iget-object v10, v15, LV/E;->g:[LV/D;

    .line 300
    .line 301
    array-length v13, v10

    .line 302
    if-ge v7, v13, :cond_b

    .line 303
    .line 304
    aget-object v10, v10, v7

    .line 305
    .line 306
    invoke-interface {v10, v9}, LV/D;->a(LV/B;)V

    .line 307
    .line 308
    .line 309
    add-int/lit8 v7, v7, 0x1

    .line 310
    .line 311
    const-wide/16 v13, 0x0

    .line 312
    .line 313
    goto :goto_5

    .line 314
    :cond_b
    add-int/lit8 v12, v12, 0x1

    .line 315
    .line 316
    const/4 v10, 0x1

    .line 317
    const-wide/16 v13, 0x0

    .line 318
    .line 319
    goto :goto_4

    .line 320
    :cond_c
    new-instance v7, LV/C;

    .line 321
    .line 322
    invoke-direct {v7, v9}, LV/C;-><init>(LV/B;)V

    .line 323
    .line 324
    .line 325
    iput-object v7, v0, Ld0/D;->f0:LV/C;

    .line 326
    .line 327
    :cond_d
    invoke-virtual/range {p0 .. p0}, Ld0/D;->q()LV/C;

    .line 328
    .line 329
    .line 330
    move-result-object v7

    .line 331
    iget-object v9, v0, Ld0/D;->O:LV/C;

    .line 332
    .line 333
    invoke-virtual {v7, v9}, LV/C;->equals(Ljava/lang/Object;)Z

    .line 334
    .line 335
    .line 336
    move-result v9

    .line 337
    iput-object v7, v0, Ld0/D;->O:LV/C;

    .line 338
    .line 339
    iget-boolean v7, v3, Ld0/a0;->l:Z

    .line 340
    .line 341
    iget-boolean v10, v1, Ld0/a0;->l:Z

    .line 342
    .line 343
    if-eq v7, v10, :cond_e

    .line 344
    .line 345
    const/4 v7, 0x1

    .line 346
    goto :goto_6

    .line 347
    :cond_e
    const/4 v7, 0x0

    .line 348
    :goto_6
    iget v10, v3, Ld0/a0;->e:I

    .line 349
    .line 350
    iget v11, v1, Ld0/a0;->e:I

    .line 351
    .line 352
    if-eq v10, v11, :cond_f

    .line 353
    .line 354
    const/4 v10, 0x1

    .line 355
    goto :goto_7

    .line 356
    :cond_f
    const/4 v10, 0x0

    .line 357
    :goto_7
    if-nez v10, :cond_10

    .line 358
    .line 359
    if-eqz v7, :cond_11

    .line 360
    .line 361
    :cond_10
    invoke-virtual/range {p0 .. p0}, Ld0/D;->c0()V

    .line 362
    .line 363
    .line 364
    :cond_11
    iget-boolean v11, v3, Ld0/a0;->g:Z

    .line 365
    .line 366
    iget-boolean v12, v1, Ld0/a0;->g:Z

    .line 367
    .line 368
    if-eq v11, v12, :cond_12

    .line 369
    .line 370
    const/4 v11, 0x1

    .line 371
    goto :goto_8

    .line 372
    :cond_12
    const/4 v11, 0x0

    .line 373
    :goto_8
    if-nez v4, :cond_13

    .line 374
    .line 375
    iget-object v4, v0, Ld0/D;->l:LY/k;

    .line 376
    .line 377
    new-instance v12, Ld0/s;

    .line 378
    .line 379
    const/4 v13, 0x0

    .line 380
    move/from16 v14, p2

    .line 381
    .line 382
    invoke-direct {v12, v14, v13, v1}, Ld0/s;-><init>(IILjava/lang/Object;)V

    .line 383
    .line 384
    .line 385
    const/4 v13, 0x0

    .line 386
    invoke-virtual {v4, v13, v12}, LY/k;->c(ILY/h;)V

    .line 387
    .line 388
    .line 389
    :cond_13
    if-eqz p3, :cond_1b

    .line 390
    .line 391
    new-instance v4, LV/Q;

    .line 392
    .line 393
    invoke-direct {v4}, LV/Q;-><init>()V

    .line 394
    .line 395
    .line 396
    iget-object v12, v3, Ld0/a0;->a:LV/T;

    .line 397
    .line 398
    invoke-virtual {v12}, LV/T;->p()Z

    .line 399
    .line 400
    .line 401
    move-result v12

    .line 402
    if-nez v12, :cond_14

    .line 403
    .line 404
    iget-object v12, v3, Ld0/a0;->b:Ln0/A;

    .line 405
    .line 406
    iget-object v12, v12, Ln0/A;->a:Ljava/lang/Object;

    .line 407
    .line 408
    iget-object v13, v3, Ld0/a0;->a:LV/T;

    .line 409
    .line 410
    invoke-virtual {v13, v12, v4}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 411
    .line 412
    .line 413
    iget v13, v4, LV/Q;->c:I

    .line 414
    .line 415
    iget-object v14, v3, Ld0/a0;->a:LV/T;

    .line 416
    .line 417
    invoke-virtual {v14, v12}, LV/T;->b(Ljava/lang/Object;)I

    .line 418
    .line 419
    .line 420
    move-result v14

    .line 421
    iget-object v15, v3, Ld0/a0;->a:LV/T;

    .line 422
    .line 423
    move-object/from16 v16, v12

    .line 424
    .line 425
    iget-object v12, v0, LB0/e;->a:Ljava/lang/Object;

    .line 426
    .line 427
    check-cast v12, LV/S;

    .line 428
    .line 429
    move/from16 v17, v10

    .line 430
    .line 431
    move/from16 v18, v11

    .line 432
    .line 433
    const-wide/16 v10, 0x0

    .line 434
    .line 435
    invoke-virtual {v15, v13, v12, v10, v11}, LV/T;->m(ILV/S;J)LV/S;

    .line 436
    .line 437
    .line 438
    move-result-object v12

    .line 439
    iget-object v10, v12, LV/S;->a:Ljava/lang/Object;

    .line 440
    .line 441
    iget-object v11, v0, LB0/e;->a:Ljava/lang/Object;

    .line 442
    .line 443
    check-cast v11, LV/S;

    .line 444
    .line 445
    iget-object v11, v11, LV/S;->c:LV/z;

    .line 446
    .line 447
    move-object/from16 v20, v10

    .line 448
    .line 449
    move-object/from16 v22, v11

    .line 450
    .line 451
    move/from16 v21, v13

    .line 452
    .line 453
    move/from16 v24, v14

    .line 454
    .line 455
    move-object/from16 v23, v16

    .line 456
    .line 457
    goto :goto_9

    .line 458
    :cond_14
    move/from16 v17, v10

    .line 459
    .line 460
    move/from16 v18, v11

    .line 461
    .line 462
    move/from16 v21, p7

    .line 463
    .line 464
    const/16 v20, 0x0

    .line 465
    .line 466
    const/16 v22, 0x0

    .line 467
    .line 468
    const/16 v23, 0x0

    .line 469
    .line 470
    const/16 v24, -0x1

    .line 471
    .line 472
    :goto_9
    if-nez v2, :cond_17

    .line 473
    .line 474
    iget-object v10, v3, Ld0/a0;->b:Ln0/A;

    .line 475
    .line 476
    invoke-virtual {v10}, Ln0/A;->b()Z

    .line 477
    .line 478
    .line 479
    move-result v10

    .line 480
    if-eqz v10, :cond_15

    .line 481
    .line 482
    iget-object v10, v3, Ld0/a0;->b:Ln0/A;

    .line 483
    .line 484
    iget v11, v10, Ln0/A;->b:I

    .line 485
    .line 486
    iget v10, v10, Ln0/A;->c:I

    .line 487
    .line 488
    invoke-virtual {v4, v11, v10}, LV/Q;->a(II)J

    .line 489
    .line 490
    .line 491
    move-result-wide v10

    .line 492
    invoke-static {v3}, Ld0/D;->H(Ld0/a0;)J

    .line 493
    .line 494
    .line 495
    move-result-wide v12

    .line 496
    goto :goto_c

    .line 497
    :cond_15
    iget-object v10, v3, Ld0/a0;->b:Ln0/A;

    .line 498
    .line 499
    iget v10, v10, Ln0/A;->e:I

    .line 500
    .line 501
    const/4 v11, -0x1

    .line 502
    if-eq v10, v11, :cond_16

    .line 503
    .line 504
    iget-object v4, v0, Ld0/D;->g0:Ld0/a0;

    .line 505
    .line 506
    invoke-static {v4}, Ld0/D;->H(Ld0/a0;)J

    .line 507
    .line 508
    .line 509
    move-result-wide v10

    .line 510
    :goto_a
    move-wide v12, v10

    .line 511
    goto :goto_c

    .line 512
    :cond_16
    iget-wide v10, v4, LV/Q;->e:J

    .line 513
    .line 514
    iget-wide v12, v4, LV/Q;->d:J

    .line 515
    .line 516
    :goto_b
    add-long/2addr v10, v12

    .line 517
    goto :goto_a

    .line 518
    :cond_17
    iget-object v10, v3, Ld0/a0;->b:Ln0/A;

    .line 519
    .line 520
    invoke-virtual {v10}, Ln0/A;->b()Z

    .line 521
    .line 522
    .line 523
    move-result v10

    .line 524
    if-eqz v10, :cond_18

    .line 525
    .line 526
    iget-wide v10, v3, Ld0/a0;->s:J

    .line 527
    .line 528
    invoke-static {v3}, Ld0/D;->H(Ld0/a0;)J

    .line 529
    .line 530
    .line 531
    move-result-wide v12

    .line 532
    goto :goto_c

    .line 533
    :cond_18
    iget-wide v10, v4, LV/Q;->e:J

    .line 534
    .line 535
    iget-wide v12, v3, Ld0/a0;->s:J

    .line 536
    .line 537
    goto :goto_b

    .line 538
    :goto_c
    new-instance v4, LV/M;

    .line 539
    .line 540
    invoke-static {v10, v11}, LY/x;->W(J)J

    .line 541
    .line 542
    .line 543
    move-result-wide v25

    .line 544
    invoke-static {v12, v13}, LY/x;->W(J)J

    .line 545
    .line 546
    .line 547
    move-result-wide v27

    .line 548
    iget-object v10, v3, Ld0/a0;->b:Ln0/A;

    .line 549
    .line 550
    iget v11, v10, Ln0/A;->b:I

    .line 551
    .line 552
    iget v10, v10, Ln0/A;->c:I

    .line 553
    .line 554
    move-object/from16 v19, v4

    .line 555
    .line 556
    move/from16 v29, v11

    .line 557
    .line 558
    move/from16 v30, v10

    .line 559
    .line 560
    invoke-direct/range {v19 .. v30}, LV/M;-><init>(Ljava/lang/Object;ILV/z;Ljava/lang/Object;IJJII)V

    .line 561
    .line 562
    .line 563
    invoke-virtual/range {p0 .. p0}, Ld0/D;->x()I

    .line 564
    .line 565
    .line 566
    move-result v10

    .line 567
    iget-object v11, v0, Ld0/D;->g0:Ld0/a0;

    .line 568
    .line 569
    iget-object v11, v11, Ld0/a0;->a:LV/T;

    .line 570
    .line 571
    invoke-virtual {v11}, LV/T;->p()Z

    .line 572
    .line 573
    .line 574
    move-result v11

    .line 575
    if-nez v11, :cond_19

    .line 576
    .line 577
    iget-object v11, v0, Ld0/D;->g0:Ld0/a0;

    .line 578
    .line 579
    iget-object v12, v11, Ld0/a0;->b:Ln0/A;

    .line 580
    .line 581
    iget-object v12, v12, Ln0/A;->a:Ljava/lang/Object;

    .line 582
    .line 583
    iget-object v11, v11, Ld0/a0;->a:LV/T;

    .line 584
    .line 585
    iget-object v13, v0, Ld0/D;->n:LV/Q;

    .line 586
    .line 587
    invoke-virtual {v11, v12, v13}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 588
    .line 589
    .line 590
    iget-object v11, v0, Ld0/D;->g0:Ld0/a0;

    .line 591
    .line 592
    iget-object v11, v11, Ld0/a0;->a:LV/T;

    .line 593
    .line 594
    invoke-virtual {v11, v12}, LV/T;->b(Ljava/lang/Object;)I

    .line 595
    .line 596
    .line 597
    move-result v11

    .line 598
    iget-object v13, v0, Ld0/D;->g0:Ld0/a0;

    .line 599
    .line 600
    iget-object v13, v13, Ld0/a0;->a:LV/T;

    .line 601
    .line 602
    iget-object v14, v0, LB0/e;->a:Ljava/lang/Object;

    .line 603
    .line 604
    check-cast v14, LV/S;

    .line 605
    .line 606
    move/from16 p2, v11

    .line 607
    .line 608
    move-object v15, v12

    .line 609
    const-wide/16 v11, 0x0

    .line 610
    .line 611
    invoke-virtual {v13, v10, v14, v11, v12}, LV/T;->m(ILV/S;J)LV/S;

    .line 612
    .line 613
    .line 614
    move-result-object v11

    .line 615
    iget-object v11, v11, LV/S;->a:Ljava/lang/Object;

    .line 616
    .line 617
    iget-object v12, v14, LV/S;->c:LV/z;

    .line 618
    .line 619
    move/from16 v34, p2

    .line 620
    .line 621
    move-object/from16 v30, v11

    .line 622
    .line 623
    move-object/from16 v32, v12

    .line 624
    .line 625
    move-object/from16 v33, v15

    .line 626
    .line 627
    goto :goto_d

    .line 628
    :cond_19
    const/16 v30, 0x0

    .line 629
    .line 630
    const/16 v32, 0x0

    .line 631
    .line 632
    const/16 v33, 0x0

    .line 633
    .line 634
    const/16 v34, -0x1

    .line 635
    .line 636
    :goto_d
    invoke-static/range {p5 .. p6}, LY/x;->W(J)J

    .line 637
    .line 638
    .line 639
    move-result-wide v35

    .line 640
    new-instance v11, LV/M;

    .line 641
    .line 642
    iget-object v12, v0, Ld0/D;->g0:Ld0/a0;

    .line 643
    .line 644
    iget-object v12, v12, Ld0/a0;->b:Ln0/A;

    .line 645
    .line 646
    invoke-virtual {v12}, Ln0/A;->b()Z

    .line 647
    .line 648
    .line 649
    move-result v12

    .line 650
    if-eqz v12, :cond_1a

    .line 651
    .line 652
    iget-object v12, v0, Ld0/D;->g0:Ld0/a0;

    .line 653
    .line 654
    invoke-static {v12}, Ld0/D;->H(Ld0/a0;)J

    .line 655
    .line 656
    .line 657
    move-result-wide v12

    .line 658
    invoke-static {v12, v13}, LY/x;->W(J)J

    .line 659
    .line 660
    .line 661
    move-result-wide v12

    .line 662
    move-wide/from16 v37, v12

    .line 663
    .line 664
    goto :goto_e

    .line 665
    :cond_1a
    move-wide/from16 v37, v35

    .line 666
    .line 667
    :goto_e
    iget-object v12, v0, Ld0/D;->g0:Ld0/a0;

    .line 668
    .line 669
    iget-object v12, v12, Ld0/a0;->b:Ln0/A;

    .line 670
    .line 671
    iget v13, v12, Ln0/A;->b:I

    .line 672
    .line 673
    iget v12, v12, Ln0/A;->c:I

    .line 674
    .line 675
    move-object/from16 v29, v11

    .line 676
    .line 677
    move/from16 v31, v10

    .line 678
    .line 679
    move/from16 v39, v13

    .line 680
    .line 681
    move/from16 v40, v12

    .line 682
    .line 683
    invoke-direct/range {v29 .. v40}, LV/M;-><init>(Ljava/lang/Object;ILV/z;Ljava/lang/Object;IJJII)V

    .line 684
    .line 685
    .line 686
    iget-object v10, v0, Ld0/D;->l:LY/k;

    .line 687
    .line 688
    new-instance v12, Ld0/y;

    .line 689
    .line 690
    invoke-direct {v12, v2, v4, v11}, Ld0/y;-><init>(ILV/M;LV/M;)V

    .line 691
    .line 692
    .line 693
    const/16 v2, 0xb

    .line 694
    .line 695
    invoke-virtual {v10, v2, v12}, LY/k;->c(ILY/h;)V

    .line 696
    .line 697
    .line 698
    goto :goto_f

    .line 699
    :cond_1b
    move/from16 v17, v10

    .line 700
    .line 701
    move/from16 v18, v11

    .line 702
    .line 703
    :goto_f
    if-eqz v6, :cond_1c

    .line 704
    .line 705
    iget-object v2, v0, Ld0/D;->l:LY/k;

    .line 706
    .line 707
    new-instance v4, Ld0/s;

    .line 708
    .line 709
    const/4 v6, 0x1

    .line 710
    invoke-direct {v4, v5, v6, v8}, Ld0/s;-><init>(IILjava/lang/Object;)V

    .line 711
    .line 712
    .line 713
    const/4 v5, 0x1

    .line 714
    invoke-virtual {v2, v5, v4}, LY/k;->c(ILY/h;)V

    .line 715
    .line 716
    .line 717
    :cond_1c
    iget-object v2, v3, Ld0/a0;->f:Ld0/n;

    .line 718
    .line 719
    iget-object v4, v1, Ld0/a0;->f:Ld0/n;

    .line 720
    .line 721
    if-eq v2, v4, :cond_1d

    .line 722
    .line 723
    iget-object v2, v0, Ld0/D;->l:LY/k;

    .line 724
    .line 725
    new-instance v4, Ld0/t;

    .line 726
    .line 727
    const/4 v5, 0x7

    .line 728
    invoke-direct {v4, v1, v5}, Ld0/t;-><init>(Ld0/a0;I)V

    .line 729
    .line 730
    .line 731
    const/16 v5, 0xa

    .line 732
    .line 733
    invoke-virtual {v2, v5, v4}, LY/k;->c(ILY/h;)V

    .line 734
    .line 735
    .line 736
    iget-object v2, v1, Ld0/a0;->f:Ld0/n;

    .line 737
    .line 738
    if-eqz v2, :cond_1d

    .line 739
    .line 740
    iget-object v2, v0, Ld0/D;->l:LY/k;

    .line 741
    .line 742
    new-instance v4, Ld0/t;

    .line 743
    .line 744
    const/16 v6, 0x8

    .line 745
    .line 746
    invoke-direct {v4, v1, v6}, Ld0/t;-><init>(Ld0/a0;I)V

    .line 747
    .line 748
    .line 749
    invoke-virtual {v2, v5, v4}, LY/k;->c(ILY/h;)V

    .line 750
    .line 751
    .line 752
    :cond_1d
    iget-object v2, v3, Ld0/a0;->i:Lq0/u;

    .line 753
    .line 754
    iget-object v4, v1, Ld0/a0;->i:Lq0/u;

    .line 755
    .line 756
    if-eq v2, v4, :cond_1e

    .line 757
    .line 758
    iget-object v2, v0, Ld0/D;->h:Lq0/t;

    .line 759
    .line 760
    iget-object v4, v4, Lq0/u;->e:LZ/s;

    .line 761
    .line 762
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 763
    .line 764
    .line 765
    iget-object v2, v0, Ld0/D;->l:LY/k;

    .line 766
    .line 767
    new-instance v4, Ld0/t;

    .line 768
    .line 769
    const/16 v5, 0x9

    .line 770
    .line 771
    invoke-direct {v4, v1, v5}, Ld0/t;-><init>(Ld0/a0;I)V

    .line 772
    .line 773
    .line 774
    const/4 v5, 0x2

    .line 775
    invoke-virtual {v2, v5, v4}, LY/k;->c(ILY/h;)V

    .line 776
    .line 777
    .line 778
    :cond_1e
    if-nez v9, :cond_1f

    .line 779
    .line 780
    iget-object v2, v0, Ld0/D;->O:LV/C;

    .line 781
    .line 782
    iget-object v4, v0, Ld0/D;->l:LY/k;

    .line 783
    .line 784
    new-instance v5, LA0/a;

    .line 785
    .line 786
    const/4 v6, 0x6

    .line 787
    invoke-direct {v5, v6, v2}, LA0/a;-><init>(ILjava/lang/Object;)V

    .line 788
    .line 789
    .line 790
    const/16 v2, 0xe

    .line 791
    .line 792
    invoke-virtual {v4, v2, v5}, LY/k;->c(ILY/h;)V

    .line 793
    .line 794
    .line 795
    :cond_1f
    if-eqz v18, :cond_20

    .line 796
    .line 797
    iget-object v2, v0, Ld0/D;->l:LY/k;

    .line 798
    .line 799
    new-instance v4, Ld0/t;

    .line 800
    .line 801
    const/4 v5, 0x0

    .line 802
    invoke-direct {v4, v1, v5}, Ld0/t;-><init>(Ld0/a0;I)V

    .line 803
    .line 804
    .line 805
    const/4 v5, 0x3

    .line 806
    invoke-virtual {v2, v5, v4}, LY/k;->c(ILY/h;)V

    .line 807
    .line 808
    .line 809
    :cond_20
    if-nez v17, :cond_21

    .line 810
    .line 811
    if-eqz v7, :cond_22

    .line 812
    .line 813
    :cond_21
    iget-object v2, v0, Ld0/D;->l:LY/k;

    .line 814
    .line 815
    new-instance v4, Ld0/t;

    .line 816
    .line 817
    const/4 v5, 0x1

    .line 818
    invoke-direct {v4, v1, v5}, Ld0/t;-><init>(Ld0/a0;I)V

    .line 819
    .line 820
    .line 821
    const/4 v5, -0x1

    .line 822
    invoke-virtual {v2, v5, v4}, LY/k;->c(ILY/h;)V

    .line 823
    .line 824
    .line 825
    :cond_22
    if-eqz v17, :cond_23

    .line 826
    .line 827
    iget-object v2, v0, Ld0/D;->l:LY/k;

    .line 828
    .line 829
    new-instance v4, Ld0/t;

    .line 830
    .line 831
    const/4 v5, 0x2

    .line 832
    invoke-direct {v4, v1, v5}, Ld0/t;-><init>(Ld0/a0;I)V

    .line 833
    .line 834
    .line 835
    const/4 v5, 0x4

    .line 836
    invoke-virtual {v2, v5, v4}, LY/k;->c(ILY/h;)V

    .line 837
    .line 838
    .line 839
    :cond_23
    if-nez v7, :cond_24

    .line 840
    .line 841
    iget v2, v3, Ld0/a0;->m:I

    .line 842
    .line 843
    iget v4, v1, Ld0/a0;->m:I

    .line 844
    .line 845
    if-eq v2, v4, :cond_25

    .line 846
    .line 847
    :cond_24
    iget-object v2, v0, Ld0/D;->l:LY/k;

    .line 848
    .line 849
    new-instance v4, Ld0/t;

    .line 850
    .line 851
    const/4 v5, 0x3

    .line 852
    invoke-direct {v4, v1, v5}, Ld0/t;-><init>(Ld0/a0;I)V

    .line 853
    .line 854
    .line 855
    const/4 v5, 0x5

    .line 856
    invoke-virtual {v2, v5, v4}, LY/k;->c(ILY/h;)V

    .line 857
    .line 858
    .line 859
    :cond_25
    iget v2, v3, Ld0/a0;->n:I

    .line 860
    .line 861
    iget v4, v1, Ld0/a0;->n:I

    .line 862
    .line 863
    if-eq v2, v4, :cond_26

    .line 864
    .line 865
    iget-object v2, v0, Ld0/D;->l:LY/k;

    .line 866
    .line 867
    new-instance v4, Ld0/t;

    .line 868
    .line 869
    const/4 v5, 0x4

    .line 870
    invoke-direct {v4, v1, v5}, Ld0/t;-><init>(Ld0/a0;I)V

    .line 871
    .line 872
    .line 873
    const/4 v5, 0x6

    .line 874
    invoke-virtual {v2, v5, v4}, LY/k;->c(ILY/h;)V

    .line 875
    .line 876
    .line 877
    :cond_26
    invoke-virtual {v3}, Ld0/a0;->k()Z

    .line 878
    .line 879
    .line 880
    move-result v2

    .line 881
    invoke-virtual/range {p1 .. p1}, Ld0/a0;->k()Z

    .line 882
    .line 883
    .line 884
    move-result v4

    .line 885
    if-eq v2, v4, :cond_27

    .line 886
    .line 887
    iget-object v2, v0, Ld0/D;->l:LY/k;

    .line 888
    .line 889
    new-instance v4, Ld0/t;

    .line 890
    .line 891
    const/4 v5, 0x5

    .line 892
    invoke-direct {v4, v1, v5}, Ld0/t;-><init>(Ld0/a0;I)V

    .line 893
    .line 894
    .line 895
    const/4 v5, 0x7

    .line 896
    invoke-virtual {v2, v5, v4}, LY/k;->c(ILY/h;)V

    .line 897
    .line 898
    .line 899
    :cond_27
    iget-object v2, v3, Ld0/a0;->o:LV/I;

    .line 900
    .line 901
    iget-object v4, v1, Ld0/a0;->o:LV/I;

    .line 902
    .line 903
    invoke-virtual {v2, v4}, LV/I;->equals(Ljava/lang/Object;)Z

    .line 904
    .line 905
    .line 906
    move-result v2

    .line 907
    if-nez v2, :cond_28

    .line 908
    .line 909
    iget-object v2, v0, Ld0/D;->l:LY/k;

    .line 910
    .line 911
    new-instance v4, Ld0/t;

    .line 912
    .line 913
    const/4 v5, 0x6

    .line 914
    invoke-direct {v4, v1, v5}, Ld0/t;-><init>(Ld0/a0;I)V

    .line 915
    .line 916
    .line 917
    const/16 v5, 0xc

    .line 918
    .line 919
    invoke-virtual {v2, v5, v4}, LY/k;->c(ILY/h;)V

    .line 920
    .line 921
    .line 922
    :cond_28
    invoke-virtual/range {p0 .. p0}, Ld0/D;->Z()V

    .line 923
    .line 924
    .line 925
    iget-object v2, v0, Ld0/D;->l:LY/k;

    .line 926
    .line 927
    invoke-virtual {v2}, LY/k;->b()V

    .line 928
    .line 929
    .line 930
    iget-boolean v2, v3, Ld0/a0;->p:Z

    .line 931
    .line 932
    iget-boolean v1, v1, Ld0/a0;->p:Z

    .line 933
    .line 934
    if-eq v2, v1, :cond_29

    .line 935
    .line 936
    iget-object v1, v0, Ld0/D;->m:Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 937
    .line 938
    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    .line 939
    .line 940
    .line 941
    move-result-object v1

    .line 942
    :goto_10
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 943
    .line 944
    .line 945
    move-result v2

    .line 946
    if-eqz v2, :cond_29

    .line 947
    .line 948
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 949
    .line 950
    .line 951
    move-result-object v2

    .line 952
    check-cast v2, Ld0/A;

    .line 953
    .line 954
    iget-object v2, v2, Ld0/A;->g:Ld0/D;

    .line 955
    .line 956
    invoke-virtual {v2}, Ld0/D;->c0()V

    .line 957
    .line 958
    .line 959
    goto :goto_10

    .line 960
    :cond_29
    return-void
.end method

.method public final c0()V
    .locals 4

    .line 1
    invoke-virtual {p0}, Ld0/D;->G()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    iget-object v1, p0, Ld0/D;->D:LB2/a;

    .line 6
    .line 7
    iget-object v2, p0, Ld0/D;->C:LB2/a;

    .line 8
    .line 9
    const/4 v3, 0x1

    .line 10
    if-eq v0, v3, :cond_2

    .line 11
    .line 12
    const/4 v3, 0x2

    .line 13
    if-eq v0, v3, :cond_1

    .line 14
    .line 15
    const/4 v3, 0x3

    .line 16
    if-eq v0, v3, :cond_1

    .line 17
    .line 18
    const/4 v3, 0x4

    .line 19
    if-ne v0, v3, :cond_0

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 23
    .line 24
    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    .line 25
    .line 26
    .line 27
    throw v0

    .line 28
    :cond_1
    invoke-virtual {p0}, Ld0/D;->d0()V

    .line 29
    .line 30
    .line 31
    iget-object v0, p0, Ld0/D;->g0:Ld0/a0;

    .line 32
    .line 33
    iget-boolean v0, v0, Ld0/a0;->p:Z

    .line 34
    .line 35
    invoke-virtual {p0}, Ld0/D;->F()Z

    .line 36
    .line 37
    .line 38
    move-result v3

    .line 39
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 40
    .line 41
    .line 42
    invoke-virtual {p0}, Ld0/D;->F()Z

    .line 43
    .line 44
    .line 45
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 46
    .line 47
    .line 48
    goto :goto_1

    .line 49
    :cond_2
    :goto_0
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 50
    .line 51
    .line 52
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 53
    .line 54
    .line 55
    :goto_1
    return-void
.end method

.method public final d0()V
    .locals 5

    .line 1
    iget-object v0, p0, Ld0/D;->d:LB1/k;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    const/4 v1, 0x0

    .line 5
    :goto_0
    :try_start_0
    iget-boolean v2, v0, LB1/k;->a:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 6
    .line 7
    const/4 v3, 0x1

    .line 8
    if-nez v2, :cond_0

    .line 9
    .line 10
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 11
    .line 12
    .line 13
    goto :goto_0

    .line 14
    :catchall_0
    move-exception v1

    .line 15
    goto :goto_3

    .line 16
    :catch_0
    const/4 v1, 0x1

    .line 17
    goto :goto_0

    .line 18
    :cond_0
    if-eqz v1, :cond_1

    .line 19
    .line 20
    :try_start_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 25
    .line 26
    .line 27
    :cond_1
    monitor-exit v0

    .line 28
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    iget-object v1, p0, Ld0/D;->s:Landroid/os/Looper;

    .line 33
    .line 34
    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    .line 35
    .line 36
    .line 37
    move-result-object v1

    .line 38
    if-eq v0, v1, :cond_4

    .line 39
    .line 40
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    invoke-virtual {v0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object v0

    .line 48
    iget-object v1, p0, Ld0/D;->s:Landroid/os/Looper;

    .line 49
    .line 50
    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    .line 51
    .line 52
    .line 53
    move-result-object v1

    .line 54
    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object v1

    .line 58
    sget v2, LY/x;->a:I

    .line 59
    .line 60
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 61
    .line 62
    new-instance v2, Ljava/lang/StringBuilder;

    .line 63
    .line 64
    const-string v4, "Player is accessed on the wrong thread.\nCurrent thread: \'"

    .line 65
    .line 66
    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 67
    .line 68
    .line 69
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    .line 71
    .line 72
    const-string v0, "\'\nExpected thread: \'"

    .line 73
    .line 74
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    .line 76
    .line 77
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 78
    .line 79
    .line 80
    const-string v0, "\'\nSee https://developer.android.com/guide/topics/media/issues/player-accessed-on-wrong-thread"

    .line 81
    .line 82
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    .line 84
    .line 85
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object v0

    .line 89
    iget-boolean v1, p0, Ld0/D;->b0:Z

    .line 90
    .line 91
    if-nez v1, :cond_3

    .line 92
    .line 93
    const-string v1, "ExoPlayerImpl"

    .line 94
    .line 95
    iget-boolean v2, p0, Ld0/D;->c0:Z

    .line 96
    .line 97
    if-eqz v2, :cond_2

    .line 98
    .line 99
    const/4 v2, 0x0

    .line 100
    goto :goto_1

    .line 101
    :cond_2
    new-instance v2, Ljava/lang/IllegalStateException;

    .line 102
    .line 103
    invoke-direct {v2}, Ljava/lang/IllegalStateException;-><init>()V

    .line 104
    .line 105
    .line 106
    :goto_1
    invoke-static {v1, v0, v2}, LY/l;->A(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 107
    .line 108
    .line 109
    iput-boolean v3, p0, Ld0/D;->c0:Z

    .line 110
    .line 111
    goto :goto_2

    .line 112
    :cond_3
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 113
    .line 114
    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 115
    .line 116
    .line 117
    throw v1

    .line 118
    :cond_4
    :goto_2
    return-void

    .line 119
    :goto_3
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 120
    throw v1
.end method

.method public final l(IJZ)V
    .locals 9

    .line 1
    invoke-virtual {p0}, Ld0/D;->d0()V

    .line 2
    .line 3
    .line 4
    const/4 v1, -0x1

    .line 5
    if-ne p1, v1, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    const/4 v2, 0x1

    .line 9
    if-ltz p1, :cond_1

    .line 10
    .line 11
    const/4 v3, 0x1

    .line 12
    goto :goto_0

    .line 13
    :cond_1
    const/4 v3, 0x0

    .line 14
    :goto_0
    invoke-static {v3}, LY/l;->d(Z)V

    .line 15
    .line 16
    .line 17
    iget-object v3, p0, Ld0/D;->g0:Ld0/a0;

    .line 18
    .line 19
    iget-object v3, v3, Ld0/a0;->a:LV/T;

    .line 20
    .line 21
    invoke-virtual {v3}, LV/T;->p()Z

    .line 22
    .line 23
    .line 24
    move-result v4

    .line 25
    if-nez v4, :cond_2

    .line 26
    .line 27
    invoke-virtual {v3}, LV/T;->o()I

    .line 28
    .line 29
    .line 30
    move-result v4

    .line 31
    if-lt p1, v4, :cond_2

    .line 32
    .line 33
    return-void

    .line 34
    :cond_2
    iget-object v4, p0, Ld0/D;->r:Le0/e;

    .line 35
    .line 36
    iget-boolean v5, v4, Le0/e;->o:Z

    .line 37
    .line 38
    if-nez v5, :cond_3

    .line 39
    .line 40
    invoke-virtual {v4}, Le0/e;->G()Le0/a;

    .line 41
    .line 42
    .line 43
    move-result-object v5

    .line 44
    iput-boolean v2, v4, Le0/e;->o:Z

    .line 45
    .line 46
    new-instance v6, Le0/c;

    .line 47
    .line 48
    const/4 v7, 0x3

    .line 49
    invoke-direct {v6, v7}, Le0/c;-><init>(I)V

    .line 50
    .line 51
    .line 52
    invoke-virtual {v4, v5, v1, v6}, Le0/e;->L(Le0/a;ILY/h;)V

    .line 53
    .line 54
    .line 55
    :cond_3
    iget v1, p0, Ld0/D;->H:I

    .line 56
    .line 57
    add-int/2addr v1, v2

    .line 58
    iput v1, p0, Ld0/D;->H:I

    .line 59
    .line 60
    invoke-virtual {p0}, Ld0/D;->J()Z

    .line 61
    .line 62
    .line 63
    move-result v1

    .line 64
    if-eqz v1, :cond_4

    .line 65
    .line 66
    const-string v0, "ExoPlayerImpl"

    .line 67
    .line 68
    const-string v1, "seekTo ignored because an ad is playing"

    .line 69
    .line 70
    invoke-static {v0, v1}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    .line 72
    .line 73
    new-instance v0, Lb1/w;

    .line 74
    .line 75
    iget-object v1, p0, Ld0/D;->g0:Ld0/a0;

    .line 76
    .line 77
    invoke-direct {v0, v1}, Lb1/w;-><init>(Ld0/a0;)V

    .line 78
    .line 79
    .line 80
    invoke-virtual {v0, v2}, Lb1/w;->f(I)V

    .line 81
    .line 82
    .line 83
    iget-object v1, p0, Ld0/D;->j:Ld0/w;

    .line 84
    .line 85
    iget-object v1, v1, Ld0/w;->g:Ld0/D;

    .line 86
    .line 87
    iget-object v2, v1, Ld0/D;->i:LY/u;

    .line 88
    .line 89
    new-instance v3, LY/m;

    .line 90
    .line 91
    const/4 v4, 0x2

    .line 92
    invoke-direct {v3, v1, v4, v0}, LY/m;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 93
    .line 94
    .line 95
    invoke-virtual {v2, v3}, LY/u;->c(Ljava/lang/Runnable;)Z

    .line 96
    .line 97
    .line 98
    return-void

    .line 99
    :cond_4
    iget-object v1, p0, Ld0/D;->g0:Ld0/a0;

    .line 100
    .line 101
    iget v2, v1, Ld0/a0;->e:I

    .line 102
    .line 103
    const/4 v4, 0x3

    .line 104
    if-eq v2, v4, :cond_5

    .line 105
    .line 106
    const/4 v5, 0x4

    .line 107
    if-ne v2, v5, :cond_6

    .line 108
    .line 109
    invoke-virtual {v3}, LV/T;->p()Z

    .line 110
    .line 111
    .line 112
    move-result v2

    .line 113
    if-nez v2, :cond_6

    .line 114
    .line 115
    :cond_5
    iget-object v1, p0, Ld0/D;->g0:Ld0/a0;

    .line 116
    .line 117
    const/4 v2, 0x2

    .line 118
    invoke-virtual {v1, v2}, Ld0/a0;->g(I)Ld0/a0;

    .line 119
    .line 120
    .line 121
    move-result-object v1

    .line 122
    :cond_6
    invoke-virtual {p0}, Ld0/D;->x()I

    .line 123
    .line 124
    .line 125
    move-result v7

    .line 126
    invoke-virtual {p0, v3, p1, p2, p3}, Ld0/D;->L(LV/T;IJ)Landroid/util/Pair;

    .line 127
    .line 128
    .line 129
    move-result-object v2

    .line 130
    invoke-virtual {p0, v1, v3, v2}, Ld0/D;->K(Ld0/a0;LV/T;Landroid/util/Pair;)Ld0/a0;

    .line 131
    .line 132
    .line 133
    move-result-object v1

    .line 134
    invoke-static {p2, p3}, LY/x;->L(J)J

    .line 135
    .line 136
    .line 137
    move-result-wide v5

    .line 138
    iget-object v2, p0, Ld0/D;->k:Ld0/I;

    .line 139
    .line 140
    iget-object v2, v2, Ld0/I;->o:LY/u;

    .line 141
    .line 142
    new-instance v8, Ld0/H;

    .line 143
    .line 144
    invoke-direct {v8, v3, p1, v5, v6}, Ld0/H;-><init>(LV/T;IJ)V

    .line 145
    .line 146
    .line 147
    invoke-virtual {v2, v4, v8}, LY/u;->a(ILjava/lang/Object;)LY/t;

    .line 148
    .line 149
    .line 150
    move-result-object v0

    .line 151
    invoke-virtual {v0}, LY/t;->b()V

    .line 152
    .line 153
    .line 154
    invoke-virtual {p0, v1}, Ld0/D;->A(Ld0/a0;)J

    .line 155
    .line 156
    .line 157
    move-result-wide v5

    .line 158
    const/4 v2, 0x0

    .line 159
    const/4 v3, 0x1

    .line 160
    const/4 v4, 0x1

    .line 161
    move-object v0, p0

    .line 162
    move v8, p4

    .line 163
    invoke-virtual/range {v0 .. v8}, Ld0/D;->b0(Ld0/a0;IZIJIZ)V

    .line 164
    .line 165
    .line 166
    return-void
.end method

.method public final q()LV/C;
    .locals 5

    .line 1
    invoke-virtual {p0}, Ld0/D;->B()LV/T;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0}, LV/T;->p()Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    if-eqz v1, :cond_0

    .line 10
    .line 11
    iget-object v0, p0, Ld0/D;->f0:LV/C;

    .line 12
    .line 13
    return-object v0

    .line 14
    :cond_0
    invoke-virtual {p0}, Ld0/D;->x()I

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    iget-object v2, p0, LB0/e;->a:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast v2, LV/S;

    .line 21
    .line 22
    const-wide/16 v3, 0x0

    .line 23
    .line 24
    invoke-virtual {v0, v1, v2, v3, v4}, LV/T;->m(ILV/S;J)LV/S;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    iget-object v0, v0, LV/S;->c:LV/z;

    .line 29
    .line 30
    iget-object v1, p0, Ld0/D;->f0:LV/C;

    .line 31
    .line 32
    invoke-virtual {v1}, LV/C;->a()LV/B;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    iget-object v0, v0, LV/z;->d:LV/C;

    .line 37
    .line 38
    if-nez v0, :cond_1

    .line 39
    .line 40
    goto/16 :goto_1

    .line 41
    .line 42
    :cond_1
    iget-object v2, v0, LV/C;->a:Ljava/lang/CharSequence;

    .line 43
    .line 44
    if-eqz v2, :cond_2

    .line 45
    .line 46
    iput-object v2, v1, LV/B;->a:Ljava/lang/CharSequence;

    .line 47
    .line 48
    :cond_2
    iget-object v2, v0, LV/C;->b:Ljava/lang/CharSequence;

    .line 49
    .line 50
    if-eqz v2, :cond_3

    .line 51
    .line 52
    iput-object v2, v1, LV/B;->b:Ljava/lang/CharSequence;

    .line 53
    .line 54
    :cond_3
    iget-object v2, v0, LV/C;->c:Ljava/lang/CharSequence;

    .line 55
    .line 56
    if-eqz v2, :cond_4

    .line 57
    .line 58
    iput-object v2, v1, LV/B;->c:Ljava/lang/CharSequence;

    .line 59
    .line 60
    :cond_4
    iget-object v2, v0, LV/C;->d:Ljava/lang/CharSequence;

    .line 61
    .line 62
    if-eqz v2, :cond_5

    .line 63
    .line 64
    iput-object v2, v1, LV/B;->d:Ljava/lang/CharSequence;

    .line 65
    .line 66
    :cond_5
    iget-object v2, v0, LV/C;->e:Ljava/lang/CharSequence;

    .line 67
    .line 68
    if-eqz v2, :cond_6

    .line 69
    .line 70
    iput-object v2, v1, LV/B;->e:Ljava/lang/CharSequence;

    .line 71
    .line 72
    :cond_6
    iget-object v2, v0, LV/C;->f:[B

    .line 73
    .line 74
    if-eqz v2, :cond_8

    .line 75
    .line 76
    if-nez v2, :cond_7

    .line 77
    .line 78
    const/4 v2, 0x0

    .line 79
    goto :goto_0

    .line 80
    :cond_7
    invoke-virtual {v2}, [B->clone()Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object v2

    .line 84
    check-cast v2, [B

    .line 85
    .line 86
    :goto_0
    iput-object v2, v1, LV/B;->f:[B

    .line 87
    .line 88
    iget-object v2, v0, LV/C;->g:Ljava/lang/Integer;

    .line 89
    .line 90
    iput-object v2, v1, LV/B;->g:Ljava/lang/Integer;

    .line 91
    .line 92
    :cond_8
    iget-object v2, v0, LV/C;->h:Ljava/lang/Integer;

    .line 93
    .line 94
    if-eqz v2, :cond_9

    .line 95
    .line 96
    iput-object v2, v1, LV/B;->h:Ljava/lang/Integer;

    .line 97
    .line 98
    :cond_9
    iget-object v2, v0, LV/C;->i:Ljava/lang/Integer;

    .line 99
    .line 100
    if-eqz v2, :cond_a

    .line 101
    .line 102
    iput-object v2, v1, LV/B;->i:Ljava/lang/Integer;

    .line 103
    .line 104
    :cond_a
    iget-object v2, v0, LV/C;->j:Ljava/lang/Integer;

    .line 105
    .line 106
    if-eqz v2, :cond_b

    .line 107
    .line 108
    iput-object v2, v1, LV/B;->j:Ljava/lang/Integer;

    .line 109
    .line 110
    :cond_b
    iget-object v2, v0, LV/C;->k:Ljava/lang/Boolean;

    .line 111
    .line 112
    if-eqz v2, :cond_c

    .line 113
    .line 114
    iput-object v2, v1, LV/B;->k:Ljava/lang/Boolean;

    .line 115
    .line 116
    :cond_c
    iget-object v2, v0, LV/C;->l:Ljava/lang/Integer;

    .line 117
    .line 118
    if-eqz v2, :cond_d

    .line 119
    .line 120
    iput-object v2, v1, LV/B;->l:Ljava/lang/Integer;

    .line 121
    .line 122
    :cond_d
    iget-object v2, v0, LV/C;->m:Ljava/lang/Integer;

    .line 123
    .line 124
    if-eqz v2, :cond_e

    .line 125
    .line 126
    iput-object v2, v1, LV/B;->l:Ljava/lang/Integer;

    .line 127
    .line 128
    :cond_e
    iget-object v2, v0, LV/C;->n:Ljava/lang/Integer;

    .line 129
    .line 130
    if-eqz v2, :cond_f

    .line 131
    .line 132
    iput-object v2, v1, LV/B;->m:Ljava/lang/Integer;

    .line 133
    .line 134
    :cond_f
    iget-object v2, v0, LV/C;->o:Ljava/lang/Integer;

    .line 135
    .line 136
    if-eqz v2, :cond_10

    .line 137
    .line 138
    iput-object v2, v1, LV/B;->n:Ljava/lang/Integer;

    .line 139
    .line 140
    :cond_10
    iget-object v2, v0, LV/C;->p:Ljava/lang/Integer;

    .line 141
    .line 142
    if-eqz v2, :cond_11

    .line 143
    .line 144
    iput-object v2, v1, LV/B;->o:Ljava/lang/Integer;

    .line 145
    .line 146
    :cond_11
    iget-object v2, v0, LV/C;->q:Ljava/lang/Integer;

    .line 147
    .line 148
    if-eqz v2, :cond_12

    .line 149
    .line 150
    iput-object v2, v1, LV/B;->p:Ljava/lang/Integer;

    .line 151
    .line 152
    :cond_12
    iget-object v2, v0, LV/C;->r:Ljava/lang/Integer;

    .line 153
    .line 154
    if-eqz v2, :cond_13

    .line 155
    .line 156
    iput-object v2, v1, LV/B;->q:Ljava/lang/Integer;

    .line 157
    .line 158
    :cond_13
    iget-object v2, v0, LV/C;->s:Ljava/lang/CharSequence;

    .line 159
    .line 160
    if-eqz v2, :cond_14

    .line 161
    .line 162
    iput-object v2, v1, LV/B;->r:Ljava/lang/CharSequence;

    .line 163
    .line 164
    :cond_14
    iget-object v2, v0, LV/C;->t:Ljava/lang/CharSequence;

    .line 165
    .line 166
    if-eqz v2, :cond_15

    .line 167
    .line 168
    iput-object v2, v1, LV/B;->s:Ljava/lang/CharSequence;

    .line 169
    .line 170
    :cond_15
    iget-object v2, v0, LV/C;->u:Ljava/lang/CharSequence;

    .line 171
    .line 172
    if-eqz v2, :cond_16

    .line 173
    .line 174
    iput-object v2, v1, LV/B;->t:Ljava/lang/CharSequence;

    .line 175
    .line 176
    :cond_16
    iget-object v2, v0, LV/C;->v:Ljava/lang/Integer;

    .line 177
    .line 178
    if-eqz v2, :cond_17

    .line 179
    .line 180
    iput-object v2, v1, LV/B;->u:Ljava/lang/Integer;

    .line 181
    .line 182
    :cond_17
    iget-object v2, v0, LV/C;->w:Ljava/lang/Integer;

    .line 183
    .line 184
    if-eqz v2, :cond_18

    .line 185
    .line 186
    iput-object v2, v1, LV/B;->v:Ljava/lang/Integer;

    .line 187
    .line 188
    :cond_18
    iget-object v2, v0, LV/C;->x:Ljava/lang/CharSequence;

    .line 189
    .line 190
    if-eqz v2, :cond_19

    .line 191
    .line 192
    iput-object v2, v1, LV/B;->w:Ljava/lang/CharSequence;

    .line 193
    .line 194
    :cond_19
    iget-object v2, v0, LV/C;->y:Ljava/lang/CharSequence;

    .line 195
    .line 196
    if-eqz v2, :cond_1a

    .line 197
    .line 198
    iput-object v2, v1, LV/B;->x:Ljava/lang/CharSequence;

    .line 199
    .line 200
    :cond_1a
    iget-object v2, v0, LV/C;->z:Ljava/lang/Integer;

    .line 201
    .line 202
    if-eqz v2, :cond_1b

    .line 203
    .line 204
    iput-object v2, v1, LV/B;->y:Ljava/lang/Integer;

    .line 205
    .line 206
    :cond_1b
    iget-object v0, v0, LV/C;->A:LG1/G;

    .line 207
    .line 208
    invoke-virtual {v0}, Ljava/util/AbstractCollection;->isEmpty()Z

    .line 209
    .line 210
    .line 211
    move-result v2

    .line 212
    if-nez v2, :cond_1c

    .line 213
    .line 214
    invoke-static {v0}, LG1/G;->j(Ljava/util/Collection;)LG1/G;

    .line 215
    .line 216
    .line 217
    move-result-object v0

    .line 218
    iput-object v0, v1, LV/B;->z:LG1/G;

    .line 219
    .line 220
    :cond_1c
    :goto_1
    new-instance v0, LV/C;

    .line 221
    .line 222
    invoke-direct {v0, v1}, LV/C;-><init>(LV/B;)V

    .line 223
    .line 224
    .line 225
    return-object v0
.end method

.method public final r()V
    .locals 1

    .line 1
    invoke-virtual {p0}, Ld0/D;->d0()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Ld0/D;->Q()V

    .line 5
    .line 6
    .line 7
    const/4 v0, 0x0

    .line 8
    invoke-virtual {p0, v0}, Ld0/D;->X(Ljava/lang/Object;)V

    .line 9
    .line 10
    .line 11
    const/4 v0, 0x0

    .line 12
    invoke-virtual {p0, v0, v0}, Ld0/D;->M(II)V

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method public final s(Ljava/util/List;)Ljava/util/ArrayList;
    .locals 4

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 8
    .line 9
    .line 10
    move-result v2

    .line 11
    if-ge v1, v2, :cond_0

    .line 12
    .line 13
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    check-cast v2, LV/z;

    .line 18
    .line 19
    iget-object v3, p0, Ld0/D;->q:Ln0/z;

    .line 20
    .line 21
    invoke-interface {v3, v2}, Ln0/z;->c(LV/z;)Ln0/a;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    add-int/lit8 v1, v1, 0x1

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_0
    return-object v0
.end method

.method public final setImageOutput(Landroidx/media3/exoplayer/image/ImageOutput;)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Ld0/D;->d0()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x4

    .line 5
    const/16 v1, 0xf

    .line 6
    .line 7
    invoke-virtual {p0, v0, v1, p1}, Ld0/D;->R(IILjava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public final t(Ld0/c0;)Ld0/d0;
    .locals 9

    .line 1
    iget-object v0, p0, Ld0/D;->g0:Ld0/a0;

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Ld0/D;->D(Ld0/a0;)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    new-instance v8, Ld0/d0;

    .line 8
    .line 9
    iget-object v1, p0, Ld0/D;->g0:Ld0/a0;

    .line 10
    .line 11
    iget-object v4, v1, Ld0/a0;->a:LV/T;

    .line 12
    .line 13
    const/4 v1, -0x1

    .line 14
    if-ne v0, v1, :cond_0

    .line 15
    .line 16
    const/4 v0, 0x0

    .line 17
    const/4 v5, 0x0

    .line 18
    goto :goto_0

    .line 19
    :cond_0
    move v5, v0

    .line 20
    :goto_0
    iget-object v2, p0, Ld0/D;->k:Ld0/I;

    .line 21
    .line 22
    iget-object v7, v2, Ld0/I;->q:Landroid/os/Looper;

    .line 23
    .line 24
    iget-object v6, p0, Ld0/D;->x:LY/s;

    .line 25
    .line 26
    move-object v1, v8

    .line 27
    move-object v3, p1

    .line 28
    invoke-direct/range {v1 .. v7}, Ld0/d0;-><init>(Ld0/b0;Ld0/c0;LV/T;ILY/s;Landroid/os/Looper;)V

    .line 29
    .line 30
    .line 31
    return-object v8
.end method

.method public final u(Ld0/a0;)J
    .locals 7

    .line 1
    iget-object v0, p1, Ld0/a0;->b:Ln0/A;

    .line 2
    .line 3
    invoke-virtual {v0}, Ln0/A;->b()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_1

    .line 8
    .line 9
    iget-object v0, p1, Ld0/a0;->b:Ln0/A;

    .line 10
    .line 11
    iget-object v0, v0, Ln0/A;->a:Ljava/lang/Object;

    .line 12
    .line 13
    iget-object v1, p1, Ld0/a0;->a:LV/T;

    .line 14
    .line 15
    iget-object v2, p0, Ld0/D;->n:LV/Q;

    .line 16
    .line 17
    invoke-virtual {v1, v0, v2}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 18
    .line 19
    .line 20
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    iget-wide v5, p1, Ld0/a0;->c:J

    .line 26
    .line 27
    cmp-long v0, v5, v3

    .line 28
    .line 29
    if-nez v0, :cond_0

    .line 30
    .line 31
    invoke-virtual {p0, p1}, Ld0/D;->D(Ld0/a0;)I

    .line 32
    .line 33
    .line 34
    move-result p1

    .line 35
    const-wide/16 v2, 0x0

    .line 36
    .line 37
    iget-object v0, p0, LB0/e;->a:Ljava/lang/Object;

    .line 38
    .line 39
    check-cast v0, LV/S;

    .line 40
    .line 41
    invoke-virtual {v1, p1, v0, v2, v3}, LV/T;->m(ILV/S;J)LV/S;

    .line 42
    .line 43
    .line 44
    move-result-object p1

    .line 45
    iget-wide v0, p1, LV/S;->l:J

    .line 46
    .line 47
    invoke-static {v0, v1}, LY/x;->W(J)J

    .line 48
    .line 49
    .line 50
    move-result-wide v0

    .line 51
    goto :goto_0

    .line 52
    :cond_0
    iget-wide v0, v2, LV/Q;->e:J

    .line 53
    .line 54
    invoke-static {v0, v1}, LY/x;->W(J)J

    .line 55
    .line 56
    .line 57
    move-result-wide v0

    .line 58
    invoke-static {v5, v6}, LY/x;->W(J)J

    .line 59
    .line 60
    .line 61
    move-result-wide v2

    .line 62
    add-long/2addr v0, v2

    .line 63
    :goto_0
    return-wide v0

    .line 64
    :cond_1
    invoke-virtual {p0, p1}, Ld0/D;->A(Ld0/a0;)J

    .line 65
    .line 66
    .line 67
    move-result-wide v0

    .line 68
    invoke-static {v0, v1}, LY/x;->W(J)J

    .line 69
    .line 70
    .line 71
    move-result-wide v0

    .line 72
    return-wide v0
.end method

.method public final v()I
    .locals 1

    .line 1
    invoke-virtual {p0}, Ld0/D;->d0()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Ld0/D;->J()Z

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    iget-object v0, p0, Ld0/D;->g0:Ld0/a0;

    .line 11
    .line 12
    iget-object v0, v0, Ld0/a0;->b:Ln0/A;

    .line 13
    .line 14
    iget v0, v0, Ln0/A;->b:I

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    const/4 v0, -0x1

    .line 18
    :goto_0
    return v0
.end method

.method public final w()I
    .locals 1

    .line 1
    invoke-virtual {p0}, Ld0/D;->d0()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Ld0/D;->J()Z

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    iget-object v0, p0, Ld0/D;->g0:Ld0/a0;

    .line 11
    .line 12
    iget-object v0, v0, Ld0/a0;->b:Ln0/A;

    .line 13
    .line 14
    iget v0, v0, Ln0/A;->c:I

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    const/4 v0, -0x1

    .line 18
    :goto_0
    return v0
.end method

.method public final x()I
    .locals 2

    .line 1
    invoke-virtual {p0}, Ld0/D;->d0()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Ld0/D;->g0:Ld0/a0;

    .line 5
    .line 6
    invoke-virtual {p0, v0}, Ld0/D;->D(Ld0/a0;)I

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    const/4 v1, -0x1

    .line 11
    if-ne v0, v1, :cond_0

    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    :cond_0
    return v0
.end method

.method public final y()I
    .locals 2

    .line 1
    invoke-virtual {p0}, Ld0/D;->d0()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Ld0/D;->g0:Ld0/a0;

    .line 5
    .line 6
    iget-object v0, v0, Ld0/a0;->a:LV/T;

    .line 7
    .line 8
    invoke-virtual {v0}, LV/T;->p()Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    if-eqz v0, :cond_0

    .line 13
    .line 14
    const/4 v0, 0x0

    .line 15
    return v0

    .line 16
    :cond_0
    iget-object v0, p0, Ld0/D;->g0:Ld0/a0;

    .line 17
    .line 18
    iget-object v1, v0, Ld0/a0;->a:LV/T;

    .line 19
    .line 20
    iget-object v0, v0, Ld0/a0;->b:Ln0/A;

    .line 21
    .line 22
    iget-object v0, v0, Ln0/A;->a:Ljava/lang/Object;

    .line 23
    .line 24
    invoke-virtual {v1, v0}, LV/T;->b(Ljava/lang/Object;)I

    .line 25
    .line 26
    .line 27
    move-result v0

    .line 28
    return v0
.end method

.method public final z()J
    .locals 2

    .line 1
    invoke-virtual {p0}, Ld0/D;->d0()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Ld0/D;->g0:Ld0/a0;

    .line 5
    .line 6
    invoke-virtual {p0, v0}, Ld0/D;->A(Ld0/a0;)J

    .line 7
    .line 8
    .line 9
    move-result-wide v0

    .line 10
    invoke-static {v0, v1}, LY/x;->W(J)J

    .line 11
    .line 12
    .line 13
    move-result-wide v0

    .line 14
    return-wide v0
.end method
