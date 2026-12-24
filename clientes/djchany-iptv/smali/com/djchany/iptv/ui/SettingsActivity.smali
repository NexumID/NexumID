.class public final Lcom/djchany/iptv/ui/SettingsActivity;
.super Lh/l;
.source "SourceFile"


# static fields
.field public static final synthetic F:I


# instance fields
.field public E:LE1/n0;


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
.method public final n(Ljava/lang/String;Ljava/util/List;ILY1/l;)V
    .locals 2

    .line 1
    new-instance v0, Lh/h;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Lh/h;-><init>(Landroid/content/Context;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p1}, Lh/h;->setTitle(Ljava/lang/CharSequence;)Lh/h;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    const/4 v0, 0x0

    .line 11
    new-array v0, v0, [Ljava/lang/String;

    .line 12
    .line 13
    invoke-interface {p2, v0}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p2

    .line 17
    check-cast p2, [Ljava/lang/CharSequence;

    .line 18
    .line 19
    new-instance v0, LE1/K;

    .line 20
    .line 21
    const/4 v1, 0x2

    .line 22
    invoke-direct {v0, p4, v1, p0}, LE1/K;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 23
    .line 24
    .line 25
    iget-object p4, p1, Lh/h;->a:Lh/d;

    .line 26
    .line 27
    iput-object p2, p4, Lh/d;->m:[Ljava/lang/CharSequence;

    .line 28
    .line 29
    iput-object v0, p4, Lh/d;->o:Landroid/content/DialogInterface$OnClickListener;

    .line 30
    .line 31
    iput p3, p4, Lh/d;->r:I

    .line 32
    .line 33
    const/4 p2, 0x1

    .line 34
    iput-boolean p2, p4, Lh/d;->q:Z

    .line 35
    .line 36
    const-string p2, "Cancelar"

    .line 37
    .line 38
    iput-object p2, p4, Lh/d;->i:Ljava/lang/CharSequence;

    .line 39
    .line 40
    const/4 p2, 0x0

    .line 41
    iput-object p2, p4, Lh/d;->j:Landroid/content/DialogInterface$OnClickListener;

    .line 42
    .line 43
    invoke-virtual {p1}, Lh/h;->a()Lh/i;

    .line 44
    .line 45
    .line 46
    return-void
.end method

.method public final o(Ljava/lang/String;LY1/a;)V
    .locals 3

    .line 1
    new-instance v0, Lh/h;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Lh/h;-><init>(Landroid/content/Context;)V

    .line 4
    .line 5
    .line 6
    iget-object v1, v0, Lh/h;->a:Lh/d;

    .line 7
    .line 8
    iput-object p1, v1, Lh/d;->f:Ljava/lang/String;

    .line 9
    .line 10
    new-instance p1, LE1/K;

    .line 11
    .line 12
    const/4 v2, 0x1

    .line 13
    invoke-direct {p1, p2, v2, p0}, LE1/K;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    const-string p2, "S\u00ed"

    .line 17
    .line 18
    iput-object p2, v1, Lh/d;->g:Ljava/lang/CharSequence;

    .line 19
    .line 20
    iput-object p1, v1, Lh/d;->h:Landroid/content/DialogInterface$OnClickListener;

    .line 21
    .line 22
    const-string p1, "No"

    .line 23
    .line 24
    iput-object p1, v1, Lh/d;->i:Ljava/lang/CharSequence;

    .line 25
    .line 26
    const/4 p1, 0x0

    .line 27
    iput-object p1, v1, Lh/d;->j:Landroid/content/DialogInterface$OnClickListener;

    .line 28
    .line 29
    invoke-virtual {v0}, Lh/h;->a()Lh/i;

    .line 30
    .line 31
    .line 32
    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    const/16 v1, 0xc

    .line 4
    .line 5
    const/16 v2, 0xb

    .line 6
    .line 7
    const/4 v3, 0x3

    .line 8
    const/16 v4, 0xf

    .line 9
    .line 10
    const/16 v5, 0xe

    .line 11
    .line 12
    const/16 v6, 0xa

    .line 13
    .line 14
    const/16 v7, 0x9

    .line 15
    .line 16
    const/16 v8, 0x8

    .line 17
    .line 18
    const/4 v9, 0x1

    .line 19
    const/4 v10, 0x2

    .line 20
    const/4 v13, 0x0

    .line 21
    const/4 v15, 0x7

    .line 22
    invoke-super/range {p0 .. p1}, Lh/l;->onCreate(Landroid/os/Bundle;)V

    .line 23
    .line 24
    .line 25
    sget-object v14, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 26
    .line 27
    const/4 v11, 0x0

    .line 28
    if-eqz v14, :cond_2

    .line 29
    .line 30
    const-string v12, "device_mode"

    .line 31
    .line 32
    invoke-interface {v14, v12, v11}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v12

    .line 36
    const-string v14, "mobile"

    .line 37
    .line 38
    invoke-static {v12, v14}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 39
    .line 40
    .line 41
    move-result v12

    .line 42
    if-eqz v12, :cond_0

    .line 43
    .line 44
    const/4 v12, 0x7

    .line 45
    goto :goto_0

    .line 46
    :cond_0
    const/4 v12, 0x6

    .line 47
    :goto_0
    invoke-virtual {v0, v12}, Landroid/app/Activity;->setRequestedOrientation(I)V

    .line 48
    .line 49
    .line 50
    const v12, 0x7f0d0025

    .line 51
    .line 52
    .line 53
    invoke-virtual {v0, v12}, Lh/l;->setContentView(I)V

    .line 54
    .line 55
    .line 56
    const v12, 0x7f0a0159

    .line 57
    .line 58
    .line 59
    invoke-virtual {v0, v12}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 60
    .line 61
    .line 62
    move-result-object v12

    .line 63
    check-cast v12, Landroid/widget/TextView;

    .line 64
    .line 65
    const-string v14, "Versi\u00f3n 1.4.0"

    .line 66
    .line 67
    invoke-virtual {v12, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 68
    .line 69
    .line 70
    new-instance v12, LE1/i0;

    .line 71
    .line 72
    new-instance v14, LC1/a;

    .line 73
    .line 74
    invoke-direct {v14, v10}, LC1/a;-><init>(I)V

    .line 75
    .line 76
    .line 77
    new-instance v11, LE1/d0;

    .line 78
    .line 79
    invoke-direct {v11, v0, v9}, LE1/d0;-><init>(Lcom/djchany/iptv/ui/SettingsActivity;I)V

    .line 80
    .line 81
    .line 82
    const-string v9, "Cuenta"

    .line 83
    .line 84
    invoke-direct {v12, v9, v14, v11}, LE1/i0;-><init>(Ljava/lang/String;LY1/a;LY1/a;)V

    .line 85
    .line 86
    .line 87
    new-instance v9, LE1/i0;

    .line 88
    .line 89
    new-instance v11, LC1/a;

    .line 90
    .line 91
    invoke-direct {v11, v8}, LC1/a;-><init>(I)V

    .line 92
    .line 93
    .line 94
    new-instance v14, LE1/d0;

    .line 95
    .line 96
    invoke-direct {v14, v0, v15}, LE1/d0;-><init>(Lcom/djchany/iptv/ui/SettingsActivity;I)V

    .line 97
    .line 98
    .line 99
    const-string v10, "C\u00f3digo de activaci\u00f3n de este equipo"

    .line 100
    .line 101
    invoke-direct {v9, v10, v11, v14}, LE1/i0;-><init>(Ljava/lang/String;LY1/a;LY1/a;)V

    .line 102
    .line 103
    .line 104
    new-instance v10, LE1/i0;

    .line 105
    .line 106
    new-instance v11, LC1/a;

    .line 107
    .line 108
    invoke-direct {v11, v7}, LC1/a;-><init>(I)V

    .line 109
    .line 110
    .line 111
    new-instance v14, LE1/d0;

    .line 112
    .line 113
    invoke-direct {v14, v0, v8}, LE1/d0;-><init>(Lcom/djchany/iptv/ui/SettingsActivity;I)V

    .line 114
    .line 115
    .line 116
    const-string v8, "Tipo de equipo"

    .line 117
    .line 118
    invoke-direct {v10, v8, v11, v14}, LE1/i0;-><init>(Ljava/lang/String;LY1/a;LY1/a;)V

    .line 119
    .line 120
    .line 121
    new-instance v8, LE1/i0;

    .line 122
    .line 123
    new-instance v11, LC1/a;

    .line 124
    .line 125
    invoke-direct {v11, v6}, LC1/a;-><init>(I)V

    .line 126
    .line 127
    .line 128
    new-instance v14, LC1/a;

    .line 129
    .line 130
    invoke-direct {v14, v2}, LC1/a;-><init>(I)V

    .line 131
    .line 132
    .line 133
    const-string v2, "Video de inicio"

    .line 134
    .line 135
    invoke-direct {v8, v2, v11, v14}, LE1/i0;-><init>(Ljava/lang/String;LY1/a;LY1/a;)V

    .line 136
    .line 137
    .line 138
    new-instance v2, LE1/i0;

    .line 139
    .line 140
    new-instance v11, LC1/a;

    .line 141
    .line 142
    invoke-direct {v11, v1}, LC1/a;-><init>(I)V

    .line 143
    .line 144
    .line 145
    new-instance v14, LE1/d0;

    .line 146
    .line 147
    invoke-direct {v14, v0, v6}, LE1/d0;-><init>(Lcom/djchany/iptv/ui/SettingsActivity;I)V

    .line 148
    .line 149
    .line 150
    const-string v1, "Cambiar de lista / cuenta"

    .line 151
    .line 152
    invoke-direct {v2, v1, v11, v14}, LE1/i0;-><init>(Ljava/lang/String;LY1/a;LY1/a;)V

    .line 153
    .line 154
    .line 155
    new-instance v1, LE1/i0;

    .line 156
    .line 157
    new-instance v11, LC1/a;

    .line 158
    .line 159
    invoke-direct {v11, v15}, LC1/a;-><init>(I)V

    .line 160
    .line 161
    .line 162
    new-instance v14, LE1/d0;

    .line 163
    .line 164
    invoke-direct {v14, v0, v7}, LE1/d0;-><init>(Lcom/djchany/iptv/ui/SettingsActivity;I)V

    .line 165
    .line 166
    .line 167
    const-string v6, "Formato de TV en vivo"

    .line 168
    .line 169
    invoke-direct {v1, v6, v11, v14}, LE1/i0;-><init>(Ljava/lang/String;LY1/a;LY1/a;)V

    .line 170
    .line 171
    .line 172
    new-instance v6, LE1/i0;

    .line 173
    .line 174
    new-instance v11, LC1/a;

    .line 175
    .line 176
    invoke-direct {v11, v5}, LC1/a;-><init>(I)V

    .line 177
    .line 178
    .line 179
    new-instance v14, LE1/d0;

    .line 180
    .line 181
    invoke-direct {v14, v0, v5}, LE1/d0;-><init>(Lcom/djchany/iptv/ui/SettingsActivity;I)V

    .line 182
    .line 183
    .line 184
    const-string v5, "Buffer de reproducci\u00f3n"

    .line 185
    .line 186
    invoke-direct {v6, v5, v11, v14}, LE1/i0;-><init>(Ljava/lang/String;LY1/a;LY1/a;)V

    .line 187
    .line 188
    .line 189
    new-instance v5, LE1/i0;

    .line 190
    .line 191
    new-instance v11, LC1/a;

    .line 192
    .line 193
    invoke-direct {v11, v4}, LC1/a;-><init>(I)V

    .line 194
    .line 195
    .line 196
    new-instance v14, LC1/a;

    .line 197
    .line 198
    const/16 v7, 0x10

    .line 199
    .line 200
    invoke-direct {v14, v7}, LC1/a;-><init>(I)V

    .line 201
    .line 202
    .line 203
    const-string v7, "Reproducir el siguiente episodio autom\u00e1ticamente"

    .line 204
    .line 205
    invoke-direct {v5, v7, v11, v14}, LE1/i0;-><init>(Ljava/lang/String;LY1/a;LY1/a;)V

    .line 206
    .line 207
    .line 208
    new-instance v7, LE1/i0;

    .line 209
    .line 210
    new-instance v11, LC1/a;

    .line 211
    .line 212
    const/16 v14, 0x11

    .line 213
    .line 214
    invoke-direct {v11, v14}, LC1/a;-><init>(I)V

    .line 215
    .line 216
    .line 217
    new-instance v14, LE1/d0;

    .line 218
    .line 219
    invoke-direct {v14, v0, v4}, LE1/d0;-><init>(Lcom/djchany/iptv/ui/SettingsActivity;I)V

    .line 220
    .line 221
    .line 222
    const-string v15, "User-Agent"

    .line 223
    .line 224
    invoke-direct {v7, v15, v11, v14}, LE1/i0;-><init>(Ljava/lang/String;LY1/a;LY1/a;)V

    .line 225
    .line 226
    .line 227
    new-instance v11, LE1/i0;

    .line 228
    .line 229
    new-instance v14, LC1/a;

    .line 230
    .line 231
    const/16 v15, 0x12

    .line 232
    .line 233
    invoke-direct {v14, v15}, LC1/a;-><init>(I)V

    .line 234
    .line 235
    .line 236
    new-instance v15, LE1/d0;

    .line 237
    .line 238
    invoke-direct {v15, v0, v13}, LE1/d0;-><init>(Lcom/djchany/iptv/ui/SettingsActivity;I)V

    .line 239
    .line 240
    .line 241
    const-string v13, "Control parental (ocultar contenido adulto)"

    .line 242
    .line 243
    invoke-direct {v11, v13, v14, v15}, LE1/i0;-><init>(Ljava/lang/String;LY1/a;LY1/a;)V

    .line 244
    .line 245
    .line 246
    new-instance v13, LE1/i0;

    .line 247
    .line 248
    new-instance v14, LC1/a;

    .line 249
    .line 250
    invoke-direct {v14, v3}, LC1/a;-><init>(I)V

    .line 251
    .line 252
    .line 253
    new-instance v15, LE1/d0;

    .line 254
    .line 255
    const/4 v4, 0x2

    .line 256
    invoke-direct {v15, v0, v4}, LE1/d0;-><init>(Lcom/djchany/iptv/ui/SettingsActivity;I)V

    .line 257
    .line 258
    .line 259
    const-string v4, "Cambiar PIN"

    .line 260
    .line 261
    invoke-direct {v13, v4, v14, v15}, LE1/i0;-><init>(Ljava/lang/String;LY1/a;LY1/a;)V

    .line 262
    .line 263
    .line 264
    new-instance v4, LE1/i0;

    .line 265
    .line 266
    new-instance v14, LC1/a;

    .line 267
    .line 268
    const/4 v15, 0x4

    .line 269
    invoke-direct {v14, v15}, LC1/a;-><init>(I)V

    .line 270
    .line 271
    .line 272
    new-instance v15, LE1/d0;

    .line 273
    .line 274
    invoke-direct {v15, v0, v3}, LE1/d0;-><init>(Lcom/djchany/iptv/ui/SettingsActivity;I)V

    .line 275
    .line 276
    .line 277
    const-string v3, "Actualizar canales y cat\u00e1logo"

    .line 278
    .line 279
    invoke-direct {v4, v3, v14, v15}, LE1/i0;-><init>(Ljava/lang/String;LY1/a;LY1/a;)V

    .line 280
    .line 281
    .line 282
    new-instance v3, LE1/i0;

    .line 283
    .line 284
    new-instance v14, LC1/a;

    .line 285
    .line 286
    const/4 v15, 0x5

    .line 287
    invoke-direct {v14, v15}, LC1/a;-><init>(I)V

    .line 288
    .line 289
    .line 290
    new-instance v15, LE1/d0;

    .line 291
    .line 292
    move-object/from16 v16, v4

    .line 293
    .line 294
    const/4 v4, 0x4

    .line 295
    invoke-direct {v15, v0, v4}, LE1/d0;-><init>(Lcom/djchany/iptv/ui/SettingsActivity;I)V

    .line 296
    .line 297
    .line 298
    const-string v4, "Borrar historial \"Seguir viendo\""

    .line 299
    .line 300
    invoke-direct {v3, v4, v14, v15}, LE1/i0;-><init>(Ljava/lang/String;LY1/a;LY1/a;)V

    .line 301
    .line 302
    .line 303
    new-instance v4, LE1/i0;

    .line 304
    .line 305
    new-instance v14, LC1/a;

    .line 306
    .line 307
    const/4 v15, 0x6

    .line 308
    invoke-direct {v14, v15}, LC1/a;-><init>(I)V

    .line 309
    .line 310
    .line 311
    new-instance v15, LE1/d0;

    .line 312
    .line 313
    move-object/from16 v17, v3

    .line 314
    .line 315
    const/4 v3, 0x5

    .line 316
    invoke-direct {v15, v0, v3}, LE1/d0;-><init>(Lcom/djchany/iptv/ui/SettingsActivity;I)V

    .line 317
    .line 318
    .line 319
    const-string v3, "Buscar actualizaciones"

    .line 320
    .line 321
    invoke-direct {v4, v3, v14, v15}, LE1/i0;-><init>(Ljava/lang/String;LY1/a;LY1/a;)V

    .line 322
    .line 323
    .line 324
    new-instance v3, LE1/i0;

    .line 325
    .line 326
    new-instance v14, LC1/a;

    .line 327
    .line 328
    const/4 v15, 0x4

    .line 329
    invoke-direct {v14, v15}, LC1/a;-><init>(I)V

    .line 330
    .line 331
    .line 332
    new-instance v15, LE1/d0;

    .line 333
    .line 334
    move-object/from16 v18, v4

    .line 335
    .line 336
    const/4 v4, 0x6

    .line 337
    invoke-direct {v15, v0, v4}, LE1/d0;-><init>(Lcom/djchany/iptv/ui/SettingsActivity;I)V

    .line 338
    .line 339
    .line 340
    const-string v4, "Cerrar sesi\u00f3n"

    .line 341
    .line 342
    invoke-direct {v3, v4, v14, v15}, LE1/i0;-><init>(Ljava/lang/String;LY1/a;LY1/a;)V

    .line 343
    .line 344
    .line 345
    const/16 v4, 0xf

    .line 346
    .line 347
    new-array v4, v4, [LE1/i0;

    .line 348
    .line 349
    const/4 v14, 0x0

    .line 350
    aput-object v12, v4, v14

    .line 351
    .line 352
    const/4 v12, 0x1

    .line 353
    aput-object v9, v4, v12

    .line 354
    .line 355
    const/4 v9, 0x2

    .line 356
    aput-object v10, v4, v9

    .line 357
    .line 358
    const/4 v9, 0x3

    .line 359
    aput-object v8, v4, v9

    .line 360
    .line 361
    const/4 v8, 0x4

    .line 362
    aput-object v2, v4, v8

    .line 363
    .line 364
    const/4 v2, 0x5

    .line 365
    aput-object v1, v4, v2

    .line 366
    .line 367
    const/4 v1, 0x6

    .line 368
    aput-object v6, v4, v1

    .line 369
    .line 370
    const/4 v1, 0x7

    .line 371
    aput-object v5, v4, v1

    .line 372
    .line 373
    const/16 v1, 0x8

    .line 374
    .line 375
    aput-object v7, v4, v1

    .line 376
    .line 377
    const/16 v1, 0x9

    .line 378
    .line 379
    aput-object v11, v4, v1

    .line 380
    .line 381
    const/16 v1, 0xa

    .line 382
    .line 383
    aput-object v13, v4, v1

    .line 384
    .line 385
    const/16 v1, 0xb

    .line 386
    .line 387
    aput-object v16, v4, v1

    .line 388
    .line 389
    const/16 v1, 0xc

    .line 390
    .line 391
    aput-object v17, v4, v1

    .line 392
    .line 393
    const/16 v1, 0xd

    .line 394
    .line 395
    aput-object v18, v4, v1

    .line 396
    .line 397
    const/16 v1, 0xe

    .line 398
    .line 399
    aput-object v3, v4, v1

    .line 400
    .line 401
    invoke-static {v4}, LN1/j;->s0([Ljava/lang/Object;)Ljava/util/List;

    .line 402
    .line 403
    .line 404
    move-result-object v1

    .line 405
    new-instance v2, LE1/n0;

    .line 406
    .line 407
    new-instance v3, LE1/p;

    .line 408
    .line 409
    const/4 v4, 0x5

    .line 410
    invoke-direct {v3, v4}, LE1/p;-><init>(I)V

    .line 411
    .line 412
    .line 413
    const/high16 v4, 0x3f800000    # 1.0f

    .line 414
    .line 415
    const v5, 0x7f0d003e

    .line 416
    .line 417
    .line 418
    invoke-direct {v2, v5, v4, v3}, LE1/n0;-><init>(IFLY1/q;)V

    .line 419
    .line 420
    .line 421
    iput-object v2, v0, Lcom/djchany/iptv/ui/SettingsActivity;->E:LE1/n0;

    .line 422
    .line 423
    new-instance v3, LE1/e0;

    .line 424
    .line 425
    const/4 v4, 0x0

    .line 426
    invoke-direct {v3, v4}, LE1/e0;-><init>(I)V

    .line 427
    .line 428
    .line 429
    iput-object v3, v2, LE1/n0;->f:LY1/p;

    .line 430
    .line 431
    invoke-virtual {v2, v1}, LE1/n0;->f(Ljava/util/List;)V

    .line 432
    .line 433
    .line 434
    const v1, 0x7f0a00ee

    .line 435
    .line 436
    .line 437
    invoke-virtual {v0, v1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 438
    .line 439
    .line 440
    move-result-object v1

    .line 441
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView;

    .line 442
    .line 443
    new-instance v2, Landroidx/recyclerview/widget/LinearLayoutManager;

    .line 444
    .line 445
    const/4 v3, 0x1

    .line 446
    invoke-direct {v2, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(I)V

    .line 447
    .line 448
    .line 449
    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Lh1/F;)V

    .line 450
    .line 451
    .line 452
    iget-object v2, v0, Lcom/djchany/iptv/ui/SettingsActivity;->E:LE1/n0;

    .line 453
    .line 454
    if-eqz v2, :cond_1

    .line 455
    .line 456
    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Lh1/y;)V

    .line 457
    .line 458
    .line 459
    const/4 v2, 0x0

    .line 460
    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Lh1/C;)V

    .line 461
    .line 462
    .line 463
    const/4 v2, 0x0

    .line 464
    invoke-static {v1, v2}, Landroid/support/v4/media/session/b;->t(Landroidx/recyclerview/widget/RecyclerView;I)V

    .line 465
    .line 466
    .line 467
    return-void

    .line 468
    :cond_1
    const/4 v2, 0x0

    .line 469
    const-string v1, "adapter"

    .line 470
    .line 471
    invoke-static {v1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 472
    .line 473
    .line 474
    throw v2

    .line 475
    :cond_2
    move-object v2, v11

    .line 476
    const-string v1, "sp"

    .line 477
    .line 478
    invoke-static {v1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 479
    .line 480
    .line 481
    throw v2
.end method

.method public final onResume()V
    .locals 0

    .line 1
    invoke-super {p0}, Lh/l;->onResume()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lcom/djchany/iptv/ui/SettingsActivity;->q()V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method public final p(Ljava/lang/String;Ljava/lang/String;ILY1/l;)V
    .locals 3

    .line 1
    new-instance v0, Landroid/widget/EditText;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setInputType(I)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {v0}, Landroid/widget/TextView;->setSingleLine()V

    .line 13
    .line 14
    .line 15
    const p2, 0x7f060068

    .line 16
    .line 17
    .line 18
    invoke-static {p0, p2}, Lj/e;->j(Landroid/content/Context;I)I

    .line 19
    .line 20
    .line 21
    move-result p2

    .line 22
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 23
    .line 24
    .line 25
    new-instance p2, Landroid/widget/FrameLayout;

    .line 26
    .line 27
    invoke-direct {p2, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 28
    .line 29
    .line 30
    const/4 p3, 0x0

    .line 31
    const/16 v1, 0x30

    .line 32
    .line 33
    const/16 v2, 0x10

    .line 34
    .line 35
    invoke-virtual {p2, v1, v2, v1, p3}, Landroid/view/View;->setPadding(IIII)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 39
    .line 40
    .line 41
    new-instance p3, Lh/h;

    .line 42
    .line 43
    invoke-direct {p3, p0}, Lh/h;-><init>(Landroid/content/Context;)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {p3, p1}, Lh/h;->setTitle(Ljava/lang/CharSequence;)Lh/h;

    .line 47
    .line 48
    .line 49
    move-result-object p1

    .line 50
    invoke-virtual {p1, p2}, Lh/h;->setView(Landroid/view/View;)Lh/h;

    .line 51
    .line 52
    .line 53
    move-result-object p1

    .line 54
    new-instance p2, LE1/g0;

    .line 55
    .line 56
    invoke-direct {p2, p4, v0, p0}, LE1/g0;-><init>(LY1/l;Landroid/widget/EditText;Lcom/djchany/iptv/ui/SettingsActivity;)V

    .line 57
    .line 58
    .line 59
    iget-object p3, p1, Lh/h;->a:Lh/d;

    .line 60
    .line 61
    const-string p4, "Aceptar"

    .line 62
    .line 63
    iput-object p4, p3, Lh/d;->g:Ljava/lang/CharSequence;

    .line 64
    .line 65
    iput-object p2, p3, Lh/d;->h:Landroid/content/DialogInterface$OnClickListener;

    .line 66
    .line 67
    const-string p2, "Cancelar"

    .line 68
    .line 69
    iput-object p2, p3, Lh/d;->i:Ljava/lang/CharSequence;

    .line 70
    .line 71
    const/4 p2, 0x0

    .line 72
    iput-object p2, p3, Lh/d;->j:Landroid/content/DialogInterface$OnClickListener;

    .line 73
    .line 74
    invoke-virtual {p1}, Lh/h;->a()Lh/i;

    .line 75
    .line 76
    .line 77
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    .line 78
    .line 79
    .line 80
    return-void
.end method

.method public final q()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/djchany/iptv/ui/SettingsActivity;->E:LE1/n0;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object v1, v0, LE1/n0;->i:Ljava/util/List;

    .line 6
    .line 7
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    const/4 v2, 0x0

    .line 12
    iget-object v0, v0, Lh1/y;->a:Lh1/z;

    .line 13
    .line 14
    invoke-virtual {v0, v2, v1}, Lh1/z;->b(II)V

    .line 15
    .line 16
    .line 17
    return-void

    .line 18
    :cond_0
    const-string v0, "adapter"

    .line 19
    .line 20
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    const/4 v0, 0x0

    .line 24
    throw v0
.end method
