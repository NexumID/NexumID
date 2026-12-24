.class public final Ln1/j;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lx1/c;

.field public final c:LM1/h;

.field public final d:LB1/j;

.field public final e:Lm2/c;

.field public final f:LE/o;

.field public final g:Ln1/b;

.field public final h:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lx1/c;LM1/h;LM1/h;LM1/h;Ln1/b;LB1/j;)V
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p7

    .line 4
    .line 5
    const/4 v2, 0x3

    .line 6
    const/4 v3, 0x4

    .line 7
    const/4 v4, 0x5

    .line 8
    const/4 v5, 0x2

    .line 9
    const/4 v6, 0x1

    .line 10
    const/4 v7, 0x0

    .line 11
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 12
    .line 13
    .line 14
    move-object/from16 v8, p1

    .line 15
    .line 16
    iput-object v8, v0, Ln1/j;->a:Landroid/content/Context;

    .line 17
    .line 18
    move-object/from16 v8, p2

    .line 19
    .line 20
    iput-object v8, v0, Ln1/j;->b:Lx1/c;

    .line 21
    .line 22
    move-object/from16 v8, p3

    .line 23
    .line 24
    iput-object v8, v0, Ln1/j;->c:LM1/h;

    .line 25
    .line 26
    iput-object v1, v0, Ln1/j;->d:LB1/j;

    .line 27
    .line 28
    new-instance v8, Li2/g0;

    .line 29
    .line 30
    const/4 v9, 0x0

    .line 31
    invoke-direct {v8, v9}, Li2/U;-><init>(Li2/S;)V

    .line 32
    .line 33
    .line 34
    sget-object v10, Li2/C;->a:Lo2/e;

    .line 35
    .line 36
    sget-object v10, Lm2/n;->a:Lj2/c;

    .line 37
    .line 38
    iget-object v10, v10, Lj2/c;->l:Lj2/c;

    .line 39
    .line 40
    invoke-static {v8, v10}, Ly2/d;->F(LQ1/g;LQ1/i;)LQ1/i;

    .line 41
    .line 42
    .line 43
    move-result-object v8

    .line 44
    new-instance v10, Ln1/i;

    .line 45
    .line 46
    invoke-direct {v10, v0}, Ln1/i;-><init>(Ln1/j;)V

    .line 47
    .line 48
    .line 49
    invoke-interface {v8, v10}, LQ1/i;->k(LQ1/i;)LQ1/i;

    .line 50
    .line 51
    .line 52
    move-result-object v8

    .line 53
    new-instance v10, Lm2/c;

    .line 54
    .line 55
    sget-object v11, Li2/p;->h:Li2/p;

    .line 56
    .line 57
    invoke-interface {v8, v11}, LQ1/i;->l(LQ1/h;)LQ1/g;

    .line 58
    .line 59
    .line 60
    move-result-object v11

    .line 61
    if-eqz v11, :cond_0

    .line 62
    .line 63
    goto :goto_0

    .line 64
    :cond_0
    new-instance v11, Li2/U;

    .line 65
    .line 66
    invoke-direct {v11, v9}, Li2/U;-><init>(Li2/S;)V

    .line 67
    .line 68
    .line 69
    invoke-interface {v8, v11}, LQ1/i;->k(LQ1/i;)LQ1/i;

    .line 70
    .line 71
    .line 72
    move-result-object v8

    .line 73
    :goto_0
    invoke-direct {v10, v8}, Lm2/c;-><init>(LQ1/i;)V

    .line 74
    .line 75
    .line 76
    iput-object v10, v0, Ln1/j;->e:Lm2/c;

    .line 77
    .line 78
    new-instance v8, LB1/m;

    .line 79
    .line 80
    invoke-direct {v8, v0}, LB1/m;-><init>(Ln1/j;)V

    .line 81
    .line 82
    .line 83
    new-instance v9, LE/o;

    .line 84
    .line 85
    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    .line 86
    .line 87
    .line 88
    iput-object v0, v9, LE/o;->g:Ljava/lang/Object;

    .line 89
    .line 90
    iput-object v8, v9, LE/o;->h:Ljava/lang/Object;

    .line 91
    .line 92
    sget v10, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 93
    .line 94
    const/16 v11, 0x1a

    .line 95
    .line 96
    if-lt v10, v11, :cond_4

    .line 97
    .line 98
    sget-boolean v12, LB1/a;->a:Z

    .line 99
    .line 100
    if-eqz v12, :cond_1

    .line 101
    .line 102
    goto :goto_2

    .line 103
    :cond_1
    if-eq v10, v11, :cond_3

    .line 104
    .line 105
    const/16 v11, 0x1b

    .line 106
    .line 107
    if-ne v10, v11, :cond_2

    .line 108
    .line 109
    goto :goto_1

    .line 110
    :cond_2
    new-instance v10, LB1/k;

    .line 111
    .line 112
    invoke-direct {v10, v6}, LB1/k;-><init>(Z)V

    .line 113
    .line 114
    .line 115
    goto :goto_3

    .line 116
    :cond_3
    :goto_1
    new-instance v10, LB1/l;

    .line 117
    .line 118
    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    .line 119
    .line 120
    .line 121
    goto :goto_3

    .line 122
    :cond_4
    sget-boolean v10, LB1/a;->a:Z

    .line 123
    .line 124
    :goto_2
    new-instance v10, LB1/k;

    .line 125
    .line 126
    invoke-direct {v10, v7}, LB1/k;-><init>(Z)V

    .line 127
    .line 128
    .line 129
    :goto_3
    iput-object v10, v9, LE/o;->i:Ljava/lang/Object;

    .line 130
    .line 131
    iput-object v9, v0, Ln1/j;->f:LE/o;

    .line 132
    .line 133
    new-instance v10, LB/g;

    .line 134
    .line 135
    move-object/from16 v11, p6

    .line 136
    .line 137
    invoke-direct {v10, v11}, LB/g;-><init>(Ln1/b;)V

    .line 138
    .line 139
    .line 140
    new-instance v11, Lu1/a;

    .line 141
    .line 142
    invoke-direct {v11, v5}, Lu1/a;-><init>(I)V

    .line 143
    .line 144
    .line 145
    const-class v12, Lq2/n;

    .line 146
    .line 147
    invoke-virtual {v10, v11, v12}, LB/g;->c(Lu1/a;Ljava/lang/Class;)V

    .line 148
    .line 149
    .line 150
    new-instance v11, Lu1/a;

    .line 151
    .line 152
    invoke-direct {v11, v4}, Lu1/a;-><init>(I)V

    .line 153
    .line 154
    .line 155
    const-class v12, Ljava/lang/String;

    .line 156
    .line 157
    invoke-virtual {v10, v11, v12}, LB/g;->c(Lu1/a;Ljava/lang/Class;)V

    .line 158
    .line 159
    .line 160
    new-instance v11, Lu1/a;

    .line 161
    .line 162
    invoke-direct {v11, v6}, Lu1/a;-><init>(I)V

    .line 163
    .line 164
    .line 165
    const-class v12, Landroid/net/Uri;

    .line 166
    .line 167
    invoke-virtual {v10, v11, v12}, LB/g;->c(Lu1/a;Ljava/lang/Class;)V

    .line 168
    .line 169
    .line 170
    new-instance v11, Lu1/a;

    .line 171
    .line 172
    invoke-direct {v11, v3}, Lu1/a;-><init>(I)V

    .line 173
    .line 174
    .line 175
    invoke-virtual {v10, v11, v12}, LB/g;->c(Lu1/a;Ljava/lang/Class;)V

    .line 176
    .line 177
    .line 178
    new-instance v11, Lu1/a;

    .line 179
    .line 180
    invoke-direct {v11, v2}, Lu1/a;-><init>(I)V

    .line 181
    .line 182
    .line 183
    const-class v13, Ljava/lang/Integer;

    .line 184
    .line 185
    invoke-virtual {v10, v11, v13}, LB/g;->c(Lu1/a;Ljava/lang/Class;)V

    .line 186
    .line 187
    .line 188
    new-instance v11, Lu1/a;

    .line 189
    .line 190
    invoke-direct {v11, v7}, Lu1/a;-><init>(I)V

    .line 191
    .line 192
    .line 193
    const-class v13, [B

    .line 194
    .line 195
    invoke-virtual {v10, v11, v13}, LB/g;->c(Lu1/a;Ljava/lang/Class;)V

    .line 196
    .line 197
    .line 198
    new-instance v11, Lt1/c;

    .line 199
    .line 200
    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    .line 201
    .line 202
    .line 203
    iget-object v13, v10, LB/g;->j:Ljava/lang/Object;

    .line 204
    .line 205
    check-cast v13, Ljava/util/ArrayList;

    .line 206
    .line 207
    new-instance v14, LM1/e;

    .line 208
    .line 209
    invoke-direct {v14, v11, v12}, LM1/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 210
    .line 211
    .line 212
    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 213
    .line 214
    .line 215
    new-instance v11, Lt1/a;

    .line 216
    .line 217
    iget-boolean v14, v1, LB1/j;->a:Z

    .line 218
    .line 219
    invoke-direct {v11, v14}, Lt1/a;-><init>(Z)V

    .line 220
    .line 221
    .line 222
    new-instance v14, LM1/e;

    .line 223
    .line 224
    const-class v15, Ljava/io/File;

    .line 225
    .line 226
    invoke-direct {v14, v11, v15}, LM1/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 227
    .line 228
    .line 229
    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 230
    .line 231
    .line 232
    new-instance v11, Lr1/i;

    .line 233
    .line 234
    iget-boolean v14, v1, LB1/j;->c:Z

    .line 235
    .line 236
    move-object/from16 v5, p4

    .line 237
    .line 238
    move-object/from16 v6, p5

    .line 239
    .line 240
    invoke-direct {v11, v6, v5, v14}, Lr1/i;-><init>(LM1/h;LM1/h;Z)V

    .line 241
    .line 242
    .line 243
    invoke-virtual {v10, v11, v12}, LB/g;->b(Lr1/f;Ljava/lang/Class;)V

    .line 244
    .line 245
    .line 246
    new-instance v5, Lr1/a;

    .line 247
    .line 248
    invoke-direct {v5, v4}, Lr1/a;-><init>(I)V

    .line 249
    .line 250
    .line 251
    invoke-virtual {v10, v5, v15}, LB/g;->b(Lr1/f;Ljava/lang/Class;)V

    .line 252
    .line 253
    .line 254
    new-instance v4, Lr1/a;

    .line 255
    .line 256
    invoke-direct {v4, v7}, Lr1/a;-><init>(I)V

    .line 257
    .line 258
    .line 259
    invoke-virtual {v10, v4, v12}, LB/g;->b(Lr1/f;Ljava/lang/Class;)V

    .line 260
    .line 261
    .line 262
    new-instance v4, Lr1/a;

    .line 263
    .line 264
    invoke-direct {v4, v2}, Lr1/a;-><init>(I)V

    .line 265
    .line 266
    .line 267
    invoke-virtual {v10, v4, v12}, LB/g;->b(Lr1/f;Ljava/lang/Class;)V

    .line 268
    .line 269
    .line 270
    new-instance v2, Lr1/a;

    .line 271
    .line 272
    const/4 v4, 0x6

    .line 273
    invoke-direct {v2, v4}, Lr1/a;-><init>(I)V

    .line 274
    .line 275
    .line 276
    invoke-virtual {v10, v2, v12}, LB/g;->b(Lr1/f;Ljava/lang/Class;)V

    .line 277
    .line 278
    .line 279
    new-instance v2, Lr1/a;

    .line 280
    .line 281
    invoke-direct {v2, v3}, Lr1/a;-><init>(I)V

    .line 282
    .line 283
    .line 284
    const-class v3, Landroid/graphics/drawable/Drawable;

    .line 285
    .line 286
    invoke-virtual {v10, v2, v3}, LB/g;->b(Lr1/f;Ljava/lang/Class;)V

    .line 287
    .line 288
    .line 289
    new-instance v2, Lr1/a;

    .line 290
    .line 291
    const/4 v3, 0x1

    .line 292
    invoke-direct {v2, v3}, Lr1/a;-><init>(I)V

    .line 293
    .line 294
    .line 295
    const-class v3, Landroid/graphics/Bitmap;

    .line 296
    .line 297
    invoke-virtual {v10, v2, v3}, LB/g;->b(Lr1/f;Ljava/lang/Class;)V

    .line 298
    .line 299
    .line 300
    new-instance v2, Lr1/a;

    .line 301
    .line 302
    const/4 v3, 0x2

    .line 303
    invoke-direct {v2, v3}, Lr1/a;-><init>(I)V

    .line 304
    .line 305
    .line 306
    const-class v3, Ljava/nio/ByteBuffer;

    .line 307
    .line 308
    invoke-virtual {v10, v2, v3}, LB/g;->b(Lr1/f;Ljava/lang/Class;)V

    .line 309
    .line 310
    .line 311
    new-instance v2, Lo1/c;

    .line 312
    .line 313
    iget v3, v1, LB1/j;->d:I

    .line 314
    .line 315
    iget-object v1, v1, LB1/j;->e:Lo1/j;

    .line 316
    .line 317
    invoke-direct {v2, v3, v1}, Lo1/c;-><init>(ILo1/j;)V

    .line 318
    .line 319
    .line 320
    iget-object v1, v10, LB/g;->l:Ljava/lang/Object;

    .line 321
    .line 322
    check-cast v1, Ljava/util/ArrayList;

    .line 323
    .line 324
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 325
    .line 326
    .line 327
    new-instance v2, Ln1/b;

    .line 328
    .line 329
    iget-object v3, v10, LB/g;->h:Ljava/lang/Object;

    .line 330
    .line 331
    check-cast v3, Ljava/util/ArrayList;

    .line 332
    .line 333
    invoke-static {v3}, Ly2/d;->M(Ljava/util/ArrayList;)Ljava/util/List;

    .line 334
    .line 335
    .line 336
    move-result-object v3

    .line 337
    iget-object v4, v10, LB/g;->i:Ljava/lang/Object;

    .line 338
    .line 339
    check-cast v4, Ljava/util/ArrayList;

    .line 340
    .line 341
    invoke-static {v4}, Ly2/d;->M(Ljava/util/ArrayList;)Ljava/util/List;

    .line 342
    .line 343
    .line 344
    move-result-object v4

    .line 345
    invoke-static {v13}, Ly2/d;->M(Ljava/util/ArrayList;)Ljava/util/List;

    .line 346
    .line 347
    .line 348
    move-result-object v5

    .line 349
    iget-object v6, v10, LB/g;->k:Ljava/lang/Object;

    .line 350
    .line 351
    check-cast v6, Ljava/util/ArrayList;

    .line 352
    .line 353
    invoke-static {v6}, Ly2/d;->M(Ljava/util/ArrayList;)Ljava/util/List;

    .line 354
    .line 355
    .line 356
    move-result-object v6

    .line 357
    invoke-static {v1}, Ly2/d;->M(Ljava/util/ArrayList;)Ljava/util/List;

    .line 358
    .line 359
    .line 360
    move-result-object v1

    .line 361
    move-object/from16 p1, v2

    .line 362
    .line 363
    move-object/from16 p2, v3

    .line 364
    .line 365
    move-object/from16 p3, v4

    .line 366
    .line 367
    move-object/from16 p4, v5

    .line 368
    .line 369
    move-object/from16 p5, v6

    .line 370
    .line 371
    move-object/from16 p6, v1

    .line 372
    .line 373
    invoke-direct/range {p1 .. p6}, Ln1/b;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    .line 374
    .line 375
    .line 376
    iput-object v2, v0, Ln1/j;->g:Ln1/b;

    .line 377
    .line 378
    new-instance v1, Ls1/h;

    .line 379
    .line 380
    invoke-direct {v1, v0, v8, v9}, Ls1/h;-><init>(Ln1/j;LB1/m;LE/o;)V

    .line 381
    .line 382
    .line 383
    invoke-static {v3, v1}, LN1/i;->G0(Ljava/util/List;Ljava/lang/Object;)Ljava/util/ArrayList;

    .line 384
    .line 385
    .line 386
    move-result-object v1

    .line 387
    iput-object v1, v0, Ln1/j;->h:Ljava/util/ArrayList;

    .line 388
    .line 389
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 390
    .line 391
    invoke-direct {v1, v7}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 392
    .line 393
    .line 394
    return-void
.end method

.method public static final a(Ln1/j;Lx1/i;LS1/c;)Ljava/lang/Object;
    .locals 21

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v0, p1

    .line 4
    .line 5
    move-object/from16 v2, p2

    .line 6
    .line 7
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    instance-of v3, v2, Ln1/g;

    .line 11
    .line 12
    if-eqz v3, :cond_0

    .line 13
    .line 14
    move-object v3, v2

    .line 15
    check-cast v3, Ln1/g;

    .line 16
    .line 17
    iget v4, v3, Ln1/g;->q:I

    .line 18
    .line 19
    const/high16 v5, -0x80000000

    .line 20
    .line 21
    and-int v6, v4, v5

    .line 22
    .line 23
    if-eqz v6, :cond_0

    .line 24
    .line 25
    sub-int/2addr v4, v5

    .line 26
    iput v4, v3, Ln1/g;->q:I

    .line 27
    .line 28
    :goto_0
    move-object v8, v3

    .line 29
    goto :goto_1

    .line 30
    :cond_0
    new-instance v3, Ln1/g;

    .line 31
    .line 32
    invoke-direct {v3, v1, v2}, Ln1/g;-><init>(Ln1/j;LS1/c;)V

    .line 33
    .line 34
    .line 35
    goto :goto_0

    .line 36
    :goto_1
    iget-object v2, v8, Ln1/g;->o:Ljava/lang/Object;

    .line 37
    .line 38
    sget-object v9, LR1/a;->g:LR1/a;

    .line 39
    .line 40
    iget v3, v8, Ln1/g;->q:I

    .line 41
    .line 42
    const/4 v10, 0x3

    .line 43
    const/4 v11, 0x2

    .line 44
    const/4 v12, 0x1

    .line 45
    const/4 v13, 0x0

    .line 46
    if-eqz v3, :cond_4

    .line 47
    .line 48
    if-eq v3, v12, :cond_3

    .line 49
    .line 50
    if-eq v3, v11, :cond_2

    .line 51
    .line 52
    if-ne v3, v10, :cond_1

    .line 53
    .line 54
    iget-object v1, v8, Ln1/g;->m:Ln1/c;

    .line 55
    .line 56
    iget-object v3, v8, Ln1/g;->l:Lx1/i;

    .line 57
    .line 58
    iget-object v4, v8, Ln1/g;->k:Lx1/o;

    .line 59
    .line 60
    iget-object v5, v8, Ln1/g;->j:Ln1/j;

    .line 61
    .line 62
    :try_start_0
    invoke-static {v2}, Ly2/l;->m0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 63
    .line 64
    .line 65
    move-object v0, v2

    .line 66
    move-object v2, v1

    .line 67
    move-object v1, v5

    .line 68
    goto/16 :goto_5

    .line 69
    .line 70
    :catchall_0
    move-exception v0

    .line 71
    move-object v2, v1

    .line 72
    move-object v1, v5

    .line 73
    goto/16 :goto_8

    .line 74
    .line 75
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 76
    .line 77
    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    .line 78
    .line 79
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 80
    .line 81
    .line 82
    throw v0

    .line 83
    :cond_2
    iget-object v0, v8, Ln1/g;->n:Landroid/graphics/Bitmap;

    .line 84
    .line 85
    iget-object v1, v8, Ln1/g;->m:Ln1/c;

    .line 86
    .line 87
    iget-object v3, v8, Ln1/g;->l:Lx1/i;

    .line 88
    .line 89
    iget-object v4, v8, Ln1/g;->k:Lx1/o;

    .line 90
    .line 91
    iget-object v5, v8, Ln1/g;->j:Ln1/j;

    .line 92
    .line 93
    :try_start_1
    invoke-static {v2}, Ly2/l;->m0(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 94
    .line 95
    .line 96
    move-object/from16 v19, v0

    .line 97
    .line 98
    move-object v0, v2

    .line 99
    move-object v2, v1

    .line 100
    move-object v1, v5

    .line 101
    goto/16 :goto_4

    .line 102
    .line 103
    :cond_3
    iget-object v1, v8, Ln1/g;->m:Ln1/c;

    .line 104
    .line 105
    iget-object v3, v8, Ln1/g;->l:Lx1/i;

    .line 106
    .line 107
    iget-object v4, v8, Ln1/g;->k:Lx1/o;

    .line 108
    .line 109
    iget-object v5, v8, Ln1/g;->j:Ln1/j;

    .line 110
    .line 111
    :try_start_2
    invoke-static {v2}, Ly2/l;->m0(Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 112
    .line 113
    .line 114
    move-object v2, v1

    .line 115
    move-object v1, v5

    .line 116
    goto :goto_3

    .line 117
    :cond_4
    invoke-static {v2}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 118
    .line 119
    .line 120
    iget-object v2, v8, LS1/c;->h:LQ1/i;

    .line 121
    .line 122
    invoke-static {v2}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 123
    .line 124
    .line 125
    invoke-static {v2}, Li2/u;->g(LQ1/i;)Li2/S;

    .line 126
    .line 127
    .line 128
    move-result-object v7

    .line 129
    iget-object v2, v1, Ln1/j;->f:LE/o;

    .line 130
    .line 131
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 132
    .line 133
    .line 134
    iget-object v6, v0, Lx1/i;->u:LB0/e;

    .line 135
    .line 136
    iget-object v5, v0, Lx1/i;->c:Lz1/a;

    .line 137
    .line 138
    instance-of v3, v5, Lz1/a;

    .line 139
    .line 140
    if-eqz v3, :cond_5

    .line 141
    .line 142
    new-instance v14, Lx1/r;

    .line 143
    .line 144
    iget-object v2, v2, LE/o;->g:Ljava/lang/Object;

    .line 145
    .line 146
    move-object v3, v2

    .line 147
    check-cast v3, Ln1/j;

    .line 148
    .line 149
    move-object v2, v14

    .line 150
    move-object/from16 v4, p1

    .line 151
    .line 152
    invoke-direct/range {v2 .. v7}, Lx1/r;-><init>(Ln1/j;Lx1/i;Lz1/a;LB0/e;Li2/S;)V

    .line 153
    .line 154
    .line 155
    move-object v4, v14

    .line 156
    goto :goto_2

    .line 157
    :cond_5
    new-instance v2, Lx1/a;

    .line 158
    .line 159
    invoke-direct {v2, v6, v7}, Lx1/a;-><init>(LB0/e;Li2/S;)V

    .line 160
    .line 161
    .line 162
    move-object v4, v2

    .line 163
    :goto_2
    invoke-interface {v4}, Lx1/o;->k()V

    .line 164
    .line 165
    .line 166
    new-instance v2, Lx1/h;

    .line 167
    .line 168
    iget-object v3, v0, Lx1/i;->a:Landroid/content/Context;

    .line 169
    .line 170
    invoke-direct {v2, v0, v3}, Lx1/h;-><init>(Lx1/i;Landroid/content/Context;)V

    .line 171
    .line 172
    .line 173
    iget-object v0, v1, Ln1/j;->b:Lx1/c;

    .line 174
    .line 175
    iput-object v0, v2, Lx1/h;->b:Lx1/c;

    .line 176
    .line 177
    iput-object v13, v2, Lx1/h;->p:Ly1/g;

    .line 178
    .line 179
    invoke-virtual {v2}, Lx1/h;->a()Lx1/i;

    .line 180
    .line 181
    .line 182
    move-result-object v3

    .line 183
    sget-object v2, Ln1/c;->a:Ln1/c;

    .line 184
    .line 185
    :try_start_3
    iget-object v0, v3, Lx1/i;->b:Ljava/lang/Object;

    .line 186
    .line 187
    sget-object v5, Lx1/k;->b:Lx1/k;

    .line 188
    .line 189
    if-eq v0, v5, :cond_10

    .line 190
    .line 191
    invoke-interface {v4}, Lx1/o;->start()V

    .line 192
    .line 193
    .line 194
    iget-object v0, v3, Lx1/i;->u:LB0/e;

    .line 195
    .line 196
    iput-object v1, v8, Ln1/g;->j:Ln1/j;

    .line 197
    .line 198
    iput-object v4, v8, Ln1/g;->k:Lx1/o;

    .line 199
    .line 200
    iput-object v3, v8, Ln1/g;->l:Lx1/i;

    .line 201
    .line 202
    iput-object v2, v8, Ln1/g;->m:Ln1/c;

    .line 203
    .line 204
    iput v12, v8, Ln1/g;->q:I

    .line 205
    .line 206
    invoke-static {v0, v8}, Landroid/support/v4/media/session/b;->d(LB0/e;LS1/c;)Ljava/lang/Object;

    .line 207
    .line 208
    .line 209
    move-result-object v0

    .line 210
    if-ne v0, v9, :cond_6

    .line 211
    .line 212
    goto/16 :goto_9

    .line 213
    .line 214
    :cond_6
    :goto_3
    iget-object v0, v1, Ln1/j;->c:LM1/h;

    .line 215
    .line 216
    invoke-virtual {v0}, LM1/h;->getValue()Ljava/lang/Object;

    .line 217
    .line 218
    .line 219
    move-result-object v0

    .line 220
    check-cast v0, Lv1/d;

    .line 221
    .line 222
    if-eqz v0, :cond_7

    .line 223
    .line 224
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 225
    .line 226
    .line 227
    :cond_7
    iget-object v0, v3, Lx1/i;->C:Lx1/c;

    .line 228
    .line 229
    iget-object v0, v0, Lx1/c;->j:Landroid/graphics/drawable/Drawable;

    .line 230
    .line 231
    iget-object v5, v3, Lx1/i;->y:Ljava/lang/Integer;

    .line 232
    .line 233
    invoke-static {v3, v5, v0}, LB1/d;->b(Lx1/i;Ljava/lang/Integer;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    .line 234
    .line 235
    .line 236
    move-result-object v0

    .line 237
    iget-object v5, v3, Lx1/i;->c:Lz1/a;

    .line 238
    .line 239
    if-eqz v5, :cond_8

    .line 240
    .line 241
    invoke-virtual {v5, v0}, Lz1/a;->e(Landroid/graphics/drawable/Drawable;)V

    .line 242
    .line 243
    .line 244
    :cond_8
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 245
    .line 246
    .line 247
    iget-object v0, v3, Lx1/i;->v:Ly1/i;

    .line 248
    .line 249
    iput-object v1, v8, Ln1/g;->j:Ln1/j;

    .line 250
    .line 251
    iput-object v4, v8, Ln1/g;->k:Lx1/o;

    .line 252
    .line 253
    iput-object v3, v8, Ln1/g;->l:Lx1/i;

    .line 254
    .line 255
    iput-object v2, v8, Ln1/g;->m:Ln1/c;

    .line 256
    .line 257
    iput-object v13, v8, Ln1/g;->n:Landroid/graphics/Bitmap;

    .line 258
    .line 259
    iput v11, v8, Ln1/g;->q:I

    .line 260
    .line 261
    invoke-interface {v0, v8}, Ly1/i;->a(Ln1/g;)Ljava/lang/Object;

    .line 262
    .line 263
    .line 264
    move-result-object v0

    .line 265
    if-ne v0, v9, :cond_9

    .line 266
    .line 267
    goto/16 :goto_9

    .line 268
    .line 269
    :cond_9
    move-object/from16 v19, v13

    .line 270
    .line 271
    :goto_4
    move-object/from16 v17, v0

    .line 272
    .line 273
    check-cast v17, Ly1/h;

    .line 274
    .line 275
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 276
    .line 277
    .line 278
    iget-object v0, v3, Lx1/i;->q:Li2/o;

    .line 279
    .line 280
    new-instance v5, Ln1/h;

    .line 281
    .line 282
    const/16 v20, 0x0

    .line 283
    .line 284
    move-object v14, v5

    .line 285
    move-object v15, v3

    .line 286
    move-object/from16 v16, v1

    .line 287
    .line 288
    move-object/from16 v18, v2

    .line 289
    .line 290
    invoke-direct/range {v14 .. v20}, Ln1/h;-><init>(Lx1/i;Ln1/j;Ly1/h;Ln1/c;Landroid/graphics/Bitmap;LQ1/d;)V

    .line 291
    .line 292
    .line 293
    iput-object v1, v8, Ln1/g;->j:Ln1/j;

    .line 294
    .line 295
    iput-object v4, v8, Ln1/g;->k:Lx1/o;

    .line 296
    .line 297
    iput-object v3, v8, Ln1/g;->l:Lx1/i;

    .line 298
    .line 299
    iput-object v2, v8, Ln1/g;->m:Ln1/c;

    .line 300
    .line 301
    iput-object v13, v8, Ln1/g;->n:Landroid/graphics/Bitmap;

    .line 302
    .line 303
    iput v10, v8, Ln1/g;->q:I

    .line 304
    .line 305
    invoke-static {v0, v5, v8}, Li2/u;->r(LQ1/i;LY1/p;LQ1/d;)Ljava/lang/Object;

    .line 306
    .line 307
    .line 308
    move-result-object v0

    .line 309
    if-ne v0, v9, :cond_a

    .line 310
    .line 311
    goto/16 :goto_9

    .line 312
    .line 313
    :cond_a
    :goto_5
    move-object v9, v0

    .line 314
    check-cast v9, Lx1/j;

    .line 315
    .line 316
    instance-of v0, v9, Lx1/p;

    .line 317
    .line 318
    if-eqz v0, :cond_e

    .line 319
    .line 320
    move-object v0, v9

    .line 321
    check-cast v0, Lx1/p;

    .line 322
    .line 323
    iget-object v5, v3, Lx1/i;->c:Lz1/a;

    .line 324
    .line 325
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 326
    .line 327
    .line 328
    iget-object v6, v0, Lx1/p;->b:Lx1/i;

    .line 329
    .line 330
    instance-of v7, v5, Lz1/a;

    .line 331
    .line 332
    iget-object v8, v0, Lx1/p;->a:Landroid/graphics/drawable/Drawable;

    .line 333
    .line 334
    if-nez v7, :cond_b

    .line 335
    .line 336
    if-eqz v5, :cond_d

    .line 337
    .line 338
    invoke-virtual {v5, v8}, Lz1/a;->e(Landroid/graphics/drawable/Drawable;)V

    .line 339
    .line 340
    .line 341
    goto :goto_6

    .line 342
    :cond_b
    iget-object v7, v6, Lx1/i;->g:LA1/e;

    .line 343
    .line 344
    invoke-interface {v7, v5, v0}, LA1/e;->a(Lz1/a;Lx1/j;)LA1/f;

    .line 345
    .line 346
    .line 347
    move-result-object v0

    .line 348
    instance-of v7, v0, LA1/d;

    .line 349
    .line 350
    if-eqz v7, :cond_c

    .line 351
    .line 352
    invoke-virtual {v5, v8}, Lz1/a;->e(Landroid/graphics/drawable/Drawable;)V

    .line 353
    .line 354
    .line 355
    goto :goto_6

    .line 356
    :cond_c
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 357
    .line 358
    .line 359
    invoke-interface {v0}, LA1/f;->a()V

    .line 360
    .line 361
    .line 362
    :cond_d
    :goto_6
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 363
    .line 364
    .line 365
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 366
    .line 367
    .line 368
    goto :goto_7

    .line 369
    :catchall_1
    move-exception v0

    .line 370
    goto :goto_8

    .line 371
    :cond_e
    instance-of v0, v9, Lx1/e;

    .line 372
    .line 373
    if-eqz v0, :cond_f

    .line 374
    .line 375
    move-object v0, v9

    .line 376
    check-cast v0, Lx1/e;

    .line 377
    .line 378
    iget-object v5, v3, Lx1/i;->c:Lz1/a;

    .line 379
    .line 380
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 381
    .line 382
    .line 383
    invoke-static {v0, v5, v2}, Ln1/j;->c(Lx1/e;Lz1/a;Ln1/c;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 384
    .line 385
    .line 386
    :goto_7
    invoke-interface {v4}, Lx1/o;->h()V

    .line 387
    .line 388
    .line 389
    goto :goto_9

    .line 390
    :cond_f
    :try_start_4
    new-instance v0, LM1/d;

    .line 391
    .line 392
    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    .line 393
    .line 394
    .line 395
    throw v0

    .line 396
    :cond_10
    new-instance v0, Lx1/l;

    .line 397
    .line 398
    const-string v5, "The request\'s data is null."

    .line 399
    .line 400
    invoke-direct {v0, v5}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 401
    .line 402
    .line 403
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 404
    :goto_8
    :try_start_5
    instance-of v5, v0, Ljava/util/concurrent/CancellationException;

    .line 405
    .line 406
    if-nez v5, :cond_11

    .line 407
    .line 408
    iget-object v1, v1, Ln1/j;->f:LE/o;

    .line 409
    .line 410
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 411
    .line 412
    .line 413
    invoke-static {v3, v0}, LE/o;->r(Lx1/i;Ljava/lang/Throwable;)Lx1/e;

    .line 414
    .line 415
    .line 416
    move-result-object v9

    .line 417
    iget-object v0, v3, Lx1/i;->c:Lz1/a;

    .line 418
    .line 419
    invoke-static {v9, v0, v2}, Ln1/j;->c(Lx1/e;Lz1/a;Ln1/c;)V

    .line 420
    .line 421
    .line 422
    goto :goto_7

    .line 423
    :goto_9
    return-object v9

    .line 424
    :catchall_2
    move-exception v0

    .line 425
    goto :goto_a

    .line 426
    :cond_11
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 427
    .line 428
    .line 429
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 430
    .line 431
    .line 432
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 433
    .line 434
    .line 435
    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 436
    :goto_a
    invoke-interface {v4}, Lx1/o;->h()V

    .line 437
    .line 438
    .line 439
    throw v0
.end method

.method public static c(Lx1/e;Lz1/a;Ln1/c;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lx1/e;->b:Lx1/i;

    .line 2
    .line 3
    instance-of v1, p1, Lz1/a;

    .line 4
    .line 5
    iget-object v2, p0, Lx1/e;->a:Landroid/graphics/drawable/Drawable;

    .line 6
    .line 7
    if-nez v1, :cond_0

    .line 8
    .line 9
    if-eqz p1, :cond_2

    .line 10
    .line 11
    invoke-virtual {p1, v2}, Lz1/a;->e(Landroid/graphics/drawable/Drawable;)V

    .line 12
    .line 13
    .line 14
    goto :goto_0

    .line 15
    :cond_0
    iget-object v1, v0, Lx1/i;->g:LA1/e;

    .line 16
    .line 17
    invoke-interface {v1, p1, p0}, LA1/e;->a(Lz1/a;Lx1/j;)LA1/f;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    instance-of v1, p0, LA1/d;

    .line 22
    .line 23
    if-eqz v1, :cond_1

    .line 24
    .line 25
    invoke-virtual {p1, v2}, Lz1/a;->e(Landroid/graphics/drawable/Drawable;)V

    .line 26
    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_1
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 30
    .line 31
    .line 32
    invoke-interface {p0}, LA1/f;->a()V

    .line 33
    .line 34
    .line 35
    :cond_2
    :goto_0
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 36
    .line 37
    .line 38
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 39
    .line 40
    .line 41
    return-void
.end method


# virtual methods
.method public final b(Lx1/i;)Lx1/k;
    .locals 4

    .line 1
    iget-object v0, p0, Ln1/j;->e:Lm2/c;

    .line 2
    .line 3
    new-instance v1, Ln1/f;

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-direct {v1, p0, p1, v2}, Ln1/f;-><init>(Ln1/j;Lx1/i;LQ1/d;)V

    .line 7
    .line 8
    .line 9
    invoke-static {v0, v1}, Li2/u;->a(Li2/r;LY1/p;)Li2/y;

    .line 10
    .line 11
    .line 12
    iget-object p1, p1, Lx1/i;->c:Lz1/a;

    .line 13
    .line 14
    instance-of v0, p1, Lz1/a;

    .line 15
    .line 16
    if-eqz v0, :cond_2

    .line 17
    .line 18
    iget-object p1, p1, Lz1/a;->h:Landroid/widget/ImageView;

    .line 19
    .line 20
    invoke-static {p1}, LB1/f;->c(Landroid/widget/ImageView;)Lx1/t;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    monitor-enter p1

    .line 25
    :try_start_0
    iget-object v0, p1, Lx1/t;->h:Lx1/k;

    .line 26
    .line 27
    if-eqz v0, :cond_0

    .line 28
    .line 29
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 34
    .line 35
    .line 36
    move-result-object v3

    .line 37
    invoke-static {v1, v3}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    move-result v1

    .line 41
    if-eqz v1, :cond_0

    .line 42
    .line 43
    iget-boolean v1, p1, Lx1/t;->k:Z

    .line 44
    .line 45
    if-eqz v1, :cond_0

    .line 46
    .line 47
    const/4 v1, 0x0

    .line 48
    iput-boolean v1, p1, Lx1/t;->k:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 49
    .line 50
    monitor-exit p1

    .line 51
    goto :goto_1

    .line 52
    :catchall_0
    move-exception v0

    .line 53
    goto :goto_0

    .line 54
    :cond_0
    :try_start_1
    iget-object v0, p1, Lx1/t;->i:Li2/f0;

    .line 55
    .line 56
    if-eqz v0, :cond_1

    .line 57
    .line 58
    invoke-static {v0}, Li2/u;->b(Li2/S;)V

    .line 59
    .line 60
    .line 61
    :cond_1
    iput-object v2, p1, Lx1/t;->i:Li2/f0;

    .line 62
    .line 63
    new-instance v0, Lx1/k;

    .line 64
    .line 65
    iget-object v1, p1, Lx1/t;->g:Landroid/widget/ImageView;

    .line 66
    .line 67
    invoke-direct {v0, v1}, Lx1/k;-><init>(Landroid/widget/ImageView;)V

    .line 68
    .line 69
    .line 70
    iput-object v0, p1, Lx1/t;->h:Lx1/k;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 71
    .line 72
    monitor-exit p1

    .line 73
    goto :goto_1

    .line 74
    :goto_0
    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 75
    throw v0

    .line 76
    :cond_2
    new-instance v0, Lx1/k;

    .line 77
    .line 78
    const/4 p1, 0x1

    .line 79
    invoke-direct {v0, p1}, Lx1/k;-><init>(I)V

    .line 80
    .line 81
    .line 82
    :goto_1
    return-object v0
.end method
