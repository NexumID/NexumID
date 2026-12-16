.class public final synthetic LY/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p2, p0, LY/m;->g:I

    iput-object p1, p0, LY/m;->h:Ljava/lang/Object;

    iput-object p3, p0, LY/m;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final a()V
    .locals 4

    .line 1
    iget-object v0, p0, LY/m;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lf0/i;

    .line 4
    .line 5
    iget-object v1, p0, LY/m;->i:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Ld0/g;

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    monitor-enter v1

    .line 13
    monitor-exit v1

    .line 14
    iget-object v0, v0, Lf0/i;->c:Ld0/A;

    .line 15
    .line 16
    sget v1, LY/x;->a:I

    .line 17
    .line 18
    iget-object v0, v0, Ld0/A;->g:Ld0/D;

    .line 19
    .line 20
    iget-object v0, v0, Ld0/D;->r:Le0/e;

    .line 21
    .line 22
    iget-object v1, v0, Le0/e;->j:Le0/d;

    .line 23
    .line 24
    iget-object v1, v1, Le0/d;->f:Ljava/lang/Object;

    .line 25
    .line 26
    check-cast v1, Ln0/A;

    .line 27
    .line 28
    invoke-virtual {v0, v1}, Le0/e;->I(Ln0/A;)Le0/a;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    new-instance v2, Le0/c;

    .line 33
    .line 34
    const/4 v3, 0x0

    .line 35
    invoke-direct {v2, v3}, Le0/c;-><init>(I)V

    .line 36
    .line 37
    .line 38
    const/16 v3, 0x3f5

    .line 39
    .line 40
    invoke-virtual {v0, v1, v3, v2}, Le0/e;->L(Le0/a;ILY/h;)V

    .line 41
    .line 42
    .line 43
    return-void
.end method

.method private final b()V
    .locals 5

    .line 1
    iget-object v0, p0, LY/m;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lf0/i;

    .line 4
    .line 5
    iget-object v1, p0, LY/m;->i:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Ld0/g;

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    monitor-enter v1

    .line 13
    monitor-exit v1

    .line 14
    iget-object v0, v0, Lf0/i;->c:Ld0/A;

    .line 15
    .line 16
    sget v2, LY/x;->a:I

    .line 17
    .line 18
    iget-object v0, v0, Ld0/A;->g:Ld0/D;

    .line 19
    .line 20
    iget-object v0, v0, Ld0/D;->r:Le0/e;

    .line 21
    .line 22
    iget-object v2, v0, Le0/e;->j:Le0/d;

    .line 23
    .line 24
    iget-object v2, v2, Le0/d;->f:Ljava/lang/Object;

    .line 25
    .line 26
    check-cast v2, Ln0/A;

    .line 27
    .line 28
    invoke-virtual {v0, v2}, Le0/e;->I(Ln0/A;)Le0/a;

    .line 29
    .line 30
    .line 31
    move-result-object v2

    .line 32
    new-instance v3, LA0/a;

    .line 33
    .line 34
    const/16 v4, 0xe

    .line 35
    .line 36
    invoke-direct {v3, v2, v1, v4}, LA0/a;-><init>(Le0/a;Ljava/lang/Object;I)V

    .line 37
    .line 38
    .line 39
    const/16 v1, 0x3fc

    .line 40
    .line 41
    invoke-virtual {v0, v2, v1, v3}, Le0/e;->L(Le0/a;ILY/h;)V

    .line 42
    .line 43
    .line 44
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 12

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x1

    .line 3
    iget v2, p0, LY/m;->g:I

    .line 4
    .line 5
    packed-switch v2, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, LY/m;->h:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast v0, LP0/e;

    .line 11
    .line 12
    iget-object v1, p0, LY/m;->i:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast v1, Landroid/graphics/Typeface;

    .line 15
    .line 16
    invoke-virtual {v0, v1}, LP0/e;->e(Landroid/graphics/Typeface;)V

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    :pswitch_0
    iget-object v0, p0, LY/m;->h:Ljava/lang/Object;

    .line 21
    .line 22
    check-cast v0, Lu0/k;

    .line 23
    .line 24
    iget-object v1, v0, Lu0/k;->m:Landroid/graphics/SurfaceTexture;

    .line 25
    .line 26
    iget-object v2, v0, Lu0/k;->n:Landroid/view/Surface;

    .line 27
    .line 28
    new-instance v3, Landroid/view/Surface;

    .line 29
    .line 30
    iget-object v4, p0, LY/m;->i:Ljava/lang/Object;

    .line 31
    .line 32
    check-cast v4, Landroid/graphics/SurfaceTexture;

    .line 33
    .line 34
    invoke-direct {v3, v4}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    .line 35
    .line 36
    .line 37
    iput-object v4, v0, Lu0/k;->m:Landroid/graphics/SurfaceTexture;

    .line 38
    .line 39
    iput-object v3, v0, Lu0/k;->n:Landroid/view/Surface;

    .line 40
    .line 41
    iget-object v0, v0, Lu0/k;->g:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 42
    .line 43
    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 48
    .line 49
    .line 50
    move-result v4

    .line 51
    if-eqz v4, :cond_0

    .line 52
    .line 53
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    move-result-object v4

    .line 57
    check-cast v4, Ld0/A;

    .line 58
    .line 59
    iget-object v4, v4, Ld0/A;->g:Ld0/D;

    .line 60
    .line 61
    invoke-virtual {v4, v3}, Ld0/D;->X(Ljava/lang/Object;)V

    .line 62
    .line 63
    .line 64
    goto :goto_0

    .line 65
    :cond_0
    if-eqz v1, :cond_1

    .line 66
    .line 67
    invoke-virtual {v1}, Landroid/graphics/SurfaceTexture;->release()V

    .line 68
    .line 69
    .line 70
    :cond_1
    if-eqz v2, :cond_2

    .line 71
    .line 72
    invoke-virtual {v2}, Landroid/view/Surface;->release()V

    .line 73
    .line 74
    .line 75
    :cond_2
    return-void

    .line 76
    :pswitch_1
    invoke-direct {p0}, LY/m;->b()V

    .line 77
    .line 78
    .line 79
    return-void

    .line 80
    :pswitch_2
    iget-object v0, p0, LY/m;->h:Ljava/lang/Object;

    .line 81
    .line 82
    check-cast v0, Lf0/i;

    .line 83
    .line 84
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 85
    .line 86
    .line 87
    sget v1, LY/x;->a:I

    .line 88
    .line 89
    iget-object v0, v0, Lf0/i;->c:Ld0/A;

    .line 90
    .line 91
    iget-object v0, v0, Ld0/A;->g:Ld0/D;

    .line 92
    .line 93
    iget-object v1, p0, LY/m;->i:Ljava/lang/Object;

    .line 94
    .line 95
    check-cast v1, LV/d0;

    .line 96
    .line 97
    iput-object v1, v0, Ld0/D;->e0:LV/d0;

    .line 98
    .line 99
    new-instance v2, Ld0/z;

    .line 100
    .line 101
    invoke-direct {v2, v1}, Ld0/z;-><init>(LV/d0;)V

    .line 102
    .line 103
    .line 104
    const/16 v1, 0x19

    .line 105
    .line 106
    iget-object v0, v0, Ld0/D;->l:LY/k;

    .line 107
    .line 108
    invoke-virtual {v0, v1, v2}, LY/k;->e(ILY/h;)V

    .line 109
    .line 110
    .line 111
    return-void

    .line 112
    :pswitch_3
    iget-object v0, p0, LY/m;->h:Ljava/lang/Object;

    .line 113
    .line 114
    check-cast v0, Ln0/P;

    .line 115
    .line 116
    iget-object v1, p0, LY/m;->i:Ljava/lang/Object;

    .line 117
    .line 118
    check-cast v1, Lv0/z;

    .line 119
    .line 120
    invoke-virtual {v0, v1}, Ln0/P;->D(Lv0/z;)V

    .line 121
    .line 122
    .line 123
    return-void

    .line 124
    :pswitch_4
    iget-object v0, p0, LY/m;->h:Ljava/lang/Object;

    .line 125
    .line 126
    check-cast v0, LY/c;

    .line 127
    .line 128
    iget-object v1, p0, LY/m;->i:Ljava/lang/Object;

    .line 129
    .line 130
    invoke-interface {v0, v1}, LY/c;->a(Ljava/lang/Object;)V

    .line 131
    .line 132
    .line 133
    return-void

    .line 134
    :pswitch_5
    iget-object v1, p0, LY/m;->h:Ljava/lang/Object;

    .line 135
    .line 136
    check-cast v1, Li0/c;

    .line 137
    .line 138
    iput-boolean v0, v1, Li0/c;->o:Z

    .line 139
    .line 140
    iget-object v0, p0, LY/m;->i:Ljava/lang/Object;

    .line 141
    .line 142
    check-cast v0, Landroid/net/Uri;

    .line 143
    .line 144
    invoke-virtual {v1, v0}, Li0/c;->f(Landroid/net/Uri;)V

    .line 145
    .line 146
    .line 147
    return-void

    .line 148
    :pswitch_6
    iget-object v0, p0, LY/m;->h:Ljava/lang/Object;

    .line 149
    .line 150
    check-cast v0, Lh0/q;

    .line 151
    .line 152
    iget-object v0, v0, Lh0/q;->i:Lh/M;

    .line 153
    .line 154
    iget-object v2, p0, LY/m;->i:Ljava/lang/Object;

    .line 155
    .line 156
    check-cast v2, Lh0/j;

    .line 157
    .line 158
    iget-object v0, v0, Lh/M;->g:Ljava/lang/Object;

    .line 159
    .line 160
    check-cast v0, Lh0/k;

    .line 161
    .line 162
    iget-object v0, v0, Lh0/k;->h:Li0/d;

    .line 163
    .line 164
    iget-object v0, v0, Li0/d;->j:Ljava/util/HashMap;

    .line 165
    .line 166
    iget-object v2, v2, Lh0/j;->m:Landroid/net/Uri;

    .line 167
    .line 168
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 169
    .line 170
    .line 171
    move-result-object v0

    .line 172
    check-cast v0, Li0/c;

    .line 173
    .line 174
    invoke-virtual {v0, v1}, Li0/c;->e(Z)V

    .line 175
    .line 176
    .line 177
    return-void

    .line 178
    :pswitch_7
    iget-object v0, p0, LY/m;->i:Ljava/lang/Object;

    .line 179
    .line 180
    check-cast v0, Ljava/lang/Runnable;

    .line 181
    .line 182
    iget-object v1, p0, LY/m;->h:Ljava/lang/Object;

    .line 183
    .line 184
    check-cast v1, Lh/p;

    .line 185
    .line 186
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 187
    .line 188
    .line 189
    :try_start_0
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 190
    .line 191
    .line 192
    invoke-virtual {v1}, Lh/p;->a()V

    .line 193
    .line 194
    .line 195
    return-void

    .line 196
    :catchall_0
    move-exception v0

    .line 197
    invoke-virtual {v1}, Lh/p;->a()V

    .line 198
    .line 199
    .line 200
    throw v0

    .line 201
    :pswitch_8
    iget-object v2, p0, LY/m;->h:Ljava/lang/Object;

    .line 202
    .line 203
    check-cast v2, Landroidx/profileinstaller/ProfileInstallerInitializer;

    .line 204
    .line 205
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 206
    .line 207
    .line 208
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 209
    .line 210
    const/16 v3, 0x1c

    .line 211
    .line 212
    if-lt v2, v3, :cond_3

    .line 213
    .line 214
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 215
    .line 216
    .line 217
    move-result-object v2

    .line 218
    invoke-static {v2}, Lf1/j;->a(Landroid/os/Looper;)Landroid/os/Handler;

    .line 219
    .line 220
    .line 221
    move-result-object v2

    .line 222
    goto :goto_1

    .line 223
    :cond_3
    new-instance v2, Landroid/os/Handler;

    .line 224
    .line 225
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 226
    .line 227
    .line 228
    move-result-object v3

    .line 229
    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 230
    .line 231
    .line 232
    :goto_1
    new-instance v3, Ljava/util/Random;

    .line 233
    .line 234
    invoke-direct {v3}, Ljava/util/Random;-><init>()V

    .line 235
    .line 236
    .line 237
    const/16 v4, 0x3e8

    .line 238
    .line 239
    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    .line 240
    .line 241
    .line 242
    move-result v1

    .line 243
    invoke-virtual {v3, v1}, Ljava/util/Random;->nextInt(I)I

    .line 244
    .line 245
    .line 246
    move-result v1

    .line 247
    new-instance v3, Lf1/g;

    .line 248
    .line 249
    iget-object v4, p0, LY/m;->i:Ljava/lang/Object;

    .line 250
    .line 251
    check-cast v4, Landroid/content/Context;

    .line 252
    .line 253
    invoke-direct {v3, v4, v0}, Lf1/g;-><init>(Landroid/content/Context;I)V

    .line 254
    .line 255
    .line 256
    add-int/lit16 v1, v1, 0x1388

    .line 257
    .line 258
    int-to-long v0, v1

    .line 259
    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 260
    .line 261
    .line 262
    return-void

    .line 263
    :pswitch_9
    iget-object v0, p0, LY/m;->i:Ljava/lang/Object;

    .line 264
    .line 265
    check-cast v0, Lf0/j;

    .line 266
    .line 267
    iget-object v1, p0, LY/m;->h:Ljava/lang/Object;

    .line 268
    .line 269
    check-cast v1, LE/d;

    .line 270
    .line 271
    iget-object v1, v1, LE/d;->h:Ljava/lang/Object;

    .line 272
    .line 273
    check-cast v1, Lf0/C;

    .line 274
    .line 275
    iget-object v1, v1, Lf0/C;->K0:Lf0/i;

    .line 276
    .line 277
    iget-object v2, v1, Lf0/i;->b:Landroid/os/Handler;

    .line 278
    .line 279
    if-eqz v2, :cond_4

    .line 280
    .line 281
    new-instance v3, Lf0/g;

    .line 282
    .line 283
    const/4 v4, 0x2

    .line 284
    invoke-direct {v3, v1, v0, v4}, Lf0/g;-><init>(Lf0/i;Ljava/lang/Object;I)V

    .line 285
    .line 286
    .line 287
    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 288
    .line 289
    .line 290
    :cond_4
    return-void

    .line 291
    :pswitch_a
    invoke-direct {p0}, LY/m;->a()V

    .line 292
    .line 293
    .line 294
    return-void

    .line 295
    :pswitch_b
    iget-object v0, p0, LY/m;->h:Ljava/lang/Object;

    .line 296
    .line 297
    check-cast v0, Landroidx/media3/ui/PlayerView;

    .line 298
    .line 299
    iget-object v1, p0, LY/m;->i:Ljava/lang/Object;

    .line 300
    .line 301
    check-cast v1, Landroid/graphics/Bitmap;

    .line 302
    .line 303
    invoke-static {v0, v1}, Landroidx/media3/ui/PlayerView;->a(Landroidx/media3/ui/PlayerView;Landroid/graphics/Bitmap;)V

    .line 304
    .line 305
    .line 306
    return-void

    .line 307
    :pswitch_c
    iget-object v0, p0, LY/m;->i:Ljava/lang/Object;

    .line 308
    .line 309
    check-cast v0, Ld0/d0;

    .line 310
    .line 311
    iget-object v2, p0, LY/m;->h:Ljava/lang/Object;

    .line 312
    .line 313
    check-cast v2, Ld0/I;

    .line 314
    .line 315
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 316
    .line 317
    .line 318
    :try_start_1
    monitor-enter v0

    .line 319
    monitor-exit v0
    :try_end_1
    .catch Ld0/n; {:try_start_1 .. :try_end_1} :catch_0

    .line 320
    :try_start_2
    iget-object v2, v0, Ld0/d0;->a:Ld0/c0;

    .line 321
    .line 322
    iget v3, v0, Ld0/d0;->d:I

    .line 323
    .line 324
    iget-object v4, v0, Ld0/d0;->e:Ljava/lang/Object;

    .line 325
    .line 326
    invoke-interface {v2, v3, v4}, Ld0/c0;->c(ILjava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 327
    .line 328
    .line 329
    :try_start_3
    invoke-virtual {v0, v1}, Ld0/d0;->b(Z)V

    .line 330
    .line 331
    .line 332
    return-void

    .line 333
    :catchall_1
    move-exception v2

    .line 334
    invoke-virtual {v0, v1}, Ld0/d0;->b(Z)V

    .line 335
    .line 336
    .line 337
    throw v2
    :try_end_3
    .catch Ld0/n; {:try_start_3 .. :try_end_3} :catch_0

    .line 338
    :catch_0
    move-exception v0

    .line 339
    const-string v1, "ExoPlayerImplInternal"

    .line 340
    .line 341
    const-string v2, "Unexpected error delivering message on external thread."

    .line 342
    .line 343
    invoke-static {v1, v2, v0}, LY/l;->o(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 344
    .line 345
    .line 346
    new-instance v1, Ljava/lang/RuntimeException;

    .line 347
    .line 348
    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 349
    .line 350
    .line 351
    throw v1

    .line 352
    :pswitch_d
    iget-object v2, p0, LY/m;->h:Ljava/lang/Object;

    .line 353
    .line 354
    move-object v3, v2

    .line 355
    check-cast v3, Ld0/D;

    .line 356
    .line 357
    iget-object v2, p0, LY/m;->i:Ljava/lang/Object;

    .line 358
    .line 359
    check-cast v2, Lb1/w;

    .line 360
    .line 361
    iget v4, v3, Ld0/D;->H:I

    .line 362
    .line 363
    iget v5, v2, Lb1/w;->c:I

    .line 364
    .line 365
    sub-int/2addr v4, v5

    .line 366
    iput v4, v3, Ld0/D;->H:I

    .line 367
    .line 368
    iget-boolean v5, v2, Lb1/w;->d:Z

    .line 369
    .line 370
    if-eqz v5, :cond_5

    .line 371
    .line 372
    iget v5, v2, Lb1/w;->e:I

    .line 373
    .line 374
    iput v5, v3, Ld0/D;->I:I

    .line 375
    .line 376
    iput-boolean v1, v3, Ld0/D;->J:Z

    .line 377
    .line 378
    :cond_5
    if-nez v4, :cond_f

    .line 379
    .line 380
    iget-object v4, v2, Lb1/w;->f:Ljava/lang/Object;

    .line 381
    .line 382
    check-cast v4, Ld0/a0;

    .line 383
    .line 384
    iget-object v4, v4, Ld0/a0;->a:LV/T;

    .line 385
    .line 386
    iget-object v5, v3, Ld0/D;->g0:Ld0/a0;

    .line 387
    .line 388
    iget-object v5, v5, Ld0/a0;->a:LV/T;

    .line 389
    .line 390
    invoke-virtual {v5}, LV/T;->p()Z

    .line 391
    .line 392
    .line 393
    move-result v5

    .line 394
    if-nez v5, :cond_6

    .line 395
    .line 396
    invoke-virtual {v4}, LV/T;->p()Z

    .line 397
    .line 398
    .line 399
    move-result v5

    .line 400
    if-eqz v5, :cond_6

    .line 401
    .line 402
    const/4 v5, -0x1

    .line 403
    iput v5, v3, Ld0/D;->h0:I

    .line 404
    .line 405
    const-wide/16 v5, 0x0

    .line 406
    .line 407
    iput-wide v5, v3, Ld0/D;->i0:J

    .line 408
    .line 409
    :cond_6
    invoke-virtual {v4}, LV/T;->p()Z

    .line 410
    .line 411
    .line 412
    move-result v5

    .line 413
    if-nez v5, :cond_8

    .line 414
    .line 415
    move-object v5, v4

    .line 416
    check-cast v5, Ld0/f0;

    .line 417
    .line 418
    iget-object v5, v5, Ld0/f0;->h:[LV/T;

    .line 419
    .line 420
    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 421
    .line 422
    .line 423
    move-result-object v5

    .line 424
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 425
    .line 426
    .line 427
    move-result v6

    .line 428
    iget-object v7, v3, Ld0/D;->o:Ljava/util/ArrayList;

    .line 429
    .line 430
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    .line 431
    .line 432
    .line 433
    move-result v7

    .line 434
    if-ne v6, v7, :cond_7

    .line 435
    .line 436
    const/4 v6, 0x1

    .line 437
    goto :goto_2

    .line 438
    :cond_7
    const/4 v6, 0x0

    .line 439
    :goto_2
    invoke-static {v6}, LY/l;->i(Z)V

    .line 440
    .line 441
    .line 442
    const/4 v6, 0x0

    .line 443
    :goto_3
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 444
    .line 445
    .line 446
    move-result v7

    .line 447
    if-ge v6, v7, :cond_8

    .line 448
    .line 449
    iget-object v7, v3, Ld0/D;->o:Ljava/util/ArrayList;

    .line 450
    .line 451
    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 452
    .line 453
    .line 454
    move-result-object v7

    .line 455
    check-cast v7, Ld0/C;

    .line 456
    .line 457
    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 458
    .line 459
    .line 460
    move-result-object v8

    .line 461
    check-cast v8, LV/T;

    .line 462
    .line 463
    iput-object v8, v7, Ld0/C;->b:LV/T;

    .line 464
    .line 465
    add-int/2addr v6, v1

    .line 466
    goto :goto_3

    .line 467
    :cond_8
    iget-boolean v5, v3, Ld0/D;->J:Z

    .line 468
    .line 469
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    .line 470
    .line 471
    .line 472
    .line 473
    .line 474
    if-eqz v5, :cond_e

    .line 475
    .line 476
    iget-object v5, v2, Lb1/w;->f:Ljava/lang/Object;

    .line 477
    .line 478
    check-cast v5, Ld0/a0;

    .line 479
    .line 480
    iget-object v5, v5, Ld0/a0;->b:Ln0/A;

    .line 481
    .line 482
    iget-object v8, v3, Ld0/D;->g0:Ld0/a0;

    .line 483
    .line 484
    iget-object v8, v8, Ld0/a0;->b:Ln0/A;

    .line 485
    .line 486
    invoke-virtual {v5, v8}, Ln0/A;->equals(Ljava/lang/Object;)Z

    .line 487
    .line 488
    .line 489
    move-result v5

    .line 490
    if-eqz v5, :cond_a

    .line 491
    .line 492
    iget-object v5, v2, Lb1/w;->f:Ljava/lang/Object;

    .line 493
    .line 494
    check-cast v5, Ld0/a0;

    .line 495
    .line 496
    iget-wide v8, v5, Ld0/a0;->d:J

    .line 497
    .line 498
    iget-object v5, v3, Ld0/D;->g0:Ld0/a0;

    .line 499
    .line 500
    iget-wide v10, v5, Ld0/a0;->s:J

    .line 501
    .line 502
    cmp-long v5, v8, v10

    .line 503
    .line 504
    if-eqz v5, :cond_9

    .line 505
    .line 506
    goto :goto_4

    .line 507
    :cond_9
    const/4 v1, 0x0

    .line 508
    :cond_a
    :goto_4
    if-eqz v1, :cond_d

    .line 509
    .line 510
    invoke-virtual {v4}, LV/T;->p()Z

    .line 511
    .line 512
    .line 513
    move-result v5

    .line 514
    if-nez v5, :cond_c

    .line 515
    .line 516
    iget-object v5, v2, Lb1/w;->f:Ljava/lang/Object;

    .line 517
    .line 518
    check-cast v5, Ld0/a0;

    .line 519
    .line 520
    iget-object v5, v5, Ld0/a0;->b:Ln0/A;

    .line 521
    .line 522
    invoke-virtual {v5}, Ln0/A;->b()Z

    .line 523
    .line 524
    .line 525
    move-result v5

    .line 526
    if-eqz v5, :cond_b

    .line 527
    .line 528
    goto :goto_5

    .line 529
    :cond_b
    iget-object v5, v2, Lb1/w;->f:Ljava/lang/Object;

    .line 530
    .line 531
    check-cast v5, Ld0/a0;

    .line 532
    .line 533
    iget-object v6, v5, Ld0/a0;->b:Ln0/A;

    .line 534
    .line 535
    iget-wide v7, v5, Ld0/a0;->d:J

    .line 536
    .line 537
    iget-object v5, v6, Ln0/A;->a:Ljava/lang/Object;

    .line 538
    .line 539
    iget-object v6, v3, Ld0/D;->n:LV/Q;

    .line 540
    .line 541
    invoke-virtual {v4, v5, v6}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 542
    .line 543
    .line 544
    iget-wide v4, v6, LV/Q;->e:J

    .line 545
    .line 546
    add-long/2addr v7, v4

    .line 547
    goto :goto_6

    .line 548
    :cond_c
    :goto_5
    iget-object v4, v2, Lb1/w;->f:Ljava/lang/Object;

    .line 549
    .line 550
    check-cast v4, Ld0/a0;

    .line 551
    .line 552
    iget-wide v7, v4, Ld0/a0;->d:J

    .line 553
    .line 554
    :goto_6
    move v6, v1

    .line 555
    move-wide v8, v7

    .line 556
    goto :goto_7

    .line 557
    :cond_d
    move-wide v8, v6

    .line 558
    move v6, v1

    .line 559
    goto :goto_7

    .line 560
    :cond_e
    move-wide v8, v6

    .line 561
    const/4 v6, 0x0

    .line 562
    :goto_7
    iput-boolean v0, v3, Ld0/D;->J:Z

    .line 563
    .line 564
    iget-object v0, v2, Lb1/w;->f:Ljava/lang/Object;

    .line 565
    .line 566
    move-object v4, v0

    .line 567
    check-cast v4, Ld0/a0;

    .line 568
    .line 569
    iget v7, v3, Ld0/D;->I:I

    .line 570
    .line 571
    const/4 v11, 0x0

    .line 572
    const/4 v5, 0x1

    .line 573
    const/4 v10, -0x1

    .line 574
    invoke-virtual/range {v3 .. v11}, Ld0/D;->b0(Ld0/a0;IZIJIZ)V

    .line 575
    .line 576
    .line 577
    :cond_f
    return-void

    .line 578
    :pswitch_e
    iget-object v0, p0, LY/m;->h:Ljava/lang/Object;

    .line 579
    .line 580
    check-cast v0, Lh/l;

    .line 581
    .line 582
    iget-object v1, p0, LY/m;->i:Ljava/lang/Object;

    .line 583
    .line 584
    check-cast v1, Lb/B;

    .line 585
    .line 586
    sget v2, Lb/l;->x:I

    .line 587
    .line 588
    new-instance v2, Lb/f;

    .line 589
    .line 590
    invoke-direct {v2, v1, v0}, Lb/f;-><init>(Lb/B;Lh/l;)V

    .line 591
    .line 592
    .line 593
    iget-object v0, v0, Lu/f;->g:Landroidx/lifecycle/w;

    .line 594
    .line 595
    invoke-virtual {v0, v2}, Landroidx/lifecycle/w;->a(Landroidx/lifecycle/t;)V

    .line 596
    .line 597
    .line 598
    return-void

    .line 599
    :pswitch_f
    iget-object v0, p0, LY/m;->h:Ljava/lang/Object;

    .line 600
    .line 601
    check-cast v0, LY/p;

    .line 602
    .line 603
    invoke-virtual {v0}, LY/p;->d()I

    .line 604
    .line 605
    .line 606
    move-result v0

    .line 607
    iget-object v1, p0, LY/m;->i:Ljava/lang/Object;

    .line 608
    .line 609
    check-cast v1, Lr0/f;

    .line 610
    .line 611
    invoke-virtual {v1, v0}, Lr0/f;->a(I)V

    .line 612
    .line 613
    .line 614
    return-void

    .line 615
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_f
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
