.class public abstract Lh/l;
.super Lb/l;
.source "SourceFile"

# interfaces
.implements Lh/m;


# instance fields
.field public A:Z

.field public B:Z

.field public C:Z

.field public D:Lh/D;

.field public final y:LE/d;

.field public final z:Landroidx/lifecycle/w;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 1
    invoke-direct {p0}, Lb/l;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, LR/h;

    .line 5
    .line 6
    invoke-direct {v0, p0}, LR/h;-><init>(Lh/l;)V

    .line 7
    .line 8
    .line 9
    new-instance v1, LE/d;

    .line 10
    .line 11
    const/16 v2, 0xf

    .line 12
    .line 13
    invoke-direct {v1, v2, v0}, LE/d;-><init>(ILjava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    iput-object v1, p0, Lh/l;->y:LE/d;

    .line 17
    .line 18
    new-instance v0, Landroidx/lifecycle/w;

    .line 19
    .line 20
    invoke-direct {v0, p0}, Landroidx/lifecycle/w;-><init>(Landroidx/lifecycle/u;)V

    .line 21
    .line 22
    .line 23
    iput-object v0, p0, Lh/l;->z:Landroidx/lifecycle/w;

    .line 24
    .line 25
    const/4 v0, 0x1

    .line 26
    iput-boolean v0, p0, Lh/l;->C:Z

    .line 27
    .line 28
    iget-object v0, p0, Lb/l;->j:Ld0/b;

    .line 29
    .line 30
    iget-object v0, v0, Ld0/b;->c:Ljava/lang/Object;

    .line 31
    .line 32
    check-cast v0, Li1/d;

    .line 33
    .line 34
    new-instance v1, LR/e;

    .line 35
    .line 36
    const/4 v2, 0x0

    .line 37
    invoke-direct {v1, v2, p0}, LR/e;-><init>(ILjava/lang/Object;)V

    .line 38
    .line 39
    .line 40
    const-string v2, "android:support:lifecycle"

    .line 41
    .line 42
    invoke-virtual {v0, v2, v1}, Li1/d;->e(Ljava/lang/String;Li1/c;)V

    .line 43
    .line 44
    .line 45
    new-instance v0, LR/f;

    .line 46
    .line 47
    const/4 v1, 0x0

    .line 48
    invoke-direct {v0, p0, v1}, LR/f;-><init>(Lh/l;I)V

    .line 49
    .line 50
    .line 51
    iget-object v1, p0, Lb/l;->o:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 52
    .line 53
    invoke-virtual {v1, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 54
    .line 55
    .line 56
    new-instance v0, LR/f;

    .line 57
    .line 58
    const/4 v1, 0x1

    .line 59
    invoke-direct {v0, p0, v1}, LR/f;-><init>(Lh/l;I)V

    .line 60
    .line 61
    .line 62
    iget-object v1, p0, Lb/l;->q:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 63
    .line 64
    invoke-virtual {v1, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 65
    .line 66
    .line 67
    new-instance v0, LR/g;

    .line 68
    .line 69
    const/4 v1, 0x0

    .line 70
    invoke-direct {v0, p0, v1}, LR/g;-><init>(Lh/l;I)V

    .line 71
    .line 72
    .line 73
    invoke-virtual {p0, v0}, Lb/l;->f(Lc/b;)V

    .line 74
    .line 75
    .line 76
    iget-object v0, p0, Lb/l;->j:Ld0/b;

    .line 77
    .line 78
    iget-object v0, v0, Ld0/b;->c:Ljava/lang/Object;

    .line 79
    .line 80
    check-cast v0, Li1/d;

    .line 81
    .line 82
    new-instance v1, Lh/j;

    .line 83
    .line 84
    invoke-direct {v1, p0}, Lh/j;-><init>(Lh/l;)V

    .line 85
    .line 86
    .line 87
    const-string v2, "androidx:appcompat"

    .line 88
    .line 89
    invoke-virtual {v0, v2, v1}, Li1/d;->e(Ljava/lang/String;Li1/c;)V

    .line 90
    .line 91
    .line 92
    new-instance v0, Lh/k;

    .line 93
    .line 94
    invoke-direct {v0, p0}, Lh/k;-><init>(Lh/l;)V

    .line 95
    .line 96
    .line 97
    invoke-virtual {p0, v0}, Lb/l;->f(Lc/b;)V

    .line 98
    .line 99
    .line 100
    return-void
.end method


# virtual methods
.method public final addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .locals 3

    .line 1
    invoke-virtual {p0}, Lh/l;->h()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lh/l;->g()Lh/r;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    check-cast v0, Lh/D;

    .line 9
    .line 10
    invoke-virtual {v0}, Lh/D;->v()V

    .line 11
    .line 12
    .line 13
    iget-object v1, v0, Lh/D;->G:Landroid/view/ViewGroup;

    .line 14
    .line 15
    const v2, 0x1020002

    .line 16
    .line 17
    .line 18
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    check-cast v1, Landroid/view/ViewGroup;

    .line 23
    .line 24
    invoke-virtual {v1, p1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 25
    .line 26
    .line 27
    iget-object p1, v0, Lh/D;->s:Lh/y;

    .line 28
    .line 29
    iget-object p2, v0, Lh/D;->r:Landroid/view/Window;

    .line 30
    .line 31
    invoke-virtual {p2}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    .line 32
    .line 33
    .line 34
    move-result-object p2

    .line 35
    invoke-virtual {p1, p2}, Lh/y;->a(Landroid/view/Window$Callback;)V

    .line 36
    .line 37
    .line 38
    return-void
.end method

.method public final attachBaseContext(Landroid/content/Context;)V
    .locals 9

    .line 1
    invoke-virtual {p0}, Lh/l;->g()Lh/r;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lh/D;

    .line 6
    .line 7
    const/4 v1, 0x1

    .line 8
    iput-boolean v1, v0, Lh/D;->U:Z

    .line 9
    .line 10
    iget v2, v0, Lh/D;->Y:I

    .line 11
    .line 12
    const/16 v3, -0x64

    .line 13
    .line 14
    if-eq v2, v3, :cond_0

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    sget v2, Lh/r;->h:I

    .line 18
    .line 19
    :goto_0
    invoke-virtual {v0, p1, v2}, Lh/D;->C(Landroid/content/Context;I)I

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    invoke-static {p1}, Lh/r;->c(Landroid/content/Context;)Z

    .line 24
    .line 25
    .line 26
    move-result v2

    .line 27
    if-eqz v2, :cond_7

    .line 28
    .line 29
    invoke-static {p1}, Lh/r;->c(Landroid/content/Context;)Z

    .line 30
    .line 31
    .line 32
    move-result v2

    .line 33
    if-nez v2, :cond_1

    .line 34
    .line 35
    goto :goto_4

    .line 36
    :cond_1
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 37
    .line 38
    const/16 v3, 0x21

    .line 39
    .line 40
    if-lt v2, v3, :cond_2

    .line 41
    .line 42
    sget-boolean v2, Lh/r;->l:Z

    .line 43
    .line 44
    if-nez v2, :cond_7

    .line 45
    .line 46
    sget-object v2, Lh/r;->g:Lh/p;

    .line 47
    .line 48
    new-instance v3, Lf1/g;

    .line 49
    .line 50
    const/4 v4, 0x2

    .line 51
    invoke-direct {v3, p1, v4}, Lf1/g;-><init>(Landroid/content/Context;I)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {v2, v3}, Lh/p;->execute(Ljava/lang/Runnable;)V

    .line 55
    .line 56
    .line 57
    goto :goto_4

    .line 58
    :cond_2
    sget-object v2, Lh/r;->o:Ljava/lang/Object;

    .line 59
    .line 60
    monitor-enter v2

    .line 61
    :try_start_0
    sget-object v3, Lh/r;->i:LA/d;

    .line 62
    .line 63
    if-nez v3, :cond_5

    .line 64
    .line 65
    sget-object v3, Lh/r;->j:LA/d;

    .line 66
    .line 67
    if-nez v3, :cond_3

    .line 68
    .line 69
    invoke-static {p1}, Lu/c;->e(Landroid/content/Context;)Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object v3

    .line 73
    invoke-static {v3}, LA/d;->b(Ljava/lang/String;)LA/d;

    .line 74
    .line 75
    .line 76
    move-result-object v3

    .line 77
    sput-object v3, Lh/r;->j:LA/d;

    .line 78
    .line 79
    goto :goto_1

    .line 80
    :catchall_0
    move-exception p1

    .line 81
    goto :goto_3

    .line 82
    :cond_3
    :goto_1
    sget-object v3, Lh/r;->j:LA/d;

    .line 83
    .line 84
    iget-object v3, v3, LA/d;->a:LA/f;

    .line 85
    .line 86
    invoke-interface {v3}, LA/f;->isEmpty()Z

    .line 87
    .line 88
    .line 89
    move-result v3

    .line 90
    if-eqz v3, :cond_4

    .line 91
    .line 92
    monitor-exit v2

    .line 93
    goto :goto_4

    .line 94
    :cond_4
    sget-object v3, Lh/r;->j:LA/d;

    .line 95
    .line 96
    sput-object v3, Lh/r;->i:LA/d;

    .line 97
    .line 98
    goto :goto_2

    .line 99
    :cond_5
    sget-object v4, Lh/r;->j:LA/d;

    .line 100
    .line 101
    invoke-virtual {v3, v4}, LA/d;->equals(Ljava/lang/Object;)Z

    .line 102
    .line 103
    .line 104
    move-result v3

    .line 105
    if-nez v3, :cond_6

    .line 106
    .line 107
    sget-object v3, Lh/r;->i:LA/d;

    .line 108
    .line 109
    sput-object v3, Lh/r;->j:LA/d;

    .line 110
    .line 111
    iget-object v3, v3, LA/d;->a:LA/f;

    .line 112
    .line 113
    invoke-interface {v3}, LA/f;->b()Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object v3

    .line 117
    invoke-static {p1, v3}, Lu/c;->d(Landroid/content/Context;Ljava/lang/String;)V

    .line 118
    .line 119
    .line 120
    :cond_6
    :goto_2
    monitor-exit v2

    .line 121
    goto :goto_4

    .line 122
    :goto_3
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 123
    throw p1

    .line 124
    :cond_7
    :goto_4
    invoke-static {p1}, Lh/D;->o(Landroid/content/Context;)LA/d;

    .line 125
    .line 126
    .line 127
    move-result-object v2

    .line 128
    instance-of v3, p1, Landroid/view/ContextThemeWrapper;

    .line 129
    .line 130
    const/4 v4, 0x0

    .line 131
    const/4 v5, 0x0

    .line 132
    if-eqz v3, :cond_8

    .line 133
    .line 134
    invoke-static {p1, v0, v2, v5, v4}, Lh/D;->s(Landroid/content/Context;ILA/d;Landroid/content/res/Configuration;Z)Landroid/content/res/Configuration;

    .line 135
    .line 136
    .line 137
    move-result-object v3

    .line 138
    :try_start_1
    move-object v6, p1

    .line 139
    check-cast v6, Landroid/view/ContextThemeWrapper;

    .line 140
    .line 141
    invoke-virtual {v6, v3}, Landroid/view/ContextThemeWrapper;->applyOverrideConfiguration(Landroid/content/res/Configuration;)V
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0

    .line 142
    .line 143
    .line 144
    goto/16 :goto_7

    .line 145
    .line 146
    :catch_0
    nop

    .line 147
    :cond_8
    instance-of v3, p1, Ll/c;

    .line 148
    .line 149
    if-eqz v3, :cond_9

    .line 150
    .line 151
    invoke-static {p1, v0, v2, v5, v4}, Lh/D;->s(Landroid/content/Context;ILA/d;Landroid/content/res/Configuration;Z)Landroid/content/res/Configuration;

    .line 152
    .line 153
    .line 154
    move-result-object v3

    .line 155
    :try_start_2
    move-object v4, p1

    .line 156
    check-cast v4, Ll/c;

    .line 157
    .line 158
    invoke-virtual {v4, v3}, Ll/c;->a(Landroid/content/res/Configuration;)V
    :try_end_2
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_1

    .line 159
    .line 160
    .line 161
    goto/16 :goto_7

    .line 162
    .line 163
    :catch_1
    nop

    .line 164
    :cond_9
    sget-boolean v3, Lh/D;->p0:Z

    .line 165
    .line 166
    if-nez v3, :cond_a

    .line 167
    .line 168
    goto/16 :goto_7

    .line 169
    .line 170
    :cond_a
    new-instance v3, Landroid/content/res/Configuration;

    .line 171
    .line 172
    invoke-direct {v3}, Landroid/content/res/Configuration;-><init>()V

    .line 173
    .line 174
    .line 175
    const/4 v4, -0x1

    .line 176
    iput v4, v3, Landroid/content/res/Configuration;->uiMode:I

    .line 177
    .line 178
    const/4 v4, 0x0

    .line 179
    iput v4, v3, Landroid/content/res/Configuration;->fontScale:F

    .line 180
    .line 181
    invoke-virtual {p1, v3}, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;

    .line 182
    .line 183
    .line 184
    move-result-object v3

    .line 185
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 186
    .line 187
    .line 188
    move-result-object v3

    .line 189
    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 190
    .line 191
    .line 192
    move-result-object v3

    .line 193
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 194
    .line 195
    .line 196
    move-result-object v6

    .line 197
    invoke-virtual {v6}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 198
    .line 199
    .line 200
    move-result-object v6

    .line 201
    iget v7, v6, Landroid/content/res/Configuration;->uiMode:I

    .line 202
    .line 203
    iput v7, v3, Landroid/content/res/Configuration;->uiMode:I

    .line 204
    .line 205
    invoke-virtual {v3, v6}, Landroid/content/res/Configuration;->equals(Landroid/content/res/Configuration;)Z

    .line 206
    .line 207
    .line 208
    move-result v7

    .line 209
    if-nez v7, :cond_22

    .line 210
    .line 211
    new-instance v5, Landroid/content/res/Configuration;

    .line 212
    .line 213
    invoke-direct {v5}, Landroid/content/res/Configuration;-><init>()V

    .line 214
    .line 215
    .line 216
    iput v4, v5, Landroid/content/res/Configuration;->fontScale:F

    .line 217
    .line 218
    invoke-virtual {v3, v6}, Landroid/content/res/Configuration;->diff(Landroid/content/res/Configuration;)I

    .line 219
    .line 220
    .line 221
    move-result v4

    .line 222
    if-nez v4, :cond_b

    .line 223
    .line 224
    goto/16 :goto_6

    .line 225
    .line 226
    :cond_b
    iget v4, v3, Landroid/content/res/Configuration;->fontScale:F

    .line 227
    .line 228
    iget v7, v6, Landroid/content/res/Configuration;->fontScale:F

    .line 229
    .line 230
    cmpl-float v4, v4, v7

    .line 231
    .line 232
    if-eqz v4, :cond_c

    .line 233
    .line 234
    iput v7, v5, Landroid/content/res/Configuration;->fontScale:F

    .line 235
    .line 236
    :cond_c
    iget v4, v3, Landroid/content/res/Configuration;->mcc:I

    .line 237
    .line 238
    iget v7, v6, Landroid/content/res/Configuration;->mcc:I

    .line 239
    .line 240
    if-eq v4, v7, :cond_d

    .line 241
    .line 242
    iput v7, v5, Landroid/content/res/Configuration;->mcc:I

    .line 243
    .line 244
    :cond_d
    iget v4, v3, Landroid/content/res/Configuration;->mnc:I

    .line 245
    .line 246
    iget v7, v6, Landroid/content/res/Configuration;->mnc:I

    .line 247
    .line 248
    if-eq v4, v7, :cond_e

    .line 249
    .line 250
    iput v7, v5, Landroid/content/res/Configuration;->mnc:I

    .line 251
    .line 252
    :cond_e
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 253
    .line 254
    const/16 v7, 0x18

    .line 255
    .line 256
    if-lt v4, v7, :cond_f

    .line 257
    .line 258
    invoke-static {v3, v6, v5}, Lh/w;->a(Landroid/content/res/Configuration;Landroid/content/res/Configuration;Landroid/content/res/Configuration;)V

    .line 259
    .line 260
    .line 261
    goto :goto_5

    .line 262
    :cond_f
    iget-object v7, v3, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    .line 263
    .line 264
    iget-object v8, v6, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    .line 265
    .line 266
    invoke-static {v7, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 267
    .line 268
    .line 269
    move-result v7

    .line 270
    if-nez v7, :cond_10

    .line 271
    .line 272
    iget-object v7, v6, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    .line 273
    .line 274
    iput-object v7, v5, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    .line 275
    .line 276
    :cond_10
    :goto_5
    iget v7, v3, Landroid/content/res/Configuration;->touchscreen:I

    .line 277
    .line 278
    iget v8, v6, Landroid/content/res/Configuration;->touchscreen:I

    .line 279
    .line 280
    if-eq v7, v8, :cond_11

    .line 281
    .line 282
    iput v8, v5, Landroid/content/res/Configuration;->touchscreen:I

    .line 283
    .line 284
    :cond_11
    iget v7, v3, Landroid/content/res/Configuration;->keyboard:I

    .line 285
    .line 286
    iget v8, v6, Landroid/content/res/Configuration;->keyboard:I

    .line 287
    .line 288
    if-eq v7, v8, :cond_12

    .line 289
    .line 290
    iput v8, v5, Landroid/content/res/Configuration;->keyboard:I

    .line 291
    .line 292
    :cond_12
    iget v7, v3, Landroid/content/res/Configuration;->keyboardHidden:I

    .line 293
    .line 294
    iget v8, v6, Landroid/content/res/Configuration;->keyboardHidden:I

    .line 295
    .line 296
    if-eq v7, v8, :cond_13

    .line 297
    .line 298
    iput v8, v5, Landroid/content/res/Configuration;->keyboardHidden:I

    .line 299
    .line 300
    :cond_13
    iget v7, v3, Landroid/content/res/Configuration;->navigation:I

    .line 301
    .line 302
    iget v8, v6, Landroid/content/res/Configuration;->navigation:I

    .line 303
    .line 304
    if-eq v7, v8, :cond_14

    .line 305
    .line 306
    iput v8, v5, Landroid/content/res/Configuration;->navigation:I

    .line 307
    .line 308
    :cond_14
    iget v7, v3, Landroid/content/res/Configuration;->navigationHidden:I

    .line 309
    .line 310
    iget v8, v6, Landroid/content/res/Configuration;->navigationHidden:I

    .line 311
    .line 312
    if-eq v7, v8, :cond_15

    .line 313
    .line 314
    iput v8, v5, Landroid/content/res/Configuration;->navigationHidden:I

    .line 315
    .line 316
    :cond_15
    iget v7, v3, Landroid/content/res/Configuration;->orientation:I

    .line 317
    .line 318
    iget v8, v6, Landroid/content/res/Configuration;->orientation:I

    .line 319
    .line 320
    if-eq v7, v8, :cond_16

    .line 321
    .line 322
    iput v8, v5, Landroid/content/res/Configuration;->orientation:I

    .line 323
    .line 324
    :cond_16
    iget v7, v3, Landroid/content/res/Configuration;->screenLayout:I

    .line 325
    .line 326
    and-int/lit8 v7, v7, 0xf

    .line 327
    .line 328
    iget v8, v6, Landroid/content/res/Configuration;->screenLayout:I

    .line 329
    .line 330
    and-int/lit8 v8, v8, 0xf

    .line 331
    .line 332
    if-eq v7, v8, :cond_17

    .line 333
    .line 334
    iget v7, v5, Landroid/content/res/Configuration;->screenLayout:I

    .line 335
    .line 336
    or-int/2addr v7, v8

    .line 337
    iput v7, v5, Landroid/content/res/Configuration;->screenLayout:I

    .line 338
    .line 339
    :cond_17
    iget v7, v3, Landroid/content/res/Configuration;->screenLayout:I

    .line 340
    .line 341
    and-int/lit16 v7, v7, 0xc0

    .line 342
    .line 343
    iget v8, v6, Landroid/content/res/Configuration;->screenLayout:I

    .line 344
    .line 345
    and-int/lit16 v8, v8, 0xc0

    .line 346
    .line 347
    if-eq v7, v8, :cond_18

    .line 348
    .line 349
    iget v7, v5, Landroid/content/res/Configuration;->screenLayout:I

    .line 350
    .line 351
    or-int/2addr v7, v8

    .line 352
    iput v7, v5, Landroid/content/res/Configuration;->screenLayout:I

    .line 353
    .line 354
    :cond_18
    iget v7, v3, Landroid/content/res/Configuration;->screenLayout:I

    .line 355
    .line 356
    and-int/lit8 v7, v7, 0x30

    .line 357
    .line 358
    iget v8, v6, Landroid/content/res/Configuration;->screenLayout:I

    .line 359
    .line 360
    and-int/lit8 v8, v8, 0x30

    .line 361
    .line 362
    if-eq v7, v8, :cond_19

    .line 363
    .line 364
    iget v7, v5, Landroid/content/res/Configuration;->screenLayout:I

    .line 365
    .line 366
    or-int/2addr v7, v8

    .line 367
    iput v7, v5, Landroid/content/res/Configuration;->screenLayout:I

    .line 368
    .line 369
    :cond_19
    iget v7, v3, Landroid/content/res/Configuration;->screenLayout:I

    .line 370
    .line 371
    and-int/lit16 v7, v7, 0x300

    .line 372
    .line 373
    iget v8, v6, Landroid/content/res/Configuration;->screenLayout:I

    .line 374
    .line 375
    and-int/lit16 v8, v8, 0x300

    .line 376
    .line 377
    if-eq v7, v8, :cond_1a

    .line 378
    .line 379
    iget v7, v5, Landroid/content/res/Configuration;->screenLayout:I

    .line 380
    .line 381
    or-int/2addr v7, v8

    .line 382
    iput v7, v5, Landroid/content/res/Configuration;->screenLayout:I

    .line 383
    .line 384
    :cond_1a
    const/16 v7, 0x1a

    .line 385
    .line 386
    if-lt v4, v7, :cond_1c

    .line 387
    .line 388
    invoke-static {v3}, LC/e;->a(Landroid/content/res/Configuration;)I

    .line 389
    .line 390
    .line 391
    move-result v4

    .line 392
    and-int/lit8 v4, v4, 0x3

    .line 393
    .line 394
    invoke-static {v6}, LC/e;->a(Landroid/content/res/Configuration;)I

    .line 395
    .line 396
    .line 397
    move-result v7

    .line 398
    and-int/lit8 v7, v7, 0x3

    .line 399
    .line 400
    if-eq v4, v7, :cond_1b

    .line 401
    .line 402
    invoke-static {v5}, LC/e;->a(Landroid/content/res/Configuration;)I

    .line 403
    .line 404
    .line 405
    move-result v4

    .line 406
    invoke-static {v6}, LC/e;->a(Landroid/content/res/Configuration;)I

    .line 407
    .line 408
    .line 409
    move-result v7

    .line 410
    and-int/lit8 v7, v7, 0x3

    .line 411
    .line 412
    or-int/2addr v4, v7

    .line 413
    invoke-static {v5, v4}, LC/e;->l(Landroid/content/res/Configuration;I)V

    .line 414
    .line 415
    .line 416
    :cond_1b
    invoke-static {v3}, LC/e;->a(Landroid/content/res/Configuration;)I

    .line 417
    .line 418
    .line 419
    move-result v4

    .line 420
    and-int/lit8 v4, v4, 0xc

    .line 421
    .line 422
    invoke-static {v6}, LC/e;->a(Landroid/content/res/Configuration;)I

    .line 423
    .line 424
    .line 425
    move-result v7

    .line 426
    and-int/lit8 v7, v7, 0xc

    .line 427
    .line 428
    if-eq v4, v7, :cond_1c

    .line 429
    .line 430
    invoke-static {v5}, LC/e;->a(Landroid/content/res/Configuration;)I

    .line 431
    .line 432
    .line 433
    move-result v4

    .line 434
    invoke-static {v6}, LC/e;->a(Landroid/content/res/Configuration;)I

    .line 435
    .line 436
    .line 437
    move-result v7

    .line 438
    and-int/lit8 v7, v7, 0xc

    .line 439
    .line 440
    or-int/2addr v4, v7

    .line 441
    invoke-static {v5, v4}, LC/e;->l(Landroid/content/res/Configuration;I)V

    .line 442
    .line 443
    .line 444
    :cond_1c
    iget v4, v3, Landroid/content/res/Configuration;->uiMode:I

    .line 445
    .line 446
    and-int/lit8 v4, v4, 0xf

    .line 447
    .line 448
    iget v7, v6, Landroid/content/res/Configuration;->uiMode:I

    .line 449
    .line 450
    and-int/lit8 v7, v7, 0xf

    .line 451
    .line 452
    if-eq v4, v7, :cond_1d

    .line 453
    .line 454
    iget v4, v5, Landroid/content/res/Configuration;->uiMode:I

    .line 455
    .line 456
    or-int/2addr v4, v7

    .line 457
    iput v4, v5, Landroid/content/res/Configuration;->uiMode:I

    .line 458
    .line 459
    :cond_1d
    iget v4, v3, Landroid/content/res/Configuration;->uiMode:I

    .line 460
    .line 461
    and-int/lit8 v4, v4, 0x30

    .line 462
    .line 463
    iget v7, v6, Landroid/content/res/Configuration;->uiMode:I

    .line 464
    .line 465
    and-int/lit8 v7, v7, 0x30

    .line 466
    .line 467
    if-eq v4, v7, :cond_1e

    .line 468
    .line 469
    iget v4, v5, Landroid/content/res/Configuration;->uiMode:I

    .line 470
    .line 471
    or-int/2addr v4, v7

    .line 472
    iput v4, v5, Landroid/content/res/Configuration;->uiMode:I

    .line 473
    .line 474
    :cond_1e
    iget v4, v3, Landroid/content/res/Configuration;->screenWidthDp:I

    .line 475
    .line 476
    iget v7, v6, Landroid/content/res/Configuration;->screenWidthDp:I

    .line 477
    .line 478
    if-eq v4, v7, :cond_1f

    .line 479
    .line 480
    iput v7, v5, Landroid/content/res/Configuration;->screenWidthDp:I

    .line 481
    .line 482
    :cond_1f
    iget v4, v3, Landroid/content/res/Configuration;->screenHeightDp:I

    .line 483
    .line 484
    iget v7, v6, Landroid/content/res/Configuration;->screenHeightDp:I

    .line 485
    .line 486
    if-eq v4, v7, :cond_20

    .line 487
    .line 488
    iput v7, v5, Landroid/content/res/Configuration;->screenHeightDp:I

    .line 489
    .line 490
    :cond_20
    iget v4, v3, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    .line 491
    .line 492
    iget v7, v6, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    .line 493
    .line 494
    if-eq v4, v7, :cond_21

    .line 495
    .line 496
    iput v7, v5, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    .line 497
    .line 498
    :cond_21
    iget v3, v3, Landroid/content/res/Configuration;->densityDpi:I

    .line 499
    .line 500
    iget v4, v6, Landroid/content/res/Configuration;->densityDpi:I

    .line 501
    .line 502
    if-eq v3, v4, :cond_22

    .line 503
    .line 504
    iput v4, v5, Landroid/content/res/Configuration;->densityDpi:I

    .line 505
    .line 506
    :cond_22
    :goto_6
    invoke-static {p1, v0, v2, v5, v1}, Lh/D;->s(Landroid/content/Context;ILA/d;Landroid/content/res/Configuration;Z)Landroid/content/res/Configuration;

    .line 507
    .line 508
    .line 509
    move-result-object v0

    .line 510
    new-instance v1, Ll/c;

    .line 511
    .line 512
    const v2, 0x7f12012a

    .line 513
    .line 514
    .line 515
    invoke-direct {v1, p1, v2}, Ll/c;-><init>(Landroid/content/Context;I)V

    .line 516
    .line 517
    .line 518
    invoke-virtual {v1, v0}, Ll/c;->a(Landroid/content/res/Configuration;)V

    .line 519
    .line 520
    .line 521
    :try_start_3
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 522
    .line 523
    .line 524
    move-result-object p1
    :try_end_3
    .catch Ljava/lang/NullPointerException; {:try_start_3 .. :try_end_3} :catch_2

    .line 525
    if-eqz p1, :cond_23

    .line 526
    .line 527
    invoke-virtual {v1}, Ll/c;->getTheme()Landroid/content/res/Resources$Theme;

    .line 528
    .line 529
    .line 530
    move-result-object p1

    .line 531
    invoke-static {p1}, Lw/b;->i(Landroid/content/res/Resources$Theme;)V

    .line 532
    .line 533
    .line 534
    :catch_2
    :cond_23
    move-object p1, v1

    .line 535
    :goto_7
    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    .line 536
    .line 537
    .line 538
    return-void
.end method

.method public final closeOptionsMenu()V
    .locals 2

    .line 1
    invoke-virtual {p0}, Lh/l;->g()Lh/r;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lh/D;

    .line 6
    .line 7
    invoke-virtual {v0}, Lh/D;->A()V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    const/4 v1, 0x0

    .line 15
    invoke-virtual {v0, v1}, Landroid/view/Window;->hasFeature(I)Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    if-eqz v0, :cond_0

    .line 20
    .line 21
    invoke-super {p0}, Landroid/app/Activity;->closeOptionsMenu()V

    .line 22
    .line 23
    .line 24
    :cond_0
    return-void
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1

    .line 1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lh/l;->g()Lh/r;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    check-cast v0, Lh/D;

    .line 9
    .line 10
    invoke-virtual {v0}, Lh/D;->A()V

    .line 11
    .line 12
    .line 13
    invoke-super {p0, p1}, Lu/f;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    .line 14
    .line 15
    .line 16
    move-result p1

    .line 17
    return p1
.end method

.method public final dump(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 5

    .line 1
    invoke-super {p0, p1, p2, p3, p4}, Landroid/app/Activity;->dump(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    const/4 p2, 0x0

    .line 5
    if-eqz p4, :cond_5

    .line 6
    .line 7
    array-length v0, p4

    .line 8
    if-nez v0, :cond_0

    .line 9
    .line 10
    goto :goto_1

    .line 11
    :cond_0
    aget-object p4, p4, p2

    .line 12
    .line 13
    invoke-virtual {p4}, Ljava/lang/String;->hashCode()I

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    sparse-switch v0, :sswitch_data_0

    .line 18
    .line 19
    .line 20
    goto :goto_1

    .line 21
    :sswitch_0
    const-string v0, "--autofill"

    .line 22
    .line 23
    invoke-virtual {p4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 24
    .line 25
    .line 26
    move-result p4

    .line 27
    if-nez p4, :cond_1

    .line 28
    .line 29
    goto :goto_1

    .line 30
    :cond_1
    sget p4, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 31
    .line 32
    const/16 v0, 0x1a

    .line 33
    .line 34
    if-lt p4, v0, :cond_5

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :sswitch_1
    const-string v0, "--contentcapture"

    .line 38
    .line 39
    invoke-virtual {p4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    move-result p4

    .line 43
    if-nez p4, :cond_2

    .line 44
    .line 45
    goto :goto_1

    .line 46
    :cond_2
    sget p4, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 47
    .line 48
    const/16 v0, 0x1d

    .line 49
    .line 50
    if-lt p4, v0, :cond_5

    .line 51
    .line 52
    goto :goto_0

    .line 53
    :sswitch_2
    const-string v0, "--list-dumpables"

    .line 54
    .line 55
    invoke-virtual {p4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 56
    .line 57
    .line 58
    move-result p4

    .line 59
    if-nez p4, :cond_3

    .line 60
    .line 61
    goto :goto_1

    .line 62
    :sswitch_3
    const-string v0, "--dump-dumpable"

    .line 63
    .line 64
    invoke-virtual {p4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 65
    .line 66
    .line 67
    move-result p4

    .line 68
    if-nez p4, :cond_3

    .line 69
    .line 70
    goto :goto_1

    .line 71
    :cond_3
    sget p4, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 72
    .line 73
    const/16 v0, 0x21

    .line 74
    .line 75
    if-lt p4, v0, :cond_5

    .line 76
    .line 77
    goto :goto_0

    .line 78
    :sswitch_4
    const-string v0, "--translation"

    .line 79
    .line 80
    invoke-virtual {p4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 81
    .line 82
    .line 83
    move-result p4

    .line 84
    if-nez p4, :cond_4

    .line 85
    .line 86
    goto :goto_1

    .line 87
    :cond_4
    sget p4, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 88
    .line 89
    const/16 v0, 0x1f

    .line 90
    .line 91
    if-lt p4, v0, :cond_5

    .line 92
    .line 93
    :goto_0
    return-void

    .line 94
    :cond_5
    :goto_1
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 95
    .line 96
    .line 97
    const-string p4, "Local FragmentActivity "

    .line 98
    .line 99
    invoke-virtual {p3, p4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 100
    .line 101
    .line 102
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    .line 103
    .line 104
    .line 105
    move-result p4

    .line 106
    invoke-static {p4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 107
    .line 108
    .line 109
    move-result-object p4

    .line 110
    invoke-virtual {p3, p4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 111
    .line 112
    .line 113
    const-string p4, " State:"

    .line 114
    .line 115
    invoke-virtual {p3, p4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 116
    .line 117
    .line 118
    new-instance p4, Ljava/lang/StringBuilder;

    .line 119
    .line 120
    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    .line 121
    .line 122
    .line 123
    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 124
    .line 125
    .line 126
    const-string v0, "  "

    .line 127
    .line 128
    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 129
    .line 130
    .line 131
    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 132
    .line 133
    .line 134
    move-result-object p4

    .line 135
    invoke-virtual {p3, p4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 136
    .line 137
    .line 138
    const-string v0, "mCreated="

    .line 139
    .line 140
    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 141
    .line 142
    .line 143
    iget-boolean v0, p0, Lh/l;->A:Z

    .line 144
    .line 145
    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Z)V

    .line 146
    .line 147
    .line 148
    const-string v0, " mResumed="

    .line 149
    .line 150
    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 151
    .line 152
    .line 153
    iget-boolean v0, p0, Lh/l;->B:Z

    .line 154
    .line 155
    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Z)V

    .line 156
    .line 157
    .line 158
    const-string v0, " mStopped="

    .line 159
    .line 160
    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 161
    .line 162
    .line 163
    iget-boolean v0, p0, Lh/l;->C:Z

    .line 164
    .line 165
    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Z)V

    .line 166
    .line 167
    .line 168
    invoke-virtual {p0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    .line 169
    .line 170
    .line 171
    move-result-object v0

    .line 172
    if-eqz v0, :cond_8

    .line 173
    .line 174
    invoke-virtual {p0}, Lb/l;->c()Landroidx/lifecycle/N;

    .line 175
    .line 176
    .line 177
    move-result-object v0

    .line 178
    new-instance v1, LE/d;

    .line 179
    .line 180
    sget-object v2, LU/a;->c:LB2/a;

    .line 181
    .line 182
    invoke-direct {v1, v0, v2}, LE/d;-><init>(Landroidx/lifecycle/N;Landroidx/lifecycle/M;)V

    .line 183
    .line 184
    .line 185
    const-class v0, LU/a;

    .line 186
    .line 187
    invoke-virtual {v1, v0}, LE/d;->y(Ljava/lang/Class;)Landroidx/lifecycle/L;

    .line 188
    .line 189
    .line 190
    move-result-object v0

    .line 191
    check-cast v0, LU/a;

    .line 192
    .line 193
    iget-object v0, v0, LU/a;->b:Lq/j;

    .line 194
    .line 195
    iget v1, v0, Lq/j;->i:I

    .line 196
    .line 197
    if-lez v1, :cond_8

    .line 198
    .line 199
    invoke-virtual {p3, p4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 200
    .line 201
    .line 202
    const-string v1, "Loaders:"

    .line 203
    .line 204
    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 205
    .line 206
    .line 207
    iget v1, v0, Lq/j;->i:I

    .line 208
    .line 209
    if-gtz v1, :cond_6

    .line 210
    .line 211
    goto :goto_2

    .line 212
    :cond_6
    iget-object p1, v0, Lq/j;->h:[Ljava/lang/Object;

    .line 213
    .line 214
    aget-object p1, p1, p2

    .line 215
    .line 216
    if-nez p1, :cond_7

    .line 217
    .line 218
    invoke-virtual {p3, p4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 219
    .line 220
    .line 221
    const-string p1, "  #"

    .line 222
    .line 223
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 224
    .line 225
    .line 226
    iget-object p1, v0, Lq/j;->g:[I

    .line 227
    .line 228
    aget p1, p1, p2

    .line 229
    .line 230
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(I)V

    .line 231
    .line 232
    .line 233
    const-string p1, ": "

    .line 234
    .line 235
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 236
    .line 237
    .line 238
    const/4 p1, 0x0

    .line 239
    throw p1

    .line 240
    :cond_7
    new-instance p1, Ljava/lang/ClassCastException;

    .line 241
    .line 242
    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    .line 243
    .line 244
    .line 245
    throw p1

    .line 246
    :cond_8
    :goto_2
    iget-object p2, p0, Lh/l;->y:LE/d;

    .line 247
    .line 248
    iget-object p2, p2, LE/d;->h:Ljava/lang/Object;

    .line 249
    .line 250
    check-cast p2, LR/h;

    .line 251
    .line 252
    iget-object p2, p2, LR/h;->i:LR/s;

    .line 253
    .line 254
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 255
    .line 256
    .line 257
    new-instance p4, Ljava/lang/StringBuilder;

    .line 258
    .line 259
    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    .line 260
    .line 261
    .line 262
    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 263
    .line 264
    .line 265
    const-string v0, "    "

    .line 266
    .line 267
    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 268
    .line 269
    .line 270
    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 271
    .line 272
    .line 273
    move-result-object p4

    .line 274
    iget-object v0, p2, LR/s;->c:LM/v;

    .line 275
    .line 276
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 277
    .line 278
    .line 279
    iget-object v1, v0, LM/v;->h:Ljava/lang/Object;

    .line 280
    .line 281
    check-cast v1, Ljava/util/HashMap;

    .line 282
    .line 283
    invoke-virtual {v1}, Ljava/util/HashMap;->isEmpty()Z

    .line 284
    .line 285
    .line 286
    move-result v2

    .line 287
    if-nez v2, :cond_a

    .line 288
    .line 289
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 290
    .line 291
    .line 292
    const-string v2, "Active Fragments:"

    .line 293
    .line 294
    invoke-virtual {p3, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 295
    .line 296
    .line 297
    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 298
    .line 299
    .line 300
    move-result-object v1

    .line 301
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 302
    .line 303
    .line 304
    move-result-object v1

    .line 305
    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 306
    .line 307
    .line 308
    move-result v2

    .line 309
    if-eqz v2, :cond_a

    .line 310
    .line 311
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 312
    .line 313
    .line 314
    move-result-object v2

    .line 315
    if-nez v2, :cond_9

    .line 316
    .line 317
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 318
    .line 319
    .line 320
    const-string v2, "null"

    .line 321
    .line 322
    invoke-virtual {p3, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 323
    .line 324
    .line 325
    goto :goto_3

    .line 326
    :cond_9
    new-instance p1, Ljava/lang/ClassCastException;

    .line 327
    .line 328
    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    .line 329
    .line 330
    .line 331
    throw p1

    .line 332
    :cond_a
    iget-object v0, v0, LM/v;->g:Ljava/lang/Object;

    .line 333
    .line 334
    check-cast v0, Ljava/util/ArrayList;

    .line 335
    .line 336
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 337
    .line 338
    .line 339
    move-result v1

    .line 340
    const/4 v2, 0x0

    .line 341
    if-lez v1, :cond_d

    .line 342
    .line 343
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 344
    .line 345
    .line 346
    const-string v3, "Added Fragments:"

    .line 347
    .line 348
    invoke-virtual {p3, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 349
    .line 350
    .line 351
    if-gtz v1, :cond_b

    .line 352
    .line 353
    goto :goto_4

    .line 354
    :cond_b
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 355
    .line 356
    .line 357
    move-result-object p2

    .line 358
    if-nez p2, :cond_c

    .line 359
    .line 360
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 361
    .line 362
    .line 363
    const-string p1, "  #"

    .line 364
    .line 365
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 366
    .line 367
    .line 368
    invoke-virtual {p3, v2}, Ljava/io/PrintWriter;->print(I)V

    .line 369
    .line 370
    .line 371
    const-string p1, ": "

    .line 372
    .line 373
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 374
    .line 375
    .line 376
    const/4 p1, 0x0

    .line 377
    throw p1

    .line 378
    :cond_c
    new-instance p1, Ljava/lang/ClassCastException;

    .line 379
    .line 380
    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    .line 381
    .line 382
    .line 383
    throw p1

    .line 384
    :cond_d
    :goto_4
    iget-object v0, p2, LR/s;->d:Ljava/util/ArrayList;

    .line 385
    .line 386
    if-eqz v0, :cond_e

    .line 387
    .line 388
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 389
    .line 390
    .line 391
    move-result v0

    .line 392
    if-lez v0, :cond_e

    .line 393
    .line 394
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 395
    .line 396
    .line 397
    const-string v1, "Back Stack:"

    .line 398
    .line 399
    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 400
    .line 401
    .line 402
    const/4 v1, 0x0

    .line 403
    :goto_5
    if-ge v1, v0, :cond_e

    .line 404
    .line 405
    iget-object v3, p2, LR/s;->d:Ljava/util/ArrayList;

    .line 406
    .line 407
    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 408
    .line 409
    .line 410
    move-result-object v3

    .line 411
    check-cast v3, LR/a;

    .line 412
    .line 413
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 414
    .line 415
    .line 416
    const-string v4, "  #"

    .line 417
    .line 418
    invoke-virtual {p3, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 419
    .line 420
    .line 421
    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(I)V

    .line 422
    .line 423
    .line 424
    const-string v4, ": "

    .line 425
    .line 426
    invoke-virtual {p3, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 427
    .line 428
    .line 429
    invoke-virtual {v3}, LR/a;->toString()Ljava/lang/String;

    .line 430
    .line 431
    .line 432
    move-result-object v4

    .line 433
    invoke-virtual {p3, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 434
    .line 435
    .line 436
    const/4 v4, 0x1

    .line 437
    invoke-virtual {v3, p4, p3, v4}, LR/a;->b(Ljava/lang/String;Ljava/io/PrintWriter;Z)V

    .line 438
    .line 439
    .line 440
    add-int/lit8 v1, v1, 0x1

    .line 441
    .line 442
    goto :goto_5

    .line 443
    :cond_e
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 444
    .line 445
    .line 446
    new-instance p4, Ljava/lang/StringBuilder;

    .line 447
    .line 448
    const-string v0, "Back Stack Index: "

    .line 449
    .line 450
    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 451
    .line 452
    .line 453
    iget-object v0, p2, LR/s;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 454
    .line 455
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    .line 456
    .line 457
    .line 458
    move-result v0

    .line 459
    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 460
    .line 461
    .line 462
    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 463
    .line 464
    .line 465
    move-result-object p4

    .line 466
    invoke-virtual {p3, p4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 467
    .line 468
    .line 469
    iget-object p4, p2, LR/s;->a:Ljava/util/ArrayList;

    .line 470
    .line 471
    monitor-enter p4

    .line 472
    :try_start_0
    iget-object v0, p2, LR/s;->a:Ljava/util/ArrayList;

    .line 473
    .line 474
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 475
    .line 476
    .line 477
    move-result v0

    .line 478
    if-lez v0, :cond_f

    .line 479
    .line 480
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 481
    .line 482
    .line 483
    const-string v1, "Pending Actions:"

    .line 484
    .line 485
    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 486
    .line 487
    .line 488
    :goto_6
    if-ge v2, v0, :cond_f

    .line 489
    .line 490
    iget-object v1, p2, LR/s;->a:Ljava/util/ArrayList;

    .line 491
    .line 492
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 493
    .line 494
    .line 495
    move-result-object v1

    .line 496
    check-cast v1, LR/a;

    .line 497
    .line 498
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 499
    .line 500
    .line 501
    const-string v3, "  #"

    .line 502
    .line 503
    invoke-virtual {p3, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 504
    .line 505
    .line 506
    invoke-virtual {p3, v2}, Ljava/io/PrintWriter;->print(I)V

    .line 507
    .line 508
    .line 509
    const-string v3, ": "

    .line 510
    .line 511
    invoke-virtual {p3, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 512
    .line 513
    .line 514
    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 515
    .line 516
    .line 517
    add-int/lit8 v2, v2, 0x1

    .line 518
    .line 519
    goto :goto_6

    .line 520
    :catchall_0
    move-exception p1

    .line 521
    goto :goto_7

    .line 522
    :cond_f
    monitor-exit p4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 523
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 524
    .line 525
    .line 526
    const-string p4, "FragmentManager misc state:"

    .line 527
    .line 528
    invoke-virtual {p3, p4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 529
    .line 530
    .line 531
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 532
    .line 533
    .line 534
    const-string p4, "  mHost="

    .line 535
    .line 536
    invoke-virtual {p3, p4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 537
    .line 538
    .line 539
    iget-object p4, p2, LR/s;->r:LR/h;

    .line 540
    .line 541
    invoke-virtual {p3, p4}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 542
    .line 543
    .line 544
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 545
    .line 546
    .line 547
    const-string p4, "  mContainer="

    .line 548
    .line 549
    invoke-virtual {p3, p4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 550
    .line 551
    .line 552
    iget-object p4, p2, LR/s;->s:LR/h;

    .line 553
    .line 554
    invoke-virtual {p3, p4}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 555
    .line 556
    .line 557
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 558
    .line 559
    .line 560
    const-string p1, "  mCurState="

    .line 561
    .line 562
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 563
    .line 564
    .line 565
    iget p1, p2, LR/s;->q:I

    .line 566
    .line 567
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(I)V

    .line 568
    .line 569
    .line 570
    const-string p1, " mStateSaved="

    .line 571
    .line 572
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 573
    .line 574
    .line 575
    iget-boolean p1, p2, LR/s;->y:Z

    .line 576
    .line 577
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Z)V

    .line 578
    .line 579
    .line 580
    const-string p1, " mStopped="

    .line 581
    .line 582
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 583
    .line 584
    .line 585
    iget-boolean p1, p2, LR/s;->z:Z

    .line 586
    .line 587
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Z)V

    .line 588
    .line 589
    .line 590
    const-string p1, " mDestroyed="

    .line 591
    .line 592
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 593
    .line 594
    .line 595
    iget-boolean p1, p2, LR/s;->A:Z

    .line 596
    .line 597
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->println(Z)V

    .line 598
    .line 599
    .line 600
    return-void

    .line 601
    :goto_7
    :try_start_1
    monitor-exit p4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 602
    throw p1

    :sswitch_data_0
    .sparse-switch
        -0x2673d6ef -> :sswitch_4
        0x5fd0f67 -> :sswitch_3
        0x1c2b8816 -> :sswitch_2
        0x4519f64d -> :sswitch_1
        0x56b9c952 -> :sswitch_0
    .end sparse-switch
.end method

.method public final findViewById(I)Landroid/view/View;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lh/l;->g()Lh/r;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lh/D;

    .line 6
    .line 7
    invoke-virtual {v0}, Lh/D;->v()V

    .line 8
    .line 9
    .line 10
    iget-object v0, v0, Lh/D;->r:Landroid/view/Window;

    .line 11
    .line 12
    invoke-virtual {v0, p1}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    return-object p1
.end method

.method public final g()Lh/r;
    .locals 2

    .line 1
    iget-object v0, p0, Lh/l;->D:Lh/D;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    sget-object v0, Lh/r;->g:Lh/p;

    .line 6
    .line 7
    new-instance v0, Lh/D;

    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    invoke-direct {v0, p0, v1, p0, p0}, Lh/D;-><init>(Landroid/content/Context;Landroid/view/Window;Lh/m;Ljava/lang/Object;)V

    .line 11
    .line 12
    .line 13
    iput-object v0, p0, Lh/l;->D:Lh/D;

    .line 14
    .line 15
    :cond_0
    iget-object v0, p0, Lh/l;->D:Lh/D;

    .line 16
    .line 17
    return-object v0
.end method

.method public final getMenuInflater()Landroid/view/MenuInflater;
    .locals 3

    .line 1
    invoke-virtual {p0}, Lh/l;->g()Lh/r;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lh/D;

    .line 6
    .line 7
    iget-object v1, v0, Lh/D;->v:Ll/h;

    .line 8
    .line 9
    if-nez v1, :cond_1

    .line 10
    .line 11
    invoke-virtual {v0}, Lh/D;->A()V

    .line 12
    .line 13
    .line 14
    new-instance v1, Ll/h;

    .line 15
    .line 16
    iget-object v2, v0, Lh/D;->u:Lh/O;

    .line 17
    .line 18
    if-eqz v2, :cond_0

    .line 19
    .line 20
    invoke-virtual {v2}, Lh/O;->Q()Landroid/content/Context;

    .line 21
    .line 22
    .line 23
    move-result-object v2

    .line 24
    goto :goto_0

    .line 25
    :cond_0
    iget-object v2, v0, Lh/D;->q:Landroid/content/Context;

    .line 26
    .line 27
    :goto_0
    invoke-direct {v1, v2}, Ll/h;-><init>(Landroid/content/Context;)V

    .line 28
    .line 29
    .line 30
    iput-object v1, v0, Lh/D;->v:Ll/h;

    .line 31
    .line 32
    :cond_1
    iget-object v0, v0, Lh/D;->v:Ll/h;

    .line 33
    .line 34
    return-object v0
.end method

.method public final getResources()Landroid/content/res/Resources;
    .locals 1

    .line 1
    sget v0, Ln/j1;->a:I

    .line 2
    .line 3
    invoke-super {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    return-object v0
.end method

.method public final h()V
    .locals 3

    .line 1
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    const-string v1, "<this>"

    .line 10
    .line 11
    invoke-static {v0, v1}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    const v2, 0x7f0a0162

    .line 15
    .line 16
    .line 17
    invoke-virtual {v0, v2, p0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    invoke-static {v0, v1}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    const v2, 0x7f0a0165

    .line 32
    .line 33
    .line 34
    invoke-virtual {v0, v2, p0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    invoke-static {v0, v1}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    const v2, 0x7f0a0164

    .line 49
    .line 50
    .line 51
    invoke-virtual {v0, v2, p0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 55
    .line 56
    .line 57
    move-result-object v0

    .line 58
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 59
    .line 60
    .line 61
    move-result-object v0

    .line 62
    invoke-static {v0, v1}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 63
    .line 64
    .line 65
    const v1, 0x7f0a0163

    .line 66
    .line 67
    .line 68
    invoke-virtual {v0, v1, p0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 69
    .line 70
    .line 71
    return-void
.end method

.method public final i()V
    .locals 10

    .line 1
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lh/l;->y:LE/d;

    .line 5
    .line 6
    iget-object v0, v0, LE/d;->h:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v0, LR/h;

    .line 9
    .line 10
    iget-object v0, v0, LR/h;->i:LR/s;

    .line 11
    .line 12
    const/4 v1, 0x1

    .line 13
    iput-boolean v1, v0, LR/s;->A:Z

    .line 14
    .line 15
    invoke-virtual {v0, v1}, LR/s;->e(Z)Z

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0}, LR/s;->b()Ljava/util/HashSet;

    .line 19
    .line 20
    .line 21
    move-result-object v2

    .line 22
    invoke-virtual {v2}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 23
    .line 24
    .line 25
    move-result-object v2

    .line 26
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 27
    .line 28
    .line 29
    move-result v3

    .line 30
    const/4 v4, 0x0

    .line 31
    if-nez v3, :cond_10

    .line 32
    .line 33
    iget-object v2, v0, LR/s;->r:LR/h;

    .line 34
    .line 35
    instance-of v3, v2, Landroidx/lifecycle/O;

    .line 36
    .line 37
    iget-object v5, v0, LR/s;->c:LM/v;

    .line 38
    .line 39
    if-eqz v3, :cond_0

    .line 40
    .line 41
    iget-object v1, v5, LM/v;->j:Ljava/lang/Object;

    .line 42
    .line 43
    check-cast v1, LR/u;

    .line 44
    .line 45
    iget-boolean v1, v1, LR/u;->e:Z

    .line 46
    .line 47
    goto :goto_0

    .line 48
    :cond_0
    iget-object v2, v2, LR/h;->g:Lh/l;

    .line 49
    .line 50
    instance-of v3, v2, Landroid/app/Activity;

    .line 51
    .line 52
    if-eqz v3, :cond_1

    .line 53
    .line 54
    invoke-virtual {v2}, Landroid/app/Activity;->isChangingConfigurations()Z

    .line 55
    .line 56
    .line 57
    move-result v2

    .line 58
    xor-int/2addr v1, v2

    .line 59
    :cond_1
    :goto_0
    if-eqz v1, :cond_6

    .line 60
    .line 61
    iget-object v1, v0, LR/s;->i:Ljava/util/Map;

    .line 62
    .line 63
    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 64
    .line 65
    .line 66
    move-result-object v1

    .line 67
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 68
    .line 69
    .line 70
    move-result-object v1

    .line 71
    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 72
    .line 73
    .line 74
    move-result v2

    .line 75
    if-eqz v2, :cond_6

    .line 76
    .line 77
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object v2

    .line 81
    check-cast v2, LR/c;

    .line 82
    .line 83
    iget-object v2, v2, LR/c;->g:Ljava/util/ArrayList;

    .line 84
    .line 85
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 86
    .line 87
    .line 88
    move-result-object v2

    .line 89
    :cond_3
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 90
    .line 91
    .line 92
    move-result v3

    .line 93
    if-eqz v3, :cond_2

    .line 94
    .line 95
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    move-result-object v3

    .line 99
    check-cast v3, Ljava/lang/String;

    .line 100
    .line 101
    iget-object v6, v5, LM/v;->j:Ljava/lang/Object;

    .line 102
    .line 103
    check-cast v6, LR/u;

    .line 104
    .line 105
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 106
    .line 107
    .line 108
    const/4 v7, 0x3

    .line 109
    const-string v8, "FragmentManager"

    .line 110
    .line 111
    invoke-static {v8, v7}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    .line 112
    .line 113
    .line 114
    move-result v7

    .line 115
    if-eqz v7, :cond_4

    .line 116
    .line 117
    new-instance v7, Ljava/lang/StringBuilder;

    .line 118
    .line 119
    const-string v9, "Clearing non-config state for saved state of Fragment "

    .line 120
    .line 121
    invoke-direct {v7, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 122
    .line 123
    .line 124
    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 125
    .line 126
    .line 127
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 128
    .line 129
    .line 130
    move-result-object v7

    .line 131
    invoke-static {v8, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    .line 133
    .line 134
    :cond_4
    iget-object v7, v6, LR/u;->c:Ljava/util/HashMap;

    .line 135
    .line 136
    invoke-virtual {v7, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    .line 138
    .line 139
    move-result-object v8

    .line 140
    check-cast v8, LR/u;

    .line 141
    .line 142
    if-eqz v8, :cond_5

    .line 143
    .line 144
    invoke-virtual {v8}, LR/u;->b()V

    .line 145
    .line 146
    .line 147
    invoke-virtual {v7, v3}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 148
    .line 149
    .line 150
    :cond_5
    iget-object v6, v6, LR/u;->d:Ljava/util/HashMap;

    .line 151
    .line 152
    invoke-virtual {v6, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 153
    .line 154
    .line 155
    move-result-object v7

    .line 156
    check-cast v7, Landroidx/lifecycle/N;

    .line 157
    .line 158
    if-eqz v7, :cond_3

    .line 159
    .line 160
    invoke-virtual {v7}, Landroidx/lifecycle/N;->a()V

    .line 161
    .line 162
    .line 163
    invoke-virtual {v6, v3}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 164
    .line 165
    .line 166
    goto :goto_1

    .line 167
    :cond_6
    const/4 v1, -0x1

    .line 168
    invoke-virtual {v0, v1}, LR/s;->c(I)V

    .line 169
    .line 170
    .line 171
    iget-object v1, v0, LR/s;->r:LR/h;

    .line 172
    .line 173
    instance-of v2, v1, Lv/h;

    .line 174
    .line 175
    const-string v3, "listener"

    .line 176
    .line 177
    if-eqz v2, :cond_7

    .line 178
    .line 179
    iget-object v1, v1, LR/h;->j:Lh/l;

    .line 180
    .line 181
    iget-object v2, v0, LR/s;->m:LR/k;

    .line 182
    .line 183
    invoke-static {v2, v3}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 184
    .line 185
    .line 186
    iget-object v1, v1, Lb/l;->p:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 187
    .line 188
    invoke-virtual {v1, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 189
    .line 190
    .line 191
    :cond_7
    iget-object v1, v0, LR/s;->r:LR/h;

    .line 192
    .line 193
    instance-of v2, v1, Lv/g;

    .line 194
    .line 195
    if-eqz v2, :cond_8

    .line 196
    .line 197
    iget-object v1, v1, LR/h;->j:Lh/l;

    .line 198
    .line 199
    iget-object v2, v0, LR/s;->l:LR/k;

    .line 200
    .line 201
    invoke-static {v2, v3}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 202
    .line 203
    .line 204
    iget-object v1, v1, Lb/l;->o:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 205
    .line 206
    invoke-virtual {v1, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 207
    .line 208
    .line 209
    :cond_8
    iget-object v1, v0, LR/s;->r:LR/h;

    .line 210
    .line 211
    instance-of v2, v1, Lu/j;

    .line 212
    .line 213
    if-eqz v2, :cond_9

    .line 214
    .line 215
    iget-object v1, v1, LR/h;->j:Lh/l;

    .line 216
    .line 217
    iget-object v2, v0, LR/s;->n:LR/k;

    .line 218
    .line 219
    invoke-static {v2, v3}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 220
    .line 221
    .line 222
    iget-object v1, v1, Lb/l;->r:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 223
    .line 224
    invoke-virtual {v1, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 225
    .line 226
    .line 227
    :cond_9
    iget-object v1, v0, LR/s;->r:LR/h;

    .line 228
    .line 229
    instance-of v2, v1, Lu/k;

    .line 230
    .line 231
    if-eqz v2, :cond_a

    .line 232
    .line 233
    iget-object v1, v1, LR/h;->j:Lh/l;

    .line 234
    .line 235
    iget-object v2, v0, LR/s;->o:LR/k;

    .line 236
    .line 237
    invoke-static {v2, v3}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 238
    .line 239
    .line 240
    iget-object v1, v1, Lb/l;->s:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 241
    .line 242
    invoke-virtual {v1, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 243
    .line 244
    .line 245
    :cond_a
    iget-object v1, v0, LR/s;->r:LR/h;

    .line 246
    .line 247
    instance-of v2, v1, LE/n;

    .line 248
    .line 249
    if-eqz v2, :cond_c

    .line 250
    .line 251
    iget-object v1, v1, LR/h;->j:Lh/l;

    .line 252
    .line 253
    const-string v2, "provider"

    .line 254
    .line 255
    iget-object v3, v0, LR/s;->p:LR/n;

    .line 256
    .line 257
    invoke-static {v3, v2}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 258
    .line 259
    .line 260
    iget-object v1, v1, Lb/l;->i:LE/o;

    .line 261
    .line 262
    iget-object v2, v1, LE/o;->h:Ljava/lang/Object;

    .line 263
    .line 264
    check-cast v2, Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 265
    .line 266
    invoke-virtual {v2, v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 267
    .line 268
    .line 269
    iget-object v2, v1, LE/o;->i:Ljava/lang/Object;

    .line 270
    .line 271
    check-cast v2, Ljava/util/HashMap;

    .line 272
    .line 273
    invoke-virtual {v2, v3}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 274
    .line 275
    .line 276
    move-result-object v2

    .line 277
    if-nez v2, :cond_b

    .line 278
    .line 279
    iget-object v1, v1, LE/o;->g:Ljava/lang/Object;

    .line 280
    .line 281
    check-cast v1, Ljava/lang/Runnable;

    .line 282
    .line 283
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 284
    .line 285
    .line 286
    goto :goto_2

    .line 287
    :cond_b
    new-instance v0, Ljava/lang/ClassCastException;

    .line 288
    .line 289
    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    .line 290
    .line 291
    .line 292
    throw v0

    .line 293
    :cond_c
    :goto_2
    iput-object v4, v0, LR/s;->r:LR/h;

    .line 294
    .line 295
    iput-object v4, v0, LR/s;->s:LR/h;

    .line 296
    .line 297
    iget-object v1, v0, LR/s;->f:Lb/B;

    .line 298
    .line 299
    if-eqz v1, :cond_e

    .line 300
    .line 301
    iget-object v1, v0, LR/s;->g:LR/m;

    .line 302
    .line 303
    iget-object v1, v1, LR/m;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 304
    .line 305
    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    .line 306
    .line 307
    .line 308
    move-result-object v1

    .line 309
    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 310
    .line 311
    .line 312
    move-result v2

    .line 313
    if-eqz v2, :cond_d

    .line 314
    .line 315
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 316
    .line 317
    .line 318
    move-result-object v2

    .line 319
    check-cast v2, Lb/c;

    .line 320
    .line 321
    invoke-interface {v2}, Lb/c;->cancel()V

    .line 322
    .line 323
    .line 324
    goto :goto_3

    .line 325
    :cond_d
    iput-object v4, v0, LR/s;->f:Lb/B;

    .line 326
    .line 327
    :cond_e
    iget-object v1, v0, LR/s;->u:LB/c;

    .line 328
    .line 329
    if-eqz v1, :cond_f

    .line 330
    .line 331
    invoke-virtual {v1}, LB/c;->Y()V

    .line 332
    .line 333
    .line 334
    iget-object v1, v0, LR/s;->v:LB/c;

    .line 335
    .line 336
    invoke-virtual {v1}, LB/c;->Y()V

    .line 337
    .line 338
    .line 339
    iget-object v0, v0, LR/s;->w:LB/c;

    .line 340
    .line 341
    invoke-virtual {v0}, LB/c;->Y()V

    .line 342
    .line 343
    .line 344
    :cond_f
    iget-object v0, p0, Lh/l;->z:Landroidx/lifecycle/w;

    .line 345
    .line 346
    sget-object v1, Landroidx/lifecycle/m;->ON_DESTROY:Landroidx/lifecycle/m;

    .line 347
    .line 348
    invoke-virtual {v0, v1}, Landroidx/lifecycle/w;->s(Landroidx/lifecycle/m;)V

    .line 349
    .line 350
    .line 351
    return-void

    .line 352
    :cond_10
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 353
    .line 354
    .line 355
    move-result-object v0

    .line 356
    check-cast v0, LR/z;

    .line 357
    .line 358
    invoke-virtual {v0}, LR/z;->a()V

    .line 359
    .line 360
    .line 361
    throw v4
.end method

.method public final invalidateOptionsMenu()V
    .locals 2

    .line 1
    invoke-virtual {p0}, Lh/l;->g()Lh/r;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lh/D;

    .line 6
    .line 7
    iget-object v1, v0, Lh/D;->u:Lh/O;

    .line 8
    .line 9
    if-eqz v1, :cond_0

    .line 10
    .line 11
    invoke-virtual {v0}, Lh/D;->A()V

    .line 12
    .line 13
    .line 14
    iget-object v1, v0, Lh/D;->u:Lh/O;

    .line 15
    .line 16
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 17
    .line 18
    .line 19
    const/4 v1, 0x0

    .line 20
    invoke-virtual {v0, v1}, Lh/D;->B(I)V

    .line 21
    .line 22
    .line 23
    :cond_0
    return-void
.end method

.method public final j(ILandroid/view/MenuItem;)Z
    .locals 2

    .line 1
    invoke-super {p0, p1, p2}, Lb/l;->onMenuItemSelected(ILandroid/view/MenuItem;)Z

    .line 2
    .line 3
    .line 4
    move-result p2

    .line 5
    const/4 v0, 0x1

    .line 6
    if-eqz p2, :cond_0

    .line 7
    .line 8
    return v0

    .line 9
    :cond_0
    const/4 p2, 0x6

    .line 10
    const/4 v1, 0x0

    .line 11
    if-ne p1, p2, :cond_3

    .line 12
    .line 13
    iget-object p1, p0, Lh/l;->y:LE/d;

    .line 14
    .line 15
    iget-object p1, p1, LE/d;->h:Ljava/lang/Object;

    .line 16
    .line 17
    check-cast p1, LR/h;

    .line 18
    .line 19
    iget-object p1, p1, LR/h;->i:LR/s;

    .line 20
    .line 21
    iget p2, p1, LR/s;->q:I

    .line 22
    .line 23
    if-ge p2, v0, :cond_1

    .line 24
    .line 25
    goto :goto_1

    .line 26
    :cond_1
    iget-object p1, p1, LR/s;->c:LM/v;

    .line 27
    .line 28
    invoke-virtual {p1}, LM/v;->h()Ljava/util/List;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 37
    .line 38
    .line 39
    move-result p2

    .line 40
    if-eqz p2, :cond_3

    .line 41
    .line 42
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    move-result-object p2

    .line 46
    if-nez p2, :cond_2

    .line 47
    .line 48
    goto :goto_0

    .line 49
    :cond_2
    new-instance p1, Ljava/lang/ClassCastException;

    .line 50
    .line 51
    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    .line 52
    .line 53
    .line 54
    throw p1

    .line 55
    :cond_3
    :goto_1
    return v1
.end method

.method public final k()V
    .locals 2

    .line 1
    invoke-super {p0}, Landroid/app/Activity;->onPostResume()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lh/l;->z:Landroidx/lifecycle/w;

    .line 5
    .line 6
    sget-object v1, Landroidx/lifecycle/m;->ON_RESUME:Landroidx/lifecycle/m;

    .line 7
    .line 8
    invoke-virtual {v0, v1}, Landroidx/lifecycle/w;->s(Landroidx/lifecycle/m;)V

    .line 9
    .line 10
    .line 11
    iget-object v0, p0, Lh/l;->y:LE/d;

    .line 12
    .line 13
    iget-object v0, v0, LE/d;->h:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast v0, LR/h;

    .line 16
    .line 17
    iget-object v0, v0, LR/h;->i:LR/s;

    .line 18
    .line 19
    const/4 v1, 0x0

    .line 20
    iput-boolean v1, v0, LR/s;->y:Z

    .line 21
    .line 22
    iput-boolean v1, v0, LR/s;->z:Z

    .line 23
    .line 24
    iget-object v1, v0, LR/s;->E:LR/u;

    .line 25
    .line 26
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 27
    .line 28
    .line 29
    const/4 v1, 0x7

    .line 30
    invoke-virtual {v0, v1}, LR/s;->c(I)V

    .line 31
    .line 32
    .line 33
    return-void
.end method

.method public final l()V
    .locals 5

    .line 1
    iget-object v0, p0, Lh/l;->y:LE/d;

    .line 2
    .line 3
    invoke-virtual {v0}, LE/d;->H()V

    .line 4
    .line 5
    .line 6
    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    .line 7
    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    iput-boolean v1, p0, Lh/l;->C:Z

    .line 11
    .line 12
    iget-boolean v2, p0, Lh/l;->A:Z

    .line 13
    .line 14
    const/4 v3, 0x1

    .line 15
    iget-object v0, v0, LE/d;->h:Ljava/lang/Object;

    .line 16
    .line 17
    check-cast v0, LR/h;

    .line 18
    .line 19
    if-nez v2, :cond_0

    .line 20
    .line 21
    iput-boolean v3, p0, Lh/l;->A:Z

    .line 22
    .line 23
    iget-object v2, v0, LR/h;->i:LR/s;

    .line 24
    .line 25
    iput-boolean v1, v2, LR/s;->y:Z

    .line 26
    .line 27
    iput-boolean v1, v2, LR/s;->z:Z

    .line 28
    .line 29
    iget-object v4, v2, LR/s;->E:LR/u;

    .line 30
    .line 31
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 32
    .line 33
    .line 34
    const/4 v4, 0x4

    .line 35
    invoke-virtual {v2, v4}, LR/s;->c(I)V

    .line 36
    .line 37
    .line 38
    :cond_0
    iget-object v2, v0, LR/h;->i:LR/s;

    .line 39
    .line 40
    invoke-virtual {v2, v3}, LR/s;->e(Z)Z

    .line 41
    .line 42
    .line 43
    iget-object v2, p0, Lh/l;->z:Landroidx/lifecycle/w;

    .line 44
    .line 45
    sget-object v3, Landroidx/lifecycle/m;->ON_START:Landroidx/lifecycle/m;

    .line 46
    .line 47
    invoke-virtual {v2, v3}, Landroidx/lifecycle/w;->s(Landroidx/lifecycle/m;)V

    .line 48
    .line 49
    .line 50
    iget-object v0, v0, LR/h;->i:LR/s;

    .line 51
    .line 52
    iput-boolean v1, v0, LR/s;->y:Z

    .line 53
    .line 54
    iput-boolean v1, v0, LR/s;->z:Z

    .line 55
    .line 56
    iget-object v1, v0, LR/s;->E:LR/u;

    .line 57
    .line 58
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 59
    .line 60
    .line 61
    const/4 v1, 0x5

    .line 62
    invoke-virtual {v0, v1}, LR/s;->c(I)V

    .line 63
    .line 64
    .line 65
    return-void
.end method

.method public final m()V
    .locals 4

    .line 1
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x1

    .line 5
    iput-boolean v0, p0, Lh/l;->C:Z

    .line 6
    .line 7
    iget-object v1, p0, Lh/l;->y:LE/d;

    .line 8
    .line 9
    iget-object v2, v1, LE/d;->h:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v2, LR/h;

    .line 12
    .line 13
    iget-object v2, v2, LR/h;->i:LR/s;

    .line 14
    .line 15
    iget-object v2, v2, LR/s;->c:LM/v;

    .line 16
    .line 17
    invoke-virtual {v2}, LM/v;->h()Ljava/util/List;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 26
    .line 27
    .line 28
    move-result v3

    .line 29
    if-eqz v3, :cond_1

    .line 30
    .line 31
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v3

    .line 35
    if-nez v3, :cond_0

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_0
    new-instance v0, Ljava/lang/ClassCastException;

    .line 39
    .line 40
    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    .line 41
    .line 42
    .line 43
    throw v0

    .line 44
    :cond_1
    iget-object v1, v1, LE/d;->h:Ljava/lang/Object;

    .line 45
    .line 46
    check-cast v1, LR/h;

    .line 47
    .line 48
    iget-object v1, v1, LR/h;->i:LR/s;

    .line 49
    .line 50
    iput-boolean v0, v1, LR/s;->z:Z

    .line 51
    .line 52
    iget-object v0, v1, LR/s;->E:LR/u;

    .line 53
    .line 54
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 55
    .line 56
    .line 57
    const/4 v0, 0x4

    .line 58
    invoke-virtual {v1, v0}, LR/s;->c(I)V

    .line 59
    .line 60
    .line 61
    iget-object v0, p0, Lh/l;->z:Landroidx/lifecycle/w;

    .line 62
    .line 63
    sget-object v1, Landroidx/lifecycle/m;->ON_STOP:Landroidx/lifecycle/m;

    .line 64
    .line 65
    invoke-virtual {v0, v1}, Landroidx/lifecycle/w;->s(Landroidx/lifecycle/m;)V

    .line 66
    .line 67
    .line 68
    return-void
.end method

.method public final onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lh/l;->y:LE/d;

    .line 2
    .line 3
    invoke-virtual {v0}, LE/d;->H()V

    .line 4
    .line 5
    .line 6
    invoke-super {p0, p1, p2, p3}, Lb/l;->onActivityResult(IILandroid/content/Intent;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 3

    .line 1
    invoke-super {p0, p1}, Lb/l;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lh/l;->g()Lh/r;

    .line 5
    .line 6
    .line 7
    move-result-object p1

    .line 8
    check-cast p1, Lh/D;

    .line 9
    .line 10
    iget-boolean v0, p1, Lh/D;->L:Z

    .line 11
    .line 12
    if-eqz v0, :cond_0

    .line 13
    .line 14
    iget-boolean v0, p1, Lh/D;->F:Z

    .line 15
    .line 16
    if-eqz v0, :cond_0

    .line 17
    .line 18
    invoke-virtual {p1}, Lh/D;->A()V

    .line 19
    .line 20
    .line 21
    iget-object v0, p1, Lh/D;->u:Lh/O;

    .line 22
    .line 23
    if-eqz v0, :cond_0

    .line 24
    .line 25
    iget-object v1, v0, Lh/O;->j:Landroid/content/Context;

    .line 26
    .line 27
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    const/high16 v2, 0x7f050000

    .line 32
    .line 33
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    .line 34
    .line 35
    .line 36
    move-result v1

    .line 37
    invoke-virtual {v0, v1}, Lh/O;->T(Z)V

    .line 38
    .line 39
    .line 40
    :cond_0
    invoke-static {}, Ln/s;->a()Ln/s;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    iget-object v1, p1, Lh/D;->q:Landroid/content/Context;

    .line 45
    .line 46
    monitor-enter v0

    .line 47
    :try_start_0
    iget-object v2, v0, Ln/s;->a:Ln/N0;

    .line 48
    .line 49
    invoke-virtual {v2, v1}, Ln/N0;->l(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 50
    .line 51
    .line 52
    monitor-exit v0

    .line 53
    new-instance v0, Landroid/content/res/Configuration;

    .line 54
    .line 55
    iget-object v1, p1, Lh/D;->q:Landroid/content/Context;

    .line 56
    .line 57
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 58
    .line 59
    .line 60
    move-result-object v1

    .line 61
    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 62
    .line 63
    .line 64
    move-result-object v1

    .line 65
    invoke-direct {v0, v1}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    .line 66
    .line 67
    .line 68
    iput-object v0, p1, Lh/D;->X:Landroid/content/res/Configuration;

    .line 69
    .line 70
    const/4 v0, 0x0

    .line 71
    invoke-virtual {p1, v0, v0}, Lh/D;->m(ZZ)Z

    .line 72
    .line 73
    .line 74
    return-void

    .line 75
    :catchall_0
    move-exception p1

    .line 76
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 77
    throw p1
.end method

.method public final onContentChanged()V
    .locals 0

    .line 1
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 1
    invoke-super {p0, p1}, Lb/l;->onCreate(Landroid/os/Bundle;)V

    .line 2
    .line 3
    .line 4
    iget-object p1, p0, Lh/l;->z:Landroidx/lifecycle/w;

    .line 5
    .line 6
    sget-object v0, Landroidx/lifecycle/m;->ON_CREATE:Landroidx/lifecycle/m;

    .line 7
    .line 8
    invoke-virtual {p1, v0}, Landroidx/lifecycle/w;->s(Landroidx/lifecycle/m;)V

    .line 9
    .line 10
    .line 11
    iget-object p1, p0, Lh/l;->y:LE/d;

    .line 12
    .line 13
    iget-object p1, p1, LE/d;->h:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast p1, LR/h;

    .line 16
    .line 17
    iget-object p1, p1, LR/h;->i:LR/s;

    .line 18
    .line 19
    const/4 v0, 0x0

    .line 20
    iput-boolean v0, p1, LR/s;->y:Z

    .line 21
    .line 22
    iput-boolean v0, p1, LR/s;->z:Z

    .line 23
    .line 24
    iget-object v0, p1, LR/s;->E:LR/u;

    .line 25
    .line 26
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 27
    .line 28
    .line 29
    const/4 v0, 0x1

    .line 30
    invoke-virtual {p1, v0}, LR/s;->c(I)V

    .line 31
    .line 32
    .line 33
    return-void
.end method

.method public final onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 1

    .line 1
    iget-object v0, p0, Lh/l;->y:LE/d;

    iget-object v0, v0, LE/d;->h:Ljava/lang/Object;

    check-cast v0, LR/h;

    .line 2
    iget-object v0, v0, LR/h;->i:LR/s;

    iget-object v0, v0, LR/s;->e:LR/j;

    .line 3
    invoke-virtual {v0, p1, p2, p3, p4}, LR/j;->onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object v0

    .line 4
    check-cast v0, LR/i;

    if-nez v0, :cond_0

    .line 5
    invoke-super {p0, p1, p2, p3, p4}, Landroid/app/Activity;->onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_0
    return-object v0
.end method

.method public final onCreateView(Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 2

    .line 6
    iget-object v0, p0, Lh/l;->y:LE/d;

    iget-object v0, v0, LE/d;->h:Ljava/lang/Object;

    check-cast v0, LR/h;

    .line 7
    iget-object v0, v0, LR/h;->i:LR/s;

    iget-object v0, v0, LR/s;->e:LR/j;

    const/4 v1, 0x0

    .line 8
    invoke-virtual {v0, v1, p1, p2, p3}, LR/j;->onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object v0

    .line 9
    check-cast v0, LR/i;

    if-nez v0, :cond_0

    .line 10
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onCreateView(Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_0
    return-object v0
.end method

.method public onDestroy()V
    .locals 1

    .line 1
    invoke-virtual {p0}, Lh/l;->i()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lh/l;->g()Lh/r;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    invoke-virtual {v0}, Lh/r;->e()V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public final onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x1a

    .line 4
    .line 5
    if-ge v0, v1, :cond_0

    .line 6
    .line 7
    invoke-virtual {p2}, Landroid/view/KeyEvent;->isCtrlPressed()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-nez v0, :cond_0

    .line 12
    .line 13
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getMetaState()I

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    invoke-static {v0}, Landroid/view/KeyEvent;->metaStateHasNoModifiers(I)Z

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    if-nez v0, :cond_0

    .line 22
    .line 23
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    if-nez v0, :cond_0

    .line 28
    .line 29
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    invoke-static {v0}, Landroid/view/KeyEvent;->isModifierKey(I)Z

    .line 34
    .line 35
    .line 36
    move-result v0

    .line 37
    if-nez v0, :cond_0

    .line 38
    .line 39
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 40
    .line 41
    .line 42
    move-result-object v0

    .line 43
    if-eqz v0, :cond_0

    .line 44
    .line 45
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 46
    .line 47
    .line 48
    move-result-object v1

    .line 49
    if-eqz v1, :cond_0

    .line 50
    .line 51
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 52
    .line 53
    .line 54
    move-result-object v0

    .line 55
    invoke-virtual {v0, p2}, Landroid/view/View;->dispatchKeyShortcutEvent(Landroid/view/KeyEvent;)Z

    .line 56
    .line 57
    .line 58
    move-result v0

    .line 59
    if-eqz v0, :cond_0

    .line 60
    .line 61
    const/4 p1, 0x1

    .line 62
    return p1

    .line 63
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    .line 64
    .line 65
    .line 66
    move-result p1

    .line 67
    return p1
.end method

.method public final onMenuItemSelected(ILandroid/view/MenuItem;)Z
    .locals 4

    .line 1
    invoke-virtual {p0, p1, p2}, Lh/l;->j(ILandroid/view/MenuItem;)Z

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    const/4 v0, 0x1

    .line 6
    if-eqz p1, :cond_0

    .line 7
    .line 8
    return v0

    .line 9
    :cond_0
    invoke-virtual {p0}, Lh/l;->g()Lh/r;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    check-cast p1, Lh/D;

    .line 14
    .line 15
    invoke-virtual {p1}, Lh/D;->A()V

    .line 16
    .line 17
    .line 18
    iget-object p1, p1, Lh/D;->u:Lh/O;

    .line 19
    .line 20
    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    .line 21
    .line 22
    .line 23
    move-result p2

    .line 24
    const v1, 0x102002c

    .line 25
    .line 26
    .line 27
    const/4 v2, 0x0

    .line 28
    if-ne p2, v1, :cond_8

    .line 29
    .line 30
    if-eqz p1, :cond_8

    .line 31
    .line 32
    iget-object p1, p1, Lh/O;->n:Ln/l0;

    .line 33
    .line 34
    check-cast p1, Ln/e1;

    .line 35
    .line 36
    iget p1, p1, Ln/e1;->b:I

    .line 37
    .line 38
    and-int/lit8 p1, p1, 0x4

    .line 39
    .line 40
    if-eqz p1, :cond_8

    .line 41
    .line 42
    invoke-static {p0}, Lu/c;->a(Lh/l;)Landroid/content/Intent;

    .line 43
    .line 44
    .line 45
    move-result-object p1

    .line 46
    if-eqz p1, :cond_7

    .line 47
    .line 48
    invoke-virtual {p0, p1}, Landroid/app/Activity;->shouldUpRecreateTask(Landroid/content/Intent;)Z

    .line 49
    .line 50
    .line 51
    move-result p2

    .line 52
    if-eqz p2, :cond_6

    .line 53
    .line 54
    new-instance p1, Ljava/util/ArrayList;

    .line 55
    .line 56
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 57
    .line 58
    .line 59
    invoke-static {p0}, Lu/c;->a(Lh/l;)Landroid/content/Intent;

    .line 60
    .line 61
    .line 62
    move-result-object p2

    .line 63
    if-nez p2, :cond_1

    .line 64
    .line 65
    invoke-static {p0}, Lu/c;->a(Lh/l;)Landroid/content/Intent;

    .line 66
    .line 67
    .line 68
    move-result-object p2

    .line 69
    :cond_1
    if-eqz p2, :cond_4

    .line 70
    .line 71
    invoke-virtual {p2}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    .line 72
    .line 73
    .line 74
    move-result-object v1

    .line 75
    if-nez v1, :cond_2

    .line 76
    .line 77
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 78
    .line 79
    .line 80
    move-result-object v1

    .line 81
    invoke-virtual {p2, v1}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    .line 82
    .line 83
    .line 84
    move-result-object v1

    .line 85
    :cond_2
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 86
    .line 87
    .line 88
    move-result v3

    .line 89
    :try_start_0
    invoke-static {p0, v1}, Lu/c;->b(Lh/l;Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 90
    .line 91
    .line 92
    move-result-object v1

    .line 93
    :goto_0
    if-eqz v1, :cond_3

    .line 94
    .line 95
    invoke-virtual {p1, v3, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 96
    .line 97
    .line 98
    invoke-virtual {v1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    .line 99
    .line 100
    .line 101
    move-result-object v1

    .line 102
    invoke-static {p0, v1}, Lu/c;->b(Lh/l;Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 103
    .line 104
    .line 105
    move-result-object v1
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 106
    goto :goto_0

    .line 107
    :catch_0
    move-exception p1

    .line 108
    goto :goto_1

    .line 109
    :cond_3
    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 110
    .line 111
    .line 112
    goto :goto_2

    .line 113
    :goto_1
    const-string p2, "TaskStackBuilder"

    .line 114
    .line 115
    const-string v0, "Bad ComponentName while traversing activity parent metadata"

    .line 116
    .line 117
    invoke-static {p2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    .line 119
    .line 120
    new-instance p2, Ljava/lang/IllegalArgumentException;

    .line 121
    .line 122
    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    .line 123
    .line 124
    .line 125
    throw p2

    .line 126
    :cond_4
    :goto_2
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 127
    .line 128
    .line 129
    move-result p2

    .line 130
    if-nez p2, :cond_5

    .line 131
    .line 132
    new-array p2, v2, [Landroid/content/Intent;

    .line 133
    .line 134
    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 135
    .line 136
    .line 137
    move-result-object p1

    .line 138
    check-cast p1, [Landroid/content/Intent;

    .line 139
    .line 140
    new-instance p2, Landroid/content/Intent;

    .line 141
    .line 142
    aget-object v1, p1, v2

    .line 143
    .line 144
    invoke-direct {p2, v1}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    .line 145
    .line 146
    .line 147
    const v1, 0x1000c000

    .line 148
    .line 149
    .line 150
    invoke-virtual {p2, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 151
    .line 152
    .line 153
    move-result-object p2

    .line 154
    aput-object p2, p1, v2

    .line 155
    .line 156
    const/4 p2, 0x0

    .line 157
    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->startActivities([Landroid/content/Intent;Landroid/os/Bundle;)V

    .line 158
    .line 159
    .line 160
    :try_start_1
    invoke-virtual {p0}, Landroid/app/Activity;->finishAffinity()V
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_1

    .line 161
    .line 162
    .line 163
    goto :goto_3

    .line 164
    :catch_1
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 165
    .line 166
    .line 167
    goto :goto_3

    .line 168
    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 169
    .line 170
    const-string p2, "No intents added to TaskStackBuilder; cannot startActivities"

    .line 171
    .line 172
    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 173
    .line 174
    .line 175
    throw p1

    .line 176
    :cond_6
    invoke-virtual {p0, p1}, Landroid/app/Activity;->navigateUpTo(Landroid/content/Intent;)Z

    .line 177
    .line 178
    .line 179
    goto :goto_3

    .line 180
    :cond_7
    const/4 v0, 0x0

    .line 181
    :goto_3
    return v0

    .line 182
    :cond_8
    return v2
.end method

.method public final onPause()V
    .locals 2

    .line 1
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-boolean v0, p0, Lh/l;->B:Z

    .line 6
    .line 7
    iget-object v0, p0, Lh/l;->y:LE/d;

    .line 8
    .line 9
    iget-object v0, v0, LE/d;->h:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v0, LR/h;

    .line 12
    .line 13
    const/4 v1, 0x5

    .line 14
    iget-object v0, v0, LR/h;->i:LR/s;

    .line 15
    .line 16
    invoke-virtual {v0, v1}, LR/s;->c(I)V

    .line 17
    .line 18
    .line 19
    iget-object v0, p0, Lh/l;->z:Landroidx/lifecycle/w;

    .line 20
    .line 21
    sget-object v1, Landroidx/lifecycle/m;->ON_PAUSE:Landroidx/lifecycle/m;

    .line 22
    .line 23
    invoke-virtual {v0, v1}, Landroidx/lifecycle/w;->s(Landroidx/lifecycle/m;)V

    .line 24
    .line 25
    .line 26
    return-void
.end method

.method public final onPostCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 1
    invoke-super {p0, p1}, Landroid/app/Activity;->onPostCreate(Landroid/os/Bundle;)V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lh/l;->g()Lh/r;

    .line 5
    .line 6
    .line 7
    move-result-object p1

    .line 8
    check-cast p1, Lh/D;

    .line 9
    .line 10
    invoke-virtual {p1}, Lh/D;->v()V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public final onPostResume()V
    .locals 2

    .line 1
    invoke-virtual {p0}, Lh/l;->k()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lh/l;->g()Lh/r;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    check-cast v0, Lh/D;

    .line 9
    .line 10
    invoke-virtual {v0}, Lh/D;->A()V

    .line 11
    .line 12
    .line 13
    iget-object v0, v0, Lh/D;->u:Lh/O;

    .line 14
    .line 15
    if-eqz v0, :cond_0

    .line 16
    .line 17
    const/4 v1, 0x1

    .line 18
    iput-boolean v1, v0, Lh/O;->C:Z

    .line 19
    .line 20
    :cond_0
    return-void
.end method

.method public final onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lh/l;->y:LE/d;

    .line 2
    .line 3
    invoke-virtual {v0}, LE/d;->H()V

    .line 4
    .line 5
    .line 6
    invoke-super {p0, p1, p2, p3}, Lb/l;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public onResume()V
    .locals 2

    .line 1
    iget-object v0, p0, Lh/l;->y:LE/d;

    .line 2
    .line 3
    invoke-virtual {v0}, LE/d;->H()V

    .line 4
    .line 5
    .line 6
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 7
    .line 8
    .line 9
    const/4 v1, 0x1

    .line 10
    iput-boolean v1, p0, Lh/l;->B:Z

    .line 11
    .line 12
    iget-object v0, v0, LE/d;->h:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast v0, LR/h;

    .line 15
    .line 16
    iget-object v0, v0, LR/h;->i:LR/s;

    .line 17
    .line 18
    invoke-virtual {v0, v1}, LR/s;->e(Z)Z

    .line 19
    .line 20
    .line 21
    return-void
.end method

.method public onStart()V
    .locals 3

    .line 1
    invoke-virtual {p0}, Lh/l;->l()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lh/l;->g()Lh/r;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    check-cast v0, Lh/D;

    .line 9
    .line 10
    const/4 v1, 0x1

    .line 11
    const/4 v2, 0x0

    .line 12
    invoke-virtual {v0, v1, v2}, Lh/D;->m(ZZ)Z

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method public final onStateNotSaved()V
    .locals 1

    .line 1
    iget-object v0, p0, Lh/l;->y:LE/d;

    .line 2
    .line 3
    invoke-virtual {v0}, LE/d;->H()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public onStop()V
    .locals 2

    .line 1
    invoke-virtual {p0}, Lh/l;->m()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lh/l;->g()Lh/r;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    check-cast v0, Lh/D;

    .line 9
    .line 10
    invoke-virtual {v0}, Lh/D;->A()V

    .line 11
    .line 12
    .line 13
    iget-object v0, v0, Lh/D;->u:Lh/O;

    .line 14
    .line 15
    if-eqz v0, :cond_0

    .line 16
    .line 17
    const/4 v1, 0x0

    .line 18
    iput-boolean v1, v0, Lh/O;->C:Z

    .line 19
    .line 20
    iget-object v0, v0, Lh/O;->B:Ll/j;

    .line 21
    .line 22
    if-eqz v0, :cond_0

    .line 23
    .line 24
    invoke-virtual {v0}, Ll/j;->a()V

    .line 25
    .line 26
    .line 27
    :cond_0
    return-void
.end method

.method public final onTitleChanged(Ljava/lang/CharSequence;I)V
    .locals 0

    .line 1
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onTitleChanged(Ljava/lang/CharSequence;I)V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lh/l;->g()Lh/r;

    .line 5
    .line 6
    .line 7
    move-result-object p2

    .line 8
    invoke-virtual {p2, p1}, Lh/r;->l(Ljava/lang/CharSequence;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public final openOptionsMenu()V
    .locals 2

    .line 1
    invoke-virtual {p0}, Lh/l;->g()Lh/r;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast v0, Lh/D;

    .line 6
    .line 7
    invoke-virtual {v0}, Lh/D;->A()V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    const/4 v1, 0x0

    .line 15
    invoke-virtual {v0, v1}, Landroid/view/Window;->hasFeature(I)Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    if-eqz v0, :cond_0

    .line 20
    .line 21
    invoke-super {p0}, Landroid/app/Activity;->openOptionsMenu()V

    .line 22
    .line 23
    .line 24
    :cond_0
    return-void
.end method

.method public final setContentView(I)V
    .locals 1

    .line 1
    invoke-virtual {p0}, Lh/l;->h()V

    .line 2
    invoke-virtual {p0}, Lh/l;->g()Lh/r;

    move-result-object v0

    invoke-virtual {v0, p1}, Lh/r;->h(I)V

    return-void
.end method

.method public setContentView(Landroid/view/View;)V
    .locals 1

    .line 3
    invoke-virtual {p0}, Lh/l;->h()V

    .line 4
    invoke-virtual {p0}, Lh/l;->g()Lh/r;

    move-result-object v0

    invoke-virtual {v0, p1}, Lh/r;->i(Landroid/view/View;)V

    return-void
.end method

.method public final setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .locals 1

    .line 5
    invoke-virtual {p0}, Lh/l;->h()V

    .line 6
    invoke-virtual {p0}, Lh/l;->g()Lh/r;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lh/r;->j(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public final setTheme(I)V
    .locals 1

    .line 1
    invoke-super {p0, p1}, Landroid/app/Activity;->setTheme(I)V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lh/l;->g()Lh/r;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    check-cast v0, Lh/D;

    .line 9
    .line 10
    iput p1, v0, Lh/D;->Z:I

    .line 11
    .line 12
    return-void
.end method
