.class public final Lb0/a;
.super La0/c;
.source "SourceFile"


# instance fields
.field public final k:Lq2/r;

.field public final l:LB/c;

.field public final m:Ljava/lang/String;

.field public final n:LB/c;

.field public o:La0/k;

.field public p:Lq2/v;

.field public q:Ljava/io/InputStream;

.field public r:Z

.field public s:J

.field public t:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    const-string v0, "media3.datasource.okhttp"

    .line 2
    .line 3
    invoke-static {v0}, LV/A;->a(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public constructor <init>(Lq2/r;Ljava/lang/String;LB/c;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, v0}, La0/c;-><init>(Z)V

    .line 3
    .line 4
    .line 5
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    iput-object p1, p0, Lb0/a;->k:Lq2/r;

    .line 9
    .line 10
    iput-object p2, p0, Lb0/a;->m:Ljava/lang/String;

    .line 11
    .line 12
    iput-object p3, p0, Lb0/a;->n:LB/c;

    .line 13
    .line 14
    new-instance p1, LB/c;

    .line 15
    .line 16
    const/4 p2, 0x6

    .line 17
    const/4 p3, 0x0

    .line 18
    invoke-direct {p1, p2, p3}, LB/c;-><init>(IB)V

    .line 19
    .line 20
    .line 21
    iput-object p1, p0, Lb0/a;->l:LB/c;

    .line 22
    .line 23
    return-void
.end method


# virtual methods
.method public final close()V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lb0/a;->r:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    iput-boolean v0, p0, Lb0/a;->r:Z

    .line 7
    .line 8
    invoke-virtual {p0}, La0/c;->p()V

    .line 9
    .line 10
    .line 11
    invoke-virtual {p0}, Lb0/a;->s()V

    .line 12
    .line 13
    .line 14
    :cond_0
    const/4 v0, 0x0

    .line 15
    iput-object v0, p0, Lb0/a;->p:Lq2/v;

    .line 16
    .line 17
    iput-object v0, p0, Lb0/a;->o:La0/k;

    .line 18
    .line 19
    return-void
.end method

.method public final f()Landroid/net/Uri;
    .locals 1

    .line 1
    iget-object v0, p0, Lb0/a;->p:Lq2/v;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object v0, v0, Lq2/v;->g:Le0/d;

    .line 6
    .line 7
    iget-object v0, v0, Le0/d;->b:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v0, Lq2/n;

    .line 10
    .line 11
    iget-object v0, v0, Lq2/n;->h:Ljava/lang/String;

    .line 12
    .line 13
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    return-object v0

    .line 18
    :cond_0
    iget-object v0, p0, Lb0/a;->o:La0/k;

    .line 19
    .line 20
    if-eqz v0, :cond_1

    .line 21
    .line 22
    iget-object v0, v0, La0/k;->a:Landroid/net/Uri;

    .line 23
    .line 24
    return-object v0

    .line 25
    :cond_1
    const/4 v0, 0x0

    .line 26
    return-object v0
.end method

.method public final i(La0/k;)J
    .locals 18

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v0, p1

    .line 4
    .line 5
    iput-object v0, v1, Lb0/a;->o:La0/k;

    .line 6
    .line 7
    const-wide/16 v2, 0x0

    .line 8
    .line 9
    iput-wide v2, v1, Lb0/a;->t:J

    .line 10
    .line 11
    iput-wide v2, v1, Lb0/a;->s:J

    .line 12
    .line 13
    invoke-virtual/range {p0 .. p0}, La0/c;->q()V

    .line 14
    .line 15
    .line 16
    iget-wide v4, v0, La0/k;->e:J

    .line 17
    .line 18
    iget-object v6, v0, La0/k;->a:Landroid/net/Uri;

    .line 19
    .line 20
    invoke-virtual {v6}, Landroid/net/Uri;->toString()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v6

    .line 24
    const-string v7, "<this>"

    .line 25
    .line 26
    invoke-static {v6, v7}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    const/4 v8, 0x0

    .line 30
    :try_start_0
    new-instance v9, Lq2/m;

    .line 31
    .line 32
    invoke-direct {v9}, Lq2/m;-><init>()V

    .line 33
    .line 34
    .line 35
    invoke-virtual {v9, v8, v6}, Lq2/m;->e(Lq2/n;Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {v9}, Lq2/m;->b()Lq2/n;

    .line 39
    .line 40
    .line 41
    move-result-object v6
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 42
    goto :goto_0

    .line 43
    :catch_0
    nop

    .line 44
    move-object v6, v8

    .line 45
    :goto_0
    if-eqz v6, :cond_e

    .line 46
    .line 47
    new-instance v9, LB/g;

    .line 48
    .line 49
    invoke-direct {v9}, LB/g;-><init>()V

    .line 50
    .line 51
    .line 52
    iput-object v6, v9, LB/g;->i:Ljava/lang/Object;

    .line 53
    .line 54
    new-instance v6, Ljava/util/HashMap;

    .line 55
    .line 56
    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 57
    .line 58
    .line 59
    iget-object v10, v1, Lb0/a;->n:LB/c;

    .line 60
    .line 61
    if-eqz v10, :cond_0

    .line 62
    .line 63
    invoke-virtual {v10}, LB/c;->M()Ljava/util/Map;

    .line 64
    .line 65
    .line 66
    move-result-object v10

    .line 67
    invoke-virtual {v6, v10}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 68
    .line 69
    .line 70
    :cond_0
    iget-object v10, v1, Lb0/a;->l:LB/c;

    .line 71
    .line 72
    invoke-virtual {v10}, LB/c;->M()Ljava/util/Map;

    .line 73
    .line 74
    .line 75
    move-result-object v10

    .line 76
    invoke-virtual {v6, v10}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 77
    .line 78
    .line 79
    iget-object v10, v0, La0/k;->d:Ljava/util/Map;

    .line 80
    .line 81
    invoke-virtual {v6, v10}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 82
    .line 83
    .line 84
    invoke-virtual {v6}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    .line 85
    .line 86
    .line 87
    move-result-object v6

    .line 88
    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 89
    .line 90
    .line 91
    move-result-object v6

    .line 92
    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 93
    .line 94
    .line 95
    move-result v10

    .line 96
    if-eqz v10, :cond_1

    .line 97
    .line 98
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 99
    .line 100
    .line 101
    move-result-object v10

    .line 102
    check-cast v10, Ljava/util/Map$Entry;

    .line 103
    .line 104
    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object v11

    .line 108
    check-cast v11, Ljava/lang/String;

    .line 109
    .line 110
    invoke-interface {v10}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 111
    .line 112
    .line 113
    move-result-object v10

    .line 114
    check-cast v10, Ljava/lang/String;

    .line 115
    .line 116
    invoke-virtual {v9, v11, v10}, LB/g;->p(Ljava/lang/String;Ljava/lang/String;)V

    .line 117
    .line 118
    .line 119
    goto :goto_1

    .line 120
    :cond_1
    iget-wide v10, v0, La0/k;->f:J

    .line 121
    .line 122
    invoke-static {v4, v5, v10, v11}, La0/v;->a(JJ)Ljava/lang/String;

    .line 123
    .line 124
    .line 125
    move-result-object v4

    .line 126
    if-eqz v4, :cond_2

    .line 127
    .line 128
    const-string v5, "Range"

    .line 129
    .line 130
    invoke-virtual {v9, v5, v4}, LB/g;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 131
    .line 132
    .line 133
    :cond_2
    iget-object v4, v1, Lb0/a;->m:Ljava/lang/String;

    .line 134
    .line 135
    if-eqz v4, :cond_3

    .line 136
    .line 137
    const-string v5, "User-Agent"

    .line 138
    .line 139
    invoke-virtual {v9, v5, v4}, LB/g;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    .line 141
    .line 142
    :cond_3
    iget v4, v0, La0/k;->g:I

    .line 143
    .line 144
    const/4 v5, 0x1

    .line 145
    and-int/2addr v4, v5

    .line 146
    if-ne v4, v5, :cond_4

    .line 147
    .line 148
    goto :goto_2

    .line 149
    :cond_4
    const-string v4, "Accept-Encoding"

    .line 150
    .line 151
    const-string v6, "identity"

    .line 152
    .line 153
    invoke-virtual {v9, v4, v6}, LB/g;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    .line 155
    .line 156
    :goto_2
    iget v4, v0, La0/k;->b:I

    .line 157
    .line 158
    iget-object v6, v0, La0/k;->c:[B

    .line 159
    .line 160
    if-eqz v6, :cond_5

    .line 161
    .line 162
    invoke-static {v6}, Lq2/b;->c([B)Lq2/t;

    .line 163
    .line 164
    .line 165
    move-result-object v6

    .line 166
    goto :goto_3

    .line 167
    :cond_5
    const/4 v6, 0x2

    .line 168
    if-ne v4, v6, :cond_6

    .line 169
    .line 170
    sget-object v6, LY/x;->f:[B

    .line 171
    .line 172
    invoke-static {v6, v7}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 173
    .line 174
    .line 175
    invoke-static {v6}, Lq2/b;->c([B)Lq2/t;

    .line 176
    .line 177
    .line 178
    move-result-object v6

    .line 179
    goto :goto_3

    .line 180
    :cond_6
    move-object v6, v8

    .line 181
    :goto_3
    invoke-static {v4}, La0/k;->a(I)Ljava/lang/String;

    .line 182
    .line 183
    .line 184
    move-result-object v4

    .line 185
    invoke-virtual {v9, v4, v6}, LB/g;->v(Ljava/lang/String;Lq2/t;)V

    .line 186
    .line 187
    .line 188
    invoke-virtual {v9}, LB/g;->f()Le0/d;

    .line 189
    .line 190
    .line 191
    move-result-object v4

    .line 192
    iget-object v6, v1, Lb0/a;->k:Lq2/r;

    .line 193
    .line 194
    invoke-virtual {v6, v4}, Lq2/r;->a(Le0/d;)Lu2/j;

    .line 195
    .line 196
    .line 197
    move-result-object v4

    .line 198
    :try_start_1
    new-instance v6, LK1/p;

    .line 199
    .line 200
    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 201
    .line 202
    .line 203
    new-instance v7, LE/d;

    .line 204
    .line 205
    const/16 v9, 0x15

    .line 206
    .line 207
    invoke-direct {v7, v9, v6}, LE/d;-><init>(ILjava/lang/Object;)V

    .line 208
    .line 209
    .line 210
    invoke-virtual {v4, v7}, Lu2/j;->e(Lq2/e;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3

    .line 211
    .line 212
    .line 213
    :try_start_2
    invoke-virtual {v6}, LK1/m;->get()Ljava/lang/Object;

    .line 214
    .line 215
    .line 216
    move-result-object v6

    .line 217
    check-cast v6, Lq2/v;
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_5
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3

    .line 218
    .line 219
    :try_start_3
    iput-object v6, v1, Lb0/a;->p:Lq2/v;

    .line 220
    .line 221
    iget-object v4, v6, Lq2/v;->m:Lo1/n;

    .line 222
    .line 223
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 224
    .line 225
    .line 226
    invoke-virtual {v4}, Lo1/n;->f()LD2/j;

    .line 227
    .line 228
    .line 229
    move-result-object v7

    .line 230
    invoke-interface {v7}, LD2/j;->t()Ljava/io/InputStream;

    .line 231
    .line 232
    .line 233
    move-result-object v7

    .line 234
    iput-object v7, v1, Lb0/a;->q:Ljava/io/InputStream;
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3

    .line 235
    .line 236
    invoke-virtual {v6}, Lq2/v;->c()Z

    .line 237
    .line 238
    .line 239
    move-result v7

    .line 240
    const-wide/16 v12, -0x1

    .line 241
    .line 242
    iget-wide v14, v0, La0/k;->e:J

    .line 243
    .line 244
    iget v9, v6, Lq2/v;->j:I

    .line 245
    .line 246
    if-nez v7, :cond_a

    .line 247
    .line 248
    iget-object v4, v6, Lq2/v;->l:Lq2/l;

    .line 249
    .line 250
    const/16 v6, 0x1a0

    .line 251
    .line 252
    if-ne v9, v6, :cond_8

    .line 253
    .line 254
    const-string v7, "Content-Range"

    .line 255
    .line 256
    invoke-virtual {v4, v7}, Lq2/l;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 257
    .line 258
    .line 259
    move-result-object v7

    .line 260
    invoke-static {v7}, La0/v;->b(Ljava/lang/String;)J

    .line 261
    .line 262
    .line 263
    move-result-wide v16

    .line 264
    cmp-long v7, v14, v16

    .line 265
    .line 266
    if-nez v7, :cond_8

    .line 267
    .line 268
    iput-boolean v5, v1, Lb0/a;->r:Z

    .line 269
    .line 270
    invoke-virtual/range {p0 .. p1}, La0/c;->r(La0/k;)V

    .line 271
    .line 272
    .line 273
    cmp-long v0, v10, v12

    .line 274
    .line 275
    if-eqz v0, :cond_7

    .line 276
    .line 277
    move-wide v2, v10

    .line 278
    :cond_7
    return-wide v2

    .line 279
    :cond_8
    :try_start_4
    iget-object v0, v1, Lb0/a;->q:Ljava/io/InputStream;

    .line 280
    .line 281
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 282
    .line 283
    .line 284
    invoke-static {v0}, LH1/b;->b(Ljava/io/InputStream;)[B
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    .line 285
    .line 286
    .line 287
    goto :goto_4

    .line 288
    :catch_1
    sget v0, LY/x;->a:I

    .line 289
    .line 290
    :goto_4
    invoke-virtual {v4}, Lq2/l;->e()Ljava/util/TreeMap;

    .line 291
    .line 292
    .line 293
    move-result-object v0

    .line 294
    invoke-virtual/range {p0 .. p0}, Lb0/a;->s()V

    .line 295
    .line 296
    .line 297
    if-ne v9, v6, :cond_9

    .line 298
    .line 299
    new-instance v8, La0/i;

    .line 300
    .line 301
    const/16 v2, 0x7d8

    .line 302
    .line 303
    invoke-direct {v8, v2}, La0/i;-><init>(I)V

    .line 304
    .line 305
    .line 306
    :cond_9
    new-instance v2, La0/u;

    .line 307
    .line 308
    invoke-direct {v2, v9, v8, v0}, La0/u;-><init>(ILa0/i;Ljava/util/Map;)V

    .line 309
    .line 310
    .line 311
    throw v2

    .line 312
    :cond_a
    invoke-virtual {v4}, Lo1/n;->c()Lq2/p;

    .line 313
    .line 314
    .line 315
    const/16 v6, 0xc8

    .line 316
    .line 317
    if-ne v9, v6, :cond_b

    .line 318
    .line 319
    cmp-long v6, v14, v2

    .line 320
    .line 321
    if-eqz v6, :cond_b

    .line 322
    .line 323
    move-wide v2, v14

    .line 324
    :cond_b
    cmp-long v6, v10, v12

    .line 325
    .line 326
    if-eqz v6, :cond_c

    .line 327
    .line 328
    iput-wide v10, v1, Lb0/a;->s:J

    .line 329
    .line 330
    goto :goto_5

    .line 331
    :cond_c
    invoke-virtual {v4}, Lo1/n;->a()J

    .line 332
    .line 333
    .line 334
    move-result-wide v6

    .line 335
    cmp-long v4, v6, v12

    .line 336
    .line 337
    if-eqz v4, :cond_d

    .line 338
    .line 339
    sub-long v12, v6, v2

    .line 340
    .line 341
    :cond_d
    iput-wide v12, v1, Lb0/a;->s:J

    .line 342
    .line 343
    :goto_5
    iput-boolean v5, v1, Lb0/a;->r:Z

    .line 344
    .line 345
    invoke-virtual/range {p0 .. p1}, La0/c;->r(La0/k;)V

    .line 346
    .line 347
    .line 348
    :try_start_5
    invoke-virtual {v1, v2, v3}, Lb0/a;->t(J)V
    :try_end_5
    .catch La0/s; {:try_start_5 .. :try_end_5} :catch_2

    .line 349
    .line 350
    .line 351
    iget-wide v2, v1, Lb0/a;->s:J

    .line 352
    .line 353
    return-wide v2

    .line 354
    :catch_2
    move-exception v0

    .line 355
    move-object v2, v0

    .line 356
    invoke-virtual/range {p0 .. p0}, Lb0/a;->s()V

    .line 357
    .line 358
    .line 359
    throw v2

    .line 360
    :catch_3
    move-exception v0

    .line 361
    goto :goto_6

    .line 362
    :catch_4
    move-exception v0

    .line 363
    :try_start_6
    new-instance v2, Ljava/io/IOException;

    .line 364
    .line 365
    invoke-direct {v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    .line 366
    .line 367
    .line 368
    throw v2

    .line 369
    :catch_5
    invoke-virtual {v4}, Lu2/j;->d()V

    .line 370
    .line 371
    .line 372
    new-instance v0, Ljava/io/InterruptedIOException;

    .line 373
    .line 374
    invoke-direct {v0}, Ljava/io/InterruptedIOException;-><init>()V

    .line 375
    .line 376
    .line 377
    throw v0
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_3

    .line 378
    :goto_6
    invoke-static {v5, v0}, La0/s;->b(ILjava/io/IOException;)La0/s;

    .line 379
    .line 380
    .line 381
    move-result-object v0

    .line 382
    throw v0

    .line 383
    :cond_e
    new-instance v0, La0/s;

    .line 384
    .line 385
    const-string v2, "Malformed URL"

    .line 386
    .line 387
    const/16 v3, 0x3ec

    .line 388
    .line 389
    invoke-direct {v0, v3, v2}, La0/s;-><init>(ILjava/lang/String;)V

    .line 390
    .line 391
    .line 392
    throw v0
.end method

.method public final j()Ljava/util/Map;
    .locals 1

    .line 1
    iget-object v0, p0, Lb0/a;->p:Lq2/v;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    goto :goto_0

    .line 10
    :cond_0
    iget-object v0, v0, Lq2/v;->l:Lq2/l;

    .line 11
    .line 12
    invoke-virtual {v0}, Lq2/l;->e()Ljava/util/TreeMap;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    :goto_0
    return-object v0
.end method

.method public final m([BII)I
    .locals 6

    .line 1
    if-nez p3, :cond_0

    .line 2
    .line 3
    const/4 p1, 0x0

    .line 4
    goto :goto_1

    .line 5
    :cond_0
    :try_start_0
    iget-wide v0, p0, Lb0/a;->s:J

    .line 6
    .line 7
    const-wide/16 v2, -0x1

    .line 8
    .line 9
    const/4 v4, -0x1

    .line 10
    cmp-long v5, v0, v2

    .line 11
    .line 12
    if-eqz v5, :cond_2

    .line 13
    .line 14
    iget-wide v2, p0, Lb0/a;->t:J

    .line 15
    .line 16
    sub-long/2addr v0, v2

    .line 17
    const-wide/16 v2, 0x0

    .line 18
    .line 19
    cmp-long v5, v0, v2

    .line 20
    .line 21
    if-nez v5, :cond_1

    .line 22
    .line 23
    :goto_0
    const/4 p1, -0x1

    .line 24
    goto :goto_1

    .line 25
    :cond_1
    int-to-long v2, p3

    .line 26
    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    .line 27
    .line 28
    .line 29
    move-result-wide v0

    .line 30
    long-to-int p3, v0

    .line 31
    :cond_2
    iget-object v0, p0, Lb0/a;->q:Ljava/io/InputStream;

    .line 32
    .line 33
    sget v1, LY/x;->a:I

    .line 34
    .line 35
    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    .line 36
    .line 37
    .line 38
    move-result p1

    .line 39
    if-ne p1, v4, :cond_3

    .line 40
    .line 41
    goto :goto_0

    .line 42
    :cond_3
    iget-wide p2, p0, Lb0/a;->t:J

    .line 43
    .line 44
    int-to-long v0, p1

    .line 45
    add-long/2addr p2, v0

    .line 46
    iput-wide p2, p0, Lb0/a;->t:J

    .line 47
    .line 48
    invoke-virtual {p0, p1}, La0/c;->o(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 49
    .line 50
    .line 51
    :goto_1
    return p1

    .line 52
    :catch_0
    move-exception p1

    .line 53
    sget p2, LY/x;->a:I

    .line 54
    .line 55
    const/4 p2, 0x2

    .line 56
    invoke-static {p2, p1}, La0/s;->b(ILjava/io/IOException;)La0/s;

    .line 57
    .line 58
    .line 59
    move-result-object p1

    .line 60
    throw p1
.end method

.method public final s()V
    .locals 1

    .line 1
    iget-object v0, p0, Lb0/a;->p:Lq2/v;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object v0, v0, Lq2/v;->m:Lo1/n;

    .line 6
    .line 7
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    invoke-virtual {v0}, Lo1/n;->close()V

    .line 11
    .line 12
    .line 13
    :cond_0
    const/4 v0, 0x0

    .line 14
    iput-object v0, p0, Lb0/a;->q:Ljava/io/InputStream;

    .line 15
    .line 16
    return-void
.end method

.method public final t(J)V
    .locals 7

    .line 1
    const-wide/16 v0, 0x0

    .line 2
    .line 3
    cmp-long v2, p1, v0

    .line 4
    .line 5
    if-nez v2, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    const/16 v2, 0x1000

    .line 9
    .line 10
    new-array v3, v2, [B

    .line 11
    .line 12
    :goto_0
    cmp-long v4, p1, v0

    .line 13
    .line 14
    if-lez v4, :cond_4

    .line 15
    .line 16
    int-to-long v4, v2

    .line 17
    :try_start_0
    invoke-static {p1, p2, v4, v5}, Ljava/lang/Math;->min(JJ)J

    .line 18
    .line 19
    .line 20
    move-result-wide v4

    .line 21
    long-to-int v5, v4

    .line 22
    iget-object v4, p0, Lb0/a;->q:Ljava/io/InputStream;

    .line 23
    .line 24
    sget v6, LY/x;->a:I

    .line 25
    .line 26
    const/4 v6, 0x0

    .line 27
    invoke-virtual {v4, v3, v6, v5}, Ljava/io/InputStream;->read([BII)I

    .line 28
    .line 29
    .line 30
    move-result v4

    .line 31
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 32
    .line 33
    .line 34
    move-result-object v5

    .line 35
    invoke-virtual {v5}, Ljava/lang/Thread;->isInterrupted()Z

    .line 36
    .line 37
    .line 38
    move-result v5

    .line 39
    if-nez v5, :cond_2

    .line 40
    .line 41
    const/4 v5, -0x1

    .line 42
    if-eq v4, v5, :cond_1

    .line 43
    .line 44
    int-to-long v5, v4

    .line 45
    sub-long/2addr p1, v5

    .line 46
    invoke-virtual {p0, v4}, La0/c;->o(I)V

    .line 47
    .line 48
    .line 49
    goto :goto_0

    .line 50
    :catch_0
    move-exception p1

    .line 51
    goto :goto_1

    .line 52
    :cond_1
    new-instance p1, La0/s;

    .line 53
    .line 54
    const/16 p2, 0x7d8

    .line 55
    .line 56
    invoke-direct {p1, p2}, La0/s;-><init>(I)V

    .line 57
    .line 58
    .line 59
    throw p1

    .line 60
    :cond_2
    new-instance p1, Ljava/io/InterruptedIOException;

    .line 61
    .line 62
    invoke-direct {p1}, Ljava/io/InterruptedIOException;-><init>()V

    .line 63
    .line 64
    .line 65
    throw p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 66
    :goto_1
    instance-of p2, p1, La0/s;

    .line 67
    .line 68
    if-eqz p2, :cond_3

    .line 69
    .line 70
    check-cast p1, La0/s;

    .line 71
    .line 72
    throw p1

    .line 73
    :cond_3
    new-instance p1, La0/s;

    .line 74
    .line 75
    const/16 p2, 0x7d0

    .line 76
    .line 77
    invoke-direct {p1, p2}, La0/s;-><init>(I)V

    .line 78
    .line 79
    .line 80
    throw p1

    .line 81
    :cond_4
    return-void
.end method
