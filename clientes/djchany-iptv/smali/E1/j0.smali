.class public final LE1/j0;
.super LS1/h;
.source "SourceFile"

# interfaces
.implements LY1/p;


# instance fields
.field public k:I

.field public synthetic l:Ljava/lang/Object;

.field public final synthetic m:Lcom/djchany/iptv/ui/SettingsActivity;


# direct methods
.method public constructor <init>(Lcom/djchany/iptv/ui/SettingsActivity;LQ1/d;)V
    .locals 0

    .line 1
    iput-object p1, p0, LE1/j0;->m:Lcom/djchany/iptv/ui/SettingsActivity;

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
    invoke-virtual {p0, p2, p1}, LE1/j0;->k(LQ1/d;Ljava/lang/Object;)LQ1/d;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    check-cast p1, LE1/j0;

    .line 10
    .line 11
    sget-object p2, LM1/k;->a:LM1/k;

    .line 12
    .line 13
    invoke-virtual {p1, p2}, LE1/j0;->l(Ljava/lang/Object;)Ljava/lang/Object;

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
    new-instance v0, LE1/j0;

    .line 2
    .line 3
    iget-object v1, p0, LE1/j0;->m:Lcom/djchany/iptv/ui/SettingsActivity;

    .line 4
    .line 5
    invoke-direct {v0, v1, p1}, LE1/j0;-><init>(Lcom/djchany/iptv/ui/SettingsActivity;LQ1/d;)V

    .line 6
    .line 7
    .line 8
    iput-object p2, v0, LE1/j0;->l:Ljava/lang/Object;

    .line 9
    .line 10
    return-object v0
.end method

.method public final l(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    .line 1
    sget-object v0, LR1/a;->g:LR1/a;

    .line 2
    .line 3
    iget v1, p0, LE1/j0;->k:I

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
    iget-object v0, p0, LE1/j0;->l:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast v0, LD1/s;

    .line 14
    .line 15
    :try_start_0
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 16
    .line 17
    .line 18
    goto :goto_2

    .line 19
    :catchall_0
    move-exception p1

    .line 20
    goto :goto_4

    .line 21
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 22
    .line 23
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 24
    .line 25
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    throw p1

    .line 29
    :cond_1
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 30
    .line 31
    .line 32
    iget-object p1, p0, LE1/j0;->l:Ljava/lang/Object;

    .line 33
    .line 34
    check-cast p1, Li2/r;

    .line 35
    .line 36
    sget-object p1, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 37
    .line 38
    if-eqz p1, :cond_10

    .line 39
    .line 40
    const-string v1, "active"

    .line 41
    .line 42
    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object p1

    .line 46
    if-eqz p1, :cond_4

    .line 47
    .line 48
    invoke-static {}, Ly2/l;->E()Ljava/util/List;

    .line 49
    .line 50
    .line 51
    move-result-object v1

    .line 52
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 53
    .line 54
    .line 55
    move-result-object v1

    .line 56
    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 57
    .line 58
    .line 59
    move-result v4

    .line 60
    if-eqz v4, :cond_3

    .line 61
    .line 62
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    move-result-object v4

    .line 66
    move-object v5, v4

    .line 67
    check-cast v5, LD1/s;

    .line 68
    .line 69
    invoke-virtual {v5}, LD1/s;->b()Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object v5

    .line 73
    invoke-static {v5, p1}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 74
    .line 75
    .line 76
    move-result v5

    .line 77
    if-eqz v5, :cond_2

    .line 78
    .line 79
    goto :goto_0

    .line 80
    :cond_3
    move-object v4, v2

    .line 81
    :goto_0
    check-cast v4, LD1/s;

    .line 82
    .line 83
    goto :goto_1

    .line 84
    :cond_4
    move-object v4, v2

    .line 85
    :goto_1
    :try_start_1
    sget-object p1, LD1/F;->a:LD1/F;

    .line 86
    .line 87
    invoke-static {}, LD1/F;->g()LB/g;

    .line 88
    .line 89
    .line 90
    move-result-object p1

    .line 91
    iput-object v4, p0, LE1/j0;->l:Ljava/lang/Object;

    .line 92
    .line 93
    iput v3, p0, LE1/j0;->k:I

    .line 94
    .line 95
    invoke-virtual {p1, p0}, LB/g;->t(LS1/c;)Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 99
    if-ne p1, v0, :cond_5

    .line 100
    .line 101
    return-object v0

    .line 102
    :cond_5
    move-object v0, v4

    .line 103
    :goto_2
    :try_start_2
    check-cast p1, LD1/a;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 104
    .line 105
    goto :goto_5

    .line 106
    :goto_3
    move-object v0, v4

    .line 107
    goto :goto_4

    .line 108
    :catchall_1
    move-exception p1

    .line 109
    goto :goto_3

    .line 110
    :goto_4
    invoke-static {p1}, Ly2/l;->x(Ljava/lang/Throwable;)LM1/f;

    .line 111
    .line 112
    .line 113
    move-result-object p1

    .line 114
    :goto_5
    instance-of v1, p1, LM1/f;

    .line 115
    .line 116
    if-eqz v1, :cond_6

    .line 117
    .line 118
    move-object p1, v2

    .line 119
    :cond_6
    check-cast p1, LD1/a;

    .line 120
    .line 121
    if-eqz p1, :cond_7

    .line 122
    .line 123
    sget-object v1, LD1/F;->a:LD1/F;

    .line 124
    .line 125
    sput-object p1, LD1/F;->c:LD1/a;

    .line 126
    .line 127
    goto :goto_6

    .line 128
    :cond_7
    move-object p1, v2

    .line 129
    :goto_6
    if-nez p1, :cond_8

    .line 130
    .line 131
    const-string p1, "No se pudo consultar la cuenta en el servidor."

    .line 132
    .line 133
    goto/16 :goto_a

    .line 134
    .line 135
    :cond_8
    new-instance v1, Ljava/lang/StringBuilder;

    .line 136
    .line 137
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 138
    .line 139
    .line 140
    const-string v3, "-"

    .line 141
    .line 142
    if-eqz v0, :cond_9

    .line 143
    .line 144
    iget-object v4, v0, LD1/s;->a:Ljava/lang/String;

    .line 145
    .line 146
    if-nez v4, :cond_a

    .line 147
    .line 148
    :cond_9
    move-object v4, v3

    .line 149
    :cond_a
    const-string v5, "Lista: "

    .line 150
    .line 151
    invoke-virtual {v5, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 152
    .line 153
    .line 154
    move-result-object v4

    .line 155
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 156
    .line 157
    .line 158
    const/16 v4, 0xa

    .line 159
    .line 160
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 161
    .line 162
    .line 163
    if-eqz v0, :cond_c

    .line 164
    .line 165
    iget-object v0, v0, LD1/s;->b:Ljava/lang/String;

    .line 166
    .line 167
    if-nez v0, :cond_b

    .line 168
    .line 169
    goto :goto_7

    .line 170
    :cond_b
    move-object v3, v0

    .line 171
    :cond_c
    :goto_7
    const-string v0, "Servidor: "

    .line 172
    .line 173
    invoke-virtual {v0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 174
    .line 175
    .line 176
    move-result-object v0

    .line 177
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 178
    .line 179
    .line 180
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 181
    .line 182
    .line 183
    iget-object v0, p1, LD1/a;->a:Ljava/lang/String;

    .line 184
    .line 185
    new-instance v3, Ljava/lang/StringBuilder;

    .line 186
    .line 187
    const-string v5, "Usuario: "

    .line 188
    .line 189
    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 190
    .line 191
    .line 192
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 193
    .line 194
    .line 195
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 196
    .line 197
    .line 198
    move-result-object v0

    .line 199
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 200
    .line 201
    .line 202
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 203
    .line 204
    .line 205
    iget-object v0, p1, LD1/a;->b:Ljava/lang/String;

    .line 206
    .line 207
    iget-boolean v3, p1, LD1/a;->f:Z

    .line 208
    .line 209
    if-eqz v3, :cond_d

    .line 210
    .line 211
    const-string v3, " (prueba)"

    .line 212
    .line 213
    goto :goto_8

    .line 214
    :cond_d
    const-string v3, ""

    .line 215
    .line 216
    :goto_8
    new-instance v5, Ljava/lang/StringBuilder;

    .line 217
    .line 218
    const-string v6, "Estado: "

    .line 219
    .line 220
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 221
    .line 222
    .line 223
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 224
    .line 225
    .line 226
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 227
    .line 228
    .line 229
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 230
    .line 231
    .line 232
    move-result-object v0

    .line 233
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 234
    .line 235
    .line 236
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 237
    .line 238
    .line 239
    iget-object v0, p1, LD1/a;->c:Ljava/lang/Long;

    .line 240
    .line 241
    if-eqz v0, :cond_e

    .line 242
    .line 243
    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    .line 244
    .line 245
    .line 246
    move-result-wide v5

    .line 247
    sget-object v0, LE1/r0;->a:Lh2/e;

    .line 248
    .line 249
    new-instance v0, Ljava/text/SimpleDateFormat;

    .line 250
    .line 251
    const-string v3, "dd/MM/yyyy"

    .line 252
    .line 253
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    .line 254
    .line 255
    .line 256
    move-result-object v7

    .line 257
    invoke-direct {v0, v3, v7}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 258
    .line 259
    .line 260
    new-instance v3, Ljava/util/Date;

    .line 261
    .line 262
    invoke-direct {v3, v5, v6}, Ljava/util/Date;-><init>(J)V

    .line 263
    .line 264
    .line 265
    invoke-virtual {v0, v3}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    .line 266
    .line 267
    .line 268
    move-result-object v0

    .line 269
    const-string v3, "format(...)"

    .line 270
    .line 271
    invoke-static {v0, v3}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 272
    .line 273
    .line 274
    goto :goto_9

    .line 275
    :cond_e
    const-string v0, "Sin vencimiento"

    .line 276
    .line 277
    :goto_9
    const-string v3, "Vence: "

    .line 278
    .line 279
    invoke-virtual {v3, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 280
    .line 281
    .line 282
    move-result-object v0

    .line 283
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 284
    .line 285
    .line 286
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 287
    .line 288
    .line 289
    iget v0, p1, LD1/a;->d:I

    .line 290
    .line 291
    iget p1, p1, LD1/a;->e:I

    .line 292
    .line 293
    new-instance v3, Ljava/lang/StringBuilder;

    .line 294
    .line 295
    const-string v4, "Conexiones: "

    .line 296
    .line 297
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 298
    .line 299
    .line 300
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 301
    .line 302
    .line 303
    const-string v0, " de "

    .line 304
    .line 305
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 306
    .line 307
    .line 308
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 309
    .line 310
    .line 311
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 312
    .line 313
    .line 314
    move-result-object p1

    .line 315
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 316
    .line 317
    .line 318
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 319
    .line 320
    .line 321
    move-result-object p1

    .line 322
    const-string v0, "toString(...)"

    .line 323
    .line 324
    invoke-static {p1, v0}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 325
    .line 326
    .line 327
    :goto_a
    iget-object v0, p0, LE1/j0;->m:Lcom/djchany/iptv/ui/SettingsActivity;

    .line 328
    .line 329
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    .line 330
    .line 331
    .line 332
    move-result v0

    .line 333
    if-nez v0, :cond_f

    .line 334
    .line 335
    new-instance v0, Lh/h;

    .line 336
    .line 337
    iget-object v1, p0, LE1/j0;->m:Lcom/djchany/iptv/ui/SettingsActivity;

    .line 338
    .line 339
    invoke-direct {v0, v1}, Lh/h;-><init>(Landroid/content/Context;)V

    .line 340
    .line 341
    .line 342
    const-string v1, "Cuenta"

    .line 343
    .line 344
    invoke-virtual {v0, v1}, Lh/h;->setTitle(Ljava/lang/CharSequence;)Lh/h;

    .line 345
    .line 346
    .line 347
    move-result-object v0

    .line 348
    iget-object v1, v0, Lh/h;->a:Lh/d;

    .line 349
    .line 350
    iput-object p1, v1, Lh/d;->f:Ljava/lang/String;

    .line 351
    .line 352
    const-string p1, "OK"

    .line 353
    .line 354
    iput-object p1, v1, Lh/d;->g:Ljava/lang/CharSequence;

    .line 355
    .line 356
    iput-object v2, v1, Lh/d;->h:Landroid/content/DialogInterface$OnClickListener;

    .line 357
    .line 358
    invoke-virtual {v0}, Lh/h;->a()Lh/i;

    .line 359
    .line 360
    .line 361
    :cond_f
    sget-object p1, LM1/k;->a:LM1/k;

    .line 362
    .line 363
    return-object p1

    .line 364
    :cond_10
    const-string p1, "sp"

    .line 365
    .line 366
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 367
    .line 368
    .line 369
    throw v2
.end method
