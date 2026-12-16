.class public final LO0/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/n;


# static fields
.field public static final v:LE/j;


# instance fields
.field public final a:I

.field public final b:J

.field public final c:LY/q;

.field public final d:Lv0/x;

.field public final e:Lv0/u;

.field public final f:La1/a;

.field public final g:Lv0/m;

.field public h:Lv0/p;

.field public i:Lv0/F;

.field public j:Lv0/F;

.field public k:I

.field public l:LV/E;

.field public m:J

.field public n:J

.field public o:J

.field public p:J

.field public q:I

.field public r:LO0/f;

.field public s:Z

.field public t:Z

.field public u:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, LE/j;

    .line 2
    .line 3
    const/4 v1, 0x3

    .line 4
    invoke-direct {v0, v1}, LE/j;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sput-object v0, LO0/d;->v:LE/j;

    .line 8
    .line 9
    return-void
.end method

.method public constructor <init>(I)V
    .locals 2

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 1
    invoke-direct {p0, p1, v0, v1}, LO0/d;-><init>(IJ)V

    return-void
.end method

.method public constructor <init>(IJ)V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput p1, p0, LO0/d;->a:I

    .line 4
    iput-wide p2, p0, LO0/d;->b:J

    .line 5
    new-instance p1, LY/q;

    const/16 p2, 0xa

    invoke-direct {p1, p2}, LY/q;-><init>(I)V

    iput-object p1, p0, LO0/d;->c:LY/q;

    .line 6
    new-instance p1, Lv0/x;

    .line 7
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 8
    iput-object p1, p0, LO0/d;->d:Lv0/x;

    .line 9
    new-instance p1, Lv0/u;

    invoke-direct {p1}, Lv0/u;-><init>()V

    iput-object p1, p0, LO0/d;->e:Lv0/u;

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    .line 10
    iput-wide p1, p0, LO0/d;->m:J

    .line 11
    new-instance p1, La1/a;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, La1/a;-><init>(I)V

    iput-object p1, p0, LO0/d;->f:La1/a;

    .line 12
    new-instance p1, Lv0/m;

    invoke-direct {p1}, Lv0/m;-><init>()V

    iput-object p1, p0, LO0/d;->g:Lv0/m;

    .line 13
    iput-object p1, p0, LO0/d;->j:Lv0/F;

    const-wide/16 p1, -0x1

    .line 14
    iput-wide p1, p0, LO0/d;->p:J

    return-void
.end method

.method public static b(LV/E;)J
    .locals 6

    .line 1
    if-eqz p0, :cond_1

    .line 2
    .line 3
    iget-object v0, p0, LV/E;->g:[LV/D;

    .line 4
    .line 5
    array-length v0, v0

    .line 6
    const/4 v1, 0x0

    .line 7
    const/4 v2, 0x0

    .line 8
    :goto_0
    if-ge v2, v0, :cond_1

    .line 9
    .line 10
    iget-object v3, p0, LV/E;->g:[LV/D;

    .line 11
    .line 12
    aget-object v3, v3, v2

    .line 13
    .line 14
    instance-of v4, v3, LJ0/n;

    .line 15
    .line 16
    if-eqz v4, :cond_0

    .line 17
    .line 18
    check-cast v3, LJ0/n;

    .line 19
    .line 20
    iget-object v4, v3, LJ0/i;->g:Ljava/lang/String;

    .line 21
    .line 22
    const-string v5, "TLEN"

    .line 23
    .line 24
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 25
    .line 26
    .line 27
    move-result v4

    .line 28
    if-eqz v4, :cond_0

    .line 29
    .line 30
    iget-object p0, v3, LJ0/n;->i:LG1/G;

    .line 31
    .line 32
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object p0

    .line 36
    check-cast p0, Ljava/lang/String;

    .line 37
    .line 38
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 39
    .line 40
    .line 41
    move-result-wide v0

    .line 42
    invoke-static {v0, v1}, LY/x;->L(J)J

    .line 43
    .line 44
    .line 45
    move-result-wide v0

    .line 46
    return-wide v0

    .line 47
    :cond_0
    add-int/lit8 v2, v2, 0x1

    .line 48
    .line 49
    goto :goto_0

    .line 50
    :cond_1
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 51
    .line 52
    .line 53
    .line 54
    .line 55
    return-wide v0
.end method


# virtual methods
.method public final a()V
    .locals 0

    .line 1
    return-void
.end method

.method public final c(Lv0/o;LV/r;)I
    .locals 46

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    const/4 v3, 0x4

    .line 6
    const/4 v4, 0x1

    .line 7
    iget-object v5, v0, LO0/d;->i:Lv0/F;

    .line 8
    .line 9
    invoke-static {v5}, LY/l;->j(Ljava/lang/Object;)V

    .line 10
    .line 11
    .line 12
    sget v5, LY/x;->a:I

    .line 13
    .line 14
    iget v5, v0, LO0/d;->k:I

    .line 15
    .line 16
    const-wide/32 v7, 0xf4240

    .line 17
    .line 18
    .line 19
    iget-object v9, v0, LO0/d;->d:Lv0/x;

    .line 20
    .line 21
    const/4 v10, 0x0

    .line 22
    if-nez v5, :cond_0

    .line 23
    .line 24
    :try_start_0
    move-object v5, v1

    .line 25
    check-cast v5, Lv0/k;

    .line 26
    .line 27
    invoke-virtual {v0, v5, v10}, LO0/d;->h(Lv0/k;Z)Z
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    .line 28
    .line 29
    .line 30
    goto :goto_0

    .line 31
    :catch_0
    nop

    .line 32
    move-object v2, v9

    .line 33
    const/4 v1, -0x1

    .line 34
    const/4 v13, -0x1

    .line 35
    goto/16 :goto_32

    .line 36
    .line 37
    :cond_0
    :goto_0
    iget-object v5, v0, LO0/d;->r:LO0/f;

    .line 38
    .line 39
    iget-object v11, v0, LO0/d;->c:LY/q;

    .line 40
    .line 41
    if-nez v5, :cond_35

    .line 42
    .line 43
    new-instance v5, LY/q;

    .line 44
    .line 45
    iget v12, v9, Lv0/x;->b:I

    .line 46
    .line 47
    invoke-direct {v5, v12}, LY/q;-><init>(I)V

    .line 48
    .line 49
    .line 50
    iget-object v12, v5, LY/q;->a:[B

    .line 51
    .line 52
    iget v13, v9, Lv0/x;->b:I

    .line 53
    .line 54
    move-object v14, v1

    .line 55
    check-cast v14, Lv0/k;

    .line 56
    .line 57
    invoke-virtual {v14, v12, v10, v13, v10}, Lv0/k;->g([BIIZ)Z

    .line 58
    .line 59
    .line 60
    iget v12, v9, Lv0/x;->a:I

    .line 61
    .line 62
    and-int/2addr v12, v4

    .line 63
    const/16 v13, 0x24

    .line 64
    .line 65
    if-eqz v12, :cond_2

    .line 66
    .line 67
    iget v12, v9, Lv0/x;->d:I

    .line 68
    .line 69
    if-eq v12, v4, :cond_1

    .line 70
    .line 71
    const/16 v12, 0x24

    .line 72
    .line 73
    goto :goto_2

    .line 74
    :cond_1
    :goto_1
    const/16 v12, 0x15

    .line 75
    .line 76
    goto :goto_2

    .line 77
    :cond_2
    iget v12, v9, Lv0/x;->d:I

    .line 78
    .line 79
    if-eq v12, v4, :cond_3

    .line 80
    .line 81
    goto :goto_1

    .line 82
    :cond_3
    const/16 v12, 0xd

    .line 83
    .line 84
    :goto_2
    iget v15, v5, LY/q;->c:I

    .line 85
    .line 86
    add-int/lit8 v6, v12, 0x4

    .line 87
    .line 88
    const v14, 0x56425249

    .line 89
    .line 90
    .line 91
    const v3, 0x496e666f

    .line 92
    .line 93
    .line 94
    const v4, 0x58696e67

    .line 95
    .line 96
    .line 97
    if-lt v15, v6, :cond_4

    .line 98
    .line 99
    invoke-virtual {v5, v12}, LY/q;->G(I)V

    .line 100
    .line 101
    .line 102
    invoke-virtual {v5}, LY/q;->h()I

    .line 103
    .line 104
    .line 105
    move-result v6

    .line 106
    if-eq v6, v4, :cond_6

    .line 107
    .line 108
    if-ne v6, v3, :cond_4

    .line 109
    .line 110
    goto :goto_3

    .line 111
    :cond_4
    iget v6, v5, LY/q;->c:I

    .line 112
    .line 113
    const/16 v12, 0x28

    .line 114
    .line 115
    if-lt v6, v12, :cond_5

    .line 116
    .line 117
    invoke-virtual {v5, v13}, LY/q;->G(I)V

    .line 118
    .line 119
    .line 120
    invoke-virtual {v5}, LY/q;->h()I

    .line 121
    .line 122
    .line 123
    move-result v6

    .line 124
    if-ne v6, v14, :cond_5

    .line 125
    .line 126
    const v6, 0x56425249

    .line 127
    .line 128
    .line 129
    goto :goto_3

    .line 130
    :cond_5
    const/4 v6, 0x0

    .line 131
    :cond_6
    :goto_3
    iget-object v12, v0, LO0/d;->e:Lv0/u;

    .line 132
    .line 133
    const-wide/16 v20, -0x1

    .line 134
    .line 135
    if-eq v6, v3, :cond_7

    .line 136
    .line 137
    if-eq v6, v14, :cond_8

    .line 138
    .line 139
    if-eq v6, v4, :cond_7

    .line 140
    .line 141
    move-object v3, v1

    .line 142
    check-cast v3, Lv0/k;

    .line 143
    .line 144
    iput v10, v3, Lv0/k;->l:I

    .line 145
    .line 146
    move-object v2, v9

    .line 147
    move-object/from16 v22, v11

    .line 148
    .line 149
    move-object/from16 v23, v12

    .line 150
    .line 151
    const/4 v1, 0x0

    .line 152
    goto/16 :goto_1f

    .line 153
    .line 154
    :cond_7
    move-object v2, v9

    .line 155
    move-object/from16 v22, v11

    .line 156
    .line 157
    goto/16 :goto_a

    .line 158
    .line 159
    :cond_8
    move-object v3, v1

    .line 160
    check-cast v3, Lv0/k;

    .line 161
    .line 162
    iget-wide v14, v3, Lv0/k;->j:J

    .line 163
    .line 164
    const/4 v4, 0x6

    .line 165
    invoke-virtual {v5, v4}, LY/q;->H(I)V

    .line 166
    .line 167
    .line 168
    invoke-virtual {v5}, LY/q;->h()I

    .line 169
    .line 170
    .line 171
    move-result v4

    .line 172
    iget v6, v9, Lv0/x;->b:I

    .line 173
    .line 174
    move-object/from16 v22, v11

    .line 175
    .line 176
    int-to-long v10, v6

    .line 177
    add-long/2addr v10, v14

    .line 178
    move-wide/from16 v23, v14

    .line 179
    .line 180
    int-to-long v13, v4

    .line 181
    add-long/2addr v10, v13

    .line 182
    invoke-virtual {v5}, LY/q;->h()I

    .line 183
    .line 184
    .line 185
    move-result v4

    .line 186
    if-gtz v4, :cond_9

    .line 187
    .line 188
    move-object v0, v3

    .line 189
    move-object v2, v9

    .line 190
    :goto_4
    const/4 v1, 0x0

    .line 191
    goto/16 :goto_9

    .line 192
    .line 193
    :cond_9
    iget v6, v9, Lv0/x;->c:I

    .line 194
    .line 195
    int-to-long v13, v4

    .line 196
    const/16 v4, 0x7d00

    .line 197
    .line 198
    if-lt v6, v4, :cond_a

    .line 199
    .line 200
    const/16 v4, 0x480

    .line 201
    .line 202
    :goto_5
    move-object/from16 v18, v3

    .line 203
    .line 204
    goto :goto_6

    .line 205
    :cond_a
    const/16 v4, 0x240

    .line 206
    .line 207
    goto :goto_5

    .line 208
    :goto_6
    int-to-long v2, v4

    .line 209
    mul-long v27, v2, v7

    .line 210
    .line 211
    int-to-long v2, v6

    .line 212
    sget-object v31, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    .line 213
    .line 214
    move-wide/from16 v25, v13

    .line 215
    .line 216
    move-wide/from16 v29, v2

    .line 217
    .line 218
    invoke-static/range {v25 .. v31}, LY/x;->R(JJJLjava/math/RoundingMode;)J

    .line 219
    .line 220
    .line 221
    move-result-wide v35

    .line 222
    invoke-virtual {v5}, LY/q;->A()I

    .line 223
    .line 224
    .line 225
    move-result v2

    .line 226
    invoke-virtual {v5}, LY/q;->A()I

    .line 227
    .line 228
    .line 229
    move-result v3

    .line 230
    invoke-virtual {v5}, LY/q;->A()I

    .line 231
    .line 232
    .line 233
    move-result v4

    .line 234
    const/4 v6, 0x2

    .line 235
    invoke-virtual {v5, v6}, LY/q;->H(I)V

    .line 236
    .line 237
    .line 238
    iget v6, v9, Lv0/x;->b:I

    .line 239
    .line 240
    int-to-long v13, v6

    .line 241
    add-long v13, v23, v13

    .line 242
    .line 243
    new-array v6, v2, [J

    .line 244
    .line 245
    new-array v15, v2, [J

    .line 246
    .line 247
    const/4 v7, 0x0

    .line 248
    :goto_7
    if-ge v7, v2, :cond_f

    .line 249
    .line 250
    int-to-long v0, v7

    .line 251
    mul-long v0, v0, v35

    .line 252
    .line 253
    move-object/from16 v26, v9

    .line 254
    .line 255
    int-to-long v8, v2

    .line 256
    div-long/2addr v0, v8

    .line 257
    aput-wide v0, v6, v7

    .line 258
    .line 259
    aput-wide v13, v15, v7

    .line 260
    .line 261
    const/4 v0, 0x1

    .line 262
    if-eq v4, v0, :cond_e

    .line 263
    .line 264
    const/4 v0, 0x2

    .line 265
    if-eq v4, v0, :cond_d

    .line 266
    .line 267
    const/4 v1, 0x3

    .line 268
    if-eq v4, v1, :cond_c

    .line 269
    .line 270
    const/4 v1, 0x4

    .line 271
    if-eq v4, v1, :cond_b

    .line 272
    .line 273
    move-object/from16 v0, v18

    .line 274
    .line 275
    move-object/from16 v2, v26

    .line 276
    .line 277
    goto :goto_4

    .line 278
    :cond_b
    invoke-virtual {v5}, LY/q;->y()I

    .line 279
    .line 280
    .line 281
    move-result v1

    .line 282
    goto :goto_8

    .line 283
    :cond_c
    invoke-virtual {v5}, LY/q;->x()I

    .line 284
    .line 285
    .line 286
    move-result v1

    .line 287
    goto :goto_8

    .line 288
    :cond_d
    invoke-virtual {v5}, LY/q;->A()I

    .line 289
    .line 290
    .line 291
    move-result v1

    .line 292
    goto :goto_8

    .line 293
    :cond_e
    invoke-virtual {v5}, LY/q;->u()I

    .line 294
    .line 295
    .line 296
    move-result v1

    .line 297
    :goto_8
    int-to-long v8, v1

    .line 298
    int-to-long v0, v3

    .line 299
    mul-long v8, v8, v0

    .line 300
    .line 301
    add-long/2addr v13, v8

    .line 302
    const/4 v0, 0x1

    .line 303
    add-int/2addr v7, v0

    .line 304
    move-object/from16 v0, p0

    .line 305
    .line 306
    move-object/from16 v1, p1

    .line 307
    .line 308
    move-object/from16 v9, v26

    .line 309
    .line 310
    goto :goto_7

    .line 311
    :cond_f
    move-object/from16 v26, v9

    .line 312
    .line 313
    move-object/from16 v0, v18

    .line 314
    .line 315
    iget-wide v1, v0, Lv0/k;->i:J

    .line 316
    .line 317
    const-string v3, ", "

    .line 318
    .line 319
    const-string v4, "VbriSeeker"

    .line 320
    .line 321
    cmp-long v5, v1, v20

    .line 322
    .line 323
    if-eqz v5, :cond_10

    .line 324
    .line 325
    cmp-long v5, v1, v10

    .line 326
    .line 327
    if-eqz v5, :cond_10

    .line 328
    .line 329
    new-instance v5, Ljava/lang/StringBuilder;

    .line 330
    .line 331
    const-string v7, "VBRI data size mismatch: "

    .line 332
    .line 333
    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 334
    .line 335
    .line 336
    invoke-virtual {v5, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 337
    .line 338
    .line 339
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 340
    .line 341
    .line 342
    invoke-virtual {v5, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 343
    .line 344
    .line 345
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 346
    .line 347
    .line 348
    move-result-object v1

    .line 349
    invoke-static {v4, v1}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V

    .line 350
    .line 351
    .line 352
    :cond_10
    cmp-long v1, v10, v13

    .line 353
    .line 354
    if-eqz v1, :cond_11

    .line 355
    .line 356
    new-instance v1, Ljava/lang/StringBuilder;

    .line 357
    .line 358
    const-string v2, "VBRI bytes and ToC mismatch (using max): "

    .line 359
    .line 360
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 361
    .line 362
    .line 363
    invoke-virtual {v1, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 364
    .line 365
    .line 366
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 367
    .line 368
    .line 369
    invoke-virtual {v1, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 370
    .line 371
    .line 372
    const-string v2, "\nSeeking will be inaccurate."

    .line 373
    .line 374
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 375
    .line 376
    .line 377
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 378
    .line 379
    .line 380
    move-result-object v1

    .line 381
    invoke-static {v4, v1}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V

    .line 382
    .line 383
    .line 384
    invoke-static {v10, v11, v13, v14}, Ljava/lang/Math;->max(JJ)J

    .line 385
    .line 386
    .line 387
    move-result-wide v10

    .line 388
    :cond_11
    move-wide/from16 v37, v10

    .line 389
    .line 390
    new-instance v1, LO0/g;

    .line 391
    .line 392
    move-object/from16 v2, v26

    .line 393
    .line 394
    iget v3, v2, Lv0/x;->e:I

    .line 395
    .line 396
    move-object/from16 v32, v1

    .line 397
    .line 398
    move-object/from16 v33, v6

    .line 399
    .line 400
    move-object/from16 v34, v15

    .line 401
    .line 402
    move/from16 v39, v3

    .line 403
    .line 404
    invoke-direct/range {v32 .. v39}, LO0/g;-><init>([J[JJJI)V

    .line 405
    .line 406
    .line 407
    :goto_9
    iget v3, v2, Lv0/x;->b:I

    .line 408
    .line 409
    invoke-virtual {v0, v3}, Lv0/k;->b(I)V

    .line 410
    .line 411
    .line 412
    move-object/from16 v0, p0

    .line 413
    .line 414
    move-object/from16 v23, v12

    .line 415
    .line 416
    goto/16 :goto_1f

    .line 417
    .line 418
    :goto_a
    invoke-virtual {v5}, LY/q;->h()I

    .line 419
    .line 420
    .line 421
    move-result v0

    .line 422
    const/4 v1, 0x1

    .line 423
    and-int/lit8 v3, v0, 0x1

    .line 424
    .line 425
    if-eqz v3, :cond_12

    .line 426
    .line 427
    invoke-virtual {v5}, LY/q;->y()I

    .line 428
    .line 429
    .line 430
    move-result v1

    .line 431
    :goto_b
    const/4 v3, 0x2

    .line 432
    goto :goto_c

    .line 433
    :cond_12
    const/4 v1, -0x1

    .line 434
    goto :goto_b

    .line 435
    :goto_c
    and-int/lit8 v7, v0, 0x2

    .line 436
    .line 437
    if-eqz v7, :cond_13

    .line 438
    .line 439
    invoke-virtual {v5}, LY/q;->w()J

    .line 440
    .line 441
    .line 442
    move-result-wide v7

    .line 443
    move-wide/from16 v33, v7

    .line 444
    .line 445
    :goto_d
    const/4 v3, 0x4

    .line 446
    goto :goto_e

    .line 447
    :cond_13
    move-wide/from16 v33, v20

    .line 448
    .line 449
    goto :goto_d

    .line 450
    :goto_e
    and-int/lit8 v7, v0, 0x4

    .line 451
    .line 452
    if-ne v7, v3, :cond_15

    .line 453
    .line 454
    const/16 v3, 0x64

    .line 455
    .line 456
    new-array v7, v3, [J

    .line 457
    .line 458
    const/4 v8, 0x0

    .line 459
    :goto_f
    if-ge v8, v3, :cond_14

    .line 460
    .line 461
    invoke-virtual {v5}, LY/q;->u()I

    .line 462
    .line 463
    .line 464
    move-result v9

    .line 465
    int-to-long v9, v9

    .line 466
    aput-wide v9, v7, v8

    .line 467
    .line 468
    const/4 v9, 0x1

    .line 469
    add-int/2addr v8, v9

    .line 470
    goto :goto_f

    .line 471
    :cond_14
    move-object/from16 v35, v7

    .line 472
    .line 473
    goto :goto_10

    .line 474
    :cond_15
    const/16 v35, 0x0

    .line 475
    .line 476
    :goto_10
    and-int/lit8 v0, v0, 0x8

    .line 477
    .line 478
    if-eqz v0, :cond_16

    .line 479
    .line 480
    const/4 v0, 0x4

    .line 481
    invoke-virtual {v5, v0}, LY/q;->H(I)V

    .line 482
    .line 483
    .line 484
    :cond_16
    invoke-virtual {v5}, LY/q;->a()I

    .line 485
    .line 486
    .line 487
    move-result v0

    .line 488
    const/16 v3, 0x18

    .line 489
    .line 490
    if-lt v0, v3, :cond_17

    .line 491
    .line 492
    const/16 v0, 0x15

    .line 493
    .line 494
    invoke-virtual {v5, v0}, LY/q;->H(I)V

    .line 495
    .line 496
    .line 497
    invoke-virtual {v5}, LY/q;->x()I

    .line 498
    .line 499
    .line 500
    move-result v0

    .line 501
    const v3, 0xfff000

    .line 502
    .line 503
    .line 504
    and-int/2addr v3, v0

    .line 505
    shr-int/lit8 v3, v3, 0xc

    .line 506
    .line 507
    and-int/lit16 v0, v0, 0xfff

    .line 508
    .line 509
    goto :goto_11

    .line 510
    :cond_17
    const/4 v0, -0x1

    .line 511
    const/4 v3, -0x1

    .line 512
    :goto_11
    int-to-long v7, v1

    .line 513
    iget v1, v2, Lv0/x;->b:I

    .line 514
    .line 515
    iget v5, v2, Lv0/x;->c:I

    .line 516
    .line 517
    iget v9, v2, Lv0/x;->e:I

    .line 518
    .line 519
    iget v10, v2, Lv0/x;->f:I

    .line 520
    .line 521
    iget v11, v12, Lv0/u;->a:I

    .line 522
    .line 523
    const/4 v13, -0x1

    .line 524
    if-eq v11, v13, :cond_19

    .line 525
    .line 526
    iget v11, v12, Lv0/u;->b:I

    .line 527
    .line 528
    if-eq v11, v13, :cond_19

    .line 529
    .line 530
    :cond_18
    :goto_12
    move-object/from16 v0, p1

    .line 531
    .line 532
    goto :goto_13

    .line 533
    :cond_19
    if-eq v3, v13, :cond_18

    .line 534
    .line 535
    if-eq v0, v13, :cond_18

    .line 536
    .line 537
    iput v3, v12, Lv0/u;->a:I

    .line 538
    .line 539
    iput v0, v12, Lv0/u;->b:I

    .line 540
    .line 541
    goto :goto_12

    .line 542
    :goto_13
    move-object v3, v0

    .line 543
    check-cast v3, Lv0/k;

    .line 544
    .line 545
    iget-wide v13, v3, Lv0/k;->j:J

    .line 546
    .line 547
    move/from16 v18, v5

    .line 548
    .line 549
    iget-wide v4, v3, Lv0/k;->i:J

    .line 550
    .line 551
    cmp-long v23, v4, v20

    .line 552
    .line 553
    if-eqz v23, :cond_1a

    .line 554
    .line 555
    cmp-long v23, v33, v20

    .line 556
    .line 557
    if-eqz v23, :cond_1a

    .line 558
    .line 559
    move-object/from16 v23, v12

    .line 560
    .line 561
    add-long v11, v13, v33

    .line 562
    .line 563
    cmp-long v27, v4, v11

    .line 564
    .line 565
    if-eqz v27, :cond_1b

    .line 566
    .line 567
    new-instance v15, Ljava/lang/StringBuilder;

    .line 568
    .line 569
    const-string v0, "Data size mismatch between stream ("

    .line 570
    .line 571
    invoke-direct {v15, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 572
    .line 573
    .line 574
    invoke-virtual {v15, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 575
    .line 576
    .line 577
    const-string v0, ") and Xing frame ("

    .line 578
    .line 579
    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 580
    .line 581
    .line 582
    invoke-virtual {v15, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 583
    .line 584
    .line 585
    const-string v0, "), using Xing value."

    .line 586
    .line 587
    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 588
    .line 589
    .line 590
    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 591
    .line 592
    .line 593
    move-result-object v0

    .line 594
    const-string v11, "Mp3Extractor"

    .line 595
    .line 596
    invoke-static {v11, v0}, LY/l;->r(Ljava/lang/String;Ljava/lang/String;)V

    .line 597
    .line 598
    .line 599
    goto :goto_14

    .line 600
    :cond_1a
    move-object/from16 v23, v12

    .line 601
    .line 602
    :cond_1b
    :goto_14
    iget v0, v2, Lv0/x;->b:I

    .line 603
    .line 604
    invoke-virtual {v3, v0}, Lv0/k;->b(I)V

    .line 605
    .line 606
    .line 607
    const-wide/16 v11, 0x1

    .line 608
    .line 609
    const v0, 0x58696e67

    .line 610
    .line 611
    .line 612
    if-ne v6, v0, :cond_22

    .line 613
    .line 614
    cmp-long v0, v7, v20

    .line 615
    .line 616
    if-eqz v0, :cond_1d

    .line 617
    .line 618
    const-wide/16 v3, 0x0

    .line 619
    .line 620
    cmp-long v0, v7, v3

    .line 621
    .line 622
    if-nez v0, :cond_1c

    .line 623
    .line 624
    goto :goto_15

    .line 625
    :cond_1c
    int-to-long v3, v10

    .line 626
    mul-long v7, v7, v3

    .line 627
    .line 628
    sub-long/2addr v7, v11

    .line 629
    move/from16 v0, v18

    .line 630
    .line 631
    invoke-static {v0, v7, v8}, LY/x;->P(IJ)J

    .line 632
    .line 633
    .line 634
    move-result-wide v3

    .line 635
    move-wide/from16 v40, v3

    .line 636
    .line 637
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    .line 638
    .line 639
    .line 640
    .line 641
    .line 642
    goto :goto_16

    .line 643
    :cond_1d
    :goto_15
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    .line 644
    .line 645
    .line 646
    .line 647
    .line 648
    const-wide v40, -0x7fffffffffffffffL    # -4.9E-324

    .line 649
    .line 650
    .line 651
    .line 652
    .line 653
    :goto_16
    cmp-long v0, v40, v3

    .line 654
    .line 655
    if-nez v0, :cond_1f

    .line 656
    .line 657
    :cond_1e
    :goto_17
    const/4 v1, 0x0

    .line 658
    goto :goto_1a

    .line 659
    :cond_1f
    cmp-long v0, v33, v20

    .line 660
    .line 661
    if-eqz v0, :cond_21

    .line 662
    .line 663
    if-nez v35, :cond_20

    .line 664
    .line 665
    goto :goto_19

    .line 666
    :cond_20
    new-instance v0, LO0/h;

    .line 667
    .line 668
    move-object/from16 v26, v0

    .line 669
    .line 670
    move-wide/from16 v27, v13

    .line 671
    .line 672
    move/from16 v29, v1

    .line 673
    .line 674
    move-wide/from16 v30, v40

    .line 675
    .line 676
    move/from16 v32, v9

    .line 677
    .line 678
    invoke-direct/range {v26 .. v35}, LO0/h;-><init>(JIJIJ[J)V

    .line 679
    .line 680
    .line 681
    :goto_18
    move-object v1, v0

    .line 682
    goto :goto_1a

    .line 683
    :cond_21
    :goto_19
    new-instance v0, LO0/h;

    .line 684
    .line 685
    const-wide/16 v43, -0x1

    .line 686
    .line 687
    const/16 v45, 0x0

    .line 688
    .line 689
    move-object/from16 v36, v0

    .line 690
    .line 691
    move-wide/from16 v37, v13

    .line 692
    .line 693
    move/from16 v39, v1

    .line 694
    .line 695
    move/from16 v42, v9

    .line 696
    .line 697
    invoke-direct/range {v36 .. v45}, LO0/h;-><init>(JIJIJ[J)V

    .line 698
    .line 699
    .line 700
    goto :goto_18

    .line 701
    :goto_1a
    move-object/from16 v0, p0

    .line 702
    .line 703
    goto/16 :goto_1f

    .line 704
    .line 705
    :cond_22
    move/from16 v0, v18

    .line 706
    .line 707
    cmp-long v3, v7, v20

    .line 708
    .line 709
    if-eqz v3, :cond_24

    .line 710
    .line 711
    const-wide/16 v16, 0x0

    .line 712
    .line 713
    cmp-long v3, v7, v16

    .line 714
    .line 715
    if-nez v3, :cond_23

    .line 716
    .line 717
    goto :goto_1b

    .line 718
    :cond_23
    int-to-long v9, v10

    .line 719
    mul-long v9, v9, v7

    .line 720
    .line 721
    sub-long/2addr v9, v11

    .line 722
    invoke-static {v0, v9, v10}, LY/x;->P(IJ)J

    .line 723
    .line 724
    .line 725
    move-result-wide v9

    .line 726
    move-wide/from16 v30, v9

    .line 727
    .line 728
    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    .line 729
    .line 730
    .line 731
    .line 732
    .line 733
    goto :goto_1c

    .line 734
    :cond_24
    :goto_1b
    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    .line 735
    .line 736
    .line 737
    .line 738
    .line 739
    const-wide v30, -0x7fffffffffffffffL    # -4.9E-324

    .line 740
    .line 741
    .line 742
    .line 743
    .line 744
    :goto_1c
    cmp-long v0, v30, v9

    .line 745
    .line 746
    if-nez v0, :cond_25

    .line 747
    .line 748
    goto :goto_17

    .line 749
    :cond_25
    cmp-long v0, v33, v20

    .line 750
    .line 751
    if-eqz v0, :cond_26

    .line 752
    .line 753
    add-long v4, v13, v33

    .line 754
    .line 755
    int-to-long v9, v1

    .line 756
    sub-long v33, v33, v9

    .line 757
    .line 758
    :goto_1d
    move-wide/from16 v36, v4

    .line 759
    .line 760
    move-wide/from16 v3, v33

    .line 761
    .line 762
    goto :goto_1e

    .line 763
    :cond_26
    cmp-long v0, v4, v20

    .line 764
    .line 765
    if-eqz v0, :cond_1e

    .line 766
    .line 767
    sub-long v9, v4, v13

    .line 768
    .line 769
    int-to-long v11, v1

    .line 770
    sub-long v33, v9, v11

    .line 771
    .line 772
    goto :goto_1d

    .line 773
    :goto_1e
    sget-object v0, Ljava/math/RoundingMode;->HALF_UP:Ljava/math/RoundingMode;

    .line 774
    .line 775
    const-wide/32 v28, 0x7a1200

    .line 776
    .line 777
    .line 778
    move-wide/from16 v26, v3

    .line 779
    .line 780
    move-object/from16 v32, v0

    .line 781
    .line 782
    invoke-static/range {v26 .. v32}, LY/x;->R(JJJLjava/math/RoundingMode;)J

    .line 783
    .line 784
    .line 785
    move-result-wide v5

    .line 786
    invoke-static {v5, v6}, Landroid/support/v4/media/session/b;->k(J)I

    .line 787
    .line 788
    .line 789
    move-result v40

    .line 790
    invoke-static {v3, v4, v7, v8, v0}, Landroid/support/v4/media/session/b;->q(JJLjava/math/RoundingMode;)J

    .line 791
    .line 792
    .line 793
    move-result-wide v3

    .line 794
    invoke-static {v3, v4}, Landroid/support/v4/media/session/b;->k(J)I

    .line 795
    .line 796
    .line 797
    move-result v41

    .line 798
    new-instance v0, LO0/a;

    .line 799
    .line 800
    int-to-long v3, v1

    .line 801
    add-long v38, v13, v3

    .line 802
    .line 803
    const/16 v42, 0x0

    .line 804
    .line 805
    move-object/from16 v35, v0

    .line 806
    .line 807
    invoke-direct/range {v35 .. v42}, LO0/a;-><init>(JJIIZ)V

    .line 808
    .line 809
    .line 810
    goto/16 :goto_18

    .line 811
    .line 812
    :goto_1f
    iget-object v3, v0, LO0/d;->l:LV/E;

    .line 813
    .line 814
    move-object/from16 v4, p1

    .line 815
    .line 816
    move-object v5, v4

    .line 817
    check-cast v5, Lv0/k;

    .line 818
    .line 819
    iget-wide v6, v5, Lv0/k;->j:J

    .line 820
    .line 821
    if-eqz v3, :cond_29

    .line 822
    .line 823
    iget-object v8, v3, LV/E;->g:[LV/D;

    .line 824
    .line 825
    array-length v9, v8

    .line 826
    const/4 v10, 0x0

    .line 827
    :goto_20
    if-ge v10, v9, :cond_29

    .line 828
    .line 829
    aget-object v11, v8, v10

    .line 830
    .line 831
    instance-of v12, v11, LJ0/l;

    .line 832
    .line 833
    if-eqz v12, :cond_28

    .line 834
    .line 835
    check-cast v11, LJ0/l;

    .line 836
    .line 837
    invoke-static {v3}, LO0/d;->b(LV/E;)J

    .line 838
    .line 839
    .line 840
    move-result-wide v8

    .line 841
    iget-object v3, v11, LJ0/l;->k:[I

    .line 842
    .line 843
    array-length v3, v3

    .line 844
    const/16 v19, 0x1

    .line 845
    .line 846
    add-int/lit8 v10, v3, 0x1

    .line 847
    .line 848
    new-array v12, v10, [J

    .line 849
    .line 850
    new-array v10, v10, [J

    .line 851
    .line 852
    const/4 v13, 0x0

    .line 853
    aput-wide v6, v12, v13

    .line 854
    .line 855
    const-wide/16 v14, 0x0

    .line 856
    .line 857
    aput-wide v14, v10, v13

    .line 858
    .line 859
    const-wide/16 v13, 0x0

    .line 860
    .line 861
    const/4 v15, 0x1

    .line 862
    :goto_21
    if-gt v15, v3, :cond_27

    .line 863
    .line 864
    add-int/lit8 v18, v15, -0x1

    .line 865
    .line 866
    move/from16 v26, v3

    .line 867
    .line 868
    iget-object v3, v11, LJ0/l;->k:[I

    .line 869
    .line 870
    aget v3, v3, v18

    .line 871
    .line 872
    iget v4, v11, LJ0/l;->i:I

    .line 873
    .line 874
    add-int/2addr v4, v3

    .line 875
    int-to-long v3, v4

    .line 876
    add-long/2addr v6, v3

    .line 877
    iget-object v3, v11, LJ0/l;->l:[I

    .line 878
    .line 879
    aget v3, v3, v18

    .line 880
    .line 881
    iget v4, v11, LJ0/l;->j:I

    .line 882
    .line 883
    add-int/2addr v4, v3

    .line 884
    int-to-long v3, v4

    .line 885
    add-long/2addr v13, v3

    .line 886
    aput-wide v6, v12, v15

    .line 887
    .line 888
    aput-wide v13, v10, v15

    .line 889
    .line 890
    const/4 v4, 0x1

    .line 891
    add-int/2addr v15, v4

    .line 892
    move-object/from16 v4, p1

    .line 893
    .line 894
    move/from16 v3, v26

    .line 895
    .line 896
    const/16 v19, 0x1

    .line 897
    .line 898
    goto :goto_21

    .line 899
    :cond_27
    const/4 v4, 0x1

    .line 900
    new-instance v3, LO0/c;

    .line 901
    .line 902
    invoke-direct {v3, v8, v9, v12, v10}, LO0/c;-><init>(J[J[J)V

    .line 903
    .line 904
    .line 905
    goto :goto_22

    .line 906
    :cond_28
    const/4 v4, 0x1

    .line 907
    add-int/2addr v10, v4

    .line 908
    move-object/from16 v4, p1

    .line 909
    .line 910
    goto :goto_20

    .line 911
    :cond_29
    const/4 v3, 0x0

    .line 912
    :goto_22
    iget-boolean v4, v0, LO0/d;->s:Z

    .line 913
    .line 914
    iget v6, v0, LO0/d;->a:I

    .line 915
    .line 916
    if-eqz v4, :cond_2b

    .line 917
    .line 918
    new-instance v1, LO0/e;

    .line 919
    .line 920
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    .line 921
    .line 922
    .line 923
    .line 924
    .line 925
    invoke-direct {v1, v3, v4}, Lv0/r;-><init>(J)V

    .line 926
    .line 927
    .line 928
    :cond_2a
    move-object v3, v1

    .line 929
    move-object/from16 v1, v22

    .line 930
    .line 931
    goto/16 :goto_27

    .line 932
    .line 933
    :cond_2b
    const/4 v4, 0x4

    .line 934
    and-int/lit8 v7, v6, 0x4

    .line 935
    .line 936
    if-eqz v7, :cond_2e

    .line 937
    .line 938
    if-eqz v3, :cond_2c

    .line 939
    .line 940
    iget-wide v3, v3, LO0/c;->c:J

    .line 941
    .line 942
    :goto_23
    move-wide v8, v3

    .line 943
    move-wide/from16 v12, v20

    .line 944
    .line 945
    goto :goto_24

    .line 946
    :cond_2c
    if-eqz v1, :cond_2d

    .line 947
    .line 948
    invoke-interface {v1}, Lv0/z;->k()J

    .line 949
    .line 950
    .line 951
    move-result-wide v3

    .line 952
    invoke-interface {v1}, LO0/f;->g()J

    .line 953
    .line 954
    .line 955
    move-result-wide v20

    .line 956
    goto :goto_23

    .line 957
    :cond_2d
    iget-object v1, v0, LO0/d;->l:LV/E;

    .line 958
    .line 959
    invoke-static {v1}, LO0/d;->b(LV/E;)J

    .line 960
    .line 961
    .line 962
    move-result-wide v3

    .line 963
    goto :goto_23

    .line 964
    :goto_24
    new-instance v1, LO0/b;

    .line 965
    .line 966
    iget-wide v10, v5, Lv0/k;->j:J

    .line 967
    .line 968
    move-object v7, v1

    .line 969
    invoke-direct/range {v7 .. v13}, LO0/b;-><init>(JJJ)V

    .line 970
    .line 971
    .line 972
    goto :goto_25

    .line 973
    :cond_2e
    if-eqz v3, :cond_2f

    .line 974
    .line 975
    move-object v1, v3

    .line 976
    goto :goto_25

    .line 977
    :cond_2f
    if-eqz v1, :cond_30

    .line 978
    .line 979
    goto :goto_25

    .line 980
    :cond_30
    const/4 v1, 0x0

    .line 981
    :goto_25
    if-eqz v1, :cond_31

    .line 982
    .line 983
    invoke-interface {v1}, Lv0/z;->b()Z

    .line 984
    .line 985
    .line 986
    move-result v3

    .line 987
    if-nez v3, :cond_2a

    .line 988
    .line 989
    const/4 v3, 0x1

    .line 990
    and-int/lit8 v4, v6, 0x1

    .line 991
    .line 992
    if-eqz v4, :cond_2a

    .line 993
    .line 994
    :cond_31
    const/4 v1, 0x2

    .line 995
    and-int/2addr v1, v6

    .line 996
    if-eqz v1, :cond_32

    .line 997
    .line 998
    move-object/from16 v1, v22

    .line 999
    .line 1000
    const/4 v14, 0x1

    .line 1001
    goto :goto_26

    .line 1002
    :cond_32
    move-object/from16 v1, v22

    .line 1003
    .line 1004
    const/4 v14, 0x0

    .line 1005
    :goto_26
    iget-object v3, v1, LY/q;->a:[B

    .line 1006
    .line 1007
    const/4 v4, 0x0

    .line 1008
    const/4 v7, 0x4

    .line 1009
    invoke-virtual {v5, v3, v4, v7, v4}, Lv0/k;->g([BIIZ)Z

    .line 1010
    .line 1011
    .line 1012
    invoke-virtual {v1, v4}, LY/q;->G(I)V

    .line 1013
    .line 1014
    .line 1015
    invoke-virtual {v1}, LY/q;->h()I

    .line 1016
    .line 1017
    .line 1018
    move-result v3

    .line 1019
    invoke-virtual {v2, v3}, Lv0/x;->a(I)Z

    .line 1020
    .line 1021
    .line 1022
    new-instance v3, LO0/a;

    .line 1023
    .line 1024
    iget-wide v10, v5, Lv0/k;->j:J

    .line 1025
    .line 1026
    iget v12, v2, Lv0/x;->e:I

    .line 1027
    .line 1028
    iget v13, v2, Lv0/x;->b:I

    .line 1029
    .line 1030
    iget-wide v8, v5, Lv0/k;->i:J

    .line 1031
    .line 1032
    move-object v7, v3

    .line 1033
    invoke-direct/range {v7 .. v14}, LO0/a;-><init>(JJIIZ)V

    .line 1034
    .line 1035
    .line 1036
    :goto_27
    iput-object v3, v0, LO0/d;->r:LO0/f;

    .line 1037
    .line 1038
    iget-object v4, v0, LO0/d;->h:Lv0/p;

    .line 1039
    .line 1040
    invoke-interface {v4, v3}, Lv0/p;->v(Lv0/z;)V

    .line 1041
    .line 1042
    .line 1043
    new-instance v3, LV/n;

    .line 1044
    .line 1045
    invoke-direct {v3}, LV/n;-><init>()V

    .line 1046
    .line 1047
    .line 1048
    iget-object v4, v2, Lv0/x;->g:Ljava/io/Serializable;

    .line 1049
    .line 1050
    check-cast v4, Ljava/lang/String;

    .line 1051
    .line 1052
    invoke-static {v4}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    .line 1053
    .line 1054
    .line 1055
    move-result-object v4

    .line 1056
    iput-object v4, v3, LV/n;->m:Ljava/lang/String;

    .line 1057
    .line 1058
    const/16 v4, 0x1000

    .line 1059
    .line 1060
    iput v4, v3, LV/n;->n:I

    .line 1061
    .line 1062
    iget v4, v2, Lv0/x;->d:I

    .line 1063
    .line 1064
    iput v4, v3, LV/n;->B:I

    .line 1065
    .line 1066
    iget v4, v2, Lv0/x;->c:I

    .line 1067
    .line 1068
    iput v4, v3, LV/n;->C:I

    .line 1069
    .line 1070
    move-object/from16 v4, v23

    .line 1071
    .line 1072
    iget v7, v4, Lv0/u;->a:I

    .line 1073
    .line 1074
    iput v7, v3, LV/n;->E:I

    .line 1075
    .line 1076
    iget v4, v4, Lv0/u;->b:I

    .line 1077
    .line 1078
    iput v4, v3, LV/n;->F:I

    .line 1079
    .line 1080
    and-int/lit8 v4, v6, 0x8

    .line 1081
    .line 1082
    if-eqz v4, :cond_33

    .line 1083
    .line 1084
    const/4 v13, 0x0

    .line 1085
    goto :goto_28

    .line 1086
    :cond_33
    iget-object v13, v0, LO0/d;->l:LV/E;

    .line 1087
    .line 1088
    :goto_28
    iput-object v13, v3, LV/n;->k:LV/E;

    .line 1089
    .line 1090
    iget-object v4, v0, LO0/d;->r:LO0/f;

    .line 1091
    .line 1092
    invoke-interface {v4}, LO0/f;->j()I

    .line 1093
    .line 1094
    .line 1095
    move-result v4

    .line 1096
    const v6, -0x7fffffff

    .line 1097
    .line 1098
    .line 1099
    if-eq v4, v6, :cond_34

    .line 1100
    .line 1101
    iget-object v4, v0, LO0/d;->r:LO0/f;

    .line 1102
    .line 1103
    invoke-interface {v4}, LO0/f;->j()I

    .line 1104
    .line 1105
    .line 1106
    move-result v4

    .line 1107
    iput v4, v3, LV/n;->h:I

    .line 1108
    .line 1109
    :cond_34
    iget-object v4, v0, LO0/d;->j:Lv0/F;

    .line 1110
    .line 1111
    new-instance v6, LV/o;

    .line 1112
    .line 1113
    invoke-direct {v6, v3}, LV/o;-><init>(LV/n;)V

    .line 1114
    .line 1115
    .line 1116
    invoke-interface {v4, v6}, Lv0/F;->b(LV/o;)V

    .line 1117
    .line 1118
    .line 1119
    iget-wide v3, v5, Lv0/k;->j:J

    .line 1120
    .line 1121
    iput-wide v3, v0, LO0/d;->o:J

    .line 1122
    .line 1123
    move-object/from16 v5, p1

    .line 1124
    .line 1125
    goto :goto_29

    .line 1126
    :cond_35
    move-object v2, v9

    .line 1127
    move-object v1, v11

    .line 1128
    iget-wide v3, v0, LO0/d;->o:J

    .line 1129
    .line 1130
    const-wide/16 v5, 0x0

    .line 1131
    .line 1132
    cmp-long v7, v3, v5

    .line 1133
    .line 1134
    move-object/from16 v5, p1

    .line 1135
    .line 1136
    if-eqz v7, :cond_36

    .line 1137
    .line 1138
    move-object v6, v5

    .line 1139
    check-cast v6, Lv0/k;

    .line 1140
    .line 1141
    iget-wide v6, v6, Lv0/k;->j:J

    .line 1142
    .line 1143
    cmp-long v8, v6, v3

    .line 1144
    .line 1145
    if-gez v8, :cond_36

    .line 1146
    .line 1147
    sub-long/2addr v3, v6

    .line 1148
    long-to-int v4, v3

    .line 1149
    move-object v3, v5

    .line 1150
    check-cast v3, Lv0/k;

    .line 1151
    .line 1152
    invoke-virtual {v3, v4}, Lv0/k;->b(I)V

    .line 1153
    .line 1154
    .line 1155
    :cond_36
    :goto_29
    iget v3, v0, LO0/d;->q:I

    .line 1156
    .line 1157
    if-nez v3, :cond_3f

    .line 1158
    .line 1159
    move-object v3, v5

    .line 1160
    check-cast v3, Lv0/k;

    .line 1161
    .line 1162
    const/4 v4, 0x0

    .line 1163
    iput v4, v3, Lv0/k;->l:I

    .line 1164
    .line 1165
    move-object v3, v5

    .line 1166
    check-cast v3, Lv0/k;

    .line 1167
    .line 1168
    invoke-virtual {v0, v3}, LO0/d;->g(Lv0/k;)Z

    .line 1169
    .line 1170
    .line 1171
    move-result v6

    .line 1172
    if-eqz v6, :cond_37

    .line 1173
    .line 1174
    :goto_2a
    const/4 v10, -0x1

    .line 1175
    goto/16 :goto_31

    .line 1176
    .line 1177
    :cond_37
    invoke-virtual {v1, v4}, LY/q;->G(I)V

    .line 1178
    .line 1179
    .line 1180
    invoke-virtual {v1}, LY/q;->h()I

    .line 1181
    .line 1182
    .line 1183
    move-result v1

    .line 1184
    iget v4, v0, LO0/d;->k:I

    .line 1185
    .line 1186
    int-to-long v6, v4

    .line 1187
    const v4, -0x1f400

    .line 1188
    .line 1189
    .line 1190
    and-int/2addr v4, v1

    .line 1191
    int-to-long v8, v4

    .line 1192
    const-wide/32 v10, -0x1f400

    .line 1193
    .line 1194
    .line 1195
    and-long/2addr v6, v10

    .line 1196
    cmp-long v4, v8, v6

    .line 1197
    .line 1198
    if-nez v4, :cond_38

    .line 1199
    .line 1200
    invoke-static {v1}, Lv0/b;->h(I)I

    .line 1201
    .line 1202
    .line 1203
    move-result v4

    .line 1204
    const/4 v6, -0x1

    .line 1205
    if-ne v4, v6, :cond_39

    .line 1206
    .line 1207
    :cond_38
    const/4 v1, 0x0

    .line 1208
    const/4 v4, 0x1

    .line 1209
    goto/16 :goto_2e

    .line 1210
    .line 1211
    :cond_39
    invoke-virtual {v2, v1}, Lv0/x;->a(I)Z

    .line 1212
    .line 1213
    .line 1214
    iget-wide v6, v0, LO0/d;->m:J

    .line 1215
    .line 1216
    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    .line 1217
    .line 1218
    .line 1219
    .line 1220
    .line 1221
    cmp-long v1, v6, v8

    .line 1222
    .line 1223
    if-nez v1, :cond_3a

    .line 1224
    .line 1225
    iget-object v1, v0, LO0/d;->r:LO0/f;

    .line 1226
    .line 1227
    iget-wide v6, v3, Lv0/k;->j:J

    .line 1228
    .line 1229
    invoke-interface {v1, v6, v7}, LO0/f;->f(J)J

    .line 1230
    .line 1231
    .line 1232
    move-result-wide v6

    .line 1233
    iput-wide v6, v0, LO0/d;->m:J

    .line 1234
    .line 1235
    iget-wide v6, v0, LO0/d;->b:J

    .line 1236
    .line 1237
    cmp-long v1, v6, v8

    .line 1238
    .line 1239
    if-eqz v1, :cond_3a

    .line 1240
    .line 1241
    iget-object v1, v0, LO0/d;->r:LO0/f;

    .line 1242
    .line 1243
    const-wide/16 v8, 0x0

    .line 1244
    .line 1245
    invoke-interface {v1, v8, v9}, LO0/f;->f(J)J

    .line 1246
    .line 1247
    .line 1248
    move-result-wide v8

    .line 1249
    iget-wide v10, v0, LO0/d;->m:J

    .line 1250
    .line 1251
    sub-long/2addr v6, v8

    .line 1252
    add-long/2addr v6, v10

    .line 1253
    iput-wide v6, v0, LO0/d;->m:J

    .line 1254
    .line 1255
    :cond_3a
    iget v1, v2, Lv0/x;->b:I

    .line 1256
    .line 1257
    iput v1, v0, LO0/d;->q:I

    .line 1258
    .line 1259
    iget-wide v3, v3, Lv0/k;->j:J

    .line 1260
    .line 1261
    int-to-long v6, v1

    .line 1262
    add-long/2addr v3, v6

    .line 1263
    iput-wide v3, v0, LO0/d;->p:J

    .line 1264
    .line 1265
    iget-object v1, v0, LO0/d;->r:LO0/f;

    .line 1266
    .line 1267
    instance-of v6, v1, LO0/b;

    .line 1268
    .line 1269
    if-eqz v6, :cond_3f

    .line 1270
    .line 1271
    check-cast v1, LO0/b;

    .line 1272
    .line 1273
    iget-wide v6, v0, LO0/d;->n:J

    .line 1274
    .line 1275
    iget v8, v2, Lv0/x;->f:I

    .line 1276
    .line 1277
    int-to-long v8, v8

    .line 1278
    add-long/2addr v6, v8

    .line 1279
    iget-wide v8, v0, LO0/d;->m:J

    .line 1280
    .line 1281
    const-wide/32 v10, 0xf4240

    .line 1282
    .line 1283
    .line 1284
    mul-long v6, v6, v10

    .line 1285
    .line 1286
    iget v10, v2, Lv0/x;->c:I

    .line 1287
    .line 1288
    int-to-long v10, v10

    .line 1289
    div-long/2addr v6, v10

    .line 1290
    add-long/2addr v6, v8

    .line 1291
    iget-object v8, v1, LO0/b;->c:Lv0/w;

    .line 1292
    .line 1293
    iget-object v8, v8, Lv0/w;->b:LB/l;

    .line 1294
    .line 1295
    iget v9, v8, LB/l;->g:I

    .line 1296
    .line 1297
    const-wide/32 v10, 0x186a0

    .line 1298
    .line 1299
    .line 1300
    iget-object v1, v1, LO0/b;->c:Lv0/w;

    .line 1301
    .line 1302
    if-nez v9, :cond_3b

    .line 1303
    .line 1304
    goto :goto_2b

    .line 1305
    :cond_3b
    const/4 v12, 0x1

    .line 1306
    sub-int/2addr v9, v12

    .line 1307
    invoke-virtual {v8, v9}, LB/l;->j(I)J

    .line 1308
    .line 1309
    .line 1310
    move-result-wide v8

    .line 1311
    sub-long v8, v6, v8

    .line 1312
    .line 1313
    cmp-long v12, v8, v10

    .line 1314
    .line 1315
    if-gez v12, :cond_3c

    .line 1316
    .line 1317
    goto :goto_2c

    .line 1318
    :cond_3c
    :goto_2b
    invoke-virtual {v1, v6, v7, v3, v4}, Lv0/w;->a(JJ)V

    .line 1319
    .line 1320
    .line 1321
    :goto_2c
    iget-boolean v3, v0, LO0/d;->t:Z

    .line 1322
    .line 1323
    if-eqz v3, :cond_3f

    .line 1324
    .line 1325
    iget-wide v3, v0, LO0/d;->u:J

    .line 1326
    .line 1327
    iget-object v1, v1, Lv0/w;->b:LB/l;

    .line 1328
    .line 1329
    iget v6, v1, LB/l;->g:I

    .line 1330
    .line 1331
    if-nez v6, :cond_3e

    .line 1332
    .line 1333
    :cond_3d
    const/4 v1, 0x0

    .line 1334
    goto :goto_2d

    .line 1335
    :cond_3e
    const/4 v7, 0x1

    .line 1336
    sub-int/2addr v6, v7

    .line 1337
    invoke-virtual {v1, v6}, LB/l;->j(I)J

    .line 1338
    .line 1339
    .line 1340
    move-result-wide v6

    .line 1341
    sub-long/2addr v3, v6

    .line 1342
    cmp-long v1, v3, v10

    .line 1343
    .line 1344
    if-gez v1, :cond_3d

    .line 1345
    .line 1346
    const/4 v1, 0x0

    .line 1347
    iput-boolean v1, v0, LO0/d;->t:Z

    .line 1348
    .line 1349
    iget-object v3, v0, LO0/d;->i:Lv0/F;

    .line 1350
    .line 1351
    iput-object v3, v0, LO0/d;->j:Lv0/F;

    .line 1352
    .line 1353
    :cond_3f
    :goto_2d
    const/4 v4, 0x1

    .line 1354
    goto :goto_30

    .line 1355
    :goto_2e
    invoke-virtual {v3, v4}, Lv0/k;->b(I)V

    .line 1356
    .line 1357
    .line 1358
    iput v1, v0, LO0/d;->k:I

    .line 1359
    .line 1360
    :goto_2f
    const/4 v10, 0x0

    .line 1361
    goto :goto_31

    .line 1362
    :goto_30
    iget-object v1, v0, LO0/d;->j:Lv0/F;

    .line 1363
    .line 1364
    iget v3, v0, LO0/d;->q:I

    .line 1365
    .line 1366
    invoke-interface {v1, v5, v3, v4}, Lv0/F;->c(LV/g;IZ)I

    .line 1367
    .line 1368
    .line 1369
    move-result v1

    .line 1370
    const/4 v3, -0x1

    .line 1371
    if-ne v1, v3, :cond_40

    .line 1372
    .line 1373
    goto/16 :goto_2a

    .line 1374
    .line 1375
    :cond_40
    iget v3, v0, LO0/d;->q:I

    .line 1376
    .line 1377
    sub-int/2addr v3, v1

    .line 1378
    iput v3, v0, LO0/d;->q:I

    .line 1379
    .line 1380
    if-lez v3, :cond_41

    .line 1381
    .line 1382
    goto :goto_2f

    .line 1383
    :cond_41
    iget-object v4, v0, LO0/d;->j:Lv0/F;

    .line 1384
    .line 1385
    iget-wide v5, v0, LO0/d;->n:J

    .line 1386
    .line 1387
    iget-wide v7, v0, LO0/d;->m:J

    .line 1388
    .line 1389
    const-wide/32 v9, 0xf4240

    .line 1390
    .line 1391
    .line 1392
    mul-long v5, v5, v9

    .line 1393
    .line 1394
    iget v1, v2, Lv0/x;->c:I

    .line 1395
    .line 1396
    int-to-long v9, v1

    .line 1397
    div-long/2addr v5, v9

    .line 1398
    add-long/2addr v5, v7

    .line 1399
    iget v8, v2, Lv0/x;->b:I

    .line 1400
    .line 1401
    const/4 v9, 0x0

    .line 1402
    const/4 v10, 0x0

    .line 1403
    const/4 v7, 0x1

    .line 1404
    invoke-interface/range {v4 .. v10}, Lv0/F;->e(JIIILv0/E;)V

    .line 1405
    .line 1406
    .line 1407
    iget-wide v3, v0, LO0/d;->n:J

    .line 1408
    .line 1409
    iget v1, v2, Lv0/x;->f:I

    .line 1410
    .line 1411
    int-to-long v5, v1

    .line 1412
    add-long/2addr v3, v5

    .line 1413
    iput-wide v3, v0, LO0/d;->n:J

    .line 1414
    .line 1415
    const/4 v1, 0x0

    .line 1416
    iput v1, v0, LO0/d;->q:I

    .line 1417
    .line 1418
    goto :goto_2f

    .line 1419
    :goto_31
    move v13, v10

    .line 1420
    const/4 v1, -0x1

    .line 1421
    :goto_32
    if-ne v13, v1, :cond_42

    .line 1422
    .line 1423
    iget-object v1, v0, LO0/d;->r:LO0/f;

    .line 1424
    .line 1425
    instance-of v3, v1, LO0/b;

    .line 1426
    .line 1427
    if-eqz v3, :cond_42

    .line 1428
    .line 1429
    iget-wide v3, v0, LO0/d;->n:J

    .line 1430
    .line 1431
    iget-wide v5, v0, LO0/d;->m:J

    .line 1432
    .line 1433
    const-wide/32 v7, 0xf4240

    .line 1434
    .line 1435
    .line 1436
    mul-long v3, v3, v7

    .line 1437
    .line 1438
    iget v2, v2, Lv0/x;->c:I

    .line 1439
    .line 1440
    int-to-long v7, v2

    .line 1441
    div-long/2addr v3, v7

    .line 1442
    add-long/2addr v3, v5

    .line 1443
    invoke-interface {v1}, Lv0/z;->k()J

    .line 1444
    .line 1445
    .line 1446
    move-result-wide v1

    .line 1447
    cmp-long v5, v1, v3

    .line 1448
    .line 1449
    if-eqz v5, :cond_42

    .line 1450
    .line 1451
    iget-object v1, v0, LO0/d;->r:LO0/f;

    .line 1452
    .line 1453
    move-object v2, v1

    .line 1454
    check-cast v2, LO0/b;

    .line 1455
    .line 1456
    iget-object v2, v2, LO0/b;->c:Lv0/w;

    .line 1457
    .line 1458
    iput-wide v3, v2, Lv0/w;->c:J

    .line 1459
    .line 1460
    iget-object v2, v0, LO0/d;->h:Lv0/p;

    .line 1461
    .line 1462
    invoke-interface {v2, v1}, Lv0/p;->v(Lv0/z;)V

    .line 1463
    .line 1464
    .line 1465
    :cond_42
    return v13
.end method

.method public final d(Lv0/p;)V
    .locals 2

    .line 1
    iput-object p1, p0, LO0/d;->h:Lv0/p;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    const/4 v1, 0x1

    .line 5
    invoke-interface {p1, v0, v1}, Lv0/p;->s(II)Lv0/F;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    iput-object p1, p0, LO0/d;->i:Lv0/F;

    .line 10
    .line 11
    iput-object p1, p0, LO0/d;->j:Lv0/F;

    .line 12
    .line 13
    iget-object p1, p0, LO0/d;->h:Lv0/p;

    .line 14
    .line 15
    invoke-interface {p1}, Lv0/p;->o()V

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method public final e()Lv0/n;
    .locals 0

    .line 1
    return-object p0
.end method

.method public final f()V
    .locals 10

    .line 1
    iget-object v0, p0, LO0/d;->r:LO0/f;

    .line 2
    .line 3
    instance-of v1, v0, LO0/a;

    .line 4
    .line 5
    if-eqz v1, :cond_0

    .line 6
    .line 7
    check-cast v0, Lv0/j;

    .line 8
    .line 9
    invoke-virtual {v0}, Lv0/j;->b()Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    iget-wide v0, p0, LO0/d;->p:J

    .line 16
    .line 17
    const-wide/16 v2, -0x1

    .line 18
    .line 19
    cmp-long v4, v0, v2

    .line 20
    .line 21
    if-eqz v4, :cond_0

    .line 22
    .line 23
    iget-object v2, p0, LO0/d;->r:LO0/f;

    .line 24
    .line 25
    invoke-interface {v2}, LO0/f;->g()J

    .line 26
    .line 27
    .line 28
    move-result-wide v2

    .line 29
    cmp-long v4, v0, v2

    .line 30
    .line 31
    if-eqz v4, :cond_0

    .line 32
    .line 33
    iget-object v0, p0, LO0/d;->r:LO0/f;

    .line 34
    .line 35
    check-cast v0, LO0/a;

    .line 36
    .line 37
    iget-wide v2, p0, LO0/d;->p:J

    .line 38
    .line 39
    new-instance v9, LO0/a;

    .line 40
    .line 41
    iget v7, v0, LO0/a;->j:I

    .line 42
    .line 43
    iget v6, v0, LO0/a;->i:I

    .line 44
    .line 45
    iget-boolean v8, v0, LO0/a;->k:Z

    .line 46
    .line 47
    iget-wide v4, v0, LO0/a;->h:J

    .line 48
    .line 49
    move-object v1, v9

    .line 50
    invoke-direct/range {v1 .. v8}, LO0/a;-><init>(JJIIZ)V

    .line 51
    .line 52
    .line 53
    iput-object v9, p0, LO0/d;->r:LO0/f;

    .line 54
    .line 55
    iget-object v0, p0, LO0/d;->h:Lv0/p;

    .line 56
    .line 57
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 58
    .line 59
    .line 60
    iget-object v1, p0, LO0/d;->r:LO0/f;

    .line 61
    .line 62
    invoke-interface {v0, v1}, Lv0/p;->v(Lv0/z;)V

    .line 63
    .line 64
    .line 65
    :cond_0
    return-void
.end method

.method public final g(Lv0/k;)Z
    .locals 8

    .line 1
    iget-object v0, p0, LO0/d;->r:LO0/f;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    invoke-interface {v0}, LO0/f;->g()J

    .line 7
    .line 8
    .line 9
    move-result-wide v2

    .line 10
    const-wide/16 v4, -0x1

    .line 11
    .line 12
    cmp-long v0, v2, v4

    .line 13
    .line 14
    if-eqz v0, :cond_0

    .line 15
    .line 16
    invoke-virtual {p1}, Lv0/k;->h()J

    .line 17
    .line 18
    .line 19
    move-result-wide v4

    .line 20
    const-wide/16 v6, 0x4

    .line 21
    .line 22
    sub-long/2addr v2, v6

    .line 23
    cmp-long v0, v4, v2

    .line 24
    .line 25
    if-lez v0, :cond_0

    .line 26
    .line 27
    return v1

    .line 28
    :cond_0
    :try_start_0
    iget-object v0, p0, LO0/d;->c:LY/q;

    .line 29
    .line 30
    iget-object v0, v0, LY/q;->a:[B

    .line 31
    .line 32
    const/4 v2, 0x0

    .line 33
    const/4 v3, 0x4

    .line 34
    invoke-virtual {p1, v0, v2, v3, v1}, Lv0/k;->g([BIIZ)Z

    .line 35
    .line 36
    .line 37
    move-result p1
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    .line 38
    xor-int/2addr p1, v1

    .line 39
    return p1

    .line 40
    :catch_0
    return v1
.end method

.method public final h(Lv0/k;Z)Z
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    if-eqz p2, :cond_0

    .line 6
    .line 7
    const v2, 0x8000

    .line 8
    .line 9
    .line 10
    goto :goto_0

    .line 11
    :cond_0
    const/high16 v2, 0x20000

    .line 12
    .line 13
    :goto_0
    const/4 v3, 0x0

    .line 14
    iput v3, v1, Lv0/k;->l:I

    .line 15
    .line 16
    iget-wide v4, v1, Lv0/k;->j:J

    .line 17
    .line 18
    const-wide/16 v6, 0x0

    .line 19
    .line 20
    cmp-long v8, v4, v6

    .line 21
    .line 22
    if-nez v8, :cond_4

    .line 23
    .line 24
    iget v4, v0, LO0/d;->a:I

    .line 25
    .line 26
    and-int/lit8 v4, v4, 0x8

    .line 27
    .line 28
    if-nez v4, :cond_1

    .line 29
    .line 30
    const/4 v4, 0x0

    .line 31
    goto :goto_1

    .line 32
    :cond_1
    sget-object v4, LO0/d;->v:LE/j;

    .line 33
    .line 34
    :goto_1
    iget-object v5, v0, LO0/d;->f:La1/a;

    .line 35
    .line 36
    invoke-virtual {v5, v1, v4}, La1/a;->a(Lv0/k;LE/j;)LV/E;

    .line 37
    .line 38
    .line 39
    move-result-object v4

    .line 40
    iput-object v4, v0, LO0/d;->l:LV/E;

    .line 41
    .line 42
    if-eqz v4, :cond_2

    .line 43
    .line 44
    iget-object v5, v0, LO0/d;->e:Lv0/u;

    .line 45
    .line 46
    invoke-virtual {v5, v4}, Lv0/u;->b(LV/E;)V

    .line 47
    .line 48
    .line 49
    :cond_2
    invoke-virtual/range {p1 .. p1}, Lv0/k;->h()J

    .line 50
    .line 51
    .line 52
    move-result-wide v4

    .line 53
    long-to-int v5, v4

    .line 54
    if-nez p2, :cond_3

    .line 55
    .line 56
    invoke-virtual {v1, v5}, Lv0/k;->b(I)V

    .line 57
    .line 58
    .line 59
    :cond_3
    const/4 v4, 0x0

    .line 60
    :goto_2
    const/4 v6, 0x0

    .line 61
    const/4 v7, 0x0

    .line 62
    goto :goto_3

    .line 63
    :cond_4
    const/4 v4, 0x0

    .line 64
    const/4 v5, 0x0

    .line 65
    goto :goto_2

    .line 66
    :goto_3
    invoke-virtual/range {p0 .. p1}, LO0/d;->g(Lv0/k;)Z

    .line 67
    .line 68
    .line 69
    move-result v8

    .line 70
    const/4 v9, 0x1

    .line 71
    if-eqz v8, :cond_6

    .line 72
    .line 73
    if-lez v6, :cond_5

    .line 74
    .line 75
    goto :goto_5

    .line 76
    :cond_5
    invoke-virtual/range {p0 .. p0}, LO0/d;->f()V

    .line 77
    .line 78
    .line 79
    new-instance v1, Ljava/io/EOFException;

    .line 80
    .line 81
    invoke-direct {v1}, Ljava/io/EOFException;-><init>()V

    .line 82
    .line 83
    .line 84
    throw v1

    .line 85
    :cond_6
    iget-object v8, v0, LO0/d;->c:LY/q;

    .line 86
    .line 87
    invoke-virtual {v8, v3}, LY/q;->G(I)V

    .line 88
    .line 89
    .line 90
    invoke-virtual {v8}, LY/q;->h()I

    .line 91
    .line 92
    .line 93
    move-result v8

    .line 94
    if-eqz v4, :cond_7

    .line 95
    .line 96
    int-to-long v10, v4

    .line 97
    const v12, -0x1f400

    .line 98
    .line 99
    .line 100
    and-int/2addr v12, v8

    .line 101
    int-to-long v12, v12

    .line 102
    const-wide/32 v14, -0x1f400

    .line 103
    .line 104
    .line 105
    and-long/2addr v10, v14

    .line 106
    cmp-long v14, v12, v10

    .line 107
    .line 108
    if-nez v14, :cond_8

    .line 109
    .line 110
    :cond_7
    invoke-static {v8}, Lv0/b;->h(I)I

    .line 111
    .line 112
    .line 113
    move-result v10

    .line 114
    const/4 v11, -0x1

    .line 115
    if-ne v10, v11, :cond_c

    .line 116
    .line 117
    :cond_8
    add-int/lit8 v4, v7, 0x1

    .line 118
    .line 119
    if-ne v7, v2, :cond_a

    .line 120
    .line 121
    if-eqz p2, :cond_9

    .line 122
    .line 123
    return v3

    .line 124
    :cond_9
    invoke-virtual/range {p0 .. p0}, LO0/d;->f()V

    .line 125
    .line 126
    .line 127
    new-instance v1, Ljava/io/EOFException;

    .line 128
    .line 129
    invoke-direct {v1}, Ljava/io/EOFException;-><init>()V

    .line 130
    .line 131
    .line 132
    throw v1

    .line 133
    :cond_a
    if-eqz p2, :cond_b

    .line 134
    .line 135
    iput v3, v1, Lv0/k;->l:I

    .line 136
    .line 137
    add-int v6, v5, v4

    .line 138
    .line 139
    invoke-virtual {v1, v6, v3}, Lv0/k;->o(IZ)Z

    .line 140
    .line 141
    .line 142
    goto :goto_4

    .line 143
    :cond_b
    invoke-virtual {v1, v9}, Lv0/k;->b(I)V

    .line 144
    .line 145
    .line 146
    :goto_4
    move v7, v4

    .line 147
    const/4 v4, 0x0

    .line 148
    const/4 v6, 0x0

    .line 149
    goto :goto_3

    .line 150
    :cond_c
    add-int/lit8 v6, v6, 0x1

    .line 151
    .line 152
    if-ne v6, v9, :cond_d

    .line 153
    .line 154
    iget-object v4, v0, LO0/d;->d:Lv0/x;

    .line 155
    .line 156
    invoke-virtual {v4, v8}, Lv0/x;->a(I)Z

    .line 157
    .line 158
    .line 159
    move v4, v8

    .line 160
    goto :goto_7

    .line 161
    :cond_d
    const/4 v8, 0x4

    .line 162
    if-ne v6, v8, :cond_f

    .line 163
    .line 164
    :goto_5
    if-eqz p2, :cond_e

    .line 165
    .line 166
    add-int/2addr v5, v7

    .line 167
    invoke-virtual {v1, v5}, Lv0/k;->b(I)V

    .line 168
    .line 169
    .line 170
    goto :goto_6

    .line 171
    :cond_e
    iput v3, v1, Lv0/k;->l:I

    .line 172
    .line 173
    :goto_6
    iput v4, v0, LO0/d;->k:I

    .line 174
    .line 175
    return v9

    .line 176
    :cond_f
    :goto_7
    add-int/lit8 v10, v10, -0x4

    .line 177
    .line 178
    invoke-virtual {v1, v10, v3}, Lv0/k;->o(IZ)Z

    .line 179
    .line 180
    .line 181
    goto :goto_3
.end method

.method public final i(JJ)V
    .locals 2

    .line 1
    const/4 p1, 0x0

    .line 2
    iput p1, p0, LO0/d;->k:I

    .line 3
    .line 4
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 5
    .line 6
    .line 7
    .line 8
    .line 9
    iput-wide v0, p0, LO0/d;->m:J

    .line 10
    .line 11
    const-wide/16 v0, 0x0

    .line 12
    .line 13
    iput-wide v0, p0, LO0/d;->n:J

    .line 14
    .line 15
    iput p1, p0, LO0/d;->q:I

    .line 16
    .line 17
    iput-wide p3, p0, LO0/d;->u:J

    .line 18
    .line 19
    iget-object p1, p0, LO0/d;->r:LO0/f;

    .line 20
    .line 21
    instance-of p2, p1, LO0/b;

    .line 22
    .line 23
    if-eqz p2, :cond_2

    .line 24
    .line 25
    check-cast p1, LO0/b;

    .line 26
    .line 27
    iget-object p1, p1, LO0/b;->c:Lv0/w;

    .line 28
    .line 29
    iget-object p1, p1, Lv0/w;->b:LB/l;

    .line 30
    .line 31
    iget p2, p1, LB/l;->g:I

    .line 32
    .line 33
    const/4 v0, 0x1

    .line 34
    if-nez p2, :cond_0

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_0
    sub-int/2addr p2, v0

    .line 38
    invoke-virtual {p1, p2}, LB/l;->j(I)J

    .line 39
    .line 40
    .line 41
    move-result-wide p1

    .line 42
    sub-long/2addr p3, p1

    .line 43
    const-wide/32 p1, 0x186a0

    .line 44
    .line 45
    .line 46
    cmp-long v1, p3, p1

    .line 47
    .line 48
    if-gez v1, :cond_1

    .line 49
    .line 50
    goto :goto_1

    .line 51
    :cond_1
    :goto_0
    iput-boolean v0, p0, LO0/d;->t:Z

    .line 52
    .line 53
    iget-object p1, p0, LO0/d;->g:Lv0/m;

    .line 54
    .line 55
    iput-object p1, p0, LO0/d;->j:Lv0/F;

    .line 56
    .line 57
    :cond_2
    :goto_1
    return-void
.end method

.method public final l(Lv0/o;)Z
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    check-cast p1, Lv0/k;

    .line 3
    .line 4
    invoke-virtual {p0, p1, v0}, LO0/d;->h(Lv0/k;Z)Z

    .line 5
    .line 6
    .line 7
    move-result p1

    .line 8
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
