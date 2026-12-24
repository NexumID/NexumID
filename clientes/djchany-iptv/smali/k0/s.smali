.class public abstract Lk0/s;
.super Ld0/f;
.source "SourceFile"


# static fields
.field public static final I0:[B


# instance fields
.field public final A:F

.field public A0:Z

.field public final B:Lc0/f;

.field public B0:Z

.field public final C:Lc0/f;

.field public C0:Z

.field public final D:Lc0/f;

.field public D0:Ld0/n;

.field public final E:Lk0/h;

.field public E0:Ld0/g;

.field public final F:Landroid/media/MediaCodec$BufferInfo;

.field public F0:Lk0/r;

.field public final G:Ljava/util/ArrayDeque;

.field public G0:J

.field public final H:Lf0/D;

.field public H0:Z

.field public I:LV/o;

.field public J:LV/o;

.field public K:LE/d;

.field public L:LE/d;

.field public M:Ld0/E;

.field public N:Landroid/media/MediaCrypto;

.field public final O:J

.field public P:F

.field public Q:F

.field public R:Lk0/l;

.field public S:LV/o;

.field public T:Landroid/media/MediaFormat;

.field public U:Z

.field public V:F

.field public W:Ljava/util/ArrayDeque;

.field public X:Lk0/q;

.field public Y:Lk0/o;

.field public Z:I

.field public a0:Z

.field public b0:Z

.field public c0:Z

.field public d0:Z

.field public e0:Z

.field public f0:Z

.field public g0:J

.field public h0:J

.field public i0:I

.field public j0:I

.field public k0:Ljava/nio/ByteBuffer;

.field public l0:Z

.field public m0:Z

.field public n0:Z

.field public o0:Z

.field public p0:Z

.field public q0:Z

.field public r0:I

.field public s0:I

.field public t0:I

.field public u0:Z

.field public v0:Z

.field public w0:Z

.field public final x:Lk0/k;

.field public x0:J

.field public final y:Lk0/j;

.field public y0:J

.field public final z:Z

.field public z0:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    const/16 v0, 0x26

    .line 2
    .line 3
    new-array v0, v0, [B

    .line 4
    .line 5
    fill-array-data v0, :array_0

    .line 6
    .line 7
    .line 8
    sput-object v0, Lk0/s;->I0:[B

    .line 9
    .line 10
    return-void

    .line 11
    :array_0
    .array-data 1
        0x0t
        0x0t
        0x1t
        0x67t
        0x42t
        -0x40t
        0xbt
        -0x26t
        0x25t
        -0x70t
        0x0t
        0x0t
        0x1t
        0x68t
        -0x32t
        0xft
        0x13t
        0x20t
        0x0t
        0x0t
        0x1t
        0x65t
        -0x78t
        -0x7ct
        0xdt
        -0x32t
        0x71t
        0x18t
        -0x60t
        0x0t
        0x2ft
        -0x41t
        0x1ct
        0x31t
        -0x3dt
        0x27t
        0x5dt
        0x78t
    .end array-data
.end method

.method public constructor <init>(ILk0/k;ZF)V
    .locals 2

    .line 1
    sget-object v0, Lk0/j;->h:Lk0/j;

    .line 2
    .line 3
    invoke-direct {p0, p1}, Ld0/f;-><init>(I)V

    .line 4
    .line 5
    .line 6
    iput-object p2, p0, Lk0/s;->x:Lk0/k;

    .line 7
    .line 8
    iput-object v0, p0, Lk0/s;->y:Lk0/j;

    .line 9
    .line 10
    iput-boolean p3, p0, Lk0/s;->z:Z

    .line 11
    .line 12
    iput p4, p0, Lk0/s;->A:F

    .line 13
    .line 14
    new-instance p1, Lc0/f;

    .line 15
    .line 16
    const/4 p2, 0x0

    .line 17
    invoke-direct {p1, p2}, Lc0/f;-><init>(I)V

    .line 18
    .line 19
    .line 20
    iput-object p1, p0, Lk0/s;->B:Lc0/f;

    .line 21
    .line 22
    new-instance p1, Lc0/f;

    .line 23
    .line 24
    invoke-direct {p1, p2}, Lc0/f;-><init>(I)V

    .line 25
    .line 26
    .line 27
    iput-object p1, p0, Lk0/s;->C:Lc0/f;

    .line 28
    .line 29
    new-instance p1, Lc0/f;

    .line 30
    .line 31
    const/4 p3, 0x2

    .line 32
    invoke-direct {p1, p3}, Lc0/f;-><init>(I)V

    .line 33
    .line 34
    .line 35
    iput-object p1, p0, Lk0/s;->D:Lc0/f;

    .line 36
    .line 37
    new-instance p1, Lk0/h;

    .line 38
    .line 39
    invoke-direct {p1, p3}, Lc0/f;-><init>(I)V

    .line 40
    .line 41
    .line 42
    const/16 p4, 0x20

    .line 43
    .line 44
    iput p4, p1, Lk0/h;->r:I

    .line 45
    .line 46
    iput-object p1, p0, Lk0/s;->E:Lk0/h;

    .line 47
    .line 48
    new-instance p4, Landroid/media/MediaCodec$BufferInfo;

    .line 49
    .line 50
    invoke-direct {p4}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 51
    .line 52
    .line 53
    iput-object p4, p0, Lk0/s;->F:Landroid/media/MediaCodec$BufferInfo;

    .line 54
    .line 55
    const/high16 p4, 0x3f800000    # 1.0f

    .line 56
    .line 57
    iput p4, p0, Lk0/s;->P:F

    .line 58
    .line 59
    iput p4, p0, Lk0/s;->Q:F

    .line 60
    .line 61
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 62
    .line 63
    .line 64
    .line 65
    .line 66
    iput-wide v0, p0, Lk0/s;->O:J

    .line 67
    .line 68
    new-instance p4, Ljava/util/ArrayDeque;

    .line 69
    .line 70
    invoke-direct {p4}, Ljava/util/ArrayDeque;-><init>()V

    .line 71
    .line 72
    .line 73
    iput-object p4, p0, Lk0/s;->G:Ljava/util/ArrayDeque;

    .line 74
    .line 75
    sget-object p4, Lk0/r;->e:Lk0/r;

    .line 76
    .line 77
    iput-object p4, p0, Lk0/s;->F0:Lk0/r;

    .line 78
    .line 79
    invoke-virtual {p1, p2}, Lc0/f;->g(I)V

    .line 80
    .line 81
    .line 82
    iget-object p1, p1, Lc0/f;->k:Ljava/nio/ByteBuffer;

    .line 83
    .line 84
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    .line 85
    .line 86
    .line 87
    move-result-object p4

    .line 88
    invoke-virtual {p1, p4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 89
    .line 90
    .line 91
    new-instance p1, Lf0/D;

    .line 92
    .line 93
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 94
    .line 95
    .line 96
    sget-object p4, LW/d;->a:Ljava/nio/ByteBuffer;

    .line 97
    .line 98
    iput-object p4, p1, Lf0/D;->a:Ljava/nio/ByteBuffer;

    .line 99
    .line 100
    iput p2, p1, Lf0/D;->c:I

    .line 101
    .line 102
    iput p3, p1, Lf0/D;->b:I

    .line 103
    .line 104
    iput-object p1, p0, Lk0/s;->H:Lf0/D;

    .line 105
    .line 106
    const/high16 p1, -0x40800000    # -1.0f

    .line 107
    .line 108
    iput p1, p0, Lk0/s;->V:F

    .line 109
    .line 110
    iput p2, p0, Lk0/s;->Z:I

    .line 111
    .line 112
    iput p2, p0, Lk0/s;->r0:I

    .line 113
    .line 114
    const/4 p1, -0x1

    .line 115
    iput p1, p0, Lk0/s;->i0:I

    .line 116
    .line 117
    iput p1, p0, Lk0/s;->j0:I

    .line 118
    .line 119
    iput-wide v0, p0, Lk0/s;->h0:J

    .line 120
    .line 121
    iput-wide v0, p0, Lk0/s;->x0:J

    .line 122
    .line 123
    iput-wide v0, p0, Lk0/s;->y0:J

    .line 124
    .line 125
    iput-wide v0, p0, Lk0/s;->G0:J

    .line 126
    .line 127
    iput-wide v0, p0, Lk0/s;->g0:J

    .line 128
    .line 129
    iput p2, p0, Lk0/s;->s0:I

    .line 130
    .line 131
    iput p2, p0, Lk0/s;->t0:I

    .line 132
    .line 133
    new-instance p1, Ld0/g;

    .line 134
    .line 135
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 136
    .line 137
    .line 138
    iput-object p1, p0, Lk0/s;->E0:Ld0/g;

    .line 139
    .line 140
    return-void
.end method


# virtual methods
.method public final A()I
    .locals 1

    .line 1
    const/16 v0, 0x8

    .line 2
    .line 3
    return v0
.end method

.method public final B(JJ)Z
    .locals 26

    .line 1
    move-object/from16 v15, p0

    .line 2
    .line 3
    iget-boolean v0, v15, Lk0/s;->A0:Z

    .line 4
    .line 5
    const/4 v14, 0x1

    .line 6
    xor-int/2addr v0, v14

    .line 7
    invoke-static {v0}, LY/l;->i(Z)V

    .line 8
    .line 9
    .line 10
    iget-object v13, v15, Lk0/s;->E:Lk0/h;

    .line 11
    .line 12
    invoke-virtual {v13}, Lk0/h;->k()Z

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    const/4 v12, 0x0

    .line 17
    if-eqz v0, :cond_1

    .line 18
    .line 19
    iget-object v6, v13, Lc0/f;->k:Ljava/nio/ByteBuffer;

    .line 20
    .line 21
    iget v7, v15, Lk0/s;->j0:I

    .line 22
    .line 23
    iget v9, v13, Lk0/h;->q:I

    .line 24
    .line 25
    iget-wide v3, v13, Lc0/f;->m:J

    .line 26
    .line 27
    iget-wide v0, v15, Ld0/f;->r:J

    .line 28
    .line 29
    iget-wide v10, v13, Lk0/h;->p:J

    .line 30
    .line 31
    invoke-virtual {v15, v0, v1, v10, v11}, Lk0/s;->S(JJ)Z

    .line 32
    .line 33
    .line 34
    move-result v17

    .line 35
    const/4 v10, 0x4

    .line 36
    invoke-virtual {v13, v10}, LZ/d;->d(I)Z

    .line 37
    .line 38
    .line 39
    move-result v16

    .line 40
    iget-object v11, v15, Lk0/s;->J:LV/o;

    .line 41
    .line 42
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 43
    .line 44
    .line 45
    const/4 v5, 0x0

    .line 46
    const/4 v8, 0x0

    .line 47
    move-object/from16 v0, p0

    .line 48
    .line 49
    move-wide/from16 v1, p1

    .line 50
    .line 51
    move-wide/from16 v18, v3

    .line 52
    .line 53
    move-wide/from16 v3, p3

    .line 54
    .line 55
    move-object/from16 v20, v11

    .line 56
    .line 57
    move-wide/from16 v10, v18

    .line 58
    .line 59
    move/from16 v12, v17

    .line 60
    .line 61
    move-object/from16 v22, v13

    .line 62
    .line 63
    move/from16 v13, v16

    .line 64
    .line 65
    move-object/from16 v14, v20

    .line 66
    .line 67
    invoke-virtual/range {v0 .. v14}, Lk0/s;->g0(JJLk0/l;Ljava/nio/ByteBuffer;IIIJZZLV/o;)Z

    .line 68
    .line 69
    .line 70
    move-result v0

    .line 71
    if-eqz v0, :cond_0

    .line 72
    .line 73
    move-object/from16 v0, v22

    .line 74
    .line 75
    iget-wide v1, v0, Lk0/h;->p:J

    .line 76
    .line 77
    invoke-virtual {v15, v1, v2}, Lk0/s;->b0(J)V

    .line 78
    .line 79
    .line 80
    invoke-virtual {v0}, Lk0/h;->e()V

    .line 81
    .line 82
    .line 83
    :goto_0
    const/4 v1, 0x0

    .line 84
    goto :goto_1

    .line 85
    :cond_0
    const/4 v1, 0x0

    .line 86
    return v1

    .line 87
    :cond_1
    move-object v0, v13

    .line 88
    goto :goto_0

    .line 89
    :goto_1
    iget-boolean v2, v15, Lk0/s;->z0:Z

    .line 90
    .line 91
    if-eqz v2, :cond_2

    .line 92
    .line 93
    const/4 v2, 0x1

    .line 94
    iput-boolean v2, v15, Lk0/s;->A0:Z

    .line 95
    .line 96
    return v1

    .line 97
    :cond_2
    const/4 v2, 0x1

    .line 98
    iget-boolean v3, v15, Lk0/s;->o0:Z

    .line 99
    .line 100
    iget-object v4, v15, Lk0/s;->D:Lc0/f;

    .line 101
    .line 102
    if-eqz v3, :cond_3

    .line 103
    .line 104
    invoke-virtual {v0, v4}, Lk0/h;->j(Lc0/f;)Z

    .line 105
    .line 106
    .line 107
    move-result v3

    .line 108
    invoke-static {v3}, LY/l;->i(Z)V

    .line 109
    .line 110
    .line 111
    iput-boolean v1, v15, Lk0/s;->o0:Z

    .line 112
    .line 113
    :cond_3
    iget-boolean v3, v15, Lk0/s;->p0:Z

    .line 114
    .line 115
    if-eqz v3, :cond_5

    .line 116
    .line 117
    invoke-virtual {v0}, Lk0/h;->k()Z

    .line 118
    .line 119
    .line 120
    move-result v3

    .line 121
    if-eqz v3, :cond_4

    .line 122
    .line 123
    return v2

    .line 124
    :cond_4
    invoke-virtual/range {p0 .. p0}, Lk0/s;->E()V

    .line 125
    .line 126
    .line 127
    iput-boolean v1, v15, Lk0/s;->p0:Z

    .line 128
    .line 129
    invoke-virtual/range {p0 .. p0}, Lk0/s;->T()V

    .line 130
    .line 131
    .line 132
    iget-boolean v3, v15, Lk0/s;->n0:Z

    .line 133
    .line 134
    if-nez v3, :cond_5

    .line 135
    .line 136
    return v1

    .line 137
    :cond_5
    iget-boolean v3, v15, Lk0/s;->z0:Z

    .line 138
    .line 139
    xor-int/2addr v3, v2

    .line 140
    invoke-static {v3}, LY/l;->i(Z)V

    .line 141
    .line 142
    .line 143
    iget-object v3, v15, Ld0/f;->i:LB/c;

    .line 144
    .line 145
    invoke-virtual {v3}, LB/c;->F()V

    .line 146
    .line 147
    .line 148
    invoke-virtual {v4}, Lc0/f;->e()V

    .line 149
    .line 150
    .line 151
    :goto_2
    invoke-virtual {v4}, Lc0/f;->e()V

    .line 152
    .line 153
    .line 154
    invoke-virtual {v15, v3, v4, v1}, Ld0/f;->u(LB/c;Lc0/f;I)I

    .line 155
    .line 156
    .line 157
    move-result v5

    .line 158
    const/4 v6, -0x5

    .line 159
    if-eq v5, v6, :cond_21

    .line 160
    .line 161
    const/4 v6, -0x4

    .line 162
    if-eq v5, v6, :cond_8

    .line 163
    .line 164
    const/4 v3, -0x3

    .line 165
    if-ne v5, v3, :cond_7

    .line 166
    .line 167
    invoke-virtual/range {p0 .. p0}, Ld0/f;->j()Z

    .line 168
    .line 169
    .line 170
    move-result v3

    .line 171
    if-eqz v3, :cond_6

    .line 172
    .line 173
    iget-wide v3, v15, Lk0/s;->x0:J

    .line 174
    .line 175
    iput-wide v3, v15, Lk0/s;->y0:J

    .line 176
    .line 177
    :cond_6
    :goto_3
    const/4 v1, 0x1

    .line 178
    const/4 v7, 0x0

    .line 179
    goto/16 :goto_14

    .line 180
    .line 181
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 182
    .line 183
    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    .line 184
    .line 185
    .line 186
    throw v0

    .line 187
    :cond_8
    const/4 v5, 0x4

    .line 188
    invoke-virtual {v4, v5}, LZ/d;->d(I)Z

    .line 189
    .line 190
    .line 191
    move-result v6

    .line 192
    if-eqz v6, :cond_9

    .line 193
    .line 194
    iput-boolean v2, v15, Lk0/s;->z0:Z

    .line 195
    .line 196
    iget-wide v3, v15, Lk0/s;->x0:J

    .line 197
    .line 198
    iput-wide v3, v15, Lk0/s;->y0:J

    .line 199
    .line 200
    goto :goto_3

    .line 201
    :cond_9
    iget-wide v6, v15, Lk0/s;->x0:J

    .line 202
    .line 203
    iget-wide v8, v4, Lc0/f;->m:J

    .line 204
    .line 205
    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->max(JJ)J

    .line 206
    .line 207
    .line 208
    move-result-wide v6

    .line 209
    iput-wide v6, v15, Lk0/s;->x0:J

    .line 210
    .line 211
    invoke-virtual/range {p0 .. p0}, Ld0/f;->j()Z

    .line 212
    .line 213
    .line 214
    move-result v6

    .line 215
    if-nez v6, :cond_a

    .line 216
    .line 217
    iget-object v6, v15, Lk0/s;->C:Lc0/f;

    .line 218
    .line 219
    const/high16 v7, 0x20000000

    .line 220
    .line 221
    invoke-virtual {v6, v7}, LZ/d;->d(I)Z

    .line 222
    .line 223
    .line 224
    move-result v6

    .line 225
    if-eqz v6, :cond_b

    .line 226
    .line 227
    :cond_a
    iget-wide v6, v15, Lk0/s;->x0:J

    .line 228
    .line 229
    iput-wide v6, v15, Lk0/s;->y0:J

    .line 230
    .line 231
    :cond_b
    iget-boolean v6, v15, Lk0/s;->B0:Z

    .line 232
    .line 233
    const/16 v7, 0x8

    .line 234
    .line 235
    const/16 v8, 0xff

    .line 236
    .line 237
    const/4 v9, 0x0

    .line 238
    const-string v10, "audio/opus"

    .line 239
    .line 240
    if-eqz v6, :cond_d

    .line 241
    .line 242
    iget-object v6, v15, Lk0/s;->I:LV/o;

    .line 243
    .line 244
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 245
    .line 246
    .line 247
    iput-object v6, v15, Lk0/s;->J:LV/o;

    .line 248
    .line 249
    iget-object v6, v6, LV/o;->n:Ljava/lang/String;

    .line 250
    .line 251
    invoke-static {v6, v10}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 252
    .line 253
    .line 254
    move-result v6

    .line 255
    if-eqz v6, :cond_c

    .line 256
    .line 257
    iget-object v6, v15, Lk0/s;->J:LV/o;

    .line 258
    .line 259
    iget-object v6, v6, LV/o;->q:Ljava/util/List;

    .line 260
    .line 261
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    .line 262
    .line 263
    .line 264
    move-result v6

    .line 265
    if-nez v6, :cond_c

    .line 266
    .line 267
    iget-object v6, v15, Lk0/s;->J:LV/o;

    .line 268
    .line 269
    iget-object v6, v6, LV/o;->q:Ljava/util/List;

    .line 270
    .line 271
    invoke-interface {v6, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 272
    .line 273
    .line 274
    move-result-object v6

    .line 275
    check-cast v6, [B

    .line 276
    .line 277
    const/16 v11, 0xb

    .line 278
    .line 279
    aget-byte v11, v6, v11

    .line 280
    .line 281
    and-int/2addr v11, v8

    .line 282
    shl-int/2addr v11, v7

    .line 283
    const/16 v12, 0xa

    .line 284
    .line 285
    aget-byte v6, v6, v12

    .line 286
    .line 287
    and-int/2addr v6, v8

    .line 288
    or-int/2addr v6, v11

    .line 289
    iget-object v11, v15, Lk0/s;->J:LV/o;

    .line 290
    .line 291
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 292
    .line 293
    .line 294
    invoke-virtual {v11}, LV/o;->a()LV/n;

    .line 295
    .line 296
    .line 297
    move-result-object v11

    .line 298
    iput v6, v11, LV/n;->E:I

    .line 299
    .line 300
    new-instance v6, LV/o;

    .line 301
    .line 302
    invoke-direct {v6, v11}, LV/o;-><init>(LV/n;)V

    .line 303
    .line 304
    .line 305
    iput-object v6, v15, Lk0/s;->J:LV/o;

    .line 306
    .line 307
    :cond_c
    iget-object v6, v15, Lk0/s;->J:LV/o;

    .line 308
    .line 309
    invoke-virtual {v15, v6, v9}, Lk0/s;->Z(LV/o;Landroid/media/MediaFormat;)V

    .line 310
    .line 311
    .line 312
    iput-boolean v1, v15, Lk0/s;->B0:Z

    .line 313
    .line 314
    :cond_d
    invoke-virtual {v4}, Lc0/f;->i()V

    .line 315
    .line 316
    .line 317
    iget-object v6, v15, Lk0/s;->J:LV/o;

    .line 318
    .line 319
    if-eqz v6, :cond_1d

    .line 320
    .line 321
    iget-object v6, v6, LV/o;->n:Ljava/lang/String;

    .line 322
    .line 323
    invoke-static {v6, v10}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 324
    .line 325
    .line 326
    move-result v6

    .line 327
    if-eqz v6, :cond_1d

    .line 328
    .line 329
    const/high16 v6, 0x10000000

    .line 330
    .line 331
    invoke-virtual {v4, v6}, LZ/d;->d(I)Z

    .line 332
    .line 333
    .line 334
    move-result v6

    .line 335
    if-eqz v6, :cond_e

    .line 336
    .line 337
    iget-object v6, v15, Lk0/s;->J:LV/o;

    .line 338
    .line 339
    iput-object v6, v4, Lc0/f;->i:LV/o;

    .line 340
    .line 341
    invoke-virtual {v15, v4}, Lk0/s;->Q(Lc0/f;)V

    .line 342
    .line 343
    .line 344
    :cond_e
    iget-wide v10, v15, Ld0/f;->r:J

    .line 345
    .line 346
    iget-wide v12, v4, Lc0/f;->m:J

    .line 347
    .line 348
    sub-long/2addr v10, v12

    .line 349
    const-wide/32 v12, 0x13880

    .line 350
    .line 351
    .line 352
    cmp-long v6, v10, v12

    .line 353
    .line 354
    if-gtz v6, :cond_1d

    .line 355
    .line 356
    iget-object v6, v15, Lk0/s;->J:LV/o;

    .line 357
    .line 358
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 359
    .line 360
    .line 361
    iget-object v10, v15, Lk0/s;->H:Lf0/D;

    .line 362
    .line 363
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 364
    .line 365
    .line 366
    iget-object v11, v4, Lc0/f;->k:Ljava/nio/ByteBuffer;

    .line 367
    .line 368
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 369
    .line 370
    .line 371
    iget-object v11, v4, Lc0/f;->k:Ljava/nio/ByteBuffer;

    .line 372
    .line 373
    invoke-virtual {v11}, Ljava/nio/Buffer;->limit()I

    .line 374
    .line 375
    .line 376
    move-result v11

    .line 377
    iget-object v12, v4, Lc0/f;->k:Ljava/nio/ByteBuffer;

    .line 378
    .line 379
    invoke-virtual {v12}, Ljava/nio/Buffer;->position()I

    .line 380
    .line 381
    .line 382
    move-result v12

    .line 383
    sub-int/2addr v11, v12

    .line 384
    if-nez v11, :cond_f

    .line 385
    .line 386
    goto/16 :goto_10

    .line 387
    .line 388
    :cond_f
    iget v11, v10, Lf0/D;->b:I

    .line 389
    .line 390
    const/4 v12, 0x2

    .line 391
    if-ne v11, v12, :cond_11

    .line 392
    .line 393
    iget-object v6, v6, LV/o;->q:Ljava/util/List;

    .line 394
    .line 395
    invoke-interface {v6}, Ljava/util/List;->size()I

    .line 396
    .line 397
    .line 398
    move-result v11

    .line 399
    if-eq v11, v2, :cond_10

    .line 400
    .line 401
    invoke-interface {v6}, Ljava/util/List;->size()I

    .line 402
    .line 403
    .line 404
    move-result v11

    .line 405
    const/4 v13, 0x3

    .line 406
    if-ne v11, v13, :cond_11

    .line 407
    .line 408
    :cond_10
    invoke-interface {v6, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 409
    .line 410
    .line 411
    move-result-object v6

    .line 412
    move-object v9, v6

    .line 413
    check-cast v9, [B

    .line 414
    .line 415
    :cond_11
    iget-object v6, v4, Lc0/f;->k:Ljava/nio/ByteBuffer;

    .line 416
    .line 417
    invoke-virtual {v6}, Ljava/nio/Buffer;->position()I

    .line 418
    .line 419
    .line 420
    move-result v11

    .line 421
    invoke-virtual {v6}, Ljava/nio/Buffer;->limit()I

    .line 422
    .line 423
    .line 424
    move-result v13

    .line 425
    sub-int v14, v13, v11

    .line 426
    .line 427
    add-int/lit16 v5, v14, 0xff

    .line 428
    .line 429
    div-int/2addr v5, v8

    .line 430
    add-int/lit8 v16, v5, 0x1b

    .line 431
    .line 432
    add-int v16, v16, v14

    .line 433
    .line 434
    iget v8, v10, Lf0/D;->b:I

    .line 435
    .line 436
    if-ne v8, v12, :cond_13

    .line 437
    .line 438
    if-eqz v9, :cond_12

    .line 439
    .line 440
    array-length v8, v9

    .line 441
    add-int/lit8 v8, v8, 0x1c

    .line 442
    .line 443
    goto :goto_4

    .line 444
    :cond_12
    const/16 v8, 0x2f

    .line 445
    .line 446
    :goto_4
    add-int/lit8 v17, v8, 0x2c

    .line 447
    .line 448
    add-int v16, v17, v16

    .line 449
    .line 450
    move/from16 v2, v16

    .line 451
    .line 452
    goto :goto_5

    .line 453
    :cond_13
    move/from16 v2, v16

    .line 454
    .line 455
    const/4 v8, 0x0

    .line 456
    :goto_5
    iget-object v1, v10, Lf0/D;->a:Ljava/nio/ByteBuffer;

    .line 457
    .line 458
    invoke-virtual {v1}, Ljava/nio/Buffer;->capacity()I

    .line 459
    .line 460
    .line 461
    move-result v1

    .line 462
    if-ge v1, v2, :cond_14

    .line 463
    .line 464
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    .line 465
    .line 466
    .line 467
    move-result-object v1

    .line 468
    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    .line 469
    .line 470
    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 471
    .line 472
    .line 473
    move-result-object v1

    .line 474
    iput-object v1, v10, Lf0/D;->a:Ljava/nio/ByteBuffer;

    .line 475
    .line 476
    goto :goto_6

    .line 477
    :cond_14
    iget-object v1, v10, Lf0/D;->a:Ljava/nio/ByteBuffer;

    .line 478
    .line 479
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 480
    .line 481
    .line 482
    :goto_6
    iget-object v1, v10, Lf0/D;->a:Ljava/nio/ByteBuffer;

    .line 483
    .line 484
    iget v2, v10, Lf0/D;->b:I

    .line 485
    .line 486
    if-ne v2, v12, :cond_17

    .line 487
    .line 488
    if-eqz v9, :cond_16

    .line 489
    .line 490
    const-wide/16 v21, 0x0

    .line 491
    .line 492
    const/16 v23, 0x0

    .line 493
    .line 494
    const/16 v24, 0x1

    .line 495
    .line 496
    const/16 v25, 0x1

    .line 497
    .line 498
    move-object/from16 v20, v1

    .line 499
    .line 500
    invoke-static/range {v20 .. v25}, Lf0/D;->a(Ljava/nio/ByteBuffer;JIIZ)V

    .line 501
    .line 502
    .line 503
    array-length v2, v9

    .line 504
    move/from16 v17, v13

    .line 505
    .line 506
    int-to-long v12, v2

    .line 507
    const/16 v2, 0x8

    .line 508
    .line 509
    shr-long v18, v12, v2

    .line 510
    .line 511
    const-wide/16 v20, 0x0

    .line 512
    .line 513
    cmp-long v2, v18, v20

    .line 514
    .line 515
    if-nez v2, :cond_15

    .line 516
    .line 517
    const/4 v2, 0x1

    .line 518
    goto :goto_7

    .line 519
    :cond_15
    const/4 v2, 0x0

    .line 520
    :goto_7
    const-string v7, "out of range: %s"

    .line 521
    .line 522
    invoke-static {v2, v7, v12, v13}, Ly2/l;->m(ZLjava/lang/String;J)V

    .line 523
    .line 524
    .line 525
    long-to-int v2, v12

    .line 526
    int-to-byte v2, v2

    .line 527
    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 528
    .line 529
    .line 530
    invoke-virtual {v1, v9}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 531
    .line 532
    .line 533
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    .line 534
    .line 535
    .line 536
    move-result-object v2

    .line 537
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->arrayOffset()I

    .line 538
    .line 539
    .line 540
    move-result v7

    .line 541
    array-length v12, v9

    .line 542
    add-int/lit8 v12, v12, 0x1c

    .line 543
    .line 544
    const/4 v13, 0x0

    .line 545
    invoke-static {v7, v12, v13, v2}, LY/x;->l(III[B)I

    .line 546
    .line 547
    .line 548
    move-result v2

    .line 549
    const/16 v7, 0x16

    .line 550
    .line 551
    invoke-virtual {v1, v7, v2}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 552
    .line 553
    .line 554
    array-length v2, v9

    .line 555
    add-int/lit8 v2, v2, 0x1c

    .line 556
    .line 557
    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 558
    .line 559
    .line 560
    goto :goto_8

    .line 561
    :cond_16
    move/from16 v17, v13

    .line 562
    .line 563
    sget-object v2, Lf0/D;->d:[B

    .line 564
    .line 565
    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 566
    .line 567
    .line 568
    :goto_8
    sget-object v2, Lf0/D;->e:[B

    .line 569
    .line 570
    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 571
    .line 572
    .line 573
    :goto_9
    const/4 v2, 0x0

    .line 574
    goto :goto_a

    .line 575
    :cond_17
    move/from16 v17, v13

    .line 576
    .line 577
    goto :goto_9

    .line 578
    :goto_a
    invoke-virtual {v6, v2}, Ljava/nio/ByteBuffer;->get(I)B

    .line 579
    .line 580
    .line 581
    move-result v7

    .line 582
    invoke-virtual {v6}, Ljava/nio/Buffer;->limit()I

    .line 583
    .line 584
    .line 585
    move-result v2

    .line 586
    const/4 v9, 0x1

    .line 587
    if-le v2, v9, :cond_18

    .line 588
    .line 589
    invoke-virtual {v6, v9}, Ljava/nio/ByteBuffer;->get(I)B

    .line 590
    .line 591
    .line 592
    move-result v12

    .line 593
    goto :goto_b

    .line 594
    :cond_18
    const/4 v12, 0x0

    .line 595
    :goto_b
    invoke-static {v7, v12}, Lv0/b;->j(BB)J

    .line 596
    .line 597
    .line 598
    move-result-wide v12

    .line 599
    const-wide/32 v18, 0xbb80

    .line 600
    .line 601
    .line 602
    mul-long v12, v12, v18

    .line 603
    .line 604
    const-wide/32 v18, 0xf4240

    .line 605
    .line 606
    .line 607
    div-long v12, v12, v18

    .line 608
    .line 609
    long-to-int v2, v12

    .line 610
    iget v7, v10, Lf0/D;->c:I

    .line 611
    .line 612
    add-int/2addr v7, v2

    .line 613
    iput v7, v10, Lf0/D;->c:I

    .line 614
    .line 615
    int-to-long v12, v7

    .line 616
    iget v2, v10, Lf0/D;->b:I

    .line 617
    .line 618
    const/16 v25, 0x0

    .line 619
    .line 620
    move-object/from16 v20, v1

    .line 621
    .line 622
    move-wide/from16 v21, v12

    .line 623
    .line 624
    move/from16 v23, v2

    .line 625
    .line 626
    move/from16 v24, v5

    .line 627
    .line 628
    invoke-static/range {v20 .. v25}, Lf0/D;->a(Ljava/nio/ByteBuffer;JIIZ)V

    .line 629
    .line 630
    .line 631
    const/4 v12, 0x0

    .line 632
    :goto_c
    if-ge v12, v5, :cond_1a

    .line 633
    .line 634
    const/16 v2, 0xff

    .line 635
    .line 636
    if-lt v14, v2, :cond_19

    .line 637
    .line 638
    const/4 v7, -0x1

    .line 639
    invoke-virtual {v1, v7}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 640
    .line 641
    .line 642
    add-int/lit16 v7, v14, -0xff

    .line 643
    .line 644
    move v14, v7

    .line 645
    goto :goto_d

    .line 646
    :cond_19
    int-to-byte v7, v14

    .line 647
    invoke-virtual {v1, v7}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 648
    .line 649
    .line 650
    const/4 v14, 0x0

    .line 651
    :goto_d
    add-int/lit8 v12, v12, 0x1

    .line 652
    .line 653
    goto :goto_c

    .line 654
    :cond_1a
    move/from16 v2, v17

    .line 655
    .line 656
    :goto_e
    if-ge v11, v2, :cond_1b

    .line 657
    .line 658
    invoke-virtual {v6, v11}, Ljava/nio/ByteBuffer;->get(I)B

    .line 659
    .line 660
    .line 661
    move-result v5

    .line 662
    invoke-virtual {v1, v5}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 663
    .line 664
    .line 665
    add-int/lit8 v11, v11, 0x1

    .line 666
    .line 667
    goto :goto_e

    .line 668
    :cond_1b
    invoke-virtual {v6}, Ljava/nio/Buffer;->limit()I

    .line 669
    .line 670
    .line 671
    move-result v2

    .line 672
    invoke-virtual {v6, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 673
    .line 674
    .line 675
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 676
    .line 677
    .line 678
    iget v2, v10, Lf0/D;->b:I

    .line 679
    .line 680
    const/4 v5, 0x2

    .line 681
    if-ne v2, v5, :cond_1c

    .line 682
    .line 683
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    .line 684
    .line 685
    .line 686
    move-result-object v2

    .line 687
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->arrayOffset()I

    .line 688
    .line 689
    .line 690
    move-result v5

    .line 691
    add-int/2addr v5, v8

    .line 692
    add-int/lit8 v5, v5, 0x2c

    .line 693
    .line 694
    invoke-virtual {v1}, Ljava/nio/Buffer;->limit()I

    .line 695
    .line 696
    .line 697
    move-result v6

    .line 698
    invoke-virtual {v1}, Ljava/nio/Buffer;->position()I

    .line 699
    .line 700
    .line 701
    move-result v7

    .line 702
    sub-int/2addr v6, v7

    .line 703
    const/4 v7, 0x0

    .line 704
    invoke-static {v5, v6, v7, v2}, LY/x;->l(III[B)I

    .line 705
    .line 706
    .line 707
    move-result v2

    .line 708
    add-int/lit8 v8, v8, 0x42

    .line 709
    .line 710
    invoke-virtual {v1, v8, v2}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 711
    .line 712
    .line 713
    goto :goto_f

    .line 714
    :cond_1c
    const/4 v7, 0x0

    .line 715
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    .line 716
    .line 717
    .line 718
    move-result-object v2

    .line 719
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->arrayOffset()I

    .line 720
    .line 721
    .line 722
    move-result v5

    .line 723
    invoke-virtual {v1}, Ljava/nio/Buffer;->limit()I

    .line 724
    .line 725
    .line 726
    move-result v6

    .line 727
    invoke-virtual {v1}, Ljava/nio/Buffer;->position()I

    .line 728
    .line 729
    .line 730
    move-result v8

    .line 731
    sub-int/2addr v6, v8

    .line 732
    invoke-static {v5, v6, v7, v2}, LY/x;->l(III[B)I

    .line 733
    .line 734
    .line 735
    move-result v2

    .line 736
    const/16 v5, 0x16

    .line 737
    .line 738
    invoke-virtual {v1, v5, v2}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 739
    .line 740
    .line 741
    :goto_f
    iget v2, v10, Lf0/D;->b:I

    .line 742
    .line 743
    const/4 v5, 0x1

    .line 744
    add-int/2addr v2, v5

    .line 745
    iput v2, v10, Lf0/D;->b:I

    .line 746
    .line 747
    iput-object v1, v10, Lf0/D;->a:Ljava/nio/ByteBuffer;

    .line 748
    .line 749
    invoke-virtual {v4}, Lc0/f;->e()V

    .line 750
    .line 751
    .line 752
    iget-object v1, v10, Lf0/D;->a:Ljava/nio/ByteBuffer;

    .line 753
    .line 754
    invoke-virtual {v1}, Ljava/nio/Buffer;->remaining()I

    .line 755
    .line 756
    .line 757
    move-result v1

    .line 758
    invoke-virtual {v4, v1}, Lc0/f;->g(I)V

    .line 759
    .line 760
    .line 761
    iget-object v1, v4, Lc0/f;->k:Ljava/nio/ByteBuffer;

    .line 762
    .line 763
    iget-object v2, v10, Lf0/D;->a:Ljava/nio/ByteBuffer;

    .line 764
    .line 765
    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 766
    .line 767
    .line 768
    invoke-virtual {v4}, Lc0/f;->i()V

    .line 769
    .line 770
    .line 771
    goto :goto_11

    .line 772
    :cond_1d
    :goto_10
    const/4 v7, 0x0

    .line 773
    :goto_11
    invoke-virtual {v0}, Lk0/h;->k()Z

    .line 774
    .line 775
    .line 776
    move-result v1

    .line 777
    if-nez v1, :cond_1e

    .line 778
    .line 779
    goto :goto_12

    .line 780
    :cond_1e
    iget-wide v1, v15, Ld0/f;->r:J

    .line 781
    .line 782
    iget-wide v5, v0, Lk0/h;->p:J

    .line 783
    .line 784
    invoke-virtual {v15, v1, v2, v5, v6}, Lk0/s;->S(JJ)Z

    .line 785
    .line 786
    .line 787
    move-result v5

    .line 788
    iget-wide v8, v4, Lc0/f;->m:J

    .line 789
    .line 790
    invoke-virtual {v15, v1, v2, v8, v9}, Lk0/s;->S(JJ)Z

    .line 791
    .line 792
    .line 793
    move-result v1

    .line 794
    if-ne v5, v1, :cond_1f

    .line 795
    .line 796
    :goto_12
    invoke-virtual {v0, v4}, Lk0/h;->j(Lc0/f;)Z

    .line 797
    .line 798
    .line 799
    move-result v1

    .line 800
    if-nez v1, :cond_20

    .line 801
    .line 802
    :cond_1f
    const/4 v1, 0x1

    .line 803
    goto :goto_13

    .line 804
    :cond_20
    const/4 v1, 0x0

    .line 805
    const/4 v2, 0x1

    .line 806
    goto/16 :goto_2

    .line 807
    .line 808
    :goto_13
    iput-boolean v1, v15, Lk0/s;->o0:Z

    .line 809
    .line 810
    goto :goto_14

    .line 811
    :cond_21
    const/4 v1, 0x1

    .line 812
    const/4 v7, 0x0

    .line 813
    invoke-virtual {v15, v3}, Lk0/s;->Y(LB/c;)Ld0/h;

    .line 814
    .line 815
    .line 816
    :goto_14
    invoke-virtual {v0}, Lk0/h;->k()Z

    .line 817
    .line 818
    .line 819
    move-result v2

    .line 820
    if-eqz v2, :cond_22

    .line 821
    .line 822
    invoke-virtual {v0}, Lc0/f;->i()V

    .line 823
    .line 824
    .line 825
    :cond_22
    invoke-virtual {v0}, Lk0/h;->k()Z

    .line 826
    .line 827
    .line 828
    move-result v0

    .line 829
    if-nez v0, :cond_24

    .line 830
    .line 831
    iget-boolean v0, v15, Lk0/s;->z0:Z

    .line 832
    .line 833
    if-nez v0, :cond_24

    .line 834
    .line 835
    iget-boolean v0, v15, Lk0/s;->p0:Z

    .line 836
    .line 837
    if-eqz v0, :cond_23

    .line 838
    .line 839
    goto :goto_15

    .line 840
    :cond_23
    const/4 v14, 0x0

    .line 841
    goto :goto_16

    .line 842
    :cond_24
    :goto_15
    const/4 v14, 0x1

    .line 843
    :goto_16
    return v14
.end method

.method public abstract C(Lk0/o;LV/o;LV/o;)Ld0/h;
.end method

.method public D(Ljava/lang/IllegalStateException;Lk0/o;)Lk0/n;
    .locals 1

    .line 1
    new-instance v0, Lk0/n;

    .line 2
    .line 3
    invoke-direct {v0, p1, p2}, Lk0/n;-><init>(Ljava/lang/IllegalStateException;Lk0/o;)V

    .line 4
    .line 5
    .line 6
    return-object v0
.end method

.method public final E()V
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lk0/s;->p0:Z

    .line 3
    .line 4
    iget-object v1, p0, Lk0/s;->E:Lk0/h;

    .line 5
    .line 6
    invoke-virtual {v1}, Lk0/h;->e()V

    .line 7
    .line 8
    .line 9
    iget-object v1, p0, Lk0/s;->D:Lc0/f;

    .line 10
    .line 11
    invoke-virtual {v1}, Lc0/f;->e()V

    .line 12
    .line 13
    .line 14
    iput-boolean v0, p0, Lk0/s;->o0:Z

    .line 15
    .line 16
    iput-boolean v0, p0, Lk0/s;->n0:Z

    .line 17
    .line 18
    iget-object v1, p0, Lk0/s;->H:Lf0/D;

    .line 19
    .line 20
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    .line 22
    .line 23
    sget-object v2, LW/d;->a:Ljava/nio/ByteBuffer;

    .line 24
    .line 25
    iput-object v2, v1, Lf0/D;->a:Ljava/nio/ByteBuffer;

    .line 26
    .line 27
    iput v0, v1, Lf0/D;->c:I

    .line 28
    .line 29
    const/4 v0, 0x2

    .line 30
    iput v0, v1, Lf0/D;->b:I

    .line 31
    .line 32
    return-void
.end method

.method public final F()Z
    .locals 2

    .line 1
    iget-boolean v0, p0, Lk0/s;->u0:Z

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    if-eqz v0, :cond_1

    .line 5
    .line 6
    iput v1, p0, Lk0/s;->s0:I

    .line 7
    .line 8
    iget-boolean v0, p0, Lk0/s;->b0:Z

    .line 9
    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    const/4 v0, 0x3

    .line 13
    iput v0, p0, Lk0/s;->t0:I

    .line 14
    .line 15
    const/4 v0, 0x0

    .line 16
    return v0

    .line 17
    :cond_0
    const/4 v0, 0x2

    .line 18
    iput v0, p0, Lk0/s;->t0:I

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_1
    invoke-virtual {p0}, Lk0/s;->t0()V

    .line 22
    .line 23
    .line 24
    :goto_0
    return v1
.end method

.method public final G(JJ)Z
    .locals 21

    .line 1
    move-object/from16 v15, p0

    .line 2
    .line 3
    iget-object v5, v15, Lk0/s;->R:Lk0/l;

    .line 4
    .line 5
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    iget v0, v15, Lk0/s;->j0:I

    .line 9
    .line 10
    const/4 v14, 0x0

    .line 11
    const/4 v13, 0x1

    .line 12
    if-ltz v0, :cond_0

    .line 13
    .line 14
    const/4 v0, 0x1

    .line 15
    goto :goto_0

    .line 16
    :cond_0
    const/4 v0, 0x0

    .line 17
    :goto_0
    iget-object v12, v15, Lk0/s;->F:Landroid/media/MediaCodec$BufferInfo;

    .line 18
    .line 19
    if-nez v0, :cond_e

    .line 20
    .line 21
    iget-boolean v0, v15, Lk0/s;->c0:Z

    .line 22
    .line 23
    if-eqz v0, :cond_2

    .line 24
    .line 25
    iget-boolean v0, v15, Lk0/s;->v0:Z

    .line 26
    .line 27
    if-eqz v0, :cond_2

    .line 28
    .line 29
    :try_start_0
    invoke-interface {v5, v12}, Lk0/l;->h(Landroid/media/MediaCodec$BufferInfo;)I

    .line 30
    .line 31
    .line 32
    move-result v0
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 33
    goto :goto_1

    .line 34
    :catch_0
    invoke-virtual/range {p0 .. p0}, Lk0/s;->f0()V

    .line 35
    .line 36
    .line 37
    iget-boolean v0, v15, Lk0/s;->A0:Z

    .line 38
    .line 39
    if-eqz v0, :cond_1

    .line 40
    .line 41
    invoke-virtual/range {p0 .. p0}, Lk0/s;->i0()V

    .line 42
    .line 43
    .line 44
    :cond_1
    return v14

    .line 45
    :cond_2
    invoke-interface {v5, v12}, Lk0/l;->h(Landroid/media/MediaCodec$BufferInfo;)I

    .line 46
    .line 47
    .line 48
    move-result v0

    .line 49
    :goto_1
    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    .line 50
    .line 51
    .line 52
    .line 53
    .line 54
    if-gez v0, :cond_8

    .line 55
    .line 56
    const/4 v3, -0x2

    .line 57
    if-ne v0, v3, :cond_4

    .line 58
    .line 59
    iput-boolean v13, v15, Lk0/s;->w0:Z

    .line 60
    .line 61
    iget-object v0, v15, Lk0/s;->R:Lk0/l;

    .line 62
    .line 63
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 64
    .line 65
    .line 66
    invoke-interface {v0}, Lk0/l;->z()Landroid/media/MediaFormat;

    .line 67
    .line 68
    .line 69
    move-result-object v0

    .line 70
    iget v1, v15, Lk0/s;->Z:I

    .line 71
    .line 72
    if-eqz v1, :cond_3

    .line 73
    .line 74
    const-string v1, "width"

    .line 75
    .line 76
    invoke-virtual {v0, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    .line 77
    .line 78
    .line 79
    move-result v1

    .line 80
    const/16 v2, 0x20

    .line 81
    .line 82
    if-ne v1, v2, :cond_3

    .line 83
    .line 84
    const-string v1, "height"

    .line 85
    .line 86
    invoke-virtual {v0, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    .line 87
    .line 88
    .line 89
    move-result v1

    .line 90
    if-ne v1, v2, :cond_3

    .line 91
    .line 92
    iput-boolean v13, v15, Lk0/s;->e0:Z

    .line 93
    .line 94
    goto :goto_2

    .line 95
    :cond_3
    iput-object v0, v15, Lk0/s;->T:Landroid/media/MediaFormat;

    .line 96
    .line 97
    iput-boolean v13, v15, Lk0/s;->U:Z

    .line 98
    .line 99
    :goto_2
    return v13

    .line 100
    :cond_4
    iget-boolean v0, v15, Lk0/s;->f0:Z

    .line 101
    .line 102
    if-eqz v0, :cond_6

    .line 103
    .line 104
    iget-boolean v0, v15, Lk0/s;->z0:Z

    .line 105
    .line 106
    if-nez v0, :cond_5

    .line 107
    .line 108
    iget v0, v15, Lk0/s;->s0:I

    .line 109
    .line 110
    const/4 v3, 0x2

    .line 111
    if-ne v0, v3, :cond_6

    .line 112
    .line 113
    :cond_5
    invoke-virtual/range {p0 .. p0}, Lk0/s;->f0()V

    .line 114
    .line 115
    .line 116
    :cond_6
    iget-wide v3, v15, Lk0/s;->g0:J

    .line 117
    .line 118
    cmp-long v0, v3, v1

    .line 119
    .line 120
    if-eqz v0, :cond_7

    .line 121
    .line 122
    const-wide/16 v0, 0x64

    .line 123
    .line 124
    add-long/2addr v3, v0

    .line 125
    iget-object v0, v15, Ld0/f;->m:LY/s;

    .line 126
    .line 127
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 128
    .line 129
    .line 130
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 131
    .line 132
    .line 133
    move-result-wide v0

    .line 134
    cmp-long v2, v3, v0

    .line 135
    .line 136
    if-gez v2, :cond_7

    .line 137
    .line 138
    invoke-virtual/range {p0 .. p0}, Lk0/s;->f0()V

    .line 139
    .line 140
    .line 141
    :cond_7
    return v14

    .line 142
    :cond_8
    iget-boolean v3, v15, Lk0/s;->e0:Z

    .line 143
    .line 144
    if-eqz v3, :cond_9

    .line 145
    .line 146
    iput-boolean v14, v15, Lk0/s;->e0:Z

    .line 147
    .line 148
    invoke-interface {v5, v0}, Lk0/l;->m(I)V

    .line 149
    .line 150
    .line 151
    return v13

    .line 152
    :cond_9
    iget v3, v12, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 153
    .line 154
    if-nez v3, :cond_a

    .line 155
    .line 156
    iget v3, v12, Landroid/media/MediaCodec$BufferInfo;->flags:I

    .line 157
    .line 158
    and-int/lit8 v3, v3, 0x4

    .line 159
    .line 160
    if-eqz v3, :cond_a

    .line 161
    .line 162
    invoke-virtual/range {p0 .. p0}, Lk0/s;->f0()V

    .line 163
    .line 164
    .line 165
    return v14

    .line 166
    :cond_a
    iput v0, v15, Lk0/s;->j0:I

    .line 167
    .line 168
    invoke-interface {v5, v0}, Lk0/l;->p(I)Ljava/nio/ByteBuffer;

    .line 169
    .line 170
    .line 171
    move-result-object v0

    .line 172
    iput-object v0, v15, Lk0/s;->k0:Ljava/nio/ByteBuffer;

    .line 173
    .line 174
    if-eqz v0, :cond_b

    .line 175
    .line 176
    iget v3, v12, Landroid/media/MediaCodec$BufferInfo;->offset:I

    .line 177
    .line 178
    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 179
    .line 180
    .line 181
    iget-object v0, v15, Lk0/s;->k0:Ljava/nio/ByteBuffer;

    .line 182
    .line 183
    iget v3, v12, Landroid/media/MediaCodec$BufferInfo;->offset:I

    .line 184
    .line 185
    iget v4, v12, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 186
    .line 187
    add-int/2addr v3, v4

    .line 188
    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 189
    .line 190
    .line 191
    :cond_b
    iget-wide v3, v12, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 192
    .line 193
    iget-wide v6, v15, Ld0/f;->r:J

    .line 194
    .line 195
    cmp-long v0, v3, v6

    .line 196
    .line 197
    if-gez v0, :cond_c

    .line 198
    .line 199
    const/4 v0, 0x1

    .line 200
    goto :goto_3

    .line 201
    :cond_c
    const/4 v0, 0x0

    .line 202
    :goto_3
    iput-boolean v0, v15, Lk0/s;->l0:Z

    .line 203
    .line 204
    iget-wide v6, v15, Lk0/s;->y0:J

    .line 205
    .line 206
    cmp-long v0, v6, v1

    .line 207
    .line 208
    if-eqz v0, :cond_d

    .line 209
    .line 210
    cmp-long v0, v6, v3

    .line 211
    .line 212
    if-gtz v0, :cond_d

    .line 213
    .line 214
    const/4 v0, 0x1

    .line 215
    goto :goto_4

    .line 216
    :cond_d
    const/4 v0, 0x0

    .line 217
    :goto_4
    iput-boolean v0, v15, Lk0/s;->m0:Z

    .line 218
    .line 219
    invoke-virtual {v15, v3, v4}, Lk0/s;->u0(J)V

    .line 220
    .line 221
    .line 222
    :cond_e
    iget-boolean v0, v15, Lk0/s;->c0:Z

    .line 223
    .line 224
    if-eqz v0, :cond_10

    .line 225
    .line 226
    iget-boolean v0, v15, Lk0/s;->v0:Z

    .line 227
    .line 228
    if-eqz v0, :cond_10

    .line 229
    .line 230
    :try_start_1
    iget-object v6, v15, Lk0/s;->k0:Ljava/nio/ByteBuffer;

    .line 231
    .line 232
    iget v7, v15, Lk0/s;->j0:I

    .line 233
    .line 234
    iget v8, v12, Landroid/media/MediaCodec$BufferInfo;->flags:I

    .line 235
    .line 236
    iget-wide v10, v12, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 237
    .line 238
    iget-boolean v9, v15, Lk0/s;->l0:Z

    .line 239
    .line 240
    iget-boolean v3, v15, Lk0/s;->m0:Z

    .line 241
    .line 242
    iget-object v4, v15, Lk0/s;->J:LV/o;

    .line 243
    .line 244
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_2

    .line 245
    .line 246
    .line 247
    const/16 v16, 0x1

    .line 248
    .line 249
    move-object/from16 v0, p0

    .line 250
    .line 251
    move-wide/from16 v1, p1

    .line 252
    .line 253
    move/from16 v17, v3

    .line 254
    .line 255
    move-object/from16 v18, v4

    .line 256
    .line 257
    move-wide/from16 v3, p3

    .line 258
    .line 259
    move/from16 v19, v9

    .line 260
    .line 261
    move/from16 v9, v16

    .line 262
    .line 263
    move-object/from16 v20, v12

    .line 264
    .line 265
    move/from16 v12, v19

    .line 266
    .line 267
    const/16 v16, 0x1

    .line 268
    .line 269
    move/from16 v13, v17

    .line 270
    .line 271
    const/16 v17, 0x0

    .line 272
    .line 273
    move-object/from16 v14, v18

    .line 274
    .line 275
    :try_start_2
    invoke-virtual/range {v0 .. v14}, Lk0/s;->g0(JJLk0/l;Ljava/nio/ByteBuffer;IIIJZZLV/o;)Z

    .line 276
    .line 277
    .line 278
    move-result v0
    :try_end_2
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_1

    .line 279
    move-object/from16 v15, v20

    .line 280
    .line 281
    goto :goto_7

    .line 282
    :catch_1
    :goto_5
    nop

    .line 283
    goto :goto_6

    .line 284
    :catch_2
    const/16 v17, 0x0

    .line 285
    .line 286
    goto :goto_5

    .line 287
    :goto_6
    invoke-virtual/range {p0 .. p0}, Lk0/s;->f0()V

    .line 288
    .line 289
    .line 290
    iget-boolean v0, v15, Lk0/s;->A0:Z

    .line 291
    .line 292
    if-eqz v0, :cond_f

    .line 293
    .line 294
    invoke-virtual/range {p0 .. p0}, Lk0/s;->i0()V

    .line 295
    .line 296
    .line 297
    :cond_f
    return v17

    .line 298
    :cond_10
    move-object/from16 v20, v12

    .line 299
    .line 300
    const/16 v16, 0x1

    .line 301
    .line 302
    const/16 v17, 0x0

    .line 303
    .line 304
    iget-object v6, v15, Lk0/s;->k0:Ljava/nio/ByteBuffer;

    .line 305
    .line 306
    iget v7, v15, Lk0/s;->j0:I

    .line 307
    .line 308
    move-object/from16 v14, v20

    .line 309
    .line 310
    iget v8, v14, Landroid/media/MediaCodec$BufferInfo;->flags:I

    .line 311
    .line 312
    iget-wide v10, v14, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 313
    .line 314
    iget-boolean v12, v15, Lk0/s;->l0:Z

    .line 315
    .line 316
    iget-boolean v13, v15, Lk0/s;->m0:Z

    .line 317
    .line 318
    iget-object v9, v15, Lk0/s;->J:LV/o;

    .line 319
    .line 320
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 321
    .line 322
    .line 323
    const/16 v18, 0x1

    .line 324
    .line 325
    move-object/from16 v0, p0

    .line 326
    .line 327
    move-wide/from16 v1, p1

    .line 328
    .line 329
    move-wide/from16 v3, p3

    .line 330
    .line 331
    move-object/from16 v19, v9

    .line 332
    .line 333
    move/from16 v9, v18

    .line 334
    .line 335
    move-object v15, v14

    .line 336
    move-object/from16 v14, v19

    .line 337
    .line 338
    invoke-virtual/range {v0 .. v14}, Lk0/s;->g0(JJLk0/l;Ljava/nio/ByteBuffer;IIIJZZLV/o;)Z

    .line 339
    .line 340
    .line 341
    move-result v0

    .line 342
    :goto_7
    if-eqz v0, :cond_14

    .line 343
    .line 344
    iget-wide v0, v15, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 345
    .line 346
    move-object/from16 v2, p0

    .line 347
    .line 348
    move-object v3, v15

    .line 349
    invoke-virtual {v2, v0, v1}, Lk0/s;->b0(J)V

    .line 350
    .line 351
    .line 352
    iget v0, v3, Landroid/media/MediaCodec$BufferInfo;->flags:I

    .line 353
    .line 354
    and-int/lit8 v0, v0, 0x4

    .line 355
    .line 356
    if-eqz v0, :cond_11

    .line 357
    .line 358
    const/4 v14, 0x1

    .line 359
    goto :goto_8

    .line 360
    :cond_11
    const/4 v14, 0x0

    .line 361
    :goto_8
    if-nez v14, :cond_12

    .line 362
    .line 363
    iget-boolean v0, v2, Lk0/s;->v0:Z

    .line 364
    .line 365
    if-eqz v0, :cond_12

    .line 366
    .line 367
    iget-boolean v0, v2, Lk0/s;->m0:Z

    .line 368
    .line 369
    if-eqz v0, :cond_12

    .line 370
    .line 371
    iget-object v0, v2, Ld0/f;->m:LY/s;

    .line 372
    .line 373
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 374
    .line 375
    .line 376
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 377
    .line 378
    .line 379
    move-result-wide v0

    .line 380
    iput-wide v0, v2, Lk0/s;->g0:J

    .line 381
    .line 382
    :cond_12
    const/4 v0, -0x1

    .line 383
    iput v0, v2, Lk0/s;->j0:I

    .line 384
    .line 385
    const/4 v0, 0x0

    .line 386
    iput-object v0, v2, Lk0/s;->k0:Ljava/nio/ByteBuffer;

    .line 387
    .line 388
    if-nez v14, :cond_13

    .line 389
    .line 390
    return v16

    .line 391
    :cond_13
    invoke-virtual/range {p0 .. p0}, Lk0/s;->f0()V

    .line 392
    .line 393
    .line 394
    goto :goto_9

    .line 395
    :cond_14
    move-object/from16 v2, p0

    .line 396
    .line 397
    :goto_9
    return v17
.end method

.method public final H()Z
    .locals 14

    .line 1
    iget-object v0, p0, Lk0/s;->R:Lk0/l;

    .line 2
    .line 3
    const/4 v6, 0x0

    .line 4
    if-eqz v0, :cond_1c

    .line 5
    .line 6
    iget v1, p0, Lk0/s;->s0:I

    .line 7
    .line 8
    const/4 v7, 0x2

    .line 9
    if-eq v1, v7, :cond_1c

    .line 10
    .line 11
    iget-boolean v1, p0, Lk0/s;->z0:Z

    .line 12
    .line 13
    if-eqz v1, :cond_0

    .line 14
    .line 15
    goto/16 :goto_6

    .line 16
    .line 17
    :cond_0
    iget v1, p0, Lk0/s;->i0:I

    .line 18
    .line 19
    iget-object v8, p0, Lk0/s;->C:Lc0/f;

    .line 20
    .line 21
    if-gez v1, :cond_2

    .line 22
    .line 23
    invoke-interface {v0}, Lk0/l;->s()I

    .line 24
    .line 25
    .line 26
    move-result v1

    .line 27
    iput v1, p0, Lk0/s;->i0:I

    .line 28
    .line 29
    if-gez v1, :cond_1

    .line 30
    .line 31
    return v6

    .line 32
    :cond_1
    invoke-interface {v0, v1}, Lk0/l;->j(I)Ljava/nio/ByteBuffer;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    iput-object v1, v8, Lc0/f;->k:Ljava/nio/ByteBuffer;

    .line 37
    .line 38
    invoke-virtual {v8}, Lc0/f;->e()V

    .line 39
    .line 40
    .line 41
    :cond_2
    iget v1, p0, Lk0/s;->s0:I

    .line 42
    .line 43
    const/4 v9, 0x1

    .line 44
    const/4 v10, 0x0

    .line 45
    const/4 v11, -0x1

    .line 46
    if-ne v1, v9, :cond_4

    .line 47
    .line 48
    iget-boolean v1, p0, Lk0/s;->f0:Z

    .line 49
    .line 50
    if-eqz v1, :cond_3

    .line 51
    .line 52
    goto :goto_0

    .line 53
    :cond_3
    iput-boolean v9, p0, Lk0/s;->v0:Z

    .line 54
    .line 55
    iget v1, p0, Lk0/s;->i0:I

    .line 56
    .line 57
    const/4 v5, 0x4

    .line 58
    const/4 v2, 0x0

    .line 59
    const-wide/16 v3, 0x0

    .line 60
    .line 61
    invoke-interface/range {v0 .. v5}, Lk0/l;->f(IIJI)V

    .line 62
    .line 63
    .line 64
    iput v11, p0, Lk0/s;->i0:I

    .line 65
    .line 66
    iput-object v10, v8, Lc0/f;->k:Ljava/nio/ByteBuffer;

    .line 67
    .line 68
    :goto_0
    iput v7, p0, Lk0/s;->s0:I

    .line 69
    .line 70
    return v6

    .line 71
    :cond_4
    iget-boolean v1, p0, Lk0/s;->d0:Z

    .line 72
    .line 73
    if-eqz v1, :cond_5

    .line 74
    .line 75
    iput-boolean v6, p0, Lk0/s;->d0:Z

    .line 76
    .line 77
    iget-object v1, v8, Lc0/f;->k:Ljava/nio/ByteBuffer;

    .line 78
    .line 79
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 80
    .line 81
    .line 82
    sget-object v2, Lk0/s;->I0:[B

    .line 83
    .line 84
    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 85
    .line 86
    .line 87
    iget v1, p0, Lk0/s;->i0:I

    .line 88
    .line 89
    const/4 v5, 0x0

    .line 90
    const/16 v2, 0x26

    .line 91
    .line 92
    const-wide/16 v3, 0x0

    .line 93
    .line 94
    invoke-interface/range {v0 .. v5}, Lk0/l;->f(IIJI)V

    .line 95
    .line 96
    .line 97
    iput v11, p0, Lk0/s;->i0:I

    .line 98
    .line 99
    iput-object v10, v8, Lc0/f;->k:Ljava/nio/ByteBuffer;

    .line 100
    .line 101
    iput-boolean v9, p0, Lk0/s;->u0:Z

    .line 102
    .line 103
    return v9

    .line 104
    :cond_5
    iget v1, p0, Lk0/s;->r0:I

    .line 105
    .line 106
    if-ne v1, v9, :cond_7

    .line 107
    .line 108
    const/4 v1, 0x0

    .line 109
    :goto_1
    iget-object v2, p0, Lk0/s;->S:LV/o;

    .line 110
    .line 111
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 112
    .line 113
    .line 114
    iget-object v2, v2, LV/o;->q:Ljava/util/List;

    .line 115
    .line 116
    invoke-interface {v2}, Ljava/util/List;->size()I

    .line 117
    .line 118
    .line 119
    move-result v2

    .line 120
    if-ge v1, v2, :cond_6

    .line 121
    .line 122
    iget-object v2, p0, Lk0/s;->S:LV/o;

    .line 123
    .line 124
    iget-object v2, v2, LV/o;->q:Ljava/util/List;

    .line 125
    .line 126
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 127
    .line 128
    .line 129
    move-result-object v2

    .line 130
    check-cast v2, [B

    .line 131
    .line 132
    iget-object v3, v8, Lc0/f;->k:Ljava/nio/ByteBuffer;

    .line 133
    .line 134
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 135
    .line 136
    .line 137
    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 138
    .line 139
    .line 140
    add-int/lit8 v1, v1, 0x1

    .line 141
    .line 142
    goto :goto_1

    .line 143
    :cond_6
    iput v7, p0, Lk0/s;->r0:I

    .line 144
    .line 145
    :cond_7
    iget-object v1, v8, Lc0/f;->k:Ljava/nio/ByteBuffer;

    .line 146
    .line 147
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 148
    .line 149
    .line 150
    invoke-virtual {v1}, Ljava/nio/Buffer;->position()I

    .line 151
    .line 152
    .line 153
    move-result v1

    .line 154
    iget-object v2, p0, Ld0/f;->i:LB/c;

    .line 155
    .line 156
    invoke-virtual {v2}, LB/c;->F()V

    .line 157
    .line 158
    .line 159
    :try_start_0
    invoke-virtual {p0, v2, v8, v6}, Ld0/f;->u(LB/c;Lc0/f;I)I

    .line 160
    .line 161
    .line 162
    move-result v3
    :try_end_0
    .catch Lc0/e; {:try_start_0 .. :try_end_0} :catch_0

    .line 163
    const/4 v4, -0x3

    .line 164
    if-ne v3, v4, :cond_9

    .line 165
    .line 166
    invoke-virtual {p0}, Ld0/f;->j()Z

    .line 167
    .line 168
    .line 169
    move-result v0

    .line 170
    if-eqz v0, :cond_8

    .line 171
    .line 172
    iget-wide v0, p0, Lk0/s;->x0:J

    .line 173
    .line 174
    iput-wide v0, p0, Lk0/s;->y0:J

    .line 175
    .line 176
    :cond_8
    return v6

    .line 177
    :cond_9
    const/4 v4, -0x5

    .line 178
    if-ne v3, v4, :cond_b

    .line 179
    .line 180
    iget v0, p0, Lk0/s;->r0:I

    .line 181
    .line 182
    if-ne v0, v7, :cond_a

    .line 183
    .line 184
    invoke-virtual {v8}, Lc0/f;->e()V

    .line 185
    .line 186
    .line 187
    iput v9, p0, Lk0/s;->r0:I

    .line 188
    .line 189
    :cond_a
    invoke-virtual {p0, v2}, Lk0/s;->Y(LB/c;)Ld0/h;

    .line 190
    .line 191
    .line 192
    return v9

    .line 193
    :cond_b
    const/4 v2, 0x4

    .line 194
    invoke-virtual {v8, v2}, LZ/d;->d(I)Z

    .line 195
    .line 196
    .line 197
    move-result v2

    .line 198
    if-eqz v2, :cond_f

    .line 199
    .line 200
    iget-wide v1, p0, Lk0/s;->x0:J

    .line 201
    .line 202
    iput-wide v1, p0, Lk0/s;->y0:J

    .line 203
    .line 204
    iget v1, p0, Lk0/s;->r0:I

    .line 205
    .line 206
    if-ne v1, v7, :cond_c

    .line 207
    .line 208
    invoke-virtual {v8}, Lc0/f;->e()V

    .line 209
    .line 210
    .line 211
    iput v9, p0, Lk0/s;->r0:I

    .line 212
    .line 213
    :cond_c
    iput-boolean v9, p0, Lk0/s;->z0:Z

    .line 214
    .line 215
    iget-boolean v1, p0, Lk0/s;->u0:Z

    .line 216
    .line 217
    if-nez v1, :cond_d

    .line 218
    .line 219
    invoke-virtual {p0}, Lk0/s;->f0()V

    .line 220
    .line 221
    .line 222
    return v6

    .line 223
    :cond_d
    iget-boolean v1, p0, Lk0/s;->f0:Z

    .line 224
    .line 225
    if-eqz v1, :cond_e

    .line 226
    .line 227
    goto :goto_2

    .line 228
    :cond_e
    iput-boolean v9, p0, Lk0/s;->v0:Z

    .line 229
    .line 230
    iget v1, p0, Lk0/s;->i0:I

    .line 231
    .line 232
    const/4 v5, 0x4

    .line 233
    const/4 v2, 0x0

    .line 234
    const-wide/16 v3, 0x0

    .line 235
    .line 236
    invoke-interface/range {v0 .. v5}, Lk0/l;->f(IIJI)V

    .line 237
    .line 238
    .line 239
    iput v11, p0, Lk0/s;->i0:I

    .line 240
    .line 241
    iput-object v10, v8, Lc0/f;->k:Ljava/nio/ByteBuffer;

    .line 242
    .line 243
    :goto_2
    return v6

    .line 244
    :cond_f
    iget-boolean v2, p0, Lk0/s;->u0:Z

    .line 245
    .line 246
    if-nez v2, :cond_11

    .line 247
    .line 248
    invoke-virtual {v8, v9}, LZ/d;->d(I)Z

    .line 249
    .line 250
    .line 251
    move-result v2

    .line 252
    if-nez v2, :cond_11

    .line 253
    .line 254
    invoke-virtual {v8}, Lc0/f;->e()V

    .line 255
    .line 256
    .line 257
    iget v0, p0, Lk0/s;->r0:I

    .line 258
    .line 259
    if-ne v0, v7, :cond_10

    .line 260
    .line 261
    iput v9, p0, Lk0/s;->r0:I

    .line 262
    .line 263
    :cond_10
    return v9

    .line 264
    :cond_11
    invoke-virtual {p0, v8}, Lk0/s;->p0(Lc0/f;)Z

    .line 265
    .line 266
    .line 267
    move-result v2

    .line 268
    if-eqz v2, :cond_12

    .line 269
    .line 270
    invoke-virtual {v8}, Lc0/f;->e()V

    .line 271
    .line 272
    .line 273
    iget-object v0, p0, Lk0/s;->E0:Ld0/g;

    .line 274
    .line 275
    iget v1, v0, Ld0/g;->d:I

    .line 276
    .line 277
    add-int/2addr v1, v9

    .line 278
    iput v1, v0, Ld0/g;->d:I

    .line 279
    .line 280
    return v9

    .line 281
    :cond_12
    const/high16 v2, 0x40000000    # 2.0f

    .line 282
    .line 283
    invoke-virtual {v8, v2}, LZ/d;->d(I)Z

    .line 284
    .line 285
    .line 286
    move-result v2

    .line 287
    if-eqz v2, :cond_15

    .line 288
    .line 289
    iget-object v3, v8, Lc0/f;->j:Lc0/b;

    .line 290
    .line 291
    if-nez v1, :cond_13

    .line 292
    .line 293
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 294
    .line 295
    .line 296
    goto :goto_3

    .line 297
    :cond_13
    iget-object v4, v3, Lc0/b;->d:[I

    .line 298
    .line 299
    if-nez v4, :cond_14

    .line 300
    .line 301
    new-array v4, v9, [I

    .line 302
    .line 303
    iput-object v4, v3, Lc0/b;->d:[I

    .line 304
    .line 305
    iget-object v5, v3, Lc0/b;->i:Landroid/media/MediaCodec$CryptoInfo;

    .line 306
    .line 307
    iput-object v4, v5, Landroid/media/MediaCodec$CryptoInfo;->numBytesOfClearData:[I

    .line 308
    .line 309
    :cond_14
    iget-object v3, v3, Lc0/b;->d:[I

    .line 310
    .line 311
    aget v4, v3, v6

    .line 312
    .line 313
    add-int/2addr v4, v1

    .line 314
    aput v4, v3, v6

    .line 315
    .line 316
    :cond_15
    :goto_3
    iget-wide v3, v8, Lc0/f;->m:J

    .line 317
    .line 318
    iget-boolean v1, p0, Lk0/s;->B0:Z

    .line 319
    .line 320
    if-eqz v1, :cond_17

    .line 321
    .line 322
    iget-object v1, p0, Lk0/s;->G:Ljava/util/ArrayDeque;

    .line 323
    .line 324
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 325
    .line 326
    .line 327
    move-result v5

    .line 328
    if-nez v5, :cond_16

    .line 329
    .line 330
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->peekLast()Ljava/lang/Object;

    .line 331
    .line 332
    .line 333
    move-result-object v1

    .line 334
    check-cast v1, Lk0/r;

    .line 335
    .line 336
    iget-object v1, v1, Lk0/r;->d:LP0/e;

    .line 337
    .line 338
    iget-object v5, p0, Lk0/s;->I:LV/o;

    .line 339
    .line 340
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 341
    .line 342
    .line 343
    invoke-virtual {v1, v3, v4, v5}, LP0/e;->a(JLjava/lang/Object;)V

    .line 344
    .line 345
    .line 346
    goto :goto_4

    .line 347
    :cond_16
    iget-object v1, p0, Lk0/s;->F0:Lk0/r;

    .line 348
    .line 349
    iget-object v1, v1, Lk0/r;->d:LP0/e;

    .line 350
    .line 351
    iget-object v5, p0, Lk0/s;->I:LV/o;

    .line 352
    .line 353
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 354
    .line 355
    .line 356
    invoke-virtual {v1, v3, v4, v5}, LP0/e;->a(JLjava/lang/Object;)V

    .line 357
    .line 358
    .line 359
    :goto_4
    iput-boolean v6, p0, Lk0/s;->B0:Z

    .line 360
    .line 361
    :cond_17
    iget-wide v12, p0, Lk0/s;->x0:J

    .line 362
    .line 363
    invoke-static {v12, v13, v3, v4}, Ljava/lang/Math;->max(JJ)J

    .line 364
    .line 365
    .line 366
    move-result-wide v12

    .line 367
    iput-wide v12, p0, Lk0/s;->x0:J

    .line 368
    .line 369
    invoke-virtual {p0}, Ld0/f;->j()Z

    .line 370
    .line 371
    .line 372
    move-result v1

    .line 373
    if-nez v1, :cond_18

    .line 374
    .line 375
    const/high16 v1, 0x20000000

    .line 376
    .line 377
    invoke-virtual {v8, v1}, LZ/d;->d(I)Z

    .line 378
    .line 379
    .line 380
    move-result v1

    .line 381
    if-eqz v1, :cond_19

    .line 382
    .line 383
    :cond_18
    iget-wide v12, p0, Lk0/s;->x0:J

    .line 384
    .line 385
    iput-wide v12, p0, Lk0/s;->y0:J

    .line 386
    .line 387
    :cond_19
    invoke-virtual {v8}, Lc0/f;->i()V

    .line 388
    .line 389
    .line 390
    const/high16 v1, 0x10000000

    .line 391
    .line 392
    invoke-virtual {v8, v1}, LZ/d;->d(I)Z

    .line 393
    .line 394
    .line 395
    move-result v1

    .line 396
    if-eqz v1, :cond_1a

    .line 397
    .line 398
    invoke-virtual {p0, v8}, Lk0/s;->Q(Lc0/f;)V

    .line 399
    .line 400
    .line 401
    :cond_1a
    invoke-virtual {p0, v8}, Lk0/s;->d0(Lc0/f;)V

    .line 402
    .line 403
    .line 404
    invoke-virtual {p0, v8}, Lk0/s;->L(Lc0/f;)I

    .line 405
    .line 406
    .line 407
    move-result v5

    .line 408
    if-eqz v2, :cond_1b

    .line 409
    .line 410
    iget v1, p0, Lk0/s;->i0:I

    .line 411
    .line 412
    iget-object v2, v8, Lc0/f;->j:Lc0/b;

    .line 413
    .line 414
    invoke-interface/range {v0 .. v5}, Lk0/l;->e(ILc0/b;JI)V

    .line 415
    .line 416
    .line 417
    goto :goto_5

    .line 418
    :cond_1b
    iget v1, p0, Lk0/s;->i0:I

    .line 419
    .line 420
    iget-object v2, v8, Lc0/f;->k:Ljava/nio/ByteBuffer;

    .line 421
    .line 422
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 423
    .line 424
    .line 425
    invoke-virtual {v2}, Ljava/nio/Buffer;->limit()I

    .line 426
    .line 427
    .line 428
    move-result v2

    .line 429
    invoke-interface/range {v0 .. v5}, Lk0/l;->f(IIJI)V

    .line 430
    .line 431
    .line 432
    :goto_5
    iput v11, p0, Lk0/s;->i0:I

    .line 433
    .line 434
    iput-object v10, v8, Lc0/f;->k:Ljava/nio/ByteBuffer;

    .line 435
    .line 436
    iput-boolean v9, p0, Lk0/s;->u0:Z

    .line 437
    .line 438
    iput v6, p0, Lk0/s;->r0:I

    .line 439
    .line 440
    iget-object v0, p0, Lk0/s;->E0:Ld0/g;

    .line 441
    .line 442
    iget v1, v0, Ld0/g;->c:I

    .line 443
    .line 444
    add-int/2addr v1, v9

    .line 445
    iput v1, v0, Ld0/g;->c:I

    .line 446
    .line 447
    return v9

    .line 448
    :catch_0
    move-exception v0

    .line 449
    invoke-virtual {p0, v0}, Lk0/s;->V(Ljava/lang/Exception;)V

    .line 450
    .line 451
    .line 452
    invoke-virtual {p0, v6}, Lk0/s;->h0(I)Z

    .line 453
    .line 454
    .line 455
    invoke-virtual {p0}, Lk0/s;->I()V

    .line 456
    .line 457
    .line 458
    return v9

    .line 459
    :cond_1c
    :goto_6
    return v6
.end method

.method public final I()V
    .locals 1

    .line 1
    :try_start_0
    iget-object v0, p0, Lk0/s;->R:Lk0/l;

    .line 2
    .line 3
    invoke-static {v0}, LY/l;->j(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    invoke-interface {v0}, Lk0/l;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 7
    .line 8
    .line 9
    invoke-virtual {p0}, Lk0/s;->k0()V

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :catchall_0
    move-exception v0

    .line 14
    invoke-virtual {p0}, Lk0/s;->k0()V

    .line 15
    .line 16
    .line 17
    throw v0
.end method

.method public final J()Z
    .locals 5

    .line 1
    iget-object v0, p0, Lk0/s;->R:Lk0/l;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    return v1

    .line 7
    :cond_0
    iget v0, p0, Lk0/s;->t0:I

    .line 8
    .line 9
    const/4 v2, 0x3

    .line 10
    const/4 v3, 0x1

    .line 11
    if-eq v0, v2, :cond_5

    .line 12
    .line 13
    iget-boolean v2, p0, Lk0/s;->a0:Z

    .line 14
    .line 15
    if-eqz v2, :cond_1

    .line 16
    .line 17
    iget-boolean v2, p0, Lk0/s;->w0:Z

    .line 18
    .line 19
    if-eqz v2, :cond_5

    .line 20
    .line 21
    :cond_1
    iget-boolean v2, p0, Lk0/s;->b0:Z

    .line 22
    .line 23
    if-eqz v2, :cond_2

    .line 24
    .line 25
    iget-boolean v2, p0, Lk0/s;->v0:Z

    .line 26
    .line 27
    if-eqz v2, :cond_2

    .line 28
    .line 29
    goto :goto_2

    .line 30
    :cond_2
    const/4 v2, 0x2

    .line 31
    if-ne v0, v2, :cond_4

    .line 32
    .line 33
    sget v0, LY/x;->a:I

    .line 34
    .line 35
    const/16 v2, 0x17

    .line 36
    .line 37
    if-lt v0, v2, :cond_3

    .line 38
    .line 39
    const/4 v4, 0x1

    .line 40
    goto :goto_0

    .line 41
    :cond_3
    const/4 v4, 0x0

    .line 42
    :goto_0
    invoke-static {v4}, LY/l;->i(Z)V

    .line 43
    .line 44
    .line 45
    if-lt v0, v2, :cond_4

    .line 46
    .line 47
    :try_start_0
    invoke-virtual {p0}, Lk0/s;->t0()V
    :try_end_0
    .catch Ld0/n; {:try_start_0 .. :try_end_0} :catch_0

    .line 48
    .line 49
    .line 50
    goto :goto_1

    .line 51
    :catch_0
    move-exception v0

    .line 52
    const-string v1, "MediaCodecRenderer"

    .line 53
    .line 54
    const-string v2, "Failed to update the DRM session, releasing the codec instead."

    .line 55
    .line 56
    invoke-static {v1, v2, v0}, LY/l;->A(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 57
    .line 58
    .line 59
    invoke-virtual {p0}, Lk0/s;->i0()V

    .line 60
    .line 61
    .line 62
    return v3

    .line 63
    :cond_4
    :goto_1
    invoke-virtual {p0}, Lk0/s;->I()V

    .line 64
    .line 65
    .line 66
    return v1

    .line 67
    :cond_5
    :goto_2
    invoke-virtual {p0}, Lk0/s;->i0()V

    .line 68
    .line 69
    .line 70
    return v3
.end method

.method public final K(Z)Ljava/util/List;
    .locals 4

    .line 1
    iget-object v0, p0, Lk0/s;->I:LV/o;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lk0/s;->y:Lk0/j;

    .line 7
    .line 8
    invoke-virtual {p0, v1, v0, p1}, Lk0/s;->O(Lk0/j;LV/o;Z)Ljava/util/ArrayList;

    .line 9
    .line 10
    .line 11
    move-result-object v2

    .line 12
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    .line 13
    .line 14
    .line 15
    move-result v3

    .line 16
    if-eqz v3, :cond_0

    .line 17
    .line 18
    if-eqz p1, :cond_0

    .line 19
    .line 20
    const/4 p1, 0x0

    .line 21
    invoke-virtual {p0, v1, v0, p1}, Lk0/s;->O(Lk0/j;LV/o;Z)Ljava/util/ArrayList;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    .line 26
    .line 27
    .line 28
    move-result p1

    .line 29
    if-nez p1, :cond_0

    .line 30
    .line 31
    new-instance p1, Ljava/lang/StringBuilder;

    .line 32
    .line 33
    const-string v1, "Drm session requires secure decoder for "

    .line 34
    .line 35
    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    iget-object v0, v0, LV/o;->n:Ljava/lang/String;

    .line 39
    .line 40
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    const-string v0, ", but no secure decoder available. Trying to proceed with "

    .line 44
    .line 45
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 49
    .line 50
    .line 51
    const-string v0, "."

    .line 52
    .line 53
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 54
    .line 55
    .line 56
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object p1

    .line 60
    const-string v0, "MediaCodecRenderer"

    .line 61
    .line 62
    invoke-static {v0, p1}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    .line 64
    .line 65
    :cond_0
    return-object v2
.end method

.method public L(Lc0/f;)I
    .locals 0

    .line 1
    const/4 p1, 0x0

    .line 2
    return p1
.end method

.method public M()Z
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    return v0
.end method

.method public abstract N(F[LV/o;)F
.end method

.method public abstract O(Lk0/j;LV/o;Z)Ljava/util/ArrayList;
.end method

.method public abstract P(Lk0/o;LV/o;Landroid/media/MediaCrypto;F)Le0/d;
.end method

.method public abstract Q(Lc0/f;)V
.end method

.method public final R(Lk0/o;Landroid/media/MediaCrypto;)V
    .locals 12

    .line 1
    const-string v0, "createCodec:"

    .line 2
    .line 3
    iget-object v1, p0, Lk0/s;->I:LV/o;

    .line 4
    .line 5
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    iget-object v7, p1, Lk0/o;->a:Ljava/lang/String;

    .line 9
    .line 10
    sget v2, LY/x;->a:I

    .line 11
    .line 12
    const/high16 v3, -0x40800000    # -1.0f

    .line 13
    .line 14
    const/16 v4, 0x17

    .line 15
    .line 16
    if-ge v2, v4, :cond_0

    .line 17
    .line 18
    const/high16 v5, -0x40800000    # -1.0f

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_0
    iget v5, p0, Lk0/s;->Q:F

    .line 22
    .line 23
    iget-object v6, p0, Ld0/f;->p:[LV/o;

    .line 24
    .line 25
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 26
    .line 27
    .line 28
    invoke-virtual {p0, v5, v6}, Lk0/s;->N(F[LV/o;)F

    .line 29
    .line 30
    .line 31
    move-result v5

    .line 32
    :goto_0
    iget v6, p0, Lk0/s;->A:F

    .line 33
    .line 34
    cmpg-float v6, v5, v6

    .line 35
    .line 36
    if-gtz v6, :cond_1

    .line 37
    .line 38
    goto :goto_1

    .line 39
    :cond_1
    move v3, v5

    .line 40
    :goto_1
    invoke-virtual {p0, v1}, Lk0/s;->e0(LV/o;)V

    .line 41
    .line 42
    .line 43
    iget-object v5, p0, Ld0/f;->m:LY/s;

    .line 44
    .line 45
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 46
    .line 47
    .line 48
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 49
    .line 50
    .line 51
    move-result-wide v5

    .line 52
    invoke-virtual {p0, p1, v1, p2, v3}, Lk0/s;->P(Lk0/o;LV/o;Landroid/media/MediaCrypto;F)Le0/d;

    .line 53
    .line 54
    .line 55
    move-result-object p2

    .line 56
    const/16 v8, 0x1f

    .line 57
    .line 58
    if-lt v2, v8, :cond_2

    .line 59
    .line 60
    iget-object v8, p0, Ld0/f;->l:Le0/l;

    .line 61
    .line 62
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 63
    .line 64
    .line 65
    iget-object v8, v8, Le0/l;->b:Le0/k;

    .line 66
    .line 67
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 68
    .line 69
    .line 70
    iget-object v8, v8, Le0/k;->a:Landroid/media/metrics/LogSessionId;

    .line 71
    .line 72
    invoke-static {}, LE/c;->d()Landroid/media/metrics/LogSessionId;

    .line 73
    .line 74
    .line 75
    move-result-object v9

    .line 76
    invoke-static {v8, v9}, Le0/i;->o(Landroid/media/metrics/LogSessionId;Ljava/lang/Object;)Z

    .line 77
    .line 78
    .line 79
    move-result v9

    .line 80
    if-nez v9, :cond_2

    .line 81
    .line 82
    iget-object v9, p2, Le0/d;->c:Ljava/lang/Object;

    .line 83
    .line 84
    check-cast v9, Landroid/media/MediaFormat;

    .line 85
    .line 86
    const-string v10, "log-session-id"

    .line 87
    .line 88
    invoke-static {v8}, Le0/i;->g(Landroid/media/metrics/LogSessionId;)Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object v8

    .line 92
    invoke-virtual {v9, v10, v8}, Landroid/media/MediaFormat;->setString(Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    .line 94
    .line 95
    :cond_2
    :try_start_0
    new-instance v8, Ljava/lang/StringBuilder;

    .line 96
    .line 97
    invoke-direct {v8, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 98
    .line 99
    .line 100
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 101
    .line 102
    .line 103
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 104
    .line 105
    .line 106
    move-result-object v0

    .line 107
    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 108
    .line 109
    .line 110
    iget-object v0, p0, Lk0/s;->x:Lk0/k;

    .line 111
    .line 112
    invoke-interface {v0, p2}, Lk0/k;->E(Le0/d;)Lk0/l;

    .line 113
    .line 114
    .line 115
    move-result-object p2

    .line 116
    iput-object p2, p0, Lk0/s;->R:Lk0/l;

    .line 117
    .line 118
    new-instance v0, Lh/M;

    .line 119
    .line 120
    invoke-direct {v0, p0}, Lh/M;-><init>(Ljava/lang/Object;)V

    .line 121
    .line 122
    .line 123
    invoke-interface {p2, v0}, Lk0/l;->C(Lh/M;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 124
    .line 125
    .line 126
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 127
    .line 128
    .line 129
    iget-object p2, p0, Ld0/f;->m:LY/s;

    .line 130
    .line 131
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 132
    .line 133
    .line 134
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 135
    .line 136
    .line 137
    move-result-wide v8

    .line 138
    invoke-virtual {p1, v1}, Lk0/o;->d(LV/o;)Z

    .line 139
    .line 140
    .line 141
    move-result p2

    .line 142
    if-nez p2, :cond_3

    .line 143
    .line 144
    invoke-static {v1}, LV/o;->d(LV/o;)Ljava/lang/String;

    .line 145
    .line 146
    .line 147
    move-result-object p2

    .line 148
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 149
    .line 150
    new-instance v0, Ljava/lang/StringBuilder;

    .line 151
    .line 152
    const-string v10, "Format exceeds selected codec\'s capabilities ["

    .line 153
    .line 154
    invoke-direct {v0, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 155
    .line 156
    .line 157
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 158
    .line 159
    .line 160
    const-string p2, ", "

    .line 161
    .line 162
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 163
    .line 164
    .line 165
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 166
    .line 167
    .line 168
    const-string p2, "]"

    .line 169
    .line 170
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 171
    .line 172
    .line 173
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 174
    .line 175
    .line 176
    move-result-object p2

    .line 177
    const-string v0, "MediaCodecRenderer"

    .line 178
    .line 179
    invoke-static {v0, p2}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    .line 181
    .line 182
    :cond_3
    iput-object p1, p0, Lk0/s;->Y:Lk0/o;

    .line 183
    .line 184
    iput v3, p0, Lk0/s;->V:F

    .line 185
    .line 186
    iput-object v1, p0, Lk0/s;->S:LV/o;

    .line 187
    .line 188
    const/4 p2, 0x2

    .line 189
    const/16 v0, 0x19

    .line 190
    .line 191
    const/4 v1, 0x0

    .line 192
    const/4 v3, 0x1

    .line 193
    if-gt v2, v0, :cond_5

    .line 194
    .line 195
    const-string v10, "OMX.Exynos.avc.dec.secure"

    .line 196
    .line 197
    invoke-virtual {v10, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 198
    .line 199
    .line 200
    move-result v10

    .line 201
    if-eqz v10, :cond_5

    .line 202
    .line 203
    sget-object v10, LY/x;->d:Ljava/lang/String;

    .line 204
    .line 205
    const-string v11, "SM-T585"

    .line 206
    .line 207
    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 208
    .line 209
    .line 210
    move-result v11

    .line 211
    if-nez v11, :cond_4

    .line 212
    .line 213
    const-string v11, "SM-A510"

    .line 214
    .line 215
    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 216
    .line 217
    .line 218
    move-result v11

    .line 219
    if-nez v11, :cond_4

    .line 220
    .line 221
    const-string v11, "SM-A520"

    .line 222
    .line 223
    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 224
    .line 225
    .line 226
    move-result v11

    .line 227
    if-nez v11, :cond_4

    .line 228
    .line 229
    const-string v11, "SM-J700"

    .line 230
    .line 231
    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 232
    .line 233
    .line 234
    move-result v10

    .line 235
    if-eqz v10, :cond_5

    .line 236
    .line 237
    :cond_4
    const/4 v10, 0x2

    .line 238
    goto :goto_2

    .line 239
    :cond_5
    const/16 v10, 0x18

    .line 240
    .line 241
    if-ge v2, v10, :cond_8

    .line 242
    .line 243
    const-string v10, "OMX.Nvidia.h264.decode"

    .line 244
    .line 245
    invoke-virtual {v10, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 246
    .line 247
    .line 248
    move-result v10

    .line 249
    if-nez v10, :cond_6

    .line 250
    .line 251
    const-string v10, "OMX.Nvidia.h264.decode.secure"

    .line 252
    .line 253
    invoke-virtual {v10, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 254
    .line 255
    .line 256
    move-result v10

    .line 257
    if-eqz v10, :cond_8

    .line 258
    .line 259
    :cond_6
    sget-object v10, LY/x;->b:Ljava/lang/String;

    .line 260
    .line 261
    const-string v11, "flounder"

    .line 262
    .line 263
    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 264
    .line 265
    .line 266
    move-result v11

    .line 267
    if-nez v11, :cond_7

    .line 268
    .line 269
    const-string v11, "flounder_lte"

    .line 270
    .line 271
    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 272
    .line 273
    .line 274
    move-result v11

    .line 275
    if-nez v11, :cond_7

    .line 276
    .line 277
    const-string v11, "grouper"

    .line 278
    .line 279
    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 280
    .line 281
    .line 282
    move-result v11

    .line 283
    if-nez v11, :cond_7

    .line 284
    .line 285
    const-string v11, "tilapia"

    .line 286
    .line 287
    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 288
    .line 289
    .line 290
    move-result v10

    .line 291
    if-eqz v10, :cond_8

    .line 292
    .line 293
    :cond_7
    const/4 v10, 0x1

    .line 294
    goto :goto_2

    .line 295
    :cond_8
    const/4 v10, 0x0

    .line 296
    :goto_2
    iput v10, p0, Lk0/s;->Z:I

    .line 297
    .line 298
    const/16 v10, 0x1d

    .line 299
    .line 300
    if-ne v2, v10, :cond_9

    .line 301
    .line 302
    const-string v11, "c2.android.aac.decoder"

    .line 303
    .line 304
    invoke-virtual {v11, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 305
    .line 306
    .line 307
    move-result v11

    .line 308
    if-eqz v11, :cond_9

    .line 309
    .line 310
    const/4 v11, 0x1

    .line 311
    goto :goto_3

    .line 312
    :cond_9
    const/4 v11, 0x0

    .line 313
    :goto_3
    iput-boolean v11, p0, Lk0/s;->a0:Z

    .line 314
    .line 315
    if-gt v2, v4, :cond_a

    .line 316
    .line 317
    const-string v4, "OMX.google.vorbis.decoder"

    .line 318
    .line 319
    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 320
    .line 321
    .line 322
    move-result v4

    .line 323
    if-eqz v4, :cond_a

    .line 324
    .line 325
    const/4 v4, 0x1

    .line 326
    goto :goto_4

    .line 327
    :cond_a
    const/4 v4, 0x0

    .line 328
    :goto_4
    iput-boolean v4, p0, Lk0/s;->b0:Z

    .line 329
    .line 330
    const/16 v4, 0x15

    .line 331
    .line 332
    if-ne v2, v4, :cond_b

    .line 333
    .line 334
    const-string v4, "OMX.google.aac.decoder"

    .line 335
    .line 336
    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 337
    .line 338
    .line 339
    move-result v4

    .line 340
    if-eqz v4, :cond_b

    .line 341
    .line 342
    const/4 v4, 0x1

    .line 343
    goto :goto_5

    .line 344
    :cond_b
    const/4 v4, 0x0

    .line 345
    :goto_5
    iput-boolean v4, p0, Lk0/s;->c0:Z

    .line 346
    .line 347
    iget-object v4, p1, Lk0/o;->a:Ljava/lang/String;

    .line 348
    .line 349
    if-gt v2, v0, :cond_c

    .line 350
    .line 351
    const-string v0, "OMX.rk.video_decoder.avc"

    .line 352
    .line 353
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 354
    .line 355
    .line 356
    move-result v0

    .line 357
    if-nez v0, :cond_f

    .line 358
    .line 359
    :cond_c
    if-gt v2, v10, :cond_d

    .line 360
    .line 361
    const-string v0, "OMX.broadcom.video_decoder.tunnel"

    .line 362
    .line 363
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 364
    .line 365
    .line 366
    move-result v0

    .line 367
    if-nez v0, :cond_f

    .line 368
    .line 369
    const-string v0, "OMX.broadcom.video_decoder.tunnel.secure"

    .line 370
    .line 371
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 372
    .line 373
    .line 374
    move-result v0

    .line 375
    if-nez v0, :cond_f

    .line 376
    .line 377
    const-string v0, "OMX.bcm.vdec.avc.tunnel"

    .line 378
    .line 379
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 380
    .line 381
    .line 382
    move-result v0

    .line 383
    if-nez v0, :cond_f

    .line 384
    .line 385
    const-string v0, "OMX.bcm.vdec.avc.tunnel.secure"

    .line 386
    .line 387
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 388
    .line 389
    .line 390
    move-result v0

    .line 391
    if-nez v0, :cond_f

    .line 392
    .line 393
    const-string v0, "OMX.bcm.vdec.hevc.tunnel"

    .line 394
    .line 395
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 396
    .line 397
    .line 398
    move-result v0

    .line 399
    if-nez v0, :cond_f

    .line 400
    .line 401
    const-string v0, "OMX.bcm.vdec.hevc.tunnel.secure"

    .line 402
    .line 403
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 404
    .line 405
    .line 406
    move-result v0

    .line 407
    if-nez v0, :cond_f

    .line 408
    .line 409
    :cond_d
    const-string v0, "Amazon"

    .line 410
    .line 411
    sget-object v2, LY/x;->c:Ljava/lang/String;

    .line 412
    .line 413
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 414
    .line 415
    .line 416
    move-result v0

    .line 417
    if-eqz v0, :cond_e

    .line 418
    .line 419
    const-string v0, "AFTS"

    .line 420
    .line 421
    sget-object v2, LY/x;->d:Ljava/lang/String;

    .line 422
    .line 423
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 424
    .line 425
    .line 426
    move-result v0

    .line 427
    if-eqz v0, :cond_e

    .line 428
    .line 429
    iget-boolean p1, p1, Lk0/o;->f:Z

    .line 430
    .line 431
    if-eqz p1, :cond_e

    .line 432
    .line 433
    goto :goto_6

    .line 434
    :cond_e
    invoke-virtual {p0}, Lk0/s;->M()Z

    .line 435
    .line 436
    .line 437
    move-result p1

    .line 438
    if-eqz p1, :cond_10

    .line 439
    .line 440
    :cond_f
    :goto_6
    const/4 v1, 0x1

    .line 441
    :cond_10
    iput-boolean v1, p0, Lk0/s;->f0:Z

    .line 442
    .line 443
    iget-object p1, p0, Lk0/s;->R:Lk0/l;

    .line 444
    .line 445
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 446
    .line 447
    .line 448
    iget p1, p0, Ld0/f;->n:I

    .line 449
    .line 450
    if-ne p1, p2, :cond_11

    .line 451
    .line 452
    iget-object p1, p0, Ld0/f;->m:LY/s;

    .line 453
    .line 454
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 455
    .line 456
    .line 457
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 458
    .line 459
    .line 460
    move-result-wide p1

    .line 461
    const-wide/16 v0, 0x3e8

    .line 462
    .line 463
    add-long/2addr p1, v0

    .line 464
    iput-wide p1, p0, Lk0/s;->h0:J

    .line 465
    .line 466
    :cond_11
    iget-object p1, p0, Lk0/s;->E0:Ld0/g;

    .line 467
    .line 468
    iget p2, p1, Ld0/g;->a:I

    .line 469
    .line 470
    add-int/2addr p2, v3

    .line 471
    iput p2, p1, Ld0/g;->a:I

    .line 472
    .line 473
    sub-long v5, v8, v5

    .line 474
    .line 475
    move-object v2, p0

    .line 476
    move-wide v3, v8

    .line 477
    invoke-virtual/range {v2 .. v7}, Lk0/s;->W(JJLjava/lang/String;)V

    .line 478
    .line 479
    .line 480
    return-void

    .line 481
    :catchall_0
    move-exception p1

    .line 482
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 483
    .line 484
    .line 485
    throw p1
.end method

.method public final S(JJ)Z
    .locals 2

    .line 1
    cmp-long v0, p3, p1

    .line 2
    .line 3
    if-gez v0, :cond_1

    .line 4
    .line 5
    iget-object v0, p0, Lk0/s;->J:LV/o;

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    iget-object v0, v0, LV/o;->n:Ljava/lang/String;

    .line 10
    .line 11
    const-string v1, "audio/opus"

    .line 12
    .line 13
    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-eqz v0, :cond_0

    .line 18
    .line 19
    sub-long/2addr p1, p3

    .line 20
    const-wide/32 p3, 0x13880

    .line 21
    .line 22
    .line 23
    cmp-long v0, p1, p3

    .line 24
    .line 25
    if-gtz v0, :cond_0

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_0
    const/4 p1, 0x1

    .line 29
    goto :goto_1

    .line 30
    :cond_1
    :goto_0
    const/4 p1, 0x0

    .line 31
    :goto_1
    return p1
.end method

.method public final T()V
    .locals 8

    .line 1
    iget-object v0, p0, Lk0/s;->R:Lk0/l;

    .line 2
    .line 3
    if-nez v0, :cond_d

    .line 4
    .line 5
    iget-boolean v0, p0, Lk0/s;->n0:Z

    .line 6
    .line 7
    if-nez v0, :cond_d

    .line 8
    .line 9
    iget-object v0, p0, Lk0/s;->I:LV/o;

    .line 10
    .line 11
    if-nez v0, :cond_0

    .line 12
    .line 13
    goto/16 :goto_8

    .line 14
    .line 15
    :cond_0
    iget-object v1, p0, Lk0/s;->L:LE/d;

    .line 16
    .line 17
    const/4 v2, 0x0

    .line 18
    const/4 v3, 0x1

    .line 19
    if-nez v1, :cond_1

    .line 20
    .line 21
    invoke-virtual {p0, v0}, Lk0/s;->q0(LV/o;)Z

    .line 22
    .line 23
    .line 24
    move-result v1

    .line 25
    if-eqz v1, :cond_1

    .line 26
    .line 27
    const/4 v1, 0x1

    .line 28
    goto :goto_0

    .line 29
    :cond_1
    const/4 v1, 0x0

    .line 30
    :goto_0
    iget-object v4, v0, LV/o;->n:Ljava/lang/String;

    .line 31
    .line 32
    if-eqz v1, :cond_3

    .line 33
    .line 34
    invoke-virtual {p0}, Lk0/s;->E()V

    .line 35
    .line 36
    .line 37
    const-string v0, "audio/mp4a-latm"

    .line 38
    .line 39
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    move-result v0

    .line 43
    iget-object v1, p0, Lk0/s;->E:Lk0/h;

    .line 44
    .line 45
    if-nez v0, :cond_2

    .line 46
    .line 47
    const-string v0, "audio/mpeg"

    .line 48
    .line 49
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 50
    .line 51
    .line 52
    move-result v0

    .line 53
    if-nez v0, :cond_2

    .line 54
    .line 55
    const-string v0, "audio/opus"

    .line 56
    .line 57
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 58
    .line 59
    .line 60
    move-result v0

    .line 61
    if-nez v0, :cond_2

    .line 62
    .line 63
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 64
    .line 65
    .line 66
    iput v3, v1, Lk0/h;->r:I

    .line 67
    .line 68
    goto :goto_1

    .line 69
    :cond_2
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 70
    .line 71
    .line 72
    const/16 v0, 0x20

    .line 73
    .line 74
    iput v0, v1, Lk0/h;->r:I

    .line 75
    .line 76
    :goto_1
    iput-boolean v3, p0, Lk0/s;->n0:Z

    .line 77
    .line 78
    return-void

    .line 79
    :cond_3
    iget-object v1, p0, Lk0/s;->L:LE/d;

    .line 80
    .line 81
    invoke-virtual {p0, v1}, Lk0/s;->m0(LE/d;)V

    .line 82
    .line 83
    .line 84
    iget-object v1, p0, Lk0/s;->K:LE/d;

    .line 85
    .line 86
    const/4 v5, 0x4

    .line 87
    if-eqz v1, :cond_8

    .line 88
    .line 89
    iget-object v1, p0, Lk0/s;->N:Landroid/media/MediaCrypto;

    .line 90
    .line 91
    if-nez v1, :cond_4

    .line 92
    .line 93
    const/4 v1, 0x1

    .line 94
    goto :goto_2

    .line 95
    :cond_4
    const/4 v1, 0x0

    .line 96
    :goto_2
    invoke-static {v1}, LY/l;->i(Z)V

    .line 97
    .line 98
    .line 99
    iget-object v1, p0, Lk0/s;->K:LE/d;

    .line 100
    .line 101
    invoke-virtual {v1}, LE/d;->A()Lc0/a;

    .line 102
    .line 103
    .line 104
    move-result-object v6

    .line 105
    sget-boolean v7, Lg0/h;->a:Z

    .line 106
    .line 107
    if-eqz v7, :cond_6

    .line 108
    .line 109
    instance-of v7, v6, Lg0/h;

    .line 110
    .line 111
    if-eqz v7, :cond_6

    .line 112
    .line 113
    invoke-virtual {v1}, LE/d;->D()I

    .line 114
    .line 115
    .line 116
    move-result v7

    .line 117
    if-eq v7, v3, :cond_5

    .line 118
    .line 119
    if-eq v7, v5, :cond_6

    .line 120
    .line 121
    goto :goto_6

    .line 122
    :cond_5
    invoke-virtual {v1}, LE/d;->B()Lg0/b;

    .line 123
    .line 124
    .line 125
    move-result-object v0

    .line 126
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 127
    .line 128
    .line 129
    iget-object v1, p0, Lk0/s;->I:LV/o;

    .line 130
    .line 131
    iget v3, v0, Lg0/b;->g:I

    .line 132
    .line 133
    invoke-virtual {p0, v0, v1, v2, v3}, Ld0/f;->f(Ljava/lang/Exception;LV/o;ZI)Ld0/n;

    .line 134
    .line 135
    .line 136
    move-result-object v0

    .line 137
    throw v0

    .line 138
    :cond_6
    if-nez v6, :cond_7

    .line 139
    .line 140
    invoke-virtual {v1}, LE/d;->B()Lg0/b;

    .line 141
    .line 142
    .line 143
    move-result-object v1

    .line 144
    if-eqz v1, :cond_b

    .line 145
    .line 146
    goto :goto_3

    .line 147
    :cond_7
    instance-of v1, v6, Lg0/h;

    .line 148
    .line 149
    if-eqz v1, :cond_8

    .line 150
    .line 151
    check-cast v6, Lg0/h;

    .line 152
    .line 153
    :try_start_0
    new-instance v1, Landroid/media/MediaCrypto;

    .line 154
    .line 155
    const/4 v6, 0x0

    .line 156
    const/4 v7, 0x0

    .line 157
    invoke-direct {v1, v6, v7}, Landroid/media/MediaCrypto;-><init>(Ljava/util/UUID;[B)V

    .line 158
    .line 159
    .line 160
    iput-object v1, p0, Lk0/s;->N:Landroid/media/MediaCrypto;
    :try_end_0
    .catch Landroid/media/MediaCryptoException; {:try_start_0 .. :try_end_0} :catch_0

    .line 161
    .line 162
    goto :goto_3

    .line 163
    :catch_0
    move-exception v0

    .line 164
    iget-object v1, p0, Lk0/s;->I:LV/o;

    .line 165
    .line 166
    const/16 v3, 0x1776

    .line 167
    .line 168
    invoke-virtual {p0, v0, v1, v2, v3}, Ld0/f;->f(Ljava/lang/Exception;LV/o;ZI)Ld0/n;

    .line 169
    .line 170
    .line 171
    move-result-object v0

    .line 172
    throw v0

    .line 173
    :cond_8
    :goto_3
    :try_start_1
    iget-object v1, p0, Lk0/s;->K:LE/d;

    .line 174
    .line 175
    if-eqz v1, :cond_a

    .line 176
    .line 177
    invoke-virtual {v1}, LE/d;->D()I

    .line 178
    .line 179
    .line 180
    move-result v1

    .line 181
    const/4 v6, 0x3

    .line 182
    if-eq v1, v6, :cond_9

    .line 183
    .line 184
    iget-object v1, p0, Lk0/s;->K:LE/d;

    .line 185
    .line 186
    invoke-virtual {v1}, LE/d;->D()I

    .line 187
    .line 188
    .line 189
    move-result v1

    .line 190
    if-ne v1, v5, :cond_a

    .line 191
    .line 192
    goto :goto_4

    .line 193
    :catch_1
    move-exception v1

    .line 194
    goto :goto_7

    .line 195
    :cond_9
    :goto_4
    iget-object v1, p0, Lk0/s;->K:LE/d;

    .line 196
    .line 197
    invoke-static {v4}, LY/l;->j(Ljava/lang/Object;)V

    .line 198
    .line 199
    .line 200
    invoke-virtual {v1, v4}, LE/d;->K(Ljava/lang/String;)Z

    .line 201
    .line 202
    .line 203
    move-result v1

    .line 204
    if-eqz v1, :cond_a

    .line 205
    .line 206
    goto :goto_5

    .line 207
    :cond_a
    const/4 v3, 0x0

    .line 208
    :goto_5
    iget-object v1, p0, Lk0/s;->N:Landroid/media/MediaCrypto;

    .line 209
    .line 210
    invoke-virtual {p0, v1, v3}, Lk0/s;->U(Landroid/media/MediaCrypto;Z)V
    :try_end_1
    .catch Lk0/q; {:try_start_1 .. :try_end_1} :catch_1

    .line 211
    .line 212
    .line 213
    :cond_b
    :goto_6
    iget-object v0, p0, Lk0/s;->N:Landroid/media/MediaCrypto;

    .line 214
    .line 215
    if-eqz v0, :cond_c

    .line 216
    .line 217
    iget-object v1, p0, Lk0/s;->R:Lk0/l;

    .line 218
    .line 219
    if-nez v1, :cond_c

    .line 220
    .line 221
    invoke-virtual {v0}, Landroid/media/MediaCrypto;->release()V

    .line 222
    .line 223
    .line 224
    const/4 v0, 0x0

    .line 225
    iput-object v0, p0, Lk0/s;->N:Landroid/media/MediaCrypto;

    .line 226
    .line 227
    :cond_c
    return-void

    .line 228
    :goto_7
    const/16 v3, 0xfa1

    .line 229
    .line 230
    invoke-virtual {p0, v1, v0, v2, v3}, Ld0/f;->f(Ljava/lang/Exception;LV/o;ZI)Ld0/n;

    .line 231
    .line 232
    .line 233
    move-result-object v0

    .line 234
    throw v0

    .line 235
    :cond_d
    :goto_8
    return-void
.end method

.method public final U(Landroid/media/MediaCrypto;Z)V
    .locals 12

    .line 1
    iget-object v0, p0, Lk0/s;->I:LV/o;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lk0/s;->W:Ljava/util/ArrayDeque;

    .line 7
    .line 8
    const/4 v2, 0x0

    .line 9
    if-nez v1, :cond_2

    .line 10
    .line 11
    :try_start_0
    invoke-virtual {p0, p2}, Lk0/s;->K(Z)Ljava/util/List;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    new-instance v3, Ljava/util/ArrayDeque;

    .line 16
    .line 17
    invoke-direct {v3}, Ljava/util/ArrayDeque;-><init>()V

    .line 18
    .line 19
    .line 20
    iput-object v3, p0, Lk0/s;->W:Ljava/util/ArrayDeque;

    .line 21
    .line 22
    iget-boolean v4, p0, Lk0/s;->z:Z

    .line 23
    .line 24
    if-eqz v4, :cond_0

    .line 25
    .line 26
    invoke-virtual {v3, v1}, Ljava/util/ArrayDeque;->addAll(Ljava/util/Collection;)Z

    .line 27
    .line 28
    .line 29
    goto :goto_0

    .line 30
    :catch_0
    move-exception p1

    .line 31
    goto :goto_1

    .line 32
    :cond_0
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    .line 33
    .line 34
    .line 35
    move-result v3

    .line 36
    if-nez v3, :cond_1

    .line 37
    .line 38
    iget-object v3, p0, Lk0/s;->W:Ljava/util/ArrayDeque;

    .line 39
    .line 40
    const/4 v4, 0x0

    .line 41
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    move-result-object v1

    .line 45
    check-cast v1, Lk0/o;

    .line 46
    .line 47
    invoke-virtual {v3, v1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 48
    .line 49
    .line 50
    :cond_1
    :goto_0
    iput-object v2, p0, Lk0/s;->X:Lk0/q;
    :try_end_0
    .catch Lk0/v; {:try_start_0 .. :try_end_0} :catch_0

    .line 51
    .line 52
    goto :goto_2

    .line 53
    :goto_1
    new-instance v1, Lk0/q;

    .line 54
    .line 55
    const v2, -0xc34e

    .line 56
    .line 57
    .line 58
    invoke-direct {v1, v0, p1, p2, v2}, Lk0/q;-><init>(LV/o;Lk0/v;ZI)V

    .line 59
    .line 60
    .line 61
    throw v1

    .line 62
    :cond_2
    :goto_2
    iget-object v1, p0, Lk0/s;->W:Ljava/util/ArrayDeque;

    .line 63
    .line 64
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 65
    .line 66
    .line 67
    move-result v1

    .line 68
    if-nez v1, :cond_8

    .line 69
    .line 70
    iget-object v1, p0, Lk0/s;->W:Ljava/util/ArrayDeque;

    .line 71
    .line 72
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 73
    .line 74
    .line 75
    :goto_3
    iget-object v3, p0, Lk0/s;->R:Lk0/l;

    .line 76
    .line 77
    if-nez v3, :cond_7

    .line 78
    .line 79
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->peekFirst()Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    move-result-object v3

    .line 83
    move-object v9, v3

    .line 84
    check-cast v9, Lk0/o;

    .line 85
    .line 86
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 87
    .line 88
    .line 89
    invoke-virtual {p0, v9}, Lk0/s;->o0(Lk0/o;)Z

    .line 90
    .line 91
    .line 92
    move-result v3

    .line 93
    if-nez v3, :cond_3

    .line 94
    .line 95
    return-void

    .line 96
    :cond_3
    :try_start_1
    invoke-virtual {p0, v9, p1}, Lk0/s;->R(Lk0/o;Landroid/media/MediaCrypto;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 97
    .line 98
    .line 99
    goto :goto_3

    .line 100
    :catch_1
    move-exception v6

    .line 101
    new-instance v3, Ljava/lang/StringBuilder;

    .line 102
    .line 103
    const-string v4, "Failed to initialize decoder: "

    .line 104
    .line 105
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 106
    .line 107
    .line 108
    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 109
    .line 110
    .line 111
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 112
    .line 113
    .line 114
    move-result-object v3

    .line 115
    const-string v4, "MediaCodecRenderer"

    .line 116
    .line 117
    invoke-static {v4, v3, v6}, LY/l;->A(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 118
    .line 119
    .line 120
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    .line 121
    .line 122
    .line 123
    new-instance v3, Lk0/q;

    .line 124
    .line 125
    new-instance v4, Ljava/lang/StringBuilder;

    .line 126
    .line 127
    const-string v5, "Decoder init failed: "

    .line 128
    .line 129
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 130
    .line 131
    .line 132
    iget-object v5, v9, Lk0/o;->a:Ljava/lang/String;

    .line 133
    .line 134
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 135
    .line 136
    .line 137
    const-string v5, ", "

    .line 138
    .line 139
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 140
    .line 141
    .line 142
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 143
    .line 144
    .line 145
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 146
    .line 147
    .line 148
    move-result-object v5

    .line 149
    instance-of v4, v6, Landroid/media/MediaCodec$CodecException;

    .line 150
    .line 151
    if-eqz v4, :cond_4

    .line 152
    .line 153
    move-object v4, v6

    .line 154
    check-cast v4, Landroid/media/MediaCodec$CodecException;

    .line 155
    .line 156
    invoke-virtual {v4}, Landroid/media/MediaCodec$CodecException;->getDiagnosticInfo()Ljava/lang/String;

    .line 157
    .line 158
    .line 159
    move-result-object v4

    .line 160
    move-object v10, v4

    .line 161
    goto :goto_4

    .line 162
    :cond_4
    move-object v10, v2

    .line 163
    :goto_4
    iget-object v7, v0, LV/o;->n:Ljava/lang/String;

    .line 164
    .line 165
    move-object v4, v3

    .line 166
    move v8, p2

    .line 167
    invoke-direct/range {v4 .. v10}, Lk0/q;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;ZLk0/o;Ljava/lang/String;)V

    .line 168
    .line 169
    .line 170
    invoke-virtual {p0, v3}, Lk0/s;->V(Ljava/lang/Exception;)V

    .line 171
    .line 172
    .line 173
    iget-object v4, p0, Lk0/s;->X:Lk0/q;

    .line 174
    .line 175
    if-nez v4, :cond_5

    .line 176
    .line 177
    iput-object v3, p0, Lk0/s;->X:Lk0/q;

    .line 178
    .line 179
    goto :goto_5

    .line 180
    :cond_5
    new-instance v3, Lk0/q;

    .line 181
    .line 182
    invoke-virtual {v4}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 183
    .line 184
    .line 185
    move-result-object v6

    .line 186
    invoke-virtual {v4}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 187
    .line 188
    .line 189
    move-result-object v7

    .line 190
    iget-object v8, v4, Lk0/q;->g:Ljava/lang/String;

    .line 191
    .line 192
    iget-boolean v9, v4, Lk0/q;->h:Z

    .line 193
    .line 194
    iget-object v10, v4, Lk0/q;->i:Lk0/o;

    .line 195
    .line 196
    iget-object v11, v4, Lk0/q;->j:Ljava/lang/String;

    .line 197
    .line 198
    move-object v5, v3

    .line 199
    invoke-direct/range {v5 .. v11}, Lk0/q;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;ZLk0/o;Ljava/lang/String;)V

    .line 200
    .line 201
    .line 202
    iput-object v3, p0, Lk0/s;->X:Lk0/q;

    .line 203
    .line 204
    :goto_5
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 205
    .line 206
    .line 207
    move-result v3

    .line 208
    if-nez v3, :cond_6

    .line 209
    .line 210
    goto/16 :goto_3

    .line 211
    .line 212
    :cond_6
    iget-object p1, p0, Lk0/s;->X:Lk0/q;

    .line 213
    .line 214
    throw p1

    .line 215
    :cond_7
    iput-object v2, p0, Lk0/s;->W:Ljava/util/ArrayDeque;

    .line 216
    .line 217
    return-void

    .line 218
    :cond_8
    new-instance p1, Lk0/q;

    .line 219
    .line 220
    const v1, -0xc34f

    .line 221
    .line 222
    .line 223
    invoke-direct {p1, v0, v2, p2, v1}, Lk0/q;-><init>(LV/o;Lk0/v;ZI)V

    .line 224
    .line 225
    .line 226
    throw p1
.end method

.method public abstract V(Ljava/lang/Exception;)V
.end method

.method public abstract W(JJLjava/lang/String;)V
.end method

.method public abstract X(Ljava/lang/String;)V
.end method

.method public Y(LB/c;)Ld0/h;
    .locals 13

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lk0/s;->B0:Z

    .line 3
    .line 4
    iget-object v1, p1, LB/c;->i:Ljava/lang/Object;

    .line 5
    .line 6
    check-cast v1, LV/o;

    .line 7
    .line 8
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    .line 10
    .line 11
    const/4 v2, 0x0

    .line 12
    iget-object v3, v1, LV/o;->n:Ljava/lang/String;

    .line 13
    .line 14
    if-eqz v3, :cond_24

    .line 15
    .line 16
    const-string v4, "video/av01"

    .line 17
    .line 18
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 19
    .line 20
    .line 21
    move-result v3

    .line 22
    const/4 v4, 0x0

    .line 23
    if-eqz v3, :cond_0

    .line 24
    .line 25
    iget-object v3, v1, LV/o;->q:Ljava/util/List;

    .line 26
    .line 27
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    .line 28
    .line 29
    .line 30
    move-result v3

    .line 31
    if-nez v3, :cond_0

    .line 32
    .line 33
    invoke-virtual {v1}, LV/o;->a()LV/n;

    .line 34
    .line 35
    .line 36
    move-result-object v1

    .line 37
    iput-object v4, v1, LV/n;->p:Ljava/util/List;

    .line 38
    .line 39
    new-instance v3, LV/o;

    .line 40
    .line 41
    invoke-direct {v3, v1}, LV/o;-><init>(LV/n;)V

    .line 42
    .line 43
    .line 44
    move-object v8, v3

    .line 45
    goto :goto_0

    .line 46
    :cond_0
    move-object v8, v1

    .line 47
    :goto_0
    iget-object p1, p1, LB/c;->h:Ljava/lang/Object;

    .line 48
    .line 49
    check-cast p1, LE/d;

    .line 50
    .line 51
    iget-object v1, p0, Lk0/s;->L:LE/d;

    .line 52
    .line 53
    if-ne v1, p1, :cond_1

    .line 54
    .line 55
    goto :goto_1

    .line 56
    :cond_1
    if-eqz p1, :cond_2

    .line 57
    .line 58
    invoke-virtual {p1, v4}, LE/d;->r(Lg0/d;)V

    .line 59
    .line 60
    .line 61
    :cond_2
    if-eqz v1, :cond_3

    .line 62
    .line 63
    invoke-virtual {v1, v4}, LE/d;->J(Lg0/d;)V

    .line 64
    .line 65
    .line 66
    :cond_3
    :goto_1
    iput-object p1, p0, Lk0/s;->L:LE/d;

    .line 67
    .line 68
    iput-object v8, p0, Lk0/s;->I:LV/o;

    .line 69
    .line 70
    iget-boolean p1, p0, Lk0/s;->n0:Z

    .line 71
    .line 72
    if-eqz p1, :cond_4

    .line 73
    .line 74
    iput-boolean v0, p0, Lk0/s;->p0:Z

    .line 75
    .line 76
    return-object v4

    .line 77
    :cond_4
    iget-object p1, p0, Lk0/s;->R:Lk0/l;

    .line 78
    .line 79
    if-nez p1, :cond_5

    .line 80
    .line 81
    iput-object v4, p0, Lk0/s;->W:Ljava/util/ArrayDeque;

    .line 82
    .line 83
    invoke-virtual {p0}, Lk0/s;->T()V

    .line 84
    .line 85
    .line 86
    return-object v4

    .line 87
    :cond_5
    iget-object v1, p0, Lk0/s;->Y:Lk0/o;

    .line 88
    .line 89
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 90
    .line 91
    .line 92
    iget-object v7, p0, Lk0/s;->S:LV/o;

    .line 93
    .line 94
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 95
    .line 96
    .line 97
    iget-object v3, p0, Lk0/s;->K:LE/d;

    .line 98
    .line 99
    iget-object v4, p0, Lk0/s;->L:LE/d;

    .line 100
    .line 101
    const/4 v5, 0x3

    .line 102
    const/16 v6, 0x17

    .line 103
    .line 104
    const/4 v9, 0x2

    .line 105
    if-ne v3, v4, :cond_6

    .line 106
    .line 107
    goto/16 :goto_2

    .line 108
    .line 109
    :cond_6
    if-eqz v4, :cond_22

    .line 110
    .line 111
    if-nez v3, :cond_7

    .line 112
    .line 113
    goto/16 :goto_a

    .line 114
    .line 115
    :cond_7
    invoke-virtual {v4}, LE/d;->A()Lc0/a;

    .line 116
    .line 117
    .line 118
    move-result-object v10

    .line 119
    if-nez v10, :cond_8

    .line 120
    .line 121
    goto/16 :goto_a

    .line 122
    .line 123
    :cond_8
    invoke-virtual {v3}, LE/d;->A()Lc0/a;

    .line 124
    .line 125
    .line 126
    move-result-object v11

    .line 127
    if-eqz v11, :cond_22

    .line 128
    .line 129
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 130
    .line 131
    .line 132
    move-result-object v12

    .line 133
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 134
    .line 135
    .line 136
    move-result-object v11

    .line 137
    invoke-virtual {v12, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 138
    .line 139
    .line 140
    move-result v11

    .line 141
    if-nez v11, :cond_9

    .line 142
    .line 143
    goto/16 :goto_a

    .line 144
    .line 145
    :cond_9
    instance-of v10, v10, Lg0/h;

    .line 146
    .line 147
    if-nez v10, :cond_a

    .line 148
    .line 149
    goto :goto_2

    .line 150
    :cond_a
    invoke-virtual {v4}, LE/d;->C()Ljava/util/UUID;

    .line 151
    .line 152
    .line 153
    move-result-object v10

    .line 154
    invoke-virtual {v3}, LE/d;->C()Ljava/util/UUID;

    .line 155
    .line 156
    .line 157
    move-result-object v11

    .line 158
    invoke-virtual {v10, v11}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    .line 159
    .line 160
    .line 161
    move-result v10

    .line 162
    if-nez v10, :cond_b

    .line 163
    .line 164
    goto/16 :goto_a

    .line 165
    .line 166
    :cond_b
    sget v10, LY/x;->a:I

    .line 167
    .line 168
    if-ge v10, v6, :cond_c

    .line 169
    .line 170
    goto/16 :goto_a

    .line 171
    .line 172
    :cond_c
    sget-object v10, LV/e;->e:Ljava/util/UUID;

    .line 173
    .line 174
    invoke-virtual {v3}, LE/d;->C()Ljava/util/UUID;

    .line 175
    .line 176
    .line 177
    move-result-object v3

    .line 178
    invoke-virtual {v10, v3}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    .line 179
    .line 180
    .line 181
    move-result v3

    .line 182
    if-nez v3, :cond_22

    .line 183
    .line 184
    invoke-virtual {v4}, LE/d;->C()Ljava/util/UUID;

    .line 185
    .line 186
    .line 187
    move-result-object v3

    .line 188
    invoke-virtual {v10, v3}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    .line 189
    .line 190
    .line 191
    move-result v3

    .line 192
    if-eqz v3, :cond_d

    .line 193
    .line 194
    goto/16 :goto_a

    .line 195
    .line 196
    :cond_d
    iget-boolean v3, v1, Lk0/o;->f:Z

    .line 197
    .line 198
    if-nez v3, :cond_f

    .line 199
    .line 200
    invoke-virtual {v4}, LE/d;->D()I

    .line 201
    .line 202
    .line 203
    move-result v3

    .line 204
    if-eq v3, v9, :cond_22

    .line 205
    .line 206
    invoke-virtual {v4}, LE/d;->D()I

    .line 207
    .line 208
    .line 209
    move-result v3

    .line 210
    if-eq v3, v5, :cond_e

    .line 211
    .line 212
    invoke-virtual {v4}, LE/d;->D()I

    .line 213
    .line 214
    .line 215
    move-result v3

    .line 216
    const/4 v10, 0x4

    .line 217
    if-ne v3, v10, :cond_f

    .line 218
    .line 219
    :cond_e
    iget-object v3, v8, LV/o;->n:Ljava/lang/String;

    .line 220
    .line 221
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 222
    .line 223
    .line 224
    invoke-virtual {v4, v3}, LE/d;->K(Ljava/lang/String;)Z

    .line 225
    .line 226
    .line 227
    move-result v3

    .line 228
    if-eqz v3, :cond_f

    .line 229
    .line 230
    goto/16 :goto_a

    .line 231
    .line 232
    :cond_f
    :goto_2
    iget-object v3, p0, Lk0/s;->L:LE/d;

    .line 233
    .line 234
    iget-object v4, p0, Lk0/s;->K:LE/d;

    .line 235
    .line 236
    if-eq v3, v4, :cond_10

    .line 237
    .line 238
    const/4 v3, 0x1

    .line 239
    goto :goto_3

    .line 240
    :cond_10
    const/4 v3, 0x0

    .line 241
    :goto_3
    if-eqz v3, :cond_12

    .line 242
    .line 243
    sget v4, LY/x;->a:I

    .line 244
    .line 245
    if-lt v4, v6, :cond_11

    .line 246
    .line 247
    goto :goto_4

    .line 248
    :cond_11
    const/4 v4, 0x0

    .line 249
    goto :goto_5

    .line 250
    :cond_12
    :goto_4
    const/4 v4, 0x1

    .line 251
    :goto_5
    invoke-static {v4}, LY/l;->i(Z)V

    .line 252
    .line 253
    .line 254
    invoke-virtual {p0, v1, v7, v8}, Lk0/s;->C(Lk0/o;LV/o;LV/o;)Ld0/h;

    .line 255
    .line 256
    .line 257
    move-result-object v4

    .line 258
    iget v6, v4, Ld0/h;->d:I

    .line 259
    .line 260
    if-eqz v6, :cond_1d

    .line 261
    .line 262
    const/16 v10, 0x10

    .line 263
    .line 264
    if-eq v6, v0, :cond_19

    .line 265
    .line 266
    if-eq v6, v9, :cond_15

    .line 267
    .line 268
    if-ne v6, v5, :cond_14

    .line 269
    .line 270
    invoke-virtual {p0, v8}, Lk0/s;->s0(LV/o;)Z

    .line 271
    .line 272
    .line 273
    move-result v0

    .line 274
    if-nez v0, :cond_13

    .line 275
    .line 276
    goto/16 :goto_9

    .line 277
    .line 278
    :cond_13
    iput-object v8, p0, Lk0/s;->S:LV/o;

    .line 279
    .line 280
    if-eqz v3, :cond_1f

    .line 281
    .line 282
    invoke-virtual {p0}, Lk0/s;->F()Z

    .line 283
    .line 284
    .line 285
    move-result v0

    .line 286
    if-nez v0, :cond_1f

    .line 287
    .line 288
    :goto_6
    const/4 v10, 0x2

    .line 289
    goto/16 :goto_9

    .line 290
    .line 291
    :cond_14
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 292
    .line 293
    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    .line 294
    .line 295
    .line 296
    throw p1

    .line 297
    :cond_15
    invoke-virtual {p0, v8}, Lk0/s;->s0(LV/o;)Z

    .line 298
    .line 299
    .line 300
    move-result v11

    .line 301
    if-nez v11, :cond_16

    .line 302
    .line 303
    goto :goto_9

    .line 304
    :cond_16
    iput-boolean v0, p0, Lk0/s;->q0:Z

    .line 305
    .line 306
    iput v0, p0, Lk0/s;->r0:I

    .line 307
    .line 308
    iget v10, p0, Lk0/s;->Z:I

    .line 309
    .line 310
    if-eq v10, v9, :cond_18

    .line 311
    .line 312
    if-ne v10, v0, :cond_17

    .line 313
    .line 314
    iget v10, v8, LV/o;->u:I

    .line 315
    .line 316
    iget v11, v7, LV/o;->u:I

    .line 317
    .line 318
    if-ne v10, v11, :cond_17

    .line 319
    .line 320
    iget v10, v8, LV/o;->v:I

    .line 321
    .line 322
    iget v11, v7, LV/o;->v:I

    .line 323
    .line 324
    if-ne v10, v11, :cond_17

    .line 325
    .line 326
    goto :goto_7

    .line 327
    :cond_17
    const/4 v0, 0x0

    .line 328
    :cond_18
    :goto_7
    iput-boolean v0, p0, Lk0/s;->d0:Z

    .line 329
    .line 330
    iput-object v8, p0, Lk0/s;->S:LV/o;

    .line 331
    .line 332
    if-eqz v3, :cond_1f

    .line 333
    .line 334
    invoke-virtual {p0}, Lk0/s;->F()Z

    .line 335
    .line 336
    .line 337
    move-result v0

    .line 338
    if-nez v0, :cond_1f

    .line 339
    .line 340
    goto :goto_6

    .line 341
    :cond_19
    invoke-virtual {p0, v8}, Lk0/s;->s0(LV/o;)Z

    .line 342
    .line 343
    .line 344
    move-result v11

    .line 345
    if-nez v11, :cond_1a

    .line 346
    .line 347
    goto :goto_9

    .line 348
    :cond_1a
    iput-object v8, p0, Lk0/s;->S:LV/o;

    .line 349
    .line 350
    if-eqz v3, :cond_1b

    .line 351
    .line 352
    invoke-virtual {p0}, Lk0/s;->F()Z

    .line 353
    .line 354
    .line 355
    move-result v0

    .line 356
    if-nez v0, :cond_1f

    .line 357
    .line 358
    goto :goto_6

    .line 359
    :cond_1b
    iget-boolean v3, p0, Lk0/s;->u0:Z

    .line 360
    .line 361
    if-eqz v3, :cond_1f

    .line 362
    .line 363
    iput v0, p0, Lk0/s;->s0:I

    .line 364
    .line 365
    iget-boolean v3, p0, Lk0/s;->b0:Z

    .line 366
    .line 367
    if-eqz v3, :cond_1c

    .line 368
    .line 369
    iput v5, p0, Lk0/s;->t0:I

    .line 370
    .line 371
    goto :goto_6

    .line 372
    :cond_1c
    iput v0, p0, Lk0/s;->t0:I

    .line 373
    .line 374
    goto :goto_8

    .line 375
    :cond_1d
    iget-boolean v3, p0, Lk0/s;->u0:Z

    .line 376
    .line 377
    if-eqz v3, :cond_1e

    .line 378
    .line 379
    iput v0, p0, Lk0/s;->s0:I

    .line 380
    .line 381
    iput v5, p0, Lk0/s;->t0:I

    .line 382
    .line 383
    goto :goto_8

    .line 384
    :cond_1e
    invoke-virtual {p0}, Lk0/s;->i0()V

    .line 385
    .line 386
    .line 387
    invoke-virtual {p0}, Lk0/s;->T()V

    .line 388
    .line 389
    .line 390
    :cond_1f
    :goto_8
    const/4 v10, 0x0

    .line 391
    :goto_9
    if-eqz v6, :cond_21

    .line 392
    .line 393
    iget-object v0, p0, Lk0/s;->R:Lk0/l;

    .line 394
    .line 395
    if-ne v0, p1, :cond_20

    .line 396
    .line 397
    iget p1, p0, Lk0/s;->t0:I

    .line 398
    .line 399
    if-ne p1, v5, :cond_21

    .line 400
    .line 401
    :cond_20
    new-instance p1, Ld0/h;

    .line 402
    .line 403
    iget-object v6, v1, Lk0/o;->a:Ljava/lang/String;

    .line 404
    .line 405
    const/4 v9, 0x0

    .line 406
    move-object v5, p1

    .line 407
    invoke-direct/range {v5 .. v10}, Ld0/h;-><init>(Ljava/lang/String;LV/o;LV/o;II)V

    .line 408
    .line 409
    .line 410
    return-object p1

    .line 411
    :cond_21
    return-object v4

    .line 412
    :cond_22
    :goto_a
    iget-boolean p1, p0, Lk0/s;->u0:Z

    .line 413
    .line 414
    if-eqz p1, :cond_23

    .line 415
    .line 416
    iput v0, p0, Lk0/s;->s0:I

    .line 417
    .line 418
    iput v5, p0, Lk0/s;->t0:I

    .line 419
    .line 420
    goto :goto_b

    .line 421
    :cond_23
    invoke-virtual {p0}, Lk0/s;->i0()V

    .line 422
    .line 423
    .line 424
    invoke-virtual {p0}, Lk0/s;->T()V

    .line 425
    .line 426
    .line 427
    :goto_b
    new-instance p1, Ld0/h;

    .line 428
    .line 429
    const/16 v10, 0x80

    .line 430
    .line 431
    iget-object v6, v1, Lk0/o;->a:Ljava/lang/String;

    .line 432
    .line 433
    const/4 v9, 0x0

    .line 434
    move-object v5, p1

    .line 435
    invoke-direct/range {v5 .. v10}, Ld0/h;-><init>(Ljava/lang/String;LV/o;LV/o;II)V

    .line 436
    .line 437
    .line 438
    return-object p1

    .line 439
    :cond_24
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 440
    .line 441
    const-string v0, "Sample MIME type is null."

    .line 442
    .line 443
    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 444
    .line 445
    .line 446
    const/16 v0, 0xfa5

    .line 447
    .line 448
    invoke-virtual {p0, p1, v1, v2, v0}, Ld0/f;->f(Ljava/lang/Exception;LV/o;ZI)Ld0/n;

    .line 449
    .line 450
    .line 451
    move-result-object p1

    .line 452
    throw p1
.end method

.method public abstract Z(LV/o;Landroid/media/MediaFormat;)V
.end method

.method public a0()V
    .locals 0

    .line 1
    return-void
.end method

.method public b0(J)V
    .locals 4

    .line 1
    iput-wide p1, p0, Lk0/s;->G0:J

    .line 2
    .line 3
    :goto_0
    iget-object v0, p0, Lk0/s;->G:Ljava/util/ArrayDeque;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    if-nez v1, :cond_0

    .line 10
    .line 11
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    check-cast v1, Lk0/r;

    .line 16
    .line 17
    iget-wide v1, v1, Lk0/r;->a:J

    .line 18
    .line 19
    cmp-long v3, p1, v1

    .line 20
    .line 21
    if-ltz v3, :cond_0

    .line 22
    .line 23
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    check-cast v0, Lk0/r;

    .line 28
    .line 29
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 30
    .line 31
    .line 32
    invoke-virtual {p0, v0}, Lk0/s;->n0(Lk0/r;)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {p0}, Lk0/s;->c0()V

    .line 36
    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_0
    return-void
.end method

.method public abstract c0()V
.end method

.method public d0(Lc0/f;)V
    .locals 0

    .line 1
    return-void
.end method

.method public e0(LV/o;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final f0()V
    .locals 3

    .line 1
    iget v0, p0, Lk0/s;->t0:I

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    if-eq v0, v1, :cond_2

    .line 5
    .line 6
    const/4 v2, 0x2

    .line 7
    if-eq v0, v2, :cond_1

    .line 8
    .line 9
    const/4 v2, 0x3

    .line 10
    if-eq v0, v2, :cond_0

    .line 11
    .line 12
    iput-boolean v1, p0, Lk0/s;->A0:Z

    .line 13
    .line 14
    invoke-virtual {p0}, Lk0/s;->j0()V

    .line 15
    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_0
    invoke-virtual {p0}, Lk0/s;->i0()V

    .line 19
    .line 20
    .line 21
    invoke-virtual {p0}, Lk0/s;->T()V

    .line 22
    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_1
    invoke-virtual {p0}, Lk0/s;->I()V

    .line 26
    .line 27
    .line 28
    invoke-virtual {p0}, Lk0/s;->t0()V

    .line 29
    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_2
    invoke-virtual {p0}, Lk0/s;->I()V

    .line 33
    .line 34
    .line 35
    :goto_0
    return-void
.end method

.method public abstract g0(JJLk0/l;Ljava/nio/ByteBuffer;IIIJZZLV/o;)Z
.end method

.method public final h0(I)Z
    .locals 5

    .line 1
    iget-object v0, p0, Ld0/f;->i:LB/c;

    .line 2
    .line 3
    invoke-virtual {v0}, LB/c;->F()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lk0/s;->B:Lc0/f;

    .line 7
    .line 8
    invoke-virtual {v1}, Lc0/f;->e()V

    .line 9
    .line 10
    .line 11
    const/4 v2, 0x4

    .line 12
    or-int/2addr p1, v2

    .line 13
    invoke-virtual {p0, v0, v1, p1}, Ld0/f;->u(LB/c;Lc0/f;I)I

    .line 14
    .line 15
    .line 16
    move-result p1

    .line 17
    const/4 v3, -0x5

    .line 18
    const/4 v4, 0x1

    .line 19
    if-ne p1, v3, :cond_0

    .line 20
    .line 21
    invoke-virtual {p0, v0}, Lk0/s;->Y(LB/c;)Ld0/h;

    .line 22
    .line 23
    .line 24
    return v4

    .line 25
    :cond_0
    const/4 v0, -0x4

    .line 26
    if-ne p1, v0, :cond_1

    .line 27
    .line 28
    invoke-virtual {v1, v2}, LZ/d;->d(I)Z

    .line 29
    .line 30
    .line 31
    move-result p1

    .line 32
    if-eqz p1, :cond_1

    .line 33
    .line 34
    iput-boolean v4, p0, Lk0/s;->z0:Z

    .line 35
    .line 36
    invoke-virtual {p0}, Lk0/s;->f0()V

    .line 37
    .line 38
    .line 39
    :cond_1
    const/4 p1, 0x0

    .line 40
    return p1
.end method

.method public final i0()V
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    :try_start_0
    iget-object v1, p0, Lk0/s;->R:Lk0/l;

    .line 3
    .line 4
    if-eqz v1, :cond_0

    .line 5
    .line 6
    invoke-interface {v1}, Lk0/l;->a()V

    .line 7
    .line 8
    .line 9
    iget-object v1, p0, Lk0/s;->E0:Ld0/g;

    .line 10
    .line 11
    iget v2, v1, Ld0/g;->b:I

    .line 12
    .line 13
    add-int/lit8 v2, v2, 0x1

    .line 14
    .line 15
    iput v2, v1, Ld0/g;->b:I

    .line 16
    .line 17
    iget-object v1, p0, Lk0/s;->Y:Lk0/o;

    .line 18
    .line 19
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 20
    .line 21
    .line 22
    iget-object v1, v1, Lk0/o;->a:Ljava/lang/String;

    .line 23
    .line 24
    invoke-virtual {p0, v1}, Lk0/s;->X(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 25
    .line 26
    .line 27
    goto :goto_0

    .line 28
    :catchall_0
    move-exception v1

    .line 29
    goto :goto_3

    .line 30
    :cond_0
    :goto_0
    iput-object v0, p0, Lk0/s;->R:Lk0/l;

    .line 31
    .line 32
    :try_start_1
    iget-object v1, p0, Lk0/s;->N:Landroid/media/MediaCrypto;

    .line 33
    .line 34
    if-eqz v1, :cond_1

    .line 35
    .line 36
    invoke-virtual {v1}, Landroid/media/MediaCrypto;->release()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 37
    .line 38
    .line 39
    goto :goto_1

    .line 40
    :catchall_1
    move-exception v1

    .line 41
    goto :goto_2

    .line 42
    :cond_1
    :goto_1
    iput-object v0, p0, Lk0/s;->N:Landroid/media/MediaCrypto;

    .line 43
    .line 44
    invoke-virtual {p0, v0}, Lk0/s;->m0(LE/d;)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {p0}, Lk0/s;->l0()V

    .line 48
    .line 49
    .line 50
    return-void

    .line 51
    :goto_2
    iput-object v0, p0, Lk0/s;->N:Landroid/media/MediaCrypto;

    .line 52
    .line 53
    invoke-virtual {p0, v0}, Lk0/s;->m0(LE/d;)V

    .line 54
    .line 55
    .line 56
    invoke-virtual {p0}, Lk0/s;->l0()V

    .line 57
    .line 58
    .line 59
    throw v1

    .line 60
    :goto_3
    iput-object v0, p0, Lk0/s;->R:Lk0/l;

    .line 61
    .line 62
    :try_start_2
    iget-object v2, p0, Lk0/s;->N:Landroid/media/MediaCrypto;

    .line 63
    .line 64
    if-eqz v2, :cond_2

    .line 65
    .line 66
    invoke-virtual {v2}, Landroid/media/MediaCrypto;->release()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 67
    .line 68
    .line 69
    goto :goto_4

    .line 70
    :catchall_2
    move-exception v1

    .line 71
    goto :goto_5

    .line 72
    :cond_2
    :goto_4
    iput-object v0, p0, Lk0/s;->N:Landroid/media/MediaCrypto;

    .line 73
    .line 74
    invoke-virtual {p0, v0}, Lk0/s;->m0(LE/d;)V

    .line 75
    .line 76
    .line 77
    invoke-virtual {p0}, Lk0/s;->l0()V

    .line 78
    .line 79
    .line 80
    throw v1

    .line 81
    :goto_5
    iput-object v0, p0, Lk0/s;->N:Landroid/media/MediaCrypto;

    .line 82
    .line 83
    invoke-virtual {p0, v0}, Lk0/s;->m0(LE/d;)V

    .line 84
    .line 85
    .line 86
    invoke-virtual {p0}, Lk0/s;->l0()V

    .line 87
    .line 88
    .line 89
    throw v1
.end method

.method public j0()V
    .locals 0

    .line 1
    return-void
.end method

.method public k0()V
    .locals 3

    .line 1
    const/4 v0, -0x1

    .line 2
    iput v0, p0, Lk0/s;->i0:I

    .line 3
    .line 4
    iget-object v1, p0, Lk0/s;->C:Lc0/f;

    .line 5
    .line 6
    const/4 v2, 0x0

    .line 7
    iput-object v2, v1, Lc0/f;->k:Ljava/nio/ByteBuffer;

    .line 8
    .line 9
    iput v0, p0, Lk0/s;->j0:I

    .line 10
    .line 11
    iput-object v2, p0, Lk0/s;->k0:Ljava/nio/ByteBuffer;

    .line 12
    .line 13
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 14
    .line 15
    .line 16
    .line 17
    .line 18
    iput-wide v0, p0, Lk0/s;->h0:J

    .line 19
    .line 20
    const/4 v2, 0x0

    .line 21
    iput-boolean v2, p0, Lk0/s;->v0:Z

    .line 22
    .line 23
    iput-wide v0, p0, Lk0/s;->g0:J

    .line 24
    .line 25
    iput-boolean v2, p0, Lk0/s;->u0:Z

    .line 26
    .line 27
    iput-boolean v2, p0, Lk0/s;->d0:Z

    .line 28
    .line 29
    iput-boolean v2, p0, Lk0/s;->e0:Z

    .line 30
    .line 31
    iput-boolean v2, p0, Lk0/s;->l0:Z

    .line 32
    .line 33
    iput-boolean v2, p0, Lk0/s;->m0:Z

    .line 34
    .line 35
    iput-wide v0, p0, Lk0/s;->x0:J

    .line 36
    .line 37
    iput-wide v0, p0, Lk0/s;->y0:J

    .line 38
    .line 39
    iput-wide v0, p0, Lk0/s;->G0:J

    .line 40
    .line 41
    iput v2, p0, Lk0/s;->s0:I

    .line 42
    .line 43
    iput v2, p0, Lk0/s;->t0:I

    .line 44
    .line 45
    iget-boolean v0, p0, Lk0/s;->q0:Z

    .line 46
    .line 47
    iput v0, p0, Lk0/s;->r0:I

    .line 48
    .line 49
    return-void
.end method

.method public l()Z
    .locals 7

    .line 1
    iget-object v0, p0, Lk0/s;->I:LV/o;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_3

    .line 5
    .line 6
    invoke-virtual {p0}, Ld0/f;->j()Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    iget-boolean v0, p0, Ld0/f;->t:Z

    .line 13
    .line 14
    goto :goto_0

    .line 15
    :cond_0
    iget-object v0, p0, Ld0/f;->o:Ln0/Y;

    .line 16
    .line 17
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    .line 19
    .line 20
    invoke-interface {v0}, Ln0/Y;->k()Z

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    :goto_0
    const/4 v2, 0x1

    .line 25
    if-nez v0, :cond_2

    .line 26
    .line 27
    iget v0, p0, Lk0/s;->j0:I

    .line 28
    .line 29
    if-ltz v0, :cond_1

    .line 30
    .line 31
    const/4 v0, 0x1

    .line 32
    goto :goto_1

    .line 33
    :cond_1
    const/4 v0, 0x0

    .line 34
    :goto_1
    if-nez v0, :cond_2

    .line 35
    .line 36
    iget-wide v3, p0, Lk0/s;->h0:J

    .line 37
    .line 38
    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
    cmp-long v0, v3, v5

    .line 44
    .line 45
    if-eqz v0, :cond_3

    .line 46
    .line 47
    iget-object v0, p0, Ld0/f;->m:LY/s;

    .line 48
    .line 49
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 50
    .line 51
    .line 52
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 53
    .line 54
    .line 55
    move-result-wide v3

    .line 56
    iget-wide v5, p0, Lk0/s;->h0:J

    .line 57
    .line 58
    cmp-long v0, v3, v5

    .line 59
    .line 60
    if-gez v0, :cond_3

    .line 61
    .line 62
    :cond_2
    const/4 v1, 0x1

    .line 63
    :cond_3
    return v1
.end method

.method public final l0()V
    .locals 2

    .line 1
    invoke-virtual {p0}, Lk0/s;->k0()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-object v0, p0, Lk0/s;->D0:Ld0/n;

    .line 6
    .line 7
    iput-object v0, p0, Lk0/s;->W:Ljava/util/ArrayDeque;

    .line 8
    .line 9
    iput-object v0, p0, Lk0/s;->Y:Lk0/o;

    .line 10
    .line 11
    iput-object v0, p0, Lk0/s;->S:LV/o;

    .line 12
    .line 13
    iput-object v0, p0, Lk0/s;->T:Landroid/media/MediaFormat;

    .line 14
    .line 15
    const/4 v0, 0x0

    .line 16
    iput-boolean v0, p0, Lk0/s;->U:Z

    .line 17
    .line 18
    iput-boolean v0, p0, Lk0/s;->w0:Z

    .line 19
    .line 20
    const/high16 v1, -0x40800000    # -1.0f

    .line 21
    .line 22
    iput v1, p0, Lk0/s;->V:F

    .line 23
    .line 24
    iput v0, p0, Lk0/s;->Z:I

    .line 25
    .line 26
    iput-boolean v0, p0, Lk0/s;->a0:Z

    .line 27
    .line 28
    iput-boolean v0, p0, Lk0/s;->b0:Z

    .line 29
    .line 30
    iput-boolean v0, p0, Lk0/s;->c0:Z

    .line 31
    .line 32
    iput-boolean v0, p0, Lk0/s;->f0:Z

    .line 33
    .line 34
    iput-boolean v0, p0, Lk0/s;->q0:Z

    .line 35
    .line 36
    iput v0, p0, Lk0/s;->r0:I

    .line 37
    .line 38
    return-void
.end method

.method public m()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Lk0/s;->I:LV/o;

    .line 3
    .line 4
    sget-object v0, Lk0/r;->e:Lk0/r;

    .line 5
    .line 6
    invoke-virtual {p0, v0}, Lk0/s;->n0(Lk0/r;)V

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Lk0/s;->G:Ljava/util/ArrayDeque;

    .line 10
    .line 11
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    .line 12
    .line 13
    .line 14
    invoke-virtual {p0}, Lk0/s;->J()Z

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method public final m0(LE/d;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lk0/s;->K:LE/d;

    .line 2
    .line 3
    if-ne v0, p1, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    const/4 v1, 0x0

    .line 7
    if-eqz p1, :cond_1

    .line 8
    .line 9
    invoke-virtual {p1, v1}, LE/d;->r(Lg0/d;)V

    .line 10
    .line 11
    .line 12
    :cond_1
    if-eqz v0, :cond_2

    .line 13
    .line 14
    invoke-virtual {v0, v1}, LE/d;->J(Lg0/d;)V

    .line 15
    .line 16
    .line 17
    :cond_2
    :goto_0
    iput-object p1, p0, Lk0/s;->K:LE/d;

    .line 18
    .line 19
    return-void
.end method

.method public final n0(Lk0/r;)V
    .locals 4

    .line 1
    iput-object p1, p0, Lk0/s;->F0:Lk0/r;

    .line 2
    .line 3
    iget-wide v0, p1, Lk0/r;->c:J

    .line 4
    .line 5
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    .line 6
    .line 7
    .line 8
    .line 9
    .line 10
    cmp-long p1, v0, v2

    .line 11
    .line 12
    if-eqz p1, :cond_0

    .line 13
    .line 14
    const/4 p1, 0x1

    .line 15
    iput-boolean p1, p0, Lk0/s;->H0:Z

    .line 16
    .line 17
    invoke-virtual {p0}, Lk0/s;->a0()V

    .line 18
    .line 19
    .line 20
    :cond_0
    return-void
.end method

.method public o(JZ)V
    .locals 0

    .line 1
    const/4 p1, 0x0

    .line 2
    iput-boolean p1, p0, Lk0/s;->z0:Z

    .line 3
    .line 4
    iput-boolean p1, p0, Lk0/s;->A0:Z

    .line 5
    .line 6
    iput-boolean p1, p0, Lk0/s;->C0:Z

    .line 7
    .line 8
    iget-boolean p2, p0, Lk0/s;->n0:Z

    .line 9
    .line 10
    if-eqz p2, :cond_0

    .line 11
    .line 12
    iget-object p2, p0, Lk0/s;->E:Lk0/h;

    .line 13
    .line 14
    invoke-virtual {p2}, Lk0/h;->e()V

    .line 15
    .line 16
    .line 17
    iget-object p2, p0, Lk0/s;->D:Lc0/f;

    .line 18
    .line 19
    invoke-virtual {p2}, Lc0/f;->e()V

    .line 20
    .line 21
    .line 22
    iput-boolean p1, p0, Lk0/s;->o0:Z

    .line 23
    .line 24
    iget-object p2, p0, Lk0/s;->H:Lf0/D;

    .line 25
    .line 26
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 27
    .line 28
    .line 29
    sget-object p3, LW/d;->a:Ljava/nio/ByteBuffer;

    .line 30
    .line 31
    iput-object p3, p2, Lf0/D;->a:Ljava/nio/ByteBuffer;

    .line 32
    .line 33
    iput p1, p2, Lf0/D;->c:I

    .line 34
    .line 35
    const/4 p1, 0x2

    .line 36
    iput p1, p2, Lf0/D;->b:I

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_0
    invoke-virtual {p0}, Lk0/s;->J()Z

    .line 40
    .line 41
    .line 42
    move-result p1

    .line 43
    if-eqz p1, :cond_1

    .line 44
    .line 45
    invoke-virtual {p0}, Lk0/s;->T()V

    .line 46
    .line 47
    .line 48
    :cond_1
    :goto_0
    iget-object p1, p0, Lk0/s;->F0:Lk0/r;

    .line 49
    .line 50
    iget-object p1, p1, Lk0/r;->d:LP0/e;

    .line 51
    .line 52
    invoke-virtual {p1}, LP0/e;->j()I

    .line 53
    .line 54
    .line 55
    move-result p1

    .line 56
    if-lez p1, :cond_2

    .line 57
    .line 58
    const/4 p1, 0x1

    .line 59
    iput-boolean p1, p0, Lk0/s;->B0:Z

    .line 60
    .line 61
    :cond_2
    iget-object p1, p0, Lk0/s;->F0:Lk0/r;

    .line 62
    .line 63
    iget-object p1, p1, Lk0/r;->d:LP0/e;

    .line 64
    .line 65
    invoke-virtual {p1}, LP0/e;->c()V

    .line 66
    .line 67
    .line 68
    iget-object p1, p0, Lk0/s;->G:Ljava/util/ArrayDeque;

    .line 69
    .line 70
    invoke-virtual {p1}, Ljava/util/ArrayDeque;->clear()V

    .line 71
    .line 72
    .line 73
    return-void
.end method

.method public o0(Lk0/o;)Z
    .locals 0

    .line 1
    const/4 p1, 0x1

    .line 2
    return p1
.end method

.method public p0(Lc0/f;)Z
    .locals 0

    .line 1
    const/4 p1, 0x0

    .line 2
    return p1
.end method

.method public q0(LV/o;)Z
    .locals 0

    .line 1
    const/4 p1, 0x0

    .line 2
    return p1
.end method

.method public abstract r0(Lk0/j;LV/o;)I
.end method

.method public final s0(LV/o;)Z
    .locals 5

    .line 1
    sget v0, LY/x;->a:I

    .line 2
    .line 3
    const/16 v1, 0x17

    .line 4
    .line 5
    const/4 v2, 0x1

    .line 6
    if-ge v0, v1, :cond_0

    .line 7
    .line 8
    return v2

    .line 9
    :cond_0
    iget-object v0, p0, Lk0/s;->R:Lk0/l;

    .line 10
    .line 11
    if-eqz v0, :cond_7

    .line 12
    .line 13
    iget v0, p0, Lk0/s;->t0:I

    .line 14
    .line 15
    const/4 v1, 0x3

    .line 16
    if-eq v0, v1, :cond_7

    .line 17
    .line 18
    iget v0, p0, Ld0/f;->n:I

    .line 19
    .line 20
    if-nez v0, :cond_1

    .line 21
    .line 22
    goto :goto_2

    .line 23
    :cond_1
    iget v0, p0, Lk0/s;->Q:F

    .line 24
    .line 25
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 26
    .line 27
    .line 28
    iget-object p1, p0, Ld0/f;->p:[LV/o;

    .line 29
    .line 30
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 31
    .line 32
    .line 33
    invoke-virtual {p0, v0, p1}, Lk0/s;->N(F[LV/o;)F

    .line 34
    .line 35
    .line 36
    move-result p1

    .line 37
    iget v0, p0, Lk0/s;->V:F

    .line 38
    .line 39
    cmpl-float v3, v0, p1

    .line 40
    .line 41
    if-nez v3, :cond_2

    .line 42
    .line 43
    return v2

    .line 44
    :cond_2
    const/high16 v3, -0x40800000    # -1.0f

    .line 45
    .line 46
    cmpl-float v4, p1, v3

    .line 47
    .line 48
    if-nez v4, :cond_4

    .line 49
    .line 50
    iget-boolean p1, p0, Lk0/s;->u0:Z

    .line 51
    .line 52
    if-eqz p1, :cond_3

    .line 53
    .line 54
    iput v2, p0, Lk0/s;->s0:I

    .line 55
    .line 56
    iput v1, p0, Lk0/s;->t0:I

    .line 57
    .line 58
    goto :goto_0

    .line 59
    :cond_3
    invoke-virtual {p0}, Lk0/s;->i0()V

    .line 60
    .line 61
    .line 62
    invoke-virtual {p0}, Lk0/s;->T()V

    .line 63
    .line 64
    .line 65
    :goto_0
    const/4 p1, 0x0

    .line 66
    return p1

    .line 67
    :cond_4
    cmpl-float v0, v0, v3

    .line 68
    .line 69
    if-nez v0, :cond_6

    .line 70
    .line 71
    iget v0, p0, Lk0/s;->A:F

    .line 72
    .line 73
    cmpl-float v0, p1, v0

    .line 74
    .line 75
    if-lez v0, :cond_5

    .line 76
    .line 77
    goto :goto_1

    .line 78
    :cond_5
    return v2

    .line 79
    :cond_6
    :goto_1
    new-instance v0, Landroid/os/Bundle;

    .line 80
    .line 81
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 82
    .line 83
    .line 84
    const-string v1, "operating-rate"

    .line 85
    .line 86
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 87
    .line 88
    .line 89
    iget-object v1, p0, Lk0/s;->R:Lk0/l;

    .line 90
    .line 91
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 92
    .line 93
    .line 94
    invoke-interface {v1, v0}, Lk0/l;->b(Landroid/os/Bundle;)V

    .line 95
    .line 96
    .line 97
    iput p1, p0, Lk0/s;->V:F

    .line 98
    .line 99
    :cond_7
    :goto_2
    return v2
.end method

.method public t([LV/o;JJLn0/A;)V
    .locals 13

    .line 1
    move-object v0, p0

    .line 2
    iget-object v1, v0, Lk0/s;->F0:Lk0/r;

    .line 3
    .line 4
    iget-wide v1, v1, Lk0/r;->c:J

    .line 5
    .line 6
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    .line 7
    .line 8
    .line 9
    .line 10
    .line 11
    cmp-long v5, v1, v3

    .line 12
    .line 13
    if-nez v5, :cond_0

    .line 14
    .line 15
    new-instance v1, Lk0/r;

    .line 16
    .line 17
    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    move-object v6, v1

    .line 23
    move-wide v9, p2

    .line 24
    move-wide/from16 v11, p4

    .line 25
    .line 26
    invoke-direct/range {v6 .. v12}, Lk0/r;-><init>(JJJ)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {p0, v1}, Lk0/s;->n0(Lk0/r;)V

    .line 30
    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_0
    iget-object v1, v0, Lk0/s;->G:Ljava/util/ArrayDeque;

    .line 34
    .line 35
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 36
    .line 37
    .line 38
    move-result v2

    .line 39
    if-eqz v2, :cond_2

    .line 40
    .line 41
    iget-wide v5, v0, Lk0/s;->x0:J

    .line 42
    .line 43
    cmp-long v2, v5, v3

    .line 44
    .line 45
    if-eqz v2, :cond_1

    .line 46
    .line 47
    iget-wide v7, v0, Lk0/s;->G0:J

    .line 48
    .line 49
    cmp-long v2, v7, v3

    .line 50
    .line 51
    if-eqz v2, :cond_2

    .line 52
    .line 53
    cmp-long v2, v7, v5

    .line 54
    .line 55
    if-ltz v2, :cond_2

    .line 56
    .line 57
    :cond_1
    new-instance v1, Lk0/r;

    .line 58
    .line 59
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    .line 60
    .line 61
    .line 62
    .line 63
    .line 64
    move-object v5, v1

    .line 65
    move-wide v8, p2

    .line 66
    move-wide/from16 v10, p4

    .line 67
    .line 68
    invoke-direct/range {v5 .. v11}, Lk0/r;-><init>(JJJ)V

    .line 69
    .line 70
    .line 71
    invoke-virtual {p0, v1}, Lk0/s;->n0(Lk0/r;)V

    .line 72
    .line 73
    .line 74
    iget-object v1, v0, Lk0/s;->F0:Lk0/r;

    .line 75
    .line 76
    iget-wide v1, v1, Lk0/r;->c:J

    .line 77
    .line 78
    cmp-long v5, v1, v3

    .line 79
    .line 80
    if-eqz v5, :cond_3

    .line 81
    .line 82
    invoke-virtual {p0}, Lk0/s;->c0()V

    .line 83
    .line 84
    .line 85
    goto :goto_0

    .line 86
    :cond_2
    new-instance v2, Lk0/r;

    .line 87
    .line 88
    iget-wide v7, v0, Lk0/s;->x0:J

    .line 89
    .line 90
    move-object v6, v2

    .line 91
    move-wide v9, p2

    .line 92
    move-wide/from16 v11, p4

    .line 93
    .line 94
    invoke-direct/range {v6 .. v12}, Lk0/r;-><init>(JJJ)V

    .line 95
    .line 96
    .line 97
    invoke-virtual {v1, v2}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 98
    .line 99
    .line 100
    :cond_3
    :goto_0
    return-void
.end method

.method public final t0()V
    .locals 4

    .line 1
    iget-object v0, p0, Lk0/s;->L:LE/d;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0}, LE/d;->A()Lc0/a;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    instance-of v1, v0, Lg0/h;

    .line 11
    .line 12
    const/4 v2, 0x0

    .line 13
    if-eqz v1, :cond_0

    .line 14
    .line 15
    :try_start_0
    iget-object v1, p0, Lk0/s;->N:Landroid/media/MediaCrypto;

    .line 16
    .line 17
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    .line 19
    .line 20
    check-cast v0, Lg0/h;

    .line 21
    .line 22
    const/4 v3, 0x0

    .line 23
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 24
    .line 25
    .line 26
    invoke-static {v1, v3}, Lf0/s;->p(Landroid/media/MediaCrypto;[B)V
    :try_end_0
    .catch Landroid/media/MediaCryptoException; {:try_start_0 .. :try_end_0} :catch_0

    .line 27
    .line 28
    .line 29
    goto :goto_0

    .line 30
    :catch_0
    move-exception v0

    .line 31
    iget-object v1, p0, Lk0/s;->I:LV/o;

    .line 32
    .line 33
    const/16 v3, 0x1776

    .line 34
    .line 35
    invoke-virtual {p0, v0, v1, v2, v3}, Ld0/f;->f(Ljava/lang/Exception;LV/o;ZI)Ld0/n;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    throw v0

    .line 40
    :cond_0
    :goto_0
    iget-object v0, p0, Lk0/s;->L:LE/d;

    .line 41
    .line 42
    invoke-virtual {p0, v0}, Lk0/s;->m0(LE/d;)V

    .line 43
    .line 44
    .line 45
    iput v2, p0, Lk0/s;->s0:I

    .line 46
    .line 47
    iput v2, p0, Lk0/s;->t0:I

    .line 48
    .line 49
    return-void
.end method

.method public final u0(J)V
    .locals 1

    .line 1
    iget-object v0, p0, Lk0/s;->F0:Lk0/r;

    .line 2
    .line 3
    iget-object v0, v0, Lk0/r;->d:LP0/e;

    .line 4
    .line 5
    invoke-virtual {v0, p1, p2}, LP0/e;->h(J)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    check-cast p1, LV/o;

    .line 10
    .line 11
    if-nez p1, :cond_0

    .line 12
    .line 13
    iget-boolean p2, p0, Lk0/s;->H0:Z

    .line 14
    .line 15
    if-eqz p2, :cond_0

    .line 16
    .line 17
    iget-object p2, p0, Lk0/s;->T:Landroid/media/MediaFormat;

    .line 18
    .line 19
    if-eqz p2, :cond_0

    .line 20
    .line 21
    iget-object p1, p0, Lk0/s;->F0:Lk0/r;

    .line 22
    .line 23
    iget-object p1, p1, Lk0/r;->d:LP0/e;

    .line 24
    .line 25
    invoke-virtual {p1}, LP0/e;->g()Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    check-cast p1, LV/o;

    .line 30
    .line 31
    :cond_0
    if-eqz p1, :cond_1

    .line 32
    .line 33
    iput-object p1, p0, Lk0/s;->J:LV/o;

    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_1
    iget-boolean p1, p0, Lk0/s;->U:Z

    .line 37
    .line 38
    if-eqz p1, :cond_2

    .line 39
    .line 40
    iget-object p1, p0, Lk0/s;->J:LV/o;

    .line 41
    .line 42
    if-eqz p1, :cond_2

    .line 43
    .line 44
    :goto_0
    iget-object p1, p0, Lk0/s;->J:LV/o;

    .line 45
    .line 46
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 47
    .line 48
    .line 49
    iget-object p2, p0, Lk0/s;->T:Landroid/media/MediaFormat;

    .line 50
    .line 51
    invoke-virtual {p0, p1, p2}, Lk0/s;->Z(LV/o;Landroid/media/MediaFormat;)V

    .line 52
    .line 53
    .line 54
    const/4 p1, 0x0

    .line 55
    iput-boolean p1, p0, Lk0/s;->U:Z

    .line 56
    .line 57
    iput-boolean p1, p0, Lk0/s;->H0:Z

    .line 58
    .line 59
    :cond_2
    return-void
.end method

.method public v(JJ)V
    .locals 11

    .line 1
    iget-boolean v0, p0, Lk0/s;->C0:Z

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    iput-boolean v1, p0, Lk0/s;->C0:Z

    .line 7
    .line 8
    invoke-virtual {p0}, Lk0/s;->f0()V

    .line 9
    .line 10
    .line 11
    :cond_0
    iget-object v0, p0, Lk0/s;->D0:Ld0/n;

    .line 12
    .line 13
    if-nez v0, :cond_11

    .line 14
    .line 15
    const/4 v0, 0x1

    .line 16
    :try_start_0
    iget-boolean v2, p0, Lk0/s;->A0:Z

    .line 17
    .line 18
    if-eqz v2, :cond_1

    .line 19
    .line 20
    invoke-virtual {p0}, Lk0/s;->j0()V

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :catch_0
    move-exception p1

    .line 25
    goto/16 :goto_8

    .line 26
    .line 27
    :catch_1
    move-exception p1

    .line 28
    goto/16 :goto_b

    .line 29
    .line 30
    :cond_1
    iget-object v2, p0, Lk0/s;->I:LV/o;

    .line 31
    .line 32
    if-nez v2, :cond_2

    .line 33
    .line 34
    const/4 v2, 0x2

    .line 35
    invoke-virtual {p0, v2}, Lk0/s;->h0(I)Z

    .line 36
    .line 37
    .line 38
    move-result v2

    .line 39
    if-nez v2, :cond_2

    .line 40
    .line 41
    return-void

    .line 42
    :cond_2
    invoke-virtual {p0}, Lk0/s;->T()V

    .line 43
    .line 44
    .line 45
    iget-boolean v2, p0, Lk0/s;->n0:Z

    .line 46
    .line 47
    if-eqz v2, :cond_4

    .line 48
    .line 49
    const-string v2, "bypassRender"

    .line 50
    .line 51
    invoke-static {v2}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    :goto_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lk0/s;->B(JJ)Z

    .line 55
    .line 56
    .line 57
    move-result v2

    .line 58
    if-eqz v2, :cond_3

    .line 59
    .line 60
    goto :goto_0

    .line 61
    :cond_3
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 62
    .line 63
    .line 64
    goto/16 :goto_7

    .line 65
    .line 66
    :cond_4
    iget-object v2, p0, Lk0/s;->R:Lk0/l;

    .line 67
    .line 68
    if-eqz v2, :cond_b

    .line 69
    .line 70
    iget-object v2, p0, Ld0/f;->m:LY/s;

    .line 71
    .line 72
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 73
    .line 74
    .line 75
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 76
    .line 77
    .line 78
    move-result-wide v2

    .line 79
    const-string v4, "drainAndFeed"

    .line 80
    .line 81
    invoke-static {v4}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 82
    .line 83
    .line 84
    :goto_1
    invoke-virtual {p0, p1, p2, p3, p4}, Lk0/s;->G(JJ)Z

    .line 85
    .line 86
    .line 87
    move-result v4

    .line 88
    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    .line 89
    .line 90
    .line 91
    .line 92
    .line 93
    if-eqz v4, :cond_7

    .line 94
    .line 95
    iget-wide v7, p0, Lk0/s;->O:J

    .line 96
    .line 97
    cmp-long v4, v7, v5

    .line 98
    .line 99
    if-eqz v4, :cond_6

    .line 100
    .line 101
    iget-object v4, p0, Ld0/f;->m:LY/s;

    .line 102
    .line 103
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 104
    .line 105
    .line 106
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 107
    .line 108
    .line 109
    move-result-wide v9

    .line 110
    sub-long/2addr v9, v2

    .line 111
    cmp-long v4, v9, v7

    .line 112
    .line 113
    if-gez v4, :cond_5

    .line 114
    .line 115
    goto :goto_2

    .line 116
    :cond_5
    const/4 v4, 0x0

    .line 117
    goto :goto_3

    .line 118
    :cond_6
    :goto_2
    const/4 v4, 0x1

    .line 119
    :goto_3
    if-eqz v4, :cond_7

    .line 120
    .line 121
    goto :goto_1

    .line 122
    :cond_7
    :goto_4
    invoke-virtual {p0}, Lk0/s;->H()Z

    .line 123
    .line 124
    .line 125
    move-result p1

    .line 126
    if-eqz p1, :cond_a

    .line 127
    .line 128
    iget-wide p1, p0, Lk0/s;->O:J

    .line 129
    .line 130
    cmp-long p3, p1, v5

    .line 131
    .line 132
    if-eqz p3, :cond_9

    .line 133
    .line 134
    iget-object p3, p0, Ld0/f;->m:LY/s;

    .line 135
    .line 136
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 137
    .line 138
    .line 139
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 140
    .line 141
    .line 142
    move-result-wide p3

    .line 143
    sub-long/2addr p3, v2

    .line 144
    cmp-long v4, p3, p1

    .line 145
    .line 146
    if-gez v4, :cond_8

    .line 147
    .line 148
    goto :goto_5

    .line 149
    :cond_8
    const/4 p1, 0x0

    .line 150
    goto :goto_6

    .line 151
    :cond_9
    :goto_5
    const/4 p1, 0x1

    .line 152
    :goto_6
    if-eqz p1, :cond_a

    .line 153
    .line 154
    goto :goto_4

    .line 155
    :cond_a
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 156
    .line 157
    .line 158
    goto :goto_7

    .line 159
    :cond_b
    iget-object p3, p0, Lk0/s;->E0:Ld0/g;

    .line 160
    .line 161
    iget p4, p3, Ld0/g;->d:I

    .line 162
    .line 163
    iget-object v2, p0, Ld0/f;->o:Ln0/Y;

    .line 164
    .line 165
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 166
    .line 167
    .line 168
    iget-wide v3, p0, Ld0/f;->q:J

    .line 169
    .line 170
    sub-long/2addr p1, v3

    .line 171
    invoke-interface {v2, p1, p2}, Ln0/Y;->B(J)I

    .line 172
    .line 173
    .line 174
    move-result p1

    .line 175
    add-int/2addr p4, p1

    .line 176
    iput p4, p3, Ld0/g;->d:I

    .line 177
    .line 178
    invoke-virtual {p0, v0}, Lk0/s;->h0(I)Z

    .line 179
    .line 180
    .line 181
    :goto_7
    iget-object p1, p0, Lk0/s;->E0:Ld0/g;

    .line 182
    .line 183
    monitor-enter p1

    .line 184
    monitor-exit p1
    :try_end_0
    .catch Landroid/media/MediaCodec$CryptoException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 185
    return-void

    .line 186
    :goto_8
    instance-of p2, p1, Landroid/media/MediaCodec$CodecException;

    .line 187
    .line 188
    if-eqz p2, :cond_c

    .line 189
    .line 190
    goto :goto_9

    .line 191
    :cond_c
    invoke-virtual {p1}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    .line 192
    .line 193
    .line 194
    move-result-object p3

    .line 195
    array-length p4, p3

    .line 196
    if-lez p4, :cond_10

    .line 197
    .line 198
    aget-object p3, p3, v1

    .line 199
    .line 200
    invoke-virtual {p3}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    .line 201
    .line 202
    .line 203
    move-result-object p3

    .line 204
    const-string p4, "android.media.MediaCodec"

    .line 205
    .line 206
    invoke-virtual {p3, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 207
    .line 208
    .line 209
    move-result p3

    .line 210
    if-eqz p3, :cond_10

    .line 211
    .line 212
    :goto_9
    invoke-virtual {p0, p1}, Lk0/s;->V(Ljava/lang/Exception;)V

    .line 213
    .line 214
    .line 215
    if-eqz p2, :cond_d

    .line 216
    .line 217
    move-object p2, p1

    .line 218
    check-cast p2, Landroid/media/MediaCodec$CodecException;

    .line 219
    .line 220
    invoke-virtual {p2}, Landroid/media/MediaCodec$CodecException;->isRecoverable()Z

    .line 221
    .line 222
    .line 223
    move-result p2

    .line 224
    if-eqz p2, :cond_d

    .line 225
    .line 226
    const/4 v1, 0x1

    .line 227
    :cond_d
    if-eqz v1, :cond_e

    .line 228
    .line 229
    invoke-virtual {p0}, Lk0/s;->i0()V

    .line 230
    .line 231
    .line 232
    :cond_e
    iget-object p2, p0, Lk0/s;->Y:Lk0/o;

    .line 233
    .line 234
    invoke-virtual {p0, p1, p2}, Lk0/s;->D(Ljava/lang/IllegalStateException;Lk0/o;)Lk0/n;

    .line 235
    .line 236
    .line 237
    move-result-object p1

    .line 238
    iget p2, p1, Lk0/n;->g:I

    .line 239
    .line 240
    const/16 p3, 0x44d

    .line 241
    .line 242
    if-ne p2, p3, :cond_f

    .line 243
    .line 244
    const/16 p2, 0xfa6

    .line 245
    .line 246
    goto :goto_a

    .line 247
    :cond_f
    const/16 p2, 0xfa3

    .line 248
    .line 249
    :goto_a
    iget-object p3, p0, Lk0/s;->I:LV/o;

    .line 250
    .line 251
    invoke-virtual {p0, p1, p3, v1, p2}, Ld0/f;->f(Ljava/lang/Exception;LV/o;ZI)Ld0/n;

    .line 252
    .line 253
    .line 254
    move-result-object p1

    .line 255
    throw p1

    .line 256
    :cond_10
    throw p1

    .line 257
    :goto_b
    iget-object p2, p0, Lk0/s;->I:LV/o;

    .line 258
    .line 259
    invoke-virtual {p1}, Landroid/media/MediaCodec$CryptoException;->getErrorCode()I

    .line 260
    .line 261
    .line 262
    move-result p3

    .line 263
    invoke-static {p3}, LY/x;->t(I)I

    .line 264
    .line 265
    .line 266
    move-result p3

    .line 267
    invoke-virtual {p0, p1, p2, v1, p3}, Ld0/f;->f(Ljava/lang/Exception;LV/o;ZI)Ld0/n;

    .line 268
    .line 269
    .line 270
    move-result-object p1

    .line 271
    throw p1

    .line 272
    :cond_11
    const/4 p1, 0x0

    .line 273
    iput-object p1, p0, Lk0/s;->D0:Ld0/n;

    .line 274
    .line 275
    throw v0
.end method

.method public y(FF)V
    .locals 0

    .line 1
    iput p1, p0, Lk0/s;->P:F

    .line 2
    .line 3
    iput p2, p0, Lk0/s;->Q:F

    .line 4
    .line 5
    iget-object p1, p0, Lk0/s;->S:LV/o;

    .line 6
    .line 7
    invoke-virtual {p0, p1}, Lk0/s;->s0(LV/o;)Z

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public final z(LV/o;)I
    .locals 3

    .line 1
    :try_start_0
    iget-object v0, p0, Lk0/s;->y:Lk0/j;

    .line 2
    .line 3
    invoke-virtual {p0, v0, p1}, Lk0/s;->r0(Lk0/j;LV/o;)I

    .line 4
    .line 5
    .line 6
    move-result p1
    :try_end_0
    .catch Lk0/v; {:try_start_0 .. :try_end_0} :catch_0

    .line 7
    return p1

    .line 8
    :catch_0
    move-exception v0

    .line 9
    const/16 v1, 0xfa2

    .line 10
    .line 11
    const/4 v2, 0x0

    .line 12
    invoke-virtual {p0, v0, p1, v2, v1}, Ld0/f;->f(Ljava/lang/Exception;LV/o;ZI)Ld0/n;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    throw p1
.end method
