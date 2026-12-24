.class public final LE1/q;
.super LS1/h;
.source "SourceFile"

# interfaces
.implements LY1/p;


# instance fields
.field public k:I

.field public synthetic l:Ljava/lang/Object;

.field public final synthetic m:Lcom/djchany/iptv/ui/HomeActivity;

.field public final synthetic n:LD1/s;


# direct methods
.method public constructor <init>(Lcom/djchany/iptv/ui/HomeActivity;LD1/s;LQ1/d;)V
    .locals 0

    .line 1
    iput-object p1, p0, LE1/q;->m:Lcom/djchany/iptv/ui/HomeActivity;

    .line 2
    .line 3
    iput-object p2, p0, LE1/q;->n:LD1/s;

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
    invoke-virtual {p0, p2, p1}, LE1/q;->k(LQ1/d;Ljava/lang/Object;)LQ1/d;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    check-cast p1, LE1/q;

    .line 10
    .line 11
    sget-object p2, LM1/k;->a:LM1/k;

    .line 12
    .line 13
    invoke-virtual {p1, p2}, LE1/q;->l(Ljava/lang/Object;)Ljava/lang/Object;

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
    new-instance v0, LE1/q;

    .line 2
    .line 3
    iget-object v1, p0, LE1/q;->m:Lcom/djchany/iptv/ui/HomeActivity;

    .line 4
    .line 5
    iget-object v2, p0, LE1/q;->n:LD1/s;

    .line 6
    .line 7
    invoke-direct {v0, v1, v2, p1}, LE1/q;-><init>(Lcom/djchany/iptv/ui/HomeActivity;LD1/s;LQ1/d;)V

    .line 8
    .line 9
    .line 10
    iput-object p2, v0, LE1/q;->l:Ljava/lang/Object;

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
    iget v1, p0, LE1/q;->k:I

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    const/4 v3, 0x1

    .line 7
    if-eqz v1, :cond_1

    .line 8
    .line 9
    if-ne v1, v3, :cond_0

    .line 10
    .line 11
    :try_start_0
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 12
    .line 13
    .line 14
    goto :goto_0

    .line 15
    :catchall_0
    move-exception p1

    .line 16
    goto :goto_1

    .line 17
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 18
    .line 19
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 20
    .line 21
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    throw p1

    .line 25
    :cond_1
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 26
    .line 27
    .line 28
    iget-object p1, p0, LE1/q;->l:Ljava/lang/Object;

    .line 29
    .line 30
    check-cast p1, Li2/r;

    .line 31
    .line 32
    sget-object p1, LD1/F;->a:LD1/F;

    .line 33
    .line 34
    sget-object p1, LD1/F;->c:LD1/a;

    .line 35
    .line 36
    if-nez p1, :cond_5

    .line 37
    .line 38
    :try_start_1
    invoke-static {}, LD1/F;->g()LB/g;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    iput v3, p0, LE1/q;->k:I

    .line 43
    .line 44
    invoke-virtual {p1, p0}, LB/g;->t(LS1/c;)Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    move-result-object p1

    .line 48
    if-ne p1, v0, :cond_2

    .line 49
    .line 50
    return-object v0

    .line 51
    :cond_2
    :goto_0
    check-cast p1, LD1/a;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 52
    .line 53
    goto :goto_2

    .line 54
    :goto_1
    invoke-static {p1}, Ly2/l;->x(Ljava/lang/Throwable;)LM1/f;

    .line 55
    .line 56
    .line 57
    move-result-object p1

    .line 58
    :goto_2
    instance-of v0, p1, LM1/f;

    .line 59
    .line 60
    if-eqz v0, :cond_3

    .line 61
    .line 62
    move-object p1, v2

    .line 63
    :cond_3
    check-cast p1, LD1/a;

    .line 64
    .line 65
    if-eqz p1, :cond_4

    .line 66
    .line 67
    sget-object v0, LD1/F;->a:LD1/F;

    .line 68
    .line 69
    sput-object p1, LD1/F;->c:LD1/a;

    .line 70
    .line 71
    goto :goto_3

    .line 72
    :cond_4
    move-object p1, v2

    .line 73
    :cond_5
    :goto_3
    sget-object v0, LM1/k;->a:LM1/k;

    .line 74
    .line 75
    const-string v1, "tvAccount"

    .line 76
    .line 77
    if-nez p1, :cond_9

    .line 78
    .line 79
    iget-object p1, p0, LE1/q;->m:Lcom/djchany/iptv/ui/HomeActivity;

    .line 80
    .line 81
    iget-object p1, p1, Lcom/djchany/iptv/ui/HomeActivity;->E:Landroid/widget/TextView;

    .line 82
    .line 83
    if-eqz p1, :cond_8

    .line 84
    .line 85
    iget-object v1, p0, LE1/q;->n:LD1/s;

    .line 86
    .line 87
    if-eqz v1, :cond_6

    .line 88
    .line 89
    iget-object v1, v1, LD1/s;->a:Ljava/lang/String;

    .line 90
    .line 91
    if-nez v1, :cond_7

    .line 92
    .line 93
    :cond_6
    const-string v1, ""

    .line 94
    .line 95
    :cond_7
    const-string v2, "\nSin conexi\u00f3n con el servidor"

    .line 96
    .line 97
    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object v1

    .line 101
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 102
    .line 103
    .line 104
    return-object v0

    .line 105
    :cond_8
    invoke-static {v1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 106
    .line 107
    .line 108
    throw v2

    .line 109
    :cond_9
    iget-object v4, p1, LD1/a;->c:Ljava/lang/Long;

    .line 110
    .line 111
    if-eqz v4, :cond_a

    .line 112
    .line 113
    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    .line 114
    .line 115
    .line 116
    move-result-wide v4

    .line 117
    sget-object v6, LE1/r0;->a:Lh2/e;

    .line 118
    .line 119
    new-instance v6, Ljava/text/SimpleDateFormat;

    .line 120
    .line 121
    const-string v7, "dd/MM/yyyy"

    .line 122
    .line 123
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    .line 124
    .line 125
    .line 126
    move-result-object v8

    .line 127
    invoke-direct {v6, v7, v8}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 128
    .line 129
    .line 130
    new-instance v7, Ljava/util/Date;

    .line 131
    .line 132
    invoke-direct {v7, v4, v5}, Ljava/util/Date;-><init>(J)V

    .line 133
    .line 134
    .line 135
    invoke-virtual {v6, v7}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    .line 136
    .line 137
    .line 138
    move-result-object v4

    .line 139
    const-string v5, "format(...)"

    .line 140
    .line 141
    invoke-static {v4, v5}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 142
    .line 143
    .line 144
    const-string v5, "Vence: "

    .line 145
    .line 146
    invoke-virtual {v5, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 147
    .line 148
    .line 149
    move-result-object v4

    .line 150
    if-nez v4, :cond_b

    .line 151
    .line 152
    :cond_a
    const-string v4, "Sin vencimiento"

    .line 153
    .line 154
    :cond_b
    iget-object v5, p0, LE1/q;->m:Lcom/djchany/iptv/ui/HomeActivity;

    .line 155
    .line 156
    iget-object v5, v5, Lcom/djchany/iptv/ui/HomeActivity;->E:Landroid/widget/TextView;

    .line 157
    .line 158
    if-eqz v5, :cond_13

    .line 159
    .line 160
    iget-object v1, p0, LE1/q;->n:LD1/s;

    .line 161
    .line 162
    if-eqz v1, :cond_c

    .line 163
    .line 164
    iget-object v1, v1, LD1/s;->a:Ljava/lang/String;

    .line 165
    .line 166
    if-nez v1, :cond_d

    .line 167
    .line 168
    :cond_c
    iget-object v1, p1, LD1/a;->a:Ljava/lang/String;

    .line 169
    .line 170
    :cond_d
    iget-object v6, p1, LD1/a;->a:Ljava/lang/String;

    .line 171
    .line 172
    iget v7, p1, LD1/a;->d:I

    .line 173
    .line 174
    iget v8, p1, LD1/a;->e:I

    .line 175
    .line 176
    new-instance v9, Ljava/lang/StringBuilder;

    .line 177
    .line 178
    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    .line 179
    .line 180
    .line 181
    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 182
    .line 183
    .line 184
    const-string v1, " \u00b7 "

    .line 185
    .line 186
    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 187
    .line 188
    .line 189
    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 190
    .line 191
    .line 192
    const-string v1, "\n"

    .line 193
    .line 194
    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 195
    .line 196
    .line 197
    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 198
    .line 199
    .line 200
    const-string v1, " \u00b7 Conexiones "

    .line 201
    .line 202
    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 203
    .line 204
    .line 205
    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 206
    .line 207
    .line 208
    const-string v1, "/"

    .line 209
    .line 210
    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 211
    .line 212
    .line 213
    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 214
    .line 215
    .line 216
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 217
    .line 218
    .line 219
    move-result-object v1

    .line 220
    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 221
    .line 222
    .line 223
    iget-object v1, p1, LD1/a;->c:Ljava/lang/Long;

    .line 224
    .line 225
    if-eqz v1, :cond_e

    .line 226
    .line 227
    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    .line 228
    .line 229
    .line 230
    move-result-wide v4

    .line 231
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 232
    .line 233
    .line 234
    move-result-wide v6

    .line 235
    sub-long/2addr v4, v6

    .line 236
    const-wide/32 v6, 0x5265c00

    .line 237
    .line 238
    .line 239
    div-long/2addr v4, v6

    .line 240
    new-instance v1, Ljava/lang/Long;

    .line 241
    .line 242
    invoke-direct {v1, v4, v5}, Ljava/lang/Long;-><init>(J)V

    .line 243
    .line 244
    .line 245
    goto :goto_4

    .line 246
    :cond_e
    move-object v1, v2

    .line 247
    :goto_4
    iget-object v4, p1, LD1/a;->b:Ljava/lang/String;

    .line 248
    .line 249
    const-string v5, "Active"

    .line 250
    .line 251
    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 252
    .line 253
    .line 254
    move-result v4

    .line 255
    if-nez v4, :cond_f

    .line 256
    .line 257
    iget-object v1, p0, LE1/q;->m:Lcom/djchany/iptv/ui/HomeActivity;

    .line 258
    .line 259
    iget-object p1, p1, LD1/a;->b:Ljava/lang/String;

    .line 260
    .line 261
    new-instance v2, Ljava/lang/StringBuilder;

    .line 262
    .line 263
    const-string v3, "Tu cuenta est\u00e1 "

    .line 264
    .line 265
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 266
    .line 267
    .line 268
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 269
    .line 270
    .line 271
    const-string p1, ". Contacta a tu proveedor."

    .line 272
    .line 273
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 274
    .line 275
    .line 276
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 277
    .line 278
    .line 279
    move-result-object p1

    .line 280
    invoke-static {v1, p1}, Lcom/djchany/iptv/ui/HomeActivity;->n(Lcom/djchany/iptv/ui/HomeActivity;Ljava/lang/String;)V

    .line 281
    .line 282
    .line 283
    goto :goto_6

    .line 284
    :cond_f
    if-eqz v1, :cond_11

    .line 285
    .line 286
    new-instance p1, Le2/c;

    .line 287
    .line 288
    const/4 v4, 0x0

    .line 289
    const/4 v5, 0x5

    .line 290
    invoke-direct {p1, v4, v5, v3}, Le2/a;-><init>(III)V

    .line 291
    .line 292
    .line 293
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    .line 294
    .line 295
    .line 296
    move-result-wide v3

    .line 297
    const-wide/32 v5, -0x80000000

    .line 298
    .line 299
    .line 300
    cmp-long v7, v5, v3

    .line 301
    .line 302
    if-gtz v7, :cond_10

    .line 303
    .line 304
    const-wide v5, 0x80000000L

    .line 305
    .line 306
    .line 307
    .line 308
    .line 309
    cmp-long v7, v3, v5

    .line 310
    .line 311
    if-gez v7, :cond_10

    .line 312
    .line 313
    long-to-int v4, v3

    .line 314
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 315
    .line 316
    .line 317
    move-result-object v3

    .line 318
    goto :goto_5

    .line 319
    :cond_10
    move-object v3, v2

    .line 320
    :goto_5
    if-eqz v3, :cond_11

    .line 321
    .line 322
    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    .line 323
    .line 324
    .line 325
    move-result v3

    .line 326
    if-ltz v3, :cond_11

    .line 327
    .line 328
    iget p1, p1, Le2/a;->h:I

    .line 329
    .line 330
    if-gt v3, p1, :cond_11

    .line 331
    .line 332
    iget-object p1, p0, LE1/q;->m:Lcom/djchany/iptv/ui/HomeActivity;

    .line 333
    .line 334
    new-instance v2, Ljava/lang/StringBuilder;

    .line 335
    .line 336
    const-string v3, "Tu cuenta vence en "

    .line 337
    .line 338
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 339
    .line 340
    .line 341
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 342
    .line 343
    .line 344
    const-string v1, " d\u00eda(s). \u00a1Renueva para no perder la se\u00f1al!"

    .line 345
    .line 346
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 347
    .line 348
    .line 349
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 350
    .line 351
    .line 352
    move-result-object v1

    .line 353
    invoke-static {p1, v1}, Lcom/djchany/iptv/ui/HomeActivity;->n(Lcom/djchany/iptv/ui/HomeActivity;Ljava/lang/String;)V

    .line 354
    .line 355
    .line 356
    goto :goto_6

    .line 357
    :cond_11
    iget-object p1, p0, LE1/q;->m:Lcom/djchany/iptv/ui/HomeActivity;

    .line 358
    .line 359
    iget-object p1, p1, Lcom/djchany/iptv/ui/HomeActivity;->F:Landroid/widget/TextView;

    .line 360
    .line 361
    if-eqz p1, :cond_12

    .line 362
    .line 363
    const/16 v1, 0x8

    .line 364
    .line 365
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 366
    .line 367
    .line 368
    :goto_6
    return-object v0

    .line 369
    :cond_12
    const-string p1, "tvWarn"

    .line 370
    .line 371
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 372
    .line 373
    .line 374
    throw v2

    .line 375
    :cond_13
    invoke-static {v1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 376
    .line 377
    .line 378
    throw v2
.end method
