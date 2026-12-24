.class public final Li1/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/s;


# instance fields
.field public final synthetic g:I

.field public final h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Li1/a;->g:I

    iput-object p2, p0, Li1/a;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final f(Landroidx/lifecycle/u;Landroidx/lifecycle/m;)V
    .locals 5

    .line 1
    iget v0, p0, Li1/a;->g:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object p1, p0, Li1/a;->h:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast p1, Lh/l;

    .line 9
    .line 10
    iget-object p2, p1, Lb/l;->k:Landroidx/lifecycle/N;

    .line 11
    .line 12
    if-nez p2, :cond_1

    .line 13
    .line 14
    invoke-virtual {p1}, Landroid/app/Activity;->getLastNonConfigurationInstance()Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object p2

    .line 18
    check-cast p2, Lb/h;

    .line 19
    .line 20
    if-eqz p2, :cond_0

    .line 21
    .line 22
    iget-object p2, p2, Lb/h;->a:Landroidx/lifecycle/N;

    .line 23
    .line 24
    iput-object p2, p1, Lb/l;->k:Landroidx/lifecycle/N;

    .line 25
    .line 26
    :cond_0
    iget-object p2, p1, Lb/l;->k:Landroidx/lifecycle/N;

    .line 27
    .line 28
    if-nez p2, :cond_1

    .line 29
    .line 30
    new-instance p2, Landroidx/lifecycle/N;

    .line 31
    .line 32
    invoke-direct {p2}, Landroidx/lifecycle/N;-><init>()V

    .line 33
    .line 34
    .line 35
    iput-object p2, p1, Lb/l;->k:Landroidx/lifecycle/N;

    .line 36
    .line 37
    :cond_1
    iget-object p1, p1, Lu/f;->g:Landroidx/lifecycle/w;

    .line 38
    .line 39
    invoke-virtual {p1, p0}, Landroidx/lifecycle/w;->k(Landroidx/lifecycle/t;)V

    .line 40
    .line 41
    .line 42
    return-void

    .line 43
    :pswitch_0
    sget-object v0, Landroidx/lifecycle/m;->ON_CREATE:Landroidx/lifecycle/m;

    .line 44
    .line 45
    if-ne p2, v0, :cond_5

    .line 46
    .line 47
    invoke-interface {p1}, Landroidx/lifecycle/u;->d()LB0/e;

    .line 48
    .line 49
    .line 50
    move-result-object p1

    .line 51
    invoke-virtual {p1, p0}, LB0/e;->k(Landroidx/lifecycle/t;)V

    .line 52
    .line 53
    .line 54
    iget-object p1, p0, Li1/a;->h:Ljava/lang/Object;

    .line 55
    .line 56
    check-cast p1, Landroidx/lifecycle/I;

    .line 57
    .line 58
    iget-boolean p2, p1, Landroidx/lifecycle/I;->b:Z

    .line 59
    .line 60
    if-nez p2, :cond_4

    .line 61
    .line 62
    iget-object p2, p1, Landroidx/lifecycle/I;->a:Li1/d;

    .line 63
    .line 64
    const-string v0, "androidx.lifecycle.internal.SavedStateHandlesProvider"

    .line 65
    .line 66
    invoke-virtual {p2, v0}, Li1/d;->c(Ljava/lang/String;)Landroid/os/Bundle;

    .line 67
    .line 68
    .line 69
    move-result-object p2

    .line 70
    new-instance v0, Landroid/os/Bundle;

    .line 71
    .line 72
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 73
    .line 74
    .line 75
    iget-object v1, p1, Landroidx/lifecycle/I;->c:Landroid/os/Bundle;

    .line 76
    .line 77
    if-eqz v1, :cond_2

    .line 78
    .line 79
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    .line 80
    .line 81
    .line 82
    :cond_2
    if-eqz p2, :cond_3

    .line 83
    .line 84
    invoke-virtual {v0, p2}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    .line 85
    .line 86
    .line 87
    :cond_3
    iput-object v0, p1, Landroidx/lifecycle/I;->c:Landroid/os/Bundle;

    .line 88
    .line 89
    const/4 p2, 0x1

    .line 90
    iput-boolean p2, p1, Landroidx/lifecycle/I;->b:Z

    .line 91
    .line 92
    iget-object p1, p1, Landroidx/lifecycle/I;->d:LM1/h;

    .line 93
    .line 94
    invoke-virtual {p1}, LM1/h;->getValue()Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    move-result-object p1

    .line 98
    check-cast p1, Landroidx/lifecycle/J;

    .line 99
    .line 100
    :cond_4
    return-void

    .line 101
    :cond_5
    new-instance p1, Ljava/lang/StringBuilder;

    .line 102
    .line 103
    const-string v0, "Next event must be ON_CREATE, it was "

    .line 104
    .line 105
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 106
    .line 107
    .line 108
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 109
    .line 110
    .line 111
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 112
    .line 113
    .line 114
    move-result-object p1

    .line 115
    new-instance p2, Ljava/lang/IllegalStateException;

    .line 116
    .line 117
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object p1

    .line 121
    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 122
    .line 123
    .line 124
    throw p2

    .line 125
    :pswitch_1
    new-instance p1, Ljava/util/HashMap;

    .line 126
    .line 127
    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 128
    .line 129
    .line 130
    iget-object p1, p0, Li1/a;->h:Ljava/lang/Object;

    .line 131
    .line 132
    check-cast p1, [Landroidx/lifecycle/h;

    .line 133
    .line 134
    array-length p2, p1

    .line 135
    const/4 v0, 0x0

    .line 136
    const/4 v1, 0x0

    .line 137
    if-gtz p2, :cond_7

    .line 138
    .line 139
    array-length p2, p1

    .line 140
    if-gtz p2, :cond_6

    .line 141
    .line 142
    return-void

    .line 143
    :cond_6
    aget-object p1, p1, v1

    .line 144
    .line 145
    throw v0

    .line 146
    :cond_7
    aget-object p1, p1, v1

    .line 147
    .line 148
    throw v0

    .line 149
    :pswitch_2
    sget-object v0, Landroidx/lifecycle/m;->ON_CREATE:Landroidx/lifecycle/m;

    .line 150
    .line 151
    if-ne p2, v0, :cond_e

    .line 152
    .line 153
    invoke-interface {p1}, Landroidx/lifecycle/u;->d()LB0/e;

    .line 154
    .line 155
    .line 156
    move-result-object p1

    .line 157
    invoke-virtual {p1, p0}, LB0/e;->k(Landroidx/lifecycle/t;)V

    .line 158
    .line 159
    .line 160
    iget-object p1, p0, Li1/a;->h:Ljava/lang/Object;

    .line 161
    .line 162
    invoke-interface {p1}, Li1/e;->a()Li1/d;

    .line 163
    .line 164
    .line 165
    move-result-object p2

    .line 166
    const-string v0, "androidx.savedstate.Restarter"

    .line 167
    .line 168
    invoke-virtual {p2, v0}, Li1/d;->c(Ljava/lang/String;)Landroid/os/Bundle;

    .line 169
    .line 170
    .line 171
    move-result-object p2

    .line 172
    if-nez p2, :cond_8

    .line 173
    .line 174
    goto/16 :goto_2

    .line 175
    .line 176
    :cond_8
    const-string v0, "classes_to_restore"

    .line 177
    .line 178
    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    .line 179
    .line 180
    .line 181
    move-result-object p2

    .line 182
    if-eqz p2, :cond_d

    .line 183
    .line 184
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 185
    .line 186
    .line 187
    move-result-object p2

    .line 188
    :cond_9
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 189
    .line 190
    .line 191
    move-result v0

    .line 192
    if-eqz v0, :cond_c

    .line 193
    .line 194
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 195
    .line 196
    .line 197
    move-result-object v0

    .line 198
    check-cast v0, Ljava/lang/String;

    .line 199
    .line 200
    const-string v1, "Class "

    .line 201
    .line 202
    :try_start_0
    const-class v2, Li1/a;

    .line 203
    .line 204
    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    .line 205
    .line 206
    .line 207
    move-result-object v2

    .line 208
    const/4 v3, 0x0

    .line 209
    invoke-static {v0, v3, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    .line 210
    .line 211
    .line 212
    move-result-object v2

    .line 213
    const-class v3, Li1/b;

    .line 214
    .line 215
    invoke-virtual {v2, v3}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    .line 216
    .line 217
    .line 218
    move-result-object v2

    .line 219
    const-string v3, "{\n                Class.\u2026class.java)\n            }"

    .line 220
    .line 221
    invoke-static {v2, v3}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_2

    .line 222
    .line 223
    .line 224
    const/4 v3, 0x0

    .line 225
    :try_start_1
    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    .line 226
    .line 227
    .line 228
    move-result-object v1
    :try_end_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1} :catch_1

    .line 229
    const/4 v2, 0x1

    .line 230
    invoke-virtual {v1, v2}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 231
    .line 232
    .line 233
    :try_start_2
    invoke-virtual {v1, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    .line 234
    .line 235
    .line 236
    move-result-object v1

    .line 237
    const-string v2, "{\n                constr\u2026wInstance()\n            }"

    .line 238
    .line 239
    invoke-static {v1, v2}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 240
    .line 241
    .line 242
    check-cast v1, Li1/b;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 243
    .line 244
    instance-of v0, p1, Landroidx/lifecycle/O;

    .line 245
    .line 246
    if-eqz v0, :cond_b

    .line 247
    .line 248
    move-object v0, p1

    .line 249
    check-cast v0, Landroidx/lifecycle/O;

    .line 250
    .line 251
    invoke-interface {v0}, Landroidx/lifecycle/O;->c()Landroidx/lifecycle/N;

    .line 252
    .line 253
    .line 254
    move-result-object v0

    .line 255
    invoke-interface {p1}, Li1/e;->a()Li1/d;

    .line 256
    .line 257
    .line 258
    move-result-object v1

    .line 259
    new-instance v2, Ljava/util/HashSet;

    .line 260
    .line 261
    iget-object v0, v0, Landroidx/lifecycle/N;->a:Ljava/util/LinkedHashMap;

    .line 262
    .line 263
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    .line 264
    .line 265
    .line 266
    move-result-object v3

    .line 267
    invoke-direct {v2, v3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 268
    .line 269
    .line 270
    invoke-virtual {v2}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 271
    .line 272
    .line 273
    move-result-object v2

    .line 274
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 275
    .line 276
    .line 277
    move-result v3

    .line 278
    if-eqz v3, :cond_a

    .line 279
    .line 280
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 281
    .line 282
    .line 283
    move-result-object v3

    .line 284
    check-cast v3, Ljava/lang/String;

    .line 285
    .line 286
    const-string v4, "key"

    .line 287
    .line 288
    invoke-static {v3, v4}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 289
    .line 290
    .line 291
    invoke-virtual {v0, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 292
    .line 293
    .line 294
    move-result-object v3

    .line 295
    check-cast v3, Landroidx/lifecycle/L;

    .line 296
    .line 297
    invoke-static {v3}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 298
    .line 299
    .line 300
    invoke-interface {p1}, Landroidx/lifecycle/u;->d()LB0/e;

    .line 301
    .line 302
    .line 303
    move-result-object v4

    .line 304
    invoke-static {v3, v1, v4}, Landroidx/lifecycle/H;->c(Landroidx/lifecycle/L;Li1/d;LB0/e;)V

    .line 305
    .line 306
    .line 307
    goto :goto_1

    .line 308
    :cond_a
    new-instance v2, Ljava/util/HashSet;

    .line 309
    .line 310
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    .line 311
    .line 312
    .line 313
    move-result-object v0

    .line 314
    invoke-direct {v2, v0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 315
    .line 316
    .line 317
    invoke-virtual {v2}, Ljava/util/HashSet;->isEmpty()Z

    .line 318
    .line 319
    .line 320
    move-result v0

    .line 321
    if-nez v0, :cond_9

    .line 322
    .line 323
    invoke-virtual {v1}, Li1/d;->f()V

    .line 324
    .line 325
    .line 326
    goto/16 :goto_0

    .line 327
    .line 328
    :cond_b
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 329
    .line 330
    const-string p2, "Internal error: OnRecreation should be registered only on components that implement ViewModelStoreOwner"

    .line 331
    .line 332
    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 333
    .line 334
    .line 335
    throw p1

    .line 336
    :catch_0
    move-exception p1

    .line 337
    new-instance p2, Ljava/lang/RuntimeException;

    .line 338
    .line 339
    new-instance v1, Ljava/lang/StringBuilder;

    .line 340
    .line 341
    const-string v2, "Failed to instantiate "

    .line 342
    .line 343
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 344
    .line 345
    .line 346
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 347
    .line 348
    .line 349
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 350
    .line 351
    .line 352
    move-result-object v0

    .line 353
    invoke-direct {p2, v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 354
    .line 355
    .line 356
    throw p2

    .line 357
    :catch_1
    move-exception p1

    .line 358
    new-instance p2, Ljava/lang/IllegalStateException;

    .line 359
    .line 360
    new-instance v0, Ljava/lang/StringBuilder;

    .line 361
    .line 362
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 363
    .line 364
    .line 365
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 366
    .line 367
    .line 368
    move-result-object v1

    .line 369
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 370
    .line 371
    .line 372
    const-string v1, " must have default constructor in order to be automatically recreated"

    .line 373
    .line 374
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 375
    .line 376
    .line 377
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 378
    .line 379
    .line 380
    move-result-object v0

    .line 381
    invoke-direct {p2, v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 382
    .line 383
    .line 384
    throw p2

    .line 385
    :catch_2
    move-exception p1

    .line 386
    new-instance p2, Ljava/lang/RuntimeException;

    .line 387
    .line 388
    const-string v2, " wasn\'t found"

    .line 389
    .line 390
    invoke-static {v1, v0, v2}, LE/h;->n(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 391
    .line 392
    .line 393
    move-result-object v0

    .line 394
    invoke-direct {p2, v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 395
    .line 396
    .line 397
    throw p2

    .line 398
    :cond_c
    :goto_2
    return-void

    .line 399
    :cond_d
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 400
    .line 401
    const-string p2, "Bundle with restored state for the component \"androidx.savedstate.Restarter\" must contain list of strings by the key \"classes_to_restore\""

    .line 402
    .line 403
    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 404
    .line 405
    .line 406
    throw p1

    .line 407
    :cond_e
    new-instance p1, Ljava/lang/AssertionError;

    .line 408
    .line 409
    const-string p2, "Next event must be ON_CREATE"

    .line 410
    .line 411
    invoke-direct {p1, p2}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    .line 412
    .line 413
    .line 414
    throw p1

    .line 415
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
