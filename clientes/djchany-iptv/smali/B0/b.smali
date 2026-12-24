.class public final LB0/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/n;


# instance fields
.field public final a:LY/q;

.field public final b:LY/q;

.field public final c:LY/q;

.field public final d:LY/q;

.field public final e:LB0/c;

.field public f:Lv0/p;

.field public g:I

.field public h:Z

.field public i:J

.field public j:I

.field public k:I

.field public l:I

.field public m:J

.field public n:Z

.field public o:LB0/a;

.field public p:LB0/f;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, LY/q;

    .line 5
    .line 6
    const/4 v1, 0x4

    .line 7
    invoke-direct {v0, v1}, LY/q;-><init>(I)V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, LB0/b;->a:LY/q;

    .line 11
    .line 12
    new-instance v0, LY/q;

    .line 13
    .line 14
    const/16 v1, 0x9

    .line 15
    .line 16
    invoke-direct {v0, v1}, LY/q;-><init>(I)V

    .line 17
    .line 18
    .line 19
    iput-object v0, p0, LB0/b;->b:LY/q;

    .line 20
    .line 21
    new-instance v0, LY/q;

    .line 22
    .line 23
    const/16 v1, 0xb

    .line 24
    .line 25
    invoke-direct {v0, v1}, LY/q;-><init>(I)V

    .line 26
    .line 27
    .line 28
    iput-object v0, p0, LB0/b;->c:LY/q;

    .line 29
    .line 30
    new-instance v0, LY/q;

    .line 31
    .line 32
    invoke-direct {v0}, LY/q;-><init>()V

    .line 33
    .line 34
    .line 35
    iput-object v0, p0, LB0/b;->d:LY/q;

    .line 36
    .line 37
    new-instance v0, LB0/c;

    .line 38
    .line 39
    new-instance v1, Lv0/m;

    .line 40
    .line 41
    invoke-direct {v1}, Lv0/m;-><init>()V

    .line 42
    .line 43
    .line 44
    invoke-direct {v0, v1}, LB0/e;-><init>(Lv0/F;)V

    .line 45
    .line 46
    .line 47
    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    .line 48
    .line 49
    .line 50
    .line 51
    .line 52
    iput-wide v1, v0, LB0/c;->b:J

    .line 53
    .line 54
    const/4 v1, 0x0

    .line 55
    new-array v2, v1, [J

    .line 56
    .line 57
    iput-object v2, v0, LB0/c;->c:[J

    .line 58
    .line 59
    new-array v1, v1, [J

    .line 60
    .line 61
    iput-object v1, v0, LB0/c;->d:[J

    .line 62
    .line 63
    iput-object v0, p0, LB0/b;->e:LB0/c;

    .line 64
    .line 65
    const/4 v0, 0x1

    .line 66
    iput v0, p0, LB0/b;->g:I

    .line 67
    .line 68
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 0

    .line 1
    return-void
.end method

.method public final b(Lv0/k;)LY/q;
    .locals 5

    .line 1
    iget v0, p0, LB0/b;->l:I

    .line 2
    .line 3
    iget-object v1, p0, LB0/b;->d:LY/q;

    .line 4
    .line 5
    iget-object v2, v1, LY/q;->a:[B

    .line 6
    .line 7
    array-length v3, v2

    .line 8
    const/4 v4, 0x0

    .line 9
    if-le v0, v3, :cond_0

    .line 10
    .line 11
    array-length v2, v2

    .line 12
    mul-int/lit8 v2, v2, 0x2

    .line 13
    .line 14
    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    new-array v0, v0, [B

    .line 19
    .line 20
    invoke-virtual {v1, v0, v4}, LY/q;->E([BI)V

    .line 21
    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    invoke-virtual {v1, v4}, LY/q;->G(I)V

    .line 25
    .line 26
    .line 27
    :goto_0
    iget v0, p0, LB0/b;->l:I

    .line 28
    .line 29
    invoke-virtual {v1, v0}, LY/q;->F(I)V

    .line 30
    .line 31
    .line 32
    iget-object v0, v1, LY/q;->a:[B

    .line 33
    .line 34
    iget v2, p0, LB0/b;->l:I

    .line 35
    .line 36
    invoke-virtual {p1, v0, v4, v2, v4}, Lv0/k;->c([BIIZ)Z

    .line 37
    .line 38
    .line 39
    return-object v1
.end method

.method public final c(Lv0/o;LV/r;)I
    .locals 29

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, LB0/b;->f:Lv0/p;

    .line 4
    .line 5
    invoke-static {v1}, LY/l;->j(Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    :cond_0
    :goto_0
    iget v1, v0, LB0/b;->g:I

    .line 9
    .line 10
    const/4 v2, 0x4

    .line 11
    const/4 v4, 0x1

    .line 12
    const/4 v5, -0x1

    .line 13
    const/16 v6, 0x9

    .line 14
    .line 15
    const/16 v7, 0x8

    .line 16
    .line 17
    const/4 v8, 0x2

    .line 18
    if-eq v1, v4, :cond_27

    .line 19
    .line 20
    const/4 v9, 0x3

    .line 21
    if-eq v1, v8, :cond_26

    .line 22
    .line 23
    if-eq v1, v9, :cond_24

    .line 24
    .line 25
    if-ne v1, v2, :cond_23

    .line 26
    .line 27
    iget-boolean v1, v0, LB0/b;->h:Z

    .line 28
    .line 29
    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    .line 30
    .line 31
    .line 32
    .line 33
    .line 34
    iget-object v5, v0, LB0/b;->e:LB0/c;

    .line 35
    .line 36
    if-eqz v1, :cond_1

    .line 37
    .line 38
    iget-wide v13, v0, LB0/b;->i:J

    .line 39
    .line 40
    iget-wide v11, v0, LB0/b;->m:J

    .line 41
    .line 42
    add-long/2addr v13, v11

    .line 43
    :goto_1
    move-wide/from16 v18, v13

    .line 44
    .line 45
    goto :goto_2

    .line 46
    :cond_1
    iget-wide v11, v5, LB0/c;->b:J

    .line 47
    .line 48
    cmp-long v1, v11, v9

    .line 49
    .line 50
    if-nez v1, :cond_2

    .line 51
    .line 52
    const-wide/16 v18, 0x0

    .line 53
    .line 54
    goto :goto_2

    .line 55
    :cond_2
    iget-wide v13, v0, LB0/b;->m:J

    .line 56
    .line 57
    goto :goto_1

    .line 58
    :goto_2
    iget v1, v0, LB0/b;->k:I

    .line 59
    .line 60
    if-ne v1, v7, :cond_e

    .line 61
    .line 62
    iget-object v7, v0, LB0/b;->o:LB0/a;

    .line 63
    .line 64
    if-eqz v7, :cond_e

    .line 65
    .line 66
    iget-boolean v1, v0, LB0/b;->n:Z

    .line 67
    .line 68
    if-nez v1, :cond_3

    .line 69
    .line 70
    iget-object v1, v0, LB0/b;->f:Lv0/p;

    .line 71
    .line 72
    new-instance v6, Lv0/r;

    .line 73
    .line 74
    invoke-direct {v6, v9, v10}, Lv0/r;-><init>(J)V

    .line 75
    .line 76
    .line 77
    invoke-interface {v1, v6}, Lv0/p;->v(Lv0/z;)V

    .line 78
    .line 79
    .line 80
    iput-boolean v4, v0, LB0/b;->n:Z

    .line 81
    .line 82
    :cond_3
    iget-object v1, v0, LB0/b;->o:LB0/a;

    .line 83
    .line 84
    move-object/from16 v6, p1

    .line 85
    .line 86
    check-cast v6, Lv0/k;

    .line 87
    .line 88
    invoke-virtual {v0, v6}, LB0/b;->b(Lv0/k;)LY/q;

    .line 89
    .line 90
    .line 91
    move-result-object v6

    .line 92
    iget-boolean v7, v1, LB0/a;->b:Z

    .line 93
    .line 94
    const/4 v11, 0x1

    .line 95
    if-nez v7, :cond_9

    .line 96
    .line 97
    invoke-virtual {v6}, LY/q;->u()I

    .line 98
    .line 99
    .line 100
    move-result v7

    .line 101
    shr-int/lit8 v12, v7, 0x4

    .line 102
    .line 103
    and-int/lit8 v12, v12, 0xf

    .line 104
    .line 105
    iput v12, v1, LB0/a;->d:I

    .line 106
    .line 107
    iget-object v13, v1, LB0/e;->a:Ljava/lang/Object;

    .line 108
    .line 109
    check-cast v13, Lv0/F;

    .line 110
    .line 111
    const/4 v14, 0x2

    .line 112
    if-ne v12, v14, :cond_4

    .line 113
    .line 114
    shr-int/2addr v7, v14

    .line 115
    and-int/lit8 v7, v7, 0x3

    .line 116
    .line 117
    sget-object v12, LB0/a;->e:[I

    .line 118
    .line 119
    aget v7, v12, v7

    .line 120
    .line 121
    new-instance v12, LV/n;

    .line 122
    .line 123
    invoke-direct {v12}, LV/n;-><init>()V

    .line 124
    .line 125
    .line 126
    const-string v14, "audio/mpeg"

    .line 127
    .line 128
    invoke-static {v14}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    .line 129
    .line 130
    .line 131
    move-result-object v14

    .line 132
    iput-object v14, v12, LV/n;->m:Ljava/lang/String;

    .line 133
    .line 134
    iput v11, v12, LV/n;->B:I

    .line 135
    .line 136
    iput v7, v12, LV/n;->C:I

    .line 137
    .line 138
    new-instance v7, LV/o;

    .line 139
    .line 140
    invoke-direct {v7, v12}, LV/o;-><init>(LV/n;)V

    .line 141
    .line 142
    .line 143
    invoke-interface {v13, v7}, Lv0/F;->b(LV/o;)V

    .line 144
    .line 145
    .line 146
    iput-boolean v11, v1, LB0/a;->c:Z

    .line 147
    .line 148
    goto :goto_5

    .line 149
    :cond_4
    const/4 v7, 0x7

    .line 150
    if-eq v12, v7, :cond_7

    .line 151
    .line 152
    const/16 v14, 0x8

    .line 153
    .line 154
    if-ne v12, v14, :cond_5

    .line 155
    .line 156
    goto :goto_3

    .line 157
    :cond_5
    const/16 v7, 0xa

    .line 158
    .line 159
    if-ne v12, v7, :cond_6

    .line 160
    .line 161
    goto :goto_5

    .line 162
    :cond_6
    new-instance v2, LB0/d;

    .line 163
    .line 164
    new-instance v3, Ljava/lang/StringBuilder;

    .line 165
    .line 166
    const-string v4, "Audio format not supported: "

    .line 167
    .line 168
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 169
    .line 170
    .line 171
    iget v1, v1, LB0/a;->d:I

    .line 172
    .line 173
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 174
    .line 175
    .line 176
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 177
    .line 178
    .line 179
    move-result-object v1

    .line 180
    invoke-direct {v2, v1}, LB0/d;-><init>(Ljava/lang/String;)V

    .line 181
    .line 182
    .line 183
    throw v2

    .line 184
    :cond_7
    :goto_3
    if-ne v12, v7, :cond_8

    .line 185
    .line 186
    const-string v7, "audio/g711-alaw"

    .line 187
    .line 188
    goto :goto_4

    .line 189
    :cond_8
    const-string v7, "audio/g711-mlaw"

    .line 190
    .line 191
    :goto_4
    new-instance v12, LV/n;

    .line 192
    .line 193
    invoke-direct {v12}, LV/n;-><init>()V

    .line 194
    .line 195
    .line 196
    invoke-static {v7}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    .line 197
    .line 198
    .line 199
    move-result-object v7

    .line 200
    iput-object v7, v12, LV/n;->m:Ljava/lang/String;

    .line 201
    .line 202
    iput v11, v12, LV/n;->B:I

    .line 203
    .line 204
    const/16 v7, 0x1f40

    .line 205
    .line 206
    iput v7, v12, LV/n;->C:I

    .line 207
    .line 208
    new-instance v7, LV/o;

    .line 209
    .line 210
    invoke-direct {v7, v12}, LV/o;-><init>(LV/n;)V

    .line 211
    .line 212
    .line 213
    invoke-interface {v13, v7}, Lv0/F;->b(LV/o;)V

    .line 214
    .line 215
    .line 216
    iput-boolean v11, v1, LB0/a;->c:Z

    .line 217
    .line 218
    :goto_5
    iput-boolean v11, v1, LB0/a;->b:Z

    .line 219
    .line 220
    goto :goto_6

    .line 221
    :cond_9
    invoke-virtual {v6, v11}, LY/q;->H(I)V

    .line 222
    .line 223
    .line 224
    :goto_6
    iget v7, v1, LB0/a;->d:I

    .line 225
    .line 226
    const/4 v11, 0x2

    .line 227
    iget-object v12, v1, LB0/e;->a:Ljava/lang/Object;

    .line 228
    .line 229
    check-cast v12, Lv0/F;

    .line 230
    .line 231
    const/4 v13, 0x1

    .line 232
    if-ne v7, v11, :cond_a

    .line 233
    .line 234
    invoke-virtual {v6}, LY/q;->a()I

    .line 235
    .line 236
    .line 237
    move-result v7

    .line 238
    invoke-interface {v12, v7, v6}, Lv0/F;->a(ILY/q;)V

    .line 239
    .line 240
    .line 241
    iget-object v1, v1, LB0/e;->a:Ljava/lang/Object;

    .line 242
    .line 243
    move-object/from16 v17, v1

    .line 244
    .line 245
    check-cast v17, Lv0/F;

    .line 246
    .line 247
    const/16 v20, 0x1

    .line 248
    .line 249
    const/16 v22, 0x0

    .line 250
    .line 251
    const/16 v23, 0x0

    .line 252
    .line 253
    move/from16 v21, v7

    .line 254
    .line 255
    invoke-interface/range {v17 .. v23}, Lv0/F;->e(JIIILv0/E;)V

    .line 256
    .line 257
    .line 258
    goto :goto_7

    .line 259
    :cond_a
    invoke-virtual {v6}, LY/q;->u()I

    .line 260
    .line 261
    .line 262
    move-result v7

    .line 263
    const/4 v11, 0x0

    .line 264
    if-nez v7, :cond_c

    .line 265
    .line 266
    iget-boolean v14, v1, LB0/a;->c:Z

    .line 267
    .line 268
    if-nez v14, :cond_c

    .line 269
    .line 270
    invoke-virtual {v6}, LY/q;->a()I

    .line 271
    .line 272
    .line 273
    move-result v7

    .line 274
    new-array v14, v7, [B

    .line 275
    .line 276
    invoke-virtual {v6, v14, v11, v7}, LY/q;->f([BII)V

    .line 277
    .line 278
    .line 279
    new-instance v6, LT0/f;

    .line 280
    .line 281
    invoke-direct {v6, v14, v7}, LT0/f;-><init>([BI)V

    .line 282
    .line 283
    .line 284
    invoke-static {v6, v11}, Lv0/b;->n(LT0/f;Z)Lv0/a;

    .line 285
    .line 286
    .line 287
    move-result-object v6

    .line 288
    new-instance v7, LV/n;

    .line 289
    .line 290
    invoke-direct {v7}, LV/n;-><init>()V

    .line 291
    .line 292
    .line 293
    const-string v17, "audio/mp4a-latm"

    .line 294
    .line 295
    invoke-static/range {v17 .. v17}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    .line 296
    .line 297
    .line 298
    move-result-object v11

    .line 299
    iput-object v11, v7, LV/n;->m:Ljava/lang/String;

    .line 300
    .line 301
    iget-object v11, v6, Lv0/a;->a:Ljava/lang/String;

    .line 302
    .line 303
    iput-object v11, v7, LV/n;->j:Ljava/lang/String;

    .line 304
    .line 305
    iget v11, v6, Lv0/a;->c:I

    .line 306
    .line 307
    iput v11, v7, LV/n;->B:I

    .line 308
    .line 309
    iget v6, v6, Lv0/a;->b:I

    .line 310
    .line 311
    iput v6, v7, LV/n;->C:I

    .line 312
    .line 313
    invoke-static {v14}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 314
    .line 315
    .line 316
    move-result-object v6

    .line 317
    iput-object v6, v7, LV/n;->p:Ljava/util/List;

    .line 318
    .line 319
    new-instance v6, LV/o;

    .line 320
    .line 321
    invoke-direct {v6, v7}, LV/o;-><init>(LV/n;)V

    .line 322
    .line 323
    .line 324
    invoke-interface {v12, v6}, Lv0/F;->b(LV/o;)V

    .line 325
    .line 326
    .line 327
    iput-boolean v13, v1, LB0/a;->c:Z

    .line 328
    .line 329
    :cond_b
    const/4 v13, 0x0

    .line 330
    goto :goto_7

    .line 331
    :cond_c
    iget v11, v1, LB0/a;->d:I

    .line 332
    .line 333
    const/16 v14, 0xa

    .line 334
    .line 335
    if-ne v11, v14, :cond_d

    .line 336
    .line 337
    if-ne v7, v13, :cond_b

    .line 338
    .line 339
    :cond_d
    invoke-virtual {v6}, LY/q;->a()I

    .line 340
    .line 341
    .line 342
    move-result v7

    .line 343
    invoke-interface {v12, v7, v6}, Lv0/F;->a(ILY/q;)V

    .line 344
    .line 345
    .line 346
    iget-object v1, v1, LB0/e;->a:Ljava/lang/Object;

    .line 347
    .line 348
    move-object/from16 v17, v1

    .line 349
    .line 350
    check-cast v17, Lv0/F;

    .line 351
    .line 352
    const/16 v20, 0x1

    .line 353
    .line 354
    const/16 v22, 0x0

    .line 355
    .line 356
    const/16 v23, 0x0

    .line 357
    .line 358
    move/from16 v21, v7

    .line 359
    .line 360
    invoke-interface/range {v17 .. v23}, Lv0/F;->e(JIIILv0/E;)V

    .line 361
    .line 362
    .line 363
    :goto_7
    const/4 v1, 0x1

    .line 364
    goto/16 :goto_10

    .line 365
    .line 366
    :cond_e
    if-ne v1, v6, :cond_17

    .line 367
    .line 368
    iget-object v6, v0, LB0/b;->p:LB0/f;

    .line 369
    .line 370
    if-eqz v6, :cond_17

    .line 371
    .line 372
    iget-boolean v1, v0, LB0/b;->n:Z

    .line 373
    .line 374
    if-nez v1, :cond_f

    .line 375
    .line 376
    iget-object v1, v0, LB0/b;->f:Lv0/p;

    .line 377
    .line 378
    new-instance v6, Lv0/r;

    .line 379
    .line 380
    invoke-direct {v6, v9, v10}, Lv0/r;-><init>(J)V

    .line 381
    .line 382
    .line 383
    invoke-interface {v1, v6}, Lv0/p;->v(Lv0/z;)V

    .line 384
    .line 385
    .line 386
    iput-boolean v4, v0, LB0/b;->n:Z

    .line 387
    .line 388
    :cond_f
    iget-object v1, v0, LB0/b;->p:LB0/f;

    .line 389
    .line 390
    move-object/from16 v6, p1

    .line 391
    .line 392
    check-cast v6, Lv0/k;

    .line 393
    .line 394
    invoke-virtual {v0, v6}, LB0/b;->b(Lv0/k;)LY/q;

    .line 395
    .line 396
    .line 397
    move-result-object v6

    .line 398
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 399
    .line 400
    .line 401
    invoke-virtual {v6}, LY/q;->u()I

    .line 402
    .line 403
    .line 404
    move-result v7

    .line 405
    shr-int/lit8 v11, v7, 0x4

    .line 406
    .line 407
    and-int/lit8 v11, v11, 0xf

    .line 408
    .line 409
    and-int/lit8 v7, v7, 0xf

    .line 410
    .line 411
    const/4 v12, 0x7

    .line 412
    if-ne v7, v12, :cond_16

    .line 413
    .line 414
    iput v11, v1, LB0/f;->g:I

    .line 415
    .line 416
    const/4 v7, 0x5

    .line 417
    if-eq v11, v7, :cond_10

    .line 418
    .line 419
    const/4 v7, 0x1

    .line 420
    goto :goto_8

    .line 421
    :cond_10
    const/4 v7, 0x0

    .line 422
    :goto_8
    if-eqz v7, :cond_b

    .line 423
    .line 424
    invoke-virtual {v6}, LY/q;->u()I

    .line 425
    .line 426
    .line 427
    move-result v7

    .line 428
    iget-object v11, v6, LY/q;->a:[B

    .line 429
    .line 430
    iget v12, v6, LY/q;->b:I

    .line 431
    .line 432
    add-int/lit8 v13, v12, 0x1

    .line 433
    .line 434
    iput v13, v6, LY/q;->b:I

    .line 435
    .line 436
    aget-byte v14, v11, v12

    .line 437
    .line 438
    and-int/lit16 v14, v14, 0xff

    .line 439
    .line 440
    shl-int/lit8 v14, v14, 0x18

    .line 441
    .line 442
    shr-int/lit8 v14, v14, 0x8

    .line 443
    .line 444
    add-int/lit8 v15, v12, 0x2

    .line 445
    .line 446
    iput v15, v6, LY/q;->b:I

    .line 447
    .line 448
    aget-byte v13, v11, v13

    .line 449
    .line 450
    and-int/lit16 v13, v13, 0xff

    .line 451
    .line 452
    shl-int/lit8 v13, v13, 0x8

    .line 453
    .line 454
    or-int/2addr v13, v14

    .line 455
    add-int/lit8 v12, v12, 0x3

    .line 456
    .line 457
    iput v12, v6, LY/q;->b:I

    .line 458
    .line 459
    aget-byte v11, v11, v15

    .line 460
    .line 461
    and-int/lit16 v11, v11, 0xff

    .line 462
    .line 463
    or-int/2addr v11, v13

    .line 464
    int-to-long v11, v11

    .line 465
    const-wide/16 v13, 0x3e8

    .line 466
    .line 467
    mul-long v11, v11, v13

    .line 468
    .line 469
    add-long v23, v11, v18

    .line 470
    .line 471
    const/4 v11, 0x1

    .line 472
    iget-object v12, v1, LB0/e;->a:Ljava/lang/Object;

    .line 473
    .line 474
    check-cast v12, Lv0/F;

    .line 475
    .line 476
    const/4 v13, 0x0

    .line 477
    if-nez v7, :cond_12

    .line 478
    .line 479
    iget-boolean v14, v1, LB0/f;->e:Z

    .line 480
    .line 481
    if-nez v14, :cond_12

    .line 482
    .line 483
    new-instance v7, LY/q;

    .line 484
    .line 485
    invoke-virtual {v6}, LY/q;->a()I

    .line 486
    .line 487
    .line 488
    move-result v14

    .line 489
    new-array v14, v14, [B

    .line 490
    .line 491
    invoke-direct {v7, v14}, LY/q;-><init>([B)V

    .line 492
    .line 493
    .line 494
    invoke-virtual {v6}, LY/q;->a()I

    .line 495
    .line 496
    .line 497
    move-result v15

    .line 498
    invoke-virtual {v6, v14, v13, v15}, LY/q;->f([BII)V

    .line 499
    .line 500
    .line 501
    invoke-static {v7}, Lv0/c;->a(LY/q;)Lv0/c;

    .line 502
    .line 503
    .line 504
    move-result-object v6

    .line 505
    iget v7, v6, Lv0/c;->b:I

    .line 506
    .line 507
    iput v7, v1, LB0/f;->d:I

    .line 508
    .line 509
    new-instance v7, LV/n;

    .line 510
    .line 511
    invoke-direct {v7}, LV/n;-><init>()V

    .line 512
    .line 513
    .line 514
    const-string v14, "video/avc"

    .line 515
    .line 516
    invoke-static {v14}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    .line 517
    .line 518
    .line 519
    move-result-object v14

    .line 520
    iput-object v14, v7, LV/n;->m:Ljava/lang/String;

    .line 521
    .line 522
    iget-object v14, v6, Lv0/c;->l:Ljava/lang/String;

    .line 523
    .line 524
    iput-object v14, v7, LV/n;->j:Ljava/lang/String;

    .line 525
    .line 526
    iget v14, v6, Lv0/c;->c:I

    .line 527
    .line 528
    iput v14, v7, LV/n;->t:I

    .line 529
    .line 530
    iget v14, v6, Lv0/c;->d:I

    .line 531
    .line 532
    iput v14, v7, LV/n;->u:I

    .line 533
    .line 534
    iget v14, v6, Lv0/c;->k:F

    .line 535
    .line 536
    iput v14, v7, LV/n;->x:F

    .line 537
    .line 538
    iget-object v6, v6, Lv0/c;->a:Ljava/util/ArrayList;

    .line 539
    .line 540
    iput-object v6, v7, LV/n;->p:Ljava/util/List;

    .line 541
    .line 542
    new-instance v6, LV/o;

    .line 543
    .line 544
    invoke-direct {v6, v7}, LV/o;-><init>(LV/n;)V

    .line 545
    .line 546
    .line 547
    invoke-interface {v12, v6}, Lv0/F;->b(LV/o;)V

    .line 548
    .line 549
    .line 550
    iput-boolean v11, v1, LB0/f;->e:Z

    .line 551
    .line 552
    :cond_11
    :goto_9
    const/4 v11, 0x0

    .line 553
    goto :goto_c

    .line 554
    :cond_12
    if-ne v7, v11, :cond_11

    .line 555
    .line 556
    iget-boolean v7, v1, LB0/f;->e:Z

    .line 557
    .line 558
    if-eqz v7, :cond_11

    .line 559
    .line 560
    iget v7, v1, LB0/f;->g:I

    .line 561
    .line 562
    if-ne v7, v11, :cond_13

    .line 563
    .line 564
    const/16 v25, 0x1

    .line 565
    .line 566
    goto :goto_a

    .line 567
    :cond_13
    const/16 v25, 0x0

    .line 568
    .line 569
    :goto_a
    iget-boolean v7, v1, LB0/f;->f:Z

    .line 570
    .line 571
    if-nez v7, :cond_14

    .line 572
    .line 573
    if-nez v25, :cond_14

    .line 574
    .line 575
    goto :goto_9

    .line 576
    :cond_14
    iget-object v7, v1, LB0/f;->c:LY/q;

    .line 577
    .line 578
    iget-object v14, v7, LY/q;->a:[B

    .line 579
    .line 580
    aput-byte v13, v14, v13

    .line 581
    .line 582
    aput-byte v13, v14, v11

    .line 583
    .line 584
    const/4 v15, 0x2

    .line 585
    aput-byte v13, v14, v15

    .line 586
    .line 587
    iget v14, v1, LB0/f;->d:I

    .line 588
    .line 589
    const/4 v15, 0x4

    .line 590
    rsub-int/lit8 v14, v14, 0x4

    .line 591
    .line 592
    const/16 v26, 0x0

    .line 593
    .line 594
    :goto_b
    invoke-virtual {v6}, LY/q;->a()I

    .line 595
    .line 596
    .line 597
    move-result v16

    .line 598
    if-lez v16, :cond_15

    .line 599
    .line 600
    iget-object v3, v7, LY/q;->a:[B

    .line 601
    .line 602
    iget v8, v1, LB0/f;->d:I

    .line 603
    .line 604
    invoke-virtual {v6, v3, v14, v8}, LY/q;->f([BII)V

    .line 605
    .line 606
    .line 607
    invoke-virtual {v7, v13}, LY/q;->G(I)V

    .line 608
    .line 609
    .line 610
    invoke-virtual {v7}, LY/q;->y()I

    .line 611
    .line 612
    .line 613
    move-result v3

    .line 614
    iget-object v8, v1, LB0/f;->b:LY/q;

    .line 615
    .line 616
    invoke-virtual {v8, v13}, LY/q;->G(I)V

    .line 617
    .line 618
    .line 619
    invoke-interface {v12, v15, v8}, Lv0/F;->a(ILY/q;)V

    .line 620
    .line 621
    .line 622
    add-int/lit8 v26, v26, 0x4

    .line 623
    .line 624
    invoke-interface {v12, v3, v6}, Lv0/F;->a(ILY/q;)V

    .line 625
    .line 626
    .line 627
    add-int v26, v26, v3

    .line 628
    .line 629
    const/4 v8, 0x2

    .line 630
    goto :goto_b

    .line 631
    :cond_15
    const/16 v28, 0x0

    .line 632
    .line 633
    iget-object v3, v1, LB0/e;->a:Ljava/lang/Object;

    .line 634
    .line 635
    move-object/from16 v22, v3

    .line 636
    .line 637
    check-cast v22, Lv0/F;

    .line 638
    .line 639
    const/16 v27, 0x0

    .line 640
    .line 641
    invoke-interface/range {v22 .. v28}, Lv0/F;->e(JIIILv0/E;)V

    .line 642
    .line 643
    .line 644
    iput-boolean v11, v1, LB0/f;->f:Z

    .line 645
    .line 646
    :goto_c
    if-eqz v11, :cond_b

    .line 647
    .line 648
    const/4 v13, 0x1

    .line 649
    goto/16 :goto_7

    .line 650
    .line 651
    :cond_16
    new-instance v1, LB0/d;

    .line 652
    .line 653
    const-string v2, "Video format not supported: "

    .line 654
    .line 655
    invoke-static {v7, v2}, LE/h;->k(ILjava/lang/String;)Ljava/lang/String;

    .line 656
    .line 657
    .line 658
    move-result-object v2

    .line 659
    invoke-direct {v1, v2}, LB0/d;-><init>(Ljava/lang/String;)V

    .line 660
    .line 661
    .line 662
    throw v1

    .line 663
    :cond_17
    const/16 v3, 0x12

    .line 664
    .line 665
    if-ne v1, v3, :cond_20

    .line 666
    .line 667
    iget-boolean v1, v0, LB0/b;->n:Z

    .line 668
    .line 669
    if-nez v1, :cond_20

    .line 670
    .line 671
    move-object/from16 v1, p1

    .line 672
    .line 673
    check-cast v1, Lv0/k;

    .line 674
    .line 675
    invoke-virtual {v0, v1}, LB0/b;->b(Lv0/k;)LY/q;

    .line 676
    .line 677
    .line 678
    move-result-object v1

    .line 679
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 680
    .line 681
    .line 682
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 683
    .line 684
    .line 685
    invoke-virtual {v1}, LY/q;->u()I

    .line 686
    .line 687
    .line 688
    move-result v3

    .line 689
    const/4 v6, 0x2

    .line 690
    const/4 v7, 0x0

    .line 691
    if-eq v3, v6, :cond_18

    .line 692
    .line 693
    goto/16 :goto_e

    .line 694
    .line 695
    :cond_18
    invoke-static {v1}, LB0/c;->s(LY/q;)Ljava/lang/String;

    .line 696
    .line 697
    .line 698
    move-result-object v3

    .line 699
    const-string v6, "onMetaData"

    .line 700
    .line 701
    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 702
    .line 703
    .line 704
    move-result v3

    .line 705
    if-nez v3, :cond_19

    .line 706
    .line 707
    goto/16 :goto_e

    .line 708
    .line 709
    :cond_19
    invoke-virtual {v1}, LY/q;->a()I

    .line 710
    .line 711
    .line 712
    move-result v3

    .line 713
    if-nez v3, :cond_1a

    .line 714
    .line 715
    goto/16 :goto_e

    .line 716
    .line 717
    :cond_1a
    invoke-virtual {v1}, LY/q;->u()I

    .line 718
    .line 719
    .line 720
    move-result v3

    .line 721
    const/16 v6, 0x8

    .line 722
    .line 723
    if-eq v3, v6, :cond_1b

    .line 724
    .line 725
    goto/16 :goto_e

    .line 726
    .line 727
    :cond_1b
    invoke-static {v1}, LB0/c;->r(LY/q;)Ljava/util/HashMap;

    .line 728
    .line 729
    .line 730
    move-result-object v1

    .line 731
    const-string v3, "duration"

    .line 732
    .line 733
    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 734
    .line 735
    .line 736
    move-result-object v3

    .line 737
    instance-of v6, v3, Ljava/lang/Double;

    .line 738
    .line 739
    const-wide v11, 0x412e848000000000L    # 1000000.0

    .line 740
    .line 741
    .line 742
    .line 743
    .line 744
    if-eqz v6, :cond_1c

    .line 745
    .line 746
    check-cast v3, Ljava/lang/Double;

    .line 747
    .line 748
    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    .line 749
    .line 750
    .line 751
    move-result-wide v13

    .line 752
    const-wide/16 v17, 0x0

    .line 753
    .line 754
    cmpl-double v3, v13, v17

    .line 755
    .line 756
    if-lez v3, :cond_1c

    .line 757
    .line 758
    mul-double v13, v13, v11

    .line 759
    .line 760
    double-to-long v13, v13

    .line 761
    iput-wide v13, v5, LB0/c;->b:J

    .line 762
    .line 763
    :cond_1c
    const-string v3, "keyframes"

    .line 764
    .line 765
    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 766
    .line 767
    .line 768
    move-result-object v1

    .line 769
    instance-of v3, v1, Ljava/util/Map;

    .line 770
    .line 771
    if-eqz v3, :cond_1e

    .line 772
    .line 773
    check-cast v1, Ljava/util/Map;

    .line 774
    .line 775
    const-string v3, "filepositions"

    .line 776
    .line 777
    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 778
    .line 779
    .line 780
    move-result-object v3

    .line 781
    const-string v6, "times"

    .line 782
    .line 783
    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 784
    .line 785
    .line 786
    move-result-object v1

    .line 787
    instance-of v6, v3, Ljava/util/List;

    .line 788
    .line 789
    if-eqz v6, :cond_1e

    .line 790
    .line 791
    instance-of v6, v1, Ljava/util/List;

    .line 792
    .line 793
    if-eqz v6, :cond_1e

    .line 794
    .line 795
    check-cast v3, Ljava/util/List;

    .line 796
    .line 797
    check-cast v1, Ljava/util/List;

    .line 798
    .line 799
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 800
    .line 801
    .line 802
    move-result v6

    .line 803
    new-array v8, v6, [J

    .line 804
    .line 805
    iput-object v8, v5, LB0/c;->c:[J

    .line 806
    .line 807
    new-array v8, v6, [J

    .line 808
    .line 809
    iput-object v8, v5, LB0/c;->d:[J

    .line 810
    .line 811
    const/4 v8, 0x0

    .line 812
    :goto_d
    if-ge v8, v6, :cond_1e

    .line 813
    .line 814
    invoke-interface {v3, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 815
    .line 816
    .line 817
    move-result-object v13

    .line 818
    invoke-interface {v1, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 819
    .line 820
    .line 821
    move-result-object v14

    .line 822
    instance-of v15, v14, Ljava/lang/Double;

    .line 823
    .line 824
    if-eqz v15, :cond_1d

    .line 825
    .line 826
    instance-of v15, v13, Ljava/lang/Double;

    .line 827
    .line 828
    if-eqz v15, :cond_1d

    .line 829
    .line 830
    iget-object v15, v5, LB0/c;->c:[J

    .line 831
    .line 832
    check-cast v14, Ljava/lang/Double;

    .line 833
    .line 834
    invoke-virtual {v14}, Ljava/lang/Double;->doubleValue()D

    .line 835
    .line 836
    .line 837
    move-result-wide v17

    .line 838
    move-object/from16 v19, v3

    .line 839
    .line 840
    mul-double v2, v17, v11

    .line 841
    .line 842
    double-to-long v2, v2

    .line 843
    aput-wide v2, v15, v8

    .line 844
    .line 845
    iget-object v2, v5, LB0/c;->d:[J

    .line 846
    .line 847
    check-cast v13, Ljava/lang/Double;

    .line 848
    .line 849
    invoke-virtual {v13}, Ljava/lang/Double;->longValue()J

    .line 850
    .line 851
    .line 852
    move-result-wide v17

    .line 853
    aput-wide v17, v2, v8

    .line 854
    .line 855
    add-int/lit8 v8, v8, 0x1

    .line 856
    .line 857
    move-object/from16 v3, v19

    .line 858
    .line 859
    const/4 v2, 0x4

    .line 860
    goto :goto_d

    .line 861
    :cond_1d
    new-array v1, v7, [J

    .line 862
    .line 863
    iput-object v1, v5, LB0/c;->c:[J

    .line 864
    .line 865
    new-array v1, v7, [J

    .line 866
    .line 867
    iput-object v1, v5, LB0/c;->d:[J

    .line 868
    .line 869
    :cond_1e
    :goto_e
    iget-wide v1, v5, LB0/c;->b:J

    .line 870
    .line 871
    cmp-long v3, v1, v9

    .line 872
    .line 873
    if-eqz v3, :cond_1f

    .line 874
    .line 875
    iget-object v3, v0, LB0/b;->f:Lv0/p;

    .line 876
    .line 877
    new-instance v6, Lv0/w;

    .line 878
    .line 879
    iget-object v7, v5, LB0/c;->d:[J

    .line 880
    .line 881
    iget-object v8, v5, LB0/c;->c:[J

    .line 882
    .line 883
    invoke-direct {v6, v1, v2, v7, v8}, Lv0/w;-><init>(J[J[J)V

    .line 884
    .line 885
    .line 886
    invoke-interface {v3, v6}, Lv0/p;->v(Lv0/z;)V

    .line 887
    .line 888
    .line 889
    iput-boolean v4, v0, LB0/b;->n:Z

    .line 890
    .line 891
    :cond_1f
    const/4 v1, 0x1

    .line 892
    :goto_f
    const/4 v13, 0x0

    .line 893
    goto :goto_10

    .line 894
    :cond_20
    iget v1, v0, LB0/b;->l:I

    .line 895
    .line 896
    move-object/from16 v2, p1

    .line 897
    .line 898
    check-cast v2, Lv0/k;

    .line 899
    .line 900
    invoke-virtual {v2, v1}, Lv0/k;->b(I)V

    .line 901
    .line 902
    .line 903
    const/4 v1, 0x0

    .line 904
    goto :goto_f

    .line 905
    :goto_10
    iget-boolean v2, v0, LB0/b;->h:Z

    .line 906
    .line 907
    if-nez v2, :cond_22

    .line 908
    .line 909
    if-eqz v13, :cond_22

    .line 910
    .line 911
    iput-boolean v4, v0, LB0/b;->h:Z

    .line 912
    .line 913
    iget-wide v2, v5, LB0/c;->b:J

    .line 914
    .line 915
    cmp-long v4, v2, v9

    .line 916
    .line 917
    if-nez v4, :cond_21

    .line 918
    .line 919
    iget-wide v2, v0, LB0/b;->m:J

    .line 920
    .line 921
    neg-long v11, v2

    .line 922
    goto :goto_11

    .line 923
    :cond_21
    const-wide/16 v11, 0x0

    .line 924
    .line 925
    :goto_11
    iput-wide v11, v0, LB0/b;->i:J

    .line 926
    .line 927
    :cond_22
    const/4 v2, 0x4

    .line 928
    iput v2, v0, LB0/b;->j:I

    .line 929
    .line 930
    const/4 v2, 0x2

    .line 931
    iput v2, v0, LB0/b;->g:I

    .line 932
    .line 933
    if-eqz v1, :cond_0

    .line 934
    .line 935
    const/4 v1, 0x0

    .line 936
    return v1

    .line 937
    :cond_23
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 938
    .line 939
    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    .line 940
    .line 941
    .line 942
    throw v1

    .line 943
    :cond_24
    const/4 v1, 0x0

    .line 944
    iget-object v2, v0, LB0/b;->c:LY/q;

    .line 945
    .line 946
    iget-object v3, v2, LY/q;->a:[B

    .line 947
    .line 948
    const/16 v6, 0xb

    .line 949
    .line 950
    move-object/from16 v7, p1

    .line 951
    .line 952
    check-cast v7, Lv0/k;

    .line 953
    .line 954
    invoke-virtual {v7, v3, v1, v6, v4}, Lv0/k;->c([BIIZ)Z

    .line 955
    .line 956
    .line 957
    move-result v3

    .line 958
    if-nez v3, :cond_25

    .line 959
    .line 960
    return v5

    .line 961
    :cond_25
    invoke-virtual {v2, v1}, LY/q;->G(I)V

    .line 962
    .line 963
    .line 964
    invoke-virtual {v2}, LY/q;->u()I

    .line 965
    .line 966
    .line 967
    move-result v1

    .line 968
    iput v1, v0, LB0/b;->k:I

    .line 969
    .line 970
    invoke-virtual {v2}, LY/q;->x()I

    .line 971
    .line 972
    .line 973
    move-result v1

    .line 974
    iput v1, v0, LB0/b;->l:I

    .line 975
    .line 976
    invoke-virtual {v2}, LY/q;->x()I

    .line 977
    .line 978
    .line 979
    move-result v1

    .line 980
    int-to-long v3, v1

    .line 981
    iput-wide v3, v0, LB0/b;->m:J

    .line 982
    .line 983
    invoke-virtual {v2}, LY/q;->u()I

    .line 984
    .line 985
    .line 986
    move-result v1

    .line 987
    shl-int/lit8 v1, v1, 0x18

    .line 988
    .line 989
    int-to-long v3, v1

    .line 990
    iget-wide v5, v0, LB0/b;->m:J

    .line 991
    .line 992
    or-long/2addr v3, v5

    .line 993
    const-wide/16 v5, 0x3e8

    .line 994
    .line 995
    mul-long v3, v3, v5

    .line 996
    .line 997
    iput-wide v3, v0, LB0/b;->m:J

    .line 998
    .line 999
    invoke-virtual {v2, v9}, LY/q;->H(I)V

    .line 1000
    .line 1001
    .line 1002
    const/4 v1, 0x4

    .line 1003
    iput v1, v0, LB0/b;->g:I

    .line 1004
    .line 1005
    goto/16 :goto_0

    .line 1006
    .line 1007
    :cond_26
    iget v1, v0, LB0/b;->j:I

    .line 1008
    .line 1009
    move-object/from16 v2, p1

    .line 1010
    .line 1011
    check-cast v2, Lv0/k;

    .line 1012
    .line 1013
    invoke-virtual {v2, v1}, Lv0/k;->b(I)V

    .line 1014
    .line 1015
    .line 1016
    const/4 v1, 0x0

    .line 1017
    iput v1, v0, LB0/b;->j:I

    .line 1018
    .line 1019
    iput v9, v0, LB0/b;->g:I

    .line 1020
    .line 1021
    goto/16 :goto_0

    .line 1022
    .line 1023
    :cond_27
    const/4 v1, 0x0

    .line 1024
    iget-object v2, v0, LB0/b;->b:LY/q;

    .line 1025
    .line 1026
    iget-object v3, v2, LY/q;->a:[B

    .line 1027
    .line 1028
    move-object/from16 v8, p1

    .line 1029
    .line 1030
    check-cast v8, Lv0/k;

    .line 1031
    .line 1032
    invoke-virtual {v8, v3, v1, v6, v4}, Lv0/k;->c([BIIZ)Z

    .line 1033
    .line 1034
    .line 1035
    move-result v3

    .line 1036
    if-nez v3, :cond_28

    .line 1037
    .line 1038
    return v5

    .line 1039
    :cond_28
    invoke-virtual {v2, v1}, LY/q;->G(I)V

    .line 1040
    .line 1041
    .line 1042
    const/4 v3, 0x4

    .line 1043
    invoke-virtual {v2, v3}, LY/q;->H(I)V

    .line 1044
    .line 1045
    .line 1046
    invoke-virtual {v2}, LY/q;->u()I

    .line 1047
    .line 1048
    .line 1049
    move-result v3

    .line 1050
    and-int/lit8 v5, v3, 0x4

    .line 1051
    .line 1052
    if-eqz v5, :cond_29

    .line 1053
    .line 1054
    const/4 v5, 0x1

    .line 1055
    goto :goto_12

    .line 1056
    :cond_29
    const/4 v5, 0x0

    .line 1057
    :goto_12
    and-int/lit8 v3, v3, 0x1

    .line 1058
    .line 1059
    if-eqz v3, :cond_2a

    .line 1060
    .line 1061
    const/4 v3, 0x1

    .line 1062
    goto :goto_13

    .line 1063
    :cond_2a
    const/4 v3, 0x0

    .line 1064
    :goto_13
    if-eqz v5, :cond_2b

    .line 1065
    .line 1066
    iget-object v1, v0, LB0/b;->o:LB0/a;

    .line 1067
    .line 1068
    if-nez v1, :cond_2b

    .line 1069
    .line 1070
    new-instance v1, LB0/a;

    .line 1071
    .line 1072
    iget-object v5, v0, LB0/b;->f:Lv0/p;

    .line 1073
    .line 1074
    invoke-interface {v5, v7, v4}, Lv0/p;->s(II)Lv0/F;

    .line 1075
    .line 1076
    .line 1077
    move-result-object v4

    .line 1078
    invoke-direct {v1, v4}, LB0/e;-><init>(Lv0/F;)V

    .line 1079
    .line 1080
    .line 1081
    iput-object v1, v0, LB0/b;->o:LB0/a;

    .line 1082
    .line 1083
    :cond_2b
    if-eqz v3, :cond_2c

    .line 1084
    .line 1085
    iget-object v1, v0, LB0/b;->p:LB0/f;

    .line 1086
    .line 1087
    if-nez v1, :cond_2c

    .line 1088
    .line 1089
    new-instance v1, LB0/f;

    .line 1090
    .line 1091
    iget-object v3, v0, LB0/b;->f:Lv0/p;

    .line 1092
    .line 1093
    const/4 v4, 0x2

    .line 1094
    invoke-interface {v3, v6, v4}, Lv0/p;->s(II)Lv0/F;

    .line 1095
    .line 1096
    .line 1097
    move-result-object v3

    .line 1098
    invoke-direct {v1, v3}, LB0/f;-><init>(Lv0/F;)V

    .line 1099
    .line 1100
    .line 1101
    iput-object v1, v0, LB0/b;->p:LB0/f;

    .line 1102
    .line 1103
    :cond_2c
    iget-object v1, v0, LB0/b;->f:Lv0/p;

    .line 1104
    .line 1105
    invoke-interface {v1}, Lv0/p;->o()V

    .line 1106
    .line 1107
    .line 1108
    invoke-virtual {v2}, LY/q;->h()I

    .line 1109
    .line 1110
    .line 1111
    move-result v1

    .line 1112
    add-int/lit8 v1, v1, -0x5

    .line 1113
    .line 1114
    iput v1, v0, LB0/b;->j:I

    .line 1115
    .line 1116
    const/4 v1, 0x2

    .line 1117
    iput v1, v0, LB0/b;->g:I

    .line 1118
    .line 1119
    goto/16 :goto_0
.end method

.method public final d(Lv0/p;)V
    .locals 0

    .line 1
    iput-object p1, p0, LB0/b;->f:Lv0/p;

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
    .locals 2

    .line 1
    const-wide/16 p3, 0x0

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    cmp-long v1, p1, p3

    .line 5
    .line 6
    if-nez v1, :cond_0

    .line 7
    .line 8
    const/4 p1, 0x1

    .line 9
    iput p1, p0, LB0/b;->g:I

    .line 10
    .line 11
    iput-boolean v0, p0, LB0/b;->h:Z

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    const/4 p1, 0x3

    .line 15
    iput p1, p0, LB0/b;->g:I

    .line 16
    .line 17
    :goto_0
    iput v0, p0, LB0/b;->j:I

    .line 18
    .line 19
    return-void
.end method

.method public final l(Lv0/o;)Z
    .locals 4

    .line 1
    iget-object v0, p0, LB0/b;->a:LY/q;

    .line 2
    .line 3
    iget-object v1, v0, LY/q;->a:[B

    .line 4
    .line 5
    check-cast p1, Lv0/k;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    const/4 v3, 0x3

    .line 9
    invoke-virtual {p1, v1, v2, v3, v2}, Lv0/k;->g([BIIZ)Z

    .line 10
    .line 11
    .line 12
    invoke-virtual {v0, v2}, LY/q;->G(I)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0}, LY/q;->x()I

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    const v3, 0x464c56

    .line 20
    .line 21
    .line 22
    if-eq v1, v3, :cond_0

    .line 23
    .line 24
    return v2

    .line 25
    :cond_0
    iget-object v1, v0, LY/q;->a:[B

    .line 26
    .line 27
    const/4 v3, 0x2

    .line 28
    invoke-virtual {p1, v1, v2, v3, v2}, Lv0/k;->g([BIIZ)Z

    .line 29
    .line 30
    .line 31
    invoke-virtual {v0, v2}, LY/q;->G(I)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {v0}, LY/q;->A()I

    .line 35
    .line 36
    .line 37
    move-result v1

    .line 38
    and-int/lit16 v1, v1, 0xfa

    .line 39
    .line 40
    if-eqz v1, :cond_1

    .line 41
    .line 42
    return v2

    .line 43
    :cond_1
    iget-object v1, v0, LY/q;->a:[B

    .line 44
    .line 45
    const/4 v3, 0x4

    .line 46
    invoke-virtual {p1, v1, v2, v3, v2}, Lv0/k;->g([BIIZ)Z

    .line 47
    .line 48
    .line 49
    invoke-virtual {v0, v2}, LY/q;->G(I)V

    .line 50
    .line 51
    .line 52
    invoke-virtual {v0}, LY/q;->h()I

    .line 53
    .line 54
    .line 55
    move-result v1

    .line 56
    iput v2, p1, Lv0/k;->l:I

    .line 57
    .line 58
    invoke-virtual {p1, v1, v2}, Lv0/k;->o(IZ)Z

    .line 59
    .line 60
    .line 61
    iget-object v1, v0, LY/q;->a:[B

    .line 62
    .line 63
    invoke-virtual {p1, v1, v2, v3, v2}, Lv0/k;->g([BIIZ)Z

    .line 64
    .line 65
    .line 66
    invoke-virtual {v0, v2}, LY/q;->G(I)V

    .line 67
    .line 68
    .line 69
    invoke-virtual {v0}, LY/q;->h()I

    .line 70
    .line 71
    .line 72
    move-result p1

    .line 73
    if-nez p1, :cond_2

    .line 74
    .line 75
    const/4 v2, 0x1

    .line 76
    :cond_2
    return v2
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
