.class public final La0/o;
.super La0/c;
.source "SourceFile"


# instance fields
.field public final k:I

.field public final l:I

.field public final m:LB/c;

.field public final n:LB/c;

.field public o:La0/k;

.field public p:Ljava/net/HttpURLConnection;

.field public q:Ljava/io/InputStream;

.field public r:Z

.field public s:I

.field public t:J

.field public u:J


# direct methods
.method public constructor <init>(IILB/c;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, v0}, La0/c;-><init>(Z)V

    .line 3
    .line 4
    .line 5
    iput p1, p0, La0/o;->k:I

    .line 6
    .line 7
    iput p2, p0, La0/o;->l:I

    .line 8
    .line 9
    iput-object p3, p0, La0/o;->m:LB/c;

    .line 10
    .line 11
    new-instance p1, LB/c;

    .line 12
    .line 13
    const/4 p2, 0x6

    .line 14
    const/4 p3, 0x0

    .line 15
    invoke-direct {p1, p2, p3}, LB/c;-><init>(IB)V

    .line 16
    .line 17
    .line 18
    iput-object p1, p0, La0/o;->n:LB/c;

    .line 19
    .line 20
    return-void
.end method


# virtual methods
.method public final close()V
    .locals 6

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x0

    .line 3
    :try_start_0
    iget-object v2, p0, La0/o;->q:Ljava/io/InputStream;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 4
    .line 5
    if-eqz v2, :cond_0

    .line 6
    .line 7
    :try_start_1
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 8
    .line 9
    .line 10
    goto :goto_0

    .line 11
    :catchall_0
    move-exception v2

    .line 12
    goto :goto_1

    .line 13
    :catch_0
    move-exception v2

    .line 14
    :try_start_2
    new-instance v3, La0/s;

    .line 15
    .line 16
    sget v4, LY/x;->a:I

    .line 17
    .line 18
    const/16 v4, 0x7d0

    .line 19
    .line 20
    const/4 v5, 0x3

    .line 21
    invoke-direct {v3, v4, v5, v2}, La0/s;-><init>(IILjava/io/IOException;)V

    .line 22
    .line 23
    .line 24
    throw v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 25
    :cond_0
    :goto_0
    iput-object v1, p0, La0/o;->q:Ljava/io/InputStream;

    .line 26
    .line 27
    invoke-virtual {p0}, La0/o;->s()V

    .line 28
    .line 29
    .line 30
    iget-boolean v2, p0, La0/o;->r:Z

    .line 31
    .line 32
    if-eqz v2, :cond_1

    .line 33
    .line 34
    iput-boolean v0, p0, La0/o;->r:Z

    .line 35
    .line 36
    invoke-virtual {p0}, La0/c;->p()V

    .line 37
    .line 38
    .line 39
    :cond_1
    iput-object v1, p0, La0/o;->p:Ljava/net/HttpURLConnection;

    .line 40
    .line 41
    iput-object v1, p0, La0/o;->o:La0/k;

    .line 42
    .line 43
    return-void

    .line 44
    :goto_1
    iput-object v1, p0, La0/o;->q:Ljava/io/InputStream;

    .line 45
    .line 46
    invoke-virtual {p0}, La0/o;->s()V

    .line 47
    .line 48
    .line 49
    iget-boolean v3, p0, La0/o;->r:Z

    .line 50
    .line 51
    if-eqz v3, :cond_2

    .line 52
    .line 53
    iput-boolean v0, p0, La0/o;->r:Z

    .line 54
    .line 55
    invoke-virtual {p0}, La0/c;->p()V

    .line 56
    .line 57
    .line 58
    :cond_2
    iput-object v1, p0, La0/o;->p:Ljava/net/HttpURLConnection;

    .line 59
    .line 60
    iput-object v1, p0, La0/o;->o:La0/k;

    .line 61
    .line 62
    throw v2
.end method

.method public final f()Landroid/net/Uri;
    .locals 1

    .line 1
    iget-object v0, p0, La0/o;->p:Ljava/net/HttpURLConnection;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/net/URLConnection;->getURL()Ljava/net/URL;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v0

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
    iget-object v0, p0, La0/o;->o:La0/k;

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
    .locals 22

    .line 1
    move-object/from16 v12, p0

    .line 2
    .line 3
    move-object/from16 v0, p1

    .line 4
    .line 5
    iput-object v0, v12, La0/o;->o:La0/k;

    .line 6
    .line 7
    const-wide/16 v13, 0x0

    .line 8
    .line 9
    iput-wide v13, v12, La0/o;->u:J

    .line 10
    .line 11
    iput-wide v13, v12, La0/o;->t:J

    .line 12
    .line 13
    invoke-virtual/range {p0 .. p0}, La0/c;->q()V

    .line 14
    .line 15
    .line 16
    const/4 v15, 0x1

    .line 17
    :try_start_0
    new-instance v2, Ljava/net/URL;

    .line 18
    .line 19
    iget-object v1, v0, La0/k;->a:Landroid/net/Uri;

    .line 20
    .line 21
    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    invoke-direct {v2, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    iget v1, v0, La0/k;->g:I

    .line 29
    .line 30
    and-int/2addr v1, v15

    .line 31
    if-ne v1, v15, :cond_0

    .line 32
    .line 33
    const/4 v9, 0x1

    .line 34
    goto :goto_0

    .line 35
    :cond_0
    const/4 v1, 0x0

    .line 36
    const/4 v9, 0x0

    .line 37
    :goto_0
    iget-object v11, v0, La0/k;->d:Ljava/util/Map;

    .line 38
    .line 39
    iget v3, v0, La0/k;->b:I

    .line 40
    .line 41
    iget-object v4, v0, La0/k;->c:[B

    .line 42
    .line 43
    iget-wide v5, v0, La0/k;->e:J

    .line 44
    .line 45
    iget-wide v7, v0, La0/k;->f:J

    .line 46
    .line 47
    const/4 v10, 0x1

    .line 48
    move-object/from16 v1, p0

    .line 49
    .line 50
    invoke-virtual/range {v1 .. v11}, La0/o;->t(Ljava/net/URL;I[BJJZZLjava/util/Map;)Ljava/net/HttpURLConnection;

    .line 51
    .line 52
    .line 53
    move-result-object v1

    .line 54
    iput-object v1, v12, La0/o;->p:Ljava/net/HttpURLConnection;

    .line 55
    .line 56
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    .line 57
    .line 58
    .line 59
    move-result v2

    .line 60
    iput v2, v12, La0/o;->s:I

    .line 61
    .line 62
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseMessage()Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_6

    .line 63
    .line 64
    .line 65
    iget v2, v12, La0/o;->s:I

    .line 66
    .line 67
    const-string v3, "Content-Range"

    .line 68
    .line 69
    const/16 v4, 0xc8

    .line 70
    .line 71
    const-wide/16 v5, -0x1

    .line 72
    .line 73
    iget-wide v7, v0, La0/k;->e:J

    .line 74
    .line 75
    iget-wide v9, v0, La0/k;->f:J

    .line 76
    .line 77
    if-lt v2, v4, :cond_1

    .line 78
    .line 79
    const/16 v11, 0x12b

    .line 80
    .line 81
    if-le v2, v11, :cond_2

    .line 82
    .line 83
    :cond_1
    move-object/from16 v20, v1

    .line 84
    .line 85
    goto/16 :goto_a

    .line 86
    .line 87
    :cond_2
    invoke-virtual {v1}, Ljava/net/URLConnection;->getContentType()Ljava/lang/String;

    .line 88
    .line 89
    .line 90
    iget v2, v12, La0/o;->s:I

    .line 91
    .line 92
    if-ne v2, v4, :cond_3

    .line 93
    .line 94
    cmp-long v2, v7, v13

    .line 95
    .line 96
    if-eqz v2, :cond_3

    .line 97
    .line 98
    goto :goto_1

    .line 99
    :cond_3
    move-wide v7, v13

    .line 100
    :goto_1
    const-string v2, "Content-Encoding"

    .line 101
    .line 102
    invoke-virtual {v1, v2}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object v2

    .line 106
    const-string v4, "gzip"

    .line 107
    .line 108
    invoke-virtual {v4, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 109
    .line 110
    .line 111
    move-result v2

    .line 112
    if-nez v2, :cond_a

    .line 113
    .line 114
    cmp-long v4, v9, v5

    .line 115
    .line 116
    if-eqz v4, :cond_4

    .line 117
    .line 118
    iput-wide v9, v12, La0/o;->t:J

    .line 119
    .line 120
    move-object/from16 v20, v1

    .line 121
    .line 122
    move-wide/from16 v16, v7

    .line 123
    .line 124
    goto/16 :goto_7

    .line 125
    .line 126
    :cond_4
    const-string v4, "Content-Length"

    .line 127
    .line 128
    invoke-virtual {v1, v4}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    .line 129
    .line 130
    .line 131
    move-result-object v4

    .line 132
    invoke-virtual {v1, v3}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    .line 133
    .line 134
    .line 135
    move-result-object v3

    .line 136
    sget-object v9, La0/v;->a:Ljava/util/regex/Pattern;

    .line 137
    .line 138
    const-string v9, "Inconsistent headers ["

    .line 139
    .line 140
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 141
    .line 142
    .line 143
    move-result v10

    .line 144
    const-string v11, "]"

    .line 145
    .line 146
    const-string v5, "HttpUtil"

    .line 147
    .line 148
    if-nez v10, :cond_5

    .line 149
    .line 150
    :try_start_1
    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 151
    .line 152
    .line 153
    move-result-wide v16
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    .line 154
    move-wide/from16 v18, v16

    .line 155
    .line 156
    goto :goto_2

    .line 157
    :catch_0
    new-instance v6, Ljava/lang/StringBuilder;

    .line 158
    .line 159
    const-string v10, "Unexpected Content-Length ["

    .line 160
    .line 161
    invoke-direct {v6, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 162
    .line 163
    .line 164
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 165
    .line 166
    .line 167
    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 168
    .line 169
    .line 170
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 171
    .line 172
    .line 173
    move-result-object v6

    .line 174
    invoke-static {v5, v6}, LY/l;->n(Ljava/lang/String;Ljava/lang/String;)V

    .line 175
    .line 176
    .line 177
    :cond_5
    const-wide/16 v18, -0x1

    .line 178
    .line 179
    :goto_2
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 180
    .line 181
    .line 182
    move-result v6

    .line 183
    if-nez v6, :cond_7

    .line 184
    .line 185
    sget-object v6, La0/v;->a:Ljava/util/regex/Pattern;

    .line 186
    .line 187
    invoke-virtual {v6, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 188
    .line 189
    .line 190
    move-result-object v6

    .line 191
    invoke-virtual {v6}, Ljava/util/regex/Matcher;->matches()Z

    .line 192
    .line 193
    .line 194
    move-result v10

    .line 195
    if-eqz v10, :cond_7

    .line 196
    .line 197
    const/4 v10, 0x2

    .line 198
    :try_start_2
    invoke-virtual {v6, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 199
    .line 200
    .line 201
    move-result-object v10

    .line 202
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 203
    .line 204
    .line 205
    invoke-static {v10}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 206
    .line 207
    .line 208
    move-result-wide v16

    .line 209
    invoke-virtual {v6, v15}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 210
    .line 211
    .line 212
    move-result-object v6

    .line 213
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 214
    .line 215
    .line 216
    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 217
    .line 218
    .line 219
    move-result-wide v20
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_1

    .line 220
    sub-long v16, v16, v20

    .line 221
    .line 222
    const-wide/16 v20, 0x1

    .line 223
    .line 224
    move-object v6, v1

    .line 225
    add-long v0, v16, v20

    .line 226
    .line 227
    move-object/from16 v20, v6

    .line 228
    .line 229
    move-wide/from16 v16, v7

    .line 230
    .line 231
    move-wide/from16 v6, v18

    .line 232
    .line 233
    cmp-long v8, v6, v13

    .line 234
    .line 235
    if-gez v8, :cond_6

    .line 236
    .line 237
    move-wide/from16 v18, v0

    .line 238
    .line 239
    goto :goto_3

    .line 240
    :cond_6
    cmp-long v8, v6, v0

    .line 241
    .line 242
    if-eqz v8, :cond_8

    .line 243
    .line 244
    :try_start_3
    new-instance v8, Ljava/lang/StringBuilder;

    .line 245
    .line 246
    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 247
    .line 248
    .line 249
    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 250
    .line 251
    .line 252
    const-string v4, "] ["

    .line 253
    .line 254
    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 255
    .line 256
    .line 257
    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 258
    .line 259
    .line 260
    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 261
    .line 262
    .line 263
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 264
    .line 265
    .line 266
    move-result-object v4

    .line 267
    invoke-static {v5, v4}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V

    .line 268
    .line 269
    .line 270
    invoke-static {v6, v7, v0, v1}, Ljava/lang/Math;->max(JJ)J

    .line 271
    .line 272
    .line 273
    move-result-wide v18
    :try_end_3
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_3} :catch_2

    .line 274
    :goto_3
    const-wide/16 v0, -0x1

    .line 275
    .line 276
    goto :goto_5

    .line 277
    :catch_1
    move-object/from16 v20, v1

    .line 278
    .line 279
    move-wide/from16 v16, v7

    .line 280
    .line 281
    move-wide/from16 v6, v18

    .line 282
    .line 283
    :catch_2
    new-instance v0, Ljava/lang/StringBuilder;

    .line 284
    .line 285
    const-string v1, "Unexpected Content-Range ["

    .line 286
    .line 287
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 288
    .line 289
    .line 290
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 291
    .line 292
    .line 293
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 294
    .line 295
    .line 296
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 297
    .line 298
    .line 299
    move-result-object v0

    .line 300
    invoke-static {v5, v0}, LY/l;->n(Ljava/lang/String;Ljava/lang/String;)V

    .line 301
    .line 302
    .line 303
    goto :goto_4

    .line 304
    :cond_7
    move-object/from16 v20, v1

    .line 305
    .line 306
    move-wide/from16 v16, v7

    .line 307
    .line 308
    move-wide/from16 v6, v18

    .line 309
    .line 310
    :cond_8
    :goto_4
    move-wide/from16 v18, v6

    .line 311
    .line 312
    goto :goto_3

    .line 313
    :goto_5
    cmp-long v3, v18, v0

    .line 314
    .line 315
    if-eqz v3, :cond_9

    .line 316
    .line 317
    sub-long v5, v18, v16

    .line 318
    .line 319
    goto :goto_6

    .line 320
    :cond_9
    const-wide/16 v5, -0x1

    .line 321
    .line 322
    :goto_6
    iput-wide v5, v12, La0/o;->t:J

    .line 323
    .line 324
    goto :goto_7

    .line 325
    :cond_a
    move-object/from16 v20, v1

    .line 326
    .line 327
    move-wide/from16 v16, v7

    .line 328
    .line 329
    iput-wide v9, v12, La0/o;->t:J

    .line 330
    .line 331
    :goto_7
    const/16 v1, 0x7d0

    .line 332
    .line 333
    :try_start_4
    invoke-virtual/range {v20 .. v20}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    .line 334
    .line 335
    .line 336
    move-result-object v0

    .line 337
    iput-object v0, v12, La0/o;->q:Ljava/io/InputStream;

    .line 338
    .line 339
    if-eqz v2, :cond_b

    .line 340
    .line 341
    new-instance v0, Ljava/util/zip/GZIPInputStream;

    .line 342
    .line 343
    iget-object v2, v12, La0/o;->q:Ljava/io/InputStream;

    .line 344
    .line 345
    invoke-direct {v0, v2}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    .line 346
    .line 347
    .line 348
    iput-object v0, v12, La0/o;->q:Ljava/io/InputStream;
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    .line 349
    .line 350
    goto :goto_8

    .line 351
    :catch_3
    move-exception v0

    .line 352
    goto :goto_9

    .line 353
    :cond_b
    :goto_8
    iput-boolean v15, v12, La0/o;->r:Z

    .line 354
    .line 355
    invoke-virtual/range {p0 .. p1}, La0/c;->r(La0/k;)V

    .line 356
    .line 357
    .line 358
    move-wide/from16 v7, v16

    .line 359
    .line 360
    :try_start_5
    invoke-virtual {v12, v7, v8}, La0/o;->u(J)V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_4

    .line 361
    .line 362
    .line 363
    iget-wide v0, v12, La0/o;->t:J

    .line 364
    .line 365
    return-wide v0

    .line 366
    :catch_4
    move-exception v0

    .line 367
    move-object v2, v0

    .line 368
    invoke-virtual/range {p0 .. p0}, La0/o;->s()V

    .line 369
    .line 370
    .line 371
    instance-of v0, v2, La0/s;

    .line 372
    .line 373
    if-eqz v0, :cond_c

    .line 374
    .line 375
    move-object v0, v2

    .line 376
    check-cast v0, La0/s;

    .line 377
    .line 378
    throw v0

    .line 379
    :cond_c
    new-instance v0, La0/s;

    .line 380
    .line 381
    invoke-direct {v0, v1, v15, v2}, La0/s;-><init>(IILjava/io/IOException;)V

    .line 382
    .line 383
    .line 384
    throw v0

    .line 385
    :goto_9
    invoke-virtual/range {p0 .. p0}, La0/o;->s()V

    .line 386
    .line 387
    .line 388
    new-instance v2, La0/s;

    .line 389
    .line 390
    invoke-direct {v2, v1, v15, v0}, La0/s;-><init>(IILjava/io/IOException;)V

    .line 391
    .line 392
    .line 393
    throw v2

    .line 394
    :goto_a
    invoke-virtual/range {v20 .. v20}, Ljava/net/URLConnection;->getHeaderFields()Ljava/util/Map;

    .line 395
    .line 396
    .line 397
    move-result-object v0

    .line 398
    iget v1, v12, La0/o;->s:I

    .line 399
    .line 400
    const/16 v2, 0x1a0

    .line 401
    .line 402
    if-ne v1, v2, :cond_e

    .line 403
    .line 404
    move-object/from16 v1, v20

    .line 405
    .line 406
    invoke-virtual {v1, v3}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    .line 407
    .line 408
    .line 409
    move-result-object v3

    .line 410
    invoke-static {v3}, La0/v;->b(Ljava/lang/String;)J

    .line 411
    .line 412
    .line 413
    move-result-wide v3

    .line 414
    cmp-long v5, v7, v3

    .line 415
    .line 416
    if-nez v5, :cond_f

    .line 417
    .line 418
    iput-boolean v15, v12, La0/o;->r:Z

    .line 419
    .line 420
    invoke-virtual/range {p0 .. p1}, La0/c;->r(La0/k;)V

    .line 421
    .line 422
    .line 423
    const-wide/16 v0, -0x1

    .line 424
    .line 425
    cmp-long v2, v9, v0

    .line 426
    .line 427
    if-eqz v2, :cond_d

    .line 428
    .line 429
    move-wide v13, v9

    .line 430
    :cond_d
    return-wide v13

    .line 431
    :cond_e
    move-object/from16 v1, v20

    .line 432
    .line 433
    :cond_f
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    .line 434
    .line 435
    .line 436
    move-result-object v1

    .line 437
    if-eqz v1, :cond_10

    .line 438
    .line 439
    :try_start_6
    invoke-static {v1}, LH1/b;->b(Ljava/io/InputStream;)[B

    .line 440
    .line 441
    .line 442
    goto :goto_b

    .line 443
    :cond_10
    sget v1, LY/x;->a:I
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_5

    .line 444
    .line 445
    goto :goto_b

    .line 446
    :catch_5
    sget v1, LY/x;->a:I

    .line 447
    .line 448
    :goto_b
    invoke-virtual/range {p0 .. p0}, La0/o;->s()V

    .line 449
    .line 450
    .line 451
    iget v1, v12, La0/o;->s:I

    .line 452
    .line 453
    if-ne v1, v2, :cond_11

    .line 454
    .line 455
    new-instance v1, La0/i;

    .line 456
    .line 457
    const/16 v2, 0x7d8

    .line 458
    .line 459
    invoke-direct {v1, v2}, La0/i;-><init>(I)V

    .line 460
    .line 461
    .line 462
    goto :goto_c

    .line 463
    :cond_11
    const/4 v1, 0x0

    .line 464
    :goto_c
    new-instance v2, La0/u;

    .line 465
    .line 466
    iget v3, v12, La0/o;->s:I

    .line 467
    .line 468
    invoke-direct {v2, v3, v1, v0}, La0/u;-><init>(ILa0/i;Ljava/util/Map;)V

    .line 469
    .line 470
    .line 471
    throw v2

    .line 472
    :catch_6
    move-exception v0

    .line 473
    invoke-virtual/range {p0 .. p0}, La0/o;->s()V

    .line 474
    .line 475
    .line 476
    invoke-static {v15, v0}, La0/s;->b(ILjava/io/IOException;)La0/s;

    .line 477
    .line 478
    .line 479
    move-result-object v0

    .line 480
    throw v0
.end method

.method public final j()Ljava/util/Map;
    .locals 2

    .line 1
    iget-object v0, p0, La0/o;->p:Ljava/net/HttpURLConnection;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    sget-object v0, LG1/d0;->m:LG1/d0;

    .line 6
    .line 7
    return-object v0

    .line 8
    :cond_0
    new-instance v1, La0/n;

    .line 9
    .line 10
    invoke-virtual {v0}, Ljava/net/URLConnection;->getHeaderFields()Ljava/util/Map;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    invoke-direct {v1, v0}, La0/n;-><init>(Ljava/util/Map;)V

    .line 15
    .line 16
    .line 17
    return-object v1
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
    iget-wide v0, p0, La0/o;->t:J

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
    iget-wide v2, p0, La0/o;->u:J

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
    iget-object v0, p0, La0/o;->q:Ljava/io/InputStream;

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
    iget-wide p2, p0, La0/o;->u:J

    .line 43
    .line 44
    int-to-long v0, p1

    .line 45
    add-long/2addr p2, v0

    .line 46
    iput-wide p2, p0, La0/o;->u:J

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
    .locals 3

    .line 1
    iget-object v0, p0, La0/o;->p:Ljava/net/HttpURLConnection;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    :try_start_0
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 6
    .line 7
    .line 8
    goto :goto_0

    .line 9
    :catch_0
    move-exception v0

    .line 10
    const-string v1, "DefaultHttpDataSource"

    .line 11
    .line 12
    const-string v2, "Unexpected error while disconnecting"

    .line 13
    .line 14
    invoke-static {v1, v2, v0}, LY/l;->o(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 15
    .line 16
    .line 17
    :cond_0
    :goto_0
    return-void
.end method

.method public final t(Ljava/net/URL;I[BJJZZLjava/util/Map;)Ljava/net/HttpURLConnection;
    .locals 2

    .line 1
    invoke-virtual {p1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    check-cast p1, Ljava/net/HttpURLConnection;

    .line 6
    .line 7
    iget v0, p0, La0/o;->k:I

    .line 8
    .line 9
    invoke-virtual {p1, v0}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    .line 10
    .line 11
    .line 12
    iget v0, p0, La0/o;->l:I

    .line 13
    .line 14
    invoke-virtual {p1, v0}, Ljava/net/URLConnection;->setReadTimeout(I)V

    .line 15
    .line 16
    .line 17
    new-instance v0, Ljava/util/HashMap;

    .line 18
    .line 19
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 20
    .line 21
    .line 22
    iget-object v1, p0, La0/o;->m:LB/c;

    .line 23
    .line 24
    if-eqz v1, :cond_0

    .line 25
    .line 26
    invoke-virtual {v1}, LB/c;->M()Ljava/util/Map;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    invoke-virtual {v0, v1}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 31
    .line 32
    .line 33
    :cond_0
    iget-object v1, p0, La0/o;->n:LB/c;

    .line 34
    .line 35
    invoke-virtual {v1}, LB/c;->M()Ljava/util/Map;

    .line 36
    .line 37
    .line 38
    move-result-object v1

    .line 39
    invoke-virtual {v0, v1}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {v0, p10}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    .line 46
    .line 47
    .line 48
    move-result-object p10

    .line 49
    invoke-interface {p10}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 50
    .line 51
    .line 52
    move-result-object p10

    .line 53
    :goto_0
    invoke-interface {p10}, Ljava/util/Iterator;->hasNext()Z

    .line 54
    .line 55
    .line 56
    move-result v0

    .line 57
    if-eqz v0, :cond_1

    .line 58
    .line 59
    invoke-interface {p10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object v0

    .line 63
    check-cast v0, Ljava/util/Map$Entry;

    .line 64
    .line 65
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v1

    .line 69
    check-cast v1, Ljava/lang/String;

    .line 70
    .line 71
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    move-result-object v0

    .line 75
    check-cast v0, Ljava/lang/String;

    .line 76
    .line 77
    invoke-virtual {p1, v1, v0}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    .line 79
    .line 80
    goto :goto_0

    .line 81
    :cond_1
    invoke-static {p4, p5, p6, p7}, La0/v;->a(JJ)Ljava/lang/String;

    .line 82
    .line 83
    .line 84
    move-result-object p4

    .line 85
    if-eqz p4, :cond_2

    .line 86
    .line 87
    const-string p5, "Range"

    .line 88
    .line 89
    invoke-virtual {p1, p5, p4}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    .line 91
    .line 92
    :cond_2
    if-eqz p8, :cond_3

    .line 93
    .line 94
    const-string p4, "gzip"

    .line 95
    .line 96
    goto :goto_1

    .line 97
    :cond_3
    const-string p4, "identity"

    .line 98
    .line 99
    :goto_1
    const-string p5, "Accept-Encoding"

    .line 100
    .line 101
    invoke-virtual {p1, p5, p4}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    .line 103
    .line 104
    invoke-virtual {p1, p9}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 105
    .line 106
    .line 107
    if-eqz p3, :cond_4

    .line 108
    .line 109
    const/4 p4, 0x1

    .line 110
    goto :goto_2

    .line 111
    :cond_4
    const/4 p4, 0x0

    .line 112
    :goto_2
    invoke-virtual {p1, p4}, Ljava/net/URLConnection;->setDoOutput(Z)V

    .line 113
    .line 114
    .line 115
    invoke-static {p2}, La0/k;->a(I)Ljava/lang/String;

    .line 116
    .line 117
    .line 118
    move-result-object p2

    .line 119
    invoke-virtual {p1, p2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 120
    .line 121
    .line 122
    if-eqz p3, :cond_5

    .line 123
    .line 124
    array-length p2, p3

    .line 125
    invoke-virtual {p1, p2}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 126
    .line 127
    .line 128
    invoke-virtual {p1}, Ljava/net/URLConnection;->connect()V

    .line 129
    .line 130
    .line 131
    invoke-virtual {p1}, Ljava/net/URLConnection;->getOutputStream()Ljava/io/OutputStream;

    .line 132
    .line 133
    .line 134
    move-result-object p2

    .line 135
    invoke-virtual {p2, p3}, Ljava/io/OutputStream;->write([B)V

    .line 136
    .line 137
    .line 138
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    .line 139
    .line 140
    .line 141
    goto :goto_3

    .line 142
    :cond_5
    invoke-virtual {p1}, Ljava/net/URLConnection;->connect()V

    .line 143
    .line 144
    .line 145
    :goto_3
    return-object p1
.end method

.method public final u(J)V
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
    if-lez v4, :cond_3

    .line 15
    .line 16
    int-to-long v4, v2

    .line 17
    invoke-static {p1, p2, v4, v5}, Ljava/lang/Math;->min(JJ)J

    .line 18
    .line 19
    .line 20
    move-result-wide v4

    .line 21
    long-to-int v5, v4

    .line 22
    iget-object v4, p0, La0/o;->q:Ljava/io/InputStream;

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
    :cond_1
    new-instance p1, La0/s;

    .line 51
    .line 52
    const/16 p2, 0x7d8

    .line 53
    .line 54
    invoke-direct {p1, p2}, La0/s;-><init>(I)V

    .line 55
    .line 56
    .line 57
    throw p1

    .line 58
    :cond_2
    new-instance p1, La0/s;

    .line 59
    .line 60
    new-instance p2, Ljava/io/InterruptedIOException;

    .line 61
    .line 62
    invoke-direct {p2}, Ljava/io/InterruptedIOException;-><init>()V

    .line 63
    .line 64
    .line 65
    const/16 v0, 0x7d0

    .line 66
    .line 67
    const/4 v1, 0x1

    .line 68
    invoke-direct {p1, v0, v1, p2}, La0/s;-><init>(IILjava/io/IOException;)V

    .line 69
    .line 70
    .line 71
    throw p1

    .line 72
    :cond_3
    return-void
.end method
