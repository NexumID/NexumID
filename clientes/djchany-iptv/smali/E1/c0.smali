.class public final LE1/c0;
.super LS1/h;
.source "SourceFile"

# interfaces
.implements LY1/p;


# instance fields
.field public k:I

.field public synthetic l:Ljava/lang/Object;

.field public final synthetic m:Landroid/widget/ProgressBar;

.field public final synthetic n:Lcom/djchany/iptv/ui/SeriesDetailActivity;


# direct methods
.method public constructor <init>(Landroid/widget/ProgressBar;Lcom/djchany/iptv/ui/SeriesDetailActivity;LQ1/d;)V
    .locals 0

    .line 1
    iput-object p1, p0, LE1/c0;->m:Landroid/widget/ProgressBar;

    .line 2
    .line 3
    iput-object p2, p0, LE1/c0;->n:Lcom/djchany/iptv/ui/SeriesDetailActivity;

    .line 4
    .line 5
    const/4 p1, 0x2

    .line 6
    invoke-direct {p0, p1, p3}, LS1/h;-><init>(ILQ1/d;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Li2/r;

    .line 2
    .line 3
    check-cast p2, LQ1/d;

    .line 4
    .line 5
    invoke-virtual {p0, p2, p1}, LE1/c0;->k(LQ1/d;Ljava/lang/Object;)LQ1/d;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    check-cast p1, LE1/c0;

    .line 10
    .line 11
    sget-object p2, LM1/k;->a:LM1/k;

    .line 12
    .line 13
    invoke-virtual {p1, p2}, LE1/c0;->l(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    return-object p1
.end method

.method public final k(LQ1/d;Ljava/lang/Object;)LQ1/d;
    .locals 3

    .line 1
    new-instance v0, LE1/c0;

    .line 2
    .line 3
    iget-object v1, p0, LE1/c0;->m:Landroid/widget/ProgressBar;

    .line 4
    .line 5
    iget-object v2, p0, LE1/c0;->n:Lcom/djchany/iptv/ui/SeriesDetailActivity;

    .line 6
    .line 7
    invoke-direct {v0, v1, v2, p1}, LE1/c0;-><init>(Landroid/widget/ProgressBar;Lcom/djchany/iptv/ui/SeriesDetailActivity;LQ1/d;)V

    .line 8
    .line 9
    .line 10
    iput-object p2, v0, LE1/c0;->l:Ljava/lang/Object;

    .line 11
    .line 12
    return-object v0
.end method

.method public final l(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    .line 1
    sget-object v0, LR1/a;->g:LR1/a;

    .line 2
    .line 3
    iget v1, p0, LE1/c0;->k:I

    .line 4
    .line 5
    const/4 v2, 0x1

    .line 6
    iget-object v3, p0, LE1/c0;->n:Lcom/djchany/iptv/ui/SeriesDetailActivity;

    .line 7
    .line 8
    if-eqz v1, :cond_1

    .line 9
    .line 10
    if-ne v1, v2, :cond_0

    .line 11
    .line 12
    :try_start_0
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 13
    .line 14
    .line 15
    goto :goto_0

    .line 16
    :catchall_0
    move-exception p1

    .line 17
    goto :goto_1

    .line 18
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 19
    .line 20
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 21
    .line 22
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    throw p1

    .line 26
    :cond_1
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 27
    .line 28
    .line 29
    iget-object p1, p0, LE1/c0;->l:Ljava/lang/Object;

    .line 30
    .line 31
    check-cast p1, Li2/r;

    .line 32
    .line 33
    :try_start_1
    sget-object p1, LD1/F;->a:LD1/F;

    .line 34
    .line 35
    invoke-static {}, LD1/F;->g()LB/g;

    .line 36
    .line 37
    .line 38
    move-result-object p1

    .line 39
    iget v1, v3, Lcom/djchany/iptv/ui/SeriesDetailActivity;->E:I

    .line 40
    .line 41
    iput v2, p0, LE1/c0;->k:I

    .line 42
    .line 43
    invoke-virtual {p1, v1, p0}, LB/g;->z(ILS1/c;)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object p1

    .line 47
    if-ne p1, v0, :cond_2

    .line 48
    .line 49
    return-object v0

    .line 50
    :cond_2
    :goto_0
    check-cast p1, LD1/G;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 51
    .line 52
    goto :goto_2

    .line 53
    :goto_1
    invoke-static {p1}, Ly2/l;->x(Ljava/lang/Throwable;)LM1/f;

    .line 54
    .line 55
    .line 56
    move-result-object p1

    .line 57
    :goto_2
    instance-of v0, p1, LM1/f;

    .line 58
    .line 59
    const/4 v1, 0x0

    .line 60
    if-eqz v0, :cond_3

    .line 61
    .line 62
    move-object p1, v1

    .line 63
    :cond_3
    check-cast p1, LD1/G;

    .line 64
    .line 65
    iget-object v0, p0, LE1/c0;->m:Landroid/widget/ProgressBar;

    .line 66
    .line 67
    const/16 v2, 0x8

    .line 68
    .line 69
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 70
    .line 71
    .line 72
    sget-object v0, LM1/k;->a:LM1/k;

    .line 73
    .line 74
    const v2, 0x7f0a0149

    .line 75
    .line 76
    .line 77
    if-eqz p1, :cond_11

    .line 78
    .line 79
    iget-object v4, p1, LD1/G;->j:Ljava/util/ArrayList;

    .line 80
    .line 81
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    .line 82
    .line 83
    .line 84
    move-result v4

    .line 85
    if-eqz v4, :cond_4

    .line 86
    .line 87
    goto/16 :goto_7

    .line 88
    .line 89
    :cond_4
    iput-object p1, v3, Lcom/djchany/iptv/ui/SeriesDetailActivity;->H:LD1/G;

    .line 90
    .line 91
    iget-object v4, p1, LD1/G;->a:Ljava/lang/String;

    .line 92
    .line 93
    invoke-static {v4}, Lh2/g;->J0(Ljava/lang/CharSequence;)Z

    .line 94
    .line 95
    .line 96
    move-result v5

    .line 97
    if-nez v5, :cond_5

    .line 98
    .line 99
    iput-object v4, v3, Lcom/djchany/iptv/ui/SeriesDetailActivity;->F:Ljava/lang/String;

    .line 100
    .line 101
    const v5, 0x7f0a0141

    .line 102
    .line 103
    .line 104
    invoke-virtual {v3, v5}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 105
    .line 106
    .line 107
    move-result-object v5

    .line 108
    check-cast v5, Landroid/widget/TextView;

    .line 109
    .line 110
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 111
    .line 112
    .line 113
    :cond_5
    iget-object v4, v3, Lcom/djchany/iptv/ui/SeriesDetailActivity;->G:Ljava/lang/String;

    .line 114
    .line 115
    iget-object v5, p1, LD1/G;->b:Ljava/lang/String;

    .line 116
    .line 117
    if-nez v4, :cond_6

    .line 118
    .line 119
    iput-object v5, v3, Lcom/djchany/iptv/ui/SeriesDetailActivity;->G:Ljava/lang/String;

    .line 120
    .line 121
    :cond_6
    const v4, 0x7f0a00b0

    .line 122
    .line 123
    .line 124
    invoke-virtual {v3, v4}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 125
    .line 126
    .line 127
    move-result-object v4

    .line 128
    const-string v6, "findViewById(...)"

    .line 129
    .line 130
    invoke-static {v4, v6}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 131
    .line 132
    .line 133
    check-cast v4, Landroid/widget/ImageView;

    .line 134
    .line 135
    iget-object v6, p1, LD1/G;->c:Ljava/lang/String;

    .line 136
    .line 137
    if-nez v6, :cond_7

    .line 138
    .line 139
    if-nez v5, :cond_8

    .line 140
    .line 141
    iget-object v5, v3, Lcom/djchany/iptv/ui/SeriesDetailActivity;->G:Ljava/lang/String;

    .line 142
    .line 143
    goto :goto_3

    .line 144
    :cond_7
    move-object v5, v6

    .line 145
    :cond_8
    :goto_3
    const v6, 0x7f0800c2

    .line 146
    .line 147
    .line 148
    invoke-static {v4, v5, v6}, LE1/r0;->d(Landroid/widget/ImageView;Ljava/lang/String;I)V

    .line 149
    .line 150
    .line 151
    const v4, 0x7f0a013f

    .line 152
    .line 153
    .line 154
    invoke-virtual {v3, v4}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 155
    .line 156
    .line 157
    move-result-object v4

    .line 158
    check-cast v4, Landroid/widget/TextView;

    .line 159
    .line 160
    iget-wide v5, p1, LD1/G;->i:D

    .line 161
    .line 162
    invoke-static {v5, v6}, LE1/r0;->g(D)Ljava/lang/String;

    .line 163
    .line 164
    .line 165
    move-result-object v5

    .line 166
    invoke-virtual {p1}, LD1/G;->a()Ljava/util/List;

    .line 167
    .line 168
    .line 169
    move-result-object v6

    .line 170
    invoke-interface {v6}, Ljava/util/List;->size()I

    .line 171
    .line 172
    .line 173
    move-result v6

    .line 174
    new-instance v7, Ljava/lang/StringBuilder;

    .line 175
    .line 176
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 177
    .line 178
    .line 179
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 180
    .line 181
    .line 182
    const-string v6, " temporada(s)"

    .line 183
    .line 184
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 185
    .line 186
    .line 187
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 188
    .line 189
    .line 190
    move-result-object v6

    .line 191
    iget-object v7, p1, LD1/G;->h:Ljava/lang/String;

    .line 192
    .line 193
    iget-object v8, p1, LD1/G;->g:Ljava/lang/String;

    .line 194
    .line 195
    filled-new-array {v7, v8, v5, v6}, [Ljava/lang/String;

    .line 196
    .line 197
    .line 198
    move-result-object v5

    .line 199
    invoke-static {v5}, LN1/h;->Y([Ljava/lang/Object;)Ljava/util/ArrayList;

    .line 200
    .line 201
    .line 202
    move-result-object v6

    .line 203
    const/4 v9, 0x0

    .line 204
    const/4 v10, 0x0

    .line 205
    const-string v7, "  \u00b7  "

    .line 206
    .line 207
    const/4 v8, 0x0

    .line 208
    const/16 v11, 0x3e

    .line 209
    .line 210
    invoke-static/range {v6 .. v11}, LN1/i;->D0(Ljava/util/Collection;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;LN1/a;I)Ljava/lang/String;

    .line 211
    .line 212
    .line 213
    move-result-object v5

    .line 214
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 215
    .line 216
    .line 217
    invoke-virtual {v3, v2}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 218
    .line 219
    .line 220
    move-result-object v2

    .line 221
    check-cast v2, Landroid/widget/TextView;

    .line 222
    .line 223
    const-string v4, ""

    .line 224
    .line 225
    iget-object v5, p1, LD1/G;->d:Ljava/lang/String;

    .line 226
    .line 227
    if-eqz v5, :cond_9

    .line 228
    .line 229
    goto :goto_4

    .line 230
    :cond_9
    move-object v5, v4

    .line 231
    :goto_4
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 232
    .line 233
    .line 234
    const v2, 0x7f0a0138

    .line 235
    .line 236
    .line 237
    invoke-virtual {v3, v2}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 238
    .line 239
    .line 240
    move-result-object v2

    .line 241
    check-cast v2, Landroid/widget/TextView;

    .line 242
    .line 243
    iget-object v5, p1, LD1/G;->e:Ljava/lang/String;

    .line 244
    .line 245
    if-eqz v5, :cond_a

    .line 246
    .line 247
    const-string v6, "Reparto: "

    .line 248
    .line 249
    invoke-virtual {v6, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 250
    .line 251
    .line 252
    move-result-object v5

    .line 253
    if-eqz v5, :cond_a

    .line 254
    .line 255
    move-object v4, v5

    .line 256
    :cond_a
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 257
    .line 258
    .line 259
    iget-object v2, v3, Lcom/djchany/iptv/ui/SeriesDetailActivity;->N:LE1/n0;

    .line 260
    .line 261
    if-eqz v2, :cond_10

    .line 262
    .line 263
    invoke-virtual {p1}, LD1/G;->a()Ljava/util/List;

    .line 264
    .line 265
    .line 266
    move-result-object v4

    .line 267
    invoke-virtual {v2, v4}, LE1/n0;->f(Ljava/util/List;)V

    .line 268
    .line 269
    .line 270
    invoke-virtual {v3}, Lcom/djchany/iptv/ui/SeriesDetailActivity;->o()LD1/t;

    .line 271
    .line 272
    .line 273
    move-result-object v2

    .line 274
    if-eqz v2, :cond_b

    .line 275
    .line 276
    iget p1, v2, LD1/t;->l:I

    .line 277
    .line 278
    goto :goto_5

    .line 279
    :cond_b
    invoke-virtual {p1}, LD1/G;->a()Ljava/util/List;

    .line 280
    .line 281
    .line 282
    move-result-object p1

    .line 283
    invoke-static {p1}, LN1/i;->z0(Ljava/util/List;)Ljava/lang/Object;

    .line 284
    .line 285
    .line 286
    move-result-object p1

    .line 287
    check-cast p1, Ljava/lang/Number;

    .line 288
    .line 289
    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    .line 290
    .line 291
    .line 292
    move-result p1

    .line 293
    :goto_5
    invoke-virtual {v3, p1}, Lcom/djchany/iptv/ui/SeriesDetailActivity;->q(I)V

    .line 294
    .line 295
    .line 296
    invoke-virtual {v3}, Lcom/djchany/iptv/ui/SeriesDetailActivity;->r()V

    .line 297
    .line 298
    .line 299
    iget-object p1, v3, Lcom/djchany/iptv/ui/SeriesDetailActivity;->J:Landroid/widget/Button;

    .line 300
    .line 301
    const-string v2, "btnContinue"

    .line 302
    .line 303
    if-eqz p1, :cond_f

    .line 304
    .line 305
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    .line 306
    .line 307
    .line 308
    move-result p1

    .line 309
    if-nez p1, :cond_d

    .line 310
    .line 311
    iget-object p1, v3, Lcom/djchany/iptv/ui/SeriesDetailActivity;->J:Landroid/widget/Button;

    .line 312
    .line 313
    if-eqz p1, :cond_c

    .line 314
    .line 315
    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    .line 316
    .line 317
    .line 318
    goto :goto_6

    .line 319
    :cond_c
    invoke-static {v2}, LZ1/g;->h(Ljava/lang/String;)V

    .line 320
    .line 321
    .line 322
    throw v1

    .line 323
    :cond_d
    iget-object p1, v3, Lcom/djchany/iptv/ui/SeriesDetailActivity;->M:Landroidx/recyclerview/widget/RecyclerView;

    .line 324
    .line 325
    if-eqz p1, :cond_e

    .line 326
    .line 327
    const/4 v1, 0x0

    .line 328
    invoke-static {p1, v1}, Landroid/support/v4/media/session/b;->t(Landroidx/recyclerview/widget/RecyclerView;I)V

    .line 329
    .line 330
    .line 331
    :goto_6
    return-object v0

    .line 332
    :cond_e
    const-string p1, "rvEpisodes"

    .line 333
    .line 334
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 335
    .line 336
    .line 337
    throw v1

    .line 338
    :cond_f
    invoke-static {v2}, LZ1/g;->h(Ljava/lang/String;)V

    .line 339
    .line 340
    .line 341
    throw v1

    .line 342
    :cond_10
    const-string p1, "seasonAdapter"

    .line 343
    .line 344
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 345
    .line 346
    .line 347
    throw v1

    .line 348
    :cond_11
    :goto_7
    invoke-virtual {v3, v2}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 349
    .line 350
    .line 351
    move-result-object p1

    .line 352
    check-cast p1, Landroid/widget/TextView;

    .line 353
    .line 354
    const-string v2, "No se encontraron episodios para esta serie."

    .line 355
    .line 356
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 357
    .line 358
    .line 359
    iget-object p1, v3, Lcom/djchany/iptv/ui/SeriesDetailActivity;->K:Landroid/widget/Button;

    .line 360
    .line 361
    if-eqz p1, :cond_12

    .line 362
    .line 363
    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    .line 364
    .line 365
    .line 366
    return-object v0

    .line 367
    :cond_12
    const-string p1, "btnFav"

    .line 368
    .line 369
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 370
    .line 371
    .line 372
    throw v1
.end method
