.class public final LD2/A;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LD2/i;


# instance fields
.field public final g:LD2/F;

.field public final h:LD2/h;

.field public i:Z


# direct methods
.method public constructor <init>(LD2/F;)V
    .locals 1

    .line 1
    const-string v0, "sink"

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
    iput-object p1, p0, LD2/A;->g:LD2/F;

    .line 10
    .line 11
    new-instance p1, LD2/h;

    .line 12
    .line 13
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object p1, p0, LD2/A;->h:LD2/h;

    .line 17
    .line 18
    return-void
.end method


# virtual methods
.method public final a()LD2/i;
    .locals 6

    .line 1
    iget-boolean v0, p0, LD2/A;->i:Z

    .line 2
    .line 3
    if-nez v0, :cond_1

    .line 4
    .line 5
    iget-object v0, p0, LD2/A;->h:LD2/h;

    .line 6
    .line 7
    invoke-virtual {v0}, LD2/h;->a()J

    .line 8
    .line 9
    .line 10
    move-result-wide v1

    .line 11
    const-wide/16 v3, 0x0

    .line 12
    .line 13
    cmp-long v5, v1, v3

    .line 14
    .line 15
    if-lez v5, :cond_0

    .line 16
    .line 17
    iget-object v3, p0, LD2/A;->g:LD2/F;

    .line 18
    .line 19
    invoke-interface {v3, v0, v1, v2}, LD2/F;->r(LD2/h;J)V

    .line 20
    .line 21
    .line 22
    :cond_0
    return-object p0

    .line 23
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 24
    .line 25
    const-string v1, "closed"

    .line 26
    .line 27
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    throw v0
.end method

.method public final b()LD2/J;
    .locals 1

    .line 1
    iget-object v0, p0, LD2/A;->g:LD2/F;

    .line 2
    .line 3
    invoke-interface {v0}, LD2/F;->b()LD2/J;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    return-object v0
.end method

.method public final c(J)LD2/i;
    .locals 13

    .line 1
    iget-boolean v0, p0, LD2/A;->i:Z

    .line 2
    .line 3
    if-nez v0, :cond_18

    .line 4
    .line 5
    iget-object v0, p0, LD2/A;->h:LD2/h;

    .line 6
    .line 7
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    const-wide/16 v1, 0x0

    .line 11
    .line 12
    cmp-long v3, p1, v1

    .line 13
    .line 14
    if-nez v3, :cond_0

    .line 15
    .line 16
    const/16 p1, 0x30

    .line 17
    .line 18
    invoke-virtual {v0, p1}, LD2/h;->G(I)V

    .line 19
    .line 20
    .line 21
    goto/16 :goto_3

    .line 22
    .line 23
    :cond_0
    const/4 v4, 0x1

    .line 24
    if-gez v3, :cond_2

    .line 25
    .line 26
    neg-long p1, p1

    .line 27
    cmp-long v3, p1, v1

    .line 28
    .line 29
    if-gez v3, :cond_1

    .line 30
    .line 31
    const-string p1, "-9223372036854775808"

    .line 32
    .line 33
    invoke-virtual {v0, p1}, LD2/h;->K(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    goto/16 :goto_3

    .line 37
    .line 38
    :cond_1
    const/4 v3, 0x1

    .line 39
    goto :goto_0

    .line 40
    :cond_2
    const/4 v3, 0x0

    .line 41
    :goto_0
    const-wide/32 v5, 0x5f5e100

    .line 42
    .line 43
    .line 44
    const/16 v7, 0xa

    .line 45
    .line 46
    cmp-long v8, p1, v5

    .line 47
    .line 48
    if-gez v8, :cond_a

    .line 49
    .line 50
    const-wide/16 v5, 0x2710

    .line 51
    .line 52
    cmp-long v8, p1, v5

    .line 53
    .line 54
    if-gez v8, :cond_6

    .line 55
    .line 56
    const-wide/16 v5, 0x64

    .line 57
    .line 58
    cmp-long v8, p1, v5

    .line 59
    .line 60
    if-gez v8, :cond_4

    .line 61
    .line 62
    const-wide/16 v5, 0xa

    .line 63
    .line 64
    cmp-long v8, p1, v5

    .line 65
    .line 66
    if-gez v8, :cond_3

    .line 67
    .line 68
    goto/16 :goto_1

    .line 69
    .line 70
    :cond_3
    const/4 v4, 0x2

    .line 71
    goto/16 :goto_1

    .line 72
    .line 73
    :cond_4
    const-wide/16 v4, 0x3e8

    .line 74
    .line 75
    cmp-long v6, p1, v4

    .line 76
    .line 77
    if-gez v6, :cond_5

    .line 78
    .line 79
    const/4 v4, 0x3

    .line 80
    goto/16 :goto_1

    .line 81
    .line 82
    :cond_5
    const/4 v4, 0x4

    .line 83
    goto/16 :goto_1

    .line 84
    .line 85
    :cond_6
    const-wide/32 v4, 0xf4240

    .line 86
    .line 87
    .line 88
    cmp-long v6, p1, v4

    .line 89
    .line 90
    if-gez v6, :cond_8

    .line 91
    .line 92
    const-wide/32 v4, 0x186a0

    .line 93
    .line 94
    .line 95
    cmp-long v6, p1, v4

    .line 96
    .line 97
    if-gez v6, :cond_7

    .line 98
    .line 99
    const/4 v4, 0x5

    .line 100
    goto/16 :goto_1

    .line 101
    .line 102
    :cond_7
    const/4 v4, 0x6

    .line 103
    goto/16 :goto_1

    .line 104
    .line 105
    :cond_8
    const-wide/32 v4, 0x989680

    .line 106
    .line 107
    .line 108
    cmp-long v6, p1, v4

    .line 109
    .line 110
    if-gez v6, :cond_9

    .line 111
    .line 112
    const/4 v4, 0x7

    .line 113
    goto/16 :goto_1

    .line 114
    .line 115
    :cond_9
    const/16 v4, 0x8

    .line 116
    .line 117
    goto/16 :goto_1

    .line 118
    .line 119
    :cond_a
    const-wide v4, 0xe8d4a51000L

    .line 120
    .line 121
    .line 122
    .line 123
    .line 124
    cmp-long v6, p1, v4

    .line 125
    .line 126
    if-gez v6, :cond_e

    .line 127
    .line 128
    const-wide v4, 0x2540be400L

    .line 129
    .line 130
    .line 131
    .line 132
    .line 133
    cmp-long v6, p1, v4

    .line 134
    .line 135
    if-gez v6, :cond_c

    .line 136
    .line 137
    const-wide/32 v4, 0x3b9aca00

    .line 138
    .line 139
    .line 140
    cmp-long v6, p1, v4

    .line 141
    .line 142
    if-gez v6, :cond_b

    .line 143
    .line 144
    const/16 v4, 0x9

    .line 145
    .line 146
    goto :goto_1

    .line 147
    :cond_b
    const/16 v4, 0xa

    .line 148
    .line 149
    goto :goto_1

    .line 150
    :cond_c
    const-wide v4, 0x174876e800L

    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    cmp-long v6, p1, v4

    .line 156
    .line 157
    if-gez v6, :cond_d

    .line 158
    .line 159
    const/16 v4, 0xb

    .line 160
    .line 161
    goto :goto_1

    .line 162
    :cond_d
    const/16 v4, 0xc

    .line 163
    .line 164
    goto :goto_1

    .line 165
    :cond_e
    const-wide v4, 0x38d7ea4c68000L

    .line 166
    .line 167
    .line 168
    .line 169
    .line 170
    cmp-long v6, p1, v4

    .line 171
    .line 172
    if-gez v6, :cond_11

    .line 173
    .line 174
    const-wide v4, 0x9184e72a000L

    .line 175
    .line 176
    .line 177
    .line 178
    .line 179
    cmp-long v6, p1, v4

    .line 180
    .line 181
    if-gez v6, :cond_f

    .line 182
    .line 183
    const/16 v4, 0xd

    .line 184
    .line 185
    goto :goto_1

    .line 186
    :cond_f
    const-wide v4, 0x5af3107a4000L

    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    cmp-long v6, p1, v4

    .line 192
    .line 193
    if-gez v6, :cond_10

    .line 194
    .line 195
    const/16 v4, 0xe

    .line 196
    .line 197
    goto :goto_1

    .line 198
    :cond_10
    const/16 v4, 0xf

    .line 199
    .line 200
    goto :goto_1

    .line 201
    :cond_11
    const-wide v4, 0x16345785d8a0000L

    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    cmp-long v6, p1, v4

    .line 207
    .line 208
    if-gez v6, :cond_13

    .line 209
    .line 210
    const-wide v4, 0x2386f26fc10000L

    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    cmp-long v6, p1, v4

    .line 216
    .line 217
    if-gez v6, :cond_12

    .line 218
    .line 219
    const/16 v4, 0x10

    .line 220
    .line 221
    goto :goto_1

    .line 222
    :cond_12
    const/16 v4, 0x11

    .line 223
    .line 224
    goto :goto_1

    .line 225
    :cond_13
    const-wide v4, 0xde0b6b3a7640000L

    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    cmp-long v6, p1, v4

    .line 231
    .line 232
    if-gez v6, :cond_14

    .line 233
    .line 234
    const/16 v4, 0x12

    .line 235
    .line 236
    goto :goto_1

    .line 237
    :cond_14
    const/16 v4, 0x13

    .line 238
    .line 239
    :goto_1
    if-eqz v3, :cond_15

    .line 240
    .line 241
    add-int/lit8 v4, v4, 0x1

    .line 242
    .line 243
    :cond_15
    invoke-virtual {v0, v4}, LD2/h;->C(I)LD2/C;

    .line 244
    .line 245
    .line 246
    move-result-object v5

    .line 247
    iget v6, v5, LD2/C;->c:I

    .line 248
    .line 249
    add-int/2addr v6, v4

    .line 250
    :goto_2
    iget-object v8, v5, LD2/C;->a:[B

    .line 251
    .line 252
    cmp-long v9, p1, v1

    .line 253
    .line 254
    if-eqz v9, :cond_16

    .line 255
    .line 256
    int-to-long v9, v7

    .line 257
    rem-long v11, p1, v9

    .line 258
    .line 259
    long-to-int v12, v11

    .line 260
    add-int/lit8 v6, v6, -0x1

    .line 261
    .line 262
    sget-object v11, LE2/a;->a:[B

    .line 263
    .line 264
    aget-byte v11, v11, v12

    .line 265
    .line 266
    aput-byte v11, v8, v6

    .line 267
    .line 268
    div-long/2addr p1, v9

    .line 269
    goto :goto_2

    .line 270
    :cond_16
    if-eqz v3, :cond_17

    .line 271
    .line 272
    add-int/lit8 v6, v6, -0x1

    .line 273
    .line 274
    const/16 p1, 0x2d

    .line 275
    .line 276
    aput-byte p1, v8, v6

    .line 277
    .line 278
    :cond_17
    iget p1, v5, LD2/C;->c:I

    .line 279
    .line 280
    add-int/2addr p1, v4

    .line 281
    iput p1, v5, LD2/C;->c:I

    .line 282
    .line 283
    iget-wide p1, v0, LD2/h;->h:J

    .line 284
    .line 285
    int-to-long v1, v4

    .line 286
    add-long/2addr p1, v1

    .line 287
    iput-wide p1, v0, LD2/h;->h:J

    .line 288
    .line 289
    :goto_3
    invoke-virtual {p0}, LD2/A;->a()LD2/i;

    .line 290
    .line 291
    .line 292
    return-object p0

    .line 293
    :cond_18
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 294
    .line 295
    const-string p2, "closed"

    .line 296
    .line 297
    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 298
    .line 299
    .line 300
    throw p1
.end method

.method public final close()V
    .locals 7

    .line 1
    iget-object v0, p0, LD2/A;->g:LD2/F;

    .line 2
    .line 3
    iget-boolean v1, p0, LD2/A;->i:Z

    .line 4
    .line 5
    if-nez v1, :cond_3

    .line 6
    .line 7
    :try_start_0
    iget-object v1, p0, LD2/A;->h:LD2/h;

    .line 8
    .line 9
    iget-wide v2, v1, LD2/h;->h:J

    .line 10
    .line 11
    const-wide/16 v4, 0x0

    .line 12
    .line 13
    cmp-long v6, v2, v4

    .line 14
    .line 15
    if-lez v6, :cond_0

    .line 16
    .line 17
    invoke-interface {v0, v1, v2, v3}, LD2/F;->r(LD2/h;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 18
    .line 19
    .line 20
    :cond_0
    const/4 v1, 0x0

    .line 21
    goto :goto_0

    .line 22
    :catchall_0
    move-exception v1

    .line 23
    :goto_0
    :try_start_1
    invoke-interface {v0}, LD2/F;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 24
    .line 25
    .line 26
    goto :goto_1

    .line 27
    :catchall_1
    move-exception v0

    .line 28
    if-nez v1, :cond_1

    .line 29
    .line 30
    move-object v1, v0

    .line 31
    :cond_1
    :goto_1
    const/4 v0, 0x1

    .line 32
    iput-boolean v0, p0, LD2/A;->i:Z

    .line 33
    .line 34
    if-nez v1, :cond_2

    .line 35
    .line 36
    goto :goto_2

    .line 37
    :cond_2
    throw v1

    .line 38
    :cond_3
    :goto_2
    return-void
.end method

.method public final d(I)LD2/i;
    .locals 1

    .line 1
    iget-boolean v0, p0, LD2/A;->i:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    iget-object v0, p0, LD2/A;->h:LD2/h;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, LD2/h;->I(I)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0}, LD2/A;->a()LD2/i;

    .line 11
    .line 12
    .line 13
    return-object p0

    .line 14
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 15
    .line 16
    const-string v0, "closed"

    .line 17
    .line 18
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    throw p1
.end method

.method public final flush()V
    .locals 7

    .line 1
    iget-boolean v0, p0, LD2/A;->i:Z

    .line 2
    .line 3
    if-nez v0, :cond_1

    .line 4
    .line 5
    iget-object v0, p0, LD2/A;->h:LD2/h;

    .line 6
    .line 7
    iget-wide v1, v0, LD2/h;->h:J

    .line 8
    .line 9
    const-wide/16 v3, 0x0

    .line 10
    .line 11
    iget-object v5, p0, LD2/A;->g:LD2/F;

    .line 12
    .line 13
    cmp-long v6, v1, v3

    .line 14
    .line 15
    if-lez v6, :cond_0

    .line 16
    .line 17
    invoke-interface {v5, v0, v1, v2}, LD2/F;->r(LD2/h;J)V

    .line 18
    .line 19
    .line 20
    :cond_0
    invoke-interface {v5}, LD2/F;->flush()V

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 25
    .line 26
    const-string v1, "closed"

    .line 27
    .line 28
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    throw v0
.end method

.method public final isOpen()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, LD2/A;->i:Z

    .line 2
    .line 3
    xor-int/lit8 v0, v0, 0x1

    .line 4
    .line 5
    return v0
.end method

.method public final m(Ljava/lang/String;)LD2/i;
    .locals 1

    .line 1
    const-string v0, "string"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-boolean v0, p0, LD2/A;->i:Z

    .line 7
    .line 8
    if-nez v0, :cond_0

    .line 9
    .line 10
    iget-object v0, p0, LD2/A;->h:LD2/h;

    .line 11
    .line 12
    invoke-virtual {v0, p1}, LD2/h;->K(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0}, LD2/A;->a()LD2/i;

    .line 16
    .line 17
    .line 18
    return-object p0

    .line 19
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 20
    .line 21
    const-string v0, "closed"

    .line 22
    .line 23
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    throw p1
.end method

.method public final p(I)LD2/i;
    .locals 1

    .line 1
    iget-boolean v0, p0, LD2/A;->i:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    iget-object v0, p0, LD2/A;->h:LD2/h;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, LD2/h;->G(I)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0}, LD2/A;->a()LD2/i;

    .line 11
    .line 12
    .line 13
    return-object p0

    .line 14
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 15
    .line 16
    const-string v0, "closed"

    .line 17
    .line 18
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    throw p1
.end method

.method public final r(LD2/h;J)V
    .locals 1

    .line 1
    const-string v0, "source"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-boolean v0, p0, LD2/A;->i:Z

    .line 7
    .line 8
    if-nez v0, :cond_0

    .line 9
    .line 10
    iget-object v0, p0, LD2/A;->h:LD2/h;

    .line 11
    .line 12
    invoke-virtual {v0, p1, p2, p3}, LD2/h;->r(LD2/h;J)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0}, LD2/A;->a()LD2/i;

    .line 16
    .line 17
    .line 18
    return-void

    .line 19
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 20
    .line 21
    const-string p2, "closed"

    .line 22
    .line 23
    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    throw p1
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
    iget-object v1, p0, LD2/A;->g:LD2/F;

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

.method public final write(Ljava/nio/ByteBuffer;)I
    .locals 1

    .line 1
    const-string v0, "source"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-boolean v0, p0, LD2/A;->i:Z

    .line 7
    .line 8
    if-nez v0, :cond_0

    .line 9
    .line 10
    iget-object v0, p0, LD2/A;->h:LD2/h;

    .line 11
    .line 12
    invoke-virtual {v0, p1}, LD2/h;->write(Ljava/nio/ByteBuffer;)I

    .line 13
    .line 14
    .line 15
    move-result p1

    .line 16
    invoke-virtual {p0}, LD2/A;->a()LD2/i;

    .line 17
    .line 18
    .line 19
    return p1

    .line 20
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 21
    .line 22
    const-string v0, "closed"

    .line 23
    .line 24
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    throw p1
.end method
