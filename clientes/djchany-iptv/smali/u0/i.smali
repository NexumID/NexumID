.class public final Lu0/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lt0/s;
.implements Lu0/a;


# instance fields
.field public final g:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final h:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final i:Lu0/g;

.field public final j:Lp1/b;

.field public final k:LP0/e;

.field public final l:LP0/e;

.field public final m:[F

.field public final n:[F

.field public o:I

.field public p:Landroid/graphics/SurfaceTexture;

.field public volatile q:I

.field public r:I

.field public s:[B


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lu0/i;->g:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 10
    .line 11
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 12
    .line 13
    const/4 v1, 0x1

    .line 14
    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 15
    .line 16
    .line 17
    iput-object v0, p0, Lu0/i;->h:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 18
    .line 19
    new-instance v0, Lu0/g;

    .line 20
    .line 21
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 22
    .line 23
    .line 24
    iput-object v0, p0, Lu0/i;->i:Lu0/g;

    .line 25
    .line 26
    new-instance v0, Lp1/b;

    .line 27
    .line 28
    invoke-direct {v0}, Lp1/b;-><init>()V

    .line 29
    .line 30
    .line 31
    iput-object v0, p0, Lu0/i;->j:Lp1/b;

    .line 32
    .line 33
    new-instance v0, LP0/e;

    .line 34
    .line 35
    invoke-direct {v0}, LP0/e;-><init>()V

    .line 36
    .line 37
    .line 38
    iput-object v0, p0, Lu0/i;->k:LP0/e;

    .line 39
    .line 40
    new-instance v0, LP0/e;

    .line 41
    .line 42
    invoke-direct {v0}, LP0/e;-><init>()V

    .line 43
    .line 44
    .line 45
    iput-object v0, p0, Lu0/i;->l:LP0/e;

    .line 46
    .line 47
    const/16 v0, 0x10

    .line 48
    .line 49
    new-array v1, v0, [F

    .line 50
    .line 51
    iput-object v1, p0, Lu0/i;->m:[F

    .line 52
    .line 53
    new-array v0, v0, [F

    .line 54
    .line 55
    iput-object v0, p0, Lu0/i;->n:[F

    .line 56
    .line 57
    const/4 v0, 0x0

    .line 58
    iput v0, p0, Lu0/i;->q:I

    .line 59
    .line 60
    const/4 v0, -0x1

    .line 61
    iput v0, p0, Lu0/i;->r:I

    .line 62
    .line 63
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    .line 1
    iget-object v0, p0, Lu0/i;->k:LP0/e;

    .line 2
    .line 3
    invoke-virtual {v0}, LP0/e;->c()V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lu0/i;->j:Lp1/b;

    .line 7
    .line 8
    iget-object v1, v0, Lp1/b;->d:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast v1, LP0/e;

    .line 11
    .line 12
    invoke-virtual {v1}, LP0/e;->c()V

    .line 13
    .line 14
    .line 15
    const/4 v1, 0x0

    .line 16
    iput-boolean v1, v0, Lp1/b;->a:Z

    .line 17
    .line 18
    iget-object v0, p0, Lu0/i;->h:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 19
    .line 20
    const/4 v1, 0x1

    .line 21
    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 22
    .line 23
    .line 24
    return-void
.end method

.method public final b(J[F)V
    .locals 1

    .line 1
    iget-object v0, p0, Lu0/i;->j:Lp1/b;

    .line 2
    .line 3
    iget-object v0, v0, Lp1/b;->d:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v0, LP0/e;

    .line 6
    .line 7
    invoke-virtual {v0, p1, p2, p3}, LP0/e;->a(JLjava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public final c([F)V
    .locals 19

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    const/16 v0, 0x4000

    .line 4
    .line 5
    invoke-static {v0}, Landroid/opengl/GLES20;->glClear(I)V

    .line 6
    .line 7
    .line 8
    :try_start_0
    invoke-static {}, LY/l;->e()V
    :try_end_0
    .catch LY/e; {:try_start_0 .. :try_end_0} :catch_0

    .line 9
    .line 10
    .line 11
    goto :goto_0

    .line 12
    :catch_0
    move-exception v0

    .line 13
    move-object v2, v0

    .line 14
    const-string v0, "SceneRenderer"

    .line 15
    .line 16
    const-string v3, "Failed to draw a frame"

    .line 17
    .line 18
    invoke-static {v0, v3, v2}, LY/l;->o(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 19
    .line 20
    .line 21
    :goto_0
    iget-object v0, v1, Lu0/i;->g:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 22
    .line 23
    const/4 v2, 0x1

    .line 24
    const/4 v3, 0x0

    .line 25
    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    const/4 v4, 0x2

    .line 30
    if-eqz v0, :cond_7

    .line 31
    .line 32
    iget-object v0, v1, Lu0/i;->p:Landroid/graphics/SurfaceTexture;

    .line 33
    .line 34
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 35
    .line 36
    .line 37
    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->updateTexImage()V

    .line 38
    .line 39
    .line 40
    :try_start_1
    invoke-static {}, LY/l;->e()V
    :try_end_1
    .catch LY/e; {:try_start_1 .. :try_end_1} :catch_1

    .line 41
    .line 42
    .line 43
    goto :goto_1

    .line 44
    :catch_1
    move-exception v0

    .line 45
    move-object v5, v0

    .line 46
    const-string v0, "SceneRenderer"

    .line 47
    .line 48
    const-string v6, "Failed to draw a frame"

    .line 49
    .line 50
    invoke-static {v0, v6, v5}, LY/l;->o(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 51
    .line 52
    .line 53
    :goto_1
    iget-object v0, v1, Lu0/i;->h:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 54
    .line 55
    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    .line 56
    .line 57
    .line 58
    move-result v0

    .line 59
    if-eqz v0, :cond_0

    .line 60
    .line 61
    iget-object v0, v1, Lu0/i;->m:[F

    .line 62
    .line 63
    invoke-static {v0, v3}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    .line 64
    .line 65
    .line 66
    :cond_0
    iget-object v0, v1, Lu0/i;->p:Landroid/graphics/SurfaceTexture;

    .line 67
    .line 68
    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->getTimestamp()J

    .line 69
    .line 70
    .line 71
    move-result-wide v5

    .line 72
    iget-object v7, v1, Lu0/i;->k:LP0/e;

    .line 73
    .line 74
    monitor-enter v7

    .line 75
    :try_start_2
    invoke-virtual {v7, v5, v6, v3}, LP0/e;->f(JZ)Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 79
    monitor-exit v7

    .line 80
    check-cast v0, Ljava/lang/Long;

    .line 81
    .line 82
    if-eqz v0, :cond_4

    .line 83
    .line 84
    iget-object v7, v1, Lu0/i;->j:Lp1/b;

    .line 85
    .line 86
    iget-object v8, v1, Lu0/i;->m:[F

    .line 87
    .line 88
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    .line 89
    .line 90
    .line 91
    move-result-wide v9

    .line 92
    iget-object v0, v7, Lp1/b;->d:Ljava/lang/Object;

    .line 93
    .line 94
    check-cast v0, LP0/e;

    .line 95
    .line 96
    invoke-virtual {v0, v9, v10}, LP0/e;->h(J)Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-result-object v0

    .line 100
    check-cast v0, [F

    .line 101
    .line 102
    if-nez v0, :cond_1

    .line 103
    .line 104
    goto :goto_3

    .line 105
    :cond_1
    aget v9, v0, v3

    .line 106
    .line 107
    aget v10, v0, v2

    .line 108
    .line 109
    neg-float v10, v10

    .line 110
    aget v0, v0, v4

    .line 111
    .line 112
    neg-float v0, v0

    .line 113
    invoke-static {v9, v10, v0}, Landroid/opengl/Matrix;->length(FFF)F

    .line 114
    .line 115
    .line 116
    move-result v11

    .line 117
    iget-object v12, v7, Lp1/b;->c:Ljava/lang/Object;

    .line 118
    .line 119
    move-object v13, v12

    .line 120
    check-cast v13, [F

    .line 121
    .line 122
    const/4 v12, 0x0

    .line 123
    cmpl-float v12, v11, v12

    .line 124
    .line 125
    if-eqz v12, :cond_2

    .line 126
    .line 127
    float-to-double v14, v11

    .line 128
    invoke-static {v14, v15}, Ljava/lang/Math;->toDegrees(D)D

    .line 129
    .line 130
    .line 131
    move-result-wide v14

    .line 132
    double-to-float v15, v14

    .line 133
    div-float v16, v9, v11

    .line 134
    .line 135
    div-float v17, v10, v11

    .line 136
    .line 137
    div-float v18, v0, v11

    .line 138
    .line 139
    const/4 v14, 0x0

    .line 140
    invoke-static/range {v13 .. v18}, Landroid/opengl/Matrix;->setRotateM([FIFFFF)V

    .line 141
    .line 142
    .line 143
    goto :goto_2

    .line 144
    :cond_2
    invoke-static {v13, v3}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    .line 145
    .line 146
    .line 147
    :goto_2
    iget-boolean v0, v7, Lp1/b;->a:Z

    .line 148
    .line 149
    if-nez v0, :cond_3

    .line 150
    .line 151
    iget-object v0, v7, Lp1/b;->b:Ljava/lang/Object;

    .line 152
    .line 153
    check-cast v0, [F

    .line 154
    .line 155
    iget-object v9, v7, Lp1/b;->c:Ljava/lang/Object;

    .line 156
    .line 157
    check-cast v9, [F

    .line 158
    .line 159
    invoke-static {v0, v9}, Lp1/b;->c([F[F)V

    .line 160
    .line 161
    .line 162
    iput-boolean v2, v7, Lp1/b;->a:Z

    .line 163
    .line 164
    :cond_3
    iget-object v0, v7, Lp1/b;->c:Ljava/lang/Object;

    .line 165
    .line 166
    move-object v12, v0

    .line 167
    check-cast v12, [F

    .line 168
    .line 169
    iget-object v0, v7, Lp1/b;->b:Ljava/lang/Object;

    .line 170
    .line 171
    move-object v10, v0

    .line 172
    check-cast v10, [F

    .line 173
    .line 174
    const/4 v9, 0x0

    .line 175
    const/4 v13, 0x0

    .line 176
    const/4 v11, 0x0

    .line 177
    invoke-static/range {v8 .. v13}, Landroid/opengl/Matrix;->multiplyMM([FI[FI[FI)V

    .line 178
    .line 179
    .line 180
    :cond_4
    :goto_3
    iget-object v0, v1, Lu0/i;->l:LP0/e;

    .line 181
    .line 182
    invoke-virtual {v0, v5, v6}, LP0/e;->h(J)Ljava/lang/Object;

    .line 183
    .line 184
    .line 185
    move-result-object v0

    .line 186
    check-cast v0, Lu0/f;

    .line 187
    .line 188
    if-eqz v0, :cond_7

    .line 189
    .line 190
    iget-object v5, v1, Lu0/i;->i:Lu0/g;

    .line 191
    .line 192
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 193
    .line 194
    .line 195
    invoke-static {v0}, Lu0/g;->b(Lu0/f;)Z

    .line 196
    .line 197
    .line 198
    move-result v6

    .line 199
    if-nez v6, :cond_5

    .line 200
    .line 201
    goto :goto_4

    .line 202
    :cond_5
    iget v6, v0, Lu0/f;->c:I

    .line 203
    .line 204
    iput v6, v5, Lu0/g;->a:I

    .line 205
    .line 206
    new-instance v6, LP0/e;

    .line 207
    .line 208
    iget-object v7, v0, Lu0/f;->a:Lu0/e;

    .line 209
    .line 210
    iget-object v7, v7, Lu0/e;->a:[LP0/e;

    .line 211
    .line 212
    aget-object v7, v7, v3

    .line 213
    .line 214
    invoke-direct {v6, v7}, LP0/e;-><init>(LP0/e;)V

    .line 215
    .line 216
    .line 217
    iput-object v6, v5, Lu0/g;->b:LP0/e;

    .line 218
    .line 219
    iget-boolean v5, v0, Lu0/f;->d:Z

    .line 220
    .line 221
    if-eqz v5, :cond_6

    .line 222
    .line 223
    goto :goto_4

    .line 224
    :cond_6
    new-instance v5, LP0/e;

    .line 225
    .line 226
    iget-object v0, v0, Lu0/f;->b:Lu0/e;

    .line 227
    .line 228
    iget-object v0, v0, Lu0/e;->a:[LP0/e;

    .line 229
    .line 230
    aget-object v0, v0, v3

    .line 231
    .line 232
    invoke-direct {v5, v0}, LP0/e;-><init>(LP0/e;)V

    .line 233
    .line 234
    .line 235
    goto :goto_4

    .line 236
    :catchall_0
    move-exception v0

    .line 237
    :try_start_3
    monitor-exit v7
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 238
    throw v0

    .line 239
    :cond_7
    :goto_4
    iget-object v8, v1, Lu0/i;->n:[F

    .line 240
    .line 241
    iget-object v12, v1, Lu0/i;->m:[F

    .line 242
    .line 243
    const/4 v9, 0x0

    .line 244
    const/4 v11, 0x0

    .line 245
    const/4 v13, 0x0

    .line 246
    move-object/from16 v10, p1

    .line 247
    .line 248
    invoke-static/range {v8 .. v13}, Landroid/opengl/Matrix;->multiplyMM([FI[FI[FI)V

    .line 249
    .line 250
    .line 251
    iget-object v5, v1, Lu0/i;->i:Lu0/g;

    .line 252
    .line 253
    iget v0, v1, Lu0/i;->o:I

    .line 254
    .line 255
    iget-object v6, v1, Lu0/i;->n:[F

    .line 256
    .line 257
    const-string v7, "ProjectionRenderer"

    .line 258
    .line 259
    iget-object v8, v5, Lu0/g;->b:LP0/e;

    .line 260
    .line 261
    if-nez v8, :cond_8

    .line 262
    .line 263
    goto/16 :goto_9

    .line 264
    .line 265
    :cond_8
    iget v9, v5, Lu0/g;->a:I

    .line 266
    .line 267
    if-ne v9, v2, :cond_9

    .line 268
    .line 269
    sget-object v4, Lu0/g;->j:[F

    .line 270
    .line 271
    goto :goto_5

    .line 272
    :cond_9
    if-ne v9, v4, :cond_a

    .line 273
    .line 274
    sget-object v4, Lu0/g;->k:[F

    .line 275
    .line 276
    goto :goto_5

    .line 277
    :cond_a
    sget-object v4, Lu0/g;->i:[F

    .line 278
    .line 279
    :goto_5
    iget v9, v5, Lu0/g;->e:I

    .line 280
    .line 281
    invoke-static {v9, v2, v3, v4, v3}, Landroid/opengl/GLES20;->glUniformMatrix3fv(IIZ[FI)V

    .line 282
    .line 283
    .line 284
    iget v4, v5, Lu0/g;->d:I

    .line 285
    .line 286
    invoke-static {v4, v2, v3, v6, v3}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 287
    .line 288
    .line 289
    const v2, 0x84c0

    .line 290
    .line 291
    .line 292
    invoke-static {v2}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 293
    .line 294
    .line 295
    const v2, 0x8d65

    .line 296
    .line 297
    .line 298
    invoke-static {v2, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 299
    .line 300
    .line 301
    iget v0, v5, Lu0/g;->h:I

    .line 302
    .line 303
    invoke-static {v0, v3}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 304
    .line 305
    .line 306
    :try_start_4
    invoke-static {}, LY/l;->e()V
    :try_end_4
    .catch LY/e; {:try_start_4 .. :try_end_4} :catch_2

    .line 307
    .line 308
    .line 309
    goto :goto_6

    .line 310
    :catch_2
    move-exception v0

    .line 311
    move-object v2, v0

    .line 312
    const-string v0, "Failed to bind uniforms"

    .line 313
    .line 314
    invoke-static {v7, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 315
    .line 316
    .line 317
    :goto_6
    iget v9, v5, Lu0/g;->f:I

    .line 318
    .line 319
    iget-object v0, v8, LP0/e;->c:Ljava/lang/Object;

    .line 320
    .line 321
    move-object v14, v0

    .line 322
    check-cast v14, Ljava/nio/FloatBuffer;

    .line 323
    .line 324
    const/16 v11, 0x1406

    .line 325
    .line 326
    const/4 v12, 0x0

    .line 327
    const/4 v10, 0x3

    .line 328
    const/16 v13, 0xc

    .line 329
    .line 330
    invoke-static/range {v9 .. v14}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 331
    .line 332
    .line 333
    :try_start_5
    invoke-static {}, LY/l;->e()V
    :try_end_5
    .catch LY/e; {:try_start_5 .. :try_end_5} :catch_3

    .line 334
    .line 335
    .line 336
    goto :goto_7

    .line 337
    :catch_3
    move-exception v0

    .line 338
    move-object v2, v0

    .line 339
    const-string v0, "Failed to load position data"

    .line 340
    .line 341
    invoke-static {v7, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 342
    .line 343
    .line 344
    :goto_7
    iget v9, v5, Lu0/g;->g:I

    .line 345
    .line 346
    iget-object v0, v8, LP0/e;->d:Ljava/lang/Object;

    .line 347
    .line 348
    move-object v14, v0

    .line 349
    check-cast v14, Ljava/nio/FloatBuffer;

    .line 350
    .line 351
    const/16 v11, 0x1406

    .line 352
    .line 353
    const/4 v12, 0x0

    .line 354
    const/4 v10, 0x2

    .line 355
    const/16 v13, 0x8

    .line 356
    .line 357
    invoke-static/range {v9 .. v14}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 358
    .line 359
    .line 360
    :try_start_6
    invoke-static {}, LY/l;->e()V
    :try_end_6
    .catch LY/e; {:try_start_6 .. :try_end_6} :catch_4

    .line 361
    .line 362
    .line 363
    goto :goto_8

    .line 364
    :catch_4
    move-exception v0

    .line 365
    move-object v2, v0

    .line 366
    const-string v0, "Failed to load texture data"

    .line 367
    .line 368
    invoke-static {v7, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 369
    .line 370
    .line 371
    :goto_8
    iget v0, v8, LP0/e;->b:I

    .line 372
    .line 373
    iget v2, v8, LP0/e;->a:I

    .line 374
    .line 375
    invoke-static {v0, v3, v2}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 376
    .line 377
    .line 378
    :try_start_7
    invoke-static {}, LY/l;->e()V
    :try_end_7
    .catch LY/e; {:try_start_7 .. :try_end_7} :catch_5

    .line 379
    .line 380
    .line 381
    goto :goto_9

    .line 382
    :catch_5
    move-exception v0

    .line 383
    move-object v2, v0

    .line 384
    const-string v0, "Failed to render"

    .line 385
    .line 386
    invoke-static {v7, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 387
    .line 388
    .line 389
    :goto_9
    return-void
.end method

.method public final d(JJLV/o;Landroid/media/MediaFormat;)V
    .locals 31

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-wide/from16 v1, p3

    .line 4
    .line 5
    move-object/from16 v3, p5

    .line 6
    .line 7
    const/4 v5, 0x4

    .line 8
    const/4 v6, 0x0

    .line 9
    const/4 v7, 0x2

    .line 10
    const/4 v8, 0x1

    .line 11
    iget-object v9, v0, Lu0/i;->k:LP0/e;

    .line 12
    .line 13
    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 14
    .line 15
    .line 16
    move-result-object v10

    .line 17
    invoke-virtual {v9, v1, v2, v10}, LP0/e;->a(JLjava/lang/Object;)V

    .line 18
    .line 19
    .line 20
    iget-object v9, v3, LV/o;->z:[B

    .line 21
    .line 22
    iget v3, v3, LV/o;->A:I

    .line 23
    .line 24
    iget-object v10, v0, Lu0/i;->s:[B

    .line 25
    .line 26
    iget v11, v0, Lu0/i;->r:I

    .line 27
    .line 28
    iput-object v9, v0, Lu0/i;->s:[B

    .line 29
    .line 30
    const/4 v9, -0x1

    .line 31
    if-ne v3, v9, :cond_0

    .line 32
    .line 33
    iget v3, v0, Lu0/i;->q:I

    .line 34
    .line 35
    :cond_0
    iput v3, v0, Lu0/i;->r:I

    .line 36
    .line 37
    if-ne v11, v3, :cond_1

    .line 38
    .line 39
    iget-object v3, v0, Lu0/i;->s:[B

    .line 40
    .line 41
    invoke-static {v10, v3}, Ljava/util/Arrays;->equals([B[B)Z

    .line 42
    .line 43
    .line 44
    move-result v3

    .line 45
    if-eqz v3, :cond_1

    .line 46
    .line 47
    goto/16 :goto_d

    .line 48
    .line 49
    :cond_1
    iget-object v3, v0, Lu0/i;->s:[B

    .line 50
    .line 51
    const/4 v9, 0x0

    .line 52
    if-eqz v3, :cond_a

    .line 53
    .line 54
    iget v10, v0, Lu0/i;->r:I

    .line 55
    .line 56
    new-instance v11, LY/q;

    .line 57
    .line 58
    invoke-direct {v11, v3}, LY/q;-><init>([B)V

    .line 59
    .line 60
    .line 61
    :try_start_0
    invoke-virtual {v11, v5}, LY/q;->H(I)V

    .line 62
    .line 63
    .line 64
    invoke-virtual {v11}, LY/q;->h()I

    .line 65
    .line 66
    .line 67
    move-result v3

    .line 68
    invoke-virtual {v11, v6}, LY/q;->G(I)V

    .line 69
    .line 70
    .line 71
    const v12, 0x70726f6a

    .line 72
    .line 73
    .line 74
    if-ne v3, v12, :cond_5

    .line 75
    .line 76
    const/16 v3, 0x8

    .line 77
    .line 78
    invoke-virtual {v11, v3}, LY/q;->H(I)V

    .line 79
    .line 80
    .line 81
    iget v3, v11, LY/q;->b:I

    .line 82
    .line 83
    iget v12, v11, LY/q;->c:I

    .line 84
    .line 85
    :goto_0
    if-ge v3, v12, :cond_6

    .line 86
    .line 87
    invoke-virtual {v11}, LY/q;->h()I

    .line 88
    .line 89
    .line 90
    move-result v13

    .line 91
    add-int/2addr v13, v3

    .line 92
    if-le v13, v3, :cond_6

    .line 93
    .line 94
    if-le v13, v12, :cond_2

    .line 95
    .line 96
    goto :goto_2

    .line 97
    :cond_2
    invoke-virtual {v11}, LY/q;->h()I

    .line 98
    .line 99
    .line 100
    move-result v3

    .line 101
    const v14, 0x79746d70

    .line 102
    .line 103
    .line 104
    if-eq v3, v14, :cond_4

    .line 105
    .line 106
    const v14, 0x6d736870

    .line 107
    .line 108
    .line 109
    if-ne v3, v14, :cond_3

    .line 110
    .line 111
    goto :goto_1

    .line 112
    :cond_3
    invoke-virtual {v11, v13}, LY/q;->G(I)V

    .line 113
    .line 114
    .line 115
    move v3, v13

    .line 116
    goto :goto_0

    .line 117
    :cond_4
    :goto_1
    invoke-virtual {v11, v13}, LY/q;->F(I)V

    .line 118
    .line 119
    .line 120
    invoke-static {v11}, Li/a;->p(LY/q;)Ljava/util/ArrayList;

    .line 121
    .line 122
    .line 123
    move-result-object v3

    .line 124
    goto :goto_3

    .line 125
    :cond_5
    invoke-static {v11}, Li/a;->p(LY/q;)Ljava/util/ArrayList;

    .line 126
    .line 127
    .line 128
    move-result-object v3
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 129
    goto :goto_3

    .line 130
    :catch_0
    nop

    .line 131
    :cond_6
    :goto_2
    move-object v3, v9

    .line 132
    :goto_3
    if-nez v3, :cond_7

    .line 133
    .line 134
    goto :goto_4

    .line 135
    :cond_7
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 136
    .line 137
    .line 138
    move-result v11

    .line 139
    if-eq v11, v8, :cond_9

    .line 140
    .line 141
    if-eq v11, v7, :cond_8

    .line 142
    .line 143
    goto :goto_4

    .line 144
    :cond_8
    new-instance v9, Lu0/f;

    .line 145
    .line 146
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 147
    .line 148
    .line 149
    move-result-object v11

    .line 150
    check-cast v11, Lu0/e;

    .line 151
    .line 152
    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 153
    .line 154
    .line 155
    move-result-object v3

    .line 156
    check-cast v3, Lu0/e;

    .line 157
    .line 158
    invoke-direct {v9, v11, v3, v10}, Lu0/f;-><init>(Lu0/e;Lu0/e;I)V

    .line 159
    .line 160
    .line 161
    goto :goto_4

    .line 162
    :cond_9
    new-instance v9, Lu0/f;

    .line 163
    .line 164
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 165
    .line 166
    .line 167
    move-result-object v3

    .line 168
    check-cast v3, Lu0/e;

    .line 169
    .line 170
    invoke-direct {v9, v3, v3, v10}, Lu0/f;-><init>(Lu0/e;Lu0/e;I)V

    .line 171
    .line 172
    .line 173
    :cond_a
    :goto_4
    if-eqz v9, :cond_b

    .line 174
    .line 175
    invoke-static {v9}, Lu0/g;->b(Lu0/f;)Z

    .line 176
    .line 177
    .line 178
    move-result v3

    .line 179
    if-eqz v3, :cond_b

    .line 180
    .line 181
    goto/16 :goto_c

    .line 182
    .line 183
    :cond_b
    iget v3, v0, Lu0/i;->r:I

    .line 184
    .line 185
    const/high16 v9, 0x43340000    # 180.0f

    .line 186
    .line 187
    float-to-double v9, v9

    .line 188
    invoke-static {v9, v10}, Ljava/lang/Math;->toRadians(D)D

    .line 189
    .line 190
    .line 191
    move-result-wide v9

    .line 192
    double-to-float v9, v9

    .line 193
    const/high16 v10, 0x43b40000    # 360.0f

    .line 194
    .line 195
    float-to-double v10, v10

    .line 196
    invoke-static {v10, v11}, Ljava/lang/Math;->toRadians(D)D

    .line 197
    .line 198
    .line 199
    move-result-wide v10

    .line 200
    double-to-float v10, v10

    .line 201
    const/16 v11, 0x24

    .line 202
    .line 203
    int-to-float v12, v11

    .line 204
    div-float v12, v9, v12

    .line 205
    .line 206
    const/16 v13, 0x48

    .line 207
    .line 208
    int-to-float v14, v13

    .line 209
    div-float v14, v10, v14

    .line 210
    .line 211
    const/16 v15, 0x3e70

    .line 212
    .line 213
    new-array v15, v15, [F

    .line 214
    .line 215
    const/16 v6, 0x29a0

    .line 216
    .line 217
    new-array v6, v6, [F

    .line 218
    .line 219
    const/4 v5, 0x0

    .line 220
    const/16 v16, 0x0

    .line 221
    .line 222
    const/16 v17, 0x0

    .line 223
    .line 224
    :goto_5
    if-ge v5, v11, :cond_12

    .line 225
    .line 226
    int-to-float v11, v5

    .line 227
    mul-float v11, v11, v12

    .line 228
    .line 229
    const/high16 v18, 0x40000000    # 2.0f

    .line 230
    .line 231
    div-float v19, v9, v18

    .line 232
    .line 233
    sub-float v11, v11, v19

    .line 234
    .line 235
    add-int/lit8 v13, v5, 0x1

    .line 236
    .line 237
    int-to-float v4, v13

    .line 238
    mul-float v4, v4, v12

    .line 239
    .line 240
    sub-float v4, v4, v19

    .line 241
    .line 242
    const/4 v8, 0x0

    .line 243
    :goto_6
    const/16 v7, 0x49

    .line 244
    .line 245
    if-ge v8, v7, :cond_11

    .line 246
    .line 247
    move/from16 p5, v4

    .line 248
    .line 249
    move/from16 v20, v11

    .line 250
    .line 251
    move/from16 v21, v13

    .line 252
    .line 253
    move/from16 v7, v16

    .line 254
    .line 255
    move/from16 v4, v17

    .line 256
    .line 257
    const/4 v11, 0x0

    .line 258
    const/4 v13, 0x2

    .line 259
    :goto_7
    if-ge v11, v13, :cond_10

    .line 260
    .line 261
    if-nez v11, :cond_c

    .line 262
    .line 263
    move/from16 v13, v20

    .line 264
    .line 265
    goto :goto_8

    .line 266
    :cond_c
    move/from16 v13, p5

    .line 267
    .line 268
    :goto_8
    int-to-float v1, v8

    .line 269
    mul-float v1, v1, v14

    .line 270
    .line 271
    const v2, 0x40490fdb    # (float)Math.PI

    .line 272
    .line 273
    .line 274
    add-float/2addr v2, v1

    .line 275
    div-float v16, v10, v18

    .line 276
    .line 277
    sub-float v2, v2, v16

    .line 278
    .line 279
    const/16 v16, 0x1

    .line 280
    .line 281
    add-int/lit8 v17, v7, 0x1

    .line 282
    .line 283
    move/from16 v22, v14

    .line 284
    .line 285
    const/high16 v14, 0x42480000    # 50.0f

    .line 286
    .line 287
    move/from16 v24, v8

    .line 288
    .line 289
    move/from16 v23, v9

    .line 290
    .line 291
    float-to-double v8, v14

    .line 292
    move v14, v3

    .line 293
    float-to-double v2, v2

    .line 294
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    .line 295
    .line 296
    .line 297
    move-result-wide v25

    .line 298
    mul-double v25, v25, v8

    .line 299
    .line 300
    move/from16 v27, v14

    .line 301
    .line 302
    float-to-double v13, v13

    .line 303
    invoke-static {v13, v14}, Ljava/lang/Math;->cos(D)D

    .line 304
    .line 305
    .line 306
    move-result-wide v28

    .line 307
    move/from16 v16, v11

    .line 308
    .line 309
    move/from16 v30, v12

    .line 310
    .line 311
    mul-double v11, v28, v25

    .line 312
    .line 313
    double-to-float v11, v11

    .line 314
    neg-float v11, v11

    .line 315
    aput v11, v15, v7

    .line 316
    .line 317
    const/4 v11, 0x2

    .line 318
    add-int/lit8 v12, v7, 0x2

    .line 319
    .line 320
    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    .line 321
    .line 322
    .line 323
    move-result-wide v25

    .line 324
    move/from16 v28, v5

    .line 325
    .line 326
    move-object v11, v6

    .line 327
    mul-double v5, v25, v8

    .line 328
    .line 329
    double-to-float v5, v5

    .line 330
    aput v5, v15, v17

    .line 331
    .line 332
    const/4 v5, 0x3

    .line 333
    add-int/lit8 v6, v7, 0x3

    .line 334
    .line 335
    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    .line 336
    .line 337
    .line 338
    move-result-wide v2

    .line 339
    mul-double v2, v2, v8

    .line 340
    .line 341
    invoke-static {v13, v14}, Ljava/lang/Math;->cos(D)D

    .line 342
    .line 343
    .line 344
    move-result-wide v8

    .line 345
    mul-double v8, v8, v2

    .line 346
    .line 347
    double-to-float v2, v8

    .line 348
    aput v2, v15, v12

    .line 349
    .line 350
    const/4 v2, 0x1

    .line 351
    add-int/lit8 v8, v4, 0x1

    .line 352
    .line 353
    div-float/2addr v1, v10

    .line 354
    aput v1, v11, v4

    .line 355
    .line 356
    const/4 v1, 0x2

    .line 357
    add-int/lit8 v2, v4, 0x2

    .line 358
    .line 359
    add-int v5, v28, v16

    .line 360
    .line 361
    int-to-float v1, v5

    .line 362
    mul-float v1, v1, v30

    .line 363
    .line 364
    div-float v1, v1, v23

    .line 365
    .line 366
    aput v1, v11, v8

    .line 367
    .line 368
    if-nez v24, :cond_d

    .line 369
    .line 370
    if-eqz v16, :cond_e

    .line 371
    .line 372
    :cond_d
    move/from16 v3, v24

    .line 373
    .line 374
    const/16 v1, 0x48

    .line 375
    .line 376
    goto :goto_9

    .line 377
    :cond_e
    move/from16 v5, v16

    .line 378
    .line 379
    move/from16 v3, v24

    .line 380
    .line 381
    const/16 v1, 0x48

    .line 382
    .line 383
    const/4 v8, 0x1

    .line 384
    const/4 v9, 0x3

    .line 385
    goto :goto_a

    .line 386
    :goto_9
    move/from16 v5, v16

    .line 387
    .line 388
    const/4 v8, 0x1

    .line 389
    const/4 v9, 0x3

    .line 390
    if-ne v3, v1, :cond_f

    .line 391
    .line 392
    if-ne v5, v8, :cond_f

    .line 393
    .line 394
    :goto_a
    invoke-static {v15, v7, v15, v6, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 395
    .line 396
    .line 397
    add-int/lit8 v7, v7, 0x6

    .line 398
    .line 399
    const/4 v12, 0x2

    .line 400
    invoke-static {v11, v4, v11, v2, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 401
    .line 402
    .line 403
    const/4 v13, 0x4

    .line 404
    add-int/2addr v4, v13

    .line 405
    goto :goto_b

    .line 406
    :cond_f
    const/4 v12, 0x2

    .line 407
    const/4 v13, 0x4

    .line 408
    move v4, v2

    .line 409
    move v7, v6

    .line 410
    :goto_b
    add-int/lit8 v2, v5, 0x1

    .line 411
    .line 412
    move v8, v3

    .line 413
    move-object v6, v11

    .line 414
    move/from16 v14, v22

    .line 415
    .line 416
    move/from16 v9, v23

    .line 417
    .line 418
    move/from16 v3, v27

    .line 419
    .line 420
    move/from16 v5, v28

    .line 421
    .line 422
    move/from16 v12, v30

    .line 423
    .line 424
    const/4 v13, 0x2

    .line 425
    move v11, v2

    .line 426
    move-wide/from16 v1, p3

    .line 427
    .line 428
    goto/16 :goto_7

    .line 429
    .line 430
    :cond_10
    move/from16 v27, v3

    .line 431
    .line 432
    move/from16 v28, v5

    .line 433
    .line 434
    move-object v11, v6

    .line 435
    move v3, v8

    .line 436
    move/from16 v23, v9

    .line 437
    .line 438
    move/from16 v30, v12

    .line 439
    .line 440
    move/from16 v22, v14

    .line 441
    .line 442
    const/16 v1, 0x48

    .line 443
    .line 444
    const/4 v8, 0x1

    .line 445
    const/4 v9, 0x3

    .line 446
    const/4 v12, 0x2

    .line 447
    const/4 v13, 0x4

    .line 448
    add-int/lit8 v2, v3, 0x1

    .line 449
    .line 450
    move v8, v2

    .line 451
    move/from16 v17, v4

    .line 452
    .line 453
    move/from16 v16, v7

    .line 454
    .line 455
    move/from16 v11, v20

    .line 456
    .line 457
    move/from16 v13, v21

    .line 458
    .line 459
    move/from16 v9, v23

    .line 460
    .line 461
    move/from16 v3, v27

    .line 462
    .line 463
    move/from16 v12, v30

    .line 464
    .line 465
    move-wide/from16 v1, p3

    .line 466
    .line 467
    move/from16 v4, p5

    .line 468
    .line 469
    goto/16 :goto_6

    .line 470
    .line 471
    :cond_11
    move/from16 v21, v13

    .line 472
    .line 473
    move-wide/from16 v1, p3

    .line 474
    .line 475
    move/from16 v5, v21

    .line 476
    .line 477
    const/4 v7, 0x2

    .line 478
    const/4 v8, 0x1

    .line 479
    const/16 v11, 0x24

    .line 480
    .line 481
    const/16 v13, 0x48

    .line 482
    .line 483
    goto/16 :goto_5

    .line 484
    .line 485
    :cond_12
    move/from16 v27, v3

    .line 486
    .line 487
    move-object v11, v6

    .line 488
    new-instance v1, LP0/e;

    .line 489
    .line 490
    const/4 v2, 0x0

    .line 491
    invoke-direct {v1, v2, v15, v11, v8}, LP0/e;-><init>(I[F[FI)V

    .line 492
    .line 493
    .line 494
    new-instance v9, Lu0/f;

    .line 495
    .line 496
    new-instance v3, Lu0/e;

    .line 497
    .line 498
    new-array v4, v8, [LP0/e;

    .line 499
    .line 500
    aput-object v1, v4, v2

    .line 501
    .line 502
    invoke-direct {v3, v4}, Lu0/e;-><init>([LP0/e;)V

    .line 503
    .line 504
    .line 505
    move/from16 v1, v27

    .line 506
    .line 507
    invoke-direct {v9, v3, v3, v1}, Lu0/f;-><init>(Lu0/e;Lu0/e;I)V

    .line 508
    .line 509
    .line 510
    :goto_c
    iget-object v1, v0, Lu0/i;->l:LP0/e;

    .line 511
    .line 512
    move-wide/from16 v2, p3

    .line 513
    .line 514
    invoke-virtual {v1, v2, v3, v9}, LP0/e;->a(JLjava/lang/Object;)V

    .line 515
    .line 516
    .line 517
    :goto_d
    return-void
.end method

.method public final e()Landroid/graphics/SurfaceTexture;
    .locals 3

    .line 1
    const/high16 v0, 0x3f800000    # 1.0f

    .line 2
    .line 3
    const/high16 v1, 0x3f000000    # 0.5f

    .line 4
    .line 5
    :try_start_0
    invoke-static {v1, v1, v1, v0}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    .line 6
    .line 7
    .line 8
    invoke-static {}, LY/l;->e()V

    .line 9
    .line 10
    .line 11
    iget-object v0, p0, Lu0/i;->i:Lu0/g;

    .line 12
    .line 13
    invoke-virtual {v0}, Lu0/g;->a()V

    .line 14
    .line 15
    .line 16
    invoke-static {}, LY/l;->e()V

    .line 17
    .line 18
    .line 19
    const/4 v0, 0x1

    .line 20
    new-array v1, v0, [I

    .line 21
    .line 22
    const/4 v2, 0x0

    .line 23
    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 24
    .line 25
    .line 26
    invoke-static {}, LY/l;->e()V

    .line 27
    .line 28
    .line 29
    aget v0, v1, v2

    .line 30
    .line 31
    const v1, 0x8d65

    .line 32
    .line 33
    .line 34
    invoke-static {v1, v0}, LY/l;->b(II)V

    .line 35
    .line 36
    .line 37
    iput v0, p0, Lu0/i;->o:I
    :try_end_0
    .catch LY/e; {:try_start_0 .. :try_end_0} :catch_0

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :catch_0
    move-exception v0

    .line 41
    const-string v1, "SceneRenderer"

    .line 42
    .line 43
    const-string v2, "Failed to initialize the renderer"

    .line 44
    .line 45
    invoke-static {v1, v2, v0}, LY/l;->o(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 46
    .line 47
    .line 48
    :goto_0
    new-instance v0, Landroid/graphics/SurfaceTexture;

    .line 49
    .line 50
    iget v1, p0, Lu0/i;->o:I

    .line 51
    .line 52
    invoke-direct {v0, v1}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    .line 53
    .line 54
    .line 55
    iput-object v0, p0, Lu0/i;->p:Landroid/graphics/SurfaceTexture;

    .line 56
    .line 57
    new-instance v1, Lu0/h;

    .line 58
    .line 59
    invoke-direct {v1, p0}, Lu0/h;-><init>(Lu0/i;)V

    .line 60
    .line 61
    .line 62
    invoke-virtual {v0, v1}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V

    .line 63
    .line 64
    .line 65
    iget-object v0, p0, Lu0/i;->p:Landroid/graphics/SurfaceTexture;

    .line 66
    .line 67
    return-object v0
.end method
