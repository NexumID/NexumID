.class public final LD2/K;
.super LD2/n;
.source "SourceFile"


# static fields
.field public static final e:LD2/y;


# instance fields
.field public final b:LD2/y;

.field public final c:LD2/n;

.field public final d:Ljava/util/LinkedHashMap;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    sget-object v0, LD2/y;->h:Ljava/lang/String;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    const-string v1, "/"

    .line 5
    .line 6
    invoke-static {v1, v0}, LB2/a;->p(Ljava/lang/String;Z)LD2/y;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    sput-object v0, LD2/K;->e:LD2/y;

    .line 11
    .line 12
    return-void
.end method

.method public constructor <init>(LD2/y;LD2/n;Ljava/util/LinkedHashMap;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, LD2/K;->b:LD2/y;

    .line 5
    .line 6
    iput-object p2, p0, LD2/K;->c:LD2/n;

    .line 7
    .line 8
    iput-object p3, p0, LD2/K;->d:Ljava/util/LinkedHashMap;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final a(LD2/y;)V
    .locals 1

    .line 1
    const-string v0, "path"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    new-instance p1, Ljava/io/IOException;

    .line 7
    .line 8
    const-string v0, "zip file systems are read-only"

    .line 9
    .line 10
    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    throw p1
.end method

.method public final d(LD2/y;)Ljava/util/List;
    .locals 3

    .line 1
    const-string v0, "dir"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    sget-object v0, LD2/K;->e:LD2/y;

    .line 7
    .line 8
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    .line 10
    .line 11
    const/4 v1, 0x1

    .line 12
    invoke-static {v0, p1, v1}, LE2/c;->b(LD2/y;LD2/y;Z)LD2/y;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    iget-object v1, p0, LD2/K;->d:Ljava/util/LinkedHashMap;

    .line 17
    .line 18
    invoke-virtual {v1, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    check-cast v0, LE2/h;

    .line 23
    .line 24
    if-eqz v0, :cond_0

    .line 25
    .line 26
    iget-object p1, v0, LE2/h;->q:Ljava/util/ArrayList;

    .line 27
    .line 28
    invoke-static {p1}, LN1/i;->K0(Ljava/lang/Iterable;)Ljava/util/List;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    return-object p1

    .line 33
    :cond_0
    new-instance v0, Ljava/io/IOException;

    .line 34
    .line 35
    new-instance v1, Ljava/lang/StringBuilder;

    .line 36
    .line 37
    const-string v2, "not a directory: "

    .line 38
    .line 39
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 43
    .line 44
    .line 45
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object p1

    .line 49
    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    throw v0
.end method

.method public final f(LD2/y;)LD2/m;
    .locals 24

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v0, p1

    .line 4
    .line 5
    const-string v2, "path"

    .line 6
    .line 7
    invoke-static {v0, v2}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    sget-object v2, LD2/K;->e:LD2/y;

    .line 11
    .line 12
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 13
    .line 14
    .line 15
    const/4 v3, 0x1

    .line 16
    invoke-static {v2, v0, v3}, LE2/c;->b(LD2/y;LD2/y;Z)LD2/y;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    iget-object v2, v1, LD2/K;->d:Ljava/util/LinkedHashMap;

    .line 21
    .line 22
    invoke-virtual {v2, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    check-cast v0, LE2/h;

    .line 27
    .line 28
    const/4 v2, 0x0

    .line 29
    if-nez v0, :cond_0

    .line 30
    .line 31
    return-object v2

    .line 32
    :cond_0
    const-wide/16 v4, -0x1

    .line 33
    .line 34
    iget-wide v6, v0, LE2/h;->h:J

    .line 35
    .line 36
    cmp-long v8, v6, v4

    .line 37
    .line 38
    if-eqz v8, :cond_4

    .line 39
    .line 40
    iget-object v4, v1, LD2/K;->c:LD2/n;

    .line 41
    .line 42
    iget-object v5, v1, LD2/K;->b:LD2/y;

    .line 43
    .line 44
    invoke-virtual {v4, v5}, LD2/n;->g(LD2/y;)LD2/t;

    .line 45
    .line 46
    .line 47
    move-result-object v4

    .line 48
    :try_start_0
    invoke-virtual {v4, v6, v7}, LD2/t;->c(J)LD2/l;

    .line 49
    .line 50
    .line 51
    move-result-object v5

    .line 52
    invoke-static {v5}, Ly2/l;->i(LD2/H;)LD2/B;

    .line 53
    .line 54
    .line 55
    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 56
    :try_start_1
    invoke-static {v5, v0}, LE2/b;->f(LD2/B;LE2/h;)LE2/h;

    .line 57
    .line 58
    .line 59
    move-result-object v6

    .line 60
    invoke-static {v6}, LZ1/g;->b(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 61
    .line 62
    .line 63
    :try_start_2
    invoke-virtual {v5}, LD2/B;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 64
    .line 65
    .line 66
    move-object v0, v2

    .line 67
    goto :goto_1

    .line 68
    :catchall_0
    move-exception v0

    .line 69
    goto :goto_1

    .line 70
    :catchall_1
    move-exception v0

    .line 71
    move-object v6, v0

    .line 72
    :try_start_3
    invoke-virtual {v5}, LD2/B;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 73
    .line 74
    .line 75
    goto :goto_0

    .line 76
    :catchall_2
    move-exception v0

    .line 77
    move-object v5, v0

    .line 78
    :try_start_4
    invoke-static {v6, v5}, Landroid/support/v4/media/session/b;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 79
    .line 80
    .line 81
    :goto_0
    move-object v0, v6

    .line 82
    move-object v6, v2

    .line 83
    :goto_1
    if-nez v0, :cond_1

    .line 84
    .line 85
    :try_start_5
    invoke-virtual {v4}, LD2/t;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 86
    .line 87
    .line 88
    move-object v0, v2

    .line 89
    goto :goto_2

    .line 90
    :catchall_3
    move-exception v0

    .line 91
    :goto_2
    move-object v5, v0

    .line 92
    move-object v0, v6

    .line 93
    goto :goto_4

    .line 94
    :cond_1
    :try_start_6
    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 95
    :catchall_4
    move-exception v0

    .line 96
    move-object v5, v0

    .line 97
    if-eqz v4, :cond_2

    .line 98
    .line 99
    :try_start_7
    invoke-virtual {v4}, LD2/t;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    .line 100
    .line 101
    .line 102
    goto :goto_3

    .line 103
    :catchall_5
    move-exception v0

    .line 104
    move-object v4, v0

    .line 105
    invoke-static {v5, v4}, Landroid/support/v4/media/session/b;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    .line 106
    .line 107
    .line 108
    :cond_2
    :goto_3
    move-object v0, v2

    .line 109
    :goto_4
    if-nez v5, :cond_3

    .line 110
    .line 111
    goto :goto_5

    .line 112
    :cond_3
    throw v5

    .line 113
    :cond_4
    :goto_5
    new-instance v12, LD2/m;

    .line 114
    .line 115
    iget-boolean v6, v0, LE2/h;->b:Z

    .line 116
    .line 117
    xor-int/lit8 v5, v6, 0x1

    .line 118
    .line 119
    if-eqz v6, :cond_5

    .line 120
    .line 121
    move-object v8, v2

    .line 122
    goto :goto_6

    .line 123
    :cond_5
    iget-wide v7, v0, LE2/h;->f:J

    .line 124
    .line 125
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 126
    .line 127
    .line 128
    move-result-object v4

    .line 129
    move-object v8, v4

    .line 130
    :goto_6
    const-wide v9, 0xa9730b66800L

    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    const/16 v4, 0x2710

    .line 136
    .line 137
    const-wide/16 v13, 0x3e8

    .line 138
    .line 139
    iget-object v7, v0, LE2/h;->m:Ljava/lang/Long;

    .line 140
    .line 141
    if-eqz v7, :cond_6

    .line 142
    .line 143
    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    .line 144
    .line 145
    .line 146
    move-result-wide v15

    .line 147
    int-to-long v2, v4

    .line 148
    div-long/2addr v15, v2

    .line 149
    sub-long/2addr v15, v9

    .line 150
    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 151
    .line 152
    .line 153
    move-result-object v2

    .line 154
    goto :goto_7

    .line 155
    :cond_6
    iget-object v2, v0, LE2/h;->p:Ljava/lang/Integer;

    .line 156
    .line 157
    if-eqz v2, :cond_7

    .line 158
    .line 159
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 160
    .line 161
    .line 162
    move-result v2

    .line 163
    int-to-long v2, v2

    .line 164
    mul-long v2, v2, v13

    .line 165
    .line 166
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 167
    .line 168
    .line 169
    move-result-object v2

    .line 170
    goto :goto_7

    .line 171
    :cond_7
    const/4 v2, 0x0

    .line 172
    :goto_7
    iget-object v3, v0, LE2/h;->k:Ljava/lang/Long;

    .line 173
    .line 174
    if-eqz v3, :cond_8

    .line 175
    .line 176
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    .line 177
    .line 178
    .line 179
    move-result-wide v15

    .line 180
    int-to-long v13, v4

    .line 181
    div-long/2addr v15, v13

    .line 182
    sub-long/2addr v15, v9

    .line 183
    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 184
    .line 185
    .line 186
    move-result-object v3

    .line 187
    goto :goto_9

    .line 188
    :cond_8
    iget-object v3, v0, LE2/h;->n:Ljava/lang/Integer;

    .line 189
    .line 190
    if-eqz v3, :cond_9

    .line 191
    .line 192
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 193
    .line 194
    .line 195
    move-result v3

    .line 196
    int-to-long v13, v3

    .line 197
    const-wide/16 v15, 0x3e8

    .line 198
    .line 199
    mul-long v13, v13, v15

    .line 200
    .line 201
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 202
    .line 203
    .line 204
    move-result-object v3

    .line 205
    goto :goto_9

    .line 206
    :cond_9
    const/4 v3, -0x1

    .line 207
    iget v11, v0, LE2/h;->j:I

    .line 208
    .line 209
    if-eq v11, v3, :cond_b

    .line 210
    .line 211
    if-ne v11, v3, :cond_a

    .line 212
    .line 213
    goto :goto_8

    .line 214
    :cond_a
    iget v3, v0, LE2/h;->i:I

    .line 215
    .line 216
    shr-int/lit8 v13, v3, 0x9

    .line 217
    .line 218
    and-int/lit8 v13, v13, 0x7f

    .line 219
    .line 220
    add-int/lit16 v13, v13, 0x7bc

    .line 221
    .line 222
    shr-int/lit8 v14, v3, 0x5

    .line 223
    .line 224
    and-int/lit8 v14, v14, 0xf

    .line 225
    .line 226
    and-int/lit8 v20, v3, 0x1f

    .line 227
    .line 228
    shr-int/lit8 v3, v11, 0xb

    .line 229
    .line 230
    and-int/lit8 v21, v3, 0x1f

    .line 231
    .line 232
    shr-int/lit8 v3, v11, 0x5

    .line 233
    .line 234
    and-int/lit8 v22, v3, 0x3f

    .line 235
    .line 236
    and-int/lit8 v3, v11, 0x1f

    .line 237
    .line 238
    const/4 v7, 0x1

    .line 239
    shl-int/lit8 v23, v3, 0x1

    .line 240
    .line 241
    new-instance v3, Ljava/util/GregorianCalendar;

    .line 242
    .line 243
    invoke-direct {v3}, Ljava/util/GregorianCalendar;-><init>()V

    .line 244
    .line 245
    .line 246
    const/16 v11, 0xe

    .line 247
    .line 248
    const/4 v15, 0x0

    .line 249
    invoke-virtual {v3, v11, v15}, Ljava/util/Calendar;->set(II)V

    .line 250
    .line 251
    .line 252
    add-int/lit8 v19, v14, -0x1

    .line 253
    .line 254
    move-object/from16 v17, v3

    .line 255
    .line 256
    move/from16 v18, v13

    .line 257
    .line 258
    invoke-virtual/range {v17 .. v23}, Ljava/util/Calendar;->set(IIIIII)V

    .line 259
    .line 260
    .line 261
    invoke-virtual {v3}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    .line 262
    .line 263
    .line 264
    move-result-object v3

    .line 265
    invoke-virtual {v3}, Ljava/util/Date;->getTime()J

    .line 266
    .line 267
    .line 268
    move-result-wide v13

    .line 269
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 270
    .line 271
    .line 272
    move-result-object v3

    .line 273
    goto :goto_9

    .line 274
    :cond_b
    :goto_8
    const/4 v3, 0x0

    .line 275
    :goto_9
    iget-object v7, v0, LE2/h;->l:Ljava/lang/Long;

    .line 276
    .line 277
    if-eqz v7, :cond_c

    .line 278
    .line 279
    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    .line 280
    .line 281
    .line 282
    move-result-wide v13

    .line 283
    int-to-long v0, v4

    .line 284
    div-long/2addr v13, v0

    .line 285
    sub-long/2addr v13, v9

    .line 286
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 287
    .line 288
    .line 289
    move-result-object v0

    .line 290
    :goto_a
    move-object v11, v0

    .line 291
    goto :goto_b

    .line 292
    :cond_c
    iget-object v0, v0, LE2/h;->o:Ljava/lang/Integer;

    .line 293
    .line 294
    if-eqz v0, :cond_d

    .line 295
    .line 296
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 297
    .line 298
    .line 299
    move-result v0

    .line 300
    int-to-long v0, v0

    .line 301
    const-wide/16 v9, 0x3e8

    .line 302
    .line 303
    mul-long v0, v0, v9

    .line 304
    .line 305
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 306
    .line 307
    .line 308
    move-result-object v0

    .line 309
    goto :goto_a

    .line 310
    :cond_d
    const/4 v11, 0x0

    .line 311
    :goto_b
    const/4 v7, 0x0

    .line 312
    move-object v4, v12

    .line 313
    move-object v9, v2

    .line 314
    move-object v10, v3

    .line 315
    invoke-direct/range {v4 .. v11}, LD2/m;-><init>(ZZLD2/y;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Long;)V

    .line 316
    .line 317
    .line 318
    return-object v12
.end method

.method public final g(LD2/y;)LD2/t;
    .locals 1

    .line 1
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    .line 2
    .line 3
    const-string v0, "not implemented yet!"

    .line 4
    .line 5
    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    throw p1
.end method

.method public final h(LD2/y;)LD2/F;
    .locals 1

    .line 1
    const-string v0, "file"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    new-instance p1, Ljava/io/IOException;

    .line 7
    .line 8
    const-string v0, "zip file systems are read-only"

    .line 9
    .line 10
    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    throw p1
.end method

.method public final i(LD2/y;)LD2/H;
    .locals 8

    .line 1
    const-string v0, "file"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    sget-object v0, LD2/K;->e:LD2/y;

    .line 7
    .line 8
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    .line 10
    .line 11
    const/4 v1, 0x1

    .line 12
    invoke-static {v0, p1, v1}, LE2/c;->b(LD2/y;LD2/y;Z)LD2/y;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    iget-object v2, p0, LD2/K;->d:Ljava/util/LinkedHashMap;

    .line 17
    .line 18
    invoke-virtual {v2, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    check-cast v0, LE2/h;

    .line 23
    .line 24
    if-eqz v0, :cond_3

    .line 25
    .line 26
    iget-object p1, p0, LD2/K;->c:LD2/n;

    .line 27
    .line 28
    iget-object v2, p0, LD2/K;->b:LD2/y;

    .line 29
    .line 30
    invoke-virtual {p1, v2}, LD2/n;->g(LD2/y;)LD2/t;

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    const/4 v2, 0x0

    .line 35
    :try_start_0
    iget-wide v3, v0, LE2/h;->h:J

    .line 36
    .line 37
    invoke-virtual {p1, v3, v4}, LD2/t;->c(J)LD2/l;

    .line 38
    .line 39
    .line 40
    move-result-object v3

    .line 41
    invoke-static {v3}, Ly2/l;->i(LD2/H;)LD2/B;

    .line 42
    .line 43
    .line 44
    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 45
    :try_start_1
    invoke-virtual {p1}, LD2/t;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 46
    .line 47
    .line 48
    move-object p1, v2

    .line 49
    goto :goto_1

    .line 50
    :catchall_0
    move-exception p1

    .line 51
    goto :goto_1

    .line 52
    :catchall_1
    move-exception v3

    .line 53
    if-eqz p1, :cond_0

    .line 54
    .line 55
    :try_start_2
    invoke-virtual {p1}, LD2/t;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 56
    .line 57
    .line 58
    goto :goto_0

    .line 59
    :catchall_2
    move-exception p1

    .line 60
    invoke-static {v3, p1}, Landroid/support/v4/media/session/b;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    .line 61
    .line 62
    .line 63
    :cond_0
    :goto_0
    move-object p1, v3

    .line 64
    move-object v3, v2

    .line 65
    :goto_1
    if-nez p1, :cond_2

    .line 66
    .line 67
    const-string p1, "<this>"

    .line 68
    .line 69
    invoke-static {v3, p1}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 70
    .line 71
    .line 72
    invoke-static {v3, v2}, LE2/b;->f(LD2/B;LE2/h;)LE2/h;

    .line 73
    .line 74
    .line 75
    iget p1, v0, LE2/h;->g:I

    .line 76
    .line 77
    iget-wide v4, v0, LE2/h;->f:J

    .line 78
    .line 79
    if-nez p1, :cond_1

    .line 80
    .line 81
    new-instance p1, LE2/e;

    .line 82
    .line 83
    invoke-direct {p1, v3, v4, v5, v1}, LE2/e;-><init>(LD2/H;JZ)V

    .line 84
    .line 85
    .line 86
    goto :goto_2

    .line 87
    :cond_1
    new-instance p1, LD2/s;

    .line 88
    .line 89
    new-instance v2, LE2/e;

    .line 90
    .line 91
    iget-wide v6, v0, LE2/h;->e:J

    .line 92
    .line 93
    invoke-direct {v2, v3, v6, v7, v1}, LE2/e;-><init>(LD2/H;JZ)V

    .line 94
    .line 95
    .line 96
    new-instance v0, Ljava/util/zip/Inflater;

    .line 97
    .line 98
    invoke-direct {v0, v1}, Ljava/util/zip/Inflater;-><init>(Z)V

    .line 99
    .line 100
    .line 101
    invoke-static {v2}, Ly2/l;->i(LD2/H;)LD2/B;

    .line 102
    .line 103
    .line 104
    move-result-object v1

    .line 105
    invoke-direct {p1, v1, v0}, LD2/s;-><init>(LD2/B;Ljava/util/zip/Inflater;)V

    .line 106
    .line 107
    .line 108
    new-instance v0, LE2/e;

    .line 109
    .line 110
    const/4 v1, 0x0

    .line 111
    invoke-direct {v0, p1, v4, v5, v1}, LE2/e;-><init>(LD2/H;JZ)V

    .line 112
    .line 113
    .line 114
    move-object p1, v0

    .line 115
    :goto_2
    return-object p1

    .line 116
    :cond_2
    throw p1

    .line 117
    :cond_3
    new-instance v0, Ljava/io/FileNotFoundException;

    .line 118
    .line 119
    new-instance v1, Ljava/lang/StringBuilder;

    .line 120
    .line 121
    const-string v2, "no such file: "

    .line 122
    .line 123
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 124
    .line 125
    .line 126
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 127
    .line 128
    .line 129
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 130
    .line 131
    .line 132
    move-result-object p1

    .line 133
    invoke-direct {v0, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    .line 134
    .line 135
    .line 136
    throw v0
.end method
