.class public abstract LP0/h;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:[B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    sget v0, LY/x;->a:I

    .line 2
    .line 3
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 4
    .line 5
    const-string v1, "OpusHead"

    .line 6
    .line 7
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    sput-object v0, LP0/h;->a:[B

    .line 12
    .line 13
    return-void
.end method

.method public static a(ILY/q;)LP0/b;
    .locals 12

    .line 1
    add-int/lit8 p0, p0, 0xc

    .line 2
    .line 3
    invoke-virtual {p1, p0}, LY/q;->G(I)V

    .line 4
    .line 5
    .line 6
    const/4 p0, 0x1

    .line 7
    invoke-virtual {p1, p0}, LY/q;->H(I)V

    .line 8
    .line 9
    .line 10
    invoke-static {p1}, LP0/h;->b(LY/q;)I

    .line 11
    .line 12
    .line 13
    const/4 v0, 0x2

    .line 14
    invoke-virtual {p1, v0}, LY/q;->H(I)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p1}, LY/q;->u()I

    .line 18
    .line 19
    .line 20
    move-result v1

    .line 21
    and-int/lit16 v2, v1, 0x80

    .line 22
    .line 23
    if-eqz v2, :cond_0

    .line 24
    .line 25
    invoke-virtual {p1, v0}, LY/q;->H(I)V

    .line 26
    .line 27
    .line 28
    :cond_0
    and-int/lit8 v2, v1, 0x40

    .line 29
    .line 30
    if-eqz v2, :cond_1

    .line 31
    .line 32
    invoke-virtual {p1}, LY/q;->u()I

    .line 33
    .line 34
    .line 35
    move-result v2

    .line 36
    invoke-virtual {p1, v2}, LY/q;->H(I)V

    .line 37
    .line 38
    .line 39
    :cond_1
    and-int/lit8 v1, v1, 0x20

    .line 40
    .line 41
    if-eqz v1, :cond_2

    .line 42
    .line 43
    invoke-virtual {p1, v0}, LY/q;->H(I)V

    .line 44
    .line 45
    .line 46
    :cond_2
    invoke-virtual {p1, p0}, LY/q;->H(I)V

    .line 47
    .line 48
    .line 49
    invoke-static {p1}, LP0/h;->b(LY/q;)I

    .line 50
    .line 51
    .line 52
    invoke-virtual {p1}, LY/q;->u()I

    .line 53
    .line 54
    .line 55
    move-result v0

    .line 56
    invoke-static {v0}, LV/F;->d(I)Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object v2

    .line 60
    const-string v0, "audio/mpeg"

    .line 61
    .line 62
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 63
    .line 64
    .line 65
    move-result v0

    .line 66
    if-nez v0, :cond_6

    .line 67
    .line 68
    const-string v0, "audio/vnd.dts"

    .line 69
    .line 70
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 71
    .line 72
    .line 73
    move-result v0

    .line 74
    if-nez v0, :cond_6

    .line 75
    .line 76
    const-string v0, "audio/vnd.dts.hd"

    .line 77
    .line 78
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 79
    .line 80
    .line 81
    move-result v0

    .line 82
    if-eqz v0, :cond_3

    .line 83
    .line 84
    goto :goto_1

    .line 85
    :cond_3
    const/4 v0, 0x4

    .line 86
    invoke-virtual {p1, v0}, LY/q;->H(I)V

    .line 87
    .line 88
    .line 89
    invoke-virtual {p1}, LY/q;->w()J

    .line 90
    .line 91
    .line 92
    move-result-wide v0

    .line 93
    invoke-virtual {p1}, LY/q;->w()J

    .line 94
    .line 95
    .line 96
    move-result-wide v3

    .line 97
    invoke-virtual {p1, p0}, LY/q;->H(I)V

    .line 98
    .line 99
    .line 100
    invoke-static {p1}, LP0/h;->b(LY/q;)I

    .line 101
    .line 102
    .line 103
    move-result p0

    .line 104
    new-array v5, p0, [B

    .line 105
    .line 106
    const/4 v6, 0x0

    .line 107
    invoke-virtual {p1, v5, v6, p0}, LY/q;->f([BII)V

    .line 108
    .line 109
    .line 110
    new-instance p0, LP0/b;

    .line 111
    .line 112
    const-wide/16 v6, -0x1

    .line 113
    .line 114
    const-wide/16 v8, 0x0

    .line 115
    .line 116
    cmp-long p1, v3, v8

    .line 117
    .line 118
    if-lez p1, :cond_4

    .line 119
    .line 120
    move-wide v10, v3

    .line 121
    goto :goto_0

    .line 122
    :cond_4
    move-wide v10, v6

    .line 123
    :goto_0
    cmp-long p1, v0, v8

    .line 124
    .line 125
    if-lez p1, :cond_5

    .line 126
    .line 127
    move-wide v6, v0

    .line 128
    :cond_5
    move-object v1, p0

    .line 129
    move-object v3, v5

    .line 130
    move-wide v4, v10

    .line 131
    invoke-direct/range {v1 .. v7}, LP0/b;-><init>(Ljava/lang/String;[BJJ)V

    .line 132
    .line 133
    .line 134
    return-object p0

    .line 135
    :cond_6
    :goto_1
    new-instance p0, LP0/b;

    .line 136
    .line 137
    const-wide/16 v4, -0x1

    .line 138
    .line 139
    const-wide/16 v6, -0x1

    .line 140
    .line 141
    const/4 v3, 0x0

    .line 142
    move-object v1, p0

    .line 143
    invoke-direct/range {v1 .. v7}, LP0/b;-><init>(Ljava/lang/String;[BJJ)V

    .line 144
    .line 145
    .line 146
    return-object p0
.end method

.method public static b(LY/q;)I
    .locals 3

    .line 1
    invoke-virtual {p0}, LY/q;->u()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    and-int/lit8 v1, v0, 0x7f

    .line 6
    .line 7
    :goto_0
    const/16 v2, 0x80

    .line 8
    .line 9
    and-int/2addr v0, v2

    .line 10
    if-ne v0, v2, :cond_0

    .line 11
    .line 12
    invoke-virtual {p0}, LY/q;->u()I

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    shl-int/lit8 v1, v1, 0x7

    .line 17
    .line 18
    and-int/lit8 v2, v0, 0x7f

    .line 19
    .line 20
    or-int/2addr v1, v2

    .line 21
    goto :goto_0

    .line 22
    :cond_0
    return v1
.end method

.method public static c(I)I
    .locals 0

    .line 1
    shr-int/lit8 p0, p0, 0x18

    .line 2
    .line 3
    and-int/lit16 p0, p0, 0xff

    .line 4
    .line 5
    return p0
.end method

.method public static d(LY/q;)LZ/f;
    .locals 11

    .line 1
    const/16 v0, 0x8

    .line 2
    .line 3
    invoke-virtual {p0, v0}, LY/q;->G(I)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, LY/q;->h()I

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    invoke-static {v0}, LP0/h;->c(I)I

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    if-nez v0, :cond_0

    .line 15
    .line 16
    invoke-virtual {p0}, LY/q;->w()J

    .line 17
    .line 18
    .line 19
    move-result-wide v0

    .line 20
    invoke-virtual {p0}, LY/q;->w()J

    .line 21
    .line 22
    .line 23
    move-result-wide v2

    .line 24
    :goto_0
    move-wide v5, v0

    .line 25
    move-wide v7, v2

    .line 26
    goto :goto_1

    .line 27
    :cond_0
    invoke-virtual {p0}, LY/q;->o()J

    .line 28
    .line 29
    .line 30
    move-result-wide v0

    .line 31
    invoke-virtual {p0}, LY/q;->o()J

    .line 32
    .line 33
    .line 34
    move-result-wide v2

    .line 35
    goto :goto_0

    .line 36
    :goto_1
    invoke-virtual {p0}, LY/q;->w()J

    .line 37
    .line 38
    .line 39
    move-result-wide v9

    .line 40
    new-instance p0, LZ/f;

    .line 41
    .line 42
    move-object v4, p0

    .line 43
    invoke-direct/range {v4 .. v10}, LZ/f;-><init>(JJJ)V

    .line 44
    .line 45
    .line 46
    return-object p0
.end method

.method public static e(LY/q;II)Landroid/util/Pair;
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, LY/q;->b:I

    .line 4
    .line 5
    :goto_0
    sub-int v2, v1, p1

    .line 6
    .line 7
    move/from16 v4, p2

    .line 8
    .line 9
    if-ge v2, v4, :cond_10

    .line 10
    .line 11
    invoke-virtual {v0, v1}, LY/q;->G(I)V

    .line 12
    .line 13
    .line 14
    invoke-virtual/range {p0 .. p0}, LY/q;->h()I

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    const/4 v5, 0x0

    .line 19
    const/4 v6, 0x1

    .line 20
    if-lez v2, :cond_0

    .line 21
    .line 22
    const/4 v7, 0x1

    .line 23
    goto :goto_1

    .line 24
    :cond_0
    const/4 v7, 0x0

    .line 25
    :goto_1
    const-string v8, "childAtomSize must be positive"

    .line 26
    .line 27
    invoke-static {v8, v7}, Lv0/b;->c(Ljava/lang/String;Z)V

    .line 28
    .line 29
    .line 30
    invoke-virtual/range {p0 .. p0}, LY/q;->h()I

    .line 31
    .line 32
    .line 33
    move-result v7

    .line 34
    const v8, 0x73696e66

    .line 35
    .line 36
    .line 37
    if-ne v7, v8, :cond_f

    .line 38
    .line 39
    add-int/lit8 v7, v1, 0x8

    .line 40
    .line 41
    const/4 v8, -0x1

    .line 42
    const/4 v9, -0x1

    .line 43
    const/4 v10, 0x0

    .line 44
    const/4 v11, 0x0

    .line 45
    const/4 v15, 0x0

    .line 46
    :goto_2
    sub-int v12, v7, v1

    .line 47
    .line 48
    const/4 v13, 0x4

    .line 49
    if-ge v12, v2, :cond_4

    .line 50
    .line 51
    invoke-virtual {v0, v7}, LY/q;->G(I)V

    .line 52
    .line 53
    .line 54
    invoke-virtual/range {p0 .. p0}, LY/q;->h()I

    .line 55
    .line 56
    .line 57
    move-result v12

    .line 58
    invoke-virtual/range {p0 .. p0}, LY/q;->h()I

    .line 59
    .line 60
    .line 61
    move-result v14

    .line 62
    const v3, 0x66726d61

    .line 63
    .line 64
    .line 65
    if-ne v14, v3, :cond_1

    .line 66
    .line 67
    invoke-virtual/range {p0 .. p0}, LY/q;->h()I

    .line 68
    .line 69
    .line 70
    move-result v3

    .line 71
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 72
    .line 73
    .line 74
    move-result-object v15

    .line 75
    goto :goto_3

    .line 76
    :cond_1
    const v3, 0x7363686d

    .line 77
    .line 78
    .line 79
    if-ne v14, v3, :cond_2

    .line 80
    .line 81
    invoke-virtual {v0, v13}, LY/q;->H(I)V

    .line 82
    .line 83
    .line 84
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 85
    .line 86
    invoke-virtual {v0, v13, v3}, LY/q;->s(ILjava/nio/charset/Charset;)Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object v11

    .line 90
    goto :goto_3

    .line 91
    :cond_2
    const v3, 0x73636869

    .line 92
    .line 93
    .line 94
    if-ne v14, v3, :cond_3

    .line 95
    .line 96
    move v9, v7

    .line 97
    move v10, v12

    .line 98
    :cond_3
    :goto_3
    add-int/2addr v7, v12

    .line 99
    goto :goto_2

    .line 100
    :cond_4
    const-string v3, "cenc"

    .line 101
    .line 102
    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 103
    .line 104
    .line 105
    move-result v3

    .line 106
    if-nez v3, :cond_6

    .line 107
    .line 108
    const-string v3, "cbc1"

    .line 109
    .line 110
    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 111
    .line 112
    .line 113
    move-result v3

    .line 114
    if-nez v3, :cond_6

    .line 115
    .line 116
    const-string v3, "cens"

    .line 117
    .line 118
    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 119
    .line 120
    .line 121
    move-result v3

    .line 122
    if-nez v3, :cond_6

    .line 123
    .line 124
    const-string v3, "cbcs"

    .line 125
    .line 126
    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 127
    .line 128
    .line 129
    move-result v3

    .line 130
    if-eqz v3, :cond_5

    .line 131
    .line 132
    goto :goto_4

    .line 133
    :cond_5
    const/4 v3, 0x0

    .line 134
    goto/16 :goto_c

    .line 135
    .line 136
    :cond_6
    :goto_4
    if-eqz v15, :cond_7

    .line 137
    .line 138
    const/4 v3, 0x1

    .line 139
    goto :goto_5

    .line 140
    :cond_7
    const/4 v3, 0x0

    .line 141
    :goto_5
    const-string v7, "frma atom is mandatory"

    .line 142
    .line 143
    invoke-static {v7, v3}, Lv0/b;->c(Ljava/lang/String;Z)V

    .line 144
    .line 145
    .line 146
    if-eq v9, v8, :cond_8

    .line 147
    .line 148
    const/4 v3, 0x1

    .line 149
    goto :goto_6

    .line 150
    :cond_8
    const/4 v3, 0x0

    .line 151
    :goto_6
    const-string v7, "schi atom is mandatory"

    .line 152
    .line 153
    invoke-static {v7, v3}, Lv0/b;->c(Ljava/lang/String;Z)V

    .line 154
    .line 155
    .line 156
    add-int/lit8 v3, v9, 0x8

    .line 157
    .line 158
    :goto_7
    sub-int v7, v3, v9

    .line 159
    .line 160
    if-ge v7, v10, :cond_d

    .line 161
    .line 162
    invoke-virtual {v0, v3}, LY/q;->G(I)V

    .line 163
    .line 164
    .line 165
    invoke-virtual/range {p0 .. p0}, LY/q;->h()I

    .line 166
    .line 167
    .line 168
    move-result v7

    .line 169
    invoke-virtual/range {p0 .. p0}, LY/q;->h()I

    .line 170
    .line 171
    .line 172
    move-result v8

    .line 173
    const v12, 0x74656e63

    .line 174
    .line 175
    .line 176
    if-ne v8, v12, :cond_c

    .line 177
    .line 178
    invoke-virtual/range {p0 .. p0}, LY/q;->h()I

    .line 179
    .line 180
    .line 181
    move-result v3

    .line 182
    invoke-static {v3}, LP0/h;->c(I)I

    .line 183
    .line 184
    .line 185
    move-result v3

    .line 186
    invoke-virtual {v0, v6}, LY/q;->H(I)V

    .line 187
    .line 188
    .line 189
    if-nez v3, :cond_9

    .line 190
    .line 191
    invoke-virtual {v0, v6}, LY/q;->H(I)V

    .line 192
    .line 193
    .line 194
    const/4 v3, 0x0

    .line 195
    const/4 v14, 0x0

    .line 196
    goto :goto_8

    .line 197
    :cond_9
    invoke-virtual/range {p0 .. p0}, LY/q;->u()I

    .line 198
    .line 199
    .line 200
    move-result v3

    .line 201
    and-int/lit16 v7, v3, 0xf0

    .line 202
    .line 203
    shr-int/2addr v7, v13

    .line 204
    and-int/lit8 v3, v3, 0xf

    .line 205
    .line 206
    move v14, v7

    .line 207
    :goto_8
    invoke-virtual/range {p0 .. p0}, LY/q;->u()I

    .line 208
    .line 209
    .line 210
    move-result v7

    .line 211
    if-ne v7, v6, :cond_a

    .line 212
    .line 213
    const/4 v10, 0x1

    .line 214
    goto :goto_9

    .line 215
    :cond_a
    const/4 v10, 0x0

    .line 216
    :goto_9
    invoke-virtual/range {p0 .. p0}, LY/q;->u()I

    .line 217
    .line 218
    .line 219
    move-result v12

    .line 220
    const/16 v7, 0x10

    .line 221
    .line 222
    new-array v13, v7, [B

    .line 223
    .line 224
    invoke-virtual {v0, v13, v5, v7}, LY/q;->f([BII)V

    .line 225
    .line 226
    .line 227
    if-eqz v10, :cond_b

    .line 228
    .line 229
    if-nez v12, :cond_b

    .line 230
    .line 231
    invoke-virtual/range {p0 .. p0}, LY/q;->u()I

    .line 232
    .line 233
    .line 234
    move-result v7

    .line 235
    new-array v8, v7, [B

    .line 236
    .line 237
    invoke-virtual {v0, v8, v5, v7}, LY/q;->f([BII)V

    .line 238
    .line 239
    .line 240
    move-object/from16 v16, v8

    .line 241
    .line 242
    goto :goto_a

    .line 243
    :cond_b
    const/16 v16, 0x0

    .line 244
    .line 245
    :goto_a
    new-instance v7, LP0/u;

    .line 246
    .line 247
    move-object v9, v7

    .line 248
    move-object v8, v15

    .line 249
    move v15, v3

    .line 250
    invoke-direct/range {v9 .. v16}, LP0/u;-><init>(ZLjava/lang/String;I[BII[B)V

    .line 251
    .line 252
    .line 253
    move-object v3, v7

    .line 254
    goto :goto_b

    .line 255
    :cond_c
    move-object v8, v15

    .line 256
    add-int/2addr v3, v7

    .line 257
    goto :goto_7

    .line 258
    :cond_d
    move-object v8, v15

    .line 259
    const/4 v3, 0x0

    .line 260
    :goto_b
    if-eqz v3, :cond_e

    .line 261
    .line 262
    const/4 v5, 0x1

    .line 263
    :cond_e
    const-string v6, "tenc atom is mandatory"

    .line 264
    .line 265
    invoke-static {v6, v5}, Lv0/b;->c(Ljava/lang/String;Z)V

    .line 266
    .line 267
    .line 268
    sget v5, LY/x;->a:I

    .line 269
    .line 270
    invoke-static {v8, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 271
    .line 272
    .line 273
    move-result-object v3

    .line 274
    :goto_c
    if-eqz v3, :cond_f

    .line 275
    .line 276
    return-object v3

    .line 277
    :cond_f
    add-int/2addr v1, v2

    .line 278
    goto/16 :goto_0

    .line 279
    .line 280
    :cond_10
    const/4 v1, 0x0

    .line 281
    return-object v1
.end method

.method public static f(LY/q;IILjava/lang/String;LV/j;Z)LP0/e;
    .locals 60

    move-object/from16 v9, p0

    move-object/from16 v10, p3

    move-object/from16 v11, p4

    .line 1
    const-string v6, "audio/mhm1"

    const-string v16, "audio/ac4"

    const-string v17, "audio/eac3"

    const-wide/16 v18, 0x0

    const/4 v1, 0x0

    const/16 v12, 0xc

    invoke-virtual {v9, v12}, LY/q;->G(I)V

    .line 2
    invoke-virtual/range {p0 .. p0}, LY/q;->h()I

    move-result v12

    .line 3
    new-instance v13, LP0/e;

    .line 4
    invoke-direct {v13}, Ljava/lang/Object;-><init>()V

    .line 5
    new-array v8, v12, [LP0/u;

    iput-object v8, v13, LP0/e;->c:Ljava/lang/Object;

    .line 6
    iput v1, v13, LP0/e;->b:I

    const/4 v8, 0x0

    :goto_0
    if-ge v8, v12, :cond_9e

    .line 7
    iget v14, v9, LY/q;->b:I

    .line 8
    invoke-virtual/range {p0 .. p0}, LY/q;->h()I

    move-result v15

    if-lez v15, :cond_0

    const/4 v7, 0x1

    goto :goto_1

    :cond_0
    const/4 v7, 0x0

    .line 9
    :goto_1
    const-string v2, "childAtomSize must be positive"

    invoke-static {v2, v7}, Lv0/b;->c(Ljava/lang/String;Z)V

    .line 10
    invoke-virtual/range {p0 .. p0}, LY/q;->h()I

    move-result v7

    const v5, 0x61766331

    if-eq v7, v5, :cond_1

    const v5, 0x61766333

    if-eq v7, v5, :cond_1

    const v5, 0x656e6376

    if-eq v7, v5, :cond_1

    const v5, 0x6d317620

    if-eq v7, v5, :cond_1

    const v5, 0x6d703476

    if-eq v7, v5, :cond_1

    const v5, 0x68766331

    if-eq v7, v5, :cond_1

    const v5, 0x68657631

    if-eq v7, v5, :cond_1

    const v5, 0x73323633

    if-eq v7, v5, :cond_1

    const v5, 0x48323633

    if-eq v7, v5, :cond_1

    const v5, 0x68323633

    if-eq v7, v5, :cond_1

    const v5, 0x76703038

    if-eq v7, v5, :cond_1

    const v5, 0x76703039

    if-eq v7, v5, :cond_1

    const v5, 0x61763031

    if-eq v7, v5, :cond_1

    const v5, 0x64766176

    if-eq v7, v5, :cond_1

    const v5, 0x64766131

    if-eq v7, v5, :cond_1

    const v5, 0x64766865

    if-eq v7, v5, :cond_1

    const v5, 0x64766831

    if-ne v7, v5, :cond_2

    :cond_1
    move-object/from16 v40, v6

    move/from16 v34, v8

    move-object v11, v10

    move/from16 v35, v12

    move-object v12, v13

    move/from16 v39, v14

    move/from16 v38, v15

    const/16 v22, 0x2

    const/16 v25, 0x7

    move-object v13, v9

    const/16 v9, 0x10

    goto/16 :goto_5d

    :cond_2
    const v5, 0x6d703461

    const v4, 0x65632d33

    const v3, 0x61632d33

    const v1, 0x656e6361

    const v0, 0x616c6163

    if-eq v7, v5, :cond_3

    if-eq v7, v1, :cond_3

    if-eq v7, v3, :cond_3

    if-eq v7, v4, :cond_3

    const v5, 0x61632d34

    if-eq v7, v5, :cond_3

    const v5, 0x6d6c7061

    if-eq v7, v5, :cond_3

    const v5, 0x64747363

    if-eq v7, v5, :cond_3

    const v5, 0x64747365

    if-eq v7, v5, :cond_3

    const v5, 0x64747368

    if-eq v7, v5, :cond_3

    const v5, 0x6474736c

    if-eq v7, v5, :cond_3

    const v5, 0x64747378

    if-eq v7, v5, :cond_3

    const v5, 0x73616d72

    if-eq v7, v5, :cond_3

    const v5, 0x73617762

    if-eq v7, v5, :cond_3

    const v5, 0x6c70636d

    if-eq v7, v5, :cond_3

    const v5, 0x736f7774

    if-eq v7, v5, :cond_3

    const v5, 0x74776f73

    if-eq v7, v5, :cond_3

    const v5, 0x2e6d7032

    if-eq v7, v5, :cond_3

    const v5, 0x2e6d7033

    if-eq v7, v5, :cond_3

    const v5, 0x6d686131

    if-eq v7, v5, :cond_3

    const v5, 0x6d686d31

    if-eq v7, v5, :cond_3

    if-eq v7, v0, :cond_3

    const v5, 0x616c6177

    if-eq v7, v5, :cond_3

    const v5, 0x756c6177

    if-eq v7, v5, :cond_3

    const v5, 0x4f707573

    if-eq v7, v5, :cond_3

    const v5, 0x664c6143

    if-eq v7, v5, :cond_3

    const v5, 0x69616d66

    if-ne v7, v5, :cond_4

    :cond_3
    const/16 v5, 0x10

    goto/16 :goto_7

    :cond_4
    const v0, 0x63363038

    const v1, 0x73747070

    const v2, 0x77767474

    const v3, 0x74783367

    const v4, 0x54544d4c

    if-eq v7, v4, :cond_5

    if-eq v7, v3, :cond_5

    if-eq v7, v2, :cond_5

    if-eq v7, v1, :cond_5

    if-ne v7, v0, :cond_6

    :cond_5
    const/16 v33, 0x10

    goto/16 :goto_3

    :cond_6
    const v5, 0x6d657474

    if-ne v7, v5, :cond_8

    const/16 v0, 0x10

    add-int/lit8 v1, v14, 0x10

    .line 11
    invoke-virtual {v9, v1}, LY/q;->G(I)V

    if-ne v7, v5, :cond_7

    .line 12
    invoke-virtual/range {p0 .. p0}, LY/q;->p()Ljava/lang/String;

    .line 13
    invoke-virtual/range {p0 .. p0}, LY/q;->p()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 14
    new-instance v1, LV/n;

    invoke-direct {v1}, LV/n;-><init>()V

    .line 15
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, LV/n;->a:Ljava/lang/String;

    .line 16
    invoke-static {v0}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, LV/n;->m:Ljava/lang/String;

    .line 17
    new-instance v0, LV/o;

    invoke-direct {v0, v1}, LV/o;-><init>(LV/n;)V

    .line 18
    iput-object v0, v13, LP0/e;->d:Ljava/lang/Object;

    :cond_7
    :goto_2
    move-object/from16 v31, v6

    move/from16 v25, v8

    move-object v11, v10

    move/from16 v35, v12

    move-object v12, v13

    move/from16 v39, v14

    move/from16 v38, v15

    const/4 v10, 0x0

    const/4 v14, 0x2

    const/4 v15, 0x1

    const/16 v20, 0x8

    const/16 v21, 0xff

    const/16 v22, 0xa

    const/16 v24, 0x9

    const v26, 0x6d657474

    const/16 v28, 0x5

    const/16 v30, 0x0

    const/16 v32, 0x7

    move-object v13, v9

    const/16 v9, 0x10

    goto/16 :goto_5e

    :cond_8
    const v0, 0x63616d6d

    if-ne v7, v0, :cond_7

    .line 19
    new-instance v0, LV/n;

    invoke-direct {v0}, LV/n;-><init>()V

    .line 20
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, LV/n;->a:Ljava/lang/String;

    .line 21
    const-string v1, "application/x-camera-motion"

    invoke-static {v1}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, LV/n;->m:Ljava/lang/String;

    .line 22
    new-instance v1, LV/o;

    invoke-direct {v1, v0}, LV/o;-><init>(LV/n;)V

    .line 23
    iput-object v1, v13, LP0/e;->d:Ljava/lang/Object;

    goto :goto_2

    :goto_3
    add-int/lit8 v5, v14, 0x10

    .line 24
    invoke-virtual {v9, v5}, LY/q;->G(I)V

    .line 25
    const-string v5, "application/ttml+xml"

    const-wide v34, 0x7fffffffffffffffL

    if-ne v7, v4, :cond_9

    :goto_4
    move-wide/from16 v1, v34

    :goto_5
    const/4 v0, 0x0

    goto :goto_6

    :cond_9
    if-ne v7, v3, :cond_a

    add-int/lit8 v0, v15, -0x10

    .line 26
    new-array v1, v0, [B

    const/4 v2, 0x0

    .line 27
    invoke-virtual {v9, v1, v2, v0}, LY/q;->f([BII)V

    .line 28
    invoke-static {v1}, LG1/G;->o(Ljava/lang/Object;)LG1/Y;

    move-result-object v0

    .line 29
    const-string v5, "application/x-quicktime-tx3g"

    move-wide/from16 v1, v34

    goto :goto_6

    :cond_a
    if-ne v7, v2, :cond_b

    .line 30
    const-string v5, "application/x-mp4-vtt"

    goto :goto_4

    :cond_b
    if-ne v7, v1, :cond_c

    move-wide/from16 v1, v18

    goto :goto_5

    :cond_c
    if-ne v7, v0, :cond_d

    const/4 v0, 0x1

    .line 31
    iput v0, v13, LP0/e;->b:I

    const-string v5, "application/x-mp4-cea-608"

    goto :goto_4

    .line 32
    :goto_6
    new-instance v3, LV/n;

    invoke-direct {v3}, LV/n;-><init>()V

    .line 33
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, LV/n;->a:Ljava/lang/String;

    .line 34
    invoke-static {v5}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, LV/n;->m:Ljava/lang/String;

    .line 35
    iput-object v10, v3, LV/n;->d:Ljava/lang/String;

    .line 36
    iput-wide v1, v3, LV/n;->r:J

    .line 37
    iput-object v0, v3, LV/n;->p:Ljava/util/List;

    .line 38
    new-instance v0, LV/o;

    invoke-direct {v0, v3}, LV/o;-><init>(LV/n;)V

    .line 39
    iput-object v0, v13, LP0/e;->d:Ljava/lang/Object;

    goto/16 :goto_2

    .line 40
    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    :goto_7
    add-int/lit8 v0, v14, 0x10

    .line 41
    invoke-virtual {v9, v0}, LY/q;->G(I)V

    const/4 v0, 0x6

    if-eqz p5, :cond_e

    .line 42
    invoke-virtual/range {p0 .. p0}, LY/q;->A()I

    move-result v5

    .line 43
    invoke-virtual {v9, v0}, LY/q;->H(I)V

    goto :goto_8

    :cond_e
    const/16 v5, 0x8

    .line 44
    invoke-virtual {v9, v5}, LY/q;->H(I)V

    const/4 v5, 0x0

    :goto_8
    const/16 v53, 0x15

    const/16 v4, 0x18

    const/high16 v54, 0x10000000

    const/4 v3, 0x4

    if-eqz v5, :cond_1b

    const/4 v1, 0x1

    if-ne v5, v1, :cond_f

    goto/16 :goto_d

    :cond_f
    const/4 v1, 0x2

    if-ne v5, v1, :cond_1a

    const/16 v1, 0x10

    .line 45
    invoke-virtual {v9, v1}, LY/q;->H(I)V

    .line 46
    invoke-virtual/range {p0 .. p0}, LY/q;->o()J

    move-result-wide v56

    invoke-static/range {v56 .. v57}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v56

    .line 47
    invoke-static/range {v56 .. v57}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v1, v0

    .line 48
    invoke-virtual/range {p0 .. p0}, LY/q;->y()I

    move-result v0

    .line 49
    invoke-virtual {v9, v3}, LY/q;->H(I)V

    .line 50
    invoke-virtual/range {p0 .. p0}, LY/q;->y()I

    move-result v5

    .line 51
    invoke-virtual/range {p0 .. p0}, LY/q;->y()I

    move-result v56

    const/16 v31, 0x1

    and-int/lit8 v57, v56, 0x1

    const/16 v29, 0x2

    if-eqz v57, :cond_10

    const/16 v57, 0x1

    goto :goto_9

    :cond_10
    const/16 v57, 0x0

    :goto_9
    and-int/lit8 v56, v56, 0x2

    if-eqz v56, :cond_11

    const/16 v56, 0x1

    goto :goto_a

    :cond_11
    const/16 v56, 0x0

    :goto_a
    if-nez v57, :cond_18

    const/16 v3, 0x8

    if-ne v5, v3, :cond_12

    const/4 v3, 0x3

    :goto_b
    const/16 v5, 0x8

    goto :goto_c

    :cond_12
    const/16 v3, 0x10

    if-ne v5, v3, :cond_14

    if-eqz v56, :cond_13

    const/high16 v3, 0x10000000

    goto :goto_b

    :cond_13
    const/4 v3, 0x2

    goto :goto_b

    :cond_14
    if-ne v5, v4, :cond_16

    if-eqz v56, :cond_15

    const/high16 v3, 0x50000000

    goto :goto_b

    :cond_15
    const/16 v3, 0x15

    goto :goto_b

    :cond_16
    const/16 v3, 0x20

    if-ne v5, v3, :cond_19

    if-eqz v56, :cond_17

    const/high16 v3, 0x60000000

    goto :goto_b

    :cond_17
    const/16 v3, 0x16

    goto :goto_b

    :cond_18
    const/16 v3, 0x20

    if-ne v5, v3, :cond_19

    const/4 v3, 0x4

    goto :goto_b

    :cond_19
    const/4 v3, -0x1

    goto :goto_b

    .line 52
    :goto_c
    invoke-virtual {v9, v5}, LY/q;->H(I)V

    move v4, v1

    const v5, 0x69616d66

    move v1, v0

    move v0, v3

    const/4 v3, 0x0

    goto :goto_e

    :cond_1a
    move-object/from16 v40, v6

    move/from16 v34, v8

    move-object v11, v10

    move/from16 v35, v12

    move-object v12, v13

    move/from16 v39, v14

    move/from16 v38, v15

    const/4 v1, 0x0

    const/16 v22, 0x2

    const/16 v25, 0x7

    move-object v13, v9

    goto/16 :goto_5c

    .line 53
    :cond_1b
    :goto_d
    invoke-virtual/range {p0 .. p0}, LY/q;->A()I

    move-result v0

    const/4 v1, 0x6

    .line 54
    invoke-virtual {v9, v1}, LY/q;->H(I)V

    .line 55
    invoke-virtual/range {p0 .. p0}, LY/q;->v()I

    move-result v1

    .line 56
    iget v3, v9, LY/q;->b:I

    const/16 v56, 0x4

    add-int/lit8 v3, v3, -0x4

    .line 57
    invoke-virtual {v9, v3}, LY/q;->G(I)V

    .line 58
    invoke-virtual/range {p0 .. p0}, LY/q;->h()I

    move-result v3

    const/4 v4, 0x1

    if-ne v5, v4, :cond_1c

    const/16 v4, 0x10

    .line 59
    invoke-virtual {v9, v4}, LY/q;->H(I)V

    :cond_1c
    move v4, v1

    const v5, 0x69616d66

    move v1, v0

    const/4 v0, -0x1

    :goto_e
    if-ne v7, v5, :cond_1d

    const/4 v1, -0x1

    const/4 v4, -0x1

    .line 60
    :cond_1d
    iget v5, v9, LY/q;->b:I

    move/from16 v57, v1

    const v1, 0x656e6361

    if-ne v7, v1, :cond_20

    .line 61
    invoke-static {v9, v14, v15}, LP0/h;->e(LY/q;II)Landroid/util/Pair;

    move-result-object v1

    if-eqz v1, :cond_1f

    .line 62
    iget-object v7, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    if-nez v11, :cond_1e

    move/from16 v55, v4

    const/4 v4, 0x0

    goto :goto_f

    :cond_1e
    move/from16 v55, v4

    .line 63
    iget-object v4, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, LP0/u;

    iget-object v4, v4, LP0/u;->b:Ljava/lang/String;

    invoke-virtual {v11, v4}, LV/j;->d(Ljava/lang/String;)LV/j;

    move-result-object v4

    .line 64
    :goto_f
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, LP0/u;

    move-object/from16 v58, v4

    iget-object v4, v13, LP0/e;->c:Ljava/lang/Object;

    check-cast v4, [LP0/u;

    aput-object v1, v4, v8

    move-object/from16 v4, v58

    goto :goto_10

    :cond_1f
    move/from16 v55, v4

    move-object v4, v11

    .line 65
    :goto_10
    invoke-virtual {v9, v5}, LY/q;->G(I)V

    goto :goto_11

    :cond_20
    move/from16 v55, v4

    move-object v4, v11

    .line 66
    :goto_11
    const-string v1, "audio/ac3"

    move/from16 v58, v5

    const v5, 0x61632d33

    if-ne v7, v5, :cond_21

    move-object v5, v1

    goto/16 :goto_15

    :cond_21
    const v5, 0x65632d33

    if-ne v7, v5, :cond_22

    move-object/from16 v5, v17

    goto/16 :goto_15

    :cond_22
    const v5, 0x61632d34

    if-ne v7, v5, :cond_23

    move-object/from16 v5, v16

    goto/16 :goto_15

    :cond_23
    const v5, 0x64747363

    if-ne v7, v5, :cond_24

    .line 67
    const-string v5, "audio/vnd.dts"

    goto/16 :goto_15

    :cond_24
    const v5, 0x64747368

    if-eq v7, v5, :cond_39

    const v5, 0x6474736c

    if-ne v7, v5, :cond_25

    goto/16 :goto_14

    :cond_25
    const v5, 0x64747365

    if-ne v7, v5, :cond_26

    .line 68
    const-string v5, "audio/vnd.dts.hd;profile=lbr"

    goto/16 :goto_15

    :cond_26
    const v5, 0x64747378

    if-ne v7, v5, :cond_27

    .line 69
    const-string v5, "audio/vnd.dts.uhd;profile=p2"

    goto/16 :goto_15

    :cond_27
    const v5, 0x73616d72

    if-ne v7, v5, :cond_28

    .line 70
    const-string v5, "audio/3gpp"

    goto/16 :goto_15

    :cond_28
    const v5, 0x73617762

    if-ne v7, v5, :cond_29

    .line 71
    const-string v5, "audio/amr-wb"

    goto/16 :goto_15

    .line 72
    :cond_29
    const-string v5, "audio/raw"

    move-object/from16 v46, v5

    const v5, 0x736f7774

    if-ne v7, v5, :cond_2a

    :goto_12
    move-object/from16 v5, v46

    const/4 v0, 0x2

    goto/16 :goto_15

    :cond_2a
    const v5, 0x74776f73

    if-ne v7, v5, :cond_2b

    move-object/from16 v5, v46

    const/high16 v0, 0x10000000

    goto/16 :goto_15

    :cond_2b
    const v5, 0x6c70636d

    if-ne v7, v5, :cond_2d

    const/4 v5, -0x1

    if-ne v0, v5, :cond_2c

    goto :goto_12

    :cond_2c
    move-object/from16 v5, v46

    goto/16 :goto_15

    :cond_2d
    const v5, 0x2e6d7032

    if-eq v7, v5, :cond_38

    const v5, 0x2e6d7033

    if-ne v7, v5, :cond_2e

    goto :goto_13

    :cond_2e
    const v5, 0x6d686131

    if-ne v7, v5, :cond_2f

    .line 73
    const-string v5, "audio/mha1"

    goto :goto_15

    :cond_2f
    const v5, 0x6d686d31

    if-ne v7, v5, :cond_30

    move-object v5, v6

    goto :goto_15

    :cond_30
    const v5, 0x616c6163

    if-ne v7, v5, :cond_31

    .line 74
    const-string v5, "audio/alac"

    goto :goto_15

    :cond_31
    const v5, 0x616c6177

    if-ne v7, v5, :cond_32

    .line 75
    const-string v5, "audio/g711-alaw"

    goto :goto_15

    :cond_32
    const v5, 0x756c6177

    if-ne v7, v5, :cond_33

    .line 76
    const-string v5, "audio/g711-mlaw"

    goto :goto_15

    :cond_33
    const v5, 0x4f707573

    if-ne v7, v5, :cond_34

    .line 77
    const-string v5, "audio/opus"

    goto :goto_15

    :cond_34
    const v5, 0x664c6143

    if-ne v7, v5, :cond_35

    .line 78
    const-string v5, "audio/flac"

    goto :goto_15

    :cond_35
    const v5, 0x6d6c7061

    if-ne v7, v5, :cond_36

    .line 79
    const-string v5, "audio/true-hd"

    goto :goto_15

    :cond_36
    const v5, 0x69616d66

    if-ne v7, v5, :cond_37

    .line 80
    const-string v5, "audio/iamf"

    goto :goto_15

    :cond_37
    const/4 v5, 0x0

    goto :goto_15

    .line 81
    :cond_38
    :goto_13
    const-string v5, "audio/mpeg"

    goto :goto_15

    .line 82
    :cond_39
    :goto_14
    const-string v5, "audio/vnd.dts.hd"

    :goto_15
    move/from16 v36, v0

    move-object v11, v5

    move/from16 v34, v8

    move/from16 v35, v12

    move/from16 v7, v55

    move/from16 v5, v57

    move/from16 v8, v58

    const/4 v0, 0x0

    const/16 v37, 0x0

    const/16 v59, 0x0

    :goto_16
    sub-int v12, v8, v14

    if-ge v12, v15, :cond_9b

    .line 83
    invoke-virtual {v9, v8}, LY/q;->G(I)V

    .line 84
    invoke-virtual/range {p0 .. p0}, LY/q;->h()I

    move-result v12

    move/from16 v38, v15

    if-lez v12, :cond_3a

    const/4 v15, 0x1

    goto :goto_17

    :cond_3a
    const/4 v15, 0x0

    .line 85
    :goto_17
    invoke-static {v2, v15}, Lv0/b;->c(Ljava/lang/String;Z)V

    .line 86
    invoke-virtual/range {p0 .. p0}, LY/q;->h()I

    move-result v15

    move/from16 v39, v14

    const v14, 0x6d686143

    if-ne v15, v14, :cond_3d

    const/16 v14, 0x8

    add-int/lit8 v15, v8, 0x8

    .line 87
    invoke-virtual {v9, v15}, LY/q;->G(I)V

    const/4 v14, 0x1

    .line 88
    invoke-virtual {v9, v14}, LY/q;->H(I)V

    .line 89
    invoke-virtual/range {p0 .. p0}, LY/q;->u()I

    move-result v15

    .line 90
    invoke-virtual {v9, v14}, LY/q;->H(I)V

    .line 91
    invoke-static {v11, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v31

    if-eqz v31, :cond_3b

    .line 92
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    move-object/from16 v40, v6

    new-array v6, v14, [Ljava/lang/Object;

    const/4 v14, 0x0

    aput-object v15, v6, v14

    const-string v15, "mhm1.%02X"

    invoke-static {v15, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    move-object/from16 v41, v2

    move-object v2, v6

    goto :goto_18

    :cond_3b
    move-object/from16 v40, v6

    const/4 v14, 0x0

    .line 93
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    move-object/from16 v41, v2

    const/4 v15, 0x1

    new-array v2, v15, [Ljava/lang/Object;

    aput-object v6, v2, v14

    const-string v6, "mha1.%02X"

    invoke-static {v6, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 94
    :goto_18
    invoke-virtual/range {p0 .. p0}, LY/q;->A()I

    move-result v6

    .line 95
    new-array v15, v6, [B

    .line 96
    invoke-virtual {v9, v15, v14, v6}, LY/q;->f([BII)V

    if-nez v0, :cond_3c

    .line 97
    invoke-static {v15}, LG1/G;->o(Ljava/lang/Object;)LG1/Y;

    move-result-object v0

    goto :goto_19

    .line 98
    :cond_3c
    invoke-interface {v0, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-static {v15, v0}, LG1/G;->p(Ljava/lang/Object;Ljava/lang/Object;)LG1/Y;

    move-result-object v0

    :goto_19
    move-object/from16 v43, v1

    move-object/from16 v37, v2

    :goto_1a
    move/from16 v51, v3

    move/from16 v44, v7

    move v15, v8

    move-object/from16 v46, v11

    move v7, v12

    move-object v12, v13

    const/4 v1, 0x0

    const/16 v22, 0x2

    const/16 v25, 0x7

    move-object v13, v9

    move-object v11, v10

    move-object/from16 v9, v41

    goto/16 :goto_5b

    :cond_3d
    move-object/from16 v41, v2

    move-object/from16 v40, v6

    const v2, 0x6d686150

    if-ne v15, v2, :cond_40

    const/16 v2, 0x8

    add-int/lit8 v6, v8, 0x8

    .line 99
    invoke-virtual {v9, v6}, LY/q;->G(I)V

    .line 100
    invoke-virtual/range {p0 .. p0}, LY/q;->u()I

    move-result v2

    if-lez v2, :cond_3f

    .line 101
    new-array v6, v2, [B

    const/4 v14, 0x0

    .line 102
    invoke-virtual {v9, v6, v14, v2}, LY/q;->f([BII)V

    if-nez v0, :cond_3e

    .line 103
    invoke-static {v6}, LG1/G;->o(Ljava/lang/Object;)LG1/Y;

    move-result-object v0

    goto :goto_1b

    .line 104
    :cond_3e
    invoke-interface {v0, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-static {v0, v6}, LG1/G;->p(Ljava/lang/Object;Ljava/lang/Object;)LG1/Y;

    move-result-object v0

    :cond_3f
    :goto_1b
    move-object/from16 v43, v1

    goto :goto_1a

    :cond_40
    const v2, 0x65736473

    if-eq v15, v2, :cond_41

    if-eqz p5, :cond_42

    const v6, 0x77617665

    if-ne v15, v6, :cond_42

    :cond_41
    move-object/from16 v42, v0

    move-object/from16 v43, v1

    move v1, v3

    move v6, v7

    move/from16 v49, v8

    move-object/from16 v46, v11

    move/from16 v50, v12

    move-object v12, v13

    const/16 v3, 0x9

    const/4 v7, 0x3

    const/4 v8, 0x5

    const/16 v14, 0xc

    const/16 v22, 0x2

    const/16 v25, 0x7

    move-object v13, v9

    move-object v11, v10

    const/16 v9, 0x42

    const/16 v10, 0xd

    goto/16 :goto_4f

    :cond_42
    const v2, 0x64616333

    if-ne v15, v2, :cond_44

    const/16 v2, 0x8

    add-int/lit8 v6, v8, 0x8

    .line 105
    invoke-virtual {v9, v6}, LY/q;->G(I)V

    .line 106
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    .line 107
    new-instance v14, LT0/f;

    invoke-direct {v14}, LT0/f;-><init>()V

    .line 108
    invoke-virtual {v14, v9}, LT0/f;->p(LY/q;)V

    const/4 v15, 0x2

    .line 109
    invoke-virtual {v14, v15}, LT0/f;->i(I)I

    move-result v30

    .line 110
    sget-object v15, Lv0/b;->d:[I

    aget v15, v15, v30

    .line 111
    invoke-virtual {v14, v2}, LT0/f;->u(I)V

    .line 112
    sget-object v2, Lv0/b;->f:[I

    move-object/from16 v42, v0

    const/4 v0, 0x3

    invoke-virtual {v14, v0}, LT0/f;->i(I)I

    move-result v43

    aget v0, v2, v43

    const/4 v2, 0x1

    .line 113
    invoke-virtual {v14, v2}, LT0/f;->i(I)I

    move-result v31

    if-eqz v31, :cond_43

    add-int/2addr v0, v2

    :cond_43
    const/4 v2, 0x5

    .line 114
    invoke-virtual {v14, v2}, LT0/f;->i(I)I

    move-result v43

    .line 115
    sget-object v2, Lv0/b;->g:[I

    aget v2, v2, v43

    mul-int/lit16 v2, v2, 0x3e8

    .line 116
    invoke-virtual {v14}, LT0/f;->c()V

    .line 117
    invoke-virtual {v14}, LT0/f;->f()I

    move-result v14

    invoke-virtual {v9, v14}, LY/q;->G(I)V

    .line 118
    new-instance v14, LV/n;

    invoke-direct {v14}, LV/n;-><init>()V

    .line 119
    iput-object v6, v14, LV/n;->a:Ljava/lang/String;

    .line 120
    invoke-static {v1}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v14, LV/n;->m:Ljava/lang/String;

    .line 121
    iput v0, v14, LV/n;->B:I

    .line 122
    iput v15, v14, LV/n;->C:I

    .line 123
    iput-object v4, v14, LV/n;->q:LV/j;

    .line 124
    iput-object v10, v14, LV/n;->d:Ljava/lang/String;

    .line 125
    iput v2, v14, LV/n;->h:I

    .line 126
    iput v2, v14, LV/n;->i:I

    .line 127
    new-instance v0, LV/o;

    invoke-direct {v0, v14}, LV/o;-><init>(LV/n;)V

    .line 128
    iput-object v0, v13, LP0/e;->d:Ljava/lang/Object;

    move-object/from16 v43, v1

    move v1, v3

    move v6, v7

    move/from16 v49, v8

    move-object/from16 v46, v11

    move/from16 v50, v12

    move-object v12, v13

    :goto_1c
    const/16 v3, 0x9

    const/4 v7, 0x3

    const/4 v8, 0x5

    const/16 v14, 0xc

    const/16 v22, 0x2

    const/16 v25, 0x7

    move-object v13, v9

    move-object v11, v10

    const/16 v9, 0x42

    const/16 v10, 0xd

    goto/16 :goto_4e

    :cond_44
    move-object/from16 v42, v0

    const v0, 0x64656333

    if-ne v15, v0, :cond_49

    const/16 v0, 0x8

    add-int/lit8 v2, v8, 0x8

    .line 129
    invoke-virtual {v9, v2}, LY/q;->G(I)V

    .line 130
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 131
    new-instance v2, LT0/f;

    invoke-direct {v2}, LT0/f;-><init>()V

    .line 132
    invoke-virtual {v2, v9}, LT0/f;->p(LY/q;)V

    const/16 v6, 0xd

    .line 133
    invoke-virtual {v2, v6}, LT0/f;->i(I)I

    move-result v14

    mul-int/lit16 v14, v14, 0x3e8

    const/4 v6, 0x3

    .line 134
    invoke-virtual {v2, v6}, LT0/f;->u(I)V

    const/4 v15, 0x2

    .line 135
    invoke-virtual {v2, v15}, LT0/f;->i(I)I

    move-result v43

    .line 136
    sget-object v15, Lv0/b;->d:[I

    aget v15, v15, v43

    const/16 v6, 0xa

    .line 137
    invoke-virtual {v2, v6}, LT0/f;->u(I)V

    .line 138
    sget-object v6, Lv0/b;->f:[I

    move-object/from16 v43, v1

    const/4 v1, 0x3

    invoke-virtual {v2, v1}, LT0/f;->i(I)I

    move-result v44

    aget v6, v6, v44

    const/4 v1, 0x1

    .line 139
    invoke-virtual {v2, v1}, LT0/f;->i(I)I

    move-result v31

    if-eqz v31, :cond_45

    add-int/2addr v6, v1

    :cond_45
    const/4 v1, 0x3

    .line 140
    invoke-virtual {v2, v1}, LT0/f;->u(I)V

    const/4 v1, 0x4

    .line 141
    invoke-virtual {v2, v1}, LT0/f;->i(I)I

    move-result v44

    const/4 v1, 0x1

    .line 142
    invoke-virtual {v2, v1}, LT0/f;->u(I)V

    if-lez v44, :cond_47

    move/from16 v44, v7

    const/4 v7, 0x6

    .line 143
    invoke-virtual {v2, v7}, LT0/f;->u(I)V

    .line 144
    invoke-virtual {v2, v1}, LT0/f;->i(I)I

    move-result v7

    if-eqz v7, :cond_46

    const/4 v7, 0x2

    add-int/2addr v6, v7

    .line 145
    :cond_46
    invoke-virtual {v2, v1}, LT0/f;->u(I)V

    goto :goto_1d

    :cond_47
    move/from16 v44, v7

    .line 146
    :goto_1d
    invoke-virtual {v2}, LT0/f;->b()I

    move-result v7

    const/4 v1, 0x7

    if-le v7, v1, :cond_48

    .line 147
    invoke-virtual {v2, v1}, LT0/f;->u(I)V

    const/4 v1, 0x1

    .line 148
    invoke-virtual {v2, v1}, LT0/f;->i(I)I

    move-result v7

    if-eqz v7, :cond_48

    .line 149
    const-string v1, "audio/eac3-joc"

    goto :goto_1e

    :cond_48
    move-object/from16 v1, v17

    .line 150
    :goto_1e
    invoke-virtual {v2}, LT0/f;->c()V

    .line 151
    invoke-virtual {v2}, LT0/f;->f()I

    move-result v2

    invoke-virtual {v9, v2}, LY/q;->G(I)V

    .line 152
    new-instance v2, LV/n;

    invoke-direct {v2}, LV/n;-><init>()V

    .line 153
    iput-object v0, v2, LV/n;->a:Ljava/lang/String;

    .line 154
    invoke-static {v1}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, LV/n;->m:Ljava/lang/String;

    .line 155
    iput v6, v2, LV/n;->B:I

    .line 156
    iput v15, v2, LV/n;->C:I

    .line 157
    iput-object v4, v2, LV/n;->q:LV/j;

    .line 158
    iput-object v10, v2, LV/n;->d:Ljava/lang/String;

    .line 159
    iput v14, v2, LV/n;->i:I

    .line 160
    new-instance v0, LV/o;

    invoke-direct {v0, v2}, LV/o;-><init>(LV/n;)V

    .line 161
    iput-object v0, v13, LP0/e;->d:Ljava/lang/Object;

    move v1, v3

    move/from16 v49, v8

    move-object/from16 v46, v11

    move/from16 v50, v12

    move-object v12, v13

    move/from16 v6, v44

    goto/16 :goto_1c

    :cond_49
    move-object/from16 v43, v1

    move/from16 v44, v7

    const v0, 0x64616334

    if-ne v15, v0, :cond_82

    const/16 v0, 0x8

    add-int/lit8 v1, v8, 0x8

    .line 162
    invoke-virtual {v9, v1}, LY/q;->G(I)V

    .line 163
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 164
    new-instance v1, LT0/f;

    invoke-direct {v1}, LT0/f;-><init>()V

    .line 165
    invoke-virtual {v1, v9}, LT0/f;->p(LY/q;)V

    .line 166
    invoke-virtual {v1}, LT0/f;->b()I

    move-result v2

    const/4 v6, 0x3

    .line 167
    invoke-virtual {v1, v6}, LT0/f;->i(I)I

    move-result v7

    const/4 v6, 0x1

    if-gt v7, v6, :cond_81

    const/4 v14, 0x7

    .line 168
    invoke-virtual {v1, v14}, LT0/f;->i(I)I

    move-result v15

    .line 169
    invoke-virtual {v1}, LT0/f;->h()Z

    move-result v14

    if-eqz v14, :cond_4a

    const v14, 0xbb80

    :goto_1f
    const/4 v6, 0x4

    goto :goto_20

    :cond_4a
    const v14, 0xac44

    goto :goto_1f

    .line 170
    :goto_20
    invoke-virtual {v1, v6}, LT0/f;->u(I)V

    move/from16 v45, v5

    const/16 v6, 0x9

    .line 171
    invoke-virtual {v1, v6}, LT0/f;->i(I)I

    move-result v5

    const/4 v6, 0x1

    if-le v15, v6, :cond_4d

    if-eqz v7, :cond_4c

    .line 172
    invoke-virtual {v1}, LT0/f;->h()Z

    move-result v6

    if-eqz v6, :cond_4b

    const/16 v6, 0x10

    .line 173
    invoke-virtual {v1, v6}, LT0/f;->u(I)V

    .line 174
    invoke-virtual {v1}, LT0/f;->h()Z

    move-result v6

    if-eqz v6, :cond_4b

    const/16 v6, 0x80

    .line 175
    invoke-virtual {v1, v6}, LT0/f;->u(I)V

    :cond_4b
    const/4 v6, 0x1

    goto :goto_21

    .line 176
    :cond_4c
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid AC-4 DSI version: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LV/G;->c(Ljava/lang/String;)LV/G;

    move-result-object v0

    throw v0

    :cond_4d
    :goto_21
    if-ne v7, v6, :cond_4f

    .line 177
    invoke-virtual {v1}, LT0/f;->b()I

    move-result v6

    const/16 v15, 0x42

    if-lt v6, v15, :cond_4e

    .line 178
    invoke-virtual {v1, v15}, LT0/f;->u(I)V

    .line 179
    invoke-virtual {v1}, LT0/f;->c()V

    goto :goto_22

    .line 180
    :cond_4e
    const-string v0, "Invalid AC-4 DSI bitrate."

    invoke-static {v0}, LV/G;->c(Ljava/lang/String;)LV/G;

    move-result-object v0

    throw v0

    .line 181
    :cond_4f
    :goto_22
    new-instance v6, Lf0/j;

    .line 182
    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    const/4 v15, 0x1

    .line 183
    iput-boolean v15, v6, Lf0/j;->a:Z

    const/4 v15, -0x1

    .line 184
    iput v15, v6, Lf0/j;->b:I

    .line 185
    iput v15, v6, Lf0/j;->c:I

    const/4 v15, 0x1

    .line 186
    iput-boolean v15, v6, Lf0/j;->d:Z

    const/4 v15, 0x2

    .line 187
    iput v15, v6, Lf0/j;->e:I

    const/4 v15, 0x0

    .line 188
    iput v15, v6, Lf0/j;->f:I

    move-object/from16 v46, v11

    const/4 v15, 0x0

    :goto_23
    if-ge v15, v5, :cond_75

    if-nez v7, :cond_50

    .line 189
    invoke-virtual {v1}, LT0/f;->h()Z

    move-result v5

    const/4 v11, 0x5

    .line 190
    invoke-virtual {v1, v11}, LT0/f;->i(I)I

    move-result v48

    .line 191
    invoke-virtual {v1, v11}, LT0/f;->i(I)I

    move-result v49

    move/from16 v51, v3

    move/from16 v50, v12

    move/from16 v12, v49

    const/4 v9, 0x0

    const/4 v11, 0x0

    move/from16 v49, v8

    move/from16 v8, v48

    const/16 v48, 0x0

    goto :goto_27

    :cond_50
    move/from16 v30, v5

    const/16 v11, 0x8

    .line 192
    invoke-virtual {v1, v11}, LT0/f;->i(I)I

    move-result v5

    .line 193
    invoke-virtual {v1, v11}, LT0/f;->i(I)I

    move-result v9

    const/16 v11, 0xff

    if-ne v9, v11, :cond_51

    const/16 v11, 0x10

    .line 194
    invoke-virtual {v1, v11}, LT0/f;->i(I)I

    move-result v49

    add-int v49, v49, v9

    :goto_24
    const/4 v9, 0x2

    goto :goto_25

    :cond_51
    move/from16 v49, v9

    goto :goto_24

    :goto_25
    if-le v5, v9, :cond_52

    const/16 v9, 0x8

    mul-int/lit8 v5, v49, 0x8

    .line 195
    invoke-virtual {v1, v5}, LT0/f;->u(I)V

    const/4 v5, 0x1

    add-int/2addr v15, v5

    move-object/from16 v9, p0

    move/from16 v5, v30

    goto :goto_23

    :cond_52
    const/16 v9, 0x8

    .line 196
    invoke-virtual {v1}, LT0/f;->b()I

    move-result v11

    sub-int v11, v2, v11

    div-int/2addr v11, v9

    move/from16 v48, v5

    const/4 v9, 0x5

    .line 197
    invoke-virtual {v1, v9}, LT0/f;->i(I)I

    move-result v5

    const/16 v9, 0x1f

    if-ne v5, v9, :cond_53

    const/4 v9, 0x1

    goto :goto_26

    :cond_53
    const/4 v9, 0x0

    :goto_26
    move/from16 v51, v3

    move/from16 v50, v12

    move/from16 v12, v48

    move/from16 v48, v11

    move/from16 v11, v49

    move/from16 v49, v8

    move v8, v5

    const/4 v5, 0x0

    :goto_27
    if-nez v5, :cond_54

    if-nez v9, :cond_54

    const/4 v3, 0x6

    if-ne v8, v3, :cond_54

    move-object/from16 v52, v13

    const/4 v3, 0x1

    goto/16 :goto_3b

    :cond_54
    move-object/from16 v52, v13

    const/4 v3, 0x3

    .line 198
    invoke-virtual {v1, v3}, LT0/f;->i(I)I

    move-result v13

    iput v13, v6, Lf0/j;->f:I

    .line 199
    invoke-virtual {v1}, LT0/f;->h()Z

    move-result v3

    if-eqz v3, :cond_55

    const/4 v3, 0x5

    .line 200
    invoke-virtual {v1, v3}, LT0/f;->u(I)V

    :cond_55
    const/4 v3, 0x2

    .line 201
    invoke-virtual {v1, v3}, LT0/f;->u(I)V

    const/4 v13, 0x1

    if-ne v7, v13, :cond_56

    if-eq v12, v13, :cond_57

    if-ne v12, v3, :cond_56

    goto :goto_29

    :cond_56
    :goto_28
    const/4 v3, 0x5

    goto :goto_2a

    .line 202
    :cond_57
    :goto_29
    invoke-virtual {v1, v3}, LT0/f;->u(I)V

    goto :goto_28

    .line 203
    :goto_2a
    invoke-virtual {v1, v3}, LT0/f;->u(I)V

    const/16 v3, 0xa

    .line 204
    invoke-virtual {v1, v3}, LT0/f;->u(I)V

    if-ne v7, v13, :cond_5e

    if-lez v12, :cond_58

    .line 205
    invoke-virtual {v1}, LT0/f;->h()Z

    move-result v3

    iput-boolean v3, v6, Lf0/j;->a:Z

    .line 206
    :cond_58
    iget-boolean v3, v6, Lf0/j;->a:Z

    if-eqz v3, :cond_5d

    if-eq v12, v13, :cond_59

    const/4 v3, 0x2

    if-ne v12, v3, :cond_5a

    :cond_59
    const/4 v3, 0x5

    goto :goto_2c

    :cond_5a
    :goto_2b
    const/16 v13, 0x18

    goto :goto_2d

    .line 207
    :goto_2c
    invoke-virtual {v1, v3}, LT0/f;->i(I)I

    move-result v13

    if-ltz v13, :cond_5b

    const/16 v3, 0xf

    if-gt v13, v3, :cond_5b

    .line 208
    iput v13, v6, Lf0/j;->b:I

    :cond_5b
    const/16 v3, 0xb

    if-lt v13, v3, :cond_5c

    const/16 v3, 0xe

    if-gt v13, v3, :cond_5c

    .line 209
    invoke-virtual {v1}, LT0/f;->h()Z

    move-result v3

    iput-boolean v3, v6, Lf0/j;->d:Z

    const/4 v3, 0x2

    .line 210
    invoke-virtual {v1, v3}, LT0/f;->i(I)I

    move-result v13

    iput v13, v6, Lf0/j;->e:I

    goto :goto_2b

    :cond_5c
    const/4 v3, 0x2

    goto :goto_2b

    .line 211
    :goto_2d
    invoke-virtual {v1, v13}, LT0/f;->u(I)V

    :goto_2e
    const/4 v13, 0x1

    goto :goto_2f

    :cond_5d
    const/4 v3, 0x2

    goto :goto_2e

    :goto_2f
    if-eq v12, v13, :cond_5f

    if-ne v12, v3, :cond_5e

    goto :goto_30

    :cond_5e
    const/4 v3, 0x1

    goto :goto_32

    .line 212
    :cond_5f
    :goto_30
    invoke-virtual {v1}, LT0/f;->h()Z

    move-result v13

    if-eqz v13, :cond_60

    .line 213
    invoke-virtual {v1}, LT0/f;->h()Z

    move-result v13

    if-eqz v13, :cond_60

    .line 214
    invoke-virtual {v1, v3}, LT0/f;->u(I)V

    .line 215
    :cond_60
    invoke-virtual {v1}, LT0/f;->h()Z

    move-result v3

    if-eqz v3, :cond_5e

    .line 216
    invoke-virtual {v1}, LT0/f;->t()V

    const/16 v3, 0x8

    .line 217
    invoke-virtual {v1, v3}, LT0/f;->i(I)I

    move-result v13

    const/4 v10, 0x0

    :goto_31
    if-ge v10, v13, :cond_5e

    .line 218
    invoke-virtual {v1, v3}, LT0/f;->u(I)V

    const/4 v3, 0x1

    add-int/2addr v10, v3

    const/16 v3, 0x8

    goto :goto_31

    :goto_32
    if-nez v5, :cond_68

    if-eqz v9, :cond_61

    goto/16 :goto_39

    .line 219
    :cond_61
    invoke-virtual {v1}, LT0/f;->t()V

    if-eqz v8, :cond_66

    if-eq v8, v3, :cond_66

    const/4 v5, 0x2

    if-eq v8, v5, :cond_66

    const/4 v5, 0x3

    if-eq v8, v5, :cond_64

    const/4 v5, 0x4

    if-eq v8, v5, :cond_64

    const/4 v5, 0x5

    if-eq v8, v5, :cond_62

    const/4 v5, 0x7

    .line 220
    invoke-virtual {v1, v5}, LT0/f;->i(I)I

    move-result v8

    const/4 v5, 0x0

    :goto_33
    if-ge v5, v8, :cond_6a

    const/16 v9, 0x8

    .line 221
    invoke-virtual {v1, v9}, LT0/f;->u(I)V

    add-int/2addr v5, v3

    goto :goto_33

    :cond_62
    if-nez v12, :cond_63

    .line 222
    invoke-static {v1, v6}, Lv0/b;->o(LT0/f;Lf0/j;)V

    goto :goto_3a

    :cond_63
    const/4 v5, 0x3

    .line 223
    invoke-virtual {v1, v5}, LT0/f;->i(I)I

    move-result v8

    const/4 v5, 0x0

    :goto_34
    const/4 v9, 0x2

    add-int/lit8 v10, v8, 0x2

    if-ge v5, v10, :cond_6a

    .line 224
    invoke-static {v1, v6}, Lv0/b;->p(LT0/f;Lf0/j;)V

    add-int/2addr v5, v3

    goto :goto_34

    :cond_64
    if-nez v12, :cond_65

    const/4 v5, 0x0

    const/4 v8, 0x3

    :goto_35
    if-ge v5, v8, :cond_6a

    .line 225
    invoke-static {v1, v6}, Lv0/b;->o(LT0/f;Lf0/j;)V

    add-int/2addr v5, v3

    goto :goto_35

    :cond_65
    const/4 v8, 0x3

    const/4 v5, 0x0

    :goto_36
    if-ge v5, v8, :cond_6a

    .line 226
    invoke-static {v1, v6}, Lv0/b;->p(LT0/f;Lf0/j;)V

    add-int/2addr v5, v3

    const/4 v8, 0x3

    goto :goto_36

    :cond_66
    if-nez v12, :cond_67

    const/4 v5, 0x0

    const/4 v8, 0x2

    :goto_37
    if-ge v5, v8, :cond_6a

    .line 227
    invoke-static {v1, v6}, Lv0/b;->o(LT0/f;Lf0/j;)V

    add-int/2addr v5, v3

    goto :goto_37

    :cond_67
    const/4 v8, 0x2

    const/4 v5, 0x0

    :goto_38
    if-ge v5, v8, :cond_6a

    .line 228
    invoke-static {v1, v6}, Lv0/b;->p(LT0/f;Lf0/j;)V

    add-int/2addr v5, v3

    const/4 v8, 0x2

    goto :goto_38

    :cond_68
    :goto_39
    if-nez v12, :cond_69

    .line 229
    invoke-static {v1, v6}, Lv0/b;->o(LT0/f;Lf0/j;)V

    goto :goto_3a

    .line 230
    :cond_69
    invoke-static {v1, v6}, Lv0/b;->p(LT0/f;Lf0/j;)V

    .line 231
    :cond_6a
    :goto_3a
    invoke-virtual {v1}, LT0/f;->t()V

    .line 232
    invoke-virtual {v1}, LT0/f;->h()Z

    move-result v3

    :goto_3b
    if-eqz v3, :cond_6b

    const/4 v3, 0x7

    .line 233
    invoke-virtual {v1, v3}, LT0/f;->i(I)I

    move-result v5

    const/4 v3, 0x0

    :goto_3c
    if-ge v3, v5, :cond_6b

    const/16 v8, 0xf

    .line 234
    invoke-virtual {v1, v8}, LT0/f;->u(I)V

    const/4 v9, 0x1

    add-int/2addr v3, v9

    goto :goto_3c

    :cond_6b
    if-lez v12, :cond_71

    .line 235
    invoke-virtual {v1}, LT0/f;->h()Z

    move-result v3

    if-eqz v3, :cond_6e

    .line 236
    invoke-virtual {v1}, LT0/f;->b()I

    move-result v3

    const/16 v9, 0x42

    if-ge v3, v9, :cond_6c

    const/4 v3, 0x0

    goto :goto_3d

    .line 237
    :cond_6c
    invoke-virtual {v1, v9}, LT0/f;->u(I)V

    const/4 v3, 0x1

    :goto_3d
    if-eqz v3, :cond_6d

    goto :goto_3e

    .line 238
    :cond_6d
    const-string v0, "Can\'t parse bitrate DSI."

    invoke-static {v0}, LV/G;->c(Ljava/lang/String;)LV/G;

    move-result-object v0

    throw v0

    :cond_6e
    const/16 v9, 0x42

    .line 239
    :goto_3e
    invoke-virtual {v1}, LT0/f;->h()Z

    move-result v3

    if-eqz v3, :cond_70

    .line 240
    invoke-virtual {v1}, LT0/f;->c()V

    const/16 v3, 0x10

    .line 241
    invoke-virtual {v1, v3}, LT0/f;->i(I)I

    move-result v5

    .line 242
    invoke-virtual {v1, v5}, LT0/f;->v(I)V

    const/4 v8, 0x5

    .line 243
    invoke-virtual {v1, v8}, LT0/f;->i(I)I

    move-result v5

    const/4 v10, 0x0

    :goto_3f
    if-ge v10, v5, :cond_6f

    const/4 v12, 0x3

    .line 244
    invoke-virtual {v1, v12}, LT0/f;->u(I)V

    const/16 v12, 0x8

    .line 245
    invoke-virtual {v1, v12}, LT0/f;->u(I)V

    const/4 v13, 0x1

    add-int/2addr v10, v13

    goto :goto_3f

    :cond_6f
    :goto_40
    const/16 v12, 0x8

    const/4 v13, 0x1

    goto :goto_41

    :cond_70
    const/16 v3, 0x10

    const/4 v8, 0x5

    goto :goto_40

    :cond_71
    const/16 v3, 0x10

    const/4 v8, 0x5

    const/16 v9, 0x42

    goto :goto_40

    .line 246
    :goto_41
    invoke-virtual {v1}, LT0/f;->c()V

    if-ne v7, v13, :cond_73

    .line 247
    invoke-virtual {v1}, LT0/f;->b()I

    move-result v5

    sub-int/2addr v2, v5

    div-int/2addr v2, v12

    sub-int v2, v2, v48

    if-lt v11, v2, :cond_72

    sub-int/2addr v11, v2

    .line 248
    invoke-virtual {v1, v11}, LT0/f;->v(I)V

    goto :goto_42

    .line 249
    :cond_72
    const-string v0, "pres_bytes is smaller than presentation bytes read."

    invoke-static {v0}, LV/G;->c(Ljava/lang/String;)LV/G;

    move-result-object v0

    throw v0

    .line 250
    :cond_73
    :goto_42
    iget-boolean v1, v6, Lf0/j;->a:Z

    if-eqz v1, :cond_76

    iget v1, v6, Lf0/j;->b:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_74

    goto :goto_43

    .line 251
    :cond_74
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Can\'t determine channel mode of presentation "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LV/G;->c(Ljava/lang/String;)LV/G;

    move-result-object v0

    throw v0

    :cond_75
    move/from16 v51, v3

    move/from16 v49, v8

    move/from16 v50, v12

    move-object/from16 v52, v13

    const/16 v3, 0x10

    const/4 v8, 0x5

    const/16 v9, 0x42

    .line 252
    :cond_76
    :goto_43
    iget-boolean v1, v6, Lf0/j;->a:Z

    if-eqz v1, :cond_7d

    .line 253
    iget v1, v6, Lf0/j;->b:I

    iget-boolean v2, v6, Lf0/j;->d:Z

    iget v5, v6, Lf0/j;->e:I

    packed-switch v1, :pswitch_data_0

    const/16 v6, 0xb

    const/16 v47, -0x1

    goto :goto_44

    :pswitch_0
    const/16 v6, 0xb

    const/16 v47, 0x18

    goto :goto_44

    :pswitch_1
    const/16 v6, 0xb

    const/16 v47, 0xe

    goto :goto_44

    :pswitch_2
    const/16 v6, 0xb

    const/16 v47, 0xd

    goto :goto_44

    :pswitch_3
    const/16 v6, 0xb

    const/16 v47, 0xc

    goto :goto_44

    :pswitch_4
    const/16 v6, 0xb

    const/16 v47, 0xb

    goto :goto_44

    :pswitch_5
    const/16 v6, 0xb

    const/16 v47, 0x8

    goto :goto_44

    :pswitch_6
    const/16 v6, 0xb

    const/16 v47, 0x7

    goto :goto_44

    :pswitch_7
    const/16 v6, 0xb

    const/16 v47, 0x6

    goto :goto_44

    :pswitch_8
    const/16 v6, 0xb

    const/16 v47, 0x5

    goto :goto_44

    :pswitch_9
    const/16 v6, 0xb

    const/16 v47, 0x3

    goto :goto_44

    :pswitch_a
    const/16 v6, 0xb

    const/16 v47, 0x2

    goto :goto_44

    :pswitch_b
    const/16 v6, 0xb

    const/16 v47, 0x1

    :goto_44
    if-eq v1, v6, :cond_78

    const/16 v6, 0xc

    if-eq v1, v6, :cond_78

    const/16 v10, 0xd

    if-eq v1, v10, :cond_79

    const/16 v6, 0xe

    if-ne v1, v6, :cond_77

    goto :goto_45

    :cond_77
    const/4 v1, 0x1

    goto :goto_46

    :cond_78
    const/16 v10, 0xd

    :cond_79
    :goto_45
    if-nez v2, :cond_7a

    add-int/lit8 v47, v47, -0x2

    :cond_7a
    if-eqz v5, :cond_7c

    const/4 v1, 0x1

    if-eq v5, v1, :cond_7b

    goto :goto_46

    :cond_7b
    add-int/lit8 v47, v47, -0x2

    goto :goto_46

    :cond_7c
    const/4 v1, 0x1

    add-int/lit8 v47, v47, -0x4

    :goto_46
    move/from16 v2, v47

    goto :goto_47

    :cond_7d
    const/4 v1, 0x1

    const/16 v10, 0xd

    .line 254
    iget v2, v6, Lf0/j;->c:I

    add-int/2addr v2, v1

    .line 255
    iget v1, v6, Lf0/j;->f:I

    const/4 v5, 0x4

    if-ne v1, v5, :cond_7f

    const/16 v1, 0x11

    if-ne v2, v1, :cond_7e

    const/16 v47, 0x15

    goto :goto_46

    :cond_7e
    move/from16 v47, v2

    goto :goto_46

    :cond_7f
    :goto_47
    if-lez v2, :cond_80

    .line 256
    new-instance v1, LV/n;

    invoke-direct {v1}, LV/n;-><init>()V

    .line 257
    iput-object v0, v1, LV/n;->a:Ljava/lang/String;

    .line 258
    invoke-static/range {v16 .. v16}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, LV/n;->m:Ljava/lang/String;

    .line 259
    iput v2, v1, LV/n;->B:I

    .line 260
    iput v14, v1, LV/n;->C:I

    .line 261
    iput-object v4, v1, LV/n;->q:LV/j;

    move-object/from16 v11, p3

    .line 262
    iput-object v11, v1, LV/n;->d:Ljava/lang/String;

    .line 263
    new-instance v0, LV/o;

    invoke-direct {v0, v1}, LV/o;-><init>(LV/n;)V

    move-object/from16 v12, v52

    .line 264
    iput-object v0, v12, LP0/e;->d:Ljava/lang/Object;

    move/from16 v6, v44

    move/from16 v5, v45

    move/from16 v1, v51

    const/16 v3, 0x9

    const/4 v7, 0x3

    const/16 v14, 0xc

    const/16 v22, 0x2

    const/16 v25, 0x7

    move-object/from16 v13, p0

    goto/16 :goto_4e

    .line 265
    :cond_80
    const-string v0, "Can\'t determine channel count of presentation."

    invoke-static {v0}, LV/G;->c(Ljava/lang/String;)LV/G;

    move-result-object v0

    throw v0

    .line 266
    :cond_81
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unsupported AC-4 DSI version: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LV/G;->c(Ljava/lang/String;)LV/G;

    move-result-object v0

    throw v0

    :cond_82
    move/from16 v51, v3

    move/from16 v45, v5

    move/from16 v49, v8

    move-object/from16 v46, v11

    move/from16 v50, v12

    move-object v12, v13

    const/16 v3, 0x10

    const/4 v8, 0x5

    const/16 v9, 0x42

    move-object v11, v10

    const/16 v10, 0xd

    const v0, 0x646d6c70

    if-ne v15, v0, :cond_84

    if-lez v51, :cond_83

    move-object/from16 v9, v41

    move-object/from16 v0, v42

    move/from16 v15, v49

    move/from16 v7, v50

    move/from16 v44, v51

    const/4 v1, 0x0

    const/4 v5, 0x2

    const/16 v22, 0x2

    const/16 v25, 0x7

    move-object/from16 v13, p0

    goto/16 :goto_5b

    .line 267
    :cond_83
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid sample rate for Dolby TrueHD MLP stream: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v1, v51

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    move-result-object v0

    throw v0

    :cond_84
    move/from16 v1, v51

    const v0, 0x64647473

    if-eq v15, v0, :cond_85

    const v0, 0x75647473

    if-ne v15, v0, :cond_86

    :cond_85
    const/16 v3, 0x9

    const/4 v7, 0x3

    const/16 v14, 0xc

    const/16 v22, 0x2

    const/16 v25, 0x7

    move-object/from16 v13, p0

    goto/16 :goto_4d

    :cond_86
    const v0, 0x644f7073

    if-ne v15, v0, :cond_87

    const/16 v5, 0x8

    add-int/lit8 v0, v50, -0x8

    .line 268
    sget-object v2, LP0/h;->a:[B

    array-length v6, v2

    add-int/2addr v6, v0

    invoke-static {v2, v6}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v6

    add-int/lit8 v7, v49, 0x8

    move-object/from16 v13, p0

    .line 269
    invoke-virtual {v13, v7}, LY/q;->G(I)V

    .line 270
    array-length v2, v2

    invoke-virtual {v13, v6, v2, v0}, LY/q;->f([BII)V

    .line 271
    invoke-static {v6}, Lv0/b;->a([B)Ljava/util/ArrayList;

    move-result-object v0

    move/from16 v51, v1

    move-object/from16 v9, v41

    move/from16 v5, v45

    move/from16 v15, v49

    move/from16 v7, v50

    const/4 v1, 0x0

    const/16 v22, 0x2

    :goto_48
    const/16 v25, 0x7

    goto/16 :goto_5b

    :cond_87
    const/16 v5, 0x8

    move-object/from16 v13, p0

    const v0, 0x64664c61

    if-ne v15, v0, :cond_88

    const/16 v14, 0xc

    add-int/lit8 v0, v50, -0xc

    add-int/lit8 v2, v50, -0x8

    .line 272
    new-array v2, v2, [B

    const/16 v6, 0x66

    const/4 v7, 0x0

    .line 273
    aput-byte v6, v2, v7

    const/16 v6, 0x4c

    const/4 v7, 0x1

    .line 274
    aput-byte v6, v2, v7

    const/16 v6, 0x61

    const/16 v22, 0x2

    .line 275
    aput-byte v6, v2, v22

    const/16 v6, 0x43

    const/4 v7, 0x3

    .line 276
    aput-byte v6, v2, v7

    add-int/lit8 v6, v49, 0xc

    .line 277
    invoke-virtual {v13, v6}, LY/q;->G(I)V

    const/4 v6, 0x4

    .line 278
    invoke-virtual {v13, v2, v6, v0}, LY/q;->f([BII)V

    .line 279
    invoke-static {v2}, LG1/G;->o(Ljava/lang/Object;)LG1/Y;

    move-result-object v0

    move/from16 v51, v1

    move-object/from16 v9, v41

    move/from16 v5, v45

    :goto_49
    move/from16 v15, v49

    move/from16 v7, v50

    const/4 v1, 0x0

    goto :goto_48

    :cond_88
    const v0, 0x616c6163

    const/4 v6, 0x4

    const/4 v7, 0x3

    const/16 v14, 0xc

    const/16 v22, 0x2

    if-ne v15, v0, :cond_89

    add-int/lit8 v2, v50, -0xc

    .line 280
    new-array v15, v2, [B

    add-int/lit8 v0, v49, 0xc

    .line 281
    invoke-virtual {v13, v0}, LY/q;->G(I)V

    const/4 v0, 0x0

    .line 282
    invoke-virtual {v13, v15, v0, v2}, LY/q;->f([BII)V

    .line 283
    sget-object v0, LY/a;->a:[B

    .line 284
    new-instance v0, LY/q;

    invoke-direct {v0, v15}, LY/q;-><init>([B)V

    const/16 v2, 0x9

    .line 285
    invoke-virtual {v0, v2}, LY/q;->G(I)V

    .line 286
    invoke-virtual {v0}, LY/q;->u()I

    move-result v2

    const/16 v3, 0x14

    .line 287
    invoke-virtual {v0, v3}, LY/q;->G(I)V

    .line 288
    invoke-virtual {v0}, LY/q;->y()I

    move-result v0

    .line 289
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    .line 290
    iget-object v2, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 291
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 292
    invoke-static {v15}, LG1/G;->o(Ljava/lang/Object;)LG1/Y;

    move-result-object v3

    move v5, v0

    move/from16 v51, v1

    move/from16 v44, v2

    move-object v0, v3

    move-object/from16 v9, v41

    goto :goto_49

    :cond_89
    const v0, 0x69616362

    const/16 v3, 0x9

    if-ne v15, v0, :cond_8d

    add-int/lit8 v0, v49, 0x9

    .line 293
    invoke-virtual {v13, v0}, LY/q;->G(I)V

    move-wide/from16 v23, v18

    const/4 v0, 0x0

    :goto_4a
    if-ge v0, v3, :cond_8c

    .line 294
    iget v2, v13, LY/q;->b:I

    iget v15, v13, LY/q;->c:I

    if-eq v2, v15, :cond_8b

    .line 295
    invoke-virtual/range {p0 .. p0}, LY/q;->u()I

    move-result v2

    int-to-long v5, v2

    const-wide/16 v27, 0x7f

    and-long v27, v5, v27

    const/16 v25, 0x7

    mul-int/lit8 v2, v0, 0x7

    shl-long v27, v27, v2

    or-long v23, v23, v27

    const-wide/16 v27, 0x80

    and-long v5, v5, v27

    cmp-long v2, v5, v18

    if-nez v2, :cond_8a

    goto :goto_4b

    :cond_8a
    const/4 v2, 0x1

    add-int/2addr v0, v2

    const/16 v5, 0x8

    const/4 v6, 0x4

    goto :goto_4a

    .line 296
    :cond_8b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Attempting to read a byte over the limit."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8c
    const/16 v25, 0x7

    .line 297
    :goto_4b
    invoke-static/range {v23 .. v24}, Landroid/support/v4/media/session/b;->k(J)I

    move-result v0

    .line 298
    new-array v2, v0, [B

    const/4 v5, 0x0

    .line 299
    invoke-virtual {v13, v2, v5, v0}, LY/q;->f([BII)V

    .line 300
    invoke-static {v2}, LG1/G;->o(Ljava/lang/Object;)LG1/Y;

    move-result-object v0

    move/from16 v51, v1

    move-object/from16 v9, v41

    move/from16 v5, v45

    :goto_4c
    move/from16 v15, v49

    move/from16 v7, v50

    const/4 v1, 0x0

    goto/16 :goto_5b

    :cond_8d
    const/16 v25, 0x7

    move/from16 v6, v44

    move/from16 v5, v45

    goto :goto_4e

    .line 301
    :goto_4d
    new-instance v0, LV/n;

    invoke-direct {v0}, LV/n;-><init>()V

    .line 302
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, LV/n;->a:Ljava/lang/String;

    .line 303
    invoke-static/range {v46 .. v46}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, LV/n;->m:Ljava/lang/String;

    move/from16 v5, v45

    .line 304
    iput v5, v0, LV/n;->B:I

    move/from16 v6, v44

    .line 305
    iput v6, v0, LV/n;->C:I

    .line 306
    iput-object v4, v0, LV/n;->q:LV/j;

    .line 307
    iput-object v11, v0, LV/n;->d:Ljava/lang/String;

    .line 308
    new-instance v2, LV/o;

    invoke-direct {v2, v0}, LV/o;-><init>(LV/n;)V

    .line 309
    iput-object v2, v12, LP0/e;->d:Ljava/lang/Object;

    :goto_4e
    move/from16 v51, v1

    move/from16 v44, v6

    move-object/from16 v9, v41

    move-object/from16 v0, v42

    goto :goto_4c

    :goto_4f
    if-ne v15, v2, :cond_8e

    move-object/from16 v9, v41

    move/from16 v0, v49

    move v15, v0

    move/from16 v7, v50

    :goto_50
    const/4 v2, -0x1

    goto :goto_55

    .line 310
    :cond_8e
    iget v0, v13, LY/q;->b:I

    move/from16 v15, v49

    if-lt v0, v15, :cond_8f

    const/4 v3, 0x1

    :goto_51
    const/4 v8, 0x0

    goto :goto_52

    :cond_8f
    const/4 v3, 0x0

    goto :goto_51

    .line 311
    :goto_52
    invoke-static {v8, v3}, Lv0/b;->c(Ljava/lang/String;Z)V

    :goto_53
    sub-int v3, v0, v15

    move/from16 v7, v50

    if-ge v3, v7, :cond_92

    .line 312
    invoke-virtual {v13, v0}, LY/q;->G(I)V

    .line 313
    invoke-virtual/range {p0 .. p0}, LY/q;->h()I

    move-result v3

    move-object/from16 v9, v41

    if-lez v3, :cond_90

    const/4 v8, 0x1

    goto :goto_54

    :cond_90
    const/4 v8, 0x0

    .line 314
    :goto_54
    invoke-static {v9, v8}, Lv0/b;->c(Ljava/lang/String;Z)V

    .line 315
    invoke-virtual/range {p0 .. p0}, LY/q;->h()I

    move-result v8

    if-ne v8, v2, :cond_91

    goto :goto_50

    :cond_91
    add-int/2addr v0, v3

    move/from16 v50, v7

    move-object/from16 v41, v9

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/16 v9, 0x42

    goto :goto_53

    :cond_92
    move-object/from16 v9, v41

    const/4 v0, -0x1

    goto :goto_50

    :goto_55
    if-eq v0, v2, :cond_9a

    .line 316
    invoke-static {v0, v13}, LP0/h;->a(ILY/q;)LP0/b;

    move-result-object v0

    .line 317
    iget-object v3, v0, LP0/b;->d:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v8, v0, LP0/b;->e:Ljava/lang/Object;

    check-cast v8, [B

    if-eqz v8, :cond_99

    .line 318
    const-string v2, "audio/vorbis"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_97

    .line 319
    new-instance v2, LY/q;

    invoke-direct {v2, v8}, LY/q;-><init>([B)V

    const/4 v10, 0x1

    .line 320
    invoke-virtual {v2, v10}, LY/q;->H(I)V

    const/4 v14, 0x0

    .line 321
    :goto_56
    invoke-virtual {v2}, LY/q;->a()I

    move-result v31

    if-lez v31, :cond_93

    .line 322
    iget-object v10, v2, LY/q;->a:[B

    move-object/from16 v41, v0

    iget v0, v2, LY/q;->b:I

    aget-byte v0, v10, v0

    const/16 v10, 0xff

    and-int/2addr v0, v10

    if-ne v0, v10, :cond_94

    add-int/2addr v14, v10

    const/4 v0, 0x1

    .line 323
    invoke-virtual {v2, v0}, LY/q;->H(I)V

    move-object/from16 v0, v41

    const/4 v10, 0x1

    goto :goto_56

    :cond_93
    move-object/from16 v41, v0

    .line 324
    :cond_94
    invoke-virtual {v2}, LY/q;->u()I

    move-result v0

    add-int/2addr v0, v14

    const/4 v10, 0x0

    .line 325
    :goto_57
    invoke-virtual {v2}, LY/q;->a()I

    move-result v14

    if-lez v14, :cond_96

    .line 326
    iget-object v14, v2, LY/q;->a:[B

    move/from16 v51, v1

    iget v1, v2, LY/q;->b:I

    aget-byte v1, v14, v1

    const/16 v14, 0xff

    and-int/2addr v1, v14

    if-ne v1, v14, :cond_95

    add-int/2addr v10, v14

    const/4 v1, 0x1

    .line 327
    invoke-virtual {v2, v1}, LY/q;->H(I)V

    move/from16 v1, v51

    goto :goto_57

    :cond_95
    const/4 v1, 0x1

    goto :goto_58

    :cond_96
    move/from16 v51, v1

    const/4 v1, 0x1

    const/16 v14, 0xff

    .line 328
    :goto_58
    invoke-virtual {v2}, LY/q;->u()I

    move-result v21

    add-int v21, v21, v10

    .line 329
    new-array v10, v0, [B

    .line 330
    iget v2, v2, LY/q;->b:I

    const/4 v1, 0x0

    .line 331
    invoke-static {v8, v2, v10, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v2, v0

    add-int v2, v2, v21

    .line 332
    array-length v0, v8

    sub-int/2addr v0, v2

    .line 333
    new-array v14, v0, [B

    .line 334
    invoke-static {v8, v2, v14, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 335
    invoke-static {v10, v14}, LG1/G;->p(Ljava/lang/Object;Ljava/lang/Object;)LG1/Y;

    move-result-object v0

    move-object/from16 v59, v41

    const/4 v1, 0x0

    goto :goto_5a

    :cond_97
    move-object/from16 v41, v0

    move/from16 v51, v1

    .line 336
    const-string v0, "audio/mp4a-latm"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_98

    .line 337
    new-instance v0, LT0/f;

    .line 338
    array-length v1, v8

    invoke-direct {v0, v8, v1}, LT0/f;-><init>([BI)V

    const/4 v1, 0x0

    .line 339
    invoke-static {v0, v1}, Lv0/b;->n(LT0/f;Z)Lv0/a;

    move-result-object v0

    .line 340
    iget v2, v0, Lv0/a;->b:I

    iget v5, v0, Lv0/a;->c:I

    iget-object v0, v0, Lv0/a;->a:Ljava/lang/String;

    goto :goto_59

    :cond_98
    const/4 v1, 0x0

    move v2, v6

    move-object/from16 v0, v37

    .line 341
    :goto_59
    invoke-static {v8}, LG1/G;->o(Ljava/lang/Object;)LG1/Y;

    move-result-object v6

    move-object/from16 v37, v0

    move-object v0, v6

    move-object/from16 v59, v41

    move v6, v2

    goto :goto_5a

    :cond_99
    move-object/from16 v41, v0

    move/from16 v51, v1

    const/4 v1, 0x0

    move-object/from16 v59, v41

    move-object/from16 v0, v42

    goto :goto_5a

    :cond_9a
    move/from16 v51, v1

    const/4 v1, 0x0

    move-object/from16 v0, v42

    move-object/from16 v3, v46

    :goto_5a
    move-object/from16 v46, v3

    move/from16 v44, v6

    :goto_5b
    add-int v8, v15, v7

    move-object v2, v9

    move-object v10, v11

    move-object v9, v13

    move/from16 v15, v38

    move/from16 v14, v39

    move-object/from16 v6, v40

    move-object/from16 v1, v43

    move/from16 v7, v44

    move-object/from16 v11, v46

    move/from16 v3, v51

    move-object v13, v12

    goto/16 :goto_16

    :cond_9b
    move-object/from16 v42, v0

    move-object/from16 v40, v6

    move v6, v7

    move-object/from16 v46, v11

    move-object v12, v13

    move/from16 v39, v14

    move/from16 v38, v15

    const/4 v1, 0x0

    const/16 v22, 0x2

    const/16 v25, 0x7

    move-object v13, v9

    move-object v11, v10

    .line 342
    iget-object v0, v12, LP0/e;->d:Ljava/lang/Object;

    check-cast v0, LV/o;

    if-nez v0, :cond_9d

    if-eqz v46, :cond_9d

    .line 343
    new-instance v0, LV/n;

    invoke-direct {v0}, LV/n;-><init>()V

    .line 344
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, LV/n;->a:Ljava/lang/String;

    .line 345
    invoke-static/range {v46 .. v46}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, LV/n;->m:Ljava/lang/String;

    move-object/from16 v2, v37

    .line 346
    iput-object v2, v0, LV/n;->j:Ljava/lang/String;

    .line 347
    iput v5, v0, LV/n;->B:I

    .line 348
    iput v6, v0, LV/n;->C:I

    move/from16 v2, v36

    .line 349
    iput v2, v0, LV/n;->D:I

    move-object/from16 v2, v42

    .line 350
    iput-object v2, v0, LV/n;->p:Ljava/util/List;

    .line 351
    iput-object v4, v0, LV/n;->q:LV/j;

    .line 352
    iput-object v11, v0, LV/n;->d:Ljava/lang/String;

    move-object/from16 v2, v59

    if-eqz v2, :cond_9c

    .line 353
    iget-wide v3, v2, LP0/b;->b:J

    invoke-static {v3, v4}, Landroid/support/v4/media/session/b;->S(J)I

    move-result v3

    .line 354
    iput v3, v0, LV/n;->h:I

    .line 355
    iget-wide v2, v2, LP0/b;->c:J

    invoke-static {v2, v3}, Landroid/support/v4/media/session/b;->S(J)I

    move-result v2

    .line 356
    iput v2, v0, LV/n;->i:I

    .line 357
    :cond_9c
    new-instance v2, LV/o;

    invoke-direct {v2, v0}, LV/o;-><init>(LV/n;)V

    .line 358
    iput-object v2, v12, LP0/e;->d:Ljava/lang/Object;

    :cond_9d
    :goto_5c
    move/from16 v25, v34

    move-object/from16 v31, v40

    const/16 v9, 0x10

    const/4 v10, 0x0

    const/4 v14, 0x2

    const/4 v15, 0x1

    const/16 v20, 0x8

    const/16 v21, 0xff

    const/16 v22, 0xa

    const/16 v24, 0x9

    const v26, 0x6d657474

    const/16 v28, 0x5

    const/16 v30, 0x0

    const/16 v32, 0x7

    goto :goto_5e

    :goto_5d
    move-object/from16 v0, p0

    const/4 v3, 0x1

    const/4 v10, 0x0

    move v1, v7

    const/4 v14, 0x2

    move/from16 v2, v39

    const/4 v15, 0x1

    const/16 v21, 0xff

    const/16 v22, 0xa

    const/16 v24, 0x9

    move/from16 v3, v38

    const v26, 0x6d657474

    move/from16 v4, p1

    const/16 v20, 0x8

    const/16 v30, 0x0

    move/from16 v5, p2

    move-object/from16 v31, v40

    move-object/from16 v6, p4

    const/16 v28, 0x5

    move-object v7, v12

    move/from16 v25, v34

    const/16 v32, 0x7

    move/from16 v8, v25

    .line 359
    invoke-static/range {v0 .. v8}, LP0/h;->h(LY/q;IIIIILV/j;LP0/e;I)V

    :goto_5e
    add-int v0, v39, v38

    .line 360
    invoke-virtual {v13, v0}, LY/q;->G(I)V

    add-int/lit8 v8, v25, 0x1

    move-object v10, v11

    move-object v9, v13

    move-object/from16 v6, v31

    const/4 v1, 0x0

    move-object/from16 v11, p4

    move-object v13, v12

    move/from16 v12, v35

    goto/16 :goto_0

    :cond_9e
    move-object v12, v13

    return-object v12

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_6
        :pswitch_5
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static g(LZ/b;Lv0/u;JLV/j;ZZLF1/d;)Ljava/util/ArrayList;
    .locals 75

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v3, -0x1

    .line 1
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    const/4 v7, 0x0

    .line 2
    :goto_0
    iget-object v8, v0, LZ/b;->k:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-ge v7, v9, :cond_5e

    .line 3
    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, LZ/b;

    .line 4
    iget v9, v8, LZ/d;->h:I

    const v10, 0x7472616b

    if-eq v9, v10, :cond_0

    move-object v0, v5

    move/from16 v40, v7

    :goto_1
    const/4 v1, 0x1

    goto/16 :goto_50

    :cond_0
    const v9, 0x6d766864

    .line 5
    invoke-virtual {v0, v9}, LZ/b;->f(I)LZ/c;

    move-result-object v9

    .line 6
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v10, 0x6d646961

    .line 7
    invoke-virtual {v8, v10}, LZ/b;->e(I)LZ/b;

    move-result-object v11

    .line 8
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v12, 0x68646c72    # 4.3148E24f

    .line 9
    invoke-virtual {v11, v12}, LZ/b;->f(I)LZ/c;

    move-result-object v12

    .line 10
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    iget-object v12, v12, LZ/c;->i:LY/q;

    const/16 v13, 0x10

    invoke-virtual {v12, v13}, LY/q;->G(I)V

    .line 12
    invoke-virtual {v12}, LY/q;->h()I

    move-result v12

    const v14, 0x736f756e

    if-ne v12, v14, :cond_1

    const/4 v12, 0x1

    goto :goto_3

    :cond_1
    const v14, 0x76696465

    if-ne v12, v14, :cond_2

    const/4 v12, 0x2

    goto :goto_3

    :cond_2
    const v14, 0x74657874

    if-eq v12, v14, :cond_5

    const v14, 0x7362746c

    if-eq v12, v14, :cond_5

    const v14, 0x73756274

    if-eq v12, v14, :cond_5

    const v14, 0x636c6370

    if-ne v12, v14, :cond_3

    goto :goto_2

    :cond_3
    const v14, 0x6d657461

    if-ne v12, v14, :cond_4

    const/4 v12, 0x5

    goto :goto_3

    :cond_4
    const/4 v12, -0x1

    goto :goto_3

    :cond_5
    :goto_2
    const/4 v12, 0x3

    .line 13
    :goto_3
    const-string v14, ""

    const-wide/16 v34, 0x0

    const/4 v15, 0x4

    if-ne v12, v3, :cond_6

    move-object/from16 v0, p7

    move-object/from16 v41, v5

    move/from16 v40, v7

    move-object/from16 v42, v8

    const/4 v5, 0x0

    goto/16 :goto_1b

    :cond_6
    const v2, 0x746b6864

    .line 14
    invoke-virtual {v8, v2}, LZ/b;->f(I)LZ/c;

    move-result-object v2

    .line 15
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    iget-object v2, v2, LZ/c;->i:LY/q;

    const/16 v6, 0x8

    invoke-virtual {v2, v6}, LY/q;->G(I)V

    .line 17
    invoke-virtual {v2}, LY/q;->h()I

    move-result v16

    .line 18
    invoke-static/range {v16 .. v16}, LP0/h;->c(I)I

    move-result v16

    if-nez v16, :cond_7

    goto :goto_4

    :cond_7
    const/16 v6, 0x10

    .line 19
    :goto_4
    invoke-virtual {v2, v6}, LY/q;->H(I)V

    .line 20
    invoke-virtual {v2}, LY/q;->h()I

    move-result v6

    .line 21
    invoke-virtual {v2, v15}, LY/q;->H(I)V

    .line 22
    iget v10, v2, LY/q;->b:I

    if-nez v16, :cond_8

    goto :goto_5

    :cond_8
    const/16 v15, 0x8

    :goto_5
    const/4 v13, 0x0

    :goto_6
    const-wide v19, -0x7fffffffffffffffL    # -4.9E-324

    if-ge v13, v15, :cond_c

    .line 23
    iget-object v4, v2, LY/q;->a:[B

    add-int v21, v10, v13

    .line 24
    aget-byte v4, v4, v21

    if-eq v4, v3, :cond_b

    if-nez v16, :cond_9

    .line 25
    invoke-virtual {v2}, LY/q;->w()J

    move-result-wide v15

    goto :goto_7

    :cond_9
    invoke-virtual {v2}, LY/q;->z()J

    move-result-wide v15

    :goto_7
    cmp-long v4, v15, v34

    if-nez v4, :cond_a

    :goto_8
    move-wide/from16 v15, v19

    :cond_a
    const/16 v4, 0x10

    goto :goto_9

    :cond_b
    const/4 v4, 0x1

    add-int/2addr v13, v4

    goto :goto_6

    .line 26
    :cond_c
    invoke-virtual {v2, v15}, LY/q;->H(I)V

    goto :goto_8

    .line 27
    :goto_9
    invoke-virtual {v2, v4}, LY/q;->H(I)V

    .line 28
    invoke-virtual {v2}, LY/q;->h()I

    move-result v10

    .line 29
    invoke-virtual {v2}, LY/q;->h()I

    move-result v13

    const/4 v4, 0x4

    .line 30
    invoke-virtual {v2, v4}, LY/q;->H(I)V

    .line 31
    invoke-virtual {v2}, LY/q;->h()I

    move-result v4

    .line 32
    invoke-virtual {v2}, LY/q;->h()I

    move-result v2

    const/high16 v3, 0x10000

    if-nez v10, :cond_d

    if-ne v13, v3, :cond_d

    const/high16 v3, -0x10000

    if-ne v4, v3, :cond_e

    if-nez v2, :cond_e

    const/16 v2, 0x5a

    goto :goto_a

    :cond_d
    const/high16 v3, -0x10000

    :cond_e
    if-nez v10, :cond_10

    if-ne v13, v3, :cond_10

    const/high16 v3, 0x10000

    if-ne v4, v3, :cond_f

    if-nez v2, :cond_f

    const/16 v2, 0x10e

    goto :goto_a

    :cond_f
    const/high16 v3, -0x10000

    :cond_10
    if-ne v10, v3, :cond_11

    if-nez v13, :cond_11

    if-nez v4, :cond_11

    if-ne v2, v3, :cond_11

    const/16 v2, 0xb4

    goto :goto_a

    :cond_11
    const/4 v2, 0x0

    :goto_a
    cmp-long v3, p2, v19

    if-nez v3, :cond_12

    move-wide/from16 v21, v15

    goto :goto_b

    :cond_12
    move-wide/from16 v21, p2

    .line 33
    :goto_b
    iget-object v3, v9, LZ/c;->i:LY/q;

    invoke-static {v3}, LP0/h;->d(LY/q;)LZ/f;

    move-result-object v3

    .line 34
    iget-wide v3, v3, LZ/f;->i:J

    cmp-long v9, v21, v19

    if-nez v9, :cond_13

    move-wide/from16 v9, v19

    :goto_c
    const v13, 0x6d696e66

    goto :goto_d

    .line 35
    :cond_13
    sget v9, LY/x;->a:I

    .line 36
    sget-object v27, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    const-wide/32 v23, 0xf4240

    move-wide/from16 v25, v3

    invoke-static/range {v21 .. v27}, LY/x;->R(JJJLjava/math/RoundingMode;)J

    move-result-wide v9

    goto :goto_c

    .line 37
    :goto_d
    invoke-virtual {v11, v13}, LZ/b;->e(I)LZ/b;

    move-result-object v15

    .line 38
    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v13, 0x7374626c

    .line 39
    invoke-virtual {v15, v13}, LZ/b;->e(I)LZ/b;

    move-result-object v15

    .line 40
    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v13, 0x6d646864

    .line 41
    invoke-virtual {v11, v13}, LZ/b;->f(I)LZ/c;

    move-result-object v11

    .line 42
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 43
    iget-object v11, v11, LZ/c;->i:LY/q;

    const/16 v13, 0x8

    invoke-virtual {v11, v13}, LY/q;->G(I)V

    .line 44
    invoke-virtual {v11}, LY/q;->h()I

    move-result v13

    .line 45
    invoke-static {v13}, LP0/h;->c(I)I

    move-result v13

    if-nez v13, :cond_14

    const/16 v0, 0x8

    goto :goto_e

    :cond_14
    const/16 v0, 0x10

    .line 46
    :goto_e
    invoke-virtual {v11, v0}, LY/q;->H(I)V

    .line 47
    invoke-virtual {v11}, LY/q;->w()J

    move-result-wide v31

    .line 48
    iget v0, v11, LY/q;->b:I

    move/from16 v40, v7

    if-nez v13, :cond_15

    const/4 v7, 0x4

    goto :goto_f

    :cond_15
    const/16 v7, 0x8

    :goto_f
    move-object/from16 v41, v5

    const/4 v5, 0x0

    :goto_10
    if-ge v5, v7, :cond_19

    .line 49
    iget-object v1, v11, LY/q;->a:[B

    add-int v16, v0, v5

    .line 50
    aget-byte v1, v1, v16

    move/from16 v16, v0

    const/4 v0, -0x1

    if-eq v1, v0, :cond_18

    if-nez v13, :cond_16

    .line 51
    invoke-virtual {v11}, LY/q;->w()J

    move-result-wide v0

    :goto_11
    move-wide/from16 v21, v0

    goto :goto_12

    :cond_16
    invoke-virtual {v11}, LY/q;->z()J

    move-result-wide v0

    goto :goto_11

    :goto_12
    cmp-long v0, v21, v34

    if-nez v0, :cond_17

    :goto_13
    move-wide/from16 v25, v19

    goto :goto_14

    .line 52
    :cond_17
    sget v0, LY/x;->a:I

    .line 53
    sget-object v27, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    const-wide/32 v23, 0xf4240

    move-wide/from16 v25, v31

    invoke-static/range {v21 .. v27}, LY/x;->R(JJJLjava/math/RoundingMode;)J

    move-result-wide v0

    move-wide/from16 v25, v0

    goto :goto_14

    :cond_18
    const/4 v0, 0x1

    add-int/2addr v5, v0

    move-object/from16 v1, p1

    move/from16 v0, v16

    goto :goto_10

    .line 54
    :cond_19
    invoke-virtual {v11, v7}, LY/q;->H(I)V

    goto :goto_13

    .line 55
    :goto_14
    invoke-virtual {v11}, LY/q;->A()I

    move-result v0

    .line 56
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    shr-int/lit8 v5, v0, 0xa

    and-int/lit8 v5, v5, 0x1f

    add-int/lit8 v5, v5, 0x60

    int-to-char v5, v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v5, 0x5

    shr-int/lit8 v7, v0, 0x5

    and-int/lit8 v7, v7, 0x1f

    add-int/lit8 v7, v7, 0x60

    int-to-char v7, v7

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    and-int/lit8 v0, v0, 0x1f

    add-int/lit8 v0, v0, 0x60

    int-to-char v0, v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    const v0, 0x73747364

    .line 57
    invoke-virtual {v15, v0}, LZ/b;->f(I)LZ/c;

    move-result-object v0

    if-eqz v0, :cond_5d

    .line 58
    iget-object v0, v0, LZ/c;->i:LY/q;

    move-object/from16 v18, v0

    move/from16 v19, v6

    move/from16 v20, v2

    move-object/from16 v22, p4

    move/from16 v23, p6

    invoke-static/range {v18 .. v23}, LP0/h;->f(LY/q;IILjava/lang/String;LV/j;Z)LP0/e;

    move-result-object v0

    if-nez p5, :cond_1f

    const v1, 0x65647473

    .line 59
    invoke-virtual {v8, v1}, LZ/b;->e(I)LZ/b;

    move-result-object v1

    if-eqz v1, :cond_1f

    const v2, 0x656c7374

    .line 60
    invoke-virtual {v1, v2}, LZ/b;->f(I)LZ/c;

    move-result-object v1

    if-nez v1, :cond_1a

    move-object/from16 v42, v8

    const/4 v1, 0x0

    goto :goto_18

    .line 61
    :cond_1a
    iget-object v1, v1, LZ/c;->i:LY/q;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, LY/q;->G(I)V

    .line 62
    invoke-virtual {v1}, LY/q;->h()I

    move-result v2

    .line 63
    invoke-static {v2}, LP0/h;->c(I)I

    move-result v2

    .line 64
    invoke-virtual {v1}, LY/q;->y()I

    move-result v7

    .line 65
    new-array v11, v7, [J

    .line 66
    new-array v13, v7, [J

    const/4 v15, 0x0

    :goto_15
    if-ge v15, v7, :cond_1e

    const/4 v5, 0x1

    if-ne v2, v5, :cond_1b

    .line 67
    invoke-virtual {v1}, LY/q;->z()J

    move-result-wide v16

    goto :goto_16

    :cond_1b
    invoke-virtual {v1}, LY/q;->w()J

    move-result-wide v16

    :goto_16
    aput-wide v16, v11, v15

    if-ne v2, v5, :cond_1c

    .line 68
    invoke-virtual {v1}, LY/q;->o()J

    move-result-wide v16

    move-object/from16 v42, v8

    move-wide/from16 v73, v16

    move/from16 v16, v7

    move-wide/from16 v7, v73

    goto :goto_17

    :cond_1c
    invoke-virtual {v1}, LY/q;->h()I

    move-result v5

    move/from16 v16, v7

    move-object/from16 v42, v8

    int-to-long v7, v5

    :goto_17
    aput-wide v7, v13, v15

    .line 69
    invoke-virtual {v1}, LY/q;->r()S

    move-result v5

    const/4 v7, 0x1

    if-ne v5, v7, :cond_1d

    const/4 v5, 0x2

    .line 70
    invoke-virtual {v1, v5}, LY/q;->H(I)V

    add-int/2addr v15, v7

    move/from16 v7, v16

    move-object/from16 v8, v42

    const/4 v5, 0x5

    goto :goto_15

    .line 71
    :cond_1d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Unsupported media rate."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1e
    move-object/from16 v42, v8

    .line 72
    invoke-static {v11, v13}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v1

    :goto_18
    if-eqz v1, :cond_20

    .line 73
    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, [J

    .line 74
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, [J

    goto :goto_19

    :cond_1f
    move-object/from16 v42, v8

    :cond_20
    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 75
    :goto_19
    iget-object v5, v0, LP0/e;->d:Ljava/lang/Object;

    move-object/from16 v27, v5

    check-cast v27, LV/o;

    if-nez v27, :cond_21

    const/4 v5, 0x0

    goto :goto_1a

    .line 76
    :cond_21
    new-instance v5, LP0/t;

    .line 77
    iget v7, v0, LP0/e;->b:I

    move/from16 v28, v7

    iget-object v7, v0, LP0/e;->c:Ljava/lang/Object;

    move-object/from16 v29, v7

    check-cast v29, [LP0/u;

    iget v0, v0, LP0/e;->a:I

    move/from16 v30, v0

    move-object/from16 v16, v5

    move/from16 v17, v6

    move/from16 v18, v12

    move-wide/from16 v19, v31

    move-wide/from16 v21, v3

    move-wide/from16 v23, v9

    move-object/from16 v31, v2

    move-object/from16 v32, v1

    invoke-direct/range {v16 .. v32}, LP0/t;-><init>(IIJJJJLV/o;I[LP0/u;I[J[J)V

    :goto_1a
    move-object/from16 v0, p7

    .line 78
    :goto_1b
    invoke-interface {v0, v5}, LF1/d;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, LP0/t;

    if-nez v3, :cond_22

    move-object/from16 v0, v41

    goto/16 :goto_1

    :cond_22
    move-object/from16 v8, v42

    const v1, 0x6d646961

    .line 79
    invoke-virtual {v8, v1}, LZ/b;->e(I)LZ/b;

    move-result-object v1

    .line 80
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v2, 0x6d696e66

    .line 81
    invoke-virtual {v1, v2}, LZ/b;->e(I)LZ/b;

    move-result-object v1

    .line 82
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v2, 0x7374626c

    .line 83
    invoke-virtual {v1, v2}, LZ/b;->e(I)LZ/b;

    move-result-object v1

    .line 84
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v2, 0x7374737a

    .line 85
    invoke-virtual {v1, v2}, LZ/b;->f(I)LZ/c;

    move-result-object v2

    .line 86
    iget-object v4, v3, LP0/t;->g:LV/o;

    if-eqz v2, :cond_23

    .line 87
    new-instance v5, LP0/f;

    invoke-direct {v5, v2, v4}, LP0/f;-><init>(LZ/c;LV/o;)V

    goto :goto_1c

    :cond_23
    const v2, 0x73747a32

    .line 88
    invoke-virtual {v1, v2}, LZ/b;->f(I)LZ/c;

    move-result-object v2

    if-eqz v2, :cond_5c

    .line 89
    new-instance v5, LP0/g;

    invoke-direct {v5, v2}, LP0/g;-><init>(LZ/c;)V

    .line 90
    :goto_1c
    invoke-interface {v5}, LP0/c;->b()I

    move-result v2

    if-nez v2, :cond_24

    .line 91
    new-instance v1, LP0/w;

    const/4 v2, 0x0

    new-array v4, v2, [J

    new-array v5, v2, [I

    new-array v7, v2, [J

    new-array v8, v2, [I

    const-wide/16 v9, 0x0

    const/4 v6, 0x0

    move-object v2, v1

    invoke-direct/range {v2 .. v10}, LP0/w;-><init>(LP0/t;[J[II[J[IJ)V

    :goto_1d
    move-object/from16 v0, v41

    goto/16 :goto_4f

    .line 92
    :cond_24
    iget v6, v3, LP0/t;->b:I

    const/4 v7, 0x2

    if-ne v6, v7, :cond_25

    iget-wide v6, v3, LP0/t;->f:J

    cmp-long v8, v6, v34

    if-lez v8, :cond_25

    int-to-float v8, v2

    long-to-float v6, v6

    const v7, 0x49742400    # 1000000.0f

    div-float/2addr v6, v7

    div-float/2addr v8, v6

    .line 93
    invoke-virtual {v4}, LV/o;->a()LV/n;

    move-result-object v4

    .line 94
    iput v8, v4, LV/n;->v:F

    .line 95
    new-instance v6, LV/o;

    invoke-direct {v6, v4}, LV/o;-><init>(LV/n;)V

    .line 96
    new-instance v4, LP0/t;

    move-object v15, v4

    iget-object v7, v3, LP0/t;->l:[LP0/u;

    move-object/from16 v28, v7

    iget-object v7, v3, LP0/t;->i:[J

    move-object/from16 v30, v7

    iget-object v7, v3, LP0/t;->j:[J

    move-object/from16 v31, v7

    iget v7, v3, LP0/t;->a:I

    move/from16 v16, v7

    iget v7, v3, LP0/t;->b:I

    move/from16 v17, v7

    iget-wide v7, v3, LP0/t;->c:J

    move-wide/from16 v18, v7

    iget-wide v7, v3, LP0/t;->d:J

    move-wide/from16 v20, v7

    iget-wide v7, v3, LP0/t;->e:J

    move-wide/from16 v22, v7

    iget-wide v7, v3, LP0/t;->f:J

    move-wide/from16 v24, v7

    iget v7, v3, LP0/t;->h:I

    move/from16 v27, v7

    iget v3, v3, LP0/t;->k:I

    move/from16 v29, v3

    move-object/from16 v26, v6

    invoke-direct/range {v15 .. v31}, LP0/t;-><init>(IIJJJJLV/o;I[LP0/u;I[J[J)V

    move-object v3, v4

    :cond_25
    const v4, 0x7374636f

    .line 97
    invoke-virtual {v1, v4}, LZ/b;->f(I)LZ/c;

    move-result-object v4

    if-nez v4, :cond_26

    const v4, 0x636f3634

    .line 98
    invoke-virtual {v1, v4}, LZ/b;->f(I)LZ/c;

    move-result-object v4

    .line 99
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v6, 0x1

    goto :goto_1e

    :cond_26
    const/4 v6, 0x0

    :goto_1e
    const v7, 0x73747363

    .line 100
    invoke-virtual {v1, v7}, LZ/b;->f(I)LZ/c;

    move-result-object v7

    .line 101
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v8, 0x73747473

    .line 102
    invoke-virtual {v1, v8}, LZ/b;->f(I)LZ/c;

    move-result-object v8

    .line 103
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v9, 0x73747373

    .line 104
    invoke-virtual {v1, v9}, LZ/b;->f(I)LZ/c;

    move-result-object v9

    if-eqz v9, :cond_27

    .line 105
    iget-object v9, v9, LZ/c;->i:LY/q;

    goto :goto_1f

    :cond_27
    const/4 v9, 0x0

    :goto_1f
    const v10, 0x63747473

    .line 106
    invoke-virtual {v1, v10}, LZ/b;->f(I)LZ/c;

    move-result-object v1

    if-eqz v1, :cond_28

    .line 107
    iget-object v1, v1, LZ/c;->i:LY/q;

    goto :goto_20

    :cond_28
    const/4 v1, 0x0

    .line 108
    :goto_20
    new-instance v10, LP0/a;

    iget-object v7, v7, LZ/c;->i:LY/q;

    iget-object v4, v4, LZ/c;->i:LY/q;

    invoke-direct {v10, v7, v4, v6}, LP0/a;-><init>(LY/q;LY/q;Z)V

    .line 109
    iget-object v4, v8, LZ/c;->i:LY/q;

    const/16 v6, 0xc

    invoke-virtual {v4, v6}, LY/q;->G(I)V

    .line 110
    invoke-virtual {v4}, LY/q;->y()I

    move-result v7

    const/4 v8, 0x1

    sub-int/2addr v7, v8

    .line 111
    invoke-virtual {v4}, LY/q;->y()I

    move-result v8

    .line 112
    invoke-virtual {v4}, LY/q;->y()I

    move-result v11

    if-eqz v1, :cond_29

    .line 113
    invoke-virtual {v1, v6}, LY/q;->G(I)V

    .line 114
    invoke-virtual {v1}, LY/q;->y()I

    move-result v12

    goto :goto_21

    :cond_29
    const/4 v12, 0x0

    :goto_21
    if-eqz v9, :cond_2b

    .line 115
    invoke-virtual {v9, v6}, LY/q;->G(I)V

    .line 116
    invoke-virtual {v9}, LY/q;->y()I

    move-result v6

    if-lez v6, :cond_2a

    .line 117
    invoke-virtual {v9}, LY/q;->y()I

    move-result v13

    const/4 v15, 0x1

    sub-int/2addr v13, v15

    goto :goto_23

    :cond_2a
    const/4 v9, 0x0

    :goto_22
    const/4 v13, -0x1

    goto :goto_23

    :cond_2b
    const/4 v6, 0x0

    goto :goto_22

    .line 118
    :goto_23
    invoke-interface {v5}, LP0/c;->a()I

    move-result v15

    .line 119
    iget-object v0, v3, LP0/t;->g:LV/o;

    move/from16 v16, v8

    iget-object v8, v0, LV/o;->n:Ljava/lang/String;

    move/from16 v17, v13

    const/4 v13, -0x1

    if-eq v15, v13, :cond_31

    .line 120
    const-string v13, "audio/raw"

    .line 121
    invoke-virtual {v13, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_2c

    const-string v13, "audio/g711-mlaw"

    .line 122
    invoke-virtual {v13, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_2c

    const-string v13, "audio/g711-alaw"

    .line 123
    invoke-virtual {v13, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_31

    :cond_2c
    if-nez v7, :cond_31

    if-nez v12, :cond_31

    if-nez v6, :cond_31

    .line 124
    iget v1, v10, LP0/a;->a:I

    new-array v4, v1, [J

    .line 125
    new-array v5, v1, [I

    .line 126
    :goto_24
    invoke-virtual {v10}, LP0/a;->a()Z

    move-result v6

    if-eqz v6, :cond_2d

    .line 127
    iget v6, v10, LP0/a;->b:I

    iget-wide v7, v10, LP0/a;->d:J

    aput-wide v7, v4, v6

    .line 128
    iget v7, v10, LP0/a;->c:I

    aput v7, v5, v6

    goto :goto_24

    :cond_2d
    int-to-long v6, v11

    const/16 v8, 0x2000

    .line 129
    div-int/2addr v8, v15

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_25
    if-ge v9, v1, :cond_2e

    .line 130
    aget v11, v5, v9

    .line 131
    invoke-static {v11, v8}, LY/x;->f(II)I

    move-result v11

    add-int/2addr v10, v11

    const/4 v11, 0x1

    add-int/2addr v9, v11

    goto :goto_25

    .line 132
    :cond_2e
    new-array v9, v10, [J

    .line 133
    new-array v11, v10, [I

    .line 134
    new-array v12, v10, [J

    .line 135
    new-array v10, v10, [I

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    :goto_26
    if-ge v13, v1, :cond_30

    .line 136
    aget v18, v5, v13

    .line 137
    aget-wide v19, v4, v13

    move/from16 v73, v17

    move/from16 v17, v1

    move/from16 v1, v16

    move/from16 v16, v73

    move/from16 v74, v18

    move-object/from16 v18, v4

    move/from16 v4, v74

    :goto_27
    if-lez v4, :cond_2f

    .line 138
    invoke-static {v8, v4}, Ljava/lang/Math;->min(II)I

    move-result v21

    .line 139
    aput-wide v19, v9, v16

    move-object/from16 v22, v5

    mul-int v5, v15, v21

    .line 140
    aput v5, v11, v16

    .line 141
    invoke-static {v1, v5}, Ljava/lang/Math;->max(II)I

    move-result v1

    move v5, v8

    move-object/from16 v23, v9

    int-to-long v8, v14

    mul-long v8, v8, v6

    .line 142
    aput-wide v8, v12, v16

    const/4 v8, 0x1

    .line 143
    aput v8, v10, v16

    .line 144
    aget v9, v11, v16

    int-to-long v8, v9

    add-long v19, v19, v8

    add-int v14, v14, v21

    sub-int v4, v4, v21

    const/4 v8, 0x1

    add-int/lit8 v16, v16, 0x1

    move v8, v5

    move-object/from16 v5, v22

    move-object/from16 v9, v23

    goto :goto_27

    :cond_2f
    move-object/from16 v22, v5

    move v5, v8

    move-object/from16 v23, v9

    const/4 v8, 0x1

    add-int/2addr v13, v8

    move v8, v5

    move-object/from16 v4, v18

    move-object/from16 v5, v22

    move/from16 v73, v16

    move/from16 v16, v1

    move/from16 v1, v17

    move/from16 v17, v73

    goto :goto_26

    :cond_30
    move-object/from16 v23, v9

    int-to-long v4, v14

    mul-long v6, v6, v4

    move-object/from16 v18, v0

    move-object v9, v3

    move-object v3, v10

    move-object v0, v11

    move-object v1, v12

    move/from16 v46, v16

    move-object/from16 v8, v23

    goto/16 :goto_36

    .line 145
    :cond_31
    new-array v8, v2, [J

    .line 146
    new-array v13, v2, [I

    .line 147
    new-array v15, v2, [J

    move/from16 v18, v6

    .line 148
    new-array v6, v2, [I

    move-object/from16 v19, v3

    move-object/from16 v21, v4

    move/from16 v26, v7

    move/from16 v7, v18

    move-wide/from16 v22, v34

    move-wide/from16 v24, v22

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v20, 0x0

    const/16 v51, 0x0

    const/16 v52, 0x0

    move-object/from16 v18, v0

    move/from16 v0, v17

    move/from16 v17, v12

    move/from16 v12, v16

    move-object/from16 v16, v14

    move v14, v11

    .line 149
    :goto_28
    const-string v11, "BoxParsers"

    if-ge v3, v2, :cond_3b

    const/16 v27, 0x1

    :goto_29
    if-nez v20, :cond_32

    .line 150
    invoke-virtual {v10}, LP0/a;->a()Z

    move-result v27

    if-eqz v27, :cond_32

    move/from16 v29, v4

    move-object/from16 v28, v5

    .line 151
    iget-wide v4, v10, LP0/a;->d:J

    move/from16 v30, v2

    .line 152
    iget v2, v10, LP0/a;->c:I

    move/from16 v20, v2

    move-wide/from16 v24, v4

    move-object/from16 v5, v28

    move/from16 v4, v29

    move/from16 v2, v30

    goto :goto_29

    :cond_32
    move/from16 v30, v2

    move/from16 v29, v4

    move-object/from16 v28, v5

    if-nez v27, :cond_33

    .line 153
    const-string v0, "Unexpected end of chunk data"

    invoke-static {v11, v0}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    invoke-static {v8, v3}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v8

    .line 155
    invoke-static {v13, v3}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v13

    .line 156
    invoke-static {v15, v3}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v15

    .line 157
    invoke-static {v6, v3}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v6

    move v2, v3

    move/from16 v0, v20

    move/from16 v5, v29

    :goto_2a
    move/from16 v3, v51

    goto/16 :goto_30

    :cond_33
    if-eqz v1, :cond_35

    :goto_2b
    if-nez v52, :cond_34

    if-lez v17, :cond_34

    .line 158
    invoke-virtual {v1}, LY/q;->y()I

    move-result v52

    .line 159
    invoke-virtual {v1}, LY/q;->h()I

    move-result v51

    const/4 v2, -0x1

    add-int/lit8 v17, v17, -0x1

    goto :goto_2b

    :cond_34
    const/4 v2, -0x1

    add-int/lit8 v52, v52, -0x1

    :cond_35
    move/from16 v2, v51

    .line 160
    aput-wide v24, v8, v3

    .line 161
    invoke-interface/range {v28 .. v28}, LP0/c;->c()I

    move-result v4

    aput v4, v13, v3

    move/from16 v5, v29

    if-le v4, v5, :cond_36

    move v11, v4

    goto :goto_2c

    :cond_36
    move v11, v5

    :goto_2c
    int-to-long v4, v2

    add-long v4, v22, v4

    .line 162
    aput-wide v4, v15, v3

    if-nez v9, :cond_37

    const/4 v4, 0x1

    goto :goto_2d

    :cond_37
    const/4 v4, 0x0

    .line 163
    :goto_2d
    aput v4, v6, v3

    if-ne v3, v0, :cond_39

    const/4 v4, 0x1

    .line 164
    aput v4, v6, v3

    const/4 v5, -0x1

    add-int/2addr v7, v5

    if-lez v7, :cond_38

    .line 165
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 166
    invoke-virtual {v9}, LY/q;->y()I

    move-result v0

    sub-int/2addr v0, v4

    :cond_38
    :goto_2e
    move-object v4, v6

    move/from16 v27, v7

    goto :goto_2f

    :cond_39
    const/4 v5, -0x1

    goto :goto_2e

    :goto_2f
    int-to-long v6, v14

    add-long v22, v22, v6

    add-int/2addr v12, v5

    if-nez v12, :cond_3a

    if-lez v26, :cond_3a

    .line 167
    invoke-virtual/range {v21 .. v21}, LY/q;->y()I

    move-result v6

    .line 168
    invoke-virtual/range {v21 .. v21}, LY/q;->h()I

    move-result v7

    add-int/lit8 v26, v26, -0x1

    move v12, v6

    move v14, v7

    .line 169
    :cond_3a
    aget v6, v13, v3

    int-to-long v6, v6

    add-long v24, v24, v6

    add-int/lit8 v20, v20, -0x1

    const/4 v5, 0x1

    add-int/2addr v3, v5

    move/from16 v51, v2

    move-object v6, v4

    move v4, v11

    move/from16 v7, v27

    move-object/from16 v5, v28

    move/from16 v2, v30

    goto/16 :goto_28

    :cond_3b
    move/from16 v30, v2

    move v5, v4

    move-object v4, v6

    move/from16 v0, v20

    goto :goto_2a

    :goto_30
    int-to-long v3, v3

    add-long v3, v22, v3

    if-eqz v1, :cond_3d

    :goto_31
    if-lez v17, :cond_3d

    .line 170
    invoke-virtual {v1}, LY/q;->y()I

    move-result v9

    if-eqz v9, :cond_3c

    const/4 v1, 0x0

    const/4 v9, -0x1

    goto :goto_32

    .line 171
    :cond_3c
    invoke-virtual {v1}, LY/q;->h()I

    const/4 v9, -0x1

    add-int/lit8 v17, v17, -0x1

    goto :goto_31

    :cond_3d
    const/4 v9, -0x1

    const/4 v1, 0x1

    :goto_32
    if-nez v7, :cond_3f

    if-nez v12, :cond_3f

    if-nez v0, :cond_3f

    if-nez v26, :cond_3f

    move/from16 v10, v52

    if-nez v10, :cond_40

    if-nez v1, :cond_3e

    goto :goto_33

    :cond_3e
    move/from16 v17, v2

    move-object/from16 v9, v19

    goto :goto_35

    :cond_3f
    move/from16 v10, v52

    .line 172
    :cond_40
    :goto_33
    new-instance v14, Ljava/lang/StringBuilder;

    const-string v9, "Inconsistent stbl box for track "

    invoke-direct {v14, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v17, v2

    move-object/from16 v9, v19

    iget v2, v9, LP0/t;->a:I

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ": remainingSynchronizationSamples "

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", remainingSamplesAtTimestampDelta "

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", remainingSamplesInChunk "

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", remainingTimestampDeltaChanges "

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v7, v26

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", remainingSamplesAtTimestampOffset "

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    if-nez v1, :cond_41

    .line 173
    const-string v0, ", ctts invalid"

    goto :goto_34

    :cond_41
    move-object/from16 v0, v16

    :goto_34
    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 174
    invoke-static {v11, v0}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V

    :goto_35
    move/from16 v46, v5

    move-object v0, v13

    move-object v1, v15

    move/from16 v2, v17

    move-wide/from16 v73, v3

    move-object v3, v6

    move-wide/from16 v6, v73

    .line 175
    :goto_36
    sget-object v4, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    const-wide/32 v12, 0xf4240

    iget-wide v14, v9, LP0/t;->c:J

    move-wide v10, v6

    move-object/from16 v16, v4

    invoke-static/range {v10 .. v16}, LY/x;->R(JJJLjava/math/RoundingMode;)J

    move-result-wide v49

    .line 176
    iget-wide v14, v9, LP0/t;->c:J

    iget-object v5, v9, LP0/t;->i:[J

    if-nez v5, :cond_42

    .line 177
    invoke-static {v1, v14, v15}, LY/x;->Q([JJ)V

    .line 178
    new-instance v2, LP0/w;

    move-object/from16 v42, v2

    move-object/from16 v43, v9

    move-object/from16 v44, v8

    move-object/from16 v45, v0

    move-object/from16 v47, v1

    move-object/from16 v48, v3

    invoke-direct/range {v42 .. v50}, LP0/w;-><init>(LP0/t;[J[II[J[IJ)V

    move-object v1, v2

    goto/16 :goto_1d

    .line 179
    :cond_42
    array-length v10, v5

    iget v12, v9, LP0/t;->b:I

    iget-object v13, v9, LP0/t;->j:[J

    const/4 v11, 0x1

    if-ne v10, v11, :cond_47

    if-ne v12, v11, :cond_47

    array-length v10, v1

    const/4 v11, 0x2

    if-lt v10, v11, :cond_47

    .line 180
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v10, 0x0

    .line 181
    aget-wide v19, v13, v10

    .line 182
    aget-wide v16, v5, v10

    .line 183
    iget-wide v10, v9, LP0/t;->c:J

    move-wide/from16 v21, v14

    iget-wide v14, v9, LP0/t;->d:J

    move-wide/from16 v23, v10

    move-wide/from16 v10, v16

    move/from16 v17, v2

    move v2, v12

    move-object/from16 v25, v13

    move-wide/from16 v12, v23

    move/from16 v24, v2

    move-object/from16 v23, v3

    move-wide/from16 v2, v21

    move-object/from16 v16, v4

    invoke-static/range {v10 .. v16}, LY/x;->R(JJJLjava/math/RoundingMode;)J

    move-result-wide v10

    add-long v10, v19, v10

    .line 184
    array-length v12, v1

    const/4 v13, 0x1

    sub-int/2addr v12, v13

    const/4 v13, 0x0

    const/4 v14, 0x4

    .line 185
    invoke-static {v14, v13, v12}, LY/x;->i(III)I

    move-result v15

    move-object/from16 v21, v0

    .line 186
    array-length v0, v1

    sub-int/2addr v0, v14

    .line 187
    invoke-static {v0, v13, v12}, LY/x;->i(III)I

    move-result v0

    .line 188
    aget-wide v26, v1, v13

    cmp-long v12, v26, v19

    if-gtz v12, :cond_43

    aget-wide v12, v1, v15

    cmp-long v14, v19, v12

    if-gez v14, :cond_43

    aget-wide v12, v1, v0

    cmp-long v0, v12, v10

    if-gez v0, :cond_43

    cmp-long v0, v10, v6

    if-gtz v0, :cond_43

    const/4 v0, 0x1

    goto :goto_37

    :cond_43
    const/4 v0, 0x0

    :goto_37
    if-eqz v0, :cond_46

    sub-long v28, v6, v10

    sub-long v10, v19, v26

    move-object/from16 v0, v18

    .line 189
    iget v12, v0, LV/o;->D:I

    int-to-long v14, v12

    .line 190
    iget-wide v12, v9, LP0/t;->c:J

    move-wide/from16 v18, v12

    move-wide v12, v14

    move-wide/from16 v26, v14

    move-wide/from16 v14, v18

    move-object/from16 v16, v4

    invoke-static/range {v10 .. v16}, LY/x;->R(JJJLjava/math/RoundingMode;)J

    move-result-wide v14

    .line 191
    iget-wide v12, v9, LP0/t;->c:J

    move-wide/from16 v10, v28

    move-wide/from16 v18, v12

    move-wide/from16 v12, v26

    move-wide/from16 v26, v6

    move-wide v6, v14

    move-wide/from16 v14, v18

    move-object/from16 v16, v4

    invoke-static/range {v10 .. v16}, LY/x;->R(JJJLjava/math/RoundingMode;)J

    move-result-wide v10

    cmp-long v12, v6, v34

    if-nez v12, :cond_45

    cmp-long v12, v10, v34

    if-eqz v12, :cond_44

    goto :goto_39

    :cond_44
    :goto_38
    move-object/from16 v6, p1

    goto :goto_3c

    :cond_45
    :goto_39
    const-wide/32 v12, 0x7fffffff

    cmp-long v14, v6, v12

    if-gtz v14, :cond_44

    cmp-long v14, v10, v12

    if-gtz v14, :cond_44

    long-to-int v0, v6

    move-object/from16 v6, p1

    .line 192
    iput v0, v6, Lv0/u;->a:I

    long-to-int v0, v10

    .line 193
    iput v0, v6, Lv0/u;->b:I

    .line 194
    invoke-static {v1, v2, v3}, LY/x;->Q([JJ)V

    const/4 v0, 0x0

    .line 195
    aget-wide v10, v5, v0

    const-wide/32 v12, 0xf4240

    .line 196
    iget-wide v14, v9, LP0/t;->d:J

    move-object/from16 v16, v4

    invoke-static/range {v10 .. v16}, LY/x;->R(JJJLjava/math/RoundingMode;)J

    move-result-wide v49

    .line 197
    new-instance v0, LP0/w;

    move-object/from16 v42, v0

    move-object/from16 v43, v9

    move-object/from16 v44, v8

    move-object/from16 v45, v21

    move-object/from16 v47, v1

    move-object/from16 v48, v23

    invoke-direct/range {v42 .. v50}, LP0/w;-><init>(LP0/t;[J[II[J[IJ)V

    :goto_3a
    move-object v1, v0

    goto/16 :goto_1d

    :cond_46
    move-wide/from16 v26, v6

    :goto_3b
    move-object/from16 v0, v18

    goto :goto_38

    :cond_47
    move-object/from16 v21, v0

    move/from16 v17, v2

    move-object/from16 v23, v3

    move-wide/from16 v26, v6

    move/from16 v24, v12

    move-object/from16 v25, v13

    goto :goto_3b

    .line 198
    :goto_3c
    array-length v2, v5

    const/4 v3, 0x1

    if-ne v2, v3, :cond_4a

    const/4 v2, 0x0

    aget-wide v3, v5, v2

    cmp-long v7, v3, v34

    if-nez v7, :cond_49

    .line 199
    invoke-virtual/range {v25 .. v25}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 200
    aget-wide v3, v25, v2

    const/4 v0, 0x0

    .line 201
    :goto_3d
    array-length v5, v1

    if-ge v0, v5, :cond_48

    .line 202
    aget-wide v10, v1, v0

    sub-long v12, v10, v3

    .line 203
    sget-object v18, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    const-wide/32 v14, 0xf4240

    iget-wide v10, v9, LP0/t;->c:J

    move-wide/from16 v16, v10

    invoke-static/range {v12 .. v18}, LY/x;->R(JJJLjava/math/RoundingMode;)J

    move-result-wide v10

    .line 204
    aput-wide v10, v1, v0

    const/4 v5, 0x1

    add-int/2addr v0, v5

    goto :goto_3d

    :cond_48
    sub-long v10, v26, v3

    .line 205
    sget-object v16, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    const-wide/32 v12, 0xf4240

    iget-wide v14, v9, LP0/t;->c:J

    invoke-static/range {v10 .. v16}, LY/x;->R(JJJLjava/math/RoundingMode;)J

    move-result-wide v49

    .line 206
    new-instance v0, LP0/w;

    move-object/from16 v42, v0

    move-object/from16 v43, v9

    move-object/from16 v44, v8

    move-object/from16 v45, v21

    move-object/from16 v47, v1

    move-object/from16 v48, v23

    invoke-direct/range {v42 .. v50}, LP0/w;-><init>(LP0/t;[J[II[J[IJ)V

    goto :goto_3a

    :cond_49
    :goto_3e
    move/from16 v3, v24

    const/4 v4, 0x1

    goto :goto_3f

    :cond_4a
    const/4 v2, 0x0

    goto :goto_3e

    :goto_3f
    if-ne v3, v4, :cond_4b

    const/4 v4, 0x1

    goto :goto_40

    :cond_4b
    const/4 v4, 0x0

    .line 207
    :goto_40
    array-length v7, v5

    new-array v7, v7, [I

    .line 208
    array-length v10, v5

    new-array v10, v10, [I

    .line 209
    invoke-virtual/range {v25 .. v25}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    .line 210
    :goto_41
    array-length v15, v5

    if-ge v11, v15, :cond_50

    move/from16 v24, v3

    .line 211
    aget-wide v2, v25, v11

    const-wide/16 v15, -0x1

    cmp-long v18, v2, v15

    if-eqz v18, :cond_4f

    .line 212
    aget-wide v26, v5, v11

    .line 213
    sget-object v32, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    move-object v15, v5

    iget-wide v5, v9, LP0/t;->c:J

    move/from16 v16, v14

    move-object/from16 v18, v15

    iget-wide v14, v9, LP0/t;->d:J

    move-wide/from16 v28, v5

    move-wide/from16 v30, v14

    invoke-static/range {v26 .. v32}, LY/x;->R(JJJLjava/math/RoundingMode;)J

    move-result-wide v5

    const/4 v14, 0x1

    .line 214
    invoke-static {v1, v2, v3, v14}, LY/x;->e([JJZ)I

    move-result v15

    aput v15, v7, v11

    .line 215
    :goto_42
    aget v15, v7, v11

    if-ltz v15, :cond_4c

    aget v19, v23, v15

    and-int/lit8 v19, v19, 0x1

    if-nez v19, :cond_4c

    sub-int/2addr v15, v14

    .line 216
    aput v15, v7, v11

    const/4 v14, 0x1

    goto :goto_42

    :cond_4c
    add-long/2addr v2, v5

    .line 217
    invoke-static {v1, v2, v3, v4}, LY/x;->a([JJZ)I

    move-result v5

    aput v5, v10, v11

    move/from16 v6, v24

    const/4 v5, 0x2

    if-ne v6, v5, :cond_4d

    .line 218
    :goto_43
    aget v14, v10, v11

    array-length v15, v1

    const/16 v19, 0x1

    add-int/lit8 v15, v15, -0x1

    if-ge v14, v15, :cond_4d

    add-int/lit8 v14, v14, 0x1

    aget-wide v19, v1, v14

    cmp-long v15, v19, v2

    if-gtz v15, :cond_4d

    .line 219
    aput v14, v10, v11

    goto :goto_43

    .line 220
    :cond_4d
    aget v2, v10, v11

    aget v3, v7, v11

    sub-int v14, v2, v3

    add-int/2addr v14, v13

    move/from16 v15, v16

    if-eq v15, v3, :cond_4e

    const/4 v3, 0x1

    goto :goto_44

    :cond_4e
    const/4 v3, 0x0

    :goto_44
    or-int/2addr v3, v12

    move v12, v3

    move v13, v14

    move v14, v2

    :goto_45
    const/4 v2, 0x1

    goto :goto_46

    :cond_4f
    move-object/from16 v18, v5

    move v15, v14

    move/from16 v6, v24

    const/4 v5, 0x2

    goto :goto_45

    :goto_46
    add-int/2addr v11, v2

    move v3, v6

    move-object/from16 v5, v18

    const/4 v2, 0x0

    move-object/from16 v6, p1

    goto :goto_41

    :cond_50
    move-object/from16 v18, v5

    move/from16 v2, v17

    if-eq v13, v2, :cond_51

    const/4 v2, 0x1

    goto :goto_47

    :cond_51
    const/4 v2, 0x0

    :goto_47
    or-int/2addr v2, v12

    if-eqz v2, :cond_52

    .line 221
    new-array v3, v13, [J

    goto :goto_48

    :cond_52
    move-object v3, v8

    :goto_48
    if-eqz v2, :cond_53

    .line 222
    new-array v4, v13, [I

    goto :goto_49

    :cond_53
    move-object/from16 v4, v21

    :goto_49
    if-eqz v2, :cond_54

    const/16 v46, 0x0

    :cond_54
    if-eqz v2, :cond_55

    .line 223
    new-array v5, v13, [I

    goto :goto_4a

    :cond_55
    move-object/from16 v5, v23

    .line 224
    :goto_4a
    new-array v6, v13, [J

    move-object/from16 v14, v18

    move-wide/from16 v15, v34

    move/from16 v51, v46

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object/from16 v18, v0

    .line 225
    :goto_4b
    array-length v0, v14

    if-ge v11, v0, :cond_5a

    .line 226
    aget-wide v19, v25, v11

    .line 227
    aget v0, v7, v11

    move-object/from16 v17, v7

    .line 228
    aget v7, v10, v11

    if-eqz v2, :cond_56

    move-object/from16 v22, v10

    sub-int v10, v7, v0

    .line 229
    invoke-static {v8, v0, v3, v13, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object/from16 v24, v8

    move-object/from16 v8, v21

    .line 230
    invoke-static {v8, v0, v4, v13, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object/from16 v21, v3

    move-object/from16 v3, v23

    .line 231
    invoke-static {v3, v0, v5, v13, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_4c

    :cond_56
    move-object/from16 v24, v8

    move-object/from16 v22, v10

    move-object/from16 v8, v21

    move-object/from16 v21, v3

    move-object/from16 v3, v23

    :goto_4c
    move/from16 v10, v51

    :goto_4d
    if-ge v0, v7, :cond_59

    .line 232
    sget-object v23, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    const-wide/32 v28, 0xf4240

    move/from16 v33, v11

    move/from16 v36, v12

    iget-wide v11, v9, LP0/t;->d:J

    move-wide/from16 v26, v15

    move-wide/from16 v30, v11

    move-object/from16 v32, v23

    invoke-static/range {v26 .. v32}, LY/x;->R(JJJLjava/math/RoundingMode;)J

    move-result-wide v11

    .line 233
    aget-wide v26, v1, v0

    sub-long v26, v26, v19

    const-wide/32 v28, 0xf4240

    move-object/from16 v37, v14

    move-wide/from16 v38, v15

    .line 234
    iget-wide v14, v9, LP0/t;->c:J

    move-wide/from16 v30, v14

    move-object/from16 v32, v23

    invoke-static/range {v26 .. v32}, LY/x;->R(JJJLjava/math/RoundingMode;)J

    move-result-wide v14

    cmp-long v16, v14, v34

    if-gez v16, :cond_57

    const/16 v36, 0x1

    :cond_57
    add-long/2addr v11, v14

    .line 235
    aput-wide v11, v6, v13

    if-eqz v2, :cond_58

    .line 236
    aget v11, v4, v13

    if-le v11, v10, :cond_58

    .line 237
    aget v10, v8, v0

    :cond_58
    const/4 v11, 0x1

    add-int/2addr v13, v11

    add-int/2addr v0, v11

    move/from16 v11, v33

    move/from16 v12, v36

    move-object/from16 v14, v37

    move-wide/from16 v15, v38

    goto :goto_4d

    :cond_59
    move/from16 v33, v11

    move/from16 v36, v12

    move-object/from16 v37, v14

    move-wide/from16 v38, v15

    const/4 v11, 0x1

    .line 238
    aget-wide v14, v37, v33

    add-long v15, v38, v14

    add-int/lit8 v0, v33, 0x1

    move v11, v0

    move-object/from16 v23, v3

    move/from16 v51, v10

    move-object/from16 v7, v17

    move-object/from16 v3, v21

    move-object/from16 v10, v22

    move-object/from16 v14, v37

    move-object/from16 v21, v8

    move-object/from16 v8, v24

    goto/16 :goto_4b

    :cond_5a
    move-object/from16 v21, v3

    move-wide/from16 v38, v15

    .line 239
    sget-object v32, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    const-wide/32 v28, 0xf4240

    iget-wide v0, v9, LP0/t;->d:J

    move-wide/from16 v26, v38

    move-wide/from16 v30, v0

    invoke-static/range {v26 .. v32}, LY/x;->R(JJJLjava/math/RoundingMode;)J

    move-result-wide v54

    if-eqz v12, :cond_5b

    .line 240
    invoke-virtual/range {v18 .. v18}, LV/o;->a()LV/n;

    move-result-object v0

    const/4 v1, 0x1

    .line 241
    iput-boolean v1, v0, LV/n;->s:Z

    .line 242
    new-instance v1, LV/o;

    invoke-direct {v1, v0}, LV/o;-><init>(LV/n;)V

    .line 243
    new-instance v0, LP0/t;

    move-object/from16 v56, v0

    iget-object v2, v9, LP0/t;->l:[LP0/u;

    move-object/from16 v69, v2

    iget-object v2, v9, LP0/t;->i:[J

    move-object/from16 v71, v2

    iget-object v2, v9, LP0/t;->j:[J

    move-object/from16 v72, v2

    iget v2, v9, LP0/t;->a:I

    move/from16 v57, v2

    iget v2, v9, LP0/t;->b:I

    move/from16 v58, v2

    iget-wide v2, v9, LP0/t;->c:J

    move-wide/from16 v59, v2

    iget-wide v2, v9, LP0/t;->d:J

    move-wide/from16 v61, v2

    iget-wide v2, v9, LP0/t;->e:J

    move-wide/from16 v63, v2

    iget-wide v2, v9, LP0/t;->f:J

    move-wide/from16 v65, v2

    iget v2, v9, LP0/t;->h:I

    move/from16 v68, v2

    iget v2, v9, LP0/t;->k:I

    move/from16 v70, v2

    move-object/from16 v67, v1

    invoke-direct/range {v56 .. v72}, LP0/t;-><init>(IIJJJJLV/o;I[LP0/u;I[J[J)V

    move-object/from16 v48, v0

    goto :goto_4e

    :cond_5b
    move-object/from16 v48, v9

    .line 244
    :goto_4e
    new-instance v1, LP0/w;

    move-object/from16 v47, v1

    move-object/from16 v49, v21

    move-object/from16 v50, v4

    move-object/from16 v52, v6

    move-object/from16 v53, v5

    invoke-direct/range {v47 .. v55}, LP0/w;-><init>(LP0/t;[J[II[J[IJ)V

    goto/16 :goto_1d

    .line 245
    :goto_4f
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :goto_50
    add-int/lit8 v7, v40, 0x1

    move-object/from16 v1, p1

    move-object v5, v0

    const/4 v3, -0x1

    move-object/from16 v0, p0

    goto/16 :goto_0

    .line 246
    :cond_5c
    const-string v0, "Track has no sample table size information"

    const/4 v1, 0x0

    invoke-static {v1, v0}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    move-result-object v0

    throw v0

    :cond_5d
    const/4 v1, 0x0

    .line 247
    const-string v0, "Malformed sample table (stbl) missing sample description (stsd)"

    invoke-static {v1, v0}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    move-result-object v0

    throw v0

    :cond_5e
    move-object v0, v5

    return-object v0
.end method

.method public static h(LY/q;IIIIILV/j;LP0/e;I)V
    .locals 48

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move-object/from16 v3, p6

    move-object/from16 v4, p7

    const/16 v6, 0x10

    add-int/lit8 v9, v1, 0x10

    .line 1
    invoke-virtual {v0, v9}, LY/q;->G(I)V

    .line 2
    invoke-virtual {v0, v6}, LY/q;->H(I)V

    .line 3
    invoke-virtual/range {p0 .. p0}, LY/q;->A()I

    move-result v6

    .line 4
    invoke-virtual/range {p0 .. p0}, LY/q;->A()I

    move-result v9

    const/16 v11, 0x32

    .line 5
    invoke-virtual {v0, v11}, LY/q;->H(I)V

    .line 6
    iget v11, v0, LY/q;->b:I

    const v7, 0x656e6376

    move/from16 v12, p1

    if-ne v12, v7, :cond_2

    .line 7
    invoke-static {v0, v1, v2}, LP0/h;->e(LY/q;II)Landroid/util/Pair;

    move-result-object v7

    if-eqz v7, :cond_1

    .line 8
    iget-object v12, v7, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    if-nez v3, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    .line 9
    :cond_0
    iget-object v13, v7, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v13, LP0/u;

    iget-object v13, v13, LP0/u;->b:Ljava/lang/String;

    invoke-virtual {v3, v13}, LV/j;->d(Ljava/lang/String;)LV/j;

    move-result-object v3

    .line 10
    :goto_0
    iget-object v13, v4, LP0/e;->c:Ljava/lang/Object;

    check-cast v13, [LP0/u;

    iget-object v7, v7, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v7, LP0/u;

    aput-object v7, v13, p8

    .line 11
    :cond_1
    invoke-virtual {v0, v11}, LY/q;->G(I)V

    :cond_2
    const v7, 0x6d317620

    .line 12
    const-string v13, "video/3gpp"

    if-ne v12, v7, :cond_3

    .line 13
    const-string v7, "video/mpeg"

    goto :goto_1

    :cond_3
    const v7, 0x48323633

    if-ne v12, v7, :cond_4

    move-object v7, v13

    goto :goto_1

    :cond_4
    const/4 v7, 0x0

    :goto_1
    const/high16 v21, 0x3f800000    # 1.0f

    const/4 v14, 0x0

    const/16 v21, 0x0

    const/high16 v22, 0x3f800000    # 1.0f

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, -0x1

    const/16 v27, -0x1

    const/16 v28, -0x1

    const/16 v29, -0x1

    const/16 v30, -0x1

    const/16 v31, 0x8

    const/16 v32, 0x8

    const/16 v33, 0x0

    const/16 v34, 0x0

    :goto_2
    sub-int v15, v11, v1

    if-ge v15, v2, :cond_5

    .line 14
    invoke-virtual {v0, v11}, LY/q;->G(I)V

    .line 15
    iget v15, v0, LY/q;->b:I

    .line 16
    invoke-virtual/range {p0 .. p0}, LY/q;->h()I

    move-result v10

    if-nez v10, :cond_6

    .line 17
    iget v5, v0, LY/q;->b:I

    sub-int/2addr v5, v1

    if-ne v5, v2, :cond_6

    :cond_5
    move/from16 v35, v6

    move-object/from16 p8, v23

    move/from16 v2, v28

    move/from16 v23, v29

    move/from16 v13, v30

    move/from16 v28, v31

    move/from16 v29, v32

    const/4 v4, 0x0

    move-object/from16 v30, v3

    move/from16 v31, v9

    move/from16 v3, v26

    goto/16 :goto_49

    :cond_6
    if-lez v10, :cond_7

    const/4 v5, 0x1

    goto :goto_3

    :cond_7
    const/4 v5, 0x0

    .line 18
    :goto_3
    const-string v8, "childAtomSize must be positive"

    invoke-static {v8, v5}, Lv0/b;->c(Ljava/lang/String;Z)V

    .line 19
    invoke-virtual/range {p0 .. p0}, LY/q;->h()I

    move-result v5

    const v1, 0x61766343

    if-ne v5, v1, :cond_a

    if-nez v7, :cond_8

    const/4 v1, 0x1

    :goto_4
    const/4 v5, 0x0

    goto :goto_5

    :cond_8
    const/4 v1, 0x0

    goto :goto_4

    .line 20
    :goto_5
    invoke-static {v5, v1}, Lv0/b;->c(Ljava/lang/String;Z)V

    const/16 v1, 0x8

    add-int/2addr v15, v1

    .line 21
    invoke-virtual {v0, v15}, LY/q;->G(I)V

    .line 22
    invoke-static/range {p0 .. p0}, Lv0/c;->a(LY/q;)Lv0/c;

    move-result-object v1

    .line 23
    iget v5, v1, Lv0/c;->b:I

    iput v5, v4, LP0/e;->a:I

    if-nez v34, :cond_9

    .line 24
    iget v5, v1, Lv0/c;->k:F

    move/from16 v22, v5

    .line 25
    :cond_9
    iget-object v5, v1, Lv0/c;->a:Ljava/util/ArrayList;

    const-string v7, "video/avc"

    iget-object v8, v1, Lv0/c;->l:Ljava/lang/String;

    iget v15, v1, Lv0/c;->j:I

    iget v2, v1, Lv0/c;->g:I

    move/from16 v23, v2

    iget v2, v1, Lv0/c;->h:I

    move/from16 v24, v2

    iget v2, v1, Lv0/c;->i:I

    move/from16 v27, v2

    iget v2, v1, Lv0/c;->e:I

    iget v1, v1, Lv0/c;->f:I

    move/from16 v32, v1

    move-object/from16 v30, v3

    move/from16 v35, v6

    move/from16 v31, v9

    move/from16 v36, v11

    move-object/from16 p6, v13

    move/from16 v28, v23

    move/from16 v29, v24

    move/from16 v3, v26

    move/from16 v13, v27

    const/16 v1, 0x8

    const/4 v4, 0x0

    const/4 v9, 0x1

    const/4 v11, 0x2

    const/16 v17, 0xd

    const/16 v18, 0x7

    move-object/from16 v23, v5

    move-object/from16 v24, v8

    move/from16 v26, v12

    move/from16 v27, v15

    const/4 v5, -0x1

    const/4 v8, 0x3

    move v15, v2

    goto/16 :goto_48

    :cond_a
    const v1, 0x68766343

    const-string v2, "video/hevc"

    if-ne v5, v1, :cond_e

    if-nez v7, :cond_b

    const/4 v1, 0x1

    :goto_6
    const/4 v5, 0x0

    goto :goto_7

    :cond_b
    const/4 v1, 0x0

    goto :goto_6

    .line 26
    :goto_7
    invoke-static {v5, v1}, Lv0/b;->c(Ljava/lang/String;Z)V

    const/16 v1, 0x8

    add-int/2addr v15, v1

    .line 27
    invoke-virtual {v0, v15}, LY/q;->G(I)V

    const/4 v1, 0x0

    .line 28
    invoke-static {v0, v1, v5}, Lv0/v;->a(LY/q;ZLM/v;)Lv0/v;

    move-result-object v7

    .line 29
    iget v1, v7, Lv0/v;->b:I

    iput v1, v4, LP0/e;->a:I

    if-nez v34, :cond_c

    .line 30
    iget v1, v7, Lv0/v;->i:F

    move/from16 v22, v1

    .line 31
    :cond_c
    iget v1, v7, Lv0/v;->h:I

    const/4 v5, -0x1

    if-eq v1, v5, :cond_d

    move/from16 v26, v1

    .line 32
    :cond_d
    iget-object v1, v7, Lv0/v;->a:Ljava/util/List;

    iget v5, v7, Lv0/v;->j:I

    iget-object v8, v7, Lv0/v;->k:Ljava/lang/String;

    iget v14, v7, Lv0/v;->e:I

    iget v15, v7, Lv0/v;->f:I

    move-object/from16 v23, v1

    iget v1, v7, Lv0/v;->g:I

    move/from16 v24, v1

    iget v1, v7, Lv0/v;->c:I

    move/from16 v27, v1

    iget v1, v7, Lv0/v;->d:I

    iget-object v7, v7, Lv0/v;->l:LM/v;

    move/from16 v32, v1

    move-object/from16 v30, v3

    move/from16 v35, v6

    move/from16 v31, v9

    move/from16 v36, v11

    move-object/from16 p6, v13

    move/from16 v28, v14

    move/from16 v29, v15

    move/from16 v13, v24

    move/from16 v3, v26

    move/from16 v15, v27

    const/16 v1, 0x8

    const/4 v4, 0x0

    const/4 v9, 0x1

    const/4 v11, 0x2

    const/16 v17, 0xd

    const/16 v18, 0x7

    move/from16 v27, v5

    move-object v14, v7

    move-object/from16 v24, v8

    move/from16 v26, v12

    const/4 v5, -0x1

    const/4 v8, 0x3

    move-object v7, v2

    goto/16 :goto_48

    :cond_e
    const v1, 0x6c687643

    if-ne v5, v1, :cond_1a

    .line 33
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "lhvC must follow hvcC atom"

    .line 34
    invoke-static {v2, v1}, Lv0/b;->c(Ljava/lang/String;Z)V

    if-eqz v14, :cond_f

    .line 35
    iget-object v1, v14, LM/v;->g:Ljava/lang/Object;

    check-cast v1, LG1/G;

    .line 36
    invoke-virtual {v1}, Ljava/util/AbstractCollection;->size()I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_f

    const/4 v1, 0x1

    goto :goto_8

    :cond_f
    const/4 v1, 0x0

    :goto_8
    const-string v2, "must have at least two layers"

    .line 37
    invoke-static {v2, v1}, Lv0/b;->c(Ljava/lang/String;Z)V

    const/16 v1, 0x8

    add-int/2addr v15, v1

    .line 38
    invoke-virtual {v0, v15}, LY/q;->G(I)V

    .line 39
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x1

    .line 40
    invoke-static {v0, v1, v14}, Lv0/v;->a(LY/q;ZLM/v;)Lv0/v;

    move-result-object v2

    .line 41
    iget v1, v4, LP0/e;->a:I

    iget v5, v2, Lv0/v;->b:I

    if-ne v1, v5, :cond_10

    const/4 v1, 0x1

    goto :goto_9

    :cond_10
    const/4 v1, 0x0

    :goto_9
    const-string v5, "nalUnitLengthFieldLength must be same for both hvcC and lhvC atoms"

    invoke-static {v5, v1}, Lv0/b;->c(Ljava/lang/String;Z)V

    .line 42
    iget v1, v2, Lv0/v;->e:I

    const/4 v5, -0x1

    move/from16 v7, v28

    if-eq v1, v5, :cond_12

    if-ne v7, v1, :cond_11

    const/4 v1, 0x1

    goto :goto_a

    :cond_11
    const/4 v1, 0x0

    .line 43
    :goto_a
    const-string v8, "colorSpace must be the same for both views"

    invoke-static {v8, v1}, Lv0/b;->c(Ljava/lang/String;Z)V

    .line 44
    :cond_12
    iget v1, v2, Lv0/v;->f:I

    move/from16 v8, v29

    if-eq v1, v5, :cond_14

    if-ne v8, v1, :cond_13

    const/4 v1, 0x1

    goto :goto_b

    :cond_13
    const/4 v1, 0x0

    .line 45
    :goto_b
    const-string v15, "colorRange must be the same for both views"

    invoke-static {v15, v1}, Lv0/b;->c(Ljava/lang/String;Z)V

    .line 46
    :cond_14
    iget v1, v2, Lv0/v;->g:I

    if-eq v1, v5, :cond_16

    move/from16 v5, v30

    if-ne v5, v1, :cond_15

    const/4 v1, 0x1

    goto :goto_c

    :cond_15
    const/4 v1, 0x0

    .line 47
    :goto_c
    const-string v15, "colorTransfer must be the same for both views"

    invoke-static {v15, v1}, Lv0/b;->c(Ljava/lang/String;Z)V

    goto :goto_d

    :cond_16
    move/from16 v5, v30

    .line 48
    :goto_d
    iget v1, v2, Lv0/v;->c:I

    move/from16 v15, v31

    move/from16 v24, v5

    if-ne v15, v1, :cond_17

    const/4 v1, 0x1

    goto :goto_e

    :cond_17
    const/4 v1, 0x0

    :goto_e
    const-string v5, "bitdepthLuma must be the same for both views"

    invoke-static {v5, v1}, Lv0/b;->c(Ljava/lang/String;Z)V

    .line 49
    iget v1, v2, Lv0/v;->d:I

    move/from16 v5, v32

    move/from16 v28, v5

    if-ne v5, v1, :cond_18

    const/4 v1, 0x1

    goto :goto_f

    :cond_18
    const/4 v1, 0x0

    :goto_f
    const-string v5, "bitdepthChroma must be the same for both views"

    invoke-static {v5, v1}, Lv0/b;->c(Ljava/lang/String;Z)V

    move-object/from16 v1, v23

    if-eqz v1, :cond_19

    .line 50
    invoke-static {}, LG1/G;->h()LG1/D;

    move-result-object v5

    .line 51
    invoke-virtual {v5, v1}, LG1/A;->d(Ljava/util/List;)V

    .line 52
    iget-object v1, v2, Lv0/v;->a:Ljava/util/List;

    invoke-virtual {v5, v1}, LG1/A;->d(Ljava/util/List;)V

    .line 53
    invoke-virtual {v5}, LG1/D;->g()LG1/Y;

    move-result-object v23

    .line 54
    const-string v1, "video/mv-hevc"

    iget-object v2, v2, Lv0/v;->k:Ljava/lang/String;

    move-object/from16 v30, v3

    move/from16 v35, v6

    move/from16 v29, v8

    move/from16 v31, v9

    move/from16 v36, v11

    move-object/from16 p6, v13

    move/from16 v13, v24

    move/from16 v3, v26

    move/from16 v32, v28

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/4 v8, 0x3

    const/4 v9, 0x1

    const/4 v11, 0x2

    const/16 v17, 0xd

    const/16 v18, 0x7

    move-object/from16 v24, v2

    move/from16 v28, v7

    move/from16 v26, v12

    move-object v7, v1

    const/16 v1, 0x8

    goto/16 :goto_48

    .line 55
    :cond_19
    const-string v0, "initializationData must be already set from hvcC atom"

    const/4 v1, 0x0

    invoke-static {v1, v0}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    move-result-object v0

    throw v0

    :cond_1a
    move-object/from16 p6, v13

    move-object/from16 v1, v23

    move/from16 v2, v28

    move/from16 v23, v29

    move/from16 v13, v30

    move/from16 v28, v31

    move/from16 v29, v32

    const v4, 0x76657875

    if-ne v5, v4, :cond_2a

    const/16 v4, 0x8

    add-int/lit8 v5, v15, 0x8

    .line 56
    invoke-virtual {v0, v5}, LY/q;->G(I)V

    .line 57
    iget v4, v0, LY/q;->b:I

    move-object/from16 v30, v3

    const/4 v5, 0x0

    :goto_10
    sub-int v3, v4, v15

    if-ge v3, v10, :cond_23

    .line 58
    invoke-virtual {v0, v4}, LY/q;->G(I)V

    .line 59
    invoke-virtual/range {p0 .. p0}, LY/q;->h()I

    move-result v3

    move-object/from16 p8, v1

    if-lez v3, :cond_1b

    const/4 v1, 0x1

    goto :goto_11

    :cond_1b
    const/4 v1, 0x0

    .line 60
    :goto_11
    invoke-static {v8, v1}, Lv0/b;->c(Ljava/lang/String;Z)V

    .line 61
    invoke-virtual/range {p0 .. p0}, LY/q;->h()I

    move-result v1

    move/from16 v31, v9

    const v9, 0x65796573

    if-ne v1, v9, :cond_22

    const/16 v1, 0x8

    add-int/lit8 v5, v4, 0x8

    .line 62
    invoke-virtual {v0, v5}, LY/q;->G(I)V

    .line 63
    iget v1, v0, LY/q;->b:I

    :goto_12
    sub-int v5, v1, v4

    if-ge v5, v3, :cond_21

    .line 64
    invoke-virtual {v0, v1}, LY/q;->G(I)V

    .line 65
    invoke-virtual/range {p0 .. p0}, LY/q;->h()I

    move-result v5

    if-lez v5, :cond_1c

    const/4 v9, 0x1

    goto :goto_13

    :cond_1c
    const/4 v9, 0x0

    .line 66
    :goto_13
    invoke-static {v8, v9}, Lv0/b;->c(Ljava/lang/String;Z)V

    .line 67
    invoke-virtual/range {p0 .. p0}, LY/q;->h()I

    move-result v9

    move-object/from16 v32, v8

    const v8, 0x73747269

    if-ne v9, v8, :cond_20

    const/4 v8, 0x4

    .line 68
    invoke-virtual {v0, v8}, LY/q;->H(I)V

    .line 69
    invoke-virtual/range {p0 .. p0}, LY/q;->u()I

    move-result v1

    .line 70
    new-instance v5, LE/d;

    new-instance v8, LP0/d;

    move/from16 v35, v6

    const/4 v9, 0x1

    and-int/lit8 v6, v1, 0x1

    move/from16 v36, v11

    if-ne v6, v9, :cond_1d

    const/4 v6, 0x1

    :goto_14
    const/4 v9, 0x2

    goto :goto_15

    :cond_1d
    const/4 v6, 0x0

    goto :goto_14

    :goto_15
    and-int/lit8 v11, v1, 0x2

    if-ne v11, v9, :cond_1e

    const/4 v9, 0x1

    :goto_16
    const/16 v11, 0x8

    goto :goto_17

    :cond_1e
    const/4 v9, 0x0

    goto :goto_16

    :goto_17
    and-int/2addr v1, v11

    if-ne v1, v11, :cond_1f

    const/4 v1, 0x1

    goto :goto_18

    :cond_1f
    const/4 v1, 0x0

    .line 71
    :goto_18
    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 72
    iput-boolean v6, v8, LP0/d;->a:Z

    .line 73
    iput-boolean v9, v8, LP0/d;->b:Z

    .line 74
    iput-boolean v1, v8, LP0/d;->c:Z

    const/16 v1, 0xc

    .line 75
    invoke-direct {v5, v1, v8}, LE/d;-><init>(ILjava/lang/Object;)V

    goto :goto_19

    :cond_20
    move/from16 v35, v6

    move/from16 v36, v11

    add-int/2addr v1, v5

    move-object/from16 v8, v32

    goto :goto_12

    :cond_21
    move/from16 v35, v6

    move-object/from16 v32, v8

    move/from16 v36, v11

    const/4 v5, 0x0

    goto :goto_19

    :cond_22
    move/from16 v35, v6

    move-object/from16 v32, v8

    move/from16 v36, v11

    :goto_19
    add-int/2addr v4, v3

    move-object/from16 v1, p8

    move/from16 v9, v31

    move-object/from16 v8, v32

    move/from16 v6, v35

    move/from16 v11, v36

    goto/16 :goto_10

    :cond_23
    move-object/from16 p8, v1

    move/from16 v35, v6

    move/from16 v31, v9

    move/from16 v36, v11

    if-nez v5, :cond_24

    const/4 v1, 0x0

    goto :goto_1a

    .line 76
    :cond_24
    new-instance v1, LE/d;

    const/16 v3, 0xd

    invoke-direct {v1, v3, v5}, LE/d;-><init>(ILjava/lang/Object;)V

    :goto_1a
    if-eqz v1, :cond_26

    .line 77
    iget-object v1, v1, LE/d;->h:Ljava/lang/Object;

    check-cast v1, LE/d;

    .line 78
    iget-object v1, v1, LE/d;->h:Ljava/lang/Object;

    check-cast v1, LP0/d;

    if-eqz v14, :cond_27

    iget-object v3, v14, LM/v;->g:Ljava/lang/Object;

    check-cast v3, LG1/G;

    invoke-virtual {v3}, Ljava/util/AbstractCollection;->size()I

    move-result v3

    const/4 v4, 0x2

    if-lt v3, v4, :cond_27

    .line 79
    iget-boolean v3, v1, LP0/d;->a:Z

    if-eqz v3, :cond_25

    .line 80
    iget-boolean v3, v1, LP0/d;->b:Z

    if-eqz v3, :cond_25

    const/4 v3, 0x1

    goto :goto_1b

    :cond_25
    const/4 v3, 0x0

    .line 81
    :goto_1b
    const-string v4, "both eye views must be marked as available"

    .line 82
    invoke-static {v4, v3}, Lv0/b;->c(Ljava/lang/String;Z)V

    .line 83
    iget-boolean v1, v1, LP0/d;->c:Z

    const/4 v3, 0x1

    xor-int/2addr v1, v3

    const-string v3, "for MV-HEVC, eye_views_reversed must be set to false"

    .line 84
    invoke-static {v3, v1}, Lv0/b;->c(Ljava/lang/String;Z)V

    :cond_26
    move/from16 v3, v26

    goto :goto_1d

    :cond_27
    move/from16 v3, v26

    const/4 v4, -0x1

    if-ne v3, v4, :cond_29

    .line 85
    iget-boolean v1, v1, LP0/d;->c:Z

    if-eqz v1, :cond_28

    const/4 v1, 0x5

    goto :goto_1c

    :cond_28
    const/4 v1, 0x4

    :goto_1c
    move/from16 v26, v1

    goto :goto_1e

    :cond_29
    :goto_1d
    move/from16 v26, v3

    :goto_1e
    move/from16 v3, v26

    move/from16 v15, v28

    move/from16 v32, v29

    const/16 v1, 0x8

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/4 v8, 0x3

    const/4 v9, 0x1

    const/4 v11, 0x2

    const/16 v17, 0xd

    const/16 v18, 0x7

    move/from16 v28, v2

    move/from16 v26, v12

    :goto_1f
    move/from16 v29, v23

    move-object/from16 v23, p8

    goto/16 :goto_48

    :cond_2a
    move-object/from16 p8, v1

    move-object/from16 v30, v3

    move/from16 v35, v6

    move/from16 v31, v9

    move/from16 v36, v11

    move/from16 v3, v26

    const v1, 0x64766343

    if-eq v5, v1, :cond_2b

    const v1, 0x64767643

    if-ne v5, v1, :cond_2c

    :cond_2b
    move/from16 v26, v12

    move-object/from16 v32, v14

    const/16 v1, 0x8

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/4 v8, 0x3

    const/4 v9, 0x1

    const/4 v11, 0x2

    const/16 v17, 0xd

    const/16 v18, 0x7

    goto/16 :goto_47

    :cond_2c
    const v1, 0x76706343

    if-ne v5, v1, :cond_32

    if-nez v7, :cond_2d

    const/4 v1, 0x1

    :goto_20
    const/4 v2, 0x0

    goto :goto_21

    :cond_2d
    const/4 v1, 0x0

    goto :goto_20

    .line 86
    :goto_21
    invoke-static {v2, v1}, Lv0/b;->c(Ljava/lang/String;Z)V

    const v1, 0x76703038

    .line 87
    const-string v2, "video/x-vnd.on2.vp9"

    if-ne v12, v1, :cond_2e

    const-string v1, "video/x-vnd.on2.vp8"

    :goto_22
    const/16 v4, 0xc

    goto :goto_23

    :cond_2e
    move-object v1, v2

    goto :goto_22

    :goto_23
    add-int/2addr v15, v4

    .line 88
    invoke-virtual {v0, v15}, LY/q;->G(I)V

    .line 89
    invoke-virtual/range {p0 .. p0}, LY/q;->u()I

    move-result v4

    int-to-byte v4, v4

    .line 90
    invoke-virtual/range {p0 .. p0}, LY/q;->u()I

    move-result v5

    int-to-byte v5, v5

    .line 91
    invoke-virtual/range {p0 .. p0}, LY/q;->u()I

    move-result v6

    const/4 v7, 0x4

    shr-int/lit8 v8, v6, 0x4

    const/4 v7, 0x1

    shr-int/lit8 v9, v6, 0x1

    const/4 v11, 0x7

    and-int/2addr v9, v11

    int-to-byte v9, v9

    .line 92
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2f

    int-to-byte v2, v8

    .line 93
    sget-object v11, LY/a;->a:[B

    const/16 v11, 0xc

    .line 94
    new-array v13, v11, [B

    const/4 v11, 0x0

    aput-byte v7, v13, v11

    aput-byte v7, v13, v7

    const/4 v11, 0x2

    aput-byte v4, v13, v11

    const/4 v4, 0x3

    aput-byte v11, v13, v4

    const/4 v11, 0x4

    aput-byte v7, v13, v11

    const/4 v15, 0x5

    aput-byte v5, v13, v15

    const/4 v5, 0x6

    aput-byte v4, v13, v5

    const/4 v4, 0x7

    aput-byte v7, v13, v4

    const/16 v4, 0x8

    aput-byte v2, v13, v4

    const/16 v2, 0x9

    aput-byte v11, v13, v2

    const/16 v4, 0xa

    aput-byte v7, v13, v4

    const/16 v2, 0xb

    aput-byte v9, v13, v2

    invoke-static {v13}, LG1/G;->o(Ljava/lang/Object;)LG1/Y;

    move-result-object v23

    goto :goto_24

    :cond_2f
    const/16 v4, 0xa

    move-object/from16 v23, p8

    :goto_24
    and-int/lit8 v2, v6, 0x1

    if-eqz v2, :cond_30

    const/4 v2, 0x1

    goto :goto_25

    :cond_30
    const/4 v2, 0x0

    .line 95
    :goto_25
    invoke-virtual/range {p0 .. p0}, LY/q;->u()I

    move-result v5

    .line 96
    invoke-virtual/range {p0 .. p0}, LY/q;->u()I

    move-result v6

    .line 97
    invoke-static {v5}, LV/f;->f(I)I

    move-result v28

    if-eqz v2, :cond_31

    const/4 v2, 0x1

    goto :goto_26

    :cond_31
    const/4 v2, 0x2

    .line 98
    :goto_26
    invoke-static {v6}, LV/f;->g(I)I

    move-result v5

    move-object v7, v1

    move/from16 v29, v2

    move v13, v5

    move v15, v8

    move/from16 v32, v15

    move/from16 v26, v12

    const/16 v1, 0x8

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/4 v8, 0x3

    const/4 v9, 0x1

    const/4 v11, 0x2

    const/16 v17, 0xd

    const/16 v18, 0x7

    goto/16 :goto_48

    :cond_32
    const/16 v4, 0xa

    const v1, 0x61763143

    .line 99
    const-string v6, "BoxParsers"

    if-ne v5, v1, :cond_4c

    const/16 v1, 0x8

    add-int/lit8 v2, v10, -0x8

    .line 100
    new-array v5, v2, [B

    const/4 v8, 0x0

    .line 101
    invoke-virtual {v0, v5, v8, v2}, LY/q;->f([BII)V

    .line 102
    invoke-static {v5}, LG1/G;->o(Ljava/lang/Object;)LG1/Y;

    move-result-object v23

    add-int/2addr v15, v1

    .line 103
    invoke-virtual {v0, v15}, LY/q;->G(I)V

    .line 104
    new-instance v1, LT0/f;

    .line 105
    iget-object v2, v0, LY/q;->a:[B

    .line 106
    array-length v5, v2

    invoke-direct {v1, v2, v5}, LT0/f;-><init>([BI)V

    .line 107
    iget v2, v0, LY/q;->b:I

    const/16 v5, 0x8

    mul-int/lit8 v2, v2, 0x8

    .line 108
    invoke-virtual {v1, v2}, LT0/f;->r(I)V

    const/4 v2, 0x1

    .line 109
    invoke-virtual {v1, v2}, LT0/f;->v(I)V

    const/4 v2, 0x3

    .line 110
    invoke-virtual {v1, v2}, LT0/f;->i(I)I

    move-result v5

    const/4 v9, 0x6

    .line 111
    invoke-virtual {v1, v9}, LT0/f;->u(I)V

    .line 112
    invoke-virtual {v1}, LT0/f;->h()Z

    move-result v2

    .line 113
    invoke-virtual {v1}, LT0/f;->h()Z

    move-result v7

    const/16 v40, -0x1

    const/4 v11, 0x2

    if-ne v5, v11, :cond_35

    if-eqz v2, :cond_35

    if-eqz v7, :cond_33

    const/16 v2, 0xc

    goto :goto_27

    :cond_33
    const/16 v2, 0xa

    :goto_27
    if-eqz v7, :cond_34

    const/16 v5, 0xc

    goto :goto_28

    :cond_34
    const/16 v5, 0xa

    :goto_28
    move/from16 v45, v2

    move/from16 v46, v5

    :goto_29
    const/16 v2, 0xd

    goto :goto_2c

    :cond_35
    if-gt v5, v11, :cond_38

    if-eqz v2, :cond_36

    const/16 v5, 0xa

    goto :goto_2a

    :cond_36
    const/16 v5, 0x8

    :goto_2a
    if-eqz v2, :cond_37

    const/16 v2, 0xa

    goto :goto_2b

    :cond_37
    const/16 v2, 0x8

    :goto_2b
    move/from16 v46, v2

    move/from16 v45, v5

    goto :goto_29

    :cond_38
    const/16 v2, 0xd

    const/16 v45, -0x1

    const/16 v46, -0x1

    .line 114
    :goto_2c
    invoke-virtual {v1, v2}, LT0/f;->u(I)V

    .line 115
    invoke-virtual {v1}, LT0/f;->t()V

    const/4 v2, 0x4

    .line 116
    invoke-virtual {v1, v2}, LT0/f;->i(I)I

    move-result v5

    const/16 v47, 0x0

    const/4 v2, 0x1

    if-eq v5, v2, :cond_39

    .line 117
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unsupported obu_type: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1}, LY/l;->r(Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    new-instance v1, LV/f;

    move-object/from16 v37, v1

    move/from16 v38, v40

    move/from16 v39, v40

    move/from16 v41, v45

    move/from16 v42, v46

    move-object/from16 v43, v47

    invoke-direct/range {v37 .. v43}, LV/f;-><init>(IIIII[B)V

    :goto_2d
    const/4 v6, 0x4

    const/16 v7, 0xc

    const/4 v11, 0x5

    const/16 v13, 0xd

    goto/16 :goto_36

    .line 119
    :cond_39
    invoke-virtual {v1}, LT0/f;->h()Z

    move-result v2

    if-eqz v2, :cond_3a

    .line 120
    const-string v1, "Unsupported obu_extension_flag"

    invoke-static {v6, v1}, LY/l;->r(Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    new-instance v1, LV/f;

    move-object/from16 v37, v1

    move/from16 v38, v40

    move/from16 v39, v40

    move/from16 v41, v45

    move/from16 v42, v46

    move-object/from16 v43, v47

    invoke-direct/range {v37 .. v43}, LV/f;-><init>(IIIII[B)V

    goto :goto_2d

    .line 122
    :cond_3a
    invoke-virtual {v1}, LT0/f;->h()Z

    move-result v2

    .line 123
    invoke-virtual {v1}, LT0/f;->t()V

    if-eqz v2, :cond_3b

    const/16 v2, 0x8

    .line 124
    invoke-virtual {v1, v2}, LT0/f;->i(I)I

    move-result v5

    const/16 v2, 0x7f

    if-le v5, v2, :cond_3b

    .line 125
    const-string v1, "Excessive obu_size"

    invoke-static {v6, v1}, LY/l;->r(Ljava/lang/String;Ljava/lang/String;)V

    .line 126
    new-instance v1, LV/f;

    move-object/from16 v37, v1

    move/from16 v38, v40

    move/from16 v39, v40

    move/from16 v41, v45

    move/from16 v42, v46

    move-object/from16 v43, v47

    invoke-direct/range {v37 .. v43}, LV/f;-><init>(IIIII[B)V

    goto :goto_2d

    :cond_3b
    const/4 v2, 0x3

    .line 127
    invoke-virtual {v1, v2}, LT0/f;->i(I)I

    move-result v5

    .line 128
    invoke-virtual {v1}, LT0/f;->t()V

    .line 129
    invoke-virtual {v1}, LT0/f;->h()Z

    move-result v2

    if-eqz v2, :cond_3c

    .line 130
    const-string v1, "Unsupported reduced_still_picture_header"

    invoke-static {v6, v1}, LY/l;->r(Ljava/lang/String;Ljava/lang/String;)V

    .line 131
    new-instance v1, LV/f;

    move-object/from16 v37, v1

    move/from16 v38, v40

    move/from16 v39, v40

    move/from16 v41, v45

    move/from16 v42, v46

    move-object/from16 v43, v47

    invoke-direct/range {v37 .. v43}, LV/f;-><init>(IIIII[B)V

    goto :goto_2d

    .line 132
    :cond_3c
    invoke-virtual {v1}, LT0/f;->h()Z

    move-result v2

    if-eqz v2, :cond_3d

    .line 133
    const-string v1, "Unsupported timing_info_present_flag"

    invoke-static {v6, v1}, LY/l;->r(Ljava/lang/String;Ljava/lang/String;)V

    .line 134
    new-instance v1, LV/f;

    move-object/from16 v37, v1

    move/from16 v38, v40

    move/from16 v39, v40

    move/from16 v41, v45

    move/from16 v42, v46

    move-object/from16 v43, v47

    invoke-direct/range {v37 .. v43}, LV/f;-><init>(IIIII[B)V

    goto/16 :goto_2d

    .line 135
    :cond_3d
    invoke-virtual {v1}, LT0/f;->h()Z

    move-result v2

    if-eqz v2, :cond_3e

    .line 136
    const-string v1, "Unsupported initial_display_delay_present_flag"

    invoke-static {v6, v1}, LY/l;->r(Ljava/lang/String;Ljava/lang/String;)V

    .line 137
    new-instance v1, LV/f;

    move-object/from16 v37, v1

    move/from16 v38, v40

    move/from16 v39, v40

    move/from16 v41, v45

    move/from16 v42, v46

    move-object/from16 v43, v47

    invoke-direct/range {v37 .. v43}, LV/f;-><init>(IIIII[B)V

    goto/16 :goto_2d

    :cond_3e
    const/4 v11, 0x5

    .line 138
    invoke-virtual {v1, v11}, LT0/f;->i(I)I

    move-result v2

    const/4 v6, 0x0

    :goto_2e
    if-gt v6, v2, :cond_40

    const/16 v7, 0xc

    .line 139
    invoke-virtual {v1, v7}, LT0/f;->u(I)V

    .line 140
    invoke-virtual {v1, v11}, LT0/f;->i(I)I

    move-result v13

    const/4 v15, 0x7

    if-le v13, v15, :cond_3f

    .line 141
    invoke-virtual {v1}, LT0/f;->t()V

    :cond_3f
    const/4 v13, 0x1

    add-int/2addr v6, v13

    goto :goto_2e

    :cond_40
    const/4 v6, 0x4

    const/16 v7, 0xc

    const/4 v13, 0x1

    .line 142
    invoke-virtual {v1, v6}, LT0/f;->i(I)I

    move-result v2

    .line 143
    invoke-virtual {v1, v6}, LT0/f;->i(I)I

    move-result v15

    add-int/2addr v2, v13

    .line 144
    invoke-virtual {v1, v2}, LT0/f;->u(I)V

    add-int/2addr v15, v13

    .line 145
    invoke-virtual {v1, v15}, LT0/f;->u(I)V

    .line 146
    invoke-virtual {v1}, LT0/f;->h()Z

    move-result v2

    if-eqz v2, :cond_41

    const/4 v2, 0x7

    .line 147
    invoke-virtual {v1, v2}, LT0/f;->u(I)V

    goto :goto_2f

    :cond_41
    const/4 v2, 0x7

    .line 148
    :goto_2f
    invoke-virtual {v1, v2}, LT0/f;->u(I)V

    .line 149
    invoke-virtual {v1}, LT0/f;->h()Z

    move-result v13

    if-eqz v13, :cond_42

    const/4 v15, 0x2

    .line 150
    invoke-virtual {v1, v15}, LT0/f;->u(I)V

    .line 151
    :cond_42
    invoke-virtual {v1}, LT0/f;->h()Z

    move-result v15

    if-eqz v15, :cond_43

    const/4 v15, 0x1

    const/16 v16, 0x2

    goto :goto_30

    :cond_43
    const/4 v15, 0x1

    .line 152
    invoke-virtual {v1, v15}, LT0/f;->i(I)I

    move-result v16

    :goto_30
    if-lez v16, :cond_44

    .line 153
    invoke-virtual {v1}, LT0/f;->h()Z

    move-result v16

    if-nez v16, :cond_44

    .line 154
    invoke-virtual {v1, v15}, LT0/f;->u(I)V

    :cond_44
    if-eqz v13, :cond_45

    const/4 v13, 0x3

    .line 155
    invoke-virtual {v1, v13}, LT0/f;->u(I)V

    goto :goto_31

    :cond_45
    const/4 v13, 0x3

    .line 156
    :goto_31
    invoke-virtual {v1, v13}, LT0/f;->u(I)V

    .line 157
    invoke-virtual {v1}, LT0/f;->h()Z

    move-result v13

    const/4 v15, 0x2

    if-ne v5, v15, :cond_46

    if-eqz v13, :cond_46

    .line 158
    invoke-virtual {v1}, LT0/f;->t()V

    :cond_46
    const/4 v13, 0x1

    if-eq v5, v13, :cond_47

    .line 159
    invoke-virtual {v1}, LT0/f;->h()Z

    move-result v5

    if-eqz v5, :cond_47

    const/4 v5, 0x1

    goto :goto_32

    :cond_47
    const/4 v5, 0x0

    .line 160
    :goto_32
    invoke-virtual {v1}, LT0/f;->h()Z

    move-result v13

    if-eqz v13, :cond_4b

    const/16 v13, 0x8

    .line 161
    invoke-virtual {v1, v13}, LT0/f;->i(I)I

    move-result v15

    .line 162
    invoke-virtual {v1, v13}, LT0/f;->i(I)I

    move-result v2

    .line 163
    invoke-virtual {v1, v13}, LT0/f;->i(I)I

    move-result v16

    if-nez v5, :cond_48

    const/4 v5, 0x1

    const/16 v13, 0xd

    if-ne v15, v5, :cond_49

    if-ne v2, v13, :cond_49

    if-nez v16, :cond_49

    const/4 v1, 0x1

    goto :goto_33

    :cond_48
    const/4 v5, 0x1

    const/16 v13, 0xd

    .line 164
    :cond_49
    invoke-virtual {v1, v5}, LT0/f;->i(I)I

    move-result v20

    move/from16 v1, v20

    .line 165
    :goto_33
    invoke-static {v15}, LV/f;->f(I)I

    move-result v40

    if-ne v1, v5, :cond_4a

    const/4 v1, 0x1

    goto :goto_34

    :cond_4a
    const/4 v1, 0x2

    .line 166
    :goto_34
    invoke-static {v2}, LV/f;->g(I)I

    move-result v2

    move/from16 v43, v1

    move/from16 v44, v2

    move/from16 v42, v40

    goto :goto_35

    :cond_4b
    const/16 v13, 0xd

    const/16 v42, -0x1

    const/16 v43, -0x1

    const/16 v44, -0x1

    .line 167
    :goto_35
    new-instance v1, LV/f;

    move-object/from16 v41, v1

    invoke-direct/range {v41 .. v47}, LV/f;-><init>(IIIII[B)V

    .line 168
    :goto_36
    const-string v2, "video/av01"

    iget v5, v1, LV/f;->e:I

    iget v15, v1, LV/f;->f:I

    iget v4, v1, LV/f;->a:I

    iget v6, v1, LV/f;->b:I

    iget v1, v1, LV/f;->c:I

    move v13, v1

    move-object v7, v2

    move/from16 v28, v4

    move/from16 v29, v6

    move/from16 v26, v12

    move/from16 v32, v15

    const/16 v1, 0x8

    const/4 v4, 0x0

    const/4 v8, 0x3

    const/4 v9, 0x1

    const/4 v11, 0x2

    const/16 v17, 0xd

    const/16 v18, 0x7

    move v15, v5

    :goto_37
    const/4 v5, -0x1

    goto/16 :goto_48

    :cond_4c
    const/16 v4, 0xc

    const/4 v8, 0x0

    const/4 v9, 0x6

    const/4 v11, 0x5

    const/16 v17, 0xd

    const/16 v18, 0x7

    const v1, 0x636c6c69

    const/16 v19, 0x19

    if-ne v5, v1, :cond_4e

    if-nez v21, :cond_4d

    .line 169
    invoke-static/range {v19 .. v19}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v5, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v5}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v21

    :cond_4d
    move-object/from16 v1, v21

    const/16 v5, 0x15

    .line 170
    invoke-virtual {v1, v5}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 171
    invoke-virtual/range {p0 .. p0}, LY/q;->r()S

    move-result v5

    invoke-virtual {v1, v5}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 172
    invoke-virtual/range {p0 .. p0}, LY/q;->r()S

    move-result v5

    invoke-virtual {v1, v5}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-object/from16 v21, v1

    move/from16 v26, v12

    move/from16 v15, v28

    move/from16 v32, v29

    const/16 v1, 0x8

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/4 v8, 0x3

    const/4 v9, 0x1

    const/4 v11, 0x2

    move/from16 v28, v2

    goto/16 :goto_1f

    :cond_4e
    const v1, 0x6d646376

    if-ne v5, v1, :cond_50

    if-nez v21, :cond_4f

    .line 173
    invoke-static/range {v19 .. v19}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v5, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v5}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v21

    :cond_4f
    move-object/from16 v1, v21

    .line 174
    invoke-virtual/range {p0 .. p0}, LY/q;->r()S

    move-result v5

    .line 175
    invoke-virtual/range {p0 .. p0}, LY/q;->r()S

    move-result v6

    .line 176
    invoke-virtual/range {p0 .. p0}, LY/q;->r()S

    move-result v15

    .line 177
    invoke-virtual/range {p0 .. p0}, LY/q;->r()S

    move-result v4

    .line 178
    invoke-virtual/range {p0 .. p0}, LY/q;->r()S

    move-result v8

    .line 179
    invoke-virtual/range {p0 .. p0}, LY/q;->r()S

    move-result v9

    .line 180
    invoke-virtual/range {p0 .. p0}, LY/q;->r()S

    move-result v11

    move/from16 v26, v12

    .line 181
    invoke-virtual/range {p0 .. p0}, LY/q;->r()S

    move-result v12

    .line 182
    invoke-virtual/range {p0 .. p0}, LY/q;->w()J

    move-result-wide v37

    .line 183
    invoke-virtual/range {p0 .. p0}, LY/q;->w()J

    move-result-wide v39

    move-object/from16 v32, v14

    const/4 v14, 0x1

    .line 184
    invoke-virtual {v1, v14}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 185
    invoke-virtual {v1, v8}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 186
    invoke-virtual {v1, v9}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 187
    invoke-virtual {v1, v5}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 188
    invoke-virtual {v1, v6}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 189
    invoke-virtual {v1, v15}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 190
    invoke-virtual {v1, v4}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 191
    invoke-virtual {v1, v11}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 192
    invoke-virtual {v1, v12}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    const-wide/16 v4, 0x2710

    .line 193
    div-long v8, v37, v4

    long-to-int v6, v8

    int-to-short v6, v6

    invoke-virtual {v1, v6}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 194
    div-long v4, v39, v4

    long-to-int v5, v4

    int-to-short v4, v5

    invoke-virtual {v1, v4}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-object/from16 v21, v1

    move/from16 v15, v28

    move-object/from16 v14, v32

    const/16 v1, 0x8

    const/4 v4, 0x0

    :goto_38
    const/4 v5, -0x1

    const/4 v8, 0x3

    const/4 v9, 0x1

    :goto_39
    const/4 v11, 0x2

    :goto_3a
    move/from16 v28, v2

    move/from16 v32, v29

    goto/16 :goto_1f

    :cond_50
    move/from16 v26, v12

    move-object/from16 v32, v14

    const v1, 0x64323633

    if-ne v5, v1, :cond_52

    if-nez v7, :cond_51

    const/4 v1, 0x1

    :goto_3b
    const/4 v4, 0x0

    goto :goto_3c

    :cond_51
    const/4 v1, 0x0

    goto :goto_3b

    .line 195
    :goto_3c
    invoke-static {v4, v1}, Lv0/b;->c(Ljava/lang/String;Z)V

    move-object/from16 v7, p6

    move/from16 v15, v28

    move-object/from16 v14, v32

    const/16 v1, 0x8

    goto :goto_38

    :cond_52
    const/4 v4, 0x0

    const v1, 0x65736473

    if-ne v5, v1, :cond_55

    if-nez v7, :cond_53

    const/4 v1, 0x1

    goto :goto_3d

    :cond_53
    const/4 v1, 0x0

    .line 196
    :goto_3d
    invoke-static {v4, v1}, Lv0/b;->c(Ljava/lang/String;Z)V

    .line 197
    invoke-static {v15, v0}, LP0/h;->a(ILY/q;)LP0/b;

    move-result-object v1

    .line 198
    iget-object v5, v1, LP0/b;->e:Ljava/lang/Object;

    check-cast v5, [B

    if-eqz v5, :cond_54

    .line 199
    invoke-static {v5}, LG1/G;->o(Ljava/lang/Object;)LG1/Y;

    move-result-object v5

    goto :goto_3e

    :cond_54
    move-object/from16 v5, p8

    .line 200
    :goto_3e
    iget-object v6, v1, LP0/b;->d:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    move-object/from16 v33, v1

    move-object v7, v6

    move/from16 v15, v28

    move-object/from16 v14, v32

    const/16 v1, 0x8

    const/4 v8, 0x3

    const/4 v9, 0x1

    const/4 v11, 0x2

    move/from16 v28, v2

    move/from16 v32, v29

    move/from16 v29, v23

    move-object/from16 v23, v5

    goto/16 :goto_37

    :cond_55
    const v1, 0x70617370

    if-ne v5, v1, :cond_56

    const/16 v1, 0x8

    add-int/2addr v15, v1

    .line 201
    invoke-virtual {v0, v15}, LY/q;->G(I)V

    .line 202
    invoke-virtual/range {p0 .. p0}, LY/q;->y()I

    move-result v5

    .line 203
    invoke-virtual/range {p0 .. p0}, LY/q;->y()I

    move-result v6

    int-to-float v5, v5

    int-to-float v6, v6

    div-float/2addr v5, v6

    move/from16 v22, v5

    move/from16 v15, v28

    move-object/from16 v14, v32

    const/4 v5, -0x1

    const/4 v8, 0x3

    const/4 v9, 0x1

    const/4 v11, 0x2

    const/16 v34, 0x1

    goto :goto_3a

    :cond_56
    const/16 v1, 0x8

    const v8, 0x73763364

    if-ne v5, v8, :cond_59

    add-int/lit8 v5, v15, 0x8

    :goto_3f
    sub-int v6, v5, v15

    if-ge v6, v10, :cond_58

    .line 204
    invoke-virtual {v0, v5}, LY/q;->G(I)V

    .line 205
    invoke-virtual/range {p0 .. p0}, LY/q;->h()I

    move-result v6

    .line 206
    invoke-virtual/range {p0 .. p0}, LY/q;->h()I

    move-result v8

    const v9, 0x70726f6a

    if-ne v8, v9, :cond_57

    .line 207
    iget-object v8, v0, LY/q;->a:[B

    add-int/2addr v6, v5

    .line 208
    invoke-static {v8, v5, v6}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v5

    move-object/from16 v25, v5

    goto :goto_40

    :cond_57
    add-int/2addr v5, v6

    goto :goto_3f

    :cond_58
    move-object/from16 v25, v4

    :goto_40
    move/from16 v15, v28

    move-object/from16 v14, v32

    goto/16 :goto_38

    :cond_59
    const v8, 0x73743364

    if-ne v5, v8, :cond_5f

    .line 209
    invoke-virtual/range {p0 .. p0}, LY/q;->u()I

    move-result v5

    const/4 v8, 0x3

    .line 210
    invoke-virtual {v0, v8}, LY/q;->H(I)V

    if-nez v5, :cond_5e

    .line 211
    invoke-virtual/range {p0 .. p0}, LY/q;->u()I

    move-result v5

    if-eqz v5, :cond_5d

    const/4 v9, 0x1

    if-eq v5, v9, :cond_5c

    const/4 v6, 0x2

    if-eq v5, v6, :cond_5b

    if-eq v5, v8, :cond_5a

    goto :goto_41

    :cond_5a
    const/4 v3, 0x3

    goto :goto_41

    :cond_5b
    const/4 v3, 0x2

    goto :goto_41

    :cond_5c
    const/4 v3, 0x1

    goto :goto_41

    :cond_5d
    const/4 v9, 0x1

    const/4 v3, 0x0

    goto :goto_41

    :cond_5e
    const/4 v9, 0x1

    :goto_41
    move/from16 v15, v28

    move-object/from16 v14, v32

    const/4 v5, -0x1

    goto/16 :goto_39

    :cond_5f
    const/4 v8, 0x3

    const/4 v9, 0x1

    const v11, 0x636f6c72

    if-ne v5, v11, :cond_65

    const/4 v5, -0x1

    if-ne v2, v5, :cond_61

    if-ne v13, v5, :cond_61

    .line 212
    invoke-virtual/range {p0 .. p0}, LY/q;->h()I

    move-result v11

    const v12, 0x6e636c78

    if-eq v11, v12, :cond_62

    const v12, 0x6e636c63

    if-ne v11, v12, :cond_60

    goto :goto_43

    .line 213
    :cond_60
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v14, "Unsupported color type: "

    invoke-direct {v12, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v11}, LZ/d;->c(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v6, v11}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V

    :cond_61
    :goto_42
    const/4 v11, 0x2

    goto :goto_46

    .line 214
    :cond_62
    :goto_43
    invoke-virtual/range {p0 .. p0}, LY/q;->A()I

    move-result v2

    .line 215
    invoke-virtual/range {p0 .. p0}, LY/q;->A()I

    move-result v6

    const/4 v11, 0x2

    .line 216
    invoke-virtual {v0, v11}, LY/q;->H(I)V

    const/16 v12, 0x13

    if-ne v10, v12, :cond_63

    .line 217
    invoke-virtual/range {p0 .. p0}, LY/q;->u()I

    move-result v12

    and-int/lit16 v12, v12, 0x80

    if-eqz v12, :cond_63

    const/4 v12, 0x1

    goto :goto_44

    :cond_63
    const/4 v12, 0x0

    .line 218
    :goto_44
    invoke-static {v2}, LV/f;->f(I)I

    move-result v2

    if-eqz v12, :cond_64

    const/4 v12, 0x1

    goto :goto_45

    :cond_64
    const/4 v12, 0x2

    .line 219
    :goto_45
    invoke-static {v6}, LV/f;->g(I)I

    move-result v6

    move-object/from16 v23, p8

    move v13, v6

    move/from16 v15, v28

    move-object/from16 v14, v32

    move/from16 v28, v2

    move/from16 v32, v29

    move/from16 v29, v12

    goto :goto_48

    :cond_65
    const/4 v5, -0x1

    goto :goto_42

    :cond_66
    :goto_46
    move/from16 v15, v28

    move-object/from16 v14, v32

    goto/16 :goto_3a

    .line 220
    :goto_47
    invoke-static/range {p0 .. p0}, LF1/e;->b(LY/q;)LF1/e;

    move-result-object v6

    if-eqz v6, :cond_66

    .line 221
    iget-object v6, v6, LF1/e;->h:Ljava/lang/String;

    const-string v7, "video/dolby-vision"

    move-object/from16 v24, v6

    goto :goto_46

    :goto_48
    add-int v2, v36, v10

    move/from16 v1, p2

    move-object/from16 v4, p7

    move v11, v2

    move/from16 v12, v26

    move/from16 v9, v31

    move/from16 v6, v35

    move/from16 v2, p3

    move/from16 v26, v3

    move/from16 v31, v15

    move-object/from16 v3, v30

    move/from16 v30, v13

    move-object/from16 v13, p6

    goto/16 :goto_2

    :goto_49
    if-nez v7, :cond_67

    return-void

    .line 222
    :cond_67
    new-instance v0, LV/n;

    invoke-direct {v0}, LV/n;-><init>()V

    .line 223
    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, LV/n;->a:Ljava/lang/String;

    .line 224
    invoke-static {v7}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, LV/n;->m:Ljava/lang/String;

    move-object/from16 v8, v24

    .line 225
    iput-object v8, v0, LV/n;->j:Ljava/lang/String;

    move/from16 v1, v35

    .line 226
    iput v1, v0, LV/n;->t:I

    move/from16 v1, v31

    .line 227
    iput v1, v0, LV/n;->u:I

    move/from16 v1, v22

    .line 228
    iput v1, v0, LV/n;->x:F

    move/from16 v1, p5

    .line 229
    iput v1, v0, LV/n;->w:I

    move-object/from16 v8, v25

    .line 230
    iput-object v8, v0, LV/n;->y:[B

    .line 231
    iput v3, v0, LV/n;->z:I

    move-object/from16 v8, p8

    .line 232
    iput-object v8, v0, LV/n;->p:Ljava/util/List;

    move/from16 v15, v27

    .line 233
    iput v15, v0, LV/n;->o:I

    move-object/from16 v3, v30

    .line 234
    iput-object v3, v0, LV/n;->q:LV/j;

    if-eqz v21, :cond_68

    .line 235
    invoke-virtual/range {v21 .. v21}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v8

    goto :goto_4a

    :cond_68
    move-object v8, v4

    .line 236
    :goto_4a
    new-instance v1, LV/f;

    move-object/from16 p0, v1

    move/from16 p1, v2

    move/from16 p2, v23

    move/from16 p3, v13

    move/from16 p4, v28

    move/from16 p5, v29

    move-object/from16 p6, v8

    invoke-direct/range {p0 .. p6}, LV/f;-><init>(IIIII[B)V

    .line 237
    iput-object v1, v0, LV/n;->A:LV/f;

    move-object/from16 v8, v33

    if-eqz v8, :cond_69

    .line 238
    iget-wide v1, v8, LP0/b;->b:J

    invoke-static {v1, v2}, Landroid/support/v4/media/session/b;->S(J)I

    move-result v1

    .line 239
    iput v1, v0, LV/n;->h:I

    .line 240
    iget-wide v1, v8, LP0/b;->c:J

    invoke-static {v1, v2}, Landroid/support/v4/media/session/b;->S(J)I

    move-result v1

    .line 241
    iput v1, v0, LV/n;->i:I

    .line 242
    :cond_69
    new-instance v1, LV/o;

    invoke-direct {v1, v0}, LV/o;-><init>(LV/n;)V

    move-object/from16 v0, p7

    .line 243
    iput-object v1, v0, LP0/e;->d:Ljava/lang/Object;

    return-void
.end method
