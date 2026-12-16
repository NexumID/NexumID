.class public final Lq0/f;
.super Lq0/n;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Comparable;


# instance fields
.field public final A:I

.field public final B:Z

.field public final C:Z

.field public final D:Z

.field public final k:I

.field public final l:Z

.field public final m:Ljava/lang/String;

.field public final n:Lq0/j;

.field public final o:Z

.field public final p:I

.field public final q:I

.field public final r:I

.field public final s:Z

.field public final t:Z

.field public final u:I

.field public final v:I

.field public final w:Z

.field public final x:I

.field public final y:I

.field public final z:I


# direct methods
.method public constructor <init>(ILV/U;ILq0/j;IZLq0/e;I)V
    .locals 6

    .line 1
    const/4 p8, 0x2

    .line 2
    const/4 v0, -0x1

    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x1

    .line 5
    invoke-direct {p0, p1, p2, p3}, Lq0/n;-><init>(ILV/U;I)V

    .line 6
    .line 7
    .line 8
    iput-object p4, p0, Lq0/f;->n:Lq0/j;

    .line 9
    .line 10
    iget-boolean p1, p4, Lq0/j;->v:Z

    .line 11
    .line 12
    if-eqz p1, :cond_0

    .line 13
    .line 14
    const/16 p1, 0x18

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    const/16 p1, 0x10

    .line 18
    .line 19
    :goto_0
    iput-boolean v1, p0, Lq0/f;->s:Z

    .line 20
    .line 21
    iget-object p2, p0, Lq0/n;->j:LV/o;

    .line 22
    .line 23
    iget-object p2, p2, LV/o;->d:Ljava/lang/String;

    .line 24
    .line 25
    invoke-static {p2}, Lq0/p;->g(Ljava/lang/String;)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object p2

    .line 29
    iput-object p2, p0, Lq0/f;->m:Ljava/lang/String;

    .line 30
    .line 31
    invoke-static {p5, v1}, LE/h;->h(IZ)Z

    .line 32
    .line 33
    .line 34
    move-result p2

    .line 35
    iput-boolean p2, p0, Lq0/f;->o:Z

    .line 36
    .line 37
    const/4 p2, 0x0

    .line 38
    :goto_1
    iget-object p3, p4, LV/Y;->i:LG1/Y;

    .line 39
    .line 40
    invoke-virtual {p3}, LG1/Y;->size()I

    .line 41
    .line 42
    .line 43
    move-result v3

    .line 44
    const v4, 0x7fffffff

    .line 45
    .line 46
    .line 47
    if-ge p2, v3, :cond_2

    .line 48
    .line 49
    iget-object v3, p0, Lq0/n;->j:LV/o;

    .line 50
    .line 51
    invoke-virtual {p3, p2}, LG1/Y;->get(I)Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    move-result-object p3

    .line 55
    check-cast p3, Ljava/lang/String;

    .line 56
    .line 57
    invoke-static {v3, p3, v1}, Lq0/p;->d(LV/o;Ljava/lang/String;Z)I

    .line 58
    .line 59
    .line 60
    move-result p3

    .line 61
    if-lez p3, :cond_1

    .line 62
    .line 63
    goto :goto_2

    .line 64
    :cond_1
    add-int/2addr p2, v2

    .line 65
    goto :goto_1

    .line 66
    :cond_2
    const p2, 0x7fffffff

    .line 67
    .line 68
    .line 69
    const/4 p3, 0x0

    .line 70
    :goto_2
    iput p2, p0, Lq0/f;->q:I

    .line 71
    .line 72
    iput p3, p0, Lq0/f;->p:I

    .line 73
    .line 74
    iget-object p2, p0, Lq0/n;->j:LV/o;

    .line 75
    .line 76
    iget p2, p2, LV/o;->f:I

    .line 77
    .line 78
    invoke-static {p2, v1}, Lq0/p;->b(II)I

    .line 79
    .line 80
    .line 81
    move-result p2

    .line 82
    iput p2, p0, Lq0/f;->r:I

    .line 83
    .line 84
    iget-object p2, p0, Lq0/n;->j:LV/o;

    .line 85
    .line 86
    iget p3, p2, LV/o;->f:I

    .line 87
    .line 88
    if-eqz p3, :cond_4

    .line 89
    .line 90
    and-int/2addr p3, v2

    .line 91
    if-eqz p3, :cond_3

    .line 92
    .line 93
    goto :goto_3

    .line 94
    :cond_3
    const/4 p3, 0x0

    .line 95
    goto :goto_4

    .line 96
    :cond_4
    :goto_3
    const/4 p3, 0x1

    .line 97
    :goto_4
    iput-boolean p3, p0, Lq0/f;->t:Z

    .line 98
    .line 99
    iget p3, p2, LV/o;->e:I

    .line 100
    .line 101
    and-int/2addr p3, v2

    .line 102
    if-eqz p3, :cond_5

    .line 103
    .line 104
    const/4 p3, 0x1

    .line 105
    goto :goto_5

    .line 106
    :cond_5
    const/4 p3, 0x0

    .line 107
    :goto_5
    iput-boolean p3, p0, Lq0/f;->w:Z

    .line 108
    .line 109
    iget-object p2, p2, LV/o;->n:Ljava/lang/String;

    .line 110
    .line 111
    if-nez p2, :cond_6

    .line 112
    .line 113
    :goto_6
    const/4 p2, 0x0

    .line 114
    goto :goto_9

    .line 115
    :cond_6
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    .line 116
    .line 117
    .line 118
    move-result p3

    .line 119
    sparse-switch p3, :sswitch_data_0

    .line 120
    .line 121
    .line 122
    :goto_7
    const/4 p2, -0x1

    .line 123
    goto :goto_8

    .line 124
    :sswitch_0
    const-string p3, "audio/iamf"

    .line 125
    .line 126
    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 127
    .line 128
    .line 129
    move-result p2

    .line 130
    if-nez p2, :cond_7

    .line 131
    .line 132
    goto :goto_7

    .line 133
    :cond_7
    const/4 p2, 0x2

    .line 134
    goto :goto_8

    .line 135
    :sswitch_1
    const-string p3, "audio/ac4"

    .line 136
    .line 137
    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 138
    .line 139
    .line 140
    move-result p2

    .line 141
    if-nez p2, :cond_8

    .line 142
    .line 143
    goto :goto_7

    .line 144
    :cond_8
    const/4 p2, 0x1

    .line 145
    goto :goto_8

    .line 146
    :sswitch_2
    const-string p3, "audio/eac3-joc"

    .line 147
    .line 148
    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 149
    .line 150
    .line 151
    move-result p2

    .line 152
    if-nez p2, :cond_9

    .line 153
    .line 154
    goto :goto_7

    .line 155
    :cond_9
    const/4 p2, 0x0

    .line 156
    :goto_8
    packed-switch p2, :pswitch_data_0

    .line 157
    .line 158
    .line 159
    goto :goto_6

    .line 160
    :pswitch_0
    const/4 p2, 0x1

    .line 161
    :goto_9
    iput-boolean p2, p0, Lq0/f;->D:Z

    .line 162
    .line 163
    iget-object p2, p0, Lq0/n;->j:LV/o;

    .line 164
    .line 165
    iget p3, p2, LV/o;->C:I

    .line 166
    .line 167
    iput p3, p0, Lq0/f;->x:I

    .line 168
    .line 169
    iget v3, p2, LV/o;->D:I

    .line 170
    .line 171
    iput v3, p0, Lq0/f;->y:I

    .line 172
    .line 173
    iget v3, p2, LV/o;->j:I

    .line 174
    .line 175
    iput v3, p0, Lq0/f;->z:I

    .line 176
    .line 177
    if-eq v3, v0, :cond_a

    .line 178
    .line 179
    iget v5, p4, LV/Y;->k:I

    .line 180
    .line 181
    if-gt v3, v5, :cond_c

    .line 182
    .line 183
    :cond_a
    if-eq p3, v0, :cond_b

    .line 184
    .line 185
    iget v3, p4, LV/Y;->j:I

    .line 186
    .line 187
    if-gt p3, v3, :cond_c

    .line 188
    .line 189
    :cond_b
    invoke-virtual {p7, p2}, Lq0/e;->apply(Ljava/lang/Object;)Z

    .line 190
    .line 191
    .line 192
    move-result p2

    .line 193
    if-eqz p2, :cond_c

    .line 194
    .line 195
    const/4 p2, 0x1

    .line 196
    goto :goto_a

    .line 197
    :cond_c
    const/4 p2, 0x0

    .line 198
    :goto_a
    iput-boolean p2, p0, Lq0/f;->l:Z

    .line 199
    .line 200
    invoke-static {}, LY/x;->A()[Ljava/lang/String;

    .line 201
    .line 202
    .line 203
    move-result-object p2

    .line 204
    const/4 p3, 0x0

    .line 205
    :goto_b
    array-length p7, p2

    .line 206
    if-ge p3, p7, :cond_e

    .line 207
    .line 208
    iget-object p7, p0, Lq0/n;->j:LV/o;

    .line 209
    .line 210
    aget-object v3, p2, p3

    .line 211
    .line 212
    invoke-static {p7, v3, v1}, Lq0/p;->d(LV/o;Ljava/lang/String;Z)I

    .line 213
    .line 214
    .line 215
    move-result p7

    .line 216
    if-lez p7, :cond_d

    .line 217
    .line 218
    goto :goto_c

    .line 219
    :cond_d
    add-int/2addr p3, v2

    .line 220
    goto :goto_b

    .line 221
    :cond_e
    const p3, 0x7fffffff

    .line 222
    .line 223
    .line 224
    const/4 p7, 0x0

    .line 225
    :goto_c
    iput p3, p0, Lq0/f;->u:I

    .line 226
    .line 227
    iput p7, p0, Lq0/f;->v:I

    .line 228
    .line 229
    const/4 p2, 0x0

    .line 230
    :goto_d
    iget-object p3, p4, LV/Y;->l:LG1/Y;

    .line 231
    .line 232
    invoke-virtual {p3}, LG1/Y;->size()I

    .line 233
    .line 234
    .line 235
    move-result p7

    .line 236
    if-ge p2, p7, :cond_10

    .line 237
    .line 238
    iget-object p7, p0, Lq0/n;->j:LV/o;

    .line 239
    .line 240
    iget-object p7, p7, LV/o;->n:Ljava/lang/String;

    .line 241
    .line 242
    if-eqz p7, :cond_f

    .line 243
    .line 244
    invoke-virtual {p3, p2}, LG1/Y;->get(I)Ljava/lang/Object;

    .line 245
    .line 246
    .line 247
    move-result-object p3

    .line 248
    invoke-virtual {p7, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 249
    .line 250
    .line 251
    move-result p3

    .line 252
    if-eqz p3, :cond_f

    .line 253
    .line 254
    move v4, p2

    .line 255
    goto :goto_e

    .line 256
    :cond_f
    add-int/2addr p2, v2

    .line 257
    goto :goto_d

    .line 258
    :cond_10
    :goto_e
    iput v4, p0, Lq0/f;->A:I

    .line 259
    .line 260
    invoke-static {p5}, LE/h;->f(I)I

    .line 261
    .line 262
    .line 263
    move-result p2

    .line 264
    const/16 p3, 0x80

    .line 265
    .line 266
    if-ne p2, p3, :cond_11

    .line 267
    .line 268
    const/4 p2, 0x1

    .line 269
    goto :goto_f

    .line 270
    :cond_11
    const/4 p2, 0x0

    .line 271
    :goto_f
    iput-boolean p2, p0, Lq0/f;->B:Z

    .line 272
    .line 273
    invoke-static {p5}, LE/h;->g(I)I

    .line 274
    .line 275
    .line 276
    move-result p2

    .line 277
    const/16 p3, 0x40

    .line 278
    .line 279
    if-ne p2, p3, :cond_12

    .line 280
    .line 281
    const/4 p2, 0x1

    .line 282
    goto :goto_10

    .line 283
    :cond_12
    const/4 p2, 0x0

    .line 284
    :goto_10
    iput-boolean p2, p0, Lq0/f;->C:Z

    .line 285
    .line 286
    iget-object p2, p0, Lq0/f;->n:Lq0/j;

    .line 287
    .line 288
    iget-boolean p3, p2, Lq0/j;->x:Z

    .line 289
    .line 290
    invoke-static {p5, p3}, LE/h;->h(IZ)Z

    .line 291
    .line 292
    .line 293
    move-result p3

    .line 294
    if-nez p3, :cond_13

    .line 295
    .line 296
    goto :goto_12

    .line 297
    :cond_13
    iget-boolean p3, p0, Lq0/f;->l:Z

    .line 298
    .line 299
    if-nez p3, :cond_14

    .line 300
    .line 301
    iget-boolean p4, p2, Lq0/j;->u:Z

    .line 302
    .line 303
    if-nez p4, :cond_14

    .line 304
    .line 305
    goto :goto_12

    .line 306
    :cond_14
    iget-object p4, p2, LV/Y;->m:LV/W;

    .line 307
    .line 308
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 309
    .line 310
    .line 311
    invoke-static {p5, v1}, LE/h;->h(IZ)Z

    .line 312
    .line 313
    .line 314
    move-result p4

    .line 315
    if-eqz p4, :cond_16

    .line 316
    .line 317
    if-eqz p3, :cond_16

    .line 318
    .line 319
    iget-object p3, p0, Lq0/n;->j:LV/o;

    .line 320
    .line 321
    iget p3, p3, LV/o;->j:I

    .line 322
    .line 323
    if-eq p3, v0, :cond_16

    .line 324
    .line 325
    iget-boolean p2, p2, Lq0/j;->y:Z

    .line 326
    .line 327
    if-nez p2, :cond_15

    .line 328
    .line 329
    if-nez p6, :cond_16

    .line 330
    .line 331
    :cond_15
    and-int/2addr p1, p5

    .line 332
    if-eqz p1, :cond_16

    .line 333
    .line 334
    goto :goto_11

    .line 335
    :cond_16
    const/4 p8, 0x1

    .line 336
    :goto_11
    move v1, p8

    .line 337
    :goto_12
    iput v1, p0, Lq0/f;->k:I

    .line 338
    .line 339
    return-void

    .line 340
    nop

    :sswitch_data_0
    .sparse-switch
        -0x7e929daa -> :sswitch_2
        0xb269699 -> :sswitch_1
        0x59afdf4a -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public final a()I
    .locals 1

    .line 1
    iget v0, p0, Lq0/f;->k:I

    .line 2
    .line 3
    return v0
.end method

.method public final b(Lq0/n;)Z
    .locals 5

    .line 1
    check-cast p1, Lq0/f;

    .line 2
    .line 3
    iget-object v0, p0, Lq0/f;->n:Lq0/j;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Lq0/n;->j:LV/o;

    .line 9
    .line 10
    iget v1, v0, LV/o;->C:I

    .line 11
    .line 12
    const/4 v2, -0x1

    .line 13
    if-eq v1, v2, :cond_1

    .line 14
    .line 15
    iget-object v3, p1, Lq0/n;->j:LV/o;

    .line 16
    .line 17
    iget v4, v3, LV/o;->C:I

    .line 18
    .line 19
    if-ne v1, v4, :cond_1

    .line 20
    .line 21
    iget-boolean v1, p0, Lq0/f;->s:Z

    .line 22
    .line 23
    if-nez v1, :cond_0

    .line 24
    .line 25
    iget-object v1, v0, LV/o;->n:Ljava/lang/String;

    .line 26
    .line 27
    if-eqz v1, :cond_1

    .line 28
    .line 29
    iget-object v4, v3, LV/o;->n:Ljava/lang/String;

    .line 30
    .line 31
    invoke-static {v1, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    .line 32
    .line 33
    .line 34
    move-result v1

    .line 35
    if-eqz v1, :cond_1

    .line 36
    .line 37
    :cond_0
    iget v0, v0, LV/o;->D:I

    .line 38
    .line 39
    if-eq v0, v2, :cond_1

    .line 40
    .line 41
    iget v1, v3, LV/o;->D:I

    .line 42
    .line 43
    if-ne v0, v1, :cond_1

    .line 44
    .line 45
    iget-boolean v0, p1, Lq0/f;->B:Z

    .line 46
    .line 47
    iget-boolean v1, p0, Lq0/f;->B:Z

    .line 48
    .line 49
    if-ne v1, v0, :cond_1

    .line 50
    .line 51
    iget-boolean v0, p0, Lq0/f;->C:Z

    .line 52
    .line 53
    iget-boolean p1, p1, Lq0/f;->C:Z

    .line 54
    .line 55
    if-ne v0, p1, :cond_1

    .line 56
    .line 57
    const/4 p1, 0x1

    .line 58
    goto :goto_0

    .line 59
    :cond_1
    const/4 p1, 0x0

    .line 60
    :goto_0
    return p1
.end method

.method public final c(Lq0/f;)I
    .locals 6

    .line 1
    iget-boolean v0, p0, Lq0/f;->o:Z

    .line 2
    .line 3
    iget-boolean v1, p0, Lq0/f;->l:Z

    .line 4
    .line 5
    if-eqz v1, :cond_0

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    sget-object v2, Lq0/p;->j:LG1/X;

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    sget-object v2, Lq0/p;->j:LG1/X;

    .line 13
    .line 14
    invoke-virtual {v2}, LG1/X;->a()LG1/X;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    :goto_0
    sget-object v3, LG1/y;->a:LG1/w;

    .line 19
    .line 20
    iget-boolean v4, p1, Lq0/f;->o:Z

    .line 21
    .line 22
    invoke-virtual {v3, v0, v4}, LG1/w;->c(ZZ)LG1/y;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    iget v3, p0, Lq0/f;->q:I

    .line 27
    .line 28
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 29
    .line 30
    .line 31
    move-result-object v3

    .line 32
    iget v4, p1, Lq0/f;->q:I

    .line 33
    .line 34
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 35
    .line 36
    .line 37
    move-result-object v4

    .line 38
    sget-object v5, LG1/W;->g:LG1/W;

    .line 39
    .line 40
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 41
    .line 42
    .line 43
    sget-object v5, LG1/f0;->g:LG1/f0;

    .line 44
    .line 45
    invoke-virtual {v0, v3, v4, v5}, LG1/y;->b(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/Comparator;)LG1/y;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    iget v3, p0, Lq0/f;->p:I

    .line 50
    .line 51
    iget v4, p1, Lq0/f;->p:I

    .line 52
    .line 53
    invoke-virtual {v0, v3, v4}, LG1/y;->a(II)LG1/y;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    iget v3, p0, Lq0/f;->r:I

    .line 58
    .line 59
    iget v4, p1, Lq0/f;->r:I

    .line 60
    .line 61
    invoke-virtual {v0, v3, v4}, LG1/y;->a(II)LG1/y;

    .line 62
    .line 63
    .line 64
    move-result-object v0

    .line 65
    iget-boolean v3, p0, Lq0/f;->w:Z

    .line 66
    .line 67
    iget-boolean v4, p1, Lq0/f;->w:Z

    .line 68
    .line 69
    invoke-virtual {v0, v3, v4}, LG1/y;->c(ZZ)LG1/y;

    .line 70
    .line 71
    .line 72
    move-result-object v0

    .line 73
    iget-boolean v3, p0, Lq0/f;->t:Z

    .line 74
    .line 75
    iget-boolean v4, p1, Lq0/f;->t:Z

    .line 76
    .line 77
    invoke-virtual {v0, v3, v4}, LG1/y;->c(ZZ)LG1/y;

    .line 78
    .line 79
    .line 80
    move-result-object v0

    .line 81
    iget v3, p0, Lq0/f;->u:I

    .line 82
    .line 83
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 84
    .line 85
    .line 86
    move-result-object v3

    .line 87
    iget v4, p1, Lq0/f;->u:I

    .line 88
    .line 89
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 90
    .line 91
    .line 92
    move-result-object v4

    .line 93
    invoke-virtual {v0, v3, v4, v5}, LG1/y;->b(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/Comparator;)LG1/y;

    .line 94
    .line 95
    .line 96
    move-result-object v0

    .line 97
    iget v3, p0, Lq0/f;->v:I

    .line 98
    .line 99
    iget v4, p1, Lq0/f;->v:I

    .line 100
    .line 101
    invoke-virtual {v0, v3, v4}, LG1/y;->a(II)LG1/y;

    .line 102
    .line 103
    .line 104
    move-result-object v0

    .line 105
    iget-boolean v3, p1, Lq0/f;->l:Z

    .line 106
    .line 107
    invoke-virtual {v0, v1, v3}, LG1/y;->c(ZZ)LG1/y;

    .line 108
    .line 109
    .line 110
    move-result-object v0

    .line 111
    iget v1, p0, Lq0/f;->A:I

    .line 112
    .line 113
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 114
    .line 115
    .line 116
    move-result-object v1

    .line 117
    iget v3, p1, Lq0/f;->A:I

    .line 118
    .line 119
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 120
    .line 121
    .line 122
    move-result-object v3

    .line 123
    invoke-virtual {v0, v1, v3, v5}, LG1/y;->b(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/Comparator;)LG1/y;

    .line 124
    .line 125
    .line 126
    move-result-object v0

    .line 127
    iget-object v1, p0, Lq0/f;->n:Lq0/j;

    .line 128
    .line 129
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 130
    .line 131
    .line 132
    iget-boolean v1, p0, Lq0/f;->B:Z

    .line 133
    .line 134
    iget-boolean v3, p1, Lq0/f;->B:Z

    .line 135
    .line 136
    invoke-virtual {v0, v1, v3}, LG1/y;->c(ZZ)LG1/y;

    .line 137
    .line 138
    .line 139
    move-result-object v0

    .line 140
    iget-boolean v1, p0, Lq0/f;->C:Z

    .line 141
    .line 142
    iget-boolean v3, p1, Lq0/f;->C:Z

    .line 143
    .line 144
    invoke-virtual {v0, v1, v3}, LG1/y;->c(ZZ)LG1/y;

    .line 145
    .line 146
    .line 147
    move-result-object v0

    .line 148
    iget-boolean v1, p0, Lq0/f;->D:Z

    .line 149
    .line 150
    iget-boolean v3, p1, Lq0/f;->D:Z

    .line 151
    .line 152
    invoke-virtual {v0, v1, v3}, LG1/y;->c(ZZ)LG1/y;

    .line 153
    .line 154
    .line 155
    move-result-object v0

    .line 156
    iget v1, p0, Lq0/f;->x:I

    .line 157
    .line 158
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 159
    .line 160
    .line 161
    move-result-object v1

    .line 162
    iget v3, p1, Lq0/f;->x:I

    .line 163
    .line 164
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 165
    .line 166
    .line 167
    move-result-object v3

    .line 168
    invoke-virtual {v0, v1, v3, v2}, LG1/y;->b(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/Comparator;)LG1/y;

    .line 169
    .line 170
    .line 171
    move-result-object v0

    .line 172
    iget v1, p0, Lq0/f;->y:I

    .line 173
    .line 174
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 175
    .line 176
    .line 177
    move-result-object v1

    .line 178
    iget v3, p1, Lq0/f;->y:I

    .line 179
    .line 180
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 181
    .line 182
    .line 183
    move-result-object v3

    .line 184
    invoke-virtual {v0, v1, v3, v2}, LG1/y;->b(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/Comparator;)LG1/y;

    .line 185
    .line 186
    .line 187
    move-result-object v0

    .line 188
    iget-object v1, p0, Lq0/f;->m:Ljava/lang/String;

    .line 189
    .line 190
    iget-object v3, p1, Lq0/f;->m:Ljava/lang/String;

    .line 191
    .line 192
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 193
    .line 194
    .line 195
    move-result v1

    .line 196
    if-eqz v1, :cond_1

    .line 197
    .line 198
    iget v1, p0, Lq0/f;->z:I

    .line 199
    .line 200
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 201
    .line 202
    .line 203
    move-result-object v1

    .line 204
    iget p1, p1, Lq0/f;->z:I

    .line 205
    .line 206
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 207
    .line 208
    .line 209
    move-result-object p1

    .line 210
    invoke-virtual {v0, v1, p1, v2}, LG1/y;->b(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/Comparator;)LG1/y;

    .line 211
    .line 212
    .line 213
    move-result-object v0

    .line 214
    :cond_1
    invoke-virtual {v0}, LG1/y;->e()I

    .line 215
    .line 216
    .line 217
    move-result p1

    .line 218
    return p1
.end method

.method public final bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 1
    check-cast p1, Lq0/f;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lq0/f;->c(Lq0/f;)I

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    return p1
.end method
