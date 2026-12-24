.class public abstract Lv2/e;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    sget-object v0, LD2/k;->j:LD2/k;

    .line 2
    .line 3
    const-string v0, "\"\\"

    .line 4
    .line 5
    invoke-static {v0}, LB2/a;->o(Ljava/lang/String;)LD2/k;

    .line 6
    .line 7
    .line 8
    const-string v0, "\t ,="

    .line 9
    .line 10
    invoke-static {v0}, LB2/a;->o(Ljava/lang/String;)LD2/k;

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public static final a(Lq2/v;)Z
    .locals 7

    .line 1
    iget-object v0, p0, Lq2/v;->g:Le0/d;

    .line 2
    .line 3
    iget-object v0, v0, Le0/d;->c:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v0, Ljava/lang/String;

    .line 6
    .line 7
    const-string v1, "HEAD"

    .line 8
    .line 9
    invoke-static {v0, v1}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    const/4 v1, 0x0

    .line 14
    if-eqz v0, :cond_0

    .line 15
    .line 16
    return v1

    .line 17
    :cond_0
    const/16 v0, 0x64

    .line 18
    .line 19
    const/4 v2, 0x1

    .line 20
    iget v3, p0, Lq2/v;->j:I

    .line 21
    .line 22
    if-lt v3, v0, :cond_1

    .line 23
    .line 24
    const/16 v0, 0xc8

    .line 25
    .line 26
    if-lt v3, v0, :cond_2

    .line 27
    .line 28
    :cond_1
    const/16 v0, 0xcc

    .line 29
    .line 30
    if-eq v3, v0, :cond_2

    .line 31
    .line 32
    const/16 v0, 0x130

    .line 33
    .line 34
    if-eq v3, v0, :cond_2

    .line 35
    .line 36
    return v2

    .line 37
    :cond_2
    invoke-static {p0}, Lr2/b;->j(Lq2/v;)J

    .line 38
    .line 39
    .line 40
    move-result-wide v3

    .line 41
    const-wide/16 v5, -0x1

    .line 42
    .line 43
    cmp-long v0, v3, v5

    .line 44
    .line 45
    if-nez v0, :cond_4

    .line 46
    .line 47
    const-string v0, "Transfer-Encoding"

    .line 48
    .line 49
    invoke-static {v0, p0}, Lq2/v;->a(Ljava/lang/String;Lq2/v;)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    const-string v0, "chunked"

    .line 54
    .line 55
    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 56
    .line 57
    .line 58
    move-result p0

    .line 59
    if-eqz p0, :cond_3

    .line 60
    .line 61
    goto :goto_0

    .line 62
    :cond_3
    return v1

    .line 63
    :cond_4
    :goto_0
    return v2
.end method

.method public static final b(Lq2/b;Lq2/n;Lq2/l;)V
    .locals 34

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p2

    .line 6
    .line 7
    const/4 v3, 0x1

    .line 8
    const-string v4, "<this>"

    .line 9
    .line 10
    invoke-static {v0, v4}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    const-string v4, "url"

    .line 14
    .line 15
    invoke-static {v1, v4}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    const-string v4, "headers"

    .line 19
    .line 20
    invoke-static {v2, v4}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    sget-object v4, Lq2/b;->b:Lq2/b;

    .line 24
    .line 25
    if-ne v0, v4, :cond_0

    .line 26
    .line 27
    return-void

    .line 28
    :cond_0
    sget-object v0, Lq2/j;->j:Ljava/util/regex/Pattern;

    .line 29
    .line 30
    invoke-virtual/range {p2 .. p2}, Lq2/l;->size()I

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    const/4 v4, 0x0

    .line 35
    const/4 v6, 0x0

    .line 36
    const/4 v7, 0x0

    .line 37
    :goto_0
    if-ge v6, v0, :cond_3

    .line 38
    .line 39
    invoke-virtual {v2, v6}, Lq2/l;->c(I)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v8

    .line 43
    const-string v9, "Set-Cookie"

    .line 44
    .line 45
    invoke-virtual {v9, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 46
    .line 47
    .line 48
    move-result v8

    .line 49
    if-eqz v8, :cond_2

    .line 50
    .line 51
    if-nez v7, :cond_1

    .line 52
    .line 53
    new-instance v7, Ljava/util/ArrayList;

    .line 54
    .line 55
    const/4 v8, 0x2

    .line 56
    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    .line 57
    .line 58
    .line 59
    :cond_1
    invoke-virtual {v2, v6}, Lq2/l;->f(I)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v8

    .line 63
    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 64
    .line 65
    .line 66
    :cond_2
    add-int/2addr v6, v3

    .line 67
    goto :goto_0

    .line 68
    :cond_3
    sget-object v2, LN1/r;->g:LN1/r;

    .line 69
    .line 70
    if-eqz v7, :cond_4

    .line 71
    .line 72
    invoke-static {v7}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 73
    .line 74
    .line 75
    move-result-object v0

    .line 76
    const-string v6, "{\n      Collections.unmodifiableList(result)\n    }"

    .line 77
    .line 78
    invoke-static {v0, v6}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 79
    .line 80
    .line 81
    move-object v6, v0

    .line 82
    goto :goto_1

    .line 83
    :cond_4
    move-object v6, v2

    .line 84
    :goto_1
    invoke-interface {v6}, Ljava/util/List;->size()I

    .line 85
    .line 86
    .line 87
    move-result v7

    .line 88
    const/4 v8, 0x0

    .line 89
    const/4 v9, 0x0

    .line 90
    :goto_2
    if-ge v8, v7, :cond_24

    .line 91
    .line 92
    invoke-interface {v6, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 93
    .line 94
    .line 95
    move-result-object v0

    .line 96
    move-object v10, v0

    .line 97
    check-cast v10, Ljava/lang/String;

    .line 98
    .line 99
    const-string v0, "setCookie"

    .line 100
    .line 101
    invoke-static {v10, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 102
    .line 103
    .line 104
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 105
    .line 106
    .line 107
    move-result-wide v11

    .line 108
    sget-object v0, Lr2/b;->a:[B

    .line 109
    .line 110
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    .line 111
    .line 112
    .line 113
    move-result v0

    .line 114
    const/16 v13, 0x3b

    .line 115
    .line 116
    invoke-static {v10, v13, v4, v0}, Lr2/b;->f(Ljava/lang/String;CII)I

    .line 117
    .line 118
    .line 119
    move-result v0

    .line 120
    const/16 v14, 0x3d

    .line 121
    .line 122
    invoke-static {v10, v14, v4, v0}, Lr2/b;->f(Ljava/lang/String;CII)I

    .line 123
    .line 124
    .line 125
    move-result v15

    .line 126
    if-ne v15, v0, :cond_5

    .line 127
    .line 128
    :goto_3
    const/4 v0, 0x0

    .line 129
    goto/16 :goto_f

    .line 130
    .line 131
    :cond_5
    invoke-static {v4, v15, v10}, Lr2/b;->y(IILjava/lang/String;)Ljava/lang/String;

    .line 132
    .line 133
    .line 134
    move-result-object v17

    .line 135
    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->length()I

    .line 136
    .line 137
    .line 138
    move-result v16

    .line 139
    if-nez v16, :cond_6

    .line 140
    .line 141
    goto :goto_4

    .line 142
    :cond_6
    invoke-static/range {v17 .. v17}, Lr2/b;->l(Ljava/lang/String;)I

    .line 143
    .line 144
    .line 145
    move-result v5

    .line 146
    const/4 v4, -0x1

    .line 147
    if-eq v5, v4, :cond_7

    .line 148
    .line 149
    :goto_4
    const/4 v0, 0x0

    .line 150
    const/4 v4, 0x0

    .line 151
    goto/16 :goto_f

    .line 152
    .line 153
    :cond_7
    add-int/2addr v15, v3

    .line 154
    invoke-static {v15, v0, v10}, Lr2/b;->y(IILjava/lang/String;)Ljava/lang/String;

    .line 155
    .line 156
    .line 157
    move-result-object v18

    .line 158
    invoke-static/range {v18 .. v18}, Lr2/b;->l(Ljava/lang/String;)I

    .line 159
    .line 160
    .line 161
    move-result v5

    .line 162
    if-eq v5, v4, :cond_8

    .line 163
    .line 164
    goto :goto_4

    .line 165
    :cond_8
    add-int/2addr v0, v3

    .line 166
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    .line 167
    .line 168
    .line 169
    move-result v4

    .line 170
    const-wide v19, 0xe677d21fdbffL

    .line 171
    .line 172
    .line 173
    .line 174
    .line 175
    move-wide/from16 v28, v19

    .line 176
    .line 177
    const/4 v5, 0x0

    .line 178
    const-wide/16 v21, -0x1

    .line 179
    .line 180
    const/16 v23, 0x0

    .line 181
    .line 182
    const/16 v24, 0x0

    .line 183
    .line 184
    const/16 v25, 0x0

    .line 185
    .line 186
    const/16 v26, 0x1

    .line 187
    .line 188
    const/16 v27, 0x0

    .line 189
    .line 190
    :goto_5
    const-wide v30, 0x7fffffffffffffffL

    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    const-wide/high16 v32, -0x8000000000000000L

    .line 196
    .line 197
    if-ge v0, v4, :cond_15

    .line 198
    .line 199
    invoke-static {v10, v13, v0, v4}, Lr2/b;->f(Ljava/lang/String;CII)I

    .line 200
    .line 201
    .line 202
    move-result v15

    .line 203
    invoke-static {v10, v14, v0, v15}, Lr2/b;->f(Ljava/lang/String;CII)I

    .line 204
    .line 205
    .line 206
    move-result v13

    .line 207
    invoke-static {v0, v13, v10}, Lr2/b;->y(IILjava/lang/String;)Ljava/lang/String;

    .line 208
    .line 209
    .line 210
    move-result-object v0

    .line 211
    if-ge v13, v15, :cond_9

    .line 212
    .line 213
    add-int/2addr v13, v3

    .line 214
    invoke-static {v13, v15, v10}, Lr2/b;->y(IILjava/lang/String;)Ljava/lang/String;

    .line 215
    .line 216
    .line 217
    move-result-object v13

    .line 218
    goto :goto_6

    .line 219
    :cond_9
    const-string v13, ""

    .line 220
    .line 221
    :goto_6
    const-string v14, "expires"

    .line 222
    .line 223
    invoke-virtual {v0, v14}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 224
    .line 225
    .line 226
    move-result v14

    .line 227
    if-eqz v14, :cond_a

    .line 228
    .line 229
    :try_start_0
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    .line 230
    .line 231
    .line 232
    move-result v0

    .line 233
    invoke-static {v0, v13}, Lk0/p;->q(ILjava/lang/String;)J

    .line 234
    .line 235
    .line 236
    move-result-wide v28
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1

    .line 237
    :goto_7
    const/16 v25, 0x1

    .line 238
    .line 239
    goto/16 :goto_a

    .line 240
    .line 241
    :cond_a
    const-string v14, "max-age"

    .line 242
    .line 243
    invoke-virtual {v0, v14}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 244
    .line 245
    .line 246
    move-result v14

    .line 247
    if-eqz v14, :cond_e

    .line 248
    .line 249
    :try_start_1
    invoke-static {v13}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 250
    .line 251
    .line 252
    move-result-wide v13
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    .line 253
    const-wide/16 v21, 0x0

    .line 254
    .line 255
    cmp-long v0, v13, v21

    .line 256
    .line 257
    if-gtz v0, :cond_b

    .line 258
    .line 259
    goto :goto_8

    .line 260
    :cond_b
    move-wide/from16 v32, v13

    .line 261
    .line 262
    :goto_8
    move-wide/from16 v21, v32

    .line 263
    .line 264
    goto :goto_9

    .line 265
    :catch_0
    move-exception v0

    .line 266
    move-object v14, v0

    .line 267
    :try_start_2
    const-string v0, "-?\\d+"

    .line 268
    .line 269
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 270
    .line 271
    .line 272
    move-result-object v0

    .line 273
    const-string v3, "compile(...)"

    .line 274
    .line 275
    invoke-static {v0, v3}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 276
    .line 277
    .line 278
    invoke-virtual {v0, v13}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 279
    .line 280
    .line 281
    move-result-object v0

    .line 282
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    .line 283
    .line 284
    .line 285
    move-result v0

    .line 286
    if-eqz v0, :cond_d

    .line 287
    .line 288
    const-string v0, "-"

    .line 289
    .line 290
    const/4 v3, 0x0

    .line 291
    invoke-static {v13, v0, v3}, Lh2/o;->A0(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 292
    .line 293
    .line 294
    move-result v0

    .line 295
    if-eqz v0, :cond_c

    .line 296
    .line 297
    move-wide/from16 v30, v32

    .line 298
    .line 299
    :cond_c
    move-wide/from16 v21, v30

    .line 300
    .line 301
    :goto_9
    const/4 v3, 0x1

    .line 302
    goto :goto_7

    .line 303
    :cond_d
    throw v14
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_1

    .line 304
    :cond_e
    const-string v3, "domain"

    .line 305
    .line 306
    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 307
    .line 308
    .line 309
    move-result v3

    .line 310
    if-eqz v3, :cond_11

    .line 311
    .line 312
    :try_start_3
    const-string v0, "."

    .line 313
    .line 314
    const/4 v3, 0x0

    .line 315
    invoke-static {v13, v0, v3}, Lh2/o;->v0(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 316
    .line 317
    .line 318
    move-result v14

    .line 319
    if-nez v14, :cond_10

    .line 320
    .line 321
    invoke-static {v13, v0}, Lh2/g;->O0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 322
    .line 323
    .line 324
    move-result-object v0

    .line 325
    invoke-static {v0}, Lk0/p;->r(Ljava/lang/String;)Ljava/lang/String;

    .line 326
    .line 327
    .line 328
    move-result-object v0

    .line 329
    if-eqz v0, :cond_f

    .line 330
    .line 331
    move-object v5, v0

    .line 332
    const/4 v3, 0x1

    .line 333
    const/16 v26, 0x0

    .line 334
    .line 335
    goto :goto_a

    .line 336
    :cond_f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 337
    .line 338
    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    .line 339
    .line 340
    .line 341
    throw v0

    .line 342
    :cond_10
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 343
    .line 344
    const-string v3, "Failed requirement."

    .line 345
    .line 346
    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 347
    .line 348
    .line 349
    throw v0
    :try_end_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_3} :catch_1

    .line 350
    :cond_11
    const-string v3, "path"

    .line 351
    .line 352
    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 353
    .line 354
    .line 355
    move-result v3

    .line 356
    if-eqz v3, :cond_13

    .line 357
    .line 358
    move-object/from16 v27, v13

    .line 359
    .line 360
    :catch_1
    :cond_12
    const/4 v3, 0x1

    .line 361
    goto :goto_a

    .line 362
    :cond_13
    const-string v3, "secure"

    .line 363
    .line 364
    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 365
    .line 366
    .line 367
    move-result v3

    .line 368
    if-eqz v3, :cond_14

    .line 369
    .line 370
    const/4 v3, 0x1

    .line 371
    const/16 v23, 0x1

    .line 372
    .line 373
    goto :goto_a

    .line 374
    :cond_14
    const-string v3, "httponly"

    .line 375
    .line 376
    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 377
    .line 378
    .line 379
    move-result v0

    .line 380
    if-eqz v0, :cond_12

    .line 381
    .line 382
    const/4 v3, 0x1

    .line 383
    const/16 v24, 0x1

    .line 384
    .line 385
    :goto_a
    add-int/lit8 v0, v15, 0x1

    .line 386
    .line 387
    const/16 v13, 0x3b

    .line 388
    .line 389
    const/16 v14, 0x3d

    .line 390
    .line 391
    goto/16 :goto_5

    .line 392
    .line 393
    :cond_15
    cmp-long v0, v21, v32

    .line 394
    .line 395
    if-nez v0, :cond_16

    .line 396
    .line 397
    move-wide/from16 v19, v32

    .line 398
    .line 399
    goto :goto_b

    .line 400
    :cond_16
    const-wide/16 v3, -0x1

    .line 401
    .line 402
    cmp-long v0, v21, v3

    .line 403
    .line 404
    if-eqz v0, :cond_19

    .line 405
    .line 406
    const-wide v3, 0x20c49ba5e353f7L

    .line 407
    .line 408
    .line 409
    .line 410
    .line 411
    cmp-long v0, v21, v3

    .line 412
    .line 413
    if-gtz v0, :cond_17

    .line 414
    .line 415
    const/16 v0, 0x3e8

    .line 416
    .line 417
    int-to-long v3, v0

    .line 418
    mul-long v30, v21, v3

    .line 419
    .line 420
    :cond_17
    add-long v30, v11, v30

    .line 421
    .line 422
    cmp-long v0, v30, v11

    .line 423
    .line 424
    if-ltz v0, :cond_1a

    .line 425
    .line 426
    cmp-long v0, v30, v19

    .line 427
    .line 428
    if-lez v0, :cond_18

    .line 429
    .line 430
    goto :goto_b

    .line 431
    :cond_18
    move-wide/from16 v19, v30

    .line 432
    .line 433
    goto :goto_b

    .line 434
    :cond_19
    move-wide/from16 v19, v28

    .line 435
    .line 436
    :cond_1a
    :goto_b
    iget-object v0, v1, Lq2/n;->d:Ljava/lang/String;

    .line 437
    .line 438
    if-nez v5, :cond_1b

    .line 439
    .line 440
    move-object v5, v0

    .line 441
    goto :goto_c

    .line 442
    :cond_1b
    invoke-static {v0, v5}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 443
    .line 444
    .line 445
    move-result v3

    .line 446
    if-eqz v3, :cond_1c

    .line 447
    .line 448
    goto :goto_c

    .line 449
    :cond_1c
    const/4 v3, 0x0

    .line 450
    invoke-static {v0, v5, v3}, Lh2/o;->v0(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 451
    .line 452
    .line 453
    move-result v4

    .line 454
    if-eqz v4, :cond_21

    .line 455
    .line 456
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 457
    .line 458
    .line 459
    move-result v3

    .line 460
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    .line 461
    .line 462
    .line 463
    move-result v4

    .line 464
    sub-int/2addr v3, v4

    .line 465
    const/4 v4, 0x1

    .line 466
    sub-int/2addr v3, v4

    .line 467
    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    .line 468
    .line 469
    .line 470
    move-result v3

    .line 471
    const/16 v4, 0x2e

    .line 472
    .line 473
    if-ne v3, v4, :cond_21

    .line 474
    .line 475
    sget-object v3, Lr2/b;->f:Lh2/e;

    .line 476
    .line 477
    invoke-virtual {v3, v0}, Lh2/e;->a(Ljava/lang/String;)Z

    .line 478
    .line 479
    .line 480
    move-result v3

    .line 481
    if-nez v3, :cond_21

    .line 482
    .line 483
    :goto_c
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 484
    .line 485
    .line 486
    move-result v0

    .line 487
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    .line 488
    .line 489
    .line 490
    move-result v3

    .line 491
    if-eq v0, v3, :cond_1d

    .line 492
    .line 493
    sget-object v0, Lokhttp3/internal/publicsuffix/PublicSuffixDatabase;->g:Lokhttp3/internal/publicsuffix/PublicSuffixDatabase;

    .line 494
    .line 495
    invoke-virtual {v0, v5}, Lokhttp3/internal/publicsuffix/PublicSuffixDatabase;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 496
    .line 497
    .line 498
    move-result-object v0

    .line 499
    if-nez v0, :cond_1d

    .line 500
    .line 501
    goto/16 :goto_4

    .line 502
    .line 503
    :cond_1d
    const-string v0, "/"

    .line 504
    .line 505
    move-object/from16 v3, v27

    .line 506
    .line 507
    const/4 v4, 0x0

    .line 508
    if-eqz v3, :cond_1f

    .line 509
    .line 510
    invoke-static {v3, v0, v4}, Lh2/o;->A0(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 511
    .line 512
    .line 513
    move-result v10

    .line 514
    if-nez v10, :cond_1e

    .line 515
    .line 516
    goto :goto_d

    .line 517
    :cond_1e
    move-object/from16 v22, v3

    .line 518
    .line 519
    goto :goto_e

    .line 520
    :cond_1f
    :goto_d
    invoke-virtual/range {p1 .. p1}, Lq2/n;->b()Ljava/lang/String;

    .line 521
    .line 522
    .line 523
    move-result-object v3

    .line 524
    const/16 v10, 0x2f

    .line 525
    .line 526
    const/4 v11, 0x6

    .line 527
    invoke-static {v3, v10, v4, v11}, Lh2/g;->K0(Ljava/lang/CharSequence;CII)I

    .line 528
    .line 529
    .line 530
    move-result v10

    .line 531
    if-eqz v10, :cond_20

    .line 532
    .line 533
    invoke-virtual {v3, v4, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 534
    .line 535
    .line 536
    move-result-object v0

    .line 537
    const-string v3, "this as java.lang.String\u2026ing(startIndex, endIndex)"

    .line 538
    .line 539
    invoke-static {v0, v3}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 540
    .line 541
    .line 542
    :cond_20
    move-object/from16 v22, v0

    .line 543
    .line 544
    :goto_e
    new-instance v0, Lq2/j;

    .line 545
    .line 546
    move-object/from16 v16, v0

    .line 547
    .line 548
    move-object/from16 v21, v5

    .line 549
    .line 550
    invoke-direct/range {v16 .. v26}, Lq2/j;-><init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;ZZZZ)V

    .line 551
    .line 552
    .line 553
    goto :goto_f

    .line 554
    :cond_21
    const/4 v4, 0x0

    .line 555
    goto/16 :goto_3

    .line 556
    .line 557
    :goto_f
    if-nez v0, :cond_22

    .line 558
    .line 559
    :goto_10
    const/4 v3, 0x1

    .line 560
    goto :goto_11

    .line 561
    :cond_22
    if-nez v9, :cond_23

    .line 562
    .line 563
    new-instance v9, Ljava/util/ArrayList;

    .line 564
    .line 565
    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 566
    .line 567
    .line 568
    :cond_23
    invoke-interface {v9, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 569
    .line 570
    .line 571
    goto :goto_10

    .line 572
    :goto_11
    add-int/2addr v8, v3

    .line 573
    goto/16 :goto_2

    .line 574
    .line 575
    :cond_24
    if-eqz v9, :cond_25

    .line 576
    .line 577
    invoke-static {v9}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 578
    .line 579
    .line 580
    move-result-object v2

    .line 581
    const-string v0, "{\n        Collections.un\u2026ableList(cookies)\n      }"

    .line 582
    .line 583
    invoke-static {v2, v0}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 584
    .line 585
    .line 586
    :cond_25
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    .line 587
    .line 588
    .line 589
    return-void
.end method
