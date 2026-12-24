.class public final Lcom/djchany/iptv/ui/VodDetailActivity;
.super Lh/l;
.source "SourceFile"


# static fields
.field public static final synthetic L:I


# instance fields
.field public E:I

.field public F:Ljava/lang/String;

.field public G:Ljava/lang/String;

.field public H:Ljava/lang/String;

.field public I:Landroid/widget/Button;

.field public J:Landroid/widget/Button;

.field public K:Landroid/widget/Button;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Lh/l;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "mp4"

    .line 5
    .line 6
    iput-object v0, p0, Lcom/djchany/iptv/ui/VodDetailActivity;->H:Ljava/lang/String;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final n(Z)V
    .locals 11

    .line 1
    new-instance v10, LE1/N;

    .line 2
    .line 3
    iget v0, p0, Lcom/djchany/iptv/ui/VodDetailActivity;->E:I

    .line 4
    .line 5
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v2

    .line 9
    iget-object v3, p0, Lcom/djchany/iptv/ui/VodDetailActivity;->H:Ljava/lang/String;

    .line 10
    .line 11
    iget-object v4, p0, Lcom/djchany/iptv/ui/VodDetailActivity;->F:Ljava/lang/String;

    .line 12
    .line 13
    if-eqz v4, :cond_0

    .line 14
    .line 15
    iget-object v5, p0, Lcom/djchany/iptv/ui/VodDetailActivity;->G:Ljava/lang/String;

    .line 16
    .line 17
    const/4 v7, 0x0

    .line 18
    const/4 v8, 0x0

    .line 19
    const-string v1, "vod"

    .line 20
    .line 21
    const/4 v6, 0x0

    .line 22
    const/4 v9, 0x0

    .line 23
    move-object v0, v10

    .line 24
    invoke-direct/range {v0 .. v9}, LE1/N;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;II)V

    .line 25
    .line 26
    .line 27
    invoke-static {v10}, Ly2/l;->O(Ljava/lang/Object;)Ljava/util/List;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    const/4 v1, 0x0

    .line 32
    invoke-static {p0, v0, v1, p1}, Ly2/d;->J(Landroid/content/Context;Ljava/util/List;IZ)V

    .line 33
    .line 34
    .line 35
    return-void

    .line 36
    :cond_0
    const-string p1, "name"

    .line 37
    .line 38
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    const/4 p1, 0x0

    .line 42
    throw p1
.end method

.method public final o()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/djchany/iptv/ui/VodDetailActivity;->K:Landroid/widget/Button;

    .line 2
    .line 3
    if-eqz v0, :cond_1

    .line 4
    .line 5
    iget v1, p0, Lcom/djchany/iptv/ui/VodDetailActivity;->E:I

    .line 6
    .line 7
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    const-string v2, "vod"

    .line 12
    .line 13
    invoke-static {v2}, Ly2/l;->z(Ljava/lang/String;)Ljava/util/Set;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result v1

    .line 25
    if-eqz v1, :cond_0

    .line 26
    .line 27
    const-string v1, "\u2605  En favoritos"

    .line 28
    .line 29
    goto :goto_0

    .line 30
    :cond_0
    const-string v1, "\u2606  Favorito"

    .line 31
    .line 32
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 33
    .line 34
    .line 35
    return-void

    .line 36
    :cond_1
    const-string v0, "btnFav"

    .line 37
    .line 38
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    const/4 v0, 0x0

    .line 42
    throw v0
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 9

    .line 1
    const/4 v0, 0x3

    .line 2
    const/4 v1, 0x2

    .line 3
    const/4 v2, 0x1

    .line 4
    const/4 v3, 0x0

    .line 5
    invoke-super {p0, p1}, Lh/l;->onCreate(Landroid/os/Bundle;)V

    .line 6
    .line 7
    .line 8
    sget-object p1, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 9
    .line 10
    const/4 v4, 0x0

    .line 11
    if-eqz p1, :cond_f

    .line 12
    .line 13
    const-string v5, "device_mode"

    .line 14
    .line 15
    invoke-interface {p1, v5, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    const-string v5, "mobile"

    .line 20
    .line 21
    invoke-static {p1, v5}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result p1

    .line 25
    if-eqz p1, :cond_0

    .line 26
    .line 27
    const/4 p1, 0x7

    .line 28
    goto :goto_0

    .line 29
    :cond_0
    const/4 p1, 0x6

    .line 30
    :goto_0
    invoke-virtual {p0, p1}, Landroid/app/Activity;->setRequestedOrientation(I)V

    .line 31
    .line 32
    .line 33
    sget-object p1, LD1/F;->a:LD1/F;

    .line 34
    .line 35
    sget-object p1, LD1/F;->b:LB/g;

    .line 36
    .line 37
    if-nez p1, :cond_1

    .line 38
    .line 39
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 40
    .line 41
    .line 42
    return-void

    .line 43
    :cond_1
    const p1, 0x7f0d0027

    .line 44
    .line 45
    .line 46
    invoke-virtual {p0, p1}, Lh/l;->setContentView(I)V

    .line 47
    .line 48
    .line 49
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 50
    .line 51
    .line 52
    move-result-object p1

    .line 53
    const-string v5, "id"

    .line 54
    .line 55
    invoke-virtual {p1, v5, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    .line 56
    .line 57
    .line 58
    move-result p1

    .line 59
    iput p1, p0, Lcom/djchany/iptv/ui/VodDetailActivity;->E:I

    .line 60
    .line 61
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 62
    .line 63
    .line 64
    move-result-object p1

    .line 65
    const-string v5, "name"

    .line 66
    .line 67
    invoke-virtual {p1, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object p1

    .line 71
    if-nez p1, :cond_2

    .line 72
    .line 73
    const-string p1, ""

    .line 74
    .line 75
    :cond_2
    iput-object p1, p0, Lcom/djchany/iptv/ui/VodDetailActivity;->F:Ljava/lang/String;

    .line 76
    .line 77
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 78
    .line 79
    .line 80
    move-result-object p1

    .line 81
    const-string v6, "image"

    .line 82
    .line 83
    invoke-virtual {p1, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object p1

    .line 87
    iput-object p1, p0, Lcom/djchany/iptv/ui/VodDetailActivity;->G:Ljava/lang/String;

    .line 88
    .line 89
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 90
    .line 91
    .line 92
    move-result-object p1

    .line 93
    const-string v6, "ext"

    .line 94
    .line 95
    invoke-virtual {p1, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    move-result-object p1

    .line 99
    if-eqz p1, :cond_4

    .line 100
    .line 101
    invoke-static {p1}, Lh2/g;->J0(Ljava/lang/CharSequence;)Z

    .line 102
    .line 103
    .line 104
    move-result v6

    .line 105
    if-eqz v6, :cond_3

    .line 106
    .line 107
    move-object p1, v4

    .line 108
    :cond_3
    if-nez p1, :cond_5

    .line 109
    .line 110
    :cond_4
    const-string p1, "mp4"

    .line 111
    .line 112
    :cond_5
    iput-object p1, p0, Lcom/djchany/iptv/ui/VodDetailActivity;->H:Ljava/lang/String;

    .line 113
    .line 114
    const p1, 0x7f0a004b

    .line 115
    .line 116
    .line 117
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 118
    .line 119
    .line 120
    move-result-object p1

    .line 121
    check-cast p1, Landroid/widget/Button;

    .line 122
    .line 123
    iput-object p1, p0, Lcom/djchany/iptv/ui/VodDetailActivity;->I:Landroid/widget/Button;

    .line 124
    .line 125
    const p1, 0x7f0a004d

    .line 126
    .line 127
    .line 128
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 129
    .line 130
    .line 131
    move-result-object p1

    .line 132
    check-cast p1, Landroid/widget/Button;

    .line 133
    .line 134
    iput-object p1, p0, Lcom/djchany/iptv/ui/VodDetailActivity;->J:Landroid/widget/Button;

    .line 135
    .line 136
    const p1, 0x7f0a0047

    .line 137
    .line 138
    .line 139
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 140
    .line 141
    .line 142
    move-result-object p1

    .line 143
    check-cast p1, Landroid/widget/Button;

    .line 144
    .line 145
    iput-object p1, p0, Lcom/djchany/iptv/ui/VodDetailActivity;->K:Landroid/widget/Button;

    .line 146
    .line 147
    const p1, 0x7f0a0141

    .line 148
    .line 149
    .line 150
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 151
    .line 152
    .line 153
    move-result-object p1

    .line 154
    check-cast p1, Landroid/widget/TextView;

    .line 155
    .line 156
    iget-object v6, p0, Lcom/djchany/iptv/ui/VodDetailActivity;->F:Ljava/lang/String;

    .line 157
    .line 158
    if-eqz v6, :cond_e

    .line 159
    .line 160
    invoke-virtual {p1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 161
    .line 162
    .line 163
    const p1, 0x7f0a00b3

    .line 164
    .line 165
    .line 166
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 167
    .line 168
    .line 169
    move-result-object p1

    .line 170
    const-string v5, "findViewById(...)"

    .line 171
    .line 172
    invoke-static {p1, v5}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 173
    .line 174
    .line 175
    check-cast p1, Landroid/widget/ImageView;

    .line 176
    .line 177
    iget-object v6, p0, Lcom/djchany/iptv/ui/VodDetailActivity;->G:Ljava/lang/String;

    .line 178
    .line 179
    const v7, 0x7f0800c2

    .line 180
    .line 181
    .line 182
    invoke-static {p1, v6, v7}, LE1/r0;->d(Landroid/widget/ImageView;Ljava/lang/String;I)V

    .line 183
    .line 184
    .line 185
    const p1, 0x7f0a00b0

    .line 186
    .line 187
    .line 188
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 189
    .line 190
    .line 191
    move-result-object p1

    .line 192
    invoke-static {p1, v5}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 193
    .line 194
    .line 195
    check-cast p1, Landroid/widget/ImageView;

    .line 196
    .line 197
    iget-object v5, p0, Lcom/djchany/iptv/ui/VodDetailActivity;->G:Ljava/lang/String;

    .line 198
    .line 199
    invoke-static {p1, v5, v7}, LE1/r0;->d(Landroid/widget/ImageView;Ljava/lang/String;I)V

    .line 200
    .line 201
    .line 202
    iget-object p1, p0, Lcom/djchany/iptv/ui/VodDetailActivity;->I:Landroid/widget/Button;

    .line 203
    .line 204
    const-string v5, "btnPlay"

    .line 205
    .line 206
    if-eqz p1, :cond_d

    .line 207
    .line 208
    new-instance v6, LE1/x0;

    .line 209
    .line 210
    invoke-direct {v6, p0, v3}, LE1/x0;-><init>(Lcom/djchany/iptv/ui/VodDetailActivity;I)V

    .line 211
    .line 212
    .line 213
    invoke-virtual {p1, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 214
    .line 215
    .line 216
    iget-object p1, p0, Lcom/djchany/iptv/ui/VodDetailActivity;->J:Landroid/widget/Button;

    .line 217
    .line 218
    const-string v6, "btnRestart"

    .line 219
    .line 220
    if-eqz p1, :cond_c

    .line 221
    .line 222
    new-instance v7, LE1/x0;

    .line 223
    .line 224
    invoke-direct {v7, p0, v2}, LE1/x0;-><init>(Lcom/djchany/iptv/ui/VodDetailActivity;I)V

    .line 225
    .line 226
    .line 227
    invoke-virtual {p1, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 228
    .line 229
    .line 230
    iget-object p1, p0, Lcom/djchany/iptv/ui/VodDetailActivity;->K:Landroid/widget/Button;

    .line 231
    .line 232
    const-string v7, "btnFav"

    .line 233
    .line 234
    if-eqz p1, :cond_b

    .line 235
    .line 236
    new-instance v8, LE1/x0;

    .line 237
    .line 238
    invoke-direct {v8, p0, v1}, LE1/x0;-><init>(Lcom/djchany/iptv/ui/VodDetailActivity;I)V

    .line 239
    .line 240
    .line 241
    invoke-virtual {p1, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 242
    .line 243
    .line 244
    iget-object p1, p0, Lcom/djchany/iptv/ui/VodDetailActivity;->I:Landroid/widget/Button;

    .line 245
    .line 246
    if-eqz p1, :cond_a

    .line 247
    .line 248
    iget-object v8, p0, Lcom/djchany/iptv/ui/VodDetailActivity;->J:Landroid/widget/Button;

    .line 249
    .line 250
    if-eqz v8, :cond_9

    .line 251
    .line 252
    iget-object v6, p0, Lcom/djchany/iptv/ui/VodDetailActivity;->K:Landroid/widget/Button;

    .line 253
    .line 254
    if-eqz v6, :cond_8

    .line 255
    .line 256
    new-array v7, v0, [Landroid/widget/Button;

    .line 257
    .line 258
    aput-object p1, v7, v3

    .line 259
    .line 260
    aput-object v8, v7, v2

    .line 261
    .line 262
    aput-object v6, v7, v1

    .line 263
    .line 264
    invoke-static {v7}, LN1/j;->s0([Ljava/lang/Object;)Ljava/util/List;

    .line 265
    .line 266
    .line 267
    move-result-object p1

    .line 268
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 269
    .line 270
    .line 271
    move-result-object p1

    .line 272
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 273
    .line 274
    .line 275
    move-result v1

    .line 276
    if-eqz v1, :cond_6

    .line 277
    .line 278
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 279
    .line 280
    .line 281
    move-result-object v1

    .line 282
    check-cast v1, Landroid/widget/Button;

    .line 283
    .line 284
    const v2, 0x3f87ae14    # 1.06f

    .line 285
    .line 286
    .line 287
    invoke-static {v1, v2}, LE1/r0;->c(Landroid/view/View;F)V

    .line 288
    .line 289
    .line 290
    goto :goto_1

    .line 291
    :cond_6
    invoke-virtual {p0}, Lcom/djchany/iptv/ui/VodDetailActivity;->o()V

    .line 292
    .line 293
    .line 294
    iget-object p1, p0, Lcom/djchany/iptv/ui/VodDetailActivity;->I:Landroid/widget/Button;

    .line 295
    .line 296
    if-eqz p1, :cond_7

    .line 297
    .line 298
    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    .line 299
    .line 300
    .line 301
    const p1, 0x7f0a00d2

    .line 302
    .line 303
    .line 304
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 305
    .line 306
    .line 307
    move-result-object p1

    .line 308
    check-cast p1, Landroid/widget/ProgressBar;

    .line 309
    .line 310
    invoke-virtual {p1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 311
    .line 312
    .line 313
    invoke-static {p0}, Landroidx/lifecycle/H;->d(Landroidx/lifecycle/u;)Landroidx/lifecycle/p;

    .line 314
    .line 315
    .line 316
    move-result-object v1

    .line 317
    new-instance v2, LE1/y0;

    .line 318
    .line 319
    invoke-direct {v2, p1, p0, v4}, LE1/y0;-><init>(Landroid/widget/ProgressBar;Lcom/djchany/iptv/ui/VodDetailActivity;LQ1/d;)V

    .line 320
    .line 321
    .line 322
    invoke-static {v1, v4, v2, v0}, Li2/u;->l(Li2/r;Lj2/c;LY1/p;I)Li2/f0;

    .line 323
    .line 324
    .line 325
    return-void

    .line 326
    :cond_7
    invoke-static {v5}, LZ1/g;->h(Ljava/lang/String;)V

    .line 327
    .line 328
    .line 329
    throw v4

    .line 330
    :cond_8
    invoke-static {v7}, LZ1/g;->h(Ljava/lang/String;)V

    .line 331
    .line 332
    .line 333
    throw v4

    .line 334
    :cond_9
    invoke-static {v6}, LZ1/g;->h(Ljava/lang/String;)V

    .line 335
    .line 336
    .line 337
    throw v4

    .line 338
    :cond_a
    invoke-static {v5}, LZ1/g;->h(Ljava/lang/String;)V

    .line 339
    .line 340
    .line 341
    throw v4

    .line 342
    :cond_b
    invoke-static {v7}, LZ1/g;->h(Ljava/lang/String;)V

    .line 343
    .line 344
    .line 345
    throw v4

    .line 346
    :cond_c
    invoke-static {v6}, LZ1/g;->h(Ljava/lang/String;)V

    .line 347
    .line 348
    .line 349
    throw v4

    .line 350
    :cond_d
    invoke-static {v5}, LZ1/g;->h(Ljava/lang/String;)V

    .line 351
    .line 352
    .line 353
    throw v4

    .line 354
    :cond_e
    invoke-static {v5}, LZ1/g;->h(Ljava/lang/String;)V

    .line 355
    .line 356
    .line 357
    throw v4

    .line 358
    :cond_f
    const-string p1, "sp"

    .line 359
    .line 360
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 361
    .line 362
    .line 363
    throw v4
.end method

.method public final onResume()V
    .locals 8

    .line 1
    invoke-super {p0}, Lh/l;->onResume()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/djchany/iptv/ui/VodDetailActivity;->I:Landroid/widget/Button;

    .line 5
    .line 6
    if-eqz v0, :cond_5

    .line 7
    .line 8
    iget v0, p0, Lcom/djchany/iptv/ui/VodDetailActivity;->E:I

    .line 9
    .line 10
    new-instance v1, Ljava/lang/StringBuilder;

    .line 11
    .line 12
    const-string v2, "vod:"

    .line 13
    .line 14
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 18
    .line 19
    .line 20
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    invoke-static {v0}, Ly2/l;->U(Ljava/lang/String;)LD1/t;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    const/4 v1, 0x0

    .line 29
    const-string v2, "btnRestart"

    .line 30
    .line 31
    const-string v3, "btnPlay"

    .line 32
    .line 33
    if-eqz v0, :cond_2

    .line 34
    .line 35
    const-wide/16 v4, 0x7530

    .line 36
    .line 37
    iget-wide v6, v0, LD1/t;->g:J

    .line 38
    .line 39
    cmp-long v0, v6, v4

    .line 40
    .line 41
    if-lez v0, :cond_2

    .line 42
    .line 43
    iget-object v0, p0, Lcom/djchany/iptv/ui/VodDetailActivity;->I:Landroid/widget/Button;

    .line 44
    .line 45
    if-eqz v0, :cond_1

    .line 46
    .line 47
    invoke-static {v6, v7}, LE1/r0;->b(J)Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object v3

    .line 51
    new-instance v4, Ljava/lang/StringBuilder;

    .line 52
    .line 53
    const-string v5, "\u25b6  Continuar ("

    .line 54
    .line 55
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    const-string v3, ")"

    .line 62
    .line 63
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 64
    .line 65
    .line 66
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object v3

    .line 70
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 71
    .line 72
    .line 73
    iget-object v0, p0, Lcom/djchany/iptv/ui/VodDetailActivity;->J:Landroid/widget/Button;

    .line 74
    .line 75
    if-eqz v0, :cond_0

    .line 76
    .line 77
    const/4 v1, 0x0

    .line 78
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 79
    .line 80
    .line 81
    goto :goto_0

    .line 82
    :cond_0
    invoke-static {v2}, LZ1/g;->h(Ljava/lang/String;)V

    .line 83
    .line 84
    .line 85
    throw v1

    .line 86
    :cond_1
    invoke-static {v3}, LZ1/g;->h(Ljava/lang/String;)V

    .line 87
    .line 88
    .line 89
    throw v1

    .line 90
    :cond_2
    iget-object v0, p0, Lcom/djchany/iptv/ui/VodDetailActivity;->I:Landroid/widget/Button;

    .line 91
    .line 92
    if-eqz v0, :cond_4

    .line 93
    .line 94
    const-string v3, "\u25b6  Reproducir"

    .line 95
    .line 96
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 97
    .line 98
    .line 99
    iget-object v0, p0, Lcom/djchany/iptv/ui/VodDetailActivity;->J:Landroid/widget/Button;

    .line 100
    .line 101
    if-eqz v0, :cond_3

    .line 102
    .line 103
    const/16 v1, 0x8

    .line 104
    .line 105
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 106
    .line 107
    .line 108
    goto :goto_0

    .line 109
    :cond_3
    invoke-static {v2}, LZ1/g;->h(Ljava/lang/String;)V

    .line 110
    .line 111
    .line 112
    throw v1

    .line 113
    :cond_4
    invoke-static {v3}, LZ1/g;->h(Ljava/lang/String;)V

    .line 114
    .line 115
    .line 116
    throw v1

    .line 117
    :cond_5
    :goto_0
    return-void
.end method
