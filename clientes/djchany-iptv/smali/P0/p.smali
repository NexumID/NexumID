.class public final LP0/p;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/n;
.implements Lv0/z;


# instance fields
.field public A:[LP0/o;

.field public B:[[J

.field public C:I

.field public D:J

.field public E:I

.field public F:LK0/a;

.field public final a:LS0/h;

.field public final b:I

.field public final c:LY/q;

.field public final d:LY/q;

.field public final e:LY/q;

.field public final f:LY/q;

.field public final g:Ljava/util/ArrayDeque;

.field public final h:LP0/r;

.field public final i:Ljava/util/ArrayList;

.field public j:LG1/Y;

.field public k:I

.field public l:I

.field public m:J

.field public n:I

.field public o:LY/q;

.field public p:I

.field public q:I

.field public r:I

.field public s:I

.field public t:Z

.field public u:Z

.field public v:Z

.field public w:J

.field public x:Z

.field public y:J

.field public z:Lv0/p;


# direct methods
.method public constructor <init>(LS0/h;I)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, LP0/p;->a:LS0/h;

    .line 5
    .line 6
    iput p2, p0, LP0/p;->b:I

    .line 7
    .line 8
    sget-object p1, LG1/G;->h:LG1/E;

    .line 9
    .line 10
    sget-object p1, LG1/Y;->k:LG1/Y;

    .line 11
    .line 12
    iput-object p1, p0, LP0/p;->j:LG1/Y;

    .line 13
    .line 14
    and-int/lit8 p1, p2, 0x4

    .line 15
    .line 16
    const/4 v0, 0x0

    .line 17
    if-eqz p1, :cond_0

    .line 18
    .line 19
    const/4 p1, 0x3

    .line 20
    goto :goto_0

    .line 21
    :cond_0
    const/4 p1, 0x0

    .line 22
    :goto_0
    iput p1, p0, LP0/p;->k:I

    .line 23
    .line 24
    new-instance p1, LP0/r;

    .line 25
    .line 26
    invoke-direct {p1}, LP0/r;-><init>()V

    .line 27
    .line 28
    .line 29
    iput-object p1, p0, LP0/p;->h:LP0/r;

    .line 30
    .line 31
    new-instance p1, Ljava/util/ArrayList;

    .line 32
    .line 33
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 34
    .line 35
    .line 36
    iput-object p1, p0, LP0/p;->i:Ljava/util/ArrayList;

    .line 37
    .line 38
    new-instance p1, LY/q;

    .line 39
    .line 40
    const/16 v1, 0x10

    .line 41
    .line 42
    invoke-direct {p1, v1}, LY/q;-><init>(I)V

    .line 43
    .line 44
    .line 45
    iput-object p1, p0, LP0/p;->f:LY/q;

    .line 46
    .line 47
    new-instance p1, Ljava/util/ArrayDeque;

    .line 48
    .line 49
    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    .line 50
    .line 51
    .line 52
    iput-object p1, p0, LP0/p;->g:Ljava/util/ArrayDeque;

    .line 53
    .line 54
    new-instance p1, LY/q;

    .line 55
    .line 56
    sget-object v1, LZ/p;->a:[B

    .line 57
    .line 58
    invoke-direct {p1, v1}, LY/q;-><init>([B)V

    .line 59
    .line 60
    .line 61
    iput-object p1, p0, LP0/p;->c:LY/q;

    .line 62
    .line 63
    new-instance p1, LY/q;

    .line 64
    .line 65
    const/4 v1, 0x5

    .line 66
    invoke-direct {p1, v1}, LY/q;-><init>(I)V

    .line 67
    .line 68
    .line 69
    iput-object p1, p0, LP0/p;->d:LY/q;

    .line 70
    .line 71
    new-instance p1, LY/q;

    .line 72
    .line 73
    invoke-direct {p1}, LY/q;-><init>()V

    .line 74
    .line 75
    .line 76
    iput-object p1, p0, LP0/p;->e:LY/q;

    .line 77
    .line 78
    const/4 p1, -0x1

    .line 79
    iput p1, p0, LP0/p;->p:I

    .line 80
    .line 81
    sget-object p1, Lv0/p;->f:Lf1/d;

    .line 82
    .line 83
    iput-object p1, p0, LP0/p;->z:Lv0/p;

    .line 84
    .line 85
    new-array p1, v0, [LP0/o;

    .line 86
    .line 87
    iput-object p1, p0, LP0/p;->A:[LP0/o;

    .line 88
    .line 89
    and-int/lit8 p1, p2, 0x20

    .line 90
    .line 91
    if-nez p1, :cond_1

    .line 92
    .line 93
    const/4 v0, 0x1

    .line 94
    :cond_1
    iput-boolean v0, p0, LP0/p;->t:Z

    .line 95
    .line 96
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 0

    .line 1
    return-void
.end method

.method public final b()Z
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    return v0
.end method

.method public final c(Lv0/o;LV/r;)I
    .locals 38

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
    const/4 v4, 0x3

    .line 8
    const/4 v6, 0x0

    .line 9
    const/4 v7, 0x4

    .line 10
    const/16 v8, 0x8

    .line 11
    .line 12
    :goto_0
    const/4 v9, 0x2

    .line 13
    const/4 v10, 0x1

    .line 14
    iget v11, v1, LP0/p;->k:I

    .line 15
    .line 16
    iget-object v12, v1, LP0/p;->g:Ljava/util/ArrayDeque;

    .line 17
    .line 18
    iget v14, v1, LP0/p;->b:I

    .line 19
    .line 20
    iget-object v15, v1, LP0/p;->e:LY/q;

    .line 21
    .line 22
    const-wide/16 v16, -0x1

    .line 23
    .line 24
    move/from16 v19, v14

    .line 25
    .line 26
    if-eqz v11, :cond_45

    .line 27
    .line 28
    const-wide/32 v20, 0x40000

    .line 29
    .line 30
    .line 31
    if-eq v11, v10, :cond_35

    .line 32
    .line 33
    const-wide/16 v22, 0x8

    .line 34
    .line 35
    if-eq v11, v9, :cond_19

    .line 36
    .line 37
    if-ne v11, v4, :cond_18

    .line 38
    .line 39
    iget-object v3, v1, LP0/p;->i:Ljava/util/ArrayList;

    .line 40
    .line 41
    iget-object v11, v1, LP0/p;->h:LP0/r;

    .line 42
    .line 43
    iget v12, v11, LP0/r;->b:I

    .line 44
    .line 45
    if-eqz v12, :cond_14

    .line 46
    .line 47
    if-eq v12, v10, :cond_12

    .line 48
    .line 49
    iget-object v15, v11, LP0/r;->a:Ljava/util/ArrayList;

    .line 50
    .line 51
    const/16 v14, 0xb00

    .line 52
    .line 53
    const/16 v10, 0xb03

    .line 54
    .line 55
    const/16 v13, 0x890

    .line 56
    .line 57
    if-eq v12, v9, :cond_c

    .line 58
    .line 59
    if-ne v12, v4, :cond_b

    .line 60
    .line 61
    invoke-interface/range {p1 .. p1}, Lv0/o;->n()J

    .line 62
    .line 63
    .line 64
    move-result-wide v17

    .line 65
    invoke-interface/range {p1 .. p1}, Lv0/o;->e()J

    .line 66
    .line 67
    .line 68
    move-result-wide v20

    .line 69
    invoke-interface/range {p1 .. p1}, Lv0/o;->n()J

    .line 70
    .line 71
    .line 72
    move-result-wide v22

    .line 73
    sub-long v20, v20, v22

    .line 74
    .line 75
    iget v11, v11, LP0/r;->c:I

    .line 76
    .line 77
    int-to-long v11, v11

    .line 78
    sub-long v11, v20, v11

    .line 79
    .line 80
    long-to-int v12, v11

    .line 81
    new-instance v11, LY/q;

    .line 82
    .line 83
    invoke-direct {v11, v12}, LY/q;-><init>(I)V

    .line 84
    .line 85
    .line 86
    iget-object v9, v11, LY/q;->a:[B

    .line 87
    .line 88
    invoke-interface {v0, v9, v6, v12}, Lv0/o;->readFully([BII)V

    .line 89
    .line 90
    .line 91
    const/4 v0, 0x0

    .line 92
    :goto_1
    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    .line 93
    .line 94
    .line 95
    move-result v9

    .line 96
    if-ge v0, v9, :cond_a

    .line 97
    .line 98
    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 99
    .line 100
    .line 101
    move-result-object v9

    .line 102
    check-cast v9, LP0/q;

    .line 103
    .line 104
    iget-wide v4, v9, LP0/q;->a:J

    .line 105
    .line 106
    sub-long v4, v4, v17

    .line 107
    .line 108
    long-to-int v5, v4

    .line 109
    invoke-virtual {v11, v5}, LY/q;->G(I)V

    .line 110
    .line 111
    .line 112
    invoke-virtual {v11, v7}, LY/q;->H(I)V

    .line 113
    .line 114
    .line 115
    invoke-virtual {v11}, LY/q;->j()I

    .line 116
    .line 117
    .line 118
    move-result v4

    .line 119
    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 120
    .line 121
    invoke-virtual {v11, v4, v5}, LY/q;->s(ILjava/nio/charset/Charset;)Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object v12

    .line 125
    invoke-virtual {v12}, Ljava/lang/String;->hashCode()I

    .line 126
    .line 127
    .line 128
    move-result v19

    .line 129
    sparse-switch v19, :sswitch_data_0

    .line 130
    .line 131
    .line 132
    :goto_2
    const/4 v7, -0x1

    .line 133
    goto :goto_3

    .line 134
    :sswitch_0
    const-string v7, "Super_SlowMotion_BGM"

    .line 135
    .line 136
    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 137
    .line 138
    .line 139
    move-result v7

    .line 140
    if-nez v7, :cond_0

    .line 141
    .line 142
    goto :goto_2

    .line 143
    :cond_0
    const/4 v7, 0x4

    .line 144
    goto :goto_3

    .line 145
    :sswitch_1
    const-string v7, "Super_SlowMotion_Deflickering_On"

    .line 146
    .line 147
    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 148
    .line 149
    .line 150
    move-result v7

    .line 151
    if-nez v7, :cond_1

    .line 152
    .line 153
    goto :goto_2

    .line 154
    :cond_1
    const/4 v7, 0x3

    .line 155
    goto :goto_3

    .line 156
    :sswitch_2
    const-string v7, "Super_SlowMotion_Data"

    .line 157
    .line 158
    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 159
    .line 160
    .line 161
    move-result v7

    .line 162
    if-nez v7, :cond_2

    .line 163
    .line 164
    goto :goto_2

    .line 165
    :cond_2
    const/4 v7, 0x2

    .line 166
    goto :goto_3

    .line 167
    :sswitch_3
    const-string v7, "Super_SlowMotion_Edit_Data"

    .line 168
    .line 169
    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 170
    .line 171
    .line 172
    move-result v7

    .line 173
    if-nez v7, :cond_3

    .line 174
    .line 175
    goto :goto_2

    .line 176
    :cond_3
    const/4 v7, 0x1

    .line 177
    goto :goto_3

    .line 178
    :sswitch_4
    const-string v7, "SlowMotion_Data"

    .line 179
    .line 180
    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 181
    .line 182
    .line 183
    move-result v7

    .line 184
    if-nez v7, :cond_4

    .line 185
    .line 186
    goto :goto_2

    .line 187
    :cond_4
    const/4 v7, 0x0

    .line 188
    :goto_3
    packed-switch v7, :pswitch_data_0

    .line 189
    .line 190
    .line 191
    const-string v0, "Invalid SEF name"

    .line 192
    .line 193
    const/4 v2, 0x0

    .line 194
    invoke-static {v2, v0}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 195
    .line 196
    .line 197
    move-result-object v0

    .line 198
    throw v0

    .line 199
    :pswitch_0
    const/16 v7, 0xb01

    .line 200
    .line 201
    goto :goto_4

    .line 202
    :pswitch_1
    const/16 v7, 0xb04

    .line 203
    .line 204
    goto :goto_4

    .line 205
    :pswitch_2
    const/16 v7, 0xb00

    .line 206
    .line 207
    goto :goto_4

    .line 208
    :pswitch_3
    const/16 v7, 0xb03

    .line 209
    .line 210
    goto :goto_4

    .line 211
    :pswitch_4
    const/16 v7, 0x890

    .line 212
    .line 213
    :goto_4
    add-int/2addr v4, v8

    .line 214
    iget v9, v9, LP0/q;->b:I

    .line 215
    .line 216
    sub-int/2addr v9, v4

    .line 217
    if-eq v7, v13, :cond_7

    .line 218
    .line 219
    if-eq v7, v14, :cond_6

    .line 220
    .line 221
    const/16 v4, 0xb01

    .line 222
    .line 223
    if-eq v7, v4, :cond_6

    .line 224
    .line 225
    if-eq v7, v10, :cond_6

    .line 226
    .line 227
    const/16 v4, 0xb04

    .line 228
    .line 229
    if-ne v7, v4, :cond_5

    .line 230
    .line 231
    goto :goto_5

    .line 232
    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 233
    .line 234
    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    .line 235
    .line 236
    .line 237
    throw v0

    .line 238
    :cond_6
    :goto_5
    const/4 v4, 0x1

    .line 239
    goto :goto_7

    .line 240
    :cond_7
    new-instance v4, Ljava/util/ArrayList;

    .line 241
    .line 242
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 243
    .line 244
    .line 245
    invoke-virtual {v11, v9, v5}, LY/q;->s(ILjava/nio/charset/Charset;)Ljava/lang/String;

    .line 246
    .line 247
    .line 248
    move-result-object v5

    .line 249
    sget-object v7, LP0/r;->e:LA0/b;

    .line 250
    .line 251
    invoke-virtual {v7, v5}, LA0/b;->h(Ljava/lang/CharSequence;)Ljava/util/List;

    .line 252
    .line 253
    .line 254
    move-result-object v5

    .line 255
    const/4 v7, 0x0

    .line 256
    :goto_6
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 257
    .line 258
    .line 259
    move-result v9

    .line 260
    if-ge v7, v9, :cond_9

    .line 261
    .line 262
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 263
    .line 264
    .line 265
    move-result-object v9

    .line 266
    check-cast v9, Ljava/lang/CharSequence;

    .line 267
    .line 268
    sget-object v12, LP0/r;->d:LA0/b;

    .line 269
    .line 270
    invoke-virtual {v12, v9}, LA0/b;->h(Ljava/lang/CharSequence;)Ljava/util/List;

    .line 271
    .line 272
    .line 273
    move-result-object v9

    .line 274
    invoke-interface {v9}, Ljava/util/List;->size()I

    .line 275
    .line 276
    .line 277
    move-result v12

    .line 278
    const/4 v10, 0x3

    .line 279
    if-ne v12, v10, :cond_8

    .line 280
    .line 281
    :try_start_0
    invoke-interface {v9, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 282
    .line 283
    .line 284
    move-result-object v10

    .line 285
    check-cast v10, Ljava/lang/String;

    .line 286
    .line 287
    invoke-static {v10}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 288
    .line 289
    .line 290
    move-result-wide v28

    .line 291
    const/4 v10, 0x1

    .line 292
    invoke-interface {v9, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 293
    .line 294
    .line 295
    move-result-object v12

    .line 296
    check-cast v12, Ljava/lang/String;

    .line 297
    .line 298
    invoke-static {v12}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 299
    .line 300
    .line 301
    move-result-wide v30

    .line 302
    const/4 v10, 0x2

    .line 303
    invoke-interface {v9, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 304
    .line 305
    .line 306
    move-result-object v9

    .line 307
    check-cast v9, Ljava/lang/String;

    .line 308
    .line 309
    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 310
    .line 311
    .line 312
    move-result v9

    .line 313
    const/4 v10, 0x1

    .line 314
    sub-int/2addr v9, v10

    .line 315
    shl-int v27, v10, v9

    .line 316
    .line 317
    new-instance v9, LK0/b;

    .line 318
    .line 319
    move-object/from16 v26, v9

    .line 320
    .line 321
    invoke-direct/range {v26 .. v31}, LK0/b;-><init>(IJJ)V

    .line 322
    .line 323
    .line 324
    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 325
    .line 326
    .line 327
    add-int/2addr v7, v10

    .line 328
    const/16 v10, 0xb03

    .line 329
    .line 330
    goto :goto_6

    .line 331
    :catch_0
    move-exception v0

    .line 332
    const/4 v2, 0x0

    .line 333
    invoke-static {v0, v2}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 334
    .line 335
    .line 336
    move-result-object v0

    .line 337
    throw v0

    .line 338
    :cond_8
    const/4 v2, 0x0

    .line 339
    invoke-static {v2, v2}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 340
    .line 341
    .line 342
    move-result-object v0

    .line 343
    throw v0

    .line 344
    :cond_9
    new-instance v5, LK0/c;

    .line 345
    .line 346
    invoke-direct {v5, v4}, LK0/c;-><init>(Ljava/util/ArrayList;)V

    .line 347
    .line 348
    .line 349
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 350
    .line 351
    .line 352
    goto :goto_5

    .line 353
    :goto_7
    add-int/2addr v0, v4

    .line 354
    const/4 v4, 0x3

    .line 355
    const/4 v7, 0x4

    .line 356
    const/16 v10, 0xb03

    .line 357
    .line 358
    goto/16 :goto_1

    .line 359
    .line 360
    :cond_a
    const-wide/16 v4, 0x0

    .line 361
    .line 362
    iput-wide v4, v2, LV/r;->a:J

    .line 363
    .line 364
    :goto_8
    const/4 v0, 0x1

    .line 365
    goto/16 :goto_10

    .line 366
    .line 367
    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 368
    .line 369
    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    .line 370
    .line 371
    .line 372
    throw v0

    .line 373
    :cond_c
    invoke-interface/range {p1 .. p1}, Lv0/o;->e()J

    .line 374
    .line 375
    .line 376
    move-result-wide v3

    .line 377
    iget v5, v11, LP0/r;->c:I

    .line 378
    .line 379
    add-int/lit8 v5, v5, -0x14

    .line 380
    .line 381
    new-instance v7, LY/q;

    .line 382
    .line 383
    invoke-direct {v7, v5}, LY/q;-><init>(I)V

    .line 384
    .line 385
    .line 386
    iget-object v9, v7, LY/q;->a:[B

    .line 387
    .line 388
    invoke-interface {v0, v9, v6, v5}, Lv0/o;->readFully([BII)V

    .line 389
    .line 390
    .line 391
    const/4 v0, 0x0

    .line 392
    :goto_9
    div-int/lit8 v9, v5, 0xc

    .line 393
    .line 394
    if-ge v0, v9, :cond_10

    .line 395
    .line 396
    const/4 v9, 0x2

    .line 397
    invoke-virtual {v7, v9}, LY/q;->H(I)V

    .line 398
    .line 399
    .line 400
    iget-object v10, v7, LY/q;->a:[B

    .line 401
    .line 402
    iget v12, v7, LY/q;->b:I

    .line 403
    .line 404
    const/16 v17, 0x1

    .line 405
    .line 406
    add-int/lit8 v6, v12, 0x1

    .line 407
    .line 408
    iput v6, v7, LY/q;->b:I

    .line 409
    .line 410
    aget-byte v14, v10, v12

    .line 411
    .line 412
    and-int/lit16 v14, v14, 0xff

    .line 413
    .line 414
    add-int/2addr v12, v9

    .line 415
    iput v12, v7, LY/q;->b:I

    .line 416
    .line 417
    aget-byte v6, v10, v6

    .line 418
    .line 419
    and-int/lit16 v6, v6, 0xff

    .line 420
    .line 421
    shl-int/2addr v6, v8

    .line 422
    or-int/2addr v6, v14

    .line 423
    int-to-short v6, v6

    .line 424
    const/16 v9, 0xb00

    .line 425
    .line 426
    const/16 v10, 0xb01

    .line 427
    .line 428
    if-eq v6, v13, :cond_e

    .line 429
    .line 430
    if-eq v6, v9, :cond_e

    .line 431
    .line 432
    const/16 v12, 0xb03

    .line 433
    .line 434
    if-eq v6, v10, :cond_d

    .line 435
    .line 436
    const/16 v14, 0xb04

    .line 437
    .line 438
    if-eq v6, v12, :cond_f

    .line 439
    .line 440
    if-eq v6, v14, :cond_f

    .line 441
    .line 442
    invoke-virtual {v7, v8}, LY/q;->H(I)V

    .line 443
    .line 444
    .line 445
    :goto_a
    const/4 v6, 0x1

    .line 446
    goto :goto_d

    .line 447
    :cond_d
    :goto_b
    const/16 v14, 0xb04

    .line 448
    .line 449
    goto :goto_c

    .line 450
    :cond_e
    const/16 v12, 0xb03

    .line 451
    .line 452
    goto :goto_b

    .line 453
    :cond_f
    :goto_c
    iget v6, v11, LP0/r;->c:I

    .line 454
    .line 455
    int-to-long v9, v6

    .line 456
    sub-long v9, v3, v9

    .line 457
    .line 458
    invoke-virtual {v7}, LY/q;->j()I

    .line 459
    .line 460
    .line 461
    move-result v6

    .line 462
    int-to-long v12, v6

    .line 463
    sub-long/2addr v9, v12

    .line 464
    invoke-virtual {v7}, LY/q;->j()I

    .line 465
    .line 466
    .line 467
    move-result v6

    .line 468
    new-instance v12, LP0/q;

    .line 469
    .line 470
    invoke-direct {v12, v6, v9, v10}, LP0/q;-><init>(IJ)V

    .line 471
    .line 472
    .line 473
    invoke-virtual {v15, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 474
    .line 475
    .line 476
    goto :goto_a

    .line 477
    :goto_d
    add-int/2addr v0, v6

    .line 478
    const/4 v6, 0x0

    .line 479
    const/16 v13, 0x890

    .line 480
    .line 481
    const/16 v14, 0xb00

    .line 482
    .line 483
    goto :goto_9

    .line 484
    :cond_10
    invoke-virtual {v15}, Ljava/util/ArrayList;->isEmpty()Z

    .line 485
    .line 486
    .line 487
    move-result v0

    .line 488
    if-eqz v0, :cond_11

    .line 489
    .line 490
    const-wide/16 v3, 0x0

    .line 491
    .line 492
    iput-wide v3, v2, LV/r;->a:J

    .line 493
    .line 494
    const/4 v3, 0x0

    .line 495
    goto/16 :goto_8

    .line 496
    .line 497
    :cond_11
    const/4 v4, 0x3

    .line 498
    iput v4, v11, LP0/r;->b:I

    .line 499
    .line 500
    const/4 v3, 0x0

    .line 501
    invoke-virtual {v15, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 502
    .line 503
    .line 504
    move-result-object v0

    .line 505
    check-cast v0, LP0/q;

    .line 506
    .line 507
    iget-wide v4, v0, LP0/q;->a:J

    .line 508
    .line 509
    iput-wide v4, v2, LV/r;->a:J

    .line 510
    .line 511
    goto/16 :goto_8

    .line 512
    .line 513
    :cond_12
    const/4 v3, 0x0

    .line 514
    new-instance v4, LY/q;

    .line 515
    .line 516
    invoke-direct {v4, v8}, LY/q;-><init>(I)V

    .line 517
    .line 518
    .line 519
    iget-object v5, v4, LY/q;->a:[B

    .line 520
    .line 521
    invoke-interface {v0, v5, v3, v8}, Lv0/o;->readFully([BII)V

    .line 522
    .line 523
    .line 524
    invoke-virtual {v4}, LY/q;->j()I

    .line 525
    .line 526
    .line 527
    move-result v3

    .line 528
    add-int/2addr v3, v8

    .line 529
    iput v3, v11, LP0/r;->c:I

    .line 530
    .line 531
    invoke-virtual {v4}, LY/q;->h()I

    .line 532
    .line 533
    .line 534
    move-result v3

    .line 535
    const v4, 0x53454654

    .line 536
    .line 537
    .line 538
    if-eq v3, v4, :cond_13

    .line 539
    .line 540
    const-wide/16 v3, 0x0

    .line 541
    .line 542
    iput-wide v3, v2, LV/r;->a:J

    .line 543
    .line 544
    goto/16 :goto_8

    .line 545
    .line 546
    :cond_13
    invoke-interface/range {p1 .. p1}, Lv0/o;->n()J

    .line 547
    .line 548
    .line 549
    move-result-wide v3

    .line 550
    iget v0, v11, LP0/r;->c:I

    .line 551
    .line 552
    add-int/lit8 v0, v0, -0xc

    .line 553
    .line 554
    int-to-long v5, v0

    .line 555
    sub-long/2addr v3, v5

    .line 556
    iput-wide v3, v2, LV/r;->a:J

    .line 557
    .line 558
    const/4 v0, 0x2

    .line 559
    iput v0, v11, LP0/r;->b:I

    .line 560
    .line 561
    goto/16 :goto_8

    .line 562
    .line 563
    :cond_14
    invoke-interface/range {p1 .. p1}, Lv0/o;->e()J

    .line 564
    .line 565
    .line 566
    move-result-wide v3

    .line 567
    cmp-long v0, v3, v16

    .line 568
    .line 569
    if-eqz v0, :cond_16

    .line 570
    .line 571
    cmp-long v0, v3, v22

    .line 572
    .line 573
    if-gez v0, :cond_15

    .line 574
    .line 575
    goto :goto_e

    .line 576
    :cond_15
    sub-long v3, v3, v22

    .line 577
    .line 578
    goto :goto_f

    .line 579
    :cond_16
    :goto_e
    const-wide/16 v3, 0x0

    .line 580
    .line 581
    :goto_f
    iput-wide v3, v2, LV/r;->a:J

    .line 582
    .line 583
    const/4 v0, 0x1

    .line 584
    iput v0, v11, LP0/r;->b:I

    .line 585
    .line 586
    :goto_10
    iget-wide v2, v2, LV/r;->a:J

    .line 587
    .line 588
    const-wide/16 v4, 0x0

    .line 589
    .line 590
    cmp-long v6, v2, v4

    .line 591
    .line 592
    if-nez v6, :cond_17

    .line 593
    .line 594
    const/4 v2, 0x0

    .line 595
    iput v2, v1, LP0/p;->k:I

    .line 596
    .line 597
    iput v2, v1, LP0/p;->n:I

    .line 598
    .line 599
    :cond_17
    return v0

    .line 600
    :cond_18
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 601
    .line 602
    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    .line 603
    .line 604
    .line 605
    throw v0

    .line 606
    :cond_19
    invoke-interface/range {p1 .. p1}, Lv0/o;->n()J

    .line 607
    .line 608
    .line 609
    move-result-wide v4

    .line 610
    iget v6, v1, LP0/p;->p:I

    .line 611
    .line 612
    const/4 v7, -0x1

    .line 613
    if-ne v6, v7, :cond_24

    .line 614
    .line 615
    const/4 v8, -0x1

    .line 616
    const/4 v9, -0x1

    .line 617
    const/4 v10, 0x1

    .line 618
    const/4 v11, 0x1

    .line 619
    const/4 v12, 0x0

    .line 620
    const-wide v13, 0x7fffffffffffffffL

    .line 621
    .line 622
    .line 623
    .line 624
    .line 625
    const-wide v16, 0x7fffffffffffffffL

    .line 626
    .line 627
    .line 628
    .line 629
    .line 630
    const-wide v27, 0x7fffffffffffffffL

    .line 631
    .line 632
    .line 633
    .line 634
    .line 635
    :goto_11
    iget-object v3, v1, LP0/p;->A:[LP0/o;

    .line 636
    .line 637
    array-length v6, v3

    .line 638
    if-ge v12, v6, :cond_21

    .line 639
    .line 640
    aget-object v3, v3, v12

    .line 641
    .line 642
    iget v6, v3, LP0/o;->e:I

    .line 643
    .line 644
    iget-object v3, v3, LP0/o;->b:LP0/w;

    .line 645
    .line 646
    iget v7, v3, LP0/w;->b:I

    .line 647
    .line 648
    if-ne v6, v7, :cond_1b

    .line 649
    .line 650
    :cond_1a
    :goto_12
    const/4 v3, 0x1

    .line 651
    goto :goto_15

    .line 652
    :cond_1b
    iget-object v3, v3, LP0/w;->c:[J

    .line 653
    .line 654
    aget-wide v31, v3, v6

    .line 655
    .line 656
    iget-object v3, v1, LP0/p;->B:[[J

    .line 657
    .line 658
    sget v7, LY/x;->a:I

    .line 659
    .line 660
    aget-object v3, v3, v12

    .line 661
    .line 662
    aget-wide v6, v3, v6

    .line 663
    .line 664
    sub-long v31, v31, v4

    .line 665
    .line 666
    const-wide/16 v24, 0x0

    .line 667
    .line 668
    cmp-long v3, v31, v24

    .line 669
    .line 670
    if-ltz v3, :cond_1d

    .line 671
    .line 672
    cmp-long v3, v31, v20

    .line 673
    .line 674
    if-ltz v3, :cond_1c

    .line 675
    .line 676
    goto :goto_13

    .line 677
    :cond_1c
    const/4 v3, 0x0

    .line 678
    goto :goto_14

    .line 679
    :cond_1d
    :goto_13
    const/4 v3, 0x1

    .line 680
    :goto_14
    if-nez v3, :cond_1e

    .line 681
    .line 682
    if-nez v11, :cond_1f

    .line 683
    .line 684
    :cond_1e
    if-ne v3, v11, :cond_20

    .line 685
    .line 686
    cmp-long v18, v31, v27

    .line 687
    .line 688
    if-gez v18, :cond_20

    .line 689
    .line 690
    :cond_1f
    move v11, v3

    .line 691
    move-wide/from16 v16, v6

    .line 692
    .line 693
    move v9, v12

    .line 694
    move-wide/from16 v27, v31

    .line 695
    .line 696
    :cond_20
    cmp-long v18, v6, v13

    .line 697
    .line 698
    if-gez v18, :cond_1a

    .line 699
    .line 700
    move v10, v3

    .line 701
    move-wide v13, v6

    .line 702
    move v8, v12

    .line 703
    goto :goto_12

    .line 704
    :goto_15
    add-int/2addr v12, v3

    .line 705
    goto :goto_11

    .line 706
    :cond_21
    const-wide v6, 0x7fffffffffffffffL

    .line 707
    .line 708
    .line 709
    .line 710
    .line 711
    cmp-long v3, v13, v6

    .line 712
    .line 713
    if-eqz v3, :cond_22

    .line 714
    .line 715
    if-eqz v10, :cond_22

    .line 716
    .line 717
    const-wide/32 v6, 0xa00000

    .line 718
    .line 719
    .line 720
    add-long/2addr v13, v6

    .line 721
    cmp-long v3, v16, v13

    .line 722
    .line 723
    if-gez v3, :cond_23

    .line 724
    .line 725
    :cond_22
    move v8, v9

    .line 726
    :cond_23
    iput v8, v1, LP0/p;->p:I

    .line 727
    .line 728
    const/4 v3, -0x1

    .line 729
    if-ne v8, v3, :cond_24

    .line 730
    .line 731
    const/4 v5, -0x1

    .line 732
    goto/16 :goto_1e

    .line 733
    .line 734
    :cond_24
    iget-object v3, v1, LP0/p;->A:[LP0/o;

    .line 735
    .line 736
    iget v6, v1, LP0/p;->p:I

    .line 737
    .line 738
    aget-object v3, v3, v6

    .line 739
    .line 740
    iget-object v14, v3, LP0/o;->c:Lv0/F;

    .line 741
    .line 742
    iget v13, v3, LP0/o;->e:I

    .line 743
    .line 744
    iget-object v12, v3, LP0/o;->b:LP0/w;

    .line 745
    .line 746
    iget-object v6, v12, LP0/w;->c:[J

    .line 747
    .line 748
    aget-wide v7, v6, v13

    .line 749
    .line 750
    iget-wide v9, v1, LP0/p;->y:J

    .line 751
    .line 752
    add-long/2addr v7, v9

    .line 753
    iget-object v6, v12, LP0/w;->d:[I

    .line 754
    .line 755
    aget v6, v6, v13

    .line 756
    .line 757
    sub-long v4, v7, v4

    .line 758
    .line 759
    iget v9, v1, LP0/p;->q:I

    .line 760
    .line 761
    int-to-long v9, v9

    .line 762
    add-long/2addr v4, v9

    .line 763
    const-wide/16 v9, 0x0

    .line 764
    .line 765
    cmp-long v11, v4, v9

    .line 766
    .line 767
    if-ltz v11, :cond_34

    .line 768
    .line 769
    cmp-long v9, v4, v20

    .line 770
    .line 771
    if-ltz v9, :cond_25

    .line 772
    .line 773
    goto/16 :goto_1d

    .line 774
    .line 775
    :cond_25
    iget-object v2, v3, LP0/o;->a:LP0/t;

    .line 776
    .line 777
    iget v7, v2, LP0/t;->h:I

    .line 778
    .line 779
    const/4 v8, 0x1

    .line 780
    if-ne v7, v8, :cond_26

    .line 781
    .line 782
    add-long v4, v4, v22

    .line 783
    .line 784
    add-int/lit8 v6, v6, -0x8

    .line 785
    .line 786
    :cond_26
    long-to-int v5, v4

    .line 787
    invoke-interface {v0, v5}, Lv0/o;->b(I)V

    .line 788
    .line 789
    .line 790
    iget-object v4, v2, LP0/t;->g:LV/o;

    .line 791
    .line 792
    iget-object v5, v4, LV/o;->n:Ljava/lang/String;

    .line 793
    .line 794
    const-string v7, "video/avc"

    .line 795
    .line 796
    invoke-static {v5, v7}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 797
    .line 798
    .line 799
    move-result v5

    .line 800
    if-nez v5, :cond_27

    .line 801
    .line 802
    const/4 v5, 0x1

    .line 803
    iput-boolean v5, v1, LP0/p;->t:Z

    .line 804
    .line 805
    goto :goto_16

    .line 806
    :cond_27
    const/4 v5, 0x1

    .line 807
    :goto_16
    iget v2, v2, LP0/t;->k:I

    .line 808
    .line 809
    iget-object v11, v3, LP0/o;->d:Lv0/G;

    .line 810
    .line 811
    if-eqz v2, :cond_2c

    .line 812
    .line 813
    iget-object v4, v1, LP0/p;->d:LY/q;

    .line 814
    .line 815
    iget-object v7, v4, LY/q;->a:[B

    .line 816
    .line 817
    const/4 v8, 0x0

    .line 818
    aput-byte v8, v7, v8

    .line 819
    .line 820
    aput-byte v8, v7, v5

    .line 821
    .line 822
    const/4 v9, 0x2

    .line 823
    aput-byte v8, v7, v9

    .line 824
    .line 825
    add-int/lit8 v10, v2, 0x1

    .line 826
    .line 827
    const/4 v5, 0x4

    .line 828
    rsub-int/lit8 v2, v2, 0x4

    .line 829
    .line 830
    :cond_28
    :goto_17
    iget v5, v1, LP0/p;->r:I

    .line 831
    .line 832
    if-ge v5, v6, :cond_2b

    .line 833
    .line 834
    iget v5, v1, LP0/p;->s:I

    .line 835
    .line 836
    if-nez v5, :cond_2a

    .line 837
    .line 838
    invoke-interface {v0, v7, v2, v10}, Lv0/o;->readFully([BII)V

    .line 839
    .line 840
    .line 841
    iget v5, v1, LP0/p;->q:I

    .line 842
    .line 843
    add-int/2addr v5, v10

    .line 844
    iput v5, v1, LP0/p;->q:I

    .line 845
    .line 846
    const/4 v5, 0x0

    .line 847
    invoke-virtual {v4, v5}, LY/q;->G(I)V

    .line 848
    .line 849
    .line 850
    invoke-virtual {v4}, LY/q;->h()I

    .line 851
    .line 852
    .line 853
    move-result v8

    .line 854
    const/4 v9, 0x1

    .line 855
    if-lt v8, v9, :cond_29

    .line 856
    .line 857
    sub-int/2addr v8, v9

    .line 858
    iput v8, v1, LP0/p;->s:I

    .line 859
    .line 860
    iget-object v8, v1, LP0/p;->c:LY/q;

    .line 861
    .line 862
    invoke-virtual {v8, v5}, LY/q;->G(I)V

    .line 863
    .line 864
    .line 865
    const/4 v5, 0x4

    .line 866
    invoke-interface {v14, v5, v8}, Lv0/F;->a(ILY/q;)V

    .line 867
    .line 868
    .line 869
    invoke-interface {v14, v9, v4}, Lv0/F;->a(ILY/q;)V

    .line 870
    .line 871
    .line 872
    iget v8, v1, LP0/p;->r:I

    .line 873
    .line 874
    add-int/lit8 v8, v8, 0x5

    .line 875
    .line 876
    iput v8, v1, LP0/p;->r:I

    .line 877
    .line 878
    add-int/2addr v6, v2

    .line 879
    iget-boolean v8, v1, LP0/p;->t:Z

    .line 880
    .line 881
    if-nez v8, :cond_28

    .line 882
    .line 883
    aget-byte v8, v7, v5

    .line 884
    .line 885
    invoke-static {v8}, LZ/p;->c(B)Z

    .line 886
    .line 887
    .line 888
    move-result v5

    .line 889
    if-eqz v5, :cond_28

    .line 890
    .line 891
    iput-boolean v9, v1, LP0/p;->t:Z

    .line 892
    .line 893
    goto :goto_17

    .line 894
    :cond_29
    const-string v0, "Invalid NAL length"

    .line 895
    .line 896
    const/4 v2, 0x0

    .line 897
    invoke-static {v2, v0}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 898
    .line 899
    .line 900
    move-result-object v0

    .line 901
    throw v0

    .line 902
    :cond_2a
    const/4 v8, 0x0

    .line 903
    invoke-interface {v14, v0, v5, v8}, Lv0/F;->c(LV/g;IZ)I

    .line 904
    .line 905
    .line 906
    move-result v5

    .line 907
    iget v8, v1, LP0/p;->q:I

    .line 908
    .line 909
    add-int/2addr v8, v5

    .line 910
    iput v8, v1, LP0/p;->q:I

    .line 911
    .line 912
    iget v8, v1, LP0/p;->r:I

    .line 913
    .line 914
    add-int/2addr v8, v5

    .line 915
    iput v8, v1, LP0/p;->r:I

    .line 916
    .line 917
    iget v8, v1, LP0/p;->s:I

    .line 918
    .line 919
    sub-int/2addr v8, v5

    .line 920
    iput v8, v1, LP0/p;->s:I

    .line 921
    .line 922
    goto :goto_17

    .line 923
    :cond_2b
    move v0, v6

    .line 924
    goto :goto_1a

    .line 925
    :cond_2c
    iget-object v2, v4, LV/o;->n:Ljava/lang/String;

    .line 926
    .line 927
    const-string v4, "audio/ac4"

    .line 928
    .line 929
    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 930
    .line 931
    .line 932
    move-result v2

    .line 933
    if-eqz v2, :cond_2e

    .line 934
    .line 935
    iget v2, v1, LP0/p;->r:I

    .line 936
    .line 937
    if-nez v2, :cond_2d

    .line 938
    .line 939
    invoke-static {v6, v15}, Lv0/b;->g(ILY/q;)V

    .line 940
    .line 941
    .line 942
    const/4 v5, 0x7

    .line 943
    invoke-interface {v14, v5, v15}, Lv0/F;->a(ILY/q;)V

    .line 944
    .line 945
    .line 946
    iget v2, v1, LP0/p;->r:I

    .line 947
    .line 948
    add-int/2addr v2, v5

    .line 949
    iput v2, v1, LP0/p;->r:I

    .line 950
    .line 951
    goto :goto_18

    .line 952
    :cond_2d
    const/4 v5, 0x7

    .line 953
    :goto_18
    add-int/2addr v6, v5

    .line 954
    goto :goto_19

    .line 955
    :cond_2e
    if-eqz v11, :cond_2f

    .line 956
    .line 957
    invoke-virtual {v11, v0}, Lv0/G;->c(Lv0/o;)V

    .line 958
    .line 959
    .line 960
    :cond_2f
    :goto_19
    iget v2, v1, LP0/p;->r:I

    .line 961
    .line 962
    if-ge v2, v6, :cond_2b

    .line 963
    .line 964
    sub-int v2, v6, v2

    .line 965
    .line 966
    const/4 v4, 0x0

    .line 967
    invoke-interface {v14, v0, v2, v4}, Lv0/F;->c(LV/g;IZ)I

    .line 968
    .line 969
    .line 970
    move-result v2

    .line 971
    iget v4, v1, LP0/p;->q:I

    .line 972
    .line 973
    add-int/2addr v4, v2

    .line 974
    iput v4, v1, LP0/p;->q:I

    .line 975
    .line 976
    iget v4, v1, LP0/p;->r:I

    .line 977
    .line 978
    add-int/2addr v4, v2

    .line 979
    iput v4, v1, LP0/p;->r:I

    .line 980
    .line 981
    iget v4, v1, LP0/p;->s:I

    .line 982
    .line 983
    sub-int/2addr v4, v2

    .line 984
    iput v4, v1, LP0/p;->s:I

    .line 985
    .line 986
    goto :goto_19

    .line 987
    :goto_1a
    iget-object v2, v12, LP0/w;->f:[J

    .line 988
    .line 989
    aget-wide v4, v2, v13

    .line 990
    .line 991
    iget-object v2, v12, LP0/w;->g:[I

    .line 992
    .line 993
    aget v2, v2, v13

    .line 994
    .line 995
    iget-boolean v6, v1, LP0/p;->t:Z

    .line 996
    .line 997
    if-nez v6, :cond_30

    .line 998
    .line 999
    const/high16 v6, 0x4000000

    .line 1000
    .line 1001
    or-int/2addr v2, v6

    .line 1002
    :cond_30
    if-eqz v11, :cond_31

    .line 1003
    .line 1004
    const/4 v15, 0x0

    .line 1005
    const/16 v16, 0x0

    .line 1006
    .line 1007
    move-object v6, v11

    .line 1008
    move-object v7, v14

    .line 1009
    move-wide v8, v4

    .line 1010
    move v10, v2

    .line 1011
    move-object v2, v11

    .line 1012
    move v11, v0

    .line 1013
    move-object v0, v12

    .line 1014
    move v12, v15

    .line 1015
    move v4, v13

    .line 1016
    move-object/from16 v13, v16

    .line 1017
    .line 1018
    invoke-virtual/range {v6 .. v13}, Lv0/G;->b(Lv0/F;JIIILv0/E;)V

    .line 1019
    .line 1020
    .line 1021
    const/4 v5, 0x1

    .line 1022
    add-int/lit8 v13, v4, 0x1

    .line 1023
    .line 1024
    iget v0, v0, LP0/w;->b:I

    .line 1025
    .line 1026
    if-ne v13, v0, :cond_32

    .line 1027
    .line 1028
    const/4 v4, 0x0

    .line 1029
    invoke-virtual {v2, v14, v4}, Lv0/G;->a(Lv0/F;Lv0/E;)V

    .line 1030
    .line 1031
    .line 1032
    goto :goto_1b

    .line 1033
    :cond_31
    const/4 v11, 0x0

    .line 1034
    const/4 v12, 0x0

    .line 1035
    move-object v6, v14

    .line 1036
    move-wide v7, v4

    .line 1037
    move v9, v2

    .line 1038
    move v10, v0

    .line 1039
    invoke-interface/range {v6 .. v12}, Lv0/F;->e(JIIILv0/E;)V

    .line 1040
    .line 1041
    .line 1042
    :cond_32
    :goto_1b
    iget v0, v3, LP0/o;->e:I

    .line 1043
    .line 1044
    const/4 v2, 0x1

    .line 1045
    add-int/2addr v0, v2

    .line 1046
    iput v0, v3, LP0/o;->e:I

    .line 1047
    .line 1048
    const/4 v0, -0x1

    .line 1049
    iput v0, v1, LP0/p;->p:I

    .line 1050
    .line 1051
    const/4 v0, 0x0

    .line 1052
    iput v0, v1, LP0/p;->q:I

    .line 1053
    .line 1054
    iput v0, v1, LP0/p;->r:I

    .line 1055
    .line 1056
    iput v0, v1, LP0/p;->s:I

    .line 1057
    .line 1058
    and-int/lit8 v0, v19, 0x20

    .line 1059
    .line 1060
    if-nez v0, :cond_33

    .line 1061
    .line 1062
    const/4 v10, 0x1

    .line 1063
    goto :goto_1c

    .line 1064
    :cond_33
    const/4 v10, 0x0

    .line 1065
    :goto_1c
    iput-boolean v10, v1, LP0/p;->t:Z

    .line 1066
    .line 1067
    const/4 v5, 0x0

    .line 1068
    goto :goto_1e

    .line 1069
    :cond_34
    :goto_1d
    iput-wide v7, v2, LV/r;->a:J

    .line 1070
    .line 1071
    const/4 v5, 0x1

    .line 1072
    :goto_1e
    return v5

    .line 1073
    :cond_35
    const/4 v5, 0x7

    .line 1074
    iget-wide v6, v1, LP0/p;->m:J

    .line 1075
    .line 1076
    iget v3, v1, LP0/p;->n:I

    .line 1077
    .line 1078
    int-to-long v9, v3

    .line 1079
    sub-long/2addr v6, v9

    .line 1080
    invoke-interface/range {p1 .. p1}, Lv0/o;->n()J

    .line 1081
    .line 1082
    .line 1083
    move-result-wide v9

    .line 1084
    add-long/2addr v9, v6

    .line 1085
    iget-object v3, v1, LP0/p;->o:LY/q;

    .line 1086
    .line 1087
    if-eqz v3, :cond_3e

    .line 1088
    .line 1089
    iget-object v11, v3, LY/q;->a:[B

    .line 1090
    .line 1091
    iget v13, v1, LP0/p;->n:I

    .line 1092
    .line 1093
    long-to-int v7, v6

    .line 1094
    invoke-interface {v0, v11, v13, v7}, Lv0/o;->readFully([BII)V

    .line 1095
    .line 1096
    .line 1097
    iget v6, v1, LP0/p;->l:I

    .line 1098
    .line 1099
    const v7, 0x66747970

    .line 1100
    .line 1101
    .line 1102
    if-ne v6, v7, :cond_3d

    .line 1103
    .line 1104
    const/4 v6, 0x1

    .line 1105
    iput-boolean v6, v1, LP0/p;->u:Z

    .line 1106
    .line 1107
    invoke-virtual {v3, v8}, LY/q;->G(I)V

    .line 1108
    .line 1109
    .line 1110
    invoke-virtual {v3}, LY/q;->h()I

    .line 1111
    .line 1112
    .line 1113
    move-result v6

    .line 1114
    const v7, 0x71742020

    .line 1115
    .line 1116
    .line 1117
    const v11, 0x68656963

    .line 1118
    .line 1119
    .line 1120
    if-eq v6, v11, :cond_37

    .line 1121
    .line 1122
    if-eq v6, v7, :cond_36

    .line 1123
    .line 1124
    const/4 v6, 0x0

    .line 1125
    goto :goto_1f

    .line 1126
    :cond_36
    const/4 v6, 0x1

    .line 1127
    goto :goto_1f

    .line 1128
    :cond_37
    const/4 v6, 0x2

    .line 1129
    :goto_1f
    if-eqz v6, :cond_38

    .line 1130
    .line 1131
    goto :goto_21

    .line 1132
    :cond_38
    const/4 v6, 0x4

    .line 1133
    invoke-virtual {v3, v6}, LY/q;->H(I)V

    .line 1134
    .line 1135
    .line 1136
    :cond_39
    invoke-virtual {v3}, LY/q;->a()I

    .line 1137
    .line 1138
    .line 1139
    move-result v6

    .line 1140
    if-lez v6, :cond_3c

    .line 1141
    .line 1142
    invoke-virtual {v3}, LY/q;->h()I

    .line 1143
    .line 1144
    .line 1145
    move-result v6

    .line 1146
    if-eq v6, v11, :cond_3b

    .line 1147
    .line 1148
    if-eq v6, v7, :cond_3a

    .line 1149
    .line 1150
    const/4 v6, 0x0

    .line 1151
    goto :goto_20

    .line 1152
    :cond_3a
    const/4 v6, 0x1

    .line 1153
    goto :goto_20

    .line 1154
    :cond_3b
    const/4 v6, 0x2

    .line 1155
    :goto_20
    if-eqz v6, :cond_39

    .line 1156
    .line 1157
    goto :goto_21

    .line 1158
    :cond_3c
    const/4 v6, 0x0

    .line 1159
    :goto_21
    iput v6, v1, LP0/p;->E:I

    .line 1160
    .line 1161
    goto :goto_22

    .line 1162
    :cond_3d
    invoke-virtual {v12}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 1163
    .line 1164
    .line 1165
    move-result v6

    .line 1166
    if-nez v6, :cond_40

    .line 1167
    .line 1168
    invoke-virtual {v12}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    .line 1169
    .line 1170
    .line 1171
    move-result-object v6

    .line 1172
    check-cast v6, LZ/b;

    .line 1173
    .line 1174
    new-instance v7, LZ/c;

    .line 1175
    .line 1176
    iget v11, v1, LP0/p;->l:I

    .line 1177
    .line 1178
    invoke-direct {v7, v11, v3}, LZ/c;-><init>(ILY/q;)V

    .line 1179
    .line 1180
    .line 1181
    iget-object v3, v6, LZ/b;->j:Ljava/util/ArrayList;

    .line 1182
    .line 1183
    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1184
    .line 1185
    .line 1186
    goto :goto_22

    .line 1187
    :cond_3e
    iget-boolean v3, v1, LP0/p;->u:Z

    .line 1188
    .line 1189
    if-nez v3, :cond_3f

    .line 1190
    .line 1191
    iget v3, v1, LP0/p;->l:I

    .line 1192
    .line 1193
    const v11, 0x6d646174

    .line 1194
    .line 1195
    .line 1196
    if-ne v3, v11, :cond_3f

    .line 1197
    .line 1198
    const/4 v3, 0x1

    .line 1199
    iput v3, v1, LP0/p;->E:I

    .line 1200
    .line 1201
    :cond_3f
    cmp-long v3, v6, v20

    .line 1202
    .line 1203
    if-gez v3, :cond_41

    .line 1204
    .line 1205
    long-to-int v3, v6

    .line 1206
    invoke-interface {v0, v3}, Lv0/o;->b(I)V

    .line 1207
    .line 1208
    .line 1209
    :cond_40
    :goto_22
    const/4 v3, 0x0

    .line 1210
    goto :goto_23

    .line 1211
    :cond_41
    invoke-interface/range {p1 .. p1}, Lv0/o;->n()J

    .line 1212
    .line 1213
    .line 1214
    move-result-wide v11

    .line 1215
    add-long/2addr v11, v6

    .line 1216
    iput-wide v11, v2, LV/r;->a:J

    .line 1217
    .line 1218
    const/4 v3, 0x1

    .line 1219
    :goto_23
    invoke-virtual {v1, v9, v10}, LP0/p;->n(J)V

    .line 1220
    .line 1221
    .line 1222
    iget-boolean v6, v1, LP0/p;->v:Z

    .line 1223
    .line 1224
    if-eqz v6, :cond_42

    .line 1225
    .line 1226
    const/4 v6, 0x1

    .line 1227
    iput-boolean v6, v1, LP0/p;->x:Z

    .line 1228
    .line 1229
    iget-wide v6, v1, LP0/p;->w:J

    .line 1230
    .line 1231
    iput-wide v6, v2, LV/r;->a:J

    .line 1232
    .line 1233
    const/4 v3, 0x0

    .line 1234
    iput-boolean v3, v1, LP0/p;->v:Z

    .line 1235
    .line 1236
    const/4 v3, 0x1

    .line 1237
    :cond_42
    if-eqz v3, :cond_43

    .line 1238
    .line 1239
    iget v3, v1, LP0/p;->k:I

    .line 1240
    .line 1241
    const/4 v6, 0x2

    .line 1242
    if-eq v3, v6, :cond_43

    .line 1243
    .line 1244
    const/4 v3, 0x1

    .line 1245
    goto :goto_24

    .line 1246
    :cond_43
    const/4 v3, 0x0

    .line 1247
    :goto_24
    if-eqz v3, :cond_44

    .line 1248
    .line 1249
    const/4 v3, 0x1

    .line 1250
    return v3

    .line 1251
    :cond_44
    :goto_25
    const/4 v6, 0x0

    .line 1252
    const/4 v7, 0x4

    .line 1253
    goto/16 :goto_0

    .line 1254
    .line 1255
    :cond_45
    const/4 v3, 0x1

    .line 1256
    const/4 v5, 0x7

    .line 1257
    iget v6, v1, LP0/p;->n:I

    .line 1258
    .line 1259
    iget-object v7, v1, LP0/p;->f:LY/q;

    .line 1260
    .line 1261
    if-nez v6, :cond_49

    .line 1262
    .line 1263
    iget-object v6, v7, LY/q;->a:[B

    .line 1264
    .line 1265
    const/4 v9, 0x0

    .line 1266
    invoke-interface {v0, v6, v9, v8, v3}, Lv0/o;->c([BIIZ)Z

    .line 1267
    .line 1268
    .line 1269
    move-result v6

    .line 1270
    if-nez v6, :cond_48

    .line 1271
    .line 1272
    iget v3, v1, LP0/p;->E:I

    .line 1273
    .line 1274
    const/4 v6, 0x2

    .line 1275
    if-ne v3, v6, :cond_47

    .line 1276
    .line 1277
    and-int/lit8 v3, v19, 0x2

    .line 1278
    .line 1279
    if-eqz v3, :cond_47

    .line 1280
    .line 1281
    iget-object v3, v1, LP0/p;->z:Lv0/p;

    .line 1282
    .line 1283
    const/4 v7, 0x4

    .line 1284
    invoke-interface {v3, v9, v7}, Lv0/p;->s(II)Lv0/F;

    .line 1285
    .line 1286
    .line 1287
    move-result-object v3

    .line 1288
    iget-object v7, v1, LP0/p;->F:LK0/a;

    .line 1289
    .line 1290
    if-nez v7, :cond_46

    .line 1291
    .line 1292
    const/4 v13, 0x0

    .line 1293
    goto :goto_26

    .line 1294
    :cond_46
    new-instance v13, LV/E;

    .line 1295
    .line 1296
    const/4 v10, 0x1

    .line 1297
    new-array v11, v10, [LV/D;

    .line 1298
    .line 1299
    aput-object v7, v11, v9

    .line 1300
    .line 1301
    invoke-direct {v13, v11}, LV/E;-><init>([LV/D;)V

    .line 1302
    .line 1303
    .line 1304
    :goto_26
    new-instance v7, LV/n;

    .line 1305
    .line 1306
    invoke-direct {v7}, LV/n;-><init>()V

    .line 1307
    .line 1308
    .line 1309
    iput-object v13, v7, LV/n;->k:LV/E;

    .line 1310
    .line 1311
    new-instance v9, LV/o;

    .line 1312
    .line 1313
    invoke-direct {v9, v7}, LV/o;-><init>(LV/n;)V

    .line 1314
    .line 1315
    .line 1316
    invoke-interface {v3, v9}, Lv0/F;->b(LV/o;)V

    .line 1317
    .line 1318
    .line 1319
    iget-object v3, v1, LP0/p;->z:Lv0/p;

    .line 1320
    .line 1321
    invoke-interface {v3}, Lv0/p;->o()V

    .line 1322
    .line 1323
    .line 1324
    iget-object v3, v1, LP0/p;->z:Lv0/p;

    .line 1325
    .line 1326
    new-instance v7, Lv0/r;

    .line 1327
    .line 1328
    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    .line 1329
    .line 1330
    .line 1331
    .line 1332
    .line 1333
    invoke-direct {v7, v9, v10}, Lv0/r;-><init>(J)V

    .line 1334
    .line 1335
    .line 1336
    invoke-interface {v3, v7}, Lv0/p;->v(Lv0/z;)V

    .line 1337
    .line 1338
    .line 1339
    :cond_47
    const/4 v3, 0x0

    .line 1340
    const/4 v4, 0x4

    .line 1341
    const/4 v10, 0x0

    .line 1342
    goto/16 :goto_30

    .line 1343
    .line 1344
    :cond_48
    const/4 v6, 0x2

    .line 1345
    iput v8, v1, LP0/p;->n:I

    .line 1346
    .line 1347
    const/4 v3, 0x0

    .line 1348
    invoke-virtual {v7, v3}, LY/q;->G(I)V

    .line 1349
    .line 1350
    .line 1351
    invoke-virtual {v7}, LY/q;->w()J

    .line 1352
    .line 1353
    .line 1354
    move-result-wide v9

    .line 1355
    iput-wide v9, v1, LP0/p;->m:J

    .line 1356
    .line 1357
    invoke-virtual {v7}, LY/q;->h()I

    .line 1358
    .line 1359
    .line 1360
    move-result v3

    .line 1361
    iput v3, v1, LP0/p;->l:I

    .line 1362
    .line 1363
    goto :goto_27

    .line 1364
    :cond_49
    const/4 v6, 0x2

    .line 1365
    :goto_27
    iget-wide v9, v1, LP0/p;->m:J

    .line 1366
    .line 1367
    const-wide/16 v13, 0x1

    .line 1368
    .line 1369
    cmp-long v3, v9, v13

    .line 1370
    .line 1371
    if-nez v3, :cond_4a

    .line 1372
    .line 1373
    iget-object v3, v7, LY/q;->a:[B

    .line 1374
    .line 1375
    invoke-interface {v0, v3, v8, v8}, Lv0/o;->readFully([BII)V

    .line 1376
    .line 1377
    .line 1378
    iget v3, v1, LP0/p;->n:I

    .line 1379
    .line 1380
    add-int/2addr v3, v8

    .line 1381
    iput v3, v1, LP0/p;->n:I

    .line 1382
    .line 1383
    invoke-virtual {v7}, LY/q;->z()J

    .line 1384
    .line 1385
    .line 1386
    move-result-wide v9

    .line 1387
    iput-wide v9, v1, LP0/p;->m:J

    .line 1388
    .line 1389
    goto :goto_28

    .line 1390
    :cond_4a
    const-wide/16 v13, 0x0

    .line 1391
    .line 1392
    cmp-long v3, v9, v13

    .line 1393
    .line 1394
    if-nez v3, :cond_4c

    .line 1395
    .line 1396
    invoke-interface/range {p1 .. p1}, Lv0/o;->e()J

    .line 1397
    .line 1398
    .line 1399
    move-result-wide v9

    .line 1400
    cmp-long v3, v9, v16

    .line 1401
    .line 1402
    if-nez v3, :cond_4b

    .line 1403
    .line 1404
    invoke-virtual {v12}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    .line 1405
    .line 1406
    .line 1407
    move-result-object v3

    .line 1408
    check-cast v3, LZ/b;

    .line 1409
    .line 1410
    if-eqz v3, :cond_4b

    .line 1411
    .line 1412
    iget-wide v9, v3, LZ/b;->i:J

    .line 1413
    .line 1414
    :cond_4b
    cmp-long v3, v9, v16

    .line 1415
    .line 1416
    if-eqz v3, :cond_4c

    .line 1417
    .line 1418
    invoke-interface/range {p1 .. p1}, Lv0/o;->n()J

    .line 1419
    .line 1420
    .line 1421
    move-result-wide v13

    .line 1422
    sub-long/2addr v9, v13

    .line 1423
    iget v3, v1, LP0/p;->n:I

    .line 1424
    .line 1425
    int-to-long v13, v3

    .line 1426
    add-long/2addr v9, v13

    .line 1427
    iput-wide v9, v1, LP0/p;->m:J

    .line 1428
    .line 1429
    :cond_4c
    :goto_28
    iget-wide v9, v1, LP0/p;->m:J

    .line 1430
    .line 1431
    iget v3, v1, LP0/p;->n:I

    .line 1432
    .line 1433
    int-to-long v13, v3

    .line 1434
    cmp-long v11, v9, v13

    .line 1435
    .line 1436
    if-ltz v11, :cond_58

    .line 1437
    .line 1438
    iget v9, v1, LP0/p;->l:I

    .line 1439
    .line 1440
    const v10, 0x68646c72    # 4.3148E24f

    .line 1441
    .line 1442
    .line 1443
    const v11, 0x6d6f6f76

    .line 1444
    .line 1445
    .line 1446
    const v13, 0x6d657461

    .line 1447
    .line 1448
    .line 1449
    if-eq v9, v11, :cond_4d

    .line 1450
    .line 1451
    const v11, 0x7472616b

    .line 1452
    .line 1453
    .line 1454
    if-eq v9, v11, :cond_4d

    .line 1455
    .line 1456
    const v11, 0x6d646961

    .line 1457
    .line 1458
    .line 1459
    if-eq v9, v11, :cond_4d

    .line 1460
    .line 1461
    const v11, 0x6d696e66

    .line 1462
    .line 1463
    .line 1464
    if-eq v9, v11, :cond_4d

    .line 1465
    .line 1466
    const v11, 0x7374626c

    .line 1467
    .line 1468
    .line 1469
    if-eq v9, v11, :cond_4d

    .line 1470
    .line 1471
    const v11, 0x65647473

    .line 1472
    .line 1473
    .line 1474
    if-eq v9, v11, :cond_4d

    .line 1475
    .line 1476
    if-eq v9, v13, :cond_4d

    .line 1477
    .line 1478
    const v11, 0x65647664

    .line 1479
    .line 1480
    .line 1481
    if-ne v9, v11, :cond_4e

    .line 1482
    .line 1483
    :cond_4d
    const/4 v3, 0x1

    .line 1484
    goto/16 :goto_2d

    .line 1485
    .line 1486
    :cond_4e
    const v11, 0x6d646864

    .line 1487
    .line 1488
    .line 1489
    if-eq v9, v11, :cond_51

    .line 1490
    .line 1491
    const v11, 0x6d766864

    .line 1492
    .line 1493
    .line 1494
    if-eq v9, v11, :cond_51

    .line 1495
    .line 1496
    if-eq v9, v10, :cond_51

    .line 1497
    .line 1498
    const v10, 0x73747364

    .line 1499
    .line 1500
    .line 1501
    if-eq v9, v10, :cond_51

    .line 1502
    .line 1503
    const v10, 0x73747473

    .line 1504
    .line 1505
    .line 1506
    if-eq v9, v10, :cond_51

    .line 1507
    .line 1508
    const v10, 0x73747373

    .line 1509
    .line 1510
    .line 1511
    if-eq v9, v10, :cond_51

    .line 1512
    .line 1513
    const v10, 0x63747473

    .line 1514
    .line 1515
    .line 1516
    if-eq v9, v10, :cond_51

    .line 1517
    .line 1518
    const v10, 0x656c7374

    .line 1519
    .line 1520
    .line 1521
    if-eq v9, v10, :cond_51

    .line 1522
    .line 1523
    const v10, 0x73747363

    .line 1524
    .line 1525
    .line 1526
    if-eq v9, v10, :cond_51

    .line 1527
    .line 1528
    const v10, 0x7374737a

    .line 1529
    .line 1530
    .line 1531
    if-eq v9, v10, :cond_51

    .line 1532
    .line 1533
    const v10, 0x73747a32

    .line 1534
    .line 1535
    .line 1536
    if-eq v9, v10, :cond_51

    .line 1537
    .line 1538
    const v10, 0x7374636f

    .line 1539
    .line 1540
    .line 1541
    if-eq v9, v10, :cond_51

    .line 1542
    .line 1543
    const v10, 0x636f3634

    .line 1544
    .line 1545
    .line 1546
    if-eq v9, v10, :cond_51

    .line 1547
    .line 1548
    const v10, 0x746b6864

    .line 1549
    .line 1550
    .line 1551
    if-eq v9, v10, :cond_51

    .line 1552
    .line 1553
    const v10, 0x66747970

    .line 1554
    .line 1555
    .line 1556
    if-eq v9, v10, :cond_51

    .line 1557
    .line 1558
    const v10, 0x75647461

    .line 1559
    .line 1560
    .line 1561
    if-eq v9, v10, :cond_51

    .line 1562
    .line 1563
    const v10, 0x6b657973

    .line 1564
    .line 1565
    .line 1566
    if-eq v9, v10, :cond_51

    .line 1567
    .line 1568
    const v10, 0x696c7374

    .line 1569
    .line 1570
    .line 1571
    if-ne v9, v10, :cond_4f

    .line 1572
    .line 1573
    goto :goto_2a

    .line 1574
    :cond_4f
    invoke-interface/range {p1 .. p1}, Lv0/o;->n()J

    .line 1575
    .line 1576
    .line 1577
    move-result-wide v9

    .line 1578
    iget v3, v1, LP0/p;->n:I

    .line 1579
    .line 1580
    int-to-long v11, v3

    .line 1581
    sub-long v30, v9, v11

    .line 1582
    .line 1583
    iget v3, v1, LP0/p;->l:I

    .line 1584
    .line 1585
    const v7, 0x6d707664

    .line 1586
    .line 1587
    .line 1588
    if-ne v3, v7, :cond_50

    .line 1589
    .line 1590
    new-instance v3, LK0/a;

    .line 1591
    .line 1592
    add-long v34, v30, v11

    .line 1593
    .line 1594
    iget-wide v9, v1, LP0/p;->m:J

    .line 1595
    .line 1596
    sub-long v36, v9, v11

    .line 1597
    .line 1598
    const-wide/16 v28, 0x0

    .line 1599
    .line 1600
    const-wide v32, -0x7fffffffffffffffL    # -4.9E-324

    .line 1601
    .line 1602
    .line 1603
    .line 1604
    .line 1605
    move-object/from16 v27, v3

    .line 1606
    .line 1607
    invoke-direct/range {v27 .. v37}, LK0/a;-><init>(JJJJJ)V

    .line 1608
    .line 1609
    .line 1610
    iput-object v3, v1, LP0/p;->F:LK0/a;

    .line 1611
    .line 1612
    :cond_50
    const/4 v3, 0x0

    .line 1613
    iput-object v3, v1, LP0/p;->o:LY/q;

    .line 1614
    .line 1615
    const/4 v3, 0x1

    .line 1616
    iput v3, v1, LP0/p;->k:I

    .line 1617
    .line 1618
    :goto_29
    const/4 v3, 0x0

    .line 1619
    const/4 v4, 0x4

    .line 1620
    goto/16 :goto_2f

    .line 1621
    .line 1622
    :cond_51
    :goto_2a
    if-ne v3, v8, :cond_52

    .line 1623
    .line 1624
    const/4 v10, 0x1

    .line 1625
    goto :goto_2b

    .line 1626
    :cond_52
    const/4 v10, 0x0

    .line 1627
    :goto_2b
    invoke-static {v10}, LY/l;->i(Z)V

    .line 1628
    .line 1629
    .line 1630
    iget-wide v9, v1, LP0/p;->m:J

    .line 1631
    .line 1632
    const-wide/32 v11, 0x7fffffff

    .line 1633
    .line 1634
    .line 1635
    cmp-long v3, v9, v11

    .line 1636
    .line 1637
    if-gtz v3, :cond_53

    .line 1638
    .line 1639
    const/4 v10, 0x1

    .line 1640
    goto :goto_2c

    .line 1641
    :cond_53
    const/4 v10, 0x0

    .line 1642
    :goto_2c
    invoke-static {v10}, LY/l;->i(Z)V

    .line 1643
    .line 1644
    .line 1645
    new-instance v3, LY/q;

    .line 1646
    .line 1647
    iget-wide v9, v1, LP0/p;->m:J

    .line 1648
    .line 1649
    long-to-int v10, v9

    .line 1650
    invoke-direct {v3, v10}, LY/q;-><init>(I)V

    .line 1651
    .line 1652
    .line 1653
    iget-object v7, v7, LY/q;->a:[B

    .line 1654
    .line 1655
    iget-object v9, v3, LY/q;->a:[B

    .line 1656
    .line 1657
    const/4 v10, 0x0

    .line 1658
    invoke-static {v7, v10, v9, v10, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1659
    .line 1660
    .line 1661
    iput-object v3, v1, LP0/p;->o:LY/q;

    .line 1662
    .line 1663
    const/4 v3, 0x1

    .line 1664
    iput v3, v1, LP0/p;->k:I

    .line 1665
    .line 1666
    goto :goto_29

    .line 1667
    :goto_2d
    invoke-interface/range {p1 .. p1}, Lv0/o;->n()J

    .line 1668
    .line 1669
    .line 1670
    move-result-wide v16

    .line 1671
    iget-wide v3, v1, LP0/p;->m:J

    .line 1672
    .line 1673
    add-long v16, v16, v3

    .line 1674
    .line 1675
    iget v7, v1, LP0/p;->n:I

    .line 1676
    .line 1677
    int-to-long v5, v7

    .line 1678
    sub-long v9, v16, v5

    .line 1679
    .line 1680
    cmp-long v14, v3, v5

    .line 1681
    .line 1682
    if-eqz v14, :cond_55

    .line 1683
    .line 1684
    iget v3, v1, LP0/p;->l:I

    .line 1685
    .line 1686
    if-ne v3, v13, :cond_55

    .line 1687
    .line 1688
    invoke-virtual {v15, v8}, LY/q;->D(I)V

    .line 1689
    .line 1690
    .line 1691
    iget-object v3, v15, LY/q;->a:[B

    .line 1692
    .line 1693
    const/4 v4, 0x0

    .line 1694
    invoke-interface {v0, v3, v4, v8}, Lv0/o;->k([BII)V

    .line 1695
    .line 1696
    .line 1697
    sget-object v3, LP0/h;->a:[B

    .line 1698
    .line 1699
    iget v3, v15, LY/q;->b:I

    .line 1700
    .line 1701
    const/4 v4, 0x4

    .line 1702
    invoke-virtual {v15, v4}, LY/q;->H(I)V

    .line 1703
    .line 1704
    .line 1705
    invoke-virtual {v15}, LY/q;->h()I

    .line 1706
    .line 1707
    .line 1708
    move-result v5

    .line 1709
    const v6, 0x68646c72    # 4.3148E24f

    .line 1710
    .line 1711
    .line 1712
    if-eq v5, v6, :cond_54

    .line 1713
    .line 1714
    add-int/2addr v3, v4

    .line 1715
    :cond_54
    invoke-virtual {v15, v3}, LY/q;->G(I)V

    .line 1716
    .line 1717
    .line 1718
    iget v3, v15, LY/q;->b:I

    .line 1719
    .line 1720
    invoke-interface {v0, v3}, Lv0/o;->b(I)V

    .line 1721
    .line 1722
    .line 1723
    invoke-interface/range {p1 .. p1}, Lv0/o;->a()V

    .line 1724
    .line 1725
    .line 1726
    goto :goto_2e

    .line 1727
    :cond_55
    const/4 v4, 0x4

    .line 1728
    :goto_2e
    new-instance v3, LZ/b;

    .line 1729
    .line 1730
    iget v5, v1, LP0/p;->l:I

    .line 1731
    .line 1732
    invoke-direct {v3, v5, v9, v10}, LZ/b;-><init>(IJ)V

    .line 1733
    .line 1734
    .line 1735
    invoke-virtual {v12, v3}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    .line 1736
    .line 1737
    .line 1738
    iget-wide v5, v1, LP0/p;->m:J

    .line 1739
    .line 1740
    iget v3, v1, LP0/p;->n:I

    .line 1741
    .line 1742
    int-to-long v12, v3

    .line 1743
    cmp-long v3, v5, v12

    .line 1744
    .line 1745
    if-nez v3, :cond_56

    .line 1746
    .line 1747
    invoke-virtual {v1, v9, v10}, LP0/p;->n(J)V

    .line 1748
    .line 1749
    .line 1750
    const/4 v3, 0x0

    .line 1751
    goto :goto_2f

    .line 1752
    :cond_56
    const/4 v3, 0x0

    .line 1753
    iput v3, v1, LP0/p;->k:I

    .line 1754
    .line 1755
    iput v3, v1, LP0/p;->n:I

    .line 1756
    .line 1757
    :goto_2f
    const/4 v10, 0x1

    .line 1758
    :goto_30
    if-nez v10, :cond_57

    .line 1759
    .line 1760
    const/4 v5, -0x1

    .line 1761
    return v5

    .line 1762
    :cond_57
    const/4 v4, 0x3

    .line 1763
    goto/16 :goto_25

    .line 1764
    .line 1765
    :cond_58
    const-string v0, "Atom size less than header length (unsupported)."

    .line 1766
    .line 1767
    invoke-static {v0}, LV/G;->c(Ljava/lang/String;)LV/G;

    .line 1768
    .line 1769
    .line 1770
    move-result-object v0

    .line 1771
    throw v0

    .line 1772
    nop

    .line 1773
    :sswitch_data_0
    .sparse-switch
        -0x6604662e -> :sswitch_4
        -0x4f6659e5 -> :sswitch_3
        -0x4a96a712 -> :sswitch_2
        -0x3182f331 -> :sswitch_1
        0x68f2d704 -> :sswitch_0
    .end sparse-switch

    .line 1774
    .line 1775
    .line 1776
    .line 1777
    .line 1778
    .line 1779
    .line 1780
    .line 1781
    .line 1782
    .line 1783
    .line 1784
    .line 1785
    .line 1786
    .line 1787
    .line 1788
    .line 1789
    .line 1790
    .line 1791
    .line 1792
    .line 1793
    .line 1794
    .line 1795
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final d(Lv0/p;)V
    .locals 2

    .line 1
    iget v0, p0, LP0/p;->b:I

    .line 2
    .line 3
    and-int/lit8 v0, v0, 0x10

    .line 4
    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    new-instance v0, LE/o;

    .line 8
    .line 9
    iget-object v1, p0, LP0/p;->a:LS0/h;

    .line 10
    .line 11
    invoke-direct {v0, p1, v1}, LE/o;-><init>(Lv0/p;LS0/h;)V

    .line 12
    .line 13
    .line 14
    move-object p1, v0

    .line 15
    :cond_0
    iput-object p1, p0, LP0/p;->z:Lv0/p;

    .line 16
    .line 17
    return-void
.end method

.method public final e()Lv0/n;
    .locals 0

    .line 1
    return-object p0
.end method

.method public final h(J)Lv0/y;
    .locals 20

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-wide/from16 v1, p1

    .line 4
    .line 5
    iget-object v3, v0, LP0/p;->A:[LP0/o;

    .line 6
    .line 7
    array-length v4, v3

    .line 8
    sget-object v5, Lv0/A;->c:Lv0/A;

    .line 9
    .line 10
    if-nez v4, :cond_0

    .line 11
    .line 12
    new-instance v1, Lv0/y;

    .line 13
    .line 14
    invoke-direct {v1, v5, v5}, Lv0/y;-><init>(Lv0/A;Lv0/A;)V

    .line 15
    .line 16
    .line 17
    goto/16 :goto_c

    .line 18
    .line 19
    :cond_0
    iget v4, v0, LP0/p;->C:I

    .line 20
    .line 21
    const/4 v6, 0x0

    .line 22
    const/4 v7, -0x1

    .line 23
    if-eq v4, v7, :cond_5

    .line 24
    .line 25
    aget-object v3, v3, v4

    .line 26
    .line 27
    iget-object v3, v3, LP0/o;->b:LP0/w;

    .line 28
    .line 29
    iget-object v4, v3, LP0/w;->f:[J

    .line 30
    .line 31
    invoke-static {v4, v1, v2, v6}, LY/x;->e([JJZ)I

    .line 32
    .line 33
    .line 34
    move-result v12

    .line 35
    :goto_0
    if-ltz v12, :cond_2

    .line 36
    .line 37
    iget-object v13, v3, LP0/w;->g:[I

    .line 38
    .line 39
    aget v13, v13, v12

    .line 40
    .line 41
    and-int/lit8 v13, v13, 0x1

    .line 42
    .line 43
    if-eqz v13, :cond_1

    .line 44
    .line 45
    goto :goto_1

    .line 46
    :cond_1
    add-int/lit8 v12, v12, -0x1

    .line 47
    .line 48
    goto :goto_0

    .line 49
    :cond_2
    const/4 v12, -0x1

    .line 50
    :goto_1
    if-ne v12, v7, :cond_3

    .line 51
    .line 52
    invoke-virtual {v3, v1, v2}, LP0/w;->a(J)I

    .line 53
    .line 54
    .line 55
    move-result v12

    .line 56
    :cond_3
    if-ne v12, v7, :cond_4

    .line 57
    .line 58
    new-instance v1, Lv0/y;

    .line 59
    .line 60
    invoke-direct {v1, v5, v5}, Lv0/y;-><init>(Lv0/A;Lv0/A;)V

    .line 61
    .line 62
    .line 63
    goto/16 :goto_c

    .line 64
    .line 65
    :cond_4
    aget-wide v13, v4, v12

    .line 66
    .line 67
    iget-object v5, v3, LP0/w;->c:[J

    .line 68
    .line 69
    aget-wide v15, v5, v12

    .line 70
    .line 71
    cmp-long v17, v13, v1

    .line 72
    .line 73
    if-gez v17, :cond_6

    .line 74
    .line 75
    iget v10, v3, LP0/w;->b:I

    .line 76
    .line 77
    add-int/lit8 v10, v10, -0x1

    .line 78
    .line 79
    if-ge v12, v10, :cond_6

    .line 80
    .line 81
    invoke-virtual {v3, v1, v2}, LP0/w;->a(J)I

    .line 82
    .line 83
    .line 84
    move-result v1

    .line 85
    if-eq v1, v7, :cond_6

    .line 86
    .line 87
    if-eq v1, v12, :cond_6

    .line 88
    .line 89
    aget-wide v2, v4, v1

    .line 90
    .line 91
    aget-wide v10, v5, v1

    .line 92
    .line 93
    goto :goto_2

    .line 94
    :cond_5
    const-wide v15, 0x7fffffffffffffffL

    .line 95
    .line 96
    .line 97
    .line 98
    .line 99
    move-wide v13, v1

    .line 100
    :cond_6
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    .line 101
    .line 102
    .line 103
    .line 104
    .line 105
    const-wide/16 v10, -0x1

    .line 106
    .line 107
    :goto_2
    move-wide v4, v15

    .line 108
    const/4 v1, 0x0

    .line 109
    :goto_3
    iget-object v12, v0, LP0/p;->A:[LP0/o;

    .line 110
    .line 111
    array-length v15, v12

    .line 112
    if-ge v1, v15, :cond_10

    .line 113
    .line 114
    iget v15, v0, LP0/p;->C:I

    .line 115
    .line 116
    if-eq v1, v15, :cond_f

    .line 117
    .line 118
    aget-object v12, v12, v1

    .line 119
    .line 120
    iget-object v12, v12, LP0/o;->b:LP0/w;

    .line 121
    .line 122
    iget-object v15, v12, LP0/w;->f:[J

    .line 123
    .line 124
    invoke-static {v15, v13, v14, v6}, LY/x;->e([JJZ)I

    .line 125
    .line 126
    .line 127
    move-result v16

    .line 128
    :goto_4
    iget-object v6, v12, LP0/w;->g:[I

    .line 129
    .line 130
    if-ltz v16, :cond_8

    .line 131
    .line 132
    aget v18, v6, v16

    .line 133
    .line 134
    and-int/lit8 v18, v18, 0x1

    .line 135
    .line 136
    if-eqz v18, :cond_7

    .line 137
    .line 138
    move/from16 v8, v16

    .line 139
    .line 140
    goto :goto_5

    .line 141
    :cond_7
    add-int/lit8 v16, v16, -0x1

    .line 142
    .line 143
    goto :goto_4

    .line 144
    :cond_8
    const/4 v8, -0x1

    .line 145
    :goto_5
    if-ne v8, v7, :cond_9

    .line 146
    .line 147
    invoke-virtual {v12, v13, v14}, LP0/w;->a(J)I

    .line 148
    .line 149
    .line 150
    move-result v8

    .line 151
    :cond_9
    iget-object v9, v12, LP0/w;->c:[J

    .line 152
    .line 153
    if-ne v8, v7, :cond_a

    .line 154
    .line 155
    :goto_6
    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    .line 156
    .line 157
    .line 158
    .line 159
    .line 160
    goto :goto_7

    .line 161
    :cond_a
    aget-wide v7, v9, v8

    .line 162
    .line 163
    invoke-static {v7, v8, v4, v5}, Ljava/lang/Math;->min(JJ)J

    .line 164
    .line 165
    .line 166
    move-result-wide v4

    .line 167
    goto :goto_6

    .line 168
    :goto_7
    cmp-long v19, v2, v7

    .line 169
    .line 170
    if-eqz v19, :cond_f

    .line 171
    .line 172
    const/4 v7, 0x0

    .line 173
    invoke-static {v15, v2, v3, v7}, LY/x;->e([JJZ)I

    .line 174
    .line 175
    .line 176
    move-result v8

    .line 177
    :goto_8
    if-ltz v8, :cond_c

    .line 178
    .line 179
    aget v15, v6, v8

    .line 180
    .line 181
    and-int/lit8 v15, v15, 0x1

    .line 182
    .line 183
    if-eqz v15, :cond_b

    .line 184
    .line 185
    const/4 v6, -0x1

    .line 186
    goto :goto_9

    .line 187
    :cond_b
    add-int/lit8 v8, v8, -0x1

    .line 188
    .line 189
    goto :goto_8

    .line 190
    :cond_c
    const/4 v6, -0x1

    .line 191
    const/4 v8, -0x1

    .line 192
    :goto_9
    if-ne v8, v6, :cond_d

    .line 193
    .line 194
    invoke-virtual {v12, v2, v3}, LP0/w;->a(J)I

    .line 195
    .line 196
    .line 197
    move-result v8

    .line 198
    :cond_d
    if-ne v8, v6, :cond_e

    .line 199
    .line 200
    goto :goto_a

    .line 201
    :cond_e
    aget-wide v8, v9, v8

    .line 202
    .line 203
    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->min(JJ)J

    .line 204
    .line 205
    .line 206
    move-result-wide v10

    .line 207
    goto :goto_a

    .line 208
    :cond_f
    const/4 v6, -0x1

    .line 209
    const/4 v7, 0x0

    .line 210
    :goto_a
    add-int/lit8 v1, v1, 0x1

    .line 211
    .line 212
    const/4 v6, 0x0

    .line 213
    const/4 v7, -0x1

    .line 214
    goto :goto_3

    .line 215
    :cond_10
    new-instance v1, Lv0/A;

    .line 216
    .line 217
    invoke-direct {v1, v13, v14, v4, v5}, Lv0/A;-><init>(JJ)V

    .line 218
    .line 219
    .line 220
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    cmp-long v6, v2, v4

    .line 226
    .line 227
    if-nez v6, :cond_11

    .line 228
    .line 229
    new-instance v2, Lv0/y;

    .line 230
    .line 231
    invoke-direct {v2, v1, v1}, Lv0/y;-><init>(Lv0/A;Lv0/A;)V

    .line 232
    .line 233
    .line 234
    :goto_b
    move-object v1, v2

    .line 235
    goto :goto_c

    .line 236
    :cond_11
    new-instance v4, Lv0/A;

    .line 237
    .line 238
    invoke-direct {v4, v2, v3, v10, v11}, Lv0/A;-><init>(JJ)V

    .line 239
    .line 240
    .line 241
    new-instance v2, Lv0/y;

    .line 242
    .line 243
    invoke-direct {v2, v1, v4}, Lv0/y;-><init>(Lv0/A;Lv0/A;)V

    .line 244
    .line 245
    .line 246
    goto :goto_b

    .line 247
    :goto_c
    return-object v1
.end method

.method public final i(JJ)V
    .locals 8

    .line 1
    iget-object v0, p0, LP0/p;->g:Ljava/util/ArrayDeque;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    .line 4
    .line 5
    .line 6
    const/4 v0, 0x0

    .line 7
    iput v0, p0, LP0/p;->n:I

    .line 8
    .line 9
    const/4 v1, -0x1

    .line 10
    iput v1, p0, LP0/p;->p:I

    .line 11
    .line 12
    iput v0, p0, LP0/p;->q:I

    .line 13
    .line 14
    iput v0, p0, LP0/p;->r:I

    .line 15
    .line 16
    iput v0, p0, LP0/p;->s:I

    .line 17
    .line 18
    iget v2, p0, LP0/p;->b:I

    .line 19
    .line 20
    and-int/lit8 v2, v2, 0x20

    .line 21
    .line 22
    const/4 v3, 0x1

    .line 23
    if-nez v2, :cond_0

    .line 24
    .line 25
    const/4 v2, 0x1

    .line 26
    goto :goto_0

    .line 27
    :cond_0
    const/4 v2, 0x0

    .line 28
    :goto_0
    iput-boolean v2, p0, LP0/p;->t:Z

    .line 29
    .line 30
    const-wide/16 v4, 0x0

    .line 31
    .line 32
    cmp-long v2, p1, v4

    .line 33
    .line 34
    if-nez v2, :cond_2

    .line 35
    .line 36
    iget p1, p0, LP0/p;->k:I

    .line 37
    .line 38
    const/4 p2, 0x3

    .line 39
    if-eq p1, p2, :cond_1

    .line 40
    .line 41
    iput v0, p0, LP0/p;->k:I

    .line 42
    .line 43
    iput v0, p0, LP0/p;->n:I

    .line 44
    .line 45
    goto :goto_4

    .line 46
    :cond_1
    iget-object p1, p0, LP0/p;->h:LP0/r;

    .line 47
    .line 48
    iget-object p2, p1, LP0/r;->a:Ljava/util/ArrayList;

    .line 49
    .line 50
    invoke-virtual {p2}, Ljava/util/ArrayList;->clear()V

    .line 51
    .line 52
    .line 53
    iput v0, p1, LP0/r;->b:I

    .line 54
    .line 55
    iget-object p1, p0, LP0/p;->i:Ljava/util/ArrayList;

    .line 56
    .line 57
    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 58
    .line 59
    .line 60
    goto :goto_4

    .line 61
    :cond_2
    iget-object p1, p0, LP0/p;->A:[LP0/o;

    .line 62
    .line 63
    array-length p2, p1

    .line 64
    const/4 v2, 0x0

    .line 65
    :goto_1
    if-ge v2, p2, :cond_7

    .line 66
    .line 67
    aget-object v4, p1, v2

    .line 68
    .line 69
    iget-object v5, v4, LP0/o;->b:LP0/w;

    .line 70
    .line 71
    iget-object v6, v5, LP0/w;->f:[J

    .line 72
    .line 73
    invoke-static {v6, p3, p4, v0}, LY/x;->e([JJZ)I

    .line 74
    .line 75
    .line 76
    move-result v6

    .line 77
    :goto_2
    if-ltz v6, :cond_4

    .line 78
    .line 79
    iget-object v7, v5, LP0/w;->g:[I

    .line 80
    .line 81
    aget v7, v7, v6

    .line 82
    .line 83
    and-int/2addr v7, v3

    .line 84
    if-eqz v7, :cond_3

    .line 85
    .line 86
    goto :goto_3

    .line 87
    :cond_3
    add-int/lit8 v6, v6, -0x1

    .line 88
    .line 89
    goto :goto_2

    .line 90
    :cond_4
    const/4 v6, -0x1

    .line 91
    :goto_3
    if-ne v6, v1, :cond_5

    .line 92
    .line 93
    invoke-virtual {v5, p3, p4}, LP0/w;->a(J)I

    .line 94
    .line 95
    .line 96
    move-result v6

    .line 97
    :cond_5
    iput v6, v4, LP0/o;->e:I

    .line 98
    .line 99
    iget-object v4, v4, LP0/o;->d:Lv0/G;

    .line 100
    .line 101
    if-eqz v4, :cond_6

    .line 102
    .line 103
    iput-boolean v0, v4, Lv0/G;->b:Z

    .line 104
    .line 105
    iput v0, v4, Lv0/G;->c:I

    .line 106
    .line 107
    :cond_6
    add-int/lit8 v2, v2, 0x1

    .line 108
    .line 109
    goto :goto_1

    .line 110
    :cond_7
    :goto_4
    return-void
.end method

.method public final k()J
    .locals 2

    .line 1
    iget-wide v0, p0, LP0/p;->D:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public final l(Lv0/o;)Z
    .locals 3

    .line 1
    iget v0, p0, LP0/p;->b:I

    .line 2
    .line 3
    and-int/lit8 v0, v0, 0x2

    .line 4
    .line 5
    const/4 v1, 0x1

    .line 6
    const/4 v2, 0x0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    const/4 v0, 0x1

    .line 10
    goto :goto_0

    .line 11
    :cond_0
    const/4 v0, 0x0

    .line 12
    :goto_0
    invoke-static {p1, v2, v0}, LP0/s;->i(Lv0/o;ZZ)Lv0/D;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    if-eqz p1, :cond_1

    .line 17
    .line 18
    invoke-static {p1}, LG1/G;->o(Ljava/lang/Object;)LG1/Y;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    goto :goto_1

    .line 23
    :cond_1
    sget-object v0, LG1/G;->h:LG1/E;

    .line 24
    .line 25
    sget-object v0, LG1/Y;->k:LG1/Y;

    .line 26
    .line 27
    :goto_1
    iput-object v0, p0, LP0/p;->j:LG1/Y;

    .line 28
    .line 29
    if-nez p1, :cond_2

    .line 30
    .line 31
    goto :goto_2

    .line 32
    :cond_2
    const/4 v1, 0x0

    .line 33
    :goto_2
    return v1
.end method

.method public final m()Ljava/util/List;
    .locals 1

    .line 1
    iget-object v0, p0, LP0/p;->j:LG1/Y;

    .line 2
    .line 3
    return-object v0
.end method

.method public final n(J)V
    .locals 35

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    :goto_0
    const/16 v2, 0x8

    .line 4
    .line 5
    const/4 v4, 0x4

    .line 6
    const/16 v5, 0x10

    .line 7
    .line 8
    const/16 v6, 0xc

    .line 9
    .line 10
    const/4 v8, 0x1

    .line 11
    iget-object v9, v1, LP0/p;->g:Ljava/util/ArrayDeque;

    .line 12
    .line 13
    invoke-virtual {v9}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 14
    .line 15
    .line 16
    move-result v10

    .line 17
    if-nez v10, :cond_71

    .line 18
    .line 19
    invoke-virtual {v9}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object v10

    .line 23
    check-cast v10, LZ/b;

    .line 24
    .line 25
    iget-wide v10, v10, LZ/b;->i:J

    .line 26
    .line 27
    cmp-long v12, v10, p1

    .line 28
    .line 29
    if-nez v12, :cond_71

    .line 30
    .line 31
    invoke-virtual {v9}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v10

    .line 35
    move-object v11, v10

    .line 36
    check-cast v11, LZ/b;

    .line 37
    .line 38
    iget v10, v11, LZ/d;->h:I

    .line 39
    .line 40
    const v12, 0x6d6f6f76

    .line 41
    .line 42
    .line 43
    if-ne v10, v12, :cond_6f

    .line 44
    .line 45
    const v10, 0x6d657461

    .line 46
    .line 47
    .line 48
    invoke-virtual {v11, v10}, LZ/b;->e(I)LZ/b;

    .line 49
    .line 50
    .line 51
    move-result-object v12

    .line 52
    new-instance v13, Ljava/util/ArrayList;

    .line 53
    .line 54
    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 55
    .line 56
    .line 57
    const v14, 0x68646c72    # 4.3148E24f

    .line 58
    .line 59
    .line 60
    const v15, 0x64617461

    .line 61
    .line 62
    .line 63
    const v10, 0x696c7374

    .line 64
    .line 65
    .line 66
    const-wide/16 v19, 0x0

    .line 67
    .line 68
    move-object/from16 v17, v13

    .line 69
    .line 70
    iget v13, v1, LP0/p;->b:I

    .line 71
    .line 72
    if-eqz v12, :cond_12

    .line 73
    .line 74
    sget-object v18, LP0/h;->a:[B

    .line 75
    .line 76
    invoke-virtual {v12, v14}, LZ/b;->f(I)LZ/c;

    .line 77
    .line 78
    .line 79
    move-result-object v0

    .line 80
    const v14, 0x6b657973

    .line 81
    .line 82
    .line 83
    invoke-virtual {v12, v14}, LZ/b;->f(I)LZ/c;

    .line 84
    .line 85
    .line 86
    move-result-object v14

    .line 87
    invoke-virtual {v12, v10}, LZ/b;->f(I)LZ/c;

    .line 88
    .line 89
    .line 90
    move-result-object v12

    .line 91
    if-eqz v0, :cond_8

    .line 92
    .line 93
    if-eqz v14, :cond_8

    .line 94
    .line 95
    if-eqz v12, :cond_8

    .line 96
    .line 97
    iget-object v0, v0, LZ/c;->i:LY/q;

    .line 98
    .line 99
    invoke-virtual {v0, v5}, LY/q;->G(I)V

    .line 100
    .line 101
    .line 102
    invoke-virtual {v0}, LY/q;->h()I

    .line 103
    .line 104
    .line 105
    move-result v0

    .line 106
    const v10, 0x6d647461

    .line 107
    .line 108
    .line 109
    if-eq v0, v10, :cond_0

    .line 110
    .line 111
    goto/16 :goto_6

    .line 112
    .line 113
    :cond_0
    iget-object v0, v14, LZ/c;->i:LY/q;

    .line 114
    .line 115
    invoke-virtual {v0, v6}, LY/q;->G(I)V

    .line 116
    .line 117
    .line 118
    invoke-virtual {v0}, LY/q;->h()I

    .line 119
    .line 120
    .line 121
    move-result v10

    .line 122
    new-array v14, v10, [Ljava/lang/String;

    .line 123
    .line 124
    const/4 v6, 0x0

    .line 125
    :goto_1
    if-ge v6, v10, :cond_1

    .line 126
    .line 127
    invoke-virtual {v0}, LY/q;->h()I

    .line 128
    .line 129
    .line 130
    move-result v23

    .line 131
    invoke-virtual {v0, v4}, LY/q;->H(I)V

    .line 132
    .line 133
    .line 134
    add-int/lit8 v4, v23, -0x8

    .line 135
    .line 136
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 137
    .line 138
    invoke-virtual {v0, v4, v3}, LY/q;->s(ILjava/nio/charset/Charset;)Ljava/lang/String;

    .line 139
    .line 140
    .line 141
    move-result-object v3

    .line 142
    aput-object v3, v14, v6

    .line 143
    .line 144
    add-int/2addr v6, v8

    .line 145
    const/4 v4, 0x4

    .line 146
    goto :goto_1

    .line 147
    :cond_1
    iget-object v0, v12, LZ/c;->i:LY/q;

    .line 148
    .line 149
    invoke-virtual {v0, v2}, LY/q;->G(I)V

    .line 150
    .line 151
    .line 152
    new-instance v3, Ljava/util/ArrayList;

    .line 153
    .line 154
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 155
    .line 156
    .line 157
    :goto_2
    invoke-virtual {v0}, LY/q;->a()I

    .line 158
    .line 159
    .line 160
    move-result v4

    .line 161
    if-le v4, v2, :cond_6

    .line 162
    .line 163
    iget v4, v0, LY/q;->b:I

    .line 164
    .line 165
    invoke-virtual {v0}, LY/q;->h()I

    .line 166
    .line 167
    .line 168
    move-result v6

    .line 169
    invoke-virtual {v0}, LY/q;->h()I

    .line 170
    .line 171
    .line 172
    move-result v12

    .line 173
    sub-int/2addr v12, v8

    .line 174
    if-ltz v12, :cond_4

    .line 175
    .line 176
    if-ge v12, v10, :cond_4

    .line 177
    .line 178
    aget-object v12, v14, v12

    .line 179
    .line 180
    add-int v2, v4, v6

    .line 181
    .line 182
    :goto_3
    iget v8, v0, LY/q;->b:I

    .line 183
    .line 184
    if-ge v8, v2, :cond_3

    .line 185
    .line 186
    invoke-virtual {v0}, LY/q;->h()I

    .line 187
    .line 188
    .line 189
    move-result v26

    .line 190
    invoke-virtual {v0}, LY/q;->h()I

    .line 191
    .line 192
    .line 193
    move-result v7

    .line 194
    if-ne v7, v15, :cond_2

    .line 195
    .line 196
    invoke-virtual {v0}, LY/q;->h()I

    .line 197
    .line 198
    .line 199
    move-result v2

    .line 200
    invoke-virtual {v0}, LY/q;->h()I

    .line 201
    .line 202
    .line 203
    move-result v7

    .line 204
    add-int/lit8 v8, v26, -0x10

    .line 205
    .line 206
    new-array v5, v8, [B

    .line 207
    .line 208
    const/4 v15, 0x0

    .line 209
    invoke-virtual {v0, v5, v15, v8}, LY/q;->f([BII)V

    .line 210
    .line 211
    .line 212
    new-instance v8, LZ/a;

    .line 213
    .line 214
    invoke-direct {v8, v12, v5, v7, v2}, LZ/a;-><init>(Ljava/lang/String;[BII)V

    .line 215
    .line 216
    .line 217
    goto :goto_4

    .line 218
    :cond_2
    add-int v8, v8, v26

    .line 219
    .line 220
    invoke-virtual {v0, v8}, LY/q;->G(I)V

    .line 221
    .line 222
    .line 223
    const/16 v5, 0x10

    .line 224
    .line 225
    const v15, 0x64617461

    .line 226
    .line 227
    .line 228
    goto :goto_3

    .line 229
    :cond_3
    const/4 v8, 0x0

    .line 230
    :goto_4
    if-eqz v8, :cond_5

    .line 231
    .line 232
    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 233
    .line 234
    .line 235
    goto :goto_5

    .line 236
    :cond_4
    const-string v2, "Skipped metadata with unknown key index: "

    .line 237
    .line 238
    const-string v5, "BoxParsers"

    .line 239
    .line 240
    invoke-static {v12, v2, v5}, LE/h;->s(ILjava/lang/String;Ljava/lang/String;)V

    .line 241
    .line 242
    .line 243
    :cond_5
    :goto_5
    add-int/2addr v4, v6

    .line 244
    invoke-virtual {v0, v4}, LY/q;->G(I)V

    .line 245
    .line 246
    .line 247
    const/16 v2, 0x8

    .line 248
    .line 249
    const/16 v5, 0x10

    .line 250
    .line 251
    const/4 v8, 0x1

    .line 252
    const v15, 0x64617461

    .line 253
    .line 254
    .line 255
    goto :goto_2

    .line 256
    :cond_6
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    .line 257
    .line 258
    .line 259
    move-result v0

    .line 260
    if-eqz v0, :cond_7

    .line 261
    .line 262
    goto :goto_6

    .line 263
    :cond_7
    new-instance v0, LV/E;

    .line 264
    .line 265
    invoke-direct {v0, v3}, LV/E;-><init>(Ljava/util/List;)V

    .line 266
    .line 267
    .line 268
    goto :goto_7

    .line 269
    :cond_8
    :goto_6
    const/4 v0, 0x0

    .line 270
    :goto_7
    iget-boolean v2, v1, LP0/p;->x:Z

    .line 271
    .line 272
    if-eqz v2, :cond_f

    .line 273
    .line 274
    invoke-static {v0}, LY/l;->j(Ljava/lang/Object;)V

    .line 275
    .line 276
    .line 277
    const-string v2, "editable.tracks.samples.location"

    .line 278
    .line 279
    invoke-static {v0, v2}, LP0/s;->a(LV/E;Ljava/lang/String;)LZ/a;

    .line 280
    .line 281
    .line 282
    move-result-object v2

    .line 283
    if-eqz v2, :cond_9

    .line 284
    .line 285
    iget-object v2, v2, LZ/a;->h:[B

    .line 286
    .line 287
    const/4 v3, 0x0

    .line 288
    aget-byte v2, v2, v3

    .line 289
    .line 290
    if-nez v2, :cond_9

    .line 291
    .line 292
    iget-wide v2, v1, LP0/p;->w:J

    .line 293
    .line 294
    const-wide/16 v4, 0x10

    .line 295
    .line 296
    add-long/2addr v2, v4

    .line 297
    iput-wide v2, v1, LP0/p;->y:J

    .line 298
    .line 299
    :cond_9
    const-string v2, "editable.tracks.map"

    .line 300
    .line 301
    invoke-static {v0, v2}, LP0/s;->a(LV/E;Ljava/lang/String;)LZ/a;

    .line 302
    .line 303
    .line 304
    move-result-object v2

    .line 305
    invoke-static {v2}, LY/l;->j(Ljava/lang/Object;)V

    .line 306
    .line 307
    .line 308
    invoke-virtual {v2}, LZ/a;->d()Ljava/util/ArrayList;

    .line 309
    .line 310
    .line 311
    move-result-object v2

    .line 312
    new-instance v3, Ljava/util/ArrayList;

    .line 313
    .line 314
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 315
    .line 316
    .line 317
    move-result v4

    .line 318
    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 319
    .line 320
    .line 321
    const/4 v4, 0x0

    .line 322
    :goto_8
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 323
    .line 324
    .line 325
    move-result v5

    .line 326
    if-ge v4, v5, :cond_e

    .line 327
    .line 328
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 329
    .line 330
    .line 331
    move-result-object v5

    .line 332
    check-cast v5, Ljava/lang/Integer;

    .line 333
    .line 334
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 335
    .line 336
    .line 337
    move-result v5

    .line 338
    if-eqz v5, :cond_d

    .line 339
    .line 340
    const/4 v6, 0x1

    .line 341
    if-eq v5, v6, :cond_c

    .line 342
    .line 343
    const/4 v7, 0x2

    .line 344
    if-eq v5, v7, :cond_b

    .line 345
    .line 346
    const/4 v7, 0x3

    .line 347
    if-eq v5, v7, :cond_a

    .line 348
    .line 349
    const/4 v5, 0x0

    .line 350
    goto :goto_9

    .line 351
    :cond_a
    const/4 v5, 0x4

    .line 352
    goto :goto_9

    .line 353
    :cond_b
    const/4 v5, 0x3

    .line 354
    goto :goto_9

    .line 355
    :cond_c
    const/4 v5, 0x2

    .line 356
    goto :goto_9

    .line 357
    :cond_d
    const/4 v6, 0x1

    .line 358
    const/4 v5, 0x1

    .line 359
    :goto_9
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 360
    .line 361
    .line 362
    move-result-object v5

    .line 363
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 364
    .line 365
    .line 366
    add-int/2addr v4, v6

    .line 367
    goto :goto_8

    .line 368
    :cond_e
    const/4 v2, 0x1

    .line 369
    goto :goto_b

    .line 370
    :cond_f
    if-nez v0, :cond_11

    .line 371
    .line 372
    :cond_10
    const/4 v2, 0x1

    .line 373
    goto :goto_a

    .line 374
    :cond_11
    and-int/lit8 v2, v13, 0x40

    .line 375
    .line 376
    if-eqz v2, :cond_10

    .line 377
    .line 378
    const-string v2, "editable.tracks.offset"

    .line 379
    .line 380
    invoke-static {v0, v2}, LP0/s;->a(LV/E;Ljava/lang/String;)LZ/a;

    .line 381
    .line 382
    .line 383
    move-result-object v2

    .line 384
    if-eqz v2, :cond_10

    .line 385
    .line 386
    new-instance v3, LY/q;

    .line 387
    .line 388
    iget-object v2, v2, LZ/a;->h:[B

    .line 389
    .line 390
    invoke-direct {v3, v2}, LY/q;-><init>([B)V

    .line 391
    .line 392
    .line 393
    invoke-virtual {v3}, LY/q;->z()J

    .line 394
    .line 395
    .line 396
    move-result-wide v2

    .line 397
    cmp-long v4, v2, v19

    .line 398
    .line 399
    if-lez v4, :cond_10

    .line 400
    .line 401
    iput-wide v2, v1, LP0/p;->w:J

    .line 402
    .line 403
    const/4 v2, 0x1

    .line 404
    iput-boolean v2, v1, LP0/p;->v:Z

    .line 405
    .line 406
    move-object v5, v1

    .line 407
    move-object/from16 v29, v9

    .line 408
    .line 409
    const/4 v4, 0x3

    .line 410
    const/4 v12, 0x1

    .line 411
    const/16 v27, 0x10

    .line 412
    .line 413
    goto/16 :goto_42

    .line 414
    .line 415
    :goto_a
    move-object/from16 v3, v17

    .line 416
    .line 417
    goto :goto_b

    .line 418
    :cond_12
    const/4 v2, 0x1

    .line 419
    move-object/from16 v3, v17

    .line 420
    .line 421
    const/4 v0, 0x0

    .line 422
    :goto_b
    new-instance v4, Ljava/util/ArrayList;

    .line 423
    .line 424
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 425
    .line 426
    .line 427
    iget v5, v1, LP0/p;->E:I

    .line 428
    .line 429
    if-ne v5, v2, :cond_13

    .line 430
    .line 431
    const/16 v17, 0x1

    .line 432
    .line 433
    goto :goto_c

    .line 434
    :cond_13
    const/16 v17, 0x0

    .line 435
    .line 436
    :goto_c
    new-instance v2, Lv0/u;

    .line 437
    .line 438
    invoke-direct {v2}, Lv0/u;-><init>()V

    .line 439
    .line 440
    .line 441
    const v5, 0x75647461

    .line 442
    .line 443
    .line 444
    invoke-virtual {v11, v5}, LZ/b;->f(I)LZ/c;

    .line 445
    .line 446
    .line 447
    move-result-object v5

    .line 448
    if-eqz v5, :cond_52

    .line 449
    .line 450
    sget-object v7, LP0/h;->a:[B

    .line 451
    .line 452
    iget-object v5, v5, LZ/c;->i:LY/q;

    .line 453
    .line 454
    const/16 v7, 0x8

    .line 455
    .line 456
    invoke-virtual {v5, v7}, LY/q;->G(I)V

    .line 457
    .line 458
    .line 459
    new-instance v8, LV/E;

    .line 460
    .line 461
    const/4 v10, 0x0

    .line 462
    new-array v12, v10, [LV/D;

    .line 463
    .line 464
    invoke-direct {v8, v12}, LV/E;-><init>([LV/D;)V

    .line 465
    .line 466
    .line 467
    :goto_d
    invoke-virtual {v5}, LY/q;->a()I

    .line 468
    .line 469
    .line 470
    move-result v10

    .line 471
    if-lt v10, v7, :cond_51

    .line 472
    .line 473
    iget v10, v5, LY/q;->b:I

    .line 474
    .line 475
    invoke-virtual {v5}, LY/q;->h()I

    .line 476
    .line 477
    .line 478
    move-result v12

    .line 479
    invoke-virtual {v5}, LY/q;->h()I

    .line 480
    .line 481
    .line 482
    move-result v14

    .line 483
    const v15, 0x6d657461

    .line 484
    .line 485
    .line 486
    if-ne v14, v15, :cond_40

    .line 487
    .line 488
    invoke-virtual {v5, v10}, LY/q;->G(I)V

    .line 489
    .line 490
    .line 491
    add-int v14, v10, v12

    .line 492
    .line 493
    invoke-virtual {v5, v7}, LY/q;->H(I)V

    .line 494
    .line 495
    .line 496
    iget v7, v5, LY/q;->b:I

    .line 497
    .line 498
    const/4 v15, 0x4

    .line 499
    invoke-virtual {v5, v15}, LY/q;->H(I)V

    .line 500
    .line 501
    .line 502
    invoke-virtual {v5}, LY/q;->h()I

    .line 503
    .line 504
    .line 505
    move-result v6

    .line 506
    move-object/from16 v29, v9

    .line 507
    .line 508
    const v9, 0x68646c72    # 4.3148E24f

    .line 509
    .line 510
    .line 511
    if-eq v6, v9, :cond_14

    .line 512
    .line 513
    add-int/2addr v7, v15

    .line 514
    :cond_14
    invoke-virtual {v5, v7}, LY/q;->G(I)V

    .line 515
    .line 516
    .line 517
    :goto_e
    iget v6, v5, LY/q;->b:I

    .line 518
    .line 519
    if-ge v6, v14, :cond_3f

    .line 520
    .line 521
    invoke-virtual {v5}, LY/q;->h()I

    .line 522
    .line 523
    .line 524
    move-result v7

    .line 525
    invoke-virtual {v5}, LY/q;->h()I

    .line 526
    .line 527
    .line 528
    move-result v15

    .line 529
    const v9, 0x696c7374

    .line 530
    .line 531
    .line 532
    if-ne v15, v9, :cond_3e

    .line 533
    .line 534
    invoke-virtual {v5, v6}, LY/q;->G(I)V

    .line 535
    .line 536
    .line 537
    add-int/2addr v6, v7

    .line 538
    const/16 v7, 0x8

    .line 539
    .line 540
    invoke-virtual {v5, v7}, LY/q;->H(I)V

    .line 541
    .line 542
    .line 543
    new-instance v7, Ljava/util/ArrayList;

    .line 544
    .line 545
    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 546
    .line 547
    .line 548
    :goto_f
    iget v14, v5, LY/q;->b:I

    .line 549
    .line 550
    if-ge v14, v6, :cond_3c

    .line 551
    .line 552
    const-string v15, "Skipped unknown metadata entry: "

    .line 553
    .line 554
    invoke-virtual {v5}, LY/q;->h()I

    .line 555
    .line 556
    .line 557
    move-result v22

    .line 558
    add-int v14, v22, v14

    .line 559
    .line 560
    invoke-virtual {v5}, LY/q;->h()I

    .line 561
    .line 562
    .line 563
    move-result v9

    .line 564
    move/from16 v30, v6

    .line 565
    .line 566
    shr-int/lit8 v6, v9, 0x18

    .line 567
    .line 568
    and-int/lit16 v6, v6, 0xff

    .line 569
    .line 570
    move-object/from16 v31, v4

    .line 571
    .line 572
    const/16 v4, 0xa9

    .line 573
    .line 574
    move-object/from16 v32, v0

    .line 575
    .line 576
    const-string v0, "MetadataUtil"

    .line 577
    .line 578
    move-object/from16 v33, v3

    .line 579
    .line 580
    const-string v3, "TCON"

    .line 581
    .line 582
    if-eq v6, v4, :cond_15

    .line 583
    .line 584
    const/16 v4, 0xfd

    .line 585
    .line 586
    if-ne v6, v4, :cond_16

    .line 587
    .line 588
    :cond_15
    const v1, 0x64617461

    .line 589
    .line 590
    .line 591
    goto/16 :goto_16

    .line 592
    .line 593
    :cond_16
    const v4, 0x676e7265

    .line 594
    .line 595
    .line 596
    if-ne v9, v4, :cond_18

    .line 597
    .line 598
    :try_start_0
    invoke-static {v5}, LP0/s;->f(LY/q;)I

    .line 599
    .line 600
    .line 601
    move-result v4

    .line 602
    const/4 v6, 0x1

    .line 603
    sub-int/2addr v4, v6

    .line 604
    invoke-static {v4}, LJ0/j;->a(I)Ljava/lang/String;

    .line 605
    .line 606
    .line 607
    move-result-object v4

    .line 608
    if-eqz v4, :cond_17

    .line 609
    .line 610
    new-instance v0, LJ0/n;

    .line 611
    .line 612
    invoke-static {v4}, LG1/G;->o(Ljava/lang/Object;)LG1/Y;

    .line 613
    .line 614
    .line 615
    move-result-object v4

    .line 616
    const/4 v6, 0x0

    .line 617
    invoke-direct {v0, v3, v6, v4}, LJ0/n;-><init>(Ljava/lang/String;Ljava/lang/String;LG1/Y;)V

    .line 618
    .line 619
    .line 620
    goto :goto_10

    .line 621
    :cond_17
    const/4 v6, 0x0

    .line 622
    const-string v3, "Failed to parse standard genre code"

    .line 623
    .line 624
    invoke-static {v0, v3}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 625
    .line 626
    .line 627
    move-object v0, v6

    .line 628
    :goto_10
    invoke-virtual {v5, v14}, LY/q;->G(I)V

    .line 629
    .line 630
    .line 631
    const v1, 0x64617461

    .line 632
    .line 633
    .line 634
    goto/16 :goto_1a

    .line 635
    .line 636
    :cond_18
    const/4 v6, 0x0

    .line 637
    const v3, 0x6469736b

    .line 638
    .line 639
    .line 640
    if-ne v9, v3, :cond_19

    .line 641
    .line 642
    :try_start_1
    const-string v0, "TPOS"

    .line 643
    .line 644
    invoke-static {v9, v5, v0}, LP0/s;->e(ILY/q;Ljava/lang/String;)LJ0/n;

    .line 645
    .line 646
    .line 647
    move-result-object v0

    .line 648
    goto :goto_10

    .line 649
    :catchall_0
    move-exception v0

    .line 650
    goto/16 :goto_1b

    .line 651
    .line 652
    :cond_19
    const v3, 0x74726b6e

    .line 653
    .line 654
    .line 655
    if-ne v9, v3, :cond_1a

    .line 656
    .line 657
    const-string v0, "TRCK"

    .line 658
    .line 659
    invoke-static {v9, v5, v0}, LP0/s;->e(ILY/q;Ljava/lang/String;)LJ0/n;

    .line 660
    .line 661
    .line 662
    move-result-object v0

    .line 663
    goto :goto_10

    .line 664
    :cond_1a
    const v3, 0x746d706f

    .line 665
    .line 666
    .line 667
    if-ne v9, v3, :cond_1b

    .line 668
    .line 669
    const-string v0, "TBPM"

    .line 670
    .line 671
    const/4 v3, 0x1

    .line 672
    const/4 v4, 0x0

    .line 673
    invoke-static {v9, v0, v5, v3, v4}, LP0/s;->g(ILjava/lang/String;LY/q;ZZ)LJ0/i;

    .line 674
    .line 675
    .line 676
    move-result-object v0

    .line 677
    goto :goto_10

    .line 678
    :cond_1b
    const v3, 0x6370696c

    .line 679
    .line 680
    .line 681
    if-ne v9, v3, :cond_1c

    .line 682
    .line 683
    const-string v0, "TCMP"

    .line 684
    .line 685
    const/4 v3, 0x1

    .line 686
    invoke-static {v9, v0, v5, v3, v3}, LP0/s;->g(ILjava/lang/String;LY/q;ZZ)LJ0/i;

    .line 687
    .line 688
    .line 689
    move-result-object v0

    .line 690
    goto :goto_10

    .line 691
    :cond_1c
    const v3, 0x636f7672

    .line 692
    .line 693
    .line 694
    if-ne v9, v3, :cond_1d

    .line 695
    .line 696
    invoke-static {v5}, LP0/s;->d(LY/q;)LJ0/a;

    .line 697
    .line 698
    .line 699
    move-result-object v0

    .line 700
    goto :goto_10

    .line 701
    :cond_1d
    const v3, 0x61415254

    .line 702
    .line 703
    .line 704
    if-ne v9, v3, :cond_1e

    .line 705
    .line 706
    const-string v0, "TPE2"

    .line 707
    .line 708
    invoke-static {v9, v5, v0}, LP0/s;->h(ILY/q;Ljava/lang/String;)LJ0/n;

    .line 709
    .line 710
    .line 711
    move-result-object v0

    .line 712
    goto :goto_10

    .line 713
    :cond_1e
    const v3, 0x736f6e6d

    .line 714
    .line 715
    .line 716
    if-ne v9, v3, :cond_1f

    .line 717
    .line 718
    const-string v0, "TSOT"

    .line 719
    .line 720
    invoke-static {v9, v5, v0}, LP0/s;->h(ILY/q;Ljava/lang/String;)LJ0/n;

    .line 721
    .line 722
    .line 723
    move-result-object v0

    .line 724
    goto :goto_10

    .line 725
    :cond_1f
    const v3, 0x736f616c

    .line 726
    .line 727
    .line 728
    if-ne v9, v3, :cond_20

    .line 729
    .line 730
    const-string v0, "TSOA"

    .line 731
    .line 732
    invoke-static {v9, v5, v0}, LP0/s;->h(ILY/q;Ljava/lang/String;)LJ0/n;

    .line 733
    .line 734
    .line 735
    move-result-object v0

    .line 736
    goto :goto_10

    .line 737
    :cond_20
    const v3, 0x736f6172

    .line 738
    .line 739
    .line 740
    if-ne v9, v3, :cond_21

    .line 741
    .line 742
    const-string v0, "TSOP"

    .line 743
    .line 744
    invoke-static {v9, v5, v0}, LP0/s;->h(ILY/q;Ljava/lang/String;)LJ0/n;

    .line 745
    .line 746
    .line 747
    move-result-object v0

    .line 748
    goto :goto_10

    .line 749
    :cond_21
    const v3, 0x736f6161

    .line 750
    .line 751
    .line 752
    if-ne v9, v3, :cond_22

    .line 753
    .line 754
    const-string v0, "TSO2"

    .line 755
    .line 756
    invoke-static {v9, v5, v0}, LP0/s;->h(ILY/q;Ljava/lang/String;)LJ0/n;

    .line 757
    .line 758
    .line 759
    move-result-object v0

    .line 760
    goto/16 :goto_10

    .line 761
    .line 762
    :cond_22
    const v3, 0x736f636f

    .line 763
    .line 764
    .line 765
    if-ne v9, v3, :cond_23

    .line 766
    .line 767
    const-string v0, "TSOC"

    .line 768
    .line 769
    invoke-static {v9, v5, v0}, LP0/s;->h(ILY/q;Ljava/lang/String;)LJ0/n;

    .line 770
    .line 771
    .line 772
    move-result-object v0

    .line 773
    goto/16 :goto_10

    .line 774
    .line 775
    :cond_23
    const v3, 0x72746e67

    .line 776
    .line 777
    .line 778
    if-ne v9, v3, :cond_24

    .line 779
    .line 780
    const-string v0, "ITUNESADVISORY"

    .line 781
    .line 782
    const/4 v3, 0x0

    .line 783
    invoke-static {v9, v0, v5, v3, v3}, LP0/s;->g(ILjava/lang/String;LY/q;ZZ)LJ0/i;

    .line 784
    .line 785
    .line 786
    move-result-object v0

    .line 787
    goto/16 :goto_10

    .line 788
    .line 789
    :cond_24
    const v3, 0x70676170

    .line 790
    .line 791
    .line 792
    if-ne v9, v3, :cond_25

    .line 793
    .line 794
    const-string v0, "ITUNESGAPLESS"

    .line 795
    .line 796
    const/4 v3, 0x1

    .line 797
    const/4 v4, 0x0

    .line 798
    invoke-static {v9, v0, v5, v4, v3}, LP0/s;->g(ILjava/lang/String;LY/q;ZZ)LJ0/i;

    .line 799
    .line 800
    .line 801
    move-result-object v0

    .line 802
    goto/16 :goto_10

    .line 803
    .line 804
    :cond_25
    const v3, 0x736f736e

    .line 805
    .line 806
    .line 807
    if-ne v9, v3, :cond_26

    .line 808
    .line 809
    const-string v0, "TVSHOWSORT"

    .line 810
    .line 811
    invoke-static {v9, v5, v0}, LP0/s;->h(ILY/q;Ljava/lang/String;)LJ0/n;

    .line 812
    .line 813
    .line 814
    move-result-object v0

    .line 815
    goto/16 :goto_10

    .line 816
    .line 817
    :cond_26
    const v3, 0x74767368

    .line 818
    .line 819
    .line 820
    if-ne v9, v3, :cond_27

    .line 821
    .line 822
    const-string v0, "TVSHOW"

    .line 823
    .line 824
    invoke-static {v9, v5, v0}, LP0/s;->h(ILY/q;Ljava/lang/String;)LJ0/n;

    .line 825
    .line 826
    .line 827
    move-result-object v0

    .line 828
    goto/16 :goto_10

    .line 829
    .line 830
    :cond_27
    const v3, 0x2d2d2d2d

    .line 831
    .line 832
    .line 833
    if-ne v9, v3, :cond_2e

    .line 834
    .line 835
    move-object v4, v6

    .line 836
    move-object v9, v4

    .line 837
    const/4 v0, -0x1

    .line 838
    const/4 v3, -0x1

    .line 839
    :goto_11
    iget v15, v5, LY/q;->b:I

    .line 840
    .line 841
    if-ge v15, v14, :cond_2b

    .line 842
    .line 843
    invoke-virtual {v5}, LY/q;->h()I

    .line 844
    .line 845
    .line 846
    move-result v21

    .line 847
    invoke-virtual {v5}, LY/q;->h()I

    .line 848
    .line 849
    .line 850
    move-result v6

    .line 851
    move/from16 v34, v15

    .line 852
    .line 853
    const/4 v15, 0x4

    .line 854
    invoke-virtual {v5, v15}, LY/q;->H(I)V

    .line 855
    .line 856
    .line 857
    const v15, 0x6d65616e

    .line 858
    .line 859
    .line 860
    if-ne v6, v15, :cond_28

    .line 861
    .line 862
    const/16 v15, 0xc

    .line 863
    .line 864
    add-int/lit8 v4, v21, -0xc

    .line 865
    .line 866
    invoke-virtual {v5, v4}, LY/q;->q(I)Ljava/lang/String;

    .line 867
    .line 868
    .line 869
    move-result-object v4

    .line 870
    :goto_12
    const v1, 0x64617461

    .line 871
    .line 872
    .line 873
    goto :goto_13

    .line 874
    :cond_28
    const/16 v15, 0xc

    .line 875
    .line 876
    const v1, 0x6e616d65

    .line 877
    .line 878
    .line 879
    if-ne v6, v1, :cond_29

    .line 880
    .line 881
    add-int/lit8 v1, v21, -0xc

    .line 882
    .line 883
    invoke-virtual {v5, v1}, LY/q;->q(I)Ljava/lang/String;

    .line 884
    .line 885
    .line 886
    move-result-object v9

    .line 887
    goto :goto_12

    .line 888
    :cond_29
    const v1, 0x64617461

    .line 889
    .line 890
    .line 891
    if-ne v6, v1, :cond_2a

    .line 892
    .line 893
    move/from16 v3, v21

    .line 894
    .line 895
    move/from16 v0, v34

    .line 896
    .line 897
    :cond_2a
    add-int/lit8 v6, v21, -0xc

    .line 898
    .line 899
    invoke-virtual {v5, v6}, LY/q;->H(I)V

    .line 900
    .line 901
    .line 902
    :goto_13
    const/4 v6, 0x0

    .line 903
    move-object/from16 v1, p0

    .line 904
    .line 905
    goto :goto_11

    .line 906
    :cond_2b
    const v1, 0x64617461

    .line 907
    .line 908
    .line 909
    if-eqz v4, :cond_2d

    .line 910
    .line 911
    if-eqz v9, :cond_2d

    .line 912
    .line 913
    const/4 v6, -0x1

    .line 914
    if-ne v0, v6, :cond_2c

    .line 915
    .line 916
    goto :goto_14

    .line 917
    :cond_2c
    invoke-virtual {v5, v0}, LY/q;->G(I)V

    .line 918
    .line 919
    .line 920
    const/16 v0, 0x10

    .line 921
    .line 922
    invoke-virtual {v5, v0}, LY/q;->H(I)V

    .line 923
    .line 924
    .line 925
    sub-int/2addr v3, v0

    .line 926
    invoke-virtual {v5, v3}, LY/q;->q(I)Ljava/lang/String;

    .line 927
    .line 928
    .line 929
    move-result-object v0

    .line 930
    new-instance v3, LJ0/k;

    .line 931
    .line 932
    invoke-direct {v3, v4, v9, v0}, LJ0/k;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 933
    .line 934
    .line 935
    move-object v0, v3

    .line 936
    goto :goto_15

    .line 937
    :cond_2d
    :goto_14
    const/4 v0, 0x0

    .line 938
    :goto_15
    invoke-virtual {v5, v14}, LY/q;->G(I)V

    .line 939
    .line 940
    .line 941
    goto/16 :goto_1a

    .line 942
    .line 943
    :cond_2e
    const v1, 0x64617461

    .line 944
    .line 945
    .line 946
    goto/16 :goto_17

    .line 947
    .line 948
    :goto_16
    const v4, 0xffffff

    .line 949
    .line 950
    .line 951
    and-int/2addr v4, v9

    .line 952
    const v6, 0x636d74

    .line 953
    .line 954
    .line 955
    if-ne v4, v6, :cond_2f

    .line 956
    .line 957
    :try_start_2
    invoke-static {v9, v5}, LP0/s;->c(ILY/q;)LJ0/e;

    .line 958
    .line 959
    .line 960
    move-result-object v0

    .line 961
    goto :goto_15

    .line 962
    :cond_2f
    const v6, 0x6e616d

    .line 963
    .line 964
    .line 965
    if-eq v4, v6, :cond_3a

    .line 966
    .line 967
    const v6, 0x74726b

    .line 968
    .line 969
    .line 970
    if-ne v4, v6, :cond_30

    .line 971
    .line 972
    goto/16 :goto_19

    .line 973
    .line 974
    :cond_30
    const v6, 0x636f6d

    .line 975
    .line 976
    .line 977
    if-eq v4, v6, :cond_39

    .line 978
    .line 979
    const v6, 0x777274

    .line 980
    .line 981
    .line 982
    if-ne v4, v6, :cond_31

    .line 983
    .line 984
    goto/16 :goto_18

    .line 985
    .line 986
    :cond_31
    const v6, 0x646179

    .line 987
    .line 988
    .line 989
    if-ne v4, v6, :cond_32

    .line 990
    .line 991
    const-string v0, "TDRC"

    .line 992
    .line 993
    invoke-static {v9, v5, v0}, LP0/s;->h(ILY/q;Ljava/lang/String;)LJ0/n;

    .line 994
    .line 995
    .line 996
    move-result-object v0

    .line 997
    goto :goto_15

    .line 998
    :cond_32
    const v6, 0x415254

    .line 999
    .line 1000
    .line 1001
    if-ne v4, v6, :cond_33

    .line 1002
    .line 1003
    const-string v0, "TPE1"

    .line 1004
    .line 1005
    invoke-static {v9, v5, v0}, LP0/s;->h(ILY/q;Ljava/lang/String;)LJ0/n;

    .line 1006
    .line 1007
    .line 1008
    move-result-object v0

    .line 1009
    goto :goto_15

    .line 1010
    :cond_33
    const v6, 0x746f6f

    .line 1011
    .line 1012
    .line 1013
    if-ne v4, v6, :cond_34

    .line 1014
    .line 1015
    const-string v0, "TSSE"

    .line 1016
    .line 1017
    invoke-static {v9, v5, v0}, LP0/s;->h(ILY/q;Ljava/lang/String;)LJ0/n;

    .line 1018
    .line 1019
    .line 1020
    move-result-object v0

    .line 1021
    goto :goto_15

    .line 1022
    :cond_34
    const v6, 0x616c62

    .line 1023
    .line 1024
    .line 1025
    if-ne v4, v6, :cond_35

    .line 1026
    .line 1027
    const-string v0, "TALB"

    .line 1028
    .line 1029
    invoke-static {v9, v5, v0}, LP0/s;->h(ILY/q;Ljava/lang/String;)LJ0/n;

    .line 1030
    .line 1031
    .line 1032
    move-result-object v0

    .line 1033
    goto :goto_15

    .line 1034
    :cond_35
    const v6, 0x6c7972

    .line 1035
    .line 1036
    .line 1037
    if-ne v4, v6, :cond_36

    .line 1038
    .line 1039
    const-string v0, "USLT"

    .line 1040
    .line 1041
    invoke-static {v9, v5, v0}, LP0/s;->h(ILY/q;Ljava/lang/String;)LJ0/n;

    .line 1042
    .line 1043
    .line 1044
    move-result-object v0

    .line 1045
    goto :goto_15

    .line 1046
    :cond_36
    const v6, 0x67656e

    .line 1047
    .line 1048
    .line 1049
    if-ne v4, v6, :cond_37

    .line 1050
    .line 1051
    invoke-static {v9, v5, v3}, LP0/s;->h(ILY/q;Ljava/lang/String;)LJ0/n;

    .line 1052
    .line 1053
    .line 1054
    move-result-object v0

    .line 1055
    goto :goto_15

    .line 1056
    :cond_37
    const v3, 0x677270

    .line 1057
    .line 1058
    .line 1059
    if-ne v4, v3, :cond_38

    .line 1060
    .line 1061
    const-string v0, "TIT1"

    .line 1062
    .line 1063
    invoke-static {v9, v5, v0}, LP0/s;->h(ILY/q;Ljava/lang/String;)LJ0/n;

    .line 1064
    .line 1065
    .line 1066
    move-result-object v0

    .line 1067
    goto/16 :goto_15

    .line 1068
    .line 1069
    :cond_38
    :goto_17
    new-instance v3, Ljava/lang/StringBuilder;

    .line 1070
    .line 1071
    invoke-direct {v3, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1072
    .line 1073
    .line 1074
    invoke-static {v9}, LZ/d;->c(I)Ljava/lang/String;

    .line 1075
    .line 1076
    .line 1077
    move-result-object v4

    .line 1078
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1079
    .line 1080
    .line 1081
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1082
    .line 1083
    .line 1084
    move-result-object v3

    .line 1085
    invoke-static {v0, v3}, LY/l;->m(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1086
    .line 1087
    .line 1088
    invoke-virtual {v5, v14}, LY/q;->G(I)V

    .line 1089
    .line 1090
    .line 1091
    const/4 v0, 0x0

    .line 1092
    goto :goto_1a

    .line 1093
    :cond_39
    :goto_18
    :try_start_3
    const-string v0, "TCOM"

    .line 1094
    .line 1095
    invoke-static {v9, v5, v0}, LP0/s;->h(ILY/q;Ljava/lang/String;)LJ0/n;

    .line 1096
    .line 1097
    .line 1098
    move-result-object v0

    .line 1099
    goto/16 :goto_15

    .line 1100
    .line 1101
    :cond_3a
    :goto_19
    const-string v0, "TIT2"

    .line 1102
    .line 1103
    invoke-static {v9, v5, v0}, LP0/s;->h(ILY/q;Ljava/lang/String;)LJ0/n;

    .line 1104
    .line 1105
    .line 1106
    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1107
    goto/16 :goto_15

    .line 1108
    .line 1109
    :goto_1a
    if-eqz v0, :cond_3b

    .line 1110
    .line 1111
    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1112
    .line 1113
    .line 1114
    :cond_3b
    move-object/from16 v1, p0

    .line 1115
    .line 1116
    move/from16 v6, v30

    .line 1117
    .line 1118
    move-object/from16 v4, v31

    .line 1119
    .line 1120
    move-object/from16 v0, v32

    .line 1121
    .line 1122
    move-object/from16 v3, v33

    .line 1123
    .line 1124
    const v9, 0x696c7374

    .line 1125
    .line 1126
    .line 1127
    goto/16 :goto_f

    .line 1128
    .line 1129
    :goto_1b
    invoke-virtual {v5, v14}, LY/q;->G(I)V

    .line 1130
    .line 1131
    .line 1132
    throw v0

    .line 1133
    :cond_3c
    move-object/from16 v32, v0

    .line 1134
    .line 1135
    move-object/from16 v33, v3

    .line 1136
    .line 1137
    move-object/from16 v31, v4

    .line 1138
    .line 1139
    const v1, 0x64617461

    .line 1140
    .line 1141
    .line 1142
    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    .line 1143
    .line 1144
    .line 1145
    move-result v0

    .line 1146
    if-eqz v0, :cond_3d

    .line 1147
    .line 1148
    const/4 v0, 0x0

    .line 1149
    goto :goto_1c

    .line 1150
    :cond_3d
    new-instance v0, LV/E;

    .line 1151
    .line 1152
    invoke-direct {v0, v7}, LV/E;-><init>(Ljava/util/List;)V

    .line 1153
    .line 1154
    .line 1155
    :goto_1c
    move-object v6, v0

    .line 1156
    const/4 v0, 0x0

    .line 1157
    goto :goto_1d

    .line 1158
    :cond_3e
    move-object/from16 v32, v0

    .line 1159
    .line 1160
    move-object/from16 v33, v3

    .line 1161
    .line 1162
    move-object/from16 v31, v4

    .line 1163
    .line 1164
    const/4 v0, 0x0

    .line 1165
    const v1, 0x64617461

    .line 1166
    .line 1167
    .line 1168
    add-int/2addr v6, v7

    .line 1169
    invoke-virtual {v5, v6}, LY/q;->G(I)V

    .line 1170
    .line 1171
    .line 1172
    move-object/from16 v1, p0

    .line 1173
    .line 1174
    move-object/from16 v0, v32

    .line 1175
    .line 1176
    const v9, 0x68646c72    # 4.3148E24f

    .line 1177
    .line 1178
    .line 1179
    goto/16 :goto_e

    .line 1180
    .line 1181
    :cond_3f
    move-object/from16 v32, v0

    .line 1182
    .line 1183
    move-object/from16 v33, v3

    .line 1184
    .line 1185
    move-object/from16 v31, v4

    .line 1186
    .line 1187
    const/4 v0, 0x0

    .line 1188
    const v1, 0x64617461

    .line 1189
    .line 1190
    .line 1191
    move-object v6, v0

    .line 1192
    :goto_1d
    invoke-virtual {v8, v6}, LV/E;->e(LV/E;)LV/E;

    .line 1193
    .line 1194
    .line 1195
    move-result-object v3

    .line 1196
    move-object v8, v3

    .line 1197
    const/16 v9, 0xc

    .line 1198
    .line 1199
    goto/16 :goto_28

    .line 1200
    .line 1201
    :cond_40
    move-object/from16 v32, v0

    .line 1202
    .line 1203
    move-object/from16 v33, v3

    .line 1204
    .line 1205
    move-object/from16 v31, v4

    .line 1206
    .line 1207
    move-object/from16 v29, v9

    .line 1208
    .line 1209
    const/4 v0, 0x0

    .line 1210
    const v1, 0x64617461

    .line 1211
    .line 1212
    .line 1213
    const v3, 0x736d7461

    .line 1214
    .line 1215
    .line 1216
    if-ne v14, v3, :cond_4f

    .line 1217
    .line 1218
    invoke-virtual {v5, v10}, LY/q;->G(I)V

    .line 1219
    .line 1220
    .line 1221
    add-int v3, v10, v12

    .line 1222
    .line 1223
    const/16 v4, 0xc

    .line 1224
    .line 1225
    invoke-virtual {v5, v4}, LY/q;->H(I)V

    .line 1226
    .line 1227
    .line 1228
    :goto_1e
    iget v4, v5, LY/q;->b:I

    .line 1229
    .line 1230
    if-ge v4, v3, :cond_4e

    .line 1231
    .line 1232
    invoke-virtual {v5}, LY/q;->h()I

    .line 1233
    .line 1234
    .line 1235
    move-result v6

    .line 1236
    invoke-virtual {v5}, LY/q;->h()I

    .line 1237
    .line 1238
    .line 1239
    move-result v7

    .line 1240
    const v9, 0x73617574

    .line 1241
    .line 1242
    .line 1243
    if-ne v7, v9, :cond_4d

    .line 1244
    .line 1245
    const/16 v7, 0x10

    .line 1246
    .line 1247
    if-ge v6, v7, :cond_41

    .line 1248
    .line 1249
    move-object v6, v0

    .line 1250
    const/16 v9, 0xc

    .line 1251
    .line 1252
    goto/16 :goto_25

    .line 1253
    .line 1254
    :cond_41
    const/4 v4, 0x4

    .line 1255
    invoke-virtual {v5, v4}, LY/q;->H(I)V

    .line 1256
    .line 1257
    .line 1258
    const/4 v4, -0x1

    .line 1259
    const/4 v6, 0x0

    .line 1260
    const/4 v7, 0x0

    .line 1261
    :goto_1f
    const/4 v9, 0x2

    .line 1262
    if-ge v6, v9, :cond_44

    .line 1263
    .line 1264
    invoke-virtual {v5}, LY/q;->u()I

    .line 1265
    .line 1266
    .line 1267
    move-result v9

    .line 1268
    invoke-virtual {v5}, LY/q;->u()I

    .line 1269
    .line 1270
    .line 1271
    move-result v14

    .line 1272
    if-nez v9, :cond_42

    .line 1273
    .line 1274
    move v4, v14

    .line 1275
    const/4 v15, 0x1

    .line 1276
    goto :goto_20

    .line 1277
    :cond_42
    const/4 v15, 0x1

    .line 1278
    if-ne v9, v15, :cond_43

    .line 1279
    .line 1280
    move v7, v14

    .line 1281
    :cond_43
    :goto_20
    add-int/2addr v6, v15

    .line 1282
    goto :goto_1f

    .line 1283
    :cond_44
    const v6, -0x7fffffff

    .line 1284
    .line 1285
    .line 1286
    const/16 v9, 0xc

    .line 1287
    .line 1288
    if-ne v4, v9, :cond_45

    .line 1289
    .line 1290
    const/16 v3, 0xf0

    .line 1291
    .line 1292
    :goto_21
    const/16 v9, 0xc

    .line 1293
    .line 1294
    goto :goto_23

    .line 1295
    :cond_45
    const/16 v9, 0xd

    .line 1296
    .line 1297
    if-ne v4, v9, :cond_46

    .line 1298
    .line 1299
    const/16 v3, 0x78

    .line 1300
    .line 1301
    goto :goto_21

    .line 1302
    :cond_46
    const/16 v9, 0x15

    .line 1303
    .line 1304
    if-eq v4, v9, :cond_47

    .line 1305
    .line 1306
    const v3, -0x7fffffff

    .line 1307
    .line 1308
    .line 1309
    goto :goto_21

    .line 1310
    :cond_47
    invoke-virtual {v5}, LY/q;->a()I

    .line 1311
    .line 1312
    .line 1313
    move-result v4

    .line 1314
    const/16 v9, 0x8

    .line 1315
    .line 1316
    if-lt v4, v9, :cond_48

    .line 1317
    .line 1318
    iget v4, v5, LY/q;->b:I

    .line 1319
    .line 1320
    add-int/2addr v4, v9

    .line 1321
    if-le v4, v3, :cond_49

    .line 1322
    .line 1323
    :cond_48
    const/16 v9, 0xc

    .line 1324
    .line 1325
    goto :goto_22

    .line 1326
    :cond_49
    invoke-virtual {v5}, LY/q;->h()I

    .line 1327
    .line 1328
    .line 1329
    move-result v3

    .line 1330
    invoke-virtual {v5}, LY/q;->h()I

    .line 1331
    .line 1332
    .line 1333
    move-result v4

    .line 1334
    const/16 v9, 0xc

    .line 1335
    .line 1336
    if-lt v3, v9, :cond_4b

    .line 1337
    .line 1338
    const v3, 0x73726672

    .line 1339
    .line 1340
    .line 1341
    if-eq v4, v3, :cond_4a

    .line 1342
    .line 1343
    goto :goto_22

    .line 1344
    :cond_4a
    invoke-virtual {v5}, LY/q;->v()I

    .line 1345
    .line 1346
    .line 1347
    move-result v3

    .line 1348
    goto :goto_23

    .line 1349
    :cond_4b
    :goto_22
    const v3, -0x7fffffff

    .line 1350
    .line 1351
    .line 1352
    :goto_23
    if-ne v3, v6, :cond_4c

    .line 1353
    .line 1354
    :goto_24
    move-object v6, v0

    .line 1355
    goto :goto_25

    .line 1356
    :cond_4c
    new-instance v6, LV/E;

    .line 1357
    .line 1358
    new-instance v4, LK0/d;

    .line 1359
    .line 1360
    int-to-float v3, v3

    .line 1361
    invoke-direct {v4, v7, v3}, LK0/d;-><init>(IF)V

    .line 1362
    .line 1363
    .line 1364
    const/4 v3, 0x1

    .line 1365
    new-array v7, v3, [LV/D;

    .line 1366
    .line 1367
    const/4 v3, 0x0

    .line 1368
    aput-object v4, v7, v3

    .line 1369
    .line 1370
    invoke-direct {v6, v7}, LV/E;-><init>([LV/D;)V

    .line 1371
    .line 1372
    .line 1373
    goto :goto_25

    .line 1374
    :cond_4d
    const/16 v9, 0xc

    .line 1375
    .line 1376
    add-int/2addr v4, v6

    .line 1377
    invoke-virtual {v5, v4}, LY/q;->G(I)V

    .line 1378
    .line 1379
    .line 1380
    goto/16 :goto_1e

    .line 1381
    .line 1382
    :cond_4e
    const/16 v9, 0xc

    .line 1383
    .line 1384
    goto :goto_24

    .line 1385
    :goto_25
    invoke-virtual {v8, v6}, LV/E;->e(LV/E;)LV/E;

    .line 1386
    .line 1387
    .line 1388
    move-result-object v3

    .line 1389
    :goto_26
    move-object v8, v3

    .line 1390
    goto :goto_28

    .line 1391
    :cond_4f
    const/16 v9, 0xc

    .line 1392
    .line 1393
    const v3, -0x56878686

    .line 1394
    .line 1395
    .line 1396
    if-ne v14, v3, :cond_50

    .line 1397
    .line 1398
    invoke-virtual {v5}, LY/q;->r()S

    .line 1399
    .line 1400
    .line 1401
    move-result v3

    .line 1402
    const/4 v4, 0x2

    .line 1403
    invoke-virtual {v5, v4}, LY/q;->H(I)V

    .line 1404
    .line 1405
    .line 1406
    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 1407
    .line 1408
    invoke-virtual {v5, v3, v4}, LY/q;->s(ILjava/nio/charset/Charset;)Ljava/lang/String;

    .line 1409
    .line 1410
    .line 1411
    move-result-object v3

    .line 1412
    const/16 v4, 0x2b

    .line 1413
    .line 1414
    invoke-virtual {v3, v4}, Ljava/lang/String;->lastIndexOf(I)I

    .line 1415
    .line 1416
    .line 1417
    move-result v4

    .line 1418
    const/16 v6, 0x2d

    .line 1419
    .line 1420
    invoke-virtual {v3, v6}, Ljava/lang/String;->lastIndexOf(I)I

    .line 1421
    .line 1422
    .line 1423
    move-result v6

    .line 1424
    invoke-static {v4, v6}, Ljava/lang/Math;->max(II)I

    .line 1425
    .line 1426
    .line 1427
    move-result v4

    .line 1428
    const/4 v6, 0x0

    .line 1429
    :try_start_4
    invoke-virtual {v3, v6, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 1430
    .line 1431
    .line 1432
    move-result-object v7

    .line 1433
    invoke-static {v7}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 1434
    .line 1435
    .line 1436
    move-result v6

    .line 1437
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 1438
    .line 1439
    .line 1440
    move-result v7

    .line 1441
    const/4 v14, 0x1

    .line 1442
    sub-int/2addr v7, v14

    .line 1443
    invoke-virtual {v3, v4, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 1444
    .line 1445
    .line 1446
    move-result-object v3

    .line 1447
    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 1448
    .line 1449
    .line 1450
    move-result v3

    .line 1451
    new-instance v4, LV/E;

    .line 1452
    .line 1453
    new-instance v7, LZ/e;

    .line 1454
    .line 1455
    invoke-direct {v7, v6, v3}, LZ/e;-><init>(FF)V

    .line 1456
    .line 1457
    .line 1458
    new-array v3, v14, [LV/D;

    .line 1459
    .line 1460
    const/4 v6, 0x0

    .line 1461
    aput-object v7, v3, v6

    .line 1462
    .line 1463
    invoke-direct {v4, v3}, LV/E;-><init>([LV/D;)V
    :try_end_4
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_4} :catch_0

    .line 1464
    .line 1465
    .line 1466
    move-object v6, v4

    .line 1467
    goto :goto_27

    .line 1468
    :catch_0
    move-object v6, v0

    .line 1469
    :goto_27
    invoke-virtual {v8, v6}, LV/E;->e(LV/E;)LV/E;

    .line 1470
    .line 1471
    .line 1472
    move-result-object v3

    .line 1473
    goto :goto_26

    .line 1474
    :cond_50
    :goto_28
    add-int/2addr v10, v12

    .line 1475
    invoke-virtual {v5, v10}, LY/q;->G(I)V

    .line 1476
    .line 1477
    .line 1478
    const/16 v7, 0x8

    .line 1479
    .line 1480
    move-object/from16 v1, p0

    .line 1481
    .line 1482
    move-object/from16 v9, v29

    .line 1483
    .line 1484
    move-object/from16 v4, v31

    .line 1485
    .line 1486
    move-object/from16 v0, v32

    .line 1487
    .line 1488
    move-object/from16 v3, v33

    .line 1489
    .line 1490
    goto/16 :goto_d

    .line 1491
    .line 1492
    :cond_51
    move-object/from16 v32, v0

    .line 1493
    .line 1494
    move-object/from16 v33, v3

    .line 1495
    .line 1496
    move-object/from16 v31, v4

    .line 1497
    .line 1498
    move-object/from16 v29, v9

    .line 1499
    .line 1500
    const/4 v0, 0x0

    .line 1501
    const/16 v9, 0xc

    .line 1502
    .line 1503
    invoke-virtual {v2, v8}, Lv0/u;->b(LV/E;)V

    .line 1504
    .line 1505
    .line 1506
    goto :goto_29

    .line 1507
    :cond_52
    move-object/from16 v32, v0

    .line 1508
    .line 1509
    move-object/from16 v33, v3

    .line 1510
    .line 1511
    move-object/from16 v31, v4

    .line 1512
    .line 1513
    move-object/from16 v29, v9

    .line 1514
    .line 1515
    const/4 v0, 0x0

    .line 1516
    const/16 v9, 0xc

    .line 1517
    .line 1518
    move-object v8, v0

    .line 1519
    :goto_29
    new-instance v1, LV/E;

    .line 1520
    .line 1521
    const v3, 0x6d766864

    .line 1522
    .line 1523
    .line 1524
    invoke-virtual {v11, v3}, LZ/b;->f(I)LZ/c;

    .line 1525
    .line 1526
    .line 1527
    move-result-object v3

    .line 1528
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1529
    .line 1530
    .line 1531
    iget-object v3, v3, LZ/c;->i:LY/q;

    .line 1532
    .line 1533
    invoke-static {v3}, LP0/h;->d(LY/q;)LZ/f;

    .line 1534
    .line 1535
    .line 1536
    move-result-object v3

    .line 1537
    const/4 v4, 0x1

    .line 1538
    new-array v5, v4, [LV/D;

    .line 1539
    .line 1540
    const/4 v6, 0x0

    .line 1541
    aput-object v3, v5, v6

    .line 1542
    .line 1543
    invoke-direct {v1, v5}, LV/E;-><init>([LV/D;)V

    .line 1544
    .line 1545
    .line 1546
    and-int/lit8 v3, v13, 0x1

    .line 1547
    .line 1548
    if-eqz v3, :cond_53

    .line 1549
    .line 1550
    const/16 v16, 0x1

    .line 1551
    .line 1552
    goto :goto_2a

    .line 1553
    :cond_53
    const/16 v16, 0x0

    .line 1554
    .line 1555
    :goto_2a
    new-instance v3, LE/j;

    .line 1556
    .line 1557
    const/4 v4, 0x4

    .line 1558
    invoke-direct {v3, v4}, LE/j;-><init>(I)V

    .line 1559
    .line 1560
    .line 1561
    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    .line 1562
    .line 1563
    .line 1564
    .line 1565
    .line 1566
    const/4 v15, 0x0

    .line 1567
    move-object v12, v2

    .line 1568
    move v7, v13

    .line 1569
    move-wide v13, v5

    .line 1570
    move-object/from16 v18, v3

    .line 1571
    .line 1572
    invoke-static/range {v11 .. v18}, LP0/h;->g(LZ/b;Lv0/u;JLV/j;ZZLF1/d;)Ljava/util/ArrayList;

    .line 1573
    .line 1574
    .line 1575
    move-result-object v3

    .line 1576
    move-object/from16 v5, p0

    .line 1577
    .line 1578
    iget-boolean v6, v5, LP0/p;->x:Z

    .line 1579
    .line 1580
    if-eqz v6, :cond_55

    .line 1581
    .line 1582
    invoke-interface/range {v33 .. v33}, Ljava/util/List;->size()I

    .line 1583
    .line 1584
    .line 1585
    move-result v6

    .line 1586
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 1587
    .line 1588
    .line 1589
    move-result v10

    .line 1590
    if-ne v6, v10, :cond_54

    .line 1591
    .line 1592
    const/4 v6, 0x1

    .line 1593
    goto :goto_2b

    .line 1594
    :cond_54
    const/4 v6, 0x0

    .line 1595
    :goto_2b
    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 1596
    .line 1597
    invoke-interface/range {v33 .. v33}, Ljava/util/List;->size()I

    .line 1598
    .line 1599
    .line 1600
    move-result v10

    .line 1601
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 1602
    .line 1603
    .line 1604
    move-result v11

    .line 1605
    new-instance v12, Ljava/lang/StringBuilder;

    .line 1606
    .line 1607
    const-string v13, "The number of auxiliary track types from metadata ("

    .line 1608
    .line 1609
    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1610
    .line 1611
    .line 1612
    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1613
    .line 1614
    .line 1615
    const-string v10, ") is not same as the number of editable video tracks ("

    .line 1616
    .line 1617
    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1618
    .line 1619
    .line 1620
    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1621
    .line 1622
    .line 1623
    const-string v10, ")"

    .line 1624
    .line 1625
    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1626
    .line 1627
    .line 1628
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1629
    .line 1630
    .line 1631
    move-result-object v10

    .line 1632
    invoke-static {v10, v6}, LY/l;->h(Ljava/lang/String;Z)V

    .line 1633
    .line 1634
    .line 1635
    :cond_55
    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    .line 1636
    .line 1637
    .line 1638
    .line 1639
    .line 1640
    move-wide v14, v10

    .line 1641
    const/4 v6, -0x1

    .line 1642
    const/4 v12, 0x0

    .line 1643
    const/4 v13, 0x0

    .line 1644
    :goto_2c
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 1645
    .line 1646
    .line 1647
    move-result v0

    .line 1648
    if-ge v12, v0, :cond_69

    .line 1649
    .line 1650
    invoke-virtual {v3, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1651
    .line 1652
    .line 1653
    move-result-object v0

    .line 1654
    check-cast v0, LP0/w;

    .line 1655
    .line 1656
    iget v4, v0, LP0/w;->b:I

    .line 1657
    .line 1658
    if-nez v4, :cond_56

    .line 1659
    .line 1660
    move-object/from16 v22, v3

    .line 1661
    .line 1662
    move/from16 v24, v7

    .line 1663
    .line 1664
    move-object/from16 v16, v8

    .line 1665
    .line 1666
    move-object/from16 v9, v32

    .line 1667
    .line 1668
    const/4 v0, -0x1

    .line 1669
    const/4 v3, 0x1

    .line 1670
    const/4 v4, 0x3

    .line 1671
    const/16 v27, 0x10

    .line 1672
    .line 1673
    move-object/from16 v32, v1

    .line 1674
    .line 1675
    move-object/from16 v1, v31

    .line 1676
    .line 1677
    goto/16 :goto_3e

    .line 1678
    .line 1679
    :cond_56
    iget-object v4, v0, LP0/w;->a:LP0/t;

    .line 1680
    .line 1681
    move-object/from16 v16, v8

    .line 1682
    .line 1683
    iget-wide v8, v4, LP0/t;->e:J

    .line 1684
    .line 1685
    cmp-long v17, v8, v10

    .line 1686
    .line 1687
    if-eqz v17, :cond_57

    .line 1688
    .line 1689
    goto :goto_2d

    .line 1690
    :cond_57
    iget-wide v8, v0, LP0/w;->h:J

    .line 1691
    .line 1692
    :goto_2d
    invoke-static {v14, v15, v8, v9}, Ljava/lang/Math;->max(JJ)J

    .line 1693
    .line 1694
    .line 1695
    move-result-wide v14

    .line 1696
    new-instance v10, LP0/o;

    .line 1697
    .line 1698
    iget-object v11, v5, LP0/p;->z:Lv0/p;

    .line 1699
    .line 1700
    const/16 v22, 0x1

    .line 1701
    .line 1702
    add-int/lit8 v28, v13, 0x1

    .line 1703
    .line 1704
    move-object/from16 v22, v3

    .line 1705
    .line 1706
    iget v3, v4, LP0/t;->b:I

    .line 1707
    .line 1708
    invoke-interface {v11, v13, v3}, Lv0/p;->s(II)Lv0/F;

    .line 1709
    .line 1710
    .line 1711
    move-result-object v11

    .line 1712
    invoke-direct {v10, v4, v0, v11}, LP0/o;-><init>(LP0/t;LP0/w;Lv0/F;)V

    .line 1713
    .line 1714
    .line 1715
    iget-object v4, v4, LP0/t;->g:LV/o;

    .line 1716
    .line 1717
    iget-object v11, v4, LV/o;->n:Ljava/lang/String;

    .line 1718
    .line 1719
    const-string v13, "audio/true-hd"

    .line 1720
    .line 1721
    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1722
    .line 1723
    .line 1724
    move-result v11

    .line 1725
    iget v13, v0, LP0/w;->e:I

    .line 1726
    .line 1727
    if-eqz v11, :cond_58

    .line 1728
    .line 1729
    const/16 v27, 0x10

    .line 1730
    .line 1731
    mul-int/lit8 v13, v13, 0x10

    .line 1732
    .line 1733
    goto :goto_2e

    .line 1734
    :cond_58
    const/16 v27, 0x10

    .line 1735
    .line 1736
    add-int/lit8 v13, v13, 0x1e

    .line 1737
    .line 1738
    :goto_2e
    invoke-virtual {v4}, LV/o;->a()LV/n;

    .line 1739
    .line 1740
    .line 1741
    move-result-object v11

    .line 1742
    iput v13, v11, LV/n;->n:I

    .line 1743
    .line 1744
    const/4 v13, 0x2

    .line 1745
    if-ne v3, v13, :cond_5d

    .line 1746
    .line 1747
    const/16 v13, 0x8

    .line 1748
    .line 1749
    and-int/lit8 v24, v7, 0x8

    .line 1750
    .line 1751
    iget v13, v4, LV/o;->f:I

    .line 1752
    .line 1753
    if-eqz v24, :cond_5a

    .line 1754
    .line 1755
    move/from16 v24, v7

    .line 1756
    .line 1757
    const/4 v7, -0x1

    .line 1758
    if-ne v6, v7, :cond_59

    .line 1759
    .line 1760
    const/4 v7, 0x1

    .line 1761
    goto :goto_2f

    .line 1762
    :cond_59
    const/4 v7, 0x2

    .line 1763
    :goto_2f
    or-int/2addr v13, v7

    .line 1764
    goto :goto_30

    .line 1765
    :cond_5a
    move/from16 v24, v7

    .line 1766
    .line 1767
    :goto_30
    iget v4, v4, LV/o;->w:F

    .line 1768
    .line 1769
    const/high16 v7, -0x40800000    # -1.0f

    .line 1770
    .line 1771
    cmpl-float v4, v4, v7

    .line 1772
    .line 1773
    if-nez v4, :cond_5b

    .line 1774
    .line 1775
    cmp-long v4, v8, v19

    .line 1776
    .line 1777
    if-lez v4, :cond_5b

    .line 1778
    .line 1779
    iget v0, v0, LP0/w;->b:I

    .line 1780
    .line 1781
    if-lez v0, :cond_5b

    .line 1782
    .line 1783
    int-to-float v0, v0

    .line 1784
    long-to-float v4, v8

    .line 1785
    const v7, 0x49742400    # 1000000.0f

    .line 1786
    .line 1787
    .line 1788
    div-float/2addr v4, v7

    .line 1789
    div-float/2addr v0, v4

    .line 1790
    iput v0, v11, LV/n;->v:F

    .line 1791
    .line 1792
    :cond_5b
    iget-boolean v0, v5, LP0/p;->x:Z

    .line 1793
    .line 1794
    if-eqz v0, :cond_5c

    .line 1795
    .line 1796
    const v0, 0x8000

    .line 1797
    .line 1798
    .line 1799
    or-int/2addr v13, v0

    .line 1800
    move-object/from16 v0, v33

    .line 1801
    .line 1802
    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1803
    .line 1804
    .line 1805
    move-result-object v4

    .line 1806
    check-cast v4, Ljava/lang/Integer;

    .line 1807
    .line 1808
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 1809
    .line 1810
    .line 1811
    move-result v4

    .line 1812
    iput v4, v11, LV/n;->g:I

    .line 1813
    .line 1814
    goto :goto_31

    .line 1815
    :cond_5c
    move-object/from16 v0, v33

    .line 1816
    .line 1817
    :goto_31
    iput v13, v11, LV/n;->f:I

    .line 1818
    .line 1819
    :goto_32
    const/4 v4, 0x1

    .line 1820
    goto :goto_33

    .line 1821
    :cond_5d
    move/from16 v24, v7

    .line 1822
    .line 1823
    move-object/from16 v0, v33

    .line 1824
    .line 1825
    goto :goto_32

    .line 1826
    :goto_33
    if-ne v3, v4, :cond_5e

    .line 1827
    .line 1828
    iget v4, v2, Lv0/u;->a:I

    .line 1829
    .line 1830
    const/4 v7, -0x1

    .line 1831
    if-eq v4, v7, :cond_5e

    .line 1832
    .line 1833
    iget v8, v2, Lv0/u;->b:I

    .line 1834
    .line 1835
    if-eq v8, v7, :cond_5e

    .line 1836
    .line 1837
    iput v4, v11, LV/n;->E:I

    .line 1838
    .line 1839
    iput v8, v11, LV/n;->F:I

    .line 1840
    .line 1841
    :cond_5e
    iget-object v4, v5, LP0/p;->i:Ljava/util/ArrayList;

    .line 1842
    .line 1843
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    .line 1844
    .line 1845
    .line 1846
    move-result v7

    .line 1847
    if-eqz v7, :cond_5f

    .line 1848
    .line 1849
    const/4 v4, 0x3

    .line 1850
    const/4 v7, 0x0

    .line 1851
    goto :goto_34

    .line 1852
    :cond_5f
    new-instance v7, LV/E;

    .line 1853
    .line 1854
    invoke-direct {v7, v4}, LV/E;-><init>(Ljava/util/List;)V

    .line 1855
    .line 1856
    .line 1857
    const/4 v4, 0x3

    .line 1858
    :goto_34
    new-array v8, v4, [LV/E;

    .line 1859
    .line 1860
    const/4 v4, 0x0

    .line 1861
    aput-object v7, v8, v4

    .line 1862
    .line 1863
    const/4 v7, 0x1

    .line 1864
    aput-object v16, v8, v7

    .line 1865
    .line 1866
    const/4 v7, 0x2

    .line 1867
    aput-object v1, v8, v7

    .line 1868
    .line 1869
    new-instance v7, LV/E;

    .line 1870
    .line 1871
    new-array v9, v4, [LV/D;

    .line 1872
    .line 1873
    invoke-direct {v7, v9}, LV/E;-><init>([LV/D;)V

    .line 1874
    .line 1875
    .line 1876
    if-eqz v32, :cond_64

    .line 1877
    .line 1878
    move-object/from16 v9, v32

    .line 1879
    .line 1880
    const/4 v4, 0x0

    .line 1881
    :goto_35
    iget-object v13, v9, LV/E;->g:[LV/D;

    .line 1882
    .line 1883
    move-object/from16 v33, v0

    .line 1884
    .line 1885
    array-length v0, v13

    .line 1886
    if-ge v4, v0, :cond_63

    .line 1887
    .line 1888
    aget-object v0, v13, v4

    .line 1889
    .line 1890
    instance-of v13, v0, LZ/a;

    .line 1891
    .line 1892
    if-eqz v13, :cond_62

    .line 1893
    .line 1894
    check-cast v0, LZ/a;

    .line 1895
    .line 1896
    iget-object v13, v0, LZ/a;->g:Ljava/lang/String;

    .line 1897
    .line 1898
    move-object/from16 v32, v1

    .line 1899
    .line 1900
    const-string v1, "com.android.capture.fps"

    .line 1901
    .line 1902
    invoke-virtual {v13, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1903
    .line 1904
    .line 1905
    move-result v1

    .line 1906
    if-eqz v1, :cond_61

    .line 1907
    .line 1908
    const/4 v1, 0x2

    .line 1909
    if-ne v3, v1, :cond_60

    .line 1910
    .line 1911
    const/4 v1, 0x1

    .line 1912
    new-array v13, v1, [LV/D;

    .line 1913
    .line 1914
    const/16 v25, 0x0

    .line 1915
    .line 1916
    aput-object v0, v13, v25

    .line 1917
    .line 1918
    invoke-virtual {v7, v13}, LV/E;->d([LV/D;)LV/E;

    .line 1919
    .line 1920
    .line 1921
    move-result-object v0

    .line 1922
    :goto_36
    move-object v7, v0

    .line 1923
    goto :goto_38

    .line 1924
    :cond_60
    :goto_37
    const/4 v1, 0x1

    .line 1925
    goto :goto_38

    .line 1926
    :cond_61
    const/4 v1, 0x1

    .line 1927
    const/16 v25, 0x0

    .line 1928
    .line 1929
    new-array v13, v1, [LV/D;

    .line 1930
    .line 1931
    aput-object v0, v13, v25

    .line 1932
    .line 1933
    invoke-virtual {v7, v13}, LV/E;->d([LV/D;)LV/E;

    .line 1934
    .line 1935
    .line 1936
    move-result-object v0

    .line 1937
    goto :goto_36

    .line 1938
    :cond_62
    move-object/from16 v32, v1

    .line 1939
    .line 1940
    goto :goto_37

    .line 1941
    :goto_38
    add-int/2addr v4, v1

    .line 1942
    move-object/from16 v1, v32

    .line 1943
    .line 1944
    move-object/from16 v0, v33

    .line 1945
    .line 1946
    goto :goto_35

    .line 1947
    :cond_63
    :goto_39
    move-object/from16 v32, v1

    .line 1948
    .line 1949
    const/4 v1, 0x1

    .line 1950
    goto :goto_3a

    .line 1951
    :cond_64
    move-object/from16 v33, v0

    .line 1952
    .line 1953
    move-object/from16 v9, v32

    .line 1954
    .line 1955
    goto :goto_39

    .line 1956
    :goto_3a
    const/4 v0, 0x0

    .line 1957
    const/4 v4, 0x3

    .line 1958
    :goto_3b
    if-ge v0, v4, :cond_65

    .line 1959
    .line 1960
    aget-object v13, v8, v0

    .line 1961
    .line 1962
    invoke-virtual {v7, v13}, LV/E;->e(LV/E;)LV/E;

    .line 1963
    .line 1964
    .line 1965
    move-result-object v7

    .line 1966
    add-int/2addr v0, v1

    .line 1967
    goto :goto_3b

    .line 1968
    :cond_65
    iget-object v0, v7, LV/E;->g:[LV/D;

    .line 1969
    .line 1970
    array-length v0, v0

    .line 1971
    if-lez v0, :cond_66

    .line 1972
    .line 1973
    iput-object v7, v11, LV/n;->k:LV/E;

    .line 1974
    .line 1975
    :cond_66
    new-instance v0, LV/o;

    .line 1976
    .line 1977
    invoke-direct {v0, v11}, LV/o;-><init>(LV/n;)V

    .line 1978
    .line 1979
    .line 1980
    iget-object v1, v10, LP0/o;->c:Lv0/F;

    .line 1981
    .line 1982
    invoke-interface {v1, v0}, Lv0/F;->b(LV/o;)V

    .line 1983
    .line 1984
    .line 1985
    const/4 v0, 0x2

    .line 1986
    if-ne v3, v0, :cond_68

    .line 1987
    .line 1988
    const/4 v0, -0x1

    .line 1989
    if-ne v6, v0, :cond_67

    .line 1990
    .line 1991
    invoke-virtual/range {v31 .. v31}, Ljava/util/ArrayList;->size()I

    .line 1992
    .line 1993
    .line 1994
    move-result v6

    .line 1995
    :cond_67
    :goto_3c
    move-object/from16 v1, v31

    .line 1996
    .line 1997
    goto :goto_3d

    .line 1998
    :cond_68
    const/4 v0, -0x1

    .line 1999
    goto :goto_3c

    .line 2000
    :goto_3d
    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2001
    .line 2002
    .line 2003
    move/from16 v13, v28

    .line 2004
    .line 2005
    const/4 v3, 0x1

    .line 2006
    :goto_3e
    add-int/2addr v12, v3

    .line 2007
    move-object/from16 v31, v1

    .line 2008
    .line 2009
    move-object/from16 v8, v16

    .line 2010
    .line 2011
    move-object/from16 v3, v22

    .line 2012
    .line 2013
    move/from16 v7, v24

    .line 2014
    .line 2015
    move-object/from16 v1, v32

    .line 2016
    .line 2017
    const/4 v4, 0x4

    .line 2018
    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    .line 2019
    .line 2020
    .line 2021
    .line 2022
    .line 2023
    move-object/from16 v32, v9

    .line 2024
    .line 2025
    const/16 v9, 0xc

    .line 2026
    .line 2027
    goto/16 :goto_2c

    .line 2028
    .line 2029
    :cond_69
    move-object/from16 v1, v31

    .line 2030
    .line 2031
    const/4 v0, -0x1

    .line 2032
    const/4 v4, 0x3

    .line 2033
    const/16 v27, 0x10

    .line 2034
    .line 2035
    iput v6, v5, LP0/p;->C:I

    .line 2036
    .line 2037
    iput-wide v14, v5, LP0/p;->D:J

    .line 2038
    .line 2039
    const/4 v2, 0x0

    .line 2040
    new-array v3, v2, [LP0/o;

    .line 2041
    .line 2042
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 2043
    .line 2044
    .line 2045
    move-result-object v1

    .line 2046
    check-cast v1, [LP0/o;

    .line 2047
    .line 2048
    iput-object v1, v5, LP0/p;->A:[LP0/o;

    .line 2049
    .line 2050
    array-length v2, v1

    .line 2051
    new-array v2, v2, [[J

    .line 2052
    .line 2053
    array-length v3, v1

    .line 2054
    new-array v3, v3, [I

    .line 2055
    .line 2056
    array-length v6, v1

    .line 2057
    new-array v6, v6, [J

    .line 2058
    .line 2059
    array-length v7, v1

    .line 2060
    new-array v7, v7, [Z

    .line 2061
    .line 2062
    const/4 v15, 0x0

    .line 2063
    :goto_3f
    array-length v8, v1

    .line 2064
    if-ge v15, v8, :cond_6a

    .line 2065
    .line 2066
    aget-object v8, v1, v15

    .line 2067
    .line 2068
    iget-object v8, v8, LP0/o;->b:LP0/w;

    .line 2069
    .line 2070
    iget v8, v8, LP0/w;->b:I

    .line 2071
    .line 2072
    new-array v8, v8, [J

    .line 2073
    .line 2074
    aput-object v8, v2, v15

    .line 2075
    .line 2076
    aget-object v8, v1, v15

    .line 2077
    .line 2078
    iget-object v8, v8, LP0/o;->b:LP0/w;

    .line 2079
    .line 2080
    iget-object v8, v8, LP0/w;->f:[J

    .line 2081
    .line 2082
    const/4 v9, 0x0

    .line 2083
    aget-wide v10, v8, v9

    .line 2084
    .line 2085
    aput-wide v10, v6, v15

    .line 2086
    .line 2087
    const/4 v8, 0x1

    .line 2088
    add-int/2addr v15, v8

    .line 2089
    goto :goto_3f

    .line 2090
    :cond_6a
    const/4 v15, 0x0

    .line 2091
    :goto_40
    array-length v8, v1

    .line 2092
    if-ge v15, v8, :cond_6e

    .line 2093
    .line 2094
    const-wide v8, 0x7fffffffffffffffL

    .line 2095
    .line 2096
    .line 2097
    .line 2098
    .line 2099
    move-wide v9, v8

    .line 2100
    const/4 v8, -0x1

    .line 2101
    const/4 v11, 0x0

    .line 2102
    :goto_41
    array-length v12, v1

    .line 2103
    if-ge v11, v12, :cond_6c

    .line 2104
    .line 2105
    aget-boolean v12, v7, v11

    .line 2106
    .line 2107
    if-nez v12, :cond_6b

    .line 2108
    .line 2109
    aget-wide v12, v6, v11

    .line 2110
    .line 2111
    cmp-long v14, v12, v9

    .line 2112
    .line 2113
    if-gtz v14, :cond_6b

    .line 2114
    .line 2115
    move v8, v11

    .line 2116
    move-wide v9, v12

    .line 2117
    :cond_6b
    const/4 v12, 0x1

    .line 2118
    add-int/2addr v11, v12

    .line 2119
    goto :goto_41

    .line 2120
    :cond_6c
    const/4 v12, 0x1

    .line 2121
    aget v9, v3, v8

    .line 2122
    .line 2123
    aget-object v10, v2, v8

    .line 2124
    .line 2125
    aput-wide v19, v10, v9

    .line 2126
    .line 2127
    aget-object v11, v1, v8

    .line 2128
    .line 2129
    iget-object v11, v11, LP0/o;->b:LP0/w;

    .line 2130
    .line 2131
    iget-object v13, v11, LP0/w;->d:[I

    .line 2132
    .line 2133
    aget v13, v13, v9

    .line 2134
    .line 2135
    int-to-long v13, v13

    .line 2136
    add-long v19, v19, v13

    .line 2137
    .line 2138
    add-int/2addr v9, v12

    .line 2139
    aput v9, v3, v8

    .line 2140
    .line 2141
    array-length v10, v10

    .line 2142
    if-ge v9, v10, :cond_6d

    .line 2143
    .line 2144
    iget-object v10, v11, LP0/w;->f:[J

    .line 2145
    .line 2146
    aget-wide v9, v10, v9

    .line 2147
    .line 2148
    aput-wide v9, v6, v8

    .line 2149
    .line 2150
    goto :goto_40

    .line 2151
    :cond_6d
    aput-boolean v12, v7, v8

    .line 2152
    .line 2153
    add-int/2addr v15, v12

    .line 2154
    goto :goto_40

    .line 2155
    :cond_6e
    const/4 v12, 0x1

    .line 2156
    iput-object v2, v5, LP0/p;->B:[[J

    .line 2157
    .line 2158
    iget-object v0, v5, LP0/p;->z:Lv0/p;

    .line 2159
    .line 2160
    invoke-interface {v0}, Lv0/p;->o()V

    .line 2161
    .line 2162
    .line 2163
    iget-object v0, v5, LP0/p;->z:Lv0/p;

    .line 2164
    .line 2165
    invoke-interface {v0, v5}, Lv0/p;->v(Lv0/z;)V

    .line 2166
    .line 2167
    .line 2168
    :goto_42
    invoke-virtual/range {v29 .. v29}, Ljava/util/ArrayDeque;->clear()V

    .line 2169
    .line 2170
    .line 2171
    iget-boolean v0, v5, LP0/p;->v:Z

    .line 2172
    .line 2173
    if-nez v0, :cond_70

    .line 2174
    .line 2175
    const/4 v0, 0x2

    .line 2176
    iput v0, v5, LP0/p;->k:I

    .line 2177
    .line 2178
    goto :goto_43

    .line 2179
    :cond_6f
    move-object v5, v1

    .line 2180
    move-object/from16 v29, v9

    .line 2181
    .line 2182
    const/4 v4, 0x3

    .line 2183
    const/4 v12, 0x1

    .line 2184
    const/16 v27, 0x10

    .line 2185
    .line 2186
    invoke-virtual/range {v29 .. v29}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 2187
    .line 2188
    .line 2189
    move-result v0

    .line 2190
    if-nez v0, :cond_70

    .line 2191
    .line 2192
    invoke-virtual/range {v29 .. v29}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    .line 2193
    .line 2194
    .line 2195
    move-result-object v0

    .line 2196
    check-cast v0, LZ/b;

    .line 2197
    .line 2198
    iget-object v0, v0, LZ/b;->k:Ljava/util/ArrayList;

    .line 2199
    .line 2200
    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2201
    .line 2202
    .line 2203
    :cond_70
    :goto_43
    move-object v1, v5

    .line 2204
    goto/16 :goto_0

    .line 2205
    .line 2206
    :cond_71
    move-object v5, v1

    .line 2207
    iget v0, v5, LP0/p;->k:I

    .line 2208
    .line 2209
    const/4 v1, 0x2

    .line 2210
    if-eq v0, v1, :cond_72

    .line 2211
    .line 2212
    const/4 v0, 0x0

    .line 2213
    iput v0, v5, LP0/p;->k:I

    .line 2214
    .line 2215
    iput v0, v5, LP0/p;->n:I

    .line 2216
    .line 2217
    :cond_72
    return-void
.end method
