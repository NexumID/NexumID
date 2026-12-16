.class public final Lcom/djchany/iptv/ui/SeriesDetailActivity;
.super Lh/l;
.source "SourceFile"


# static fields
.field public static final synthetic P:I


# instance fields
.field public E:I

.field public F:Ljava/lang/String;

.field public G:Ljava/lang/String;

.field public H:LD1/G;

.field public I:I

.field public J:Landroid/widget/Button;

.field public K:Landroid/widget/Button;

.field public L:Landroidx/recyclerview/widget/RecyclerView;

.field public M:Landroidx/recyclerview/widget/RecyclerView;

.field public N:LE1/n0;

.field public O:LE1/n0;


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

.method public static n(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1
    const-string v0, "(?i)s\\d{1,2}\\s*e\\d{1,3}\\s*[-\u2013:]?\\s*(.*)$"

    .line 2
    .line 3
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const-string v1, "compile(...)"

    .line 8
    .line 9
    invoke-static {v0, v1}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    const-string v1, "input"

    .line 13
    .line 14
    invoke-static {p0, v1}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    const-string v1, "matcher(...)"

    .line 22
    .line 23
    invoke-static {v0, v1}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    const/4 v1, 0x0

    .line 27
    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->find(I)Z

    .line 28
    .line 29
    .line 30
    move-result v1

    .line 31
    const/4 v2, 0x0

    .line 32
    if-nez v1, :cond_0

    .line 33
    .line 34
    move-object v1, v2

    .line 35
    goto :goto_0

    .line 36
    :cond_0
    new-instance v1, LB/c;

    .line 37
    .line 38
    invoke-direct {v1, v0, p0}, LB/c;-><init>(Ljava/util/regex/Matcher;Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    :goto_0
    if-eqz v1, :cond_2

    .line 42
    .line 43
    iget-object v0, v1, LB/c;->i:Ljava/lang/Object;

    .line 44
    .line 45
    check-cast v0, Lh2/d;

    .line 46
    .line 47
    if-nez v0, :cond_1

    .line 48
    .line 49
    new-instance v0, Lh2/d;

    .line 50
    .line 51
    invoke-direct {v0, v1}, Lh2/d;-><init>(LB/c;)V

    .line 52
    .line 53
    .line 54
    iput-object v0, v1, LB/c;->i:Ljava/lang/Object;

    .line 55
    .line 56
    :cond_1
    iget-object v0, v1, LB/c;->i:Ljava/lang/Object;

    .line 57
    .line 58
    check-cast v0, Lh2/d;

    .line 59
    .line 60
    invoke-static {v0}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 61
    .line 62
    .line 63
    const/4 v1, 0x1

    .line 64
    invoke-static {v1, v0}, LN1/i;->B0(ILjava/util/List;)Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    move-result-object v0

    .line 68
    check-cast v0, Ljava/lang/String;

    .line 69
    .line 70
    if-eqz v0, :cond_2

    .line 71
    .line 72
    invoke-static {v0}, Lh2/g;->X0(Ljava/lang/String;)Ljava/lang/CharSequence;

    .line 73
    .line 74
    .line 75
    move-result-object v0

    .line 76
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object v2

    .line 80
    :cond_2
    if-eqz v2, :cond_4

    .line 81
    .line 82
    invoke-static {v2}, Lh2/g;->J0(Ljava/lang/CharSequence;)Z

    .line 83
    .line 84
    .line 85
    move-result v0

    .line 86
    if-eqz v0, :cond_3

    .line 87
    .line 88
    goto :goto_1

    .line 89
    :cond_3
    move-object p0, v2

    .line 90
    :cond_4
    :goto_1
    return-object p0
.end method


# virtual methods
.method public final o()LD1/t;
    .locals 5

    .line 1
    invoke-static {}, Ly2/l;->W()Ljava/util/List;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    if-eqz v1, :cond_1

    .line 14
    .line 15
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    move-object v2, v1

    .line 20
    check-cast v2, LD1/t;

    .line 21
    .line 22
    iget-object v3, v2, LD1/t;->b:Ljava/lang/String;

    .line 23
    .line 24
    const-string v4, "ep"

    .line 25
    .line 26
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    move-result v3

    .line 30
    if-eqz v3, :cond_0

    .line 31
    .line 32
    iget v3, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->E:I

    .line 33
    .line 34
    iget v2, v2, LD1/t;->j:I

    .line 35
    .line 36
    if-ne v2, v3, :cond_0

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_1
    const/4 v1, 0x0

    .line 40
    :goto_0
    check-cast v1, LD1/t;

    .line 41
    .line 42
    return-object v1
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 7

    .line 1
    const/4 v0, 0x2

    .line 2
    const/4 v1, 0x1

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
    if-eqz p1, :cond_11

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
    const p1, 0x7f0d0024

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
    const-string v4, "id"

    .line 53
    .line 54
    invoke-virtual {p1, v4, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    .line 55
    .line 56
    .line 57
    move-result p1

    .line 58
    iput p1, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->E:I

    .line 59
    .line 60
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 61
    .line 62
    .line 63
    move-result-object p1

    .line 64
    const-string v4, "name"

    .line 65
    .line 66
    invoke-virtual {p1, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object p1

    .line 70
    if-nez p1, :cond_2

    .line 71
    .line 72
    const-string p1, ""

    .line 73
    .line 74
    :cond_2
    iput-object p1, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->F:Ljava/lang/String;

    .line 75
    .line 76
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 77
    .line 78
    .line 79
    move-result-object p1

    .line 80
    const-string v5, "image"

    .line 81
    .line 82
    invoke-virtual {p1, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 83
    .line 84
    .line 85
    move-result-object p1

    .line 86
    iput-object p1, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->G:Ljava/lang/String;

    .line 87
    .line 88
    const p1, 0x7f0a0045

    .line 89
    .line 90
    .line 91
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 92
    .line 93
    .line 94
    move-result-object p1

    .line 95
    check-cast p1, Landroid/widget/Button;

    .line 96
    .line 97
    iput-object p1, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->J:Landroid/widget/Button;

    .line 98
    .line 99
    const p1, 0x7f0a0047

    .line 100
    .line 101
    .line 102
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 103
    .line 104
    .line 105
    move-result-object p1

    .line 106
    check-cast p1, Landroid/widget/Button;

    .line 107
    .line 108
    iput-object p1, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->K:Landroid/widget/Button;

    .line 109
    .line 110
    const p1, 0x7f0a00ec

    .line 111
    .line 112
    .line 113
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 114
    .line 115
    .line 116
    move-result-object p1

    .line 117
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    .line 118
    .line 119
    iput-object p1, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->L:Landroidx/recyclerview/widget/RecyclerView;

    .line 120
    .line 121
    const p1, 0x7f0a00e6

    .line 122
    .line 123
    .line 124
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 125
    .line 126
    .line 127
    move-result-object p1

    .line 128
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    .line 129
    .line 130
    iput-object p1, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->M:Landroidx/recyclerview/widget/RecyclerView;

    .line 131
    .line 132
    const p1, 0x7f0a0141

    .line 133
    .line 134
    .line 135
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 136
    .line 137
    .line 138
    move-result-object p1

    .line 139
    check-cast p1, Landroid/widget/TextView;

    .line 140
    .line 141
    iget-object v5, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->F:Ljava/lang/String;

    .line 142
    .line 143
    if-eqz v5, :cond_10

    .line 144
    .line 145
    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 146
    .line 147
    .line 148
    const p1, 0x7f0a00b0

    .line 149
    .line 150
    .line 151
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 152
    .line 153
    .line 154
    move-result-object p1

    .line 155
    const-string v4, "findViewById(...)"

    .line 156
    .line 157
    invoke-static {p1, v4}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 158
    .line 159
    .line 160
    check-cast p1, Landroid/widget/ImageView;

    .line 161
    .line 162
    iget-object v4, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->G:Ljava/lang/String;

    .line 163
    .line 164
    const v5, 0x7f0800c2

    .line 165
    .line 166
    .line 167
    invoke-static {p1, v4, v5}, LE1/r0;->d(Landroid/widget/ImageView;Ljava/lang/String;I)V

    .line 168
    .line 169
    .line 170
    iget-object p1, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->K:Landroid/widget/Button;

    .line 171
    .line 172
    const-string v4, "btnFav"

    .line 173
    .line 174
    if-eqz p1, :cond_f

    .line 175
    .line 176
    new-instance v5, LE1/Z;

    .line 177
    .line 178
    invoke-direct {v5, p0, v2}, LE1/Z;-><init>(Lcom/djchany/iptv/ui/SeriesDetailActivity;I)V

    .line 179
    .line 180
    .line 181
    invoke-virtual {p1, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 182
    .line 183
    .line 184
    iget-object p1, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->J:Landroid/widget/Button;

    .line 185
    .line 186
    const-string v5, "btnContinue"

    .line 187
    .line 188
    if-eqz p1, :cond_e

    .line 189
    .line 190
    new-instance v6, LE1/Z;

    .line 191
    .line 192
    invoke-direct {v6, p0, v1}, LE1/Z;-><init>(Lcom/djchany/iptv/ui/SeriesDetailActivity;I)V

    .line 193
    .line 194
    .line 195
    invoke-virtual {p1, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 196
    .line 197
    .line 198
    iget-object p1, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->J:Landroid/widget/Button;

    .line 199
    .line 200
    if-eqz p1, :cond_d

    .line 201
    .line 202
    iget-object v5, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->K:Landroid/widget/Button;

    .line 203
    .line 204
    if-eqz v5, :cond_c

    .line 205
    .line 206
    new-array v4, v0, [Landroid/widget/Button;

    .line 207
    .line 208
    aput-object p1, v4, v2

    .line 209
    .line 210
    aput-object v5, v4, v1

    .line 211
    .line 212
    invoke-static {v4}, LN1/j;->s0([Ljava/lang/Object;)Ljava/util/List;

    .line 213
    .line 214
    .line 215
    move-result-object p1

    .line 216
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 217
    .line 218
    .line 219
    move-result-object p1

    .line 220
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 221
    .line 222
    .line 223
    move-result v4

    .line 224
    if-eqz v4, :cond_3

    .line 225
    .line 226
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 227
    .line 228
    .line 229
    move-result-object v4

    .line 230
    check-cast v4, Landroid/widget/Button;

    .line 231
    .line 232
    const v5, 0x3f851eb8    # 1.04f

    .line 233
    .line 234
    .line 235
    invoke-static {v4, v5}, LE1/r0;->c(Landroid/view/View;F)V

    .line 236
    .line 237
    .line 238
    goto :goto_1

    .line 239
    :cond_3
    invoke-virtual {p0}, Lcom/djchany/iptv/ui/SeriesDetailActivity;->s()V

    .line 240
    .line 241
    .line 242
    new-instance p1, LE1/n0;

    .line 243
    .line 244
    new-instance v4, LE1/a0;

    .line 245
    .line 246
    invoke-direct {v4, p0, v2}, LE1/a0;-><init>(Lcom/djchany/iptv/ui/SeriesDetailActivity;I)V

    .line 247
    .line 248
    .line 249
    const v5, 0x7f0d003d

    .line 250
    .line 251
    .line 252
    const/high16 v6, 0x3f800000    # 1.0f

    .line 253
    .line 254
    invoke-direct {p1, v5, v6, v4}, LE1/n0;-><init>(IFLY1/q;)V

    .line 255
    .line 256
    .line 257
    iput-object p1, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->N:LE1/n0;

    .line 258
    .line 259
    new-instance v4, LE1/b0;

    .line 260
    .line 261
    invoke-direct {v4, p0, v2}, LE1/b0;-><init>(Lcom/djchany/iptv/ui/SeriesDetailActivity;I)V

    .line 262
    .line 263
    .line 264
    iput-object v4, p1, LE1/n0;->h:LY1/p;

    .line 265
    .line 266
    new-instance v4, LE1/b0;

    .line 267
    .line 268
    invoke-direct {v4, p0, v1}, LE1/b0;-><init>(Lcom/djchany/iptv/ui/SeriesDetailActivity;I)V

    .line 269
    .line 270
    .line 271
    iput-object v4, p1, LE1/n0;->f:LY1/p;

    .line 272
    .line 273
    iget-object p1, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->L:Landroidx/recyclerview/widget/RecyclerView;

    .line 274
    .line 275
    const-string v4, "rvSeasons"

    .line 276
    .line 277
    if-eqz p1, :cond_b

    .line 278
    .line 279
    new-instance v5, Landroidx/recyclerview/widget/LinearLayoutManager;

    .line 280
    .line 281
    invoke-direct {v5, v2}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(I)V

    .line 282
    .line 283
    .line 284
    invoke-virtual {p1, v5}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Lh1/F;)V

    .line 285
    .line 286
    .line 287
    iget-object p1, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->L:Landroidx/recyclerview/widget/RecyclerView;

    .line 288
    .line 289
    if-eqz p1, :cond_a

    .line 290
    .line 291
    iget-object v5, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->N:LE1/n0;

    .line 292
    .line 293
    if-eqz v5, :cond_9

    .line 294
    .line 295
    invoke-virtual {p1, v5}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Lh1/y;)V

    .line 296
    .line 297
    .line 298
    iget-object p1, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->L:Landroidx/recyclerview/widget/RecyclerView;

    .line 299
    .line 300
    if-eqz p1, :cond_8

    .line 301
    .line 302
    invoke-virtual {p1, v3}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Lh1/C;)V

    .line 303
    .line 304
    .line 305
    new-instance p1, LE1/n0;

    .line 306
    .line 307
    new-instance v4, LE1/a0;

    .line 308
    .line 309
    invoke-direct {v4, p0, v1}, LE1/a0;-><init>(Lcom/djchany/iptv/ui/SeriesDetailActivity;I)V

    .line 310
    .line 311
    .line 312
    const v5, 0x7f0d0039

    .line 313
    .line 314
    .line 315
    invoke-direct {p1, v5, v6, v4}, LE1/n0;-><init>(IFLY1/q;)V

    .line 316
    .line 317
    .line 318
    iput-object p1, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->O:LE1/n0;

    .line 319
    .line 320
    new-instance v4, LE1/b0;

    .line 321
    .line 322
    invoke-direct {v4, p0, v0}, LE1/b0;-><init>(Lcom/djchany/iptv/ui/SeriesDetailActivity;I)V

    .line 323
    .line 324
    .line 325
    iput-object v4, p1, LE1/n0;->f:LY1/p;

    .line 326
    .line 327
    iget-object p1, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->M:Landroidx/recyclerview/widget/RecyclerView;

    .line 328
    .line 329
    const-string v0, "rvEpisodes"

    .line 330
    .line 331
    if-eqz p1, :cond_7

    .line 332
    .line 333
    new-instance v4, Landroidx/recyclerview/widget/LinearLayoutManager;

    .line 334
    .line 335
    invoke-direct {v4, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(I)V

    .line 336
    .line 337
    .line 338
    invoke-virtual {p1, v4}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Lh1/F;)V

    .line 339
    .line 340
    .line 341
    iget-object p1, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->M:Landroidx/recyclerview/widget/RecyclerView;

    .line 342
    .line 343
    if-eqz p1, :cond_6

    .line 344
    .line 345
    iget-object v1, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->O:LE1/n0;

    .line 346
    .line 347
    if-eqz v1, :cond_5

    .line 348
    .line 349
    invoke-virtual {p1, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Lh1/y;)V

    .line 350
    .line 351
    .line 352
    iget-object p1, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->M:Landroidx/recyclerview/widget/RecyclerView;

    .line 353
    .line 354
    if-eqz p1, :cond_4

    .line 355
    .line 356
    invoke-virtual {p1, v3}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Lh1/C;)V

    .line 357
    .line 358
    .line 359
    const p1, 0x7f0a00d2

    .line 360
    .line 361
    .line 362
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 363
    .line 364
    .line 365
    move-result-object p1

    .line 366
    check-cast p1, Landroid/widget/ProgressBar;

    .line 367
    .line 368
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 369
    .line 370
    .line 371
    invoke-static {p0}, Landroidx/lifecycle/H;->d(Landroidx/lifecycle/u;)Landroidx/lifecycle/p;

    .line 372
    .line 373
    .line 374
    move-result-object v0

    .line 375
    new-instance v1, LE1/c0;

    .line 376
    .line 377
    invoke-direct {v1, p1, p0, v3}, LE1/c0;-><init>(Landroid/widget/ProgressBar;Lcom/djchany/iptv/ui/SeriesDetailActivity;LQ1/d;)V

    .line 378
    .line 379
    .line 380
    const/4 p1, 0x3

    .line 381
    invoke-static {v0, v3, v1, p1}, Li2/u;->l(Li2/r;Lj2/c;LY1/p;I)Li2/f0;

    .line 382
    .line 383
    .line 384
    return-void

    .line 385
    :cond_4
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 386
    .line 387
    .line 388
    throw v3

    .line 389
    :cond_5
    const-string p1, "episodeAdapter"

    .line 390
    .line 391
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 392
    .line 393
    .line 394
    throw v3

    .line 395
    :cond_6
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 396
    .line 397
    .line 398
    throw v3

    .line 399
    :cond_7
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 400
    .line 401
    .line 402
    throw v3

    .line 403
    :cond_8
    invoke-static {v4}, LZ1/g;->h(Ljava/lang/String;)V

    .line 404
    .line 405
    .line 406
    throw v3

    .line 407
    :cond_9
    const-string p1, "seasonAdapter"

    .line 408
    .line 409
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 410
    .line 411
    .line 412
    throw v3

    .line 413
    :cond_a
    invoke-static {v4}, LZ1/g;->h(Ljava/lang/String;)V

    .line 414
    .line 415
    .line 416
    throw v3

    .line 417
    :cond_b
    invoke-static {v4}, LZ1/g;->h(Ljava/lang/String;)V

    .line 418
    .line 419
    .line 420
    throw v3

    .line 421
    :cond_c
    invoke-static {v4}, LZ1/g;->h(Ljava/lang/String;)V

    .line 422
    .line 423
    .line 424
    throw v3

    .line 425
    :cond_d
    invoke-static {v5}, LZ1/g;->h(Ljava/lang/String;)V

    .line 426
    .line 427
    .line 428
    throw v3

    .line 429
    :cond_e
    invoke-static {v5}, LZ1/g;->h(Ljava/lang/String;)V

    .line 430
    .line 431
    .line 432
    throw v3

    .line 433
    :cond_f
    invoke-static {v4}, LZ1/g;->h(Ljava/lang/String;)V

    .line 434
    .line 435
    .line 436
    throw v3

    .line 437
    :cond_10
    invoke-static {v4}, LZ1/g;->h(Ljava/lang/String;)V

    .line 438
    .line 439
    .line 440
    throw v3

    .line 441
    :cond_11
    const-string p1, "sp"

    .line 442
    .line 443
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 444
    .line 445
    .line 446
    throw v3
.end method

.method public final onResume()V
    .locals 3

    .line 1
    invoke-super {p0}, Lh/l;->onResume()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->O:LE1/n0;

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    iget-object v1, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->H:LD1/G;

    .line 9
    .line 10
    if-eqz v1, :cond_0

    .line 11
    .line 12
    iget-object v1, v0, LE1/n0;->i:Ljava/util/List;

    .line 13
    .line 14
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    const/4 v2, 0x0

    .line 19
    iget-object v0, v0, Lh1/y;->a:Lh1/z;

    .line 20
    .line 21
    invoke-virtual {v0, v2, v1}, Lh1/z;->b(II)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {p0}, Lcom/djchany/iptv/ui/SeriesDetailActivity;->r()V

    .line 25
    .line 26
    .line 27
    :cond_0
    return-void
.end method

.method public final p(LD1/m;)V
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->H:LD1/G;

    .line 4
    .line 5
    if-nez v1, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    .line 9
    .line 10
    iget-object v3, v1, LD1/G;->j:Ljava/util/ArrayList;

    .line 11
    .line 12
    const/16 v4, 0xa

    .line 13
    .line 14
    invoke-static {v3, v4}, LN1/k;->u0(Ljava/lang/Iterable;I)I

    .line 15
    .line 16
    .line 17
    move-result v4

    .line 18
    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 22
    .line 23
    .line 24
    move-result-object v4

    .line 25
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 26
    .line 27
    .line 28
    move-result v5

    .line 29
    if-eqz v5, :cond_3

    .line 30
    .line 31
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v5

    .line 35
    check-cast v5, LD1/m;

    .line 36
    .line 37
    new-instance v15, LE1/N;

    .line 38
    .line 39
    iget-object v8, v5, LD1/m;->a:Ljava/lang/String;

    .line 40
    .line 41
    iget-object v6, v5, LD1/m;->d:Ljava/lang/String;

    .line 42
    .line 43
    invoke-static {v6}, Lcom/djchany/iptv/ui/SeriesDetailActivity;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v10

    .line 47
    iget-object v6, v1, LD1/G;->b:Ljava/lang/String;

    .line 48
    .line 49
    if-nez v6, :cond_1

    .line 50
    .line 51
    iget-object v6, v0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->G:Ljava/lang/String;

    .line 52
    .line 53
    if-nez v6, :cond_1

    .line 54
    .line 55
    iget-object v6, v5, LD1/m;->g:Ljava/lang/String;

    .line 56
    .line 57
    :cond_1
    move-object v11, v6

    .line 58
    iget v12, v0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->E:I

    .line 59
    .line 60
    iget-object v13, v0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->F:Ljava/lang/String;

    .line 61
    .line 62
    if-eqz v13, :cond_2

    .line 63
    .line 64
    iget-object v9, v5, LD1/m;->e:Ljava/lang/String;

    .line 65
    .line 66
    iget v14, v5, LD1/m;->b:I

    .line 67
    .line 68
    iget v5, v5, LD1/m;->c:I

    .line 69
    .line 70
    const-string v7, "ep"

    .line 71
    .line 72
    move-object v6, v15

    .line 73
    move-object/from16 v16, v1

    .line 74
    .line 75
    move-object v1, v15

    .line 76
    move v15, v5

    .line 77
    invoke-direct/range {v6 .. v15}, LE1/N;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;II)V

    .line 78
    .line 79
    .line 80
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 81
    .line 82
    .line 83
    move-object/from16 v1, v16

    .line 84
    .line 85
    goto :goto_0

    .line 86
    :cond_2
    const-string v1, "name"

    .line 87
    .line 88
    invoke-static {v1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 89
    .line 90
    .line 91
    const/4 v1, 0x0

    .line 92
    throw v1

    .line 93
    :cond_3
    move-object/from16 v1, p1

    .line 94
    .line 95
    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    .line 96
    .line 97
    .line 98
    move-result v1

    .line 99
    const/4 v3, 0x0

    .line 100
    if-gez v1, :cond_4

    .line 101
    .line 102
    const/4 v1, 0x0

    .line 103
    :cond_4
    invoke-static {v0, v2, v1, v3}, Ly2/d;->J(Landroid/content/Context;Ljava/util/List;IZ)V

    .line 104
    .line 105
    .line 106
    return-void
.end method

.method public final q(I)V
    .locals 8

    .line 1
    iget-object v0, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->H:LD1/G;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    iget-object v1, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->N:LE1/n0;

    .line 7
    .line 8
    const/4 v2, 0x0

    .line 9
    const-string v3, "seasonAdapter"

    .line 10
    .line 11
    if-eqz v1, :cond_6

    .line 12
    .line 13
    iget-object v1, v1, LE1/n0;->i:Ljava/util/List;

    .line 14
    .line 15
    iget v4, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->I:I

    .line 16
    .line 17
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 18
    .line 19
    .line 20
    move-result-object v4

    .line 21
    invoke-interface {v1, v4}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    .line 22
    .line 23
    .line 24
    move-result v1

    .line 25
    iput p1, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->I:I

    .line 26
    .line 27
    iget-object v4, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->O:LE1/n0;

    .line 28
    .line 29
    if-eqz v4, :cond_5

    .line 30
    .line 31
    new-instance v5, Ljava/util/ArrayList;

    .line 32
    .line 33
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 34
    .line 35
    .line 36
    iget-object v0, v0, LD1/G;->j:Ljava/util/ArrayList;

    .line 37
    .line 38
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 43
    .line 44
    .line 45
    move-result v6

    .line 46
    if-eqz v6, :cond_2

    .line 47
    .line 48
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object v6

    .line 52
    move-object v7, v6

    .line 53
    check-cast v7, LD1/m;

    .line 54
    .line 55
    iget v7, v7, LD1/m;->b:I

    .line 56
    .line 57
    if-ne v7, p1, :cond_1

    .line 58
    .line 59
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 60
    .line 61
    .line 62
    goto :goto_0

    .line 63
    :cond_2
    invoke-virtual {v4, v5}, LE1/n0;->f(Ljava/util/List;)V

    .line 64
    .line 65
    .line 66
    iget-object v0, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->N:LE1/n0;

    .line 67
    .line 68
    if-eqz v0, :cond_4

    .line 69
    .line 70
    invoke-virtual {v0, v1}, LE1/n0;->e(I)V

    .line 71
    .line 72
    .line 73
    iget-object v0, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->N:LE1/n0;

    .line 74
    .line 75
    if-eqz v0, :cond_3

    .line 76
    .line 77
    iget-object v1, v0, LE1/n0;->i:Ljava/util/List;

    .line 78
    .line 79
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 80
    .line 81
    .line 82
    move-result-object p1

    .line 83
    invoke-interface {v1, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    .line 84
    .line 85
    .line 86
    move-result p1

    .line 87
    invoke-virtual {v0, p1}, LE1/n0;->e(I)V

    .line 88
    .line 89
    .line 90
    return-void

    .line 91
    :cond_3
    invoke-static {v3}, LZ1/g;->h(Ljava/lang/String;)V

    .line 92
    .line 93
    .line 94
    throw v2

    .line 95
    :cond_4
    invoke-static {v3}, LZ1/g;->h(Ljava/lang/String;)V

    .line 96
    .line 97
    .line 98
    throw v2

    .line 99
    :cond_5
    const-string p1, "episodeAdapter"

    .line 100
    .line 101
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 102
    .line 103
    .line 104
    throw v2

    .line 105
    :cond_6
    invoke-static {v3}, LZ1/g;->h(Ljava/lang/String;)V

    .line 106
    .line 107
    .line 108
    throw v2
.end method

.method public final r()V
    .locals 12

    .line 1
    invoke-virtual {p0}, Lcom/djchany/iptv/ui/SeriesDetailActivity;->o()LD1/t;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const/4 v1, 0x0

    .line 6
    const/4 v2, 0x0

    .line 7
    const-string v3, "btnContinue"

    .line 8
    .line 9
    if-eqz v0, :cond_5

    .line 10
    .line 11
    iget-object v4, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->H:LD1/G;

    .line 12
    .line 13
    if-eqz v4, :cond_5

    .line 14
    .line 15
    iget-object v4, v4, LD1/G;->j:Ljava/util/ArrayList;

    .line 16
    .line 17
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    .line 18
    .line 19
    .line 20
    move-result v5

    .line 21
    if-eqz v5, :cond_0

    .line 22
    .line 23
    goto :goto_1

    .line 24
    :cond_0
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 25
    .line 26
    .line 27
    move-result-object v4

    .line 28
    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 29
    .line 30
    .line 31
    move-result v5

    .line 32
    if-eqz v5, :cond_5

    .line 33
    .line 34
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v5

    .line 38
    check-cast v5, LD1/m;

    .line 39
    .line 40
    iget-object v5, v5, LD1/m;->a:Ljava/lang/String;

    .line 41
    .line 42
    iget-object v6, v0, LD1/t;->c:Ljava/lang/String;

    .line 43
    .line 44
    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 45
    .line 46
    .line 47
    move-result v5

    .line 48
    if-eqz v5, :cond_1

    .line 49
    .line 50
    iget-object v4, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->J:Landroid/widget/Button;

    .line 51
    .line 52
    if-eqz v4, :cond_4

    .line 53
    .line 54
    const-wide/16 v5, 0x7530

    .line 55
    .line 56
    const-string v7, ":E"

    .line 57
    .line 58
    iget v8, v0, LD1/t;->m:I

    .line 59
    .line 60
    iget v9, v0, LD1/t;->l:I

    .line 61
    .line 62
    iget-wide v10, v0, LD1/t;->g:J

    .line 63
    .line 64
    cmp-long v0, v10, v5

    .line 65
    .line 66
    if-lez v0, :cond_2

    .line 67
    .line 68
    invoke-static {v10, v11}, LE1/r0;->b(J)Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object v0

    .line 72
    new-instance v5, Ljava/lang/StringBuilder;

    .line 73
    .line 74
    const-string v6, "\u25b6  Continuar T"

    .line 75
    .line 76
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 77
    .line 78
    .line 79
    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 80
    .line 81
    .line 82
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    .line 84
    .line 85
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 86
    .line 87
    .line 88
    const-string v6, " ("

    .line 89
    .line 90
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 91
    .line 92
    .line 93
    const-string v6, ")"

    .line 94
    .line 95
    invoke-static {v5, v0, v6}, LE/h;->o(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    move-result-object v0

    .line 99
    goto :goto_0

    .line 100
    :cond_2
    const-string v0, "\u25b6  Ver T"

    .line 101
    .line 102
    invoke-static {v9, v8, v0, v7}, LE/h;->j(IILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object v0

    .line 106
    :goto_0
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 107
    .line 108
    .line 109
    iget-object v0, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->J:Landroid/widget/Button;

    .line 110
    .line 111
    if-eqz v0, :cond_3

    .line 112
    .line 113
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 114
    .line 115
    .line 116
    goto :goto_2

    .line 117
    :cond_3
    invoke-static {v3}, LZ1/g;->h(Ljava/lang/String;)V

    .line 118
    .line 119
    .line 120
    throw v1

    .line 121
    :cond_4
    invoke-static {v3}, LZ1/g;->h(Ljava/lang/String;)V

    .line 122
    .line 123
    .line 124
    throw v1

    .line 125
    :cond_5
    :goto_1
    iget-object v0, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->H:LD1/G;

    .line 126
    .line 127
    if-eqz v0, :cond_8

    .line 128
    .line 129
    iget-object v0, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->J:Landroid/widget/Button;

    .line 130
    .line 131
    if-eqz v0, :cond_7

    .line 132
    .line 133
    const-string v4, "\u25b6  Ver desde el episodio 1"

    .line 134
    .line 135
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 136
    .line 137
    .line 138
    iget-object v0, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->J:Landroid/widget/Button;

    .line 139
    .line 140
    if-eqz v0, :cond_6

    .line 141
    .line 142
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 143
    .line 144
    .line 145
    goto :goto_2

    .line 146
    :cond_6
    invoke-static {v3}, LZ1/g;->h(Ljava/lang/String;)V

    .line 147
    .line 148
    .line 149
    throw v1

    .line 150
    :cond_7
    invoke-static {v3}, LZ1/g;->h(Ljava/lang/String;)V

    .line 151
    .line 152
    .line 153
    throw v1

    .line 154
    :cond_8
    :goto_2
    return-void
.end method

.method public final s()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->K:Landroid/widget/Button;

    .line 2
    .line 3
    if-eqz v0, :cond_1

    .line 4
    .line 5
    iget v1, p0, Lcom/djchany/iptv/ui/SeriesDetailActivity;->E:I

    .line 6
    .line 7
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    const-string v2, "series"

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
    const-string v1, "\u2606  Agregar a favoritos"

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
