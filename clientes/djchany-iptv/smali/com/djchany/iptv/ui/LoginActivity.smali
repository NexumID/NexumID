.class public final Lcom/djchany/iptv/ui/LoginActivity;
.super Lh/l;
.source "SourceFile"


# static fields
.field public static final synthetic O:I


# instance fields
.field public E:Landroid/widget/EditText;

.field public F:Landroid/widget/EditText;

.field public G:Landroid/widget/EditText;

.field public H:Landroid/widget/EditText;

.field public I:Landroid/widget/TextView;

.field public J:Landroid/widget/Button;

.field public K:Landroid/widget/ProgressBar;

.field public L:Landroid/widget/TextView;

.field public M:LE1/n0;

.field public N:Z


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


# virtual methods
.method public final n(LD1/s;)V
    .locals 3

    .line 1
    iget-boolean v0, p0, Lcom/djchany/iptv/ui/LoginActivity;->N:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    iget-object v0, p1, LD1/s;->b:Ljava/lang/String;

    .line 7
    .line 8
    invoke-static {v0}, Lh2/g;->J0(Ljava/lang/CharSequence;)Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    if-nez v0, :cond_2

    .line 13
    .line 14
    iget-object v0, p1, LD1/s;->c:Ljava/lang/String;

    .line 15
    .line 16
    invoke-static {v0}, Lh2/g;->J0(Ljava/lang/CharSequence;)Z

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    if-nez v0, :cond_2

    .line 21
    .line 22
    iget-object v0, p1, LD1/s;->d:Ljava/lang/String;

    .line 23
    .line 24
    invoke-static {v0}, Lh2/g;->J0(Ljava/lang/CharSequence;)Z

    .line 25
    .line 26
    .line 27
    move-result v0

    .line 28
    if-eqz v0, :cond_1

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_1
    const/4 v0, 0x1

    .line 32
    invoke-virtual {p0, v0}, Lcom/djchany/iptv/ui/LoginActivity;->p(Z)V

    .line 33
    .line 34
    .line 35
    invoke-static {p0}, Landroidx/lifecycle/H;->d(Landroidx/lifecycle/u;)Landroidx/lifecycle/p;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    new-instance v1, LE1/L;

    .line 40
    .line 41
    const/4 v2, 0x0

    .line 42
    invoke-direct {v1, p1, p0, v2}, LE1/L;-><init>(LD1/s;Lcom/djchany/iptv/ui/LoginActivity;LQ1/d;)V

    .line 43
    .line 44
    .line 45
    const/4 p1, 0x3

    .line 46
    invoke-static {v0, v2, v1, p1}, Li2/u;->l(Li2/r;Lj2/c;LY1/p;I)Li2/f0;

    .line 47
    .line 48
    .line 49
    return-void

    .line 50
    :cond_2
    :goto_0
    const-string p1, "Completa el servidor, el usuario y la contrase\u00f1a"

    .line 51
    .line 52
    invoke-virtual {p0, p1}, Lcom/djchany/iptv/ui/LoginActivity;->q(Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    return-void
.end method

.method public final o()V
    .locals 3

    .line 1
    invoke-static {}, Ly2/l;->E()Ljava/util/List;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v1, p0, Lcom/djchany/iptv/ui/LoginActivity;->M:LE1/n0;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    if-eqz v1, :cond_2

    .line 9
    .line 10
    invoke-virtual {v1, v0}, LE1/n0;->f(Ljava/util/List;)V

    .line 11
    .line 12
    .line 13
    iget-object v1, p0, Lcom/djchany/iptv/ui/LoginActivity;->L:Landroid/widget/TextView;

    .line 14
    .line 15
    if-eqz v1, :cond_1

    .line 16
    .line 17
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    if-eqz v0, :cond_0

    .line 22
    .line 23
    const/16 v0, 0x8

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    const/4 v0, 0x0

    .line 27
    :goto_0
    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 28
    .line 29
    .line 30
    return-void

    .line 31
    :cond_1
    const-string v0, "tvSaved"

    .line 32
    .line 33
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    throw v2

    .line 37
    :cond_2
    const-string v0, "profilesAdapter"

    .line 38
    .line 39
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    throw v2
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 9

    .line 1
    const/4 v0, 0x1

    .line 2
    const/4 v1, 0x2

    .line 3
    const/4 v2, 0x0

    .line 4
    invoke-super {p0, p1}, Lh/l;->onCreate(Landroid/os/Bundle;)V

    .line 5
    .line 6
    .line 7
    sget-object p1, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 8
    .line 9
    const/4 v3, 0x0

    .line 10
    if-eqz p1, :cond_f

    .line 11
    .line 12
    const-string v4, "device_mode"

    .line 13
    .line 14
    invoke-interface {p1, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    if-nez p1, :cond_0

    .line 19
    .line 20
    new-instance p1, Landroid/content/Intent;

    .line 21
    .line 22
    const-class v0, Lcom/djchany/iptv/ui/ModeActivity;

    .line 23
    .line 24
    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 31
    .line 32
    .line 33
    return-void

    .line 34
    :cond_0
    invoke-static {p0}, Ly2/l;->f(Lh/l;)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 38
    .line 39
    .line 40
    move-result-object p1

    .line 41
    const-string v4, "manage"

    .line 42
    .line 43
    invoke-virtual {p1, v4, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    .line 44
    .line 45
    .line 46
    move-result p1

    .line 47
    if-nez p1, :cond_1

    .line 48
    .line 49
    invoke-static {}, Ly2/l;->B()LD1/s;

    .line 50
    .line 51
    .line 52
    move-result-object p1

    .line 53
    if-eqz p1, :cond_1

    .line 54
    .line 55
    sget-object p1, LD1/F;->a:LD1/F;

    .line 56
    .line 57
    sget-object p1, LD1/F;->b:LB/g;

    .line 58
    .line 59
    if-eqz p1, :cond_1

    .line 60
    .line 61
    new-instance p1, Landroid/content/Intent;

    .line 62
    .line 63
    const-class v0, Lcom/djchany/iptv/ui/HomeActivity;

    .line 64
    .line 65
    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 66
    .line 67
    .line 68
    const v0, 0x10008000

    .line 69
    .line 70
    .line 71
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 72
    .line 73
    .line 74
    move-result-object p1

    .line 75
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 76
    .line 77
    .line 78
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 79
    .line 80
    .line 81
    return-void

    .line 82
    :cond_1
    const p1, 0x7f0d0020

    .line 83
    .line 84
    .line 85
    invoke-virtual {p0, p1}, Lh/l;->setContentView(I)V

    .line 86
    .line 87
    .line 88
    invoke-static {}, Ly2/l;->N()Z

    .line 89
    .line 90
    .line 91
    move-result p1

    .line 92
    const v4, 0x7f0a0151

    .line 93
    .line 94
    .line 95
    if-eqz p1, :cond_2

    .line 96
    .line 97
    invoke-virtual {p0, v4}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 98
    .line 99
    .line 100
    move-result-object p1

    .line 101
    check-cast p1, Landroid/widget/TextView;

    .line 102
    .line 103
    const-string v5, "Listas guardadas (mant\u00e9n presionado para borrar)"

    .line 104
    .line 105
    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 106
    .line 107
    .line 108
    :cond_2
    const p1, 0x7f0a0065

    .line 109
    .line 110
    .line 111
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 112
    .line 113
    .line 114
    move-result-object p1

    .line 115
    check-cast p1, Landroid/widget/EditText;

    .line 116
    .line 117
    iput-object p1, p0, Lcom/djchany/iptv/ui/LoginActivity;->E:Landroid/widget/EditText;

    .line 118
    .line 119
    const p1, 0x7f0a0068

    .line 120
    .line 121
    .line 122
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 123
    .line 124
    .line 125
    move-result-object p1

    .line 126
    check-cast p1, Landroid/widget/EditText;

    .line 127
    .line 128
    iput-object p1, p0, Lcom/djchany/iptv/ui/LoginActivity;->F:Landroid/widget/EditText;

    .line 129
    .line 130
    const p1, 0x7f0a0069

    .line 131
    .line 132
    .line 133
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 134
    .line 135
    .line 136
    move-result-object p1

    .line 137
    check-cast p1, Landroid/widget/EditText;

    .line 138
    .line 139
    iput-object p1, p0, Lcom/djchany/iptv/ui/LoginActivity;->G:Landroid/widget/EditText;

    .line 140
    .line 141
    const p1, 0x7f0a0066

    .line 142
    .line 143
    .line 144
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 145
    .line 146
    .line 147
    move-result-object p1

    .line 148
    check-cast p1, Landroid/widget/EditText;

    .line 149
    .line 150
    iput-object p1, p0, Lcom/djchany/iptv/ui/LoginActivity;->H:Landroid/widget/EditText;

    .line 151
    .line 152
    const p1, 0x7f0a013a

    .line 153
    .line 154
    .line 155
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 156
    .line 157
    .line 158
    move-result-object p1

    .line 159
    check-cast p1, Landroid/widget/TextView;

    .line 160
    .line 161
    iput-object p1, p0, Lcom/djchany/iptv/ui/LoginActivity;->I:Landroid/widget/TextView;

    .line 162
    .line 163
    const p1, 0x7f0a0048

    .line 164
    .line 165
    .line 166
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 167
    .line 168
    .line 169
    move-result-object p1

    .line 170
    check-cast p1, Landroid/widget/Button;

    .line 171
    .line 172
    iput-object p1, p0, Lcom/djchany/iptv/ui/LoginActivity;->J:Landroid/widget/Button;

    .line 173
    .line 174
    const p1, 0x7f0a00dc

    .line 175
    .line 176
    .line 177
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 178
    .line 179
    .line 180
    move-result-object p1

    .line 181
    check-cast p1, Landroid/widget/ProgressBar;

    .line 182
    .line 183
    iput-object p1, p0, Lcom/djchany/iptv/ui/LoginActivity;->K:Landroid/widget/ProgressBar;

    .line 184
    .line 185
    invoke-virtual {p0, v4}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 186
    .line 187
    .line 188
    move-result-object p1

    .line 189
    check-cast p1, Landroid/widget/TextView;

    .line 190
    .line 191
    iput-object p1, p0, Lcom/djchany/iptv/ui/LoginActivity;->L:Landroid/widget/TextView;

    .line 192
    .line 193
    iget-object p1, p0, Lcom/djchany/iptv/ui/LoginActivity;->F:Landroid/widget/EditText;

    .line 194
    .line 195
    const-string v4, "etServer"

    .line 196
    .line 197
    if-eqz p1, :cond_e

    .line 198
    .line 199
    invoke-static {}, Ly2/l;->B()LD1/s;

    .line 200
    .line 201
    .line 202
    move-result-object v5

    .line 203
    if-eqz v5, :cond_3

    .line 204
    .line 205
    iget-object v5, v5, LD1/s;->b:Ljava/lang/String;

    .line 206
    .line 207
    if-nez v5, :cond_4

    .line 208
    .line 209
    :cond_3
    const-string v5, ""

    .line 210
    .line 211
    :cond_4
    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 212
    .line 213
    .line 214
    iget-object p1, p0, Lcom/djchany/iptv/ui/LoginActivity;->J:Landroid/widget/Button;

    .line 215
    .line 216
    const-string v5, "btnLogin"

    .line 217
    .line 218
    if-eqz p1, :cond_d

    .line 219
    .line 220
    new-instance v6, LE1/H;

    .line 221
    .line 222
    invoke-direct {v6, p0, v2}, LE1/H;-><init>(Lcom/djchany/iptv/ui/LoginActivity;I)V

    .line 223
    .line 224
    .line 225
    invoke-virtual {p1, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 226
    .line 227
    .line 228
    iget-object p1, p0, Lcom/djchany/iptv/ui/LoginActivity;->H:Landroid/widget/EditText;

    .line 229
    .line 230
    if-eqz p1, :cond_c

    .line 231
    .line 232
    new-instance v6, LE1/I;

    .line 233
    .line 234
    invoke-direct {v6, p0}, LE1/I;-><init>(Lcom/djchany/iptv/ui/LoginActivity;)V

    .line 235
    .line 236
    .line 237
    invoke-virtual {p1, v6}, Landroid/widget/TextView;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 238
    .line 239
    .line 240
    new-instance p1, LE1/n0;

    .line 241
    .line 242
    new-instance v6, LE1/p;

    .line 243
    .line 244
    invoke-direct {v6, v1}, LE1/p;-><init>(I)V

    .line 245
    .line 246
    .line 247
    const v7, 0x7f0d003c

    .line 248
    .line 249
    .line 250
    const v8, 0x3f866666    # 1.05f

    .line 251
    .line 252
    .line 253
    invoke-direct {p1, v7, v8, v6}, LE1/n0;-><init>(IFLY1/q;)V

    .line 254
    .line 255
    .line 256
    iput-object p1, p0, Lcom/djchany/iptv/ui/LoginActivity;->M:LE1/n0;

    .line 257
    .line 258
    new-instance v6, LE1/J;

    .line 259
    .line 260
    invoke-direct {v6, p0, v2}, LE1/J;-><init>(Lcom/djchany/iptv/ui/LoginActivity;I)V

    .line 261
    .line 262
    .line 263
    iput-object v6, p1, LE1/n0;->f:LY1/p;

    .line 264
    .line 265
    new-instance v6, LE1/J;

    .line 266
    .line 267
    invoke-direct {v6, p0, v0}, LE1/J;-><init>(Lcom/djchany/iptv/ui/LoginActivity;I)V

    .line 268
    .line 269
    .line 270
    iput-object v6, p1, LE1/n0;->g:LY1/p;

    .line 271
    .line 272
    const p1, 0x7f0a00e9

    .line 273
    .line 274
    .line 275
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 276
    .line 277
    .line 278
    move-result-object v6

    .line 279
    check-cast v6, Landroidx/recyclerview/widget/RecyclerView;

    .line 280
    .line 281
    new-instance v7, Landroidx/recyclerview/widget/LinearLayoutManager;

    .line 282
    .line 283
    invoke-direct {v7, v2}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(I)V

    .line 284
    .line 285
    .line 286
    invoke-virtual {v6, v7}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Lh1/F;)V

    .line 287
    .line 288
    .line 289
    iget-object v2, p0, Lcom/djchany/iptv/ui/LoginActivity;->M:LE1/n0;

    .line 290
    .line 291
    if-eqz v2, :cond_b

    .line 292
    .line 293
    invoke-virtual {v6, v2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Lh1/y;)V

    .line 294
    .line 295
    .line 296
    invoke-virtual {v6, v3}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Lh1/C;)V

    .line 297
    .line 298
    .line 299
    invoke-virtual {p0}, Lcom/djchany/iptv/ui/LoginActivity;->o()V

    .line 300
    .line 301
    .line 302
    iget-object v2, p0, Lcom/djchany/iptv/ui/LoginActivity;->J:Landroid/widget/Button;

    .line 303
    .line 304
    if-eqz v2, :cond_a

    .line 305
    .line 306
    const v5, 0x3f83d70a    # 1.03f

    .line 307
    .line 308
    .line 309
    invoke-static {v2, v5}, LE1/r0;->c(Landroid/view/View;F)V

    .line 310
    .line 311
    .line 312
    const v2, 0x7f0a0043

    .line 313
    .line 314
    .line 315
    invoke-virtual {p0, v2}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 316
    .line 317
    .line 318
    move-result-object v2

    .line 319
    check-cast v2, Landroid/widget/Button;

    .line 320
    .line 321
    invoke-static {v2}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 322
    .line 323
    .line 324
    invoke-static {v2, v5}, LE1/r0;->c(Landroid/view/View;F)V

    .line 325
    .line 326
    .line 327
    new-instance v5, LE1/H;

    .line 328
    .line 329
    invoke-direct {v5, p0, v0}, LE1/H;-><init>(Lcom/djchany/iptv/ui/LoginActivity;I)V

    .line 330
    .line 331
    .line 332
    invoke-virtual {v2, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 333
    .line 334
    .line 335
    invoke-static {}, Ly2/l;->E()Ljava/util/List;

    .line 336
    .line 337
    .line 338
    move-result-object v0

    .line 339
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 340
    .line 341
    .line 342
    move-result v0

    .line 343
    if-eqz v0, :cond_9

    .line 344
    .line 345
    iget-object p1, p0, Lcom/djchany/iptv/ui/LoginActivity;->F:Landroid/widget/EditText;

    .line 346
    .line 347
    if-eqz p1, :cond_8

    .line 348
    .line 349
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    .line 350
    .line 351
    .line 352
    move-result-object p1

    .line 353
    const-string v0, "getText(...)"

    .line 354
    .line 355
    invoke-static {p1, v0}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 356
    .line 357
    .line 358
    invoke-static {p1}, Lh2/g;->J0(Ljava/lang/CharSequence;)Z

    .line 359
    .line 360
    .line 361
    move-result p1

    .line 362
    if-eqz p1, :cond_6

    .line 363
    .line 364
    iget-object p1, p0, Lcom/djchany/iptv/ui/LoginActivity;->F:Landroid/widget/EditText;

    .line 365
    .line 366
    if-eqz p1, :cond_5

    .line 367
    .line 368
    goto :goto_0

    .line 369
    :cond_5
    invoke-static {v4}, LZ1/g;->h(Ljava/lang/String;)V

    .line 370
    .line 371
    .line 372
    throw v3

    .line 373
    :cond_6
    iget-object p1, p0, Lcom/djchany/iptv/ui/LoginActivity;->G:Landroid/widget/EditText;

    .line 374
    .line 375
    if-eqz p1, :cond_7

    .line 376
    .line 377
    :goto_0
    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    .line 378
    .line 379
    .line 380
    goto :goto_1

    .line 381
    :cond_7
    const-string p1, "etUser"

    .line 382
    .line 383
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 384
    .line 385
    .line 386
    throw v3

    .line 387
    :cond_8
    invoke-static {v4}, LZ1/g;->h(Ljava/lang/String;)V

    .line 388
    .line 389
    .line 390
    throw v3

    .line 391
    :cond_9
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 392
    .line 393
    .line 394
    move-result-object p1

    .line 395
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    .line 396
    .line 397
    new-instance v0, LE/x;

    .line 398
    .line 399
    invoke-direct {v0, v1, p0}, LE/x;-><init>(ILjava/lang/Object;)V

    .line 400
    .line 401
    .line 402
    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 403
    .line 404
    .line 405
    :goto_1
    return-void

    .line 406
    :cond_a
    invoke-static {v5}, LZ1/g;->h(Ljava/lang/String;)V

    .line 407
    .line 408
    .line 409
    throw v3

    .line 410
    :cond_b
    const-string p1, "profilesAdapter"

    .line 411
    .line 412
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 413
    .line 414
    .line 415
    throw v3

    .line 416
    :cond_c
    const-string p1, "etPass"

    .line 417
    .line 418
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 419
    .line 420
    .line 421
    throw v3

    .line 422
    :cond_d
    invoke-static {v5}, LZ1/g;->h(Ljava/lang/String;)V

    .line 423
    .line 424
    .line 425
    throw v3

    .line 426
    :cond_e
    invoke-static {v4}, LZ1/g;->h(Ljava/lang/String;)V

    .line 427
    .line 428
    .line 429
    throw v3

    .line 430
    :cond_f
    const-string p1, "sp"

    .line 431
    .line 432
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 433
    .line 434
    .line 435
    throw v3
.end method

.method public final p(Z)V
    .locals 4

    .line 1
    iput-boolean p1, p0, Lcom/djchany/iptv/ui/LoginActivity;->N:Z

    .line 2
    .line 3
    iget-object v0, p0, Lcom/djchany/iptv/ui/LoginActivity;->K:Landroid/widget/ProgressBar;

    .line 4
    .line 5
    const/4 v1, 0x0

    .line 6
    if-eqz v0, :cond_5

    .line 7
    .line 8
    const/16 v2, 0x8

    .line 9
    .line 10
    if-eqz p1, :cond_0

    .line 11
    .line 12
    const/4 v3, 0x0

    .line 13
    goto :goto_0

    .line 14
    :cond_0
    const/16 v3, 0x8

    .line 15
    .line 16
    :goto_0
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 17
    .line 18
    .line 19
    iget-object v0, p0, Lcom/djchany/iptv/ui/LoginActivity;->J:Landroid/widget/Button;

    .line 20
    .line 21
    if-eqz v0, :cond_4

    .line 22
    .line 23
    if-eqz p1, :cond_1

    .line 24
    .line 25
    const-string v3, ""

    .line 26
    .line 27
    goto :goto_1

    .line 28
    :cond_1
    const-string v3, "Entrar"

    .line 29
    .line 30
    :goto_1
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 31
    .line 32
    .line 33
    if-eqz p1, :cond_3

    .line 34
    .line 35
    iget-object p1, p0, Lcom/djchany/iptv/ui/LoginActivity;->I:Landroid/widget/TextView;

    .line 36
    .line 37
    if-eqz p1, :cond_2

    .line 38
    .line 39
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 40
    .line 41
    .line 42
    goto :goto_2

    .line 43
    :cond_2
    const-string p1, "tvError"

    .line 44
    .line 45
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    throw v1

    .line 49
    :cond_3
    :goto_2
    return-void

    .line 50
    :cond_4
    const-string p1, "btnLogin"

    .line 51
    .line 52
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    throw v1

    .line 56
    :cond_5
    const-string p1, "progress"

    .line 57
    .line 58
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 59
    .line 60
    .line 61
    throw v1
.end method

.method public final q(Ljava/lang/String;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/djchany/iptv/ui/LoginActivity;->I:Landroid/widget/TextView;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const-string v2, "tvError"

    .line 5
    .line 6
    if-eqz v0, :cond_1

    .line 7
    .line 8
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 9
    .line 10
    .line 11
    iget-object p1, p0, Lcom/djchany/iptv/ui/LoginActivity;->I:Landroid/widget/TextView;

    .line 12
    .line 13
    if-eqz p1, :cond_0

    .line 14
    .line 15
    const/4 v0, 0x0

    .line 16
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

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
