.class public final LQ0/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/n;


# instance fields
.field public a:Lv0/p;

.field public b:LQ0/i;

.field public c:Z


# virtual methods
.method public final a()V
    .locals 0

    .line 1
    return-void
.end method

.method public final b(Lv0/k;)Z
    .locals 8

    .line 1
    new-instance v0, LQ0/f;

    .line 2
    .line 3
    invoke-direct {v0}, LQ0/f;-><init>()V

    .line 4
    .line 5
    .line 6
    const/4 v1, 0x1

    .line 7
    invoke-virtual {v0, p1, v1}, LQ0/f;->a(Lv0/k;Z)Z

    .line 8
    .line 9
    .line 10
    move-result v2

    .line 11
    const/4 v3, 0x0

    .line 12
    if-eqz v2, :cond_3

    .line 13
    .line 14
    iget v2, v0, LQ0/f;->a:I

    .line 15
    .line 16
    const/4 v4, 0x2

    .line 17
    and-int/2addr v2, v4

    .line 18
    if-eq v2, v4, :cond_0

    .line 19
    .line 20
    goto :goto_2

    .line 21
    :cond_0
    iget v0, v0, LQ0/f;->e:I

    .line 22
    .line 23
    const/16 v2, 0x8

    .line 24
    .line 25
    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    new-instance v2, LY/q;

    .line 30
    .line 31
    invoke-direct {v2, v0}, LY/q;-><init>(I)V

    .line 32
    .line 33
    .line 34
    iget-object v4, v2, LY/q;->a:[B

    .line 35
    .line 36
    invoke-virtual {p1, v4, v3, v0, v3}, Lv0/k;->g([BIIZ)Z

    .line 37
    .line 38
    .line 39
    invoke-virtual {v2, v3}, LY/q;->G(I)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {v2}, LY/q;->a()I

    .line 43
    .line 44
    .line 45
    move-result p1

    .line 46
    const/4 v0, 0x5

    .line 47
    if-lt p1, v0, :cond_1

    .line 48
    .line 49
    invoke-virtual {v2}, LY/q;->u()I

    .line 50
    .line 51
    .line 52
    move-result p1

    .line 53
    const/16 v0, 0x7f

    .line 54
    .line 55
    if-ne p1, v0, :cond_1

    .line 56
    .line 57
    invoke-virtual {v2}, LY/q;->w()J

    .line 58
    .line 59
    .line 60
    move-result-wide v4

    .line 61
    const-wide/32 v6, 0x464c4143

    .line 62
    .line 63
    .line 64
    cmp-long p1, v4, v6

    .line 65
    .line 66
    if-nez p1, :cond_1

    .line 67
    .line 68
    new-instance p1, LQ0/c;

    .line 69
    .line 70
    invoke-direct {p1}, LQ0/i;-><init>()V

    .line 71
    .line 72
    .line 73
    iput-object p1, p0, LQ0/d;->b:LQ0/i;

    .line 74
    .line 75
    goto :goto_1

    .line 76
    :cond_1
    invoke-virtual {v2, v3}, LY/q;->G(I)V

    .line 77
    .line 78
    .line 79
    :try_start_0
    invoke-static {v1, v2, v1}, Lv0/b;->w(ILY/q;Z)Z

    .line 80
    .line 81
    .line 82
    move-result p1
    :try_end_0
    .catch LV/G; {:try_start_0 .. :try_end_0} :catch_0

    .line 83
    goto :goto_0

    .line 84
    :catch_0
    nop

    .line 85
    const/4 p1, 0x0

    .line 86
    :goto_0
    if-eqz p1, :cond_2

    .line 87
    .line 88
    new-instance p1, LQ0/k;

    .line 89
    .line 90
    invoke-direct {p1}, LQ0/i;-><init>()V

    .line 91
    .line 92
    .line 93
    iput-object p1, p0, LQ0/d;->b:LQ0/i;

    .line 94
    .line 95
    goto :goto_1

    .line 96
    :cond_2
    invoke-virtual {v2, v3}, LY/q;->G(I)V

    .line 97
    .line 98
    .line 99
    sget-object p1, LQ0/h;->o:[B

    .line 100
    .line 101
    invoke-static {v2, p1}, LQ0/h;->e(LY/q;[B)Z

    .line 102
    .line 103
    .line 104
    move-result p1

    .line 105
    if-eqz p1, :cond_3

    .line 106
    .line 107
    new-instance p1, LQ0/h;

    .line 108
    .line 109
    invoke-direct {p1}, LQ0/i;-><init>()V

    .line 110
    .line 111
    .line 112
    iput-object p1, p0, LQ0/d;->b:LQ0/i;

    .line 113
    .line 114
    :goto_1
    return v1

    .line 115
    :cond_3
    :goto_2
    return v3
.end method

.method public final c(Lv0/o;LV/r;)I
    .locals 20

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, LQ0/d;->a:Lv0/p;

    .line 4
    .line 5
    invoke-static {v1}, LY/l;->j(Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    iget-object v1, v0, LQ0/d;->b:LQ0/i;

    .line 9
    .line 10
    const/4 v2, 0x0

    .line 11
    if-nez v1, :cond_1

    .line 12
    .line 13
    move-object/from16 v1, p1

    .line 14
    .line 15
    check-cast v1, Lv0/k;

    .line 16
    .line 17
    invoke-virtual {v0, v1}, LQ0/d;->b(Lv0/k;)Z

    .line 18
    .line 19
    .line 20
    move-result v3

    .line 21
    if-eqz v3, :cond_0

    .line 22
    .line 23
    iput v2, v1, Lv0/k;->l:I

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    const-string v1, "Failed to determine bitstream type"

    .line 27
    .line 28
    const/4 v2, 0x0

    .line 29
    invoke-static {v2, v1}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    throw v1

    .line 34
    :cond_1
    :goto_0
    iget-boolean v1, v0, LQ0/d;->c:Z

    .line 35
    .line 36
    const/4 v3, 0x1

    .line 37
    if-nez v1, :cond_2

    .line 38
    .line 39
    iget-object v1, v0, LQ0/d;->a:Lv0/p;

    .line 40
    .line 41
    invoke-interface {v1, v2, v3}, Lv0/p;->s(II)Lv0/F;

    .line 42
    .line 43
    .line 44
    move-result-object v1

    .line 45
    iget-object v4, v0, LQ0/d;->a:Lv0/p;

    .line 46
    .line 47
    invoke-interface {v4}, Lv0/p;->o()V

    .line 48
    .line 49
    .line 50
    iget-object v4, v0, LQ0/d;->b:LQ0/i;

    .line 51
    .line 52
    iget-object v5, v0, LQ0/d;->a:Lv0/p;

    .line 53
    .line 54
    iput-object v5, v4, LQ0/i;->c:Lv0/p;

    .line 55
    .line 56
    iput-object v1, v4, LQ0/i;->b:Lv0/F;

    .line 57
    .line 58
    invoke-virtual {v4, v3}, LQ0/i;->d(Z)V

    .line 59
    .line 60
    .line 61
    iput-boolean v3, v0, LQ0/d;->c:Z

    .line 62
    .line 63
    :cond_2
    iget-object v1, v0, LQ0/d;->b:LQ0/i;

    .line 64
    .line 65
    iget-object v4, v1, LQ0/i;->b:Lv0/F;

    .line 66
    .line 67
    invoke-static {v4}, LY/l;->j(Ljava/lang/Object;)V

    .line 68
    .line 69
    .line 70
    sget v4, LY/x;->a:I

    .line 71
    .line 72
    iget v4, v1, LQ0/i;->h:I

    .line 73
    .line 74
    iget-object v5, v1, LQ0/i;->a:LQ0/e;

    .line 75
    .line 76
    const-wide/16 v6, -0x1

    .line 77
    .line 78
    const/4 v8, -0x1

    .line 79
    const/4 v9, 0x3

    .line 80
    const/4 v14, 0x2

    .line 81
    if-eqz v4, :cond_c

    .line 82
    .line 83
    if-eq v4, v3, :cond_b

    .line 84
    .line 85
    if-eq v4, v14, :cond_4

    .line 86
    .line 87
    if-ne v4, v9, :cond_3

    .line 88
    .line 89
    :goto_1
    const/4 v2, -0x1

    .line 90
    goto/16 :goto_8

    .line 91
    .line 92
    :cond_3
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 93
    .line 94
    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    .line 95
    .line 96
    .line 97
    throw v1

    .line 98
    :cond_4
    iget-object v4, v1, LQ0/i;->d:LQ0/g;

    .line 99
    .line 100
    move-object/from16 v10, p1

    .line 101
    .line 102
    check-cast v10, Lv0/k;

    .line 103
    .line 104
    invoke-interface {v4, v10}, LQ0/g;->f(Lv0/k;)J

    .line 105
    .line 106
    .line 107
    move-result-wide v11

    .line 108
    const-wide/16 v13, 0x0

    .line 109
    .line 110
    cmp-long v4, v11, v13

    .line 111
    .line 112
    if-ltz v4, :cond_5

    .line 113
    .line 114
    move-object/from16 v4, p2

    .line 115
    .line 116
    iput-wide v11, v4, LV/r;->a:J

    .line 117
    .line 118
    const/4 v2, 0x1

    .line 119
    goto/16 :goto_8

    .line 120
    .line 121
    :cond_5
    cmp-long v4, v11, v6

    .line 122
    .line 123
    if-gez v4, :cond_6

    .line 124
    .line 125
    const-wide/16 v15, 0x2

    .line 126
    .line 127
    add-long/2addr v11, v15

    .line 128
    neg-long v11, v11

    .line 129
    invoke-virtual {v1, v11, v12}, LQ0/i;->a(J)V

    .line 130
    .line 131
    .line 132
    :cond_6
    iget-boolean v4, v1, LQ0/i;->l:Z

    .line 133
    .line 134
    if-nez v4, :cond_7

    .line 135
    .line 136
    iget-object v4, v1, LQ0/i;->d:LQ0/g;

    .line 137
    .line 138
    invoke-interface {v4}, LQ0/g;->g()Lv0/z;

    .line 139
    .line 140
    .line 141
    move-result-object v4

    .line 142
    invoke-static {v4}, LY/l;->j(Ljava/lang/Object;)V

    .line 143
    .line 144
    .line 145
    iget-object v11, v1, LQ0/i;->c:Lv0/p;

    .line 146
    .line 147
    invoke-interface {v11, v4}, Lv0/p;->v(Lv0/z;)V

    .line 148
    .line 149
    .line 150
    iput-boolean v3, v1, LQ0/i;->l:Z

    .line 151
    .line 152
    :cond_7
    iget-wide v3, v1, LQ0/i;->k:J

    .line 153
    .line 154
    cmp-long v11, v3, v13

    .line 155
    .line 156
    if-gtz v11, :cond_9

    .line 157
    .line 158
    invoke-virtual {v5, v10}, LQ0/e;->b(Lv0/k;)Z

    .line 159
    .line 160
    .line 161
    move-result v3

    .line 162
    if-eqz v3, :cond_8

    .line 163
    .line 164
    goto :goto_2

    .line 165
    :cond_8
    iput v9, v1, LQ0/i;->h:I

    .line 166
    .line 167
    goto :goto_1

    .line 168
    :cond_9
    :goto_2
    iput-wide v13, v1, LQ0/i;->k:J

    .line 169
    .line 170
    iget-object v3, v5, LQ0/e;->b:LY/q;

    .line 171
    .line 172
    invoke-virtual {v1, v3}, LQ0/i;->b(LY/q;)J

    .line 173
    .line 174
    .line 175
    move-result-wide v4

    .line 176
    cmp-long v8, v4, v13

    .line 177
    .line 178
    if-ltz v8, :cond_a

    .line 179
    .line 180
    iget-wide v8, v1, LQ0/i;->g:J

    .line 181
    .line 182
    add-long v10, v8, v4

    .line 183
    .line 184
    iget-wide v12, v1, LQ0/i;->e:J

    .line 185
    .line 186
    cmp-long v14, v10, v12

    .line 187
    .line 188
    if-ltz v14, :cond_a

    .line 189
    .line 190
    const-wide/32 v10, 0xf4240

    .line 191
    .line 192
    .line 193
    mul-long v8, v8, v10

    .line 194
    .line 195
    iget v10, v1, LQ0/i;->i:I

    .line 196
    .line 197
    int-to-long v10, v10

    .line 198
    div-long v13, v8, v10

    .line 199
    .line 200
    iget-object v8, v1, LQ0/i;->b:Lv0/F;

    .line 201
    .line 202
    iget v9, v3, LY/q;->c:I

    .line 203
    .line 204
    invoke-interface {v8, v9, v3}, Lv0/F;->a(ILY/q;)V

    .line 205
    .line 206
    .line 207
    iget-object v12, v1, LQ0/i;->b:Lv0/F;

    .line 208
    .line 209
    iget v3, v3, LY/q;->c:I

    .line 210
    .line 211
    const/16 v17, 0x0

    .line 212
    .line 213
    const/16 v18, 0x0

    .line 214
    .line 215
    const/4 v15, 0x1

    .line 216
    move/from16 v16, v3

    .line 217
    .line 218
    invoke-interface/range {v12 .. v18}, Lv0/F;->e(JIIILv0/E;)V

    .line 219
    .line 220
    .line 221
    iput-wide v6, v1, LQ0/i;->e:J

    .line 222
    .line 223
    :cond_a
    iget-wide v6, v1, LQ0/i;->g:J

    .line 224
    .line 225
    add-long/2addr v6, v4

    .line 226
    iput-wide v6, v1, LQ0/i;->g:J

    .line 227
    .line 228
    goto/16 :goto_8

    .line 229
    .line 230
    :cond_b
    iget-wide v3, v1, LQ0/i;->f:J

    .line 231
    .line 232
    long-to-int v4, v3

    .line 233
    move-object/from16 v3, p1

    .line 234
    .line 235
    check-cast v3, Lv0/k;

    .line 236
    .line 237
    invoke-virtual {v3, v4}, Lv0/k;->b(I)V

    .line 238
    .line 239
    .line 240
    iput v14, v1, LQ0/i;->h:I

    .line 241
    .line 242
    goto/16 :goto_8

    .line 243
    .line 244
    :cond_c
    :goto_3
    move-object/from16 v4, p1

    .line 245
    .line 246
    check-cast v4, Lv0/k;

    .line 247
    .line 248
    invoke-virtual {v5, v4}, LQ0/e;->b(Lv0/k;)Z

    .line 249
    .line 250
    .line 251
    move-result v10

    .line 252
    if-nez v10, :cond_d

    .line 253
    .line 254
    iput v9, v1, LQ0/i;->h:I

    .line 255
    .line 256
    goto/16 :goto_1

    .line 257
    .line 258
    :cond_d
    iget-wide v10, v4, Lv0/k;->j:J

    .line 259
    .line 260
    iget-wide v12, v1, LQ0/i;->f:J

    .line 261
    .line 262
    sub-long/2addr v10, v12

    .line 263
    iput-wide v10, v1, LQ0/i;->k:J

    .line 264
    .line 265
    iget-object v4, v1, LQ0/i;->j:LB/c;

    .line 266
    .line 267
    iget-object v15, v5, LQ0/e;->b:LY/q;

    .line 268
    .line 269
    invoke-virtual {v1, v15, v12, v13, v4}, LQ0/i;->c(LY/q;JLB/c;)Z

    .line 270
    .line 271
    .line 272
    move-result v4

    .line 273
    if-eqz v4, :cond_e

    .line 274
    .line 275
    move-object/from16 v4, p1

    .line 276
    .line 277
    check-cast v4, Lv0/k;

    .line 278
    .line 279
    iget-wide v10, v4, Lv0/k;->j:J

    .line 280
    .line 281
    iput-wide v10, v1, LQ0/i;->f:J

    .line 282
    .line 283
    goto :goto_3

    .line 284
    :cond_e
    iget-object v4, v1, LQ0/i;->j:LB/c;

    .line 285
    .line 286
    iget-object v4, v4, LB/c;->h:Ljava/lang/Object;

    .line 287
    .line 288
    check-cast v4, LV/o;

    .line 289
    .line 290
    iget v8, v4, LV/o;->D:I

    .line 291
    .line 292
    iput v8, v1, LQ0/i;->i:I

    .line 293
    .line 294
    iget-boolean v8, v1, LQ0/i;->m:Z

    .line 295
    .line 296
    if-nez v8, :cond_f

    .line 297
    .line 298
    iget-object v8, v1, LQ0/i;->b:Lv0/F;

    .line 299
    .line 300
    invoke-interface {v8, v4}, Lv0/F;->b(LV/o;)V

    .line 301
    .line 302
    .line 303
    iput-boolean v3, v1, LQ0/i;->m:Z

    .line 304
    .line 305
    :cond_f
    iget-object v4, v1, LQ0/i;->j:LB/c;

    .line 306
    .line 307
    iget-object v4, v4, LB/c;->i:Ljava/lang/Object;

    .line 308
    .line 309
    check-cast v4, LP0/b;

    .line 310
    .line 311
    if-eqz v4, :cond_10

    .line 312
    .line 313
    iput-object v4, v1, LQ0/i;->d:LQ0/g;

    .line 314
    .line 315
    :goto_4
    move-object/from16 v19, v15

    .line 316
    .line 317
    const/4 v2, 0x2

    .line 318
    goto :goto_6

    .line 319
    :cond_10
    move-object/from16 v4, p1

    .line 320
    .line 321
    check-cast v4, Lv0/k;

    .line 322
    .line 323
    iget-wide v10, v4, Lv0/k;->i:J

    .line 324
    .line 325
    cmp-long v4, v10, v6

    .line 326
    .line 327
    if-nez v4, :cond_11

    .line 328
    .line 329
    new-instance v3, LB2/a;

    .line 330
    .line 331
    const/16 v4, 0xc

    .line 332
    .line 333
    invoke-direct {v3, v4}, LB2/a;-><init>(I)V

    .line 334
    .line 335
    .line 336
    iput-object v3, v1, LQ0/i;->d:LQ0/g;

    .line 337
    .line 338
    goto :goto_4

    .line 339
    :cond_11
    iget-object v4, v5, LQ0/e;->a:LQ0/f;

    .line 340
    .line 341
    iget v5, v4, LQ0/f;->a:I

    .line 342
    .line 343
    and-int/lit8 v5, v5, 0x4

    .line 344
    .line 345
    if-eqz v5, :cond_12

    .line 346
    .line 347
    const/16 v16, 0x1

    .line 348
    .line 349
    goto :goto_5

    .line 350
    :cond_12
    const/16 v16, 0x0

    .line 351
    .line 352
    :goto_5
    new-instance v3, LQ0/b;

    .line 353
    .line 354
    iget-wide v8, v1, LQ0/i;->f:J

    .line 355
    .line 356
    iget v5, v4, LQ0/f;->d:I

    .line 357
    .line 358
    iget v6, v4, LQ0/f;->e:I

    .line 359
    .line 360
    add-int/2addr v5, v6

    .line 361
    int-to-long v12, v5

    .line 362
    iget-wide v4, v4, LQ0/f;->b:J

    .line 363
    .line 364
    move-object v6, v3

    .line 365
    move-object v7, v1

    .line 366
    move-object/from16 v19, v15

    .line 367
    .line 368
    const/4 v2, 0x2

    .line 369
    move-wide v14, v4

    .line 370
    invoke-direct/range {v6 .. v16}, LQ0/b;-><init>(LQ0/i;JJJJZ)V

    .line 371
    .line 372
    .line 373
    iput-object v3, v1, LQ0/i;->d:LQ0/g;

    .line 374
    .line 375
    :goto_6
    iput v2, v1, LQ0/i;->h:I

    .line 376
    .line 377
    move-object/from16 v1, v19

    .line 378
    .line 379
    iget-object v2, v1, LY/q;->a:[B

    .line 380
    .line 381
    array-length v3, v2

    .line 382
    const v4, 0xfe01

    .line 383
    .line 384
    .line 385
    if-ne v3, v4, :cond_13

    .line 386
    .line 387
    goto :goto_7

    .line 388
    :cond_13
    iget v3, v1, LY/q;->c:I

    .line 389
    .line 390
    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    .line 391
    .line 392
    .line 393
    move-result v3

    .line 394
    invoke-static {v2, v3}, Ljava/util/Arrays;->copyOf([BI)[B

    .line 395
    .line 396
    .line 397
    move-result-object v2

    .line 398
    iget v3, v1, LY/q;->c:I

    .line 399
    .line 400
    invoke-virtual {v1, v2, v3}, LY/q;->E([BI)V

    .line 401
    .line 402
    .line 403
    :goto_7
    const/4 v2, 0x0

    .line 404
    :goto_8
    return v2
.end method

.method public final d(Lv0/p;)V
    .locals 0

    .line 1
    iput-object p1, p0, LQ0/d;->a:Lv0/p;

    .line 2
    .line 3
    return-void
.end method

.method public final e()Lv0/n;
    .locals 0

    .line 1
    return-object p0
.end method

.method public final i(JJ)V
    .locals 6

    .line 1
    iget-object v0, p0, LQ0/d;->b:LQ0/i;

    .line 2
    .line 3
    if-eqz v0, :cond_1

    .line 4
    .line 5
    iget-object v1, v0, LQ0/i;->a:LQ0/e;

    .line 6
    .line 7
    iget-object v2, v1, LQ0/e;->a:LQ0/f;

    .line 8
    .line 9
    const/4 v3, 0x0

    .line 10
    iput v3, v2, LQ0/f;->a:I

    .line 11
    .line 12
    const-wide/16 v4, 0x0

    .line 13
    .line 14
    iput-wide v4, v2, LQ0/f;->b:J

    .line 15
    .line 16
    iput v3, v2, LQ0/f;->c:I

    .line 17
    .line 18
    iput v3, v2, LQ0/f;->d:I

    .line 19
    .line 20
    iput v3, v2, LQ0/f;->e:I

    .line 21
    .line 22
    iget-object v2, v1, LQ0/e;->b:LY/q;

    .line 23
    .line 24
    invoke-virtual {v2, v3}, LY/q;->D(I)V

    .line 25
    .line 26
    .line 27
    const/4 v2, -0x1

    .line 28
    iput v2, v1, LQ0/e;->c:I

    .line 29
    .line 30
    iput-boolean v3, v1, LQ0/e;->e:Z

    .line 31
    .line 32
    cmp-long v1, p1, v4

    .line 33
    .line 34
    if-nez v1, :cond_0

    .line 35
    .line 36
    iget-boolean p1, v0, LQ0/i;->l:Z

    .line 37
    .line 38
    xor-int/lit8 p1, p1, 0x1

    .line 39
    .line 40
    invoke-virtual {v0, p1}, LQ0/i;->d(Z)V

    .line 41
    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_0
    iget p1, v0, LQ0/i;->h:I

    .line 45
    .line 46
    if-eqz p1, :cond_1

    .line 47
    .line 48
    iget p1, v0, LQ0/i;->i:I

    .line 49
    .line 50
    int-to-long p1, p1

    .line 51
    mul-long p1, p1, p3

    .line 52
    .line 53
    const-wide/32 p3, 0xf4240

    .line 54
    .line 55
    .line 56
    div-long/2addr p1, p3

    .line 57
    iput-wide p1, v0, LQ0/i;->e:J

    .line 58
    .line 59
    iget-object p3, v0, LQ0/i;->d:LQ0/g;

    .line 60
    .line 61
    sget p4, LY/x;->a:I

    .line 62
    .line 63
    invoke-interface {p3, p1, p2}, LQ0/g;->i(J)V

    .line 64
    .line 65
    .line 66
    const/4 p1, 0x2

    .line 67
    iput p1, v0, LQ0/i;->h:I

    .line 68
    .line 69
    :cond_1
    :goto_0
    return-void
.end method

.method public final l(Lv0/o;)Z
    .locals 0

    .line 1
    :try_start_0
    check-cast p1, Lv0/k;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, LQ0/d;->b(Lv0/k;)Z

    .line 4
    .line 5
    .line 6
    move-result p1
    :try_end_0
    .catch LV/G; {:try_start_0 .. :try_end_0} :catch_0

    .line 7
    return p1

    .line 8
    :catch_0
    const/4 p1, 0x0

    .line 9
    return p1
.end method

.method public final m()Ljava/util/List;
    .locals 1

    .line 1
    sget-object v0, LG1/G;->h:LG1/E;

    .line 2
    .line 3
    sget-object v0, LG1/Y;->k:LG1/Y;

    .line 4
    .line 5
    return-object v0
.end method
