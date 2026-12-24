.class public final Landroidx/lifecycle/w;
.super LB0/e;
.source "SourceFile"


# instance fields
.field public final b:Z

.field public c:Lp/a;

.field public d:Landroidx/lifecycle/n;

.field public final e:Ljava/lang/ref/WeakReference;

.field public f:I

.field public g:Z

.field public h:Z

.field public final i:Ljava/util/ArrayList;

.field public final j:Lk2/a;


# direct methods
.method public constructor <init>(Landroidx/lifecycle/u;)V
    .locals 2

    .line 1
    const/4 v0, 0x3

    .line 2
    invoke-direct {p0, v0}, LB0/e;-><init>(I)V

    .line 3
    .line 4
    .line 5
    const/4 v0, 0x1

    .line 6
    iput-boolean v0, p0, Landroidx/lifecycle/w;->b:Z

    .line 7
    .line 8
    new-instance v0, Lp/a;

    .line 9
    .line 10
    invoke-direct {v0}, Lp/a;-><init>()V

    .line 11
    .line 12
    .line 13
    iput-object v0, p0, Landroidx/lifecycle/w;->c:Lp/a;

    .line 14
    .line 15
    sget-object v0, Landroidx/lifecycle/n;->h:Landroidx/lifecycle/n;

    .line 16
    .line 17
    iput-object v0, p0, Landroidx/lifecycle/w;->d:Landroidx/lifecycle/n;

    .line 18
    .line 19
    new-instance v1, Ljava/util/ArrayList;

    .line 20
    .line 21
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 22
    .line 23
    .line 24
    iput-object v1, p0, Landroidx/lifecycle/w;->i:Ljava/util/ArrayList;

    .line 25
    .line 26
    new-instance v1, Ljava/lang/ref/WeakReference;

    .line 27
    .line 28
    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 29
    .line 30
    .line 31
    iput-object v1, p0, Landroidx/lifecycle/w;->e:Ljava/lang/ref/WeakReference;

    .line 32
    .line 33
    new-instance p1, Lk2/a;

    .line 34
    .line 35
    invoke-direct {p1, v0}, Lk2/a;-><init>(Ljava/lang/Object;)V

    .line 36
    .line 37
    .line 38
    iput-object p1, p0, Landroidx/lifecycle/w;->j:Lk2/a;

    .line 39
    .line 40
    return-void
.end method


# virtual methods
.method public final a(Landroidx/lifecycle/t;)V
    .locals 9

    .line 1
    iget-object v0, p0, Landroidx/lifecycle/w;->i:Ljava/util/ArrayList;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    const-string v2, "observer"

    .line 5
    .line 6
    invoke-static {p1, v2}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    const-string v2, "addObserver"

    .line 10
    .line 11
    invoke-virtual {p0, v2}, Landroidx/lifecycle/w;->r(Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    iget-object v2, p0, Landroidx/lifecycle/w;->d:Landroidx/lifecycle/n;

    .line 15
    .line 16
    sget-object v3, Landroidx/lifecycle/n;->g:Landroidx/lifecycle/n;

    .line 17
    .line 18
    if-ne v2, v3, :cond_0

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_0
    sget-object v3, Landroidx/lifecycle/n;->h:Landroidx/lifecycle/n;

    .line 22
    .line 23
    :goto_0
    new-instance v2, Landroidx/lifecycle/v;

    .line 24
    .line 25
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 26
    .line 27
    .line 28
    sget-object v4, Landroidx/lifecycle/x;->a:Ljava/util/HashMap;

    .line 29
    .line 30
    instance-of v4, p1, Landroidx/lifecycle/s;

    .line 31
    .line 32
    instance-of v5, p1, Landroidx/lifecycle/d;

    .line 33
    .line 34
    const/4 v6, 0x0

    .line 35
    const/4 v7, 0x0

    .line 36
    if-eqz v4, :cond_1

    .line 37
    .line 38
    if-eqz v5, :cond_1

    .line 39
    .line 40
    new-instance v4, Landroidx/lifecycle/f;

    .line 41
    .line 42
    move-object v5, p1

    .line 43
    check-cast v5, Landroidx/lifecycle/d;

    .line 44
    .line 45
    move-object v8, p1

    .line 46
    check-cast v8, Landroidx/lifecycle/s;

    .line 47
    .line 48
    invoke-direct {v4, v5, v8}, Landroidx/lifecycle/f;-><init>(Landroidx/lifecycle/d;Landroidx/lifecycle/s;)V

    .line 49
    .line 50
    .line 51
    goto :goto_1

    .line 52
    :cond_1
    if-eqz v5, :cond_2

    .line 53
    .line 54
    new-instance v4, Landroidx/lifecycle/f;

    .line 55
    .line 56
    move-object v5, p1

    .line 57
    check-cast v5, Landroidx/lifecycle/d;

    .line 58
    .line 59
    invoke-direct {v4, v5, v6}, Landroidx/lifecycle/f;-><init>(Landroidx/lifecycle/d;Landroidx/lifecycle/s;)V

    .line 60
    .line 61
    .line 62
    goto :goto_1

    .line 63
    :cond_2
    if-eqz v4, :cond_3

    .line 64
    .line 65
    move-object v4, p1

    .line 66
    check-cast v4, Landroidx/lifecycle/s;

    .line 67
    .line 68
    goto :goto_1

    .line 69
    :cond_3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 70
    .line 71
    .line 72
    move-result-object v4

    .line 73
    invoke-static {v4}, Landroidx/lifecycle/x;->b(Ljava/lang/Class;)I

    .line 74
    .line 75
    .line 76
    move-result v5

    .line 77
    const/4 v8, 0x2

    .line 78
    if-ne v5, v8, :cond_6

    .line 79
    .line 80
    sget-object v5, Landroidx/lifecycle/x;->b:Ljava/util/HashMap;

    .line 81
    .line 82
    invoke-virtual {v5, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    .line 84
    .line 85
    move-result-object v4

    .line 86
    invoke-static {v4}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 87
    .line 88
    .line 89
    check-cast v4, Ljava/util/List;

    .line 90
    .line 91
    invoke-interface {v4}, Ljava/util/List;->size()I

    .line 92
    .line 93
    .line 94
    move-result v5

    .line 95
    if-eq v5, v1, :cond_5

    .line 96
    .line 97
    invoke-interface {v4}, Ljava/util/List;->size()I

    .line 98
    .line 99
    .line 100
    move-result v5

    .line 101
    new-array v8, v5, [Landroidx/lifecycle/h;

    .line 102
    .line 103
    if-gtz v5, :cond_4

    .line 104
    .line 105
    new-instance v4, Li1/a;

    .line 106
    .line 107
    invoke-direct {v4, v1, v8}, Li1/a;-><init>(ILjava/lang/Object;)V

    .line 108
    .line 109
    .line 110
    goto :goto_1

    .line 111
    :cond_4
    invoke-interface {v4, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 112
    .line 113
    .line 114
    move-result-object v0

    .line 115
    check-cast v0, Ljava/lang/reflect/Constructor;

    .line 116
    .line 117
    invoke-static {v0, p1}, Landroidx/lifecycle/x;->a(Ljava/lang/reflect/Constructor;Landroidx/lifecycle/t;)V

    .line 118
    .line 119
    .line 120
    throw v6

    .line 121
    :cond_5
    invoke-interface {v4, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 122
    .line 123
    .line 124
    move-result-object v0

    .line 125
    check-cast v0, Ljava/lang/reflect/Constructor;

    .line 126
    .line 127
    invoke-static {v0, p1}, Landroidx/lifecycle/x;->a(Ljava/lang/reflect/Constructor;Landroidx/lifecycle/t;)V

    .line 128
    .line 129
    .line 130
    throw v6

    .line 131
    :cond_6
    new-instance v4, Landroidx/lifecycle/f;

    .line 132
    .line 133
    invoke-direct {v4, p1}, Landroidx/lifecycle/f;-><init>(Landroidx/lifecycle/t;)V

    .line 134
    .line 135
    .line 136
    :goto_1
    iput-object v4, v2, Landroidx/lifecycle/v;->b:Landroidx/lifecycle/s;

    .line 137
    .line 138
    iput-object v3, v2, Landroidx/lifecycle/v;->a:Landroidx/lifecycle/n;

    .line 139
    .line 140
    iget-object v3, p0, Landroidx/lifecycle/w;->c:Lp/a;

    .line 141
    .line 142
    invoke-virtual {v3, p1}, Lp/a;->a(Ljava/lang/Object;)Lp/c;

    .line 143
    .line 144
    .line 145
    move-result-object v4

    .line 146
    if-eqz v4, :cond_7

    .line 147
    .line 148
    iget-object v6, v4, Lp/c;->h:Ljava/lang/Object;

    .line 149
    .line 150
    goto :goto_3

    .line 151
    :cond_7
    iget-object v4, v3, Lp/a;->k:Ljava/util/HashMap;

    .line 152
    .line 153
    new-instance v5, Lp/c;

    .line 154
    .line 155
    invoke-direct {v5, p1, v2}, Lp/c;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 156
    .line 157
    .line 158
    iget v8, v3, Lp/f;->j:I

    .line 159
    .line 160
    add-int/2addr v8, v1

    .line 161
    iput v8, v3, Lp/f;->j:I

    .line 162
    .line 163
    iget-object v8, v3, Lp/f;->h:Lp/c;

    .line 164
    .line 165
    if-nez v8, :cond_8

    .line 166
    .line 167
    iput-object v5, v3, Lp/f;->g:Lp/c;

    .line 168
    .line 169
    iput-object v5, v3, Lp/f;->h:Lp/c;

    .line 170
    .line 171
    goto :goto_2

    .line 172
    :cond_8
    iput-object v5, v8, Lp/c;->i:Lp/c;

    .line 173
    .line 174
    iput-object v8, v5, Lp/c;->j:Lp/c;

    .line 175
    .line 176
    iput-object v5, v3, Lp/f;->h:Lp/c;

    .line 177
    .line 178
    :goto_2
    invoke-virtual {v4, p1, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 179
    .line 180
    .line 181
    :goto_3
    check-cast v6, Landroidx/lifecycle/v;

    .line 182
    .line 183
    if-eqz v6, :cond_9

    .line 184
    .line 185
    return-void

    .line 186
    :cond_9
    iget-object v3, p0, Landroidx/lifecycle/w;->e:Ljava/lang/ref/WeakReference;

    .line 187
    .line 188
    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 189
    .line 190
    .line 191
    move-result-object v3

    .line 192
    check-cast v3, Landroidx/lifecycle/u;

    .line 193
    .line 194
    if-nez v3, :cond_a

    .line 195
    .line 196
    return-void

    .line 197
    :cond_a
    iget v4, p0, Landroidx/lifecycle/w;->f:I

    .line 198
    .line 199
    if-nez v4, :cond_b

    .line 200
    .line 201
    iget-boolean v4, p0, Landroidx/lifecycle/w;->g:Z

    .line 202
    .line 203
    if-eqz v4, :cond_c

    .line 204
    .line 205
    :cond_b
    const/4 v7, 0x1

    .line 206
    :cond_c
    invoke-virtual {p0, p1}, Landroidx/lifecycle/w;->q(Landroidx/lifecycle/t;)Landroidx/lifecycle/n;

    .line 207
    .line 208
    .line 209
    move-result-object v4

    .line 210
    iget v5, p0, Landroidx/lifecycle/w;->f:I

    .line 211
    .line 212
    add-int/2addr v5, v1

    .line 213
    iput v5, p0, Landroidx/lifecycle/w;->f:I

    .line 214
    .line 215
    :goto_4
    iget-object v5, v2, Landroidx/lifecycle/v;->a:Landroidx/lifecycle/n;

    .line 216
    .line 217
    invoke-virtual {v5, v4}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 218
    .line 219
    .line 220
    move-result v4

    .line 221
    if-gez v4, :cond_e

    .line 222
    .line 223
    iget-object v4, p0, Landroidx/lifecycle/w;->c:Lp/a;

    .line 224
    .line 225
    iget-object v4, v4, Lp/a;->k:Ljava/util/HashMap;

    .line 226
    .line 227
    invoke-virtual {v4, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 228
    .line 229
    .line 230
    move-result v4

    .line 231
    if-eqz v4, :cond_e

    .line 232
    .line 233
    iget-object v4, v2, Landroidx/lifecycle/v;->a:Landroidx/lifecycle/n;

    .line 234
    .line 235
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 236
    .line 237
    .line 238
    sget-object v4, Landroidx/lifecycle/m;->Companion:Landroidx/lifecycle/k;

    .line 239
    .line 240
    iget-object v5, v2, Landroidx/lifecycle/v;->a:Landroidx/lifecycle/n;

    .line 241
    .line 242
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 243
    .line 244
    .line 245
    invoke-static {v5}, Landroidx/lifecycle/k;->a(Landroidx/lifecycle/n;)Landroidx/lifecycle/m;

    .line 246
    .line 247
    .line 248
    move-result-object v4

    .line 249
    if-eqz v4, :cond_d

    .line 250
    .line 251
    invoke-virtual {v2, v3, v4}, Landroidx/lifecycle/v;->a(Landroidx/lifecycle/u;Landroidx/lifecycle/m;)V

    .line 252
    .line 253
    .line 254
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 255
    .line 256
    .line 257
    move-result v4

    .line 258
    sub-int/2addr v4, v1

    .line 259
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 260
    .line 261
    .line 262
    invoke-virtual {p0, p1}, Landroidx/lifecycle/w;->q(Landroidx/lifecycle/t;)Landroidx/lifecycle/n;

    .line 263
    .line 264
    .line 265
    move-result-object v4

    .line 266
    goto :goto_4

    .line 267
    :cond_d
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 268
    .line 269
    new-instance v0, Ljava/lang/StringBuilder;

    .line 270
    .line 271
    const-string v1, "no event up from "

    .line 272
    .line 273
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 274
    .line 275
    .line 276
    iget-object v1, v2, Landroidx/lifecycle/v;->a:Landroidx/lifecycle/n;

    .line 277
    .line 278
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 279
    .line 280
    .line 281
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 282
    .line 283
    .line 284
    move-result-object v0

    .line 285
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 286
    .line 287
    .line 288
    throw p1

    .line 289
    :cond_e
    if-nez v7, :cond_f

    .line 290
    .line 291
    invoke-virtual {p0}, Landroidx/lifecycle/w;->u()V

    .line 292
    .line 293
    .line 294
    :cond_f
    iget p1, p0, Landroidx/lifecycle/w;->f:I

    .line 295
    .line 296
    add-int/lit8 p1, p1, -0x1

    .line 297
    .line 298
    iput p1, p0, Landroidx/lifecycle/w;->f:I

    .line 299
    .line 300
    return-void
.end method

.method public final c()Landroidx/lifecycle/n;
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/lifecycle/w;->d:Landroidx/lifecycle/n;

    .line 2
    .line 3
    return-object v0
.end method

.method public final k(Landroidx/lifecycle/t;)V
    .locals 4

    .line 1
    const-string v0, "observer"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    const-string v0, "removeObserver"

    .line 7
    .line 8
    invoke-virtual {p0, v0}, Landroidx/lifecycle/w;->r(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    iget-object v0, p0, Landroidx/lifecycle/w;->c:Lp/a;

    .line 12
    .line 13
    invoke-virtual {v0, p1}, Lp/a;->a(Ljava/lang/Object;)Lp/c;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    if-nez v1, :cond_0

    .line 18
    .line 19
    goto :goto_3

    .line 20
    :cond_0
    iget v2, v0, Lp/f;->j:I

    .line 21
    .line 22
    add-int/lit8 v2, v2, -0x1

    .line 23
    .line 24
    iput v2, v0, Lp/f;->j:I

    .line 25
    .line 26
    iget-object v2, v0, Lp/f;->i:Ljava/util/WeakHashMap;

    .line 27
    .line 28
    invoke-virtual {v2}, Ljava/util/WeakHashMap;->isEmpty()Z

    .line 29
    .line 30
    .line 31
    move-result v3

    .line 32
    if-nez v3, :cond_1

    .line 33
    .line 34
    invoke-virtual {v2}, Ljava/util/WeakHashMap;->keySet()Ljava/util/Set;

    .line 35
    .line 36
    .line 37
    move-result-object v2

    .line 38
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 39
    .line 40
    .line 41
    move-result-object v2

    .line 42
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 43
    .line 44
    .line 45
    move-result v3

    .line 46
    if-eqz v3, :cond_1

    .line 47
    .line 48
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object v3

    .line 52
    check-cast v3, Lp/e;

    .line 53
    .line 54
    invoke-virtual {v3, v1}, Lp/e;->a(Lp/c;)V

    .line 55
    .line 56
    .line 57
    goto :goto_0

    .line 58
    :cond_1
    iget-object v2, v1, Lp/c;->j:Lp/c;

    .line 59
    .line 60
    if-eqz v2, :cond_2

    .line 61
    .line 62
    iget-object v3, v1, Lp/c;->i:Lp/c;

    .line 63
    .line 64
    iput-object v3, v2, Lp/c;->i:Lp/c;

    .line 65
    .line 66
    goto :goto_1

    .line 67
    :cond_2
    iget-object v3, v1, Lp/c;->i:Lp/c;

    .line 68
    .line 69
    iput-object v3, v0, Lp/f;->g:Lp/c;

    .line 70
    .line 71
    :goto_1
    iget-object v3, v1, Lp/c;->i:Lp/c;

    .line 72
    .line 73
    if-eqz v3, :cond_3

    .line 74
    .line 75
    iput-object v2, v3, Lp/c;->j:Lp/c;

    .line 76
    .line 77
    goto :goto_2

    .line 78
    :cond_3
    iput-object v2, v0, Lp/f;->h:Lp/c;

    .line 79
    .line 80
    :goto_2
    const/4 v2, 0x0

    .line 81
    iput-object v2, v1, Lp/c;->i:Lp/c;

    .line 82
    .line 83
    iput-object v2, v1, Lp/c;->j:Lp/c;

    .line 84
    .line 85
    :goto_3
    iget-object v0, v0, Lp/a;->k:Ljava/util/HashMap;

    .line 86
    .line 87
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    return-void
.end method

.method public final q(Landroidx/lifecycle/t;)Landroidx/lifecycle/n;
    .locals 3

    .line 1
    iget-object v0, p0, Landroidx/lifecycle/w;->c:Lp/a;

    .line 2
    .line 3
    iget-object v0, v0, Lp/a;->k:Ljava/util/HashMap;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    const/4 v2, 0x0

    .line 10
    if-eqz v1, :cond_0

    .line 11
    .line 12
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    check-cast p1, Lp/c;

    .line 17
    .line 18
    iget-object p1, p1, Lp/c;->j:Lp/c;

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_0
    move-object p1, v2

    .line 22
    :goto_0
    if-eqz p1, :cond_1

    .line 23
    .line 24
    iget-object p1, p1, Lp/c;->h:Ljava/lang/Object;

    .line 25
    .line 26
    check-cast p1, Landroidx/lifecycle/v;

    .line 27
    .line 28
    if-eqz p1, :cond_1

    .line 29
    .line 30
    iget-object p1, p1, Landroidx/lifecycle/v;->a:Landroidx/lifecycle/n;

    .line 31
    .line 32
    goto :goto_1

    .line 33
    :cond_1
    move-object p1, v2

    .line 34
    :goto_1
    iget-object v0, p0, Landroidx/lifecycle/w;->i:Ljava/util/ArrayList;

    .line 35
    .line 36
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 37
    .line 38
    .line 39
    move-result v1

    .line 40
    if-nez v1, :cond_2

    .line 41
    .line 42
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 43
    .line 44
    .line 45
    move-result v1

    .line 46
    add-int/lit8 v1, v1, -0x1

    .line 47
    .line 48
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    move-object v2, v0

    .line 53
    check-cast v2, Landroidx/lifecycle/n;

    .line 54
    .line 55
    :cond_2
    iget-object v0, p0, Landroidx/lifecycle/w;->d:Landroidx/lifecycle/n;

    .line 56
    .line 57
    const-string v1, "state1"

    .line 58
    .line 59
    invoke-static {v0, v1}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    if-eqz p1, :cond_3

    .line 63
    .line 64
    invoke-virtual {p1, v0}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 65
    .line 66
    .line 67
    move-result v1

    .line 68
    if-gez v1, :cond_3

    .line 69
    .line 70
    goto :goto_2

    .line 71
    :cond_3
    move-object p1, v0

    .line 72
    :goto_2
    if-eqz v2, :cond_4

    .line 73
    .line 74
    invoke-virtual {v2, p1}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 75
    .line 76
    .line 77
    move-result v0

    .line 78
    if-gez v0, :cond_4

    .line 79
    .line 80
    goto :goto_3

    .line 81
    :cond_4
    move-object v2, p1

    .line 82
    :goto_3
    return-object v2
.end method

.method public final r(Ljava/lang/String;)V
    .locals 3

    .line 1
    iget-boolean v0, p0, Landroidx/lifecycle/w;->b:Z

    .line 2
    .line 3
    if-eqz v0, :cond_3

    .line 4
    .line 5
    sget-object v0, Lo/a;->b:Lo/a;

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    sget-object v0, Lo/a;->b:Lo/a;

    .line 10
    .line 11
    goto :goto_1

    .line 12
    :cond_0
    const-class v0, Lo/a;

    .line 13
    .line 14
    monitor-enter v0

    .line 15
    :try_start_0
    sget-object v1, Lo/a;->b:Lo/a;

    .line 16
    .line 17
    if-nez v1, :cond_1

    .line 18
    .line 19
    new-instance v1, Lo/a;

    .line 20
    .line 21
    const/4 v2, 0x0

    .line 22
    invoke-direct {v1, v2}, Lo/a;-><init>(I)V

    .line 23
    .line 24
    .line 25
    sput-object v1, Lo/a;->b:Lo/a;

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :catchall_0
    move-exception p1

    .line 29
    goto :goto_2

    .line 30
    :cond_1
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 31
    sget-object v0, Lo/a;->b:Lo/a;

    .line 32
    .line 33
    :goto_1
    iget-object v0, v0, Lo/a;->a:Ljava/lang/Object;

    .line 34
    .line 35
    check-cast v0, Lo/a;

    .line 36
    .line 37
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 38
    .line 39
    .line 40
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    .line 45
    .line 46
    .line 47
    move-result-object v0

    .line 48
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 49
    .line 50
    .line 51
    move-result-object v1

    .line 52
    if-ne v0, v1, :cond_2

    .line 53
    .line 54
    goto :goto_3

    .line 55
    :cond_2
    const-string v0, "Method "

    .line 56
    .line 57
    const-string v1, " must be called on the main thread"

    .line 58
    .line 59
    invoke-static {v0, p1, v1}, LE/h;->n(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object p1

    .line 63
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 64
    .line 65
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object p1

    .line 69
    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 70
    .line 71
    .line 72
    throw v0

    .line 73
    :goto_2
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 74
    throw p1

    .line 75
    :cond_3
    :goto_3
    return-void
.end method

.method public final s(Landroidx/lifecycle/m;)V
    .locals 1

    .line 1
    const-string v0, "event"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    const-string v0, "handleLifecycleEvent"

    .line 7
    .line 8
    invoke-virtual {p0, v0}, Landroidx/lifecycle/w;->r(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    invoke-virtual {p1}, Landroidx/lifecycle/m;->a()Landroidx/lifecycle/n;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    invoke-virtual {p0, p1}, Landroidx/lifecycle/w;->t(Landroidx/lifecycle/n;)V

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method public final t(Landroidx/lifecycle/n;)V
    .locals 3

    .line 1
    iget-object v0, p0, Landroidx/lifecycle/w;->d:Landroidx/lifecycle/n;

    .line 2
    .line 3
    if-ne v0, p1, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    sget-object v1, Landroidx/lifecycle/n;->h:Landroidx/lifecycle/n;

    .line 7
    .line 8
    sget-object v2, Landroidx/lifecycle/n;->g:Landroidx/lifecycle/n;

    .line 9
    .line 10
    if-ne v0, v1, :cond_2

    .line 11
    .line 12
    if-eq p1, v2, :cond_1

    .line 13
    .line 14
    goto :goto_0

    .line 15
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 16
    .line 17
    const-string v1, "State must be at least CREATED to move to "

    .line 18
    .line 19
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 23
    .line 24
    .line 25
    const-string p1, ", but was "

    .line 26
    .line 27
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    iget-object p1, p0, Landroidx/lifecycle/w;->d:Landroidx/lifecycle/n;

    .line 31
    .line 32
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    const-string p1, " in component "

    .line 36
    .line 37
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    iget-object p1, p0, Landroidx/lifecycle/w;->e:Ljava/lang/ref/WeakReference;

    .line 41
    .line 42
    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    move-result-object p1

    .line 46
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object p1

    .line 53
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 54
    .line 55
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object p1

    .line 59
    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    throw v0

    .line 63
    :cond_2
    :goto_0
    iput-object p1, p0, Landroidx/lifecycle/w;->d:Landroidx/lifecycle/n;

    .line 64
    .line 65
    iget-boolean p1, p0, Landroidx/lifecycle/w;->g:Z

    .line 66
    .line 67
    const/4 v0, 0x1

    .line 68
    if-nez p1, :cond_5

    .line 69
    .line 70
    iget p1, p0, Landroidx/lifecycle/w;->f:I

    .line 71
    .line 72
    if-eqz p1, :cond_3

    .line 73
    .line 74
    goto :goto_1

    .line 75
    :cond_3
    iput-boolean v0, p0, Landroidx/lifecycle/w;->g:Z

    .line 76
    .line 77
    invoke-virtual {p0}, Landroidx/lifecycle/w;->u()V

    .line 78
    .line 79
    .line 80
    const/4 p1, 0x0

    .line 81
    iput-boolean p1, p0, Landroidx/lifecycle/w;->g:Z

    .line 82
    .line 83
    iget-object p1, p0, Landroidx/lifecycle/w;->d:Landroidx/lifecycle/n;

    .line 84
    .line 85
    if-ne p1, v2, :cond_4

    .line 86
    .line 87
    new-instance p1, Lp/a;

    .line 88
    .line 89
    invoke-direct {p1}, Lp/a;-><init>()V

    .line 90
    .line 91
    .line 92
    iput-object p1, p0, Landroidx/lifecycle/w;->c:Lp/a;

    .line 93
    .line 94
    :cond_4
    return-void

    .line 95
    :cond_5
    :goto_1
    iput-boolean v0, p0, Landroidx/lifecycle/w;->h:Z

    .line 96
    .line 97
    return-void
.end method

.method public final u()V
    .locals 7

    .line 1
    iget-object v0, p0, Landroidx/lifecycle/w;->e:Ljava/lang/ref/WeakReference;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Landroidx/lifecycle/u;

    .line 8
    .line 9
    if-eqz v0, :cond_f

    .line 10
    .line 11
    :cond_0
    iget-object v1, p0, Landroidx/lifecycle/w;->c:Lp/a;

    .line 12
    .line 13
    iget v2, v1, Lp/f;->j:I

    .line 14
    .line 15
    const/4 v3, 0x0

    .line 16
    if-nez v2, :cond_1

    .line 17
    .line 18
    goto :goto_0

    .line 19
    :cond_1
    iget-object v1, v1, Lp/f;->g:Lp/c;

    .line 20
    .line 21
    invoke-static {v1}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 22
    .line 23
    .line 24
    iget-object v1, v1, Lp/c;->h:Ljava/lang/Object;

    .line 25
    .line 26
    check-cast v1, Landroidx/lifecycle/v;

    .line 27
    .line 28
    iget-object v1, v1, Landroidx/lifecycle/v;->a:Landroidx/lifecycle/n;

    .line 29
    .line 30
    iget-object v2, p0, Landroidx/lifecycle/w;->c:Lp/a;

    .line 31
    .line 32
    iget-object v2, v2, Lp/f;->h:Lp/c;

    .line 33
    .line 34
    invoke-static {v2}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 35
    .line 36
    .line 37
    iget-object v2, v2, Lp/c;->h:Ljava/lang/Object;

    .line 38
    .line 39
    check-cast v2, Landroidx/lifecycle/v;

    .line 40
    .line 41
    iget-object v2, v2, Landroidx/lifecycle/v;->a:Landroidx/lifecycle/n;

    .line 42
    .line 43
    if-ne v1, v2, :cond_6

    .line 44
    .line 45
    iget-object v1, p0, Landroidx/lifecycle/w;->d:Landroidx/lifecycle/n;

    .line 46
    .line 47
    if-ne v1, v2, :cond_6

    .line 48
    .line 49
    :goto_0
    iput-boolean v3, p0, Landroidx/lifecycle/w;->h:Z

    .line 50
    .line 51
    iget-object v0, p0, Landroidx/lifecycle/w;->d:Landroidx/lifecycle/n;

    .line 52
    .line 53
    iget-object v1, p0, Landroidx/lifecycle/w;->j:Lk2/a;

    .line 54
    .line 55
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 56
    .line 57
    .line 58
    if-nez v0, :cond_2

    .line 59
    .line 60
    sget-object v0, Ll2/a;->a:LF1/e;

    .line 61
    .line 62
    :cond_2
    monitor-enter v1

    .line 63
    :try_start_0
    sget-object v2, Lk2/a;->c:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 64
    .line 65
    invoke-virtual {v2, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v3

    .line 69
    invoke-static {v3, v0}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 70
    .line 71
    .line 72
    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 73
    if-eqz v3, :cond_3

    .line 74
    .line 75
    monitor-exit v1

    .line 76
    goto :goto_3

    .line 77
    :cond_3
    :try_start_1
    invoke-virtual {v2, v1, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 78
    .line 79
    .line 80
    iget v0, v1, Lk2/a;->b:I

    .line 81
    .line 82
    and-int/lit8 v2, v0, 0x1

    .line 83
    .line 84
    if-nez v2, :cond_5

    .line 85
    .line 86
    add-int/lit8 v0, v0, 0x1

    .line 87
    .line 88
    iput v0, v1, Lk2/a;->b:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 89
    .line 90
    monitor-exit v1

    .line 91
    :goto_1
    monitor-enter v1

    .line 92
    :try_start_2
    iget v2, v1, Lk2/a;->b:I

    .line 93
    .line 94
    if-ne v2, v0, :cond_4

    .line 95
    .line 96
    add-int/lit8 v0, v0, 0x1

    .line 97
    .line 98
    iput v0, v1, Lk2/a;->b:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 99
    .line 100
    monitor-exit v1

    .line 101
    goto :goto_3

    .line 102
    :catchall_0
    move-exception v0

    .line 103
    goto :goto_2

    .line 104
    :cond_4
    monitor-exit v1

    .line 105
    move v0, v2

    .line 106
    goto :goto_1

    .line 107
    :goto_2
    monitor-exit v1

    .line 108
    throw v0

    .line 109
    :catchall_1
    move-exception v0

    .line 110
    goto :goto_4

    .line 111
    :cond_5
    add-int/lit8 v0, v0, 0x2

    .line 112
    .line 113
    :try_start_3
    iput v0, v1, Lk2/a;->b:I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 114
    .line 115
    monitor-exit v1

    .line 116
    :goto_3
    return-void

    .line 117
    :goto_4
    monitor-exit v1

    .line 118
    throw v0

    .line 119
    :cond_6
    iput-boolean v3, p0, Landroidx/lifecycle/w;->h:Z

    .line 120
    .line 121
    iget-object v1, p0, Landroidx/lifecycle/w;->d:Landroidx/lifecycle/n;

    .line 122
    .line 123
    iget-object v2, p0, Landroidx/lifecycle/w;->c:Lp/a;

    .line 124
    .line 125
    iget-object v2, v2, Lp/f;->g:Lp/c;

    .line 126
    .line 127
    invoke-static {v2}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 128
    .line 129
    .line 130
    iget-object v2, v2, Lp/c;->h:Ljava/lang/Object;

    .line 131
    .line 132
    check-cast v2, Landroidx/lifecycle/v;

    .line 133
    .line 134
    iget-object v2, v2, Landroidx/lifecycle/v;->a:Landroidx/lifecycle/n;

    .line 135
    .line 136
    invoke-virtual {v1, v2}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 137
    .line 138
    .line 139
    move-result v1

    .line 140
    if-gez v1, :cond_c

    .line 141
    .line 142
    iget-object v1, p0, Landroidx/lifecycle/w;->c:Lp/a;

    .line 143
    .line 144
    new-instance v2, Lp/b;

    .line 145
    .line 146
    iget-object v3, v1, Lp/f;->h:Lp/c;

    .line 147
    .line 148
    iget-object v4, v1, Lp/f;->g:Lp/c;

    .line 149
    .line 150
    const/4 v5, 0x1

    .line 151
    invoke-direct {v2, v3, v4, v5}, Lp/b;-><init>(Lp/c;Lp/c;I)V

    .line 152
    .line 153
    .line 154
    iget-object v1, v1, Lp/f;->i:Ljava/util/WeakHashMap;

    .line 155
    .line 156
    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 157
    .line 158
    invoke-virtual {v1, v2, v3}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 159
    .line 160
    .line 161
    :cond_7
    invoke-virtual {v2}, Lp/b;->hasNext()Z

    .line 162
    .line 163
    .line 164
    move-result v1

    .line 165
    if-eqz v1, :cond_c

    .line 166
    .line 167
    iget-boolean v1, p0, Landroidx/lifecycle/w;->h:Z

    .line 168
    .line 169
    if-nez v1, :cond_c

    .line 170
    .line 171
    invoke-virtual {v2}, Lp/b;->next()Ljava/lang/Object;

    .line 172
    .line 173
    .line 174
    move-result-object v1

    .line 175
    check-cast v1, Ljava/util/Map$Entry;

    .line 176
    .line 177
    const-string v3, "next()"

    .line 178
    .line 179
    invoke-static {v1, v3}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 180
    .line 181
    .line 182
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 183
    .line 184
    .line 185
    move-result-object v3

    .line 186
    check-cast v3, Landroidx/lifecycle/t;

    .line 187
    .line 188
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 189
    .line 190
    .line 191
    move-result-object v1

    .line 192
    check-cast v1, Landroidx/lifecycle/v;

    .line 193
    .line 194
    :goto_5
    iget-object v4, v1, Landroidx/lifecycle/v;->a:Landroidx/lifecycle/n;

    .line 195
    .line 196
    iget-object v5, p0, Landroidx/lifecycle/w;->d:Landroidx/lifecycle/n;

    .line 197
    .line 198
    invoke-virtual {v4, v5}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 199
    .line 200
    .line 201
    move-result v4

    .line 202
    if-lez v4, :cond_7

    .line 203
    .line 204
    iget-boolean v4, p0, Landroidx/lifecycle/w;->h:Z

    .line 205
    .line 206
    if-nez v4, :cond_7

    .line 207
    .line 208
    iget-object v4, p0, Landroidx/lifecycle/w;->c:Lp/a;

    .line 209
    .line 210
    iget-object v4, v4, Lp/a;->k:Ljava/util/HashMap;

    .line 211
    .line 212
    invoke-virtual {v4, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 213
    .line 214
    .line 215
    move-result v4

    .line 216
    if-eqz v4, :cond_7

    .line 217
    .line 218
    sget-object v4, Landroidx/lifecycle/m;->Companion:Landroidx/lifecycle/k;

    .line 219
    .line 220
    iget-object v5, v1, Landroidx/lifecycle/v;->a:Landroidx/lifecycle/n;

    .line 221
    .line 222
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 223
    .line 224
    .line 225
    const-string v4, "state"

    .line 226
    .line 227
    invoke-static {v5, v4}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 228
    .line 229
    .line 230
    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    .line 231
    .line 232
    .line 233
    move-result v4

    .line 234
    const/4 v5, 0x2

    .line 235
    if-eq v4, v5, :cond_a

    .line 236
    .line 237
    const/4 v5, 0x3

    .line 238
    if-eq v4, v5, :cond_9

    .line 239
    .line 240
    const/4 v5, 0x4

    .line 241
    if-eq v4, v5, :cond_8

    .line 242
    .line 243
    const/4 v4, 0x0

    .line 244
    goto :goto_6

    .line 245
    :cond_8
    sget-object v4, Landroidx/lifecycle/m;->ON_PAUSE:Landroidx/lifecycle/m;

    .line 246
    .line 247
    goto :goto_6

    .line 248
    :cond_9
    sget-object v4, Landroidx/lifecycle/m;->ON_STOP:Landroidx/lifecycle/m;

    .line 249
    .line 250
    goto :goto_6

    .line 251
    :cond_a
    sget-object v4, Landroidx/lifecycle/m;->ON_DESTROY:Landroidx/lifecycle/m;

    .line 252
    .line 253
    :goto_6
    if-eqz v4, :cond_b

    .line 254
    .line 255
    invoke-virtual {v4}, Landroidx/lifecycle/m;->a()Landroidx/lifecycle/n;

    .line 256
    .line 257
    .line 258
    move-result-object v5

    .line 259
    iget-object v6, p0, Landroidx/lifecycle/w;->i:Ljava/util/ArrayList;

    .line 260
    .line 261
    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 262
    .line 263
    .line 264
    invoke-virtual {v1, v0, v4}, Landroidx/lifecycle/v;->a(Landroidx/lifecycle/u;Landroidx/lifecycle/m;)V

    .line 265
    .line 266
    .line 267
    iget-object v4, p0, Landroidx/lifecycle/w;->i:Ljava/util/ArrayList;

    .line 268
    .line 269
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 270
    .line 271
    .line 272
    move-result v5

    .line 273
    add-int/lit8 v5, v5, -0x1

    .line 274
    .line 275
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 276
    .line 277
    .line 278
    goto :goto_5

    .line 279
    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 280
    .line 281
    new-instance v2, Ljava/lang/StringBuilder;

    .line 282
    .line 283
    const-string v3, "no event down from "

    .line 284
    .line 285
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 286
    .line 287
    .line 288
    iget-object v1, v1, Landroidx/lifecycle/v;->a:Landroidx/lifecycle/n;

    .line 289
    .line 290
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 291
    .line 292
    .line 293
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 294
    .line 295
    .line 296
    move-result-object v1

    .line 297
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 298
    .line 299
    .line 300
    throw v0

    .line 301
    :cond_c
    iget-object v1, p0, Landroidx/lifecycle/w;->c:Lp/a;

    .line 302
    .line 303
    iget-object v1, v1, Lp/f;->h:Lp/c;

    .line 304
    .line 305
    iget-boolean v2, p0, Landroidx/lifecycle/w;->h:Z

    .line 306
    .line 307
    if-nez v2, :cond_0

    .line 308
    .line 309
    if-eqz v1, :cond_0

    .line 310
    .line 311
    iget-object v2, p0, Landroidx/lifecycle/w;->d:Landroidx/lifecycle/n;

    .line 312
    .line 313
    iget-object v1, v1, Lp/c;->h:Ljava/lang/Object;

    .line 314
    .line 315
    check-cast v1, Landroidx/lifecycle/v;

    .line 316
    .line 317
    iget-object v1, v1, Landroidx/lifecycle/v;->a:Landroidx/lifecycle/n;

    .line 318
    .line 319
    invoke-virtual {v2, v1}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 320
    .line 321
    .line 322
    move-result v1

    .line 323
    if-lez v1, :cond_0

    .line 324
    .line 325
    iget-object v1, p0, Landroidx/lifecycle/w;->c:Lp/a;

    .line 326
    .line 327
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 328
    .line 329
    .line 330
    new-instance v2, Lp/d;

    .line 331
    .line 332
    invoke-direct {v2, v1}, Lp/d;-><init>(Lp/f;)V

    .line 333
    .line 334
    .line 335
    iget-object v1, v1, Lp/f;->i:Ljava/util/WeakHashMap;

    .line 336
    .line 337
    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 338
    .line 339
    invoke-virtual {v1, v2, v3}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 340
    .line 341
    .line 342
    :cond_d
    invoke-virtual {v2}, Lp/d;->hasNext()Z

    .line 343
    .line 344
    .line 345
    move-result v1

    .line 346
    if-eqz v1, :cond_0

    .line 347
    .line 348
    iget-boolean v1, p0, Landroidx/lifecycle/w;->h:Z

    .line 349
    .line 350
    if-nez v1, :cond_0

    .line 351
    .line 352
    invoke-virtual {v2}, Lp/d;->next()Ljava/lang/Object;

    .line 353
    .line 354
    .line 355
    move-result-object v1

    .line 356
    check-cast v1, Ljava/util/Map$Entry;

    .line 357
    .line 358
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 359
    .line 360
    .line 361
    move-result-object v3

    .line 362
    check-cast v3, Landroidx/lifecycle/t;

    .line 363
    .line 364
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 365
    .line 366
    .line 367
    move-result-object v1

    .line 368
    check-cast v1, Landroidx/lifecycle/v;

    .line 369
    .line 370
    :goto_7
    iget-object v4, v1, Landroidx/lifecycle/v;->a:Landroidx/lifecycle/n;

    .line 371
    .line 372
    iget-object v5, p0, Landroidx/lifecycle/w;->d:Landroidx/lifecycle/n;

    .line 373
    .line 374
    invoke-virtual {v4, v5}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 375
    .line 376
    .line 377
    move-result v4

    .line 378
    if-gez v4, :cond_d

    .line 379
    .line 380
    iget-boolean v4, p0, Landroidx/lifecycle/w;->h:Z

    .line 381
    .line 382
    if-nez v4, :cond_d

    .line 383
    .line 384
    iget-object v4, p0, Landroidx/lifecycle/w;->c:Lp/a;

    .line 385
    .line 386
    iget-object v4, v4, Lp/a;->k:Ljava/util/HashMap;

    .line 387
    .line 388
    invoke-virtual {v4, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 389
    .line 390
    .line 391
    move-result v4

    .line 392
    if-eqz v4, :cond_d

    .line 393
    .line 394
    iget-object v4, v1, Landroidx/lifecycle/v;->a:Landroidx/lifecycle/n;

    .line 395
    .line 396
    iget-object v5, p0, Landroidx/lifecycle/w;->i:Ljava/util/ArrayList;

    .line 397
    .line 398
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 399
    .line 400
    .line 401
    sget-object v4, Landroidx/lifecycle/m;->Companion:Landroidx/lifecycle/k;

    .line 402
    .line 403
    iget-object v5, v1, Landroidx/lifecycle/v;->a:Landroidx/lifecycle/n;

    .line 404
    .line 405
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 406
    .line 407
    .line 408
    invoke-static {v5}, Landroidx/lifecycle/k;->a(Landroidx/lifecycle/n;)Landroidx/lifecycle/m;

    .line 409
    .line 410
    .line 411
    move-result-object v4

    .line 412
    if-eqz v4, :cond_e

    .line 413
    .line 414
    invoke-virtual {v1, v0, v4}, Landroidx/lifecycle/v;->a(Landroidx/lifecycle/u;Landroidx/lifecycle/m;)V

    .line 415
    .line 416
    .line 417
    iget-object v4, p0, Landroidx/lifecycle/w;->i:Ljava/util/ArrayList;

    .line 418
    .line 419
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 420
    .line 421
    .line 422
    move-result v5

    .line 423
    add-int/lit8 v5, v5, -0x1

    .line 424
    .line 425
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 426
    .line 427
    .line 428
    goto :goto_7

    .line 429
    :cond_e
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 430
    .line 431
    new-instance v2, Ljava/lang/StringBuilder;

    .line 432
    .line 433
    const-string v3, "no event up from "

    .line 434
    .line 435
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 436
    .line 437
    .line 438
    iget-object v1, v1, Landroidx/lifecycle/v;->a:Landroidx/lifecycle/n;

    .line 439
    .line 440
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 441
    .line 442
    .line 443
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 444
    .line 445
    .line 446
    move-result-object v1

    .line 447
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 448
    .line 449
    .line 450
    throw v0

    .line 451
    :cond_f
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 452
    .line 453
    const-string v1, "LifecycleOwner of this LifecycleRegistry is already garbage collected. It is too late to change lifecycle state."

    .line 454
    .line 455
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 456
    .line 457
    .line 458
    throw v0
.end method
