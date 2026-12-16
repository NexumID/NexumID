.class public final synthetic LE1/d0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LY1/a;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Lcom/djchany/iptv/ui/SettingsActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/djchany/iptv/ui/SettingsActivity;I)V
    .locals 0

    .line 1
    iput p2, p0, LE1/d0;->g:I

    iput-object p1, p0, LE1/d0;->h:Lcom/djchany/iptv/ui/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .locals 13

    .line 1
    const-string v0, "Ingresa el PIN"

    .line 2
    .line 3
    const/4 v1, 0x3

    .line 4
    const/16 v2, 0xd

    .line 5
    .line 6
    const-string v3, "hide_adult"

    .line 7
    .line 8
    const-class v4, Lcom/djchany/iptv/ui/LoginActivity;

    .line 9
    .line 10
    const-string v5, "ctx"

    .line 11
    .line 12
    const/16 v6, 0x12

    .line 13
    .line 14
    const-string v7, ""

    .line 15
    .line 16
    const/4 v8, 0x0

    .line 17
    const/4 v9, 0x1

    .line 18
    const-string v10, "sp"

    .line 19
    .line 20
    const/4 v11, 0x0

    .line 21
    iget v12, p0, LE1/d0;->g:I

    .line 22
    .line 23
    packed-switch v12, :pswitch_data_0

    .line 24
    .line 25
    .line 26
    sget v0, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 27
    .line 28
    iget-object v0, p0, LE1/d0;->h:Lcom/djchany/iptv/ui/SettingsActivity;

    .line 29
    .line 30
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 31
    .line 32
    .line 33
    sget-object v1, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 34
    .line 35
    if-eqz v1, :cond_8

    .line 36
    .line 37
    const-string v2, "ua"

    .line 38
    .line 39
    invoke-interface {v1, v2, v11}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v1

    .line 43
    const-string v3, "Mozilla/5.0 (Linux; Android 10) AppleWebKit/537.36 (KHTML, like Gecko) DJChanyIPTV/1.0"

    .line 44
    .line 45
    if-eqz v1, :cond_1

    .line 46
    .line 47
    invoke-static {v1}, Lh2/g;->J0(Ljava/lang/CharSequence;)Z

    .line 48
    .line 49
    .line 50
    move-result v4

    .line 51
    if-nez v4, :cond_0

    .line 52
    .line 53
    goto :goto_0

    .line 54
    :cond_0
    move-object v1, v11

    .line 55
    :goto_0
    if-nez v1, :cond_2

    .line 56
    .line 57
    :cond_1
    move-object v1, v3

    .line 58
    :cond_2
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 59
    .line 60
    .line 61
    move-result v1

    .line 62
    if-eqz v1, :cond_3

    .line 63
    .line 64
    goto :goto_2

    .line 65
    :cond_3
    sget-object v1, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 66
    .line 67
    if-eqz v1, :cond_7

    .line 68
    .line 69
    invoke-interface {v1, v2, v11}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object v1

    .line 73
    if-eqz v1, :cond_6

    .line 74
    .line 75
    invoke-static {v1}, Lh2/g;->J0(Ljava/lang/CharSequence;)Z

    .line 76
    .line 77
    .line 78
    move-result v2

    .line 79
    if-nez v2, :cond_4

    .line 80
    .line 81
    move-object v11, v1

    .line 82
    :cond_4
    if-nez v11, :cond_5

    .line 83
    .line 84
    goto :goto_1

    .line 85
    :cond_5
    move-object v7, v11

    .line 86
    goto :goto_2

    .line 87
    :cond_6
    :goto_1
    move-object v7, v3

    .line 88
    :goto_2
    new-instance v1, LE1/f0;

    .line 89
    .line 90
    invoke-direct {v1, v0, v8}, LE1/f0;-><init>(Lcom/djchany/iptv/ui/SettingsActivity;I)V

    .line 91
    .line 92
    .line 93
    const-string v2, "User-Agent (deja vac\u00edo para el predeterminado)"

    .line 94
    .line 95
    invoke-virtual {v0, v2, v7, v9, v1}, Lcom/djchany/iptv/ui/SettingsActivity;->p(Ljava/lang/String;Ljava/lang/String;ILY1/l;)V

    .line 96
    .line 97
    .line 98
    sget-object v0, LM1/k;->a:LM1/k;

    .line 99
    .line 100
    return-object v0

    .line 101
    :cond_7
    invoke-static {v10}, LZ1/g;->h(Ljava/lang/String;)V

    .line 102
    .line 103
    .line 104
    throw v11

    .line 105
    :cond_8
    invoke-static {v10}, LZ1/g;->h(Ljava/lang/String;)V

    .line 106
    .line 107
    .line 108
    throw v11

    .line 109
    :pswitch_0
    sget v0, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 110
    .line 111
    const-string v0, "Alto"

    .line 112
    .line 113
    const-string v1, "M\u00e1ximo"

    .line 114
    .line 115
    const-string v2, "Normal"

    .line 116
    .line 117
    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object v0

    .line 121
    invoke-static {v0}, LN1/j;->s0([Ljava/lang/Object;)Ljava/util/List;

    .line 122
    .line 123
    .line 124
    move-result-object v0

    .line 125
    sget-object v1, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 126
    .line 127
    if-eqz v1, :cond_9

    .line 128
    .line 129
    const-string v2, "buffer"

    .line 130
    .line 131
    invoke-interface {v1, v2, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 132
    .line 133
    .line 134
    move-result v1

    .line 135
    new-instance v2, LD1/b;

    .line 136
    .line 137
    const/4 v3, 0x4

    .line 138
    invoke-direct {v2, v3}, LD1/b;-><init>(I)V

    .line 139
    .line 140
    .line 141
    const-string v3, "Buffer (m\u00e1s alto = menos cortes, m\u00e1s espera al iniciar)"

    .line 142
    .line 143
    iget-object v4, p0, LE1/d0;->h:Lcom/djchany/iptv/ui/SettingsActivity;

    .line 144
    .line 145
    invoke-virtual {v4, v3, v0, v1, v2}, Lcom/djchany/iptv/ui/SettingsActivity;->n(Ljava/lang/String;Ljava/util/List;ILY1/l;)V

    .line 146
    .line 147
    .line 148
    sget-object v0, LM1/k;->a:LM1/k;

    .line 149
    .line 150
    return-object v0

    .line 151
    :cond_9
    invoke-static {v10}, LZ1/g;->h(Ljava/lang/String;)V

    .line 152
    .line 153
    .line 154
    throw v11

    .line 155
    :pswitch_1
    sget v0, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 156
    .line 157
    sget-object v0, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 158
    .line 159
    if-eqz v0, :cond_a

    .line 160
    .line 161
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 162
    .line 163
    .line 164
    move-result-object v0

    .line 165
    const-string v1, "active"

    .line 166
    .line 167
    invoke-interface {v0, v1, v11}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 168
    .line 169
    .line 170
    move-result-object v0

    .line 171
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 172
    .line 173
    .line 174
    sget-object v0, LD1/F;->a:LD1/F;

    .line 175
    .line 176
    sput-object v11, LD1/F;->b:LB/g;

    .line 177
    .line 178
    sput-object v11, LD1/F;->c:LD1/a;

    .line 179
    .line 180
    invoke-static {}, LD1/F;->a()V

    .line 181
    .line 182
    .line 183
    new-instance v0, Landroid/content/Intent;

    .line 184
    .line 185
    iget-object v1, p0, LE1/d0;->h:Lcom/djchany/iptv/ui/SettingsActivity;

    .line 186
    .line 187
    invoke-direct {v0, v1, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 188
    .line 189
    .line 190
    const v2, 0x10008000

    .line 191
    .line 192
    .line 193
    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 194
    .line 195
    .line 196
    move-result-object v0

    .line 197
    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 198
    .line 199
    .line 200
    invoke-virtual {v1}, Landroid/app/Activity;->finish()V

    .line 201
    .line 202
    .line 203
    sget-object v0, LM1/k;->a:LM1/k;

    .line 204
    .line 205
    return-object v0

    .line 206
    :cond_a
    invoke-static {v10}, LZ1/g;->h(Ljava/lang/String;)V

    .line 207
    .line 208
    .line 209
    throw v11

    .line 210
    :pswitch_2
    sget v0, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 211
    .line 212
    new-instance v0, LE1/f0;

    .line 213
    .line 214
    iget-object v1, p0, LE1/d0;->h:Lcom/djchany/iptv/ui/SettingsActivity;

    .line 215
    .line 216
    invoke-direct {v0, v1, v9}, LE1/f0;-><init>(Lcom/djchany/iptv/ui/SettingsActivity;I)V

    .line 217
    .line 218
    .line 219
    const-string v2, "Nuevo PIN (4 d\u00edgitos)"

    .line 220
    .line 221
    invoke-virtual {v1, v2, v7, v6, v0}, Lcom/djchany/iptv/ui/SettingsActivity;->p(Ljava/lang/String;Ljava/lang/String;ILY1/l;)V

    .line 222
    .line 223
    .line 224
    sget-object v0, LM1/k;->a:LM1/k;

    .line 225
    .line 226
    return-object v0

    .line 227
    :pswitch_3
    sget v0, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 228
    .line 229
    sget-object v0, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 230
    .line 231
    if-eqz v0, :cond_b

    .line 232
    .line 233
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 234
    .line 235
    .line 236
    move-result-object v0

    .line 237
    invoke-interface {v0, v3, v8}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 238
    .line 239
    .line 240
    move-result-object v0

    .line 241
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 242
    .line 243
    .line 244
    iget-object v0, p0, LE1/d0;->h:Lcom/djchany/iptv/ui/SettingsActivity;

    .line 245
    .line 246
    invoke-virtual {v0}, Lcom/djchany/iptv/ui/SettingsActivity;->q()V

    .line 247
    .line 248
    .line 249
    const-string v1, "Control parental desactivado"

    .line 250
    .line 251
    invoke-static {v0, v1}, LE1/r0;->h(Landroid/content/Context;Ljava/lang/String;)V

    .line 252
    .line 253
    .line 254
    sget-object v0, LM1/k;->a:LM1/k;

    .line 255
    .line 256
    return-object v0

    .line 257
    :cond_b
    invoke-static {v10}, LZ1/g;->h(Ljava/lang/String;)V

    .line 258
    .line 259
    .line 260
    throw v11

    .line 261
    :pswitch_4
    sget v0, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 262
    .line 263
    iget-object v0, p0, LE1/d0;->h:Lcom/djchany/iptv/ui/SettingsActivity;

    .line 264
    .line 265
    invoke-static {v0, v5}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 266
    .line 267
    .line 268
    new-instance v1, Landroid/content/Intent;

    .line 269
    .line 270
    invoke-direct {v1, v0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 271
    .line 272
    .line 273
    const-string v2, "manage"

    .line 274
    .line 275
    invoke-virtual {v1, v2, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 276
    .line 277
    .line 278
    move-result-object v1

    .line 279
    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 280
    .line 281
    .line 282
    sget-object v0, LM1/k;->a:LM1/k;

    .line 283
    .line 284
    return-object v0

    .line 285
    :pswitch_5
    sget v0, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 286
    .line 287
    const-string v0, "MPEG-TS (.ts) \u2014 recomendado"

    .line 288
    .line 289
    const-string v1, "HLS (.m3u8)"

    .line 290
    .line 291
    filled-new-array {v0, v1}, [Ljava/lang/String;

    .line 292
    .line 293
    .line 294
    move-result-object v0

    .line 295
    invoke-static {v0}, LN1/j;->s0([Ljava/lang/Object;)Ljava/util/List;

    .line 296
    .line 297
    .line 298
    move-result-object v0

    .line 299
    sget-object v1, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 300
    .line 301
    if-eqz v1, :cond_d

    .line 302
    .line 303
    const-string v2, "live_fmt"

    .line 304
    .line 305
    const-string v3, "ts"

    .line 306
    .line 307
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 308
    .line 309
    .line 310
    move-result-object v1

    .line 311
    if-nez v1, :cond_c

    .line 312
    .line 313
    goto :goto_3

    .line 314
    :cond_c
    move-object v3, v1

    .line 315
    :goto_3
    const-string v1, "m3u8"

    .line 316
    .line 317
    invoke-virtual {v3, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 318
    .line 319
    .line 320
    move-result v1

    .line 321
    new-instance v2, LD1/b;

    .line 322
    .line 323
    const/4 v3, 0x5

    .line 324
    invoke-direct {v2, v3}, LD1/b;-><init>(I)V

    .line 325
    .line 326
    .line 327
    const-string v3, "Formato de TV en vivo"

    .line 328
    .line 329
    iget-object v4, p0, LE1/d0;->h:Lcom/djchany/iptv/ui/SettingsActivity;

    .line 330
    .line 331
    invoke-virtual {v4, v3, v0, v1, v2}, Lcom/djchany/iptv/ui/SettingsActivity;->n(Ljava/lang/String;Ljava/util/List;ILY1/l;)V

    .line 332
    .line 333
    .line 334
    sget-object v0, LM1/k;->a:LM1/k;

    .line 335
    .line 336
    return-object v0

    .line 337
    :cond_d
    invoke-static {v10}, LZ1/g;->h(Ljava/lang/String;)V

    .line 338
    .line 339
    .line 340
    throw v11

    .line 341
    :pswitch_6
    sget v0, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 342
    .line 343
    iget-object v0, p0, LE1/d0;->h:Lcom/djchany/iptv/ui/SettingsActivity;

    .line 344
    .line 345
    invoke-static {v0, v5}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 346
    .line 347
    .line 348
    new-instance v1, Landroid/content/Intent;

    .line 349
    .line 350
    const-class v2, Lcom/djchany/iptv/ui/ModeActivity;

    .line 351
    .line 352
    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 353
    .line 354
    .line 355
    const-string v2, "change"

    .line 356
    .line 357
    invoke-virtual {v1, v2, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 358
    .line 359
    .line 360
    move-result-object v1

    .line 361
    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 362
    .line 363
    .line 364
    sget-object v0, LM1/k;->a:LM1/k;

    .line 365
    .line 366
    return-object v0

    .line 367
    :pswitch_7
    sget v0, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 368
    .line 369
    iget-object v0, p0, LE1/d0;->h:Lcom/djchany/iptv/ui/SettingsActivity;

    .line 370
    .line 371
    invoke-static {v0, v5}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 372
    .line 373
    .line 374
    new-instance v1, Landroid/content/Intent;

    .line 375
    .line 376
    const-class v2, Lcom/djchany/iptv/ui/ActivationActivity;

    .line 377
    .line 378
    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 379
    .line 380
    .line 381
    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 382
    .line 383
    .line 384
    sget-object v0, LM1/k;->a:LM1/k;

    .line 385
    .line 386
    return-object v0

    .line 387
    :pswitch_8
    sget v0, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 388
    .line 389
    new-instance v0, LE1/d0;

    .line 390
    .line 391
    iget-object v1, p0, LE1/d0;->h:Lcom/djchany/iptv/ui/SettingsActivity;

    .line 392
    .line 393
    invoke-direct {v0, v1, v2}, LE1/d0;-><init>(Lcom/djchany/iptv/ui/SettingsActivity;I)V

    .line 394
    .line 395
    .line 396
    const-string v2, "\u00bfCerrar la sesi\u00f3n de esta lista?"

    .line 397
    .line 398
    invoke-virtual {v1, v2, v0}, Lcom/djchany/iptv/ui/SettingsActivity;->o(Ljava/lang/String;LY1/a;)V

    .line 399
    .line 400
    .line 401
    sget-object v0, LM1/k;->a:LM1/k;

    .line 402
    .line 403
    return-object v0

    .line 404
    :pswitch_9
    sget v0, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 405
    .line 406
    iget-object v0, p0, LE1/d0;->h:Lcom/djchany/iptv/ui/SettingsActivity;

    .line 407
    .line 408
    const-string v2, "activity"

    .line 409
    .line 410
    invoke-static {v0, v2}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 411
    .line 412
    .line 413
    invoke-static {v0}, Landroidx/lifecycle/H;->d(Landroidx/lifecycle/u;)Landroidx/lifecycle/p;

    .line 414
    .line 415
    .line 416
    move-result-object v2

    .line 417
    new-instance v3, LE1/t0;

    .line 418
    .line 419
    invoke-direct {v3, v9, v0, v11}, LE1/t0;-><init>(ZLh/l;LQ1/d;)V

    .line 420
    .line 421
    .line 422
    invoke-static {v2, v11, v3, v1}, Li2/u;->l(Li2/r;Lj2/c;LY1/p;I)Li2/f0;

    .line 423
    .line 424
    .line 425
    sget-object v0, LM1/k;->a:LM1/k;

    .line 426
    .line 427
    return-object v0

    .line 428
    :pswitch_a
    sget v0, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 429
    .line 430
    new-instance v0, LC1/a;

    .line 431
    .line 432
    invoke-direct {v0, v2}, LC1/a;-><init>(I)V

    .line 433
    .line 434
    .line 435
    const-string v1, "\u00bfBorrar el historial de reproducci\u00f3n?"

    .line 436
    .line 437
    iget-object v2, p0, LE1/d0;->h:Lcom/djchany/iptv/ui/SettingsActivity;

    .line 438
    .line 439
    invoke-virtual {v2, v1, v0}, Lcom/djchany/iptv/ui/SettingsActivity;->o(Ljava/lang/String;LY1/a;)V

    .line 440
    .line 441
    .line 442
    sget-object v0, LM1/k;->a:LM1/k;

    .line 443
    .line 444
    return-object v0

    .line 445
    :pswitch_b
    sget v0, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 446
    .line 447
    sget-object v0, LD1/F;->a:LD1/F;

    .line 448
    .line 449
    invoke-static {}, LD1/F;->a()V

    .line 450
    .line 451
    .line 452
    const-string v0, "Contenido actualizado. Se volver\u00e1 a descargar al abrir cada secci\u00f3n."

    .line 453
    .line 454
    iget-object v1, p0, LE1/d0;->h:Lcom/djchany/iptv/ui/SettingsActivity;

    .line 455
    .line 456
    invoke-static {v1, v0}, LE1/r0;->h(Landroid/content/Context;Ljava/lang/String;)V

    .line 457
    .line 458
    .line 459
    sget-object v0, LM1/k;->a:LM1/k;

    .line 460
    .line 461
    return-object v0

    .line 462
    :pswitch_c
    sget v1, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 463
    .line 464
    iget-object v1, p0, LE1/d0;->h:Lcom/djchany/iptv/ui/SettingsActivity;

    .line 465
    .line 466
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 467
    .line 468
    .line 469
    new-instance v2, LE1/d0;

    .line 470
    .line 471
    const/16 v3, 0xc

    .line 472
    .line 473
    invoke-direct {v2, v1, v3}, LE1/d0;-><init>(Lcom/djchany/iptv/ui/SettingsActivity;I)V

    .line 474
    .line 475
    .line 476
    new-instance v3, LE1/h0;

    .line 477
    .line 478
    invoke-direct {v3, v2, v8, v1}, LE1/h0;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 479
    .line 480
    .line 481
    invoke-virtual {v1, v0, v7, v6, v3}, Lcom/djchany/iptv/ui/SettingsActivity;->p(Ljava/lang/String;Ljava/lang/String;ILY1/l;)V

    .line 482
    .line 483
    .line 484
    sget-object v0, LM1/k;->a:LM1/k;

    .line 485
    .line 486
    return-object v0

    .line 487
    :pswitch_d
    sget v0, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 488
    .line 489
    iget-object v0, p0, LE1/d0;->h:Lcom/djchany/iptv/ui/SettingsActivity;

    .line 490
    .line 491
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 492
    .line 493
    .line 494
    invoke-static {v0}, Landroidx/lifecycle/H;->d(Landroidx/lifecycle/u;)Landroidx/lifecycle/p;

    .line 495
    .line 496
    .line 497
    move-result-object v2

    .line 498
    new-instance v3, LE1/j0;

    .line 499
    .line 500
    invoke-direct {v3, v0, v11}, LE1/j0;-><init>(Lcom/djchany/iptv/ui/SettingsActivity;LQ1/d;)V

    .line 501
    .line 502
    .line 503
    invoke-static {v2, v11, v3, v1}, Li2/u;->l(Li2/r;Lj2/c;LY1/p;I)Li2/f0;

    .line 504
    .line 505
    .line 506
    sget-object v0, LM1/k;->a:LM1/k;

    .line 507
    .line 508
    return-object v0

    .line 509
    :pswitch_e
    sget v1, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 510
    .line 511
    iget-object v1, p0, LE1/d0;->h:Lcom/djchany/iptv/ui/SettingsActivity;

    .line 512
    .line 513
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 514
    .line 515
    .line 516
    sget-object v2, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 517
    .line 518
    if-eqz v2, :cond_10

    .line 519
    .line 520
    invoke-interface {v2, v3, v9}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 521
    .line 522
    .line 523
    move-result v2

    .line 524
    if-eqz v2, :cond_e

    .line 525
    .line 526
    new-instance v2, LE1/d0;

    .line 527
    .line 528
    const/16 v3, 0xb

    .line 529
    .line 530
    invoke-direct {v2, v1, v3}, LE1/d0;-><init>(Lcom/djchany/iptv/ui/SettingsActivity;I)V

    .line 531
    .line 532
    .line 533
    new-instance v3, LE1/h0;

    .line 534
    .line 535
    invoke-direct {v3, v2, v8, v1}, LE1/h0;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 536
    .line 537
    .line 538
    invoke-virtual {v1, v0, v7, v6, v3}, Lcom/djchany/iptv/ui/SettingsActivity;->p(Ljava/lang/String;Ljava/lang/String;ILY1/l;)V

    .line 539
    .line 540
    .line 541
    goto :goto_4

    .line 542
    :cond_e
    sget-object v0, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 543
    .line 544
    if-eqz v0, :cond_f

    .line 545
    .line 546
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 547
    .line 548
    .line 549
    move-result-object v0

    .line 550
    invoke-interface {v0, v3, v9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 551
    .line 552
    .line 553
    move-result-object v0

    .line 554
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 555
    .line 556
    .line 557
    invoke-virtual {v1}, Lcom/djchany/iptv/ui/SettingsActivity;->q()V

    .line 558
    .line 559
    .line 560
    const-string v0, "Control parental activado"

    .line 561
    .line 562
    invoke-static {v1, v0}, LE1/r0;->h(Landroid/content/Context;Ljava/lang/String;)V

    .line 563
    .line 564
    .line 565
    :goto_4
    sget-object v0, LM1/k;->a:LM1/k;

    .line 566
    .line 567
    return-object v0

    .line 568
    :cond_f
    invoke-static {v10}, LZ1/g;->h(Ljava/lang/String;)V

    .line 569
    .line 570
    .line 571
    throw v11

    .line 572
    :cond_10
    invoke-static {v10}, LZ1/g;->h(Ljava/lang/String;)V

    .line 573
    .line 574
    .line 575
    throw v11

    .line 576
    nop

    .line 577
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
