.class public final Lb1/p;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lb1/h;


# instance fields
.field public final a:LE/o;

.field public final b:Z

.field public final c:Z

.field public final d:Lb1/w;

.field public final e:Lb1/w;

.field public final f:Lb1/w;

.field public g:J

.field public final h:[Z

.field public i:Ljava/lang/String;

.field public j:Lv0/F;

.field public k:Lb1/o;

.field public l:Z

.field public m:J

.field public n:Z

.field public final o:LY/q;


# direct methods
.method public constructor <init>(LE/o;ZZ)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lb1/p;->a:LE/o;

    .line 5
    .line 6
    iput-boolean p2, p0, Lb1/p;->b:Z

    .line 7
    .line 8
    iput-boolean p3, p0, Lb1/p;->c:Z

    .line 9
    .line 10
    const/4 p1, 0x3

    .line 11
    new-array p1, p1, [Z

    .line 12
    .line 13
    iput-object p1, p0, Lb1/p;->h:[Z

    .line 14
    .line 15
    new-instance p1, Lb1/w;

    .line 16
    .line 17
    const/4 p2, 0x7

    .line 18
    invoke-direct {p1, p2}, Lb1/w;-><init>(I)V

    .line 19
    .line 20
    .line 21
    iput-object p1, p0, Lb1/p;->d:Lb1/w;

    .line 22
    .line 23
    new-instance p1, Lb1/w;

    .line 24
    .line 25
    const/16 p2, 0x8

    .line 26
    .line 27
    invoke-direct {p1, p2}, Lb1/w;-><init>(I)V

    .line 28
    .line 29
    .line 30
    iput-object p1, p0, Lb1/p;->e:Lb1/w;

    .line 31
    .line 32
    new-instance p1, Lb1/w;

    .line 33
    .line 34
    const/4 p2, 0x6

    .line 35
    invoke-direct {p1, p2}, Lb1/w;-><init>(I)V

    .line 36
    .line 37
    .line 38
    iput-object p1, p0, Lb1/p;->f:Lb1/w;

    .line 39
    .line 40
    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    .line 41
    .line 42
    .line 43
    .line 44
    .line 45
    iput-wide p1, p0, Lb1/p;->m:J

    .line 46
    .line 47
    new-instance p1, LY/q;

    .line 48
    .line 49
    invoke-direct {p1}, LY/q;-><init>()V

    .line 50
    .line 51
    .line 52
    iput-object p1, p0, Lb1/p;->o:LY/q;

    .line 53
    .line 54
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    .line 1
    const-wide/16 v0, 0x0

    .line 2
    .line 3
    iput-wide v0, p0, Lb1/p;->g:J

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    iput-boolean v0, p0, Lb1/p;->n:Z

    .line 7
    .line 8
    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    .line 9
    .line 10
    .line 11
    .line 12
    .line 13
    iput-wide v1, p0, Lb1/p;->m:J

    .line 14
    .line 15
    iget-object v1, p0, Lb1/p;->h:[Z

    .line 16
    .line 17
    invoke-static {v1}, LZ/p;->a([Z)V

    .line 18
    .line 19
    .line 20
    iget-object v1, p0, Lb1/p;->d:Lb1/w;

    .line 21
    .line 22
    invoke-virtual {v1}, Lb1/w;->g()V

    .line 23
    .line 24
    .line 25
    iget-object v1, p0, Lb1/p;->e:Lb1/w;

    .line 26
    .line 27
    invoke-virtual {v1}, Lb1/w;->g()V

    .line 28
    .line 29
    .line 30
    iget-object v1, p0, Lb1/p;->f:Lb1/w;

    .line 31
    .line 32
    invoke-virtual {v1}, Lb1/w;->g()V

    .line 33
    .line 34
    .line 35
    iget-object v1, p0, Lb1/p;->a:LE/o;

    .line 36
    .line 37
    iget-object v1, v1, LE/o;->i:Ljava/lang/Object;

    .line 38
    .line 39
    check-cast v1, LZ/s;

    .line 40
    .line 41
    invoke-virtual {v1, v0}, LZ/s;->i(I)V

    .line 42
    .line 43
    .line 44
    iget-object v1, p0, Lb1/p;->k:Lb1/o;

    .line 45
    .line 46
    if-eqz v1, :cond_0

    .line 47
    .line 48
    iput-boolean v0, v1, Lb1/o;->k:Z

    .line 49
    .line 50
    iput-boolean v0, v1, Lb1/o;->o:Z

    .line 51
    .line 52
    iget-object v1, v1, Lb1/o;->n:Lb1/n;

    .line 53
    .line 54
    iput-boolean v0, v1, Lb1/n;->b:Z

    .line 55
    .line 56
    iput-boolean v0, v1, Lb1/n;->a:Z

    .line 57
    .line 58
    :cond_0
    return-void
.end method

.method public final b([BII)V
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move/from16 v2, p2

    .line 6
    .line 7
    move/from16 v3, p3

    .line 8
    .line 9
    iget-boolean v4, v0, Lb1/p;->l:Z

    .line 10
    .line 11
    if-eqz v4, :cond_0

    .line 12
    .line 13
    iget-object v4, v0, Lb1/p;->k:Lb1/o;

    .line 14
    .line 15
    iget-boolean v4, v4, Lb1/o;->c:Z

    .line 16
    .line 17
    if-eqz v4, :cond_1

    .line 18
    .line 19
    :cond_0
    iget-object v4, v0, Lb1/p;->d:Lb1/w;

    .line 20
    .line 21
    invoke-virtual {v4, v1, v2, v3}, Lb1/w;->a([BII)V

    .line 22
    .line 23
    .line 24
    iget-object v4, v0, Lb1/p;->e:Lb1/w;

    .line 25
    .line 26
    invoke-virtual {v4, v1, v2, v3}, Lb1/w;->a([BII)V

    .line 27
    .line 28
    .line 29
    :cond_1
    iget-object v4, v0, Lb1/p;->f:Lb1/w;

    .line 30
    .line 31
    invoke-virtual {v4, v1, v2, v3}, Lb1/w;->a([BII)V

    .line 32
    .line 33
    .line 34
    iget-object v4, v0, Lb1/p;->k:Lb1/o;

    .line 35
    .line 36
    iget-boolean v5, v4, Lb1/o;->k:Z

    .line 37
    .line 38
    if-nez v5, :cond_2

    .line 39
    .line 40
    goto/16 :goto_7

    .line 41
    .line 42
    :cond_2
    sub-int/2addr v3, v2

    .line 43
    iget-object v5, v4, Lb1/o;->g:[B

    .line 44
    .line 45
    array-length v6, v5

    .line 46
    iget v7, v4, Lb1/o;->h:I

    .line 47
    .line 48
    add-int/2addr v7, v3

    .line 49
    const/4 v8, 0x2

    .line 50
    if-ge v6, v7, :cond_3

    .line 51
    .line 52
    mul-int/lit8 v7, v7, 0x2

    .line 53
    .line 54
    invoke-static {v5, v7}, Ljava/util/Arrays;->copyOf([BI)[B

    .line 55
    .line 56
    .line 57
    move-result-object v5

    .line 58
    iput-object v5, v4, Lb1/o;->g:[B

    .line 59
    .line 60
    :cond_3
    iget-object v5, v4, Lb1/o;->g:[B

    .line 61
    .line 62
    iget v6, v4, Lb1/o;->h:I

    .line 63
    .line 64
    invoke-static {v1, v2, v5, v6, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 65
    .line 66
    .line 67
    iget v1, v4, Lb1/o;->h:I

    .line 68
    .line 69
    add-int/2addr v1, v3

    .line 70
    iput v1, v4, Lb1/o;->h:I

    .line 71
    .line 72
    iget-object v2, v4, Lb1/o;->g:[B

    .line 73
    .line 74
    iget-object v3, v4, Lb1/o;->f:LT0/f;

    .line 75
    .line 76
    iput-object v2, v3, LT0/f;->b:[B

    .line 77
    .line 78
    const/4 v2, 0x0

    .line 79
    iput v2, v3, LT0/f;->d:I

    .line 80
    .line 81
    iput v1, v3, LT0/f;->c:I

    .line 82
    .line 83
    iput v2, v3, LT0/f;->e:I

    .line 84
    .line 85
    invoke-virtual {v3}, LT0/f;->a()V

    .line 86
    .line 87
    .line 88
    const/16 v1, 0x8

    .line 89
    .line 90
    invoke-virtual {v3, v1}, LT0/f;->d(I)Z

    .line 91
    .line 92
    .line 93
    move-result v1

    .line 94
    if-nez v1, :cond_4

    .line 95
    .line 96
    goto/16 :goto_7

    .line 97
    .line 98
    :cond_4
    invoke-virtual {v3}, LT0/f;->t()V

    .line 99
    .line 100
    .line 101
    invoke-virtual {v3, v8}, LT0/f;->i(I)I

    .line 102
    .line 103
    .line 104
    move-result v1

    .line 105
    const/4 v5, 0x5

    .line 106
    invoke-virtual {v3, v5}, LT0/f;->u(I)V

    .line 107
    .line 108
    .line 109
    invoke-virtual {v3}, LT0/f;->e()Z

    .line 110
    .line 111
    .line 112
    move-result v6

    .line 113
    if-nez v6, :cond_5

    .line 114
    .line 115
    goto/16 :goto_7

    .line 116
    .line 117
    :cond_5
    invoke-virtual {v3}, LT0/f;->m()I

    .line 118
    .line 119
    .line 120
    invoke-virtual {v3}, LT0/f;->e()Z

    .line 121
    .line 122
    .line 123
    move-result v6

    .line 124
    if-nez v6, :cond_6

    .line 125
    .line 126
    goto/16 :goto_7

    .line 127
    .line 128
    :cond_6
    invoke-virtual {v3}, LT0/f;->m()I

    .line 129
    .line 130
    .line 131
    move-result v6

    .line 132
    iget-boolean v7, v4, Lb1/o;->c:Z

    .line 133
    .line 134
    const/4 v9, 0x1

    .line 135
    if-nez v7, :cond_7

    .line 136
    .line 137
    iput-boolean v2, v4, Lb1/o;->k:Z

    .line 138
    .line 139
    iget-object v1, v4, Lb1/o;->n:Lb1/n;

    .line 140
    .line 141
    iput v6, v1, Lb1/n;->e:I

    .line 142
    .line 143
    iput-boolean v9, v1, Lb1/n;->b:Z

    .line 144
    .line 145
    goto/16 :goto_7

    .line 146
    .line 147
    :cond_7
    invoke-virtual {v3}, LT0/f;->e()Z

    .line 148
    .line 149
    .line 150
    move-result v7

    .line 151
    if-nez v7, :cond_8

    .line 152
    .line 153
    goto/16 :goto_7

    .line 154
    .line 155
    :cond_8
    invoke-virtual {v3}, LT0/f;->m()I

    .line 156
    .line 157
    .line 158
    move-result v7

    .line 159
    iget-object v10, v4, Lb1/o;->e:Landroid/util/SparseArray;

    .line 160
    .line 161
    invoke-virtual {v10, v7}, Landroid/util/SparseArray;->indexOfKey(I)I

    .line 162
    .line 163
    .line 164
    move-result v11

    .line 165
    if-gez v11, :cond_9

    .line 166
    .line 167
    iput-boolean v2, v4, Lb1/o;->k:Z

    .line 168
    .line 169
    goto/16 :goto_7

    .line 170
    .line 171
    :cond_9
    invoke-virtual {v10, v7}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 172
    .line 173
    .line 174
    move-result-object v10

    .line 175
    check-cast v10, LZ/n;

    .line 176
    .line 177
    iget-object v11, v4, Lb1/o;->d:Landroid/util/SparseArray;

    .line 178
    .line 179
    iget v12, v10, LZ/n;->a:I

    .line 180
    .line 181
    invoke-virtual {v11, v12}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 182
    .line 183
    .line 184
    move-result-object v11

    .line 185
    check-cast v11, LZ/o;

    .line 186
    .line 187
    iget-boolean v12, v11, LZ/o;->j:Z

    .line 188
    .line 189
    if-eqz v12, :cond_b

    .line 190
    .line 191
    invoke-virtual {v3, v8}, LT0/f;->d(I)Z

    .line 192
    .line 193
    .line 194
    move-result v12

    .line 195
    if-nez v12, :cond_a

    .line 196
    .line 197
    goto/16 :goto_7

    .line 198
    .line 199
    :cond_a
    invoke-virtual {v3, v8}, LT0/f;->u(I)V

    .line 200
    .line 201
    .line 202
    :cond_b
    iget v8, v11, LZ/o;->l:I

    .line 203
    .line 204
    invoke-virtual {v3, v8}, LT0/f;->d(I)Z

    .line 205
    .line 206
    .line 207
    move-result v12

    .line 208
    if-nez v12, :cond_c

    .line 209
    .line 210
    goto/16 :goto_7

    .line 211
    .line 212
    :cond_c
    invoke-virtual {v3, v8}, LT0/f;->i(I)I

    .line 213
    .line 214
    .line 215
    move-result v8

    .line 216
    iget-boolean v12, v11, LZ/o;->k:Z

    .line 217
    .line 218
    if-nez v12, :cond_10

    .line 219
    .line 220
    invoke-virtual {v3, v9}, LT0/f;->d(I)Z

    .line 221
    .line 222
    .line 223
    move-result v12

    .line 224
    if-nez v12, :cond_d

    .line 225
    .line 226
    goto/16 :goto_7

    .line 227
    .line 228
    :cond_d
    invoke-virtual {v3}, LT0/f;->h()Z

    .line 229
    .line 230
    .line 231
    move-result v12

    .line 232
    if-eqz v12, :cond_f

    .line 233
    .line 234
    invoke-virtual {v3, v9}, LT0/f;->d(I)Z

    .line 235
    .line 236
    .line 237
    move-result v13

    .line 238
    if-nez v13, :cond_e

    .line 239
    .line 240
    goto/16 :goto_7

    .line 241
    .line 242
    :cond_e
    invoke-virtual {v3}, LT0/f;->h()Z

    .line 243
    .line 244
    .line 245
    move-result v13

    .line 246
    const/4 v14, 0x1

    .line 247
    goto :goto_1

    .line 248
    :cond_f
    :goto_0
    const/4 v13, 0x0

    .line 249
    const/4 v14, 0x0

    .line 250
    goto :goto_1

    .line 251
    :cond_10
    const/4 v12, 0x0

    .line 252
    goto :goto_0

    .line 253
    :goto_1
    iget v15, v4, Lb1/o;->i:I

    .line 254
    .line 255
    if-ne v15, v5, :cond_11

    .line 256
    .line 257
    const/4 v5, 0x1

    .line 258
    goto :goto_2

    .line 259
    :cond_11
    const/4 v5, 0x0

    .line 260
    :goto_2
    if-eqz v5, :cond_13

    .line 261
    .line 262
    invoke-virtual {v3}, LT0/f;->e()Z

    .line 263
    .line 264
    .line 265
    move-result v15

    .line 266
    if-nez v15, :cond_12

    .line 267
    .line 268
    goto/16 :goto_7

    .line 269
    .line 270
    :cond_12
    invoke-virtual {v3}, LT0/f;->m()I

    .line 271
    .line 272
    .line 273
    move-result v15

    .line 274
    goto :goto_3

    .line 275
    :cond_13
    const/4 v15, 0x0

    .line 276
    :goto_3
    iget-boolean v10, v10, LZ/n;->b:Z

    .line 277
    .line 278
    iget v2, v11, LZ/o;->m:I

    .line 279
    .line 280
    if-nez v2, :cond_17

    .line 281
    .line 282
    iget v2, v11, LZ/o;->n:I

    .line 283
    .line 284
    invoke-virtual {v3, v2}, LT0/f;->d(I)Z

    .line 285
    .line 286
    .line 287
    move-result v16

    .line 288
    if-nez v16, :cond_14

    .line 289
    .line 290
    goto/16 :goto_7

    .line 291
    .line 292
    :cond_14
    invoke-virtual {v3, v2}, LT0/f;->i(I)I

    .line 293
    .line 294
    .line 295
    move-result v2

    .line 296
    if-eqz v10, :cond_16

    .line 297
    .line 298
    if-nez v12, :cond_16

    .line 299
    .line 300
    invoke-virtual {v3}, LT0/f;->e()Z

    .line 301
    .line 302
    .line 303
    move-result v10

    .line 304
    if-nez v10, :cond_15

    .line 305
    .line 306
    goto :goto_7

    .line 307
    :cond_15
    invoke-virtual {v3}, LT0/f;->n()I

    .line 308
    .line 309
    .line 310
    move-result v3

    .line 311
    move v10, v3

    .line 312
    const/4 v3, 0x0

    .line 313
    const/4 v9, 0x0

    .line 314
    goto :goto_6

    .line 315
    :cond_16
    :goto_4
    const/4 v3, 0x0

    .line 316
    :goto_5
    const/4 v9, 0x0

    .line 317
    const/4 v10, 0x0

    .line 318
    goto :goto_6

    .line 319
    :cond_17
    if-ne v2, v9, :cond_1b

    .line 320
    .line 321
    iget-boolean v2, v11, LZ/o;->o:Z

    .line 322
    .line 323
    if-nez v2, :cond_1b

    .line 324
    .line 325
    invoke-virtual {v3}, LT0/f;->e()Z

    .line 326
    .line 327
    .line 328
    move-result v2

    .line 329
    if-nez v2, :cond_18

    .line 330
    .line 331
    goto :goto_7

    .line 332
    :cond_18
    invoke-virtual {v3}, LT0/f;->n()I

    .line 333
    .line 334
    .line 335
    move-result v2

    .line 336
    if-eqz v10, :cond_1a

    .line 337
    .line 338
    if-nez v12, :cond_1a

    .line 339
    .line 340
    invoke-virtual {v3}, LT0/f;->e()Z

    .line 341
    .line 342
    .line 343
    move-result v10

    .line 344
    if-nez v10, :cond_19

    .line 345
    .line 346
    goto :goto_7

    .line 347
    :cond_19
    invoke-virtual {v3}, LT0/f;->n()I

    .line 348
    .line 349
    .line 350
    move-result v3

    .line 351
    move v9, v3

    .line 352
    const/4 v10, 0x0

    .line 353
    move v3, v2

    .line 354
    const/4 v2, 0x0

    .line 355
    goto :goto_6

    .line 356
    :cond_1a
    move v3, v2

    .line 357
    const/4 v2, 0x0

    .line 358
    goto :goto_5

    .line 359
    :cond_1b
    const/4 v2, 0x0

    .line 360
    goto :goto_4

    .line 361
    :goto_6
    iget-object v0, v4, Lb1/o;->n:Lb1/n;

    .line 362
    .line 363
    iput-object v11, v0, Lb1/n;->c:LZ/o;

    .line 364
    .line 365
    iput v1, v0, Lb1/n;->d:I

    .line 366
    .line 367
    iput v6, v0, Lb1/n;->e:I

    .line 368
    .line 369
    iput v8, v0, Lb1/n;->f:I

    .line 370
    .line 371
    iput v7, v0, Lb1/n;->g:I

    .line 372
    .line 373
    iput-boolean v12, v0, Lb1/n;->h:Z

    .line 374
    .line 375
    iput-boolean v14, v0, Lb1/n;->i:Z

    .line 376
    .line 377
    iput-boolean v13, v0, Lb1/n;->j:Z

    .line 378
    .line 379
    iput-boolean v5, v0, Lb1/n;->k:Z

    .line 380
    .line 381
    iput v15, v0, Lb1/n;->l:I

    .line 382
    .line 383
    iput v2, v0, Lb1/n;->m:I

    .line 384
    .line 385
    iput v10, v0, Lb1/n;->n:I

    .line 386
    .line 387
    iput v3, v0, Lb1/n;->o:I

    .line 388
    .line 389
    iput v9, v0, Lb1/n;->p:I

    .line 390
    .line 391
    const/4 v1, 0x1

    .line 392
    iput-boolean v1, v0, Lb1/n;->a:Z

    .line 393
    .line 394
    iput-boolean v1, v0, Lb1/n;->b:Z

    .line 395
    .line 396
    const/4 v0, 0x0

    .line 397
    iput-boolean v0, v4, Lb1/o;->k:Z

    .line 398
    .line 399
    :goto_7
    return-void
.end method

.method public final c(LY/q;)V
    .locals 32

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    const/4 v5, 0x3

    .line 6
    iget-object v6, v0, Lb1/p;->j:Lv0/F;

    .line 7
    .line 8
    invoke-static {v6}, LY/l;->j(Ljava/lang/Object;)V

    .line 9
    .line 10
    .line 11
    sget v6, LY/x;->a:I

    .line 12
    .line 13
    iget v6, v1, LY/q;->b:I

    .line 14
    .line 15
    iget v7, v1, LY/q;->c:I

    .line 16
    .line 17
    iget-object v8, v1, LY/q;->a:[B

    .line 18
    .line 19
    iget-wide v9, v0, Lb1/p;->g:J

    .line 20
    .line 21
    invoke-virtual/range {p1 .. p1}, LY/q;->a()I

    .line 22
    .line 23
    .line 24
    move-result v11

    .line 25
    int-to-long v11, v11

    .line 26
    add-long/2addr v9, v11

    .line 27
    iput-wide v9, v0, Lb1/p;->g:J

    .line 28
    .line 29
    iget-object v9, v0, Lb1/p;->j:Lv0/F;

    .line 30
    .line 31
    invoke-virtual/range {p1 .. p1}, LY/q;->a()I

    .line 32
    .line 33
    .line 34
    move-result v10

    .line 35
    invoke-interface {v9, v10, v1}, Lv0/F;->a(ILY/q;)V

    .line 36
    .line 37
    .line 38
    :goto_0
    iget-object v1, v0, Lb1/p;->h:[Z

    .line 39
    .line 40
    invoke-static {v8, v6, v7, v1}, LZ/p;->b([BII[Z)I

    .line 41
    .line 42
    .line 43
    move-result v1

    .line 44
    if-ne v1, v7, :cond_0

    .line 45
    .line 46
    invoke-virtual {v0, v8, v6, v7}, Lb1/p;->b([BII)V

    .line 47
    .line 48
    .line 49
    return-void

    .line 50
    :cond_0
    add-int/lit8 v9, v1, 0x3

    .line 51
    .line 52
    aget-byte v10, v8, v9

    .line 53
    .line 54
    and-int/lit8 v10, v10, 0x1f

    .line 55
    .line 56
    sub-int v11, v1, v6

    .line 57
    .line 58
    if-lez v11, :cond_1

    .line 59
    .line 60
    invoke-virtual {v0, v8, v6, v1}, Lb1/p;->b([BII)V

    .line 61
    .line 62
    .line 63
    :cond_1
    sub-int v1, v7, v1

    .line 64
    .line 65
    iget-wide v12, v0, Lb1/p;->g:J

    .line 66
    .line 67
    int-to-long v14, v1

    .line 68
    sub-long/2addr v12, v14

    .line 69
    if-gez v11, :cond_2

    .line 70
    .line 71
    neg-int v6, v11

    .line 72
    goto :goto_1

    .line 73
    :cond_2
    const/4 v6, 0x0

    .line 74
    :goto_1
    iget-wide v14, v0, Lb1/p;->m:J

    .line 75
    .line 76
    iget-boolean v11, v0, Lb1/p;->l:Z

    .line 77
    .line 78
    iget-object v2, v0, Lb1/p;->a:LE/o;

    .line 79
    .line 80
    iget-object v4, v0, Lb1/p;->e:Lb1/w;

    .line 81
    .line 82
    iget-object v3, v0, Lb1/p;->d:Lb1/w;

    .line 83
    .line 84
    iget-object v2, v2, LE/o;->i:Ljava/lang/Object;

    .line 85
    .line 86
    check-cast v2, LZ/s;

    .line 87
    .line 88
    if-eqz v11, :cond_4

    .line 89
    .line 90
    iget-object v11, v0, Lb1/p;->k:Lb1/o;

    .line 91
    .line 92
    iget-boolean v11, v11, Lb1/o;->c:Z

    .line 93
    .line 94
    if-eqz v11, :cond_3

    .line 95
    .line 96
    goto :goto_3

    .line 97
    :cond_3
    move/from16 v20, v1

    .line 98
    .line 99
    move/from16 v16, v7

    .line 100
    .line 101
    move-object/from16 v17, v8

    .line 102
    .line 103
    move/from16 v18, v9

    .line 104
    .line 105
    move/from16 v19, v10

    .line 106
    .line 107
    move-wide/from16 v21, v12

    .line 108
    .line 109
    move-wide/from16 v30, v14

    .line 110
    .line 111
    :goto_2
    const/4 v7, 0x3

    .line 112
    goto/16 :goto_6

    .line 113
    .line 114
    :cond_4
    :goto_3
    invoke-virtual {v3, v6}, Lb1/w;->e(I)Z

    .line 115
    .line 116
    .line 117
    invoke-virtual {v4, v6}, Lb1/w;->e(I)Z

    .line 118
    .line 119
    .line 120
    iget-boolean v11, v0, Lb1/p;->l:Z

    .line 121
    .line 122
    if-nez v11, :cond_6

    .line 123
    .line 124
    iget-boolean v11, v3, Lb1/w;->d:Z

    .line 125
    .line 126
    if-eqz v11, :cond_3

    .line 127
    .line 128
    iget-boolean v11, v4, Lb1/w;->d:Z

    .line 129
    .line 130
    if-eqz v11, :cond_3

    .line 131
    .line 132
    new-instance v11, Ljava/util/ArrayList;

    .line 133
    .line 134
    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 135
    .line 136
    .line 137
    iget-object v5, v3, Lb1/w;->f:Ljava/lang/Object;

    .line 138
    .line 139
    check-cast v5, [B

    .line 140
    .line 141
    move/from16 v16, v7

    .line 142
    .line 143
    iget v7, v3, Lb1/w;->e:I

    .line 144
    .line 145
    invoke-static {v5, v7}, Ljava/util/Arrays;->copyOf([BI)[B

    .line 146
    .line 147
    .line 148
    move-result-object v5

    .line 149
    invoke-virtual {v11, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 150
    .line 151
    .line 152
    iget-object v5, v4, Lb1/w;->f:Ljava/lang/Object;

    .line 153
    .line 154
    check-cast v5, [B

    .line 155
    .line 156
    iget v7, v4, Lb1/w;->e:I

    .line 157
    .line 158
    invoke-static {v5, v7}, Ljava/util/Arrays;->copyOf([BI)[B

    .line 159
    .line 160
    .line 161
    move-result-object v5

    .line 162
    invoke-virtual {v11, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 163
    .line 164
    .line 165
    iget-object v5, v3, Lb1/w;->f:Ljava/lang/Object;

    .line 166
    .line 167
    check-cast v5, [B

    .line 168
    .line 169
    iget v7, v3, Lb1/w;->e:I

    .line 170
    .line 171
    move-object/from16 v17, v8

    .line 172
    .line 173
    const/4 v8, 0x3

    .line 174
    invoke-static {v5, v8, v7}, LZ/p;->i([BII)LZ/o;

    .line 175
    .line 176
    .line 177
    move-result-object v5

    .line 178
    iget-object v7, v4, Lb1/w;->f:Ljava/lang/Object;

    .line 179
    .line 180
    check-cast v7, [B

    .line 181
    .line 182
    iget v8, v4, Lb1/w;->e:I

    .line 183
    .line 184
    move/from16 v18, v9

    .line 185
    .line 186
    new-instance v9, LT0/f;

    .line 187
    .line 188
    move/from16 v19, v10

    .line 189
    .line 190
    const/4 v10, 0x4

    .line 191
    invoke-direct {v9, v7, v10, v8}, LT0/f;-><init>([BII)V

    .line 192
    .line 193
    .line 194
    invoke-virtual {v9}, LT0/f;->m()I

    .line 195
    .line 196
    .line 197
    move-result v7

    .line 198
    invoke-virtual {v9}, LT0/f;->m()I

    .line 199
    .line 200
    .line 201
    move-result v8

    .line 202
    invoke-virtual {v9}, LT0/f;->t()V

    .line 203
    .line 204
    .line 205
    invoke-virtual {v9}, LT0/f;->h()Z

    .line 206
    .line 207
    .line 208
    move-result v9

    .line 209
    new-instance v10, LZ/n;

    .line 210
    .line 211
    invoke-direct {v10, v7, v8, v9}, LZ/n;-><init>(IIZ)V

    .line 212
    .line 213
    .line 214
    sget-object v8, LY/a;->a:[B

    .line 215
    .line 216
    iget v8, v5, LZ/o;->a:I

    .line 217
    .line 218
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 219
    .line 220
    .line 221
    move-result-object v8

    .line 222
    iget v9, v5, LZ/o;->b:I

    .line 223
    .line 224
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 225
    .line 226
    .line 227
    move-result-object v9

    .line 228
    move/from16 v20, v1

    .line 229
    .line 230
    iget v1, v5, LZ/o;->c:I

    .line 231
    .line 232
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 233
    .line 234
    .line 235
    move-result-object v1

    .line 236
    move-wide/from16 v21, v12

    .line 237
    .line 238
    const/4 v12, 0x3

    .line 239
    new-array v13, v12, [Ljava/lang/Object;

    .line 240
    .line 241
    const/4 v12, 0x0

    .line 242
    aput-object v8, v13, v12

    .line 243
    .line 244
    const/4 v8, 0x1

    .line 245
    aput-object v9, v13, v8

    .line 246
    .line 247
    const/4 v8, 0x2

    .line 248
    aput-object v1, v13, v8

    .line 249
    .line 250
    const-string v1, "avc1.%02X%02X%02X"

    .line 251
    .line 252
    invoke-static {v1, v13}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 253
    .line 254
    .line 255
    move-result-object v1

    .line 256
    iget-object v8, v0, Lb1/p;->j:Lv0/F;

    .line 257
    .line 258
    new-instance v9, LV/n;

    .line 259
    .line 260
    invoke-direct {v9}, LV/n;-><init>()V

    .line 261
    .line 262
    .line 263
    iget-object v12, v0, Lb1/p;->i:Ljava/lang/String;

    .line 264
    .line 265
    iput-object v12, v9, LV/n;->a:Ljava/lang/String;

    .line 266
    .line 267
    const-string v12, "video/avc"

    .line 268
    .line 269
    invoke-static {v12}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    .line 270
    .line 271
    .line 272
    move-result-object v12

    .line 273
    iput-object v12, v9, LV/n;->m:Ljava/lang/String;

    .line 274
    .line 275
    iput-object v1, v9, LV/n;->j:Ljava/lang/String;

    .line 276
    .line 277
    iget v1, v5, LZ/o;->e:I

    .line 278
    .line 279
    iput v1, v9, LV/n;->t:I

    .line 280
    .line 281
    iget v1, v5, LZ/o;->f:I

    .line 282
    .line 283
    iput v1, v9, LV/n;->u:I

    .line 284
    .line 285
    iget v1, v5, LZ/o;->h:I

    .line 286
    .line 287
    add-int/lit8 v27, v1, 0x8

    .line 288
    .line 289
    iget v1, v5, LZ/o;->i:I

    .line 290
    .line 291
    add-int/lit8 v28, v1, 0x8

    .line 292
    .line 293
    new-instance v1, LV/f;

    .line 294
    .line 295
    iget v12, v5, LZ/o;->p:I

    .line 296
    .line 297
    iget v13, v5, LZ/o;->q:I

    .line 298
    .line 299
    move-wide/from16 v30, v14

    .line 300
    .line 301
    iget v14, v5, LZ/o;->r:I

    .line 302
    .line 303
    const/16 v29, 0x0

    .line 304
    .line 305
    move-object/from16 v23, v1

    .line 306
    .line 307
    move/from16 v24, v12

    .line 308
    .line 309
    move/from16 v25, v13

    .line 310
    .line 311
    move/from16 v26, v14

    .line 312
    .line 313
    invoke-direct/range {v23 .. v29}, LV/f;-><init>(IIIII[B)V

    .line 314
    .line 315
    .line 316
    iput-object v1, v9, LV/n;->A:LV/f;

    .line 317
    .line 318
    iget v1, v5, LZ/o;->g:F

    .line 319
    .line 320
    iput v1, v9, LV/n;->x:F

    .line 321
    .line 322
    iput-object v11, v9, LV/n;->p:Ljava/util/List;

    .line 323
    .line 324
    iget v1, v5, LZ/o;->s:I

    .line 325
    .line 326
    iput v1, v9, LV/n;->o:I

    .line 327
    .line 328
    new-instance v11, LV/o;

    .line 329
    .line 330
    invoke-direct {v11, v9}, LV/o;-><init>(LV/n;)V

    .line 331
    .line 332
    .line 333
    invoke-interface {v8, v11}, Lv0/F;->b(LV/o;)V

    .line 334
    .line 335
    .line 336
    const/4 v8, 0x1

    .line 337
    iput-boolean v8, v0, Lb1/p;->l:Z

    .line 338
    .line 339
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 340
    .line 341
    .line 342
    if-ltz v1, :cond_5

    .line 343
    .line 344
    const/4 v8, 0x1

    .line 345
    goto :goto_4

    .line 346
    :cond_5
    const/4 v8, 0x0

    .line 347
    :goto_4
    invoke-static {v8}, LY/l;->i(Z)V

    .line 348
    .line 349
    .line 350
    iput v1, v2, LZ/s;->a:I

    .line 351
    .line 352
    invoke-virtual {v2, v1}, LZ/s;->i(I)V

    .line 353
    .line 354
    .line 355
    iget-object v1, v0, Lb1/p;->k:Lb1/o;

    .line 356
    .line 357
    iget-object v1, v1, Lb1/o;->d:Landroid/util/SparseArray;

    .line 358
    .line 359
    iget v8, v5, LZ/o;->d:I

    .line 360
    .line 361
    invoke-virtual {v1, v8, v5}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 362
    .line 363
    .line 364
    iget-object v1, v0, Lb1/p;->k:Lb1/o;

    .line 365
    .line 366
    iget-object v1, v1, Lb1/o;->e:Landroid/util/SparseArray;

    .line 367
    .line 368
    invoke-virtual {v1, v7, v10}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 369
    .line 370
    .line 371
    invoke-virtual {v3}, Lb1/w;->g()V

    .line 372
    .line 373
    .line 374
    invoke-virtual {v4}, Lb1/w;->g()V

    .line 375
    .line 376
    .line 377
    goto/16 :goto_2

    .line 378
    .line 379
    :cond_6
    move/from16 v20, v1

    .line 380
    .line 381
    move/from16 v16, v7

    .line 382
    .line 383
    move-object/from16 v17, v8

    .line 384
    .line 385
    move/from16 v18, v9

    .line 386
    .line 387
    move/from16 v19, v10

    .line 388
    .line 389
    move-wide/from16 v21, v12

    .line 390
    .line 391
    move-wide/from16 v30, v14

    .line 392
    .line 393
    iget-boolean v1, v3, Lb1/w;->d:Z

    .line 394
    .line 395
    if-eqz v1, :cond_8

    .line 396
    .line 397
    iget-object v1, v3, Lb1/w;->f:Ljava/lang/Object;

    .line 398
    .line 399
    check-cast v1, [B

    .line 400
    .line 401
    iget v5, v3, Lb1/w;->e:I

    .line 402
    .line 403
    const/4 v7, 0x3

    .line 404
    invoke-static {v1, v7, v5}, LZ/p;->i([BII)LZ/o;

    .line 405
    .line 406
    .line 407
    move-result-object v1

    .line 408
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 409
    .line 410
    .line 411
    iget v5, v1, LZ/o;->s:I

    .line 412
    .line 413
    if-ltz v5, :cond_7

    .line 414
    .line 415
    const/4 v8, 0x1

    .line 416
    goto :goto_5

    .line 417
    :cond_7
    const/4 v8, 0x0

    .line 418
    :goto_5
    invoke-static {v8}, LY/l;->i(Z)V

    .line 419
    .line 420
    .line 421
    iput v5, v2, LZ/s;->a:I

    .line 422
    .line 423
    invoke-virtual {v2, v5}, LZ/s;->i(I)V

    .line 424
    .line 425
    .line 426
    iget-object v5, v0, Lb1/p;->k:Lb1/o;

    .line 427
    .line 428
    iget-object v5, v5, Lb1/o;->d:Landroid/util/SparseArray;

    .line 429
    .line 430
    iget v8, v1, LZ/o;->d:I

    .line 431
    .line 432
    invoke-virtual {v5, v8, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 433
    .line 434
    .line 435
    invoke-virtual {v3}, Lb1/w;->g()V

    .line 436
    .line 437
    .line 438
    goto :goto_6

    .line 439
    :cond_8
    const/4 v7, 0x3

    .line 440
    iget-boolean v1, v4, Lb1/w;->d:Z

    .line 441
    .line 442
    if-eqz v1, :cond_9

    .line 443
    .line 444
    iget-object v1, v4, Lb1/w;->f:Ljava/lang/Object;

    .line 445
    .line 446
    check-cast v1, [B

    .line 447
    .line 448
    iget v5, v4, Lb1/w;->e:I

    .line 449
    .line 450
    new-instance v8, LT0/f;

    .line 451
    .line 452
    const/4 v9, 0x4

    .line 453
    invoke-direct {v8, v1, v9, v5}, LT0/f;-><init>([BII)V

    .line 454
    .line 455
    .line 456
    invoke-virtual {v8}, LT0/f;->m()I

    .line 457
    .line 458
    .line 459
    move-result v1

    .line 460
    invoke-virtual {v8}, LT0/f;->m()I

    .line 461
    .line 462
    .line 463
    move-result v5

    .line 464
    invoke-virtual {v8}, LT0/f;->t()V

    .line 465
    .line 466
    .line 467
    invoke-virtual {v8}, LT0/f;->h()Z

    .line 468
    .line 469
    .line 470
    move-result v8

    .line 471
    new-instance v9, LZ/n;

    .line 472
    .line 473
    invoke-direct {v9, v1, v5, v8}, LZ/n;-><init>(IIZ)V

    .line 474
    .line 475
    .line 476
    iget-object v5, v0, Lb1/p;->k:Lb1/o;

    .line 477
    .line 478
    iget-object v5, v5, Lb1/o;->e:Landroid/util/SparseArray;

    .line 479
    .line 480
    invoke-virtual {v5, v1, v9}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 481
    .line 482
    .line 483
    invoke-virtual {v4}, Lb1/w;->g()V

    .line 484
    .line 485
    .line 486
    :cond_9
    :goto_6
    iget-object v1, v0, Lb1/p;->f:Lb1/w;

    .line 487
    .line 488
    invoke-virtual {v1, v6}, Lb1/w;->e(I)Z

    .line 489
    .line 490
    .line 491
    move-result v5

    .line 492
    if-eqz v5, :cond_a

    .line 493
    .line 494
    iget-object v5, v1, Lb1/w;->f:Ljava/lang/Object;

    .line 495
    .line 496
    check-cast v5, [B

    .line 497
    .line 498
    iget v6, v1, Lb1/w;->e:I

    .line 499
    .line 500
    invoke-static {v5, v6}, LZ/p;->k([BI)I

    .line 501
    .line 502
    .line 503
    move-result v5

    .line 504
    iget-object v6, v1, Lb1/w;->f:Ljava/lang/Object;

    .line 505
    .line 506
    check-cast v6, [B

    .line 507
    .line 508
    iget-object v8, v0, Lb1/p;->o:LY/q;

    .line 509
    .line 510
    invoke-virtual {v8, v6, v5}, LY/q;->E([BI)V

    .line 511
    .line 512
    .line 513
    const/4 v5, 0x4

    .line 514
    invoke-virtual {v8, v5}, LY/q;->G(I)V

    .line 515
    .line 516
    .line 517
    move-wide/from16 v5, v30

    .line 518
    .line 519
    invoke-virtual {v2, v5, v6, v8}, LZ/s;->a(JLY/q;)V

    .line 520
    .line 521
    .line 522
    :cond_a
    iget-object v2, v0, Lb1/p;->k:Lb1/o;

    .line 523
    .line 524
    iget-boolean v5, v0, Lb1/p;->l:Z

    .line 525
    .line 526
    iget v6, v2, Lb1/o;->i:I

    .line 527
    .line 528
    const/16 v8, 0x9

    .line 529
    .line 530
    if-eq v6, v8, :cond_12

    .line 531
    .line 532
    iget-boolean v6, v2, Lb1/o;->c:Z

    .line 533
    .line 534
    if-eqz v6, :cond_11

    .line 535
    .line 536
    iget-object v6, v2, Lb1/o;->n:Lb1/n;

    .line 537
    .line 538
    iget-object v8, v2, Lb1/o;->m:Lb1/n;

    .line 539
    .line 540
    iget-boolean v9, v6, Lb1/n;->a:Z

    .line 541
    .line 542
    if-nez v9, :cond_b

    .line 543
    .line 544
    goto/16 :goto_7

    .line 545
    .line 546
    :cond_b
    iget-boolean v9, v8, Lb1/n;->a:Z

    .line 547
    .line 548
    if-nez v9, :cond_c

    .line 549
    .line 550
    goto/16 :goto_8

    .line 551
    .line 552
    :cond_c
    iget-object v9, v6, Lb1/n;->c:LZ/o;

    .line 553
    .line 554
    invoke-static {v9}, LY/l;->j(Ljava/lang/Object;)V

    .line 555
    .line 556
    .line 557
    iget-object v10, v8, Lb1/n;->c:LZ/o;

    .line 558
    .line 559
    invoke-static {v10}, LY/l;->j(Ljava/lang/Object;)V

    .line 560
    .line 561
    .line 562
    iget v11, v6, Lb1/n;->f:I

    .line 563
    .line 564
    iget v12, v8, Lb1/n;->f:I

    .line 565
    .line 566
    if-ne v11, v12, :cond_12

    .line 567
    .line 568
    iget v11, v6, Lb1/n;->g:I

    .line 569
    .line 570
    iget v12, v8, Lb1/n;->g:I

    .line 571
    .line 572
    if-ne v11, v12, :cond_12

    .line 573
    .line 574
    iget-boolean v11, v6, Lb1/n;->h:Z

    .line 575
    .line 576
    iget-boolean v12, v8, Lb1/n;->h:Z

    .line 577
    .line 578
    if-ne v11, v12, :cond_12

    .line 579
    .line 580
    iget-boolean v11, v6, Lb1/n;->i:Z

    .line 581
    .line 582
    if-eqz v11, :cond_d

    .line 583
    .line 584
    iget-boolean v11, v8, Lb1/n;->i:Z

    .line 585
    .line 586
    if-eqz v11, :cond_d

    .line 587
    .line 588
    iget-boolean v11, v6, Lb1/n;->j:Z

    .line 589
    .line 590
    iget-boolean v12, v8, Lb1/n;->j:Z

    .line 591
    .line 592
    if-ne v11, v12, :cond_12

    .line 593
    .line 594
    :cond_d
    iget v11, v6, Lb1/n;->d:I

    .line 595
    .line 596
    iget v12, v8, Lb1/n;->d:I

    .line 597
    .line 598
    if-eq v11, v12, :cond_e

    .line 599
    .line 600
    if-eqz v11, :cond_12

    .line 601
    .line 602
    if-eqz v12, :cond_12

    .line 603
    .line 604
    :cond_e
    iget v10, v10, LZ/o;->m:I

    .line 605
    .line 606
    iget v9, v9, LZ/o;->m:I

    .line 607
    .line 608
    if-nez v9, :cond_f

    .line 609
    .line 610
    if-nez v10, :cond_f

    .line 611
    .line 612
    iget v11, v6, Lb1/n;->m:I

    .line 613
    .line 614
    iget v12, v8, Lb1/n;->m:I

    .line 615
    .line 616
    if-ne v11, v12, :cond_12

    .line 617
    .line 618
    iget v11, v6, Lb1/n;->n:I

    .line 619
    .line 620
    iget v12, v8, Lb1/n;->n:I

    .line 621
    .line 622
    if-ne v11, v12, :cond_12

    .line 623
    .line 624
    :cond_f
    const/4 v11, 0x1

    .line 625
    if-ne v9, v11, :cond_10

    .line 626
    .line 627
    if-ne v10, v11, :cond_10

    .line 628
    .line 629
    iget v9, v6, Lb1/n;->o:I

    .line 630
    .line 631
    iget v10, v8, Lb1/n;->o:I

    .line 632
    .line 633
    if-ne v9, v10, :cond_12

    .line 634
    .line 635
    iget v9, v6, Lb1/n;->p:I

    .line 636
    .line 637
    iget v10, v8, Lb1/n;->p:I

    .line 638
    .line 639
    if-ne v9, v10, :cond_12

    .line 640
    .line 641
    :cond_10
    iget-boolean v9, v6, Lb1/n;->k:Z

    .line 642
    .line 643
    iget-boolean v10, v8, Lb1/n;->k:Z

    .line 644
    .line 645
    if-ne v9, v10, :cond_12

    .line 646
    .line 647
    if-eqz v9, :cond_11

    .line 648
    .line 649
    iget v6, v6, Lb1/n;->l:I

    .line 650
    .line 651
    iget v8, v8, Lb1/n;->l:I

    .line 652
    .line 653
    if-eq v6, v8, :cond_11

    .line 654
    .line 655
    goto :goto_8

    .line 656
    :cond_11
    :goto_7
    const/4 v5, 0x0

    .line 657
    goto :goto_a

    .line 658
    :cond_12
    :goto_8
    if-eqz v5, :cond_14

    .line 659
    .line 660
    iget-boolean v5, v2, Lb1/o;->o:Z

    .line 661
    .line 662
    if-eqz v5, :cond_14

    .line 663
    .line 664
    iget-wide v5, v2, Lb1/o;->j:J

    .line 665
    .line 666
    sub-long v12, v21, v5

    .line 667
    .line 668
    long-to-int v8, v12

    .line 669
    add-int v14, v20, v8

    .line 670
    .line 671
    iget-wide v10, v2, Lb1/o;->q:J

    .line 672
    .line 673
    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    .line 674
    .line 675
    .line 676
    .line 677
    .line 678
    cmp-long v12, v10, v8

    .line 679
    .line 680
    if-nez v12, :cond_13

    .line 681
    .line 682
    goto :goto_9

    .line 683
    :cond_13
    iget-boolean v12, v2, Lb1/o;->r:Z

    .line 684
    .line 685
    iget-wide v8, v2, Lb1/o;->p:J

    .line 686
    .line 687
    sub-long/2addr v5, v8

    .line 688
    long-to-int v13, v5

    .line 689
    iget-object v9, v2, Lb1/o;->a:Lv0/F;

    .line 690
    .line 691
    const/4 v15, 0x0

    .line 692
    invoke-interface/range {v9 .. v15}, Lv0/F;->e(JIIILv0/E;)V

    .line 693
    .line 694
    .line 695
    :cond_14
    :goto_9
    iget-wide v5, v2, Lb1/o;->j:J

    .line 696
    .line 697
    iput-wide v5, v2, Lb1/o;->p:J

    .line 698
    .line 699
    iget-wide v5, v2, Lb1/o;->l:J

    .line 700
    .line 701
    iput-wide v5, v2, Lb1/o;->q:J

    .line 702
    .line 703
    const/4 v5, 0x0

    .line 704
    iput-boolean v5, v2, Lb1/o;->r:Z

    .line 705
    .line 706
    const/4 v6, 0x1

    .line 707
    iput-boolean v6, v2, Lb1/o;->o:Z

    .line 708
    .line 709
    :goto_a
    invoke-virtual {v2}, Lb1/o;->a()V

    .line 710
    .line 711
    .line 712
    iget-boolean v2, v2, Lb1/o;->r:Z

    .line 713
    .line 714
    if-eqz v2, :cond_15

    .line 715
    .line 716
    iput-boolean v5, v0, Lb1/p;->n:Z

    .line 717
    .line 718
    :cond_15
    iget-wide v5, v0, Lb1/p;->m:J

    .line 719
    .line 720
    iget-boolean v2, v0, Lb1/p;->l:Z

    .line 721
    .line 722
    if-eqz v2, :cond_16

    .line 723
    .line 724
    iget-object v2, v0, Lb1/p;->k:Lb1/o;

    .line 725
    .line 726
    iget-boolean v2, v2, Lb1/o;->c:Z

    .line 727
    .line 728
    if-eqz v2, :cond_17

    .line 729
    .line 730
    :cond_16
    move/from16 v2, v19

    .line 731
    .line 732
    goto :goto_b

    .line 733
    :cond_17
    move/from16 v2, v19

    .line 734
    .line 735
    goto :goto_c

    .line 736
    :goto_b
    invoke-virtual {v3, v2}, Lb1/w;->h(I)V

    .line 737
    .line 738
    .line 739
    invoke-virtual {v4, v2}, Lb1/w;->h(I)V

    .line 740
    .line 741
    .line 742
    :goto_c
    invoke-virtual {v1, v2}, Lb1/w;->h(I)V

    .line 743
    .line 744
    .line 745
    iget-object v1, v0, Lb1/p;->k:Lb1/o;

    .line 746
    .line 747
    iget-boolean v3, v0, Lb1/p;->n:Z

    .line 748
    .line 749
    iput v2, v1, Lb1/o;->i:I

    .line 750
    .line 751
    iput-wide v5, v1, Lb1/o;->l:J

    .line 752
    .line 753
    move-wide/from16 v12, v21

    .line 754
    .line 755
    iput-wide v12, v1, Lb1/o;->j:J

    .line 756
    .line 757
    iput-boolean v3, v1, Lb1/o;->s:Z

    .line 758
    .line 759
    iget-boolean v3, v1, Lb1/o;->b:Z

    .line 760
    .line 761
    if-eqz v3, :cond_19

    .line 762
    .line 763
    const/4 v3, 0x1

    .line 764
    if-eq v2, v3, :cond_18

    .line 765
    .line 766
    goto :goto_d

    .line 767
    :cond_18
    const/4 v3, 0x2

    .line 768
    goto :goto_f

    .line 769
    :cond_19
    const/4 v3, 0x1

    .line 770
    :goto_d
    iget-boolean v4, v1, Lb1/o;->c:Z

    .line 771
    .line 772
    if-eqz v4, :cond_1b

    .line 773
    .line 774
    const/4 v4, 0x5

    .line 775
    if-eq v2, v4, :cond_18

    .line 776
    .line 777
    if-eq v2, v3, :cond_18

    .line 778
    .line 779
    const/4 v3, 0x2

    .line 780
    if-ne v2, v3, :cond_1a

    .line 781
    .line 782
    goto :goto_f

    .line 783
    :cond_1a
    const/4 v2, 0x1

    .line 784
    :goto_e
    const/4 v4, 0x0

    .line 785
    goto :goto_10

    .line 786
    :goto_f
    iget-object v2, v1, Lb1/o;->m:Lb1/n;

    .line 787
    .line 788
    iget-object v4, v1, Lb1/o;->n:Lb1/n;

    .line 789
    .line 790
    iput-object v4, v1, Lb1/o;->m:Lb1/n;

    .line 791
    .line 792
    iput-object v2, v1, Lb1/o;->n:Lb1/n;

    .line 793
    .line 794
    const/4 v4, 0x0

    .line 795
    iput-boolean v4, v2, Lb1/n;->b:Z

    .line 796
    .line 797
    iput-boolean v4, v2, Lb1/n;->a:Z

    .line 798
    .line 799
    iput v4, v1, Lb1/o;->h:I

    .line 800
    .line 801
    const/4 v2, 0x1

    .line 802
    iput-boolean v2, v1, Lb1/o;->k:Z

    .line 803
    .line 804
    goto :goto_10

    .line 805
    :cond_1b
    const/4 v2, 0x1

    .line 806
    const/4 v3, 0x2

    .line 807
    goto :goto_e

    .line 808
    :goto_10
    move/from16 v7, v16

    .line 809
    .line 810
    move-object/from16 v8, v17

    .line 811
    .line 812
    move/from16 v6, v18

    .line 813
    .line 814
    const/4 v5, 0x3

    .line 815
    goto/16 :goto_0
.end method

.method public final d(Lv0/p;Lb1/F;)V
    .locals 4

    .line 1
    invoke-virtual {p2}, Lb1/F;->a()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p2}, Lb1/F;->b()V

    .line 5
    .line 6
    .line 7
    iget-object v0, p2, Lb1/F;->e:Ljava/lang/String;

    .line 8
    .line 9
    iput-object v0, p0, Lb1/p;->i:Ljava/lang/String;

    .line 10
    .line 11
    invoke-virtual {p2}, Lb1/F;->b()V

    .line 12
    .line 13
    .line 14
    iget v0, p2, Lb1/F;->d:I

    .line 15
    .line 16
    const/4 v1, 0x2

    .line 17
    invoke-interface {p1, v0, v1}, Lv0/p;->s(II)Lv0/F;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    iput-object v0, p0, Lb1/p;->j:Lv0/F;

    .line 22
    .line 23
    new-instance v1, Lb1/o;

    .line 24
    .line 25
    iget-boolean v2, p0, Lb1/p;->b:Z

    .line 26
    .line 27
    iget-boolean v3, p0, Lb1/p;->c:Z

    .line 28
    .line 29
    invoke-direct {v1, v0, v2, v3}, Lb1/o;-><init>(Lv0/F;ZZ)V

    .line 30
    .line 31
    .line 32
    iput-object v1, p0, Lb1/p;->k:Lb1/o;

    .line 33
    .line 34
    iget-object v0, p0, Lb1/p;->a:LE/o;

    .line 35
    .line 36
    invoke-virtual {v0, p1, p2}, LE/o;->m(Lv0/p;Lb1/F;)V

    .line 37
    .line 38
    .line 39
    return-void
.end method

.method public final e(Z)V
    .locals 10

    .line 1
    iget-object v0, p0, Lb1/p;->j:Lv0/F;

    .line 2
    .line 3
    invoke-static {v0}, LY/l;->j(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    sget v0, LY/x;->a:I

    .line 7
    .line 8
    if-eqz p1, :cond_1

    .line 9
    .line 10
    iget-object p1, p0, Lb1/p;->a:LE/o;

    .line 11
    .line 12
    const/4 v0, 0x0

    .line 13
    iget-object p1, p1, LE/o;->i:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast p1, LZ/s;

    .line 16
    .line 17
    invoke-virtual {p1, v0}, LZ/s;->i(I)V

    .line 18
    .line 19
    .line 20
    iget-object p1, p0, Lb1/p;->k:Lb1/o;

    .line 21
    .line 22
    iget-wide v0, p0, Lb1/p;->g:J

    .line 23
    .line 24
    invoke-virtual {p1}, Lb1/o;->a()V

    .line 25
    .line 26
    .line 27
    iput-wide v0, p1, Lb1/o;->j:J

    .line 28
    .line 29
    iget-wide v3, p1, Lb1/o;->q:J

    .line 30
    .line 31
    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    .line 32
    .line 33
    .line 34
    .line 35
    .line 36
    const/4 v9, 0x0

    .line 37
    cmp-long v2, v3, v5

    .line 38
    .line 39
    if-nez v2, :cond_0

    .line 40
    .line 41
    goto :goto_0

    .line 42
    :cond_0
    iget-boolean v5, p1, Lb1/o;->r:Z

    .line 43
    .line 44
    iget-wide v6, p1, Lb1/o;->p:J

    .line 45
    .line 46
    sub-long/2addr v0, v6

    .line 47
    long-to-int v6, v0

    .line 48
    iget-object v2, p1, Lb1/o;->a:Lv0/F;

    .line 49
    .line 50
    const/4 v8, 0x0

    .line 51
    move v7, v9

    .line 52
    invoke-interface/range {v2 .. v8}, Lv0/F;->e(JIIILv0/E;)V

    .line 53
    .line 54
    .line 55
    :goto_0
    iput-boolean v9, p1, Lb1/o;->o:Z

    .line 56
    .line 57
    :cond_1
    return-void
.end method

.method public final f(IJ)V
    .locals 0

    .line 1
    iput-wide p2, p0, Lb1/p;->m:J

    .line 2
    .line 3
    iget-boolean p2, p0, Lb1/p;->n:Z

    .line 4
    .line 5
    and-int/lit8 p1, p1, 0x2

    .line 6
    .line 7
    if-eqz p1, :cond_0

    .line 8
    .line 9
    const/4 p1, 0x1

    .line 10
    goto :goto_0

    .line 11
    :cond_0
    const/4 p1, 0x0

    .line 12
    :goto_0
    or-int/2addr p1, p2

    .line 13
    iput-boolean p1, p0, Lb1/p;->n:Z

    .line 14
    .line 15
    return-void
.end method
