.class public final Lcom/djchany/iptv/ui/SearchActivity;
.super Lh/l;
.source "SourceFile"


# static fields
.field public static final synthetic O:I


# instance fields
.field public E:Z

.field public F:Landroid/widget/EditText;

.field public G:Landroid/widget/TextView;

.field public H:LE1/n0;

.field public I:LE1/n0;

.field public J:LE1/n0;

.field public final K:LM1/h;

.field public L:Ljava/util/ArrayList;

.field public M:Ljava/util/ArrayList;

.field public N:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Lh/l;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, LE1/d;

    .line 5
    .line 6
    const/4 v1, 0x1

    .line 7
    invoke-direct {v0, v1, p0}, LE1/d;-><init>(ILjava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    new-instance v1, LM1/h;

    .line 11
    .line 12
    invoke-direct {v1, v0}, LM1/h;-><init>(LY1/a;)V

    .line 13
    .line 14
    .line 15
    iput-object v1, p0, Lcom/djchany/iptv/ui/SearchActivity;->K:LM1/h;

    .line 16
    .line 17
    return-void
.end method

.method public static final n(Lcom/djchany/iptv/ui/SearchActivity;LS1/h;)Ljava/lang/Object;
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/djchany/iptv/ui/SearchActivity;->L:Ljava/util/ArrayList;

    .line 2
    .line 3
    sget-object v1, LM1/k;->a:LM1/k;

    .line 4
    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    iget-object v0, p0, Lcom/djchany/iptv/ui/SearchActivity;->M:Ljava/util/ArrayList;

    .line 8
    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    iget-object v0, p0, Lcom/djchany/iptv/ui/SearchActivity;->N:Ljava/util/ArrayList;

    .line 12
    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    goto :goto_1

    .line 16
    :cond_0
    sget-object v0, Li2/C;->a:Lo2/e;

    .line 17
    .line 18
    new-instance v2, LE1/U;

    .line 19
    .line 20
    const/4 v3, 0x0

    .line 21
    invoke-direct {v2, p0, v3}, LE1/U;-><init>(Lcom/djchany/iptv/ui/SearchActivity;LQ1/d;)V

    .line 22
    .line 23
    .line 24
    invoke-static {v0, v2, p1}, Li2/u;->r(LQ1/i;LY1/p;LQ1/d;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    sget-object p1, LR1/a;->g:LR1/a;

    .line 29
    .line 30
    if-ne p0, p1, :cond_1

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_1
    move-object p0, v1

    .line 34
    :goto_0
    if-ne p0, p1, :cond_2

    .line 35
    .line 36
    move-object v1, p0

    .line 37
    :cond_2
    :goto_1
    return-object v1
.end method


# virtual methods
.method public final o(ILjava/lang/String;)V
    .locals 0

    .line 1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    invoke-static {p2, p1}, Ly2/l;->o0(Ljava/lang/String;Ljava/lang/Integer;)Z

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    if-eqz p1, :cond_0

    .line 10
    .line 11
    const-string p1, "\u2605 Agregado a favoritos"

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    const-string p1, "Quitado de favoritos"

    .line 15
    .line 16
    :goto_0
    invoke-static {p0, p1}, LE1/r0;->h(Landroid/content/Context;Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    iget-boolean p1, p0, Lcom/djchany/iptv/ui/SearchActivity;->E:Z

    .line 20
    .line 21
    if-eqz p1, :cond_1

    .line 22
    .line 23
    invoke-virtual {p0}, Lcom/djchany/iptv/ui/SearchActivity;->r()V

    .line 24
    .line 25
    .line 26
    :cond_1
    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 7

    .line 1
    const/4 v0, 0x3

    .line 2
    const/4 v1, 0x0

    .line 3
    const/4 v2, 0x4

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
    if-eqz p1, :cond_b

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
    const-string v4, "mobile"

    .line 19
    .line 20
    invoke-static {p1, v4}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 21
    .line 22
    .line 23
    move-result p1

    .line 24
    if-eqz p1, :cond_0

    .line 25
    .line 26
    const/4 p1, 0x7

    .line 27
    goto :goto_0

    .line 28
    :cond_0
    const/4 p1, 0x6

    .line 29
    :goto_0
    invoke-virtual {p0, p1}, Landroid/app/Activity;->setRequestedOrientation(I)V

    .line 30
    .line 31
    .line 32
    sget-object p1, LD1/F;->a:LD1/F;

    .line 33
    .line 34
    sget-object p1, LD1/F;->b:LB/g;

    .line 35
    .line 36
    if-nez p1, :cond_1

    .line 37
    .line 38
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 39
    .line 40
    .line 41
    return-void

    .line 42
    :cond_1
    const p1, 0x7f0d0023

    .line 43
    .line 44
    .line 45
    invoke-virtual {p0, p1}, Lh/l;->setContentView(I)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    const-string v4, "favorites"

    .line 53
    .line 54
    invoke-virtual {p1, v4, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    .line 55
    .line 56
    .line 57
    move-result p1

    .line 58
    iput-boolean p1, p0, Lcom/djchany/iptv/ui/SearchActivity;->E:Z

    .line 59
    .line 60
    const p1, 0x7f0a0067

    .line 61
    .line 62
    .line 63
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 64
    .line 65
    .line 66
    move-result-object p1

    .line 67
    check-cast p1, Landroid/widget/EditText;

    .line 68
    .line 69
    iput-object p1, p0, Lcom/djchany/iptv/ui/SearchActivity;->F:Landroid/widget/EditText;

    .line 70
    .line 71
    const p1, 0x7f0a0155

    .line 72
    .line 73
    .line 74
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 75
    .line 76
    .line 77
    move-result-object p1

    .line 78
    check-cast p1, Landroid/widget/TextView;

    .line 79
    .line 80
    iput-object p1, p0, Lcom/djchany/iptv/ui/SearchActivity;->G:Landroid/widget/TextView;

    .line 81
    .line 82
    const p1, 0x7f0a0157

    .line 83
    .line 84
    .line 85
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 86
    .line 87
    .line 88
    move-result-object p1

    .line 89
    check-cast p1, Landroid/widget/TextView;

    .line 90
    .line 91
    iget-boolean v4, p0, Lcom/djchany/iptv/ui/SearchActivity;->E:Z

    .line 92
    .line 93
    if-eqz v4, :cond_2

    .line 94
    .line 95
    const-string v4, "\u2605 Mis favoritos"

    .line 96
    .line 97
    goto :goto_1

    .line 98
    :cond_2
    const-string v4, "Buscar"

    .line 99
    .line 100
    :goto_1
    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 101
    .line 102
    .line 103
    new-instance p1, LE1/n0;

    .line 104
    .line 105
    new-instance v4, LE1/p;

    .line 106
    .line 107
    invoke-direct {v4, v0}, LE1/p;-><init>(I)V

    .line 108
    .line 109
    .line 110
    const v5, 0x7f0d0037

    .line 111
    .line 112
    .line 113
    const v6, 0x3f8a3d71    # 1.08f

    .line 114
    .line 115
    .line 116
    invoke-direct {p1, v5, v6, v4}, LE1/n0;-><init>(IFLY1/q;)V

    .line 117
    .line 118
    .line 119
    iput-object p1, p0, Lcom/djchany/iptv/ui/SearchActivity;->H:LE1/n0;

    .line 120
    .line 121
    new-instance v4, LE1/P;

    .line 122
    .line 123
    invoke-direct {v4, p0, v1}, LE1/P;-><init>(Lcom/djchany/iptv/ui/SearchActivity;I)V

    .line 124
    .line 125
    .line 126
    iput-object v4, p1, LE1/n0;->f:LY1/p;

    .line 127
    .line 128
    new-instance v1, LE1/P;

    .line 129
    .line 130
    const/4 v4, 0x1

    .line 131
    invoke-direct {v1, p0, v4}, LE1/P;-><init>(Lcom/djchany/iptv/ui/SearchActivity;I)V

    .line 132
    .line 133
    .line 134
    iput-object v1, p1, LE1/n0;->g:LY1/p;

    .line 135
    .line 136
    new-instance p1, LE1/n0;

    .line 137
    .line 138
    new-instance v1, LE1/p;

    .line 139
    .line 140
    invoke-direct {v1, v2}, LE1/p;-><init>(I)V

    .line 141
    .line 142
    .line 143
    const v4, 0x7f0d003b

    .line 144
    .line 145
    .line 146
    invoke-direct {p1, v4, v6, v1}, LE1/n0;-><init>(IFLY1/q;)V

    .line 147
    .line 148
    .line 149
    iput-object p1, p0, Lcom/djchany/iptv/ui/SearchActivity;->I:LE1/n0;

    .line 150
    .line 151
    new-instance v1, LE1/P;

    .line 152
    .line 153
    const/4 v5, 0x2

    .line 154
    invoke-direct {v1, p0, v5}, LE1/P;-><init>(Lcom/djchany/iptv/ui/SearchActivity;I)V

    .line 155
    .line 156
    .line 157
    iput-object v1, p1, LE1/n0;->f:LY1/p;

    .line 158
    .line 159
    new-instance v1, LE1/P;

    .line 160
    .line 161
    invoke-direct {v1, p0, v0}, LE1/P;-><init>(Lcom/djchany/iptv/ui/SearchActivity;I)V

    .line 162
    .line 163
    .line 164
    iput-object v1, p1, LE1/n0;->g:LY1/p;

    .line 165
    .line 166
    new-instance p1, LE1/n0;

    .line 167
    .line 168
    new-instance v0, LE1/p;

    .line 169
    .line 170
    invoke-direct {v0, v2}, LE1/p;-><init>(I)V

    .line 171
    .line 172
    .line 173
    invoke-direct {p1, v4, v6, v0}, LE1/n0;-><init>(IFLY1/q;)V

    .line 174
    .line 175
    .line 176
    iput-object p1, p0, Lcom/djchany/iptv/ui/SearchActivity;->J:LE1/n0;

    .line 177
    .line 178
    new-instance v0, LE1/P;

    .line 179
    .line 180
    invoke-direct {v0, p0, v2}, LE1/P;-><init>(Lcom/djchany/iptv/ui/SearchActivity;I)V

    .line 181
    .line 182
    .line 183
    iput-object v0, p1, LE1/n0;->f:LY1/p;

    .line 184
    .line 185
    new-instance v0, LE1/P;

    .line 186
    .line 187
    const/4 v1, 0x5

    .line 188
    invoke-direct {v0, p0, v1}, LE1/P;-><init>(Lcom/djchany/iptv/ui/SearchActivity;I)V

    .line 189
    .line 190
    .line 191
    iput-object v0, p1, LE1/n0;->g:LY1/p;

    .line 192
    .line 193
    iget-object p1, p0, Lcom/djchany/iptv/ui/SearchActivity;->H:LE1/n0;

    .line 194
    .line 195
    if-eqz p1, :cond_a

    .line 196
    .line 197
    const v0, 0x7f0a00e8

    .line 198
    .line 199
    .line 200
    invoke-virtual {p0, v0, p1}, Lcom/djchany/iptv/ui/SearchActivity;->p(ILE1/n0;)V

    .line 201
    .line 202
    .line 203
    iget-object p1, p0, Lcom/djchany/iptv/ui/SearchActivity;->I:LE1/n0;

    .line 204
    .line 205
    if-eqz p1, :cond_9

    .line 206
    .line 207
    const v0, 0x7f0a00ef

    .line 208
    .line 209
    .line 210
    invoke-virtual {p0, v0, p1}, Lcom/djchany/iptv/ui/SearchActivity;->p(ILE1/n0;)V

    .line 211
    .line 212
    .line 213
    iget-object p1, p0, Lcom/djchany/iptv/ui/SearchActivity;->J:LE1/n0;

    .line 214
    .line 215
    if-eqz p1, :cond_8

    .line 216
    .line 217
    const v0, 0x7f0a00ed

    .line 218
    .line 219
    .line 220
    invoke-virtual {p0, v0, p1}, Lcom/djchany/iptv/ui/SearchActivity;->p(ILE1/n0;)V

    .line 221
    .line 222
    .line 223
    iget-boolean p1, p0, Lcom/djchany/iptv/ui/SearchActivity;->E:Z

    .line 224
    .line 225
    const-string v0, "etQuery"

    .line 226
    .line 227
    if-eqz p1, :cond_4

    .line 228
    .line 229
    iget-object p1, p0, Lcom/djchany/iptv/ui/SearchActivity;->F:Landroid/widget/EditText;

    .line 230
    .line 231
    if-eqz p1, :cond_3

    .line 232
    .line 233
    const/16 v0, 0x8

    .line 234
    .line 235
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 236
    .line 237
    .line 238
    goto :goto_2

    .line 239
    :cond_3
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 240
    .line 241
    .line 242
    throw v3

    .line 243
    :cond_4
    iget-object p1, p0, Lcom/djchany/iptv/ui/SearchActivity;->F:Landroid/widget/EditText;

    .line 244
    .line 245
    if-eqz p1, :cond_7

    .line 246
    .line 247
    new-instance v1, LE1/V;

    .line 248
    .line 249
    invoke-direct {v1, p0}, LE1/V;-><init>(Lcom/djchany/iptv/ui/SearchActivity;)V

    .line 250
    .line 251
    .line 252
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 253
    .line 254
    .line 255
    iget-object p1, p0, Lcom/djchany/iptv/ui/SearchActivity;->F:Landroid/widget/EditText;

    .line 256
    .line 257
    if-eqz p1, :cond_6

    .line 258
    .line 259
    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    .line 260
    .line 261
    .line 262
    iget-object p1, p0, Lcom/djchany/iptv/ui/SearchActivity;->G:Landroid/widget/TextView;

    .line 263
    .line 264
    if-eqz p1, :cond_5

    .line 265
    .line 266
    const-string v0, "Escribe al menos 2 letras"

    .line 267
    .line 268
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 269
    .line 270
    .line 271
    :goto_2
    return-void

    .line 272
    :cond_5
    const-string p1, "tvStatus"

    .line 273
    .line 274
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 275
    .line 276
    .line 277
    throw v3

    .line 278
    :cond_6
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 279
    .line 280
    .line 281
    throw v3

    .line 282
    :cond_7
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 283
    .line 284
    .line 285
    throw v3

    .line 286
    :cond_8
    const-string p1, "seriesAdapter"

    .line 287
    .line 288
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 289
    .line 290
    .line 291
    throw v3

    .line 292
    :cond_9
    const-string p1, "vodAdapter"

    .line 293
    .line 294
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 295
    .line 296
    .line 297
    throw v3

    .line 298
    :cond_a
    const-string p1, "liveAdapter"

    .line 299
    .line 300
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 301
    .line 302
    .line 303
    throw v3

    .line 304
    :cond_b
    const-string p1, "sp"

    .line 305
    .line 306
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 307
    .line 308
    .line 309
    throw v3
.end method

.method public final onResume()V
    .locals 1

    .line 1
    invoke-super {p0}, Lh/l;->onResume()V

    .line 2
    .line 3
    .line 4
    iget-boolean v0, p0, Lcom/djchany/iptv/ui/SearchActivity;->E:Z

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    iget-object v0, p0, Lcom/djchany/iptv/ui/SearchActivity;->H:LE1/n0;

    .line 9
    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    invoke-virtual {p0}, Lcom/djchany/iptv/ui/SearchActivity;->r()V

    .line 13
    .line 14
    .line 15
    :cond_0
    return-void
.end method

.method public final p(ILE1/n0;)V
    .locals 2

    .line 1
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    .line 6
    .line 7
    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    invoke-direct {v0, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(I)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Lh1/F;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Lh1/y;)V

    .line 17
    .line 18
    .line 19
    const/4 p2, 0x0

    .line 20
    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Lh1/C;)V

    .line 21
    .line 22
    .line 23
    return-void
.end method

.method public final q(Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/djchany/iptv/ui/SearchActivity;->H:LE1/n0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_5

    .line 5
    .line 6
    invoke-virtual {v0, p1}, LE1/n0;->f(Ljava/util/List;)V

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Lcom/djchany/iptv/ui/SearchActivity;->I:LE1/n0;

    .line 10
    .line 11
    if-eqz v0, :cond_4

    .line 12
    .line 13
    invoke-virtual {v0, p2}, LE1/n0;->f(Ljava/util/List;)V

    .line 14
    .line 15
    .line 16
    iget-object v0, p0, Lcom/djchany/iptv/ui/SearchActivity;->J:LE1/n0;

    .line 17
    .line 18
    if-eqz v0, :cond_3

    .line 19
    .line 20
    invoke-virtual {v0, p3}, LE1/n0;->f(Ljava/util/List;)V

    .line 21
    .line 22
    .line 23
    const v0, 0x7f0a013e

    .line 24
    .line 25
    .line 26
    invoke-virtual {p0, v0}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 31
    .line 32
    .line 33
    move-result p1

    .line 34
    const/4 v1, 0x0

    .line 35
    const/16 v2, 0x8

    .line 36
    .line 37
    if-eqz p1, :cond_0

    .line 38
    .line 39
    const/16 p1, 0x8

    .line 40
    .line 41
    goto :goto_0

    .line 42
    :cond_0
    const/4 p1, 0x0

    .line 43
    :goto_0
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 44
    .line 45
    .line 46
    const p1, 0x7f0a015a

    .line 47
    .line 48
    .line 49
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 50
    .line 51
    .line 52
    move-result-object p1

    .line 53
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    .line 54
    .line 55
    .line 56
    move-result p2

    .line 57
    if-eqz p2, :cond_1

    .line 58
    .line 59
    const/16 p2, 0x8

    .line 60
    .line 61
    goto :goto_1

    .line 62
    :cond_1
    const/4 p2, 0x0

    .line 63
    :goto_1
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 64
    .line 65
    .line 66
    const p1, 0x7f0a0153

    .line 67
    .line 68
    .line 69
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 70
    .line 71
    .line 72
    move-result-object p1

    .line 73
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    .line 74
    .line 75
    .line 76
    move-result p2

    .line 77
    if-eqz p2, :cond_2

    .line 78
    .line 79
    const/16 v1, 0x8

    .line 80
    .line 81
    :cond_2
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 82
    .line 83
    .line 84
    return-void

    .line 85
    :cond_3
    const-string p1, "seriesAdapter"

    .line 86
    .line 87
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 88
    .line 89
    .line 90
    throw v1

    .line 91
    :cond_4
    const-string p1, "vodAdapter"

    .line 92
    .line 93
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 94
    .line 95
    .line 96
    throw v1

    .line 97
    :cond_5
    const-string p1, "liveAdapter"

    .line 98
    .line 99
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 100
    .line 101
    .line 102
    throw v1
.end method

.method public final r()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/djchany/iptv/ui/SearchActivity;->G:Landroid/widget/TextView;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    const-string v2, "Cargando\u2026"

    .line 7
    .line 8
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 9
    .line 10
    .line 11
    invoke-static {p0}, Landroidx/lifecycle/H;->d(Landroidx/lifecycle/u;)Landroidx/lifecycle/p;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    new-instance v2, LE1/Y;

    .line 16
    .line 17
    invoke-direct {v2, p0, v1}, LE1/Y;-><init>(Lcom/djchany/iptv/ui/SearchActivity;LQ1/d;)V

    .line 18
    .line 19
    .line 20
    const/4 v3, 0x3

    .line 21
    invoke-static {v0, v1, v2, v3}, Li2/u;->l(Li2/r;Lj2/c;LY1/p;I)Li2/f0;

    .line 22
    .line 23
    .line 24
    return-void

    .line 25
    :cond_0
    const-string v0, "tvStatus"

    .line 26
    .line 27
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    throw v1
.end method
