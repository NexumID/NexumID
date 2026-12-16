.class public final Lf0/C;
.super Lk0/s;
.source "SourceFile"

# interfaces
.implements Ld0/M;


# instance fields
.field public final J0:Landroid/content/Context;

.field public final K0:Lf0/i;

.field public final L0:Lf0/A;

.field public final M0:LE/o;

.field public N0:I

.field public O0:Z

.field public P0:Z

.field public Q0:LV/o;

.field public R0:LV/o;

.field public S0:J

.field public T0:Z

.field public U0:Z

.field public V0:Z

.field public W0:I


# direct methods
.method public constructor <init>(Lh/l;Lk0/k;ZLandroid/os/Handler;Ld0/A;Lf0/A;)V
    .locals 3

    .line 1
    sget v0, LY/x;->a:I

    .line 2
    .line 3
    const/16 v1, 0x23

    .line 4
    .line 5
    if-lt v0, v1, :cond_0

    .line 6
    .line 7
    new-instance v0, LE/o;

    .line 8
    .line 9
    sget-object v1, Lk0/j;->g:Lk0/j;

    .line 10
    .line 11
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 12
    .line 13
    .line 14
    new-instance v2, Ljava/util/HashSet;

    .line 15
    .line 16
    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 17
    .line 18
    .line 19
    iput-object v2, v0, LE/o;->g:Ljava/lang/Object;

    .line 20
    .line 21
    iput-object v1, v0, LE/o;->h:Ljava/lang/Object;

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    const/4 v0, 0x0

    .line 25
    :goto_0
    const/4 v1, 0x1

    .line 26
    const v2, 0x472c4400    # 44100.0f

    .line 27
    .line 28
    .line 29
    invoke-direct {p0, v1, p2, p3, v2}, Lk0/s;-><init>(ILk0/k;ZF)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    iput-object p1, p0, Lf0/C;->J0:Landroid/content/Context;

    .line 37
    .line 38
    iput-object p6, p0, Lf0/C;->L0:Lf0/A;

    .line 39
    .line 40
    iput-object v0, p0, Lf0/C;->M0:LE/o;

    .line 41
    .line 42
    const/16 p1, -0x3e8

    .line 43
    .line 44
    iput p1, p0, Lf0/C;->W0:I

    .line 45
    .line 46
    new-instance p1, Lf0/i;

    .line 47
    .line 48
    const/4 p2, 0x0

    .line 49
    invoke-direct {p1, p4, p5, p2}, Lf0/i;-><init>(Landroid/os/Handler;Ld0/A;I)V

    .line 50
    .line 51
    .line 52
    iput-object p1, p0, Lf0/C;->K0:Lf0/i;

    .line 53
    .line 54
    new-instance p1, LE/d;

    .line 55
    .line 56
    const/16 p2, 0x1a

    .line 57
    .line 58
    invoke-direct {p1, p2, p0}, LE/d;-><init>(ILjava/lang/Object;)V

    .line 59
    .line 60
    .line 61
    iput-object p1, p6, Lf0/A;->r:LE/d;

    .line 62
    .line 63
    return-void
.end method


# virtual methods
.method public final C(Lk0/o;LV/o;LV/o;)Ld0/h;
    .locals 10

    .line 1
    invoke-virtual {p1, p2, p3}, Lk0/o;->b(LV/o;LV/o;)Ld0/h;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v1, p0, Lk0/s;->L:LE/d;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    if-nez v1, :cond_0

    .line 9
    .line 10
    invoke-virtual {p0, p3}, Lf0/C;->q0(LV/o;)Z

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    if-eqz v1, :cond_0

    .line 15
    .line 16
    const/4 v1, 0x1

    .line 17
    goto :goto_0

    .line 18
    :cond_0
    const/4 v1, 0x0

    .line 19
    :goto_0
    iget v3, v0, Ld0/h;->e:I

    .line 20
    .line 21
    if-eqz v1, :cond_1

    .line 22
    .line 23
    const v1, 0x8000

    .line 24
    .line 25
    .line 26
    or-int/2addr v3, v1

    .line 27
    :cond_1
    invoke-virtual {p0, p1, p3}, Lf0/C;->w0(Lk0/o;LV/o;)I

    .line 28
    .line 29
    .line 30
    move-result v1

    .line 31
    iget v4, p0, Lf0/C;->N0:I

    .line 32
    .line 33
    if-le v1, v4, :cond_2

    .line 34
    .line 35
    or-int/lit8 v3, v3, 0x40

    .line 36
    .line 37
    :cond_2
    move v9, v3

    .line 38
    new-instance v1, Ld0/h;

    .line 39
    .line 40
    if-eqz v9, :cond_3

    .line 41
    .line 42
    const/4 v8, 0x0

    .line 43
    goto :goto_1

    .line 44
    :cond_3
    iget v2, v0, Ld0/h;->d:I

    .line 45
    .line 46
    move v8, v2

    .line 47
    :goto_1
    iget-object v5, p1, Lk0/o;->a:Ljava/lang/String;

    .line 48
    .line 49
    move-object v4, v1

    .line 50
    move-object v6, p2

    .line 51
    move-object v7, p3

    .line 52
    invoke-direct/range {v4 .. v9}, Ld0/h;-><init>(Ljava/lang/String;LV/o;LV/o;II)V

    .line 53
    .line 54
    .line 55
    return-object v1
.end method

.method public final N(F[LV/o;)F
    .locals 5

    .line 1
    array-length v0, p2

    .line 2
    const/4 v1, -0x1

    .line 3
    const/4 v2, 0x0

    .line 4
    const/4 v3, -0x1

    .line 5
    :goto_0
    if-ge v2, v0, :cond_1

    .line 6
    .line 7
    aget-object v4, p2, v2

    .line 8
    .line 9
    iget v4, v4, LV/o;->D:I

    .line 10
    .line 11
    if-eq v4, v1, :cond_0

    .line 12
    .line 13
    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    .line 14
    .line 15
    .line 16
    move-result v3

    .line 17
    :cond_0
    add-int/lit8 v2, v2, 0x1

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_1
    if-ne v3, v1, :cond_2

    .line 21
    .line 22
    const/high16 p1, -0x40800000    # -1.0f

    .line 23
    .line 24
    goto :goto_1

    .line 25
    :cond_2
    int-to-float p2, v3

    .line 26
    mul-float p1, p1, p2

    .line 27
    .line 28
    :goto_1
    return p1
.end method

.method public final O(Lk0/j;LV/o;Z)Ljava/util/ArrayList;
    .locals 3

    .line 1
    iget-object v0, p2, LV/o;->n:Ljava/lang/String;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    sget-object p1, LG1/Y;->k:LG1/Y;

    .line 6
    .line 7
    goto :goto_1

    .line 8
    :cond_0
    iget-object v0, p0, Lf0/C;->L0:Lf0/A;

    .line 9
    .line 10
    invoke-virtual {v0, p2}, Lf0/A;->i(LV/o;)I

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    const/4 v1, 0x0

    .line 15
    if-eqz v0, :cond_2

    .line 16
    .line 17
    const-string v0, "audio/raw"

    .line 18
    .line 19
    invoke-static {v0, v1, v1}, Lk0/y;->e(Ljava/lang/String;ZZ)Ljava/util/List;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 24
    .line 25
    .line 26
    move-result v2

    .line 27
    if-eqz v2, :cond_1

    .line 28
    .line 29
    const/4 v0, 0x0

    .line 30
    goto :goto_0

    .line 31
    :cond_1
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    check-cast v0, Lk0/o;

    .line 36
    .line 37
    :goto_0
    if-eqz v0, :cond_2

    .line 38
    .line 39
    invoke-static {v0}, LG1/G;->o(Ljava/lang/Object;)LG1/Y;

    .line 40
    .line 41
    .line 42
    move-result-object p1

    .line 43
    goto :goto_1

    .line 44
    :cond_2
    invoke-static {p1, p2, p3, v1}, Lk0/y;->g(Lk0/j;LV/o;ZZ)LG1/Y;

    .line 45
    .line 46
    .line 47
    move-result-object p1

    .line 48
    :goto_1
    sget-object p3, Lk0/y;->a:Ljava/util/HashMap;

    .line 49
    .line 50
    new-instance p3, Ljava/util/ArrayList;

    .line 51
    .line 52
    invoke-direct {p3, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 53
    .line 54
    .line 55
    new-instance p1, LA0/a;

    .line 56
    .line 57
    const/16 v0, 0x12

    .line 58
    .line 59
    invoke-direct {p1, v0, p2}, LA0/a;-><init>(ILjava/lang/Object;)V

    .line 60
    .line 61
    .line 62
    new-instance p2, LP1/a;

    .line 63
    .line 64
    const/4 v0, 0x1

    .line 65
    invoke-direct {p2, v0, p1}, LP1/a;-><init>(ILjava/lang/Object;)V

    .line 66
    .line 67
    .line 68
    invoke-static {p3, p2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 69
    .line 70
    .line 71
    return-object p3
.end method

.method public final P(Lk0/o;LV/o;Landroid/media/MediaCrypto;F)Le0/d;
    .locals 12

    .line 1
    move-object v0, p0

    .line 2
    move-object v2, p1

    .line 3
    move-object v4, p2

    .line 4
    move/from16 v1, p4

    .line 5
    .line 6
    iget-object v3, v0, Ld0/f;->p:[LV/o;

    .line 7
    .line 8
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    .line 10
    .line 11
    invoke-virtual {p0, p1, p2}, Lf0/C;->w0(Lk0/o;LV/o;)I

    .line 12
    .line 13
    .line 14
    move-result v5

    .line 15
    array-length v6, v3

    .line 16
    const/4 v7, 0x1

    .line 17
    const/4 v8, 0x0

    .line 18
    if-ne v6, v7, :cond_0

    .line 19
    .line 20
    goto :goto_1

    .line 21
    :cond_0
    array-length v6, v3

    .line 22
    const/4 v9, 0x0

    .line 23
    :goto_0
    if-ge v9, v6, :cond_2

    .line 24
    .line 25
    aget-object v10, v3, v9

    .line 26
    .line 27
    invoke-virtual {p1, p2, v10}, Lk0/o;->b(LV/o;LV/o;)Ld0/h;

    .line 28
    .line 29
    .line 30
    move-result-object v11

    .line 31
    iget v11, v11, Ld0/h;->d:I

    .line 32
    .line 33
    if-eqz v11, :cond_1

    .line 34
    .line 35
    invoke-virtual {p0, p1, v10}, Lf0/C;->w0(Lk0/o;LV/o;)I

    .line 36
    .line 37
    .line 38
    move-result v10

    .line 39
    invoke-static {v5, v10}, Ljava/lang/Math;->max(II)I

    .line 40
    .line 41
    .line 42
    move-result v5

    .line 43
    :cond_1
    add-int/lit8 v9, v9, 0x1

    .line 44
    .line 45
    goto :goto_0

    .line 46
    :cond_2
    :goto_1
    iput v5, v0, Lf0/C;->N0:I

    .line 47
    .line 48
    sget v3, LY/x;->a:I

    .line 49
    .line 50
    const/16 v5, 0x18

    .line 51
    .line 52
    iget-object v6, v2, Lk0/o;->a:Ljava/lang/String;

    .line 53
    .line 54
    if-ge v3, v5, :cond_4

    .line 55
    .line 56
    const-string v9, "OMX.SEC.aac.dec"

    .line 57
    .line 58
    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 59
    .line 60
    .line 61
    move-result v9

    .line 62
    if-eqz v9, :cond_4

    .line 63
    .line 64
    const-string v9, "samsung"

    .line 65
    .line 66
    sget-object v10, LY/x;->c:Ljava/lang/String;

    .line 67
    .line 68
    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 69
    .line 70
    .line 71
    move-result v9

    .line 72
    if-eqz v9, :cond_4

    .line 73
    .line 74
    sget-object v9, LY/x;->b:Ljava/lang/String;

    .line 75
    .line 76
    const-string v10, "zeroflte"

    .line 77
    .line 78
    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 79
    .line 80
    .line 81
    move-result v10

    .line 82
    if-nez v10, :cond_3

    .line 83
    .line 84
    const-string v10, "herolte"

    .line 85
    .line 86
    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 87
    .line 88
    .line 89
    move-result v10

    .line 90
    if-nez v10, :cond_3

    .line 91
    .line 92
    const-string v10, "heroqlte"

    .line 93
    .line 94
    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 95
    .line 96
    .line 97
    move-result v9

    .line 98
    if-eqz v9, :cond_4

    .line 99
    .line 100
    :cond_3
    const/4 v9, 0x1

    .line 101
    goto :goto_2

    .line 102
    :cond_4
    const/4 v9, 0x0

    .line 103
    :goto_2
    iput-boolean v9, v0, Lf0/C;->O0:Z

    .line 104
    .line 105
    const-string v9, "OMX.google.opus.decoder"

    .line 106
    .line 107
    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 108
    .line 109
    .line 110
    move-result v9

    .line 111
    if-nez v9, :cond_6

    .line 112
    .line 113
    const-string v9, "c2.android.opus.decoder"

    .line 114
    .line 115
    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 116
    .line 117
    .line 118
    move-result v9

    .line 119
    if-nez v9, :cond_6

    .line 120
    .line 121
    const-string v9, "OMX.google.vorbis.decoder"

    .line 122
    .line 123
    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 124
    .line 125
    .line 126
    move-result v9

    .line 127
    if-nez v9, :cond_6

    .line 128
    .line 129
    const-string v9, "c2.android.vorbis.decoder"

    .line 130
    .line 131
    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 132
    .line 133
    .line 134
    move-result v6

    .line 135
    if-eqz v6, :cond_5

    .line 136
    .line 137
    goto :goto_3

    .line 138
    :cond_5
    const/4 v6, 0x0

    .line 139
    goto :goto_4

    .line 140
    :cond_6
    :goto_3
    const/4 v6, 0x1

    .line 141
    :goto_4
    iput-boolean v6, v0, Lf0/C;->P0:Z

    .line 142
    .line 143
    iget v6, v0, Lf0/C;->N0:I

    .line 144
    .line 145
    new-instance v9, Landroid/media/MediaFormat;

    .line 146
    .line 147
    invoke-direct {v9}, Landroid/media/MediaFormat;-><init>()V

    .line 148
    .line 149
    .line 150
    iget-object v10, v2, Lk0/o;->c:Ljava/lang/String;

    .line 151
    .line 152
    const-string v11, "mime"

    .line 153
    .line 154
    invoke-virtual {v9, v11, v10}, Landroid/media/MediaFormat;->setString(Ljava/lang/String;Ljava/lang/String;)V

    .line 155
    .line 156
    .line 157
    iget v10, v4, LV/o;->C:I

    .line 158
    .line 159
    const-string v11, "channel-count"

    .line 160
    .line 161
    invoke-virtual {v9, v11, v10}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 162
    .line 163
    .line 164
    const-string v10, "sample-rate"

    .line 165
    .line 166
    iget v11, v4, LV/o;->D:I

    .line 167
    .line 168
    invoke-virtual {v9, v10, v11}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 169
    .line 170
    .line 171
    iget-object v10, v4, LV/o;->q:Ljava/util/List;

    .line 172
    .line 173
    invoke-static {v9, v10}, LY/l;->y(Landroid/media/MediaFormat;Ljava/util/List;)V

    .line 174
    .line 175
    .line 176
    const-string v10, "max-input-size"

    .line 177
    .line 178
    invoke-static {v9, v10, v6}, LY/l;->u(Landroid/media/MediaFormat;Ljava/lang/String;I)V

    .line 179
    .line 180
    .line 181
    const/16 v6, 0x17

    .line 182
    .line 183
    if-lt v3, v6, :cond_8

    .line 184
    .line 185
    const-string v10, "priority"

    .line 186
    .line 187
    invoke-virtual {v9, v10, v8}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 188
    .line 189
    .line 190
    const/high16 v10, -0x40800000    # -1.0f

    .line 191
    .line 192
    cmpl-float v10, v1, v10

    .line 193
    .line 194
    if-eqz v10, :cond_8

    .line 195
    .line 196
    if-ne v3, v6, :cond_7

    .line 197
    .line 198
    sget-object v6, LY/x;->d:Ljava/lang/String;

    .line 199
    .line 200
    const-string v10, "ZTE B2017G"

    .line 201
    .line 202
    invoke-virtual {v10, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 203
    .line 204
    .line 205
    move-result v10

    .line 206
    if-nez v10, :cond_8

    .line 207
    .line 208
    const-string v10, "AXON 7 mini"

    .line 209
    .line 210
    invoke-virtual {v10, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 211
    .line 212
    .line 213
    move-result v6

    .line 214
    if-eqz v6, :cond_7

    .line 215
    .line 216
    goto :goto_5

    .line 217
    :cond_7
    const-string v6, "operating-rate"

    .line 218
    .line 219
    invoke-virtual {v9, v6, v1}, Landroid/media/MediaFormat;->setFloat(Ljava/lang/String;F)V

    .line 220
    .line 221
    .line 222
    :cond_8
    :goto_5
    const/16 v1, 0x1c

    .line 223
    .line 224
    iget-object v6, v4, LV/o;->n:Ljava/lang/String;

    .line 225
    .line 226
    if-gt v3, v1, :cond_9

    .line 227
    .line 228
    const-string v1, "audio/ac4"

    .line 229
    .line 230
    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 231
    .line 232
    .line 233
    move-result v1

    .line 234
    if-eqz v1, :cond_9

    .line 235
    .line 236
    const-string v1, "ac4-is-sync"

    .line 237
    .line 238
    invoke-virtual {v9, v1, v7}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 239
    .line 240
    .line 241
    :cond_9
    const-string v1, "audio/raw"

    .line 242
    .line 243
    if-lt v3, v5, :cond_a

    .line 244
    .line 245
    new-instance v5, LV/n;

    .line 246
    .line 247
    invoke-direct {v5}, LV/n;-><init>()V

    .line 248
    .line 249
    .line 250
    invoke-static {v1}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    .line 251
    .line 252
    .line 253
    move-result-object v7

    .line 254
    iput-object v7, v5, LV/n;->m:Ljava/lang/String;

    .line 255
    .line 256
    iget v7, v4, LV/o;->C:I

    .line 257
    .line 258
    iput v7, v5, LV/n;->B:I

    .line 259
    .line 260
    iput v11, v5, LV/n;->C:I

    .line 261
    .line 262
    const/4 v7, 0x4

    .line 263
    iput v7, v5, LV/n;->D:I

    .line 264
    .line 265
    new-instance v10, LV/o;

    .line 266
    .line 267
    invoke-direct {v10, v5}, LV/o;-><init>(LV/n;)V

    .line 268
    .line 269
    .line 270
    iget-object v5, v0, Lf0/C;->L0:Lf0/A;

    .line 271
    .line 272
    invoke-virtual {v5, v10}, Lf0/A;->i(LV/o;)I

    .line 273
    .line 274
    .line 275
    move-result v5

    .line 276
    const/4 v10, 0x2

    .line 277
    if-ne v5, v10, :cond_a

    .line 278
    .line 279
    const-string v5, "pcm-encoding"

    .line 280
    .line 281
    invoke-virtual {v9, v5, v7}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 282
    .line 283
    .line 284
    :cond_a
    const/16 v5, 0x20

    .line 285
    .line 286
    if-lt v3, v5, :cond_b

    .line 287
    .line 288
    const-string v5, "max-output-channel-count"

    .line 289
    .line 290
    const/16 v7, 0x63

    .line 291
    .line 292
    invoke-virtual {v9, v5, v7}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 293
    .line 294
    .line 295
    :cond_b
    const/16 v5, 0x23

    .line 296
    .line 297
    if-lt v3, v5, :cond_c

    .line 298
    .line 299
    iget v3, v0, Lf0/C;->W0:I

    .line 300
    .line 301
    neg-int v3, v3

    .line 302
    invoke-static {v8, v3}, Ljava/lang/Math;->max(II)I

    .line 303
    .line 304
    .line 305
    move-result v3

    .line 306
    const-string v5, "importance"

    .line 307
    .line 308
    invoke-virtual {v9, v5, v3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 309
    .line 310
    .line 311
    :cond_c
    iget-object v3, v2, Lk0/o;->b:Ljava/lang/String;

    .line 312
    .line 313
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 314
    .line 315
    .line 316
    move-result v3

    .line 317
    if-eqz v3, :cond_d

    .line 318
    .line 319
    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 320
    .line 321
    .line 322
    move-result v1

    .line 323
    if-nez v1, :cond_d

    .line 324
    .line 325
    move-object v1, v4

    .line 326
    goto :goto_6

    .line 327
    :cond_d
    const/4 v1, 0x0

    .line 328
    :goto_6
    iput-object v1, v0, Lf0/C;->R0:LV/o;

    .line 329
    .line 330
    new-instance v8, Le0/d;

    .line 331
    .line 332
    const/4 v5, 0x0

    .line 333
    iget-object v7, v0, Lf0/C;->M0:LE/o;

    .line 334
    .line 335
    move-object v1, v8

    .line 336
    move-object v2, p1

    .line 337
    move-object v3, v9

    .line 338
    move-object v4, p2

    .line 339
    move-object v6, p3

    .line 340
    invoke-direct/range {v1 .. v7}, Le0/d;-><init>(Lk0/o;Landroid/media/MediaFormat;LV/o;Landroid/view/Surface;Landroid/media/MediaCrypto;LE/o;)V

    .line 341
    .line 342
    .line 343
    return-object v8
.end method

.method public final Q(Lc0/f;)V
    .locals 4

    .line 1
    sget v0, LY/x;->a:I

    .line 2
    .line 3
    const/16 v1, 0x1d

    .line 4
    .line 5
    if-lt v0, v1, :cond_0

    .line 6
    .line 7
    iget-object v0, p1, Lc0/f;->i:LV/o;

    .line 8
    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    iget-object v0, v0, LV/o;->n:Ljava/lang/String;

    .line 12
    .line 13
    const-string v1, "audio/opus"

    .line 14
    .line 15
    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    if-eqz v0, :cond_0

    .line 20
    .line 21
    iget-boolean v0, p0, Lk0/s;->n0:Z

    .line 22
    .line 23
    if-eqz v0, :cond_0

    .line 24
    .line 25
    iget-object v0, p1, Lc0/f;->n:Ljava/nio/ByteBuffer;

    .line 26
    .line 27
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 28
    .line 29
    .line 30
    iget-object p1, p1, Lc0/f;->i:LV/o;

    .line 31
    .line 32
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0}, Ljava/nio/Buffer;->remaining()I

    .line 36
    .line 37
    .line 38
    move-result v1

    .line 39
    const/16 v2, 0x8

    .line 40
    .line 41
    if-ne v1, v2, :cond_0

    .line 42
    .line 43
    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    .line 44
    .line 45
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getLong()J

    .line 50
    .line 51
    .line 52
    move-result-wide v0

    .line 53
    const-wide/32 v2, 0xbb80

    .line 54
    .line 55
    .line 56
    mul-long v0, v0, v2

    .line 57
    .line 58
    const-wide/32 v2, 0x3b9aca00

    .line 59
    .line 60
    .line 61
    div-long/2addr v0, v2

    .line 62
    long-to-int v1, v0

    .line 63
    iget-object v0, p0, Lf0/C;->L0:Lf0/A;

    .line 64
    .line 65
    iget-object v2, v0, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 66
    .line 67
    if-eqz v2, :cond_0

    .line 68
    .line 69
    invoke-static {v2}, Lf0/A;->p(Landroid/media/AudioTrack;)Z

    .line 70
    .line 71
    .line 72
    move-result v2

    .line 73
    if-eqz v2, :cond_0

    .line 74
    .line 75
    iget-object v2, v0, Lf0/A;->t:Lf0/u;

    .line 76
    .line 77
    if-eqz v2, :cond_0

    .line 78
    .line 79
    iget-boolean v2, v2, Lf0/u;->k:Z

    .line 80
    .line 81
    if-eqz v2, :cond_0

    .line 82
    .line 83
    iget-object v0, v0, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 84
    .line 85
    iget p1, p1, LV/o;->F:I

    .line 86
    .line 87
    invoke-static {v0, p1, v1}, LE/l0;->p(Landroid/media/AudioTrack;II)V

    .line 88
    .line 89
    .line 90
    :cond_0
    return-void
.end method

.method public final V(Ljava/lang/Exception;)V
    .locals 4

    .line 1
    const-string v0, "MediaCodecAudioRenderer"

    .line 2
    .line 3
    const-string v1, "Audio codec error"

    .line 4
    .line 5
    invoke-static {v0, v1, p1}, LY/l;->o(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Lf0/C;->K0:Lf0/i;

    .line 9
    .line 10
    iget-object v1, v0, Lf0/i;->b:Landroid/os/Handler;

    .line 11
    .line 12
    if-eqz v1, :cond_0

    .line 13
    .line 14
    new-instance v2, Lf0/g;

    .line 15
    .line 16
    const/4 v3, 0x3

    .line 17
    invoke-direct {v2, v0, p1, v3}, Lf0/g;-><init>(Lf0/i;Ljava/lang/Object;I)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 21
    .line 22
    .line 23
    :cond_0
    return-void
.end method

.method public final W(JJLjava/lang/String;)V
    .locals 9

    .line 1
    iget-object v1, p0, Lf0/C;->K0:Lf0/i;

    .line 2
    .line 3
    iget-object v7, v1, Lf0/i;->b:Landroid/os/Handler;

    .line 4
    .line 5
    if-eqz v7, :cond_0

    .line 6
    .line 7
    new-instance v8, Lf0/g;

    .line 8
    .line 9
    move-object v0, v8

    .line 10
    move-object v2, p5

    .line 11
    move-wide v3, p1

    .line 12
    move-wide v5, p3

    .line 13
    invoke-direct/range {v0 .. v6}, Lf0/g;-><init>(Lf0/i;Ljava/lang/String;JJ)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {v7, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 17
    .line 18
    .line 19
    :cond_0
    return-void
.end method

.method public final X(Ljava/lang/String;)V
    .locals 4

    .line 1
    iget-object v0, p0, Lf0/C;->K0:Lf0/i;

    .line 2
    .line 3
    iget-object v1, v0, Lf0/i;->b:Landroid/os/Handler;

    .line 4
    .line 5
    if-eqz v1, :cond_0

    .line 6
    .line 7
    new-instance v2, Lf0/g;

    .line 8
    .line 9
    const/4 v3, 0x7

    .line 10
    invoke-direct {v2, v0, p1, v3}, Lf0/g;-><init>(Lf0/i;Ljava/lang/Object;I)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 14
    .line 15
    .line 16
    :cond_0
    return-void
.end method

.method public final Y(LB/c;)Ld0/h;
    .locals 4

    .line 1
    iget-object v0, p1, LB/c;->i:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, LV/o;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    iput-object v0, p0, Lf0/C;->Q0:LV/o;

    .line 9
    .line 10
    invoke-super {p0, p1}, Lk0/s;->Y(LB/c;)Ld0/h;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    iget-object v1, p0, Lf0/C;->K0:Lf0/i;

    .line 15
    .line 16
    iget-object v2, v1, Lf0/i;->b:Landroid/os/Handler;

    .line 17
    .line 18
    if-eqz v2, :cond_0

    .line 19
    .line 20
    new-instance v3, Lf0/g;

    .line 21
    .line 22
    invoke-direct {v3, v1, v0, p1}, Lf0/g;-><init>(Lf0/i;LV/o;Ld0/h;)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 26
    .line 27
    .line 28
    :cond_0
    return-object p1
.end method

.method public final Z(LV/o;Landroid/media/MediaFormat;)V
    .locals 13

    .line 1
    const/16 v0, 0x8

    .line 2
    .line 3
    const/4 v1, 0x7

    .line 4
    const/4 v2, 0x4

    .line 5
    const/4 v3, 0x5

    .line 6
    const/4 v4, 0x3

    .line 7
    const/4 v5, 0x6

    .line 8
    const/4 v6, 0x2

    .line 9
    iget-object v7, p0, Lf0/C;->R0:LV/o;

    .line 10
    .line 11
    const/4 v8, 0x1

    .line 12
    const/4 v9, 0x0

    .line 13
    const/4 v10, 0x0

    .line 14
    if-eqz v7, :cond_0

    .line 15
    .line 16
    move-object p1, v7

    .line 17
    goto/16 :goto_3

    .line 18
    .line 19
    :cond_0
    iget-object v7, p0, Lk0/s;->R:Lk0/l;

    .line 20
    .line 21
    if-nez v7, :cond_1

    .line 22
    .line 23
    goto/16 :goto_3

    .line 24
    .line 25
    :cond_1
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 26
    .line 27
    .line 28
    iget-object v7, p1, LV/o;->n:Ljava/lang/String;

    .line 29
    .line 30
    const-string v11, "audio/raw"

    .line 31
    .line 32
    invoke-virtual {v11, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    move-result v7

    .line 36
    if-eqz v7, :cond_2

    .line 37
    .line 38
    iget v7, p1, LV/o;->E:I

    .line 39
    .line 40
    goto :goto_0

    .line 41
    :cond_2
    sget v7, LY/x;->a:I

    .line 42
    .line 43
    const/16 v12, 0x18

    .line 44
    .line 45
    if-lt v7, v12, :cond_3

    .line 46
    .line 47
    const-string v7, "pcm-encoding"

    .line 48
    .line 49
    invoke-virtual {p2, v7}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    .line 50
    .line 51
    .line 52
    move-result v12

    .line 53
    if-eqz v12, :cond_3

    .line 54
    .line 55
    invoke-virtual {p2, v7}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    .line 56
    .line 57
    .line 58
    move-result v7

    .line 59
    goto :goto_0

    .line 60
    :cond_3
    const-string v7, "v-bits-per-sample"

    .line 61
    .line 62
    invoke-virtual {p2, v7}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    .line 63
    .line 64
    .line 65
    move-result v12

    .line 66
    if-eqz v12, :cond_4

    .line 67
    .line 68
    invoke-virtual {p2, v7}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    .line 69
    .line 70
    .line 71
    move-result v7

    .line 72
    invoke-static {v7}, LY/x;->w(I)I

    .line 73
    .line 74
    .line 75
    move-result v7

    .line 76
    goto :goto_0

    .line 77
    :cond_4
    const/4 v7, 0x2

    .line 78
    :goto_0
    new-instance v12, LV/n;

    .line 79
    .line 80
    invoke-direct {v12}, LV/n;-><init>()V

    .line 81
    .line 82
    .line 83
    invoke-static {v11}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object v11

    .line 87
    iput-object v11, v12, LV/n;->m:Ljava/lang/String;

    .line 88
    .line 89
    iput v7, v12, LV/n;->D:I

    .line 90
    .line 91
    iget v7, p1, LV/o;->F:I

    .line 92
    .line 93
    iput v7, v12, LV/n;->E:I

    .line 94
    .line 95
    iget v7, p1, LV/o;->G:I

    .line 96
    .line 97
    iput v7, v12, LV/n;->F:I

    .line 98
    .line 99
    iget-object v7, p1, LV/o;->l:LV/E;

    .line 100
    .line 101
    iput-object v7, v12, LV/n;->k:LV/E;

    .line 102
    .line 103
    iget-object v7, p1, LV/o;->a:Ljava/lang/String;

    .line 104
    .line 105
    iput-object v7, v12, LV/n;->a:Ljava/lang/String;

    .line 106
    .line 107
    iget-object v7, p1, LV/o;->b:Ljava/lang/String;

    .line 108
    .line 109
    iput-object v7, v12, LV/n;->b:Ljava/lang/String;

    .line 110
    .line 111
    iget-object v7, p1, LV/o;->c:LG1/G;

    .line 112
    .line 113
    invoke-static {v7}, LG1/G;->j(Ljava/util/Collection;)LG1/G;

    .line 114
    .line 115
    .line 116
    move-result-object v7

    .line 117
    iput-object v7, v12, LV/n;->c:LG1/G;

    .line 118
    .line 119
    iget-object v7, p1, LV/o;->d:Ljava/lang/String;

    .line 120
    .line 121
    iput-object v7, v12, LV/n;->d:Ljava/lang/String;

    .line 122
    .line 123
    iget v7, p1, LV/o;->e:I

    .line 124
    .line 125
    iput v7, v12, LV/n;->e:I

    .line 126
    .line 127
    iget v7, p1, LV/o;->f:I

    .line 128
    .line 129
    iput v7, v12, LV/n;->f:I

    .line 130
    .line 131
    const-string v7, "channel-count"

    .line 132
    .line 133
    invoke-virtual {p2, v7}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    .line 134
    .line 135
    .line 136
    move-result v7

    .line 137
    iput v7, v12, LV/n;->B:I

    .line 138
    .line 139
    const-string v7, "sample-rate"

    .line 140
    .line 141
    invoke-virtual {p2, v7}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    .line 142
    .line 143
    .line 144
    move-result p2

    .line 145
    iput p2, v12, LV/n;->C:I

    .line 146
    .line 147
    new-instance p2, LV/o;

    .line 148
    .line 149
    invoke-direct {p2, v12}, LV/o;-><init>(LV/n;)V

    .line 150
    .line 151
    .line 152
    iget-boolean v7, p0, Lf0/C;->O0:Z

    .line 153
    .line 154
    iget v11, p2, LV/o;->C:I

    .line 155
    .line 156
    if-eqz v7, :cond_6

    .line 157
    .line 158
    if-ne v11, v5, :cond_6

    .line 159
    .line 160
    iget p1, p1, LV/o;->C:I

    .line 161
    .line 162
    if-ge p1, v5, :cond_6

    .line 163
    .line 164
    new-array v10, p1, [I

    .line 165
    .line 166
    const/4 v0, 0x0

    .line 167
    :goto_1
    if-ge v0, p1, :cond_5

    .line 168
    .line 169
    aput v0, v10, v0

    .line 170
    .line 171
    add-int/2addr v0, v8

    .line 172
    goto :goto_1

    .line 173
    :cond_5
    :goto_2
    move-object p1, p2

    .line 174
    goto :goto_3

    .line 175
    :cond_6
    iget-boolean p1, p0, Lf0/C;->P0:Z

    .line 176
    .line 177
    if-eqz p1, :cond_5

    .line 178
    .line 179
    if-eq v11, v4, :cond_b

    .line 180
    .line 181
    if-eq v11, v3, :cond_a

    .line 182
    .line 183
    if-eq v11, v5, :cond_9

    .line 184
    .line 185
    if-eq v11, v1, :cond_8

    .line 186
    .line 187
    if-eq v11, v0, :cond_7

    .line 188
    .line 189
    goto :goto_2

    .line 190
    :cond_7
    new-array v10, v0, [I

    .line 191
    .line 192
    fill-array-data v10, :array_0

    .line 193
    .line 194
    .line 195
    goto :goto_2

    .line 196
    :cond_8
    new-array v10, v1, [I

    .line 197
    .line 198
    fill-array-data v10, :array_1

    .line 199
    .line 200
    .line 201
    goto :goto_2

    .line 202
    :cond_9
    new-array v10, v5, [I

    .line 203
    .line 204
    fill-array-data v10, :array_2

    .line 205
    .line 206
    .line 207
    goto :goto_2

    .line 208
    :cond_a
    filled-new-array {v9, v6, v8, v4, v2}, [I

    .line 209
    .line 210
    .line 211
    move-result-object v10

    .line 212
    goto :goto_2

    .line 213
    :cond_b
    filled-new-array {v9, v6, v8}, [I

    .line 214
    .line 215
    .line 216
    move-result-object v10

    .line 217
    goto :goto_2

    .line 218
    :goto_3
    :try_start_0
    sget p2, LY/x;->a:I
    :try_end_0
    .catch Lf0/k; {:try_start_0 .. :try_end_0} :catch_0

    .line 219
    .line 220
    const/16 v0, 0x1d

    .line 221
    .line 222
    iget-object v1, p0, Lf0/C;->L0:Lf0/A;

    .line 223
    .line 224
    if-lt p2, v0, :cond_f

    .line 225
    .line 226
    :try_start_1
    iget-boolean v2, p0, Lk0/s;->n0:Z

    .line 227
    .line 228
    if-eqz v2, :cond_d

    .line 229
    .line 230
    iget-object v2, p0, Ld0/f;->j:Ld0/g0;

    .line 231
    .line 232
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 233
    .line 234
    .line 235
    iget v2, v2, Ld0/g0;->a:I

    .line 236
    .line 237
    if-eqz v2, :cond_d

    .line 238
    .line 239
    iget-object v2, p0, Ld0/f;->j:Ld0/g0;

    .line 240
    .line 241
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 242
    .line 243
    .line 244
    iget v2, v2, Ld0/g0;->a:I

    .line 245
    .line 246
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 247
    .line 248
    .line 249
    if-lt p2, v0, :cond_c

    .line 250
    .line 251
    goto :goto_4

    .line 252
    :cond_c
    const/4 v8, 0x0

    .line 253
    :goto_4
    invoke-static {v8}, LY/l;->i(Z)V

    .line 254
    .line 255
    .line 256
    iput v2, v1, Lf0/A;->j:I

    .line 257
    .line 258
    goto :goto_6

    .line 259
    :catch_0
    move-exception p1

    .line 260
    goto :goto_7

    .line 261
    :cond_d
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 262
    .line 263
    .line 264
    if-lt p2, v0, :cond_e

    .line 265
    .line 266
    goto :goto_5

    .line 267
    :cond_e
    const/4 v8, 0x0

    .line 268
    :goto_5
    invoke-static {v8}, LY/l;->i(Z)V

    .line 269
    .line 270
    .line 271
    iput v9, v1, Lf0/A;->j:I

    .line 272
    .line 273
    :cond_f
    :goto_6
    invoke-virtual {v1, p1, v10}, Lf0/A;->d(LV/o;[I)V
    :try_end_1
    .catch Lf0/k; {:try_start_1 .. :try_end_1} :catch_0

    .line 274
    .line 275
    .line 276
    return-void

    .line 277
    :goto_7
    iget-object p2, p1, Lf0/k;->g:LV/o;

    .line 278
    .line 279
    const/16 v0, 0x1389

    .line 280
    .line 281
    invoke-virtual {p0, p1, p2, v9, v0}, Ld0/f;->f(Ljava/lang/Exception;LV/o;ZI)Ld0/n;

    .line 282
    .line 283
    .line 284
    move-result-object p1

    .line 285
    throw p1

    .line 286
    nop

    .line 287
    :array_0
    .array-data 4
        0x0
        0x2
        0x1
        0x7
        0x5
        0x6
        0x3
        0x4
    .end array-data

    .line 288
    .line 289
    .line 290
    .line 291
    .line 292
    .line 293
    .line 294
    .line 295
    .line 296
    .line 297
    .line 298
    .line 299
    .line 300
    .line 301
    .line 302
    .line 303
    .line 304
    .line 305
    .line 306
    .line 307
    :array_1
    .array-data 4
        0x0
        0x2
        0x1
        0x6
        0x5
        0x3
        0x4
    .end array-data

    .line 308
    .line 309
    .line 310
    .line 311
    .line 312
    .line 313
    .line 314
    .line 315
    .line 316
    .line 317
    .line 318
    .line 319
    .line 320
    .line 321
    .line 322
    .line 323
    .line 324
    .line 325
    :array_2
    .array-data 4
        0x0
        0x2
        0x1
        0x5
        0x3
        0x4
    .end array-data
.end method

.method public final a()LV/I;
    .locals 1

    .line 1
    iget-object v0, p0, Lf0/C;->L0:Lf0/A;

    .line 2
    .line 3
    iget-object v0, v0, Lf0/A;->C:LV/I;

    .line 4
    .line 5
    return-object v0
.end method

.method public final a0()V
    .locals 1

    .line 1
    iget-object v0, p0, Lf0/C;->L0:Lf0/A;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final b()Z
    .locals 2

    .line 1
    iget-boolean v0, p0, Lf0/C;->V0:Z

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    iput-boolean v1, p0, Lf0/C;->V0:Z

    .line 5
    .line 6
    return v0
.end method

.method public final c(ILjava/lang/Object;)V
    .locals 8

    .line 1
    const/4 v0, 0x2

    .line 2
    iget-object v1, p0, Lf0/C;->L0:Lf0/A;

    .line 3
    .line 4
    if-eq p1, v0, :cond_15

    .line 5
    .line 6
    const/4 v0, 0x3

    .line 7
    if-eq p1, v0, :cond_11

    .line 8
    .line 9
    const/4 v0, 0x6

    .line 10
    if-eq p1, v0, :cond_e

    .line 11
    .line 12
    const/16 v0, 0xc

    .line 13
    .line 14
    const/4 v2, 0x0

    .line 15
    if-eq p1, v0, :cond_a

    .line 16
    .line 17
    const/16 v0, 0x10

    .line 18
    .line 19
    const/4 v3, 0x0

    .line 20
    const/16 v4, 0x23

    .line 21
    .line 22
    if-eq p1, v0, :cond_8

    .line 23
    .line 24
    const/16 v0, 0x9

    .line 25
    .line 26
    if-eq p1, v0, :cond_5

    .line 27
    .line 28
    const/16 v0, 0xa

    .line 29
    .line 30
    if-eq p1, v0, :cond_0

    .line 31
    .line 32
    const/16 v0, 0xb

    .line 33
    .line 34
    if-ne p1, v0, :cond_16

    .line 35
    .line 36
    check-cast p2, Ld0/E;

    .line 37
    .line 38
    iput-object p2, p0, Lk0/s;->M:Ld0/E;

    .line 39
    .line 40
    goto/16 :goto_5

    .line 41
    .line 42
    :cond_0
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 43
    .line 44
    .line 45
    check-cast p2, Ljava/lang/Integer;

    .line 46
    .line 47
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    .line 48
    .line 49
    .line 50
    move-result p1

    .line 51
    iget p2, v1, Lf0/A;->X:I

    .line 52
    .line 53
    if-eq p2, p1, :cond_2

    .line 54
    .line 55
    iput p1, v1, Lf0/A;->X:I

    .line 56
    .line 57
    if-eqz p1, :cond_1

    .line 58
    .line 59
    const/4 v3, 0x1

    .line 60
    :cond_1
    iput-boolean v3, v1, Lf0/A;->W:Z

    .line 61
    .line 62
    invoke-virtual {v1}, Lf0/A;->g()V

    .line 63
    .line 64
    .line 65
    :cond_2
    sget p2, LY/x;->a:I

    .line 66
    .line 67
    if-lt p2, v4, :cond_16

    .line 68
    .line 69
    iget-object p2, p0, Lf0/C;->M0:LE/o;

    .line 70
    .line 71
    if-eqz p2, :cond_16

    .line 72
    .line 73
    iget-object v0, p2, LE/o;->i:Ljava/lang/Object;

    .line 74
    .line 75
    check-cast v0, Landroid/media/LoudnessCodecController;

    .line 76
    .line 77
    if-eqz v0, :cond_3

    .line 78
    .line 79
    invoke-static {v0}, Lk0/a;->b(Landroid/media/LoudnessCodecController;)V

    .line 80
    .line 81
    .line 82
    iput-object v2, p2, LE/o;->i:Ljava/lang/Object;

    .line 83
    .line 84
    :cond_3
    new-instance v0, Lk0/i;

    .line 85
    .line 86
    invoke-direct {v0, p2}, Lk0/i;-><init>(LE/o;)V

    .line 87
    .line 88
    .line 89
    invoke-static {p1, v0}, Lk0/a;->a(ILk0/i;)Landroid/media/LoudnessCodecController;

    .line 90
    .line 91
    .line 92
    move-result-object p1

    .line 93
    iput-object p1, p2, LE/o;->i:Ljava/lang/Object;

    .line 94
    .line 95
    iget-object p2, p2, LE/o;->g:Ljava/lang/Object;

    .line 96
    .line 97
    check-cast p2, Ljava/util/HashSet;

    .line 98
    .line 99
    invoke-virtual {p2}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 100
    .line 101
    .line 102
    move-result-object p2

    .line 103
    :cond_4
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 104
    .line 105
    .line 106
    move-result v0

    .line 107
    if-eqz v0, :cond_16

    .line 108
    .line 109
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 110
    .line 111
    .line 112
    move-result-object v0

    .line 113
    check-cast v0, Landroid/media/MediaCodec;

    .line 114
    .line 115
    invoke-static {p1, v0}, Lk0/a;->e(Landroid/media/LoudnessCodecController;Landroid/media/MediaCodec;)Z

    .line 116
    .line 117
    .line 118
    move-result v0

    .line 119
    if-nez v0, :cond_4

    .line 120
    .line 121
    invoke-interface {p2}, Ljava/util/Iterator;->remove()V

    .line 122
    .line 123
    .line 124
    goto :goto_0

    .line 125
    :cond_5
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 126
    .line 127
    .line 128
    check-cast p2, Ljava/lang/Boolean;

    .line 129
    .line 130
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    .line 131
    .line 132
    .line 133
    move-result p1

    .line 134
    iput-boolean p1, v1, Lf0/A;->D:Z

    .line 135
    .line 136
    invoke-virtual {v1}, Lf0/A;->x()Z

    .line 137
    .line 138
    .line 139
    move-result p1

    .line 140
    if-eqz p1, :cond_6

    .line 141
    .line 142
    sget-object p1, LV/I;->d:LV/I;

    .line 143
    .line 144
    :goto_1
    move-object v3, p1

    .line 145
    goto :goto_2

    .line 146
    :cond_6
    iget-object p1, v1, Lf0/A;->C:LV/I;

    .line 147
    .line 148
    goto :goto_1

    .line 149
    :goto_2
    new-instance p1, Lf0/v;

    .line 150
    .line 151
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    .line 152
    .line 153
    .line 154
    .line 155
    .line 156
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    .line 157
    .line 158
    .line 159
    .line 160
    .line 161
    move-object v2, p1

    .line 162
    invoke-direct/range {v2 .. v7}, Lf0/v;-><init>(LV/I;JJ)V

    .line 163
    .line 164
    .line 165
    invoke-virtual {v1}, Lf0/A;->o()Z

    .line 166
    .line 167
    .line 168
    move-result p2

    .line 169
    if-eqz p2, :cond_7

    .line 170
    .line 171
    iput-object p1, v1, Lf0/A;->A:Lf0/v;

    .line 172
    .line 173
    goto/16 :goto_5

    .line 174
    .line 175
    :cond_7
    iput-object p1, v1, Lf0/A;->B:Lf0/v;

    .line 176
    .line 177
    goto/16 :goto_5

    .line 178
    .line 179
    :cond_8
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 180
    .line 181
    .line 182
    check-cast p2, Ljava/lang/Integer;

    .line 183
    .line 184
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    .line 185
    .line 186
    .line 187
    move-result p1

    .line 188
    iput p1, p0, Lf0/C;->W0:I

    .line 189
    .line 190
    iget-object p1, p0, Lk0/s;->R:Lk0/l;

    .line 191
    .line 192
    if-nez p1, :cond_9

    .line 193
    .line 194
    goto/16 :goto_5

    .line 195
    .line 196
    :cond_9
    sget p2, LY/x;->a:I

    .line 197
    .line 198
    if-lt p2, v4, :cond_16

    .line 199
    .line 200
    new-instance p2, Landroid/os/Bundle;

    .line 201
    .line 202
    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    .line 203
    .line 204
    .line 205
    iget v0, p0, Lf0/C;->W0:I

    .line 206
    .line 207
    neg-int v0, v0

    .line 208
    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    .line 209
    .line 210
    .line 211
    move-result v0

    .line 212
    const-string v1, "importance"

    .line 213
    .line 214
    invoke-virtual {p2, v1, v0}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 215
    .line 216
    .line 217
    invoke-interface {p1, p2}, Lk0/l;->b(Landroid/os/Bundle;)V

    .line 218
    .line 219
    .line 220
    goto/16 :goto_5

    .line 221
    .line 222
    :cond_a
    sget p1, LY/x;->a:I

    .line 223
    .line 224
    const/16 v0, 0x17

    .line 225
    .line 226
    if-lt p1, v0, :cond_16

    .line 227
    .line 228
    invoke-static {p2}, LF/b;->g(Ljava/lang/Object;)Landroid/media/AudioDeviceInfo;

    .line 229
    .line 230
    .line 231
    move-result-object p1

    .line 232
    if-nez p1, :cond_b

    .line 233
    .line 234
    move-object p2, v2

    .line 235
    goto :goto_3

    .line 236
    :cond_b
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 237
    .line 238
    .line 239
    new-instance p2, LE/d;

    .line 240
    .line 241
    const/16 v0, 0x18

    .line 242
    .line 243
    invoke-direct {p2, v0, p1}, LE/d;-><init>(ILjava/lang/Object;)V

    .line 244
    .line 245
    .line 246
    :goto_3
    iput-object p2, v1, Lf0/A;->Z:LE/d;

    .line 247
    .line 248
    iget-object p2, v1, Lf0/A;->x:Lf0/e;

    .line 249
    .line 250
    if-eqz p2, :cond_c

    .line 251
    .line 252
    invoke-virtual {p2, p1}, Lf0/e;->b(Landroid/media/AudioDeviceInfo;)V

    .line 253
    .line 254
    .line 255
    :cond_c
    iget-object p1, v1, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 256
    .line 257
    if-eqz p1, :cond_16

    .line 258
    .line 259
    iget-object p2, v1, Lf0/A;->Z:LE/d;

    .line 260
    .line 261
    if-nez p2, :cond_d

    .line 262
    .line 263
    goto :goto_4

    .line 264
    :cond_d
    iget-object p2, p2, LE/d;->h:Ljava/lang/Object;

    .line 265
    .line 266
    move-object v2, p2

    .line 267
    check-cast v2, Landroid/media/AudioDeviceInfo;

    .line 268
    .line 269
    :goto_4
    invoke-static {p1, v2}, Lf0/s;->k(Landroid/media/AudioTrack;Landroid/media/AudioDeviceInfo;)V

    .line 270
    .line 271
    .line 272
    goto :goto_5

    .line 273
    :cond_e
    check-cast p2, LV/d;

    .line 274
    .line 275
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 276
    .line 277
    .line 278
    iget-object p1, v1, Lf0/A;->Y:LV/d;

    .line 279
    .line 280
    invoke-virtual {p1, p2}, LV/d;->equals(Ljava/lang/Object;)Z

    .line 281
    .line 282
    .line 283
    move-result p1

    .line 284
    if-eqz p1, :cond_f

    .line 285
    .line 286
    goto :goto_5

    .line 287
    :cond_f
    iget-object p1, v1, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 288
    .line 289
    if-eqz p1, :cond_10

    .line 290
    .line 291
    iget-object p1, v1, Lf0/A;->Y:LV/d;

    .line 292
    .line 293
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 294
    .line 295
    .line 296
    :cond_10
    iput-object p2, v1, Lf0/A;->Y:LV/d;

    .line 297
    .line 298
    goto :goto_5

    .line 299
    :cond_11
    check-cast p2, LV/c;

    .line 300
    .line 301
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 302
    .line 303
    .line 304
    iget-object p1, v1, Lf0/A;->z:LV/c;

    .line 305
    .line 306
    invoke-virtual {p1, p2}, LV/c;->equals(Ljava/lang/Object;)Z

    .line 307
    .line 308
    .line 309
    move-result p1

    .line 310
    if-eqz p1, :cond_12

    .line 311
    .line 312
    goto :goto_5

    .line 313
    :cond_12
    iput-object p2, v1, Lf0/A;->z:LV/c;

    .line 314
    .line 315
    iget-boolean p1, v1, Lf0/A;->a0:Z

    .line 316
    .line 317
    if-eqz p1, :cond_13

    .line 318
    .line 319
    goto :goto_5

    .line 320
    :cond_13
    iget-object p1, v1, Lf0/A;->x:Lf0/e;

    .line 321
    .line 322
    if-eqz p1, :cond_14

    .line 323
    .line 324
    iput-object p2, p1, Lf0/e;->i:LV/c;

    .line 325
    .line 326
    iget-object v0, p1, Lf0/e;->a:Landroid/content/Context;

    .line 327
    .line 328
    iget-object v2, p1, Lf0/e;->h:LE/d;

    .line 329
    .line 330
    invoke-static {v0, p2, v2}, Lf0/b;->b(Landroid/content/Context;LV/c;LE/d;)Lf0/b;

    .line 331
    .line 332
    .line 333
    move-result-object p2

    .line 334
    invoke-virtual {p1, p2}, Lf0/e;->a(Lf0/b;)V

    .line 335
    .line 336
    .line 337
    :cond_14
    invoke-virtual {v1}, Lf0/A;->g()V

    .line 338
    .line 339
    .line 340
    goto :goto_5

    .line 341
    :cond_15
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 342
    .line 343
    .line 344
    check-cast p2, Ljava/lang/Float;

    .line 345
    .line 346
    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    .line 347
    .line 348
    .line 349
    move-result p1

    .line 350
    iget p2, v1, Lf0/A;->O:F

    .line 351
    .line 352
    cmpl-float p2, p2, p1

    .line 353
    .line 354
    if-eqz p2, :cond_16

    .line 355
    .line 356
    iput p1, v1, Lf0/A;->O:F

    .line 357
    .line 358
    invoke-virtual {v1}, Lf0/A;->o()Z

    .line 359
    .line 360
    .line 361
    move-result p1

    .line 362
    if-eqz p1, :cond_16

    .line 363
    .line 364
    iget-object p1, v1, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 365
    .line 366
    iget p2, v1, Lf0/A;->O:F

    .line 367
    .line 368
    invoke-virtual {p1, p2}, Landroid/media/AudioTrack;->setVolume(F)I

    .line 369
    .line 370
    .line 371
    :cond_16
    :goto_5
    return-void
.end method

.method public final c0()V
    .locals 2

    .line 1
    const/4 v0, 0x1

    .line 2
    iget-object v1, p0, Lf0/C;->L0:Lf0/A;

    .line 3
    .line 4
    iput-boolean v0, v1, Lf0/A;->L:Z

    .line 5
    .line 6
    return-void
.end method

.method public final d(LV/I;)V
    .locals 8

    .line 1
    iget-object v0, p0, Lf0/C;->L0:Lf0/A;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    new-instance v1, LV/I;

    .line 7
    .line 8
    iget v2, p1, LV/I;->a:F

    .line 9
    .line 10
    const v3, 0x3dcccccd    # 0.1f

    .line 11
    .line 12
    .line 13
    const/high16 v4, 0x41000000    # 8.0f

    .line 14
    .line 15
    invoke-static {v2, v3, v4}, LY/x;->h(FFF)F

    .line 16
    .line 17
    .line 18
    move-result v2

    .line 19
    iget v5, p1, LV/I;->b:F

    .line 20
    .line 21
    invoke-static {v5, v3, v4}, LY/x;->h(FFF)F

    .line 22
    .line 23
    .line 24
    move-result v3

    .line 25
    invoke-direct {v1, v2, v3}, LV/I;-><init>(FF)V

    .line 26
    .line 27
    .line 28
    iput-object v1, v0, Lf0/A;->C:LV/I;

    .line 29
    .line 30
    invoke-virtual {v0}, Lf0/A;->x()Z

    .line 31
    .line 32
    .line 33
    move-result v1

    .line 34
    if-eqz v1, :cond_0

    .line 35
    .line 36
    invoke-virtual {v0}, Lf0/A;->v()V

    .line 37
    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_0
    new-instance v1, Lf0/v;

    .line 41
    .line 42
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    .line 43
    .line 44
    .line 45
    .line 46
    .line 47
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    .line 48
    .line 49
    .line 50
    .line 51
    .line 52
    move-object v2, v1

    .line 53
    move-object v3, p1

    .line 54
    invoke-direct/range {v2 .. v7}, Lf0/v;-><init>(LV/I;JJ)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {v0}, Lf0/A;->o()Z

    .line 58
    .line 59
    .line 60
    move-result p1

    .line 61
    if-eqz p1, :cond_1

    .line 62
    .line 63
    iput-object v1, v0, Lf0/A;->A:Lf0/v;

    .line 64
    .line 65
    goto :goto_0

    .line 66
    :cond_1
    iput-object v1, v0, Lf0/A;->B:Lf0/v;

    .line 67
    .line 68
    :goto_0
    return-void
.end method

.method public final e()J
    .locals 2

    .line 1
    iget v0, p0, Ld0/f;->n:I

    .line 2
    .line 3
    const/4 v1, 0x2

    .line 4
    if-ne v0, v1, :cond_0

    .line 5
    .line 6
    invoke-virtual {p0}, Lf0/C;->x0()V

    .line 7
    .line 8
    .line 9
    :cond_0
    iget-wide v0, p0, Lf0/C;->S0:J

    .line 10
    .line 11
    return-wide v0
.end method

.method public final g0(JJLk0/l;Ljava/nio/ByteBuffer;IIIJZZLV/o;)Z
    .locals 0

    .line 1
    invoke-virtual {p6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object p1, p0, Lf0/C;->R0:LV/o;

    .line 5
    .line 6
    const/4 p2, 0x1

    .line 7
    if-eqz p1, :cond_0

    .line 8
    .line 9
    and-int/lit8 p1, p8, 0x2

    .line 10
    .line 11
    if-eqz p1, :cond_0

    .line 12
    .line 13
    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    invoke-interface {p5, p7}, Lk0/l;->m(I)V

    .line 17
    .line 18
    .line 19
    return p2

    .line 20
    :cond_0
    iget-object p1, p0, Lf0/C;->L0:Lf0/A;

    .line 21
    .line 22
    if-eqz p12, :cond_2

    .line 23
    .line 24
    if-eqz p5, :cond_1

    .line 25
    .line 26
    invoke-interface {p5, p7}, Lk0/l;->m(I)V

    .line 27
    .line 28
    .line 29
    :cond_1
    iget-object p3, p0, Lk0/s;->E0:Ld0/g;

    .line 30
    .line 31
    iget p4, p3, Ld0/g;->f:I

    .line 32
    .line 33
    add-int/2addr p4, p9

    .line 34
    iput p4, p3, Ld0/g;->f:I

    .line 35
    .line 36
    iput-boolean p2, p1, Lf0/A;->L:Z

    .line 37
    .line 38
    return p2

    .line 39
    :cond_2
    :try_start_0
    invoke-virtual {p1, p6, p10, p11, p9}, Lf0/A;->l(Ljava/nio/ByteBuffer;JI)Z

    .line 40
    .line 41
    .line 42
    move-result p1
    :try_end_0
    .catch Lf0/l; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lf0/n; {:try_start_0 .. :try_end_0} :catch_0

    .line 43
    if-eqz p1, :cond_4

    .line 44
    .line 45
    if-eqz p5, :cond_3

    .line 46
    .line 47
    invoke-interface {p5, p7}, Lk0/l;->m(I)V

    .line 48
    .line 49
    .line 50
    :cond_3
    iget-object p1, p0, Lk0/s;->E0:Ld0/g;

    .line 51
    .line 52
    iget p3, p1, Ld0/g;->e:I

    .line 53
    .line 54
    add-int/2addr p3, p9

    .line 55
    iput p3, p1, Ld0/g;->e:I

    .line 56
    .line 57
    return p2

    .line 58
    :cond_4
    const/4 p1, 0x0

    .line 59
    return p1

    .line 60
    :catch_0
    move-exception p1

    .line 61
    iget-boolean p2, p0, Lk0/s;->n0:Z

    .line 62
    .line 63
    if-eqz p2, :cond_5

    .line 64
    .line 65
    iget-object p2, p0, Ld0/f;->j:Ld0/g0;

    .line 66
    .line 67
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 68
    .line 69
    .line 70
    iget p2, p2, Ld0/g0;->a:I

    .line 71
    .line 72
    if-eqz p2, :cond_5

    .line 73
    .line 74
    const/16 p2, 0x138b

    .line 75
    .line 76
    goto :goto_0

    .line 77
    :cond_5
    const/16 p2, 0x138a

    .line 78
    .line 79
    :goto_0
    iget-boolean p3, p1, Lf0/n;->h:Z

    .line 80
    .line 81
    invoke-virtual {p0, p1, p14, p3, p2}, Ld0/f;->f(Ljava/lang/Exception;LV/o;ZI)Ld0/n;

    .line 82
    .line 83
    .line 84
    move-result-object p1

    .line 85
    throw p1

    .line 86
    :catch_1
    move-exception p1

    .line 87
    iget-object p2, p0, Lf0/C;->Q0:LV/o;

    .line 88
    .line 89
    iget-boolean p3, p0, Lk0/s;->n0:Z

    .line 90
    .line 91
    if-eqz p3, :cond_6

    .line 92
    .line 93
    iget-object p3, p0, Ld0/f;->j:Ld0/g0;

    .line 94
    .line 95
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 96
    .line 97
    .line 98
    iget p3, p3, Ld0/g0;->a:I

    .line 99
    .line 100
    if-eqz p3, :cond_6

    .line 101
    .line 102
    const/16 p3, 0x138c

    .line 103
    .line 104
    goto :goto_1

    .line 105
    :cond_6
    const/16 p3, 0x1389

    .line 106
    .line 107
    :goto_1
    iget-boolean p4, p1, Lf0/l;->h:Z

    .line 108
    .line 109
    invoke-virtual {p0, p1, p2, p4, p3}, Ld0/f;->f(Ljava/lang/Exception;LV/o;ZI)Ld0/n;

    .line 110
    .line 111
    .line 112
    move-result-object p1

    .line 113
    throw p1
.end method

.method public final h()Ld0/M;
    .locals 0

    .line 1
    return-object p0
.end method

.method public final i()Ljava/lang/String;
    .locals 1

    .line 1
    const-string v0, "MediaCodecAudioRenderer"

    .line 2
    .line 3
    return-object v0
.end method

.method public final j0()V
    .locals 4

    .line 1
    :try_start_0
    iget-object v0, p0, Lf0/C;->L0:Lf0/A;

    .line 2
    .line 3
    iget-boolean v1, v0, Lf0/A;->S:Z

    .line 4
    .line 5
    if-nez v1, :cond_0

    .line 6
    .line 7
    invoke-virtual {v0}, Lf0/A;->o()Z

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    if-eqz v1, :cond_0

    .line 12
    .line 13
    invoke-virtual {v0}, Lf0/A;->f()Z

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    if-eqz v1, :cond_0

    .line 18
    .line 19
    invoke-virtual {v0}, Lf0/A;->s()V

    .line 20
    .line 21
    .line 22
    const/4 v1, 0x1

    .line 23
    iput-boolean v1, v0, Lf0/A;->S:Z
    :try_end_0
    .catch Lf0/n; {:try_start_0 .. :try_end_0} :catch_0

    .line 24
    .line 25
    :cond_0
    return-void

    .line 26
    :catch_0
    move-exception v0

    .line 27
    iget-boolean v1, p0, Lk0/s;->n0:Z

    .line 28
    .line 29
    if-eqz v1, :cond_1

    .line 30
    .line 31
    const/16 v1, 0x138b

    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_1
    const/16 v1, 0x138a

    .line 35
    .line 36
    :goto_0
    iget-object v2, v0, Lf0/n;->i:LV/o;

    .line 37
    .line 38
    iget-boolean v3, v0, Lf0/n;->h:Z

    .line 39
    .line 40
    invoke-virtual {p0, v0, v2, v3, v1}, Ld0/f;->f(Ljava/lang/Exception;LV/o;ZI)Ld0/n;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    throw v0
.end method

.method public final k()Z
    .locals 2

    .line 1
    iget-boolean v0, p0, Lk0/s;->A0:Z

    .line 2
    .line 3
    if-eqz v0, :cond_1

    .line 4
    .line 5
    iget-object v0, p0, Lf0/C;->L0:Lf0/A;

    .line 6
    .line 7
    invoke-virtual {v0}, Lf0/A;->o()Z

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    if-eqz v1, :cond_0

    .line 12
    .line 13
    iget-boolean v1, v0, Lf0/A;->S:Z

    .line 14
    .line 15
    if-eqz v1, :cond_1

    .line 16
    .line 17
    invoke-virtual {v0}, Lf0/A;->m()Z

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    if-nez v0, :cond_1

    .line 22
    .line 23
    :cond_0
    const/4 v0, 0x1

    .line 24
    goto :goto_0

    .line 25
    :cond_1
    const/4 v0, 0x0

    .line 26
    :goto_0
    return v0
.end method

.method public final l()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lf0/C;->L0:Lf0/A;

    .line 2
    .line 3
    invoke-virtual {v0}, Lf0/A;->m()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_1

    .line 8
    .line 9
    invoke-super {p0}, Lk0/s;->l()Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    const/4 v0, 0x0

    .line 17
    goto :goto_1

    .line 18
    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 19
    :goto_1
    return v0
.end method

.method public final m()V
    .locals 3

    .line 1
    iget-object v0, p0, Lf0/C;->K0:Lf0/i;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    iput-boolean v1, p0, Lf0/C;->U0:Z

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    iput-object v1, p0, Lf0/C;->Q0:LV/o;

    .line 8
    .line 9
    :try_start_0
    iget-object v1, p0, Lf0/C;->L0:Lf0/A;

    .line 10
    .line 11
    invoke-virtual {v1}, Lf0/A;->g()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 12
    .line 13
    .line 14
    :try_start_1
    invoke-super {p0}, Lk0/s;->m()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 15
    .line 16
    .line 17
    iget-object v1, p0, Lk0/s;->E0:Ld0/g;

    .line 18
    .line 19
    invoke-virtual {v0, v1}, Lf0/i;->a(Ld0/g;)V

    .line 20
    .line 21
    .line 22
    return-void

    .line 23
    :catchall_0
    move-exception v1

    .line 24
    iget-object v2, p0, Lk0/s;->E0:Ld0/g;

    .line 25
    .line 26
    invoke-virtual {v0, v2}, Lf0/i;->a(Ld0/g;)V

    .line 27
    .line 28
    .line 29
    throw v1

    .line 30
    :catchall_1
    move-exception v1

    .line 31
    :try_start_2
    invoke-super {p0}, Lk0/s;->m()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 32
    .line 33
    .line 34
    iget-object v2, p0, Lk0/s;->E0:Ld0/g;

    .line 35
    .line 36
    invoke-virtual {v0, v2}, Lf0/i;->a(Ld0/g;)V

    .line 37
    .line 38
    .line 39
    throw v1

    .line 40
    :catchall_2
    move-exception v1

    .line 41
    iget-object v2, p0, Lk0/s;->E0:Ld0/g;

    .line 42
    .line 43
    invoke-virtual {v0, v2}, Lf0/i;->a(Ld0/g;)V

    .line 44
    .line 45
    .line 46
    throw v1
.end method

.method public final n(ZZ)V
    .locals 3

    .line 1
    new-instance p1, Ld0/g;

    .line 2
    .line 3
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    iput-object p1, p0, Lk0/s;->E0:Ld0/g;

    .line 7
    .line 8
    iget-object p2, p0, Lf0/C;->K0:Lf0/i;

    .line 9
    .line 10
    iget-object v0, p2, Lf0/i;->b:Landroid/os/Handler;

    .line 11
    .line 12
    if-eqz v0, :cond_0

    .line 13
    .line 14
    new-instance v1, Lf0/g;

    .line 15
    .line 16
    const/4 v2, 0x0

    .line 17
    invoke-direct {v1, p2, p1, v2}, Lf0/g;-><init>(Lf0/i;Ljava/lang/Object;I)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 21
    .line 22
    .line 23
    :cond_0
    iget-object p1, p0, Ld0/f;->j:Ld0/g0;

    .line 24
    .line 25
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 26
    .line 27
    .line 28
    iget-boolean p1, p1, Ld0/g0;->b:Z

    .line 29
    .line 30
    iget-object p2, p0, Lf0/C;->L0:Lf0/A;

    .line 31
    .line 32
    if-eqz p1, :cond_1

    .line 33
    .line 34
    iget-boolean p1, p2, Lf0/A;->W:Z

    .line 35
    .line 36
    invoke-static {p1}, LY/l;->i(Z)V

    .line 37
    .line 38
    .line 39
    iget-boolean p1, p2, Lf0/A;->a0:Z

    .line 40
    .line 41
    if-nez p1, :cond_2

    .line 42
    .line 43
    const/4 p1, 0x1

    .line 44
    iput-boolean p1, p2, Lf0/A;->a0:Z

    .line 45
    .line 46
    invoke-virtual {p2}, Lf0/A;->g()V

    .line 47
    .line 48
    .line 49
    goto :goto_0

    .line 50
    :cond_1
    iget-boolean p1, p2, Lf0/A;->a0:Z

    .line 51
    .line 52
    if-eqz p1, :cond_2

    .line 53
    .line 54
    const/4 p1, 0x0

    .line 55
    iput-boolean p1, p2, Lf0/A;->a0:Z

    .line 56
    .line 57
    invoke-virtual {p2}, Lf0/A;->g()V

    .line 58
    .line 59
    .line 60
    :cond_2
    :goto_0
    iget-object p1, p0, Ld0/f;->l:Le0/l;

    .line 61
    .line 62
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 63
    .line 64
    .line 65
    iput-object p1, p2, Lf0/A;->q:Le0/l;

    .line 66
    .line 67
    iget-object p1, p0, Ld0/f;->m:LY/s;

    .line 68
    .line 69
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 70
    .line 71
    .line 72
    iget-object p2, p2, Lf0/A;->g:Lf0/q;

    .line 73
    .line 74
    iput-object p1, p2, Lf0/q;->I:LY/s;

    .line 75
    .line 76
    return-void
.end method

.method public final o(JZ)V
    .locals 0

    .line 1
    invoke-super {p0, p1, p2, p3}, Lk0/s;->o(JZ)V

    .line 2
    .line 3
    .line 4
    iget-object p3, p0, Lf0/C;->L0:Lf0/A;

    .line 5
    .line 6
    invoke-virtual {p3}, Lf0/A;->g()V

    .line 7
    .line 8
    .line 9
    iput-wide p1, p0, Lf0/C;->S0:J

    .line 10
    .line 11
    const/4 p1, 0x0

    .line 12
    iput-boolean p1, p0, Lf0/C;->V0:Z

    .line 13
    .line 14
    const/4 p1, 0x1

    .line 15
    iput-boolean p1, p0, Lf0/C;->T0:Z

    .line 16
    .line 17
    return-void
.end method

.method public final p()V
    .locals 4

    .line 1
    iget-object v0, p0, Lf0/C;->L0:Lf0/A;

    .line 2
    .line 3
    iget-object v0, v0, Lf0/A;->x:Lf0/e;

    .line 4
    .line 5
    if-eqz v0, :cond_3

    .line 6
    .line 7
    iget-boolean v1, v0, Lf0/e;->j:Z

    .line 8
    .line 9
    if-nez v1, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    const/4 v1, 0x0

    .line 13
    iput-object v1, v0, Lf0/e;->g:Lf0/b;

    .line 14
    .line 15
    sget v1, LY/x;->a:I

    .line 16
    .line 17
    const/16 v2, 0x17

    .line 18
    .line 19
    iget-object v3, v0, Lf0/e;->a:Landroid/content/Context;

    .line 20
    .line 21
    if-lt v1, v2, :cond_1

    .line 22
    .line 23
    iget-object v1, v0, Lf0/e;->d:Lf0/c;

    .line 24
    .line 25
    if-eqz v1, :cond_1

    .line 26
    .line 27
    const-string v2, "audio"

    .line 28
    .line 29
    invoke-virtual {v3, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object v2

    .line 33
    check-cast v2, Landroid/media/AudioManager;

    .line 34
    .line 35
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 36
    .line 37
    .line 38
    invoke-static {v2, v1}, LF/b;->n(Landroid/media/AudioManager;Landroid/media/AudioDeviceCallback;)V

    .line 39
    .line 40
    .line 41
    :cond_1
    iget-object v1, v0, Lf0/e;->e:LY/o;

    .line 42
    .line 43
    invoke-virtual {v3, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 44
    .line 45
    .line 46
    iget-object v1, v0, Lf0/e;->f:Lf0/d;

    .line 47
    .line 48
    if-eqz v1, :cond_2

    .line 49
    .line 50
    iget-object v2, v1, Lf0/d;->a:Landroid/content/ContentResolver;

    .line 51
    .line 52
    invoke-virtual {v2, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 53
    .line 54
    .line 55
    :cond_2
    const/4 v1, 0x0

    .line 56
    iput-boolean v1, v0, Lf0/e;->j:Z

    .line 57
    .line 58
    :cond_3
    :goto_0
    sget v0, LY/x;->a:I

    .line 59
    .line 60
    const/16 v1, 0x23

    .line 61
    .line 62
    if-lt v0, v1, :cond_4

    .line 63
    .line 64
    iget-object v0, p0, Lf0/C;->M0:LE/o;

    .line 65
    .line 66
    if-eqz v0, :cond_4

    .line 67
    .line 68
    iget-object v1, v0, LE/o;->g:Ljava/lang/Object;

    .line 69
    .line 70
    check-cast v1, Ljava/util/HashSet;

    .line 71
    .line 72
    invoke-virtual {v1}, Ljava/util/HashSet;->clear()V

    .line 73
    .line 74
    .line 75
    iget-object v0, v0, LE/o;->i:Ljava/lang/Object;

    .line 76
    .line 77
    check-cast v0, Landroid/media/LoudnessCodecController;

    .line 78
    .line 79
    if-eqz v0, :cond_4

    .line 80
    .line 81
    invoke-static {v0}, Lk0/a;->b(Landroid/media/LoudnessCodecController;)V

    .line 82
    .line 83
    .line 84
    :cond_4
    return-void
.end method

.method public final q()V
    .locals 5

    .line 1
    iget-object v0, p0, Lf0/C;->L0:Lf0/A;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    iput-boolean v1, p0, Lf0/C;->V0:Z

    .line 5
    .line 6
    const/4 v2, 0x0

    .line 7
    :try_start_0
    invoke-virtual {p0}, Lk0/s;->E()V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0}, Lk0/s;->i0()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 11
    .line 12
    .line 13
    :try_start_1
    iget-object v3, p0, Lk0/s;->L:LE/d;

    .line 14
    .line 15
    if-nez v3, :cond_0

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_0
    invoke-virtual {v3, v2}, LE/d;->J(Lg0/d;)V

    .line 19
    .line 20
    .line 21
    :goto_0
    iput-object v2, p0, Lk0/s;->L:LE/d;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 22
    .line 23
    iget-boolean v2, p0, Lf0/C;->U0:Z

    .line 24
    .line 25
    if-eqz v2, :cond_1

    .line 26
    .line 27
    iput-boolean v1, p0, Lf0/C;->U0:Z

    .line 28
    .line 29
    invoke-virtual {v0}, Lf0/A;->u()V

    .line 30
    .line 31
    .line 32
    :cond_1
    return-void

    .line 33
    :catchall_0
    move-exception v2

    .line 34
    goto :goto_1

    .line 35
    :catchall_1
    move-exception v3

    .line 36
    :try_start_2
    iget-object v4, p0, Lk0/s;->L:LE/d;

    .line 37
    .line 38
    if-eqz v4, :cond_2

    .line 39
    .line 40
    invoke-virtual {v4, v2}, LE/d;->J(Lg0/d;)V

    .line 41
    .line 42
    .line 43
    :cond_2
    iput-object v2, p0, Lk0/s;->L:LE/d;

    .line 44
    .line 45
    throw v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 46
    :goto_1
    iget-boolean v3, p0, Lf0/C;->U0:Z

    .line 47
    .line 48
    if-eqz v3, :cond_3

    .line 49
    .line 50
    iput-boolean v1, p0, Lf0/C;->U0:Z

    .line 51
    .line 52
    invoke-virtual {v0}, Lf0/A;->u()V

    .line 53
    .line 54
    .line 55
    :cond_3
    throw v2
.end method

.method public final q0(LV/o;)Z
    .locals 4

    .line 1
    iget-object v0, p0, Ld0/f;->j:Ld0/g0;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    iget v0, v0, Ld0/g0;->a:I

    .line 7
    .line 8
    const/4 v1, 0x1

    .line 9
    if-eqz v0, :cond_1

    .line 10
    .line 11
    invoke-virtual {p0, p1}, Lf0/C;->v0(LV/o;)I

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    and-int/lit16 v2, v0, 0x200

    .line 16
    .line 17
    if-eqz v2, :cond_1

    .line 18
    .line 19
    iget-object v2, p0, Ld0/f;->j:Ld0/g0;

    .line 20
    .line 21
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 22
    .line 23
    .line 24
    iget v2, v2, Ld0/g0;->a:I

    .line 25
    .line 26
    const/4 v3, 0x2

    .line 27
    if-eq v2, v3, :cond_0

    .line 28
    .line 29
    and-int/lit16 v0, v0, 0x400

    .line 30
    .line 31
    if-nez v0, :cond_0

    .line 32
    .line 33
    iget v0, p1, LV/o;->F:I

    .line 34
    .line 35
    if-nez v0, :cond_1

    .line 36
    .line 37
    iget v0, p1, LV/o;->G:I

    .line 38
    .line 39
    if-nez v0, :cond_1

    .line 40
    .line 41
    :cond_0
    return v1

    .line 42
    :cond_1
    iget-object v0, p0, Lf0/C;->L0:Lf0/A;

    .line 43
    .line 44
    invoke-virtual {v0, p1}, Lf0/A;->i(LV/o;)I

    .line 45
    .line 46
    .line 47
    move-result p1

    .line 48
    if-eqz p1, :cond_2

    .line 49
    .line 50
    goto :goto_0

    .line 51
    :cond_2
    const/4 v1, 0x0

    .line 52
    :goto_0
    return v1
.end method

.method public final r()V
    .locals 1

    .line 1
    iget-object v0, p0, Lf0/C;->L0:Lf0/A;

    .line 2
    .line 3
    invoke-virtual {v0}, Lf0/A;->r()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final r0(Lk0/j;LV/o;)I
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    iget-object v2, v1, LV/o;->n:Ljava/lang/String;

    .line 6
    .line 7
    invoke-static {v2}, LV/F;->h(Ljava/lang/String;)Z

    .line 8
    .line 9
    .line 10
    move-result v2

    .line 11
    const/4 v3, 0x0

    .line 12
    if-nez v2, :cond_0

    .line 13
    .line 14
    invoke-static {v3, v3, v3, v3}, LE/h;->e(IIII)I

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    return v1

    .line 19
    :cond_0
    const/4 v2, 0x1

    .line 20
    iget v4, v1, LV/o;->L:I

    .line 21
    .line 22
    if-eqz v4, :cond_1

    .line 23
    .line 24
    const/4 v5, 0x1

    .line 25
    goto :goto_0

    .line 26
    :cond_1
    const/4 v5, 0x0

    .line 27
    :goto_0
    const/4 v6, 0x2

    .line 28
    if-eqz v4, :cond_3

    .line 29
    .line 30
    if-ne v4, v6, :cond_2

    .line 31
    .line 32
    goto :goto_1

    .line 33
    :cond_2
    const/4 v4, 0x0

    .line 34
    goto :goto_2

    .line 35
    :cond_3
    :goto_1
    const/4 v4, 0x1

    .line 36
    :goto_2
    const/16 v7, 0x20

    .line 37
    .line 38
    const/4 v8, 0x0

    .line 39
    const-string v9, "audio/raw"

    .line 40
    .line 41
    const/16 v10, 0x8

    .line 42
    .line 43
    const/4 v11, 0x4

    .line 44
    iget-object v12, v0, Lf0/C;->L0:Lf0/A;

    .line 45
    .line 46
    if-eqz v4, :cond_6

    .line 47
    .line 48
    if-eqz v5, :cond_5

    .line 49
    .line 50
    invoke-static {v9, v3, v3}, Lk0/y;->e(Ljava/lang/String;ZZ)Ljava/util/List;

    .line 51
    .line 52
    .line 53
    move-result-object v5

    .line 54
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    .line 55
    .line 56
    .line 57
    move-result v13

    .line 58
    if-eqz v13, :cond_4

    .line 59
    .line 60
    move-object v5, v8

    .line 61
    goto :goto_3

    .line 62
    :cond_4
    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    move-result-object v5

    .line 66
    check-cast v5, Lk0/o;

    .line 67
    .line 68
    :goto_3
    if-eqz v5, :cond_6

    .line 69
    .line 70
    :cond_5
    invoke-virtual {v0, v1}, Lf0/C;->v0(LV/o;)I

    .line 71
    .line 72
    .line 73
    move-result v5

    .line 74
    invoke-virtual {v12, v1}, Lf0/A;->i(LV/o;)I

    .line 75
    .line 76
    .line 77
    move-result v13

    .line 78
    if-eqz v13, :cond_7

    .line 79
    .line 80
    invoke-static {v11, v10, v7, v5}, LE/h;->e(IIII)I

    .line 81
    .line 82
    .line 83
    move-result v1

    .line 84
    return v1

    .line 85
    :cond_6
    const/4 v5, 0x0

    .line 86
    :cond_7
    iget-object v13, v1, LV/o;->n:Ljava/lang/String;

    .line 87
    .line 88
    invoke-virtual {v9, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 89
    .line 90
    .line 91
    move-result v14

    .line 92
    if-eqz v14, :cond_9

    .line 93
    .line 94
    invoke-virtual {v12, v1}, Lf0/A;->i(LV/o;)I

    .line 95
    .line 96
    .line 97
    move-result v14

    .line 98
    if-eqz v14, :cond_8

    .line 99
    .line 100
    goto :goto_4

    .line 101
    :cond_8
    invoke-static {v2, v3, v3, v3}, LE/h;->e(IIII)I

    .line 102
    .line 103
    .line 104
    move-result v1

    .line 105
    return v1

    .line 106
    :cond_9
    :goto_4
    new-instance v14, LV/n;

    .line 107
    .line 108
    invoke-direct {v14}, LV/n;-><init>()V

    .line 109
    .line 110
    .line 111
    invoke-static {v9}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    .line 112
    .line 113
    .line 114
    move-result-object v15

    .line 115
    iput-object v15, v14, LV/n;->m:Ljava/lang/String;

    .line 116
    .line 117
    iget v15, v1, LV/o;->C:I

    .line 118
    .line 119
    iput v15, v14, LV/n;->B:I

    .line 120
    .line 121
    iget v15, v1, LV/o;->D:I

    .line 122
    .line 123
    iput v15, v14, LV/n;->C:I

    .line 124
    .line 125
    iput v6, v14, LV/n;->D:I

    .line 126
    .line 127
    new-instance v15, LV/o;

    .line 128
    .line 129
    invoke-direct {v15, v14}, LV/o;-><init>(LV/n;)V

    .line 130
    .line 131
    .line 132
    invoke-virtual {v12, v15}, Lf0/A;->i(LV/o;)I

    .line 133
    .line 134
    .line 135
    move-result v14

    .line 136
    if-eqz v14, :cond_15

    .line 137
    .line 138
    if-nez v13, :cond_a

    .line 139
    .line 140
    sget-object v8, LG1/Y;->k:LG1/Y;

    .line 141
    .line 142
    goto :goto_6

    .line 143
    :cond_a
    invoke-virtual {v12, v1}, Lf0/A;->i(LV/o;)I

    .line 144
    .line 145
    .line 146
    move-result v12

    .line 147
    if-eqz v12, :cond_c

    .line 148
    .line 149
    invoke-static {v9, v3, v3}, Lk0/y;->e(Ljava/lang/String;ZZ)Ljava/util/List;

    .line 150
    .line 151
    .line 152
    move-result-object v9

    .line 153
    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    .line 154
    .line 155
    .line 156
    move-result v12

    .line 157
    if-eqz v12, :cond_b

    .line 158
    .line 159
    goto :goto_5

    .line 160
    :cond_b
    invoke-interface {v9, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 161
    .line 162
    .line 163
    move-result-object v8

    .line 164
    check-cast v8, Lk0/o;

    .line 165
    .line 166
    :goto_5
    if-eqz v8, :cond_c

    .line 167
    .line 168
    invoke-static {v8}, LG1/G;->o(Ljava/lang/Object;)LG1/Y;

    .line 169
    .line 170
    .line 171
    move-result-object v8

    .line 172
    goto :goto_6

    .line 173
    :cond_c
    move-object/from16 v8, p1

    .line 174
    .line 175
    invoke-static {v8, v1, v3, v3}, Lk0/y;->g(Lk0/j;LV/o;ZZ)LG1/Y;

    .line 176
    .line 177
    .line 178
    move-result-object v8

    .line 179
    :goto_6
    invoke-virtual {v8}, Ljava/util/AbstractCollection;->isEmpty()Z

    .line 180
    .line 181
    .line 182
    move-result v9

    .line 183
    if-eqz v9, :cond_d

    .line 184
    .line 185
    invoke-static {v2, v3, v3, v3}, LE/h;->e(IIII)I

    .line 186
    .line 187
    .line 188
    move-result v1

    .line 189
    return v1

    .line 190
    :cond_d
    if-nez v4, :cond_e

    .line 191
    .line 192
    invoke-static {v6, v3, v3, v3}, LE/h;->e(IIII)I

    .line 193
    .line 194
    .line 195
    move-result v1

    .line 196
    return v1

    .line 197
    :cond_e
    invoke-virtual {v8, v3}, LG1/Y;->get(I)Ljava/lang/Object;

    .line 198
    .line 199
    .line 200
    move-result-object v4

    .line 201
    check-cast v4, Lk0/o;

    .line 202
    .line 203
    invoke-virtual {v4, v1}, Lk0/o;->d(LV/o;)Z

    .line 204
    .line 205
    .line 206
    move-result v6

    .line 207
    if-nez v6, :cond_10

    .line 208
    .line 209
    const/4 v9, 0x1

    .line 210
    :goto_7
    iget v12, v8, LG1/Y;->j:I

    .line 211
    .line 212
    if-ge v9, v12, :cond_10

    .line 213
    .line 214
    invoke-virtual {v8, v9}, LG1/Y;->get(I)Ljava/lang/Object;

    .line 215
    .line 216
    .line 217
    move-result-object v12

    .line 218
    check-cast v12, Lk0/o;

    .line 219
    .line 220
    invoke-virtual {v12, v1}, Lk0/o;->d(LV/o;)Z

    .line 221
    .line 222
    .line 223
    move-result v13

    .line 224
    if-eqz v13, :cond_f

    .line 225
    .line 226
    const/4 v4, 0x0

    .line 227
    goto :goto_8

    .line 228
    :cond_f
    add-int/lit8 v9, v9, 0x1

    .line 229
    .line 230
    goto :goto_7

    .line 231
    :cond_10
    move-object v12, v4

    .line 232
    move v2, v6

    .line 233
    const/4 v4, 0x1

    .line 234
    :goto_8
    if-eqz v2, :cond_11

    .line 235
    .line 236
    goto :goto_9

    .line 237
    :cond_11
    const/4 v11, 0x3

    .line 238
    :goto_9
    if-eqz v2, :cond_12

    .line 239
    .line 240
    invoke-virtual {v12, v1}, Lk0/o;->e(LV/o;)Z

    .line 241
    .line 242
    .line 243
    move-result v1

    .line 244
    if-eqz v1, :cond_12

    .line 245
    .line 246
    const/16 v10, 0x10

    .line 247
    .line 248
    :cond_12
    iget-boolean v1, v12, Lk0/o;->g:Z

    .line 249
    .line 250
    if-eqz v1, :cond_13

    .line 251
    .line 252
    const/16 v1, 0x40

    .line 253
    .line 254
    goto :goto_a

    .line 255
    :cond_13
    const/4 v1, 0x0

    .line 256
    :goto_a
    if-eqz v4, :cond_14

    .line 257
    .line 258
    const/16 v3, 0x80

    .line 259
    .line 260
    :cond_14
    or-int v2, v11, v10

    .line 261
    .line 262
    or-int/2addr v2, v7

    .line 263
    or-int/2addr v1, v2

    .line 264
    or-int/2addr v1, v3

    .line 265
    or-int/2addr v1, v5

    .line 266
    return v1

    .line 267
    :cond_15
    invoke-static {v2, v3, v3, v3}, LE/h;->e(IIII)I

    .line 268
    .line 269
    .line 270
    move-result v1

    .line 271
    return v1
.end method

.method public final s()V
    .locals 7

    .line 1
    invoke-virtual {p0}, Lf0/C;->x0()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iget-object v1, p0, Lf0/C;->L0:Lf0/A;

    .line 6
    .line 7
    iput-boolean v0, v1, Lf0/A;->V:Z

    .line 8
    .line 9
    invoke-virtual {v1}, Lf0/A;->o()Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_1

    .line 14
    .line 15
    iget-object v0, v1, Lf0/A;->g:Lf0/q;

    .line 16
    .line 17
    invoke-virtual {v0}, Lf0/q;->d()V

    .line 18
    .line 19
    .line 20
    iget-wide v2, v0, Lf0/q;->x:J

    .line 21
    .line 22
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
    cmp-long v6, v2, v4

    .line 28
    .line 29
    if-nez v6, :cond_0

    .line 30
    .line 31
    iget-object v0, v0, Lf0/q;->e:Lf0/p;

    .line 32
    .line 33
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 34
    .line 35
    .line 36
    invoke-virtual {v0}, Lf0/p;->a()V

    .line 37
    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_0
    invoke-virtual {v0}, Lf0/q;->b()J

    .line 41
    .line 42
    .line 43
    move-result-wide v2

    .line 44
    iput-wide v2, v0, Lf0/q;->z:J

    .line 45
    .line 46
    iget-object v0, v1, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 47
    .line 48
    invoke-static {v0}, Lf0/A;->p(Landroid/media/AudioTrack;)Z

    .line 49
    .line 50
    .line 51
    move-result v0

    .line 52
    if-eqz v0, :cond_1

    .line 53
    .line 54
    :goto_0
    iget-object v0, v1, Lf0/A;->v:Landroid/media/AudioTrack;

    .line 55
    .line 56
    invoke-virtual {v0}, Landroid/media/AudioTrack;->pause()V

    .line 57
    .line 58
    .line 59
    :cond_1
    return-void
.end method

.method public final v0(LV/o;)I
    .locals 1

    .line 1
    iget-object v0, p0, Lf0/C;->L0:Lf0/A;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lf0/A;->h(LV/o;)Lf0/f;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    iget-boolean v0, p1, Lf0/f;->a:Z

    .line 8
    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    const/4 p1, 0x0

    .line 12
    return p1

    .line 13
    :cond_0
    iget-boolean v0, p1, Lf0/f;->b:Z

    .line 14
    .line 15
    if-eqz v0, :cond_1

    .line 16
    .line 17
    const/16 v0, 0x600

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_1
    const/16 v0, 0x200

    .line 21
    .line 22
    :goto_0
    iget-boolean p1, p1, Lf0/f;->c:Z

    .line 23
    .line 24
    if-eqz p1, :cond_2

    .line 25
    .line 26
    or-int/lit16 v0, v0, 0x800

    .line 27
    .line 28
    :cond_2
    return v0
.end method

.method public final w0(Lk0/o;LV/o;)I
    .locals 1

    .line 1
    const-string v0, "OMX.google.raw.decoder"

    .line 2
    .line 3
    iget-object p1, p1, Lk0/o;->a:Ljava/lang/String;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    if-eqz p1, :cond_1

    .line 10
    .line 11
    sget p1, LY/x;->a:I

    .line 12
    .line 13
    const/16 v0, 0x18

    .line 14
    .line 15
    if-ge p1, v0, :cond_1

    .line 16
    .line 17
    const/16 v0, 0x17

    .line 18
    .line 19
    if-ne p1, v0, :cond_0

    .line 20
    .line 21
    iget-object p1, p0, Lf0/C;->J0:Landroid/content/Context;

    .line 22
    .line 23
    invoke-static {p1}, LY/x;->K(Landroid/content/Context;)Z

    .line 24
    .line 25
    .line 26
    move-result p1

    .line 27
    if-nez p1, :cond_1

    .line 28
    .line 29
    :cond_0
    const/4 p1, -0x1

    .line 30
    return p1

    .line 31
    :cond_1
    iget p1, p2, LV/o;->o:I

    .line 32
    .line 33
    return p1
.end method

.method public final x0()V
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    invoke-virtual/range {p0 .. p0}, Lf0/C;->k()Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    iget-object v2, v0, Lf0/C;->L0:Lf0/A;

    .line 8
    .line 9
    invoke-virtual {v2}, Lf0/A;->o()Z

    .line 10
    .line 11
    .line 12
    move-result v3

    .line 13
    const-wide/high16 v4, -0x8000000000000000L

    .line 14
    .line 15
    if-eqz v3, :cond_7

    .line 16
    .line 17
    iget-boolean v3, v2, Lf0/A;->M:Z

    .line 18
    .line 19
    if-eqz v3, :cond_0

    .line 20
    .line 21
    goto/16 :goto_4

    .line 22
    .line 23
    :cond_0
    iget-object v3, v2, Lf0/A;->g:Lf0/q;

    .line 24
    .line 25
    invoke-virtual {v3, v1}, Lf0/q;->a(Z)J

    .line 26
    .line 27
    .line 28
    move-result-wide v6

    .line 29
    iget-object v1, v2, Lf0/A;->t:Lf0/u;

    .line 30
    .line 31
    invoke-virtual {v2}, Lf0/A;->k()J

    .line 32
    .line 33
    .line 34
    move-result-wide v8

    .line 35
    iget v1, v1, Lf0/u;->e:I

    .line 36
    .line 37
    invoke-static {v1, v8, v9}, LY/x;->P(IJ)J

    .line 38
    .line 39
    .line 40
    move-result-wide v8

    .line 41
    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->min(JJ)J

    .line 42
    .line 43
    .line 44
    move-result-wide v6

    .line 45
    :goto_0
    iget-object v1, v2, Lf0/A;->h:Ljava/util/ArrayDeque;

    .line 46
    .line 47
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 48
    .line 49
    .line 50
    move-result v3

    .line 51
    if-nez v3, :cond_1

    .line 52
    .line 53
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->getFirst()Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    move-result-object v3

    .line 57
    check-cast v3, Lf0/v;

    .line 58
    .line 59
    iget-wide v8, v3, Lf0/v;->c:J

    .line 60
    .line 61
    cmp-long v3, v6, v8

    .line 62
    .line 63
    if-ltz v3, :cond_1

    .line 64
    .line 65
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->remove()Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v1

    .line 69
    check-cast v1, Lf0/v;

    .line 70
    .line 71
    iput-object v1, v2, Lf0/A;->B:Lf0/v;

    .line 72
    .line 73
    goto :goto_0

    .line 74
    :cond_1
    iget-object v3, v2, Lf0/A;->B:Lf0/v;

    .line 75
    .line 76
    iget-wide v8, v3, Lf0/v;->c:J

    .line 77
    .line 78
    sub-long v10, v6, v8

    .line 79
    .line 80
    iget-object v3, v3, Lf0/v;->a:LV/I;

    .line 81
    .line 82
    iget v3, v3, LV/I;->a:F

    .line 83
    .line 84
    invoke-static {v10, v11, v3}, LY/x;->v(JF)J

    .line 85
    .line 86
    .line 87
    move-result-wide v6

    .line 88
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 89
    .line 90
    .line 91
    move-result v1

    .line 92
    iget-object v3, v2, Lf0/A;->b:LE/o;

    .line 93
    .line 94
    if-eqz v1, :cond_5

    .line 95
    .line 96
    iget-object v1, v3, LE/o;->i:Ljava/lang/Object;

    .line 97
    .line 98
    check-cast v1, LW/g;

    .line 99
    .line 100
    invoke-virtual {v1}, LW/g;->a()Z

    .line 101
    .line 102
    .line 103
    move-result v8

    .line 104
    if-eqz v8, :cond_4

    .line 105
    .line 106
    iget-wide v8, v1, LW/g;->o:J

    .line 107
    .line 108
    const-wide/16 v12, 0x400

    .line 109
    .line 110
    cmp-long v14, v8, v12

    .line 111
    .line 112
    if-ltz v14, :cond_3

    .line 113
    .line 114
    iget-wide v8, v1, LW/g;->n:J

    .line 115
    .line 116
    iget-object v12, v1, LW/g;->j:LW/f;

    .line 117
    .line 118
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 119
    .line 120
    .line 121
    iget v13, v12, LW/f;->k:I

    .line 122
    .line 123
    iget v12, v12, LW/f;->b:I

    .line 124
    .line 125
    mul-int v13, v13, v12

    .line 126
    .line 127
    mul-int/lit8 v13, v13, 0x2

    .line 128
    .line 129
    int-to-long v12, v13

    .line 130
    sub-long v12, v8, v12

    .line 131
    .line 132
    iget-object v8, v1, LW/g;->h:LW/b;

    .line 133
    .line 134
    iget v8, v8, LW/b;->a:I

    .line 135
    .line 136
    iget-object v9, v1, LW/g;->g:LW/b;

    .line 137
    .line 138
    iget v9, v9, LW/b;->a:I

    .line 139
    .line 140
    if-ne v8, v9, :cond_2

    .line 141
    .line 142
    iget-wide v14, v1, LW/g;->o:J

    .line 143
    .line 144
    sget-object v16, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    .line 145
    .line 146
    invoke-static/range {v10 .. v16}, LY/x;->R(JJJLjava/math/RoundingMode;)J

    .line 147
    .line 148
    .line 149
    move-result-wide v8

    .line 150
    goto :goto_1

    .line 151
    :cond_2
    int-to-long v14, v8

    .line 152
    mul-long v12, v12, v14

    .line 153
    .line 154
    iget-wide v14, v1, LW/g;->o:J

    .line 155
    .line 156
    int-to-long v8, v9

    .line 157
    mul-long v14, v14, v8

    .line 158
    .line 159
    sget-object v16, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    .line 160
    .line 161
    invoke-static/range {v10 .. v16}, LY/x;->R(JJJLjava/math/RoundingMode;)J

    .line 162
    .line 163
    .line 164
    move-result-wide v8

    .line 165
    :goto_1
    move-wide v10, v8

    .line 166
    goto :goto_2

    .line 167
    :cond_3
    iget v1, v1, LW/g;->c:F

    .line 168
    .line 169
    float-to-double v8, v1

    .line 170
    long-to-double v10, v10

    .line 171
    mul-double v8, v8, v10

    .line 172
    .line 173
    double-to-long v8, v8

    .line 174
    goto :goto_1

    .line 175
    :cond_4
    :goto_2
    iget-object v1, v2, Lf0/A;->B:Lf0/v;

    .line 176
    .line 177
    iget-wide v8, v1, Lf0/v;->b:J

    .line 178
    .line 179
    add-long/2addr v8, v10

    .line 180
    sub-long/2addr v10, v6

    .line 181
    iput-wide v10, v1, Lf0/v;->d:J

    .line 182
    .line 183
    goto :goto_3

    .line 184
    :cond_5
    iget-object v1, v2, Lf0/A;->B:Lf0/v;

    .line 185
    .line 186
    iget-wide v8, v1, Lf0/v;->b:J

    .line 187
    .line 188
    add-long/2addr v8, v6

    .line 189
    iget-wide v6, v1, Lf0/v;->d:J

    .line 190
    .line 191
    add-long/2addr v8, v6

    .line 192
    :goto_3
    iget-object v1, v3, LE/o;->h:Ljava/lang/Object;

    .line 193
    .line 194
    check-cast v1, Lf0/E;

    .line 195
    .line 196
    iget-wide v6, v1, Lf0/E;->q:J

    .line 197
    .line 198
    iget-object v1, v2, Lf0/A;->t:Lf0/u;

    .line 199
    .line 200
    iget v1, v1, Lf0/u;->e:I

    .line 201
    .line 202
    invoke-static {v1, v6, v7}, LY/x;->P(IJ)J

    .line 203
    .line 204
    .line 205
    move-result-wide v10

    .line 206
    add-long/2addr v10, v8

    .line 207
    iget-wide v8, v2, Lf0/A;->g0:J

    .line 208
    .line 209
    cmp-long v1, v6, v8

    .line 210
    .line 211
    if-lez v1, :cond_8

    .line 212
    .line 213
    iget-object v1, v2, Lf0/A;->t:Lf0/u;

    .line 214
    .line 215
    sub-long v8, v6, v8

    .line 216
    .line 217
    iget v1, v1, Lf0/u;->e:I

    .line 218
    .line 219
    invoke-static {v1, v8, v9}, LY/x;->P(IJ)J

    .line 220
    .line 221
    .line 222
    move-result-wide v8

    .line 223
    iput-wide v6, v2, Lf0/A;->g0:J

    .line 224
    .line 225
    iget-wide v6, v2, Lf0/A;->h0:J

    .line 226
    .line 227
    add-long/2addr v6, v8

    .line 228
    iput-wide v6, v2, Lf0/A;->h0:J

    .line 229
    .line 230
    iget-object v1, v2, Lf0/A;->i0:Landroid/os/Handler;

    .line 231
    .line 232
    if-nez v1, :cond_6

    .line 233
    .line 234
    new-instance v1, Landroid/os/Handler;

    .line 235
    .line 236
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    .line 237
    .line 238
    .line 239
    move-result-object v3

    .line 240
    invoke-direct {v1, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 241
    .line 242
    .line 243
    iput-object v1, v2, Lf0/A;->i0:Landroid/os/Handler;

    .line 244
    .line 245
    :cond_6
    iget-object v1, v2, Lf0/A;->i0:Landroid/os/Handler;

    .line 246
    .line 247
    const/4 v3, 0x0

    .line 248
    invoke-virtual {v1, v3}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 249
    .line 250
    .line 251
    iget-object v1, v2, Lf0/A;->i0:Landroid/os/Handler;

    .line 252
    .line 253
    new-instance v3, LE/x;

    .line 254
    .line 255
    const/16 v6, 0xb

    .line 256
    .line 257
    invoke-direct {v3, v6, v2}, LE/x;-><init>(ILjava/lang/Object;)V

    .line 258
    .line 259
    .line 260
    const-wide/16 v6, 0x64

    .line 261
    .line 262
    invoke-virtual {v1, v3, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 263
    .line 264
    .line 265
    goto :goto_5

    .line 266
    :cond_7
    :goto_4
    move-wide v10, v4

    .line 267
    :cond_8
    :goto_5
    cmp-long v1, v10, v4

    .line 268
    .line 269
    if-eqz v1, :cond_a

    .line 270
    .line 271
    iget-boolean v1, v0, Lf0/C;->T0:Z

    .line 272
    .line 273
    if-eqz v1, :cond_9

    .line 274
    .line 275
    goto :goto_6

    .line 276
    :cond_9
    iget-wide v1, v0, Lf0/C;->S0:J

    .line 277
    .line 278
    invoke-static {v1, v2, v10, v11}, Ljava/lang/Math;->max(JJ)J

    .line 279
    .line 280
    .line 281
    move-result-wide v10

    .line 282
    :goto_6
    iput-wide v10, v0, Lf0/C;->S0:J

    .line 283
    .line 284
    const/4 v1, 0x0

    .line 285
    iput-boolean v1, v0, Lf0/C;->T0:Z

    .line 286
    .line 287
    :cond_a
    return-void
.end method
