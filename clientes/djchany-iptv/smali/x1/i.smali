.class public final Lx1/i;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final A:Ljava/lang/Integer;

.field public final B:Lx1/d;

.field public final C:Lx1/c;

.field public final a:Landroid/content/Context;

.field public final b:Ljava/lang/Object;

.field public final c:Lz1/a;

.field public final d:Landroid/graphics/Bitmap$Config;

.field public final e:Ly1/d;

.field public final f:LN1/r;

.field public final g:LA1/e;

.field public final h:Lq2/l;

.field public final i:Lx1/q;

.field public final j:Z

.field public final k:Z

.field public final l:Z

.field public final m:Z

.field public final n:Lx1/b;

.field public final o:Lx1/b;

.field public final p:Lx1/b;

.field public final q:Li2/o;

.field public final r:Li2/o;

.field public final s:Li2/o;

.field public final t:Li2/o;

.field public final u:LB0/e;

.field public final v:Ly1/i;

.field public final w:Ly1/g;

.field public final x:Lx1/n;

.field public final y:Ljava/lang/Integer;

.field public final z:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/Object;Lz1/a;Landroid/graphics/Bitmap$Config;Ly1/d;LN1/r;LA1/e;Lq2/l;Lx1/q;ZZZZLx1/b;Lx1/b;Lx1/b;Li2/o;Li2/o;Li2/o;Li2/o;LB0/e;Ly1/i;Ly1/g;Lx1/n;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Lx1/d;Lx1/c;)V
    .locals 2

    move-object v0, p0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    .line 2
    iput-object v1, v0, Lx1/i;->a:Landroid/content/Context;

    move-object v1, p2

    .line 3
    iput-object v1, v0, Lx1/i;->b:Ljava/lang/Object;

    move-object v1, p3

    .line 4
    iput-object v1, v0, Lx1/i;->c:Lz1/a;

    move-object v1, p4

    .line 5
    iput-object v1, v0, Lx1/i;->d:Landroid/graphics/Bitmap$Config;

    move-object v1, p5

    .line 6
    iput-object v1, v0, Lx1/i;->e:Ly1/d;

    move-object v1, p6

    .line 7
    iput-object v1, v0, Lx1/i;->f:LN1/r;

    move-object v1, p7

    .line 8
    iput-object v1, v0, Lx1/i;->g:LA1/e;

    move-object v1, p8

    .line 9
    iput-object v1, v0, Lx1/i;->h:Lq2/l;

    move-object v1, p9

    .line 10
    iput-object v1, v0, Lx1/i;->i:Lx1/q;

    move v1, p10

    .line 11
    iput-boolean v1, v0, Lx1/i;->j:Z

    move v1, p11

    .line 12
    iput-boolean v1, v0, Lx1/i;->k:Z

    move v1, p12

    .line 13
    iput-boolean v1, v0, Lx1/i;->l:Z

    move v1, p13

    .line 14
    iput-boolean v1, v0, Lx1/i;->m:Z

    move-object/from16 v1, p14

    .line 15
    iput-object v1, v0, Lx1/i;->n:Lx1/b;

    move-object/from16 v1, p15

    .line 16
    iput-object v1, v0, Lx1/i;->o:Lx1/b;

    move-object/from16 v1, p16

    .line 17
    iput-object v1, v0, Lx1/i;->p:Lx1/b;

    move-object/from16 v1, p17

    .line 18
    iput-object v1, v0, Lx1/i;->q:Li2/o;

    move-object/from16 v1, p18

    .line 19
    iput-object v1, v0, Lx1/i;->r:Li2/o;

    move-object/from16 v1, p19

    .line 20
    iput-object v1, v0, Lx1/i;->s:Li2/o;

    move-object/from16 v1, p20

    .line 21
    iput-object v1, v0, Lx1/i;->t:Li2/o;

    move-object/from16 v1, p21

    .line 22
    iput-object v1, v0, Lx1/i;->u:LB0/e;

    move-object/from16 v1, p22

    .line 23
    iput-object v1, v0, Lx1/i;->v:Ly1/i;

    move-object/from16 v1, p23

    .line 24
    iput-object v1, v0, Lx1/i;->w:Ly1/g;

    move-object/from16 v1, p24

    .line 25
    iput-object v1, v0, Lx1/i;->x:Lx1/n;

    move-object/from16 v1, p25

    .line 26
    iput-object v1, v0, Lx1/i;->y:Ljava/lang/Integer;

    move-object/from16 v1, p26

    .line 27
    iput-object v1, v0, Lx1/i;->z:Ljava/lang/Integer;

    move-object/from16 v1, p27

    .line 28
    iput-object v1, v0, Lx1/i;->A:Ljava/lang/Integer;

    move-object/from16 v1, p28

    .line 29
    iput-object v1, v0, Lx1/i;->B:Lx1/d;

    move-object/from16 v1, p29

    .line 30
    iput-object v1, v0, Lx1/i;->C:Lx1/c;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    .line 1
    const/4 v0, 0x1

    .line 2
    if-ne p0, p1, :cond_0

    .line 3
    .line 4
    return v0

    .line 5
    :cond_0
    instance-of v1, p1, Lx1/i;

    .line 6
    .line 7
    if-eqz v1, :cond_2

    .line 8
    .line 9
    check-cast p1, Lx1/i;

    .line 10
    .line 11
    iget-object v1, p1, Lx1/i;->a:Landroid/content/Context;

    .line 12
    .line 13
    iget-object v2, p0, Lx1/i;->a:Landroid/content/Context;

    .line 14
    .line 15
    invoke-static {v2, v1}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    if-eqz v1, :cond_2

    .line 20
    .line 21
    iget-object v1, p0, Lx1/i;->b:Ljava/lang/Object;

    .line 22
    .line 23
    iget-object v2, p1, Lx1/i;->b:Ljava/lang/Object;

    .line 24
    .line 25
    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    move-result v1

    .line 29
    if-eqz v1, :cond_2

    .line 30
    .line 31
    iget-object v1, p0, Lx1/i;->c:Lz1/a;

    .line 32
    .line 33
    iget-object v2, p1, Lx1/i;->c:Lz1/a;

    .line 34
    .line 35
    invoke-static {v1, v2}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 36
    .line 37
    .line 38
    move-result v1

    .line 39
    if-eqz v1, :cond_2

    .line 40
    .line 41
    const/4 v1, 0x0

    .line 42
    invoke-static {v1, v1}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 43
    .line 44
    .line 45
    move-result v2

    .line 46
    if-eqz v2, :cond_2

    .line 47
    .line 48
    invoke-static {v1, v1}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 49
    .line 50
    .line 51
    move-result v2

    .line 52
    if-eqz v2, :cond_2

    .line 53
    .line 54
    invoke-static {v1, v1}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 55
    .line 56
    .line 57
    move-result v2

    .line 58
    if-eqz v2, :cond_2

    .line 59
    .line 60
    iget-object v2, p0, Lx1/i;->d:Landroid/graphics/Bitmap$Config;

    .line 61
    .line 62
    iget-object v3, p1, Lx1/i;->d:Landroid/graphics/Bitmap$Config;

    .line 63
    .line 64
    if-ne v2, v3, :cond_2

    .line 65
    .line 66
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 67
    .line 68
    const/16 v3, 0x1a

    .line 69
    .line 70
    if-lt v2, v3, :cond_1

    .line 71
    .line 72
    invoke-static {v1, v1}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 73
    .line 74
    .line 75
    move-result v2

    .line 76
    if-eqz v2, :cond_2

    .line 77
    .line 78
    :cond_1
    iget-object v2, p0, Lx1/i;->e:Ly1/d;

    .line 79
    .line 80
    iget-object v3, p1, Lx1/i;->e:Ly1/d;

    .line 81
    .line 82
    if-ne v2, v3, :cond_2

    .line 83
    .line 84
    invoke-static {v1, v1}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 85
    .line 86
    .line 87
    move-result v2

    .line 88
    if-eqz v2, :cond_2

    .line 89
    .line 90
    invoke-static {v1, v1}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 91
    .line 92
    .line 93
    move-result v2

    .line 94
    if-eqz v2, :cond_2

    .line 95
    .line 96
    iget-object v2, p0, Lx1/i;->f:LN1/r;

    .line 97
    .line 98
    iget-object v3, p1, Lx1/i;->f:LN1/r;

    .line 99
    .line 100
    invoke-static {v2, v3}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 101
    .line 102
    .line 103
    move-result v2

    .line 104
    if-eqz v2, :cond_2

    .line 105
    .line 106
    iget-object v2, p0, Lx1/i;->g:LA1/e;

    .line 107
    .line 108
    iget-object v3, p1, Lx1/i;->g:LA1/e;

    .line 109
    .line 110
    invoke-static {v2, v3}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 111
    .line 112
    .line 113
    move-result v2

    .line 114
    if-eqz v2, :cond_2

    .line 115
    .line 116
    iget-object v2, p0, Lx1/i;->h:Lq2/l;

    .line 117
    .line 118
    iget-object v3, p1, Lx1/i;->h:Lq2/l;

    .line 119
    .line 120
    invoke-static {v2, v3}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 121
    .line 122
    .line 123
    move-result v2

    .line 124
    if-eqz v2, :cond_2

    .line 125
    .line 126
    iget-object v2, p0, Lx1/i;->i:Lx1/q;

    .line 127
    .line 128
    iget-object v3, p1, Lx1/i;->i:Lx1/q;

    .line 129
    .line 130
    invoke-virtual {v2, v3}, Lx1/q;->equals(Ljava/lang/Object;)Z

    .line 131
    .line 132
    .line 133
    move-result v2

    .line 134
    if-eqz v2, :cond_2

    .line 135
    .line 136
    iget-boolean v2, p0, Lx1/i;->j:Z

    .line 137
    .line 138
    iget-boolean v3, p1, Lx1/i;->j:Z

    .line 139
    .line 140
    if-ne v2, v3, :cond_2

    .line 141
    .line 142
    iget-boolean v2, p0, Lx1/i;->k:Z

    .line 143
    .line 144
    iget-boolean v3, p1, Lx1/i;->k:Z

    .line 145
    .line 146
    if-ne v2, v3, :cond_2

    .line 147
    .line 148
    iget-boolean v2, p0, Lx1/i;->l:Z

    .line 149
    .line 150
    iget-boolean v3, p1, Lx1/i;->l:Z

    .line 151
    .line 152
    if-ne v2, v3, :cond_2

    .line 153
    .line 154
    iget-boolean v2, p0, Lx1/i;->m:Z

    .line 155
    .line 156
    iget-boolean v3, p1, Lx1/i;->m:Z

    .line 157
    .line 158
    if-ne v2, v3, :cond_2

    .line 159
    .line 160
    iget-object v2, p0, Lx1/i;->n:Lx1/b;

    .line 161
    .line 162
    iget-object v3, p1, Lx1/i;->n:Lx1/b;

    .line 163
    .line 164
    if-ne v2, v3, :cond_2

    .line 165
    .line 166
    iget-object v2, p0, Lx1/i;->o:Lx1/b;

    .line 167
    .line 168
    iget-object v3, p1, Lx1/i;->o:Lx1/b;

    .line 169
    .line 170
    if-ne v2, v3, :cond_2

    .line 171
    .line 172
    iget-object v2, p0, Lx1/i;->p:Lx1/b;

    .line 173
    .line 174
    iget-object v3, p1, Lx1/i;->p:Lx1/b;

    .line 175
    .line 176
    if-ne v2, v3, :cond_2

    .line 177
    .line 178
    iget-object v2, p0, Lx1/i;->q:Li2/o;

    .line 179
    .line 180
    iget-object v3, p1, Lx1/i;->q:Li2/o;

    .line 181
    .line 182
    invoke-static {v2, v3}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 183
    .line 184
    .line 185
    move-result v2

    .line 186
    if-eqz v2, :cond_2

    .line 187
    .line 188
    iget-object v2, p0, Lx1/i;->r:Li2/o;

    .line 189
    .line 190
    iget-object v3, p1, Lx1/i;->r:Li2/o;

    .line 191
    .line 192
    invoke-static {v2, v3}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 193
    .line 194
    .line 195
    move-result v2

    .line 196
    if-eqz v2, :cond_2

    .line 197
    .line 198
    iget-object v2, p0, Lx1/i;->s:Li2/o;

    .line 199
    .line 200
    iget-object v3, p1, Lx1/i;->s:Li2/o;

    .line 201
    .line 202
    invoke-static {v2, v3}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 203
    .line 204
    .line 205
    move-result v2

    .line 206
    if-eqz v2, :cond_2

    .line 207
    .line 208
    iget-object v2, p0, Lx1/i;->t:Li2/o;

    .line 209
    .line 210
    iget-object v3, p1, Lx1/i;->t:Li2/o;

    .line 211
    .line 212
    invoke-static {v2, v3}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 213
    .line 214
    .line 215
    move-result v2

    .line 216
    if-eqz v2, :cond_2

    .line 217
    .line 218
    invoke-static {v1, v1}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 219
    .line 220
    .line 221
    move-result v2

    .line 222
    if-eqz v2, :cond_2

    .line 223
    .line 224
    iget-object v2, p0, Lx1/i;->y:Ljava/lang/Integer;

    .line 225
    .line 226
    iget-object v3, p1, Lx1/i;->y:Ljava/lang/Integer;

    .line 227
    .line 228
    invoke-static {v2, v3}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 229
    .line 230
    .line 231
    move-result v2

    .line 232
    if-eqz v2, :cond_2

    .line 233
    .line 234
    invoke-static {v1, v1}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 235
    .line 236
    .line 237
    move-result v2

    .line 238
    if-eqz v2, :cond_2

    .line 239
    .line 240
    iget-object v2, p0, Lx1/i;->z:Ljava/lang/Integer;

    .line 241
    .line 242
    iget-object v3, p1, Lx1/i;->z:Ljava/lang/Integer;

    .line 243
    .line 244
    invoke-static {v2, v3}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 245
    .line 246
    .line 247
    move-result v2

    .line 248
    if-eqz v2, :cond_2

    .line 249
    .line 250
    invoke-static {v1, v1}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 251
    .line 252
    .line 253
    move-result v2

    .line 254
    if-eqz v2, :cond_2

    .line 255
    .line 256
    iget-object v2, p0, Lx1/i;->A:Ljava/lang/Integer;

    .line 257
    .line 258
    iget-object v3, p1, Lx1/i;->A:Ljava/lang/Integer;

    .line 259
    .line 260
    invoke-static {v2, v3}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 261
    .line 262
    .line 263
    move-result v2

    .line 264
    if-eqz v2, :cond_2

    .line 265
    .line 266
    invoke-static {v1, v1}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 267
    .line 268
    .line 269
    move-result v1

    .line 270
    if-eqz v1, :cond_2

    .line 271
    .line 272
    iget-object v1, p0, Lx1/i;->u:LB0/e;

    .line 273
    .line 274
    iget-object v2, p1, Lx1/i;->u:LB0/e;

    .line 275
    .line 276
    invoke-static {v1, v2}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 277
    .line 278
    .line 279
    move-result v1

    .line 280
    if-eqz v1, :cond_2

    .line 281
    .line 282
    iget-object v1, p0, Lx1/i;->v:Ly1/i;

    .line 283
    .line 284
    iget-object v2, p1, Lx1/i;->v:Ly1/i;

    .line 285
    .line 286
    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 287
    .line 288
    .line 289
    move-result v1

    .line 290
    if-eqz v1, :cond_2

    .line 291
    .line 292
    iget-object v1, p0, Lx1/i;->w:Ly1/g;

    .line 293
    .line 294
    iget-object v2, p1, Lx1/i;->w:Ly1/g;

    .line 295
    .line 296
    if-ne v1, v2, :cond_2

    .line 297
    .line 298
    iget-object v1, p0, Lx1/i;->x:Lx1/n;

    .line 299
    .line 300
    iget-object v2, p1, Lx1/i;->x:Lx1/n;

    .line 301
    .line 302
    invoke-virtual {v1, v2}, Lx1/n;->equals(Ljava/lang/Object;)Z

    .line 303
    .line 304
    .line 305
    move-result v1

    .line 306
    if-eqz v1, :cond_2

    .line 307
    .line 308
    iget-object v1, p0, Lx1/i;->B:Lx1/d;

    .line 309
    .line 310
    iget-object v2, p1, Lx1/i;->B:Lx1/d;

    .line 311
    .line 312
    invoke-virtual {v1, v2}, Lx1/d;->equals(Ljava/lang/Object;)Z

    .line 313
    .line 314
    .line 315
    move-result v1

    .line 316
    if-eqz v1, :cond_2

    .line 317
    .line 318
    iget-object v1, p0, Lx1/i;->C:Lx1/c;

    .line 319
    .line 320
    iget-object p1, p1, Lx1/i;->C:Lx1/c;

    .line 321
    .line 322
    invoke-static {v1, p1}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 323
    .line 324
    .line 325
    move-result p1

    .line 326
    if-eqz p1, :cond_2

    .line 327
    .line 328
    goto :goto_0

    .line 329
    :cond_2
    const/4 v0, 0x0

    .line 330
    :goto_0
    return v0
.end method

.method public final hashCode()I
    .locals 5

    .line 1
    iget-object v0, p0, Lx1/i;->a:Landroid/content/Context;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    mul-int/lit8 v0, v0, 0x1f

    .line 8
    .line 9
    iget-object v1, p0, Lx1/i;->b:Ljava/lang/Object;

    .line 10
    .line 11
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    add-int/2addr v1, v0

    .line 16
    mul-int/lit8 v1, v1, 0x1f

    .line 17
    .line 18
    const/4 v0, 0x0

    .line 19
    iget-object v2, p0, Lx1/i;->c:Lz1/a;

    .line 20
    .line 21
    if-eqz v2, :cond_0

    .line 22
    .line 23
    iget-object v2, v2, Lz1/a;->h:Landroid/widget/ImageView;

    .line 24
    .line 25
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    .line 26
    .line 27
    .line 28
    move-result v2

    .line 29
    goto :goto_0

    .line 30
    :cond_0
    const/4 v2, 0x0

    .line 31
    :goto_0
    add-int/2addr v1, v2

    .line 32
    const v2, 0xe1781

    .line 33
    .line 34
    .line 35
    mul-int v1, v1, v2

    .line 36
    .line 37
    iget-object v2, p0, Lx1/i;->d:Landroid/graphics/Bitmap$Config;

    .line 38
    .line 39
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    .line 40
    .line 41
    .line 42
    move-result v2

    .line 43
    add-int/2addr v2, v1

    .line 44
    mul-int/lit16 v2, v2, 0x3c1

    .line 45
    .line 46
    iget-object v1, p0, Lx1/i;->e:Ly1/d;

    .line 47
    .line 48
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    .line 49
    .line 50
    .line 51
    move-result v1

    .line 52
    add-int/2addr v1, v2

    .line 53
    mul-int/lit16 v1, v1, 0x745f

    .line 54
    .line 55
    iget-object v2, p0, Lx1/i;->f:LN1/r;

    .line 56
    .line 57
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 58
    .line 59
    .line 60
    const/4 v2, 0x1

    .line 61
    add-int/2addr v2, v1

    .line 62
    mul-int/lit8 v2, v2, 0x1f

    .line 63
    .line 64
    iget-object v1, p0, Lx1/i;->g:LA1/e;

    .line 65
    .line 66
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    .line 67
    .line 68
    .line 69
    move-result v1

    .line 70
    add-int/2addr v1, v2

    .line 71
    mul-int/lit8 v1, v1, 0x1f

    .line 72
    .line 73
    iget-object v2, p0, Lx1/i;->h:Lq2/l;

    .line 74
    .line 75
    iget-object v2, v2, Lq2/l;->g:[Ljava/lang/String;

    .line 76
    .line 77
    invoke-static {v2}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    .line 78
    .line 79
    .line 80
    move-result v2

    .line 81
    add-int/2addr v1, v2

    .line 82
    mul-int/lit8 v1, v1, 0x1f

    .line 83
    .line 84
    iget-object v2, p0, Lx1/i;->i:Lx1/q;

    .line 85
    .line 86
    iget-object v2, v2, Lx1/q;->a:Ljava/util/Map;

    .line 87
    .line 88
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    .line 89
    .line 90
    .line 91
    move-result v2

    .line 92
    add-int/2addr v2, v1

    .line 93
    mul-int/lit8 v2, v2, 0x1f

    .line 94
    .line 95
    iget-boolean v1, p0, Lx1/i;->j:Z

    .line 96
    .line 97
    const/16 v3, 0x4d5

    .line 98
    .line 99
    const/16 v4, 0x4cf

    .line 100
    .line 101
    if-eqz v1, :cond_1

    .line 102
    .line 103
    const/16 v1, 0x4cf

    .line 104
    .line 105
    goto :goto_1

    .line 106
    :cond_1
    const/16 v1, 0x4d5

    .line 107
    .line 108
    :goto_1
    add-int/2addr v2, v1

    .line 109
    mul-int/lit8 v2, v2, 0x1f

    .line 110
    .line 111
    iget-boolean v1, p0, Lx1/i;->k:Z

    .line 112
    .line 113
    if-eqz v1, :cond_2

    .line 114
    .line 115
    const/16 v1, 0x4cf

    .line 116
    .line 117
    goto :goto_2

    .line 118
    :cond_2
    const/16 v1, 0x4d5

    .line 119
    .line 120
    :goto_2
    add-int/2addr v2, v1

    .line 121
    mul-int/lit8 v2, v2, 0x1f

    .line 122
    .line 123
    iget-boolean v1, p0, Lx1/i;->l:Z

    .line 124
    .line 125
    if-eqz v1, :cond_3

    .line 126
    .line 127
    const/16 v1, 0x4cf

    .line 128
    .line 129
    goto :goto_3

    .line 130
    :cond_3
    const/16 v1, 0x4d5

    .line 131
    .line 132
    :goto_3
    add-int/2addr v2, v1

    .line 133
    mul-int/lit8 v2, v2, 0x1f

    .line 134
    .line 135
    iget-boolean v1, p0, Lx1/i;->m:Z

    .line 136
    .line 137
    if-eqz v1, :cond_4

    .line 138
    .line 139
    const/16 v3, 0x4cf

    .line 140
    .line 141
    :cond_4
    add-int/2addr v2, v3

    .line 142
    mul-int/lit8 v2, v2, 0x1f

    .line 143
    .line 144
    iget-object v1, p0, Lx1/i;->n:Lx1/b;

    .line 145
    .line 146
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    .line 147
    .line 148
    .line 149
    move-result v1

    .line 150
    add-int/2addr v1, v2

    .line 151
    mul-int/lit8 v1, v1, 0x1f

    .line 152
    .line 153
    iget-object v2, p0, Lx1/i;->o:Lx1/b;

    .line 154
    .line 155
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    .line 156
    .line 157
    .line 158
    move-result v2

    .line 159
    add-int/2addr v2, v1

    .line 160
    mul-int/lit8 v2, v2, 0x1f

    .line 161
    .line 162
    iget-object v1, p0, Lx1/i;->p:Lx1/b;

    .line 163
    .line 164
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    .line 165
    .line 166
    .line 167
    move-result v1

    .line 168
    add-int/2addr v1, v2

    .line 169
    mul-int/lit8 v1, v1, 0x1f

    .line 170
    .line 171
    iget-object v2, p0, Lx1/i;->q:Li2/o;

    .line 172
    .line 173
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    .line 174
    .line 175
    .line 176
    move-result v2

    .line 177
    add-int/2addr v2, v1

    .line 178
    mul-int/lit8 v2, v2, 0x1f

    .line 179
    .line 180
    iget-object v1, p0, Lx1/i;->r:Li2/o;

    .line 181
    .line 182
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    .line 183
    .line 184
    .line 185
    move-result v1

    .line 186
    add-int/2addr v1, v2

    .line 187
    mul-int/lit8 v1, v1, 0x1f

    .line 188
    .line 189
    iget-object v2, p0, Lx1/i;->s:Li2/o;

    .line 190
    .line 191
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    .line 192
    .line 193
    .line 194
    move-result v2

    .line 195
    add-int/2addr v2, v1

    .line 196
    mul-int/lit8 v2, v2, 0x1f

    .line 197
    .line 198
    iget-object v1, p0, Lx1/i;->t:Li2/o;

    .line 199
    .line 200
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    .line 201
    .line 202
    .line 203
    move-result v1

    .line 204
    add-int/2addr v1, v2

    .line 205
    mul-int/lit8 v1, v1, 0x1f

    .line 206
    .line 207
    iget-object v2, p0, Lx1/i;->u:LB0/e;

    .line 208
    .line 209
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    .line 210
    .line 211
    .line 212
    move-result v2

    .line 213
    add-int/2addr v2, v1

    .line 214
    mul-int/lit8 v2, v2, 0x1f

    .line 215
    .line 216
    iget-object v1, p0, Lx1/i;->v:Ly1/i;

    .line 217
    .line 218
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    .line 219
    .line 220
    .line 221
    move-result v1

    .line 222
    add-int/2addr v1, v2

    .line 223
    mul-int/lit8 v1, v1, 0x1f

    .line 224
    .line 225
    iget-object v2, p0, Lx1/i;->w:Ly1/g;

    .line 226
    .line 227
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    .line 228
    .line 229
    .line 230
    move-result v2

    .line 231
    add-int/2addr v2, v1

    .line 232
    mul-int/lit8 v2, v2, 0x1f

    .line 233
    .line 234
    iget-object v1, p0, Lx1/i;->x:Lx1/n;

    .line 235
    .line 236
    iget-object v1, v1, Lx1/n;->g:Ljava/util/Map;

    .line 237
    .line 238
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    .line 239
    .line 240
    .line 241
    move-result v1

    .line 242
    add-int/2addr v1, v2

    .line 243
    mul-int/lit16 v1, v1, 0x3c1

    .line 244
    .line 245
    iget-object v2, p0, Lx1/i;->y:Ljava/lang/Integer;

    .line 246
    .line 247
    if-eqz v2, :cond_5

    .line 248
    .line 249
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    .line 250
    .line 251
    .line 252
    move-result v2

    .line 253
    goto :goto_4

    .line 254
    :cond_5
    const/4 v2, 0x0

    .line 255
    :goto_4
    add-int/2addr v1, v2

    .line 256
    mul-int/lit16 v1, v1, 0x3c1

    .line 257
    .line 258
    iget-object v2, p0, Lx1/i;->z:Ljava/lang/Integer;

    .line 259
    .line 260
    if-eqz v2, :cond_6

    .line 261
    .line 262
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    .line 263
    .line 264
    .line 265
    move-result v2

    .line 266
    goto :goto_5

    .line 267
    :cond_6
    const/4 v2, 0x0

    .line 268
    :goto_5
    add-int/2addr v1, v2

    .line 269
    mul-int/lit16 v1, v1, 0x3c1

    .line 270
    .line 271
    iget-object v2, p0, Lx1/i;->A:Ljava/lang/Integer;

    .line 272
    .line 273
    if-eqz v2, :cond_7

    .line 274
    .line 275
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    .line 276
    .line 277
    .line 278
    move-result v0

    .line 279
    :cond_7
    add-int/2addr v1, v0

    .line 280
    mul-int/lit16 v1, v1, 0x745f

    .line 281
    .line 282
    iget-object v0, p0, Lx1/i;->C:Lx1/c;

    .line 283
    .line 284
    invoke-virtual {v0}, Lx1/c;->hashCode()I

    .line 285
    .line 286
    .line 287
    move-result v0

    .line 288
    add-int/2addr v0, v1

    .line 289
    return v0
.end method
