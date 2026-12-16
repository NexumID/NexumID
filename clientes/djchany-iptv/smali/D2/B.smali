.class public final LD2/B;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LD2/j;


# instance fields
.field public final g:LD2/H;

.field public final h:LD2/h;

.field public i:Z


# direct methods
.method public constructor <init>(LD2/H;)V
    .locals 1

    .line 1
    const-string v0, "source"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object p1, p0, LD2/B;->g:LD2/H;

    .line 10
    .line 11
    new-instance p1, LD2/h;

    .line 12
    .line 13
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object p1, p0, LD2/B;->h:LD2/h;

    .line 17
    .line 18
    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 5

    .line 1
    iget-boolean v0, p0, LD2/B;->i:Z

    .line 2
    .line 3
    if-nez v0, :cond_1

    .line 4
    .line 5
    iget-object v0, p0, LD2/B;->h:LD2/h;

    .line 6
    .line 7
    invoke-virtual {v0}, LD2/h;->d()Z

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    if-eqz v1, :cond_0

    .line 12
    .line 13
    iget-object v1, p0, LD2/B;->g:LD2/H;

    .line 14
    .line 15
    const-wide/16 v2, 0x2000

    .line 16
    .line 17
    invoke-interface {v1, v0, v2, v3}, LD2/H;->g(LD2/h;J)J

    .line 18
    .line 19
    .line 20
    move-result-wide v0

    .line 21
    const-wide/16 v2, -0x1

    .line 22
    .line 23
    cmp-long v4, v0, v2

    .line 24
    .line 25
    if-nez v4, :cond_0

    .line 26
    .line 27
    const/4 v0, 0x1

    .line 28
    goto :goto_0

    .line 29
    :cond_0
    const/4 v0, 0x0

    .line 30
    :goto_0
    return v0

    .line 31
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 32
    .line 33
    const-string v1, "closed"

    .line 34
    .line 35
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    throw v0
.end method

.method public final b()LD2/J;
    .locals 1

    .line 1
    iget-object v0, p0, LD2/B;->g:LD2/H;

    .line 2
    .line 3
    invoke-interface {v0}, LD2/H;->b()LD2/J;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    return-object v0
.end method

.method public final c(BJJ)J
    .locals 21

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move/from16 v1, p1

    .line 4
    .line 5
    move-wide/from16 v2, p4

    .line 6
    .line 7
    iget-boolean v4, v0, LD2/B;->i:Z

    .line 8
    .line 9
    if-nez v4, :cond_12

    .line 10
    .line 11
    const-wide/16 v4, 0x0

    .line 12
    .line 13
    cmp-long v6, v4, v2

    .line 14
    .line 15
    if-gtz v6, :cond_11

    .line 16
    .line 17
    :goto_0
    cmp-long v8, v4, v2

    .line 18
    .line 19
    if-gez v8, :cond_10

    .line 20
    .line 21
    iget-object v8, v0, LD2/B;->h:LD2/h;

    .line 22
    .line 23
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 24
    .line 25
    .line 26
    const-wide/16 v9, 0x0

    .line 27
    .line 28
    cmp-long v11, v9, v4

    .line 29
    .line 30
    if-gtz v11, :cond_f

    .line 31
    .line 32
    cmp-long v11, v4, v2

    .line 33
    .line 34
    if-gtz v11, :cond_f

    .line 35
    .line 36
    iget-wide v11, v8, LD2/h;->h:J

    .line 37
    .line 38
    cmp-long v13, v2, v11

    .line 39
    .line 40
    if-lez v13, :cond_0

    .line 41
    .line 42
    move-wide v13, v11

    .line 43
    goto :goto_1

    .line 44
    :cond_0
    move-wide v13, v2

    .line 45
    :goto_1
    cmp-long v17, v4, v13

    .line 46
    .line 47
    if-nez v17, :cond_3

    .line 48
    .line 49
    :cond_1
    :goto_2
    move-wide/from16 v19, v4

    .line 50
    .line 51
    :cond_2
    const-wide/16 v2, -0x1

    .line 52
    .line 53
    const-wide/16 v15, -0x1

    .line 54
    .line 55
    goto/16 :goto_a

    .line 56
    .line 57
    :cond_3
    iget-object v9, v8, LD2/h;->g:LD2/C;

    .line 58
    .line 59
    if-nez v9, :cond_4

    .line 60
    .line 61
    goto :goto_2

    .line 62
    :cond_4
    sub-long v17, v11, v4

    .line 63
    .line 64
    cmp-long v10, v17, v4

    .line 65
    .line 66
    if-gez v10, :cond_8

    .line 67
    .line 68
    :goto_3
    cmp-long v10, v11, v4

    .line 69
    .line 70
    if-lez v10, :cond_5

    .line 71
    .line 72
    iget-object v9, v9, LD2/C;->g:LD2/C;

    .line 73
    .line 74
    invoke-static {v9}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 75
    .line 76
    .line 77
    iget v10, v9, LD2/C;->c:I

    .line 78
    .line 79
    iget v15, v9, LD2/C;->b:I

    .line 80
    .line 81
    sub-int/2addr v10, v15

    .line 82
    int-to-long v6, v10

    .line 83
    sub-long/2addr v11, v6

    .line 84
    goto :goto_3

    .line 85
    :cond_5
    move-wide v6, v4

    .line 86
    :goto_4
    cmp-long v10, v11, v13

    .line 87
    .line 88
    if-gez v10, :cond_1

    .line 89
    .line 90
    iget v10, v9, LD2/C;->c:I

    .line 91
    .line 92
    int-to-long v2, v10

    .line 93
    iget v10, v9, LD2/C;->b:I

    .line 94
    .line 95
    move-wide/from16 v19, v4

    .line 96
    .line 97
    int-to-long v4, v10

    .line 98
    add-long/2addr v4, v13

    .line 99
    sub-long/2addr v4, v11

    .line 100
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    .line 101
    .line 102
    .line 103
    move-result-wide v2

    .line 104
    long-to-int v3, v2

    .line 105
    iget v2, v9, LD2/C;->b:I

    .line 106
    .line 107
    int-to-long v4, v2

    .line 108
    add-long/2addr v4, v6

    .line 109
    sub-long/2addr v4, v11

    .line 110
    long-to-int v2, v4

    .line 111
    :goto_5
    if-ge v2, v3, :cond_7

    .line 112
    .line 113
    iget-object v4, v9, LD2/C;->a:[B

    .line 114
    .line 115
    aget-byte v4, v4, v2

    .line 116
    .line 117
    if-ne v4, v1, :cond_6

    .line 118
    .line 119
    iget v3, v9, LD2/C;->b:I

    .line 120
    .line 121
    sub-int/2addr v2, v3

    .line 122
    int-to-long v2, v2

    .line 123
    add-long/2addr v2, v11

    .line 124
    :goto_6
    move-wide v15, v2

    .line 125
    const-wide/16 v2, -0x1

    .line 126
    .line 127
    goto/16 :goto_a

    .line 128
    .line 129
    :cond_6
    add-int/lit8 v2, v2, 0x1

    .line 130
    .line 131
    goto :goto_5

    .line 132
    :cond_7
    iget v2, v9, LD2/C;->c:I

    .line 133
    .line 134
    iget v3, v9, LD2/C;->b:I

    .line 135
    .line 136
    sub-int/2addr v2, v3

    .line 137
    int-to-long v2, v2

    .line 138
    add-long v6, v11, v2

    .line 139
    .line 140
    iget-object v9, v9, LD2/C;->f:LD2/C;

    .line 141
    .line 142
    invoke-static {v9}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 143
    .line 144
    .line 145
    move-wide/from16 v2, p4

    .line 146
    .line 147
    move-wide v11, v6

    .line 148
    move-wide/from16 v4, v19

    .line 149
    .line 150
    goto :goto_4

    .line 151
    :cond_8
    move-wide/from16 v19, v4

    .line 152
    .line 153
    move-object v2, v9

    .line 154
    const-wide/16 v9, 0x0

    .line 155
    .line 156
    :goto_7
    iget v3, v2, LD2/C;->c:I

    .line 157
    .line 158
    iget v4, v2, LD2/C;->b:I

    .line 159
    .line 160
    sub-int/2addr v3, v4

    .line 161
    int-to-long v3, v3

    .line 162
    add-long/2addr v3, v9

    .line 163
    cmp-long v5, v3, v19

    .line 164
    .line 165
    if-gtz v5, :cond_9

    .line 166
    .line 167
    iget-object v2, v2, LD2/C;->f:LD2/C;

    .line 168
    .line 169
    invoke-static {v2}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 170
    .line 171
    .line 172
    move-wide v9, v3

    .line 173
    goto :goto_7

    .line 174
    :cond_9
    move-wide/from16 v3, v19

    .line 175
    .line 176
    :goto_8
    cmp-long v5, v9, v13

    .line 177
    .line 178
    if-gez v5, :cond_2

    .line 179
    .line 180
    iget v5, v2, LD2/C;->c:I

    .line 181
    .line 182
    int-to-long v5, v5

    .line 183
    iget v7, v2, LD2/C;->b:I

    .line 184
    .line 185
    int-to-long v11, v7

    .line 186
    add-long/2addr v11, v13

    .line 187
    sub-long/2addr v11, v9

    .line 188
    invoke-static {v5, v6, v11, v12}, Ljava/lang/Math;->min(JJ)J

    .line 189
    .line 190
    .line 191
    move-result-wide v5

    .line 192
    long-to-int v6, v5

    .line 193
    iget v5, v2, LD2/C;->b:I

    .line 194
    .line 195
    int-to-long v11, v5

    .line 196
    add-long/2addr v11, v3

    .line 197
    sub-long/2addr v11, v9

    .line 198
    long-to-int v3, v11

    .line 199
    :goto_9
    if-ge v3, v6, :cond_b

    .line 200
    .line 201
    iget-object v4, v2, LD2/C;->a:[B

    .line 202
    .line 203
    aget-byte v4, v4, v3

    .line 204
    .line 205
    if-ne v4, v1, :cond_a

    .line 206
    .line 207
    iget v2, v2, LD2/C;->b:I

    .line 208
    .line 209
    sub-int/2addr v3, v2

    .line 210
    int-to-long v2, v3

    .line 211
    add-long/2addr v2, v9

    .line 212
    goto :goto_6

    .line 213
    :cond_a
    add-int/lit8 v3, v3, 0x1

    .line 214
    .line 215
    goto :goto_9

    .line 216
    :cond_b
    iget v3, v2, LD2/C;->c:I

    .line 217
    .line 218
    iget v4, v2, LD2/C;->b:I

    .line 219
    .line 220
    sub-int/2addr v3, v4

    .line 221
    int-to-long v3, v3

    .line 222
    add-long/2addr v3, v9

    .line 223
    iget-object v2, v2, LD2/C;->f:LD2/C;

    .line 224
    .line 225
    invoke-static {v2}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 226
    .line 227
    .line 228
    move-wide v9, v3

    .line 229
    goto :goto_8

    .line 230
    :goto_a
    cmp-long v4, v15, v2

    .line 231
    .line 232
    if-eqz v4, :cond_c

    .line 233
    .line 234
    move-wide v6, v15

    .line 235
    goto :goto_c

    .line 236
    :cond_c
    iget-wide v4, v8, LD2/h;->h:J

    .line 237
    .line 238
    move-wide/from16 v6, p4

    .line 239
    .line 240
    cmp-long v9, v4, v6

    .line 241
    .line 242
    if-gez v9, :cond_e

    .line 243
    .line 244
    iget-object v9, v0, LD2/B;->g:LD2/H;

    .line 245
    .line 246
    const-wide/16 v10, 0x2000

    .line 247
    .line 248
    invoke-interface {v9, v8, v10, v11}, LD2/H;->g(LD2/h;J)J

    .line 249
    .line 250
    .line 251
    move-result-wide v8

    .line 252
    cmp-long v10, v8, v2

    .line 253
    .line 254
    if-nez v10, :cond_d

    .line 255
    .line 256
    goto :goto_b

    .line 257
    :cond_d
    move-wide/from16 v9, v19

    .line 258
    .line 259
    invoke-static {v9, v10, v4, v5}, Ljava/lang/Math;->max(JJ)J

    .line 260
    .line 261
    .line 262
    move-result-wide v4

    .line 263
    move-wide v2, v6

    .line 264
    goto/16 :goto_0

    .line 265
    .line 266
    :cond_e
    :goto_b
    move-wide v6, v2

    .line 267
    goto :goto_c

    .line 268
    :cond_f
    move-wide v6, v2

    .line 269
    move-wide v9, v4

    .line 270
    new-instance v1, Ljava/lang/StringBuilder;

    .line 271
    .line 272
    const-string v2, "size="

    .line 273
    .line 274
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 275
    .line 276
    .line 277
    iget-wide v2, v8, LD2/h;->h:J

    .line 278
    .line 279
    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 280
    .line 281
    .line 282
    const-string v2, " fromIndex="

    .line 283
    .line 284
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 285
    .line 286
    .line 287
    invoke-virtual {v1, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 288
    .line 289
    .line 290
    const-string v2, " toIndex="

    .line 291
    .line 292
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 293
    .line 294
    .line 295
    invoke-virtual {v1, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 296
    .line 297
    .line 298
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 299
    .line 300
    .line 301
    move-result-object v1

    .line 302
    new-instance v2, Ljava/lang/IllegalArgumentException;

    .line 303
    .line 304
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 305
    .line 306
    .line 307
    move-result-object v1

    .line 308
    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 309
    .line 310
    .line 311
    throw v2

    .line 312
    :cond_10
    const-wide/16 v2, -0x1

    .line 313
    .line 314
    goto :goto_b

    .line 315
    :goto_c
    return-wide v6

    .line 316
    :cond_11
    move-wide v6, v2

    .line 317
    const-string v1, "fromIndex=0 toIndex="

    .line 318
    .line 319
    invoke-static {v1, v6, v7}, LE/h;->m(Ljava/lang/String;J)Ljava/lang/String;

    .line 320
    .line 321
    .line 322
    move-result-object v1

    .line 323
    new-instance v2, Ljava/lang/IllegalArgumentException;

    .line 324
    .line 325
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 326
    .line 327
    .line 328
    move-result-object v1

    .line 329
    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 330
    .line 331
    .line 332
    throw v2

    .line 333
    :cond_12
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 334
    .line 335
    const-string v2, "closed"

    .line 336
    .line 337
    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 338
    .line 339
    .line 340
    throw v1
.end method

.method public final close()V
    .locals 3

    .line 1
    iget-boolean v0, p0, LD2/B;->i:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const/4 v0, 0x1

    .line 6
    iput-boolean v0, p0, LD2/B;->i:Z

    .line 7
    .line 8
    iget-object v0, p0, LD2/B;->g:LD2/H;

    .line 9
    .line 10
    invoke-interface {v0}, Ljava/io/Closeable;->close()V

    .line 11
    .line 12
    .line 13
    iget-object v0, p0, LD2/B;->h:LD2/h;

    .line 14
    .line 15
    iget-wide v1, v0, LD2/h;->h:J

    .line 16
    .line 17
    invoke-virtual {v0, v1, v2}, LD2/h;->A(J)V

    .line 18
    .line 19
    .line 20
    :cond_0
    return-void
.end method

.method public final d()B
    .locals 2

    .line 1
    const-wide/16 v0, 0x1

    .line 2
    .line 3
    invoke-virtual {p0, v0, v1}, LD2/B;->w(J)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, LD2/B;->h:LD2/h;

    .line 7
    .line 8
    invoke-virtual {v0}, LD2/h;->l()B

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    return v0
.end method

.method public final e(J)Z
    .locals 5

    .line 1
    const-wide/16 v0, 0x0

    .line 2
    .line 3
    cmp-long v2, p1, v0

    .line 4
    .line 5
    if-ltz v2, :cond_3

    .line 6
    .line 7
    iget-boolean v0, p0, LD2/B;->i:Z

    .line 8
    .line 9
    if-nez v0, :cond_2

    .line 10
    .line 11
    :cond_0
    iget-object v0, p0, LD2/B;->h:LD2/h;

    .line 12
    .line 13
    iget-wide v1, v0, LD2/h;->h:J

    .line 14
    .line 15
    cmp-long v3, v1, p1

    .line 16
    .line 17
    if-gez v3, :cond_1

    .line 18
    .line 19
    iget-object v1, p0, LD2/B;->g:LD2/H;

    .line 20
    .line 21
    const-wide/16 v2, 0x2000

    .line 22
    .line 23
    invoke-interface {v1, v0, v2, v3}, LD2/H;->g(LD2/h;J)J

    .line 24
    .line 25
    .line 26
    move-result-wide v0

    .line 27
    const-wide/16 v2, -0x1

    .line 28
    .line 29
    cmp-long v4, v0, v2

    .line 30
    .line 31
    if-nez v4, :cond_0

    .line 32
    .line 33
    const/4 p1, 0x0

    .line 34
    goto :goto_0

    .line 35
    :cond_1
    const/4 p1, 0x1

    .line 36
    :goto_0
    return p1

    .line 37
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 38
    .line 39
    const-string p2, "closed"

    .line 40
    .line 41
    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    throw p1

    .line 45
    :cond_3
    const-string v0, "byteCount < 0: "

    .line 46
    .line 47
    invoke-static {v0, p1, p2}, LE/h;->m(Ljava/lang/String;J)Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object p1

    .line 51
    new-instance p2, Ljava/lang/IllegalArgumentException;

    .line 52
    .line 53
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object p1

    .line 57
    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    throw p2
.end method

.method public final f(J)LD2/k;
    .locals 1

    .line 1
    invoke-virtual {p0, p1, p2}, LD2/B;->w(J)V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, LD2/B;->h:LD2/h;

    .line 5
    .line 6
    invoke-virtual {v0, p1, p2}, LD2/h;->u(J)LD2/k;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    return-object p1
.end method

.method public final g(LD2/h;J)J
    .locals 6

    .line 1
    const-string v0, "sink"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    const-wide/16 v0, 0x0

    .line 7
    .line 8
    cmp-long v2, p2, v0

    .line 9
    .line 10
    if-ltz v2, :cond_2

    .line 11
    .line 12
    iget-boolean v2, p0, LD2/B;->i:Z

    .line 13
    .line 14
    if-nez v2, :cond_1

    .line 15
    .line 16
    iget-object v2, p0, LD2/B;->h:LD2/h;

    .line 17
    .line 18
    iget-wide v3, v2, LD2/h;->h:J

    .line 19
    .line 20
    cmp-long v5, v3, v0

    .line 21
    .line 22
    if-nez v5, :cond_0

    .line 23
    .line 24
    iget-object v0, p0, LD2/B;->g:LD2/H;

    .line 25
    .line 26
    const-wide/16 v3, 0x2000

    .line 27
    .line 28
    invoke-interface {v0, v2, v3, v4}, LD2/H;->g(LD2/h;J)J

    .line 29
    .line 30
    .line 31
    move-result-wide v0

    .line 32
    const-wide/16 v3, -0x1

    .line 33
    .line 34
    cmp-long v5, v0, v3

    .line 35
    .line 36
    if-nez v5, :cond_0

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_0
    iget-wide v0, v2, LD2/h;->h:J

    .line 40
    .line 41
    invoke-static {p2, p3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    .line 42
    .line 43
    .line 44
    move-result-wide p2

    .line 45
    invoke-virtual {v2, p1, p2, p3}, LD2/h;->g(LD2/h;J)J

    .line 46
    .line 47
    .line 48
    move-result-wide v3

    .line 49
    :goto_0
    return-wide v3

    .line 50
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 51
    .line 52
    const-string p2, "closed"

    .line 53
    .line 54
    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    throw p1

    .line 58
    :cond_2
    const-string p1, "byteCount < 0: "

    .line 59
    .line 60
    invoke-static {p1, p2, p3}, LE/h;->m(Ljava/lang/String;J)Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object p1

    .line 64
    new-instance p2, Ljava/lang/IllegalArgumentException;

    .line 65
    .line 66
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object p1

    .line 70
    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 71
    .line 72
    .line 73
    throw p2
.end method

.method public final h()I
    .locals 2

    .line 1
    const-wide/16 v0, 0x4

    .line 2
    .line 3
    invoke-virtual {p0, v0, v1}, LD2/B;->w(J)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, LD2/B;->h:LD2/h;

    .line 7
    .line 8
    invoke-virtual {v0}, LD2/h;->w()I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    return v0
.end method

.method public final i(LD2/A;)J
    .locals 10

    .line 1
    const-wide/16 v0, 0x0

    .line 2
    .line 3
    move-wide v2, v0

    .line 4
    :cond_0
    :goto_0
    iget-object v4, p0, LD2/B;->h:LD2/h;

    .line 5
    .line 6
    iget-object v5, p0, LD2/B;->g:LD2/H;

    .line 7
    .line 8
    const-wide/16 v6, 0x2000

    .line 9
    .line 10
    invoke-interface {v5, v4, v6, v7}, LD2/H;->g(LD2/h;J)J

    .line 11
    .line 12
    .line 13
    move-result-wide v5

    .line 14
    const-wide/16 v7, -0x1

    .line 15
    .line 16
    cmp-long v9, v5, v7

    .line 17
    .line 18
    if-eqz v9, :cond_1

    .line 19
    .line 20
    invoke-virtual {v4}, LD2/h;->a()J

    .line 21
    .line 22
    .line 23
    move-result-wide v5

    .line 24
    cmp-long v7, v5, v0

    .line 25
    .line 26
    if-lez v7, :cond_0

    .line 27
    .line 28
    add-long/2addr v2, v5

    .line 29
    invoke-virtual {p1, v4, v5, v6}, LD2/A;->r(LD2/h;J)V

    .line 30
    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_1
    iget-wide v5, v4, LD2/h;->h:J

    .line 34
    .line 35
    cmp-long v7, v5, v0

    .line 36
    .line 37
    if-lez v7, :cond_2

    .line 38
    .line 39
    add-long/2addr v2, v5

    .line 40
    invoke-virtual {p1, v4, v5, v6}, LD2/A;->r(LD2/h;J)V

    .line 41
    .line 42
    .line 43
    :cond_2
    return-wide v2
.end method

.method public final isOpen()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, LD2/B;->i:Z

    .line 2
    .line 3
    xor-int/lit8 v0, v0, 0x1

    .line 4
    .line 5
    return v0
.end method

.method public final j()I
    .locals 3

    .line 1
    const-wide/16 v0, 0x4

    .line 2
    .line 3
    invoke-virtual {p0, v0, v1}, LD2/B;->w(J)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, LD2/B;->h:LD2/h;

    .line 7
    .line 8
    invoke-virtual {v0}, LD2/h;->w()I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    const/high16 v1, -0x1000000

    .line 13
    .line 14
    and-int/2addr v1, v0

    .line 15
    ushr-int/lit8 v1, v1, 0x18

    .line 16
    .line 17
    const/high16 v2, 0xff0000

    .line 18
    .line 19
    and-int/2addr v2, v0

    .line 20
    ushr-int/lit8 v2, v2, 0x8

    .line 21
    .line 22
    or-int/2addr v1, v2

    .line 23
    const v2, 0xff00

    .line 24
    .line 25
    .line 26
    and-int/2addr v2, v0

    .line 27
    shl-int/lit8 v2, v2, 0x8

    .line 28
    .line 29
    or-int/2addr v1, v2

    .line 30
    and-int/lit16 v0, v0, 0xff

    .line 31
    .line 32
    shl-int/lit8 v0, v0, 0x18

    .line 33
    .line 34
    or-int/2addr v0, v1

    .line 35
    return v0
.end method

.method public final k()J
    .locals 18

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    const-wide/16 v1, 0x8

    .line 4
    .line 5
    invoke-virtual {v0, v1, v2}, LD2/B;->w(J)V

    .line 6
    .line 7
    .line 8
    iget-object v1, v0, LD2/B;->h:LD2/h;

    .line 9
    .line 10
    iget-wide v2, v1, LD2/h;->h:J

    .line 11
    .line 12
    const-wide/16 v4, 0x8

    .line 13
    .line 14
    cmp-long v6, v2, v4

    .line 15
    .line 16
    if-ltz v6, :cond_2

    .line 17
    .line 18
    iget-object v2, v1, LD2/h;->g:LD2/C;

    .line 19
    .line 20
    invoke-static {v2}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 21
    .line 22
    .line 23
    iget v3, v2, LD2/C;->b:I

    .line 24
    .line 25
    iget v6, v2, LD2/C;->c:I

    .line 26
    .line 27
    sub-int v7, v6, v3

    .line 28
    .line 29
    int-to-long v7, v7

    .line 30
    const/16 v11, 0x28

    .line 31
    .line 32
    const/16 v12, 0x38

    .line 33
    .line 34
    const-wide/16 v13, 0xff

    .line 35
    .line 36
    const/16 v15, 0x20

    .line 37
    .line 38
    cmp-long v16, v7, v4

    .line 39
    .line 40
    if-gez v16, :cond_0

    .line 41
    .line 42
    invoke-virtual {v1}, LD2/h;->w()I

    .line 43
    .line 44
    .line 45
    move-result v2

    .line 46
    int-to-long v2, v2

    .line 47
    const-wide v4, 0xffffffffL

    .line 48
    .line 49
    .line 50
    .line 51
    .line 52
    and-long/2addr v2, v4

    .line 53
    shl-long/2addr v2, v15

    .line 54
    invoke-virtual {v1}, LD2/h;->w()I

    .line 55
    .line 56
    .line 57
    move-result v1

    .line 58
    int-to-long v6, v1

    .line 59
    and-long/2addr v4, v6

    .line 60
    or-long v1, v2, v4

    .line 61
    .line 62
    goto :goto_1

    .line 63
    :cond_0
    add-int/lit8 v7, v3, 0x1

    .line 64
    .line 65
    iget-object v8, v2, LD2/C;->a:[B

    .line 66
    .line 67
    aget-byte v4, v8, v3

    .line 68
    .line 69
    int-to-long v4, v4

    .line 70
    and-long/2addr v4, v13

    .line 71
    shl-long/2addr v4, v12

    .line 72
    add-int/lit8 v17, v3, 0x2

    .line 73
    .line 74
    aget-byte v7, v8, v7

    .line 75
    .line 76
    int-to-long v9, v7

    .line 77
    and-long/2addr v9, v13

    .line 78
    const/16 v7, 0x30

    .line 79
    .line 80
    shl-long/2addr v9, v7

    .line 81
    or-long/2addr v4, v9

    .line 82
    add-int/lit8 v7, v3, 0x3

    .line 83
    .line 84
    aget-byte v9, v8, v17

    .line 85
    .line 86
    int-to-long v9, v9

    .line 87
    and-long/2addr v9, v13

    .line 88
    shl-long/2addr v9, v11

    .line 89
    or-long/2addr v4, v9

    .line 90
    add-int/lit8 v9, v3, 0x4

    .line 91
    .line 92
    aget-byte v7, v8, v7

    .line 93
    .line 94
    int-to-long v11, v7

    .line 95
    and-long/2addr v11, v13

    .line 96
    shl-long/2addr v11, v15

    .line 97
    or-long/2addr v4, v11

    .line 98
    add-int/lit8 v7, v3, 0x5

    .line 99
    .line 100
    aget-byte v9, v8, v9

    .line 101
    .line 102
    int-to-long v11, v9

    .line 103
    and-long/2addr v11, v13

    .line 104
    const/16 v9, 0x18

    .line 105
    .line 106
    shl-long/2addr v11, v9

    .line 107
    or-long/2addr v4, v11

    .line 108
    add-int/lit8 v9, v3, 0x6

    .line 109
    .line 110
    aget-byte v7, v8, v7

    .line 111
    .line 112
    int-to-long v11, v7

    .line 113
    and-long/2addr v11, v13

    .line 114
    const/16 v7, 0x10

    .line 115
    .line 116
    shl-long/2addr v11, v7

    .line 117
    or-long/2addr v4, v11

    .line 118
    add-int/lit8 v7, v3, 0x7

    .line 119
    .line 120
    aget-byte v9, v8, v9

    .line 121
    .line 122
    int-to-long v11, v9

    .line 123
    and-long/2addr v11, v13

    .line 124
    const/16 v9, 0x8

    .line 125
    .line 126
    shl-long/2addr v11, v9

    .line 127
    or-long/2addr v4, v11

    .line 128
    add-int/2addr v3, v9

    .line 129
    aget-byte v7, v8, v7

    .line 130
    .line 131
    int-to-long v7, v7

    .line 132
    and-long/2addr v7, v13

    .line 133
    or-long/2addr v4, v7

    .line 134
    iget-wide v7, v1, LD2/h;->h:J

    .line 135
    .line 136
    const-wide/16 v11, 0x8

    .line 137
    .line 138
    sub-long/2addr v7, v11

    .line 139
    iput-wide v7, v1, LD2/h;->h:J

    .line 140
    .line 141
    if-ne v3, v6, :cond_1

    .line 142
    .line 143
    invoke-virtual {v2}, LD2/C;->a()LD2/C;

    .line 144
    .line 145
    .line 146
    move-result-object v3

    .line 147
    iput-object v3, v1, LD2/h;->g:LD2/C;

    .line 148
    .line 149
    invoke-static {v2}, LD2/D;->a(LD2/C;)V

    .line 150
    .line 151
    .line 152
    goto :goto_0

    .line 153
    :cond_1
    iput v3, v2, LD2/C;->b:I

    .line 154
    .line 155
    :goto_0
    move-wide v1, v4

    .line 156
    :goto_1
    const-wide/high16 v3, -0x100000000000000L

    .line 157
    .line 158
    and-long/2addr v3, v1

    .line 159
    const/16 v5, 0x38

    .line 160
    .line 161
    ushr-long/2addr v3, v5

    .line 162
    const-wide/high16 v5, 0xff000000000000L

    .line 163
    .line 164
    and-long/2addr v5, v1

    .line 165
    const/16 v7, 0x28

    .line 166
    .line 167
    ushr-long/2addr v5, v7

    .line 168
    or-long/2addr v3, v5

    .line 169
    const-wide v5, 0xff0000000000L

    .line 170
    .line 171
    .line 172
    .line 173
    .line 174
    and-long/2addr v5, v1

    .line 175
    const/16 v7, 0x18

    .line 176
    .line 177
    ushr-long/2addr v5, v7

    .line 178
    or-long/2addr v3, v5

    .line 179
    const-wide v5, 0xff00000000L

    .line 180
    .line 181
    .line 182
    .line 183
    .line 184
    and-long/2addr v5, v1

    .line 185
    const/16 v7, 0x8

    .line 186
    .line 187
    ushr-long/2addr v5, v7

    .line 188
    or-long/2addr v3, v5

    .line 189
    const-wide v5, 0xff000000L

    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    and-long/2addr v5, v1

    .line 195
    shl-long/2addr v5, v7

    .line 196
    or-long/2addr v3, v5

    .line 197
    const-wide/32 v5, 0xff0000

    .line 198
    .line 199
    .line 200
    and-long/2addr v5, v1

    .line 201
    const/16 v7, 0x18

    .line 202
    .line 203
    shl-long/2addr v5, v7

    .line 204
    or-long/2addr v3, v5

    .line 205
    const-wide/32 v5, 0xff00

    .line 206
    .line 207
    .line 208
    and-long/2addr v5, v1

    .line 209
    const/16 v7, 0x28

    .line 210
    .line 211
    shl-long/2addr v5, v7

    .line 212
    or-long/2addr v3, v5

    .line 213
    and-long/2addr v1, v13

    .line 214
    const/16 v5, 0x38

    .line 215
    .line 216
    shl-long/2addr v1, v5

    .line 217
    or-long/2addr v1, v3

    .line 218
    return-wide v1

    .line 219
    :cond_2
    new-instance v1, Ljava/io/EOFException;

    .line 220
    .line 221
    invoke-direct {v1}, Ljava/io/EOFException;-><init>()V

    .line 222
    .line 223
    .line 224
    throw v1
.end method

.method public final l()S
    .locals 2

    .line 1
    const-wide/16 v0, 0x2

    .line 2
    .line 3
    invoke-virtual {p0, v0, v1}, LD2/B;->w(J)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, LD2/B;->h:LD2/h;

    .line 7
    .line 8
    invoke-virtual {v0}, LD2/h;->x()S

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    return v0
.end method

.method public final n()S
    .locals 2

    .line 1
    const-wide/16 v0, 0x2

    .line 2
    .line 3
    invoke-virtual {p0, v0, v1}, LD2/B;->w(J)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, LD2/B;->h:LD2/h;

    .line 7
    .line 8
    invoke-virtual {v0}, LD2/h;->y()S

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    return v0
.end method

.method public final o()LD2/h;
    .locals 1

    .line 1
    iget-object v0, p0, LD2/B;->h:LD2/h;

    .line 2
    .line 3
    return-object v0
.end method

.method public final q(LD2/x;)I
    .locals 6

    .line 1
    const-string v0, "options"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-boolean v0, p0, LD2/B;->i:Z

    .line 7
    .line 8
    if-nez v0, :cond_3

    .line 9
    .line 10
    :cond_0
    iget-object v0, p0, LD2/B;->h:LD2/h;

    .line 11
    .line 12
    const/4 v1, 0x1

    .line 13
    invoke-static {v0, p1, v1}, LE2/a;->b(LD2/h;LD2/x;Z)I

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    const/4 v2, -0x2

    .line 18
    const/4 v3, -0x1

    .line 19
    if-eq v1, v2, :cond_2

    .line 20
    .line 21
    if-eq v1, v3, :cond_1

    .line 22
    .line 23
    iget-object p1, p1, LD2/x;->g:[LD2/k;

    .line 24
    .line 25
    aget-object p1, p1, v1

    .line 26
    .line 27
    invoke-virtual {p1}, LD2/k;->c()I

    .line 28
    .line 29
    .line 30
    move-result p1

    .line 31
    int-to-long v2, p1

    .line 32
    invoke-virtual {v0, v2, v3}, LD2/h;->A(J)V

    .line 33
    .line 34
    .line 35
    goto :goto_1

    .line 36
    :cond_1
    :goto_0
    const/4 v1, -0x1

    .line 37
    goto :goto_1

    .line 38
    :cond_2
    iget-object v1, p0, LD2/B;->g:LD2/H;

    .line 39
    .line 40
    const-wide/16 v4, 0x2000

    .line 41
    .line 42
    invoke-interface {v1, v0, v4, v5}, LD2/H;->g(LD2/h;J)J

    .line 43
    .line 44
    .line 45
    move-result-wide v0

    .line 46
    const-wide/16 v4, -0x1

    .line 47
    .line 48
    cmp-long v2, v0, v4

    .line 49
    .line 50
    if-nez v2, :cond_0

    .line 51
    .line 52
    goto :goto_0

    .line 53
    :goto_1
    return v1

    .line 54
    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 55
    .line 56
    const-string v0, "closed"

    .line 57
    .line 58
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 59
    .line 60
    .line 61
    throw p1
.end method

.method public final read(Ljava/nio/ByteBuffer;)I
    .locals 6

    .line 1
    const-string v0, "sink"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, LD2/B;->h:LD2/h;

    .line 7
    .line 8
    iget-wide v1, v0, LD2/h;->h:J

    .line 9
    .line 10
    const-wide/16 v3, 0x0

    .line 11
    .line 12
    cmp-long v5, v1, v3

    .line 13
    .line 14
    if-nez v5, :cond_0

    .line 15
    .line 16
    iget-object v1, p0, LD2/B;->g:LD2/H;

    .line 17
    .line 18
    const-wide/16 v2, 0x2000

    .line 19
    .line 20
    invoke-interface {v1, v0, v2, v3}, LD2/H;->g(LD2/h;J)J

    .line 21
    .line 22
    .line 23
    move-result-wide v1

    .line 24
    const-wide/16 v3, -0x1

    .line 25
    .line 26
    cmp-long v5, v1, v3

    .line 27
    .line 28
    if-nez v5, :cond_0

    .line 29
    .line 30
    const/4 p1, -0x1

    .line 31
    return p1

    .line 32
    :cond_0
    invoke-virtual {v0, p1}, LD2/h;->read(Ljava/nio/ByteBuffer;)I

    .line 33
    .line 34
    .line 35
    move-result p1

    .line 36
    return p1
.end method

.method public final s(Ljava/nio/charset/Charset;)Ljava/lang/String;
    .locals 3

    .line 1
    iget-object v0, p0, LD2/B;->h:LD2/h;

    .line 2
    .line 3
    iget-object v1, p0, LD2/B;->g:LD2/H;

    .line 4
    .line 5
    invoke-virtual {v0, v1}, LD2/h;->F(LD2/H;)V

    .line 6
    .line 7
    .line 8
    iget-wide v1, v0, LD2/h;->h:J

    .line 9
    .line 10
    invoke-virtual {v0, v1, v2, p1}, LD2/h;->z(JLjava/nio/charset/Charset;)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    return-object p1
.end method

.method public final t()Ljava/io/InputStream;
    .locals 2

    .line 1
    new-instance v0, LD2/g;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, p0, v1}, LD2/g;-><init>(LD2/j;I)V

    .line 5
    .line 6
    .line 7
    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "buffer("

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, LD2/B;->g:LD2/H;

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const/16 v1, 0x29

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    return-object v0
.end method

.method public final u(J)Ljava/lang/String;
    .locals 2

    .line 1
    invoke-virtual {p0, p1, p2}, LD2/B;->w(J)V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, LD2/B;->h:LD2/h;

    .line 5
    .line 6
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    .line 8
    .line 9
    sget-object v1, Lh2/a;->a:Ljava/nio/charset/Charset;

    .line 10
    .line 11
    invoke-virtual {v0, p1, p2, v1}, LD2/h;->z(JLjava/nio/charset/Charset;)Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    return-object p1
.end method

.method public final v(J)Ljava/lang/String;
    .locals 21

    .line 1
    move-object/from16 v6, p0

    .line 2
    .line 3
    move-wide/from16 v7, p1

    .line 4
    .line 5
    const-wide/16 v0, 0x0

    .line 6
    .line 7
    cmp-long v2, v7, v0

    .line 8
    .line 9
    if-ltz v2, :cond_3

    .line 10
    .line 11
    const-wide/16 v9, 0x1

    .line 12
    .line 13
    const-wide v11, 0x7fffffffffffffffL

    .line 14
    .line 15
    .line 16
    .line 17
    .line 18
    cmp-long v0, v7, v11

    .line 19
    .line 20
    if-nez v0, :cond_0

    .line 21
    .line 22
    move-wide v13, v11

    .line 23
    goto :goto_0

    .line 24
    :cond_0
    add-long v0, v7, v9

    .line 25
    .line 26
    move-wide v13, v0

    .line 27
    :goto_0
    const/16 v1, 0xa

    .line 28
    .line 29
    const-wide/16 v2, 0x0

    .line 30
    .line 31
    move-object/from16 v0, p0

    .line 32
    .line 33
    move-wide v4, v13

    .line 34
    invoke-virtual/range {v0 .. v5}, LD2/B;->c(BJJ)J

    .line 35
    .line 36
    .line 37
    move-result-wide v0

    .line 38
    iget-object v2, v6, LD2/B;->h:LD2/h;

    .line 39
    .line 40
    const-wide/16 v3, -0x1

    .line 41
    .line 42
    cmp-long v5, v0, v3

    .line 43
    .line 44
    if-eqz v5, :cond_1

    .line 45
    .line 46
    invoke-static {v2, v0, v1}, LE2/a;->a(LD2/h;J)Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    goto :goto_1

    .line 51
    :cond_1
    cmp-long v0, v13, v11

    .line 52
    .line 53
    if-gez v0, :cond_2

    .line 54
    .line 55
    invoke-virtual {v6, v13, v14}, LD2/B;->e(J)Z

    .line 56
    .line 57
    .line 58
    move-result v0

    .line 59
    if-eqz v0, :cond_2

    .line 60
    .line 61
    sub-long v0, v13, v9

    .line 62
    .line 63
    invoke-virtual {v2, v0, v1}, LD2/h;->f(J)B

    .line 64
    .line 65
    .line 66
    move-result v0

    .line 67
    const/16 v1, 0xd

    .line 68
    .line 69
    if-ne v0, v1, :cond_2

    .line 70
    .line 71
    add-long/2addr v9, v13

    .line 72
    invoke-virtual {v6, v9, v10}, LD2/B;->e(J)Z

    .line 73
    .line 74
    .line 75
    move-result v0

    .line 76
    if-eqz v0, :cond_2

    .line 77
    .line 78
    invoke-virtual {v2, v13, v14}, LD2/h;->f(J)B

    .line 79
    .line 80
    .line 81
    move-result v0

    .line 82
    const/16 v1, 0xa

    .line 83
    .line 84
    if-ne v0, v1, :cond_2

    .line 85
    .line 86
    invoke-static {v2, v13, v14}, LE2/a;->a(LD2/h;J)Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object v0

    .line 90
    :goto_1
    return-object v0

    .line 91
    :cond_2
    new-instance v0, LD2/h;

    .line 92
    .line 93
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 94
    .line 95
    .line 96
    iget-wide v3, v2, LD2/h;->h:J

    .line 97
    .line 98
    const/16 v1, 0x20

    .line 99
    .line 100
    int-to-long v9, v1

    .line 101
    invoke-static {v9, v10, v3, v4}, Ljava/lang/Math;->min(JJ)J

    .line 102
    .line 103
    .line 104
    move-result-wide v19

    .line 105
    const-wide/16 v17, 0x0

    .line 106
    .line 107
    move-object v15, v2

    .line 108
    move-object/from16 v16, v0

    .line 109
    .line 110
    invoke-virtual/range {v15 .. v20}, LD2/h;->c(LD2/h;JJ)V

    .line 111
    .line 112
    .line 113
    new-instance v1, Ljava/io/EOFException;

    .line 114
    .line 115
    new-instance v3, Ljava/lang/StringBuilder;

    .line 116
    .line 117
    const-string v4, "\\n not found: limit="

    .line 118
    .line 119
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 120
    .line 121
    .line 122
    iget-wide v4, v2, LD2/h;->h:J

    .line 123
    .line 124
    invoke-static {v4, v5, v7, v8}, Ljava/lang/Math;->min(JJ)J

    .line 125
    .line 126
    .line 127
    move-result-wide v4

    .line 128
    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 129
    .line 130
    .line 131
    const-string v2, " content="

    .line 132
    .line 133
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 134
    .line 135
    .line 136
    iget-wide v4, v0, LD2/h;->h:J

    .line 137
    .line 138
    invoke-virtual {v0, v4, v5}, LD2/h;->u(J)LD2/k;

    .line 139
    .line 140
    .line 141
    move-result-object v0

    .line 142
    invoke-virtual {v0}, LD2/k;->d()Ljava/lang/String;

    .line 143
    .line 144
    .line 145
    move-result-object v0

    .line 146
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 147
    .line 148
    .line 149
    const/16 v0, 0x2026

    .line 150
    .line 151
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 152
    .line 153
    .line 154
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 155
    .line 156
    .line 157
    move-result-object v0

    .line 158
    invoke-direct {v1, v0}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    .line 159
    .line 160
    .line 161
    throw v1

    .line 162
    :cond_3
    const-string v0, "limit < 0: "

    .line 163
    .line 164
    invoke-static {v0, v7, v8}, LE/h;->m(Ljava/lang/String;J)Ljava/lang/String;

    .line 165
    .line 166
    .line 167
    move-result-object v0

    .line 168
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 169
    .line 170
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 171
    .line 172
    .line 173
    move-result-object v0

    .line 174
    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 175
    .line 176
    .line 177
    throw v1
.end method

.method public final w(J)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1, p2}, LD2/B;->e(J)Z

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    new-instance p1, Ljava/io/EOFException;

    .line 9
    .line 10
    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    .line 11
    .line 12
    .line 13
    throw p1
.end method

.method public final x(J)V
    .locals 6

    .line 1
    iget-boolean v0, p0, LD2/B;->i:Z

    .line 2
    .line 3
    if-nez v0, :cond_3

    .line 4
    .line 5
    :goto_0
    const-wide/16 v0, 0x0

    .line 6
    .line 7
    cmp-long v2, p1, v0

    .line 8
    .line 9
    if-lez v2, :cond_2

    .line 10
    .line 11
    iget-object v2, p0, LD2/B;->h:LD2/h;

    .line 12
    .line 13
    iget-wide v3, v2, LD2/h;->h:J

    .line 14
    .line 15
    cmp-long v5, v3, v0

    .line 16
    .line 17
    if-nez v5, :cond_1

    .line 18
    .line 19
    iget-object v0, p0, LD2/B;->g:LD2/H;

    .line 20
    .line 21
    const-wide/16 v3, 0x2000

    .line 22
    .line 23
    invoke-interface {v0, v2, v3, v4}, LD2/H;->g(LD2/h;J)J

    .line 24
    .line 25
    .line 26
    move-result-wide v0

    .line 27
    const-wide/16 v3, -0x1

    .line 28
    .line 29
    cmp-long v5, v0, v3

    .line 30
    .line 31
    if-eqz v5, :cond_0

    .line 32
    .line 33
    goto :goto_1

    .line 34
    :cond_0
    new-instance p1, Ljava/io/EOFException;

    .line 35
    .line 36
    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    .line 37
    .line 38
    .line 39
    throw p1

    .line 40
    :cond_1
    :goto_1
    iget-wide v0, v2, LD2/h;->h:J

    .line 41
    .line 42
    invoke-static {p1, p2, v0, v1}, Ljava/lang/Math;->min(JJ)J

    .line 43
    .line 44
    .line 45
    move-result-wide v0

    .line 46
    invoke-virtual {v2, v0, v1}, LD2/h;->A(J)V

    .line 47
    .line 48
    .line 49
    sub-long/2addr p1, v0

    .line 50
    goto :goto_0

    .line 51
    :cond_2
    return-void

    .line 52
    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 53
    .line 54
    const-string p2, "closed"

    .line 55
    .line 56
    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    throw p1
.end method
