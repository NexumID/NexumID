.class public final Lcom/djchany/iptv/ui/HomeActivity;
.super Lh/l;
.source "SourceFile"


# static fields
.field public static final synthetic I:I


# instance fields
.field public E:Landroid/widget/TextView;

.field public F:Landroid/widget/TextView;

.field public G:LE1/n0;

.field public H:LE1/n0;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lh/l;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static final n(Lcom/djchany/iptv/ui/HomeActivity;Ljava/lang/String;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/djchany/iptv/ui/HomeActivity;->F:Landroid/widget/TextView;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const-string v2, "tvWarn"

    .line 5
    .line 6
    if-eqz v0, :cond_1

    .line 7
    .line 8
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 9
    .line 10
    .line 11
    iget-object p0, p0, Lcom/djchany/iptv/ui/HomeActivity;->F:Landroid/widget/TextView;

    .line 12
    .line 13
    if-eqz p0, :cond_0

    .line 14
    .line 15
    const/4 p1, 0x0

    .line 16
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    :cond_0
    invoke-static {v2}, LZ1/g;->h(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    throw v1

    .line 24
    :cond_1
    invoke-static {v2}, LZ1/g;->h(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    throw v1
.end method


# virtual methods
.method public final o()V
    .locals 4

    .line 1
    invoke-static {}, Ly2/l;->W()Ljava/util/List;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const/16 v1, 0x14

    .line 6
    .line 7
    invoke-static {v1, v0}, LN1/i;->I0(ILjava/util/List;)Ljava/util/List;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    iget-object v1, p0, Lcom/djchany/iptv/ui/HomeActivity;->G:LE1/n0;

    .line 12
    .line 13
    const/4 v2, 0x0

    .line 14
    if-eqz v1, :cond_1

    .line 15
    .line 16
    invoke-virtual {v1, v0}, LE1/n0;->f(Ljava/util/List;)V

    .line 17
    .line 18
    .line 19
    const v1, 0x7f0a0150

    .line 20
    .line 21
    .line 22
    invoke-virtual {p0, v1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 27
    .line 28
    .line 29
    move-result v0

    .line 30
    if-eqz v0, :cond_0

    .line 31
    .line 32
    const/16 v0, 0x8

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_0
    const/4 v0, 0x0

    .line 36
    :goto_0
    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 37
    .line 38
    .line 39
    invoke-static {p0}, Landroidx/lifecycle/H;->d(Landroidx/lifecycle/u;)Landroidx/lifecycle/p;

    .line 40
    .line 41
    .line 42
    move-result-object v0

    .line 43
    new-instance v1, LE1/t;

    .line 44
    .line 45
    invoke-direct {v1, p0, v2}, LE1/t;-><init>(Lcom/djchany/iptv/ui/HomeActivity;LQ1/d;)V

    .line 46
    .line 47
    .line 48
    const/4 v3, 0x3

    .line 49
    invoke-static {v0, v2, v1, v3}, Li2/u;->l(Li2/r;Lj2/c;LY1/p;I)Li2/f0;

    .line 50
    .line 51
    .line 52
    return-void

    .line 53
    :cond_1
    const-string v0, "resumeAdapter"

    .line 54
    .line 55
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 56
    .line 57
    .line 58
    throw v2
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 13

    .line 1
    const/4 v6, 0x3

    .line 2
    const/4 v7, 0x6

    .line 3
    const/4 v8, 0x2

    .line 4
    const/4 v9, 0x1

    .line 5
    const/4 v10, 0x0

    .line 6
    invoke-super {p0, p1}, Lh/l;->onCreate(Landroid/os/Bundle;)V

    .line 7
    .line 8
    .line 9
    sget-object v0, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 10
    .line 11
    const/4 v11, 0x0

    .line 12
    const-string v12, "sp"

    .line 13
    .line 14
    if-eqz v0, :cond_d

    .line 15
    .line 16
    const-string v1, "device_mode"

    .line 17
    .line 18
    invoke-interface {v0, v1, v11}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    const-string v1, "mobile"

    .line 23
    .line 24
    invoke-static {v0, v1}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 25
    .line 26
    .line 27
    move-result v0

    .line 28
    if-eqz v0, :cond_0

    .line 29
    .line 30
    const/4 v0, 0x7

    .line 31
    goto :goto_0

    .line 32
    :cond_0
    const/4 v0, 0x6

    .line 33
    :goto_0
    invoke-virtual {p0, v0}, Landroid/app/Activity;->setRequestedOrientation(I)V

    .line 34
    .line 35
    .line 36
    sget-object v0, LD1/F;->a:LD1/F;

    .line 37
    .line 38
    sget-object v0, LD1/F;->b:LB/g;

    .line 39
    .line 40
    if-nez v0, :cond_1

    .line 41
    .line 42
    new-instance v0, Landroid/content/Intent;

    .line 43
    .line 44
    const-class v1, Lcom/djchany/iptv/ui/LoginActivity;

    .line 45
    .line 46
    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 47
    .line 48
    .line 49
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 50
    .line 51
    .line 52
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 53
    .line 54
    .line 55
    return-void

    .line 56
    :cond_1
    const v0, 0x7f0d001e

    .line 57
    .line 58
    .line 59
    invoke-virtual {p0, v0}, Lh/l;->setContentView(I)V

    .line 60
    .line 61
    .line 62
    const v0, 0x7f0a0133

    .line 63
    .line 64
    .line 65
    invoke-virtual {p0, v0}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    check-cast v0, Landroid/widget/TextView;

    .line 70
    .line 71
    iput-object v0, p0, Lcom/djchany/iptv/ui/HomeActivity;->E:Landroid/widget/TextView;

    .line 72
    .line 73
    const v0, 0x7f0a015b

    .line 74
    .line 75
    .line 76
    invoke-virtual {p0, v0}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 77
    .line 78
    .line 79
    move-result-object v0

    .line 80
    check-cast v0, Landroid/widget/TextView;

    .line 81
    .line 82
    iput-object v0, p0, Lcom/djchany/iptv/ui/HomeActivity;->F:Landroid/widget/TextView;

    .line 83
    .line 84
    new-instance v5, LE1/n;

    .line 85
    .line 86
    invoke-direct {v5, p0, v10}, LE1/n;-><init>(Lcom/djchany/iptv/ui/HomeActivity;I)V

    .line 87
    .line 88
    .line 89
    const-string v3, "TV en vivo"

    .line 90
    .line 91
    const-string v4, "Canales y deportes"

    .line 92
    .line 93
    const v1, 0x7f0a0125

    .line 94
    .line 95
    .line 96
    const v2, 0x7f0800bf

    .line 97
    .line 98
    .line 99
    move-object v0, p0

    .line 100
    invoke-virtual/range {v0 .. v5}, Lcom/djchany/iptv/ui/HomeActivity;->p(IILjava/lang/String;Ljava/lang/String;LY1/a;)V

    .line 101
    .line 102
    .line 103
    new-instance v5, LE1/n;

    .line 104
    .line 105
    invoke-direct {v5, p0, v9}, LE1/n;-><init>(Lcom/djchany/iptv/ui/HomeActivity;I)V

    .line 106
    .line 107
    .line 108
    const-string v3, "Pel\u00edculas"

    .line 109
    .line 110
    const-string v4, "Estrenos y cl\u00e1sicos"

    .line 111
    .line 112
    const v1, 0x7f0a0126

    .line 113
    .line 114
    .line 115
    const v2, 0x7f0800c0

    .line 116
    .line 117
    .line 118
    invoke-virtual/range {v0 .. v5}, Lcom/djchany/iptv/ui/HomeActivity;->p(IILjava/lang/String;Ljava/lang/String;LY1/a;)V

    .line 119
    .line 120
    .line 121
    new-instance v5, LE1/n;

    .line 122
    .line 123
    invoke-direct {v5, p0, v8}, LE1/n;-><init>(Lcom/djchany/iptv/ui/HomeActivity;I)V

    .line 124
    .line 125
    .line 126
    const-string v3, "Series"

    .line 127
    .line 128
    const-string v4, "Temporadas completas"

    .line 129
    .line 130
    const v1, 0x7f0a0128

    .line 131
    .line 132
    .line 133
    const v2, 0x7f0800c4

    .line 134
    .line 135
    .line 136
    invoke-virtual/range {v0 .. v5}, Lcom/djchany/iptv/ui/HomeActivity;->p(IILjava/lang/String;Ljava/lang/String;LY1/a;)V

    .line 137
    .line 138
    .line 139
    new-instance v5, LE1/n;

    .line 140
    .line 141
    invoke-direct {v5, p0, v6}, LE1/n;-><init>(Lcom/djchany/iptv/ui/HomeActivity;I)V

    .line 142
    .line 143
    .line 144
    const/4 v4, 0x0

    .line 145
    const v1, 0x7f0a0127

    .line 146
    .line 147
    .line 148
    const v2, 0x7f0800c3

    .line 149
    .line 150
    .line 151
    const-string v3, "Buscar"

    .line 152
    .line 153
    move-object v0, p0

    .line 154
    invoke-virtual/range {v0 .. v5}, Lcom/djchany/iptv/ui/HomeActivity;->p(IILjava/lang/String;Ljava/lang/String;LY1/a;)V

    .line 155
    .line 156
    .line 157
    new-instance v5, LE1/n;

    .line 158
    .line 159
    const/4 v0, 0x4

    .line 160
    invoke-direct {v5, p0, v0}, LE1/n;-><init>(Lcom/djchany/iptv/ui/HomeActivity;I)V

    .line 161
    .line 162
    .line 163
    const/4 v4, 0x0

    .line 164
    const v1, 0x7f0a0123

    .line 165
    .line 166
    .line 167
    const v2, 0x7f0800c6

    .line 168
    .line 169
    .line 170
    const-string v3, "Favoritos"

    .line 171
    .line 172
    move-object v0, p0

    .line 173
    invoke-virtual/range {v0 .. v5}, Lcom/djchany/iptv/ui/HomeActivity;->p(IILjava/lang/String;Ljava/lang/String;LY1/a;)V

    .line 174
    .line 175
    .line 176
    new-instance v5, LE1/n;

    .line 177
    .line 178
    const/4 v0, 0x5

    .line 179
    invoke-direct {v5, p0, v0}, LE1/n;-><init>(Lcom/djchany/iptv/ui/HomeActivity;I)V

    .line 180
    .line 181
    .line 182
    const/4 v4, 0x0

    .line 183
    const v1, 0x7f0a0122

    .line 184
    .line 185
    .line 186
    const v2, 0x7f0800b8

    .line 187
    .line 188
    .line 189
    const-string v3, "Listas"

    .line 190
    .line 191
    move-object v0, p0

    .line 192
    invoke-virtual/range {v0 .. v5}, Lcom/djchany/iptv/ui/HomeActivity;->p(IILjava/lang/String;Ljava/lang/String;LY1/a;)V

    .line 193
    .line 194
    .line 195
    new-instance v5, LE1/n;

    .line 196
    .line 197
    invoke-direct {v5, p0, v7}, LE1/n;-><init>(Lcom/djchany/iptv/ui/HomeActivity;I)V

    .line 198
    .line 199
    .line 200
    const/4 v4, 0x0

    .line 201
    const v1, 0x7f0a0129

    .line 202
    .line 203
    .line 204
    const v2, 0x7f0800c5

    .line 205
    .line 206
    .line 207
    const-string v3, "Ajustes"

    .line 208
    .line 209
    move-object v0, p0

    .line 210
    invoke-virtual/range {v0 .. v5}, Lcom/djchany/iptv/ui/HomeActivity;->p(IILjava/lang/String;Ljava/lang/String;LY1/a;)V

    .line 211
    .line 212
    .line 213
    new-instance v0, LE1/n0;

    .line 214
    .line 215
    new-instance v1, LE1/p;

    .line 216
    .line 217
    invoke-direct {v1, v9}, LE1/p;-><init>(I)V

    .line 218
    .line 219
    .line 220
    const v2, 0x7f0d003b

    .line 221
    .line 222
    .line 223
    const v3, 0x3f8a3d71    # 1.08f

    .line 224
    .line 225
    .line 226
    invoke-direct {v0, v2, v3, v1}, LE1/n0;-><init>(IFLY1/q;)V

    .line 227
    .line 228
    .line 229
    iput-object v0, p0, Lcom/djchany/iptv/ui/HomeActivity;->G:LE1/n0;

    .line 230
    .line 231
    new-instance v1, LE1/o;

    .line 232
    .line 233
    invoke-direct {v1, p0, v10}, LE1/o;-><init>(Lcom/djchany/iptv/ui/HomeActivity;I)V

    .line 234
    .line 235
    .line 236
    iput-object v1, v0, LE1/n0;->f:LY1/p;

    .line 237
    .line 238
    new-instance v1, LE1/o;

    .line 239
    .line 240
    invoke-direct {v1, p0, v9}, LE1/o;-><init>(Lcom/djchany/iptv/ui/HomeActivity;I)V

    .line 241
    .line 242
    .line 243
    iput-object v1, v0, LE1/n0;->g:LY1/p;

    .line 244
    .line 245
    new-instance v0, LE1/n0;

    .line 246
    .line 247
    new-instance v1, LE1/p;

    .line 248
    .line 249
    invoke-direct {v1, v10}, LE1/p;-><init>(I)V

    .line 250
    .line 251
    .line 252
    const v2, 0x7f0d0037

    .line 253
    .line 254
    .line 255
    invoke-direct {v0, v2, v3, v1}, LE1/n0;-><init>(IFLY1/q;)V

    .line 256
    .line 257
    .line 258
    iput-object v0, p0, Lcom/djchany/iptv/ui/HomeActivity;->H:LE1/n0;

    .line 259
    .line 260
    new-instance v1, LE1/o;

    .line 261
    .line 262
    invoke-direct {v1, p0, v8}, LE1/o;-><init>(Lcom/djchany/iptv/ui/HomeActivity;I)V

    .line 263
    .line 264
    .line 265
    iput-object v1, v0, LE1/n0;->f:LY1/p;

    .line 266
    .line 267
    iget-object v0, p0, Lcom/djchany/iptv/ui/HomeActivity;->G:LE1/n0;

    .line 268
    .line 269
    if-eqz v0, :cond_c

    .line 270
    .line 271
    const v1, 0x7f0a00eb

    .line 272
    .line 273
    .line 274
    invoke-virtual {p0, v1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 275
    .line 276
    .line 277
    move-result-object v1

    .line 278
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView;

    .line 279
    .line 280
    new-instance v2, Landroidx/recyclerview/widget/LinearLayoutManager;

    .line 281
    .line 282
    invoke-direct {v2, v10}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(I)V

    .line 283
    .line 284
    .line 285
    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Lh1/F;)V

    .line 286
    .line 287
    .line 288
    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Lh1/y;)V

    .line 289
    .line 290
    .line 291
    invoke-virtual {v1, v11}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Lh1/C;)V

    .line 292
    .line 293
    .line 294
    iget-object v0, p0, Lcom/djchany/iptv/ui/HomeActivity;->H:LE1/n0;

    .line 295
    .line 296
    if-eqz v0, :cond_b

    .line 297
    .line 298
    const v1, 0x7f0a00ea

    .line 299
    .line 300
    .line 301
    invoke-virtual {p0, v1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 302
    .line 303
    .line 304
    move-result-object v1

    .line 305
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView;

    .line 306
    .line 307
    new-instance v2, Landroidx/recyclerview/widget/LinearLayoutManager;

    .line 308
    .line 309
    invoke-direct {v2, v10}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(I)V

    .line 310
    .line 311
    .line 312
    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Lh1/F;)V

    .line 313
    .line 314
    .line 315
    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Lh1/y;)V

    .line 316
    .line 317
    .line 318
    invoke-virtual {v1, v11}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Lh1/C;)V

    .line 319
    .line 320
    .line 321
    const v0, 0x7f0a0125

    .line 322
    .line 323
    .line 324
    invoke-virtual {p0, v0}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 325
    .line 326
    .line 327
    move-result-object v0

    .line 328
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    .line 329
    .line 330
    .line 331
    sget-object v0, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 332
    .line 333
    if-eqz v0, :cond_a

    .line 334
    .line 335
    const-string v1, "active"

    .line 336
    .line 337
    invoke-interface {v0, v1, v11}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 338
    .line 339
    .line 340
    move-result-object v0

    .line 341
    if-eqz v0, :cond_4

    .line 342
    .line 343
    invoke-static {}, Ly2/l;->E()Ljava/util/List;

    .line 344
    .line 345
    .line 346
    move-result-object v1

    .line 347
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 348
    .line 349
    .line 350
    move-result-object v1

    .line 351
    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 352
    .line 353
    .line 354
    move-result v2

    .line 355
    if-eqz v2, :cond_3

    .line 356
    .line 357
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 358
    .line 359
    .line 360
    move-result-object v2

    .line 361
    move-object v3, v2

    .line 362
    check-cast v3, LD1/s;

    .line 363
    .line 364
    invoke-virtual {v3}, LD1/s;->b()Ljava/lang/String;

    .line 365
    .line 366
    .line 367
    move-result-object v3

    .line 368
    invoke-static {v3, v0}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 369
    .line 370
    .line 371
    move-result v3

    .line 372
    if-eqz v3, :cond_2

    .line 373
    .line 374
    goto :goto_1

    .line 375
    :cond_3
    move-object v2, v11

    .line 376
    :goto_1
    check-cast v2, LD1/s;

    .line 377
    .line 378
    goto :goto_2

    .line 379
    :cond_4
    move-object v2, v11

    .line 380
    :goto_2
    iget-object v0, p0, Lcom/djchany/iptv/ui/HomeActivity;->E:Landroid/widget/TextView;

    .line 381
    .line 382
    if-eqz v0, :cond_9

    .line 383
    .line 384
    if-eqz v2, :cond_5

    .line 385
    .line 386
    iget-object v1, v2, LD1/s;->a:Ljava/lang/String;

    .line 387
    .line 388
    if-eqz v1, :cond_5

    .line 389
    .line 390
    goto :goto_3

    .line 391
    :cond_5
    const-string v1, ""

    .line 392
    .line 393
    :goto_3
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 394
    .line 395
    .line 396
    invoke-static {p0}, Landroidx/lifecycle/H;->d(Landroidx/lifecycle/u;)Landroidx/lifecycle/p;

    .line 397
    .line 398
    .line 399
    move-result-object v0

    .line 400
    new-instance v1, LE1/q;

    .line 401
    .line 402
    invoke-direct {v1, p0, v2, v11}, LE1/q;-><init>(Lcom/djchany/iptv/ui/HomeActivity;LD1/s;LQ1/d;)V

    .line 403
    .line 404
    .line 405
    invoke-static {v0, v11, v1, v6}, Li2/u;->l(Li2/r;Lj2/c;LY1/p;I)Li2/f0;

    .line 406
    .line 407
    .line 408
    invoke-static {p0}, Landroidx/lifecycle/H;->d(Landroidx/lifecycle/u;)Landroidx/lifecycle/p;

    .line 409
    .line 410
    .line 411
    move-result-object v0

    .line 412
    new-instance v1, LE1/r;

    .line 413
    .line 414
    invoke-direct {v1, v8, v11}, LS1/h;-><init>(ILQ1/d;)V

    .line 415
    .line 416
    .line 417
    invoke-static {v0, v11, v1, v6}, Li2/u;->l(Li2/r;Lj2/c;LY1/p;I)Li2/f0;

    .line 418
    .line 419
    .line 420
    sget-boolean v0, Ly2/d;->e:Z

    .line 421
    .line 422
    if-eqz v0, :cond_6

    .line 423
    .line 424
    goto :goto_4

    .line 425
    :cond_6
    invoke-static {p0}, Landroidx/lifecycle/H;->d(Landroidx/lifecycle/u;)Landroidx/lifecycle/p;

    .line 426
    .line 427
    .line 428
    move-result-object v0

    .line 429
    new-instance v1, LE1/t0;

    .line 430
    .line 431
    invoke-direct {v1, v10, p0, v11}, LE1/t0;-><init>(ZLh/l;LQ1/d;)V

    .line 432
    .line 433
    .line 434
    invoke-static {v0, v11, v1, v6}, Li2/u;->l(Li2/r;Lj2/c;LY1/p;I)Li2/f0;

    .line 435
    .line 436
    .line 437
    :goto_4
    sget-object v0, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 438
    .line 439
    if-eqz v0, :cond_8

    .line 440
    .line 441
    const-string v1, "activated"

    .line 442
    .line 443
    invoke-interface {v0, v1, v10}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 444
    .line 445
    .line 446
    move-result v0

    .line 447
    if-nez v0, :cond_7

    .line 448
    .line 449
    goto :goto_5

    .line 450
    :cond_7
    invoke-static {p0}, Landroidx/lifecycle/H;->d(Landroidx/lifecycle/u;)Landroidx/lifecycle/p;

    .line 451
    .line 452
    .line 453
    move-result-object v0

    .line 454
    new-instance v1, LE1/s;

    .line 455
    .line 456
    invoke-direct {v1, p0, v11}, LE1/s;-><init>(Lcom/djchany/iptv/ui/HomeActivity;LQ1/d;)V

    .line 457
    .line 458
    .line 459
    invoke-static {v0, v11, v1, v6}, Li2/u;->l(Li2/r;Lj2/c;LY1/p;I)Li2/f0;

    .line 460
    .line 461
    .line 462
    :goto_5
    return-void

    .line 463
    :cond_8
    invoke-static {v12}, LZ1/g;->h(Ljava/lang/String;)V

    .line 464
    .line 465
    .line 466
    throw v11

    .line 467
    :cond_9
    const-string v0, "tvAccount"

    .line 468
    .line 469
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 470
    .line 471
    .line 472
    throw v11

    .line 473
    :cond_a
    invoke-static {v12}, LZ1/g;->h(Ljava/lang/String;)V

    .line 474
    .line 475
    .line 476
    throw v11

    .line 477
    :cond_b
    const-string v0, "recentAdapter"

    .line 478
    .line 479
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 480
    .line 481
    .line 482
    throw v11

    .line 483
    :cond_c
    const-string v0, "resumeAdapter"

    .line 484
    .line 485
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 486
    .line 487
    .line 488
    throw v11

    .line 489
    :cond_d
    invoke-static {v12}, LZ1/g;->h(Ljava/lang/String;)V

    .line 490
    .line 491
    .line 492
    throw v11
.end method

.method public final onResume()V
    .locals 1

    .line 1
    invoke-super {p0}, Lh/l;->onResume()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/djchany/iptv/ui/HomeActivity;->G:LE1/n0;

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    invoke-virtual {p0}, Lcom/djchany/iptv/ui/HomeActivity;->o()V

    .line 9
    .line 10
    .line 11
    :cond_0
    return-void
.end method

.method public final p(IILjava/lang/String;Ljava/lang/String;LY1/a;)V
    .locals 1

    .line 1
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    const v0, 0x7f0a0124

    .line 6
    .line 7
    .line 8
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    check-cast v0, Landroid/widget/ImageView;

    .line 13
    .line 14
    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 15
    .line 16
    .line 17
    const p2, 0x7f0a012b

    .line 18
    .line 19
    .line 20
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 21
    .line 22
    .line 23
    move-result-object p2

    .line 24
    check-cast p2, Landroid/widget/TextView;

    .line 25
    .line 26
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 27
    .line 28
    .line 29
    const p2, 0x7f0a012a

    .line 30
    .line 31
    .line 32
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 33
    .line 34
    .line 35
    move-result-object p2

    .line 36
    instance-of p3, p2, Landroid/widget/TextView;

    .line 37
    .line 38
    if-eqz p3, :cond_0

    .line 39
    .line 40
    check-cast p2, Landroid/widget/TextView;

    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_0
    const/4 p2, 0x0

    .line 44
    :goto_0
    if-eqz p2, :cond_1

    .line 45
    .line 46
    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 47
    .line 48
    .line 49
    :cond_1
    new-instance p2, LE1/b;

    .line 50
    .line 51
    const/4 p3, 0x2

    .line 52
    invoke-direct {p2, p3, p5}, LE1/b;-><init>(ILjava/lang/Object;)V

    .line 53
    .line 54
    .line 55
    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 56
    .line 57
    .line 58
    const p2, 0x3f866666    # 1.05f

    .line 59
    .line 60
    .line 61
    invoke-static {p1, p2}, LE1/r0;->c(Landroid/view/View;F)V

    .line 62
    .line 63
    .line 64
    return-void
.end method
