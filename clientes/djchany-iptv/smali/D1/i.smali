.class public final LD1/i;
.super LS1/h;
.source "SourceFile"

# interfaces
.implements LY1/p;


# virtual methods
.method public final h(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Li2/r;

    .line 2
    .line 3
    check-cast p2, LQ1/d;

    .line 4
    .line 5
    invoke-virtual {p0, p2, p1}, LD1/i;->k(LQ1/d;Ljava/lang/Object;)LQ1/d;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    check-cast p1, LD1/i;

    .line 10
    .line 11
    sget-object p2, LM1/k;->a:LM1/k;

    .line 12
    .line 13
    invoke-virtual {p1, p2}, LD1/i;->l(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    return-object p1
.end method

.method public final k(LQ1/d;Ljava/lang/Object;)LQ1/d;
    .locals 1

    .line 1
    new-instance p2, LD1/i;

    .line 2
    .line 3
    const/4 v0, 0x2

    .line 4
    invoke-direct {p2, v0, p1}, LS1/h;-><init>(ILQ1/d;)V

    .line 5
    .line 6
    .line 7
    return-object p2
.end method

.method public final l(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    .line 1
    sget-object v0, LD1/g;->a:LD1/g;

    .line 2
    .line 3
    const-string v1, "HTTP "

    .line 4
    .line 5
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {}, LD1/j;->d()Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    const-string v2, "SHA-256"

    .line 13
    .line 14
    invoke-static {v2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    const-string v3, "djchany-activacion:"

    .line 19
    .line 20
    invoke-virtual {v3, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    sget-object v3, Lh2/a;->a:Ljava/nio/charset/Charset;

    .line 25
    .line 26
    invoke-virtual {p1, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    const-string v3, "getBytes(...)"

    .line 31
    .line 32
    invoke-static {p1, v3}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {v2, p1}, Ljava/security/MessageDigest;->digest([B)[B

    .line 36
    .line 37
    .line 38
    move-result-object p1

    .line 39
    const-string v2, "digest(...)"

    .line 40
    .line 41
    invoke-static {p1, v2}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    new-instance v2, LD1/b;

    .line 45
    .line 46
    const/4 v3, 0x0

    .line 47
    invoke-direct {v2, v3}, LD1/b;-><init>(I)V

    .line 48
    .line 49
    .line 50
    invoke-static {p1, v2}, LN1/h;->Z([BLY1/l;)Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object p1

    .line 54
    const/16 v2, 0x20

    .line 55
    .line 56
    invoke-static {v2, p1}, Lh2/g;->W0(ILjava/lang/String;)Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object p1

    .line 60
    const-string v2, "activaciones/"

    .line 61
    .line 62
    const-string v3, ".json"

    .line 63
    .line 64
    invoke-static {v2, p1, v3}, LE/h;->n(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object p1

    .line 68
    const-string v2, "https://api.github.com/repos/gerardogalazveliz26-cloud/djchany-activaciones/contents/"

    .line 69
    .line 70
    const-string v3, "?ref=main"

    .line 71
    .line 72
    invoke-static {v2, p1, v3}, LE/h;->n(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object v2

    .line 76
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 77
    .line 78
    .line 79
    move-result-wide v3

    .line 80
    new-instance v5, Ljava/lang/StringBuilder;

    .line 81
    .line 82
    const-string v6, "https://raw.githubusercontent.com/gerardogalazveliz26-cloud/djchany-activaciones/main/"

    .line 83
    .line 84
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 85
    .line 86
    .line 87
    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 88
    .line 89
    .line 90
    const-string p1, "?t="

    .line 91
    .line 92
    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 93
    .line 94
    .line 95
    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 96
    .line 97
    .line 98
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object p1

    .line 102
    const/16 v3, 0x194

    .line 103
    .line 104
    const/4 v4, 0x0

    .line 105
    :try_start_0
    invoke-static {}, LD1/p;->a()Lq2/r;

    .line 106
    .line 107
    .line 108
    move-result-object v5

    .line 109
    new-instance v6, LB/g;

    .line 110
    .line 111
    invoke-direct {v6}, LB/g;-><init>()V

    .line 112
    .line 113
    .line 114
    invoke-virtual {v6, v2}, LB/g;->C(Ljava/lang/String;)V

    .line 115
    .line 116
    .line 117
    const-string v2, "Accept"

    .line 118
    .line 119
    const-string v7, "application/vnd.github.raw+json"

    .line 120
    .line 121
    invoke-virtual {v6, v2, v7}, LB/g;->p(Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    .line 123
    .line 124
    const-string v2, "X-GitHub-Api-Version"

    .line 125
    .line 126
    const-string v7, "2022-11-28"

    .line 127
    .line 128
    invoke-virtual {v6, v2, v7}, LB/g;->p(Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    .line 130
    .line 131
    invoke-virtual {v6}, LB/g;->f()Le0/d;

    .line 132
    .line 133
    .line 134
    move-result-object v2

    .line 135
    invoke-virtual {v5, v2}, Lq2/r;->a(Le0/d;)Lu2/j;

    .line 136
    .line 137
    .line 138
    move-result-object v2

    .line 139
    invoke-virtual {v2}, Lu2/j;->f()Lq2/v;

    .line 140
    .line 141
    .line 142
    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 143
    :try_start_1
    iget v5, v2, Lq2/v;->j:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 144
    .line 145
    if-ne v5, v3, :cond_0

    .line 146
    .line 147
    :try_start_2
    invoke-static {v2, v4}, Ly2/d;->g(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 148
    .line 149
    .line 150
    return-object v0

    .line 151
    :catch_0
    nop

    .line 152
    goto :goto_2

    .line 153
    :cond_0
    :try_start_3
    invoke-virtual {v2}, Lq2/v;->c()Z

    .line 154
    .line 155
    .line 156
    move-result v5

    .line 157
    if-eqz v5, :cond_1

    .line 158
    .line 159
    iget-object v5, v2, Lq2/v;->m:Lo1/n;

    .line 160
    .line 161
    if-eqz v5, :cond_1

    .line 162
    .line 163
    invoke-virtual {v5}, Lo1/n;->h()Ljava/lang/String;

    .line 164
    .line 165
    .line 166
    move-result-object v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 167
    goto :goto_0

    .line 168
    :catchall_0
    move-exception v5

    .line 169
    goto :goto_1

    .line 170
    :cond_1
    move-object v5, v4

    .line 171
    :goto_0
    :try_start_4
    invoke-static {v2, v4}, Ly2/d;->g(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 172
    .line 173
    .line 174
    goto :goto_3

    .line 175
    :goto_1
    :try_start_5
    throw v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 176
    :catchall_1
    move-exception v6

    .line 177
    :try_start_6
    invoke-static {v2, v5}, Ly2/d;->g(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 178
    .line 179
    .line 180
    throw v6
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    .line 181
    :goto_2
    move-object v5, v4

    .line 182
    :goto_3
    if-nez v5, :cond_6

    .line 183
    .line 184
    :try_start_7
    invoke-static {}, LD1/p;->a()Lq2/r;

    .line 185
    .line 186
    .line 187
    move-result-object v2

    .line 188
    new-instance v5, LB/g;

    .line 189
    .line 190
    invoke-direct {v5}, LB/g;-><init>()V

    .line 191
    .line 192
    .line 193
    invoke-virtual {v5, p1}, LB/g;->C(Ljava/lang/String;)V

    .line 194
    .line 195
    .line 196
    const-string p1, "Cache-Control"

    .line 197
    .line 198
    const-string v6, "no-cache"

    .line 199
    .line 200
    invoke-virtual {v5, p1, v6}, LB/g;->p(Ljava/lang/String;Ljava/lang/String;)V

    .line 201
    .line 202
    .line 203
    invoke-virtual {v5}, LB/g;->f()Le0/d;

    .line 204
    .line 205
    .line 206
    move-result-object p1

    .line 207
    invoke-virtual {v2, p1}, Lq2/r;->a(Le0/d;)Lu2/j;

    .line 208
    .line 209
    .line 210
    move-result-object p1

    .line 211
    invoke-virtual {p1}, Lu2/j;->f()Lq2/v;

    .line 212
    .line 213
    .line 214
    move-result-object p1
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1

    .line 215
    iget v2, p1, Lq2/v;->j:I

    .line 216
    .line 217
    if-ne v2, v3, :cond_2

    .line 218
    .line 219
    :try_start_8
    invoke-static {p1, v4}, Ly2/d;->g(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_1

    .line 220
    .line 221
    .line 222
    return-object v0

    .line 223
    :catch_1
    move-exception p1

    .line 224
    goto :goto_6

    .line 225
    :cond_2
    :try_start_9
    invoke-virtual {p1}, Lq2/v;->c()Z

    .line 226
    .line 227
    .line 228
    move-result v0

    .line 229
    if-eqz v0, :cond_4

    .line 230
    .line 231
    iget-object v0, p1, Lq2/v;->m:Lo1/n;

    .line 232
    .line 233
    if-eqz v0, :cond_3

    .line 234
    .line 235
    invoke-virtual {v0}, Lo1/n;->h()Ljava/lang/String;

    .line 236
    .line 237
    .line 238
    move-result-object v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 239
    move-object v5, v0

    .line 240
    goto :goto_4

    .line 241
    :catchall_2
    move-exception v0

    .line 242
    goto :goto_5

    .line 243
    :cond_3
    move-object v5, v4

    .line 244
    :goto_4
    :try_start_a
    invoke-static {p1, v4}, Ly2/d;->g(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_1

    .line 245
    .line 246
    .line 247
    goto :goto_7

    .line 248
    :cond_4
    :try_start_b
    new-instance v0, LD1/e;

    .line 249
    .line 250
    new-instance v3, Ljava/lang/StringBuilder;

    .line 251
    .line 252
    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 253
    .line 254
    .line 255
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 256
    .line 257
    .line 258
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 259
    .line 260
    .line 261
    move-result-object v1

    .line 262
    invoke-direct {v0, v1}, LD1/e;-><init>(Ljava/lang/String;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    .line 263
    .line 264
    .line 265
    :try_start_c
    invoke-static {p1, v4}, Ly2/d;->g(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_1

    .line 266
    .line 267
    .line 268
    return-object v0

    .line 269
    :goto_5
    :try_start_d
    throw v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    .line 270
    :catchall_3
    move-exception v1

    .line 271
    :try_start_e
    invoke-static {p1, v0}, Ly2/d;->g(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 272
    .line 273
    .line 274
    throw v1
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_1

    .line 275
    :goto_6
    new-instance v0, LD1/e;

    .line 276
    .line 277
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 278
    .line 279
    .line 280
    move-result-object p1

    .line 281
    if-nez p1, :cond_5

    .line 282
    .line 283
    const-string p1, "sin conexi\u00f3n"

    .line 284
    .line 285
    :cond_5
    invoke-direct {v0, p1}, LD1/e;-><init>(Ljava/lang/String;)V

    .line 286
    .line 287
    .line 288
    return-object v0

    .line 289
    :cond_6
    :goto_7
    if-eqz v5, :cond_9

    .line 290
    .line 291
    invoke-static {v5}, Lh2/g;->J0(Ljava/lang/CharSequence;)Z

    .line 292
    .line 293
    .line 294
    move-result p1

    .line 295
    if-eqz p1, :cond_7

    .line 296
    .line 297
    goto :goto_9

    .line 298
    :cond_7
    sget-object p1, LD1/j;->a:Ljava/lang/String;

    .line 299
    .line 300
    invoke-virtual {v5, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 301
    .line 302
    .line 303
    move-result p1

    .line 304
    if-eqz p1, :cond_8

    .line 305
    .line 306
    sget-object p1, LD1/j;->b:LD1/c;

    .line 307
    .line 308
    if-eqz p1, :cond_8

    .line 309
    .line 310
    new-instance v0, LD1/f;

    .line 311
    .line 312
    invoke-direct {v0, p1}, LD1/f;-><init>(LD1/c;)V

    .line 313
    .line 314
    .line 315
    return-object v0

    .line 316
    :cond_8
    :try_start_f
    invoke-static {}, LD1/j;->d()Ljava/lang/String;

    .line 317
    .line 318
    .line 319
    move-result-object p1

    .line 320
    invoke-static {v5, p1}, LD1/j;->b(Ljava/lang/String;Ljava/lang/String;)LD1/c;

    .line 321
    .line 322
    .line 323
    move-result-object p1

    .line 324
    sput-object v5, LD1/j;->a:Ljava/lang/String;

    .line 325
    .line 326
    sput-object p1, LD1/j;->b:LD1/c;

    .line 327
    .line 328
    new-instance v0, LD1/f;

    .line 329
    .line 330
    invoke-direct {v0, p1}, LD1/f;-><init>(LD1/c;)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_2

    .line 331
    .line 332
    .line 333
    goto :goto_8

    .line 334
    :catch_2
    new-instance v0, LD1/e;

    .line 335
    .line 336
    const-string p1, "no se pudo leer la activaci\u00f3n"

    .line 337
    .line 338
    invoke-direct {v0, p1}, LD1/e;-><init>(Ljava/lang/String;)V

    .line 339
    .line 340
    .line 341
    :goto_8
    return-object v0

    .line 342
    :cond_9
    :goto_9
    new-instance p1, LD1/e;

    .line 343
    .line 344
    const-string v0, "respuesta vac\u00eda"

    .line 345
    .line 346
    invoke-direct {p1, v0}, LD1/e;-><init>(Ljava/lang/String;)V

    .line 347
    .line 348
    .line 349
    return-object p1
.end method
