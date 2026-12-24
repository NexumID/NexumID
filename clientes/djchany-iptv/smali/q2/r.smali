.class public final Lq2/r;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Cloneable;
.implements Lq2/d;


# static fields
.field public static final F:Ljava/util/List;

.field public static final G:Ljava/util/List;


# instance fields
.field public final A:Ly2/l;

.field public final B:I

.field public final C:I

.field public final D:I

.field public final E:Lh/M;

.field public final g:LM/v;

.field public final h:Lh/M;

.field public final i:Ljava/util/List;

.field public final j:Ljava/util/List;

.field public final k:Li0/a;

.field public final l:Z

.field public final m:Lq2/b;

.field public final n:Z

.field public final o:Z

.field public final p:Lq2/b;

.field public final q:Lq2/b;

.field public final r:Ljava/net/ProxySelector;

.field public final s:Lq2/b;

.field public final t:Ljavax/net/SocketFactory;

.field public final u:Ljavax/net/ssl/SSLSocketFactory;

.field public final v:Ljavax/net/ssl/X509TrustManager;

.field public final w:Ljava/util/List;

.field public final x:Ljava/util/List;

.field public final y:LC2/c;

.field public final z:Lq2/f;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 1
    const/4 v0, 0x1

    .line 2
    const/4 v1, 0x0

    .line 3
    const/4 v2, 0x2

    .line 4
    new-array v3, v2, [Lq2/s;

    .line 5
    .line 6
    sget-object v4, Lq2/s;->k:Lq2/s;

    .line 7
    .line 8
    aput-object v4, v3, v1

    .line 9
    .line 10
    sget-object v4, Lq2/s;->i:Lq2/s;

    .line 11
    .line 12
    aput-object v4, v3, v0

    .line 13
    .line 14
    invoke-static {v3}, Lr2/b;->k([Ljava/lang/Object;)Ljava/util/List;

    .line 15
    .line 16
    .line 17
    move-result-object v3

    .line 18
    sput-object v3, Lq2/r;->F:Ljava/util/List;

    .line 19
    .line 20
    new-array v2, v2, [Lq2/i;

    .line 21
    .line 22
    sget-object v3, Lq2/i;->e:Lq2/i;

    .line 23
    .line 24
    aput-object v3, v2, v1

    .line 25
    .line 26
    sget-object v1, Lq2/i;->f:Lq2/i;

    .line 27
    .line 28
    aput-object v1, v2, v0

    .line 29
    .line 30
    invoke-static {v2}, Lr2/b;->k([Ljava/lang/Object;)Ljava/util/List;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    sput-object v0, Lq2/r;->G:Ljava/util/List;

    .line 35
    .line 36
    return-void
.end method

.method public constructor <init>(Lq2/q;)V
    .locals 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p1, Lq2/q;->a:LM/v;

    .line 5
    .line 6
    iput-object v0, p0, Lq2/r;->g:LM/v;

    .line 7
    .line 8
    iget-object v0, p1, Lq2/q;->b:Lh/M;

    .line 9
    .line 10
    iput-object v0, p0, Lq2/r;->h:Lh/M;

    .line 11
    .line 12
    iget-object v0, p1, Lq2/q;->c:Ljava/util/ArrayList;

    .line 13
    .line 14
    invoke-static {v0}, Lr2/b;->w(Ljava/util/List;)Ljava/util/List;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    iput-object v0, p0, Lq2/r;->i:Ljava/util/List;

    .line 19
    .line 20
    iget-object v0, p1, Lq2/q;->d:Ljava/util/ArrayList;

    .line 21
    .line 22
    invoke-static {v0}, Lr2/b;->w(Ljava/util/List;)Ljava/util/List;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    iput-object v0, p0, Lq2/r;->j:Ljava/util/List;

    .line 27
    .line 28
    iget-object v0, p1, Lq2/q;->e:Li0/a;

    .line 29
    .line 30
    iput-object v0, p0, Lq2/r;->k:Li0/a;

    .line 31
    .line 32
    iget-boolean v0, p1, Lq2/q;->f:Z

    .line 33
    .line 34
    iput-boolean v0, p0, Lq2/r;->l:Z

    .line 35
    .line 36
    iget-object v0, p1, Lq2/q;->g:Lq2/b;

    .line 37
    .line 38
    iput-object v0, p0, Lq2/r;->m:Lq2/b;

    .line 39
    .line 40
    iget-boolean v0, p1, Lq2/q;->h:Z

    .line 41
    .line 42
    iput-boolean v0, p0, Lq2/r;->n:Z

    .line 43
    .line 44
    iget-boolean v0, p1, Lq2/q;->i:Z

    .line 45
    .line 46
    iput-boolean v0, p0, Lq2/r;->o:Z

    .line 47
    .line 48
    iget-object v0, p1, Lq2/q;->j:Lq2/b;

    .line 49
    .line 50
    iput-object v0, p0, Lq2/r;->p:Lq2/b;

    .line 51
    .line 52
    iget-object v0, p1, Lq2/q;->k:Lq2/b;

    .line 53
    .line 54
    iput-object v0, p0, Lq2/r;->q:Lq2/b;

    .line 55
    .line 56
    invoke-static {}, Ljava/net/ProxySelector;->getDefault()Ljava/net/ProxySelector;

    .line 57
    .line 58
    .line 59
    move-result-object v0

    .line 60
    if-nez v0, :cond_0

    .line 61
    .line 62
    sget-object v0, LA2/a;->a:LA2/a;

    .line 63
    .line 64
    :cond_0
    iput-object v0, p0, Lq2/r;->r:Ljava/net/ProxySelector;

    .line 65
    .line 66
    iget-object v0, p1, Lq2/q;->l:Lq2/b;

    .line 67
    .line 68
    iput-object v0, p0, Lq2/r;->s:Lq2/b;

    .line 69
    .line 70
    iget-object v0, p1, Lq2/q;->m:Ljavax/net/SocketFactory;

    .line 71
    .line 72
    iput-object v0, p0, Lq2/r;->t:Ljavax/net/SocketFactory;

    .line 73
    .line 74
    iget-object v0, p1, Lq2/q;->p:Ljava/util/List;

    .line 75
    .line 76
    iput-object v0, p0, Lq2/r;->w:Ljava/util/List;

    .line 77
    .line 78
    iget-object v1, p1, Lq2/q;->q:Ljava/util/List;

    .line 79
    .line 80
    iput-object v1, p0, Lq2/r;->x:Ljava/util/List;

    .line 81
    .line 82
    iget-object v1, p1, Lq2/q;->r:LC2/c;

    .line 83
    .line 84
    iput-object v1, p0, Lq2/r;->y:LC2/c;

    .line 85
    .line 86
    iget v1, p1, Lq2/q;->u:I

    .line 87
    .line 88
    iput v1, p0, Lq2/r;->B:I

    .line 89
    .line 90
    iget v1, p1, Lq2/q;->v:I

    .line 91
    .line 92
    iput v1, p0, Lq2/r;->C:I

    .line 93
    .line 94
    iget v1, p1, Lq2/q;->w:I

    .line 95
    .line 96
    iput v1, p0, Lq2/r;->D:I

    .line 97
    .line 98
    new-instance v1, Lh/M;

    .line 99
    .line 100
    const/16 v2, 0x15

    .line 101
    .line 102
    invoke-direct {v1, v2}, Lh/M;-><init>(I)V

    .line 103
    .line 104
    .line 105
    iput-object v1, p0, Lq2/r;->E:Lh/M;

    .line 106
    .line 107
    instance-of v1, v0, Ljava/util/Collection;

    .line 108
    .line 109
    const/4 v2, 0x0

    .line 110
    if-eqz v1, :cond_1

    .line 111
    .line 112
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    .line 113
    .line 114
    .line 115
    move-result v1

    .line 116
    if-eqz v1, :cond_1

    .line 117
    .line 118
    goto/16 :goto_2

    .line 119
    .line 120
    :cond_1
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 121
    .line 122
    .line 123
    move-result-object v0

    .line 124
    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 125
    .line 126
    .line 127
    move-result v1

    .line 128
    if-eqz v1, :cond_6

    .line 129
    .line 130
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 131
    .line 132
    .line 133
    move-result-object v1

    .line 134
    check-cast v1, Lq2/i;

    .line 135
    .line 136
    iget-boolean v1, v1, Lq2/i;->a:Z

    .line 137
    .line 138
    if-eqz v1, :cond_2

    .line 139
    .line 140
    iget-object v0, p1, Lq2/q;->n:Ljavax/net/ssl/SSLSocketFactory;

    .line 141
    .line 142
    if-eqz v0, :cond_4

    .line 143
    .line 144
    iput-object v0, p0, Lq2/r;->u:Ljavax/net/ssl/SSLSocketFactory;

    .line 145
    .line 146
    iget-object v0, p1, Lq2/q;->t:Ly2/l;

    .line 147
    .line 148
    invoke-static {v0}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 149
    .line 150
    .line 151
    iput-object v0, p0, Lq2/r;->A:Ly2/l;

    .line 152
    .line 153
    iget-object v1, p1, Lq2/q;->o:Ljavax/net/ssl/X509TrustManager;

    .line 154
    .line 155
    invoke-static {v1}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 156
    .line 157
    .line 158
    iput-object v1, p0, Lq2/r;->v:Ljavax/net/ssl/X509TrustManager;

    .line 159
    .line 160
    iget-object p1, p1, Lq2/q;->s:Lq2/f;

    .line 161
    .line 162
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 163
    .line 164
    .line 165
    iget-object v1, p1, Lq2/f;->b:Ly2/l;

    .line 166
    .line 167
    invoke-static {v1, v0}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 168
    .line 169
    .line 170
    move-result v1

    .line 171
    if-eqz v1, :cond_3

    .line 172
    .line 173
    goto :goto_0

    .line 174
    :cond_3
    new-instance v1, Lq2/f;

    .line 175
    .line 176
    iget-object p1, p1, Lq2/f;->a:Ljava/util/Set;

    .line 177
    .line 178
    invoke-direct {v1, p1, v0}, Lq2/f;-><init>(Ljava/util/Set;Ly2/l;)V

    .line 179
    .line 180
    .line 181
    move-object p1, v1

    .line 182
    :goto_0
    iput-object p1, p0, Lq2/r;->z:Lq2/f;

    .line 183
    .line 184
    goto :goto_3

    .line 185
    :cond_4
    sget-object v0, Ly2/n;->a:Ly2/n;

    .line 186
    .line 187
    sget-object v0, Ly2/n;->a:Ly2/n;

    .line 188
    .line 189
    invoke-virtual {v0}, Ly2/n;->m()Ljavax/net/ssl/X509TrustManager;

    .line 190
    .line 191
    .line 192
    move-result-object v0

    .line 193
    iput-object v0, p0, Lq2/r;->v:Ljavax/net/ssl/X509TrustManager;

    .line 194
    .line 195
    sget-object v1, Ly2/n;->a:Ly2/n;

    .line 196
    .line 197
    invoke-virtual {v1, v0}, Ly2/n;->l(Ljavax/net/ssl/X509TrustManager;)Ljavax/net/ssl/SSLSocketFactory;

    .line 198
    .line 199
    .line 200
    move-result-object v1

    .line 201
    iput-object v1, p0, Lq2/r;->u:Ljavax/net/ssl/SSLSocketFactory;

    .line 202
    .line 203
    sget-object v1, Ly2/n;->a:Ly2/n;

    .line 204
    .line 205
    invoke-virtual {v1, v0}, Ly2/n;->b(Ljavax/net/ssl/X509TrustManager;)Ly2/l;

    .line 206
    .line 207
    .line 208
    move-result-object v0

    .line 209
    iput-object v0, p0, Lq2/r;->A:Ly2/l;

    .line 210
    .line 211
    iget-object p1, p1, Lq2/q;->s:Lq2/f;

    .line 212
    .line 213
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 214
    .line 215
    .line 216
    iget-object v1, p1, Lq2/f;->b:Ly2/l;

    .line 217
    .line 218
    invoke-static {v1, v0}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 219
    .line 220
    .line 221
    move-result v1

    .line 222
    if-eqz v1, :cond_5

    .line 223
    .line 224
    goto :goto_1

    .line 225
    :cond_5
    new-instance v1, Lq2/f;

    .line 226
    .line 227
    iget-object p1, p1, Lq2/f;->a:Ljava/util/Set;

    .line 228
    .line 229
    invoke-direct {v1, p1, v0}, Lq2/f;-><init>(Ljava/util/Set;Ly2/l;)V

    .line 230
    .line 231
    .line 232
    move-object p1, v1

    .line 233
    :goto_1
    iput-object p1, p0, Lq2/r;->z:Lq2/f;

    .line 234
    .line 235
    goto :goto_3

    .line 236
    :cond_6
    :goto_2
    iput-object v2, p0, Lq2/r;->u:Ljavax/net/ssl/SSLSocketFactory;

    .line 237
    .line 238
    iput-object v2, p0, Lq2/r;->A:Ly2/l;

    .line 239
    .line 240
    iput-object v2, p0, Lq2/r;->v:Ljavax/net/ssl/X509TrustManager;

    .line 241
    .line 242
    sget-object p1, Lq2/f;->c:Lq2/f;

    .line 243
    .line 244
    iput-object p1, p0, Lq2/r;->z:Lq2/f;

    .line 245
    .line 246
    :goto_3
    iget-object p1, p0, Lq2/r;->i:Ljava/util/List;

    .line 247
    .line 248
    const-string v0, "null cannot be cast to non-null type kotlin.collections.List<okhttp3.Interceptor?>"

    .line 249
    .line 250
    invoke-static {p1, v0}, LZ1/g;->c(Ljava/lang/Object;Ljava/lang/String;)V

    .line 251
    .line 252
    .line 253
    invoke-interface {p1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 254
    .line 255
    .line 256
    move-result v1

    .line 257
    if-nez v1, :cond_12

    .line 258
    .line 259
    iget-object p1, p0, Lq2/r;->j:Ljava/util/List;

    .line 260
    .line 261
    invoke-static {p1, v0}, LZ1/g;->c(Ljava/lang/Object;Ljava/lang/String;)V

    .line 262
    .line 263
    .line 264
    invoke-interface {p1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 265
    .line 266
    .line 267
    move-result v0

    .line 268
    if-nez v0, :cond_11

    .line 269
    .line 270
    iget-object p1, p0, Lq2/r;->w:Ljava/util/List;

    .line 271
    .line 272
    instance-of v0, p1, Ljava/util/Collection;

    .line 273
    .line 274
    iget-object v1, p0, Lq2/r;->v:Ljavax/net/ssl/X509TrustManager;

    .line 275
    .line 276
    iget-object v2, p0, Lq2/r;->A:Ly2/l;

    .line 277
    .line 278
    iget-object v3, p0, Lq2/r;->u:Ljavax/net/ssl/SSLSocketFactory;

    .line 279
    .line 280
    if-eqz v0, :cond_7

    .line 281
    .line 282
    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    .line 283
    .line 284
    .line 285
    move-result v0

    .line 286
    if-eqz v0, :cond_7

    .line 287
    .line 288
    goto :goto_4

    .line 289
    :cond_7
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 290
    .line 291
    .line 292
    move-result-object p1

    .line 293
    :cond_8
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 294
    .line 295
    .line 296
    move-result v0

    .line 297
    if-eqz v0, :cond_c

    .line 298
    .line 299
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 300
    .line 301
    .line 302
    move-result-object v0

    .line 303
    check-cast v0, Lq2/i;

    .line 304
    .line 305
    iget-boolean v0, v0, Lq2/i;->a:Z

    .line 306
    .line 307
    if-eqz v0, :cond_8

    .line 308
    .line 309
    if-eqz v3, :cond_b

    .line 310
    .line 311
    if-eqz v2, :cond_a

    .line 312
    .line 313
    if-eqz v1, :cond_9

    .line 314
    .line 315
    goto :goto_5

    .line 316
    :cond_9
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 317
    .line 318
    const-string v0, "x509TrustManager == null"

    .line 319
    .line 320
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 321
    .line 322
    .line 323
    throw p1

    .line 324
    :cond_a
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 325
    .line 326
    const-string v0, "certificateChainCleaner == null"

    .line 327
    .line 328
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 329
    .line 330
    .line 331
    throw p1

    .line 332
    :cond_b
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 333
    .line 334
    const-string v0, "sslSocketFactory == null"

    .line 335
    .line 336
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 337
    .line 338
    .line 339
    throw p1

    .line 340
    :cond_c
    :goto_4
    const-string p1, "Check failed."

    .line 341
    .line 342
    if-nez v3, :cond_10

    .line 343
    .line 344
    if-nez v2, :cond_f

    .line 345
    .line 346
    if-nez v1, :cond_e

    .line 347
    .line 348
    iget-object v0, p0, Lq2/r;->z:Lq2/f;

    .line 349
    .line 350
    sget-object v1, Lq2/f;->c:Lq2/f;

    .line 351
    .line 352
    invoke-static {v0, v1}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 353
    .line 354
    .line 355
    move-result v0

    .line 356
    if-eqz v0, :cond_d

    .line 357
    .line 358
    :goto_5
    return-void

    .line 359
    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 360
    .line 361
    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 362
    .line 363
    .line 364
    throw v0

    .line 365
    :cond_e
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 366
    .line 367
    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 368
    .line 369
    .line 370
    throw v0

    .line 371
    :cond_f
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 372
    .line 373
    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 374
    .line 375
    .line 376
    throw v0

    .line 377
    :cond_10
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 378
    .line 379
    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 380
    .line 381
    .line 382
    throw v0

    .line 383
    :cond_11
    new-instance v0, Ljava/lang/StringBuilder;

    .line 384
    .line 385
    const-string v1, "Null network interceptor: "

    .line 386
    .line 387
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 388
    .line 389
    .line 390
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 391
    .line 392
    .line 393
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 394
    .line 395
    .line 396
    move-result-object p1

    .line 397
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 398
    .line 399
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 400
    .line 401
    .line 402
    move-result-object p1

    .line 403
    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 404
    .line 405
    .line 406
    throw v0

    .line 407
    :cond_12
    new-instance v0, Ljava/lang/StringBuilder;

    .line 408
    .line 409
    const-string v1, "Null interceptor: "

    .line 410
    .line 411
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 412
    .line 413
    .line 414
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 415
    .line 416
    .line 417
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 418
    .line 419
    .line 420
    move-result-object p1

    .line 421
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 422
    .line 423
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 424
    .line 425
    .line 426
    move-result-object p1

    .line 427
    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 428
    .line 429
    .line 430
    throw v0
.end method


# virtual methods
.method public final a(Le0/d;)Lu2/j;
    .locals 1

    .line 1
    const-string v0, "request"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    new-instance v0, Lu2/j;

    .line 7
    .line 8
    invoke-direct {v0, p0, p1}, Lu2/j;-><init>(Lq2/r;Le0/d;)V

    .line 9
    .line 10
    .line 11
    return-object v0
.end method

.method public final clone()Ljava/lang/Object;
    .locals 1

    .line 1
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    return-object v0
.end method
