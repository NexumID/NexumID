.class public final Lv0/l;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/q;


# static fields
.field public static final g:[I

.field public static final h:LB/c;

.field public static final i:LB/c;


# instance fields
.field public a:Z

.field public b:I

.field public c:LG1/Y;

.field public d:Z

.field public e:LB2/a;

.field public f:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    const/16 v0, 0x15

    .line 2
    .line 3
    const/16 v1, 0xa

    .line 4
    .line 5
    const/16 v2, 0xb

    .line 6
    .line 7
    new-array v0, v0, [I

    .line 8
    .line 9
    fill-array-data v0, :array_0

    .line 10
    .line 11
    .line 12
    sput-object v0, Lv0/l;->g:[I

    .line 13
    .line 14
    new-instance v0, LB/c;

    .line 15
    .line 16
    new-instance v3, Li0/a;

    .line 17
    .line 18
    invoke-direct {v3, v1}, Li0/a;-><init>(I)V

    .line 19
    .line 20
    .line 21
    invoke-direct {v0, v3}, LB/c;-><init>(Li0/a;)V

    .line 22
    .line 23
    .line 24
    sput-object v0, Lv0/l;->h:LB/c;

    .line 25
    .line 26
    new-instance v0, LB/c;

    .line 27
    .line 28
    new-instance v1, Li0/a;

    .line 29
    .line 30
    invoke-direct {v1, v2}, Li0/a;-><init>(I)V

    .line 31
    .line 32
    .line 33
    invoke-direct {v0, v1}, LB/c;-><init>(Li0/a;)V

    .line 34
    .line 35
    .line 36
    sput-object v0, Lv0/l;->i:LB/c;

    .line 37
    .line 38
    return-void

    .line 39
    :array_0
    .array-data 4
        0x5
        0x4
        0xc
        0x8
        0x3
        0xa
        0x9
        0xb
        0x6
        0x2
        0x0
        0x1
        0x7
        0x10
        0xf
        0xe
        0x11
        0x12
        0x13
        0x14
        0x15
    .end array-data
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, LB2/a;

    .line 5
    .line 6
    const/16 v1, 0x10

    .line 7
    .line 8
    invoke-direct {v0, v1}, LB2/a;-><init>(I)V

    .line 9
    .line 10
    .line 11
    iput-object v0, p0, Lv0/l;->e:LB2/a;

    .line 12
    .line 13
    const/4 v0, 0x1

    .line 14
    iput-boolean v0, p0, Lv0/l;->d:Z

    .line 15
    .line 16
    return-void
.end method


# virtual methods
.method public final declared-synchronized a(Landroid/net/Uri;Ljava/util/Map;)[Lv0/n;
    .locals 5

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    .line 3
    .line 4
    sget-object v1, Lv0/l;->g:[I

    .line 5
    .line 6
    const/16 v2, 0x15

    .line 7
    .line 8
    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 9
    .line 10
    .line 11
    const-string v3, "Content-Type"

    .line 12
    .line 13
    invoke-interface {p2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p2

    .line 17
    check-cast p2, Ljava/util/List;

    .line 18
    .line 19
    const/4 v3, 0x0

    .line 20
    if-eqz p2, :cond_1

    .line 21
    .line 22
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    .line 23
    .line 24
    .line 25
    move-result v4

    .line 26
    if-eqz v4, :cond_0

    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_0
    invoke-interface {p2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object p2

    .line 33
    check-cast p2, Ljava/lang/String;

    .line 34
    .line 35
    goto :goto_1

    .line 36
    :cond_1
    :goto_0
    const/4 p2, 0x0

    .line 37
    :goto_1
    invoke-static {p2}, Ly2/l;->J(Ljava/lang/String;)I

    .line 38
    .line 39
    .line 40
    move-result p2

    .line 41
    const/4 v4, -0x1

    .line 42
    if-eq p2, v4, :cond_2

    .line 43
    .line 44
    invoke-virtual {p0, p2, v0}, Lv0/l;->b(ILjava/util/ArrayList;)V

    .line 45
    .line 46
    .line 47
    :cond_2
    invoke-static {p1}, Ly2/l;->K(Landroid/net/Uri;)I

    .line 48
    .line 49
    .line 50
    move-result p1

    .line 51
    if-eq p1, v4, :cond_3

    .line 52
    .line 53
    if-eq p1, p2, :cond_3

    .line 54
    .line 55
    invoke-virtual {p0, p1, v0}, Lv0/l;->b(ILjava/util/ArrayList;)V

    .line 56
    .line 57
    .line 58
    :cond_3
    :goto_2
    if-ge v3, v2, :cond_5

    .line 59
    .line 60
    aget v4, v1, v3

    .line 61
    .line 62
    if-eq v4, p2, :cond_4

    .line 63
    .line 64
    if-eq v4, p1, :cond_4

    .line 65
    .line 66
    invoke-virtual {p0, v4, v0}, Lv0/l;->b(ILjava/util/ArrayList;)V

    .line 67
    .line 68
    .line 69
    :cond_4
    add-int/lit8 v3, v3, 0x1

    .line 70
    .line 71
    goto :goto_2

    .line 72
    :catchall_0
    move-exception p1

    .line 73
    goto :goto_3

    .line 74
    :cond_5
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 75
    .line 76
    .line 77
    move-result p1

    .line 78
    new-array p1, p1, [Lv0/n;

    .line 79
    .line 80
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object p1

    .line 84
    check-cast p1, [Lv0/n;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 85
    .line 86
    monitor-exit p0

    .line 87
    return-object p1

    .line 88
    :goto_3
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 89
    throw p1
.end method

.method public final b(ILjava/util/ArrayList;)V
    .locals 8

    .line 1
    const/4 v0, 0x2

    .line 2
    const/4 v1, 0x1

    .line 3
    const/4 v2, 0x0

    .line 4
    packed-switch p1, :pswitch_data_0

    .line 5
    .line 6
    .line 7
    :pswitch_0
    goto/16 :goto_2

    .line 8
    .line 9
    :pswitch_1
    new-instance p1, LC0/a;

    .line 10
    .line 11
    invoke-direct {p1, v0}, LC0/a;-><init>(I)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    goto/16 :goto_2

    .line 18
    .line 19
    :pswitch_2
    new-instance p1, LC0/a;

    .line 20
    .line 21
    invoke-direct {p1, v2}, LC0/a;-><init>(I)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 25
    .line 26
    .line 27
    goto/16 :goto_2

    .line 28
    .line 29
    :pswitch_3
    new-instance p1, LR0/a;

    .line 30
    .line 31
    invoke-direct {p1, v1, v2}, LR0/a;-><init>(IB)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 35
    .line 36
    .line 37
    goto/16 :goto_2

    .line 38
    .line 39
    :pswitch_4
    new-instance p1, LC0/a;

    .line 40
    .line 41
    invoke-direct {p1, v1}, LC0/a;-><init>(I)V

    .line 42
    .line 43
    .line 44
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 45
    .line 46
    .line 47
    goto/16 :goto_2

    .line 48
    .line 49
    :pswitch_5
    new-instance p1, LR0/a;

    .line 50
    .line 51
    invoke-direct {p1, v2, v2}, LR0/a;-><init>(IB)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 55
    .line 56
    .line 57
    goto/16 :goto_2

    .line 58
    .line 59
    :pswitch_6
    new-instance p1, Lx0/b;

    .line 60
    .line 61
    iget-boolean v0, p0, Lv0/l;->d:Z

    .line 62
    .line 63
    xor-int/2addr v0, v1

    .line 64
    iget-object v1, p0, Lv0/l;->e:LB2/a;

    .line 65
    .line 66
    invoke-direct {p1, v0, v1}, Lx0/b;-><init>(ILB2/a;)V

    .line 67
    .line 68
    .line 69
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 70
    .line 71
    .line 72
    goto/16 :goto_2

    .line 73
    .line 74
    :pswitch_7
    sget-object p1, Lv0/l;->i:LB/c;

    .line 75
    .line 76
    new-array v0, v2, [Ljava/lang/Object;

    .line 77
    .line 78
    invoke-virtual {p1, v0}, LB/c;->L([Ljava/lang/Object;)Lv0/n;

    .line 79
    .line 80
    .line 81
    move-result-object p1

    .line 82
    if-eqz p1, :cond_5

    .line 83
    .line 84
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 85
    .line 86
    .line 87
    goto/16 :goto_2

    .line 88
    .line 89
    :pswitch_8
    new-instance p1, LR0/a;

    .line 90
    .line 91
    iget v0, p0, Lv0/l;->f:I

    .line 92
    .line 93
    invoke-direct {p1, v0}, LR0/a;-><init>(I)V

    .line 94
    .line 95
    .line 96
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 97
    .line 98
    .line 99
    goto/16 :goto_2

    .line 100
    .line 101
    :pswitch_9
    new-instance p1, Lc1/d;

    .line 102
    .line 103
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 104
    .line 105
    .line 106
    iput v2, p1, Lc1/d;->c:I

    .line 107
    .line 108
    const-wide/16 v0, -0x1

    .line 109
    .line 110
    iput-wide v0, p1, Lc1/d;->d:J

    .line 111
    .line 112
    const/4 v2, -0x1

    .line 113
    iput v2, p1, Lc1/d;->f:I

    .line 114
    .line 115
    iput-wide v0, p1, Lc1/d;->g:J

    .line 116
    .line 117
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 118
    .line 119
    .line 120
    goto/16 :goto_2

    .line 121
    .line 122
    :pswitch_a
    iget-object p1, p0, Lv0/l;->c:LG1/Y;

    .line 123
    .line 124
    if-nez p1, :cond_0

    .line 125
    .line 126
    sget-object p1, LG1/G;->h:LG1/E;

    .line 127
    .line 128
    sget-object p1, LG1/Y;->k:LG1/Y;

    .line 129
    .line 130
    iput-object p1, p0, Lv0/l;->c:LG1/Y;

    .line 131
    .line 132
    :cond_0
    new-instance p1, Lb1/D;

    .line 133
    .line 134
    iget-boolean v0, p0, Lv0/l;->d:Z

    .line 135
    .line 136
    xor-int/lit8 v4, v0, 0x1

    .line 137
    .line 138
    iget-object v5, p0, Lv0/l;->e:LB2/a;

    .line 139
    .line 140
    new-instance v6, LY/v;

    .line 141
    .line 142
    const-wide/16 v0, 0x0

    .line 143
    .line 144
    invoke-direct {v6, v0, v1}, LY/v;-><init>(J)V

    .line 145
    .line 146
    .line 147
    new-instance v7, LB/l;

    .line 148
    .line 149
    iget v0, p0, Lv0/l;->b:I

    .line 150
    .line 151
    iget-object v1, p0, Lv0/l;->c:LG1/Y;

    .line 152
    .line 153
    invoke-direct {v7, v0, v1}, LB/l;-><init>(ILjava/lang/Object;)V

    .line 154
    .line 155
    .line 156
    const/4 v3, 0x1

    .line 157
    move-object v2, p1

    .line 158
    invoke-direct/range {v2 .. v7}, Lb1/D;-><init>(IILS0/h;LY/v;LB/l;)V

    .line 159
    .line 160
    .line 161
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 162
    .line 163
    .line 164
    goto/16 :goto_2

    .line 165
    .line 166
    :pswitch_b
    new-instance p1, Lb1/A;

    .line 167
    .line 168
    invoke-direct {p1}, Lb1/A;-><init>()V

    .line 169
    .line 170
    .line 171
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 172
    .line 173
    .line 174
    goto/16 :goto_2

    .line 175
    .line 176
    :pswitch_c
    new-instance p1, LQ0/d;

    .line 177
    .line 178
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 179
    .line 180
    .line 181
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 182
    .line 183
    .line 184
    goto/16 :goto_2

    .line 185
    .line 186
    :pswitch_d
    new-instance p1, LP0/m;

    .line 187
    .line 188
    iget-object v0, p0, Lv0/l;->e:LB2/a;

    .line 189
    .line 190
    iget-boolean v1, p0, Lv0/l;->d:Z

    .line 191
    .line 192
    if-eqz v1, :cond_1

    .line 193
    .line 194
    const/4 v1, 0x0

    .line 195
    goto :goto_0

    .line 196
    :cond_1
    const/16 v1, 0x20

    .line 197
    .line 198
    :goto_0
    sget-object v3, LG1/G;->h:LG1/E;

    .line 199
    .line 200
    sget-object v3, LG1/Y;->k:LG1/Y;

    .line 201
    .line 202
    const/4 v4, 0x0

    .line 203
    invoke-direct {p1, v0, v1, v4, v3}, LP0/m;-><init>(LS0/h;ILY/v;Ljava/util/List;)V

    .line 204
    .line 205
    .line 206
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 207
    .line 208
    .line 209
    new-instance p1, LP0/p;

    .line 210
    .line 211
    iget-object v0, p0, Lv0/l;->e:LB2/a;

    .line 212
    .line 213
    iget-boolean v1, p0, Lv0/l;->d:Z

    .line 214
    .line 215
    if-eqz v1, :cond_2

    .line 216
    .line 217
    goto :goto_1

    .line 218
    :cond_2
    const/16 v2, 0x10

    .line 219
    .line 220
    :goto_1
    invoke-direct {p1, v0, v2}, LP0/p;-><init>(LS0/h;I)V

    .line 221
    .line 222
    .line 223
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 224
    .line 225
    .line 226
    goto :goto_2

    .line 227
    :pswitch_e
    new-instance p1, LO0/d;

    .line 228
    .line 229
    iget-boolean v0, p0, Lv0/l;->a:Z

    .line 230
    .line 231
    invoke-direct {p1, v0}, LO0/d;-><init>(I)V

    .line 232
    .line 233
    .line 234
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 235
    .line 236
    .line 237
    goto :goto_2

    .line 238
    :pswitch_f
    new-instance p1, LN0/d;

    .line 239
    .line 240
    iget-object v1, p0, Lv0/l;->e:LB2/a;

    .line 241
    .line 242
    iget-boolean v3, p0, Lv0/l;->d:Z

    .line 243
    .line 244
    if-eqz v3, :cond_3

    .line 245
    .line 246
    const/4 v0, 0x0

    .line 247
    :cond_3
    invoke-direct {p1, v1, v0}, LN0/d;-><init>(LS0/h;I)V

    .line 248
    .line 249
    .line 250
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 251
    .line 252
    .line 253
    goto :goto_2

    .line 254
    :pswitch_10
    new-instance p1, LB0/b;

    .line 255
    .line 256
    invoke-direct {p1}, LB0/b;-><init>()V

    .line 257
    .line 258
    .line 259
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 260
    .line 261
    .line 262
    goto :goto_2

    .line 263
    :pswitch_11
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 264
    .line 265
    .line 266
    move-result-object p1

    .line 267
    new-array v0, v1, [Ljava/lang/Object;

    .line 268
    .line 269
    aput-object p1, v0, v2

    .line 270
    .line 271
    sget-object p1, Lv0/l;->h:LB/c;

    .line 272
    .line 273
    invoke-virtual {p1, v0}, LB/c;->L([Ljava/lang/Object;)Lv0/n;

    .line 274
    .line 275
    .line 276
    move-result-object p1

    .line 277
    if-eqz p1, :cond_4

    .line 278
    .line 279
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 280
    .line 281
    .line 282
    goto :goto_2

    .line 283
    :cond_4
    new-instance p1, LA0/d;

    .line 284
    .line 285
    invoke-direct {p1}, LA0/d;-><init>()V

    .line 286
    .line 287
    .line 288
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 289
    .line 290
    .line 291
    goto :goto_2

    .line 292
    :pswitch_12
    new-instance p1, Lw0/a;

    .line 293
    .line 294
    iget-boolean v0, p0, Lv0/l;->a:Z

    .line 295
    .line 296
    invoke-direct {p1, v0}, Lw0/a;-><init>(I)V

    .line 297
    .line 298
    .line 299
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 300
    .line 301
    .line 302
    goto :goto_2

    .line 303
    :pswitch_13
    new-instance p1, Lb1/d;

    .line 304
    .line 305
    iget-boolean v0, p0, Lv0/l;->a:Z

    .line 306
    .line 307
    invoke-direct {p1, v0}, Lb1/d;-><init>(I)V

    .line 308
    .line 309
    .line 310
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 311
    .line 312
    .line 313
    goto :goto_2

    .line 314
    :pswitch_14
    new-instance p1, Lb1/c;

    .line 315
    .line 316
    invoke-direct {p1}, Lb1/c;-><init>()V

    .line 317
    .line 318
    .line 319
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 320
    .line 321
    .line 322
    goto :goto_2

    .line 323
    :pswitch_15
    new-instance p1, Lb1/a;

    .line 324
    .line 325
    invoke-direct {p1}, Lb1/a;-><init>()V

    .line 326
    .line 327
    .line 328
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 329
    .line 330
    .line 331
    :cond_5
    :goto_2
    return-void

    .line 332
    nop

    .line 333
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public final declared-synchronized c()V
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    const/4 v0, 0x1

    .line 3
    :try_start_0
    iput-boolean v0, p0, Lv0/l;->a:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 4
    .line 5
    monitor-exit p0

    .line 6
    return-void

    .line 7
    :catchall_0
    move-exception v0

    .line 8
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 9
    throw v0
.end method
