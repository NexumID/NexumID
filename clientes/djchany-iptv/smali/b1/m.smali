.class public final Lb1/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lb1/h;


# static fields
.field public static final l:[F


# instance fields
.field public final a:LB/c;

.field public final b:LY/q;

.field public final c:[Z

.field public final d:Lb1/k;

.field public final e:Lb1/w;

.field public f:Lb1/l;

.field public g:J

.field public h:Ljava/lang/String;

.field public i:Lv0/F;

.field public j:Z

.field public k:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    const/4 v0, 0x7

    .line 2
    new-array v0, v0, [F

    .line 3
    .line 4
    fill-array-data v0, :array_0

    .line 5
    .line 6
    .line 7
    sput-object v0, Lb1/m;->l:[F

    .line 8
    .line 9
    return-void

    .line 10
    nop

    .line 11
    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f8ba2e9
        0x3f68ba2f
        0x3fba2e8c
        0x3f9b26ca
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(LB/c;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lb1/m;->a:LB/c;

    .line 5
    .line 6
    const/4 p1, 0x4

    .line 7
    new-array p1, p1, [Z

    .line 8
    .line 9
    iput-object p1, p0, Lb1/m;->c:[Z

    .line 10
    .line 11
    new-instance p1, Lb1/k;

    .line 12
    .line 13
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 14
    .line 15
    .line 16
    const/16 v0, 0x80

    .line 17
    .line 18
    new-array v0, v0, [B

    .line 19
    .line 20
    iput-object v0, p1, Lb1/k;->e:[B

    .line 21
    .line 22
    iput-object p1, p0, Lb1/m;->d:Lb1/k;

    .line 23
    .line 24
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 25
    .line 26
    .line 27
    .line 28
    .line 29
    iput-wide v0, p0, Lb1/m;->k:J

    .line 30
    .line 31
    new-instance p1, Lb1/w;

    .line 32
    .line 33
    const/16 v0, 0xb2

    .line 34
    .line 35
    invoke-direct {p1, v0}, Lb1/w;-><init>(I)V

    .line 36
    .line 37
    .line 38
    iput-object p1, p0, Lb1/m;->e:Lb1/w;

    .line 39
    .line 40
    new-instance p1, LY/q;

    .line 41
    .line 42
    invoke-direct {p1}, LY/q;-><init>()V

    .line 43
    .line 44
    .line 45
    iput-object p1, p0, Lb1/m;->b:LY/q;

    .line 46
    .line 47
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    .line 1
    iget-object v0, p0, Lb1/m;->c:[Z

    .line 2
    .line 3
    invoke-static {v0}, LZ/p;->a([Z)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lb1/m;->d:Lb1/k;

    .line 7
    .line 8
    const/4 v1, 0x0

    .line 9
    iput-boolean v1, v0, Lb1/k;->a:Z

    .line 10
    .line 11
    iput v1, v0, Lb1/k;->c:I

    .line 12
    .line 13
    iput v1, v0, Lb1/k;->b:I

    .line 14
    .line 15
    iget-object v0, p0, Lb1/m;->f:Lb1/l;

    .line 16
    .line 17
    if-eqz v0, :cond_0

    .line 18
    .line 19
    iput-boolean v1, v0, Lb1/l;->b:Z

    .line 20
    .line 21
    iput-boolean v1, v0, Lb1/l;->c:Z

    .line 22
    .line 23
    iput-boolean v1, v0, Lb1/l;->d:Z

    .line 24
    .line 25
    const/4 v1, -0x1

    .line 26
    iput v1, v0, Lb1/l;->e:I

    .line 27
    .line 28
    :cond_0
    iget-object v0, p0, Lb1/m;->e:Lb1/w;

    .line 29
    .line 30
    if-eqz v0, :cond_1

    .line 31
    .line 32
    invoke-virtual {v0}, Lb1/w;->g()V

    .line 33
    .line 34
    .line 35
    :cond_1
    const-wide/16 v0, 0x0

    .line 36
    .line 37
    iput-wide v0, p0, Lb1/m;->g:J

    .line 38
    .line 39
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 40
    .line 41
    .line 42
    .line 43
    .line 44
    iput-wide v0, p0, Lb1/m;->k:J

    .line 45
    .line 46
    return-void
.end method

.method public final c(LY/q;)V
    .locals 18

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    const/4 v3, 0x3

    .line 6
    const/4 v4, 0x1

    .line 7
    iget-object v5, v0, Lb1/m;->f:Lb1/l;

    .line 8
    .line 9
    invoke-static {v5}, LY/l;->j(Ljava/lang/Object;)V

    .line 10
    .line 11
    .line 12
    iget-object v5, v0, Lb1/m;->i:Lv0/F;

    .line 13
    .line 14
    invoke-static {v5}, LY/l;->j(Ljava/lang/Object;)V

    .line 15
    .line 16
    .line 17
    iget v5, v1, LY/q;->b:I

    .line 18
    .line 19
    iget v6, v1, LY/q;->c:I

    .line 20
    .line 21
    iget-object v7, v1, LY/q;->a:[B

    .line 22
    .line 23
    iget-wide v8, v0, Lb1/m;->g:J

    .line 24
    .line 25
    invoke-virtual/range {p1 .. p1}, LY/q;->a()I

    .line 26
    .line 27
    .line 28
    move-result v10

    .line 29
    int-to-long v10, v10

    .line 30
    add-long/2addr v8, v10

    .line 31
    iput-wide v8, v0, Lb1/m;->g:J

    .line 32
    .line 33
    iget-object v8, v0, Lb1/m;->i:Lv0/F;

    .line 34
    .line 35
    invoke-virtual/range {p1 .. p1}, LY/q;->a()I

    .line 36
    .line 37
    .line 38
    move-result v9

    .line 39
    invoke-interface {v8, v9, v1}, Lv0/F;->a(ILY/q;)V

    .line 40
    .line 41
    .line 42
    :goto_0
    iget-object v8, v0, Lb1/m;->c:[Z

    .line 43
    .line 44
    invoke-static {v7, v5, v6, v8}, LZ/p;->b([BII[Z)I

    .line 45
    .line 46
    .line 47
    move-result v8

    .line 48
    iget-object v9, v0, Lb1/m;->d:Lb1/k;

    .line 49
    .line 50
    iget-object v10, v0, Lb1/m;->e:Lb1/w;

    .line 51
    .line 52
    if-ne v8, v6, :cond_2

    .line 53
    .line 54
    iget-boolean v1, v0, Lb1/m;->j:Z

    .line 55
    .line 56
    if-nez v1, :cond_0

    .line 57
    .line 58
    invoke-virtual {v9, v7, v5, v6}, Lb1/k;->a([BII)V

    .line 59
    .line 60
    .line 61
    :cond_0
    iget-object v1, v0, Lb1/m;->f:Lb1/l;

    .line 62
    .line 63
    invoke-virtual {v1, v7, v5, v6}, Lb1/l;->a([BII)V

    .line 64
    .line 65
    .line 66
    if-eqz v10, :cond_1

    .line 67
    .line 68
    invoke-virtual {v10, v7, v5, v6}, Lb1/w;->a([BII)V

    .line 69
    .line 70
    .line 71
    :cond_1
    return-void

    .line 72
    :cond_2
    iget-object v11, v1, LY/q;->a:[B

    .line 73
    .line 74
    add-int/lit8 v12, v8, 0x3

    .line 75
    .line 76
    aget-byte v11, v11, v12

    .line 77
    .line 78
    and-int/lit16 v13, v11, 0xff

    .line 79
    .line 80
    sub-int v14, v8, v5

    .line 81
    .line 82
    iget-boolean v15, v0, Lb1/m;->j:Z

    .line 83
    .line 84
    if-nez v15, :cond_18

    .line 85
    .line 86
    if-lez v14, :cond_3

    .line 87
    .line 88
    invoke-virtual {v9, v7, v5, v8}, Lb1/k;->a([BII)V

    .line 89
    .line 90
    .line 91
    :cond_3
    if-gez v14, :cond_4

    .line 92
    .line 93
    neg-int v15, v14

    .line 94
    goto :goto_1

    .line 95
    :cond_4
    const/4 v15, 0x0

    .line 96
    :goto_1
    iget v3, v9, Lb1/k;->b:I

    .line 97
    .line 98
    if-eqz v3, :cond_16

    .line 99
    .line 100
    const-string v2, "H263Reader"

    .line 101
    .line 102
    move/from16 v16, v12

    .line 103
    .line 104
    const-string v12, "Unexpected start code value"

    .line 105
    .line 106
    if-eq v3, v4, :cond_14

    .line 107
    .line 108
    const/4 v4, 0x2

    .line 109
    if-eq v3, v4, :cond_12

    .line 110
    .line 111
    const/4 v4, 0x4

    .line 112
    move/from16 v17, v6

    .line 113
    .line 114
    const/4 v6, 0x3

    .line 115
    if-eq v3, v6, :cond_10

    .line 116
    .line 117
    if-ne v3, v4, :cond_f

    .line 118
    .line 119
    const/16 v3, 0xb3

    .line 120
    .line 121
    if-eq v13, v3, :cond_5

    .line 122
    .line 123
    const/16 v3, 0xb5

    .line 124
    .line 125
    if-ne v13, v3, :cond_17

    .line 126
    .line 127
    :cond_5
    iget v3, v9, Lb1/k;->c:I

    .line 128
    .line 129
    sub-int/2addr v3, v15

    .line 130
    iput v3, v9, Lb1/k;->c:I

    .line 131
    .line 132
    const/4 v3, 0x0

    .line 133
    iput-boolean v3, v9, Lb1/k;->a:Z

    .line 134
    .line 135
    iget-object v3, v0, Lb1/m;->i:Lv0/F;

    .line 136
    .line 137
    iget v6, v9, Lb1/k;->d:I

    .line 138
    .line 139
    iget-object v11, v0, Lb1/m;->h:Ljava/lang/String;

    .line 140
    .line 141
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 142
    .line 143
    .line 144
    iget-object v12, v9, Lb1/k;->e:[B

    .line 145
    .line 146
    iget v9, v9, Lb1/k;->c:I

    .line 147
    .line 148
    invoke-static {v12, v9}, Ljava/util/Arrays;->copyOf([BI)[B

    .line 149
    .line 150
    .line 151
    move-result-object v9

    .line 152
    new-instance v12, LT0/f;

    .line 153
    .line 154
    array-length v15, v9

    .line 155
    invoke-direct {v12, v9, v15}, LT0/f;-><init>([BI)V

    .line 156
    .line 157
    .line 158
    invoke-virtual {v12, v6}, LT0/f;->v(I)V

    .line 159
    .line 160
    .line 161
    invoke-virtual {v12, v4}, LT0/f;->v(I)V

    .line 162
    .line 163
    .line 164
    invoke-virtual {v12}, LT0/f;->t()V

    .line 165
    .line 166
    .line 167
    const/16 v6, 0x8

    .line 168
    .line 169
    invoke-virtual {v12, v6}, LT0/f;->u(I)V

    .line 170
    .line 171
    .line 172
    invoke-virtual {v12}, LT0/f;->h()Z

    .line 173
    .line 174
    .line 175
    move-result v15

    .line 176
    if-eqz v15, :cond_6

    .line 177
    .line 178
    invoke-virtual {v12, v4}, LT0/f;->u(I)V

    .line 179
    .line 180
    .line 181
    const/4 v15, 0x3

    .line 182
    invoke-virtual {v12, v15}, LT0/f;->u(I)V

    .line 183
    .line 184
    .line 185
    :cond_6
    invoke-virtual {v12, v4}, LT0/f;->i(I)I

    .line 186
    .line 187
    .line 188
    move-result v4

    .line 189
    const-string v15, "Invalid aspect ratio"

    .line 190
    .line 191
    const/16 v1, 0xf

    .line 192
    .line 193
    if-ne v4, v1, :cond_8

    .line 194
    .line 195
    invoke-virtual {v12, v6}, LT0/f;->i(I)I

    .line 196
    .line 197
    .line 198
    move-result v4

    .line 199
    invoke-virtual {v12, v6}, LT0/f;->i(I)I

    .line 200
    .line 201
    .line 202
    move-result v6

    .line 203
    if-nez v6, :cond_7

    .line 204
    .line 205
    invoke-static {v2, v15}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V

    .line 206
    .line 207
    .line 208
    goto :goto_2

    .line 209
    :cond_7
    int-to-float v4, v4

    .line 210
    int-to-float v6, v6

    .line 211
    div-float v15, v4, v6

    .line 212
    .line 213
    goto :goto_3

    .line 214
    :cond_8
    const/4 v6, 0x7

    .line 215
    if-ge v4, v6, :cond_9

    .line 216
    .line 217
    sget-object v6, Lb1/m;->l:[F

    .line 218
    .line 219
    aget v15, v6, v4

    .line 220
    .line 221
    goto :goto_3

    .line 222
    :cond_9
    invoke-static {v2, v15}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V

    .line 223
    .line 224
    .line 225
    :goto_2
    const/high16 v15, 0x3f800000    # 1.0f

    .line 226
    .line 227
    :goto_3
    invoke-virtual {v12}, LT0/f;->h()Z

    .line 228
    .line 229
    .line 230
    move-result v4

    .line 231
    if-eqz v4, :cond_a

    .line 232
    .line 233
    const/4 v4, 0x2

    .line 234
    invoke-virtual {v12, v4}, LT0/f;->u(I)V

    .line 235
    .line 236
    .line 237
    const/4 v4, 0x1

    .line 238
    invoke-virtual {v12, v4}, LT0/f;->u(I)V

    .line 239
    .line 240
    .line 241
    invoke-virtual {v12}, LT0/f;->h()Z

    .line 242
    .line 243
    .line 244
    move-result v4

    .line 245
    if-eqz v4, :cond_a

    .line 246
    .line 247
    invoke-virtual {v12, v1}, LT0/f;->u(I)V

    .line 248
    .line 249
    .line 250
    invoke-virtual {v12}, LT0/f;->t()V

    .line 251
    .line 252
    .line 253
    invoke-virtual {v12, v1}, LT0/f;->u(I)V

    .line 254
    .line 255
    .line 256
    invoke-virtual {v12}, LT0/f;->t()V

    .line 257
    .line 258
    .line 259
    invoke-virtual {v12, v1}, LT0/f;->u(I)V

    .line 260
    .line 261
    .line 262
    invoke-virtual {v12}, LT0/f;->t()V

    .line 263
    .line 264
    .line 265
    const/4 v4, 0x3

    .line 266
    invoke-virtual {v12, v4}, LT0/f;->u(I)V

    .line 267
    .line 268
    .line 269
    const/16 v4, 0xb

    .line 270
    .line 271
    invoke-virtual {v12, v4}, LT0/f;->u(I)V

    .line 272
    .line 273
    .line 274
    invoke-virtual {v12}, LT0/f;->t()V

    .line 275
    .line 276
    .line 277
    invoke-virtual {v12, v1}, LT0/f;->u(I)V

    .line 278
    .line 279
    .line 280
    invoke-virtual {v12}, LT0/f;->t()V

    .line 281
    .line 282
    .line 283
    :cond_a
    const/4 v1, 0x2

    .line 284
    invoke-virtual {v12, v1}, LT0/f;->i(I)I

    .line 285
    .line 286
    .line 287
    move-result v4

    .line 288
    if-eqz v4, :cond_b

    .line 289
    .line 290
    const-string v1, "Unhandled video object layer shape"

    .line 291
    .line 292
    invoke-static {v2, v1}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V

    .line 293
    .line 294
    .line 295
    :cond_b
    invoke-virtual {v12}, LT0/f;->t()V

    .line 296
    .line 297
    .line 298
    const/16 v1, 0x10

    .line 299
    .line 300
    invoke-virtual {v12, v1}, LT0/f;->i(I)I

    .line 301
    .line 302
    .line 303
    move-result v1

    .line 304
    invoke-virtual {v12}, LT0/f;->t()V

    .line 305
    .line 306
    .line 307
    invoke-virtual {v12}, LT0/f;->h()Z

    .line 308
    .line 309
    .line 310
    move-result v4

    .line 311
    if-eqz v4, :cond_e

    .line 312
    .line 313
    if-nez v1, :cond_c

    .line 314
    .line 315
    const-string v1, "Invalid vop_increment_time_resolution"

    .line 316
    .line 317
    invoke-static {v2, v1}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V

    .line 318
    .line 319
    .line 320
    goto :goto_5

    .line 321
    :cond_c
    add-int/lit8 v1, v1, -0x1

    .line 322
    .line 323
    const/4 v2, 0x0

    .line 324
    :goto_4
    if-lez v1, :cond_d

    .line 325
    .line 326
    const/4 v4, 0x1

    .line 327
    add-int/2addr v2, v4

    .line 328
    shr-int/2addr v1, v4

    .line 329
    goto :goto_4

    .line 330
    :cond_d
    invoke-virtual {v12, v2}, LT0/f;->u(I)V

    .line 331
    .line 332
    .line 333
    :cond_e
    :goto_5
    invoke-virtual {v12}, LT0/f;->t()V

    .line 334
    .line 335
    .line 336
    const/16 v1, 0xd

    .line 337
    .line 338
    invoke-virtual {v12, v1}, LT0/f;->i(I)I

    .line 339
    .line 340
    .line 341
    move-result v2

    .line 342
    invoke-virtual {v12}, LT0/f;->t()V

    .line 343
    .line 344
    .line 345
    invoke-virtual {v12, v1}, LT0/f;->i(I)I

    .line 346
    .line 347
    .line 348
    move-result v1

    .line 349
    invoke-virtual {v12}, LT0/f;->t()V

    .line 350
    .line 351
    .line 352
    invoke-virtual {v12}, LT0/f;->t()V

    .line 353
    .line 354
    .line 355
    new-instance v4, LV/n;

    .line 356
    .line 357
    invoke-direct {v4}, LV/n;-><init>()V

    .line 358
    .line 359
    .line 360
    iput-object v11, v4, LV/n;->a:Ljava/lang/String;

    .line 361
    .line 362
    const-string v6, "video/mp4v-es"

    .line 363
    .line 364
    invoke-static {v6}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    .line 365
    .line 366
    .line 367
    move-result-object v6

    .line 368
    iput-object v6, v4, LV/n;->m:Ljava/lang/String;

    .line 369
    .line 370
    iput v2, v4, LV/n;->t:I

    .line 371
    .line 372
    iput v1, v4, LV/n;->u:I

    .line 373
    .line 374
    iput v15, v4, LV/n;->x:F

    .line 375
    .line 376
    invoke-static {v9}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 377
    .line 378
    .line 379
    move-result-object v1

    .line 380
    iput-object v1, v4, LV/n;->p:Ljava/util/List;

    .line 381
    .line 382
    new-instance v1, LV/o;

    .line 383
    .line 384
    invoke-direct {v1, v4}, LV/o;-><init>(LV/n;)V

    .line 385
    .line 386
    .line 387
    invoke-interface {v3, v1}, Lv0/F;->b(LV/o;)V

    .line 388
    .line 389
    .line 390
    const/4 v1, 0x1

    .line 391
    iput-boolean v1, v0, Lb1/m;->j:Z

    .line 392
    .line 393
    :goto_6
    const/4 v3, 0x3

    .line 394
    goto/16 :goto_8

    .line 395
    .line 396
    :cond_f
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 397
    .line 398
    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    .line 399
    .line 400
    .line 401
    throw v1

    .line 402
    :cond_10
    and-int/lit16 v1, v11, 0xf0

    .line 403
    .line 404
    const/16 v3, 0x20

    .line 405
    .line 406
    if-eq v1, v3, :cond_11

    .line 407
    .line 408
    invoke-static {v2, v12}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V

    .line 409
    .line 410
    .line 411
    const/4 v1, 0x0

    .line 412
    iput-boolean v1, v9, Lb1/k;->a:Z

    .line 413
    .line 414
    iput v1, v9, Lb1/k;->c:I

    .line 415
    .line 416
    iput v1, v9, Lb1/k;->b:I

    .line 417
    .line 418
    goto :goto_7

    .line 419
    :cond_11
    const/4 v1, 0x0

    .line 420
    iget v2, v9, Lb1/k;->c:I

    .line 421
    .line 422
    iput v2, v9, Lb1/k;->d:I

    .line 423
    .line 424
    iput v4, v9, Lb1/k;->b:I

    .line 425
    .line 426
    goto :goto_7

    .line 427
    :cond_12
    move/from16 v17, v6

    .line 428
    .line 429
    const/4 v1, 0x0

    .line 430
    const/16 v3, 0x1f

    .line 431
    .line 432
    if-le v13, v3, :cond_13

    .line 433
    .line 434
    invoke-static {v2, v12}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V

    .line 435
    .line 436
    .line 437
    iput-boolean v1, v9, Lb1/k;->a:Z

    .line 438
    .line 439
    iput v1, v9, Lb1/k;->c:I

    .line 440
    .line 441
    iput v1, v9, Lb1/k;->b:I

    .line 442
    .line 443
    goto :goto_7

    .line 444
    :cond_13
    const/4 v2, 0x3

    .line 445
    iput v2, v9, Lb1/k;->b:I

    .line 446
    .line 447
    goto :goto_7

    .line 448
    :cond_14
    move/from16 v17, v6

    .line 449
    .line 450
    const/4 v1, 0x0

    .line 451
    const/16 v3, 0xb5

    .line 452
    .line 453
    if-eq v13, v3, :cond_15

    .line 454
    .line 455
    invoke-static {v2, v12}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V

    .line 456
    .line 457
    .line 458
    iput-boolean v1, v9, Lb1/k;->a:Z

    .line 459
    .line 460
    iput v1, v9, Lb1/k;->c:I

    .line 461
    .line 462
    iput v1, v9, Lb1/k;->b:I

    .line 463
    .line 464
    goto :goto_7

    .line 465
    :cond_15
    const/4 v1, 0x2

    .line 466
    iput v1, v9, Lb1/k;->b:I

    .line 467
    .line 468
    goto :goto_7

    .line 469
    :cond_16
    move/from16 v17, v6

    .line 470
    .line 471
    move/from16 v16, v12

    .line 472
    .line 473
    const/16 v1, 0xb0

    .line 474
    .line 475
    if-ne v13, v1, :cond_17

    .line 476
    .line 477
    const/4 v1, 0x1

    .line 478
    iput v1, v9, Lb1/k;->b:I

    .line 479
    .line 480
    iput-boolean v1, v9, Lb1/k;->a:Z

    .line 481
    .line 482
    :cond_17
    :goto_7
    sget-object v1, Lb1/k;->f:[B

    .line 483
    .line 484
    const/4 v2, 0x0

    .line 485
    const/4 v3, 0x3

    .line 486
    invoke-virtual {v9, v1, v2, v3}, Lb1/k;->a([BII)V

    .line 487
    .line 488
    .line 489
    goto :goto_8

    .line 490
    :cond_18
    move/from16 v17, v6

    .line 491
    .line 492
    move/from16 v16, v12

    .line 493
    .line 494
    goto :goto_6

    .line 495
    :goto_8
    iget-object v1, v0, Lb1/m;->f:Lb1/l;

    .line 496
    .line 497
    invoke-virtual {v1, v7, v5, v8}, Lb1/l;->a([BII)V

    .line 498
    .line 499
    .line 500
    if-eqz v10, :cond_1b

    .line 501
    .line 502
    if-lez v14, :cond_19

    .line 503
    .line 504
    invoke-virtual {v10, v7, v5, v8}, Lb1/w;->a([BII)V

    .line 505
    .line 506
    .line 507
    const/4 v1, 0x0

    .line 508
    goto :goto_9

    .line 509
    :cond_19
    neg-int v1, v14

    .line 510
    :goto_9
    invoke-virtual {v10, v1}, Lb1/w;->e(I)Z

    .line 511
    .line 512
    .line 513
    move-result v1

    .line 514
    if-eqz v1, :cond_1a

    .line 515
    .line 516
    iget-object v1, v10, Lb1/w;->f:Ljava/lang/Object;

    .line 517
    .line 518
    check-cast v1, [B

    .line 519
    .line 520
    iget v2, v10, Lb1/w;->e:I

    .line 521
    .line 522
    invoke-static {v1, v2}, LZ/p;->k([BI)I

    .line 523
    .line 524
    .line 525
    move-result v1

    .line 526
    sget v2, LY/x;->a:I

    .line 527
    .line 528
    iget-object v2, v10, Lb1/w;->f:Ljava/lang/Object;

    .line 529
    .line 530
    check-cast v2, [B

    .line 531
    .line 532
    iget-object v4, v0, Lb1/m;->b:LY/q;

    .line 533
    .line 534
    invoke-virtual {v4, v2, v1}, LY/q;->E([BI)V

    .line 535
    .line 536
    .line 537
    iget-wide v1, v0, Lb1/m;->k:J

    .line 538
    .line 539
    iget-object v5, v0, Lb1/m;->a:LB/c;

    .line 540
    .line 541
    invoke-virtual {v5, v1, v2, v4}, LB/c;->G(JLY/q;)V

    .line 542
    .line 543
    .line 544
    :cond_1a
    const/16 v1, 0xb2

    .line 545
    .line 546
    if-ne v13, v1, :cond_1b

    .line 547
    .line 548
    move-object/from16 v1, p1

    .line 549
    .line 550
    iget-object v2, v1, LY/q;->a:[B

    .line 551
    .line 552
    const/4 v4, 0x2

    .line 553
    add-int/lit8 v5, v8, 0x2

    .line 554
    .line 555
    aget-byte v2, v2, v5

    .line 556
    .line 557
    const/4 v5, 0x1

    .line 558
    if-ne v2, v5, :cond_1c

    .line 559
    .line 560
    invoke-virtual {v10, v13}, Lb1/w;->h(I)V

    .line 561
    .line 562
    .line 563
    goto :goto_a

    .line 564
    :cond_1b
    move-object/from16 v1, p1

    .line 565
    .line 566
    const/4 v4, 0x2

    .line 567
    const/4 v5, 0x1

    .line 568
    :cond_1c
    :goto_a
    sub-int v6, v17, v8

    .line 569
    .line 570
    iget-wide v8, v0, Lb1/m;->g:J

    .line 571
    .line 572
    int-to-long v10, v6

    .line 573
    sub-long/2addr v8, v10

    .line 574
    iget-object v2, v0, Lb1/m;->f:Lb1/l;

    .line 575
    .line 576
    iget-boolean v10, v0, Lb1/m;->j:Z

    .line 577
    .line 578
    invoke-virtual {v2, v6, v8, v9, v10}, Lb1/l;->b(IJZ)V

    .line 579
    .line 580
    .line 581
    iget-object v2, v0, Lb1/m;->f:Lb1/l;

    .line 582
    .line 583
    iget-wide v8, v0, Lb1/m;->k:J

    .line 584
    .line 585
    iput v13, v2, Lb1/l;->e:I

    .line 586
    .line 587
    const/4 v6, 0x0

    .line 588
    iput-boolean v6, v2, Lb1/l;->d:Z

    .line 589
    .line 590
    const/16 v6, 0xb6

    .line 591
    .line 592
    if-eq v13, v6, :cond_1e

    .line 593
    .line 594
    const/16 v10, 0xb3

    .line 595
    .line 596
    if-ne v13, v10, :cond_1d

    .line 597
    .line 598
    goto :goto_b

    .line 599
    :cond_1d
    const/4 v10, 0x0

    .line 600
    goto :goto_c

    .line 601
    :cond_1e
    :goto_b
    const/4 v10, 0x1

    .line 602
    :goto_c
    iput-boolean v10, v2, Lb1/l;->b:Z

    .line 603
    .line 604
    if-ne v13, v6, :cond_1f

    .line 605
    .line 606
    const/4 v6, 0x1

    .line 607
    goto :goto_d

    .line 608
    :cond_1f
    const/4 v6, 0x0

    .line 609
    :goto_d
    iput-boolean v6, v2, Lb1/l;->c:Z

    .line 610
    .line 611
    const/4 v6, 0x0

    .line 612
    iput v6, v2, Lb1/l;->f:I

    .line 613
    .line 614
    iput-wide v8, v2, Lb1/l;->h:J

    .line 615
    .line 616
    move/from16 v5, v16

    .line 617
    .line 618
    move/from16 v6, v17

    .line 619
    .line 620
    const/4 v4, 0x1

    .line 621
    goto/16 :goto_0
.end method

.method public final d(Lv0/p;Lb1/F;)V
    .locals 2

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
    iput-object v0, p0, Lb1/m;->h:Ljava/lang/String;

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
    iput-object v0, p0, Lb1/m;->i:Lv0/F;

    .line 22
    .line 23
    new-instance v1, Lb1/l;

    .line 24
    .line 25
    invoke-direct {v1, v0}, Lb1/l;-><init>(Lv0/F;)V

    .line 26
    .line 27
    .line 28
    iput-object v1, p0, Lb1/m;->f:Lb1/l;

    .line 29
    .line 30
    iget-object v0, p0, Lb1/m;->a:LB/c;

    .line 31
    .line 32
    invoke-virtual {v0, p1, p2}, LB/c;->I(Lv0/p;Lb1/F;)V

    .line 33
    .line 34
    .line 35
    return-void
.end method

.method public final e(Z)V
    .locals 4

    .line 1
    iget-object v0, p0, Lb1/m;->f:Lb1/l;

    .line 2
    .line 3
    invoke-static {v0}, LY/l;->j(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    if-eqz p1, :cond_0

    .line 7
    .line 8
    iget-object p1, p0, Lb1/m;->f:Lb1/l;

    .line 9
    .line 10
    iget-wide v0, p0, Lb1/m;->g:J

    .line 11
    .line 12
    iget-boolean v2, p0, Lb1/m;->j:Z

    .line 13
    .line 14
    const/4 v3, 0x0

    .line 15
    invoke-virtual {p1, v3, v0, v1, v2}, Lb1/l;->b(IJZ)V

    .line 16
    .line 17
    .line 18
    iget-object p1, p0, Lb1/m;->f:Lb1/l;

    .line 19
    .line 20
    iput-boolean v3, p1, Lb1/l;->b:Z

    .line 21
    .line 22
    iput-boolean v3, p1, Lb1/l;->c:Z

    .line 23
    .line 24
    iput-boolean v3, p1, Lb1/l;->d:Z

    .line 25
    .line 26
    const/4 v0, -0x1

    .line 27
    iput v0, p1, Lb1/l;->e:I

    .line 28
    .line 29
    :cond_0
    return-void
.end method

.method public final f(IJ)V
    .locals 0

    .line 1
    iput-wide p2, p0, Lb1/m;->k:J

    .line 2
    .line 3
    return-void
.end method
