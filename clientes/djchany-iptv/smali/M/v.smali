.class public final LM/v;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LS0/j;


# instance fields
.field public g:Ljava/lang/Object;

.field public final h:Ljava/lang/Object;

.field public final i:Ljava/lang/Object;

.field public j:Ljava/lang/Object;


# direct methods
.method public constructor <init>(I)V
    .locals 0

    sparse-switch p1, :sswitch_data_0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, LM/v;->g:Ljava/lang/Object;

    .line 3
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, LM/v;->h:Ljava/lang/Object;

    .line 4
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, LM/v;->i:Ljava/lang/Object;

    return-void

    .line 5
    :sswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    new-instance p1, Ljava/util/ArrayDeque;

    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object p1, p0, LM/v;->h:Ljava/lang/Object;

    .line 7
    new-instance p1, Ljava/util/ArrayDeque;

    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object p1, p0, LM/v;->i:Ljava/lang/Object;

    .line 8
    new-instance p1, Ljava/util/ArrayDeque;

    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object p1, p0, LM/v;->j:Ljava/lang/Object;

    return-void

    .line 9
    :sswitch_1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    new-instance p1, LY/q;

    invoke-direct {p1}, LY/q;-><init>()V

    iput-object p1, p0, LM/v;->g:Ljava/lang/Object;

    .line 11
    new-instance p1, LY/q;

    invoke-direct {p1}, LY/q;-><init>()V

    iput-object p1, p0, LM/v;->h:Ljava/lang/Object;

    .line 12
    new-instance p1, LV0/a;

    invoke-direct {p1}, LV0/a;-><init>()V

    iput-object p1, p0, LM/v;->i:Ljava/lang/Object;

    return-void

    :sswitch_data_0
    .sparse-switch
        0x2 -> :sswitch_1
        0x6 -> :sswitch_0
    .end sparse-switch
.end method

.method public constructor <init>(LG1/Y;LZ/i;LZ/i;LZ/i;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    .line 41
    invoke-static {p1}, LG1/G;->j(Ljava/util/Collection;)LG1/G;

    move-result-object p1

    goto :goto_0

    :cond_0
    sget-object p1, LG1/G;->h:LG1/E;

    .line 42
    sget-object p1, LG1/Y;->k:LG1/Y;

    .line 43
    :goto_0
    iput-object p1, p0, LM/v;->g:Ljava/lang/Object;

    .line 44
    iput-object p2, p0, LM/v;->h:Ljava/lang/Object;

    .line 45
    iput-object p3, p0, LM/v;->i:Ljava/lang/Object;

    .line 46
    iput-object p4, p0, LM/v;->j:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/view/ActionMode$Callback;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, LM/v;->h:Ljava/lang/Object;

    .line 35
    iput-object p2, p0, LM/v;->g:Ljava/lang/Object;

    .line 36
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, LM/v;->i:Ljava/lang/Object;

    .line 37
    new-instance p1, Lq/i;

    const/4 p2, 0x0

    .line 38
    invoke-direct {p1, p2}, Lq/i;-><init>(I)V

    .line 39
    iput-object p1, p0, LM/v;->j:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/graphics/Typeface;LN/b;)V
    .locals 5

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, LM/v;->j:Ljava/lang/Object;

    .line 15
    iput-object p2, p0, LM/v;->g:Ljava/lang/Object;

    .line 16
    new-instance p1, LM/u;

    const/16 v0, 0x400

    invoke-direct {p1, v0}, LM/u;-><init>(I)V

    iput-object p1, p0, LM/v;->i:Ljava/lang/Object;

    const/4 p1, 0x6

    .line 17
    invoke-virtual {p2, p1}, LE/J;->a(I)I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 18
    iget v2, p2, LE/J;->a:I

    add-int/2addr v0, v2

    .line 19
    iget-object v2, p2, LE/J;->d:Ljava/lang/Object;

    check-cast v2, Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v2

    add-int/2addr v2, v0

    .line 20
    iget-object v0, p2, LE/J;->d:Ljava/lang/Object;

    check-cast v0, Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    mul-int/lit8 v0, v0, 0x2

    .line 21
    new-array v0, v0, [C

    iput-object v0, p0, LM/v;->h:Ljava/lang/Object;

    .line 22
    invoke-virtual {p2, p1}, LE/J;->a(I)I

    move-result p1

    if-eqz p1, :cond_1

    .line 23
    iget v0, p2, LE/J;->a:I

    add-int/2addr p1, v0

    .line 24
    iget-object v0, p2, LE/J;->d:Ljava/lang/Object;

    check-cast v0, Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    add-int/2addr v0, p1

    .line 25
    iget-object p1, p2, LE/J;->d:Ljava/lang/Object;

    check-cast p1, Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    const/4 p2, 0x0

    :goto_2
    if-ge p2, p1, :cond_5

    .line 26
    new-instance v0, LM/y;

    invoke-direct {v0, p0, p2}, LM/y;-><init>(LM/v;I)V

    .line 27
    invoke-virtual {v0}, LM/y;->c()LN/a;

    move-result-object v2

    const/4 v3, 0x4

    .line 28
    invoke-virtual {v2, v3}, LE/J;->a(I)I

    move-result v3

    if-eqz v3, :cond_2

    iget-object v4, v2, LE/J;->d:Ljava/lang/Object;

    check-cast v4, Ljava/nio/ByteBuffer;

    iget v2, v2, LE/J;->a:I

    add-int/2addr v3, v2

    invoke-virtual {v4, v3}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v2

    goto :goto_3

    :cond_2
    const/4 v2, 0x0

    :goto_3
    mul-int/lit8 v3, p2, 0x2

    .line 29
    iget-object v4, p0, LM/v;->h:Ljava/lang/Object;

    check-cast v4, [C

    invoke-static {v2, v4, v3}, Ljava/lang/Character;->toChars(I[CI)I

    .line 30
    invoke-virtual {v0}, LM/y;->b()I

    move-result v2

    const/4 v3, 0x1

    if-lez v2, :cond_3

    const/4 v2, 0x1

    goto :goto_4

    :cond_3
    const/4 v2, 0x0

    :goto_4
    if-eqz v2, :cond_4

    .line 31
    invoke-virtual {v0}, LM/y;->b()I

    move-result v2

    sub-int/2addr v2, v3

    iget-object v3, p0, LM/v;->i:Ljava/lang/Object;

    check-cast v3, LM/u;

    invoke-virtual {v3, v0, v1, v2}, LM/u;->a(LM/y;II)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_2

    .line 32
    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "invalid metadata codepoint length"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5
    return-void
.end method

.method public constructor <init>(Ln0/f0;[Z)V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, LM/v;->g:Ljava/lang/Object;

    .line 49
    iput-object p2, p0, LM/v;->h:Ljava/lang/Object;

    .line 50
    iget p1, p1, Ln0/f0;->a:I

    new-array p2, p1, [Z

    iput-object p2, p0, LM/v;->i:Ljava/lang/Object;

    .line 51
    new-array p1, p1, [Z

    iput-object p1, p0, LM/v;->j:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public B([BIILS0/i;LY/c;)V
    .locals 36

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move/from16 v1, p2

    .line 4
    .line 5
    add-int v2, v1, p3

    .line 6
    .line 7
    iget-object v3, v0, LM/v;->g:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v3, LY/q;

    .line 10
    .line 11
    move-object/from16 v4, p1

    .line 12
    .line 13
    invoke-virtual {v3, v4, v2}, LY/q;->E([BI)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {v3, v1}, LY/q;->G(I)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {v3}, LY/q;->a()I

    .line 20
    .line 21
    .line 22
    move-result v1

    .line 23
    const/16 v2, 0xff

    .line 24
    .line 25
    if-lez v1, :cond_1

    .line 26
    .line 27
    iget-object v1, v3, LY/q;->a:[B

    .line 28
    .line 29
    iget v4, v3, LY/q;->b:I

    .line 30
    .line 31
    aget-byte v1, v1, v4

    .line 32
    .line 33
    and-int/2addr v1, v2

    .line 34
    const/16 v4, 0x78

    .line 35
    .line 36
    if-ne v1, v4, :cond_1

    .line 37
    .line 38
    iget-object v1, v0, LM/v;->j:Ljava/lang/Object;

    .line 39
    .line 40
    check-cast v1, Ljava/util/zip/Inflater;

    .line 41
    .line 42
    if-nez v1, :cond_0

    .line 43
    .line 44
    new-instance v1, Ljava/util/zip/Inflater;

    .line 45
    .line 46
    invoke-direct {v1}, Ljava/util/zip/Inflater;-><init>()V

    .line 47
    .line 48
    .line 49
    iput-object v1, v0, LM/v;->j:Ljava/lang/Object;

    .line 50
    .line 51
    :cond_0
    iget-object v1, v0, LM/v;->j:Ljava/lang/Object;

    .line 52
    .line 53
    check-cast v1, Ljava/util/zip/Inflater;

    .line 54
    .line 55
    iget-object v4, v0, LM/v;->h:Ljava/lang/Object;

    .line 56
    .line 57
    check-cast v4, LY/q;

    .line 58
    .line 59
    invoke-static {v3, v4, v1}, LY/x;->F(LY/q;LY/q;Ljava/util/zip/Inflater;)Z

    .line 60
    .line 61
    .line 62
    move-result v1

    .line 63
    if-eqz v1, :cond_1

    .line 64
    .line 65
    iget-object v1, v4, LY/q;->a:[B

    .line 66
    .line 67
    iget v4, v4, LY/q;->c:I

    .line 68
    .line 69
    invoke-virtual {v3, v1, v4}, LY/q;->E([BI)V

    .line 70
    .line 71
    .line 72
    :cond_1
    iget-object v1, v0, LM/v;->i:Ljava/lang/Object;

    .line 73
    .line 74
    check-cast v1, LV0/a;

    .line 75
    .line 76
    const/4 v4, 0x0

    .line 77
    iput v4, v1, LV0/a;->d:I

    .line 78
    .line 79
    iput v4, v1, LV0/a;->e:I

    .line 80
    .line 81
    iput v4, v1, LV0/a;->f:I

    .line 82
    .line 83
    iput v4, v1, LV0/a;->g:I

    .line 84
    .line 85
    iput v4, v1, LV0/a;->h:I

    .line 86
    .line 87
    iput v4, v1, LV0/a;->i:I

    .line 88
    .line 89
    iget-object v5, v1, LV0/a;->a:LY/q;

    .line 90
    .line 91
    invoke-virtual {v5, v4}, LY/q;->D(I)V

    .line 92
    .line 93
    .line 94
    iput-boolean v4, v1, LV0/a;->c:Z

    .line 95
    .line 96
    new-instance v7, Ljava/util/ArrayList;

    .line 97
    .line 98
    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 99
    .line 100
    .line 101
    :goto_0
    invoke-virtual {v3}, LY/q;->a()I

    .line 102
    .line 103
    .line 104
    move-result v6

    .line 105
    const/4 v8, 0x3

    .line 106
    if-lt v6, v8, :cond_16

    .line 107
    .line 108
    iget v6, v3, LY/q;->c:I

    .line 109
    .line 110
    invoke-virtual {v3}, LY/q;->u()I

    .line 111
    .line 112
    .line 113
    move-result v9

    .line 114
    invoke-virtual {v3}, LY/q;->A()I

    .line 115
    .line 116
    .line 117
    move-result v10

    .line 118
    iget v11, v3, LY/q;->b:I

    .line 119
    .line 120
    add-int/2addr v11, v10

    .line 121
    if-le v11, v6, :cond_2

    .line 122
    .line 123
    invoke-virtual {v3, v6}, LY/q;->G(I)V

    .line 124
    .line 125
    .line 126
    move-object v4, v3

    .line 127
    move-object v2, v5

    .line 128
    move-object/from16 v17, v7

    .line 129
    .line 130
    const/4 v3, 0x0

    .line 131
    const/16 v6, 0xff

    .line 132
    .line 133
    const/4 v12, 0x0

    .line 134
    goto/16 :goto_c

    .line 135
    .line 136
    :cond_2
    const/16 v6, 0x80

    .line 137
    .line 138
    iget-object v13, v1, LV0/a;->b:[I

    .line 139
    .line 140
    if-eq v9, v6, :cond_c

    .line 141
    .line 142
    packed-switch v9, :pswitch_data_0

    .line 143
    .line 144
    .line 145
    :cond_3
    :goto_1
    move-object/from16 p3, v3

    .line 146
    .line 147
    move-object/from16 v16, v5

    .line 148
    .line 149
    move-object/from16 v17, v7

    .line 150
    .line 151
    const/16 v6, 0xff

    .line 152
    .line 153
    goto/16 :goto_4

    .line 154
    .line 155
    :pswitch_0
    const/16 v6, 0x13

    .line 156
    .line 157
    if-ge v10, v6, :cond_4

    .line 158
    .line 159
    goto :goto_1

    .line 160
    :cond_4
    invoke-virtual {v3}, LY/q;->A()I

    .line 161
    .line 162
    .line 163
    move-result v6

    .line 164
    iput v6, v1, LV0/a;->d:I

    .line 165
    .line 166
    invoke-virtual {v3}, LY/q;->A()I

    .line 167
    .line 168
    .line 169
    move-result v6

    .line 170
    iput v6, v1, LV0/a;->e:I

    .line 171
    .line 172
    const/16 v6, 0xb

    .line 173
    .line 174
    invoke-virtual {v3, v6}, LY/q;->H(I)V

    .line 175
    .line 176
    .line 177
    invoke-virtual {v3}, LY/q;->A()I

    .line 178
    .line 179
    .line 180
    move-result v6

    .line 181
    iput v6, v1, LV0/a;->f:I

    .line 182
    .line 183
    invoke-virtual {v3}, LY/q;->A()I

    .line 184
    .line 185
    .line 186
    move-result v6

    .line 187
    iput v6, v1, LV0/a;->g:I

    .line 188
    .line 189
    goto :goto_1

    .line 190
    :pswitch_1
    const/4 v9, 0x4

    .line 191
    if-ge v10, v9, :cond_5

    .line 192
    .line 193
    goto :goto_1

    .line 194
    :cond_5
    invoke-virtual {v3, v8}, LY/q;->H(I)V

    .line 195
    .line 196
    .line 197
    invoke-virtual {v3}, LY/q;->u()I

    .line 198
    .line 199
    .line 200
    move-result v8

    .line 201
    and-int/2addr v6, v8

    .line 202
    if-eqz v6, :cond_6

    .line 203
    .line 204
    const/4 v14, 0x1

    .line 205
    goto :goto_2

    .line 206
    :cond_6
    const/4 v14, 0x0

    .line 207
    :goto_2
    add-int/lit8 v6, v10, -0x4

    .line 208
    .line 209
    if-eqz v14, :cond_9

    .line 210
    .line 211
    const/4 v8, 0x7

    .line 212
    if-ge v6, v8, :cond_7

    .line 213
    .line 214
    goto :goto_1

    .line 215
    :cond_7
    invoke-virtual {v3}, LY/q;->x()I

    .line 216
    .line 217
    .line 218
    move-result v6

    .line 219
    if-ge v6, v9, :cond_8

    .line 220
    .line 221
    goto :goto_1

    .line 222
    :cond_8
    invoke-virtual {v3}, LY/q;->A()I

    .line 223
    .line 224
    .line 225
    move-result v8

    .line 226
    iput v8, v1, LV0/a;->h:I

    .line 227
    .line 228
    invoke-virtual {v3}, LY/q;->A()I

    .line 229
    .line 230
    .line 231
    move-result v8

    .line 232
    iput v8, v1, LV0/a;->i:I

    .line 233
    .line 234
    add-int/lit8 v6, v6, -0x4

    .line 235
    .line 236
    invoke-virtual {v5, v6}, LY/q;->D(I)V

    .line 237
    .line 238
    .line 239
    add-int/lit8 v6, v10, -0xb

    .line 240
    .line 241
    :cond_9
    iget v8, v5, LY/q;->b:I

    .line 242
    .line 243
    iget v9, v5, LY/q;->c:I

    .line 244
    .line 245
    if-ge v8, v9, :cond_3

    .line 246
    .line 247
    if-lez v6, :cond_3

    .line 248
    .line 249
    sub-int/2addr v9, v8

    .line 250
    invoke-static {v6, v9}, Ljava/lang/Math;->min(II)I

    .line 251
    .line 252
    .line 253
    move-result v6

    .line 254
    iget-object v9, v5, LY/q;->a:[B

    .line 255
    .line 256
    invoke-virtual {v3, v9, v8, v6}, LY/q;->f([BII)V

    .line 257
    .line 258
    .line 259
    add-int/2addr v8, v6

    .line 260
    invoke-virtual {v5, v8}, LY/q;->G(I)V

    .line 261
    .line 262
    .line 263
    goto :goto_1

    .line 264
    :pswitch_2
    rem-int/lit8 v8, v10, 0x5

    .line 265
    .line 266
    const/4 v9, 0x2

    .line 267
    if-eq v8, v9, :cond_a

    .line 268
    .line 269
    goto :goto_1

    .line 270
    :cond_a
    invoke-virtual {v3, v9}, LY/q;->H(I)V

    .line 271
    .line 272
    .line 273
    invoke-static {v13, v4}, Ljava/util/Arrays;->fill([II)V

    .line 274
    .line 275
    .line 276
    div-int/lit8 v10, v10, 0x5

    .line 277
    .line 278
    const/4 v8, 0x0

    .line 279
    :goto_3
    if-ge v8, v10, :cond_b

    .line 280
    .line 281
    invoke-virtual {v3}, LY/q;->u()I

    .line 282
    .line 283
    .line 284
    move-result v9

    .line 285
    invoke-virtual {v3}, LY/q;->u()I

    .line 286
    .line 287
    .line 288
    move-result v15

    .line 289
    invoke-virtual {v3}, LY/q;->u()I

    .line 290
    .line 291
    .line 292
    move-result v16

    .line 293
    invoke-virtual {v3}, LY/q;->u()I

    .line 294
    .line 295
    .line 296
    move-result v17

    .line 297
    invoke-virtual {v3}, LY/q;->u()I

    .line 298
    .line 299
    .line 300
    move-result v18

    .line 301
    int-to-double v14, v15

    .line 302
    add-int/lit8 v12, v16, -0x80

    .line 303
    .line 304
    move-object/from16 p3, v3

    .line 305
    .line 306
    int-to-double v2, v12

    .line 307
    const-wide v19, 0x3ff66e978d4fdf3bL    # 1.402

    .line 308
    .line 309
    .line 310
    .line 311
    .line 312
    mul-double v19, v19, v2

    .line 313
    .line 314
    move-object/from16 v16, v5

    .line 315
    .line 316
    add-double v4, v19, v14

    .line 317
    .line 318
    double-to-int v4, v4

    .line 319
    add-int/lit8 v5, v17, -0x80

    .line 320
    .line 321
    move-object/from16 v17, v7

    .line 322
    .line 323
    int-to-double v6, v5

    .line 324
    const-wide v20, 0x3fd60663c74fb54aL    # 0.34414

    .line 325
    .line 326
    .line 327
    .line 328
    .line 329
    mul-double v20, v20, v6

    .line 330
    .line 331
    sub-double v20, v14, v20

    .line 332
    .line 333
    const-wide v22, 0x3fe6da3c21187e7cL    # 0.71414

    .line 334
    .line 335
    .line 336
    .line 337
    .line 338
    mul-double v2, v2, v22

    .line 339
    .line 340
    sub-double v2, v20, v2

    .line 341
    .line 342
    double-to-int v2, v2

    .line 343
    const-wide v20, 0x3ffc5a1cac083127L    # 1.772

    .line 344
    .line 345
    .line 346
    .line 347
    .line 348
    mul-double v6, v6, v20

    .line 349
    .line 350
    add-double/2addr v6, v14

    .line 351
    double-to-int v3, v6

    .line 352
    shl-int/lit8 v5, v18, 0x18

    .line 353
    .line 354
    const/16 v6, 0xff

    .line 355
    .line 356
    const/4 v7, 0x0

    .line 357
    invoke-static {v4, v7, v6}, LY/x;->i(III)I

    .line 358
    .line 359
    .line 360
    move-result v4

    .line 361
    shl-int/lit8 v4, v4, 0x10

    .line 362
    .line 363
    or-int/2addr v4, v5

    .line 364
    invoke-static {v2, v7, v6}, LY/x;->i(III)I

    .line 365
    .line 366
    .line 367
    move-result v2

    .line 368
    shl-int/lit8 v2, v2, 0x8

    .line 369
    .line 370
    or-int/2addr v2, v4

    .line 371
    invoke-static {v3, v7, v6}, LY/x;->i(III)I

    .line 372
    .line 373
    .line 374
    move-result v3

    .line 375
    or-int/2addr v2, v3

    .line 376
    aput v2, v13, v9

    .line 377
    .line 378
    add-int/lit8 v8, v8, 0x1

    .line 379
    .line 380
    move-object/from16 v3, p3

    .line 381
    .line 382
    move-object/from16 v5, v16

    .line 383
    .line 384
    move-object/from16 v7, v17

    .line 385
    .line 386
    const/16 v2, 0xff

    .line 387
    .line 388
    const/4 v4, 0x0

    .line 389
    const/16 v6, 0x80

    .line 390
    .line 391
    goto :goto_3

    .line 392
    :cond_b
    move-object/from16 p3, v3

    .line 393
    .line 394
    move-object/from16 v16, v5

    .line 395
    .line 396
    move-object/from16 v17, v7

    .line 397
    .line 398
    const/4 v2, 0x1

    .line 399
    const/16 v6, 0xff

    .line 400
    .line 401
    iput-boolean v2, v1, LV0/a;->c:Z

    .line 402
    .line 403
    :goto_4
    move-object/from16 v4, p3

    .line 404
    .line 405
    move-object/from16 v2, v16

    .line 406
    .line 407
    const/4 v3, 0x0

    .line 408
    const/4 v12, 0x0

    .line 409
    goto/16 :goto_b

    .line 410
    .line 411
    :cond_c
    move-object/from16 p3, v3

    .line 412
    .line 413
    move-object/from16 v16, v5

    .line 414
    .line 415
    move-object/from16 v17, v7

    .line 416
    .line 417
    const/16 v6, 0xff

    .line 418
    .line 419
    iget v2, v1, LV0/a;->d:I

    .line 420
    .line 421
    if-eqz v2, :cond_13

    .line 422
    .line 423
    iget v2, v1, LV0/a;->e:I

    .line 424
    .line 425
    if-eqz v2, :cond_13

    .line 426
    .line 427
    iget v2, v1, LV0/a;->h:I

    .line 428
    .line 429
    if-eqz v2, :cond_13

    .line 430
    .line 431
    iget v2, v1, LV0/a;->i:I

    .line 432
    .line 433
    if-eqz v2, :cond_13

    .line 434
    .line 435
    move-object/from16 v2, v16

    .line 436
    .line 437
    iget v3, v2, LY/q;->c:I

    .line 438
    .line 439
    if-eqz v3, :cond_14

    .line 440
    .line 441
    iget v4, v2, LY/q;->b:I

    .line 442
    .line 443
    if-ne v4, v3, :cond_14

    .line 444
    .line 445
    iget-boolean v3, v1, LV0/a;->c:Z

    .line 446
    .line 447
    if-nez v3, :cond_d

    .line 448
    .line 449
    goto/16 :goto_9

    .line 450
    .line 451
    :cond_d
    const/4 v3, 0x0

    .line 452
    invoke-virtual {v2, v3}, LY/q;->G(I)V

    .line 453
    .line 454
    .line 455
    iget v3, v1, LV0/a;->h:I

    .line 456
    .line 457
    iget v4, v1, LV0/a;->i:I

    .line 458
    .line 459
    mul-int v3, v3, v4

    .line 460
    .line 461
    new-array v4, v3, [I

    .line 462
    .line 463
    const/4 v7, 0x0

    .line 464
    :cond_e
    :goto_5
    if-ge v7, v3, :cond_12

    .line 465
    .line 466
    invoke-virtual {v2}, LY/q;->u()I

    .line 467
    .line 468
    .line 469
    move-result v5

    .line 470
    if-eqz v5, :cond_f

    .line 471
    .line 472
    add-int/lit8 v8, v7, 0x1

    .line 473
    .line 474
    aget v5, v13, v5

    .line 475
    .line 476
    aput v5, v4, v7

    .line 477
    .line 478
    :goto_6
    move v7, v8

    .line 479
    goto :goto_5

    .line 480
    :cond_f
    invoke-virtual {v2}, LY/q;->u()I

    .line 481
    .line 482
    .line 483
    move-result v5

    .line 484
    if-eqz v5, :cond_e

    .line 485
    .line 486
    and-int/lit8 v8, v5, 0x40

    .line 487
    .line 488
    if-nez v8, :cond_10

    .line 489
    .line 490
    and-int/lit8 v8, v5, 0x3f

    .line 491
    .line 492
    goto :goto_7

    .line 493
    :cond_10
    and-int/lit8 v8, v5, 0x3f

    .line 494
    .line 495
    shl-int/lit8 v8, v8, 0x8

    .line 496
    .line 497
    invoke-virtual {v2}, LY/q;->u()I

    .line 498
    .line 499
    .line 500
    move-result v9

    .line 501
    or-int/2addr v8, v9

    .line 502
    :goto_7
    and-int/lit16 v5, v5, 0x80

    .line 503
    .line 504
    if-nez v5, :cond_11

    .line 505
    .line 506
    const/4 v5, 0x0

    .line 507
    aget v9, v13, v5

    .line 508
    .line 509
    goto :goto_8

    .line 510
    :cond_11
    invoke-virtual {v2}, LY/q;->u()I

    .line 511
    .line 512
    .line 513
    move-result v5

    .line 514
    aget v9, v13, v5

    .line 515
    .line 516
    :goto_8
    add-int/2addr v8, v7

    .line 517
    invoke-static {v4, v7, v8, v9}, Ljava/util/Arrays;->fill([IIII)V

    .line 518
    .line 519
    .line 520
    goto :goto_6

    .line 521
    :cond_12
    iget v3, v1, LV0/a;->h:I

    .line 522
    .line 523
    iget v5, v1, LV0/a;->i:I

    .line 524
    .line 525
    sget-object v7, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 526
    .line 527
    invoke-static {v4, v3, v5, v7}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    .line 528
    .line 529
    .line 530
    move-result-object v22

    .line 531
    iget v3, v1, LV0/a;->f:I

    .line 532
    .line 533
    int-to-float v3, v3

    .line 534
    iget v4, v1, LV0/a;->d:I

    .line 535
    .line 536
    int-to-float v4, v4

    .line 537
    div-float v26, v3, v4

    .line 538
    .line 539
    iget v3, v1, LV0/a;->g:I

    .line 540
    .line 541
    int-to-float v3, v3

    .line 542
    iget v5, v1, LV0/a;->e:I

    .line 543
    .line 544
    int-to-float v5, v5

    .line 545
    div-float v23, v3, v5

    .line 546
    .line 547
    iget v3, v1, LV0/a;->h:I

    .line 548
    .line 549
    int-to-float v3, v3

    .line 550
    div-float v30, v3, v4

    .line 551
    .line 552
    iget v3, v1, LV0/a;->i:I

    .line 553
    .line 554
    int-to-float v3, v3

    .line 555
    div-float v31, v3, v5

    .line 556
    .line 557
    new-instance v3, LX/b;

    .line 558
    .line 559
    move-object/from16 v18, v3

    .line 560
    .line 561
    const/high16 v33, -0x1000000

    .line 562
    .line 563
    const/16 v35, 0x0

    .line 564
    .line 565
    const/16 v20, 0x0

    .line 566
    .line 567
    move-object/from16 v21, v20

    .line 568
    .line 569
    move-object/from16 v19, v20

    .line 570
    .line 571
    const/16 v24, 0x0

    .line 572
    .line 573
    const/16 v25, 0x0

    .line 574
    .line 575
    const/16 v27, 0x0

    .line 576
    .line 577
    const/high16 v34, -0x80000000

    .line 578
    .line 579
    move/from16 v28, v34

    .line 580
    .line 581
    const v29, -0x800001

    .line 582
    .line 583
    .line 584
    const/16 v32, 0x0

    .line 585
    .line 586
    invoke-direct/range {v18 .. v35}, LX/b;-><init>(Ljava/lang/CharSequence;Landroid/text/Layout$Alignment;Landroid/text/Layout$Alignment;Landroid/graphics/Bitmap;FIIFIIFFFZIIF)V

    .line 587
    .line 588
    .line 589
    move-object v12, v3

    .line 590
    const/4 v3, 0x0

    .line 591
    goto :goto_a

    .line 592
    :cond_13
    move-object/from16 v2, v16

    .line 593
    .line 594
    :cond_14
    :goto_9
    const/4 v3, 0x0

    .line 595
    const/4 v12, 0x0

    .line 596
    :goto_a
    iput v3, v1, LV0/a;->d:I

    .line 597
    .line 598
    iput v3, v1, LV0/a;->e:I

    .line 599
    .line 600
    iput v3, v1, LV0/a;->f:I

    .line 601
    .line 602
    iput v3, v1, LV0/a;->g:I

    .line 603
    .line 604
    iput v3, v1, LV0/a;->h:I

    .line 605
    .line 606
    iput v3, v1, LV0/a;->i:I

    .line 607
    .line 608
    invoke-virtual {v2, v3}, LY/q;->D(I)V

    .line 609
    .line 610
    .line 611
    iput-boolean v3, v1, LV0/a;->c:Z

    .line 612
    .line 613
    move-object/from16 v4, p3

    .line 614
    .line 615
    :goto_b
    invoke-virtual {v4, v11}, LY/q;->G(I)V

    .line 616
    .line 617
    .line 618
    :goto_c
    move-object/from16 v5, v17

    .line 619
    .line 620
    if-eqz v12, :cond_15

    .line 621
    .line 622
    invoke-virtual {v5, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 623
    .line 624
    .line 625
    :cond_15
    move-object v3, v4

    .line 626
    move-object v7, v5

    .line 627
    const/4 v4, 0x0

    .line 628
    move-object v5, v2

    .line 629
    const/16 v2, 0xff

    .line 630
    .line 631
    goto/16 :goto_0

    .line 632
    .line 633
    :cond_16
    move-object v5, v7

    .line 634
    new-instance v1, LS0/a;

    .line 635
    .line 636
    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    .line 637
    .line 638
    .line 639
    .line 640
    .line 641
    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    .line 642
    .line 643
    .line 644
    .line 645
    .line 646
    move-object v6, v1

    .line 647
    invoke-direct/range {v6 .. v11}, LS0/a;-><init>(Ljava/util/List;JJ)V

    .line 648
    .line 649
    .line 650
    move-object/from16 v2, p5

    .line 651
    .line 652
    invoke-interface {v2, v1}, LY/c;->a(Ljava/lang/Object;)V

    .line 653
    .line 654
    .line 655
    return-void

    .line 656
    nop

    .line 657
    :pswitch_data_0
    .packed-switch 0x14
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public declared-synchronized a()Ljava/util/concurrent/ExecutorService;
    .locals 9

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, LM/v;->g:Ljava/lang/Object;

    .line 3
    .line 4
    check-cast v0, Ljava/util/concurrent/ThreadPoolExecutor;

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    .line 9
    .line 10
    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 11
    .line 12
    new-instance v7, Ljava/util/concurrent/SynchronousQueue;

    .line 13
    .line 14
    invoke-direct {v7}, Ljava/util/concurrent/SynchronousQueue;-><init>()V

    .line 15
    .line 16
    .line 17
    new-instance v1, Ljava/lang/StringBuilder;

    .line 18
    .line 19
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 20
    .line 21
    .line 22
    sget-object v2, Lr2/b;->g:Ljava/lang/String;

    .line 23
    .line 24
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    const-string v2, " Dispatcher"

    .line 28
    .line 29
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    .line 31
    .line 32
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    const-string v2, "name"

    .line 37
    .line 38
    invoke-static {v1, v2}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    new-instance v8, Lr2/a;

    .line 42
    .line 43
    const/4 v2, 0x0

    .line 44
    invoke-direct {v8, v1, v2}, Lr2/a;-><init>(Ljava/lang/String;Z)V

    .line 45
    .line 46
    .line 47
    const v3, 0x7fffffff

    .line 48
    .line 49
    .line 50
    const-wide/16 v4, 0x3c

    .line 51
    .line 52
    const/4 v2, 0x0

    .line 53
    move-object v1, v0

    .line 54
    invoke-direct/range {v1 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    .line 55
    .line 56
    .line 57
    iput-object v0, p0, LM/v;->g:Ljava/lang/Object;

    .line 58
    .line 59
    goto :goto_0

    .line 60
    :catchall_0
    move-exception v0

    .line 61
    goto :goto_1

    .line 62
    :cond_0
    :goto_0
    iget-object v0, p0, LM/v;->g:Ljava/lang/Object;

    .line 63
    .line 64
    check-cast v0, Ljava/util/concurrent/ThreadPoolExecutor;

    .line 65
    .line 66
    invoke-static {v0}, LZ1/g;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 67
    .line 68
    .line 69
    monitor-exit p0

    .line 70
    return-object v0

    .line 71
    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 72
    throw v0
.end method

.method public b()V
    .locals 2

    .line 1
    iget-object v0, p0, LM/v;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/util/HashMap;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    if-eqz v1, :cond_0

    .line 18
    .line 19
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    invoke-static {v1}, LR/y;->a(Ljava/lang/Object;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_0
    return-void
.end method

.method public c(Ljava/util/ArrayDeque;Ljava/lang/Object;)V
    .locals 0

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    invoke-virtual {p1, p2}, Ljava/util/ArrayDeque;->remove(Ljava/lang/Object;)Z

    .line 3
    .line 4
    .line 5
    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 6
    if-eqz p1, :cond_0

    .line 7
    .line 8
    monitor-exit p0

    .line 9
    invoke-virtual {p0}, LM/v;->k()V

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    :try_start_1
    new-instance p1, Ljava/lang/AssertionError;

    .line 14
    .line 15
    const-string p2, "Call wasn\'t in-flight!"

    .line 16
    .line 17
    invoke-direct {p1, p2}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    .line 18
    .line 19
    .line 20
    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 21
    :catchall_0
    move-exception p1

    .line 22
    monitor-exit p0

    .line 23
    throw p1
.end method

.method public synthetic d()V
    .locals 0

    .line 1
    return-void
.end method

.method public e(Lu2/g;)V
    .locals 1

    .line 1
    const-string v0, "call"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p1, Lu2/g;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 7
    .line 8
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    .line 9
    .line 10
    .line 11
    iget-object v0, p0, LM/v;->i:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast v0, Ljava/util/ArrayDeque;

    .line 14
    .line 15
    invoke-virtual {p0, v0, p1}, LM/v;->c(Ljava/util/ArrayDeque;Ljava/lang/Object;)V

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method public f(Ll/a;)Ll/e;
    .locals 5

    .line 1
    iget-object v0, p0, LM/v;->i:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    const/4 v2, 0x0

    .line 10
    :goto_0
    if-ge v2, v1, :cond_1

    .line 11
    .line 12
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v3

    .line 16
    check-cast v3, Ll/e;

    .line 17
    .line 18
    if-eqz v3, :cond_0

    .line 19
    .line 20
    iget-object v4, v3, Ll/e;->b:Ll/a;

    .line 21
    .line 22
    if-ne v4, p1, :cond_0

    .line 23
    .line 24
    return-object v3

    .line 25
    :cond_0
    add-int/lit8 v2, v2, 0x1

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_1
    new-instance v1, Ll/e;

    .line 29
    .line 30
    iget-object v2, p0, LM/v;->h:Ljava/lang/Object;

    .line 31
    .line 32
    check-cast v2, Landroid/content/Context;

    .line 33
    .line 34
    invoke-direct {v1, v2, p1}, Ll/e;-><init>(Landroid/content/Context;Ll/a;)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    return-object v1
.end method

.method public g()Ljava/util/ArrayList;
    .locals 3

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, LM/v;->h:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v1, Ljava/util/HashMap;

    .line 9
    .line 10
    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 19
    .line 20
    .line 21
    move-result v2

    .line 22
    if-eqz v2, :cond_0

    .line 23
    .line 24
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    invoke-static {v2}, LR/y;->a(Ljava/lang/Object;)V

    .line 29
    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_0
    return-object v0
.end method

.method public h()Ljava/util/List;
    .locals 3

    .line 1
    iget-object v0, p0, LM/v;->g:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    return-object v0

    .line 16
    :cond_0
    iget-object v0, p0, LM/v;->g:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast v0, Ljava/util/ArrayList;

    .line 19
    .line 20
    monitor-enter v0

    .line 21
    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    .line 22
    .line 23
    iget-object v2, p0, LM/v;->g:Ljava/lang/Object;

    .line 24
    .line 25
    check-cast v2, Ljava/util/ArrayList;

    .line 26
    .line 27
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 28
    .line 29
    .line 30
    monitor-exit v0

    .line 31
    return-object v1

    .line 32
    :catchall_0
    move-exception v1

    .line 33
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 34
    throw v1
.end method

.method public i(Ll/a;Landroid/view/MenuItem;)Z
    .locals 2

    .line 1
    invoke-virtual {p0, p1}, LM/v;->f(Ll/a;)Ll/e;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    new-instance v0, Lm/u;

    .line 6
    .line 7
    iget-object v1, p0, LM/v;->h:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v1, Landroid/content/Context;

    .line 10
    .line 11
    check-cast p2, Lz/a;

    .line 12
    .line 13
    invoke-direct {v0, v1, p2}, Lm/u;-><init>(Landroid/content/Context;Lz/a;)V

    .line 14
    .line 15
    .line 16
    iget-object p2, p0, LM/v;->g:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast p2, Landroid/view/ActionMode$Callback;

    .line 19
    .line 20
    invoke-interface {p2, p1, v0}, Landroid/view/ActionMode$Callback;->onActionItemClicked(Landroid/view/ActionMode;Landroid/view/MenuItem;)Z

    .line 21
    .line 22
    .line 23
    move-result p1

    .line 24
    return p1
.end method

.method public j(Ll/a;Lm/n;)Z
    .locals 3

    .line 1
    invoke-virtual {p0, p1}, LM/v;->f(Ll/a;)Ll/e;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    iget-object v0, p0, LM/v;->j:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v0, Lq/i;

    .line 8
    .line 9
    invoke-virtual {v0, p2}, Lq/i;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    check-cast v1, Landroid/view/Menu;

    .line 14
    .line 15
    if-nez v1, :cond_0

    .line 16
    .line 17
    new-instance v1, Lm/C;

    .line 18
    .line 19
    iget-object v2, p0, LM/v;->h:Ljava/lang/Object;

    .line 20
    .line 21
    check-cast v2, Landroid/content/Context;

    .line 22
    .line 23
    invoke-direct {v1, v2, p2}, Lm/C;-><init>(Landroid/content/Context;Lm/n;)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {v0, p2, v1}, Lq/i;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    :cond_0
    iget-object p2, p0, LM/v;->g:Ljava/lang/Object;

    .line 30
    .line 31
    check-cast p2, Landroid/view/ActionMode$Callback;

    .line 32
    .line 33
    invoke-interface {p2, p1, v1}, Landroid/view/ActionMode$Callback;->onCreateActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z

    .line 34
    .line 35
    .line 36
    move-result p1

    .line 37
    return p1
.end method

.method public k()V
    .locals 8

    .line 1
    sget-object v0, Lr2/b;->a:[B

    .line 2
    .line 3
    new-instance v0, Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 6
    .line 7
    .line 8
    monitor-enter p0

    .line 9
    :try_start_0
    iget-object v1, p0, LM/v;->h:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v1, Ljava/util/ArrayDeque;

    .line 12
    .line 13
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    const-string v2, "readyAsyncCalls.iterator()"

    .line 18
    .line 19
    invoke-static {v1, v2}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 23
    .line 24
    .line 25
    move-result v2

    .line 26
    if-eqz v2, :cond_1

    .line 27
    .line 28
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object v2

    .line 32
    check-cast v2, Lu2/g;

    .line 33
    .line 34
    iget-object v3, p0, LM/v;->i:Ljava/lang/Object;

    .line 35
    .line 36
    check-cast v3, Ljava/util/ArrayDeque;

    .line 37
    .line 38
    invoke-virtual {v3}, Ljava/util/ArrayDeque;->size()I

    .line 39
    .line 40
    .line 41
    move-result v3

    .line 42
    const/16 v4, 0x40

    .line 43
    .line 44
    if-ge v3, v4, :cond_1

    .line 45
    .line 46
    iget-object v3, v2, Lu2/g;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 47
    .line 48
    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    .line 49
    .line 50
    .line 51
    move-result v3

    .line 52
    const/4 v4, 0x5

    .line 53
    if-ge v3, v4, :cond_0

    .line 54
    .line 55
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    .line 56
    .line 57
    .line 58
    iget-object v3, v2, Lu2/g;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 59
    .line 60
    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 61
    .line 62
    .line 63
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 64
    .line 65
    .line 66
    iget-object v3, p0, LM/v;->i:Ljava/lang/Object;

    .line 67
    .line 68
    check-cast v3, Ljava/util/ArrayDeque;

    .line 69
    .line 70
    invoke-virtual {v3, v2}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 71
    .line 72
    .line 73
    goto :goto_0

    .line 74
    :catchall_0
    move-exception v0

    .line 75
    goto :goto_3

    .line 76
    :cond_1
    invoke-virtual {p0}, LM/v;->l()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 77
    .line 78
    .line 79
    monitor-exit p0

    .line 80
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 81
    .line 82
    .line 83
    move-result v1

    .line 84
    const/4 v2, 0x0

    .line 85
    :goto_1
    if-ge v2, v1, :cond_2

    .line 86
    .line 87
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    move-result-object v3

    .line 91
    check-cast v3, Lu2/g;

    .line 92
    .line 93
    invoke-virtual {p0}, LM/v;->a()Ljava/util/concurrent/ExecutorService;

    .line 94
    .line 95
    .line 96
    move-result-object v4

    .line 97
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 98
    .line 99
    .line 100
    iget-object v5, v3, Lu2/g;->i:Lu2/j;

    .line 101
    .line 102
    iget-object v6, v5, Lu2/j;->g:Lq2/r;

    .line 103
    .line 104
    iget-object v6, v6, Lq2/r;->g:LM/v;

    .line 105
    .line 106
    sget-object v6, Lr2/b;->a:[B

    .line 107
    .line 108
    :try_start_1
    check-cast v4, Ljava/util/concurrent/ThreadPoolExecutor;

    .line 109
    .line 110
    invoke-virtual {v4, v3}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_1
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 111
    .line 112
    .line 113
    goto :goto_2

    .line 114
    :catch_0
    move-exception v4

    .line 115
    :try_start_2
    new-instance v6, Ljava/io/InterruptedIOException;

    .line 116
    .line 117
    const-string v7, "executor rejected"

    .line 118
    .line 119
    invoke-direct {v6, v7}, Ljava/io/InterruptedIOException;-><init>(Ljava/lang/String;)V

    .line 120
    .line 121
    .line 122
    invoke-virtual {v6, v4}, Ljava/lang/Throwable;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 123
    .line 124
    .line 125
    invoke-virtual {v5, v6}, Lu2/j;->j(Ljava/io/IOException;)Ljava/io/IOException;

    .line 126
    .line 127
    .line 128
    iget-object v4, v3, Lu2/g;->g:Lq2/e;

    .line 129
    .line 130
    invoke-interface {v4, v5, v6}, Lq2/e;->m(Lu2/j;Ljava/io/IOException;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 131
    .line 132
    .line 133
    iget-object v4, v5, Lu2/j;->g:Lq2/r;

    .line 134
    .line 135
    iget-object v4, v4, Lq2/r;->g:LM/v;

    .line 136
    .line 137
    invoke-virtual {v4, v3}, LM/v;->e(Lu2/g;)V

    .line 138
    .line 139
    .line 140
    :goto_2
    add-int/lit8 v2, v2, 0x1

    .line 141
    .line 142
    goto :goto_1

    .line 143
    :catchall_1
    move-exception v0

    .line 144
    iget-object v1, v5, Lu2/j;->g:Lq2/r;

    .line 145
    .line 146
    iget-object v1, v1, Lq2/r;->g:LM/v;

    .line 147
    .line 148
    invoke-virtual {v1, v3}, LM/v;->e(Lu2/g;)V

    .line 149
    .line 150
    .line 151
    throw v0

    .line 152
    :cond_2
    return-void

    .line 153
    :goto_3
    monitor-exit p0

    .line 154
    throw v0
.end method

.method public declared-synchronized l()I
    .locals 2

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, LM/v;->i:Ljava/lang/Object;

    .line 3
    .line 4
    check-cast v0, Ljava/util/ArrayDeque;

    .line 5
    .line 6
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    iget-object v1, p0, LM/v;->j:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast v1, Ljava/util/ArrayDeque;

    .line 13
    .line 14
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->size()I

    .line 15
    .line 16
    .line 17
    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 18
    add-int/2addr v0, v1

    .line 19
    monitor-exit p0

    .line 20
    return v0

    .line 21
    :catchall_0
    move-exception v0

    .line 22
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 23
    throw v0
.end method

.method public synthetic x([BII)LS0/d;
    .locals 0

    .line 1
    invoke-static {p0, p1, p3}, LE/h;->b(LS0/j;[BI)LS0/b;

    move-result-object p1

    return-object p1
.end method
