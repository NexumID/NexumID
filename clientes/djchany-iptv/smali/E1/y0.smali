.class public final LE1/y0;
.super LS1/h;
.source "SourceFile"

# interfaces
.implements LY1/p;


# instance fields
.field public k:I

.field public synthetic l:Ljava/lang/Object;

.field public final synthetic m:Landroid/widget/ProgressBar;

.field public final synthetic n:Lcom/djchany/iptv/ui/VodDetailActivity;


# direct methods
.method public constructor <init>(Landroid/widget/ProgressBar;Lcom/djchany/iptv/ui/VodDetailActivity;LQ1/d;)V
    .locals 0

    .line 1
    iput-object p1, p0, LE1/y0;->m:Landroid/widget/ProgressBar;

    .line 2
    .line 3
    iput-object p2, p0, LE1/y0;->n:Lcom/djchany/iptv/ui/VodDetailActivity;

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
    invoke-virtual {p0, p2, p1}, LE1/y0;->k(LQ1/d;Ljava/lang/Object;)LQ1/d;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    check-cast p1, LE1/y0;

    .line 10
    .line 11
    sget-object p2, LM1/k;->a:LM1/k;

    .line 12
    .line 13
    invoke-virtual {p1, p2}, LE1/y0;->l(Ljava/lang/Object;)Ljava/lang/Object;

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
    new-instance v0, LE1/y0;

    .line 2
    .line 3
    iget-object v1, p0, LE1/y0;->m:Landroid/widget/ProgressBar;

    .line 4
    .line 5
    iget-object v2, p0, LE1/y0;->n:Lcom/djchany/iptv/ui/VodDetailActivity;

    .line 6
    .line 7
    invoke-direct {v0, v1, v2, p1}, LE1/y0;-><init>(Landroid/widget/ProgressBar;Lcom/djchany/iptv/ui/VodDetailActivity;LQ1/d;)V

    .line 8
    .line 9
    .line 10
    iput-object p2, v0, LE1/y0;->l:Ljava/lang/Object;

    .line 11
    .line 12
    return-object v0
.end method

.method public final l(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    .line 1
    sget-object v0, LR1/a;->g:LR1/a;

    .line 2
    .line 3
    iget v1, p0, LE1/y0;->k:I

    .line 4
    .line 5
    iget-object v2, p0, LE1/y0;->n:Lcom/djchany/iptv/ui/VodDetailActivity;

    .line 6
    .line 7
    const/4 v3, 0x1

    .line 8
    if-eqz v1, :cond_1

    .line 9
    .line 10
    if-ne v1, v3, :cond_0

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
    iget-object p1, p0, LE1/y0;->l:Ljava/lang/Object;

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
    iget v1, v2, Lcom/djchany/iptv/ui/VodDetailActivity;->E:I

    .line 40
    .line 41
    iput v3, p0, LE1/y0;->k:I

    .line 42
    .line 43
    invoke-virtual {p1, v1, p0}, LB/g;->D(ILS1/c;)Ljava/lang/Object;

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
    check-cast p1, LD1/H;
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
    check-cast p1, LD1/H;

    .line 64
    .line 65
    iget-object v0, p0, LE1/y0;->m:Landroid/widget/ProgressBar;

    .line 66
    .line 67
    const/16 v3, 0x8

    .line 68
    .line 69
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 70
    .line 71
    .line 72
    if-eqz p1, :cond_d

    .line 73
    .line 74
    sget v0, Lcom/djchany/iptv/ui/VodDetailActivity;->L:I

    .line 75
    .line 76
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 77
    .line 78
    .line 79
    iget-object v0, p1, LD1/H;->b:Ljava/lang/String;

    .line 80
    .line 81
    invoke-static {v0}, Lh2/g;->J0(Ljava/lang/CharSequence;)Z

    .line 82
    .line 83
    .line 84
    move-result v3

    .line 85
    if-nez v3, :cond_4

    .line 86
    .line 87
    iput-object v0, v2, Lcom/djchany/iptv/ui/VodDetailActivity;->F:Ljava/lang/String;

    .line 88
    .line 89
    const v3, 0x7f0a0141

    .line 90
    .line 91
    .line 92
    invoke-virtual {v2, v3}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 93
    .line 94
    .line 95
    move-result-object v3

    .line 96
    check-cast v3, Landroid/widget/TextView;

    .line 97
    .line 98
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 99
    .line 100
    .line 101
    :cond_4
    iget-object v0, p1, LD1/H;->l:Ljava/lang/String;

    .line 102
    .line 103
    iput-object v0, v2, Lcom/djchany/iptv/ui/VodDetailActivity;->H:Ljava/lang/String;

    .line 104
    .line 105
    const v0, 0x7f0800c2

    .line 106
    .line 107
    .line 108
    const-string v3, "findViewById(...)"

    .line 109
    .line 110
    iget-object v4, p1, LD1/H;->c:Ljava/lang/String;

    .line 111
    .line 112
    if-eqz v4, :cond_6

    .line 113
    .line 114
    iget-object v5, v2, Lcom/djchany/iptv/ui/VodDetailActivity;->G:Ljava/lang/String;

    .line 115
    .line 116
    if-nez v5, :cond_5

    .line 117
    .line 118
    move-object v5, v4

    .line 119
    :cond_5
    iput-object v5, v2, Lcom/djchany/iptv/ui/VodDetailActivity;->G:Ljava/lang/String;

    .line 120
    .line 121
    const v5, 0x7f0a00b3

    .line 122
    .line 123
    .line 124
    invoke-virtual {v2, v5}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 125
    .line 126
    .line 127
    move-result-object v5

    .line 128
    invoke-static {v5, v3}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 129
    .line 130
    .line 131
    check-cast v5, Landroid/widget/ImageView;

    .line 132
    .line 133
    invoke-static {v5, v4, v0}, LE1/r0;->d(Landroid/widget/ImageView;Ljava/lang/String;I)V

    .line 134
    .line 135
    .line 136
    :cond_6
    const v5, 0x7f0a00b0

    .line 137
    .line 138
    .line 139
    invoke-virtual {v2, v5}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 140
    .line 141
    .line 142
    move-result-object v5

    .line 143
    invoke-static {v5, v3}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 144
    .line 145
    .line 146
    check-cast v5, Landroid/widget/ImageView;

    .line 147
    .line 148
    iget-object v3, p1, LD1/H;->d:Ljava/lang/String;

    .line 149
    .line 150
    if-nez v3, :cond_7

    .line 151
    .line 152
    if-nez v4, :cond_8

    .line 153
    .line 154
    iget-object v4, v2, Lcom/djchany/iptv/ui/VodDetailActivity;->G:Ljava/lang/String;

    .line 155
    .line 156
    goto :goto_3

    .line 157
    :cond_7
    move-object v4, v3

    .line 158
    :cond_8
    :goto_3
    invoke-static {v5, v4, v0}, LE1/r0;->d(Landroid/widget/ImageView;Ljava/lang/String;I)V

    .line 159
    .line 160
    .line 161
    const v0, 0x7f0a013f

    .line 162
    .line 163
    .line 164
    invoke-virtual {v2, v0}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 165
    .line 166
    .line 167
    move-result-object v0

    .line 168
    check-cast v0, Landroid/widget/TextView;

    .line 169
    .line 170
    iget v3, p1, LD1/H;->j:I

    .line 171
    .line 172
    invoke-static {v3}, LE1/r0;->e(I)Ljava/lang/String;

    .line 173
    .line 174
    .line 175
    move-result-object v3

    .line 176
    invoke-static {v3}, Lh2/g;->J0(Ljava/lang/CharSequence;)Z

    .line 177
    .line 178
    .line 179
    move-result v4

    .line 180
    if-eqz v4, :cond_9

    .line 181
    .line 182
    move-object v3, v1

    .line 183
    :cond_9
    iget-wide v4, p1, LD1/H;->k:D

    .line 184
    .line 185
    invoke-static {v4, v5}, LE1/r0;->g(D)Ljava/lang/String;

    .line 186
    .line 187
    .line 188
    move-result-object v4

    .line 189
    iget-object v5, p1, LD1/H;->i:Ljava/lang/String;

    .line 190
    .line 191
    iget-object v6, p1, LD1/H;->h:Ljava/lang/String;

    .line 192
    .line 193
    filled-new-array {v5, v6, v3, v4}, [Ljava/lang/String;

    .line 194
    .line 195
    .line 196
    move-result-object v3

    .line 197
    invoke-static {v3}, LN1/h;->Y([Ljava/lang/Object;)Ljava/util/ArrayList;

    .line 198
    .line 199
    .line 200
    move-result-object v4

    .line 201
    const/4 v7, 0x0

    .line 202
    const/4 v8, 0x0

    .line 203
    const-string v5, "  \u00b7  "

    .line 204
    .line 205
    const/4 v6, 0x0

    .line 206
    const/16 v9, 0x3e

    .line 207
    .line 208
    invoke-static/range {v4 .. v9}, LN1/i;->D0(Ljava/util/Collection;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;LN1/a;I)Ljava/lang/String;

    .line 209
    .line 210
    .line 211
    move-result-object v3

    .line 212
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 213
    .line 214
    .line 215
    const v0, 0x7f0a0149

    .line 216
    .line 217
    .line 218
    invoke-virtual {v2, v0}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 219
    .line 220
    .line 221
    move-result-object v0

    .line 222
    check-cast v0, Landroid/widget/TextView;

    .line 223
    .line 224
    iget-object v3, p1, LD1/H;->e:Ljava/lang/String;

    .line 225
    .line 226
    if-eqz v3, :cond_a

    .line 227
    .line 228
    goto :goto_4

    .line 229
    :cond_a
    const-string v3, "Sin descripci\u00f3n."

    .line 230
    .line 231
    :goto_4
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 232
    .line 233
    .line 234
    const v0, 0x7f0a0138

    .line 235
    .line 236
    .line 237
    invoke-virtual {v2, v0}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 238
    .line 239
    .line 240
    move-result-object v0

    .line 241
    check-cast v0, Landroid/widget/TextView;

    .line 242
    .line 243
    iget-object v2, p1, LD1/H;->g:Ljava/lang/String;

    .line 244
    .line 245
    if-eqz v2, :cond_b

    .line 246
    .line 247
    const-string v3, "Direcci\u00f3n: "

    .line 248
    .line 249
    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 250
    .line 251
    .line 252
    move-result-object v2

    .line 253
    goto :goto_5

    .line 254
    :cond_b
    move-object v2, v1

    .line 255
    :goto_5
    iget-object p1, p1, LD1/H;->f:Ljava/lang/String;

    .line 256
    .line 257
    if-eqz p1, :cond_c

    .line 258
    .line 259
    const-string v1, "Reparto: "

    .line 260
    .line 261
    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 262
    .line 263
    .line 264
    move-result-object v1

    .line 265
    :cond_c
    filled-new-array {v2, v1}, [Ljava/lang/String;

    .line 266
    .line 267
    .line 268
    move-result-object p1

    .line 269
    invoke-static {p1}, LN1/h;->Y([Ljava/lang/Object;)Ljava/util/ArrayList;

    .line 270
    .line 271
    .line 272
    move-result-object v1

    .line 273
    const/4 v4, 0x0

    .line 274
    const/4 v5, 0x0

    .line 275
    const-string v2, "\n"

    .line 276
    .line 277
    const/4 v3, 0x0

    .line 278
    const/16 v6, 0x3e

    .line 279
    .line 280
    invoke-static/range {v1 .. v6}, LN1/i;->D0(Ljava/util/Collection;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;LN1/a;I)Ljava/lang/String;

    .line 281
    .line 282
    .line 283
    move-result-object p1

    .line 284
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 285
    .line 286
    .line 287
    :cond_d
    sget-object p1, LM1/k;->a:LM1/k;

    .line 288
    .line 289
    return-object p1
.end method
