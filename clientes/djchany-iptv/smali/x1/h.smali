.class public final Lx1/h;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public b:Lx1/c;

.field public c:Ljava/lang/Object;

.field public d:Lz1/a;

.field public final e:LN1/r;

.field public final f:Lp0/c;

.field public final g:Ljava/util/LinkedHashMap;

.field public final h:Z

.field public final i:Z

.field public final j:Lr/b;

.field public k:Ljava/lang/Integer;

.field public l:Ljava/lang/Integer;

.field public m:Ljava/lang/Integer;

.field public n:LB0/e;

.field public o:Ly1/i;

.field public p:Ly1/g;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lx1/h;->a:Landroid/content/Context;

    .line 3
    sget-object p1, LB1/d;->a:Lx1/c;

    .line 4
    iput-object p1, p0, Lx1/h;->b:Lx1/c;

    const/4 p1, 0x0

    .line 5
    iput-object p1, p0, Lx1/h;->c:Ljava/lang/Object;

    .line 6
    iput-object p1, p0, Lx1/h;->d:Lz1/a;

    .line 7
    sget-object v0, LN1/r;->g:LN1/r;

    iput-object v0, p0, Lx1/h;->e:LN1/r;

    .line 8
    iput-object p1, p0, Lx1/h;->f:Lp0/c;

    .line 9
    iput-object p1, p0, Lx1/h;->g:Ljava/util/LinkedHashMap;

    const/4 v0, 0x1

    .line 10
    iput-boolean v0, p0, Lx1/h;->h:Z

    .line 11
    iput-boolean v0, p0, Lx1/h;->i:Z

    .line 12
    iput-object p1, p0, Lx1/h;->j:Lr/b;

    .line 13
    iput-object p1, p0, Lx1/h;->k:Ljava/lang/Integer;

    .line 14
    iput-object p1, p0, Lx1/h;->l:Ljava/lang/Integer;

    .line 15
    iput-object p1, p0, Lx1/h;->m:Ljava/lang/Integer;

    .line 16
    iput-object p1, p0, Lx1/h;->n:LB0/e;

    .line 17
    iput-object p1, p0, Lx1/h;->o:Ly1/i;

    .line 18
    iput-object p1, p0, Lx1/h;->p:Ly1/g;

    return-void
.end method

.method public constructor <init>(Lx1/i;Landroid/content/Context;)V
    .locals 2

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p2, p0, Lx1/h;->a:Landroid/content/Context;

    .line 21
    iget-object v0, p1, Lx1/i;->C:Lx1/c;

    .line 22
    iput-object v0, p0, Lx1/h;->b:Lx1/c;

    .line 23
    iget-object v0, p1, Lx1/i;->b:Ljava/lang/Object;

    iput-object v0, p0, Lx1/h;->c:Ljava/lang/Object;

    .line 24
    iget-object v0, p1, Lx1/i;->c:Lz1/a;

    iput-object v0, p0, Lx1/h;->d:Lz1/a;

    .line 25
    iget-object v0, p1, Lx1/i;->f:LN1/r;

    iput-object v0, p0, Lx1/h;->e:LN1/r;

    .line 26
    iget-object v0, p1, Lx1/i;->h:Lq2/l;

    invoke-virtual {v0}, Lq2/l;->d()Lp0/c;

    move-result-object v0

    iput-object v0, p0, Lx1/h;->f:Lp0/c;

    .line 27
    iget-object v0, p1, Lx1/i;->i:Lx1/q;

    .line 28
    iget-object v0, v0, Lx1/q;->a:Ljava/util/Map;

    invoke-static {v0}, LN1/u;->S(Ljava/util/Map;)Ljava/util/LinkedHashMap;

    move-result-object v0

    iput-object v0, p0, Lx1/h;->g:Ljava/util/LinkedHashMap;

    .line 29
    iget-boolean v0, p1, Lx1/i;->j:Z

    iput-boolean v0, p0, Lx1/h;->h:Z

    .line 30
    iget-boolean v0, p1, Lx1/i;->m:Z

    iput-boolean v0, p0, Lx1/h;->i:Z

    .line 31
    iget-object v0, p1, Lx1/i;->x:Lx1/n;

    .line 32
    new-instance v1, Lr/b;

    invoke-direct {v1, v0}, Lr/b;-><init>(Lx1/n;)V

    .line 33
    iput-object v1, p0, Lx1/h;->j:Lr/b;

    .line 34
    iget-object v0, p1, Lx1/i;->y:Ljava/lang/Integer;

    iput-object v0, p0, Lx1/h;->k:Ljava/lang/Integer;

    .line 35
    iget-object v0, p1, Lx1/i;->z:Ljava/lang/Integer;

    iput-object v0, p0, Lx1/h;->l:Ljava/lang/Integer;

    .line 36
    iget-object v0, p1, Lx1/i;->A:Ljava/lang/Integer;

    iput-object v0, p0, Lx1/h;->m:Ljava/lang/Integer;

    .line 37
    iget-object v0, p1, Lx1/i;->a:Landroid/content/Context;

    if-ne v0, p2, :cond_0

    .line 38
    iget-object p2, p1, Lx1/i;->u:LB0/e;

    iput-object p2, p0, Lx1/h;->n:LB0/e;

    .line 39
    iget-object p2, p1, Lx1/i;->v:Ly1/i;

    iput-object p2, p0, Lx1/h;->o:Ly1/i;

    .line 40
    iget-object p1, p1, Lx1/i;->w:Ly1/g;

    iput-object p1, p0, Lx1/h;->p:Ly1/g;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 41
    iput-object p1, p0, Lx1/h;->n:LB0/e;

    .line 42
    iput-object p1, p0, Lx1/h;->o:Ly1/i;

    .line 43
    iput-object p1, p0, Lx1/h;->p:Ly1/g;

    :goto_0
    return-void
.end method


# virtual methods
.method public final a()Lx1/i;
    .locals 35

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lx1/h;->c:Ljava/lang/Object;

    .line 4
    .line 5
    if-nez v1, :cond_0

    .line 6
    .line 7
    sget-object v1, Lx1/k;->b:Lx1/k;

    .line 8
    .line 9
    :cond_0
    move-object v4, v1

    .line 10
    iget-object v5, v0, Lx1/h;->d:Lz1/a;

    .line 11
    .line 12
    iget-object v1, v0, Lx1/h;->b:Lx1/c;

    .line 13
    .line 14
    iget-object v6, v1, Lx1/c;->g:Landroid/graphics/Bitmap$Config;

    .line 15
    .line 16
    iget-object v7, v1, Lx1/c;->f:Ly1/d;

    .line 17
    .line 18
    iget-object v9, v1, Lx1/c;->e:LA1/e;

    .line 19
    .line 20
    iget-object v1, v0, Lx1/h;->f:Lp0/c;

    .line 21
    .line 22
    if-eqz v1, :cond_1

    .line 23
    .line 24
    invoke-virtual {v1}, Lp0/c;->h()Lq2/l;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    goto :goto_0

    .line 29
    :cond_1
    const/4 v1, 0x0

    .line 30
    :goto_0
    if-nez v1, :cond_2

    .line 31
    .line 32
    sget-object v1, LB1/f;->b:Lq2/l;

    .line 33
    .line 34
    :goto_1
    move-object v10, v1

    .line 35
    goto :goto_2

    .line 36
    :cond_2
    sget-object v3, LB1/f;->a:Landroid/graphics/Bitmap$Config;

    .line 37
    .line 38
    goto :goto_1

    .line 39
    :goto_2
    iget-object v1, v0, Lx1/h;->g:Ljava/util/LinkedHashMap;

    .line 40
    .line 41
    if-eqz v1, :cond_3

    .line 42
    .line 43
    new-instance v3, Lx1/q;

    .line 44
    .line 45
    invoke-static {v1}, Ly2/d;->N(Ljava/util/Map;)Ljava/util/Map;

    .line 46
    .line 47
    .line 48
    move-result-object v1

    .line 49
    invoke-direct {v3, v1}, Lx1/q;-><init>(Ljava/util/Map;)V

    .line 50
    .line 51
    .line 52
    goto :goto_3

    .line 53
    :cond_3
    const/4 v3, 0x0

    .line 54
    :goto_3
    if-nez v3, :cond_4

    .line 55
    .line 56
    sget-object v1, Lx1/q;->b:Lx1/q;

    .line 57
    .line 58
    move-object v11, v1

    .line 59
    goto :goto_4

    .line 60
    :cond_4
    move-object v11, v3

    .line 61
    :goto_4
    iget-object v1, v0, Lx1/h;->b:Lx1/c;

    .line 62
    .line 63
    iget-boolean v13, v1, Lx1/c;->h:Z

    .line 64
    .line 65
    iget-boolean v14, v1, Lx1/c;->i:Z

    .line 66
    .line 67
    iget-object v3, v1, Lx1/c;->m:Lx1/b;

    .line 68
    .line 69
    iget-object v15, v1, Lx1/c;->n:Lx1/b;

    .line 70
    .line 71
    iget-object v12, v1, Lx1/c;->o:Lx1/b;

    .line 72
    .line 73
    iget-object v8, v1, Lx1/c;->a:Li2/o;

    .line 74
    .line 75
    move/from16 v16, v14

    .line 76
    .line 77
    iget-object v14, v1, Lx1/c;->b:Li2/o;

    .line 78
    .line 79
    move-object/from16 v17, v14

    .line 80
    .line 81
    iget-object v14, v1, Lx1/c;->c:Li2/o;

    .line 82
    .line 83
    iget-object v1, v1, Lx1/c;->d:Li2/o;

    .line 84
    .line 85
    iget-object v2, v0, Lx1/h;->n:LB0/e;

    .line 86
    .line 87
    move-object/from16 v19, v3

    .line 88
    .line 89
    iget-object v3, v0, Lx1/h;->a:Landroid/content/Context;

    .line 90
    .line 91
    if-nez v2, :cond_9

    .line 92
    .line 93
    iget-object v2, v0, Lx1/h;->d:Lz1/a;

    .line 94
    .line 95
    move-object/from16 v20, v8

    .line 96
    .line 97
    instance-of v8, v2, Lz1/a;

    .line 98
    .line 99
    if-eqz v8, :cond_5

    .line 100
    .line 101
    iget-object v2, v2, Lz1/a;->h:Landroid/widget/ImageView;

    .line 102
    .line 103
    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 104
    .line 105
    .line 106
    move-result-object v2

    .line 107
    goto :goto_5

    .line 108
    :cond_5
    move-object v2, v3

    .line 109
    :goto_5
    instance-of v8, v2, Landroidx/lifecycle/u;

    .line 110
    .line 111
    if-eqz v8, :cond_6

    .line 112
    .line 113
    check-cast v2, Landroidx/lifecycle/u;

    .line 114
    .line 115
    invoke-interface {v2}, Landroidx/lifecycle/u;->d()LB0/e;

    .line 116
    .line 117
    .line 118
    move-result-object v2

    .line 119
    goto :goto_6

    .line 120
    :cond_6
    instance-of v8, v2, Landroid/content/ContextWrapper;

    .line 121
    .line 122
    if-nez v8, :cond_8

    .line 123
    .line 124
    const/4 v2, 0x0

    .line 125
    :goto_6
    if-nez v2, :cond_7

    .line 126
    .line 127
    sget-object v2, Lx1/g;->b:Lx1/g;

    .line 128
    .line 129
    :cond_7
    :goto_7
    move-object/from16 v23, v2

    .line 130
    .line 131
    goto :goto_8

    .line 132
    :cond_8
    check-cast v2, Landroid/content/ContextWrapper;

    .line 133
    .line 134
    invoke-virtual {v2}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    .line 135
    .line 136
    .line 137
    move-result-object v2

    .line 138
    goto :goto_5

    .line 139
    :cond_9
    move-object/from16 v20, v8

    .line 140
    .line 141
    goto :goto_7

    .line 142
    :goto_8
    iget-object v2, v0, Lx1/h;->o:Ly1/i;

    .line 143
    .line 144
    if-nez v2, :cond_d

    .line 145
    .line 146
    iget-object v2, v0, Lx1/h;->d:Lz1/a;

    .line 147
    .line 148
    instance-of v8, v2, Lz1/a;

    .line 149
    .line 150
    if-eqz v8, :cond_c

    .line 151
    .line 152
    iget-object v2, v2, Lz1/a;->h:Landroid/widget/ImageView;

    .line 153
    .line 154
    invoke-virtual {v2}, Landroid/widget/ImageView;->getScaleType()Landroid/widget/ImageView$ScaleType;

    .line 155
    .line 156
    .line 157
    move-result-object v3

    .line 158
    sget-object v8, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    .line 159
    .line 160
    if-eq v3, v8, :cond_b

    .line 161
    .line 162
    sget-object v8, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;

    .line 163
    .line 164
    if-ne v3, v8, :cond_a

    .line 165
    .line 166
    goto :goto_9

    .line 167
    :cond_a
    new-instance v3, Ly1/f;

    .line 168
    .line 169
    const/4 v8, 0x1

    .line 170
    invoke-direct {v3, v2, v8}, Ly1/f;-><init>(Landroid/widget/ImageView;Z)V

    .line 171
    .line 172
    .line 173
    goto :goto_a

    .line 174
    :cond_b
    :goto_9
    sget-object v2, Ly1/h;->c:Ly1/h;

    .line 175
    .line 176
    new-instance v3, Ly1/e;

    .line 177
    .line 178
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 179
    .line 180
    .line 181
    goto :goto_a

    .line 182
    :cond_c
    new-instance v2, Ly1/c;

    .line 183
    .line 184
    invoke-direct {v2, v3}, Ly1/c;-><init>(Landroid/content/Context;)V

    .line 185
    .line 186
    .line 187
    move-object v3, v2

    .line 188
    :goto_a
    move-object/from16 v24, v3

    .line 189
    .line 190
    goto :goto_b

    .line 191
    :cond_d
    move-object/from16 v24, v2

    .line 192
    .line 193
    :goto_b
    iget-object v2, v0, Lx1/h;->p:Ly1/g;

    .line 194
    .line 195
    if-nez v2, :cond_12

    .line 196
    .line 197
    iget-object v2, v0, Lx1/h;->d:Lz1/a;

    .line 198
    .line 199
    instance-of v3, v2, Lz1/a;

    .line 200
    .line 201
    if-eqz v3, :cond_e

    .line 202
    .line 203
    goto :goto_c

    .line 204
    :cond_e
    const/4 v2, 0x0

    .line 205
    :goto_c
    if-eqz v2, :cond_f

    .line 206
    .line 207
    iget-object v2, v2, Lz1/a;->h:Landroid/widget/ImageView;

    .line 208
    .line 209
    goto :goto_d

    .line 210
    :cond_f
    const/4 v2, 0x0

    .line 211
    :goto_d
    instance-of v3, v2, Landroid/widget/ImageView;

    .line 212
    .line 213
    sget-object v8, Ly1/g;->h:Ly1/g;

    .line 214
    .line 215
    if-eqz v3, :cond_11

    .line 216
    .line 217
    sget-object v3, LB1/f;->a:Landroid/graphics/Bitmap$Config;

    .line 218
    .line 219
    invoke-virtual {v2}, Landroid/widget/ImageView;->getScaleType()Landroid/widget/ImageView$ScaleType;

    .line 220
    .line 221
    .line 222
    move-result-object v2

    .line 223
    if-nez v2, :cond_10

    .line 224
    .line 225
    const/4 v2, -0x1

    .line 226
    :goto_e
    const/4 v3, 0x1

    .line 227
    goto :goto_f

    .line 228
    :cond_10
    sget-object v3, LB1/e;->a:[I

    .line 229
    .line 230
    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    .line 231
    .line 232
    .line 233
    move-result v2

    .line 234
    aget v2, v3, v2

    .line 235
    .line 236
    goto :goto_e

    .line 237
    :goto_f
    if-eq v2, v3, :cond_11

    .line 238
    .line 239
    const/4 v3, 0x2

    .line 240
    if-eq v2, v3, :cond_11

    .line 241
    .line 242
    const/4 v3, 0x3

    .line 243
    if-eq v2, v3, :cond_11

    .line 244
    .line 245
    const/4 v3, 0x4

    .line 246
    if-eq v2, v3, :cond_11

    .line 247
    .line 248
    sget-object v8, Ly1/g;->g:Ly1/g;

    .line 249
    .line 250
    :cond_11
    move-object/from16 v25, v8

    .line 251
    .line 252
    goto :goto_10

    .line 253
    :cond_12
    move-object/from16 v25, v2

    .line 254
    .line 255
    :goto_10
    iget-object v2, v0, Lx1/h;->j:Lr/b;

    .line 256
    .line 257
    if-eqz v2, :cond_13

    .line 258
    .line 259
    new-instance v3, Lx1/n;

    .line 260
    .line 261
    iget-object v2, v2, Lr/b;->a:Ljava/util/LinkedHashMap;

    .line 262
    .line 263
    invoke-static {v2}, Ly2/d;->N(Ljava/util/Map;)Ljava/util/Map;

    .line 264
    .line 265
    .line 266
    move-result-object v2

    .line 267
    invoke-direct {v3, v2}, Lx1/n;-><init>(Ljava/util/Map;)V

    .line 268
    .line 269
    .line 270
    move-object v2, v3

    .line 271
    goto :goto_11

    .line 272
    :cond_13
    const/4 v2, 0x0

    .line 273
    :goto_11
    if-nez v2, :cond_14

    .line 274
    .line 275
    sget-object v2, Lx1/n;->h:Lx1/n;

    .line 276
    .line 277
    :cond_14
    move-object/from16 v26, v2

    .line 278
    .line 279
    iget-object v3, v0, Lx1/h;->k:Ljava/lang/Integer;

    .line 280
    .line 281
    iget-object v8, v0, Lx1/h;->l:Ljava/lang/Integer;

    .line 282
    .line 283
    iget-object v2, v0, Lx1/h;->m:Ljava/lang/Integer;

    .line 284
    .line 285
    new-instance v30, Lx1/d;

    .line 286
    .line 287
    invoke-direct/range {v30 .. v30}, Ljava/lang/Object;-><init>()V

    .line 288
    .line 289
    .line 290
    move-object/from16 v18, v2

    .line 291
    .line 292
    iget-object v2, v0, Lx1/h;->b:Lx1/c;

    .line 293
    .line 294
    move-object/from16 v31, v2

    .line 295
    .line 296
    new-instance v32, Lx1/i;

    .line 297
    .line 298
    move-object/from16 v29, v18

    .line 299
    .line 300
    move-object/from16 v2, v32

    .line 301
    .line 302
    move-object/from16 v18, v3

    .line 303
    .line 304
    iget-object v3, v0, Lx1/h;->e:LN1/r;

    .line 305
    .line 306
    move-object/from16 v28, v8

    .line 307
    .line 308
    move-object v8, v3

    .line 309
    iget-boolean v3, v0, Lx1/h;->h:Z

    .line 310
    .line 311
    move-object/from16 v21, v12

    .line 312
    .line 313
    move v12, v3

    .line 314
    iget-boolean v3, v0, Lx1/h;->i:Z

    .line 315
    .line 316
    move-object/from16 v22, v15

    .line 317
    .line 318
    move v15, v3

    .line 319
    iget-object v3, v0, Lx1/h;->a:Landroid/content/Context;

    .line 320
    .line 321
    move-object/from16 v27, v18

    .line 322
    .line 323
    move-object/from16 v18, v19

    .line 324
    .line 325
    move-object/from16 v34, v14

    .line 326
    .line 327
    move-object/from16 v33, v17

    .line 328
    .line 329
    move/from16 v14, v16

    .line 330
    .line 331
    move-object/from16 v16, v18

    .line 332
    .line 333
    move-object/from16 v17, v22

    .line 334
    .line 335
    move-object/from16 v18, v21

    .line 336
    .line 337
    move-object/from16 v19, v20

    .line 338
    .line 339
    move-object/from16 v20, v33

    .line 340
    .line 341
    move-object/from16 v21, v34

    .line 342
    .line 343
    move-object/from16 v22, v1

    .line 344
    .line 345
    invoke-direct/range {v2 .. v31}, Lx1/i;-><init>(Landroid/content/Context;Ljava/lang/Object;Lz1/a;Landroid/graphics/Bitmap$Config;Ly1/d;LN1/r;LA1/e;Lq2/l;Lx1/q;ZZZZLx1/b;Lx1/b;Lx1/b;Li2/o;Li2/o;Li2/o;Li2/o;LB0/e;Ly1/i;Ly1/g;Lx1/n;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Lx1/d;Lx1/c;)V

    .line 346
    .line 347
    .line 348
    return-object v32
.end method
