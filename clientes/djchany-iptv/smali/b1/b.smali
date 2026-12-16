.class public final Lb1/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lb1/h;


# instance fields
.field public final synthetic a:I

.field public final b:LT0/f;

.field public final c:LY/q;

.field public final d:Ljava/lang/String;

.field public final e:I

.field public f:Ljava/lang/String;

.field public g:Lv0/F;

.field public h:I

.field public i:I

.field public j:Z

.field public k:J

.field public l:LV/o;

.field public m:I

.field public n:J


# direct methods
.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x0

    iput v0, p0, Lb1/b;->a:I

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 1
    invoke-direct {p0, v1, v2, v0}, Lb1/b;-><init>(IILjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(IILjava/lang/String;)V
    .locals 2

    iput p2, p0, Lb1/b;->a:I

    packed-switch p2, :pswitch_data_0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    new-instance p2, LT0/f;

    const/16 v0, 0x80

    new-array v1, v0, [B

    .line 4
    invoke-direct {p2, v1, v0}, LT0/f;-><init>([BI)V

    .line 5
    iput-object p2, p0, Lb1/b;->b:LT0/f;

    .line 6
    new-instance v0, LY/q;

    iget-object p2, p2, LT0/f;->b:[B

    invoke-direct {v0, p2}, LY/q;-><init>([B)V

    iput-object v0, p0, Lb1/b;->c:LY/q;

    const/4 p2, 0x0

    .line 7
    iput p2, p0, Lb1/b;->h:I

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 8
    iput-wide v0, p0, Lb1/b;->n:J

    .line 9
    iput-object p3, p0, Lb1/b;->d:Ljava/lang/String;

    .line 10
    iput p1, p0, Lb1/b;->e:I

    return-void

    .line 11
    :pswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    new-instance p2, LT0/f;

    const/16 v0, 0x10

    new-array v1, v0, [B

    .line 13
    invoke-direct {p2, v1, v0}, LT0/f;-><init>([BI)V

    .line 14
    iput-object p2, p0, Lb1/b;->b:LT0/f;

    .line 15
    new-instance v0, LY/q;

    iget-object p2, p2, LT0/f;->b:[B

    invoke-direct {v0, p2}, LY/q;-><init>([B)V

    iput-object v0, p0, Lb1/b;->c:LY/q;

    const/4 p2, 0x0

    .line 16
    iput p2, p0, Lb1/b;->h:I

    .line 17
    iput p2, p0, Lb1/b;->i:I

    .line 18
    iput-boolean p2, p0, Lb1/b;->j:Z

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 19
    iput-wide v0, p0, Lb1/b;->n:J

    .line 20
    iput-object p3, p0, Lb1/b;->d:Ljava/lang/String;

    .line 21
    iput p1, p0, Lb1/b;->e:I

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method private final b(Z)V
    .locals 0

    .line 1
    return-void
.end method

.method private final g(Z)V
    .locals 0

    .line 1
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    .line 1
    iget v0, p0, Lb1/b;->a:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    const/4 v0, 0x0

    .line 7
    iput v0, p0, Lb1/b;->h:I

    .line 8
    .line 9
    iput v0, p0, Lb1/b;->i:I

    .line 10
    .line 11
    iput-boolean v0, p0, Lb1/b;->j:Z

    .line 12
    .line 13
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 14
    .line 15
    .line 16
    .line 17
    .line 18
    iput-wide v0, p0, Lb1/b;->n:J

    .line 19
    .line 20
    return-void

    .line 21
    :pswitch_0
    const/4 v0, 0x0

    .line 22
    iput v0, p0, Lb1/b;->h:I

    .line 23
    .line 24
    iput v0, p0, Lb1/b;->i:I

    .line 25
    .line 26
    iput-boolean v0, p0, Lb1/b;->j:Z

    .line 27
    .line 28
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    iput-wide v0, p0, Lb1/b;->n:J

    .line 34
    .line 35
    return-void

    .line 36
    nop

    .line 37
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final c(LY/q;)V
    .locals 22

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget v2, v0, Lb1/b;->a:I

    .line 6
    .line 7
    packed-switch v2, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    iget-object v2, v0, Lb1/b;->g:Lv0/F;

    .line 11
    .line 12
    invoke-static {v2}, LY/l;->j(Ljava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    :cond_0
    :goto_0
    invoke-virtual/range {p1 .. p1}, LY/q;->a()I

    .line 16
    .line 17
    .line 18
    move-result v2

    .line 19
    if-lez v2, :cond_d

    .line 20
    .line 21
    iget v2, v0, Lb1/b;->h:I

    .line 22
    .line 23
    iget-object v3, v0, Lb1/b;->c:LY/q;

    .line 24
    .line 25
    const/4 v4, 0x2

    .line 26
    const/4 v5, 0x1

    .line 27
    const/4 v6, 0x0

    .line 28
    if-eqz v2, :cond_6

    .line 29
    .line 30
    if-eq v2, v5, :cond_3

    .line 31
    .line 32
    if-eq v2, v4, :cond_1

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_1
    invoke-virtual/range {p1 .. p1}, LY/q;->a()I

    .line 36
    .line 37
    .line 38
    move-result v2

    .line 39
    iget v3, v0, Lb1/b;->m:I

    .line 40
    .line 41
    iget v4, v0, Lb1/b;->i:I

    .line 42
    .line 43
    sub-int/2addr v3, v4

    .line 44
    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    .line 45
    .line 46
    .line 47
    move-result v2

    .line 48
    iget-object v3, v0, Lb1/b;->g:Lv0/F;

    .line 49
    .line 50
    invoke-interface {v3, v2, v1}, Lv0/F;->a(ILY/q;)V

    .line 51
    .line 52
    .line 53
    iget v3, v0, Lb1/b;->i:I

    .line 54
    .line 55
    add-int/2addr v3, v2

    .line 56
    iput v3, v0, Lb1/b;->i:I

    .line 57
    .line 58
    iget v2, v0, Lb1/b;->m:I

    .line 59
    .line 60
    if-ne v3, v2, :cond_0

    .line 61
    .line 62
    iget-wide v2, v0, Lb1/b;->n:J

    .line 63
    .line 64
    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    .line 65
    .line 66
    .line 67
    .line 68
    .line 69
    cmp-long v4, v2, v7

    .line 70
    .line 71
    if-eqz v4, :cond_2

    .line 72
    .line 73
    goto :goto_1

    .line 74
    :cond_2
    const/4 v5, 0x0

    .line 75
    :goto_1
    invoke-static {v5}, LY/l;->i(Z)V

    .line 76
    .line 77
    .line 78
    iget-object v7, v0, Lb1/b;->g:Lv0/F;

    .line 79
    .line 80
    iget-wide v8, v0, Lb1/b;->n:J

    .line 81
    .line 82
    iget v11, v0, Lb1/b;->m:I

    .line 83
    .line 84
    const/4 v13, 0x0

    .line 85
    const/4 v10, 0x1

    .line 86
    const/4 v12, 0x0

    .line 87
    invoke-interface/range {v7 .. v13}, Lv0/F;->e(JIIILv0/E;)V

    .line 88
    .line 89
    .line 90
    iget-wide v2, v0, Lb1/b;->n:J

    .line 91
    .line 92
    iget-wide v4, v0, Lb1/b;->k:J

    .line 93
    .line 94
    add-long/2addr v2, v4

    .line 95
    iput-wide v2, v0, Lb1/b;->n:J

    .line 96
    .line 97
    iput v6, v0, Lb1/b;->h:I

    .line 98
    .line 99
    goto :goto_0

    .line 100
    :cond_3
    iget-object v2, v3, LY/q;->a:[B

    .line 101
    .line 102
    invoke-virtual/range {p1 .. p1}, LY/q;->a()I

    .line 103
    .line 104
    .line 105
    move-result v5

    .line 106
    iget v7, v0, Lb1/b;->i:I

    .line 107
    .line 108
    const/16 v8, 0x10

    .line 109
    .line 110
    rsub-int/lit8 v7, v7, 0x10

    .line 111
    .line 112
    invoke-static {v5, v7}, Ljava/lang/Math;->min(II)I

    .line 113
    .line 114
    .line 115
    move-result v5

    .line 116
    iget v7, v0, Lb1/b;->i:I

    .line 117
    .line 118
    invoke-virtual {v1, v2, v7, v5}, LY/q;->f([BII)V

    .line 119
    .line 120
    .line 121
    iget v2, v0, Lb1/b;->i:I

    .line 122
    .line 123
    add-int/2addr v2, v5

    .line 124
    iput v2, v0, Lb1/b;->i:I

    .line 125
    .line 126
    if-ne v2, v8, :cond_0

    .line 127
    .line 128
    iget-object v2, v0, Lb1/b;->b:LT0/f;

    .line 129
    .line 130
    invoke-virtual {v2, v6}, LT0/f;->r(I)V

    .line 131
    .line 132
    .line 133
    invoke-static {v2}, Lv0/b;->m(LT0/f;)Lt0/e;

    .line 134
    .line 135
    .line 136
    move-result-object v2

    .line 137
    iget-object v5, v0, Lb1/b;->l:LV/o;

    .line 138
    .line 139
    const-string v7, "audio/ac4"

    .line 140
    .line 141
    iget v9, v2, Lt0/e;->a:I

    .line 142
    .line 143
    if-eqz v5, :cond_4

    .line 144
    .line 145
    iget v10, v5, LV/o;->C:I

    .line 146
    .line 147
    if-ne v4, v10, :cond_4

    .line 148
    .line 149
    iget v10, v5, LV/o;->D:I

    .line 150
    .line 151
    if-ne v9, v10, :cond_4

    .line 152
    .line 153
    iget-object v5, v5, LV/o;->n:Ljava/lang/String;

    .line 154
    .line 155
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 156
    .line 157
    .line 158
    move-result v5

    .line 159
    if-nez v5, :cond_5

    .line 160
    .line 161
    :cond_4
    new-instance v5, LV/n;

    .line 162
    .line 163
    invoke-direct {v5}, LV/n;-><init>()V

    .line 164
    .line 165
    .line 166
    iget-object v10, v0, Lb1/b;->f:Ljava/lang/String;

    .line 167
    .line 168
    iput-object v10, v5, LV/n;->a:Ljava/lang/String;

    .line 169
    .line 170
    invoke-static {v7}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    .line 171
    .line 172
    .line 173
    move-result-object v7

    .line 174
    iput-object v7, v5, LV/n;->m:Ljava/lang/String;

    .line 175
    .line 176
    iput v4, v5, LV/n;->B:I

    .line 177
    .line 178
    iput v9, v5, LV/n;->C:I

    .line 179
    .line 180
    iget-object v7, v0, Lb1/b;->d:Ljava/lang/String;

    .line 181
    .line 182
    iput-object v7, v5, LV/n;->d:Ljava/lang/String;

    .line 183
    .line 184
    iget v7, v0, Lb1/b;->e:I

    .line 185
    .line 186
    iput v7, v5, LV/n;->f:I

    .line 187
    .line 188
    new-instance v7, LV/o;

    .line 189
    .line 190
    invoke-direct {v7, v5}, LV/o;-><init>(LV/n;)V

    .line 191
    .line 192
    .line 193
    iput-object v7, v0, Lb1/b;->l:LV/o;

    .line 194
    .line 195
    iget-object v5, v0, Lb1/b;->g:Lv0/F;

    .line 196
    .line 197
    invoke-interface {v5, v7}, Lv0/F;->b(LV/o;)V

    .line 198
    .line 199
    .line 200
    :cond_5
    iget v5, v2, Lt0/e;->b:I

    .line 201
    .line 202
    iput v5, v0, Lb1/b;->m:I

    .line 203
    .line 204
    iget v2, v2, Lt0/e;->c:I

    .line 205
    .line 206
    int-to-long v9, v2

    .line 207
    const-wide/32 v11, 0xf4240

    .line 208
    .line 209
    .line 210
    mul-long v9, v9, v11

    .line 211
    .line 212
    iget-object v2, v0, Lb1/b;->l:LV/o;

    .line 213
    .line 214
    iget v2, v2, LV/o;->D:I

    .line 215
    .line 216
    int-to-long v11, v2

    .line 217
    div-long/2addr v9, v11

    .line 218
    iput-wide v9, v0, Lb1/b;->k:J

    .line 219
    .line 220
    invoke-virtual {v3, v6}, LY/q;->G(I)V

    .line 221
    .line 222
    .line 223
    iget-object v2, v0, Lb1/b;->g:Lv0/F;

    .line 224
    .line 225
    invoke-interface {v2, v8, v3}, Lv0/F;->a(ILY/q;)V

    .line 226
    .line 227
    .line 228
    iput v4, v0, Lb1/b;->h:I

    .line 229
    .line 230
    goto/16 :goto_0

    .line 231
    .line 232
    :cond_6
    :goto_2
    invoke-virtual/range {p1 .. p1}, LY/q;->a()I

    .line 233
    .line 234
    .line 235
    move-result v2

    .line 236
    if-lez v2, :cond_0

    .line 237
    .line 238
    iget-boolean v2, v0, Lb1/b;->j:Z

    .line 239
    .line 240
    const/16 v7, 0xac

    .line 241
    .line 242
    if-nez v2, :cond_8

    .line 243
    .line 244
    invoke-virtual/range {p1 .. p1}, LY/q;->u()I

    .line 245
    .line 246
    .line 247
    move-result v2

    .line 248
    if-ne v2, v7, :cond_7

    .line 249
    .line 250
    const/4 v2, 0x1

    .line 251
    goto :goto_3

    .line 252
    :cond_7
    const/4 v2, 0x0

    .line 253
    :goto_3
    iput-boolean v2, v0, Lb1/b;->j:Z

    .line 254
    .line 255
    goto :goto_2

    .line 256
    :cond_8
    invoke-virtual/range {p1 .. p1}, LY/q;->u()I

    .line 257
    .line 258
    .line 259
    move-result v2

    .line 260
    if-ne v2, v7, :cond_9

    .line 261
    .line 262
    const/4 v7, 0x1

    .line 263
    goto :goto_4

    .line 264
    :cond_9
    const/4 v7, 0x0

    .line 265
    :goto_4
    iput-boolean v7, v0, Lb1/b;->j:Z

    .line 266
    .line 267
    const/16 v7, 0x41

    .line 268
    .line 269
    const/16 v8, 0x40

    .line 270
    .line 271
    if-eq v2, v8, :cond_a

    .line 272
    .line 273
    if-ne v2, v7, :cond_6

    .line 274
    .line 275
    :cond_a
    if-ne v2, v7, :cond_b

    .line 276
    .line 277
    const/4 v2, 0x1

    .line 278
    goto :goto_5

    .line 279
    :cond_b
    const/4 v2, 0x0

    .line 280
    :goto_5
    iput v5, v0, Lb1/b;->h:I

    .line 281
    .line 282
    iget-object v3, v3, LY/q;->a:[B

    .line 283
    .line 284
    const/16 v9, -0x54

    .line 285
    .line 286
    aput-byte v9, v3, v6

    .line 287
    .line 288
    if-eqz v2, :cond_c

    .line 289
    .line 290
    goto :goto_6

    .line 291
    :cond_c
    const/16 v7, 0x40

    .line 292
    .line 293
    :goto_6
    int-to-byte v2, v7

    .line 294
    aput-byte v2, v3, v5

    .line 295
    .line 296
    iput v4, v0, Lb1/b;->i:I

    .line 297
    .line 298
    goto/16 :goto_0

    .line 299
    .line 300
    :cond_d
    return-void

    .line 301
    :pswitch_0
    iget-object v2, v0, Lb1/b;->g:Lv0/F;

    .line 302
    .line 303
    invoke-static {v2}, LY/l;->j(Ljava/lang/Object;)V

    .line 304
    .line 305
    .line 306
    :cond_e
    :goto_7
    invoke-virtual/range {p1 .. p1}, LY/q;->a()I

    .line 307
    .line 308
    .line 309
    move-result v2

    .line 310
    if-lez v2, :cond_4c

    .line 311
    .line 312
    iget v2, v0, Lb1/b;->h:I

    .line 313
    .line 314
    const/4 v3, 0x2

    .line 315
    const/4 v4, 0x1

    .line 316
    const/16 v5, 0xb

    .line 317
    .line 318
    iget-object v6, v0, Lb1/b;->c:LY/q;

    .line 319
    .line 320
    const/4 v7, 0x0

    .line 321
    if-eqz v2, :cond_47

    .line 322
    .line 323
    if-eq v2, v4, :cond_11

    .line 324
    .line 325
    if-eq v2, v3, :cond_f

    .line 326
    .line 327
    goto :goto_7

    .line 328
    :cond_f
    invoke-virtual/range {p1 .. p1}, LY/q;->a()I

    .line 329
    .line 330
    .line 331
    move-result v2

    .line 332
    iget v3, v0, Lb1/b;->m:I

    .line 333
    .line 334
    iget v5, v0, Lb1/b;->i:I

    .line 335
    .line 336
    sub-int/2addr v3, v5

    .line 337
    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    .line 338
    .line 339
    .line 340
    move-result v2

    .line 341
    iget-object v3, v0, Lb1/b;->g:Lv0/F;

    .line 342
    .line 343
    invoke-interface {v3, v2, v1}, Lv0/F;->a(ILY/q;)V

    .line 344
    .line 345
    .line 346
    iget v3, v0, Lb1/b;->i:I

    .line 347
    .line 348
    add-int/2addr v3, v2

    .line 349
    iput v3, v0, Lb1/b;->i:I

    .line 350
    .line 351
    iget v2, v0, Lb1/b;->m:I

    .line 352
    .line 353
    if-ne v3, v2, :cond_e

    .line 354
    .line 355
    iget-wide v2, v0, Lb1/b;->n:J

    .line 356
    .line 357
    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    .line 358
    .line 359
    .line 360
    .line 361
    .line 362
    cmp-long v8, v2, v5

    .line 363
    .line 364
    if-eqz v8, :cond_10

    .line 365
    .line 366
    goto :goto_8

    .line 367
    :cond_10
    const/4 v4, 0x0

    .line 368
    :goto_8
    invoke-static {v4}, LY/l;->i(Z)V

    .line 369
    .line 370
    .line 371
    iget-object v8, v0, Lb1/b;->g:Lv0/F;

    .line 372
    .line 373
    iget-wide v9, v0, Lb1/b;->n:J

    .line 374
    .line 375
    iget v12, v0, Lb1/b;->m:I

    .line 376
    .line 377
    const/4 v14, 0x0

    .line 378
    const/4 v11, 0x1

    .line 379
    const/4 v13, 0x0

    .line 380
    invoke-interface/range {v8 .. v14}, Lv0/F;->e(JIIILv0/E;)V

    .line 381
    .line 382
    .line 383
    iget-wide v2, v0, Lb1/b;->n:J

    .line 384
    .line 385
    iget-wide v4, v0, Lb1/b;->k:J

    .line 386
    .line 387
    add-long/2addr v2, v4

    .line 388
    iput-wide v2, v0, Lb1/b;->n:J

    .line 389
    .line 390
    iput v7, v0, Lb1/b;->h:I

    .line 391
    .line 392
    goto :goto_7

    .line 393
    :cond_11
    iget-object v2, v6, LY/q;->a:[B

    .line 394
    .line 395
    invoke-virtual/range {p1 .. p1}, LY/q;->a()I

    .line 396
    .line 397
    .line 398
    move-result v8

    .line 399
    iget v9, v0, Lb1/b;->i:I

    .line 400
    .line 401
    const/16 v10, 0x80

    .line 402
    .line 403
    rsub-int v9, v9, 0x80

    .line 404
    .line 405
    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    .line 406
    .line 407
    .line 408
    move-result v8

    .line 409
    iget v9, v0, Lb1/b;->i:I

    .line 410
    .line 411
    invoke-virtual {v1, v2, v9, v8}, LY/q;->f([BII)V

    .line 412
    .line 413
    .line 414
    iget v2, v0, Lb1/b;->i:I

    .line 415
    .line 416
    add-int/2addr v2, v8

    .line 417
    iput v2, v0, Lb1/b;->i:I

    .line 418
    .line 419
    if-ne v2, v10, :cond_e

    .line 420
    .line 421
    iget-object v2, v0, Lb1/b;->b:LT0/f;

    .line 422
    .line 423
    invoke-virtual {v2, v7}, LT0/f;->r(I)V

    .line 424
    .line 425
    .line 426
    invoke-virtual {v2}, LT0/f;->g()I

    .line 427
    .line 428
    .line 429
    move-result v8

    .line 430
    const/16 v9, 0x28

    .line 431
    .line 432
    invoke-virtual {v2, v9}, LT0/f;->u(I)V

    .line 433
    .line 434
    .line 435
    const/4 v9, 0x5

    .line 436
    invoke-virtual {v2, v9}, LT0/f;->i(I)I

    .line 437
    .line 438
    .line 439
    move-result v11

    .line 440
    const/16 v12, 0xa

    .line 441
    .line 442
    if-le v11, v12, :cond_12

    .line 443
    .line 444
    const/4 v11, 0x1

    .line 445
    goto :goto_9

    .line 446
    :cond_12
    const/4 v11, 0x0

    .line 447
    :goto_9
    invoke-virtual {v2, v8}, LT0/f;->r(I)V

    .line 448
    .line 449
    .line 450
    sget-object v8, Lv0/b;->f:[I

    .line 451
    .line 452
    sget-object v13, Lv0/b;->d:[I

    .line 453
    .line 454
    const-string v14, "audio/ac3"

    .line 455
    .line 456
    const/16 v15, 0x8

    .line 457
    .line 458
    const/4 v7, 0x3

    .line 459
    if-eqz v11, :cond_3e

    .line 460
    .line 461
    const/16 v11, 0x10

    .line 462
    .line 463
    invoke-virtual {v2, v11}, LT0/f;->u(I)V

    .line 464
    .line 465
    .line 466
    invoke-virtual {v2, v3}, LT0/f;->i(I)I

    .line 467
    .line 468
    .line 469
    move-result v10

    .line 470
    if-eqz v10, :cond_15

    .line 471
    .line 472
    if-eq v10, v4, :cond_14

    .line 473
    .line 474
    if-eq v10, v3, :cond_13

    .line 475
    .line 476
    const/4 v10, -0x1

    .line 477
    goto :goto_a

    .line 478
    :cond_13
    const/4 v10, 0x2

    .line 479
    goto :goto_a

    .line 480
    :cond_14
    const/4 v10, 0x1

    .line 481
    goto :goto_a

    .line 482
    :cond_15
    const/4 v10, 0x0

    .line 483
    :goto_a
    invoke-virtual {v2, v7}, LT0/f;->u(I)V

    .line 484
    .line 485
    .line 486
    invoke-virtual {v2, v5}, LT0/f;->i(I)I

    .line 487
    .line 488
    .line 489
    move-result v5

    .line 490
    add-int/2addr v5, v4

    .line 491
    mul-int/lit8 v5, v5, 0x2

    .line 492
    .line 493
    invoke-virtual {v2, v3}, LT0/f;->i(I)I

    .line 494
    .line 495
    .line 496
    move-result v11

    .line 497
    if-ne v11, v7, :cond_16

    .line 498
    .line 499
    sget-object v13, Lv0/b;->e:[I

    .line 500
    .line 501
    invoke-virtual {v2, v3}, LT0/f;->i(I)I

    .line 502
    .line 503
    .line 504
    move-result v16

    .line 505
    aget v13, v13, v16

    .line 506
    .line 507
    const/4 v3, 0x6

    .line 508
    const/16 v19, 0x3

    .line 509
    .line 510
    goto :goto_b

    .line 511
    :cond_16
    invoke-virtual {v2, v3}, LT0/f;->i(I)I

    .line 512
    .line 513
    .line 514
    move-result v16

    .line 515
    sget-object v18, Lv0/b;->c:[I

    .line 516
    .line 517
    aget v18, v18, v16

    .line 518
    .line 519
    aget v13, v13, v11

    .line 520
    .line 521
    move/from16 v19, v16

    .line 522
    .line 523
    move/from16 v3, v18

    .line 524
    .line 525
    :goto_b
    mul-int/lit16 v4, v3, 0x100

    .line 526
    .line 527
    mul-int v16, v5, v13

    .line 528
    .line 529
    mul-int/lit8 v20, v3, 0x20

    .line 530
    .line 531
    div-int v16, v16, v20

    .line 532
    .line 533
    invoke-virtual {v2, v7}, LT0/f;->i(I)I

    .line 534
    .line 535
    .line 536
    move-result v9

    .line 537
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 538
    .line 539
    .line 540
    move-result v21

    .line 541
    aget v8, v8, v9

    .line 542
    .line 543
    add-int v8, v8, v21

    .line 544
    .line 545
    invoke-virtual {v2, v12}, LT0/f;->u(I)V

    .line 546
    .line 547
    .line 548
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 549
    .line 550
    .line 551
    move-result v12

    .line 552
    if-eqz v12, :cond_17

    .line 553
    .line 554
    invoke-virtual {v2, v15}, LT0/f;->u(I)V

    .line 555
    .line 556
    .line 557
    :cond_17
    if-nez v9, :cond_18

    .line 558
    .line 559
    const/4 v12, 0x5

    .line 560
    invoke-virtual {v2, v12}, LT0/f;->u(I)V

    .line 561
    .line 562
    .line 563
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 564
    .line 565
    .line 566
    move-result v12

    .line 567
    if-eqz v12, :cond_18

    .line 568
    .line 569
    invoke-virtual {v2, v15}, LT0/f;->u(I)V

    .line 570
    .line 571
    .line 572
    :cond_18
    const/4 v12, 0x1

    .line 573
    if-ne v10, v12, :cond_19

    .line 574
    .line 575
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 576
    .line 577
    .line 578
    move-result v12

    .line 579
    if-eqz v12, :cond_19

    .line 580
    .line 581
    const/16 v12, 0x10

    .line 582
    .line 583
    invoke-virtual {v2, v12}, LT0/f;->u(I)V

    .line 584
    .line 585
    .line 586
    :cond_19
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 587
    .line 588
    .line 589
    move-result v12

    .line 590
    if-eqz v12, :cond_32

    .line 591
    .line 592
    const/4 v12, 0x2

    .line 593
    if-le v9, v12, :cond_1a

    .line 594
    .line 595
    invoke-virtual {v2, v12}, LT0/f;->u(I)V

    .line 596
    .line 597
    .line 598
    :cond_1a
    and-int/lit8 v18, v9, 0x1

    .line 599
    .line 600
    if-eqz v18, :cond_1b

    .line 601
    .line 602
    if-le v9, v12, :cond_1b

    .line 603
    .line 604
    const/4 v12, 0x6

    .line 605
    invoke-virtual {v2, v12}, LT0/f;->u(I)V

    .line 606
    .line 607
    .line 608
    goto :goto_c

    .line 609
    :cond_1b
    const/4 v12, 0x6

    .line 610
    :goto_c
    and-int/lit8 v17, v9, 0x4

    .line 611
    .line 612
    if-eqz v17, :cond_1c

    .line 613
    .line 614
    invoke-virtual {v2, v12}, LT0/f;->u(I)V

    .line 615
    .line 616
    .line 617
    :cond_1c
    if-eqz v21, :cond_1d

    .line 618
    .line 619
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 620
    .line 621
    .line 622
    move-result v12

    .line 623
    if-eqz v12, :cond_1d

    .line 624
    .line 625
    const/4 v12, 0x5

    .line 626
    invoke-virtual {v2, v12}, LT0/f;->u(I)V

    .line 627
    .line 628
    .line 629
    :cond_1d
    if-nez v10, :cond_32

    .line 630
    .line 631
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 632
    .line 633
    .line 634
    move-result v12

    .line 635
    if-eqz v12, :cond_1e

    .line 636
    .line 637
    const/4 v12, 0x6

    .line 638
    invoke-virtual {v2, v12}, LT0/f;->u(I)V

    .line 639
    .line 640
    .line 641
    goto :goto_d

    .line 642
    :cond_1e
    const/4 v12, 0x6

    .line 643
    :goto_d
    if-nez v9, :cond_1f

    .line 644
    .line 645
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 646
    .line 647
    .line 648
    move-result v17

    .line 649
    if-eqz v17, :cond_1f

    .line 650
    .line 651
    invoke-virtual {v2, v12}, LT0/f;->u(I)V

    .line 652
    .line 653
    .line 654
    :cond_1f
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 655
    .line 656
    .line 657
    move-result v17

    .line 658
    if-eqz v17, :cond_20

    .line 659
    .line 660
    invoke-virtual {v2, v12}, LT0/f;->u(I)V

    .line 661
    .line 662
    .line 663
    :cond_20
    const/4 v12, 0x2

    .line 664
    invoke-virtual {v2, v12}, LT0/f;->i(I)I

    .line 665
    .line 666
    .line 667
    move-result v15

    .line 668
    const/4 v7, 0x1

    .line 669
    if-ne v15, v7, :cond_22

    .line 670
    .line 671
    const/4 v7, 0x5

    .line 672
    invoke-virtual {v2, v7}, LT0/f;->u(I)V

    .line 673
    .line 674
    .line 675
    :cond_21
    :goto_e
    const/4 v15, 0x2

    .line 676
    goto/16 :goto_12

    .line 677
    .line 678
    :cond_22
    const/4 v7, 0x5

    .line 679
    if-ne v15, v12, :cond_23

    .line 680
    .line 681
    const/16 v12, 0xc

    .line 682
    .line 683
    invoke-virtual {v2, v12}, LT0/f;->u(I)V

    .line 684
    .line 685
    .line 686
    goto :goto_e

    .line 687
    :cond_23
    const/4 v12, 0x3

    .line 688
    if-ne v15, v12, :cond_21

    .line 689
    .line 690
    invoke-virtual {v2, v7}, LT0/f;->i(I)I

    .line 691
    .line 692
    .line 693
    move-result v12

    .line 694
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 695
    .line 696
    .line 697
    move-result v15

    .line 698
    if-eqz v15, :cond_2c

    .line 699
    .line 700
    invoke-virtual {v2, v7}, LT0/f;->u(I)V

    .line 701
    .line 702
    .line 703
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 704
    .line 705
    .line 706
    move-result v7

    .line 707
    if-eqz v7, :cond_24

    .line 708
    .line 709
    const/4 v7, 0x4

    .line 710
    invoke-virtual {v2, v7}, LT0/f;->u(I)V

    .line 711
    .line 712
    .line 713
    goto :goto_f

    .line 714
    :cond_24
    const/4 v7, 0x4

    .line 715
    :goto_f
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 716
    .line 717
    .line 718
    move-result v15

    .line 719
    if-eqz v15, :cond_25

    .line 720
    .line 721
    invoke-virtual {v2, v7}, LT0/f;->u(I)V

    .line 722
    .line 723
    .line 724
    :cond_25
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 725
    .line 726
    .line 727
    move-result v15

    .line 728
    if-eqz v15, :cond_26

    .line 729
    .line 730
    invoke-virtual {v2, v7}, LT0/f;->u(I)V

    .line 731
    .line 732
    .line 733
    :cond_26
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 734
    .line 735
    .line 736
    move-result v15

    .line 737
    if-eqz v15, :cond_27

    .line 738
    .line 739
    invoke-virtual {v2, v7}, LT0/f;->u(I)V

    .line 740
    .line 741
    .line 742
    :cond_27
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 743
    .line 744
    .line 745
    move-result v15

    .line 746
    if-eqz v15, :cond_28

    .line 747
    .line 748
    invoke-virtual {v2, v7}, LT0/f;->u(I)V

    .line 749
    .line 750
    .line 751
    :cond_28
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 752
    .line 753
    .line 754
    move-result v15

    .line 755
    if-eqz v15, :cond_29

    .line 756
    .line 757
    invoke-virtual {v2, v7}, LT0/f;->u(I)V

    .line 758
    .line 759
    .line 760
    :cond_29
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 761
    .line 762
    .line 763
    move-result v15

    .line 764
    if-eqz v15, :cond_2a

    .line 765
    .line 766
    invoke-virtual {v2, v7}, LT0/f;->u(I)V

    .line 767
    .line 768
    .line 769
    :cond_2a
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 770
    .line 771
    .line 772
    move-result v15

    .line 773
    if-eqz v15, :cond_2c

    .line 774
    .line 775
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 776
    .line 777
    .line 778
    move-result v15

    .line 779
    if-eqz v15, :cond_2b

    .line 780
    .line 781
    invoke-virtual {v2, v7}, LT0/f;->u(I)V

    .line 782
    .line 783
    .line 784
    :cond_2b
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 785
    .line 786
    .line 787
    move-result v15

    .line 788
    if-eqz v15, :cond_2c

    .line 789
    .line 790
    invoke-virtual {v2, v7}, LT0/f;->u(I)V

    .line 791
    .line 792
    .line 793
    :cond_2c
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 794
    .line 795
    .line 796
    move-result v7

    .line 797
    if-eqz v7, :cond_2d

    .line 798
    .line 799
    const/4 v7, 0x5

    .line 800
    invoke-virtual {v2, v7}, LT0/f;->u(I)V

    .line 801
    .line 802
    .line 803
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 804
    .line 805
    .line 806
    move-result v7

    .line 807
    if-eqz v7, :cond_2d

    .line 808
    .line 809
    const/4 v7, 0x7

    .line 810
    invoke-virtual {v2, v7}, LT0/f;->u(I)V

    .line 811
    .line 812
    .line 813
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 814
    .line 815
    .line 816
    move-result v7

    .line 817
    if-eqz v7, :cond_2d

    .line 818
    .line 819
    const/16 v7, 0x8

    .line 820
    .line 821
    invoke-virtual {v2, v7}, LT0/f;->u(I)V

    .line 822
    .line 823
    .line 824
    :goto_10
    const/4 v15, 0x2

    .line 825
    goto :goto_11

    .line 826
    :cond_2d
    const/16 v7, 0x8

    .line 827
    .line 828
    goto :goto_10

    .line 829
    :goto_11
    add-int/2addr v12, v15

    .line 830
    mul-int/lit8 v12, v12, 0x8

    .line 831
    .line 832
    invoke-virtual {v2, v12}, LT0/f;->u(I)V

    .line 833
    .line 834
    .line 835
    invoke-virtual {v2}, LT0/f;->c()V

    .line 836
    .line 837
    .line 838
    :goto_12
    if-ge v9, v15, :cond_2f

    .line 839
    .line 840
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 841
    .line 842
    .line 843
    move-result v7

    .line 844
    const/16 v12, 0xe

    .line 845
    .line 846
    if-eqz v7, :cond_2e

    .line 847
    .line 848
    invoke-virtual {v2, v12}, LT0/f;->u(I)V

    .line 849
    .line 850
    .line 851
    :cond_2e
    if-nez v9, :cond_2f

    .line 852
    .line 853
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 854
    .line 855
    .line 856
    move-result v7

    .line 857
    if-eqz v7, :cond_2f

    .line 858
    .line 859
    invoke-virtual {v2, v12}, LT0/f;->u(I)V

    .line 860
    .line 861
    .line 862
    :cond_2f
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 863
    .line 864
    .line 865
    move-result v7

    .line 866
    if-eqz v7, :cond_32

    .line 867
    .line 868
    move/from16 v7, v19

    .line 869
    .line 870
    if-nez v7, :cond_30

    .line 871
    .line 872
    const/4 v12, 0x5

    .line 873
    invoke-virtual {v2, v12}, LT0/f;->u(I)V

    .line 874
    .line 875
    .line 876
    goto :goto_14

    .line 877
    :cond_30
    const/4 v12, 0x5

    .line 878
    const/4 v15, 0x0

    .line 879
    :goto_13
    if-ge v15, v3, :cond_33

    .line 880
    .line 881
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 882
    .line 883
    .line 884
    move-result v19

    .line 885
    if-eqz v19, :cond_31

    .line 886
    .line 887
    invoke-virtual {v2, v12}, LT0/f;->u(I)V

    .line 888
    .line 889
    .line 890
    :cond_31
    add-int/lit8 v15, v15, 0x1

    .line 891
    .line 892
    const/4 v12, 0x5

    .line 893
    goto :goto_13

    .line 894
    :cond_32
    move/from16 v7, v19

    .line 895
    .line 896
    :cond_33
    :goto_14
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 897
    .line 898
    .line 899
    move-result v3

    .line 900
    if-eqz v3, :cond_38

    .line 901
    .line 902
    const/4 v3, 0x5

    .line 903
    invoke-virtual {v2, v3}, LT0/f;->u(I)V

    .line 904
    .line 905
    .line 906
    const/4 v3, 0x2

    .line 907
    if-ne v9, v3, :cond_34

    .line 908
    .line 909
    const/4 v12, 0x4

    .line 910
    invoke-virtual {v2, v12}, LT0/f;->u(I)V

    .line 911
    .line 912
    .line 913
    :cond_34
    const/4 v12, 0x6

    .line 914
    if-lt v9, v12, :cond_35

    .line 915
    .line 916
    invoke-virtual {v2, v3}, LT0/f;->u(I)V

    .line 917
    .line 918
    .line 919
    :cond_35
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 920
    .line 921
    .line 922
    move-result v3

    .line 923
    if-eqz v3, :cond_36

    .line 924
    .line 925
    const/16 v3, 0x8

    .line 926
    .line 927
    invoke-virtual {v2, v3}, LT0/f;->u(I)V

    .line 928
    .line 929
    .line 930
    goto :goto_15

    .line 931
    :cond_36
    const/16 v3, 0x8

    .line 932
    .line 933
    :goto_15
    if-nez v9, :cond_37

    .line 934
    .line 935
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 936
    .line 937
    .line 938
    move-result v9

    .line 939
    if-eqz v9, :cond_37

    .line 940
    .line 941
    invoke-virtual {v2, v3}, LT0/f;->u(I)V

    .line 942
    .line 943
    .line 944
    :cond_37
    const/4 v3, 0x3

    .line 945
    if-ge v11, v3, :cond_39

    .line 946
    .line 947
    invoke-virtual {v2}, LT0/f;->t()V

    .line 948
    .line 949
    .line 950
    goto :goto_16

    .line 951
    :cond_38
    const/4 v3, 0x3

    .line 952
    :cond_39
    :goto_16
    if-nez v10, :cond_3a

    .line 953
    .line 954
    if-eq v7, v3, :cond_3a

    .line 955
    .line 956
    invoke-virtual {v2}, LT0/f;->t()V

    .line 957
    .line 958
    .line 959
    :cond_3a
    const/4 v9, 0x2

    .line 960
    if-ne v10, v9, :cond_3c

    .line 961
    .line 962
    if-eq v7, v3, :cond_3b

    .line 963
    .line 964
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 965
    .line 966
    .line 967
    move-result v3

    .line 968
    if-eqz v3, :cond_3c

    .line 969
    .line 970
    :cond_3b
    const/4 v3, 0x6

    .line 971
    goto :goto_17

    .line 972
    :cond_3c
    const/4 v3, 0x6

    .line 973
    goto :goto_18

    .line 974
    :goto_17
    invoke-virtual {v2, v3}, LT0/f;->u(I)V

    .line 975
    .line 976
    .line 977
    :goto_18
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 978
    .line 979
    .line 980
    move-result v7

    .line 981
    if-eqz v7, :cond_3d

    .line 982
    .line 983
    invoke-virtual {v2, v3}, LT0/f;->i(I)I

    .line 984
    .line 985
    .line 986
    move-result v3

    .line 987
    const/4 v7, 0x1

    .line 988
    if-ne v3, v7, :cond_3d

    .line 989
    .line 990
    const/16 v3, 0x8

    .line 991
    .line 992
    invoke-virtual {v2, v3}, LT0/f;->i(I)I

    .line 993
    .line 994
    .line 995
    move-result v2

    .line 996
    if-ne v2, v7, :cond_3d

    .line 997
    .line 998
    const-string v2, "audio/eac3-joc"

    .line 999
    .line 1000
    goto :goto_19

    .line 1001
    :cond_3d
    const-string v2, "audio/eac3"

    .line 1002
    .line 1003
    :goto_19
    move/from16 v7, v16

    .line 1004
    .line 1005
    goto :goto_1e

    .line 1006
    :cond_3e
    const/16 v3, 0x20

    .line 1007
    .line 1008
    invoke-virtual {v2, v3}, LT0/f;->u(I)V

    .line 1009
    .line 1010
    .line 1011
    const/4 v3, 0x2

    .line 1012
    invoke-virtual {v2, v3}, LT0/f;->i(I)I

    .line 1013
    .line 1014
    .line 1015
    move-result v4

    .line 1016
    const/4 v3, 0x3

    .line 1017
    if-ne v4, v3, :cond_3f

    .line 1018
    .line 1019
    const/4 v3, 0x0

    .line 1020
    :goto_1a
    const/4 v5, 0x6

    .line 1021
    goto :goto_1b

    .line 1022
    :cond_3f
    move-object v3, v14

    .line 1023
    goto :goto_1a

    .line 1024
    :goto_1b
    invoke-virtual {v2, v5}, LT0/f;->i(I)I

    .line 1025
    .line 1026
    .line 1027
    move-result v5

    .line 1028
    sget-object v7, Lv0/b;->g:[I

    .line 1029
    .line 1030
    div-int/lit8 v9, v5, 0x2

    .line 1031
    .line 1032
    aget v7, v7, v9

    .line 1033
    .line 1034
    mul-int/lit16 v7, v7, 0x3e8

    .line 1035
    .line 1036
    invoke-static {v4, v5}, Lv0/b;->f(II)I

    .line 1037
    .line 1038
    .line 1039
    move-result v5

    .line 1040
    const/16 v9, 0x8

    .line 1041
    .line 1042
    invoke-virtual {v2, v9}, LT0/f;->u(I)V

    .line 1043
    .line 1044
    .line 1045
    const/4 v9, 0x3

    .line 1046
    invoke-virtual {v2, v9}, LT0/f;->i(I)I

    .line 1047
    .line 1048
    .line 1049
    move-result v10

    .line 1050
    and-int/lit8 v9, v10, 0x1

    .line 1051
    .line 1052
    if-eqz v9, :cond_40

    .line 1053
    .line 1054
    const/4 v9, 0x1

    .line 1055
    if-eq v10, v9, :cond_40

    .line 1056
    .line 1057
    const/4 v9, 0x2

    .line 1058
    invoke-virtual {v2, v9}, LT0/f;->u(I)V

    .line 1059
    .line 1060
    .line 1061
    goto :goto_1c

    .line 1062
    :cond_40
    const/4 v9, 0x2

    .line 1063
    :goto_1c
    and-int/lit8 v11, v10, 0x4

    .line 1064
    .line 1065
    if-eqz v11, :cond_41

    .line 1066
    .line 1067
    invoke-virtual {v2, v9}, LT0/f;->u(I)V

    .line 1068
    .line 1069
    .line 1070
    :cond_41
    if-ne v10, v9, :cond_42

    .line 1071
    .line 1072
    invoke-virtual {v2, v9}, LT0/f;->u(I)V

    .line 1073
    .line 1074
    .line 1075
    :cond_42
    const/4 v9, 0x3

    .line 1076
    if-ge v4, v9, :cond_43

    .line 1077
    .line 1078
    aget v15, v13, v4

    .line 1079
    .line 1080
    goto :goto_1d

    .line 1081
    :cond_43
    const/4 v15, -0x1

    .line 1082
    :goto_1d
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 1083
    .line 1084
    .line 1085
    move-result v2

    .line 1086
    aget v4, v8, v10

    .line 1087
    .line 1088
    add-int v8, v4, v2

    .line 1089
    .line 1090
    const/16 v4, 0x600

    .line 1091
    .line 1092
    move-object v2, v3

    .line 1093
    move v13, v15

    .line 1094
    :goto_1e
    iget-object v3, v0, Lb1/b;->l:LV/o;

    .line 1095
    .line 1096
    if-eqz v3, :cond_44

    .line 1097
    .line 1098
    iget v9, v3, LV/o;->C:I

    .line 1099
    .line 1100
    if-ne v8, v9, :cond_44

    .line 1101
    .line 1102
    iget v9, v3, LV/o;->D:I

    .line 1103
    .line 1104
    if-ne v13, v9, :cond_44

    .line 1105
    .line 1106
    iget-object v3, v3, LV/o;->n:Ljava/lang/String;

    .line 1107
    .line 1108
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1109
    .line 1110
    .line 1111
    move-result v3

    .line 1112
    if-nez v3, :cond_46

    .line 1113
    .line 1114
    :cond_44
    new-instance v3, LV/n;

    .line 1115
    .line 1116
    invoke-direct {v3}, LV/n;-><init>()V

    .line 1117
    .line 1118
    .line 1119
    iget-object v9, v0, Lb1/b;->f:Ljava/lang/String;

    .line 1120
    .line 1121
    iput-object v9, v3, LV/n;->a:Ljava/lang/String;

    .line 1122
    .line 1123
    invoke-static {v2}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    .line 1124
    .line 1125
    .line 1126
    move-result-object v9

    .line 1127
    iput-object v9, v3, LV/n;->m:Ljava/lang/String;

    .line 1128
    .line 1129
    iput v8, v3, LV/n;->B:I

    .line 1130
    .line 1131
    iput v13, v3, LV/n;->C:I

    .line 1132
    .line 1133
    iget-object v8, v0, Lb1/b;->d:Ljava/lang/String;

    .line 1134
    .line 1135
    iput-object v8, v3, LV/n;->d:Ljava/lang/String;

    .line 1136
    .line 1137
    iget v8, v0, Lb1/b;->e:I

    .line 1138
    .line 1139
    iput v8, v3, LV/n;->f:I

    .line 1140
    .line 1141
    iput v7, v3, LV/n;->i:I

    .line 1142
    .line 1143
    invoke-virtual {v14, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1144
    .line 1145
    .line 1146
    move-result v2

    .line 1147
    if-eqz v2, :cond_45

    .line 1148
    .line 1149
    iput v7, v3, LV/n;->h:I

    .line 1150
    .line 1151
    :cond_45
    new-instance v2, LV/o;

    .line 1152
    .line 1153
    invoke-direct {v2, v3}, LV/o;-><init>(LV/n;)V

    .line 1154
    .line 1155
    .line 1156
    iput-object v2, v0, Lb1/b;->l:LV/o;

    .line 1157
    .line 1158
    iget-object v3, v0, Lb1/b;->g:Lv0/F;

    .line 1159
    .line 1160
    invoke-interface {v3, v2}, Lv0/F;->b(LV/o;)V

    .line 1161
    .line 1162
    .line 1163
    :cond_46
    iput v5, v0, Lb1/b;->m:I

    .line 1164
    .line 1165
    const-wide/32 v2, 0xf4240

    .line 1166
    .line 1167
    .line 1168
    int-to-long v4, v4

    .line 1169
    mul-long v4, v4, v2

    .line 1170
    .line 1171
    iget-object v2, v0, Lb1/b;->l:LV/o;

    .line 1172
    .line 1173
    iget v2, v2, LV/o;->D:I

    .line 1174
    .line 1175
    int-to-long v2, v2

    .line 1176
    div-long/2addr v4, v2

    .line 1177
    iput-wide v4, v0, Lb1/b;->k:J

    .line 1178
    .line 1179
    const/4 v2, 0x0

    .line 1180
    invoke-virtual {v6, v2}, LY/q;->G(I)V

    .line 1181
    .line 1182
    .line 1183
    iget-object v2, v0, Lb1/b;->g:Lv0/F;

    .line 1184
    .line 1185
    const/16 v3, 0x80

    .line 1186
    .line 1187
    invoke-interface {v2, v3, v6}, Lv0/F;->a(ILY/q;)V

    .line 1188
    .line 1189
    .line 1190
    const/4 v2, 0x2

    .line 1191
    iput v2, v0, Lb1/b;->h:I

    .line 1192
    .line 1193
    goto/16 :goto_7

    .line 1194
    .line 1195
    :cond_47
    :goto_1f
    invoke-virtual/range {p1 .. p1}, LY/q;->a()I

    .line 1196
    .line 1197
    .line 1198
    move-result v2

    .line 1199
    if-lez v2, :cond_e

    .line 1200
    .line 1201
    iget-boolean v2, v0, Lb1/b;->j:Z

    .line 1202
    .line 1203
    if-nez v2, :cond_49

    .line 1204
    .line 1205
    invoke-virtual/range {p1 .. p1}, LY/q;->u()I

    .line 1206
    .line 1207
    .line 1208
    move-result v2

    .line 1209
    if-ne v2, v5, :cond_48

    .line 1210
    .line 1211
    const/4 v12, 0x1

    .line 1212
    goto :goto_20

    .line 1213
    :cond_48
    const/4 v12, 0x0

    .line 1214
    :goto_20
    iput-boolean v12, v0, Lb1/b;->j:Z

    .line 1215
    .line 1216
    goto :goto_1f

    .line 1217
    :cond_49
    invoke-virtual/range {p1 .. p1}, LY/q;->u()I

    .line 1218
    .line 1219
    .line 1220
    move-result v2

    .line 1221
    const/16 v3, 0x77

    .line 1222
    .line 1223
    if-ne v2, v3, :cond_4a

    .line 1224
    .line 1225
    const/4 v12, 0x0

    .line 1226
    iput-boolean v12, v0, Lb1/b;->j:Z

    .line 1227
    .line 1228
    const/4 v4, 0x1

    .line 1229
    iput v4, v0, Lb1/b;->h:I

    .line 1230
    .line 1231
    iget-object v2, v6, LY/q;->a:[B

    .line 1232
    .line 1233
    aput-byte v5, v2, v12

    .line 1234
    .line 1235
    aput-byte v3, v2, v4

    .line 1236
    .line 1237
    const/4 v3, 0x2

    .line 1238
    iput v3, v0, Lb1/b;->i:I

    .line 1239
    .line 1240
    goto/16 :goto_7

    .line 1241
    .line 1242
    :cond_4a
    const/4 v3, 0x2

    .line 1243
    const/4 v4, 0x1

    .line 1244
    const/4 v12, 0x0

    .line 1245
    if-ne v2, v5, :cond_4b

    .line 1246
    .line 1247
    const/4 v2, 0x1

    .line 1248
    goto :goto_21

    .line 1249
    :cond_4b
    const/4 v2, 0x0

    .line 1250
    :goto_21
    iput-boolean v2, v0, Lb1/b;->j:Z

    .line 1251
    .line 1252
    goto :goto_1f

    .line 1253
    :cond_4c
    return-void

    .line 1254
    nop

    .line 1255
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final d(Lv0/p;Lb1/F;)V
    .locals 1

    .line 1
    iget v0, p0, Lb1/b;->a:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    invoke-virtual {p2}, Lb1/F;->a()V

    .line 7
    .line 8
    .line 9
    invoke-virtual {p2}, Lb1/F;->b()V

    .line 10
    .line 11
    .line 12
    iget-object v0, p2, Lb1/F;->e:Ljava/lang/String;

    .line 13
    .line 14
    iput-object v0, p0, Lb1/b;->f:Ljava/lang/String;

    .line 15
    .line 16
    invoke-virtual {p2}, Lb1/F;->b()V

    .line 17
    .line 18
    .line 19
    iget p2, p2, Lb1/F;->d:I

    .line 20
    .line 21
    const/4 v0, 0x1

    .line 22
    invoke-interface {p1, p2, v0}, Lv0/p;->s(II)Lv0/F;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    iput-object p1, p0, Lb1/b;->g:Lv0/F;

    .line 27
    .line 28
    return-void

    .line 29
    :pswitch_0
    invoke-virtual {p2}, Lb1/F;->a()V

    .line 30
    .line 31
    .line 32
    invoke-virtual {p2}, Lb1/F;->b()V

    .line 33
    .line 34
    .line 35
    iget-object v0, p2, Lb1/F;->e:Ljava/lang/String;

    .line 36
    .line 37
    iput-object v0, p0, Lb1/b;->f:Ljava/lang/String;

    .line 38
    .line 39
    invoke-virtual {p2}, Lb1/F;->b()V

    .line 40
    .line 41
    .line 42
    iget p2, p2, Lb1/F;->d:I

    .line 43
    .line 44
    const/4 v0, 0x1

    .line 45
    invoke-interface {p1, p2, v0}, Lv0/p;->s(II)Lv0/F;

    .line 46
    .line 47
    .line 48
    move-result-object p1

    .line 49
    iput-object p1, p0, Lb1/b;->g:Lv0/F;

    .line 50
    .line 51
    return-void

    .line 52
    nop

    .line 53
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final e(Z)V
    .locals 0

    .line 1
    iget p1, p0, Lb1/b;->a:I

    return-void
.end method

.method public final f(IJ)V
    .locals 0

    .line 1
    iget p1, p0, Lb1/b;->a:I

    .line 2
    .line 3
    packed-switch p1, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iput-wide p2, p0, Lb1/b;->n:J

    .line 7
    .line 8
    return-void

    .line 9
    :pswitch_0
    iput-wide p2, p0, Lb1/b;->n:J

    .line 10
    .line 11
    return-void

    .line 12
    nop

    .line 13
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
