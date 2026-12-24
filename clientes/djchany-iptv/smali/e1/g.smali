.class public final Le1/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LV/L;
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/PopupWindow$OnDismissListener;


# instance fields
.field public final synthetic g:Le1/r;


# direct methods
.method public constructor <init>(Le1/r;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Le1/g;->g:Le1/r;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final synthetic A(LX/c;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final synthetic B(LV/C;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final synthetic E(Z)V
    .locals 0

    .line 1
    return-void
.end method

.method public final synthetic F(LV/d0;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final synthetic a(I)V
    .locals 0

    .line 1
    return-void
.end method

.method public final synthetic b(LV/E;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final synthetic c(I)V
    .locals 0

    .line 1
    return-void
.end method

.method public final synthetic d(LV/z;I)V
    .locals 0

    .line 1
    return-void
.end method

.method public final synthetic e(I)V
    .locals 0

    .line 1
    return-void
.end method

.method public final synthetic f(LV/I;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final synthetic h(Z)V
    .locals 0

    .line 1
    return-void
.end method

.method public final synthetic i(II)V
    .locals 0

    .line 1
    return-void
.end method

.method public final synthetic j(I)V
    .locals 0

    .line 1
    return-void
.end method

.method public final k(LV/K;)V
    .locals 10

    .line 1
    const/16 v0, 0xb

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/16 v2, 0x9

    .line 5
    .line 6
    const/16 v3, 0x8

    .line 7
    .line 8
    const/4 v4, 0x7

    .line 9
    const/4 v5, 0x4

    .line 10
    const/4 v6, 0x5

    .line 11
    const/16 v7, 0xd

    .line 12
    .line 13
    filled-new-array {v5, v6, v7}, [I

    .line 14
    .line 15
    .line 16
    move-result-object v8

    .line 17
    invoke-virtual {p1, v8}, LV/K;->a([I)Z

    .line 18
    .line 19
    .line 20
    move-result v8

    .line 21
    iget-object v9, p0, Le1/g;->g:Le1/r;

    .line 22
    .line 23
    if-eqz v8, :cond_0

    .line 24
    .line 25
    invoke-virtual {v9}, Le1/r;->m()V

    .line 26
    .line 27
    .line 28
    :cond_0
    filled-new-array {v5, v6, v4, v7}, [I

    .line 29
    .line 30
    .line 31
    move-result-object v5

    .line 32
    invoke-virtual {p1, v5}, LV/K;->a([I)Z

    .line 33
    .line 34
    .line 35
    move-result v5

    .line 36
    if-eqz v5, :cond_1

    .line 37
    .line 38
    invoke-virtual {v9}, Le1/r;->o()V

    .line 39
    .line 40
    .line 41
    :cond_1
    filled-new-array {v3, v7}, [I

    .line 42
    .line 43
    .line 44
    move-result-object v3

    .line 45
    invoke-virtual {p1, v3}, LV/K;->a([I)Z

    .line 46
    .line 47
    .line 48
    move-result v3

    .line 49
    if-eqz v3, :cond_2

    .line 50
    .line 51
    invoke-virtual {v9}, Le1/r;->p()V

    .line 52
    .line 53
    .line 54
    :cond_2
    filled-new-array {v2, v7}, [I

    .line 55
    .line 56
    .line 57
    move-result-object v2

    .line 58
    invoke-virtual {p1, v2}, LV/K;->a([I)Z

    .line 59
    .line 60
    .line 61
    move-result v2

    .line 62
    if-eqz v2, :cond_3

    .line 63
    .line 64
    invoke-virtual {v9}, Le1/r;->r()V

    .line 65
    .line 66
    .line 67
    :cond_3
    new-array v2, v4, [I

    .line 68
    .line 69
    fill-array-data v2, :array_0

    .line 70
    .line 71
    .line 72
    invoke-virtual {p1, v2}, LV/K;->a([I)Z

    .line 73
    .line 74
    .line 75
    move-result v2

    .line 76
    if-eqz v2, :cond_4

    .line 77
    .line 78
    invoke-virtual {v9}, Le1/r;->l()V

    .line 79
    .line 80
    .line 81
    :cond_4
    filled-new-array {v0, v1, v7}, [I

    .line 82
    .line 83
    .line 84
    move-result-object v0

    .line 85
    invoke-virtual {p1, v0}, LV/K;->a([I)Z

    .line 86
    .line 87
    .line 88
    move-result v0

    .line 89
    if-eqz v0, :cond_5

    .line 90
    .line 91
    invoke-virtual {v9}, Le1/r;->s()V

    .line 92
    .line 93
    .line 94
    :cond_5
    const/16 v0, 0xc

    .line 95
    .line 96
    filled-new-array {v0, v7}, [I

    .line 97
    .line 98
    .line 99
    move-result-object v0

    .line 100
    invoke-virtual {p1, v0}, LV/K;->a([I)Z

    .line 101
    .line 102
    .line 103
    move-result v0

    .line 104
    if-eqz v0, :cond_6

    .line 105
    .line 106
    invoke-virtual {v9}, Le1/r;->n()V

    .line 107
    .line 108
    .line 109
    :cond_6
    const/4 v0, 0x2

    .line 110
    filled-new-array {v0, v7}, [I

    .line 111
    .line 112
    .line 113
    move-result-object v0

    .line 114
    invoke-virtual {p1, v0}, LV/K;->a([I)Z

    .line 115
    .line 116
    .line 117
    move-result p1

    .line 118
    if-eqz p1, :cond_7

    .line 119
    .line 120
    invoke-virtual {v9}, Le1/r;->t()V

    .line 121
    .line 122
    .line 123
    :cond_7
    return-void

    .line 124
    nop

    .line 125
    :array_0
    .array-data 4
        0x8
        0x9
        0xb
        0x0
        0x10
        0x11
        0xd
    .end array-data
.end method

.method public final synthetic l(LV/Y;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final synthetic m(ILV/M;LV/M;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final synthetic n(Z)V
    .locals 0

    .line 1
    return-void
.end method

.method public final synthetic o()V
    .locals 0

    .line 1
    return-void
.end method

.method public final onClick(Landroid/view/View;)V
    .locals 7

    .line 1
    iget-object v0, p0, Le1/g;->g:Le1/r;

    .line 2
    .line 3
    iget-object v1, v0, Le1/r;->p0:LV/N;

    .line 4
    .line 5
    if-nez v1, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    iget-object v2, v0, Le1/r;->g:Le1/w;

    .line 9
    .line 10
    invoke-virtual {v2}, Le1/w;->g()V

    .line 11
    .line 12
    .line 13
    iget-object v3, v0, Le1/r;->t:Landroid/widget/ImageView;

    .line 14
    .line 15
    const/16 v4, 0x9

    .line 16
    .line 17
    if-ne v3, p1, :cond_1

    .line 18
    .line 19
    check-cast v1, LB0/e;

    .line 20
    .line 21
    invoke-virtual {v1, v4}, LB0/e;->e(I)Z

    .line 22
    .line 23
    .line 24
    move-result p1

    .line 25
    if-eqz p1, :cond_11

    .line 26
    .line 27
    invoke-virtual {v1}, LB0/e;->m()V

    .line 28
    .line 29
    .line 30
    goto/16 :goto_3

    .line 31
    .line 32
    :cond_1
    iget-object v3, v0, Le1/r;->s:Landroid/widget/ImageView;

    .line 33
    .line 34
    if-ne v3, p1, :cond_2

    .line 35
    .line 36
    check-cast v1, LB0/e;

    .line 37
    .line 38
    const/4 p1, 0x7

    .line 39
    invoke-virtual {v1, p1}, LB0/e;->e(I)Z

    .line 40
    .line 41
    .line 42
    move-result p1

    .line 43
    if-eqz p1, :cond_11

    .line 44
    .line 45
    invoke-virtual {v1}, LB0/e;->o()V

    .line 46
    .line 47
    .line 48
    goto/16 :goto_3

    .line 49
    .line 50
    :cond_2
    const/16 v3, 0xc

    .line 51
    .line 52
    iget-object v5, v0, Le1/r;->v:Landroid/view/View;

    .line 53
    .line 54
    if-ne v5, p1, :cond_3

    .line 55
    .line 56
    move-object p1, v1

    .line 57
    check-cast p1, Ld0/D;

    .line 58
    .line 59
    invoke-virtual {p1}, Ld0/D;->G()I

    .line 60
    .line 61
    .line 62
    move-result p1

    .line 63
    const/4 v0, 0x4

    .line 64
    if-eq p1, v0, :cond_11

    .line 65
    .line 66
    check-cast v1, LB0/e;

    .line 67
    .line 68
    invoke-virtual {v1, v3}, LB0/e;->e(I)Z

    .line 69
    .line 70
    .line 71
    move-result p1

    .line 72
    if-eqz p1, :cond_11

    .line 73
    .line 74
    move-object p1, v1

    .line 75
    check-cast p1, Ld0/D;

    .line 76
    .line 77
    invoke-virtual {p1}, Ld0/D;->d0()V

    .line 78
    .line 79
    .line 80
    iget-wide v4, p1, Ld0/D;->v:J

    .line 81
    .line 82
    invoke-virtual {v1, v3, v4, v5}, LB0/e;->n(IJ)V

    .line 83
    .line 84
    .line 85
    goto/16 :goto_3

    .line 86
    .line 87
    :cond_3
    iget-object v5, v0, Le1/r;->w:Landroid/view/View;

    .line 88
    .line 89
    if-ne v5, p1, :cond_4

    .line 90
    .line 91
    check-cast v1, LB0/e;

    .line 92
    .line 93
    const/16 p1, 0xb

    .line 94
    .line 95
    invoke-virtual {v1, p1}, LB0/e;->e(I)Z

    .line 96
    .line 97
    .line 98
    move-result v0

    .line 99
    if-eqz v0, :cond_11

    .line 100
    .line 101
    move-object v0, v1

    .line 102
    check-cast v0, Ld0/D;

    .line 103
    .line 104
    invoke-virtual {v0}, Ld0/D;->d0()V

    .line 105
    .line 106
    .line 107
    iget-wide v2, v0, Ld0/D;->u:J

    .line 108
    .line 109
    neg-long v2, v2

    .line 110
    invoke-virtual {v1, p1, v2, v3}, LB0/e;->n(IJ)V

    .line 111
    .line 112
    .line 113
    goto/16 :goto_3

    .line 114
    .line 115
    :cond_4
    const/4 v5, 0x1

    .line 116
    iget-object v6, v0, Le1/r;->u:Landroid/widget/ImageView;

    .line 117
    .line 118
    if-ne v6, p1, :cond_6

    .line 119
    .line 120
    iget-boolean p1, v0, Le1/r;->u0:Z

    .line 121
    .line 122
    invoke-static {v1, p1}, LY/x;->T(LV/N;Z)Z

    .line 123
    .line 124
    .line 125
    move-result p1

    .line 126
    if-eqz p1, :cond_5

    .line 127
    .line 128
    invoke-static {v1}, LY/x;->D(LV/N;)Z

    .line 129
    .line 130
    .line 131
    goto/16 :goto_3

    .line 132
    .line 133
    :cond_5
    check-cast v1, LB0/e;

    .line 134
    .line 135
    invoke-virtual {v1, v5}, LB0/e;->e(I)Z

    .line 136
    .line 137
    .line 138
    move-result p1

    .line 139
    if-eqz p1, :cond_11

    .line 140
    .line 141
    invoke-virtual {v1}, LB0/e;->i()V

    .line 142
    .line 143
    .line 144
    goto/16 :goto_3

    .line 145
    .line 146
    :cond_6
    iget-object v6, v0, Le1/r;->z:Landroid/widget/ImageView;

    .line 147
    .line 148
    if-ne v6, p1, :cond_c

    .line 149
    .line 150
    const/16 p1, 0xf

    .line 151
    .line 152
    move-object v2, v1

    .line 153
    check-cast v2, LB0/e;

    .line 154
    .line 155
    invoke-virtual {v2, p1}, LB0/e;->e(I)Z

    .line 156
    .line 157
    .line 158
    move-result p1

    .line 159
    if-eqz p1, :cond_11

    .line 160
    .line 161
    check-cast v1, Ld0/D;

    .line 162
    .line 163
    invoke-virtual {v1}, Ld0/D;->d0()V

    .line 164
    .line 165
    .line 166
    iget p1, v1, Ld0/D;->F:I

    .line 167
    .line 168
    iget v0, v0, Le1/r;->z0:I

    .line 169
    .line 170
    const/4 v2, 0x1

    .line 171
    :goto_0
    const/4 v3, 0x2

    .line 172
    if-gt v2, v3, :cond_b

    .line 173
    .line 174
    add-int v4, p1, v2

    .line 175
    .line 176
    rem-int/lit8 v4, v4, 0x3

    .line 177
    .line 178
    if-eqz v4, :cond_a

    .line 179
    .line 180
    if-eq v4, v5, :cond_8

    .line 181
    .line 182
    if-eq v4, v3, :cond_7

    .line 183
    .line 184
    goto :goto_1

    .line 185
    :cond_7
    and-int/lit8 v3, v0, 0x2

    .line 186
    .line 187
    if-eqz v3, :cond_9

    .line 188
    .line 189
    goto :goto_2

    .line 190
    :cond_8
    and-int/lit8 v3, v0, 0x1

    .line 191
    .line 192
    if-eqz v3, :cond_9

    .line 193
    .line 194
    goto :goto_2

    .line 195
    :cond_9
    :goto_1
    add-int/lit8 v2, v2, 0x1

    .line 196
    .line 197
    goto :goto_0

    .line 198
    :cond_a
    :goto_2
    move p1, v4

    .line 199
    :cond_b
    invoke-virtual {v1, p1}, Ld0/D;->V(I)V

    .line 200
    .line 201
    .line 202
    goto/16 :goto_3

    .line 203
    .line 204
    :cond_c
    iget-object v6, v0, Le1/r;->A:Landroid/widget/ImageView;

    .line 205
    .line 206
    if-ne v6, p1, :cond_d

    .line 207
    .line 208
    const/16 p1, 0xe

    .line 209
    .line 210
    move-object v0, v1

    .line 211
    check-cast v0, LB0/e;

    .line 212
    .line 213
    invoke-virtual {v0, p1}, LB0/e;->e(I)Z

    .line 214
    .line 215
    .line 216
    move-result p1

    .line 217
    if-eqz p1, :cond_11

    .line 218
    .line 219
    check-cast v1, Ld0/D;

    .line 220
    .line 221
    invoke-virtual {v1}, Ld0/D;->d0()V

    .line 222
    .line 223
    .line 224
    iget-boolean p1, v1, Ld0/D;->G:Z

    .line 225
    .line 226
    xor-int/2addr p1, v5

    .line 227
    invoke-virtual {v1}, Ld0/D;->d0()V

    .line 228
    .line 229
    .line 230
    iget-boolean v0, v1, Ld0/D;->G:Z

    .line 231
    .line 232
    if-eq v0, p1, :cond_11

    .line 233
    .line 234
    iput-boolean p1, v1, Ld0/D;->G:Z

    .line 235
    .line 236
    iget-object v0, v1, Ld0/D;->k:Ld0/I;

    .line 237
    .line 238
    iget-object v0, v0, Ld0/I;->o:LY/u;

    .line 239
    .line 240
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 241
    .line 242
    .line 243
    invoke-static {}, LY/u;->b()LY/t;

    .line 244
    .line 245
    .line 246
    move-result-object v2

    .line 247
    iget-object v0, v0, LY/u;->a:Landroid/os/Handler;

    .line 248
    .line 249
    const/4 v5, 0x0

    .line 250
    invoke-virtual {v0, v3, p1, v5}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    .line 251
    .line 252
    .line 253
    move-result-object v0

    .line 254
    iput-object v0, v2, LY/t;->a:Landroid/os/Message;

    .line 255
    .line 256
    invoke-virtual {v2}, LY/t;->b()V

    .line 257
    .line 258
    .line 259
    new-instance v0, Ld0/x;

    .line 260
    .line 261
    const/4 v2, 0x0

    .line 262
    invoke-direct {v0, v2, p1}, Ld0/x;-><init>(IZ)V

    .line 263
    .line 264
    .line 265
    iget-object p1, v1, Ld0/D;->l:LY/k;

    .line 266
    .line 267
    invoke-virtual {p1, v4, v0}, LY/k;->c(ILY/h;)V

    .line 268
    .line 269
    .line 270
    invoke-virtual {v1}, Ld0/D;->Z()V

    .line 271
    .line 272
    .line 273
    invoke-virtual {p1}, LY/k;->b()V

    .line 274
    .line 275
    .line 276
    goto :goto_3

    .line 277
    :cond_d
    iget-object v1, v0, Le1/r;->F:Landroid/view/View;

    .line 278
    .line 279
    if-ne v1, p1, :cond_e

    .line 280
    .line 281
    invoke-virtual {v2}, Le1/w;->f()V

    .line 282
    .line 283
    .line 284
    iget-object p1, v0, Le1/r;->l:Le1/m;

    .line 285
    .line 286
    invoke-virtual {v0, p1, v1}, Le1/r;->d(Lh1/y;Landroid/view/View;)V

    .line 287
    .line 288
    .line 289
    goto :goto_3

    .line 290
    :cond_e
    iget-object v1, v0, Le1/r;->G:Landroid/view/View;

    .line 291
    .line 292
    if-ne v1, p1, :cond_f

    .line 293
    .line 294
    invoke-virtual {v2}, Le1/w;->f()V

    .line 295
    .line 296
    .line 297
    iget-object p1, v0, Le1/r;->m:Le1/j;

    .line 298
    .line 299
    invoke-virtual {v0, p1, v1}, Le1/r;->d(Lh1/y;Landroid/view/View;)V

    .line 300
    .line 301
    .line 302
    goto :goto_3

    .line 303
    :cond_f
    iget-object v1, v0, Le1/r;->H:Landroid/view/View;

    .line 304
    .line 305
    if-ne v1, p1, :cond_10

    .line 306
    .line 307
    invoke-virtual {v2}, Le1/w;->f()V

    .line 308
    .line 309
    .line 310
    iget-object p1, v0, Le1/r;->o:Le1/f;

    .line 311
    .line 312
    invoke-virtual {v0, p1, v1}, Le1/r;->d(Lh1/y;Landroid/view/View;)V

    .line 313
    .line 314
    .line 315
    goto :goto_3

    .line 316
    :cond_10
    iget-object v1, v0, Le1/r;->C:Landroid/widget/ImageView;

    .line 317
    .line 318
    if-ne v1, p1, :cond_11

    .line 319
    .line 320
    invoke-virtual {v2}, Le1/w;->f()V

    .line 321
    .line 322
    .line 323
    iget-object p1, v0, Le1/r;->n:Le1/f;

    .line 324
    .line 325
    invoke-virtual {v0, p1, v1}, Le1/r;->d(Lh1/y;Landroid/view/View;)V

    .line 326
    .line 327
    .line 328
    :cond_11
    :goto_3
    return-void
.end method

.method public final onDismiss()V
    .locals 2

    .line 1
    iget-object v0, p0, Le1/g;->g:Le1/r;

    .line 2
    .line 3
    iget-boolean v1, v0, Le1/r;->F0:Z

    .line 4
    .line 5
    if-eqz v1, :cond_0

    .line 6
    .line 7
    iget-object v0, v0, Le1/r;->g:Le1/w;

    .line 8
    .line 9
    invoke-virtual {v0}, Le1/w;->g()V

    .line 10
    .line 11
    .line 12
    :cond_0
    return-void
.end method

.method public final synthetic q(Z)V
    .locals 0

    .line 1
    return-void
.end method

.method public final synthetic r(LV/H;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final synthetic s(Ljava/util/List;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final synthetic t(LV/H;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final synthetic u(IZ)V
    .locals 0

    .line 1
    return-void
.end method

.method public final synthetic v(LV/J;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final synthetic w(IZ)V
    .locals 0

    .line 1
    return-void
.end method

.method public final synthetic y(LV/a0;)V
    .locals 0

    .line 1
    return-void
.end method
