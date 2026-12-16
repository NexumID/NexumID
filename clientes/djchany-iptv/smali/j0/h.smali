.class public final Lj0/h;
.super Ld0/f;
.source "SourceFile"


# instance fields
.field public A:Z

.field public B:Z

.field public C:Lj0/f;

.field public D:J

.field public E:J

.field public F:I

.field public G:I

.field public H:LV/o;

.field public I:Lj0/b;

.field public J:Lc0/f;

.field public K:Landroidx/media3/exoplayer/image/ImageOutput;

.field public L:Landroid/graphics/Bitmap;

.field public M:Z

.field public N:Lj0/g;

.field public O:Lj0/g;

.field public P:I

.field public final x:Lh/M;

.field public final y:Lc0/f;

.field public final z:Ljava/util/ArrayDeque;


# direct methods
.method public constructor <init>(Lh/M;)V
    .locals 3

    .line 1
    const/4 v0, 0x4

    .line 2
    invoke-direct {p0, v0}, Ld0/f;-><init>(I)V

    .line 3
    .line 4
    .line 5
    iput-object p1, p0, Lj0/h;->x:Lh/M;

    .line 6
    .line 7
    sget-object p1, Landroidx/media3/exoplayer/image/ImageOutput;->a:Lj0/e;

    .line 8
    .line 9
    iput-object p1, p0, Lj0/h;->K:Landroidx/media3/exoplayer/image/ImageOutput;

    .line 10
    .line 11
    new-instance p1, Lc0/f;

    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    invoke-direct {p1, v0}, Lc0/f;-><init>(I)V

    .line 15
    .line 16
    .line 17
    iput-object p1, p0, Lj0/h;->y:Lc0/f;

    .line 18
    .line 19
    sget-object p1, Lj0/f;->c:Lj0/f;

    .line 20
    .line 21
    iput-object p1, p0, Lj0/h;->C:Lj0/f;

    .line 22
    .line 23
    new-instance p1, Ljava/util/ArrayDeque;

    .line 24
    .line 25
    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    .line 26
    .line 27
    .line 28
    iput-object p1, p0, Lj0/h;->z:Ljava/util/ArrayDeque;

    .line 29
    .line 30
    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    .line 31
    .line 32
    .line 33
    .line 34
    .line 35
    iput-wide v1, p0, Lj0/h;->E:J

    .line 36
    .line 37
    iput-wide v1, p0, Lj0/h;->D:J

    .line 38
    .line 39
    iput v0, p0, Lj0/h;->F:I

    .line 40
    .line 41
    const/4 p1, 0x1

    .line 42
    iput p1, p0, Lj0/h;->G:I

    .line 43
    .line 44
    return-void
.end method


# virtual methods
.method public final B(J)Z
    .locals 12

    .line 1
    iget-object v0, p0, Lj0/h;->L:Landroid/graphics/Bitmap;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    iget-object v2, p0, Lj0/h;->N:Lj0/g;

    .line 7
    .line 8
    if-nez v2, :cond_0

    .line 9
    .line 10
    return v1

    .line 11
    :cond_0
    iget v2, p0, Lj0/h;->G:I

    .line 12
    .line 13
    const/4 v3, 0x2

    .line 14
    if-nez v2, :cond_1

    .line 15
    .line 16
    iget v2, p0, Ld0/f;->n:I

    .line 17
    .line 18
    if-eq v2, v3, :cond_1

    .line 19
    .line 20
    return v1

    .line 21
    :cond_1
    iget-object v2, p0, Lj0/h;->z:Ljava/util/ArrayDeque;

    .line 22
    .line 23
    const/4 v4, 0x3

    .line 24
    const/4 v5, 0x1

    .line 25
    if-nez v0, :cond_6

    .line 26
    .line 27
    iget-object v0, p0, Lj0/h;->I:Lj0/b;

    .line 28
    .line 29
    invoke-static {v0}, LY/l;->j(Ljava/lang/Object;)V

    .line 30
    .line 31
    .line 32
    iget-object v0, p0, Lj0/h;->I:Lj0/b;

    .line 33
    .line 34
    invoke-virtual {v0}, Lj0/b;->j()Lc0/g;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    check-cast v0, Lj0/a;

    .line 39
    .line 40
    if-nez v0, :cond_2

    .line 41
    .line 42
    return v1

    .line 43
    :cond_2
    const/4 v6, 0x4

    .line 44
    invoke-virtual {v0, v6}, LZ/d;->d(I)Z

    .line 45
    .line 46
    .line 47
    move-result v6

    .line 48
    if-eqz v6, :cond_5

    .line 49
    .line 50
    iget p1, p0, Lj0/h;->F:I

    .line 51
    .line 52
    if-ne p1, v4, :cond_3

    .line 53
    .line 54
    invoke-virtual {p0}, Lj0/h;->E()V

    .line 55
    .line 56
    .line 57
    iget-object p1, p0, Lj0/h;->H:LV/o;

    .line 58
    .line 59
    invoke-static {p1}, LY/l;->j(Ljava/lang/Object;)V

    .line 60
    .line 61
    .line 62
    invoke-virtual {p0}, Lj0/h;->D()V

    .line 63
    .line 64
    .line 65
    goto :goto_0

    .line 66
    :cond_3
    invoke-virtual {v0}, Lj0/a;->f()V

    .line 67
    .line 68
    .line 69
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 70
    .line 71
    .line 72
    move-result p1

    .line 73
    if-eqz p1, :cond_4

    .line 74
    .line 75
    iput-boolean v5, p0, Lj0/h;->B:Z

    .line 76
    .line 77
    :cond_4
    :goto_0
    return v1

    .line 78
    :cond_5
    iget-object v6, v0, Lj0/a;->k:Landroid/graphics/Bitmap;

    .line 79
    .line 80
    const-string v7, "Non-EOS buffer came back from the decoder without bitmap."

    .line 81
    .line 82
    invoke-static {v6, v7}, LY/l;->k(Ljava/lang/Object;Ljava/lang/String;)V

    .line 83
    .line 84
    .line 85
    iget-object v6, v0, Lj0/a;->k:Landroid/graphics/Bitmap;

    .line 86
    .line 87
    iput-object v6, p0, Lj0/h;->L:Landroid/graphics/Bitmap;

    .line 88
    .line 89
    invoke-virtual {v0}, Lj0/a;->f()V

    .line 90
    .line 91
    .line 92
    :cond_6
    iget-boolean v0, p0, Lj0/h;->M:Z

    .line 93
    .line 94
    if-eqz v0, :cond_15

    .line 95
    .line 96
    iget-object v0, p0, Lj0/h;->L:Landroid/graphics/Bitmap;

    .line 97
    .line 98
    if-eqz v0, :cond_15

    .line 99
    .line 100
    iget-object v0, p0, Lj0/h;->N:Lj0/g;

    .line 101
    .line 102
    if-eqz v0, :cond_15

    .line 103
    .line 104
    iget-object v0, p0, Lj0/h;->H:LV/o;

    .line 105
    .line 106
    invoke-static {v0}, LY/l;->j(Ljava/lang/Object;)V

    .line 107
    .line 108
    .line 109
    iget-object v0, p0, Lj0/h;->H:LV/o;

    .line 110
    .line 111
    iget v6, v0, LV/o;->J:I

    .line 112
    .line 113
    iget v0, v0, LV/o;->K:I

    .line 114
    .line 115
    if-ne v6, v5, :cond_7

    .line 116
    .line 117
    if-eq v0, v5, :cond_8

    .line 118
    .line 119
    :cond_7
    const/4 v7, -0x1

    .line 120
    if-eq v6, v7, :cond_8

    .line 121
    .line 122
    if-eq v0, v7, :cond_8

    .line 123
    .line 124
    const/4 v0, 0x1

    .line 125
    goto :goto_1

    .line 126
    :cond_8
    const/4 v0, 0x0

    .line 127
    :goto_1
    iget-object v6, p0, Lj0/h;->N:Lj0/g;

    .line 128
    .line 129
    iget-object v7, v6, Lj0/g;->c:Ljava/lang/Object;

    .line 130
    .line 131
    check-cast v7, Landroid/graphics/Bitmap;

    .line 132
    .line 133
    if-eqz v7, :cond_9

    .line 134
    .line 135
    goto :goto_3

    .line 136
    :cond_9
    if-eqz v0, :cond_a

    .line 137
    .line 138
    iget-object v7, p0, Lj0/h;->L:Landroid/graphics/Bitmap;

    .line 139
    .line 140
    invoke-static {v7}, LY/l;->j(Ljava/lang/Object;)V

    .line 141
    .line 142
    .line 143
    iget-object v7, p0, Lj0/h;->L:Landroid/graphics/Bitmap;

    .line 144
    .line 145
    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    .line 146
    .line 147
    .line 148
    move-result v7

    .line 149
    iget-object v8, p0, Lj0/h;->H:LV/o;

    .line 150
    .line 151
    invoke-static {v8}, LY/l;->j(Ljava/lang/Object;)V

    .line 152
    .line 153
    .line 154
    iget v8, v8, LV/o;->J:I

    .line 155
    .line 156
    div-int/2addr v7, v8

    .line 157
    iget-object v8, p0, Lj0/h;->L:Landroid/graphics/Bitmap;

    .line 158
    .line 159
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    .line 160
    .line 161
    .line 162
    move-result v8

    .line 163
    iget-object v9, p0, Lj0/h;->H:LV/o;

    .line 164
    .line 165
    invoke-static {v9}, LY/l;->j(Ljava/lang/Object;)V

    .line 166
    .line 167
    .line 168
    iget v9, v9, LV/o;->K:I

    .line 169
    .line 170
    div-int/2addr v8, v9

    .line 171
    iget-object v9, p0, Lj0/h;->H:LV/o;

    .line 172
    .line 173
    iget v9, v9, LV/o;->J:I

    .line 174
    .line 175
    iget v10, v6, Lj0/g;->a:I

    .line 176
    .line 177
    rem-int v11, v10, v9

    .line 178
    .line 179
    mul-int v11, v11, v7

    .line 180
    .line 181
    div-int/2addr v10, v9

    .line 182
    mul-int v10, v10, v8

    .line 183
    .line 184
    iget-object v9, p0, Lj0/h;->L:Landroid/graphics/Bitmap;

    .line 185
    .line 186
    invoke-static {v9, v11, v10, v7, v8}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    .line 187
    .line 188
    .line 189
    move-result-object v7

    .line 190
    goto :goto_2

    .line 191
    :cond_a
    iget-object v7, p0, Lj0/h;->L:Landroid/graphics/Bitmap;

    .line 192
    .line 193
    invoke-static {v7}, LY/l;->j(Ljava/lang/Object;)V

    .line 194
    .line 195
    .line 196
    :goto_2
    iput-object v7, v6, Lj0/g;->c:Ljava/lang/Object;

    .line 197
    .line 198
    :goto_3
    iget-object v6, p0, Lj0/h;->N:Lj0/g;

    .line 199
    .line 200
    iget-object v6, v6, Lj0/g;->c:Ljava/lang/Object;

    .line 201
    .line 202
    check-cast v6, Landroid/graphics/Bitmap;

    .line 203
    .line 204
    invoke-static {v6}, LY/l;->j(Ljava/lang/Object;)V

    .line 205
    .line 206
    .line 207
    iget-object v7, p0, Lj0/h;->N:Lj0/g;

    .line 208
    .line 209
    iget-wide v7, v7, Lj0/g;->b:J

    .line 210
    .line 211
    sub-long p1, v7, p1

    .line 212
    .line 213
    iget v9, p0, Ld0/f;->n:I

    .line 214
    .line 215
    if-ne v9, v3, :cond_b

    .line 216
    .line 217
    const/4 v3, 0x1

    .line 218
    goto :goto_4

    .line 219
    :cond_b
    const/4 v3, 0x0

    .line 220
    :goto_4
    iget v9, p0, Lj0/h;->G:I

    .line 221
    .line 222
    if-eqz v9, :cond_e

    .line 223
    .line 224
    if-eq v9, v5, :cond_d

    .line 225
    .line 226
    if-ne v9, v4, :cond_c

    .line 227
    .line 228
    const/4 v3, 0x0

    .line 229
    goto :goto_5

    .line 230
    :cond_c
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 231
    .line 232
    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    .line 233
    .line 234
    .line 235
    throw p1

    .line 236
    :cond_d
    const/4 v3, 0x1

    .line 237
    :cond_e
    :goto_5
    if-nez v3, :cond_10

    .line 238
    .line 239
    const-wide/16 v9, 0x7530

    .line 240
    .line 241
    cmp-long v3, p1, v9

    .line 242
    .line 243
    if-gez v3, :cond_f

    .line 244
    .line 245
    goto :goto_6

    .line 246
    :cond_f
    const/4 p1, 0x0

    .line 247
    goto :goto_7

    .line 248
    :cond_10
    :goto_6
    iget-object p1, p0, Lj0/h;->K:Landroidx/media3/exoplayer/image/ImageOutput;

    .line 249
    .line 250
    iget-object p2, p0, Lj0/h;->C:Lj0/f;

    .line 251
    .line 252
    iget-wide v9, p2, Lj0/f;->b:J

    .line 253
    .line 254
    sub-long/2addr v7, v9

    .line 255
    invoke-interface {p1, v7, v8, v6}, Landroidx/media3/exoplayer/image/ImageOutput;->onImageAvailable(JLandroid/graphics/Bitmap;)V

    .line 256
    .line 257
    .line 258
    const/4 p1, 0x1

    .line 259
    :goto_7
    if-nez p1, :cond_11

    .line 260
    .line 261
    return v1

    .line 262
    :cond_11
    iget-object p1, p0, Lj0/h;->N:Lj0/g;

    .line 263
    .line 264
    invoke-static {p1}, LY/l;->j(Ljava/lang/Object;)V

    .line 265
    .line 266
    .line 267
    iget-wide p1, p1, Lj0/g;->b:J

    .line 268
    .line 269
    iput-wide p1, p0, Lj0/h;->D:J

    .line 270
    .line 271
    :goto_8
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 272
    .line 273
    .line 274
    move-result v1

    .line 275
    if-nez v1, :cond_12

    .line 276
    .line 277
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    .line 278
    .line 279
    .line 280
    move-result-object v1

    .line 281
    check-cast v1, Lj0/f;

    .line 282
    .line 283
    iget-wide v6, v1, Lj0/f;->a:J

    .line 284
    .line 285
    cmp-long v1, p1, v6

    .line 286
    .line 287
    if-ltz v1, :cond_12

    .line 288
    .line 289
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    .line 290
    .line 291
    .line 292
    move-result-object v1

    .line 293
    check-cast v1, Lj0/f;

    .line 294
    .line 295
    iput-object v1, p0, Lj0/h;->C:Lj0/f;

    .line 296
    .line 297
    goto :goto_8

    .line 298
    :cond_12
    iput v4, p0, Lj0/h;->G:I

    .line 299
    .line 300
    const/4 p1, 0x0

    .line 301
    if-eqz v0, :cond_13

    .line 302
    .line 303
    iget-object p2, p0, Lj0/h;->N:Lj0/g;

    .line 304
    .line 305
    invoke-static {p2}, LY/l;->j(Ljava/lang/Object;)V

    .line 306
    .line 307
    .line 308
    iget-object v0, p0, Lj0/h;->H:LV/o;

    .line 309
    .line 310
    invoke-static {v0}, LY/l;->j(Ljava/lang/Object;)V

    .line 311
    .line 312
    .line 313
    iget-object v1, p0, Lj0/h;->H:LV/o;

    .line 314
    .line 315
    invoke-static {v1}, LY/l;->j(Ljava/lang/Object;)V

    .line 316
    .line 317
    .line 318
    iget v1, v1, LV/o;->J:I

    .line 319
    .line 320
    iget v0, v0, LV/o;->K:I

    .line 321
    .line 322
    mul-int v0, v0, v1

    .line 323
    .line 324
    sub-int/2addr v0, v5

    .line 325
    iget p2, p2, Lj0/g;->a:I

    .line 326
    .line 327
    if-ne p2, v0, :cond_14

    .line 328
    .line 329
    :cond_13
    iput-object p1, p0, Lj0/h;->L:Landroid/graphics/Bitmap;

    .line 330
    .line 331
    :cond_14
    iget-object p2, p0, Lj0/h;->O:Lj0/g;

    .line 332
    .line 333
    iput-object p2, p0, Lj0/h;->N:Lj0/g;

    .line 334
    .line 335
    iput-object p1, p0, Lj0/h;->O:Lj0/g;

    .line 336
    .line 337
    return v5

    .line 338
    :cond_15
    return v1
.end method

.method public final C(J)Z
    .locals 13

    .line 1
    iget-boolean v0, p0, Lj0/h;->M:Z

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    iget-object v0, p0, Lj0/h;->N:Lj0/g;

    .line 7
    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    return v1

    .line 11
    :cond_0
    iget-object v0, p0, Ld0/f;->i:LB/c;

    .line 12
    .line 13
    invoke-virtual {v0}, LB/c;->F()V

    .line 14
    .line 15
    .line 16
    iget-object v2, p0, Lj0/h;->I:Lj0/b;

    .line 17
    .line 18
    if-eqz v2, :cond_15

    .line 19
    .line 20
    iget v3, p0, Lj0/h;->F:I

    .line 21
    .line 22
    const/4 v4, 0x3

    .line 23
    if-eq v3, v4, :cond_15

    .line 24
    .line 25
    iget-boolean v3, p0, Lj0/h;->A:Z

    .line 26
    .line 27
    if-eqz v3, :cond_1

    .line 28
    .line 29
    goto/16 :goto_9

    .line 30
    .line 31
    :cond_1
    iget-object v3, p0, Lj0/h;->J:Lc0/f;

    .line 32
    .line 33
    if-nez v3, :cond_2

    .line 34
    .line 35
    invoke-virtual {v2}, Lj0/b;->e()Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object v2

    .line 39
    check-cast v2, Lc0/f;

    .line 40
    .line 41
    iput-object v2, p0, Lj0/h;->J:Lc0/f;

    .line 42
    .line 43
    if-nez v2, :cond_2

    .line 44
    .line 45
    return v1

    .line 46
    :cond_2
    iget v2, p0, Lj0/h;->F:I

    .line 47
    .line 48
    const/4 v3, 0x2

    .line 49
    const/4 v5, 0x0

    .line 50
    const/4 v6, 0x4

    .line 51
    if-ne v2, v3, :cond_3

    .line 52
    .line 53
    iget-object p1, p0, Lj0/h;->J:Lc0/f;

    .line 54
    .line 55
    invoke-static {p1}, LY/l;->j(Ljava/lang/Object;)V

    .line 56
    .line 57
    .line 58
    iget-object p1, p0, Lj0/h;->J:Lc0/f;

    .line 59
    .line 60
    iput v6, p1, LZ/d;->h:I

    .line 61
    .line 62
    iget-object p1, p0, Lj0/h;->I:Lj0/b;

    .line 63
    .line 64
    invoke-static {p1}, LY/l;->j(Ljava/lang/Object;)V

    .line 65
    .line 66
    .line 67
    iget-object p2, p0, Lj0/h;->J:Lc0/f;

    .line 68
    .line 69
    invoke-virtual {p1, p2}, Lj0/b;->l(Lc0/f;)V

    .line 70
    .line 71
    .line 72
    iput-object v5, p0, Lj0/h;->J:Lc0/f;

    .line 73
    .line 74
    iput v4, p0, Lj0/h;->F:I

    .line 75
    .line 76
    return v1

    .line 77
    :cond_3
    iget-object v2, p0, Lj0/h;->J:Lc0/f;

    .line 78
    .line 79
    invoke-virtual {p0, v0, v2, v1}, Ld0/f;->u(LB/c;Lc0/f;I)I

    .line 80
    .line 81
    .line 82
    move-result v2

    .line 83
    const/4 v4, -0x5

    .line 84
    const/4 v7, 0x1

    .line 85
    if-eq v2, v4, :cond_14

    .line 86
    .line 87
    const/4 v0, -0x4

    .line 88
    if-eq v2, v0, :cond_5

    .line 89
    .line 90
    const/4 p1, -0x3

    .line 91
    if-ne v2, p1, :cond_4

    .line 92
    .line 93
    return v1

    .line 94
    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 95
    .line 96
    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    .line 97
    .line 98
    .line 99
    throw p1

    .line 100
    :cond_5
    iget-object v0, p0, Lj0/h;->J:Lc0/f;

    .line 101
    .line 102
    invoke-virtual {v0}, Lc0/f;->i()V

    .line 103
    .line 104
    .line 105
    iget-object v0, p0, Lj0/h;->J:Lc0/f;

    .line 106
    .line 107
    iget-object v0, v0, Lc0/f;->k:Ljava/nio/ByteBuffer;

    .line 108
    .line 109
    if-eqz v0, :cond_6

    .line 110
    .line 111
    invoke-virtual {v0}, Ljava/nio/Buffer;->remaining()I

    .line 112
    .line 113
    .line 114
    move-result v0

    .line 115
    if-gtz v0, :cond_7

    .line 116
    .line 117
    :cond_6
    iget-object v0, p0, Lj0/h;->J:Lc0/f;

    .line 118
    .line 119
    invoke-static {v0}, LY/l;->j(Ljava/lang/Object;)V

    .line 120
    .line 121
    .line 122
    invoke-virtual {v0, v6}, LZ/d;->d(I)Z

    .line 123
    .line 124
    .line 125
    move-result v0

    .line 126
    if-eqz v0, :cond_8

    .line 127
    .line 128
    :cond_7
    const/4 v0, 0x1

    .line 129
    goto :goto_0

    .line 130
    :cond_8
    const/4 v0, 0x0

    .line 131
    :goto_0
    if-eqz v0, :cond_9

    .line 132
    .line 133
    iget-object v2, p0, Lj0/h;->I:Lj0/b;

    .line 134
    .line 135
    invoke-static {v2}, LY/l;->j(Ljava/lang/Object;)V

    .line 136
    .line 137
    .line 138
    iget-object v3, p0, Lj0/h;->J:Lc0/f;

    .line 139
    .line 140
    invoke-static {v3}, LY/l;->j(Ljava/lang/Object;)V

    .line 141
    .line 142
    .line 143
    invoke-virtual {v2, v3}, Lj0/b;->l(Lc0/f;)V

    .line 144
    .line 145
    .line 146
    iput v1, p0, Lj0/h;->P:I

    .line 147
    .line 148
    :cond_9
    iget-object v2, p0, Lj0/h;->J:Lc0/f;

    .line 149
    .line 150
    invoke-static {v2}, LY/l;->j(Ljava/lang/Object;)V

    .line 151
    .line 152
    .line 153
    invoke-virtual {v2, v6}, LZ/d;->d(I)Z

    .line 154
    .line 155
    .line 156
    move-result v3

    .line 157
    if-eqz v3, :cond_a

    .line 158
    .line 159
    iput-boolean v7, p0, Lj0/h;->M:Z

    .line 160
    .line 161
    goto/16 :goto_7

    .line 162
    .line 163
    :cond_a
    new-instance v3, Lj0/g;

    .line 164
    .line 165
    iget v4, p0, Lj0/h;->P:I

    .line 166
    .line 167
    iget-wide v8, v2, Lc0/f;->m:J

    .line 168
    .line 169
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 170
    .line 171
    .line 172
    iput v4, v3, Lj0/g;->a:I

    .line 173
    .line 174
    iput-wide v8, v3, Lj0/g;->b:J

    .line 175
    .line 176
    iput-object v3, p0, Lj0/h;->O:Lj0/g;

    .line 177
    .line 178
    add-int/lit8 v2, v4, 0x1

    .line 179
    .line 180
    iput v2, p0, Lj0/h;->P:I

    .line 181
    .line 182
    iget-boolean v2, p0, Lj0/h;->M:Z

    .line 183
    .line 184
    if-nez v2, :cond_11

    .line 185
    .line 186
    const-wide/16 v2, 0x7530

    .line 187
    .line 188
    sub-long v10, v8, v2

    .line 189
    .line 190
    cmp-long v12, v10, p1

    .line 191
    .line 192
    if-gtz v12, :cond_b

    .line 193
    .line 194
    add-long/2addr v2, v8

    .line 195
    cmp-long v10, p1, v2

    .line 196
    .line 197
    if-gtz v10, :cond_b

    .line 198
    .line 199
    const/4 v2, 0x1

    .line 200
    goto :goto_1

    .line 201
    :cond_b
    const/4 v2, 0x0

    .line 202
    :goto_1
    iget-object v3, p0, Lj0/h;->N:Lj0/g;

    .line 203
    .line 204
    if-eqz v3, :cond_c

    .line 205
    .line 206
    iget-wide v10, v3, Lj0/g;->b:J

    .line 207
    .line 208
    cmp-long v3, v10, p1

    .line 209
    .line 210
    if-gtz v3, :cond_c

    .line 211
    .line 212
    cmp-long v3, p1, v8

    .line 213
    .line 214
    if-gez v3, :cond_c

    .line 215
    .line 216
    const/4 p1, 0x1

    .line 217
    goto :goto_2

    .line 218
    :cond_c
    const/4 p1, 0x0

    .line 219
    :goto_2
    iget-object p2, p0, Lj0/h;->H:LV/o;

    .line 220
    .line 221
    invoke-static {p2}, LY/l;->j(Ljava/lang/Object;)V

    .line 222
    .line 223
    .line 224
    iget p2, p2, LV/o;->J:I

    .line 225
    .line 226
    const/4 v3, -0x1

    .line 227
    if-eq p2, v3, :cond_e

    .line 228
    .line 229
    iget-object p2, p0, Lj0/h;->H:LV/o;

    .line 230
    .line 231
    iget v8, p2, LV/o;->K:I

    .line 232
    .line 233
    if-eq v8, v3, :cond_e

    .line 234
    .line 235
    iget p2, p2, LV/o;->J:I

    .line 236
    .line 237
    mul-int v8, v8, p2

    .line 238
    .line 239
    sub-int/2addr v8, v7

    .line 240
    if-ne v4, v8, :cond_d

    .line 241
    .line 242
    goto :goto_3

    .line 243
    :cond_d
    const/4 p2, 0x0

    .line 244
    goto :goto_4

    .line 245
    :cond_e
    :goto_3
    const/4 p2, 0x1

    .line 246
    :goto_4
    if-nez v2, :cond_10

    .line 247
    .line 248
    if-nez p1, :cond_10

    .line 249
    .line 250
    if-eqz p2, :cond_f

    .line 251
    .line 252
    goto :goto_5

    .line 253
    :cond_f
    const/4 p2, 0x0

    .line 254
    goto :goto_6

    .line 255
    :cond_10
    :goto_5
    const/4 p2, 0x1

    .line 256
    :goto_6
    iput-boolean p2, p0, Lj0/h;->M:Z

    .line 257
    .line 258
    if-eqz p1, :cond_11

    .line 259
    .line 260
    if-nez v2, :cond_11

    .line 261
    .line 262
    goto :goto_7

    .line 263
    :cond_11
    iget-object p1, p0, Lj0/h;->O:Lj0/g;

    .line 264
    .line 265
    iput-object p1, p0, Lj0/h;->N:Lj0/g;

    .line 266
    .line 267
    iput-object v5, p0, Lj0/h;->O:Lj0/g;

    .line 268
    .line 269
    :goto_7
    iget-object p1, p0, Lj0/h;->J:Lc0/f;

    .line 270
    .line 271
    invoke-static {p1}, LY/l;->j(Ljava/lang/Object;)V

    .line 272
    .line 273
    .line 274
    invoke-virtual {p1, v6}, LZ/d;->d(I)Z

    .line 275
    .line 276
    .line 277
    move-result p1

    .line 278
    if-eqz p1, :cond_12

    .line 279
    .line 280
    iput-boolean v7, p0, Lj0/h;->A:Z

    .line 281
    .line 282
    iput-object v5, p0, Lj0/h;->J:Lc0/f;

    .line 283
    .line 284
    return v1

    .line 285
    :cond_12
    iget-wide p1, p0, Lj0/h;->E:J

    .line 286
    .line 287
    iget-object v1, p0, Lj0/h;->J:Lc0/f;

    .line 288
    .line 289
    invoke-static {v1}, LY/l;->j(Ljava/lang/Object;)V

    .line 290
    .line 291
    .line 292
    iget-wide v1, v1, Lc0/f;->m:J

    .line 293
    .line 294
    invoke-static {p1, p2, v1, v2}, Ljava/lang/Math;->max(JJ)J

    .line 295
    .line 296
    .line 297
    move-result-wide p1

    .line 298
    iput-wide p1, p0, Lj0/h;->E:J

    .line 299
    .line 300
    if-eqz v0, :cond_13

    .line 301
    .line 302
    iput-object v5, p0, Lj0/h;->J:Lc0/f;

    .line 303
    .line 304
    goto :goto_8

    .line 305
    :cond_13
    iget-object p1, p0, Lj0/h;->J:Lc0/f;

    .line 306
    .line 307
    invoke-static {p1}, LY/l;->j(Ljava/lang/Object;)V

    .line 308
    .line 309
    .line 310
    invoke-virtual {p1}, Lc0/f;->e()V

    .line 311
    .line 312
    .line 313
    :goto_8
    iget-boolean p1, p0, Lj0/h;->M:Z

    .line 314
    .line 315
    xor-int/2addr p1, v7

    .line 316
    return p1

    .line 317
    :cond_14
    iget-object p1, v0, LB/c;->i:Ljava/lang/Object;

    .line 318
    .line 319
    check-cast p1, LV/o;

    .line 320
    .line 321
    invoke-static {p1}, LY/l;->j(Ljava/lang/Object;)V

    .line 322
    .line 323
    .line 324
    iput-object p1, p0, Lj0/h;->H:LV/o;

    .line 325
    .line 326
    iput v3, p0, Lj0/h;->F:I

    .line 327
    .line 328
    return v7

    .line 329
    :cond_15
    :goto_9
    return v1
.end method

.method public final D()V
    .locals 4

    .line 1
    iget-object v0, p0, Lj0/h;->H:LV/o;

    .line 2
    .line 3
    iget-object v1, p0, Lj0/h;->x:Lh/M;

    .line 4
    .line 5
    invoke-virtual {v1, v0}, Lh/M;->v(LV/o;)I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    const/4 v2, 0x4

    .line 10
    const/4 v3, 0x0

    .line 11
    invoke-static {v2, v3, v3, v3}, LE/h;->e(IIII)I

    .line 12
    .line 13
    .line 14
    move-result v2

    .line 15
    if-eq v0, v2, :cond_1

    .line 16
    .line 17
    const/4 v2, 0x3

    .line 18
    invoke-static {v2, v3, v3, v3}, LE/h;->e(IIII)I

    .line 19
    .line 20
    .line 21
    move-result v2

    .line 22
    if-ne v0, v2, :cond_0

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_0
    new-instance v0, Lj0/d;

    .line 26
    .line 27
    const-string v1, "Provided decoder factory can\'t create decoder for format."

    .line 28
    .line 29
    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    iget-object v1, p0, Lj0/h;->H:LV/o;

    .line 33
    .line 34
    const/16 v2, 0xfa5

    .line 35
    .line 36
    invoke-virtual {p0, v0, v1, v3, v2}, Ld0/f;->f(Ljava/lang/Exception;LV/o;ZI)Ld0/n;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    throw v0

    .line 41
    :cond_1
    :goto_0
    iget-object v0, p0, Lj0/h;->I:Lj0/b;

    .line 42
    .line 43
    if-eqz v0, :cond_2

    .line 44
    .line 45
    invoke-virtual {v0}, Lj0/b;->a()V

    .line 46
    .line 47
    .line 48
    :cond_2
    new-instance v0, Lj0/b;

    .line 49
    .line 50
    iget-object v1, v1, Lh/M;->g:Ljava/lang/Object;

    .line 51
    .line 52
    check-cast v1, Li0/a;

    .line 53
    .line 54
    invoke-direct {v0, v1}, Lj0/b;-><init>(Li0/a;)V

    .line 55
    .line 56
    .line 57
    iput-object v0, p0, Lj0/h;->I:Lj0/b;

    .line 58
    .line 59
    return-void
.end method

.method public final E()V
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Lj0/h;->J:Lc0/f;

    .line 3
    .line 4
    const/4 v1, 0x0

    .line 5
    iput v1, p0, Lj0/h;->F:I

    .line 6
    .line 7
    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    .line 8
    .line 9
    .line 10
    .line 11
    .line 12
    iput-wide v1, p0, Lj0/h;->E:J

    .line 13
    .line 14
    iget-object v1, p0, Lj0/h;->I:Lj0/b;

    .line 15
    .line 16
    if-eqz v1, :cond_0

    .line 17
    .line 18
    invoke-virtual {v1}, Lj0/b;->a()V

    .line 19
    .line 20
    .line 21
    iput-object v0, p0, Lj0/h;->I:Lj0/b;

    .line 22
    .line 23
    :cond_0
    return-void
.end method

.method public final c(ILjava/lang/Object;)V
    .locals 1

    .line 1
    const/16 v0, 0xf

    .line 2
    .line 3
    if-eq p1, v0, :cond_0

    .line 4
    .line 5
    goto :goto_1

    .line 6
    :cond_0
    instance-of p1, p2, Landroidx/media3/exoplayer/image/ImageOutput;

    .line 7
    .line 8
    if-eqz p1, :cond_1

    .line 9
    .line 10
    check-cast p2, Landroidx/media3/exoplayer/image/ImageOutput;

    .line 11
    .line 12
    goto :goto_0

    .line 13
    :cond_1
    const/4 p2, 0x0

    .line 14
    :goto_0
    if-nez p2, :cond_2

    .line 15
    .line 16
    sget-object p2, Landroidx/media3/exoplayer/image/ImageOutput;->a:Lj0/e;

    .line 17
    .line 18
    :cond_2
    iput-object p2, p0, Lj0/h;->K:Landroidx/media3/exoplayer/image/ImageOutput;

    .line 19
    .line 20
    :goto_1
    return-void
.end method

.method public final i()Ljava/lang/String;
    .locals 1

    .line 1
    const-string v0, "ImageRenderer"

    .line 2
    .line 3
    return-object v0
.end method

.method public final k()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lj0/h;->B:Z

    .line 2
    .line 3
    return v0
.end method

.method public final l()Z
    .locals 2

    .line 1
    iget v0, p0, Lj0/h;->G:I

    .line 2
    .line 3
    const/4 v1, 0x3

    .line 4
    if-eq v0, v1, :cond_1

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    iget-boolean v0, p0, Lj0/h;->M:Z

    .line 9
    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    goto :goto_0

    .line 13
    :cond_0
    const/4 v0, 0x0

    .line 14
    goto :goto_1

    .line 15
    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 16
    :goto_1
    return v0
.end method

.method public final m()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Lj0/h;->H:LV/o;

    .line 3
    .line 4
    sget-object v0, Lj0/f;->c:Lj0/f;

    .line 5
    .line 6
    iput-object v0, p0, Lj0/h;->C:Lj0/f;

    .line 7
    .line 8
    iget-object v0, p0, Lj0/h;->z:Ljava/util/ArrayDeque;

    .line 9
    .line 10
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    .line 11
    .line 12
    .line 13
    invoke-virtual {p0}, Lj0/h;->E()V

    .line 14
    .line 15
    .line 16
    iget-object v0, p0, Lj0/h;->K:Landroidx/media3/exoplayer/image/ImageOutput;

    .line 17
    .line 18
    invoke-interface {v0}, Landroidx/media3/exoplayer/image/ImageOutput;->a()V

    .line 19
    .line 20
    .line 21
    return-void
.end method

.method public final n(ZZ)V
    .locals 0

    .line 1
    iput p2, p0, Lj0/h;->G:I

    .line 2
    .line 3
    return-void
.end method

.method public final o(JZ)V
    .locals 0

    .line 1
    const/4 p1, 0x1

    .line 2
    iget p2, p0, Lj0/h;->G:I

    .line 3
    .line 4
    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    .line 5
    .line 6
    .line 7
    move-result p1

    .line 8
    iput p1, p0, Lj0/h;->G:I

    .line 9
    .line 10
    const/4 p1, 0x0

    .line 11
    iput-boolean p1, p0, Lj0/h;->B:Z

    .line 12
    .line 13
    iput-boolean p1, p0, Lj0/h;->A:Z

    .line 14
    .line 15
    const/4 p2, 0x0

    .line 16
    iput-object p2, p0, Lj0/h;->L:Landroid/graphics/Bitmap;

    .line 17
    .line 18
    iput-object p2, p0, Lj0/h;->N:Lj0/g;

    .line 19
    .line 20
    iput-object p2, p0, Lj0/h;->O:Lj0/g;

    .line 21
    .line 22
    iput-boolean p1, p0, Lj0/h;->M:Z

    .line 23
    .line 24
    iput-object p2, p0, Lj0/h;->J:Lc0/f;

    .line 25
    .line 26
    iget-object p1, p0, Lj0/h;->I:Lj0/b;

    .line 27
    .line 28
    if-eqz p1, :cond_0

    .line 29
    .line 30
    invoke-virtual {p1}, Lj0/b;->flush()V

    .line 31
    .line 32
    .line 33
    :cond_0
    iget-object p1, p0, Lj0/h;->z:Ljava/util/ArrayDeque;

    .line 34
    .line 35
    invoke-virtual {p1}, Ljava/util/ArrayDeque;->clear()V

    .line 36
    .line 37
    .line 38
    return-void
.end method

.method public final p()V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lj0/h;->E()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public final q()V
    .locals 2

    .line 1
    invoke-virtual {p0}, Lj0/h;->E()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x1

    .line 5
    iget v1, p0, Lj0/h;->G:I

    .line 6
    .line 7
    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    iput v0, p0, Lj0/h;->G:I

    .line 12
    .line 13
    return-void
.end method

.method public final t([LV/o;JJLn0/A;)V
    .locals 4

    .line 1
    iget-object p1, p0, Lj0/h;->C:Lj0/f;

    .line 2
    .line 3
    iget-wide p1, p1, Lj0/f;->b:J

    .line 4
    .line 5
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 6
    .line 7
    .line 8
    .line 9
    .line 10
    cmp-long p3, p1, v0

    .line 11
    .line 12
    if-eqz p3, :cond_1

    .line 13
    .line 14
    iget-object p1, p0, Lj0/h;->z:Ljava/util/ArrayDeque;

    .line 15
    .line 16
    invoke-virtual {p1}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 17
    .line 18
    .line 19
    move-result p2

    .line 20
    if-eqz p2, :cond_0

    .line 21
    .line 22
    iget-wide p2, p0, Lj0/h;->E:J

    .line 23
    .line 24
    cmp-long p6, p2, v0

    .line 25
    .line 26
    if-eqz p6, :cond_1

    .line 27
    .line 28
    iget-wide v2, p0, Lj0/h;->D:J

    .line 29
    .line 30
    cmp-long p6, v2, v0

    .line 31
    .line 32
    if-eqz p6, :cond_0

    .line 33
    .line 34
    cmp-long p6, v2, p2

    .line 35
    .line 36
    if-ltz p6, :cond_0

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_0
    new-instance p2, Lj0/f;

    .line 40
    .line 41
    iget-wide v0, p0, Lj0/h;->E:J

    .line 42
    .line 43
    invoke-direct {p2, v0, v1, p4, p5}, Lj0/f;-><init>(JJ)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {p1, p2}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 47
    .line 48
    .line 49
    goto :goto_1

    .line 50
    :cond_1
    :goto_0
    new-instance p1, Lj0/f;

    .line 51
    .line 52
    invoke-direct {p1, v0, v1, p4, p5}, Lj0/f;-><init>(JJ)V

    .line 53
    .line 54
    .line 55
    iput-object p1, p0, Lj0/h;->C:Lj0/f;

    .line 56
    .line 57
    :goto_1
    return-void
.end method

.method public final v(JJ)V
    .locals 2

    .line 1
    iget-boolean p3, p0, Lj0/h;->B:Z

    .line 2
    .line 3
    if-eqz p3, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    iget-object p3, p0, Lj0/h;->H:LV/o;

    .line 7
    .line 8
    if-nez p3, :cond_3

    .line 9
    .line 10
    iget-object p3, p0, Ld0/f;->i:LB/c;

    .line 11
    .line 12
    invoke-virtual {p3}, LB/c;->F()V

    .line 13
    .line 14
    .line 15
    iget-object p4, p0, Lj0/h;->y:Lc0/f;

    .line 16
    .line 17
    invoke-virtual {p4}, Lc0/f;->e()V

    .line 18
    .line 19
    .line 20
    const/4 v0, 0x2

    .line 21
    invoke-virtual {p0, p3, p4, v0}, Ld0/f;->u(LB/c;Lc0/f;I)I

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    const/4 v1, -0x5

    .line 26
    if-ne v0, v1, :cond_1

    .line 27
    .line 28
    iget-object p3, p3, LB/c;->i:Ljava/lang/Object;

    .line 29
    .line 30
    check-cast p3, LV/o;

    .line 31
    .line 32
    invoke-static {p3}, LY/l;->j(Ljava/lang/Object;)V

    .line 33
    .line 34
    .line 35
    iput-object p3, p0, Lj0/h;->H:LV/o;

    .line 36
    .line 37
    invoke-virtual {p0}, Lj0/h;->D()V

    .line 38
    .line 39
    .line 40
    goto :goto_0

    .line 41
    :cond_1
    const/4 p1, -0x4

    .line 42
    if-ne v0, p1, :cond_2

    .line 43
    .line 44
    const/4 p1, 0x4

    .line 45
    invoke-virtual {p4, p1}, LZ/d;->d(I)Z

    .line 46
    .line 47
    .line 48
    move-result p1

    .line 49
    invoke-static {p1}, LY/l;->i(Z)V

    .line 50
    .line 51
    .line 52
    const/4 p1, 0x1

    .line 53
    iput-boolean p1, p0, Lj0/h;->A:Z

    .line 54
    .line 55
    iput-boolean p1, p0, Lj0/h;->B:Z

    .line 56
    .line 57
    :cond_2
    return-void

    .line 58
    :cond_3
    :goto_0
    :try_start_0
    const-string p3, "drainAndFeedDecoder"

    .line 59
    .line 60
    invoke-static {p3}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 61
    .line 62
    .line 63
    :goto_1
    invoke-virtual {p0, p1, p2}, Lj0/h;->B(J)Z

    .line 64
    .line 65
    .line 66
    move-result p3

    .line 67
    if-eqz p3, :cond_4

    .line 68
    .line 69
    goto :goto_1

    .line 70
    :cond_4
    :goto_2
    invoke-virtual {p0, p1, p2}, Lj0/h;->C(J)Z

    .line 71
    .line 72
    .line 73
    move-result p3

    .line 74
    if-eqz p3, :cond_5

    .line 75
    .line 76
    goto :goto_2

    .line 77
    :cond_5
    invoke-static {}, Landroid/os/Trace;->endSection()V
    :try_end_0
    .catch Lj0/d; {:try_start_0 .. :try_end_0} :catch_0

    .line 78
    .line 79
    .line 80
    return-void

    .line 81
    :catch_0
    move-exception p1

    .line 82
    const/4 p2, 0x0

    .line 83
    const/16 p3, 0xfa3

    .line 84
    .line 85
    const/4 p4, 0x0

    .line 86
    invoke-virtual {p0, p1, p2, p4, p3}, Ld0/f;->f(Ljava/lang/Exception;LV/o;ZI)Ld0/n;

    .line 87
    .line 88
    .line 89
    move-result-object p1

    .line 90
    throw p1
.end method

.method public final z(LV/o;)I
    .locals 1

    .line 1
    iget-object v0, p0, Lj0/h;->x:Lh/M;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lh/M;->v(LV/o;)I

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    return p1
.end method
