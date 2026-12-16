.class public final LE1/c;
.super LS1/h;
.source "SourceFile"

# interfaces
.implements LY1/p;


# instance fields
.field public k:I

.field public synthetic l:Ljava/lang/Object;

.field public final synthetic m:Lcom/djchany/iptv/ui/ActivationActivity;


# direct methods
.method public constructor <init>(Lcom/djchany/iptv/ui/ActivationActivity;LQ1/d;)V
    .locals 0

    .line 1
    iput-object p1, p0, LE1/c;->m:Lcom/djchany/iptv/ui/ActivationActivity;

    .line 2
    .line 3
    const/4 p1, 0x2

    .line 4
    invoke-direct {p0, p1, p2}, LS1/h;-><init>(ILQ1/d;)V

    .line 5
    .line 6
    .line 7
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
    invoke-virtual {p0, p2, p1}, LE1/c;->k(LQ1/d;Ljava/lang/Object;)LQ1/d;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    check-cast p1, LE1/c;

    .line 10
    .line 11
    sget-object p2, LM1/k;->a:LM1/k;

    .line 12
    .line 13
    invoke-virtual {p1, p2}, LE1/c;->l(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    return-object p1
.end method

.method public final k(LQ1/d;Ljava/lang/Object;)LQ1/d;
    .locals 2

    .line 1
    new-instance v0, LE1/c;

    .line 2
    .line 3
    iget-object v1, p0, LE1/c;->m:Lcom/djchany/iptv/ui/ActivationActivity;

    .line 4
    .line 5
    invoke-direct {v0, v1, p1}, LE1/c;-><init>(Lcom/djchany/iptv/ui/ActivationActivity;LQ1/d;)V

    .line 6
    .line 7
    .line 8
    iput-object p2, v0, LE1/c;->l:Ljava/lang/Object;

    .line 9
    .line 10
    return-object v0
.end method

.method public final l(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    .line 1
    sget-object v0, LR1/a;->g:LR1/a;

    .line 2
    .line 3
    iget v1, p0, LE1/c;->k:I

    .line 4
    .line 5
    sget-object v2, LM1/k;->a:LM1/k;

    .line 6
    .line 7
    const/4 v3, 0x0

    .line 8
    const/4 v4, 0x3

    .line 9
    const/4 v5, 0x2

    .line 10
    const/4 v6, 0x1

    .line 11
    if-eqz v1, :cond_4

    .line 12
    .line 13
    if-eq v1, v6, :cond_3

    .line 14
    .line 15
    if-eq v1, v5, :cond_2

    .line 16
    .line 17
    if-ne v1, v4, :cond_1

    .line 18
    .line 19
    iget-object v1, p0, LE1/c;->l:Ljava/lang/Object;

    .line 20
    .line 21
    check-cast v1, Li2/r;

    .line 22
    .line 23
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 24
    .line 25
    .line 26
    :cond_0
    move-object p1, v1

    .line 27
    goto :goto_0

    .line 28
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 29
    .line 30
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 31
    .line 32
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    throw p1

    .line 36
    :cond_2
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 37
    .line 38
    .line 39
    goto/16 :goto_4

    .line 40
    .line 41
    :cond_3
    iget-object v1, p0, LE1/c;->l:Ljava/lang/Object;

    .line 42
    .line 43
    check-cast v1, Li2/r;

    .line 44
    .line 45
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 46
    .line 47
    .line 48
    goto :goto_2

    .line 49
    :cond_4
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    iget-object p1, p0, LE1/c;->l:Ljava/lang/Object;

    .line 53
    .line 54
    check-cast p1, Li2/r;

    .line 55
    .line 56
    :goto_0
    invoke-interface {p1}, Li2/r;->b()LQ1/i;

    .line 57
    .line 58
    .line 59
    move-result-object v1

    .line 60
    sget-object v7, Li2/p;->h:Li2/p;

    .line 61
    .line 62
    invoke-interface {v1, v7}, LQ1/i;->l(LQ1/h;)LQ1/g;

    .line 63
    .line 64
    .line 65
    move-result-object v1

    .line 66
    check-cast v1, Li2/S;

    .line 67
    .line 68
    if-eqz v1, :cond_5

    .line 69
    .line 70
    invoke-interface {v1}, Li2/S;->a()Z

    .line 71
    .line 72
    .line 73
    move-result v1

    .line 74
    goto :goto_1

    .line 75
    :cond_5
    const/4 v1, 0x1

    .line 76
    :goto_1
    if-eqz v1, :cond_14

    .line 77
    .line 78
    iput-object p1, p0, LE1/c;->l:Ljava/lang/Object;

    .line 79
    .line 80
    iput v6, p0, LE1/c;->k:I

    .line 81
    .line 82
    sget-object v1, Li2/C;->a:Lo2/e;

    .line 83
    .line 84
    sget-object v1, Lo2/d;->i:Lo2/d;

    .line 85
    .line 86
    new-instance v7, LD1/i;

    .line 87
    .line 88
    invoke-direct {v7, v5, v3}, LS1/h;-><init>(ILQ1/d;)V

    .line 89
    .line 90
    .line 91
    invoke-static {v1, v7, p0}, Li2/u;->r(LQ1/i;LY1/p;LQ1/d;)Ljava/lang/Object;

    .line 92
    .line 93
    .line 94
    move-result-object v1

    .line 95
    if-ne v1, v0, :cond_6

    .line 96
    .line 97
    return-object v0

    .line 98
    :cond_6
    move-object v11, v1

    .line 99
    move-object v1, p1

    .line 100
    move-object p1, v11

    .line 101
    :goto_2
    check-cast p1, LD1/h;

    .line 102
    .line 103
    instance-of v7, p1, LD1/f;

    .line 104
    .line 105
    const-string v8, "tvStatus"

    .line 106
    .line 107
    if-eqz v7, :cond_e

    .line 108
    .line 109
    check-cast p1, LD1/f;

    .line 110
    .line 111
    iget-object p1, p1, LD1/f;->a:LD1/c;

    .line 112
    .line 113
    invoke-static {p1}, LD1/j;->a(LD1/c;)Z

    .line 114
    .line 115
    .line 116
    invoke-static {}, Ly2/l;->E()Ljava/util/List;

    .line 117
    .line 118
    .line 119
    move-result-object p1

    .line 120
    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    .line 121
    .line 122
    .line 123
    move-result v7

    .line 124
    const/4 v9, 0x0

    .line 125
    if-eqz v7, :cond_7

    .line 126
    .line 127
    goto :goto_3

    .line 128
    :cond_7
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 129
    .line 130
    .line 131
    move-result-object p1

    .line 132
    :cond_8
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 133
    .line 134
    .line 135
    move-result v7

    .line 136
    if-eqz v7, :cond_9

    .line 137
    .line 138
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 139
    .line 140
    .line 141
    move-result-object v7

    .line 142
    check-cast v7, LD1/s;

    .line 143
    .line 144
    iget-boolean v7, v7, LD1/s;->e:Z

    .line 145
    .line 146
    if-eqz v7, :cond_8

    .line 147
    .line 148
    const/4 v9, 0x1

    .line 149
    :cond_9
    :goto_3
    if-eqz v9, :cond_c

    .line 150
    .line 151
    sget-object p1, LD1/F;->a:LD1/F;

    .line 152
    .line 153
    sget-object p1, LD1/F;->b:LB/g;

    .line 154
    .line 155
    if-eqz p1, :cond_c

    .line 156
    .line 157
    iget-object p1, p0, LE1/c;->m:Lcom/djchany/iptv/ui/ActivationActivity;

    .line 158
    .line 159
    iget-object p1, p1, Lcom/djchany/iptv/ui/ActivationActivity;->F:Landroid/widget/TextView;

    .line 160
    .line 161
    if-eqz p1, :cond_b

    .line 162
    .line 163
    const-string v1, "\u00a1Equipo activado!"

    .line 164
    .line 165
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 166
    .line 167
    .line 168
    iget-object p1, p0, LE1/c;->m:Lcom/djchany/iptv/ui/ActivationActivity;

    .line 169
    .line 170
    const v1, 0x7f0a00d6

    .line 171
    .line 172
    .line 173
    invoke-virtual {p1, v1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 174
    .line 175
    .line 176
    move-result-object p1

    .line 177
    check-cast p1, Landroid/widget/ProgressBar;

    .line 178
    .line 179
    const/16 v1, 0x8

    .line 180
    .line 181
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 182
    .line 183
    .line 184
    iget-object p1, p0, LE1/c;->m:Lcom/djchany/iptv/ui/ActivationActivity;

    .line 185
    .line 186
    const-string v1, "\u00a1Listo! Tu lista fue cargada"

    .line 187
    .line 188
    invoke-static {p1, v1}, LE1/r0;->h(Landroid/content/Context;Ljava/lang/String;)V

    .line 189
    .line 190
    .line 191
    iput-object v3, p0, LE1/c;->l:Ljava/lang/Object;

    .line 192
    .line 193
    iput v5, p0, LE1/c;->k:I

    .line 194
    .line 195
    const-wide/16 v3, 0x320

    .line 196
    .line 197
    invoke-static {v3, v4, p0}, Li2/u;->d(JLS1/h;)Ljava/lang/Object;

    .line 198
    .line 199
    .line 200
    move-result-object p1

    .line 201
    if-ne p1, v0, :cond_a

    .line 202
    .line 203
    return-object v0

    .line 204
    :cond_a
    :goto_4
    iget-object p1, p0, LE1/c;->m:Lcom/djchany/iptv/ui/ActivationActivity;

    .line 205
    .line 206
    new-instance v0, Landroid/content/Intent;

    .line 207
    .line 208
    iget-object v1, p0, LE1/c;->m:Lcom/djchany/iptv/ui/ActivationActivity;

    .line 209
    .line 210
    const-class v3, Lcom/djchany/iptv/ui/HomeActivity;

    .line 211
    .line 212
    invoke-direct {v0, v1, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 213
    .line 214
    .line 215
    const v1, 0x10008000

    .line 216
    .line 217
    .line 218
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 219
    .line 220
    .line 221
    move-result-object v0

    .line 222
    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 223
    .line 224
    .line 225
    iget-object p1, p0, LE1/c;->m:Lcom/djchany/iptv/ui/ActivationActivity;

    .line 226
    .line 227
    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    .line 228
    .line 229
    .line 230
    return-object v2

    .line 231
    :cond_b
    invoke-static {v8}, LZ1/g;->h(Ljava/lang/String;)V

    .line 232
    .line 233
    .line 234
    throw v3

    .line 235
    :cond_c
    iget-object p1, p0, LE1/c;->m:Lcom/djchany/iptv/ui/ActivationActivity;

    .line 236
    .line 237
    iget-object p1, p1, Lcom/djchany/iptv/ui/ActivationActivity;->F:Landroid/widget/TextView;

    .line 238
    .line 239
    if-eqz p1, :cond_d

    .line 240
    .line 241
    const-string v7, "La activaci\u00f3n no tiene una lista v\u00e1lida. Av\u00edsale a tu proveedor."

    .line 242
    .line 243
    invoke-virtual {p1, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 244
    .line 245
    .line 246
    goto :goto_5

    .line 247
    :cond_d
    invoke-static {v8}, LZ1/g;->h(Ljava/lang/String;)V

    .line 248
    .line 249
    .line 250
    throw v3

    .line 251
    :cond_e
    instance-of v7, p1, LD1/g;

    .line 252
    .line 253
    if-eqz v7, :cond_10

    .line 254
    .line 255
    iget-object p1, p0, LE1/c;->m:Lcom/djchany/iptv/ui/ActivationActivity;

    .line 256
    .line 257
    iget-object p1, p1, Lcom/djchany/iptv/ui/ActivationActivity;->F:Landroid/widget/TextView;

    .line 258
    .line 259
    if-eqz p1, :cond_f

    .line 260
    .line 261
    const-string v7, "Esperando la activaci\u00f3n\u2026"

    .line 262
    .line 263
    invoke-virtual {p1, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 264
    .line 265
    .line 266
    goto :goto_5

    .line 267
    :cond_f
    invoke-static {v8}, LZ1/g;->h(Ljava/lang/String;)V

    .line 268
    .line 269
    .line 270
    throw v3

    .line 271
    :cond_10
    instance-of p1, p1, LD1/e;

    .line 272
    .line 273
    if-eqz p1, :cond_13

    .line 274
    .line 275
    iget-object p1, p0, LE1/c;->m:Lcom/djchany/iptv/ui/ActivationActivity;

    .line 276
    .line 277
    iget-object p1, p1, Lcom/djchany/iptv/ui/ActivationActivity;->F:Landroid/widget/TextView;

    .line 278
    .line 279
    if-eqz p1, :cond_12

    .line 280
    .line 281
    const-string v7, "Sin conexi\u00f3n, reintentando\u2026"

    .line 282
    .line 283
    invoke-virtual {p1, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 284
    .line 285
    .line 286
    :goto_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 287
    .line 288
    .line 289
    move-result-wide v7

    .line 290
    iget-object p1, p0, LE1/c;->m:Lcom/djchany/iptv/ui/ActivationActivity;

    .line 291
    .line 292
    iget-wide v9, p1, Lcom/djchany/iptv/ui/ActivationActivity;->G:J

    .line 293
    .line 294
    sub-long/2addr v7, v9

    .line 295
    const-wide/32 v9, 0x927c0

    .line 296
    .line 297
    .line 298
    cmp-long p1, v7, v9

    .line 299
    .line 300
    if-gez p1, :cond_11

    .line 301
    .line 302
    const-wide/16 v7, 0x3a98

    .line 303
    .line 304
    goto :goto_6

    .line 305
    :cond_11
    const-wide/32 v7, 0xea60

    .line 306
    .line 307
    .line 308
    :goto_6
    iput-object v1, p0, LE1/c;->l:Ljava/lang/Object;

    .line 309
    .line 310
    iput v4, p0, LE1/c;->k:I

    .line 311
    .line 312
    invoke-static {v7, v8, p0}, Li2/u;->d(JLS1/h;)Ljava/lang/Object;

    .line 313
    .line 314
    .line 315
    move-result-object p1

    .line 316
    if-ne p1, v0, :cond_0

    .line 317
    .line 318
    return-object v0

    .line 319
    :cond_12
    invoke-static {v8}, LZ1/g;->h(Ljava/lang/String;)V

    .line 320
    .line 321
    .line 322
    throw v3

    .line 323
    :cond_13
    new-instance p1, LM1/d;

    .line 324
    .line 325
    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    .line 326
    .line 327
    .line 328
    throw p1

    .line 329
    :cond_14
    return-object v2
.end method
