.class public final Lv2/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lq2/o;


# instance fields
.field public final synthetic a:I

.field public final b:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lq2/b;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lv2/a;->a:I

    const-string v0, "cookieJar"

    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv2/a;->b:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lq2/r;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lv2/a;->a:I

    const-string v0, "client"

    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv2/a;->b:Ljava/lang/Object;

    return-void
.end method

.method public static d(Lq2/v;I)I
    .locals 1

    .line 1
    const-string v0, "Retry-After"

    .line 2
    .line 3
    invoke-static {v0, p0}, Lq2/v;->a(Ljava/lang/String;Lq2/v;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_0

    .line 8
    .line 9
    return p1

    .line 10
    :cond_0
    const-string p1, "\\d+"

    .line 11
    .line 12
    invoke-static {p1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    const-string v0, "compile(...)"

    .line 17
    .line 18
    invoke-static {p1, v0}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->matches()Z

    .line 26
    .line 27
    .line 28
    move-result p1

    .line 29
    if-eqz p1, :cond_1

    .line 30
    .line 31
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    const-string p1, "valueOf(header)"

    .line 36
    .line 37
    invoke-static {p0, p1}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    .line 41
    .line 42
    .line 43
    move-result p0

    .line 44
    return p0

    .line 45
    :cond_1
    const p0, 0x7fffffff

    .line 46
    .line 47
    .line 48
    return p0
.end method


# virtual methods
.method public final a(Lv2/f;)Lq2/v;
    .locals 30

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v2, p1

    .line 4
    .line 5
    iget v0, v1, Lv2/a;->a:I

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    iget-object v0, v2, Lv2/f;->e:Le0/d;

    .line 11
    .line 12
    iget-object v3, v2, Lv2/f;->a:Lu2/j;

    .line 13
    .line 14
    sget-object v4, LN1/r;->g:LN1/r;

    .line 15
    .line 16
    move-object v8, v4

    .line 17
    const/4 v9, 0x0

    .line 18
    const/4 v10, 0x0

    .line 19
    move-object v4, v0

    .line 20
    :goto_0
    const/4 v0, 0x1

    .line 21
    :goto_1
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 22
    .line 23
    .line 24
    const-string v11, "request"

    .line 25
    .line 26
    invoke-static {v4, v11}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    iget-object v11, v3, Lu2/j;->o:Lu2/e;

    .line 30
    .line 31
    if-nez v11, :cond_f

    .line 32
    .line 33
    monitor-enter v3

    .line 34
    :try_start_0
    iget-boolean v11, v3, Lu2/j;->q:Z

    .line 35
    .line 36
    if-nez v11, :cond_e

    .line 37
    .line 38
    iget-boolean v11, v3, Lu2/j;->p:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 39
    .line 40
    if-nez v11, :cond_d

    .line 41
    .line 42
    monitor-exit v3

    .line 43
    if-eqz v0, :cond_2

    .line 44
    .line 45
    new-instance v0, Lu2/f;

    .line 46
    .line 47
    iget-object v11, v3, Lu2/j;->i:Lu2/n;

    .line 48
    .line 49
    iget-object v12, v4, Le0/d;->b:Ljava/lang/Object;

    .line 50
    .line 51
    check-cast v12, Lq2/n;

    .line 52
    .line 53
    iget-boolean v13, v12, Lq2/n;->i:Z

    .line 54
    .line 55
    iget-object v14, v3, Lu2/j;->g:Lq2/r;

    .line 56
    .line 57
    if-eqz v13, :cond_1

    .line 58
    .line 59
    iget-object v13, v14, Lq2/r;->u:Ljavax/net/ssl/SSLSocketFactory;

    .line 60
    .line 61
    if-eqz v13, :cond_0

    .line 62
    .line 63
    iget-object v15, v14, Lq2/r;->y:LC2/c;

    .line 64
    .line 65
    iget-object v5, v14, Lq2/r;->z:Lq2/f;

    .line 66
    .line 67
    move-object/from16 v23, v5

    .line 68
    .line 69
    move-object/from16 v21, v13

    .line 70
    .line 71
    move-object/from16 v22, v15

    .line 72
    .line 73
    goto :goto_2

    .line 74
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 75
    .line 76
    const-string v2, "CLEARTEXT-only client"

    .line 77
    .line 78
    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 79
    .line 80
    .line 81
    throw v0

    .line 82
    :cond_1
    const/16 v21, 0x0

    .line 83
    .line 84
    const/16 v22, 0x0

    .line 85
    .line 86
    const/16 v23, 0x0

    .line 87
    .line 88
    :goto_2
    new-instance v5, Lq2/a;

    .line 89
    .line 90
    iget-object v13, v14, Lq2/r;->q:Lq2/b;

    .line 91
    .line 92
    iget-object v15, v14, Lq2/r;->t:Ljavax/net/SocketFactory;

    .line 93
    .line 94
    iget-object v7, v14, Lq2/r;->s:Lq2/b;

    .line 95
    .line 96
    iget-object v6, v14, Lq2/r;->x:Ljava/util/List;

    .line 97
    .line 98
    move-object/from16 v28, v8

    .line 99
    .line 100
    iget-object v8, v14, Lq2/r;->w:Ljava/util/List;

    .line 101
    .line 102
    iget-object v14, v14, Lq2/r;->r:Ljava/net/ProxySelector;

    .line 103
    .line 104
    move/from16 v29, v10

    .line 105
    .line 106
    iget-object v10, v12, Lq2/n;->d:Ljava/lang/String;

    .line 107
    .line 108
    iget v12, v12, Lq2/n;->e:I

    .line 109
    .line 110
    move-object/from16 v16, v5

    .line 111
    .line 112
    move-object/from16 v17, v10

    .line 113
    .line 114
    move/from16 v18, v12

    .line 115
    .line 116
    move-object/from16 v19, v13

    .line 117
    .line 118
    move-object/from16 v20, v15

    .line 119
    .line 120
    move-object/from16 v24, v7

    .line 121
    .line 122
    move-object/from16 v25, v6

    .line 123
    .line 124
    move-object/from16 v26, v8

    .line 125
    .line 126
    move-object/from16 v27, v14

    .line 127
    .line 128
    invoke-direct/range {v16 .. v27}, Lq2/a;-><init>(Ljava/lang/String;ILq2/b;Ljavax/net/SocketFactory;Ljavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/HostnameVerifier;Lq2/f;Lq2/b;Ljava/util/List;Ljava/util/List;Ljava/net/ProxySelector;)V

    .line 129
    .line 130
    .line 131
    invoke-direct {v0, v11, v5, v3}, Lu2/f;-><init>(Lu2/n;Lq2/a;Lu2/j;)V

    .line 132
    .line 133
    .line 134
    iput-object v0, v3, Lu2/j;->m:Lu2/f;

    .line 135
    .line 136
    goto :goto_3

    .line 137
    :cond_2
    move-object/from16 v28, v8

    .line 138
    .line 139
    move/from16 v29, v10

    .line 140
    .line 141
    :goto_3
    :try_start_1
    iget-boolean v0, v3, Lu2/j;->s:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 142
    .line 143
    if-nez v0, :cond_c

    .line 144
    .line 145
    :try_start_2
    invoke-virtual {v2, v4}, Lv2/f;->b(Le0/d;)Lq2/v;

    .line 146
    .line 147
    .line 148
    move-result-object v0
    :try_end_2
    .catch Lu2/o; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 149
    if-eqz v9, :cond_4

    .line 150
    .line 151
    :try_start_3
    invoke-virtual {v0}, Lq2/v;->d()Lq2/u;

    .line 152
    .line 153
    .line 154
    move-result-object v0

    .line 155
    invoke-virtual {v9}, Lq2/v;->d()Lq2/u;

    .line 156
    .line 157
    .line 158
    move-result-object v4

    .line 159
    const/4 v5, 0x0

    .line 160
    iput-object v5, v4, Lq2/u;->g:Lo1/n;

    .line 161
    .line 162
    invoke-virtual {v4}, Lq2/u;->a()Lq2/v;

    .line 163
    .line 164
    .line 165
    move-result-object v4

    .line 166
    iget-object v6, v4, Lq2/v;->m:Lo1/n;

    .line 167
    .line 168
    if-nez v6, :cond_3

    .line 169
    .line 170
    iput-object v4, v0, Lq2/u;->j:Lq2/v;

    .line 171
    .line 172
    invoke-virtual {v0}, Lq2/u;->a()Lq2/v;

    .line 173
    .line 174
    .line 175
    move-result-object v0

    .line 176
    :goto_4
    move-object v9, v0

    .line 177
    goto :goto_5

    .line 178
    :catchall_0
    move-exception v0

    .line 179
    const/4 v2, 0x1

    .line 180
    goto/16 :goto_9

    .line 181
    .line 182
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 183
    .line 184
    const-string v2, "priorResponse.body != null"

    .line 185
    .line 186
    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 187
    .line 188
    .line 189
    throw v0

    .line 190
    :cond_4
    const/4 v5, 0x0

    .line 191
    goto :goto_4

    .line 192
    :goto_5
    iget-object v0, v3, Lu2/j;->o:Lu2/e;

    .line 193
    .line 194
    invoke-virtual {v1, v9, v0}, Lv2/a;->b(Lq2/v;Lu2/e;)Le0/d;

    .line 195
    .line 196
    .line 197
    move-result-object v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 198
    if-nez v4, :cond_5

    .line 199
    .line 200
    const/4 v6, 0x0

    .line 201
    invoke-virtual {v3, v6}, Lu2/j;->g(Z)V

    .line 202
    .line 203
    .line 204
    return-object v9

    .line 205
    :cond_5
    :try_start_4
    iget-object v0, v9, Lq2/v;->m:Lo1/n;

    .line 206
    .line 207
    if-eqz v0, :cond_6

    .line 208
    .line 209
    invoke-static {v0}, Lr2/b;->c(Ljava/io/Closeable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 210
    .line 211
    .line 212
    :cond_6
    add-int/lit8 v10, v29, 0x1

    .line 213
    .line 214
    const/16 v0, 0x14

    .line 215
    .line 216
    if-gt v10, v0, :cond_7

    .line 217
    .line 218
    const/4 v6, 0x1

    .line 219
    invoke-virtual {v3, v6}, Lu2/j;->g(Z)V

    .line 220
    .line 221
    .line 222
    move-object/from16 v8, v28

    .line 223
    .line 224
    goto/16 :goto_0

    .line 225
    .line 226
    :cond_7
    :try_start_5
    new-instance v0, Ljava/net/ProtocolException;

    .line 227
    .line 228
    new-instance v2, Ljava/lang/StringBuilder;

    .line 229
    .line 230
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 231
    .line 232
    .line 233
    const-string v4, "Too many follow-up requests: "

    .line 234
    .line 235
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 236
    .line 237
    .line 238
    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 239
    .line 240
    .line 241
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 242
    .line 243
    .line 244
    move-result-object v2

    .line 245
    invoke-direct {v0, v2}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    .line 246
    .line 247
    .line 248
    throw v0

    .line 249
    :catch_0
    move-exception v0

    .line 250
    const/4 v5, 0x0

    .line 251
    move-object v6, v0

    .line 252
    nop

    .line 253
    instance-of v0, v6, Lx2/a;

    .line 254
    .line 255
    const/4 v7, 0x1

    .line 256
    xor-int/2addr v0, v7

    .line 257
    invoke-virtual {v1, v6, v3, v4, v0}, Lv2/a;->c(Ljava/io/IOException;Lu2/j;Le0/d;Z)Z

    .line 258
    .line 259
    .line 260
    move-result v0

    .line 261
    if-eqz v0, :cond_8

    .line 262
    .line 263
    move-object/from16 v8, v28

    .line 264
    .line 265
    invoke-static {v8, v6}, LN1/i;->G0(Ljava/util/List;Ljava/lang/Object;)Ljava/util/ArrayList;

    .line 266
    .line 267
    .line 268
    move-result-object v8
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 269
    invoke-virtual {v3, v7}, Lu2/j;->g(Z)V

    .line 270
    .line 271
    .line 272
    :goto_6
    move/from16 v10, v29

    .line 273
    .line 274
    const/4 v0, 0x0

    .line 275
    goto/16 :goto_1

    .line 276
    .line 277
    :cond_8
    move-object/from16 v8, v28

    .line 278
    .line 279
    :try_start_6
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 280
    .line 281
    .line 282
    move-result-object v0

    .line 283
    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 284
    .line 285
    .line 286
    move-result v2

    .line 287
    if-eqz v2, :cond_9

    .line 288
    .line 289
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 290
    .line 291
    .line 292
    move-result-object v2

    .line 293
    check-cast v2, Ljava/lang/Exception;

    .line 294
    .line 295
    invoke-static {v6, v2}, Landroid/support/v4/media/session/b;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    .line 296
    .line 297
    .line 298
    goto :goto_7

    .line 299
    :cond_9
    throw v6

    .line 300
    :catch_1
    move-exception v0

    .line 301
    move-object/from16 v8, v28

    .line 302
    .line 303
    const/4 v5, 0x0

    .line 304
    move-object v6, v0

    .line 305
    iget-object v0, v6, Lu2/o;->h:Ljava/io/IOException;

    .line 306
    .line 307
    const/4 v7, 0x0

    .line 308
    invoke-virtual {v1, v0, v3, v4, v7}, Lv2/a;->c(Ljava/io/IOException;Lu2/j;Le0/d;Z)Z

    .line 309
    .line 310
    .line 311
    move-result v0

    .line 312
    if-eqz v0, :cond_a

    .line 313
    .line 314
    iget-object v0, v6, Lu2/o;->g:Ljava/io/IOException;

    .line 315
    .line 316
    invoke-static {v8, v0}, LN1/i;->G0(Ljava/util/List;Ljava/lang/Object;)Ljava/util/ArrayList;

    .line 317
    .line 318
    .line 319
    move-result-object v8
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 320
    const/4 v6, 0x1

    .line 321
    invoke-virtual {v3, v6}, Lu2/j;->g(Z)V

    .line 322
    .line 323
    .line 324
    goto :goto_6

    .line 325
    :cond_a
    :try_start_7
    iget-object v0, v6, Lu2/o;->g:Ljava/io/IOException;

    .line 326
    .line 327
    const-string v2, "<this>"

    .line 328
    .line 329
    invoke-static {v0, v2}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 330
    .line 331
    .line 332
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 333
    .line 334
    .line 335
    move-result-object v2

    .line 336
    :goto_8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 337
    .line 338
    .line 339
    move-result v4

    .line 340
    if-eqz v4, :cond_b

    .line 341
    .line 342
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 343
    .line 344
    .line 345
    move-result-object v4

    .line 346
    check-cast v4, Ljava/lang/Exception;

    .line 347
    .line 348
    invoke-static {v0, v4}, Landroid/support/v4/media/session/b;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    .line 349
    .line 350
    .line 351
    goto :goto_8

    .line 352
    :cond_b
    throw v0

    .line 353
    :cond_c
    new-instance v0, Ljava/io/IOException;

    .line 354
    .line 355
    const-string v2, "Canceled"

    .line 356
    .line 357
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 358
    .line 359
    .line 360
    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 361
    :goto_9
    invoke-virtual {v3, v2}, Lu2/j;->g(Z)V

    .line 362
    .line 363
    .line 364
    throw v0

    .line 365
    :cond_d
    :try_start_8
    const-string v0, "Check failed."

    .line 366
    .line 367
    new-instance v2, Ljava/lang/IllegalStateException;

    .line 368
    .line 369
    invoke-direct {v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 370
    .line 371
    .line 372
    throw v2

    .line 373
    :catchall_1
    move-exception v0

    .line 374
    goto :goto_a

    .line 375
    :cond_e
    const-string v0, "cannot make a new request because the previous response is still open: please call response.close()"

    .line 376
    .line 377
    new-instance v2, Ljava/lang/IllegalStateException;

    .line 378
    .line 379
    invoke-direct {v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 380
    .line 381
    .line 382
    throw v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 383
    :goto_a
    monitor-exit v3

    .line 384
    throw v0

    .line 385
    :cond_f
    const-string v0, "Check failed."

    .line 386
    .line 387
    new-instance v2, Ljava/lang/IllegalStateException;

    .line 388
    .line 389
    invoke-direct {v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 390
    .line 391
    .line 392
    throw v2

    .line 393
    :pswitch_0
    iget-object v0, v2, Lv2/f;->e:Le0/d;

    .line 394
    .line 395
    invoke-virtual {v0}, Le0/d;->j()LB/g;

    .line 396
    .line 397
    .line 398
    move-result-object v3

    .line 399
    const-wide/16 v6, -0x1

    .line 400
    .line 401
    const-string v4, "Content-Type"

    .line 402
    .line 403
    const-string v5, "Content-Length"

    .line 404
    .line 405
    iget-object v8, v0, Le0/d;->e:Ljava/lang/Object;

    .line 406
    .line 407
    check-cast v8, Lq2/t;

    .line 408
    .line 409
    if-eqz v8, :cond_12

    .line 410
    .line 411
    iget-object v9, v8, Lq2/t;->a:Lq2/p;

    .line 412
    .line 413
    if-eqz v9, :cond_10

    .line 414
    .line 415
    iget-object v9, v9, Lq2/p;->a:Ljava/lang/String;

    .line 416
    .line 417
    invoke-virtual {v3, v4, v9}, LB/g;->p(Ljava/lang/String;Ljava/lang/String;)V

    .line 418
    .line 419
    .line 420
    :cond_10
    iget v8, v8, Lq2/t;->b:I

    .line 421
    .line 422
    int-to-long v8, v8

    .line 423
    const-string v10, "Transfer-Encoding"

    .line 424
    .line 425
    cmp-long v11, v8, v6

    .line 426
    .line 427
    if-eqz v11, :cond_11

    .line 428
    .line 429
    invoke-static {v8, v9}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 430
    .line 431
    .line 432
    move-result-object v8

    .line 433
    invoke-virtual {v3, v5, v8}, LB/g;->p(Ljava/lang/String;Ljava/lang/String;)V

    .line 434
    .line 435
    .line 436
    iget-object v8, v3, LB/g;->j:Ljava/lang/Object;

    .line 437
    .line 438
    check-cast v8, Lp0/c;

    .line 439
    .line 440
    invoke-virtual {v8, v10}, Lp0/c;->j(Ljava/lang/String;)V

    .line 441
    .line 442
    .line 443
    goto :goto_b

    .line 444
    :cond_11
    const-string v8, "chunked"

    .line 445
    .line 446
    invoke-virtual {v3, v10, v8}, LB/g;->p(Ljava/lang/String;Ljava/lang/String;)V

    .line 447
    .line 448
    .line 449
    iget-object v8, v3, LB/g;->j:Ljava/lang/Object;

    .line 450
    .line 451
    check-cast v8, Lp0/c;

    .line 452
    .line 453
    invoke-virtual {v8, v5}, Lp0/c;->j(Ljava/lang/String;)V

    .line 454
    .line 455
    .line 456
    :cond_12
    :goto_b
    iget-object v8, v0, Le0/d;->d:Ljava/lang/Object;

    .line 457
    .line 458
    check-cast v8, Lq2/l;

    .line 459
    .line 460
    const-string v9, "Host"

    .line 461
    .line 462
    invoke-virtual {v8, v9}, Lq2/l;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 463
    .line 464
    .line 465
    move-result-object v10

    .line 466
    const/4 v11, 0x0

    .line 467
    iget-object v12, v0, Le0/d;->b:Ljava/lang/Object;

    .line 468
    .line 469
    check-cast v12, Lq2/n;

    .line 470
    .line 471
    if-nez v10, :cond_13

    .line 472
    .line 473
    invoke-static {v12, v11}, Lr2/b;->v(Lq2/n;Z)Ljava/lang/String;

    .line 474
    .line 475
    .line 476
    move-result-object v10

    .line 477
    invoke-virtual {v3, v9, v10}, LB/g;->p(Ljava/lang/String;Ljava/lang/String;)V

    .line 478
    .line 479
    .line 480
    :cond_13
    const-string v9, "Connection"

    .line 481
    .line 482
    invoke-virtual {v8, v9}, Lq2/l;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 483
    .line 484
    .line 485
    move-result-object v10

    .line 486
    if-nez v10, :cond_14

    .line 487
    .line 488
    const-string v10, "Keep-Alive"

    .line 489
    .line 490
    invoke-virtual {v3, v9, v10}, LB/g;->p(Ljava/lang/String;Ljava/lang/String;)V

    .line 491
    .line 492
    .line 493
    :cond_14
    const-string v9, "Accept-Encoding"

    .line 494
    .line 495
    invoke-virtual {v8, v9}, Lq2/l;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 496
    .line 497
    .line 498
    move-result-object v10

    .line 499
    const-string v13, "gzip"

    .line 500
    .line 501
    if-nez v10, :cond_15

    .line 502
    .line 503
    const-string v10, "Range"

    .line 504
    .line 505
    invoke-virtual {v8, v10}, Lq2/l;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 506
    .line 507
    .line 508
    move-result-object v10

    .line 509
    if-nez v10, :cond_15

    .line 510
    .line 511
    invoke-virtual {v3, v9, v13}, LB/g;->p(Ljava/lang/String;Ljava/lang/String;)V

    .line 512
    .line 513
    .line 514
    const/4 v11, 0x1

    .line 515
    :cond_15
    iget-object v9, v1, Lv2/a;->b:Ljava/lang/Object;

    .line 516
    .line 517
    check-cast v9, Lq2/b;

    .line 518
    .line 519
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 520
    .line 521
    .line 522
    const-string v10, "url"

    .line 523
    .line 524
    invoke-static {v12, v10}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 525
    .line 526
    .line 527
    const-string v10, "User-Agent"

    .line 528
    .line 529
    invoke-virtual {v8, v10}, Lq2/l;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 530
    .line 531
    .line 532
    move-result-object v8

    .line 533
    if-nez v8, :cond_16

    .line 534
    .line 535
    const-string v8, "okhttp/4.12.0"

    .line 536
    .line 537
    invoke-virtual {v3, v10, v8}, LB/g;->p(Ljava/lang/String;Ljava/lang/String;)V

    .line 538
    .line 539
    .line 540
    :cond_16
    invoke-virtual {v3}, LB/g;->f()Le0/d;

    .line 541
    .line 542
    .line 543
    move-result-object v3

    .line 544
    invoke-virtual {v2, v3}, Lv2/f;->b(Le0/d;)Lq2/v;

    .line 545
    .line 546
    .line 547
    move-result-object v2

    .line 548
    iget-object v3, v2, Lq2/v;->l:Lq2/l;

    .line 549
    .line 550
    invoke-static {v9, v12, v3}, Lv2/e;->b(Lq2/b;Lq2/n;Lq2/l;)V

    .line 551
    .line 552
    .line 553
    invoke-virtual {v2}, Lq2/v;->d()Lq2/u;

    .line 554
    .line 555
    .line 556
    move-result-object v10

    .line 557
    iput-object v0, v10, Lq2/u;->a:Le0/d;

    .line 558
    .line 559
    if-eqz v11, :cond_17

    .line 560
    .line 561
    const-string v0, "Content-Encoding"

    .line 562
    .line 563
    invoke-static {v0, v2}, Lq2/v;->a(Ljava/lang/String;Lq2/v;)Ljava/lang/String;

    .line 564
    .line 565
    .line 566
    move-result-object v8

    .line 567
    invoke-virtual {v13, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 568
    .line 569
    .line 570
    move-result v8

    .line 571
    if-eqz v8, :cond_17

    .line 572
    .line 573
    invoke-static {v2}, Lv2/e;->a(Lq2/v;)Z

    .line 574
    .line 575
    .line 576
    move-result v8

    .line 577
    if-eqz v8, :cond_17

    .line 578
    .line 579
    iget-object v8, v2, Lq2/v;->m:Lo1/n;

    .line 580
    .line 581
    if-eqz v8, :cond_17

    .line 582
    .line 583
    new-instance v9, LD2/r;

    .line 584
    .line 585
    invoke-virtual {v8}, Lo1/n;->f()LD2/j;

    .line 586
    .line 587
    .line 588
    move-result-object v8

    .line 589
    invoke-direct {v9, v8}, LD2/r;-><init>(LD2/H;)V

    .line 590
    .line 591
    .line 592
    invoke-virtual {v3}, Lq2/l;->d()Lp0/c;

    .line 593
    .line 594
    .line 595
    move-result-object v3

    .line 596
    invoke-virtual {v3, v0}, Lp0/c;->j(Ljava/lang/String;)V

    .line 597
    .line 598
    .line 599
    invoke-virtual {v3, v5}, Lp0/c;->j(Ljava/lang/String;)V

    .line 600
    .line 601
    .line 602
    invoke-virtual {v3}, Lp0/c;->h()Lq2/l;

    .line 603
    .line 604
    .line 605
    move-result-object v0

    .line 606
    invoke-virtual {v0}, Lq2/l;->d()Lp0/c;

    .line 607
    .line 608
    .line 609
    move-result-object v0

    .line 610
    iput-object v0, v10, Lq2/u;->f:Lp0/c;

    .line 611
    .line 612
    invoke-static {v4, v2}, Lq2/v;->a(Ljava/lang/String;Lq2/v;)Ljava/lang/String;

    .line 613
    .line 614
    .line 615
    move-result-object v5

    .line 616
    new-instance v0, Lq2/w;

    .line 617
    .line 618
    invoke-static {v9}, Ly2/l;->i(LD2/H;)LD2/B;

    .line 619
    .line 620
    .line 621
    move-result-object v8

    .line 622
    const/4 v9, 0x1

    .line 623
    move-object v4, v0

    .line 624
    invoke-direct/range {v4 .. v9}, Lq2/w;-><init>(Ljava/lang/Object;JLD2/j;I)V

    .line 625
    .line 626
    .line 627
    iput-object v0, v10, Lq2/u;->g:Lo1/n;

    .line 628
    .line 629
    :cond_17
    invoke-virtual {v10}, Lq2/u;->a()Lq2/v;

    .line 630
    .line 631
    .line 632
    move-result-object v0

    .line 633
    return-object v0

    .line 634
    nop

    .line 635
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public b(Lq2/v;Lu2/e;)Le0/d;
    .locals 10

    .line 1
    const/4 v0, 0x0

    .line 2
    if-eqz p2, :cond_0

    .line 3
    .line 4
    iget-object v1, p2, Lu2/e;->e:Lu2/m;

    .line 5
    .line 6
    if-eqz v1, :cond_0

    .line 7
    .line 8
    iget-object v1, v1, Lu2/m;->b:Lq2/x;

    .line 9
    .line 10
    goto :goto_0

    .line 11
    :cond_0
    move-object v1, v0

    .line 12
    :goto_0
    iget v2, p1, Lq2/v;->j:I

    .line 13
    .line 14
    iget-object v3, p1, Lq2/v;->g:Le0/d;

    .line 15
    .line 16
    iget-object v3, v3, Le0/d;->c:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast v3, Ljava/lang/String;

    .line 19
    .line 20
    const/4 v4, 0x0

    .line 21
    const/4 v5, 0x1

    .line 22
    const/16 v6, 0x134

    .line 23
    .line 24
    const/16 v7, 0x133

    .line 25
    .line 26
    if-eq v2, v7, :cond_e

    .line 27
    .line 28
    if-eq v2, v6, :cond_e

    .line 29
    .line 30
    const/16 v8, 0x191

    .line 31
    .line 32
    if-eq v2, v8, :cond_d

    .line 33
    .line 34
    const/16 v8, 0x1a5

    .line 35
    .line 36
    if-eq v2, v8, :cond_a

    .line 37
    .line 38
    const/16 p2, 0x1f7

    .line 39
    .line 40
    if-eq v2, p2, :cond_7

    .line 41
    .line 42
    const/16 p2, 0x197

    .line 43
    .line 44
    if-eq v2, p2, :cond_5

    .line 45
    .line 46
    const/16 p2, 0x198

    .line 47
    .line 48
    if-eq v2, p2, :cond_1

    .line 49
    .line 50
    packed-switch v2, :pswitch_data_0

    .line 51
    .line 52
    .line 53
    return-object v0

    .line 54
    :cond_1
    iget-object v1, p0, Lv2/a;->b:Ljava/lang/Object;

    .line 55
    .line 56
    check-cast v1, Lq2/r;

    .line 57
    .line 58
    iget-boolean v1, v1, Lq2/r;->l:Z

    .line 59
    .line 60
    if-nez v1, :cond_2

    .line 61
    .line 62
    return-object v0

    .line 63
    :cond_2
    iget-object v1, p1, Lq2/v;->p:Lq2/v;

    .line 64
    .line 65
    if-eqz v1, :cond_3

    .line 66
    .line 67
    iget v1, v1, Lq2/v;->j:I

    .line 68
    .line 69
    if-ne v1, p2, :cond_3

    .line 70
    .line 71
    return-object v0

    .line 72
    :cond_3
    invoke-static {p1, v4}, Lv2/a;->d(Lq2/v;I)I

    .line 73
    .line 74
    .line 75
    move-result p2

    .line 76
    if-lez p2, :cond_4

    .line 77
    .line 78
    return-object v0

    .line 79
    :cond_4
    iget-object p1, p1, Lq2/v;->g:Le0/d;

    .line 80
    .line 81
    return-object p1

    .line 82
    :cond_5
    invoke-static {v1}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 83
    .line 84
    .line 85
    iget-object p1, v1, Lq2/x;->b:Ljava/net/Proxy;

    .line 86
    .line 87
    invoke-virtual {p1}, Ljava/net/Proxy;->type()Ljava/net/Proxy$Type;

    .line 88
    .line 89
    .line 90
    move-result-object p1

    .line 91
    sget-object p2, Ljava/net/Proxy$Type;->HTTP:Ljava/net/Proxy$Type;

    .line 92
    .line 93
    if-ne p1, p2, :cond_6

    .line 94
    .line 95
    iget-object p1, p0, Lv2/a;->b:Ljava/lang/Object;

    .line 96
    .line 97
    check-cast p1, Lq2/r;

    .line 98
    .line 99
    iget-object p1, p1, Lq2/r;->s:Lq2/b;

    .line 100
    .line 101
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 102
    .line 103
    .line 104
    return-object v0

    .line 105
    :cond_6
    new-instance p1, Ljava/net/ProtocolException;

    .line 106
    .line 107
    const-string p2, "Received HTTP_PROXY_AUTH (407) code while not using proxy"

    .line 108
    .line 109
    invoke-direct {p1, p2}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    .line 110
    .line 111
    .line 112
    throw p1

    .line 113
    :cond_7
    iget-object v1, p1, Lq2/v;->p:Lq2/v;

    .line 114
    .line 115
    if-eqz v1, :cond_8

    .line 116
    .line 117
    iget v1, v1, Lq2/v;->j:I

    .line 118
    .line 119
    if-ne v1, p2, :cond_8

    .line 120
    .line 121
    return-object v0

    .line 122
    :cond_8
    const p2, 0x7fffffff

    .line 123
    .line 124
    .line 125
    invoke-static {p1, p2}, Lv2/a;->d(Lq2/v;I)I

    .line 126
    .line 127
    .line 128
    move-result p2

    .line 129
    if-nez p2, :cond_9

    .line 130
    .line 131
    iget-object p1, p1, Lq2/v;->g:Le0/d;

    .line 132
    .line 133
    return-object p1

    .line 134
    :cond_9
    return-object v0

    .line 135
    :cond_a
    if-eqz p2, :cond_c

    .line 136
    .line 137
    iget-object v1, p2, Lu2/e;->b:Lu2/f;

    .line 138
    .line 139
    iget-object v1, v1, Lu2/f;->b:Lq2/a;

    .line 140
    .line 141
    iget-object v1, v1, Lq2/a;->h:Lq2/n;

    .line 142
    .line 143
    iget-object v1, v1, Lq2/n;->d:Ljava/lang/String;

    .line 144
    .line 145
    iget-object v2, p2, Lu2/e;->e:Lu2/m;

    .line 146
    .line 147
    iget-object v2, v2, Lu2/m;->b:Lq2/x;

    .line 148
    .line 149
    iget-object v2, v2, Lq2/x;->a:Lq2/a;

    .line 150
    .line 151
    iget-object v2, v2, Lq2/a;->h:Lq2/n;

    .line 152
    .line 153
    iget-object v2, v2, Lq2/n;->d:Ljava/lang/String;

    .line 154
    .line 155
    invoke-static {v1, v2}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 156
    .line 157
    .line 158
    move-result v1

    .line 159
    if-eqz v1, :cond_b

    .line 160
    .line 161
    goto :goto_1

    .line 162
    :cond_b
    iget-object p2, p2, Lu2/e;->e:Lu2/m;

    .line 163
    .line 164
    monitor-enter p2

    .line 165
    :try_start_0
    iput-boolean v5, p2, Lu2/m;->k:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 166
    .line 167
    monitor-exit p2

    .line 168
    iget-object p1, p1, Lq2/v;->g:Le0/d;

    .line 169
    .line 170
    return-object p1

    .line 171
    :catchall_0
    move-exception p1

    .line 172
    :try_start_1
    monitor-exit p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 173
    throw p1

    .line 174
    :cond_c
    :goto_1
    return-object v0

    .line 175
    :cond_d
    iget-object p1, p0, Lv2/a;->b:Ljava/lang/Object;

    .line 176
    .line 177
    check-cast p1, Lq2/r;

    .line 178
    .line 179
    iget-object p1, p1, Lq2/r;->m:Lq2/b;

    .line 180
    .line 181
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 182
    .line 183
    .line 184
    return-object v0

    .line 185
    :cond_e
    :pswitch_0
    iget-object p2, p0, Lv2/a;->b:Ljava/lang/Object;

    .line 186
    .line 187
    check-cast p2, Lq2/r;

    .line 188
    .line 189
    iget-boolean v1, p2, Lq2/r;->n:Z

    .line 190
    .line 191
    if-nez v1, :cond_f

    .line 192
    .line 193
    goto/16 :goto_5

    .line 194
    .line 195
    :cond_f
    const-string v1, "Location"

    .line 196
    .line 197
    invoke-static {v1, p1}, Lq2/v;->a(Ljava/lang/String;Lq2/v;)Ljava/lang/String;

    .line 198
    .line 199
    .line 200
    move-result-object v1

    .line 201
    if-nez v1, :cond_10

    .line 202
    .line 203
    goto/16 :goto_5

    .line 204
    .line 205
    :cond_10
    iget-object v2, p1, Lq2/v;->g:Le0/d;

    .line 206
    .line 207
    iget-object v8, v2, Le0/d;->b:Ljava/lang/Object;

    .line 208
    .line 209
    check-cast v8, Lq2/n;

    .line 210
    .line 211
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 212
    .line 213
    .line 214
    :try_start_2
    new-instance v9, Lq2/m;

    .line 215
    .line 216
    invoke-direct {v9}, Lq2/m;-><init>()V

    .line 217
    .line 218
    .line 219
    invoke-virtual {v9, v8, v1}, Lq2/m;->e(Lq2/n;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_0

    .line 220
    .line 221
    .line 222
    goto :goto_2

    .line 223
    :catch_0
    nop

    .line 224
    move-object v9, v0

    .line 225
    :goto_2
    if-eqz v9, :cond_11

    .line 226
    .line 227
    invoke-virtual {v9}, Lq2/m;->b()Lq2/n;

    .line 228
    .line 229
    .line 230
    move-result-object v1

    .line 231
    goto :goto_3

    .line 232
    :cond_11
    move-object v1, v0

    .line 233
    :goto_3
    if-nez v1, :cond_12

    .line 234
    .line 235
    goto/16 :goto_5

    .line 236
    .line 237
    :cond_12
    iget-object v8, v2, Le0/d;->b:Ljava/lang/Object;

    .line 238
    .line 239
    check-cast v8, Lq2/n;

    .line 240
    .line 241
    iget-object v8, v8, Lq2/n;->a:Ljava/lang/String;

    .line 242
    .line 243
    iget-object v9, v1, Lq2/n;->a:Ljava/lang/String;

    .line 244
    .line 245
    invoke-static {v9, v8}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 246
    .line 247
    .line 248
    move-result v8

    .line 249
    if-nez v8, :cond_13

    .line 250
    .line 251
    iget-boolean p2, p2, Lq2/r;->o:Z

    .line 252
    .line 253
    if-nez p2, :cond_13

    .line 254
    .line 255
    goto :goto_5

    .line 256
    :cond_13
    invoke-virtual {v2}, Le0/d;->j()LB/g;

    .line 257
    .line 258
    .line 259
    move-result-object p2

    .line 260
    invoke-static {v3}, Li/a;->q(Ljava/lang/String;)Z

    .line 261
    .line 262
    .line 263
    move-result v8

    .line 264
    if-eqz v8, :cond_18

    .line 265
    .line 266
    const-string v8, "PROPFIND"

    .line 267
    .line 268
    invoke-virtual {v3, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 269
    .line 270
    .line 271
    move-result v9

    .line 272
    iget p1, p1, Lq2/v;->j:I

    .line 273
    .line 274
    if-nez v9, :cond_14

    .line 275
    .line 276
    if-eq p1, v6, :cond_14

    .line 277
    .line 278
    if-ne p1, v7, :cond_15

    .line 279
    .line 280
    :cond_14
    const/4 v4, 0x1

    .line 281
    :cond_15
    invoke-virtual {v3, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 282
    .line 283
    .line 284
    move-result v5

    .line 285
    if-nez v5, :cond_16

    .line 286
    .line 287
    if-eq p1, v6, :cond_16

    .line 288
    .line 289
    if-eq p1, v7, :cond_16

    .line 290
    .line 291
    const-string p1, "GET"

    .line 292
    .line 293
    invoke-virtual {p2, p1, v0}, LB/g;->v(Ljava/lang/String;Lq2/t;)V

    .line 294
    .line 295
    .line 296
    goto :goto_4

    .line 297
    :cond_16
    if-eqz v4, :cond_17

    .line 298
    .line 299
    iget-object p1, v2, Le0/d;->e:Ljava/lang/Object;

    .line 300
    .line 301
    move-object v0, p1

    .line 302
    check-cast v0, Lq2/t;

    .line 303
    .line 304
    :cond_17
    invoke-virtual {p2, v3, v0}, LB/g;->v(Ljava/lang/String;Lq2/t;)V

    .line 305
    .line 306
    .line 307
    :goto_4
    if-nez v4, :cond_18

    .line 308
    .line 309
    const-string p1, "Transfer-Encoding"

    .line 310
    .line 311
    iget-object v0, p2, LB/g;->j:Ljava/lang/Object;

    .line 312
    .line 313
    check-cast v0, Lp0/c;

    .line 314
    .line 315
    invoke-virtual {v0, p1}, Lp0/c;->j(Ljava/lang/String;)V

    .line 316
    .line 317
    .line 318
    const-string p1, "Content-Length"

    .line 319
    .line 320
    iget-object v0, p2, LB/g;->j:Ljava/lang/Object;

    .line 321
    .line 322
    check-cast v0, Lp0/c;

    .line 323
    .line 324
    invoke-virtual {v0, p1}, Lp0/c;->j(Ljava/lang/String;)V

    .line 325
    .line 326
    .line 327
    const-string p1, "Content-Type"

    .line 328
    .line 329
    iget-object v0, p2, LB/g;->j:Ljava/lang/Object;

    .line 330
    .line 331
    check-cast v0, Lp0/c;

    .line 332
    .line 333
    invoke-virtual {v0, p1}, Lp0/c;->j(Ljava/lang/String;)V

    .line 334
    .line 335
    .line 336
    :cond_18
    iget-object p1, v2, Le0/d;->b:Ljava/lang/Object;

    .line 337
    .line 338
    check-cast p1, Lq2/n;

    .line 339
    .line 340
    invoke-static {p1, v1}, Lr2/b;->a(Lq2/n;Lq2/n;)Z

    .line 341
    .line 342
    .line 343
    move-result p1

    .line 344
    if-nez p1, :cond_19

    .line 345
    .line 346
    const-string p1, "Authorization"

    .line 347
    .line 348
    iget-object v0, p2, LB/g;->j:Ljava/lang/Object;

    .line 349
    .line 350
    check-cast v0, Lp0/c;

    .line 351
    .line 352
    invoke-virtual {v0, p1}, Lp0/c;->j(Ljava/lang/String;)V

    .line 353
    .line 354
    .line 355
    :cond_19
    iput-object v1, p2, LB/g;->i:Ljava/lang/Object;

    .line 356
    .line 357
    invoke-virtual {p2}, LB/g;->f()Le0/d;

    .line 358
    .line 359
    .line 360
    move-result-object v0

    .line 361
    :goto_5
    return-object v0

    .line 362
    nop

    .line 363
    :pswitch_data_0
    .packed-switch 0x12c
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public c(Ljava/io/IOException;Lu2/j;Le0/d;Z)Z
    .locals 3

    .line 1
    iget-object p3, p0, Lv2/a;->b:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p3, Lq2/r;

    .line 4
    .line 5
    iget-boolean p3, p3, Lq2/r;->l:Z

    .line 6
    .line 7
    const/4 v0, 0x0

    .line 8
    if-nez p3, :cond_0

    .line 9
    .line 10
    return v0

    .line 11
    :cond_0
    if-eqz p4, :cond_1

    .line 12
    .line 13
    instance-of p3, p1, Ljava/io/FileNotFoundException;

    .line 14
    .line 15
    if-eqz p3, :cond_1

    .line 16
    .line 17
    return v0

    .line 18
    :cond_1
    instance-of p3, p1, Ljava/net/ProtocolException;

    .line 19
    .line 20
    if-eqz p3, :cond_2

    .line 21
    .line 22
    goto :goto_0

    .line 23
    :cond_2
    instance-of p3, p1, Ljava/io/InterruptedIOException;

    .line 24
    .line 25
    if-eqz p3, :cond_3

    .line 26
    .line 27
    instance-of p1, p1, Ljava/net/SocketTimeoutException;

    .line 28
    .line 29
    if-eqz p1, :cond_5

    .line 30
    .line 31
    if-nez p4, :cond_5

    .line 32
    .line 33
    goto :goto_1

    .line 34
    :cond_3
    instance-of p3, p1, Ljavax/net/ssl/SSLHandshakeException;

    .line 35
    .line 36
    if-eqz p3, :cond_4

    .line 37
    .line 38
    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 39
    .line 40
    .line 41
    move-result-object p3

    .line 42
    instance-of p3, p3, Ljava/security/cert/CertificateException;

    .line 43
    .line 44
    if-eqz p3, :cond_4

    .line 45
    .line 46
    goto :goto_0

    .line 47
    :cond_4
    instance-of p1, p1, Ljavax/net/ssl/SSLPeerUnverifiedException;

    .line 48
    .line 49
    if-eqz p1, :cond_6

    .line 50
    .line 51
    :cond_5
    :goto_0
    return v0

    .line 52
    :cond_6
    :goto_1
    iget-object p1, p2, Lu2/j;->m:Lu2/f;

    .line 53
    .line 54
    invoke-static {p1}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 55
    .line 56
    .line 57
    iget p2, p1, Lu2/f;->f:I

    .line 58
    .line 59
    const/4 p3, 0x1

    .line 60
    if-nez p2, :cond_7

    .line 61
    .line 62
    iget p4, p1, Lu2/f;->g:I

    .line 63
    .line 64
    if-nez p4, :cond_7

    .line 65
    .line 66
    iget p4, p1, Lu2/f;->h:I

    .line 67
    .line 68
    if-nez p4, :cond_7

    .line 69
    .line 70
    const/4 p1, 0x0

    .line 71
    goto :goto_4

    .line 72
    :cond_7
    iget-object p4, p1, Lu2/f;->i:Lq2/x;

    .line 73
    .line 74
    if-eqz p4, :cond_8

    .line 75
    .line 76
    :goto_2
    const/4 p1, 0x1

    .line 77
    goto :goto_4

    .line 78
    :cond_8
    const/4 p4, 0x0

    .line 79
    if-gt p2, p3, :cond_d

    .line 80
    .line 81
    iget p2, p1, Lu2/f;->g:I

    .line 82
    .line 83
    if-gt p2, p3, :cond_d

    .line 84
    .line 85
    iget p2, p1, Lu2/f;->h:I

    .line 86
    .line 87
    if-lez p2, :cond_9

    .line 88
    .line 89
    goto :goto_3

    .line 90
    :cond_9
    iget-object p2, p1, Lu2/f;->c:Lu2/j;

    .line 91
    .line 92
    iget-object p2, p2, Lu2/j;->n:Lu2/m;

    .line 93
    .line 94
    if-nez p2, :cond_a

    .line 95
    .line 96
    goto :goto_3

    .line 97
    :cond_a
    monitor-enter p2

    .line 98
    :try_start_0
    iget v1, p2, Lu2/m;->l:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 99
    .line 100
    if-eqz v1, :cond_b

    .line 101
    .line 102
    monitor-exit p2

    .line 103
    goto :goto_3

    .line 104
    :cond_b
    :try_start_1
    iget-object v1, p2, Lu2/m;->b:Lq2/x;

    .line 105
    .line 106
    iget-object v1, v1, Lq2/x;->a:Lq2/a;

    .line 107
    .line 108
    iget-object v1, v1, Lq2/a;->h:Lq2/n;

    .line 109
    .line 110
    iget-object v2, p1, Lu2/f;->b:Lq2/a;

    .line 111
    .line 112
    iget-object v2, v2, Lq2/a;->h:Lq2/n;

    .line 113
    .line 114
    invoke-static {v1, v2}, Lr2/b;->a(Lq2/n;Lq2/n;)Z

    .line 115
    .line 116
    .line 117
    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 118
    if-nez v1, :cond_c

    .line 119
    .line 120
    monitor-exit p2

    .line 121
    goto :goto_3

    .line 122
    :cond_c
    :try_start_2
    iget-object p4, p2, Lu2/m;->b:Lq2/x;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 123
    .line 124
    monitor-exit p2

    .line 125
    goto :goto_3

    .line 126
    :catchall_0
    move-exception p1

    .line 127
    monitor-exit p2

    .line 128
    throw p1

    .line 129
    :cond_d
    :goto_3
    if-eqz p4, :cond_e

    .line 130
    .line 131
    iput-object p4, p1, Lu2/f;->i:Lq2/x;

    .line 132
    .line 133
    goto :goto_2

    .line 134
    :cond_e
    iget-object p2, p1, Lu2/f;->d:LB/l;

    .line 135
    .line 136
    if-eqz p2, :cond_f

    .line 137
    .line 138
    invoke-virtual {p2}, LB/l;->l()Z

    .line 139
    .line 140
    .line 141
    move-result p2

    .line 142
    if-ne p2, p3, :cond_f

    .line 143
    .line 144
    goto :goto_2

    .line 145
    :cond_f
    iget-object p1, p1, Lu2/f;->e:Lu2/p;

    .line 146
    .line 147
    if-nez p1, :cond_10

    .line 148
    .line 149
    goto :goto_2

    .line 150
    :cond_10
    invoke-virtual {p1}, Lu2/p;->i()Z

    .line 151
    .line 152
    .line 153
    move-result p1

    .line 154
    :goto_4
    if-nez p1, :cond_11

    .line 155
    .line 156
    return v0

    .line 157
    :cond_11
    return p3
.end method
