.class public final LE1/E;
.super LS1/h;
.source "SourceFile"

# interfaces
.implements LY1/p;


# instance fields
.field public k:Ljava/util/List;

.field public l:Lcom/djchany/iptv/ui/LiveActivity;

.field public m:I

.field public final synthetic n:Lcom/djchany/iptv/ui/LiveActivity;


# direct methods
.method public constructor <init>(Lcom/djchany/iptv/ui/LiveActivity;LQ1/d;)V
    .locals 0

    .line 1
    iput-object p1, p0, LE1/E;->n:Lcom/djchany/iptv/ui/LiveActivity;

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
    invoke-virtual {p0, p2, p1}, LE1/E;->k(LQ1/d;Ljava/lang/Object;)LQ1/d;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    check-cast p1, LE1/E;

    .line 10
    .line 11
    sget-object p2, LM1/k;->a:LM1/k;

    .line 12
    .line 13
    invoke-virtual {p1, p2}, LE1/E;->l(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    return-object p1
.end method

.method public final k(LQ1/d;Ljava/lang/Object;)LQ1/d;
    .locals 1

    .line 1
    new-instance p2, LE1/E;

    .line 2
    .line 3
    iget-object v0, p0, LE1/E;->n:Lcom/djchany/iptv/ui/LiveActivity;

    .line 4
    .line 5
    invoke-direct {p2, v0, p1}, LE1/E;-><init>(Lcom/djchany/iptv/ui/LiveActivity;LQ1/d;)V

    .line 6
    .line 7
    .line 8
    return-object p2
.end method

.method public final l(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    .line 1
    sget-object v0, LR1/a;->g:LR1/a;

    .line 2
    .line 3
    iget v1, p0, LE1/E;->m:I

    .line 4
    .line 5
    const/4 v2, 0x1

    .line 6
    const/4 v3, 0x0

    .line 7
    const/4 v4, 0x2

    .line 8
    const-string v5, "tvMsg"

    .line 9
    .line 10
    iget-object v6, p0, LE1/E;->n:Lcom/djchany/iptv/ui/LiveActivity;

    .line 11
    .line 12
    if-eqz v1, :cond_2

    .line 13
    .line 14
    if-eq v1, v2, :cond_1

    .line 15
    .line 16
    if-ne v1, v4, :cond_0

    .line 17
    .line 18
    iget-object v0, p0, LE1/E;->l:Lcom/djchany/iptv/ui/LiveActivity;

    .line 19
    .line 20
    iget-object v1, p0, LE1/E;->k:Ljava/util/List;

    .line 21
    .line 22
    :try_start_0
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 23
    .line 24
    .line 25
    goto :goto_1

    .line 26
    :catch_0
    move-exception p1

    .line 27
    goto/16 :goto_5

    .line 28
    .line 29
    :catch_1
    move-exception p1

    .line 30
    goto/16 :goto_9

    .line 31
    .line 32
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 33
    .line 34
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 35
    .line 36
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    throw p1

    .line 40
    :cond_1
    :try_start_1
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 41
    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_2
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 45
    .line 46
    .line 47
    :try_start_2
    sget-object p1, LD1/F;->a:LD1/F;

    .line 48
    .line 49
    iput v2, p0, LE1/E;->m:I

    .line 50
    .line 51
    invoke-virtual {p1, p0}, LD1/F;->d(LS1/c;)Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    move-result-object p1

    .line 55
    if-ne p1, v0, :cond_3

    .line 56
    .line 57
    return-object v0

    .line 58
    :cond_3
    :goto_0
    move-object v1, p1

    .line 59
    check-cast v1, Ljava/util/List;

    .line 60
    .line 61
    sget-object p1, LD1/F;->a:LD1/F;

    .line 62
    .line 63
    iput-object v1, p0, LE1/E;->k:Ljava/util/List;

    .line 64
    .line 65
    iput-object v6, p0, LE1/E;->l:Lcom/djchany/iptv/ui/LiveActivity;

    .line 66
    .line 67
    iput v4, p0, LE1/E;->m:I

    .line 68
    .line 69
    invoke-virtual {p1, p0}, LD1/F;->e(LS1/c;)Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    move-result-object p1

    .line 73
    if-ne p1, v0, :cond_4

    .line 74
    .line 75
    return-object v0

    .line 76
    :cond_4
    move-object v0, v6

    .line 77
    :goto_1
    check-cast p1, Ljava/util/List;

    .line 78
    .line 79
    iput-object p1, v0, Lcom/djchany/iptv/ui/LiveActivity;->V:Ljava/util/List;

    .line 80
    .line 81
    const-string p1, "live"

    .line 82
    .line 83
    invoke-static {p1}, Ly2/l;->z(Ljava/lang/String;)Ljava/util/Set;

    .line 84
    .line 85
    .line 86
    move-result-object p1

    .line 87
    iput-object p1, v6, Lcom/djchany/iptv/ui/LiveActivity;->b0:Ljava/util/Set;

    .line 88
    .line 89
    iget-object p1, v6, Lcom/djchany/iptv/ui/LiveActivity;->V:Ljava/util/List;

    .line 90
    .line 91
    new-instance v0, LE1/h;

    .line 92
    .line 93
    const/4 v4, 0x1

    .line 94
    invoke-direct {v0, p1, v4}, LE1/h;-><init>(Ljava/lang/Iterable;I)V

    .line 95
    .line 96
    .line 97
    invoke-static {v0}, Landroid/support/v4/media/session/b;->r(LE1/h;)Ljava/util/Map;

    .line 98
    .line 99
    .line 100
    move-result-object p1

    .line 101
    new-instance v0, LO1/c;

    .line 102
    .line 103
    const/16 v4, 0xa

    .line 104
    .line 105
    invoke-direct {v0, v4}, LO1/c;-><init>(I)V

    .line 106
    .line 107
    .line 108
    new-instance v4, LE1/C;

    .line 109
    .line 110
    const-string v7, "__fav"

    .line 111
    .line 112
    const-string v8, "\u2605 Favoritos"

    .line 113
    .line 114
    iget-object v9, v6, Lcom/djchany/iptv/ui/LiveActivity;->b0:Ljava/util/Set;

    .line 115
    .line 116
    invoke-interface {v9}, Ljava/util/Set;->size()I

    .line 117
    .line 118
    .line 119
    move-result v9

    .line 120
    invoke-direct {v4, v9, v7, v8}, LE1/C;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 121
    .line 122
    .line 123
    invoke-virtual {v0, v4}, LO1/c;->add(Ljava/lang/Object;)Z

    .line 124
    .line 125
    .line 126
    new-instance v4, LE1/C;

    .line 127
    .line 128
    const-string v7, "__recent"

    .line 129
    .line 130
    const-string v8, "\ud83d\udd58 Recientes"

    .line 131
    .line 132
    invoke-static {}, Ly2/l;->R()Ljava/util/ArrayList;

    .line 133
    .line 134
    .line 135
    move-result-object v9

    .line 136
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    .line 137
    .line 138
    .line 139
    move-result v9

    .line 140
    invoke-direct {v4, v9, v7, v8}, LE1/C;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 141
    .line 142
    .line 143
    invoke-virtual {v0, v4}, LO1/c;->add(Ljava/lang/Object;)Z

    .line 144
    .line 145
    .line 146
    new-instance v4, LE1/C;

    .line 147
    .line 148
    const-string v7, "__all"

    .line 149
    .line 150
    const-string v8, "Todos los canales"

    .line 151
    .line 152
    iget-object v9, v6, Lcom/djchany/iptv/ui/LiveActivity;->V:Ljava/util/List;

    .line 153
    .line 154
    invoke-interface {v9}, Ljava/util/List;->size()I

    .line 155
    .line 156
    .line 157
    move-result v9

    .line 158
    invoke-direct {v4, v9, v7, v8}, LE1/C;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 159
    .line 160
    .line 161
    invoke-virtual {v0, v4}, LO1/c;->add(Ljava/lang/Object;)Z

    .line 162
    .line 163
    .line 164
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 165
    .line 166
    .line 167
    move-result-object v1

    .line 168
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 169
    .line 170
    .line 171
    move-result v4

    .line 172
    if-eqz v4, :cond_6

    .line 173
    .line 174
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 175
    .line 176
    .line 177
    move-result-object v4

    .line 178
    check-cast v4, LD1/k;

    .line 179
    .line 180
    new-instance v7, LE1/C;

    .line 181
    .line 182
    iget-object v8, v4, LD1/k;->a:Ljava/lang/String;

    .line 183
    .line 184
    iget-object v4, v4, LD1/k;->b:Ljava/lang/String;

    .line 185
    .line 186
    move-object v9, p1

    .line 187
    check-cast v9, Ljava/util/LinkedHashMap;

    .line 188
    .line 189
    invoke-virtual {v9, v8}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 190
    .line 191
    .line 192
    move-result-object v9

    .line 193
    check-cast v9, Ljava/lang/Integer;

    .line 194
    .line 195
    if-eqz v9, :cond_5

    .line 196
    .line 197
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    .line 198
    .line 199
    .line 200
    move-result v9

    .line 201
    goto :goto_3

    .line 202
    :cond_5
    const/4 v9, 0x0

    .line 203
    :goto_3
    invoke-direct {v7, v9, v8, v4}, LE1/C;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 204
    .line 205
    .line 206
    invoke-virtual {v0, v7}, LO1/c;->add(Ljava/lang/Object;)Z

    .line 207
    .line 208
    .line 209
    goto :goto_2

    .line 210
    :cond_6
    invoke-virtual {v0}, LO1/c;->f()V

    .line 211
    .line 212
    .line 213
    iput-boolean v2, v0, LO1/c;->i:Z

    .line 214
    .line 215
    iget p1, v0, LO1/c;->h:I

    .line 216
    .line 217
    if-lez p1, :cond_7

    .line 218
    .line 219
    goto :goto_4

    .line 220
    :cond_7
    sget-object v0, LO1/c;->j:LO1/c;

    .line 221
    .line 222
    :goto_4
    iput-object v0, v6, Lcom/djchany/iptv/ui/LiveActivity;->W:Ljava/lang/Object;

    .line 223
    .line 224
    iget-object p1, v6, Lcom/djchany/iptv/ui/LiveActivity;->T:LE1/n0;

    .line 225
    .line 226
    if-eqz p1, :cond_9

    .line 227
    .line 228
    invoke-virtual {p1, v0}, LE1/n0;->f(Ljava/util/List;)V

    .line 229
    .line 230
    .line 231
    iget-object p1, v6, Lcom/djchany/iptv/ui/LiveActivity;->R:Landroid/widget/TextView;

    .line 232
    .line 233
    if-eqz p1, :cond_8

    .line 234
    .line 235
    const/16 v0, 0x8

    .line 236
    .line 237
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 238
    .line 239
    .line 240
    invoke-static {v6}, Lcom/djchany/iptv/ui/LiveActivity;->p(Lcom/djchany/iptv/ui/LiveActivity;)V

    .line 241
    .line 242
    .line 243
    goto :goto_8

    .line 244
    :cond_8
    invoke-static {v5}, LZ1/g;->h(Ljava/lang/String;)V

    .line 245
    .line 246
    .line 247
    throw v3

    .line 248
    :cond_9
    const-string p1, "catAdapter"

    .line 249
    .line 250
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 251
    .line 252
    .line 253
    throw v3
    :try_end_2
    .catch Ljava/util/concurrent/CancellationException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 254
    :goto_5
    iget-object v0, v6, Lcom/djchany/iptv/ui/LiveActivity;->R:Landroid/widget/TextView;

    .line 255
    .line 256
    if-eqz v0, :cond_10

    .line 257
    .line 258
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 259
    .line 260
    .line 261
    move-result-object p1

    .line 262
    if-nez p1, :cond_a

    .line 263
    .line 264
    const-string p1, ""

    .line 265
    .line 266
    :cond_a
    sget-object v1, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 267
    .line 268
    const-string v2, "sp"

    .line 269
    .line 270
    if-eqz v1, :cond_f

    .line 271
    .line 272
    const-string v4, "device_mode"

    .line 273
    .line 274
    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 275
    .line 276
    .line 277
    move-result-object v1

    .line 278
    const-string v7, "mobile"

    .line 279
    .line 280
    invoke-static {v1, v7}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 281
    .line 282
    .line 283
    move-result v1

    .line 284
    if-nez v1, :cond_d

    .line 285
    .line 286
    sget-object v1, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 287
    .line 288
    if-eqz v1, :cond_c

    .line 289
    .line 290
    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 291
    .line 292
    .line 293
    move-result-object v1

    .line 294
    const-string v2, "tablet"

    .line 295
    .line 296
    invoke-static {v1, v2}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 297
    .line 298
    .line 299
    move-result v1

    .line 300
    if-eqz v1, :cond_b

    .line 301
    .line 302
    goto :goto_6

    .line 303
    :cond_b
    const-string v1, "Pulsa OK"

    .line 304
    .line 305
    goto :goto_7

    .line 306
    :cond_c
    invoke-static {v2}, LZ1/g;->h(Ljava/lang/String;)V

    .line 307
    .line 308
    .line 309
    throw v3

    .line 310
    :cond_d
    :goto_6
    const-string v1, "Toca"

    .line 311
    .line 312
    :goto_7
    new-instance v2, Ljava/lang/StringBuilder;

    .line 313
    .line 314
    const-string v4, "No se pudieron cargar los canales\n"

    .line 315
    .line 316
    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 317
    .line 318
    .line 319
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 320
    .line 321
    .line 322
    const-string p1, "\n\n"

    .line 323
    .line 324
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 325
    .line 326
    .line 327
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 328
    .line 329
    .line 330
    const-string p1, " para reintentar"

    .line 331
    .line 332
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 333
    .line 334
    .line 335
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 336
    .line 337
    .line 338
    move-result-object p1

    .line 339
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 340
    .line 341
    .line 342
    iget-object p1, v6, Lcom/djchany/iptv/ui/LiveActivity;->R:Landroid/widget/TextView;

    .line 343
    .line 344
    if-eqz p1, :cond_e

    .line 345
    .line 346
    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    .line 347
    .line 348
    .line 349
    :goto_8
    sget-object p1, LM1/k;->a:LM1/k;

    .line 350
    .line 351
    return-object p1

    .line 352
    :cond_e
    invoke-static {v5}, LZ1/g;->h(Ljava/lang/String;)V

    .line 353
    .line 354
    .line 355
    throw v3

    .line 356
    :cond_f
    invoke-static {v2}, LZ1/g;->h(Ljava/lang/String;)V

    .line 357
    .line 358
    .line 359
    throw v3

    .line 360
    :cond_10
    invoke-static {v5}, LZ1/g;->h(Ljava/lang/String;)V

    .line 361
    .line 362
    .line 363
    throw v3

    .line 364
    :goto_9
    throw p1
.end method
