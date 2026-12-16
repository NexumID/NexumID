.class public final Lcom/djchany/iptv/ui/ModeActivity;
.super Lh/l;
.source "SourceFile"


# static fields
.field public static final synthetic F:I


# instance fields
.field public final E:Ljava/util/List;


# direct methods
.method public constructor <init>()V
    .locals 6

    .line 1
    invoke-direct {p0}, Lh/l;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, LE1/M;

    .line 5
    .line 6
    const v1, 0x7f0a00c8

    .line 7
    .line 8
    .line 9
    const v2, 0x7f0a014c

    .line 10
    .line 11
    .line 12
    const-string v3, "mobile"

    .line 13
    .line 14
    invoke-direct {v0, v1, v2, v3}, LE1/M;-><init>(IILjava/lang/String;)V

    .line 15
    .line 16
    .line 17
    new-instance v1, LE1/M;

    .line 18
    .line 19
    const v2, 0x7f0a00ca

    .line 20
    .line 21
    .line 22
    const v3, 0x7f0a014d

    .line 23
    .line 24
    .line 25
    const-string v4, "tablet"

    .line 26
    .line 27
    invoke-direct {v1, v2, v3, v4}, LE1/M;-><init>(IILjava/lang/String;)V

    .line 28
    .line 29
    .line 30
    new-instance v2, LE1/M;

    .line 31
    .line 32
    const v3, 0x7f0a00cc

    .line 33
    .line 34
    .line 35
    const v4, 0x7f0a014e

    .line 36
    .line 37
    .line 38
    const-string v5, "tv"

    .line 39
    .line 40
    invoke-direct {v2, v3, v4, v5}, LE1/M;-><init>(IILjava/lang/String;)V

    .line 41
    .line 42
    .line 43
    const/4 v3, 0x3

    .line 44
    new-array v3, v3, [LE1/M;

    .line 45
    .line 46
    const/4 v4, 0x0

    .line 47
    aput-object v0, v3, v4

    .line 48
    .line 49
    const/4 v0, 0x1

    .line 50
    aput-object v1, v3, v0

    .line 51
    .line 52
    const/4 v0, 0x2

    .line 53
    aput-object v2, v3, v0

    .line 54
    .line 55
    invoke-static {v3}, LN1/j;->s0([Ljava/lang/Object;)Ljava/util/List;

    .line 56
    .line 57
    .line 58
    move-result-object v0

    .line 59
    iput-object v0, p0, Lcom/djchany/iptv/ui/ModeActivity;->E:Ljava/util/List;

    .line 60
    .line 61
    return-void
.end method


# virtual methods
.method public final onCreate(Landroid/os/Bundle;)V
    .locals 9

    .line 1
    invoke-super {p0, p1}, Lh/l;->onCreate(Landroid/os/Bundle;)V

    .line 2
    .line 3
    .line 4
    const p1, 0x7f0d0021

    .line 5
    .line 6
    .line 7
    invoke-virtual {p0, p1}, Lh/l;->setContentView(I)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0}, Lh/l;->getResources()Landroid/content/res/Resources;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    const-string v0, "getConfiguration(...)"

    .line 19
    .line 20
    invoke-static {p1, v0}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    iget v0, p1, Landroid/content/res/Configuration;->orientation:I

    .line 24
    .line 25
    const/4 v1, 0x1

    .line 26
    iget-object v2, p0, Lcom/djchany/iptv/ui/ModeActivity;->E:Ljava/util/List;

    .line 27
    .line 28
    if-ne v0, v1, :cond_0

    .line 29
    .line 30
    goto :goto_1

    .line 31
    :cond_0
    invoke-virtual {p0}, Lh/l;->getResources()Landroid/content/res/Resources;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 40
    .line 41
    iget p1, p1, Landroid/content/res/Configuration;->screenWidthDp:I

    .line 42
    .line 43
    add-int/lit8 p1, p1, -0x28

    .line 44
    .line 45
    div-int/lit8 p1, p1, 0x3

    .line 46
    .line 47
    add-int/lit8 p1, p1, -0x10

    .line 48
    .line 49
    const/16 v3, 0xd2

    .line 50
    .line 51
    invoke-static {v3, p1}, Ljava/lang/Math;->min(II)I

    .line 52
    .line 53
    .line 54
    move-result p1

    .line 55
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 56
    .line 57
    .line 58
    move-result-object v3

    .line 59
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 60
    .line 61
    .line 62
    move-result v4

    .line 63
    if-eqz v4, :cond_1

    .line 64
    .line 65
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v4

    .line 69
    check-cast v4, LE1/M;

    .line 70
    .line 71
    iget v4, v4, LE1/M;->b:I

    .line 72
    .line 73
    invoke-virtual {p0, v4}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 74
    .line 75
    .line 76
    move-result-object v4

    .line 77
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 78
    .line 79
    .line 80
    move-result-object v5

    .line 81
    int-to-float v6, p1

    .line 82
    mul-float v6, v6, v0

    .line 83
    .line 84
    float-to-int v6, v6

    .line 85
    iput v6, v5, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 86
    .line 87
    invoke-virtual {v4, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 88
    .line 89
    .line 90
    goto :goto_0

    .line 91
    :cond_1
    :goto_1
    const-string p1, "uimode"

    .line 92
    .line 93
    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 94
    .line 95
    .line 96
    move-result-object p1

    .line 97
    instance-of v0, p1, Landroid/app/UiModeManager;

    .line 98
    .line 99
    const/4 v3, 0x0

    .line 100
    if-eqz v0, :cond_2

    .line 101
    .line 102
    check-cast p1, Landroid/app/UiModeManager;

    .line 103
    .line 104
    goto :goto_2

    .line 105
    :cond_2
    move-object p1, v3

    .line 106
    :goto_2
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 107
    .line 108
    .line 109
    move-result-object v0

    .line 110
    const/4 v4, 0x0

    .line 111
    const-string v5, "tv"

    .line 112
    .line 113
    if-eqz p1, :cond_3

    .line 114
    .line 115
    invoke-virtual {p1}, Landroid/app/UiModeManager;->getCurrentModeType()I

    .line 116
    .line 117
    .line 118
    move-result p1

    .line 119
    const/4 v6, 0x4

    .line 120
    if-ne p1, v6, :cond_3

    .line 121
    .line 122
    goto :goto_6

    .line 123
    :cond_3
    const-string p1, "android.software.leanback"

    .line 124
    .line 125
    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    .line 126
    .line 127
    .line 128
    move-result p1

    .line 129
    if-nez p1, :cond_a

    .line 130
    .line 131
    const-string p1, "android.software.leanback_only"

    .line 132
    .line 133
    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    .line 134
    .line 135
    .line 136
    move-result p1

    .line 137
    if-nez p1, :cond_a

    .line 138
    .line 139
    const-string p1, "amazon.hardware.fire_tv"

    .line 140
    .line 141
    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    .line 142
    .line 143
    .line 144
    move-result p1

    .line 145
    if-nez p1, :cond_a

    .line 146
    .line 147
    const-string p1, "android.hardware.touchscreen"

    .line 148
    .line 149
    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    .line 150
    .line 151
    .line 152
    move-result p1

    .line 153
    if-nez p1, :cond_4

    .line 154
    .line 155
    goto :goto_6

    .line 156
    :cond_4
    invoke-virtual {p0}, Lh/l;->getResources()Landroid/content/res/Resources;

    .line 157
    .line 158
    .line 159
    move-result-object p1

    .line 160
    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 161
    .line 162
    .line 163
    move-result-object p1

    .line 164
    iget p1, p1, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    .line 165
    .line 166
    const/16 v0, 0x258

    .line 167
    .line 168
    if-lt p1, v0, :cond_9

    .line 169
    .line 170
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 171
    .line 172
    .line 173
    move-result-object p1

    .line 174
    new-instance v0, Landroid/content/IntentFilter;

    .line 175
    .line 176
    const-string v6, "android.intent.action.BATTERY_CHANGED"

    .line 177
    .line 178
    invoke-direct {v0, v6}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 179
    .line 180
    .line 181
    invoke-virtual {p0, v3, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 182
    .line 183
    .line 184
    move-result-object v0

    .line 185
    if-eqz v0, :cond_5

    .line 186
    .line 187
    const-string v6, "present"

    .line 188
    .line 189
    invoke-virtual {v0, v6, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    .line 190
    .line 191
    .line 192
    move-result v0

    .line 193
    goto :goto_3

    .line 194
    :catch_0
    nop

    .line 195
    goto :goto_4

    .line 196
    :cond_5
    const/4 v0, 0x1

    .line 197
    :goto_3
    if-eqz v0, :cond_6

    .line 198
    .line 199
    const-string v0, "android.hardware.sensor.accelerometer"

    .line 200
    .line 201
    invoke-virtual {p1, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    .line 202
    .line 203
    .line 204
    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 205
    if-nez p1, :cond_7

    .line 206
    .line 207
    :cond_6
    const/4 p1, 0x1

    .line 208
    goto :goto_5

    .line 209
    :cond_7
    :goto_4
    const/4 p1, 0x0

    .line 210
    :goto_5
    if-eqz p1, :cond_8

    .line 211
    .line 212
    goto :goto_6

    .line 213
    :cond_8
    const-string v5, "tablet"

    .line 214
    .line 215
    goto :goto_6

    .line 216
    :cond_9
    const-string v5, "mobile"

    .line 217
    .line 218
    :cond_a
    :goto_6
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 219
    .line 220
    .line 221
    move-result-object p1

    .line 222
    :goto_7
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 223
    .line 224
    .line 225
    move-result v0

    .line 226
    if-eqz v0, :cond_c

    .line 227
    .line 228
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 229
    .line 230
    .line 231
    move-result-object v0

    .line 232
    check-cast v0, LE1/M;

    .line 233
    .line 234
    iget v6, v0, LE1/M;->b:I

    .line 235
    .line 236
    invoke-virtual {p0, v6}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 237
    .line 238
    .line 239
    move-result-object v6

    .line 240
    iget v7, v0, LE1/M;->c:I

    .line 241
    .line 242
    invoke-virtual {p0, v7}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 243
    .line 244
    .line 245
    move-result-object v7

    .line 246
    iget-object v8, v0, LE1/M;->a:Ljava/lang/String;

    .line 247
    .line 248
    invoke-virtual {v8, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 249
    .line 250
    .line 251
    move-result v8

    .line 252
    if-eqz v8, :cond_b

    .line 253
    .line 254
    const/4 v8, 0x0

    .line 255
    goto :goto_8

    .line 256
    :cond_b
    const/16 v8, 0x8

    .line 257
    .line 258
    :goto_8
    invoke-virtual {v7, v8}, Landroid/view/View;->setVisibility(I)V

    .line 259
    .line 260
    .line 261
    invoke-static {v6}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 262
    .line 263
    .line 264
    const v7, 0x3f87ae14    # 1.06f

    .line 265
    .line 266
    .line 267
    invoke-static {v6, v7}, LE1/r0;->c(Landroid/view/View;F)V

    .line 268
    .line 269
    .line 270
    new-instance v7, LE1/a;

    .line 271
    .line 272
    const/4 v8, 0x1

    .line 273
    invoke-direct {v7, p0, v8, v0}, LE1/a;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 274
    .line 275
    .line 276
    invoke-virtual {v6, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 277
    .line 278
    .line 279
    goto :goto_7

    .line 280
    :cond_c
    sget-object p1, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 281
    .line 282
    if-eqz p1, :cond_15

    .line 283
    .line 284
    const-string v0, "device_mode"

    .line 285
    .line 286
    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 287
    .line 288
    .line 289
    move-result-object p1

    .line 290
    if-eqz p1, :cond_12

    .line 291
    .line 292
    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    .line 293
    .line 294
    .line 295
    move-result v0

    .line 296
    if-eqz v0, :cond_e

    .line 297
    .line 298
    :cond_d
    const/4 v1, 0x0

    .line 299
    goto :goto_9

    .line 300
    :cond_e
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 301
    .line 302
    .line 303
    move-result-object v0

    .line 304
    :cond_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 305
    .line 306
    .line 307
    move-result v6

    .line 308
    if-eqz v6, :cond_d

    .line 309
    .line 310
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 311
    .line 312
    .line 313
    move-result-object v6

    .line 314
    check-cast v6, LE1/M;

    .line 315
    .line 316
    iget-object v6, v6, LE1/M;->a:Ljava/lang/String;

    .line 317
    .line 318
    invoke-virtual {v6, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 319
    .line 320
    .line 321
    move-result v6

    .line 322
    if-eqz v6, :cond_f

    .line 323
    .line 324
    :goto_9
    if-eqz v1, :cond_10

    .line 325
    .line 326
    move-object v3, p1

    .line 327
    :cond_10
    if-nez v3, :cond_11

    .line 328
    .line 329
    goto :goto_a

    .line 330
    :cond_11
    move-object v5, v3

    .line 331
    :cond_12
    :goto_a
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 332
    .line 333
    .line 334
    move-result-object p1

    .line 335
    :cond_13
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 336
    .line 337
    .line 338
    move-result v0

    .line 339
    if-eqz v0, :cond_14

    .line 340
    .line 341
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 342
    .line 343
    .line 344
    move-result-object v0

    .line 345
    check-cast v0, LE1/M;

    .line 346
    .line 347
    iget-object v1, v0, LE1/M;->a:Ljava/lang/String;

    .line 348
    .line 349
    invoke-virtual {v1, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 350
    .line 351
    .line 352
    move-result v1

    .line 353
    if-eqz v1, :cond_13

    .line 354
    .line 355
    iget p1, v0, LE1/M;->b:I

    .line 356
    .line 357
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 358
    .line 359
    .line 360
    move-result-object p1

    .line 361
    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    .line 362
    .line 363
    .line 364
    return-void

    .line 365
    :cond_14
    new-instance p1, Ljava/util/NoSuchElementException;

    .line 366
    .line 367
    const-string v0, "Collection contains no element matching the predicate."

    .line 368
    .line 369
    invoke-direct {p1, v0}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    .line 370
    .line 371
    .line 372
    throw p1

    .line 373
    :cond_15
    const-string p1, "sp"

    .line 374
    .line 375
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 376
    .line 377
    .line 378
    throw v3
.end method
