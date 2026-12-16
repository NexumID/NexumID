.class public final synthetic Le0/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LY/i;
.implements LY/h;
.implements LY/c;
.implements Lq0/m;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p2, p0, Le0/b;->g:I

    iput-object p1, p0, Le0/b;->h:Ljava/lang/Object;

    iput-object p3, p0, Le0/b;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;)V
    .locals 3

    .line 1
    check-cast p1, Ln0/F;

    .line 2
    .line 3
    iget-object v0, p0, Le0/b;->h:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v0, Lg0/d;

    .line 6
    .line 7
    iget v1, v0, Lg0/d;->a:I

    .line 8
    .line 9
    iget-object v2, p0, Le0/b;->i:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v2, Ln0/w;

    .line 12
    .line 13
    iget-object v0, v0, Lg0/d;->b:Ln0/A;

    .line 14
    .line 15
    invoke-interface {p1, v1, v0, v2}, Ln0/F;->C(ILn0/A;Ln0/w;)V

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method public b(Ljava/lang/Object;)V
    .locals 6

    .line 1
    check-cast p1, Le0/j;

    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Le0/b;->h:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v0, Le0/a;

    .line 9
    .line 10
    iget-object v1, v0, Le0/a;->d:Ln0/A;

    .line 11
    .line 12
    if-nez v1, :cond_0

    .line 13
    .line 14
    goto :goto_0

    .line 15
    :cond_0
    new-instance v2, LA0/b;

    .line 16
    .line 17
    iget-object v3, p0, Le0/b;->i:Ljava/lang/Object;

    .line 18
    .line 19
    check-cast v3, Ln0/w;

    .line 20
    .line 21
    iget-object v4, v3, Ln0/w;->c:LV/o;

    .line 22
    .line 23
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 24
    .line 25
    .line 26
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 27
    .line 28
    .line 29
    iget-object v0, v0, Le0/a;->b:LV/T;

    .line 30
    .line 31
    iget-object v5, p1, Le0/j;->b:Le0/g;

    .line 32
    .line 33
    invoke-virtual {v5, v0, v1}, Le0/g;->d(LV/T;Ln0/A;)Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    iget v1, v3, Ln0/w;->d:I

    .line 38
    .line 39
    const/4 v5, 0x4

    .line 40
    invoke-direct {v2, v4, v1, v0, v5}, LA0/b;-><init>(Ljava/lang/Object;ILjava/lang/String;I)V

    .line 41
    .line 42
    .line 43
    iget v0, v3, Ln0/w;->b:I

    .line 44
    .line 45
    if-eqz v0, :cond_3

    .line 46
    .line 47
    const/4 v1, 0x1

    .line 48
    if-eq v0, v1, :cond_2

    .line 49
    .line 50
    const/4 v1, 0x2

    .line 51
    if-eq v0, v1, :cond_3

    .line 52
    .line 53
    const/4 v1, 0x3

    .line 54
    if-eq v0, v1, :cond_1

    .line 55
    .line 56
    goto :goto_0

    .line 57
    :cond_1
    iput-object v2, p1, Le0/j;->q:LA0/b;

    .line 58
    .line 59
    goto :goto_0

    .line 60
    :cond_2
    iput-object v2, p1, Le0/j;->p:LA0/b;

    .line 61
    .line 62
    goto :goto_0

    .line 63
    :cond_3
    iput-object v2, p1, Le0/j;->o:LA0/b;

    .line 64
    .line 65
    :goto_0
    return-void
.end method

.method public c(Ljava/lang/Object;LV/m;)V
    .locals 29

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v0, p2

    .line 4
    .line 5
    const/4 v2, 0x1

    .line 6
    iget-object v3, v1, Le0/b;->h:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v3, Le0/e;

    .line 9
    .line 10
    iget-object v4, v1, Le0/b;->i:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast v4, LV/N;

    .line 13
    .line 14
    move-object/from16 v11, p1

    .line 15
    .line 16
    check-cast v11, Le0/j;

    .line 17
    .line 18
    iget-object v3, v3, Le0/e;->k:Landroid/util/SparseArray;

    .line 19
    .line 20
    new-instance v12, Landroid/util/SparseArray;

    .line 21
    .line 22
    iget-object v5, v0, LV/m;->a:Landroid/util/SparseBooleanArray;

    .line 23
    .line 24
    invoke-virtual {v5}, Landroid/util/SparseBooleanArray;->size()I

    .line 25
    .line 26
    .line 27
    move-result v5

    .line 28
    invoke-direct {v12, v5}, Landroid/util/SparseArray;-><init>(I)V

    .line 29
    .line 30
    .line 31
    const/4 v13, 0x0

    .line 32
    const/4 v5, 0x0

    .line 33
    :goto_0
    iget-object v6, v0, LV/m;->a:Landroid/util/SparseBooleanArray;

    .line 34
    .line 35
    invoke-virtual {v6}, Landroid/util/SparseBooleanArray;->size()I

    .line 36
    .line 37
    .line 38
    move-result v6

    .line 39
    if-ge v5, v6, :cond_0

    .line 40
    .line 41
    invoke-virtual {v0, v5}, LV/m;->a(I)I

    .line 42
    .line 43
    .line 44
    move-result v6

    .line 45
    invoke-virtual {v3, v6}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object v7

    .line 49
    check-cast v7, Le0/a;

    .line 50
    .line 51
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 52
    .line 53
    .line 54
    invoke-virtual {v12, v6, v7}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 55
    .line 56
    .line 57
    add-int/2addr v5, v2

    .line 58
    goto :goto_0

    .line 59
    :cond_0
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 60
    .line 61
    .line 62
    iget-object v3, v0, LV/m;->a:Landroid/util/SparseBooleanArray;

    .line 63
    .line 64
    invoke-virtual {v3}, Landroid/util/SparseBooleanArray;->size()I

    .line 65
    .line 66
    .line 67
    move-result v3

    .line 68
    if-nez v3, :cond_1

    .line 69
    .line 70
    goto/16 :goto_2a

    .line 71
    .line 72
    :cond_1
    const/4 v3, 0x0

    .line 73
    :goto_1
    iget-object v5, v0, LV/m;->a:Landroid/util/SparseBooleanArray;

    .line 74
    .line 75
    invoke-virtual {v5}, Landroid/util/SparseBooleanArray;->size()I

    .line 76
    .line 77
    .line 78
    move-result v5

    .line 79
    const/16 v14, 0xb

    .line 80
    .line 81
    if-ge v3, v5, :cond_8

    .line 82
    .line 83
    invoke-virtual {v0, v3}, LV/m;->a(I)I

    .line 84
    .line 85
    .line 86
    move-result v5

    .line 87
    invoke-virtual {v12, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    move-result-object v6

    .line 91
    check-cast v6, Le0/a;

    .line 92
    .line 93
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 94
    .line 95
    .line 96
    if-nez v5, :cond_6

    .line 97
    .line 98
    iget-object v7, v11, Le0/j;->b:Le0/g;

    .line 99
    .line 100
    monitor-enter v7

    .line 101
    :try_start_0
    iget-object v5, v7, Le0/g;->d:Le0/j;

    .line 102
    .line 103
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 104
    .line 105
    .line 106
    iget-object v5, v7, Le0/g;->e:LV/T;

    .line 107
    .line 108
    iget-object v8, v6, Le0/a;->b:LV/T;

    .line 109
    .line 110
    iput-object v8, v7, Le0/g;->e:LV/T;

    .line 111
    .line 112
    iget-object v8, v7, Le0/g;->c:Ljava/util/HashMap;

    .line 113
    .line 114
    invoke-virtual {v8}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 115
    .line 116
    .line 117
    move-result-object v8

    .line 118
    invoke-interface {v8}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 119
    .line 120
    .line 121
    move-result-object v8

    .line 122
    :cond_2
    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    .line 123
    .line 124
    .line 125
    move-result v9

    .line 126
    if-eqz v9, :cond_5

    .line 127
    .line 128
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 129
    .line 130
    .line 131
    move-result-object v9

    .line 132
    check-cast v9, Le0/f;

    .line 133
    .line 134
    iget-object v10, v7, Le0/g;->e:LV/T;

    .line 135
    .line 136
    invoke-virtual {v9, v5, v10}, Le0/f;->b(LV/T;LV/T;)Z

    .line 137
    .line 138
    .line 139
    move-result v10

    .line 140
    if-eqz v10, :cond_3

    .line 141
    .line 142
    invoke-virtual {v9, v6}, Le0/f;->a(Le0/a;)Z

    .line 143
    .line 144
    .line 145
    move-result v10

    .line 146
    if-eqz v10, :cond_2

    .line 147
    .line 148
    goto :goto_3

    .line 149
    :catchall_0
    move-exception v0

    .line 150
    goto :goto_4

    .line 151
    :cond_3
    :goto_3
    invoke-interface {v8}, Ljava/util/Iterator;->remove()V

    .line 152
    .line 153
    .line 154
    iget-boolean v10, v9, Le0/f;->e:Z

    .line 155
    .line 156
    if-eqz v10, :cond_2

    .line 157
    .line 158
    iget-object v10, v9, Le0/f;->a:Ljava/lang/String;

    .line 159
    .line 160
    iget-object v14, v7, Le0/g;->f:Ljava/lang/String;

    .line 161
    .line 162
    invoke-virtual {v10, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 163
    .line 164
    .line 165
    move-result v10

    .line 166
    if-eqz v10, :cond_4

    .line 167
    .line 168
    invoke-virtual {v7, v9}, Le0/g;->a(Le0/f;)V

    .line 169
    .line 170
    .line 171
    :cond_4
    iget-object v10, v7, Le0/g;->d:Le0/j;

    .line 172
    .line 173
    iget-object v9, v9, Le0/f;->a:Ljava/lang/String;

    .line 174
    .line 175
    invoke-virtual {v10, v6, v9}, Le0/j;->d(Le0/a;Ljava/lang/String;)V

    .line 176
    .line 177
    .line 178
    goto :goto_2

    .line 179
    :cond_5
    invoke-virtual {v7, v6}, Le0/g;->e(Le0/a;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 180
    .line 181
    .line 182
    monitor-exit v7

    .line 183
    goto :goto_5

    .line 184
    :goto_4
    :try_start_1
    monitor-exit v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 185
    throw v0

    .line 186
    :cond_6
    if-ne v5, v14, :cond_7

    .line 187
    .line 188
    iget-object v5, v11, Le0/j;->b:Le0/g;

    .line 189
    .line 190
    iget v7, v11, Le0/j;->k:I

    .line 191
    .line 192
    invoke-virtual {v5, v6, v7}, Le0/g;->g(Le0/a;I)V

    .line 193
    .line 194
    .line 195
    goto :goto_5

    .line 196
    :cond_7
    iget-object v5, v11, Le0/j;->b:Le0/g;

    .line 197
    .line 198
    invoke-virtual {v5, v6}, Le0/g;->f(Le0/a;)V

    .line 199
    .line 200
    .line 201
    :goto_5
    add-int/2addr v3, v2

    .line 202
    goto/16 :goto_1

    .line 203
    .line 204
    :cond_8
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 205
    .line 206
    .line 207
    move-result-wide v15

    .line 208
    iget-object v3, v0, LV/m;->a:Landroid/util/SparseBooleanArray;

    .line 209
    .line 210
    invoke-virtual {v3, v13}, Landroid/util/SparseBooleanArray;->get(I)Z

    .line 211
    .line 212
    .line 213
    move-result v3

    .line 214
    if-eqz v3, :cond_9

    .line 215
    .line 216
    invoke-virtual {v12, v13}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 217
    .line 218
    .line 219
    move-result-object v3

    .line 220
    check-cast v3, Le0/a;

    .line 221
    .line 222
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 223
    .line 224
    .line 225
    iget-object v5, v11, Le0/j;->j:Landroid/media/metrics/PlaybackMetrics$Builder;

    .line 226
    .line 227
    if-eqz v5, :cond_9

    .line 228
    .line 229
    iget-object v5, v3, Le0/a;->b:LV/T;

    .line 230
    .line 231
    iget-object v3, v3, Le0/a;->d:Ln0/A;

    .line 232
    .line 233
    invoke-virtual {v11, v5, v3}, Le0/j;->c(LV/T;Ln0/A;)V

    .line 234
    .line 235
    .line 236
    :cond_9
    iget-object v3, v0, LV/m;->a:Landroid/util/SparseBooleanArray;

    .line 237
    .line 238
    const/4 v10, 0x2

    .line 239
    invoke-virtual {v3, v10}, Landroid/util/SparseBooleanArray;->get(I)Z

    .line 240
    .line 241
    .line 242
    move-result v3

    .line 243
    if-eqz v3, :cond_11

    .line 244
    .line 245
    iget-object v3, v11, Le0/j;->j:Landroid/media/metrics/PlaybackMetrics$Builder;

    .line 246
    .line 247
    if-eqz v3, :cond_11

    .line 248
    .line 249
    move-object v3, v4

    .line 250
    check-cast v3, Ld0/D;

    .line 251
    .line 252
    invoke-virtual {v3}, Ld0/D;->C()LV/a0;

    .line 253
    .line 254
    .line 255
    move-result-object v3

    .line 256
    iget-object v3, v3, LV/a0;->a:LG1/G;

    .line 257
    .line 258
    invoke-virtual {v3, v13}, LG1/G;->l(I)LG1/E;

    .line 259
    .line 260
    .line 261
    move-result-object v3

    .line 262
    :goto_6
    invoke-virtual {v3}, LG1/E;->hasNext()Z

    .line 263
    .line 264
    .line 265
    move-result v5

    .line 266
    if-eqz v5, :cond_c

    .line 267
    .line 268
    invoke-virtual {v3}, LG1/E;->next()Ljava/lang/Object;

    .line 269
    .line 270
    .line 271
    move-result-object v5

    .line 272
    check-cast v5, LV/Z;

    .line 273
    .line 274
    const/4 v6, 0x0

    .line 275
    :goto_7
    iget v14, v5, LV/Z;->a:I

    .line 276
    .line 277
    if-ge v6, v14, :cond_b

    .line 278
    .line 279
    iget-object v14, v5, LV/Z;->e:[Z

    .line 280
    .line 281
    aget-boolean v14, v14, v6

    .line 282
    .line 283
    if-eqz v14, :cond_a

    .line 284
    .line 285
    iget-object v14, v5, LV/Z;->b:LV/U;

    .line 286
    .line 287
    iget-object v14, v14, LV/U;->d:[LV/o;

    .line 288
    .line 289
    aget-object v14, v14, v6

    .line 290
    .line 291
    iget-object v14, v14, LV/o;->r:LV/j;

    .line 292
    .line 293
    if-eqz v14, :cond_a

    .line 294
    .line 295
    goto :goto_8

    .line 296
    :cond_a
    add-int/2addr v6, v2

    .line 297
    goto :goto_7

    .line 298
    :cond_b
    const/16 v14, 0xb

    .line 299
    .line 300
    goto :goto_6

    .line 301
    :cond_c
    const/4 v14, 0x0

    .line 302
    :goto_8
    if-eqz v14, :cond_11

    .line 303
    .line 304
    iget-object v3, v11, Le0/j;->j:Landroid/media/metrics/PlaybackMetrics$Builder;

    .line 305
    .line 306
    invoke-static {v3}, Le0/h;->k(Ljava/lang/Object;)Landroid/media/metrics/PlaybackMetrics$Builder;

    .line 307
    .line 308
    .line 309
    move-result-object v3

    .line 310
    const/4 v5, 0x0

    .line 311
    :goto_9
    iget v6, v14, LV/j;->j:I

    .line 312
    .line 313
    if-ge v5, v6, :cond_10

    .line 314
    .line 315
    iget-object v6, v14, LV/j;->g:[LV/i;

    .line 316
    .line 317
    aget-object v6, v6, v5

    .line 318
    .line 319
    iget-object v6, v6, LV/i;->h:Ljava/util/UUID;

    .line 320
    .line 321
    sget-object v9, LV/e;->d:Ljava/util/UUID;

    .line 322
    .line 323
    invoke-virtual {v6, v9}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    .line 324
    .line 325
    .line 326
    move-result v9

    .line 327
    if-eqz v9, :cond_d

    .line 328
    .line 329
    const/4 v5, 0x3

    .line 330
    goto :goto_a

    .line 331
    :cond_d
    sget-object v9, LV/e;->e:Ljava/util/UUID;

    .line 332
    .line 333
    invoke-virtual {v6, v9}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    .line 334
    .line 335
    .line 336
    move-result v9

    .line 337
    if-eqz v9, :cond_e

    .line 338
    .line 339
    const/4 v5, 0x2

    .line 340
    goto :goto_a

    .line 341
    :cond_e
    sget-object v9, LV/e;->c:Ljava/util/UUID;

    .line 342
    .line 343
    invoke-virtual {v6, v9}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    .line 344
    .line 345
    .line 346
    move-result v6

    .line 347
    if-eqz v6, :cond_f

    .line 348
    .line 349
    const/4 v5, 0x6

    .line 350
    goto :goto_a

    .line 351
    :cond_f
    add-int/2addr v5, v2

    .line 352
    goto :goto_9

    .line 353
    :cond_10
    const/4 v5, 0x1

    .line 354
    :goto_a
    invoke-static {v3, v5}, Le0/h;->q(Landroid/media/metrics/PlaybackMetrics$Builder;I)V

    .line 355
    .line 356
    .line 357
    :cond_11
    iget-object v3, v0, LV/m;->a:Landroid/util/SparseBooleanArray;

    .line 358
    .line 359
    const/16 v5, 0x3f3

    .line 360
    .line 361
    invoke-virtual {v3, v5}, Landroid/util/SparseBooleanArray;->get(I)Z

    .line 362
    .line 363
    .line 364
    move-result v3

    .line 365
    if-eqz v3, :cond_12

    .line 366
    .line 367
    iget v3, v11, Le0/j;->z:I

    .line 368
    .line 369
    add-int/2addr v3, v2

    .line 370
    iput v3, v11, Le0/j;->z:I

    .line 371
    .line 372
    :cond_12
    iget-object v3, v11, Le0/j;->n:LV/H;

    .line 373
    .line 374
    const/4 v14, 0x5

    .line 375
    const/4 v10, 0x4

    .line 376
    if-nez v3, :cond_13

    .line 377
    .line 378
    const/16 v9, 0xd

    .line 379
    .line 380
    const/16 v21, 0x6

    .line 381
    .line 382
    const/16 v22, 0x8

    .line 383
    .line 384
    const/16 v23, 0x7

    .line 385
    .line 386
    const/16 v24, 0x9

    .line 387
    .line 388
    const/16 v28, 0x4

    .line 389
    .line 390
    goto/16 :goto_17

    .line 391
    .line 392
    :cond_13
    iget v6, v11, Le0/j;->v:I

    .line 393
    .line 394
    if-ne v6, v10, :cond_14

    .line 395
    .line 396
    const/4 v6, 0x1

    .line 397
    goto :goto_b

    .line 398
    :cond_14
    const/4 v6, 0x0

    .line 399
    :goto_b
    iget v10, v3, LV/H;->g:I

    .line 400
    .line 401
    const/16 v5, 0x3e9

    .line 402
    .line 403
    if-ne v10, v5, :cond_15

    .line 404
    .line 405
    new-instance v5, LE/t;

    .line 406
    .line 407
    const/16 v6, 0x14

    .line 408
    .line 409
    invoke-direct {v5, v6, v13}, LE/t;-><init>(II)V

    .line 410
    .line 411
    .line 412
    :goto_c
    const/16 v9, 0xd

    .line 413
    .line 414
    const/16 v21, 0x6

    .line 415
    .line 416
    const/16 v22, 0x8

    .line 417
    .line 418
    const/16 v23, 0x7

    .line 419
    .line 420
    const/16 v24, 0x9

    .line 421
    .line 422
    const/16 v28, 0x4

    .line 423
    .line 424
    goto/16 :goto_16

    .line 425
    .line 426
    :cond_15
    instance-of v5, v3, Ld0/n;

    .line 427
    .line 428
    if-eqz v5, :cond_17

    .line 429
    .line 430
    move-object v5, v3

    .line 431
    check-cast v5, Ld0/n;

    .line 432
    .line 433
    iget v7, v5, Ld0/n;->i:I

    .line 434
    .line 435
    if-ne v7, v2, :cond_16

    .line 436
    .line 437
    const/4 v7, 0x1

    .line 438
    goto :goto_d

    .line 439
    :cond_16
    const/4 v7, 0x0

    .line 440
    :goto_d
    iget v5, v5, Ld0/n;->m:I

    .line 441
    .line 442
    goto :goto_e

    .line 443
    :cond_17
    const/4 v5, 0x0

    .line 444
    const/4 v7, 0x0

    .line 445
    :goto_e
    invoke-virtual {v3}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 446
    .line 447
    .line 448
    move-result-object v8

    .line 449
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 450
    .line 451
    .line 452
    instance-of v2, v8, Ljava/io/IOException;

    .line 453
    .line 454
    const/16 v26, 0x19

    .line 455
    .line 456
    const/16 v27, 0x1a

    .line 457
    .line 458
    const/16 v9, 0x17

    .line 459
    .line 460
    if-eqz v2, :cond_2c

    .line 461
    .line 462
    instance-of v2, v8, La0/u;

    .line 463
    .line 464
    if-eqz v2, :cond_18

    .line 465
    .line 466
    check-cast v8, La0/u;

    .line 467
    .line 468
    new-instance v5, LE/t;

    .line 469
    .line 470
    iget v2, v8, La0/u;->j:I

    .line 471
    .line 472
    invoke-direct {v5, v14, v2}, LE/t;-><init>(II)V

    .line 473
    .line 474
    .line 475
    goto :goto_c

    .line 476
    :cond_18
    instance-of v2, v8, La0/t;

    .line 477
    .line 478
    if-nez v2, :cond_19

    .line 479
    .line 480
    instance-of v2, v8, LV/G;

    .line 481
    .line 482
    if-eqz v2, :cond_1a

    .line 483
    .line 484
    :cond_19
    const/4 v2, 0x4

    .line 485
    const/16 v7, 0x9

    .line 486
    .line 487
    const/16 v8, 0x8

    .line 488
    .line 489
    const/4 v9, 0x6

    .line 490
    const/4 v10, 0x7

    .line 491
    goto/16 :goto_11

    .line 492
    .line 493
    :cond_1a
    instance-of v2, v8, La0/s;

    .line 494
    .line 495
    if-nez v2, :cond_1b

    .line 496
    .line 497
    instance-of v5, v8, La0/A;

    .line 498
    .line 499
    if-eqz v5, :cond_1c

    .line 500
    .line 501
    :cond_1b
    const/16 v7, 0x9

    .line 502
    .line 503
    goto/16 :goto_10

    .line 504
    .line 505
    :cond_1c
    const/16 v2, 0x3ea

    .line 506
    .line 507
    if-ne v10, v2, :cond_1d

    .line 508
    .line 509
    new-instance v5, LE/t;

    .line 510
    .line 511
    const/16 v2, 0x15

    .line 512
    .line 513
    invoke-direct {v5, v2, v13}, LE/t;-><init>(II)V

    .line 514
    .line 515
    .line 516
    goto :goto_c

    .line 517
    :cond_1d
    instance-of v2, v8, Lg0/b;

    .line 518
    .line 519
    if-eqz v2, :cond_24

    .line 520
    .line 521
    invoke-virtual {v8}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 522
    .line 523
    .line 524
    move-result-object v2

    .line 525
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 526
    .line 527
    .line 528
    instance-of v5, v2, Landroid/media/MediaDrm$MediaDrmStateException;

    .line 529
    .line 530
    if-eqz v5, :cond_1e

    .line 531
    .line 532
    check-cast v2, Landroid/media/MediaDrm$MediaDrmStateException;

    .line 533
    .line 534
    invoke-virtual {v2}, Landroid/media/MediaDrm$MediaDrmStateException;->getDiagnosticInfo()Ljava/lang/String;

    .line 535
    .line 536
    .line 537
    move-result-object v2

    .line 538
    invoke-static {v2}, LY/x;->u(Ljava/lang/String;)I

    .line 539
    .line 540
    .line 541
    move-result v2

    .line 542
    invoke-static {v2}, LY/x;->t(I)I

    .line 543
    .line 544
    .line 545
    move-result v5

    .line 546
    packed-switch v5, :pswitch_data_0

    .line 547
    .line 548
    .line 549
    const/16 v5, 0x1b

    .line 550
    .line 551
    goto :goto_f

    .line 552
    :pswitch_0
    const/16 v5, 0x1a

    .line 553
    .line 554
    goto :goto_f

    .line 555
    :pswitch_1
    const/16 v5, 0x19

    .line 556
    .line 557
    goto :goto_f

    .line 558
    :pswitch_2
    const/16 v5, 0x1c

    .line 559
    .line 560
    goto :goto_f

    .line 561
    :pswitch_3
    const/16 v5, 0x18

    .line 562
    .line 563
    :goto_f
    new-instance v6, LE/t;

    .line 564
    .line 565
    invoke-direct {v6, v5, v2}, LE/t;-><init>(II)V

    .line 566
    .line 567
    .line 568
    move-object v5, v6

    .line 569
    goto/16 :goto_c

    .line 570
    .line 571
    :cond_1e
    sget v5, LY/x;->a:I

    .line 572
    .line 573
    if-lt v5, v9, :cond_1f

    .line 574
    .line 575
    invoke-static {v2}, LF/b;->s(Ljava/lang/Throwable;)Z

    .line 576
    .line 577
    .line 578
    move-result v5

    .line 579
    if-eqz v5, :cond_1f

    .line 580
    .line 581
    new-instance v5, LE/t;

    .line 582
    .line 583
    const/16 v2, 0x1b

    .line 584
    .line 585
    invoke-direct {v5, v2, v13}, LE/t;-><init>(II)V

    .line 586
    .line 587
    .line 588
    goto/16 :goto_c

    .line 589
    .line 590
    :cond_1f
    instance-of v5, v2, Landroid/media/NotProvisionedException;

    .line 591
    .line 592
    if-eqz v5, :cond_20

    .line 593
    .line 594
    new-instance v5, LE/t;

    .line 595
    .line 596
    const/16 v6, 0x18

    .line 597
    .line 598
    invoke-direct {v5, v6, v13}, LE/t;-><init>(II)V

    .line 599
    .line 600
    .line 601
    goto/16 :goto_c

    .line 602
    .line 603
    :cond_20
    instance-of v5, v2, Landroid/media/DeniedByServerException;

    .line 604
    .line 605
    if-eqz v5, :cond_21

    .line 606
    .line 607
    new-instance v5, LE/t;

    .line 608
    .line 609
    const/16 v2, 0x1d

    .line 610
    .line 611
    invoke-direct {v5, v2, v13}, LE/t;-><init>(II)V

    .line 612
    .line 613
    .line 614
    goto/16 :goto_c

    .line 615
    .line 616
    :cond_21
    instance-of v5, v2, Lg0/i;

    .line 617
    .line 618
    if-eqz v5, :cond_22

    .line 619
    .line 620
    new-instance v5, LE/t;

    .line 621
    .line 622
    invoke-direct {v5, v9, v13}, LE/t;-><init>(II)V

    .line 623
    .line 624
    .line 625
    goto/16 :goto_c

    .line 626
    .line 627
    :cond_22
    instance-of v2, v2, Lg0/a;

    .line 628
    .line 629
    if-eqz v2, :cond_23

    .line 630
    .line 631
    new-instance v5, LE/t;

    .line 632
    .line 633
    const/16 v10, 0x1c

    .line 634
    .line 635
    invoke-direct {v5, v10, v13}, LE/t;-><init>(II)V

    .line 636
    .line 637
    .line 638
    goto/16 :goto_c

    .line 639
    .line 640
    :cond_23
    new-instance v5, LE/t;

    .line 641
    .line 642
    const/16 v2, 0x1e

    .line 643
    .line 644
    invoke-direct {v5, v2, v13}, LE/t;-><init>(II)V

    .line 645
    .line 646
    .line 647
    goto/16 :goto_c

    .line 648
    .line 649
    :cond_24
    instance-of v2, v8, La0/p;

    .line 650
    .line 651
    if-eqz v2, :cond_26

    .line 652
    .line 653
    invoke-virtual {v8}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 654
    .line 655
    .line 656
    move-result-object v2

    .line 657
    instance-of v2, v2, Ljava/io/FileNotFoundException;

    .line 658
    .line 659
    if-eqz v2, :cond_26

    .line 660
    .line 661
    invoke-virtual {v8}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 662
    .line 663
    .line 664
    move-result-object v2

    .line 665
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 666
    .line 667
    .line 668
    invoke-virtual {v2}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 669
    .line 670
    .line 671
    move-result-object v2

    .line 672
    instance-of v5, v2, Landroid/system/ErrnoException;

    .line 673
    .line 674
    if-eqz v5, :cond_25

    .line 675
    .line 676
    check-cast v2, Landroid/system/ErrnoException;

    .line 677
    .line 678
    iget v2, v2, Landroid/system/ErrnoException;->errno:I

    .line 679
    .line 680
    sget v5, Landroid/system/OsConstants;->EACCES:I

    .line 681
    .line 682
    if-ne v2, v5, :cond_25

    .line 683
    .line 684
    new-instance v5, LE/t;

    .line 685
    .line 686
    const/16 v2, 0x20

    .line 687
    .line 688
    invoke-direct {v5, v2, v13}, LE/t;-><init>(II)V

    .line 689
    .line 690
    .line 691
    goto/16 :goto_c

    .line 692
    .line 693
    :cond_25
    new-instance v5, LE/t;

    .line 694
    .line 695
    const/16 v2, 0x1f

    .line 696
    .line 697
    invoke-direct {v5, v2, v13}, LE/t;-><init>(II)V

    .line 698
    .line 699
    .line 700
    goto/16 :goto_c

    .line 701
    .line 702
    :cond_26
    new-instance v5, LE/t;

    .line 703
    .line 704
    const/16 v7, 0x9

    .line 705
    .line 706
    invoke-direct {v5, v7, v13}, LE/t;-><init>(II)V

    .line 707
    .line 708
    .line 709
    goto/16 :goto_c

    .line 710
    .line 711
    :goto_10
    iget-object v5, v11, Le0/j;->a:Landroid/content/Context;

    .line 712
    .line 713
    invoke-static {v5}, LY/p;->c(Landroid/content/Context;)LY/p;

    .line 714
    .line 715
    .line 716
    move-result-object v5

    .line 717
    invoke-virtual {v5}, LY/p;->d()I

    .line 718
    .line 719
    .line 720
    move-result v5

    .line 721
    const/4 v6, 0x1

    .line 722
    if-ne v5, v6, :cond_27

    .line 723
    .line 724
    new-instance v5, LE/t;

    .line 725
    .line 726
    const/4 v2, 0x3

    .line 727
    invoke-direct {v5, v2, v13}, LE/t;-><init>(II)V

    .line 728
    .line 729
    .line 730
    goto/16 :goto_c

    .line 731
    .line 732
    :cond_27
    invoke-virtual {v8}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 733
    .line 734
    .line 735
    move-result-object v5

    .line 736
    instance-of v6, v5, Ljava/net/UnknownHostException;

    .line 737
    .line 738
    if-eqz v6, :cond_28

    .line 739
    .line 740
    new-instance v5, LE/t;

    .line 741
    .line 742
    const/4 v9, 0x6

    .line 743
    invoke-direct {v5, v9, v13}, LE/t;-><init>(II)V

    .line 744
    .line 745
    .line 746
    goto/16 :goto_c

    .line 747
    .line 748
    :cond_28
    const/4 v9, 0x6

    .line 749
    instance-of v5, v5, Ljava/net/SocketTimeoutException;

    .line 750
    .line 751
    if-eqz v5, :cond_29

    .line 752
    .line 753
    new-instance v5, LE/t;

    .line 754
    .line 755
    const/4 v10, 0x7

    .line 756
    invoke-direct {v5, v10, v13}, LE/t;-><init>(II)V

    .line 757
    .line 758
    .line 759
    goto/16 :goto_c

    .line 760
    .line 761
    :cond_29
    const/4 v10, 0x7

    .line 762
    if-eqz v2, :cond_2a

    .line 763
    .line 764
    check-cast v8, La0/s;

    .line 765
    .line 766
    iget v2, v8, La0/s;->i:I

    .line 767
    .line 768
    const/4 v5, 0x1

    .line 769
    if-ne v2, v5, :cond_2a

    .line 770
    .line 771
    new-instance v5, LE/t;

    .line 772
    .line 773
    const/4 v2, 0x4

    .line 774
    invoke-direct {v5, v2, v13}, LE/t;-><init>(II)V

    .line 775
    .line 776
    .line 777
    goto/16 :goto_c

    .line 778
    .line 779
    :cond_2a
    const/4 v2, 0x4

    .line 780
    new-instance v5, LE/t;

    .line 781
    .line 782
    const/16 v8, 0x8

    .line 783
    .line 784
    invoke-direct {v5, v8, v13}, LE/t;-><init>(II)V

    .line 785
    .line 786
    .line 787
    goto/16 :goto_c

    .line 788
    .line 789
    :goto_11
    new-instance v5, LE/t;

    .line 790
    .line 791
    if-eqz v6, :cond_2b

    .line 792
    .line 793
    const/16 v6, 0xa

    .line 794
    .line 795
    goto :goto_12

    .line 796
    :cond_2b
    const/16 v6, 0xb

    .line 797
    .line 798
    :goto_12
    invoke-direct {v5, v6, v13}, LE/t;-><init>(II)V

    .line 799
    .line 800
    .line 801
    goto/16 :goto_c

    .line 802
    .line 803
    :cond_2c
    const/16 v2, 0x1b

    .line 804
    .line 805
    const/16 v6, 0x18

    .line 806
    .line 807
    const/16 v10, 0x1c

    .line 808
    .line 809
    const/16 v21, 0x6

    .line 810
    .line 811
    const/16 v22, 0x8

    .line 812
    .line 813
    const/16 v23, 0x7

    .line 814
    .line 815
    const/16 v24, 0x9

    .line 816
    .line 817
    const/16 v28, 0x4

    .line 818
    .line 819
    if-eqz v7, :cond_2e

    .line 820
    .line 821
    if-eqz v5, :cond_2d

    .line 822
    .line 823
    const/4 v2, 0x1

    .line 824
    if-ne v5, v2, :cond_2e

    .line 825
    .line 826
    :cond_2d
    new-instance v5, LE/t;

    .line 827
    .line 828
    const/16 v2, 0x23

    .line 829
    .line 830
    invoke-direct {v5, v2, v13}, LE/t;-><init>(II)V

    .line 831
    .line 832
    .line 833
    :goto_13
    const/16 v9, 0xd

    .line 834
    .line 835
    goto/16 :goto_16

    .line 836
    .line 837
    :cond_2e
    if-eqz v7, :cond_2f

    .line 838
    .line 839
    const/4 v2, 0x3

    .line 840
    if-ne v5, v2, :cond_2f

    .line 841
    .line 842
    new-instance v5, LE/t;

    .line 843
    .line 844
    const/16 v2, 0xf

    .line 845
    .line 846
    invoke-direct {v5, v2, v13}, LE/t;-><init>(II)V

    .line 847
    .line 848
    .line 849
    goto :goto_13

    .line 850
    :cond_2f
    if-eqz v7, :cond_30

    .line 851
    .line 852
    const/4 v2, 0x2

    .line 853
    if-ne v5, v2, :cond_30

    .line 854
    .line 855
    new-instance v5, LE/t;

    .line 856
    .line 857
    invoke-direct {v5, v9, v13}, LE/t;-><init>(II)V

    .line 858
    .line 859
    .line 860
    goto :goto_13

    .line 861
    :cond_30
    instance-of v2, v8, Lk0/q;

    .line 862
    .line 863
    if-eqz v2, :cond_31

    .line 864
    .line 865
    check-cast v8, Lk0/q;

    .line 866
    .line 867
    iget-object v2, v8, Lk0/q;->j:Ljava/lang/String;

    .line 868
    .line 869
    invoke-static {v2}, LY/x;->u(Ljava/lang/String;)I

    .line 870
    .line 871
    .line 872
    move-result v2

    .line 873
    new-instance v5, LE/t;

    .line 874
    .line 875
    const/16 v9, 0xd

    .line 876
    .line 877
    invoke-direct {v5, v9, v2}, LE/t;-><init>(II)V

    .line 878
    .line 879
    .line 880
    goto/16 :goto_16

    .line 881
    .line 882
    :cond_31
    const/16 v9, 0xd

    .line 883
    .line 884
    instance-of v2, v8, Lk0/n;

    .line 885
    .line 886
    const/16 v5, 0xe

    .line 887
    .line 888
    if-eqz v2, :cond_32

    .line 889
    .line 890
    check-cast v8, Lk0/n;

    .line 891
    .line 892
    new-instance v2, LE/t;

    .line 893
    .line 894
    iget v6, v8, Lk0/n;->g:I

    .line 895
    .line 896
    invoke-direct {v2, v5, v6}, LE/t;-><init>(II)V

    .line 897
    .line 898
    .line 899
    :goto_14
    move-object v5, v2

    .line 900
    goto :goto_16

    .line 901
    :cond_32
    instance-of v2, v8, Ljava/lang/OutOfMemoryError;

    .line 902
    .line 903
    if-eqz v2, :cond_33

    .line 904
    .line 905
    new-instance v2, LE/t;

    .line 906
    .line 907
    invoke-direct {v2, v5, v13}, LE/t;-><init>(II)V

    .line 908
    .line 909
    .line 910
    goto :goto_14

    .line 911
    :cond_33
    instance-of v2, v8, Lf0/l;

    .line 912
    .line 913
    if-eqz v2, :cond_34

    .line 914
    .line 915
    check-cast v8, Lf0/l;

    .line 916
    .line 917
    new-instance v5, LE/t;

    .line 918
    .line 919
    const/16 v2, 0x11

    .line 920
    .line 921
    iget v6, v8, Lf0/l;->g:I

    .line 922
    .line 923
    invoke-direct {v5, v2, v6}, LE/t;-><init>(II)V

    .line 924
    .line 925
    .line 926
    goto :goto_16

    .line 927
    :cond_34
    instance-of v2, v8, Lf0/n;

    .line 928
    .line 929
    if-eqz v2, :cond_35

    .line 930
    .line 931
    check-cast v8, Lf0/n;

    .line 932
    .line 933
    new-instance v5, LE/t;

    .line 934
    .line 935
    const/16 v2, 0x12

    .line 936
    .line 937
    iget v6, v8, Lf0/n;->g:I

    .line 938
    .line 939
    invoke-direct {v5, v2, v6}, LE/t;-><init>(II)V

    .line 940
    .line 941
    .line 942
    goto :goto_16

    .line 943
    :cond_35
    instance-of v2, v8, Landroid/media/MediaCodec$CryptoException;

    .line 944
    .line 945
    if-eqz v2, :cond_36

    .line 946
    .line 947
    check-cast v8, Landroid/media/MediaCodec$CryptoException;

    .line 948
    .line 949
    invoke-virtual {v8}, Landroid/media/MediaCodec$CryptoException;->getErrorCode()I

    .line 950
    .line 951
    .line 952
    move-result v2

    .line 953
    invoke-static {v2}, LY/x;->t(I)I

    .line 954
    .line 955
    .line 956
    move-result v5

    .line 957
    packed-switch v5, :pswitch_data_1

    .line 958
    .line 959
    .line 960
    const/16 v6, 0x1b

    .line 961
    .line 962
    goto :goto_15

    .line 963
    :pswitch_4
    const/16 v6, 0x1a

    .line 964
    .line 965
    goto :goto_15

    .line 966
    :pswitch_5
    const/16 v6, 0x19

    .line 967
    .line 968
    goto :goto_15

    .line 969
    :pswitch_6
    const/16 v6, 0x1c

    .line 970
    .line 971
    :goto_15
    :pswitch_7
    new-instance v5, LE/t;

    .line 972
    .line 973
    invoke-direct {v5, v6, v2}, LE/t;-><init>(II)V

    .line 974
    .line 975
    .line 976
    goto :goto_16

    .line 977
    :cond_36
    new-instance v5, LE/t;

    .line 978
    .line 979
    const/16 v2, 0x16

    .line 980
    .line 981
    invoke-direct {v5, v2, v13}, LE/t;-><init>(II)V

    .line 982
    .line 983
    .line 984
    :goto_16
    iget-object v2, v11, Le0/j;->c:Landroid/media/metrics/PlaybackSession;

    .line 985
    .line 986
    invoke-static {}, Le0/h;->d()Landroid/media/metrics/PlaybackErrorEvent$Builder;

    .line 987
    .line 988
    .line 989
    move-result-object v6

    .line 990
    iget-wide v7, v11, Le0/j;->d:J

    .line 991
    .line 992
    sub-long v7, v15, v7

    .line 993
    .line 994
    invoke-static {v6, v7, v8}, Le0/h;->f(Landroid/media/metrics/PlaybackErrorEvent$Builder;J)Landroid/media/metrics/PlaybackErrorEvent$Builder;

    .line 995
    .line 996
    .line 997
    move-result-object v6

    .line 998
    iget v7, v5, LE/t;->a:I

    .line 999
    .line 1000
    invoke-static {v6, v7}, Le0/h;->e(Landroid/media/metrics/PlaybackErrorEvent$Builder;I)Landroid/media/metrics/PlaybackErrorEvent$Builder;

    .line 1001
    .line 1002
    .line 1003
    move-result-object v6

    .line 1004
    iget v5, v5, LE/t;->b:I

    .line 1005
    .line 1006
    invoke-static {v6, v5}, Le0/h;->w(Landroid/media/metrics/PlaybackErrorEvent$Builder;I)Landroid/media/metrics/PlaybackErrorEvent$Builder;

    .line 1007
    .line 1008
    .line 1009
    move-result-object v5

    .line 1010
    invoke-static {v5, v3}, Le0/h;->g(Landroid/media/metrics/PlaybackErrorEvent$Builder;LV/H;)Landroid/media/metrics/PlaybackErrorEvent$Builder;

    .line 1011
    .line 1012
    .line 1013
    move-result-object v3

    .line 1014
    invoke-static {v3}, Le0/h;->h(Landroid/media/metrics/PlaybackErrorEvent$Builder;)Landroid/media/metrics/PlaybackErrorEvent;

    .line 1015
    .line 1016
    .line 1017
    move-result-object v3

    .line 1018
    invoke-static {v2, v3}, Le0/h;->t(Landroid/media/metrics/PlaybackSession;Landroid/media/metrics/PlaybackErrorEvent;)V

    .line 1019
    .line 1020
    .line 1021
    const/4 v2, 0x1

    .line 1022
    iput-boolean v2, v11, Le0/j;->A:Z

    .line 1023
    .line 1024
    const/4 v3, 0x0

    .line 1025
    iput-object v3, v11, Le0/j;->n:LV/H;

    .line 1026
    .line 1027
    :goto_17
    iget-object v3, v0, LV/m;->a:Landroid/util/SparseBooleanArray;

    .line 1028
    .line 1029
    const/4 v10, 0x2

    .line 1030
    invoke-virtual {v3, v10}, Landroid/util/SparseBooleanArray;->get(I)Z

    .line 1031
    .line 1032
    .line 1033
    move-result v3

    .line 1034
    if-eqz v3, :cond_37

    .line 1035
    .line 1036
    move-object v3, v4

    .line 1037
    check-cast v3, Ld0/D;

    .line 1038
    .line 1039
    invoke-virtual {v3}, Ld0/D;->C()LV/a0;

    .line 1040
    .line 1041
    .line 1042
    move-result-object v3

    .line 1043
    invoke-virtual {v3, v10}, LV/a0;->a(I)Z

    .line 1044
    .line 1045
    .line 1046
    move-result v5

    .line 1047
    invoke-virtual {v3, v2}, LV/a0;->a(I)Z

    .line 1048
    .line 1049
    .line 1050
    move-result v19

    .line 1051
    const/4 v2, 0x3

    .line 1052
    invoke-virtual {v3, v2}, LV/a0;->a(I)Z

    .line 1053
    .line 1054
    .line 1055
    move-result v3

    .line 1056
    if-nez v5, :cond_38

    .line 1057
    .line 1058
    if-nez v19, :cond_38

    .line 1059
    .line 1060
    if-eqz v3, :cond_37

    .line 1061
    .line 1062
    goto :goto_18

    .line 1063
    :cond_37
    const/4 v2, 0x2

    .line 1064
    const/4 v14, 0x0

    .line 1065
    const/16 v18, 0xd

    .line 1066
    .line 1067
    const/16 v20, 0x7

    .line 1068
    .line 1069
    goto/16 :goto_1e

    .line 1070
    .line 1071
    :cond_38
    :goto_18
    if-nez v5, :cond_3b

    .line 1072
    .line 1073
    iget-object v5, v11, Le0/j;->r:LV/o;

    .line 1074
    .line 1075
    sget v6, LY/x;->a:I

    .line 1076
    .line 1077
    const/4 v7, 0x0

    .line 1078
    invoke-static {v5, v7}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1079
    .line 1080
    .line 1081
    move-result v5

    .line 1082
    if-eqz v5, :cond_39

    .line 1083
    .line 1084
    move-object/from16 v25, v7

    .line 1085
    .line 1086
    const/4 v2, 0x2

    .line 1087
    const/16 v14, 0xa

    .line 1088
    .line 1089
    const/16 v18, 0xd

    .line 1090
    .line 1091
    const/16 v20, 0x7

    .line 1092
    .line 1093
    goto :goto_1a

    .line 1094
    :cond_39
    iget-object v5, v11, Le0/j;->r:LV/o;

    .line 1095
    .line 1096
    if-nez v5, :cond_3a

    .line 1097
    .line 1098
    const/16 v17, 0x1

    .line 1099
    .line 1100
    goto :goto_19

    .line 1101
    :cond_3a
    const/16 v17, 0x0

    .line 1102
    .line 1103
    :goto_19
    iput-object v7, v11, Le0/j;->r:LV/o;

    .line 1104
    .line 1105
    const/4 v6, 0x1

    .line 1106
    const/16 v20, 0x7

    .line 1107
    .line 1108
    move-object v5, v11

    .line 1109
    move-wide v7, v15

    .line 1110
    const/16 v14, 0xa

    .line 1111
    .line 1112
    const/16 v18, 0xd

    .line 1113
    .line 1114
    const/16 v25, 0x0

    .line 1115
    .line 1116
    move-object/from16 v9, v25

    .line 1117
    .line 1118
    const/4 v2, 0x2

    .line 1119
    move/from16 v10, v17

    .line 1120
    .line 1121
    invoke-virtual/range {v5 .. v10}, Le0/j;->e(IJLV/o;I)V

    .line 1122
    .line 1123
    .line 1124
    goto :goto_1a

    .line 1125
    :cond_3b
    const/4 v2, 0x2

    .line 1126
    const/16 v14, 0xa

    .line 1127
    .line 1128
    const/16 v18, 0xd

    .line 1129
    .line 1130
    const/16 v20, 0x7

    .line 1131
    .line 1132
    const/16 v25, 0x0

    .line 1133
    .line 1134
    :goto_1a
    if-nez v19, :cond_3e

    .line 1135
    .line 1136
    iget-object v5, v11, Le0/j;->s:LV/o;

    .line 1137
    .line 1138
    sget v6, LY/x;->a:I

    .line 1139
    .line 1140
    move-object/from16 v10, v25

    .line 1141
    .line 1142
    invoke-static {v5, v10}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1143
    .line 1144
    .line 1145
    move-result v5

    .line 1146
    if-eqz v5, :cond_3c

    .line 1147
    .line 1148
    move-object v14, v10

    .line 1149
    goto :goto_1c

    .line 1150
    :cond_3c
    iget-object v5, v11, Le0/j;->s:LV/o;

    .line 1151
    .line 1152
    if-nez v5, :cond_3d

    .line 1153
    .line 1154
    const/16 v17, 0x1

    .line 1155
    .line 1156
    goto :goto_1b

    .line 1157
    :cond_3d
    const/16 v17, 0x0

    .line 1158
    .line 1159
    :goto_1b
    iput-object v10, v11, Le0/j;->s:LV/o;

    .line 1160
    .line 1161
    const/4 v6, 0x0

    .line 1162
    move-object v5, v11

    .line 1163
    move-wide v7, v15

    .line 1164
    move-object v9, v10

    .line 1165
    move-object v14, v10

    .line 1166
    move/from16 v10, v17

    .line 1167
    .line 1168
    invoke-virtual/range {v5 .. v10}, Le0/j;->e(IJLV/o;I)V

    .line 1169
    .line 1170
    .line 1171
    goto :goto_1c

    .line 1172
    :cond_3e
    move-object/from16 v14, v25

    .line 1173
    .line 1174
    :goto_1c
    if-nez v3, :cond_41

    .line 1175
    .line 1176
    iget-object v3, v11, Le0/j;->t:LV/o;

    .line 1177
    .line 1178
    sget v5, LY/x;->a:I

    .line 1179
    .line 1180
    invoke-static {v3, v14}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1181
    .line 1182
    .line 1183
    move-result v3

    .line 1184
    if-eqz v3, :cond_3f

    .line 1185
    .line 1186
    goto :goto_1e

    .line 1187
    :cond_3f
    iget-object v3, v11, Le0/j;->t:LV/o;

    .line 1188
    .line 1189
    if-nez v3, :cond_40

    .line 1190
    .line 1191
    const/4 v10, 0x1

    .line 1192
    goto :goto_1d

    .line 1193
    :cond_40
    const/4 v10, 0x0

    .line 1194
    :goto_1d
    iput-object v14, v11, Le0/j;->t:LV/o;

    .line 1195
    .line 1196
    const/4 v6, 0x2

    .line 1197
    move-object v5, v11

    .line 1198
    move-wide v7, v15

    .line 1199
    move-object v9, v14

    .line 1200
    invoke-virtual/range {v5 .. v10}, Le0/j;->e(IJLV/o;I)V

    .line 1201
    .line 1202
    .line 1203
    :cond_41
    :goto_1e
    iget-object v3, v11, Le0/j;->o:LA0/b;

    .line 1204
    .line 1205
    invoke-virtual {v11, v3}, Le0/j;->a(LA0/b;)Z

    .line 1206
    .line 1207
    .line 1208
    move-result v3

    .line 1209
    if-eqz v3, :cond_44

    .line 1210
    .line 1211
    iget-object v3, v11, Le0/j;->o:LA0/b;

    .line 1212
    .line 1213
    iget-object v5, v3, LA0/b;->i:Ljava/lang/Object;

    .line 1214
    .line 1215
    move-object v9, v5

    .line 1216
    check-cast v9, LV/o;

    .line 1217
    .line 1218
    iget v5, v9, LV/o;->v:I

    .line 1219
    .line 1220
    const/4 v6, -0x1

    .line 1221
    if-eq v5, v6, :cond_44

    .line 1222
    .line 1223
    iget v3, v3, LA0/b;->h:I

    .line 1224
    .line 1225
    iget-object v5, v11, Le0/j;->r:LV/o;

    .line 1226
    .line 1227
    sget v6, LY/x;->a:I

    .line 1228
    .line 1229
    invoke-static {v5, v9}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1230
    .line 1231
    .line 1232
    move-result v5

    .line 1233
    if-eqz v5, :cond_42

    .line 1234
    .line 1235
    goto :goto_20

    .line 1236
    :cond_42
    iget-object v5, v11, Le0/j;->r:LV/o;

    .line 1237
    .line 1238
    if-nez v5, :cond_43

    .line 1239
    .line 1240
    if-nez v3, :cond_43

    .line 1241
    .line 1242
    const/4 v10, 0x1

    .line 1243
    goto :goto_1f

    .line 1244
    :cond_43
    move v10, v3

    .line 1245
    :goto_1f
    iput-object v9, v11, Le0/j;->r:LV/o;

    .line 1246
    .line 1247
    const/4 v6, 0x1

    .line 1248
    move-object v5, v11

    .line 1249
    move-wide v7, v15

    .line 1250
    invoke-virtual/range {v5 .. v10}, Le0/j;->e(IJLV/o;I)V

    .line 1251
    .line 1252
    .line 1253
    :goto_20
    iput-object v14, v11, Le0/j;->o:LA0/b;

    .line 1254
    .line 1255
    :cond_44
    iget-object v3, v11, Le0/j;->p:LA0/b;

    .line 1256
    .line 1257
    invoke-virtual {v11, v3}, Le0/j;->a(LA0/b;)Z

    .line 1258
    .line 1259
    .line 1260
    move-result v3

    .line 1261
    if-eqz v3, :cond_47

    .line 1262
    .line 1263
    iget-object v3, v11, Le0/j;->p:LA0/b;

    .line 1264
    .line 1265
    iget-object v5, v3, LA0/b;->i:Ljava/lang/Object;

    .line 1266
    .line 1267
    move-object v9, v5

    .line 1268
    check-cast v9, LV/o;

    .line 1269
    .line 1270
    iget v3, v3, LA0/b;->h:I

    .line 1271
    .line 1272
    iget-object v5, v11, Le0/j;->s:LV/o;

    .line 1273
    .line 1274
    sget v6, LY/x;->a:I

    .line 1275
    .line 1276
    invoke-static {v5, v9}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1277
    .line 1278
    .line 1279
    move-result v5

    .line 1280
    if-eqz v5, :cond_45

    .line 1281
    .line 1282
    goto :goto_22

    .line 1283
    :cond_45
    iget-object v5, v11, Le0/j;->s:LV/o;

    .line 1284
    .line 1285
    if-nez v5, :cond_46

    .line 1286
    .line 1287
    if-nez v3, :cond_46

    .line 1288
    .line 1289
    const/4 v10, 0x1

    .line 1290
    goto :goto_21

    .line 1291
    :cond_46
    move v10, v3

    .line 1292
    :goto_21
    iput-object v9, v11, Le0/j;->s:LV/o;

    .line 1293
    .line 1294
    const/4 v6, 0x0

    .line 1295
    move-object v5, v11

    .line 1296
    move-wide v7, v15

    .line 1297
    invoke-virtual/range {v5 .. v10}, Le0/j;->e(IJLV/o;I)V

    .line 1298
    .line 1299
    .line 1300
    :goto_22
    iput-object v14, v11, Le0/j;->p:LA0/b;

    .line 1301
    .line 1302
    :cond_47
    iget-object v3, v11, Le0/j;->q:LA0/b;

    .line 1303
    .line 1304
    invoke-virtual {v11, v3}, Le0/j;->a(LA0/b;)Z

    .line 1305
    .line 1306
    .line 1307
    move-result v3

    .line 1308
    if-eqz v3, :cond_4a

    .line 1309
    .line 1310
    iget-object v3, v11, Le0/j;->q:LA0/b;

    .line 1311
    .line 1312
    iget-object v5, v3, LA0/b;->i:Ljava/lang/Object;

    .line 1313
    .line 1314
    move-object v9, v5

    .line 1315
    check-cast v9, LV/o;

    .line 1316
    .line 1317
    iget v3, v3, LA0/b;->h:I

    .line 1318
    .line 1319
    iget-object v5, v11, Le0/j;->t:LV/o;

    .line 1320
    .line 1321
    sget v6, LY/x;->a:I

    .line 1322
    .line 1323
    invoke-static {v5, v9}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1324
    .line 1325
    .line 1326
    move-result v5

    .line 1327
    if-eqz v5, :cond_48

    .line 1328
    .line 1329
    goto :goto_24

    .line 1330
    :cond_48
    iget-object v5, v11, Le0/j;->t:LV/o;

    .line 1331
    .line 1332
    if-nez v5, :cond_49

    .line 1333
    .line 1334
    if-nez v3, :cond_49

    .line 1335
    .line 1336
    const/4 v10, 0x1

    .line 1337
    goto :goto_23

    .line 1338
    :cond_49
    move v10, v3

    .line 1339
    :goto_23
    iput-object v9, v11, Le0/j;->t:LV/o;

    .line 1340
    .line 1341
    const/4 v6, 0x2

    .line 1342
    move-object v5, v11

    .line 1343
    move-wide v7, v15

    .line 1344
    invoke-virtual/range {v5 .. v10}, Le0/j;->e(IJLV/o;I)V

    .line 1345
    .line 1346
    .line 1347
    :goto_24
    iput-object v14, v11, Le0/j;->q:LA0/b;

    .line 1348
    .line 1349
    :cond_4a
    iget-object v3, v11, Le0/j;->a:Landroid/content/Context;

    .line 1350
    .line 1351
    invoke-static {v3}, LY/p;->c(Landroid/content/Context;)LY/p;

    .line 1352
    .line 1353
    .line 1354
    move-result-object v3

    .line 1355
    invoke-virtual {v3}, LY/p;->d()I

    .line 1356
    .line 1357
    .line 1358
    move-result v3

    .line 1359
    packed-switch v3, :pswitch_data_2

    .line 1360
    .line 1361
    .line 1362
    :pswitch_8
    const/4 v10, 0x1

    .line 1363
    goto :goto_25

    .line 1364
    :pswitch_9
    const/4 v10, 0x7

    .line 1365
    goto :goto_25

    .line 1366
    :pswitch_a
    const/16 v10, 0x8

    .line 1367
    .line 1368
    goto :goto_25

    .line 1369
    :pswitch_b
    const/4 v10, 0x3

    .line 1370
    goto :goto_25

    .line 1371
    :pswitch_c
    const/4 v10, 0x6

    .line 1372
    goto :goto_25

    .line 1373
    :pswitch_d
    const/4 v10, 0x5

    .line 1374
    goto :goto_25

    .line 1375
    :pswitch_e
    const/4 v10, 0x4

    .line 1376
    goto :goto_25

    .line 1377
    :pswitch_f
    const/4 v10, 0x2

    .line 1378
    goto :goto_25

    .line 1379
    :pswitch_10
    const/16 v10, 0x9

    .line 1380
    .line 1381
    goto :goto_25

    .line 1382
    :pswitch_11
    const/4 v10, 0x0

    .line 1383
    :goto_25
    iget v3, v11, Le0/j;->m:I

    .line 1384
    .line 1385
    if-eq v10, v3, :cond_4b

    .line 1386
    .line 1387
    iput v10, v11, Le0/j;->m:I

    .line 1388
    .line 1389
    iget-object v3, v11, Le0/j;->c:Landroid/media/metrics/PlaybackSession;

    .line 1390
    .line 1391
    invoke-static {}, Le0/h;->b()Landroid/media/metrics/NetworkEvent$Builder;

    .line 1392
    .line 1393
    .line 1394
    move-result-object v5

    .line 1395
    invoke-static {v5, v10}, LE/c;->f(Landroid/media/metrics/NetworkEvent$Builder;I)Landroid/media/metrics/NetworkEvent$Builder;

    .line 1396
    .line 1397
    .line 1398
    move-result-object v5

    .line 1399
    iget-wide v6, v11, Le0/j;->d:J

    .line 1400
    .line 1401
    sub-long v6, v15, v6

    .line 1402
    .line 1403
    invoke-static {v5, v6, v7}, LE/c;->g(Landroid/media/metrics/NetworkEvent$Builder;J)Landroid/media/metrics/NetworkEvent$Builder;

    .line 1404
    .line 1405
    .line 1406
    move-result-object v5

    .line 1407
    invoke-static {v5}, Le0/h;->c(Landroid/media/metrics/NetworkEvent$Builder;)Landroid/media/metrics/NetworkEvent;

    .line 1408
    .line 1409
    .line 1410
    move-result-object v5

    .line 1411
    invoke-static {v3, v5}, Le0/h;->s(Landroid/media/metrics/PlaybackSession;Landroid/media/metrics/NetworkEvent;)V

    .line 1412
    .line 1413
    .line 1414
    :cond_4b
    check-cast v4, Ld0/D;

    .line 1415
    .line 1416
    invoke-virtual {v4}, Ld0/D;->G()I

    .line 1417
    .line 1418
    .line 1419
    move-result v3

    .line 1420
    if-eq v3, v2, :cond_4c

    .line 1421
    .line 1422
    iput-boolean v13, v11, Le0/j;->u:Z

    .line 1423
    .line 1424
    :cond_4c
    invoke-virtual {v4}, Ld0/D;->d0()V

    .line 1425
    .line 1426
    .line 1427
    iget-object v3, v4, Ld0/D;->g0:Ld0/a0;

    .line 1428
    .line 1429
    iget-object v3, v3, Ld0/a0;->f:Ld0/n;

    .line 1430
    .line 1431
    if-nez v3, :cond_4d

    .line 1432
    .line 1433
    iput-boolean v13, v11, Le0/j;->w:Z

    .line 1434
    .line 1435
    const/16 v5, 0xa

    .line 1436
    .line 1437
    goto :goto_26

    .line 1438
    :cond_4d
    iget-object v3, v0, LV/m;->a:Landroid/util/SparseBooleanArray;

    .line 1439
    .line 1440
    const/16 v5, 0xa

    .line 1441
    .line 1442
    invoke-virtual {v3, v5}, Landroid/util/SparseBooleanArray;->get(I)Z

    .line 1443
    .line 1444
    .line 1445
    move-result v3

    .line 1446
    if-eqz v3, :cond_4e

    .line 1447
    .line 1448
    const/4 v3, 0x1

    .line 1449
    iput-boolean v3, v11, Le0/j;->w:Z

    .line 1450
    .line 1451
    :cond_4e
    :goto_26
    invoke-virtual {v4}, Ld0/D;->G()I

    .line 1452
    .line 1453
    .line 1454
    move-result v3

    .line 1455
    iget-boolean v6, v11, Le0/j;->u:Z

    .line 1456
    .line 1457
    if-eqz v6, :cond_4f

    .line 1458
    .line 1459
    const/4 v2, 0x1

    .line 1460
    const/4 v14, 0x5

    .line 1461
    goto/16 :goto_29

    .line 1462
    .line 1463
    :cond_4f
    iget-boolean v6, v11, Le0/j;->w:Z

    .line 1464
    .line 1465
    if-eqz v6, :cond_50

    .line 1466
    .line 1467
    const/4 v2, 0x1

    .line 1468
    const/16 v14, 0xd

    .line 1469
    .line 1470
    goto :goto_29

    .line 1471
    :cond_50
    const/4 v6, 0x4

    .line 1472
    if-ne v3, v6, :cond_51

    .line 1473
    .line 1474
    const/4 v2, 0x1

    .line 1475
    const/16 v14, 0xb

    .line 1476
    .line 1477
    goto :goto_29

    .line 1478
    :cond_51
    const/16 v14, 0xc

    .line 1479
    .line 1480
    if-ne v3, v2, :cond_56

    .line 1481
    .line 1482
    iget v3, v11, Le0/j;->l:I

    .line 1483
    .line 1484
    if-eqz v3, :cond_55

    .line 1485
    .line 1486
    if-eq v3, v2, :cond_55

    .line 1487
    .line 1488
    if-ne v3, v14, :cond_52

    .line 1489
    .line 1490
    goto :goto_28

    .line 1491
    :cond_52
    invoke-virtual {v4}, Ld0/D;->F()Z

    .line 1492
    .line 1493
    .line 1494
    move-result v2

    .line 1495
    if-nez v2, :cond_53

    .line 1496
    .line 1497
    const/4 v2, 0x1

    .line 1498
    const/4 v14, 0x7

    .line 1499
    goto :goto_29

    .line 1500
    :cond_53
    invoke-virtual {v4}, Ld0/D;->d0()V

    .line 1501
    .line 1502
    .line 1503
    iget-object v2, v4, Ld0/D;->g0:Ld0/a0;

    .line 1504
    .line 1505
    iget v2, v2, Ld0/a0;->n:I

    .line 1506
    .line 1507
    if-eqz v2, :cond_54

    .line 1508
    .line 1509
    const/16 v14, 0xa

    .line 1510
    .line 1511
    goto :goto_27

    .line 1512
    :cond_54
    const/4 v14, 0x6

    .line 1513
    :goto_27
    const/4 v2, 0x1

    .line 1514
    goto :goto_29

    .line 1515
    :cond_55
    :goto_28
    const/4 v2, 0x1

    .line 1516
    const/4 v14, 0x2

    .line 1517
    goto :goto_29

    .line 1518
    :cond_56
    const/4 v2, 0x3

    .line 1519
    if-ne v3, v2, :cond_59

    .line 1520
    .line 1521
    invoke-virtual {v4}, Ld0/D;->F()Z

    .line 1522
    .line 1523
    .line 1524
    move-result v3

    .line 1525
    if-nez v3, :cond_57

    .line 1526
    .line 1527
    const/4 v2, 0x1

    .line 1528
    const/4 v14, 0x4

    .line 1529
    goto :goto_29

    .line 1530
    :cond_57
    invoke-virtual {v4}, Ld0/D;->d0()V

    .line 1531
    .line 1532
    .line 1533
    iget-object v3, v4, Ld0/D;->g0:Ld0/a0;

    .line 1534
    .line 1535
    iget v3, v3, Ld0/a0;->n:I

    .line 1536
    .line 1537
    if-eqz v3, :cond_58

    .line 1538
    .line 1539
    const/16 v14, 0x9

    .line 1540
    .line 1541
    goto :goto_27

    .line 1542
    :cond_58
    const/4 v14, 0x3

    .line 1543
    goto :goto_27

    .line 1544
    :cond_59
    const/4 v2, 0x1

    .line 1545
    if-ne v3, v2, :cond_5a

    .line 1546
    .line 1547
    iget v3, v11, Le0/j;->l:I

    .line 1548
    .line 1549
    if-eqz v3, :cond_5a

    .line 1550
    .line 1551
    goto :goto_29

    .line 1552
    :cond_5a
    iget v14, v11, Le0/j;->l:I

    .line 1553
    .line 1554
    :goto_29
    iget v3, v11, Le0/j;->l:I

    .line 1555
    .line 1556
    if-eq v3, v14, :cond_5b

    .line 1557
    .line 1558
    iput v14, v11, Le0/j;->l:I

    .line 1559
    .line 1560
    iput-boolean v2, v11, Le0/j;->A:Z

    .line 1561
    .line 1562
    iget-object v2, v11, Le0/j;->c:Landroid/media/metrics/PlaybackSession;

    .line 1563
    .line 1564
    invoke-static {}, Le0/i;->d()Landroid/media/metrics/PlaybackStateEvent$Builder;

    .line 1565
    .line 1566
    .line 1567
    move-result-object v3

    .line 1568
    iget v4, v11, Le0/j;->l:I

    .line 1569
    .line 1570
    invoke-static {v3, v4}, Le0/h;->m(Landroid/media/metrics/PlaybackStateEvent$Builder;I)Landroid/media/metrics/PlaybackStateEvent$Builder;

    .line 1571
    .line 1572
    .line 1573
    move-result-object v3

    .line 1574
    iget-wide v4, v11, Le0/j;->d:J

    .line 1575
    .line 1576
    sub-long v4, v15, v4

    .line 1577
    .line 1578
    invoke-static {v3, v4, v5}, Le0/h;->n(Landroid/media/metrics/PlaybackStateEvent$Builder;J)Landroid/media/metrics/PlaybackStateEvent$Builder;

    .line 1579
    .line 1580
    .line 1581
    move-result-object v3

    .line 1582
    invoke-static {v3}, Le0/h;->o(Landroid/media/metrics/PlaybackStateEvent$Builder;)Landroid/media/metrics/PlaybackStateEvent;

    .line 1583
    .line 1584
    .line 1585
    move-result-object v3

    .line 1586
    invoke-static {v2, v3}, Le0/h;->v(Landroid/media/metrics/PlaybackSession;Landroid/media/metrics/PlaybackStateEvent;)V

    .line 1587
    .line 1588
    .line 1589
    :cond_5b
    iget-object v0, v0, LV/m;->a:Landroid/util/SparseBooleanArray;

    .line 1590
    .line 1591
    const/16 v2, 0x404

    .line 1592
    .line 1593
    invoke-virtual {v0, v2}, Landroid/util/SparseBooleanArray;->get(I)Z

    .line 1594
    .line 1595
    .line 1596
    move-result v0

    .line 1597
    if-eqz v0, :cond_5c

    .line 1598
    .line 1599
    iget-object v0, v11, Le0/j;->b:Le0/g;

    .line 1600
    .line 1601
    invoke-virtual {v12, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 1602
    .line 1603
    .line 1604
    move-result-object v2

    .line 1605
    check-cast v2, Le0/a;

    .line 1606
    .line 1607
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1608
    .line 1609
    .line 1610
    invoke-virtual {v0, v2}, Le0/g;->b(Le0/a;)V

    .line 1611
    .line 1612
    .line 1613
    :cond_5c
    :goto_2a
    return-void

    .line 1614
    nop

    .line 1615
    :pswitch_data_0
    .packed-switch 0x1772
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    .line 1616
    .line 1617
    .line 1618
    .line 1619
    .line 1620
    .line 1621
    .line 1622
    .line 1623
    .line 1624
    .line 1625
    .line 1626
    .line 1627
    :pswitch_data_1
    .packed-switch 0x1772
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
    .end packed-switch

    .line 1628
    .line 1629
    .line 1630
    .line 1631
    .line 1632
    .line 1633
    .line 1634
    .line 1635
    .line 1636
    .line 1637
    .line 1638
    .line 1639
    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_8
        :pswitch_b
        :pswitch_8
        :pswitch_a
        :pswitch_9
    .end packed-switch
.end method

.method public e(ILV/U;[I)LG1/Y;
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v9, p2

    .line 4
    .line 5
    iget v1, v0, Le0/b;->g:I

    .line 6
    .line 7
    packed-switch v1, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    invoke-static {}, LG1/G;->h()LG1/D;

    .line 11
    .line 12
    .line 13
    move-result-object v8

    .line 14
    const/4 v1, 0x0

    .line 15
    const/4 v10, 0x0

    .line 16
    :goto_0
    iget v1, v9, LV/U;->a:I

    .line 17
    .line 18
    if-ge v10, v1, :cond_0

    .line 19
    .line 20
    new-instance v11, Lq0/l;

    .line 21
    .line 22
    aget v6, p3, v10

    .line 23
    .line 24
    iget-object v1, v0, Le0/b;->h:Ljava/lang/Object;

    .line 25
    .line 26
    move-object v5, v1

    .line 27
    check-cast v5, Lq0/j;

    .line 28
    .line 29
    iget-object v1, v0, Le0/b;->i:Ljava/lang/Object;

    .line 30
    .line 31
    move-object v7, v1

    .line 32
    check-cast v7, Ljava/lang/String;

    .line 33
    .line 34
    move-object v1, v11

    .line 35
    move/from16 v2, p1

    .line 36
    .line 37
    move-object/from16 v3, p2

    .line 38
    .line 39
    move v4, v10

    .line 40
    invoke-direct/range {v1 .. v7}, Lq0/l;-><init>(ILV/U;ILq0/j;ILjava/lang/String;)V

    .line 41
    .line 42
    .line 43
    invoke-virtual {v8, v11}, LG1/A;->a(Ljava/lang/Object;)V

    .line 44
    .line 45
    .line 46
    add-int/lit8 v10, v10, 0x1

    .line 47
    .line 48
    goto :goto_0

    .line 49
    :cond_0
    invoke-virtual {v8}, LG1/D;->g()LG1/Y;

    .line 50
    .line 51
    .line 52
    move-result-object v1

    .line 53
    return-object v1

    .line 54
    :pswitch_0
    iget-object v1, v0, Le0/b;->i:Ljava/lang/Object;

    .line 55
    .line 56
    check-cast v1, [I

    .line 57
    .line 58
    aget v10, v1, p1

    .line 59
    .line 60
    iget-object v1, v0, Le0/b;->h:Ljava/lang/Object;

    .line 61
    .line 62
    move-object v11, v1

    .line 63
    check-cast v11, Lq0/j;

    .line 64
    .line 65
    iget v1, v11, LV/Y;->e:I

    .line 66
    .line 67
    const v13, 0x7fffffff

    .line 68
    .line 69
    .line 70
    if-eq v1, v13, :cond_8

    .line 71
    .line 72
    iget v2, v11, LV/Y;->f:I

    .line 73
    .line 74
    if-ne v2, v13, :cond_1

    .line 75
    .line 76
    goto/16 :goto_6

    .line 77
    .line 78
    :cond_1
    const/4 v3, 0x0

    .line 79
    const v4, 0x7fffffff

    .line 80
    .line 81
    .line 82
    :goto_1
    iget v5, v9, LV/U;->a:I

    .line 83
    .line 84
    if-ge v3, v5, :cond_7

    .line 85
    .line 86
    iget-object v5, v9, LV/U;->d:[LV/o;

    .line 87
    .line 88
    aget-object v5, v5, v3

    .line 89
    .line 90
    iget v6, v5, LV/o;->u:I

    .line 91
    .line 92
    if-lez v6, :cond_6

    .line 93
    .line 94
    iget v7, v5, LV/o;->v:I

    .line 95
    .line 96
    if-lez v7, :cond_6

    .line 97
    .line 98
    iget-boolean v8, v11, LV/Y;->g:Z

    .line 99
    .line 100
    if-eqz v8, :cond_4

    .line 101
    .line 102
    if-le v6, v7, :cond_2

    .line 103
    .line 104
    const/4 v8, 0x1

    .line 105
    goto :goto_2

    .line 106
    :cond_2
    const/4 v8, 0x0

    .line 107
    :goto_2
    if-le v1, v2, :cond_3

    .line 108
    .line 109
    const/4 v15, 0x1

    .line 110
    goto :goto_3

    .line 111
    :cond_3
    const/4 v15, 0x0

    .line 112
    :goto_3
    if-eq v8, v15, :cond_4

    .line 113
    .line 114
    move v8, v1

    .line 115
    move v15, v2

    .line 116
    goto :goto_4

    .line 117
    :cond_4
    move v15, v1

    .line 118
    move v8, v2

    .line 119
    :goto_4
    mul-int v12, v6, v8

    .line 120
    .line 121
    mul-int v14, v7, v15

    .line 122
    .line 123
    if-lt v12, v14, :cond_5

    .line 124
    .line 125
    new-instance v8, Landroid/graphics/Point;

    .line 126
    .line 127
    invoke-static {v14, v6}, LY/x;->f(II)I

    .line 128
    .line 129
    .line 130
    move-result v6

    .line 131
    invoke-direct {v8, v15, v6}, Landroid/graphics/Point;-><init>(II)V

    .line 132
    .line 133
    .line 134
    goto :goto_5

    .line 135
    :cond_5
    new-instance v6, Landroid/graphics/Point;

    .line 136
    .line 137
    invoke-static {v12, v7}, LY/x;->f(II)I

    .line 138
    .line 139
    .line 140
    move-result v12

    .line 141
    invoke-direct {v6, v12, v8}, Landroid/graphics/Point;-><init>(II)V

    .line 142
    .line 143
    .line 144
    move-object v8, v6

    .line 145
    :goto_5
    iget v5, v5, LV/o;->u:I

    .line 146
    .line 147
    mul-int v6, v5, v7

    .line 148
    .line 149
    iget v12, v8, Landroid/graphics/Point;->x:I

    .line 150
    .line 151
    int-to-float v12, v12

    .line 152
    const v14, 0x3f7ae148    # 0.98f

    .line 153
    .line 154
    .line 155
    mul-float v12, v12, v14

    .line 156
    .line 157
    float-to-int v12, v12

    .line 158
    if-lt v5, v12, :cond_6

    .line 159
    .line 160
    iget v5, v8, Landroid/graphics/Point;->y:I

    .line 161
    .line 162
    int-to-float v5, v5

    .line 163
    mul-float v5, v5, v14

    .line 164
    .line 165
    float-to-int v5, v5

    .line 166
    if-lt v7, v5, :cond_6

    .line 167
    .line 168
    if-ge v6, v4, :cond_6

    .line 169
    .line 170
    move v4, v6

    .line 171
    :cond_6
    add-int/lit8 v3, v3, 0x1

    .line 172
    .line 173
    goto :goto_1

    .line 174
    :cond_7
    move v12, v4

    .line 175
    goto :goto_7

    .line 176
    :cond_8
    :goto_6
    const v12, 0x7fffffff

    .line 177
    .line 178
    .line 179
    :goto_7
    invoke-static {}, LG1/G;->h()LG1/D;

    .line 180
    .line 181
    .line 182
    move-result-object v14

    .line 183
    const/4 v15, 0x0

    .line 184
    :goto_8
    iget v1, v9, LV/U;->a:I

    .line 185
    .line 186
    if-ge v15, v1, :cond_b

    .line 187
    .line 188
    iget-object v1, v9, LV/U;->d:[LV/o;

    .line 189
    .line 190
    aget-object v1, v1, v15

    .line 191
    .line 192
    invoke-virtual {v1}, LV/o;->b()I

    .line 193
    .line 194
    .line 195
    move-result v1

    .line 196
    if-eq v12, v13, :cond_a

    .line 197
    .line 198
    const/4 v2, -0x1

    .line 199
    if-eq v1, v2, :cond_9

    .line 200
    .line 201
    if-gt v1, v12, :cond_9

    .line 202
    .line 203
    goto :goto_9

    .line 204
    :cond_9
    const/4 v8, 0x0

    .line 205
    goto :goto_a

    .line 206
    :cond_a
    :goto_9
    const/4 v8, 0x1

    .line 207
    :goto_a
    new-instance v7, Lq0/o;

    .line 208
    .line 209
    aget v6, p3, v15

    .line 210
    .line 211
    move-object v1, v7

    .line 212
    move/from16 v2, p1

    .line 213
    .line 214
    move-object/from16 v3, p2

    .line 215
    .line 216
    move v4, v15

    .line 217
    move-object v5, v11

    .line 218
    move-object v13, v7

    .line 219
    move v7, v10

    .line 220
    invoke-direct/range {v1 .. v8}, Lq0/o;-><init>(ILV/U;ILq0/j;IIZ)V

    .line 221
    .line 222
    .line 223
    invoke-virtual {v14, v13}, LG1/A;->a(Ljava/lang/Object;)V

    .line 224
    .line 225
    .line 226
    add-int/lit8 v15, v15, 0x1

    .line 227
    .line 228
    const v13, 0x7fffffff

    .line 229
    .line 230
    .line 231
    goto :goto_8

    .line 232
    :cond_b
    invoke-virtual {v14}, LG1/D;->g()LG1/Y;

    .line 233
    .line 234
    .line 235
    move-result-object v1

    .line 236
    return-object v1

    .line 237
    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_0
    .end packed-switch
.end method
