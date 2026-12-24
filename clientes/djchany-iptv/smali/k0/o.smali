.class public final Lk0/o;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public final d:Landroid/media/MediaCodecInfo$CodecCapabilities;

.field public final e:Z

.field public final f:Z

.field public final g:Z

.field public final h:Z

.field public final i:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/media/MediaCodecInfo$CodecCapabilities;ZZZZ)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lk0/o;->a:Ljava/lang/String;

    .line 8
    .line 9
    iput-object p2, p0, Lk0/o;->b:Ljava/lang/String;

    .line 10
    .line 11
    iput-object p3, p0, Lk0/o;->c:Ljava/lang/String;

    .line 12
    .line 13
    iput-object p4, p0, Lk0/o;->d:Landroid/media/MediaCodecInfo$CodecCapabilities;

    .line 14
    .line 15
    iput-boolean p5, p0, Lk0/o;->g:Z

    .line 16
    .line 17
    iput-boolean p6, p0, Lk0/o;->e:Z

    .line 18
    .line 19
    iput-boolean p7, p0, Lk0/o;->f:Z

    .line 20
    .line 21
    iput-boolean p8, p0, Lk0/o;->h:Z

    .line 22
    .line 23
    invoke-static {p2}, LV/F;->k(Ljava/lang/String;)Z

    .line 24
    .line 25
    .line 26
    move-result p1

    .line 27
    iput-boolean p1, p0, Lk0/o;->i:Z

    .line 28
    .line 29
    return-void
.end method

.method public static a(Landroid/media/MediaCodecInfo$VideoCapabilities;IID)Z
    .locals 3

    .line 1
    invoke-virtual {p0}, Landroid/media/MediaCodecInfo$VideoCapabilities;->getWidthAlignment()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    invoke-virtual {p0}, Landroid/media/MediaCodecInfo$VideoCapabilities;->getHeightAlignment()I

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    new-instance v2, Landroid/graphics/Point;

    .line 10
    .line 11
    invoke-static {p1, v0}, LY/x;->f(II)I

    .line 12
    .line 13
    .line 14
    move-result p1

    .line 15
    mul-int p1, p1, v0

    .line 16
    .line 17
    invoke-static {p2, v1}, LY/x;->f(II)I

    .line 18
    .line 19
    .line 20
    move-result p2

    .line 21
    mul-int p2, p2, v1

    .line 22
    .line 23
    invoke-direct {v2, p1, p2}, Landroid/graphics/Point;-><init>(II)V

    .line 24
    .line 25
    .line 26
    iget p1, v2, Landroid/graphics/Point;->x:I

    .line 27
    .line 28
    iget p2, v2, Landroid/graphics/Point;->y:I

    .line 29
    .line 30
    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    .line 31
    .line 32
    cmpl-double v2, p3, v0

    .line 33
    .line 34
    if-eqz v2, :cond_1

    .line 35
    .line 36
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    .line 37
    .line 38
    cmpg-double v2, p3, v0

    .line 39
    .line 40
    if-gez v2, :cond_0

    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_0
    invoke-static {p3, p4}, Ljava/lang/Math;->floor(D)D

    .line 44
    .line 45
    .line 46
    move-result-wide p3

    .line 47
    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/media/MediaCodecInfo$VideoCapabilities;->areSizeAndRateSupported(IID)Z

    .line 48
    .line 49
    .line 50
    move-result p0

    .line 51
    return p0

    .line 52
    :cond_1
    :goto_0
    invoke-virtual {p0, p1, p2}, Landroid/media/MediaCodecInfo$VideoCapabilities;->isSizeSupported(II)Z

    .line 53
    .line 54
    .line 55
    move-result p0

    .line 56
    return p0
.end method

.method public static h(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/media/MediaCodecInfo$CodecCapabilities;ZZZZ)Lk0/o;
    .locals 10

    .line 1
    move-object v1, p0

    .line 2
    move-object v4, p3

    .line 3
    new-instance v9, Lk0/o;

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    const/4 v2, 0x1

    .line 7
    if-eqz v4, :cond_2

    .line 8
    .line 9
    const-string v3, "adaptive-playback"

    .line 10
    .line 11
    invoke-virtual {p3, v3}, Landroid/media/MediaCodecInfo$CodecCapabilities;->isFeatureSupported(Ljava/lang/String;)Z

    .line 12
    .line 13
    .line 14
    move-result v3

    .line 15
    if-eqz v3, :cond_2

    .line 16
    .line 17
    sget v3, LY/x;->a:I

    .line 18
    .line 19
    const/16 v5, 0x16

    .line 20
    .line 21
    if-gt v3, v5, :cond_1

    .line 22
    .line 23
    sget-object v3, LY/x;->d:Ljava/lang/String;

    .line 24
    .line 25
    const-string v5, "ODROID-XU3"

    .line 26
    .line 27
    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    move-result v5

    .line 31
    if-nez v5, :cond_0

    .line 32
    .line 33
    const-string v5, "Nexus 10"

    .line 34
    .line 35
    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 36
    .line 37
    .line 38
    move-result v3

    .line 39
    if-eqz v3, :cond_1

    .line 40
    .line 41
    :cond_0
    const-string v3, "OMX.Exynos.AVC.Decoder"

    .line 42
    .line 43
    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 44
    .line 45
    .line 46
    move-result v3

    .line 47
    if-nez v3, :cond_2

    .line 48
    .line 49
    const-string v3, "OMX.Exynos.AVC.Decoder.secure"

    .line 50
    .line 51
    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 52
    .line 53
    .line 54
    move-result v3

    .line 55
    if-eqz v3, :cond_1

    .line 56
    .line 57
    goto :goto_0

    .line 58
    :cond_1
    const/4 v6, 0x1

    .line 59
    goto :goto_1

    .line 60
    :cond_2
    :goto_0
    const/4 v6, 0x0

    .line 61
    :goto_1
    if-eqz v4, :cond_3

    .line 62
    .line 63
    const-string v3, "tunneled-playback"

    .line 64
    .line 65
    invoke-virtual {p3, v3}, Landroid/media/MediaCodecInfo$CodecCapabilities;->isFeatureSupported(Ljava/lang/String;)Z

    .line 66
    .line 67
    .line 68
    move-result v3

    .line 69
    :cond_3
    if-nez p7, :cond_5

    .line 70
    .line 71
    if-eqz v4, :cond_4

    .line 72
    .line 73
    const-string v3, "secure-playback"

    .line 74
    .line 75
    invoke-virtual {p3, v3}, Landroid/media/MediaCodecInfo$CodecCapabilities;->isFeatureSupported(Ljava/lang/String;)Z

    .line 76
    .line 77
    .line 78
    move-result v3

    .line 79
    if-eqz v3, :cond_4

    .line 80
    .line 81
    goto :goto_2

    .line 82
    :cond_4
    const/4 v7, 0x0

    .line 83
    goto :goto_3

    .line 84
    :cond_5
    :goto_2
    const/4 v7, 0x1

    .line 85
    :goto_3
    sget v3, LY/x;->a:I

    .line 86
    .line 87
    const/16 v5, 0x23

    .line 88
    .line 89
    if-lt v3, v5, :cond_6

    .line 90
    .line 91
    if-eqz v4, :cond_6

    .line 92
    .line 93
    const-string v3, "detached-surface"

    .line 94
    .line 95
    invoke-virtual {p3, v3}, Landroid/media/MediaCodecInfo$CodecCapabilities;->isFeatureSupported(Ljava/lang/String;)Z

    .line 96
    .line 97
    .line 98
    move-result v3

    .line 99
    if-eqz v3, :cond_6

    .line 100
    .line 101
    const/4 v8, 0x1

    .line 102
    goto :goto_4

    .line 103
    :cond_6
    const/4 v8, 0x0

    .line 104
    :goto_4
    move-object v0, v9

    .line 105
    move-object v1, p0

    .line 106
    move-object v2, p1

    .line 107
    move-object v3, p2

    .line 108
    move-object v4, p3

    .line 109
    move v5, p4

    .line 110
    invoke-direct/range {v0 .. v8}, Lk0/o;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/media/MediaCodecInfo$CodecCapabilities;ZZZZ)V

    .line 111
    .line 112
    .line 113
    return-object v9
.end method


# virtual methods
.method public final b(LV/o;LV/o;)Ld0/h;
    .locals 8

    .line 1
    const/4 v0, 0x2

    .line 2
    iget-object v1, p1, LV/o;->n:Ljava/lang/String;

    .line 3
    .line 4
    iget-object v4, p2, LV/o;->n:Ljava/lang/String;

    .line 5
    .line 6
    sget v5, LY/x;->a:I

    .line 7
    .line 8
    invoke-static {v1, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    if-nez v1, :cond_0

    .line 13
    .line 14
    const/16 v1, 0x8

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    const/4 v1, 0x0

    .line 18
    :goto_0
    iget-boolean v4, p0, Lk0/o;->i:Z

    .line 19
    .line 20
    if-eqz v4, :cond_9

    .line 21
    .line 22
    iget v4, p1, LV/o;->x:I

    .line 23
    .line 24
    iget v5, p2, LV/o;->x:I

    .line 25
    .line 26
    if-eq v4, v5, :cond_1

    .line 27
    .line 28
    or-int/lit16 v1, v1, 0x400

    .line 29
    .line 30
    :cond_1
    iget-boolean v4, p0, Lk0/o;->e:Z

    .line 31
    .line 32
    if-nez v4, :cond_3

    .line 33
    .line 34
    iget v4, p1, LV/o;->u:I

    .line 35
    .line 36
    iget v5, p2, LV/o;->u:I

    .line 37
    .line 38
    if-ne v4, v5, :cond_2

    .line 39
    .line 40
    iget v4, p1, LV/o;->v:I

    .line 41
    .line 42
    iget v5, p2, LV/o;->v:I

    .line 43
    .line 44
    if-eq v4, v5, :cond_3

    .line 45
    .line 46
    :cond_2
    or-int/lit16 v1, v1, 0x200

    .line 47
    .line 48
    :cond_3
    iget-object v4, p1, LV/o;->B:LV/f;

    .line 49
    .line 50
    invoke-static {v4}, LV/f;->e(LV/f;)Z

    .line 51
    .line 52
    .line 53
    move-result v5

    .line 54
    iget-object v6, p2, LV/o;->B:LV/f;

    .line 55
    .line 56
    if-eqz v5, :cond_4

    .line 57
    .line 58
    invoke-static {v6}, LV/f;->e(LV/f;)Z

    .line 59
    .line 60
    .line 61
    move-result v5

    .line 62
    if-nez v5, :cond_5

    .line 63
    .line 64
    :cond_4
    invoke-static {v4, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 65
    .line 66
    .line 67
    move-result v4

    .line 68
    if-nez v4, :cond_5

    .line 69
    .line 70
    or-int/lit16 v1, v1, 0x800

    .line 71
    .line 72
    :cond_5
    sget-object v4, LY/x;->d:Ljava/lang/String;

    .line 73
    .line 74
    const-string v5, "SM-T230"

    .line 75
    .line 76
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 77
    .line 78
    .line 79
    move-result v4

    .line 80
    if-eqz v4, :cond_6

    .line 81
    .line 82
    const-string v4, "OMX.MARVELL.VIDEO.HW.CODA7542DECODER"

    .line 83
    .line 84
    iget-object v5, p0, Lk0/o;->a:Ljava/lang/String;

    .line 85
    .line 86
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 87
    .line 88
    .line 89
    move-result v4

    .line 90
    if-eqz v4, :cond_6

    .line 91
    .line 92
    invoke-virtual {p1, p2}, LV/o;->c(LV/o;)Z

    .line 93
    .line 94
    .line 95
    move-result v4

    .line 96
    if-nez v4, :cond_6

    .line 97
    .line 98
    or-int/2addr v1, v0

    .line 99
    :cond_6
    if-nez v1, :cond_8

    .line 100
    .line 101
    new-instance v6, Ld0/h;

    .line 102
    .line 103
    invoke-virtual {p1, p2}, LV/o;->c(LV/o;)Z

    .line 104
    .line 105
    .line 106
    move-result v1

    .line 107
    if-eqz v1, :cond_7

    .line 108
    .line 109
    const/4 v0, 0x3

    .line 110
    const/4 v4, 0x3

    .line 111
    goto :goto_1

    .line 112
    :cond_7
    const/4 v4, 0x2

    .line 113
    :goto_1
    const/4 v5, 0x0

    .line 114
    iget-object v1, p0, Lk0/o;->a:Ljava/lang/String;

    .line 115
    .line 116
    move-object v0, v6

    .line 117
    move-object v2, p1

    .line 118
    move-object v3, p2

    .line 119
    invoke-direct/range {v0 .. v5}, Ld0/h;-><init>(Ljava/lang/String;LV/o;LV/o;II)V

    .line 120
    .line 121
    .line 122
    return-object v6

    .line 123
    :cond_8
    move v5, v1

    .line 124
    goto/16 :goto_2

    .line 125
    .line 126
    :cond_9
    iget v4, p1, LV/o;->C:I

    .line 127
    .line 128
    iget v5, p2, LV/o;->C:I

    .line 129
    .line 130
    if-eq v4, v5, :cond_a

    .line 131
    .line 132
    or-int/lit16 v1, v1, 0x1000

    .line 133
    .line 134
    :cond_a
    iget v4, p1, LV/o;->D:I

    .line 135
    .line 136
    iget v5, p2, LV/o;->D:I

    .line 137
    .line 138
    if-eq v4, v5, :cond_b

    .line 139
    .line 140
    or-int/lit16 v1, v1, 0x2000

    .line 141
    .line 142
    :cond_b
    iget v4, p1, LV/o;->E:I

    .line 143
    .line 144
    iget v5, p2, LV/o;->E:I

    .line 145
    .line 146
    if-eq v4, v5, :cond_c

    .line 147
    .line 148
    or-int/lit16 v1, v1, 0x4000

    .line 149
    .line 150
    :cond_c
    iget-object v4, p0, Lk0/o;->b:Ljava/lang/String;

    .line 151
    .line 152
    if-nez v1, :cond_d

    .line 153
    .line 154
    const-string v5, "audio/mp4a-latm"

    .line 155
    .line 156
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 157
    .line 158
    .line 159
    move-result v5

    .line 160
    if-eqz v5, :cond_d

    .line 161
    .line 162
    invoke-static {p1}, Lk0/y;->d(LV/o;)Landroid/util/Pair;

    .line 163
    .line 164
    .line 165
    move-result-object v5

    .line 166
    invoke-static {p2}, Lk0/y;->d(LV/o;)Landroid/util/Pair;

    .line 167
    .line 168
    .line 169
    move-result-object v6

    .line 170
    if-eqz v5, :cond_d

    .line 171
    .line 172
    if-eqz v6, :cond_d

    .line 173
    .line 174
    iget-object v5, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 175
    .line 176
    check-cast v5, Ljava/lang/Integer;

    .line 177
    .line 178
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 179
    .line 180
    .line 181
    move-result v5

    .line 182
    iget-object v6, v6, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 183
    .line 184
    check-cast v6, Ljava/lang/Integer;

    .line 185
    .line 186
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    .line 187
    .line 188
    .line 189
    move-result v6

    .line 190
    const/16 v7, 0x2a

    .line 191
    .line 192
    if-ne v5, v7, :cond_d

    .line 193
    .line 194
    if-ne v6, v7, :cond_d

    .line 195
    .line 196
    new-instance v6, Ld0/h;

    .line 197
    .line 198
    const/4 v4, 0x3

    .line 199
    const/4 v5, 0x0

    .line 200
    iget-object v1, p0, Lk0/o;->a:Ljava/lang/String;

    .line 201
    .line 202
    move-object v0, v6

    .line 203
    move-object v2, p1

    .line 204
    move-object v3, p2

    .line 205
    invoke-direct/range {v0 .. v5}, Ld0/h;-><init>(Ljava/lang/String;LV/o;LV/o;II)V

    .line 206
    .line 207
    .line 208
    return-object v6

    .line 209
    :cond_d
    invoke-virtual {p1, p2}, LV/o;->c(LV/o;)Z

    .line 210
    .line 211
    .line 212
    move-result v5

    .line 213
    if-nez v5, :cond_e

    .line 214
    .line 215
    or-int/lit8 v1, v1, 0x20

    .line 216
    .line 217
    :cond_e
    const-string v5, "audio/opus"

    .line 218
    .line 219
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 220
    .line 221
    .line 222
    move-result v4

    .line 223
    if-eqz v4, :cond_f

    .line 224
    .line 225
    or-int/2addr v1, v0

    .line 226
    :cond_f
    if-nez v1, :cond_8

    .line 227
    .line 228
    new-instance v6, Ld0/h;

    .line 229
    .line 230
    const/4 v4, 0x1

    .line 231
    const/4 v5, 0x0

    .line 232
    iget-object v1, p0, Lk0/o;->a:Ljava/lang/String;

    .line 233
    .line 234
    move-object v0, v6

    .line 235
    move-object v2, p1

    .line 236
    move-object v3, p2

    .line 237
    invoke-direct/range {v0 .. v5}, Ld0/h;-><init>(Ljava/lang/String;LV/o;LV/o;II)V

    .line 238
    .line 239
    .line 240
    return-object v6

    .line 241
    :goto_2
    new-instance v6, Ld0/h;

    .line 242
    .line 243
    iget-object v1, p0, Lk0/o;->a:Ljava/lang/String;

    .line 244
    .line 245
    const/4 v4, 0x0

    .line 246
    move-object v0, v6

    .line 247
    move-object v2, p1

    .line 248
    move-object v3, p2

    .line 249
    invoke-direct/range {v0 .. v5}, Ld0/h;-><init>(Ljava/lang/String;LV/o;LV/o;II)V

    .line 250
    .line 251
    .line 252
    return-object v6
.end method

.method public final c(LV/o;Z)Z
    .locals 22

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    const/4 v2, 0x4

    .line 6
    const/4 v3, 0x3

    .line 7
    invoke-static/range {p1 .. p1}, Lk0/y;->d(LV/o;)Landroid/util/Pair;

    .line 8
    .line 9
    .line 10
    move-result-object v6

    .line 11
    iget-object v7, v0, Lk0/o;->c:Ljava/lang/String;

    .line 12
    .line 13
    const-string v8, "video/hevc"

    .line 14
    .line 15
    const/4 v9, 0x1

    .line 16
    iget-object v10, v1, LV/o;->n:Ljava/lang/String;

    .line 17
    .line 18
    if-eqz v10, :cond_8

    .line 19
    .line 20
    const-string v11, "video/mv-hevc"

    .line 21
    .line 22
    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    move-result v12

    .line 26
    if-eqz v12, :cond_8

    .line 27
    .line 28
    invoke-static {v7}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v12

    .line 32
    invoke-virtual {v12, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    move-result v11

    .line 36
    if-eqz v11, :cond_0

    .line 37
    .line 38
    return v9

    .line 39
    :cond_0
    invoke-virtual {v12, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    move-result v11

    .line 43
    if-eqz v11, :cond_8

    .line 44
    .line 45
    iget-object v6, v1, LV/o;->q:Ljava/util/List;

    .line 46
    .line 47
    const/4 v11, 0x0

    .line 48
    :goto_0
    invoke-interface {v6}, Ljava/util/List;->size()I

    .line 49
    .line 50
    .line 51
    move-result v12

    .line 52
    if-ge v11, v12, :cond_6

    .line 53
    .line 54
    invoke-interface {v6, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object v12

    .line 58
    check-cast v12, [B

    .line 59
    .line 60
    array-length v13, v12

    .line 61
    if-le v13, v3, :cond_5

    .line 62
    .line 63
    new-array v14, v3, [Z

    .line 64
    .line 65
    invoke-static {}, LG1/G;->h()LG1/D;

    .line 66
    .line 67
    .line 68
    move-result-object v15

    .line 69
    const/4 v5, 0x0

    .line 70
    :goto_1
    array-length v4, v12

    .line 71
    if-ge v5, v4, :cond_2

    .line 72
    .line 73
    array-length v4, v12

    .line 74
    invoke-static {v12, v5, v4, v14}, LZ/p;->b([BII[Z)I

    .line 75
    .line 76
    .line 77
    move-result v4

    .line 78
    array-length v5, v12

    .line 79
    if-eq v4, v5, :cond_1

    .line 80
    .line 81
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 82
    .line 83
    .line 84
    move-result-object v5

    .line 85
    invoke-virtual {v15, v5}, LG1/A;->a(Ljava/lang/Object;)V

    .line 86
    .line 87
    .line 88
    :cond_1
    add-int/lit8 v5, v4, 0x3

    .line 89
    .line 90
    goto :goto_1

    .line 91
    :cond_2
    invoke-virtual {v15}, LG1/D;->g()LG1/Y;

    .line 92
    .line 93
    .line 94
    move-result-object v4

    .line 95
    const/4 v5, 0x0

    .line 96
    :goto_2
    invoke-virtual {v4}, LG1/Y;->size()I

    .line 97
    .line 98
    .line 99
    move-result v14

    .line 100
    if-ge v5, v14, :cond_5

    .line 101
    .line 102
    invoke-virtual {v4, v5}, LG1/Y;->get(I)Ljava/lang/Object;

    .line 103
    .line 104
    .line 105
    move-result-object v14

    .line 106
    check-cast v14, Ljava/lang/Integer;

    .line 107
    .line 108
    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    .line 109
    .line 110
    .line 111
    move-result v14

    .line 112
    add-int/2addr v14, v3

    .line 113
    if-ge v14, v13, :cond_4

    .line 114
    .line 115
    new-instance v14, LT0/f;

    .line 116
    .line 117
    invoke-virtual {v4, v5}, LG1/Y;->get(I)Ljava/lang/Object;

    .line 118
    .line 119
    .line 120
    move-result-object v15

    .line 121
    check-cast v15, Ljava/lang/Integer;

    .line 122
    .line 123
    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    .line 124
    .line 125
    .line 126
    move-result v15

    .line 127
    add-int/2addr v15, v3

    .line 128
    invoke-direct {v14, v12, v15, v13}, LT0/f;-><init>([BII)V

    .line 129
    .line 130
    .line 131
    invoke-static {v14}, LZ/p;->d(LT0/f;)LE/t;

    .line 132
    .line 133
    .line 134
    move-result-object v15

    .line 135
    iget v9, v15, LE/t;->a:I

    .line 136
    .line 137
    const/16 v3, 0x21

    .line 138
    .line 139
    if-ne v9, v3, :cond_3

    .line 140
    .line 141
    iget v3, v15, LE/t;->b:I

    .line 142
    .line 143
    if-nez v3, :cond_3

    .line 144
    .line 145
    invoke-virtual {v14, v2}, LT0/f;->u(I)V

    .line 146
    .line 147
    .line 148
    const/4 v3, 0x3

    .line 149
    invoke-virtual {v14, v3}, LT0/f;->i(I)I

    .line 150
    .line 151
    .line 152
    move-result v3

    .line 153
    invoke-virtual {v14}, LT0/f;->t()V

    .line 154
    .line 155
    .line 156
    const/4 v4, 0x1

    .line 157
    const/4 v9, 0x0

    .line 158
    invoke-static {v14, v4, v3, v9}, LZ/p;->e(LT0/f;ZILZ/h;)LZ/h;

    .line 159
    .line 160
    .line 161
    move-result-object v3

    .line 162
    iget-object v4, v3, LZ/h;->e:[I

    .line 163
    .line 164
    iget v5, v3, LZ/h;->f:I

    .line 165
    .line 166
    iget v6, v3, LZ/h;->a:I

    .line 167
    .line 168
    iget-boolean v11, v3, LZ/h;->b:Z

    .line 169
    .line 170
    iget v12, v3, LZ/h;->c:I

    .line 171
    .line 172
    iget v3, v3, LZ/h;->d:I

    .line 173
    .line 174
    move/from16 v16, v6

    .line 175
    .line 176
    move/from16 v17, v11

    .line 177
    .line 178
    move/from16 v18, v12

    .line 179
    .line 180
    move/from16 v19, v3

    .line 181
    .line 182
    move-object/from16 v20, v4

    .line 183
    .line 184
    move/from16 v21, v5

    .line 185
    .line 186
    invoke-static/range {v16 .. v21}, LY/a;->a(IZII[II)Ljava/lang/String;

    .line 187
    .line 188
    .line 189
    move-result-object v3

    .line 190
    goto :goto_3

    .line 191
    :cond_3
    const/4 v3, 0x3

    .line 192
    :cond_4
    const/4 v9, 0x0

    .line 193
    const/4 v14, 0x1

    .line 194
    add-int/2addr v5, v14

    .line 195
    const/4 v9, 0x1

    .line 196
    goto :goto_2

    .line 197
    :cond_5
    const/4 v9, 0x0

    .line 198
    const/4 v14, 0x1

    .line 199
    add-int/2addr v11, v14

    .line 200
    const/4 v9, 0x1

    .line 201
    goto/16 :goto_0

    .line 202
    .line 203
    :cond_6
    const/4 v9, 0x0

    .line 204
    move-object v3, v9

    .line 205
    :goto_3
    if-nez v3, :cond_7

    .line 206
    .line 207
    move-object v4, v9

    .line 208
    goto :goto_4

    .line 209
    :cond_7
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 210
    .line 211
    .line 212
    move-result-object v4

    .line 213
    sget v5, LY/x;->a:I

    .line 214
    .line 215
    const/4 v5, -0x1

    .line 216
    const-string v6, "\\."

    .line 217
    .line 218
    invoke-virtual {v4, v6, v5}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    .line 219
    .line 220
    .line 221
    move-result-object v4

    .line 222
    iget-object v5, v1, LV/o;->B:LV/f;

    .line 223
    .line 224
    invoke-static {v3, v4, v5}, LY/a;->b(Ljava/lang/String;[Ljava/lang/String;LV/f;)Landroid/util/Pair;

    .line 225
    .line 226
    .line 227
    move-result-object v4

    .line 228
    :goto_4
    move-object v6, v4

    .line 229
    :cond_8
    if-nez v6, :cond_9

    .line 230
    .line 231
    const/4 v3, 0x1

    .line 232
    return v3

    .line 233
    :cond_9
    iget-object v3, v6, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 234
    .line 235
    check-cast v3, Ljava/lang/Integer;

    .line 236
    .line 237
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 238
    .line 239
    .line 240
    move-result v3

    .line 241
    iget-object v4, v6, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 242
    .line 243
    check-cast v4, Ljava/lang/Integer;

    .line 244
    .line 245
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 246
    .line 247
    .line 248
    move-result v4

    .line 249
    const-string v5, "video/dolby-vision"

    .line 250
    .line 251
    invoke-virtual {v5, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 252
    .line 253
    .line 254
    move-result v5

    .line 255
    const/16 v6, 0x8

    .line 256
    .line 257
    const/4 v9, 0x2

    .line 258
    iget-object v10, v0, Lk0/o;->b:Ljava/lang/String;

    .line 259
    .line 260
    if-eqz v5, :cond_b

    .line 261
    .line 262
    const-string v5, "video/avc"

    .line 263
    .line 264
    invoke-virtual {v5, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 265
    .line 266
    .line 267
    move-result v5

    .line 268
    if-eqz v5, :cond_a

    .line 269
    .line 270
    const/16 v3, 0x8

    .line 271
    .line 272
    :goto_5
    const/4 v4, 0x0

    .line 273
    goto :goto_6

    .line 274
    :cond_a
    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 275
    .line 276
    .line 277
    move-result v5

    .line 278
    if-eqz v5, :cond_b

    .line 279
    .line 280
    const/4 v3, 0x2

    .line 281
    goto :goto_5

    .line 282
    :cond_b
    :goto_6
    iget-boolean v5, v0, Lk0/o;->i:Z

    .line 283
    .line 284
    if-nez v5, :cond_c

    .line 285
    .line 286
    const/16 v5, 0x2a

    .line 287
    .line 288
    if-eq v3, v5, :cond_c

    .line 289
    .line 290
    const/4 v5, 0x1

    .line 291
    return v5

    .line 292
    :cond_c
    iget-object v5, v0, Lk0/o;->d:Landroid/media/MediaCodecInfo$CodecCapabilities;

    .line 293
    .line 294
    if-eqz v5, :cond_d

    .line 295
    .line 296
    iget-object v11, v5, Landroid/media/MediaCodecInfo$CodecCapabilities;->profileLevels:[Landroid/media/MediaCodecInfo$CodecProfileLevel;

    .line 297
    .line 298
    if-nez v11, :cond_e

    .line 299
    .line 300
    :cond_d
    const/4 v11, 0x0

    .line 301
    new-array v12, v11, [Landroid/media/MediaCodecInfo$CodecProfileLevel;

    .line 302
    .line 303
    move-object v11, v12

    .line 304
    :cond_e
    sget v12, LY/x;->a:I

    .line 305
    .line 306
    const/16 v13, 0x17

    .line 307
    .line 308
    if-gt v12, v13, :cond_1a

    .line 309
    .line 310
    const-string v12, "video/x-vnd.on2.vp9"

    .line 311
    .line 312
    invoke-virtual {v12, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 313
    .line 314
    .line 315
    move-result v12

    .line 316
    if-eqz v12, :cond_1a

    .line 317
    .line 318
    array-length v12, v11

    .line 319
    if-nez v12, :cond_1a

    .line 320
    .line 321
    if-eqz v5, :cond_f

    .line 322
    .line 323
    invoke-virtual {v5}, Landroid/media/MediaCodecInfo$CodecCapabilities;->getVideoCapabilities()Landroid/media/MediaCodecInfo$VideoCapabilities;

    .line 324
    .line 325
    .line 326
    move-result-object v5

    .line 327
    if-eqz v5, :cond_f

    .line 328
    .line 329
    invoke-virtual {v5}, Landroid/media/MediaCodecInfo$VideoCapabilities;->getBitrateRange()Landroid/util/Range;

    .line 330
    .line 331
    .line 332
    move-result-object v5

    .line 333
    invoke-virtual {v5}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    .line 334
    .line 335
    .line 336
    move-result-object v5

    .line 337
    check-cast v5, Ljava/lang/Integer;

    .line 338
    .line 339
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 340
    .line 341
    .line 342
    move-result v5

    .line 343
    goto :goto_7

    .line 344
    :cond_f
    const/4 v5, 0x0

    .line 345
    :goto_7
    const v11, 0xaba9500

    .line 346
    .line 347
    .line 348
    if-lt v5, v11, :cond_10

    .line 349
    .line 350
    const/16 v2, 0x400

    .line 351
    .line 352
    goto :goto_8

    .line 353
    :cond_10
    const v11, 0x7270e00

    .line 354
    .line 355
    .line 356
    if-lt v5, v11, :cond_11

    .line 357
    .line 358
    const/16 v2, 0x200

    .line 359
    .line 360
    goto :goto_8

    .line 361
    :cond_11
    const v11, 0x3938700

    .line 362
    .line 363
    .line 364
    if-lt v5, v11, :cond_12

    .line 365
    .line 366
    const/16 v2, 0x100

    .line 367
    .line 368
    goto :goto_8

    .line 369
    :cond_12
    const v11, 0x1c9c380

    .line 370
    .line 371
    .line 372
    if-lt v5, v11, :cond_13

    .line 373
    .line 374
    const/16 v2, 0x80

    .line 375
    .line 376
    goto :goto_8

    .line 377
    :cond_13
    const v11, 0x112a880

    .line 378
    .line 379
    .line 380
    if-lt v5, v11, :cond_14

    .line 381
    .line 382
    const/16 v2, 0x40

    .line 383
    .line 384
    goto :goto_8

    .line 385
    :cond_14
    const v11, 0xb71b00

    .line 386
    .line 387
    .line 388
    if-lt v5, v11, :cond_15

    .line 389
    .line 390
    const/16 v2, 0x20

    .line 391
    .line 392
    goto :goto_8

    .line 393
    :cond_15
    const v11, 0x6ddd00

    .line 394
    .line 395
    .line 396
    if-lt v5, v11, :cond_16

    .line 397
    .line 398
    const/16 v2, 0x10

    .line 399
    .line 400
    goto :goto_8

    .line 401
    :cond_16
    const v11, 0x36ee80

    .line 402
    .line 403
    .line 404
    if-lt v5, v11, :cond_17

    .line 405
    .line 406
    const/16 v2, 0x8

    .line 407
    .line 408
    goto :goto_8

    .line 409
    :cond_17
    const v6, 0x1b7740

    .line 410
    .line 411
    .line 412
    if-lt v5, v6, :cond_18

    .line 413
    .line 414
    goto :goto_8

    .line 415
    :cond_18
    const v2, 0xc3500

    .line 416
    .line 417
    .line 418
    if-lt v5, v2, :cond_19

    .line 419
    .line 420
    const/4 v2, 0x2

    .line 421
    goto :goto_8

    .line 422
    :cond_19
    const/4 v2, 0x1

    .line 423
    :goto_8
    new-instance v5, Landroid/media/MediaCodecInfo$CodecProfileLevel;

    .line 424
    .line 425
    invoke-direct {v5}, Landroid/media/MediaCodecInfo$CodecProfileLevel;-><init>()V

    .line 426
    .line 427
    .line 428
    const/4 v6, 0x1

    .line 429
    iput v6, v5, Landroid/media/MediaCodecInfo$CodecProfileLevel;->profile:I

    .line 430
    .line 431
    iput v2, v5, Landroid/media/MediaCodecInfo$CodecProfileLevel;->level:I

    .line 432
    .line 433
    new-array v11, v6, [Landroid/media/MediaCodecInfo$CodecProfileLevel;

    .line 434
    .line 435
    const/4 v2, 0x0

    .line 436
    aput-object v5, v11, v2

    .line 437
    .line 438
    :cond_1a
    array-length v2, v11

    .line 439
    const/4 v5, 0x0

    .line 440
    :goto_9
    if-ge v5, v2, :cond_1e

    .line 441
    .line 442
    aget-object v6, v11, v5

    .line 443
    .line 444
    iget v12, v6, Landroid/media/MediaCodecInfo$CodecProfileLevel;->profile:I

    .line 445
    .line 446
    if-ne v12, v3, :cond_1b

    .line 447
    .line 448
    iget v6, v6, Landroid/media/MediaCodecInfo$CodecProfileLevel;->level:I

    .line 449
    .line 450
    if-ge v6, v4, :cond_1c

    .line 451
    .line 452
    if-nez p2, :cond_1b

    .line 453
    .line 454
    goto :goto_b

    .line 455
    :cond_1b
    :goto_a
    const/4 v6, 0x1

    .line 456
    goto :goto_c

    .line 457
    :cond_1c
    :goto_b
    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 458
    .line 459
    .line 460
    move-result v6

    .line 461
    if-eqz v6, :cond_1d

    .line 462
    .line 463
    if-ne v9, v3, :cond_1d

    .line 464
    .line 465
    sget-object v6, LY/x;->b:Ljava/lang/String;

    .line 466
    .line 467
    const-string v12, "sailfish"

    .line 468
    .line 469
    invoke-virtual {v12, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 470
    .line 471
    .line 472
    move-result v12

    .line 473
    if-nez v12, :cond_1b

    .line 474
    .line 475
    const-string v12, "marlin"

    .line 476
    .line 477
    invoke-virtual {v12, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 478
    .line 479
    .line 480
    move-result v6

    .line 481
    if-eqz v6, :cond_1d

    .line 482
    .line 483
    goto :goto_a

    .line 484
    :cond_1d
    const/4 v6, 0x1

    .line 485
    return v6

    .line 486
    :goto_c
    add-int/2addr v5, v6

    .line 487
    goto :goto_9

    .line 488
    :cond_1e
    new-instance v2, Ljava/lang/StringBuilder;

    .line 489
    .line 490
    const-string v3, "codec.profileLevel, "

    .line 491
    .line 492
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 493
    .line 494
    .line 495
    iget-object v1, v1, LV/o;->k:Ljava/lang/String;

    .line 496
    .line 497
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 498
    .line 499
    .line 500
    const-string v1, ", "

    .line 501
    .line 502
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 503
    .line 504
    .line 505
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 506
    .line 507
    .line 508
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 509
    .line 510
    .line 511
    move-result-object v1

    .line 512
    invoke-virtual {v0, v1}, Lk0/o;->g(Ljava/lang/String;)V

    .line 513
    .line 514
    .line 515
    const/4 v1, 0x0

    .line 516
    return v1
.end method

.method public final d(LV/o;)Z
    .locals 7

    .line 1
    iget-object v0, p1, LV/o;->n:Ljava/lang/String;

    .line 2
    .line 3
    iget-object v1, p0, Lk0/o;->b:Ljava/lang/String;

    .line 4
    .line 5
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    const/4 v2, 0x1

    .line 10
    const/4 v3, 0x0

    .line 11
    if-nez v0, :cond_1

    .line 12
    .line 13
    invoke-static {p1}, Lk0/y;->b(LV/o;)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    if-eqz v0, :cond_0

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    const/4 v0, 0x0

    .line 25
    goto :goto_1

    .line 26
    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 27
    :goto_1
    if-nez v0, :cond_2

    .line 28
    .line 29
    return v3

    .line 30
    :cond_2
    invoke-virtual {p0, p1, v2}, Lk0/o;->c(LV/o;Z)Z

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    if-nez v0, :cond_3

    .line 35
    .line 36
    return v3

    .line 37
    :cond_3
    iget-boolean v0, p0, Lk0/o;->i:Z

    .line 38
    .line 39
    if-eqz v0, :cond_6

    .line 40
    .line 41
    iget v0, p1, LV/o;->u:I

    .line 42
    .line 43
    if-lez v0, :cond_5

    .line 44
    .line 45
    iget v1, p1, LV/o;->v:I

    .line 46
    .line 47
    if-gtz v1, :cond_4

    .line 48
    .line 49
    goto :goto_2

    .line 50
    :cond_4
    iget p1, p1, LV/o;->w:F

    .line 51
    .line 52
    float-to-double v2, p1

    .line 53
    invoke-virtual {p0, v0, v1, v2, v3}, Lk0/o;->f(IID)Z

    .line 54
    .line 55
    .line 56
    move-result p1

    .line 57
    return p1

    .line 58
    :cond_5
    :goto_2
    return v2

    .line 59
    :cond_6
    iget-object v0, p0, Lk0/o;->d:Landroid/media/MediaCodecInfo$CodecCapabilities;

    .line 60
    .line 61
    const/4 v4, -0x1

    .line 62
    iget v5, p1, LV/o;->D:I

    .line 63
    .line 64
    if-eq v5, v4, :cond_9

    .line 65
    .line 66
    if-nez v0, :cond_7

    .line 67
    .line 68
    const-string p1, "sampleRate.caps"

    .line 69
    .line 70
    invoke-virtual {p0, p1}, Lk0/o;->g(Ljava/lang/String;)V

    .line 71
    .line 72
    .line 73
    goto/16 :goto_5

    .line 74
    .line 75
    :cond_7
    invoke-virtual {v0}, Landroid/media/MediaCodecInfo$CodecCapabilities;->getAudioCapabilities()Landroid/media/MediaCodecInfo$AudioCapabilities;

    .line 76
    .line 77
    .line 78
    move-result-object v6

    .line 79
    if-nez v6, :cond_8

    .line 80
    .line 81
    const-string p1, "sampleRate.aCaps"

    .line 82
    .line 83
    invoke-virtual {p0, p1}, Lk0/o;->g(Ljava/lang/String;)V

    .line 84
    .line 85
    .line 86
    goto/16 :goto_5

    .line 87
    .line 88
    :cond_8
    invoke-virtual {v6, v5}, Landroid/media/MediaCodecInfo$AudioCapabilities;->isSampleRateSupported(I)Z

    .line 89
    .line 90
    .line 91
    move-result v6

    .line 92
    if-nez v6, :cond_9

    .line 93
    .line 94
    new-instance p1, Ljava/lang/StringBuilder;

    .line 95
    .line 96
    const-string v0, "sampleRate.support, "

    .line 97
    .line 98
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 99
    .line 100
    .line 101
    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 102
    .line 103
    .line 104
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 105
    .line 106
    .line 107
    move-result-object p1

    .line 108
    invoke-virtual {p0, p1}, Lk0/o;->g(Ljava/lang/String;)V

    .line 109
    .line 110
    .line 111
    goto/16 :goto_5

    .line 112
    .line 113
    :cond_9
    iget p1, p1, LV/o;->C:I

    .line 114
    .line 115
    if-eq p1, v4, :cond_11

    .line 116
    .line 117
    if-nez v0, :cond_a

    .line 118
    .line 119
    const-string p1, "channelCount.caps"

    .line 120
    .line 121
    invoke-virtual {p0, p1}, Lk0/o;->g(Ljava/lang/String;)V

    .line 122
    .line 123
    .line 124
    goto/16 :goto_5

    .line 125
    .line 126
    :cond_a
    invoke-virtual {v0}, Landroid/media/MediaCodecInfo$CodecCapabilities;->getAudioCapabilities()Landroid/media/MediaCodecInfo$AudioCapabilities;

    .line 127
    .line 128
    .line 129
    move-result-object v0

    .line 130
    if-nez v0, :cond_b

    .line 131
    .line 132
    const-string p1, "channelCount.aCaps"

    .line 133
    .line 134
    invoke-virtual {p0, p1}, Lk0/o;->g(Ljava/lang/String;)V

    .line 135
    .line 136
    .line 137
    goto/16 :goto_5

    .line 138
    .line 139
    :cond_b
    invoke-virtual {v0}, Landroid/media/MediaCodecInfo$AudioCapabilities;->getMaxInputChannelCount()I

    .line 140
    .line 141
    .line 142
    move-result v0

    .line 143
    if-gt v0, v2, :cond_10

    .line 144
    .line 145
    sget v4, LY/x;->a:I

    .line 146
    .line 147
    const/16 v5, 0x1a

    .line 148
    .line 149
    if-lt v4, v5, :cond_c

    .line 150
    .line 151
    if-lez v0, :cond_c

    .line 152
    .line 153
    goto/16 :goto_4

    .line 154
    .line 155
    :cond_c
    const-string v4, "audio/mpeg"

    .line 156
    .line 157
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 158
    .line 159
    .line 160
    move-result v4

    .line 161
    if-nez v4, :cond_10

    .line 162
    .line 163
    const-string v4, "audio/3gpp"

    .line 164
    .line 165
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 166
    .line 167
    .line 168
    move-result v4

    .line 169
    if-nez v4, :cond_10

    .line 170
    .line 171
    const-string v4, "audio/amr-wb"

    .line 172
    .line 173
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 174
    .line 175
    .line 176
    move-result v4

    .line 177
    if-nez v4, :cond_10

    .line 178
    .line 179
    const-string v4, "audio/mp4a-latm"

    .line 180
    .line 181
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 182
    .line 183
    .line 184
    move-result v4

    .line 185
    if-nez v4, :cond_10

    .line 186
    .line 187
    const-string v4, "audio/vorbis"

    .line 188
    .line 189
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 190
    .line 191
    .line 192
    move-result v4

    .line 193
    if-nez v4, :cond_10

    .line 194
    .line 195
    const-string v4, "audio/opus"

    .line 196
    .line 197
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 198
    .line 199
    .line 200
    move-result v4

    .line 201
    if-nez v4, :cond_10

    .line 202
    .line 203
    const-string v4, "audio/raw"

    .line 204
    .line 205
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 206
    .line 207
    .line 208
    move-result v4

    .line 209
    if-nez v4, :cond_10

    .line 210
    .line 211
    const-string v4, "audio/flac"

    .line 212
    .line 213
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 214
    .line 215
    .line 216
    move-result v4

    .line 217
    if-nez v4, :cond_10

    .line 218
    .line 219
    const-string v4, "audio/g711-alaw"

    .line 220
    .line 221
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 222
    .line 223
    .line 224
    move-result v4

    .line 225
    if-nez v4, :cond_10

    .line 226
    .line 227
    const-string v4, "audio/g711-mlaw"

    .line 228
    .line 229
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 230
    .line 231
    .line 232
    move-result v4

    .line 233
    if-nez v4, :cond_10

    .line 234
    .line 235
    const-string v4, "audio/gsm"

    .line 236
    .line 237
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 238
    .line 239
    .line 240
    move-result v4

    .line 241
    if-eqz v4, :cond_d

    .line 242
    .line 243
    goto :goto_4

    .line 244
    :cond_d
    const-string v4, "audio/ac3"

    .line 245
    .line 246
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 247
    .line 248
    .line 249
    move-result v4

    .line 250
    if-eqz v4, :cond_e

    .line 251
    .line 252
    const/4 v1, 0x6

    .line 253
    goto :goto_3

    .line 254
    :cond_e
    const-string v4, "audio/eac3"

    .line 255
    .line 256
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 257
    .line 258
    .line 259
    move-result v1

    .line 260
    if-eqz v1, :cond_f

    .line 261
    .line 262
    const/16 v1, 0x10

    .line 263
    .line 264
    goto :goto_3

    .line 265
    :cond_f
    const/16 v1, 0x1e

    .line 266
    .line 267
    :goto_3
    new-instance v4, Ljava/lang/StringBuilder;

    .line 268
    .line 269
    const-string v5, "AssumedMaxChannelAdjustment: "

    .line 270
    .line 271
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 272
    .line 273
    .line 274
    iget-object v5, p0, Lk0/o;->a:Ljava/lang/String;

    .line 275
    .line 276
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 277
    .line 278
    .line 279
    const-string v5, ", ["

    .line 280
    .line 281
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 282
    .line 283
    .line 284
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 285
    .line 286
    .line 287
    const-string v0, " to "

    .line 288
    .line 289
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 290
    .line 291
    .line 292
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 293
    .line 294
    .line 295
    const-string v0, "]"

    .line 296
    .line 297
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 298
    .line 299
    .line 300
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 301
    .line 302
    .line 303
    move-result-object v0

    .line 304
    const-string v4, "MediaCodecInfo"

    .line 305
    .line 306
    invoke-static {v4, v0}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V

    .line 307
    .line 308
    .line 309
    move v0, v1

    .line 310
    :cond_10
    :goto_4
    if-ge v0, p1, :cond_11

    .line 311
    .line 312
    new-instance v0, Ljava/lang/StringBuilder;

    .line 313
    .line 314
    const-string v1, "channelCount.support, "

    .line 315
    .line 316
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 317
    .line 318
    .line 319
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 320
    .line 321
    .line 322
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 323
    .line 324
    .line 325
    move-result-object p1

    .line 326
    invoke-virtual {p0, p1}, Lk0/o;->g(Ljava/lang/String;)V

    .line 327
    .line 328
    .line 329
    :goto_5
    const/4 v2, 0x0

    .line 330
    :cond_11
    return v2
.end method

.method public final e(LV/o;)Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lk0/o;->i:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-boolean p1, p0, Lk0/o;->e:Z

    .line 6
    .line 7
    return p1

    .line 8
    :cond_0
    invoke-static {p1}, Lk0/y;->d(LV/o;)Landroid/util/Pair;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    if-eqz p1, :cond_1

    .line 13
    .line 14
    iget-object p1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast p1, Ljava/lang/Integer;

    .line 17
    .line 18
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 19
    .line 20
    .line 21
    move-result p1

    .line 22
    const/16 v0, 0x2a

    .line 23
    .line 24
    if-ne p1, v0, :cond_1

    .line 25
    .line 26
    const/4 p1, 0x1

    .line 27
    goto :goto_0

    .line 28
    :cond_1
    const/4 p1, 0x0

    .line 29
    :goto_0
    return p1
.end method

.method public final f(IID)Z
    .locals 11

    .line 1
    const/4 v0, 0x0

    .line 2
    iget-object v1, p0, Lk0/o;->d:Landroid/media/MediaCodecInfo$CodecCapabilities;

    .line 3
    .line 4
    if-nez v1, :cond_0

    .line 5
    .line 6
    const-string p1, "sizeAndRate.caps"

    .line 7
    .line 8
    invoke-virtual {p0, p1}, Lk0/o;->g(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    return v0

    .line 12
    :cond_0
    invoke-virtual {v1}, Landroid/media/MediaCodecInfo$CodecCapabilities;->getVideoCapabilities()Landroid/media/MediaCodecInfo$VideoCapabilities;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    if-nez v1, :cond_1

    .line 17
    .line 18
    const-string p1, "sizeAndRate.vCaps"

    .line 19
    .line 20
    invoke-virtual {p0, p1}, Lk0/o;->g(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    return v0

    .line 24
    :cond_1
    sget v2, LY/x;->a:I

    .line 25
    .line 26
    const/4 v3, 0x1

    .line 27
    const/16 v4, 0x1d

    .line 28
    .line 29
    const-string v5, "@"

    .line 30
    .line 31
    const-string v6, "x"

    .line 32
    .line 33
    if-lt v2, v4, :cond_e

    .line 34
    .line 35
    const/4 v7, 0x2

    .line 36
    if-lt v2, v4, :cond_b

    .line 37
    .line 38
    sget-object v4, Li/a;->a:Ljava/lang/Boolean;

    .line 39
    .line 40
    if-eqz v4, :cond_2

    .line 41
    .line 42
    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    .line 43
    .line 44
    .line 45
    move-result v4

    .line 46
    if-eqz v4, :cond_2

    .line 47
    .line 48
    goto :goto_4

    .line 49
    :cond_2
    invoke-static {v1}, LE/l0;->j(Landroid/media/MediaCodecInfo$VideoCapabilities;)Ljava/util/List;

    .line 50
    .line 51
    .line 52
    move-result-object v4

    .line 53
    if-eqz v4, :cond_b

    .line 54
    .line 55
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    .line 56
    .line 57
    .line 58
    move-result v8

    .line 59
    if-eqz v8, :cond_3

    .line 60
    .line 61
    goto :goto_4

    .line 62
    :cond_3
    invoke-static {}, LE/l0;->k()V

    .line 63
    .line 64
    .line 65
    double-to-int v8, p3

    .line 66
    invoke-static {p1, p2, v8}, LE/l0;->b(III)Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;

    .line 67
    .line 68
    .line 69
    move-result-object v8

    .line 70
    const/4 v9, 0x0

    .line 71
    :goto_0
    invoke-interface {v4}, Ljava/util/List;->size()I

    .line 72
    .line 73
    .line 74
    move-result v10

    .line 75
    if-ge v9, v10, :cond_5

    .line 76
    .line 77
    invoke-interface {v4, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object v10

    .line 81
    invoke-static {v10}, LE/l0;->c(Ljava/lang/Object;)Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;

    .line 82
    .line 83
    .line 84
    move-result-object v10

    .line 85
    invoke-static {v10, v8}, LE/l0;->w(Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;Landroid/media/MediaCodecInfo$VideoCapabilities$PerformancePoint;)Z

    .line 86
    .line 87
    .line 88
    move-result v10

    .line 89
    if-eqz v10, :cond_4

    .line 90
    .line 91
    const/4 v4, 0x2

    .line 92
    goto :goto_1

    .line 93
    :cond_4
    add-int/lit8 v9, v9, 0x1

    .line 94
    .line 95
    goto :goto_0

    .line 96
    :cond_5
    const/4 v4, 0x1

    .line 97
    :goto_1
    if-ne v4, v3, :cond_c

    .line 98
    .line 99
    sget-object v8, Li/a;->a:Ljava/lang/Boolean;

    .line 100
    .line 101
    if-nez v8, :cond_c

    .line 102
    .line 103
    const/16 v8, 0x23

    .line 104
    .line 105
    if-lt v2, v8, :cond_7

    .line 106
    .line 107
    :cond_6
    const/4 v2, 0x0

    .line 108
    goto :goto_3

    .line 109
    :cond_7
    invoke-static {v0}, Lk0/p;->k(Z)I

    .line 110
    .line 111
    .line 112
    move-result v2

    .line 113
    invoke-static {v3}, Lk0/p;->k(Z)I

    .line 114
    .line 115
    .line 116
    move-result v8

    .line 117
    if-nez v2, :cond_9

    .line 118
    .line 119
    :cond_8
    :goto_2
    const/4 v2, 0x1

    .line 120
    goto :goto_3

    .line 121
    :cond_9
    if-nez v8, :cond_a

    .line 122
    .line 123
    if-eq v2, v7, :cond_6

    .line 124
    .line 125
    goto :goto_2

    .line 126
    :cond_a
    if-ne v2, v7, :cond_8

    .line 127
    .line 128
    if-eq v8, v7, :cond_6

    .line 129
    .line 130
    goto :goto_2

    .line 131
    :goto_3
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 132
    .line 133
    .line 134
    move-result-object v8

    .line 135
    sput-object v8, Li/a;->a:Ljava/lang/Boolean;

    .line 136
    .line 137
    if-eqz v2, :cond_c

    .line 138
    .line 139
    :cond_b
    :goto_4
    const/4 v4, 0x0

    .line 140
    :cond_c
    if-ne v4, v7, :cond_d

    .line 141
    .line 142
    return v3

    .line 143
    :cond_d
    if-ne v4, v3, :cond_e

    .line 144
    .line 145
    new-instance v1, Ljava/lang/StringBuilder;

    .line 146
    .line 147
    const-string v2, "sizeAndRate.cover, "

    .line 148
    .line 149
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 150
    .line 151
    .line 152
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 153
    .line 154
    .line 155
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 156
    .line 157
    .line 158
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 159
    .line 160
    .line 161
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 162
    .line 163
    .line 164
    invoke-virtual {v1, p3, p4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    .line 165
    .line 166
    .line 167
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 168
    .line 169
    .line 170
    move-result-object p1

    .line 171
    invoke-virtual {p0, p1}, Lk0/o;->g(Ljava/lang/String;)V

    .line 172
    .line 173
    .line 174
    return v0

    .line 175
    :cond_e
    invoke-static {v1, p1, p2, p3, p4}, Lk0/o;->a(Landroid/media/MediaCodecInfo$VideoCapabilities;IID)Z

    .line 176
    .line 177
    .line 178
    move-result v2

    .line 179
    if-nez v2, :cond_12

    .line 180
    .line 181
    if-ge p1, p2, :cond_11

    .line 182
    .line 183
    const-string v2, "OMX.MTK.VIDEO.DECODER.HEVC"

    .line 184
    .line 185
    iget-object v4, p0, Lk0/o;->a:Ljava/lang/String;

    .line 186
    .line 187
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 188
    .line 189
    .line 190
    move-result v2

    .line 191
    if-eqz v2, :cond_f

    .line 192
    .line 193
    const-string v2, "mcv5a"

    .line 194
    .line 195
    sget-object v7, LY/x;->b:Ljava/lang/String;

    .line 196
    .line 197
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 198
    .line 199
    .line 200
    move-result v2

    .line 201
    if-eqz v2, :cond_f

    .line 202
    .line 203
    goto :goto_5

    .line 204
    :cond_f
    invoke-static {v1, p2, p1, p3, p4}, Lk0/o;->a(Landroid/media/MediaCodecInfo$VideoCapabilities;IID)Z

    .line 205
    .line 206
    .line 207
    move-result v1

    .line 208
    if-nez v1, :cond_10

    .line 209
    .line 210
    goto :goto_5

    .line 211
    :cond_10
    new-instance v0, Ljava/lang/StringBuilder;

    .line 212
    .line 213
    const-string v1, "sizeAndRate.rotated, "

    .line 214
    .line 215
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 216
    .line 217
    .line 218
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 219
    .line 220
    .line 221
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 222
    .line 223
    .line 224
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 225
    .line 226
    .line 227
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 228
    .line 229
    .line 230
    invoke-virtual {v0, p3, p4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    .line 231
    .line 232
    .line 233
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 234
    .line 235
    .line 236
    move-result-object p1

    .line 237
    new-instance p2, Ljava/lang/StringBuilder;

    .line 238
    .line 239
    const-string p3, "AssumedSupport ["

    .line 240
    .line 241
    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 242
    .line 243
    .line 244
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 245
    .line 246
    .line 247
    const-string p1, "] ["

    .line 248
    .line 249
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 250
    .line 251
    .line 252
    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 253
    .line 254
    .line 255
    const-string p3, ", "

    .line 256
    .line 257
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 258
    .line 259
    .line 260
    iget-object p3, p0, Lk0/o;->b:Ljava/lang/String;

    .line 261
    .line 262
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 263
    .line 264
    .line 265
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 266
    .line 267
    .line 268
    sget-object p1, LY/x;->e:Ljava/lang/String;

    .line 269
    .line 270
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 271
    .line 272
    .line 273
    const-string p1, "]"

    .line 274
    .line 275
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 276
    .line 277
    .line 278
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 279
    .line 280
    .line 281
    move-result-object p1

    .line 282
    const-string p2, "MediaCodecInfo"

    .line 283
    .line 284
    invoke-static {p2, p1}, LY/l;->m(Ljava/lang/String;Ljava/lang/String;)V

    .line 285
    .line 286
    .line 287
    goto :goto_6

    .line 288
    :cond_11
    :goto_5
    new-instance v1, Ljava/lang/StringBuilder;

    .line 289
    .line 290
    const-string v2, "sizeAndRate.support, "

    .line 291
    .line 292
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 293
    .line 294
    .line 295
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 296
    .line 297
    .line 298
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 299
    .line 300
    .line 301
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 302
    .line 303
    .line 304
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 305
    .line 306
    .line 307
    invoke-virtual {v1, p3, p4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    .line 308
    .line 309
    .line 310
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 311
    .line 312
    .line 313
    move-result-object p1

    .line 314
    invoke-virtual {p0, p1}, Lk0/o;->g(Ljava/lang/String;)V

    .line 315
    .line 316
    .line 317
    return v0

    .line 318
    :cond_12
    :goto_6
    return v3
.end method

.method public final g(Ljava/lang/String;)V
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "NoSupport ["

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9
    .line 10
    .line 11
    const-string p1, "] ["

    .line 12
    .line 13
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 14
    .line 15
    .line 16
    iget-object v1, p0, Lk0/o;->a:Ljava/lang/String;

    .line 17
    .line 18
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 19
    .line 20
    .line 21
    const-string v1, ", "

    .line 22
    .line 23
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    .line 25
    .line 26
    iget-object v1, p0, Lk0/o;->b:Ljava/lang/String;

    .line 27
    .line 28
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 29
    .line 30
    .line 31
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 32
    .line 33
    .line 34
    sget-object p1, LY/x;->e:Ljava/lang/String;

    .line 35
    .line 36
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 37
    .line 38
    .line 39
    const-string p1, "]"

    .line 40
    .line 41
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 42
    .line 43
    .line 44
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object p1

    .line 48
    const-string v0, "MediaCodecInfo"

    .line 49
    .line 50
    invoke-static {v0, p1}, LY/l;->m(Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lk0/o;->a:Ljava/lang/String;

    .line 2
    .line 3
    return-object v0
.end method
