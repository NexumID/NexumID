.class public abstract Lk0/y;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Ljava/util/HashMap;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lk0/y;->a:Ljava/util/HashMap;

    .line 7
    .line 8
    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/util/ArrayList;)V
    .locals 10

    .line 1
    const-string v0, "audio/raw"

    .line 2
    .line 3
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    const/4 v0, 0x1

    .line 8
    const/4 v1, 0x0

    .line 9
    if-eqz p0, :cond_1

    .line 10
    .line 11
    sget p0, LY/x;->a:I

    .line 12
    .line 13
    const/16 v2, 0x1a

    .line 14
    .line 15
    if-ge p0, v2, :cond_0

    .line 16
    .line 17
    sget-object p0, LY/x;->b:Ljava/lang/String;

    .line 18
    .line 19
    const-string v2, "R9"

    .line 20
    .line 21
    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result p0

    .line 25
    if-eqz p0, :cond_0

    .line 26
    .line 27
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 28
    .line 29
    .line 30
    move-result p0

    .line 31
    if-ne p0, v0, :cond_0

    .line 32
    .line 33
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    check-cast p0, Lk0/o;

    .line 38
    .line 39
    iget-object p0, p0, Lk0/o;->a:Ljava/lang/String;

    .line 40
    .line 41
    const-string v2, "OMX.MTK.AUDIO.DECODER.RAW"

    .line 42
    .line 43
    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 44
    .line 45
    .line 46
    move-result p0

    .line 47
    if-eqz p0, :cond_0

    .line 48
    .line 49
    const/4 v7, 0x1

    .line 50
    const/4 v8, 0x0

    .line 51
    const-string v2, "OMX.google.raw.decoder"

    .line 52
    .line 53
    const-string v3, "audio/raw"

    .line 54
    .line 55
    const-string v4, "audio/raw"

    .line 56
    .line 57
    const/4 v5, 0x0

    .line 58
    const/4 v6, 0x0

    .line 59
    const/4 v9, 0x0

    .line 60
    invoke-static/range {v2 .. v9}, Lk0/o;->h(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/media/MediaCodecInfo$CodecCapabilities;ZZZZ)Lk0/o;

    .line 61
    .line 62
    .line 63
    move-result-object p0

    .line 64
    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 65
    .line 66
    .line 67
    :cond_0
    new-instance p0, Lk0/j;

    .line 68
    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    .line 71
    .line 72
    new-instance v2, LP1/a;

    .line 73
    .line 74
    const/4 v3, 0x1

    .line 75
    invoke-direct {v2, v3, p0}, LP1/a;-><init>(ILjava/lang/Object;)V

    .line 76
    .line 77
    .line 78
    invoke-static {p1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 79
    .line 80
    .line 81
    :cond_1
    sget p0, LY/x;->a:I

    .line 82
    .line 83
    const/16 v2, 0x20

    .line 84
    .line 85
    if-ge p0, v2, :cond_2

    .line 86
    .line 87
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 88
    .line 89
    .line 90
    move-result p0

    .line 91
    if-le p0, v0, :cond_2

    .line 92
    .line 93
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 94
    .line 95
    .line 96
    move-result-object p0

    .line 97
    check-cast p0, Lk0/o;

    .line 98
    .line 99
    iget-object p0, p0, Lk0/o;->a:Ljava/lang/String;

    .line 100
    .line 101
    const-string v0, "OMX.qti.audio.decoder.flac"

    .line 102
    .line 103
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 104
    .line 105
    .line 106
    move-result p0

    .line 107
    if-eqz p0, :cond_2

    .line 108
    .line 109
    invoke-interface {p1, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 110
    .line 111
    .line 112
    move-result-object p0

    .line 113
    check-cast p0, Lk0/o;

    .line 114
    .line 115
    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 116
    .line 117
    .line 118
    :cond_2
    return-void
.end method

.method public static b(LV/o;)Ljava/lang/String;
    .locals 3

    .line 1
    iget-object v0, p0, LV/o;->n:Ljava/lang/String;

    .line 2
    .line 3
    const-string v1, "audio/eac3-joc"

    .line 4
    .line 5
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    const-string p0, "audio/eac3"

    .line 12
    .line 13
    return-object p0

    .line 14
    :cond_0
    const-string v0, "video/dolby-vision"

    .line 15
    .line 16
    iget-object v1, p0, LV/o;->n:Ljava/lang/String;

    .line 17
    .line 18
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 19
    .line 20
    .line 21
    move-result v0

    .line 22
    const-string v2, "video/hevc"

    .line 23
    .line 24
    if-eqz v0, :cond_4

    .line 25
    .line 26
    invoke-static {p0}, Lk0/y;->d(LV/o;)Landroid/util/Pair;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    if-eqz p0, :cond_4

    .line 31
    .line 32
    iget-object p0, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 33
    .line 34
    check-cast p0, Ljava/lang/Integer;

    .line 35
    .line 36
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 37
    .line 38
    .line 39
    move-result p0

    .line 40
    const/16 v0, 0x10

    .line 41
    .line 42
    if-eq p0, v0, :cond_3

    .line 43
    .line 44
    const/16 v0, 0x100

    .line 45
    .line 46
    if-ne p0, v0, :cond_1

    .line 47
    .line 48
    goto :goto_0

    .line 49
    :cond_1
    const/16 v0, 0x200

    .line 50
    .line 51
    if-ne p0, v0, :cond_2

    .line 52
    .line 53
    const-string p0, "video/avc"

    .line 54
    .line 55
    return-object p0

    .line 56
    :cond_2
    const/16 v0, 0x400

    .line 57
    .line 58
    if-ne p0, v0, :cond_4

    .line 59
    .line 60
    const-string p0, "video/av01"

    .line 61
    .line 62
    return-object p0

    .line 63
    :cond_3
    :goto_0
    return-object v2

    .line 64
    :cond_4
    const-string p0, "video/mv-hevc"

    .line 65
    .line 66
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 67
    .line 68
    .line 69
    move-result p0

    .line 70
    if-eqz p0, :cond_5

    .line 71
    .line 72
    return-object v2

    .line 73
    :cond_5
    const/4 p0, 0x0

    .line 74
    return-object p0
.end method

.method public static c(Landroid/media/MediaCodecInfo;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 1
    invoke-virtual {p0}, Landroid/media/MediaCodecInfo;->getSupportedTypes()[Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    array-length v0, p0

    .line 6
    const/4 v1, 0x0

    .line 7
    :goto_0
    if-ge v1, v0, :cond_1

    .line 8
    .line 9
    aget-object v2, p0, v1

    .line 10
    .line 11
    invoke-virtual {v2, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 12
    .line 13
    .line 14
    move-result v3

    .line 15
    if-eqz v3, :cond_0

    .line 16
    .line 17
    return-object v2

    .line 18
    :cond_0
    add-int/lit8 v1, v1, 0x1

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_1
    const-string p0, "video/dolby-vision"

    .line 22
    .line 23
    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 24
    .line 25
    .line 26
    move-result p0

    .line 27
    if-eqz p0, :cond_4

    .line 28
    .line 29
    const-string p0, "OMX.MS.HEVCDV.Decoder"

    .line 30
    .line 31
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 32
    .line 33
    .line 34
    move-result p0

    .line 35
    if-eqz p0, :cond_2

    .line 36
    .line 37
    const-string p0, "video/hevcdv"

    .line 38
    .line 39
    return-object p0

    .line 40
    :cond_2
    const-string p0, "OMX.RTK.video.decoder"

    .line 41
    .line 42
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 43
    .line 44
    .line 45
    move-result p0

    .line 46
    if-nez p0, :cond_3

    .line 47
    .line 48
    const-string p0, "OMX.realtek.video.decoder.tunneled"

    .line 49
    .line 50
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 51
    .line 52
    .line 53
    move-result p0

    .line 54
    if-eqz p0, :cond_8

    .line 55
    .line 56
    :cond_3
    const-string p0, "video/dv_hevc"

    .line 57
    .line 58
    return-object p0

    .line 59
    :cond_4
    const-string p0, "video/mv-hevc"

    .line 60
    .line 61
    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 62
    .line 63
    .line 64
    move-result p0

    .line 65
    if-eqz p0, :cond_5

    .line 66
    .line 67
    const-string p0, "c2.qti.mvhevc.decoder"

    .line 68
    .line 69
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 70
    .line 71
    .line 72
    move-result p0

    .line 73
    if-eqz p0, :cond_8

    .line 74
    .line 75
    const-string p0, "video/x-mvhevc"

    .line 76
    .line 77
    return-object p0

    .line 78
    :cond_5
    const-string p0, "audio/alac"

    .line 79
    .line 80
    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 81
    .line 82
    .line 83
    move-result p0

    .line 84
    if-eqz p0, :cond_6

    .line 85
    .line 86
    const-string p0, "OMX.lge.alac.decoder"

    .line 87
    .line 88
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 89
    .line 90
    .line 91
    move-result p0

    .line 92
    if-eqz p0, :cond_6

    .line 93
    .line 94
    const-string p0, "audio/x-lg-alac"

    .line 95
    .line 96
    return-object p0

    .line 97
    :cond_6
    const-string p0, "audio/flac"

    .line 98
    .line 99
    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 100
    .line 101
    .line 102
    move-result p0

    .line 103
    if-eqz p0, :cond_7

    .line 104
    .line 105
    const-string p0, "OMX.lge.flac.decoder"

    .line 106
    .line 107
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 108
    .line 109
    .line 110
    move-result p0

    .line 111
    if-eqz p0, :cond_7

    .line 112
    .line 113
    const-string p0, "audio/x-lg-flac"

    .line 114
    .line 115
    return-object p0

    .line 116
    :cond_7
    const-string p0, "audio/ac3"

    .line 117
    .line 118
    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 119
    .line 120
    .line 121
    move-result p0

    .line 122
    if-eqz p0, :cond_8

    .line 123
    .line 124
    const-string p0, "OMX.lge.ac3.decoder"

    .line 125
    .line 126
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 127
    .line 128
    .line 129
    move-result p0

    .line 130
    if-eqz p0, :cond_8

    .line 131
    .line 132
    const-string p0, "audio/lg-ac3"

    .line 133
    .line 134
    return-object p0

    .line 135
    :cond_8
    const/4 p0, 0x0

    .line 136
    return-object p0
.end method

.method public static d(LV/o;)Landroid/util/Pair;
    .locals 27

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    const-string v1, "10"

    .line 4
    .line 5
    const-string v3, "09"

    .line 6
    .line 7
    const-string v4, "08"

    .line 8
    .line 9
    const-string v5, "07"

    .line 10
    .line 11
    const-string v6, "06"

    .line 12
    .line 13
    const-string v7, "05"

    .line 14
    .line 15
    const-string v8, "04"

    .line 16
    .line 17
    const-string v9, "03"

    .line 18
    .line 19
    const-string v10, "02"

    .line 20
    .line 21
    const-string v11, "01"

    .line 22
    .line 23
    const/16 v16, 0x5

    .line 24
    .line 25
    const/4 v15, 0x3

    .line 26
    sget-object v17, LY/a;->a:[B

    .line 27
    .line 28
    iget-object v14, v0, LV/o;->k:Ljava/lang/String;

    .line 29
    .line 30
    const/16 v18, 0x0

    .line 31
    .line 32
    if-nez v14, :cond_0

    .line 33
    .line 34
    goto/16 :goto_19

    .line 35
    .line 36
    :cond_0
    const-string v2, "\\."

    .line 37
    .line 38
    invoke-virtual {v14, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v2

    .line 42
    const-string v14, "video/dolby-vision"

    .line 43
    .line 44
    iget-object v13, v0, LV/o;->n:Ljava/lang/String;

    .line 45
    .line 46
    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 47
    .line 48
    .line 49
    move-result v13

    .line 50
    const/16 v19, 0x800

    .line 51
    .line 52
    const/16 v20, 0x1000

    .line 53
    .line 54
    const/16 v21, 0x200

    .line 55
    .line 56
    const/16 v22, 0x100

    .line 57
    .line 58
    const/16 v23, 0x80

    .line 59
    .line 60
    const/16 v24, 0x40

    .line 61
    .line 62
    const/16 v25, 0x20

    .line 63
    .line 64
    const-string v14, "CodecSpecificDataUtil"

    .line 65
    .line 66
    iget-object v12, v0, LV/o;->k:Ljava/lang/String;

    .line 67
    .line 68
    if-eqz v13, :cond_1f

    .line 69
    .line 70
    array-length v0, v2

    .line 71
    const-string v13, "Ignoring malformed Dolby Vision codec string: "

    .line 72
    .line 73
    if-ge v0, v15, :cond_1

    .line 74
    .line 75
    invoke-static {v13, v12, v14}, LE/h;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 76
    .line 77
    .line 78
    goto/16 :goto_19

    .line 79
    .line 80
    :cond_1
    sget-object v0, LY/a;->c:Ljava/util/regex/Pattern;

    .line 81
    .line 82
    move-object/from16 v26, v11

    .line 83
    .line 84
    const/4 v15, 0x1

    .line 85
    aget-object v11, v2, v15

    .line 86
    .line 87
    invoke-virtual {v0, v11}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 88
    .line 89
    .line 90
    move-result-object v0

    .line 91
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    .line 92
    .line 93
    .line 94
    move-result v11

    .line 95
    if-nez v11, :cond_2

    .line 96
    .line 97
    invoke-static {v13, v12, v14}, LE/h;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    .line 99
    .line 100
    goto/16 :goto_19

    .line 101
    .line 102
    :cond_2
    invoke-virtual {v0, v15}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object v0

    .line 106
    if-nez v0, :cond_3

    .line 107
    .line 108
    move-object/from16 v13, v18

    .line 109
    .line 110
    move-object/from16 v11, v26

    .line 111
    .line 112
    :goto_0
    const/4 v12, 0x2

    .line 113
    goto/16 :goto_5

    .line 114
    .line 115
    :cond_3
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    .line 116
    .line 117
    .line 118
    move-result v11

    .line 119
    sparse-switch v11, :sswitch_data_0

    .line 120
    .line 121
    .line 122
    :goto_1
    move-object/from16 v11, v26

    .line 123
    .line 124
    :goto_2
    const/4 v12, -0x1

    .line 125
    goto/16 :goto_4

    .line 126
    .line 127
    :sswitch_0
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 128
    .line 129
    .line 130
    move-result v11

    .line 131
    if-nez v11, :cond_4

    .line 132
    .line 133
    goto :goto_1

    .line 134
    :cond_4
    move-object/from16 v11, v26

    .line 135
    .line 136
    const/16 v12, 0xa

    .line 137
    .line 138
    goto/16 :goto_4

    .line 139
    .line 140
    :sswitch_1
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 141
    .line 142
    .line 143
    move-result v11

    .line 144
    if-nez v11, :cond_5

    .line 145
    .line 146
    goto :goto_1

    .line 147
    :cond_5
    move-object/from16 v11, v26

    .line 148
    .line 149
    const/16 v12, 0x9

    .line 150
    .line 151
    goto/16 :goto_4

    .line 152
    .line 153
    :sswitch_2
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 154
    .line 155
    .line 156
    move-result v11

    .line 157
    if-nez v11, :cond_6

    .line 158
    .line 159
    goto :goto_1

    .line 160
    :cond_6
    move-object/from16 v11, v26

    .line 161
    .line 162
    const/16 v12, 0x8

    .line 163
    .line 164
    goto/16 :goto_4

    .line 165
    .line 166
    :sswitch_3
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 167
    .line 168
    .line 169
    move-result v11

    .line 170
    if-nez v11, :cond_7

    .line 171
    .line 172
    goto :goto_1

    .line 173
    :cond_7
    move-object/from16 v11, v26

    .line 174
    .line 175
    const/4 v12, 0x7

    .line 176
    goto :goto_4

    .line 177
    :sswitch_4
    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 178
    .line 179
    .line 180
    move-result v11

    .line 181
    if-nez v11, :cond_8

    .line 182
    .line 183
    goto :goto_1

    .line 184
    :cond_8
    move-object/from16 v11, v26

    .line 185
    .line 186
    const/4 v12, 0x6

    .line 187
    goto :goto_4

    .line 188
    :sswitch_5
    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 189
    .line 190
    .line 191
    move-result v11

    .line 192
    if-nez v11, :cond_9

    .line 193
    .line 194
    goto :goto_1

    .line 195
    :cond_9
    move-object/from16 v11, v26

    .line 196
    .line 197
    const/4 v12, 0x5

    .line 198
    goto :goto_4

    .line 199
    :sswitch_6
    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 200
    .line 201
    .line 202
    move-result v11

    .line 203
    if-nez v11, :cond_a

    .line 204
    .line 205
    goto :goto_1

    .line 206
    :cond_a
    move-object/from16 v11, v26

    .line 207
    .line 208
    const/4 v12, 0x4

    .line 209
    goto :goto_4

    .line 210
    :sswitch_7
    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 211
    .line 212
    .line 213
    move-result v11

    .line 214
    if-nez v11, :cond_b

    .line 215
    .line 216
    goto :goto_1

    .line 217
    :cond_b
    move-object/from16 v11, v26

    .line 218
    .line 219
    const/4 v12, 0x3

    .line 220
    goto :goto_4

    .line 221
    :sswitch_8
    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 222
    .line 223
    .line 224
    move-result v11

    .line 225
    if-nez v11, :cond_c

    .line 226
    .line 227
    goto :goto_1

    .line 228
    :cond_c
    move-object/from16 v11, v26

    .line 229
    .line 230
    const/4 v12, 0x2

    .line 231
    goto :goto_4

    .line 232
    :sswitch_9
    move-object/from16 v11, v26

    .line 233
    .line 234
    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 235
    .line 236
    .line 237
    move-result v12

    .line 238
    if-nez v12, :cond_d

    .line 239
    .line 240
    goto :goto_3

    .line 241
    :cond_d
    const/4 v12, 0x1

    .line 242
    goto :goto_4

    .line 243
    :sswitch_a
    move-object/from16 v11, v26

    .line 244
    .line 245
    const-string v12, "00"

    .line 246
    .line 247
    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 248
    .line 249
    .line 250
    move-result v12

    .line 251
    if-nez v12, :cond_e

    .line 252
    .line 253
    :goto_3
    goto/16 :goto_2

    .line 254
    .line 255
    :cond_e
    const/4 v12, 0x0

    .line 256
    :goto_4
    packed-switch v12, :pswitch_data_0

    .line 257
    .line 258
    .line 259
    move-object/from16 v13, v18

    .line 260
    .line 261
    goto/16 :goto_0

    .line 262
    .line 263
    :pswitch_0
    const/16 v12, 0x400

    .line 264
    .line 265
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 266
    .line 267
    .line 268
    move-result-object v13

    .line 269
    goto/16 :goto_0

    .line 270
    .line 271
    :pswitch_1
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 272
    .line 273
    .line 274
    move-result-object v13

    .line 275
    goto/16 :goto_0

    .line 276
    .line 277
    :pswitch_2
    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 278
    .line 279
    .line 280
    move-result-object v13

    .line 281
    goto/16 :goto_0

    .line 282
    .line 283
    :pswitch_3
    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 284
    .line 285
    .line 286
    move-result-object v13

    .line 287
    goto/16 :goto_0

    .line 288
    .line 289
    :pswitch_4
    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 290
    .line 291
    .line 292
    move-result-object v13

    .line 293
    goto/16 :goto_0

    .line 294
    .line 295
    :pswitch_5
    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 296
    .line 297
    .line 298
    move-result-object v13

    .line 299
    goto/16 :goto_0

    .line 300
    .line 301
    :pswitch_6
    const/16 v12, 0x10

    .line 302
    .line 303
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 304
    .line 305
    .line 306
    move-result-object v13

    .line 307
    goto/16 :goto_0

    .line 308
    .line 309
    :pswitch_7
    const/16 v12, 0x8

    .line 310
    .line 311
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 312
    .line 313
    .line 314
    move-result-object v13

    .line 315
    goto/16 :goto_0

    .line 316
    .line 317
    :pswitch_8
    const/4 v12, 0x4

    .line 318
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 319
    .line 320
    .line 321
    move-result-object v13

    .line 322
    goto/16 :goto_0

    .line 323
    .line 324
    :pswitch_9
    const/4 v12, 0x2

    .line 325
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 326
    .line 327
    .line 328
    move-result-object v13

    .line 329
    goto :goto_5

    .line 330
    :pswitch_a
    const/4 v12, 0x2

    .line 331
    const/4 v13, 0x1

    .line 332
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 333
    .line 334
    .line 335
    move-result-object v15

    .line 336
    move-object v13, v15

    .line 337
    :goto_5
    if-nez v13, :cond_f

    .line 338
    .line 339
    const-string v1, "Unknown Dolby Vision profile string: "

    .line 340
    .line 341
    invoke-static {v1, v0, v14}, LE/h;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 342
    .line 343
    .line 344
    goto/16 :goto_19

    .line 345
    .line 346
    :cond_f
    aget-object v0, v2, v12

    .line 347
    .line 348
    if-nez v0, :cond_10

    .line 349
    .line 350
    :goto_6
    move-object/from16 v1, v18

    .line 351
    .line 352
    goto/16 :goto_9

    .line 353
    .line 354
    :cond_10
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    .line 355
    .line 356
    .line 357
    move-result v2

    .line 358
    sparse-switch v2, :sswitch_data_1

    .line 359
    .line 360
    .line 361
    :goto_7
    const/4 v2, -0x1

    .line 362
    goto/16 :goto_8

    .line 363
    .line 364
    :sswitch_b
    const-string v1, "13"

    .line 365
    .line 366
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 367
    .line 368
    .line 369
    move-result v1

    .line 370
    if-nez v1, :cond_11

    .line 371
    .line 372
    goto :goto_7

    .line 373
    :cond_11
    const/16 v2, 0xc

    .line 374
    .line 375
    goto/16 :goto_8

    .line 376
    .line 377
    :sswitch_c
    const-string v1, "12"

    .line 378
    .line 379
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 380
    .line 381
    .line 382
    move-result v1

    .line 383
    if-nez v1, :cond_12

    .line 384
    .line 385
    goto :goto_7

    .line 386
    :cond_12
    const/16 v2, 0xb

    .line 387
    .line 388
    goto/16 :goto_8

    .line 389
    .line 390
    :sswitch_d
    const-string v1, "11"

    .line 391
    .line 392
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 393
    .line 394
    .line 395
    move-result v1

    .line 396
    if-nez v1, :cond_13

    .line 397
    .line 398
    goto :goto_7

    .line 399
    :cond_13
    const/16 v2, 0xa

    .line 400
    .line 401
    goto/16 :goto_8

    .line 402
    .line 403
    :sswitch_e
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 404
    .line 405
    .line 406
    move-result v1

    .line 407
    if-nez v1, :cond_14

    .line 408
    .line 409
    goto :goto_7

    .line 410
    :cond_14
    const/16 v2, 0x9

    .line 411
    .line 412
    goto :goto_8

    .line 413
    :sswitch_f
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 414
    .line 415
    .line 416
    move-result v1

    .line 417
    if-nez v1, :cond_15

    .line 418
    .line 419
    goto :goto_7

    .line 420
    :cond_15
    const/16 v2, 0x8

    .line 421
    .line 422
    goto :goto_8

    .line 423
    :sswitch_10
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 424
    .line 425
    .line 426
    move-result v1

    .line 427
    if-nez v1, :cond_16

    .line 428
    .line 429
    goto :goto_7

    .line 430
    :cond_16
    const/4 v2, 0x7

    .line 431
    goto :goto_8

    .line 432
    :sswitch_11
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 433
    .line 434
    .line 435
    move-result v1

    .line 436
    if-nez v1, :cond_17

    .line 437
    .line 438
    goto :goto_7

    .line 439
    :cond_17
    const/4 v2, 0x6

    .line 440
    goto :goto_8

    .line 441
    :sswitch_12
    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 442
    .line 443
    .line 444
    move-result v1

    .line 445
    if-nez v1, :cond_18

    .line 446
    .line 447
    goto :goto_7

    .line 448
    :cond_18
    const/4 v2, 0x5

    .line 449
    goto :goto_8

    .line 450
    :sswitch_13
    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 451
    .line 452
    .line 453
    move-result v1

    .line 454
    if-nez v1, :cond_19

    .line 455
    .line 456
    goto :goto_7

    .line 457
    :cond_19
    const/4 v2, 0x4

    .line 458
    goto :goto_8

    .line 459
    :sswitch_14
    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 460
    .line 461
    .line 462
    move-result v1

    .line 463
    if-nez v1, :cond_1a

    .line 464
    .line 465
    goto :goto_7

    .line 466
    :cond_1a
    const/4 v2, 0x3

    .line 467
    goto :goto_8

    .line 468
    :sswitch_15
    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 469
    .line 470
    .line 471
    move-result v1

    .line 472
    if-nez v1, :cond_1b

    .line 473
    .line 474
    goto :goto_7

    .line 475
    :cond_1b
    const/4 v2, 0x2

    .line 476
    goto :goto_8

    .line 477
    :sswitch_16
    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 478
    .line 479
    .line 480
    move-result v1

    .line 481
    if-nez v1, :cond_1c

    .line 482
    .line 483
    goto :goto_7

    .line 484
    :cond_1c
    const/4 v2, 0x1

    .line 485
    goto :goto_8

    .line 486
    :sswitch_17
    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 487
    .line 488
    .line 489
    move-result v1

    .line 490
    if-nez v1, :cond_1d

    .line 491
    .line 492
    goto/16 :goto_7

    .line 493
    .line 494
    :cond_1d
    const/4 v2, 0x0

    .line 495
    :goto_8
    packed-switch v2, :pswitch_data_1

    .line 496
    .line 497
    .line 498
    goto/16 :goto_6

    .line 499
    .line 500
    :pswitch_b
    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 501
    .line 502
    .line 503
    move-result-object v1

    .line 504
    goto :goto_9

    .line 505
    :pswitch_c
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 506
    .line 507
    .line 508
    move-result-object v1

    .line 509
    goto :goto_9

    .line 510
    :pswitch_d
    const/16 v1, 0x400

    .line 511
    .line 512
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 513
    .line 514
    .line 515
    move-result-object v1

    .line 516
    goto :goto_9

    .line 517
    :pswitch_e
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 518
    .line 519
    .line 520
    move-result-object v1

    .line 521
    goto :goto_9

    .line 522
    :pswitch_f
    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 523
    .line 524
    .line 525
    move-result-object v1

    .line 526
    goto :goto_9

    .line 527
    :pswitch_10
    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 528
    .line 529
    .line 530
    move-result-object v1

    .line 531
    goto :goto_9

    .line 532
    :pswitch_11
    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 533
    .line 534
    .line 535
    move-result-object v1

    .line 536
    goto :goto_9

    .line 537
    :pswitch_12
    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 538
    .line 539
    .line 540
    move-result-object v1

    .line 541
    goto :goto_9

    .line 542
    :pswitch_13
    const/16 v1, 0x10

    .line 543
    .line 544
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 545
    .line 546
    .line 547
    move-result-object v1

    .line 548
    goto :goto_9

    .line 549
    :pswitch_14
    const/16 v1, 0x8

    .line 550
    .line 551
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 552
    .line 553
    .line 554
    move-result-object v1

    .line 555
    goto :goto_9

    .line 556
    :pswitch_15
    const/4 v1, 0x4

    .line 557
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 558
    .line 559
    .line 560
    move-result-object v1

    .line 561
    goto :goto_9

    .line 562
    :pswitch_16
    const/4 v1, 0x2

    .line 563
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 564
    .line 565
    .line 566
    move-result-object v1

    .line 567
    goto :goto_9

    .line 568
    :pswitch_17
    const/4 v1, 0x1

    .line 569
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 570
    .line 571
    .line 572
    move-result-object v1

    .line 573
    :goto_9
    if-nez v1, :cond_1e

    .line 574
    .line 575
    const-string v1, "Unknown Dolby Vision level string: "

    .line 576
    .line 577
    invoke-static {v1, v0, v14}, LE/h;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 578
    .line 579
    .line 580
    goto/16 :goto_19

    .line 581
    .line 582
    :cond_1e
    new-instance v0, Landroid/util/Pair;

    .line 583
    .line 584
    invoke-direct {v0, v13, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 585
    .line 586
    .line 587
    :goto_a
    move-object/from16 v18, v0

    .line 588
    .line 589
    goto/16 :goto_19

    .line 590
    .line 591
    :cond_1f
    const/16 v1, 0x400

    .line 592
    .line 593
    const/4 v3, 0x0

    .line 594
    aget-object v4, v2, v3

    .line 595
    .line 596
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 597
    .line 598
    .line 599
    const/16 v3, 0x4000

    .line 600
    .line 601
    const v5, 0x8000

    .line 602
    .line 603
    .line 604
    const/high16 v6, 0x10000

    .line 605
    .line 606
    const/16 v7, 0x14

    .line 607
    .line 608
    iget-object v0, v0, LV/o;->B:LV/f;

    .line 609
    .line 610
    const/16 v8, 0x2000

    .line 611
    .line 612
    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    .line 613
    .line 614
    .line 615
    move-result v9

    .line 616
    sparse-switch v9, :sswitch_data_2

    .line 617
    .line 618
    .line 619
    :goto_b
    const/4 v4, -0x1

    .line 620
    goto/16 :goto_c

    .line 621
    .line 622
    :sswitch_18
    const-string v9, "vp09"

    .line 623
    .line 624
    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 625
    .line 626
    .line 627
    move-result v4

    .line 628
    if-nez v4, :cond_20

    .line 629
    .line 630
    goto :goto_b

    .line 631
    :cond_20
    const/4 v4, 0x7

    .line 632
    goto :goto_c

    .line 633
    :sswitch_19
    const-string v9, "s263"

    .line 634
    .line 635
    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 636
    .line 637
    .line 638
    move-result v4

    .line 639
    if-nez v4, :cond_21

    .line 640
    .line 641
    goto :goto_b

    .line 642
    :cond_21
    const/4 v4, 0x6

    .line 643
    goto :goto_c

    .line 644
    :sswitch_1a
    const-string v9, "mp4a"

    .line 645
    .line 646
    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 647
    .line 648
    .line 649
    move-result v4

    .line 650
    if-nez v4, :cond_22

    .line 651
    .line 652
    goto :goto_b

    .line 653
    :cond_22
    const/4 v4, 0x5

    .line 654
    goto :goto_c

    .line 655
    :sswitch_1b
    const-string v9, "hvc1"

    .line 656
    .line 657
    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 658
    .line 659
    .line 660
    move-result v4

    .line 661
    if-nez v4, :cond_23

    .line 662
    .line 663
    goto :goto_b

    .line 664
    :cond_23
    const/4 v4, 0x4

    .line 665
    goto :goto_c

    .line 666
    :sswitch_1c
    const-string v9, "hev1"

    .line 667
    .line 668
    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 669
    .line 670
    .line 671
    move-result v4

    .line 672
    if-nez v4, :cond_24

    .line 673
    .line 674
    goto :goto_b

    .line 675
    :cond_24
    const/4 v4, 0x3

    .line 676
    goto :goto_c

    .line 677
    :sswitch_1d
    const-string v9, "avc2"

    .line 678
    .line 679
    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 680
    .line 681
    .line 682
    move-result v4

    .line 683
    if-nez v4, :cond_25

    .line 684
    .line 685
    goto :goto_b

    .line 686
    :cond_25
    const/4 v4, 0x2

    .line 687
    goto :goto_c

    .line 688
    :sswitch_1e
    const-string v9, "avc1"

    .line 689
    .line 690
    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 691
    .line 692
    .line 693
    move-result v4

    .line 694
    if-nez v4, :cond_26

    .line 695
    .line 696
    goto :goto_b

    .line 697
    :cond_26
    const/4 v4, 0x1

    .line 698
    goto :goto_c

    .line 699
    :sswitch_1f
    const-string v9, "av01"

    .line 700
    .line 701
    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 702
    .line 703
    .line 704
    move-result v4

    .line 705
    if-nez v4, :cond_27

    .line 706
    .line 707
    goto :goto_b

    .line 708
    :cond_27
    const/4 v4, 0x0

    .line 709
    :goto_c
    packed-switch v4, :pswitch_data_2

    .line 710
    .line 711
    .line 712
    goto/16 :goto_19

    .line 713
    .line 714
    :pswitch_18
    array-length v0, v2

    .line 715
    const-string v1, "Ignoring malformed VP9 codec string: "

    .line 716
    .line 717
    const/4 v3, 0x3

    .line 718
    if-ge v0, v3, :cond_28

    .line 719
    .line 720
    invoke-static {v1, v12, v14}, LE/h;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 721
    .line 722
    .line 723
    goto/16 :goto_19

    .line 724
    .line 725
    :cond_28
    const/4 v0, 0x1

    .line 726
    :try_start_0
    aget-object v3, v2, v0

    .line 727
    .line 728
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 729
    .line 730
    .line 731
    move-result v3

    .line 732
    const/4 v4, 0x2

    .line 733
    aget-object v2, v2, v4

    .line 734
    .line 735
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 736
    .line 737
    .line 738
    move-result v1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 739
    if-eqz v3, :cond_2c

    .line 740
    .line 741
    if-eq v3, v0, :cond_2b

    .line 742
    .line 743
    if-eq v3, v4, :cond_2a

    .line 744
    .line 745
    const/4 v0, 0x3

    .line 746
    if-eq v3, v0, :cond_29

    .line 747
    .line 748
    const/4 v0, -0x1

    .line 749
    :goto_d
    const/4 v2, -0x1

    .line 750
    goto :goto_e

    .line 751
    :cond_29
    const/16 v0, 0x8

    .line 752
    .line 753
    goto :goto_d

    .line 754
    :cond_2a
    const/4 v0, 0x4

    .line 755
    goto :goto_d

    .line 756
    :cond_2b
    const/4 v0, 0x2

    .line 757
    goto :goto_d

    .line 758
    :cond_2c
    const/4 v0, 0x1

    .line 759
    goto :goto_d

    .line 760
    :goto_e
    if-ne v0, v2, :cond_2d

    .line 761
    .line 762
    const-string v0, "Unknown VP9 profile: "

    .line 763
    .line 764
    invoke-static {v3, v0, v14}, LE/h;->s(ILjava/lang/String;Ljava/lang/String;)V

    .line 765
    .line 766
    .line 767
    goto/16 :goto_19

    .line 768
    .line 769
    :cond_2d
    const/16 v2, 0xa

    .line 770
    .line 771
    if-eq v1, v2, :cond_37

    .line 772
    .line 773
    const/16 v2, 0xb

    .line 774
    .line 775
    if-eq v1, v2, :cond_36

    .line 776
    .line 777
    if-eq v1, v7, :cond_35

    .line 778
    .line 779
    const/16 v2, 0x15

    .line 780
    .line 781
    if-eq v1, v2, :cond_34

    .line 782
    .line 783
    const/16 v2, 0x1e

    .line 784
    .line 785
    if-eq v1, v2, :cond_33

    .line 786
    .line 787
    const/16 v2, 0x1f

    .line 788
    .line 789
    if-eq v1, v2, :cond_32

    .line 790
    .line 791
    const/16 v2, 0x28

    .line 792
    .line 793
    if-eq v1, v2, :cond_31

    .line 794
    .line 795
    const/16 v2, 0x29

    .line 796
    .line 797
    if-eq v1, v2, :cond_30

    .line 798
    .line 799
    const/16 v2, 0x32

    .line 800
    .line 801
    if-eq v1, v2, :cond_2f

    .line 802
    .line 803
    const/16 v2, 0x33

    .line 804
    .line 805
    if-eq v1, v2, :cond_2e

    .line 806
    .line 807
    packed-switch v1, :pswitch_data_3

    .line 808
    .line 809
    .line 810
    const/4 v2, -0x1

    .line 811
    const/4 v13, -0x1

    .line 812
    goto :goto_f

    .line 813
    :pswitch_19
    const/4 v2, -0x1

    .line 814
    const/16 v13, 0x2000

    .line 815
    .line 816
    goto :goto_f

    .line 817
    :pswitch_1a
    const/4 v2, -0x1

    .line 818
    const/16 v13, 0x1000

    .line 819
    .line 820
    goto :goto_f

    .line 821
    :pswitch_1b
    const/4 v2, -0x1

    .line 822
    const/16 v13, 0x800

    .line 823
    .line 824
    goto :goto_f

    .line 825
    :cond_2e
    const/4 v2, -0x1

    .line 826
    const/16 v13, 0x200

    .line 827
    .line 828
    goto :goto_f

    .line 829
    :cond_2f
    const/4 v2, -0x1

    .line 830
    const/16 v13, 0x100

    .line 831
    .line 832
    goto :goto_f

    .line 833
    :cond_30
    const/4 v2, -0x1

    .line 834
    const/16 v13, 0x80

    .line 835
    .line 836
    goto :goto_f

    .line 837
    :cond_31
    const/4 v2, -0x1

    .line 838
    const/16 v13, 0x40

    .line 839
    .line 840
    goto :goto_f

    .line 841
    :cond_32
    const/4 v2, -0x1

    .line 842
    const/16 v13, 0x20

    .line 843
    .line 844
    goto :goto_f

    .line 845
    :cond_33
    const/4 v2, -0x1

    .line 846
    const/16 v13, 0x10

    .line 847
    .line 848
    goto :goto_f

    .line 849
    :cond_34
    const/4 v2, -0x1

    .line 850
    const/16 v13, 0x8

    .line 851
    .line 852
    goto :goto_f

    .line 853
    :cond_35
    const/4 v2, -0x1

    .line 854
    const/4 v13, 0x4

    .line 855
    goto :goto_f

    .line 856
    :cond_36
    const/4 v2, -0x1

    .line 857
    const/4 v13, 0x2

    .line 858
    goto :goto_f

    .line 859
    :cond_37
    const/4 v2, -0x1

    .line 860
    const/4 v13, 0x1

    .line 861
    :goto_f
    if-ne v13, v2, :cond_38

    .line 862
    .line 863
    const-string v0, "Unknown VP9 level: "

    .line 864
    .line 865
    invoke-static {v1, v0, v14}, LE/h;->s(ILjava/lang/String;Ljava/lang/String;)V

    .line 866
    .line 867
    .line 868
    goto/16 :goto_19

    .line 869
    .line 870
    :cond_38
    new-instance v1, Landroid/util/Pair;

    .line 871
    .line 872
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 873
    .line 874
    .line 875
    move-result-object v0

    .line 876
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 877
    .line 878
    .line 879
    move-result-object v2

    .line 880
    invoke-direct {v1, v0, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 881
    .line 882
    .line 883
    :goto_10
    move-object/from16 v18, v1

    .line 884
    .line 885
    goto/16 :goto_19

    .line 886
    .line 887
    :catch_0
    invoke-static {v1, v12, v14}, LE/h;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 888
    .line 889
    .line 890
    goto/16 :goto_19

    .line 891
    .line 892
    :pswitch_1c
    new-instance v0, Landroid/util/Pair;

    .line 893
    .line 894
    const/4 v1, 0x1

    .line 895
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 896
    .line 897
    .line 898
    move-result-object v3

    .line 899
    invoke-direct {v0, v3, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 900
    .line 901
    .line 902
    array-length v3, v2

    .line 903
    const-string v4, "Ignoring malformed H263 codec string: "

    .line 904
    .line 905
    const/4 v5, 0x3

    .line 906
    if-ge v3, v5, :cond_39

    .line 907
    .line 908
    invoke-static {v4, v12, v14}, LE/h;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 909
    .line 910
    .line 911
    goto/16 :goto_a

    .line 912
    .line 913
    :cond_39
    :try_start_1
    aget-object v1, v2, v1

    .line 914
    .line 915
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 916
    .line 917
    .line 918
    move-result v1

    .line 919
    const/4 v3, 0x2

    .line 920
    aget-object v2, v2, v3

    .line 921
    .line 922
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 923
    .line 924
    .line 925
    move-result v2

    .line 926
    new-instance v3, Landroid/util/Pair;

    .line 927
    .line 928
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 929
    .line 930
    .line 931
    move-result-object v1

    .line 932
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 933
    .line 934
    .line 935
    move-result-object v2

    .line 936
    invoke-direct {v3, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    .line 937
    .line 938
    .line 939
    move-object/from16 v18, v3

    .line 940
    .line 941
    goto/16 :goto_19

    .line 942
    .line 943
    :catch_1
    invoke-static {v4, v12, v14}, LE/h;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 944
    .line 945
    .line 946
    goto/16 :goto_a

    .line 947
    .line 948
    :pswitch_1d
    array-length v0, v2

    .line 949
    const-string v1, "Ignoring malformed MP4A codec string: "

    .line 950
    .line 951
    const/4 v3, 0x3

    .line 952
    if-eq v0, v3, :cond_3a

    .line 953
    .line 954
    invoke-static {v1, v12, v14}, LE/h;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 955
    .line 956
    .line 957
    goto/16 :goto_19

    .line 958
    .line 959
    :cond_3a
    const/4 v0, 0x1

    .line 960
    :try_start_2
    aget-object v3, v2, v0

    .line 961
    .line 962
    const/16 v0, 0x10

    .line 963
    .line 964
    invoke-static {v3, v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    .line 965
    .line 966
    .line 967
    move-result v0

    .line 968
    invoke-static {v0}, LV/F;->d(I)Ljava/lang/String;

    .line 969
    .line 970
    .line 971
    move-result-object v0

    .line 972
    const-string v3, "audio/mp4a-latm"

    .line 973
    .line 974
    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 975
    .line 976
    .line 977
    move-result v0

    .line 978
    if-eqz v0, :cond_54

    .line 979
    .line 980
    const/4 v0, 0x2

    .line 981
    aget-object v2, v2, v0

    .line 982
    .line 983
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 984
    .line 985
    .line 986
    move-result v0

    .line 987
    const/16 v2, 0x11

    .line 988
    .line 989
    if-eq v0, v2, :cond_40

    .line 990
    .line 991
    if-eq v0, v7, :cond_3f

    .line 992
    .line 993
    const/16 v2, 0x17

    .line 994
    .line 995
    if-eq v0, v2, :cond_3e

    .line 996
    .line 997
    const/16 v2, 0x1d

    .line 998
    .line 999
    if-eq v0, v2, :cond_3d

    .line 1000
    .line 1001
    const/16 v2, 0x27

    .line 1002
    .line 1003
    if-eq v0, v2, :cond_3c

    .line 1004
    .line 1005
    const/16 v2, 0x2a

    .line 1006
    .line 1007
    if-eq v0, v2, :cond_3b

    .line 1008
    .line 1009
    packed-switch v0, :pswitch_data_4

    .line 1010
    .line 1011
    .line 1012
    const/4 v0, -0x1

    .line 1013
    const/4 v15, -0x1

    .line 1014
    goto :goto_11

    .line 1015
    :pswitch_1e
    const/4 v0, -0x1

    .line 1016
    const/4 v15, 0x6

    .line 1017
    goto :goto_11

    .line 1018
    :pswitch_1f
    const/4 v0, -0x1

    .line 1019
    const/4 v15, 0x5

    .line 1020
    goto :goto_11

    .line 1021
    :pswitch_20
    const/4 v0, -0x1

    .line 1022
    const/4 v15, 0x4

    .line 1023
    goto :goto_11

    .line 1024
    :pswitch_21
    const/4 v0, -0x1

    .line 1025
    const/4 v15, 0x3

    .line 1026
    goto :goto_11

    .line 1027
    :pswitch_22
    const/4 v0, -0x1

    .line 1028
    const/4 v15, 0x2

    .line 1029
    goto :goto_11

    .line 1030
    :pswitch_23
    const/4 v0, -0x1

    .line 1031
    const/4 v15, 0x1

    .line 1032
    goto :goto_11

    .line 1033
    :cond_3b
    const/4 v0, -0x1

    .line 1034
    const/16 v15, 0x2a

    .line 1035
    .line 1036
    goto :goto_11

    .line 1037
    :cond_3c
    const/4 v0, -0x1

    .line 1038
    const/16 v15, 0x27

    .line 1039
    .line 1040
    goto :goto_11

    .line 1041
    :cond_3d
    const/4 v0, -0x1

    .line 1042
    const/16 v15, 0x1d

    .line 1043
    .line 1044
    goto :goto_11

    .line 1045
    :cond_3e
    const/4 v0, -0x1

    .line 1046
    const/16 v15, 0x17

    .line 1047
    .line 1048
    goto :goto_11

    .line 1049
    :cond_3f
    const/4 v0, -0x1

    .line 1050
    const/16 v15, 0x14

    .line 1051
    .line 1052
    goto :goto_11

    .line 1053
    :cond_40
    const/4 v0, -0x1

    .line 1054
    const/16 v15, 0x11

    .line 1055
    .line 1056
    :goto_11
    if-eq v15, v0, :cond_54

    .line 1057
    .line 1058
    new-instance v0, Landroid/util/Pair;

    .line 1059
    .line 1060
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1061
    .line 1062
    .line 1063
    move-result-object v2

    .line 1064
    const/4 v3, 0x0

    .line 1065
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1066
    .line 1067
    .line 1068
    move-result-object v3

    .line 1069
    invoke-direct {v0, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_2

    .line 1070
    .line 1071
    .line 1072
    goto/16 :goto_a

    .line 1073
    .line 1074
    :catch_2
    invoke-static {v1, v12, v14}, LE/h;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1075
    .line 1076
    .line 1077
    goto/16 :goto_19

    .line 1078
    .line 1079
    :pswitch_24
    invoke-static {v12, v2, v0}, LY/a;->b(Ljava/lang/String;[Ljava/lang/String;LV/f;)Landroid/util/Pair;

    .line 1080
    .line 1081
    .line 1082
    move-result-object v18

    .line 1083
    goto/16 :goto_19

    .line 1084
    .line 1085
    :pswitch_25
    array-length v0, v2

    .line 1086
    const-string v4, "Ignoring malformed AVC codec string: "

    .line 1087
    .line 1088
    const/4 v7, 0x2

    .line 1089
    if-ge v0, v7, :cond_41

    .line 1090
    .line 1091
    invoke-static {v4, v12, v14}, LE/h;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1092
    .line 1093
    .line 1094
    goto/16 :goto_19

    .line 1095
    .line 1096
    :cond_41
    const/4 v0, 0x1

    .line 1097
    :try_start_3
    aget-object v9, v2, v0

    .line 1098
    .line 1099
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    .line 1100
    .line 1101
    .line 1102
    move-result v9

    .line 1103
    const/4 v10, 0x6

    .line 1104
    if-ne v9, v10, :cond_42

    .line 1105
    .line 1106
    aget-object v9, v2, v0

    .line 1107
    .line 1108
    const/4 v10, 0x0

    .line 1109
    invoke-virtual {v9, v10, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 1110
    .line 1111
    .line 1112
    move-result-object v9

    .line 1113
    const/16 v7, 0x10

    .line 1114
    .line 1115
    invoke-static {v9, v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    .line 1116
    .line 1117
    .line 1118
    move-result v9

    .line 1119
    aget-object v2, v2, v0

    .line 1120
    .line 1121
    const/4 v0, 0x4

    .line 1122
    invoke-virtual {v2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 1123
    .line 1124
    .line 1125
    move-result-object v2

    .line 1126
    invoke-static {v2, v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    .line 1127
    .line 1128
    .line 1129
    move-result v0

    .line 1130
    goto :goto_12

    .line 1131
    :cond_42
    const/16 v7, 0x10

    .line 1132
    .line 1133
    array-length v0, v2

    .line 1134
    const/4 v9, 0x3

    .line 1135
    if-lt v0, v9, :cond_4c

    .line 1136
    .line 1137
    const/4 v0, 0x1

    .line 1138
    aget-object v9, v2, v0

    .line 1139
    .line 1140
    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 1141
    .line 1142
    .line 1143
    move-result v9

    .line 1144
    const/4 v0, 0x2

    .line 1145
    aget-object v2, v2, v0

    .line 1146
    .line 1147
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 1148
    .line 1149
    .line 1150
    move-result v0
    :try_end_3
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_3} :catch_3

    .line 1151
    :goto_12
    const/16 v2, 0x42

    .line 1152
    .line 1153
    if-eq v9, v2, :cond_49

    .line 1154
    .line 1155
    const/16 v2, 0x4d

    .line 1156
    .line 1157
    if-eq v9, v2, :cond_48

    .line 1158
    .line 1159
    const/16 v2, 0x58

    .line 1160
    .line 1161
    if-eq v9, v2, :cond_47

    .line 1162
    .line 1163
    const/16 v2, 0x64

    .line 1164
    .line 1165
    if-eq v9, v2, :cond_46

    .line 1166
    .line 1167
    const/16 v2, 0x6e

    .line 1168
    .line 1169
    if-eq v9, v2, :cond_45

    .line 1170
    .line 1171
    const/16 v2, 0x7a

    .line 1172
    .line 1173
    if-eq v9, v2, :cond_44

    .line 1174
    .line 1175
    const/16 v2, 0xf4

    .line 1176
    .line 1177
    if-eq v9, v2, :cond_43

    .line 1178
    .line 1179
    const/4 v2, -0x1

    .line 1180
    :goto_13
    const/4 v4, -0x1

    .line 1181
    goto :goto_14

    .line 1182
    :cond_43
    const/16 v2, 0x40

    .line 1183
    .line 1184
    goto :goto_13

    .line 1185
    :cond_44
    const/16 v2, 0x20

    .line 1186
    .line 1187
    goto :goto_13

    .line 1188
    :cond_45
    const/16 v2, 0x10

    .line 1189
    .line 1190
    goto :goto_13

    .line 1191
    :cond_46
    const/16 v2, 0x8

    .line 1192
    .line 1193
    goto :goto_13

    .line 1194
    :cond_47
    const/4 v2, 0x4

    .line 1195
    goto :goto_13

    .line 1196
    :cond_48
    const/4 v2, 0x2

    .line 1197
    goto :goto_13

    .line 1198
    :cond_49
    const/4 v2, 0x1

    .line 1199
    goto :goto_13

    .line 1200
    :goto_14
    if-ne v2, v4, :cond_4a

    .line 1201
    .line 1202
    const-string v0, "Unknown AVC profile: "

    .line 1203
    .line 1204
    invoke-static {v9, v0, v14}, LE/h;->s(ILjava/lang/String;Ljava/lang/String;)V

    .line 1205
    .line 1206
    .line 1207
    goto/16 :goto_19

    .line 1208
    .line 1209
    :cond_4a
    packed-switch v0, :pswitch_data_5

    .line 1210
    .line 1211
    .line 1212
    packed-switch v0, :pswitch_data_6

    .line 1213
    .line 1214
    .line 1215
    packed-switch v0, :pswitch_data_7

    .line 1216
    .line 1217
    .line 1218
    packed-switch v0, :pswitch_data_8

    .line 1219
    .line 1220
    .line 1221
    packed-switch v0, :pswitch_data_9

    .line 1222
    .line 1223
    .line 1224
    const/4 v1, -0x1

    .line 1225
    const/4 v13, -0x1

    .line 1226
    goto :goto_15

    .line 1227
    :pswitch_26
    const/4 v1, -0x1

    .line 1228
    const/high16 v13, 0x10000

    .line 1229
    .line 1230
    goto :goto_15

    .line 1231
    :pswitch_27
    const/4 v1, -0x1

    .line 1232
    const v13, 0x8000

    .line 1233
    .line 1234
    .line 1235
    goto :goto_15

    .line 1236
    :pswitch_28
    const/4 v1, -0x1

    .line 1237
    const/16 v13, 0x4000

    .line 1238
    .line 1239
    goto :goto_15

    .line 1240
    :pswitch_29
    const/4 v1, -0x1

    .line 1241
    const/16 v13, 0x2000

    .line 1242
    .line 1243
    goto :goto_15

    .line 1244
    :pswitch_2a
    const/4 v1, -0x1

    .line 1245
    const/16 v13, 0x1000

    .line 1246
    .line 1247
    goto :goto_15

    .line 1248
    :pswitch_2b
    const/4 v1, -0x1

    .line 1249
    const/16 v13, 0x800

    .line 1250
    .line 1251
    goto :goto_15

    .line 1252
    :pswitch_2c
    const/4 v1, -0x1

    .line 1253
    const/16 v13, 0x400

    .line 1254
    .line 1255
    goto :goto_15

    .line 1256
    :pswitch_2d
    const/4 v1, -0x1

    .line 1257
    const/16 v13, 0x200

    .line 1258
    .line 1259
    goto :goto_15

    .line 1260
    :pswitch_2e
    const/4 v1, -0x1

    .line 1261
    const/16 v13, 0x100

    .line 1262
    .line 1263
    goto :goto_15

    .line 1264
    :pswitch_2f
    const/4 v1, -0x1

    .line 1265
    const/16 v13, 0x80

    .line 1266
    .line 1267
    goto :goto_15

    .line 1268
    :pswitch_30
    const/4 v1, -0x1

    .line 1269
    const/16 v13, 0x40

    .line 1270
    .line 1271
    goto :goto_15

    .line 1272
    :pswitch_31
    const/4 v1, -0x1

    .line 1273
    const/16 v13, 0x20

    .line 1274
    .line 1275
    goto :goto_15

    .line 1276
    :pswitch_32
    const/4 v1, -0x1

    .line 1277
    const/16 v13, 0x10

    .line 1278
    .line 1279
    goto :goto_15

    .line 1280
    :pswitch_33
    const/4 v1, -0x1

    .line 1281
    const/16 v13, 0x8

    .line 1282
    .line 1283
    goto :goto_15

    .line 1284
    :pswitch_34
    const/4 v1, -0x1

    .line 1285
    const/4 v13, 0x4

    .line 1286
    goto :goto_15

    .line 1287
    :pswitch_35
    const/4 v1, -0x1

    .line 1288
    const/4 v13, 0x1

    .line 1289
    :goto_15
    if-ne v13, v1, :cond_4b

    .line 1290
    .line 1291
    const-string v1, "Unknown AVC level: "

    .line 1292
    .line 1293
    invoke-static {v0, v1, v14}, LE/h;->s(ILjava/lang/String;Ljava/lang/String;)V

    .line 1294
    .line 1295
    .line 1296
    goto/16 :goto_19

    .line 1297
    .line 1298
    :cond_4b
    new-instance v0, Landroid/util/Pair;

    .line 1299
    .line 1300
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1301
    .line 1302
    .line 1303
    move-result-object v1

    .line 1304
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1305
    .line 1306
    .line 1307
    move-result-object v2

    .line 1308
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1309
    .line 1310
    .line 1311
    goto/16 :goto_a

    .line 1312
    .line 1313
    :cond_4c
    :try_start_4
    new-instance v0, Ljava/lang/StringBuilder;

    .line 1314
    .line 1315
    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1316
    .line 1317
    .line 1318
    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1319
    .line 1320
    .line 1321
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1322
    .line 1323
    .line 1324
    move-result-object v0

    .line 1325
    invoke-static {v14, v0}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_4} :catch_3

    .line 1326
    .line 1327
    .line 1328
    goto/16 :goto_19

    .line 1329
    .line 1330
    :catch_3
    invoke-static {v4, v12, v14}, LE/h;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1331
    .line 1332
    .line 1333
    goto/16 :goto_19

    .line 1334
    .line 1335
    :pswitch_36
    const/16 v7, 0x10

    .line 1336
    .line 1337
    array-length v4, v2

    .line 1338
    const-string v9, "Ignoring malformed AV1 codec string: "

    .line 1339
    .line 1340
    const/4 v10, 0x4

    .line 1341
    if-ge v4, v10, :cond_4d

    .line 1342
    .line 1343
    invoke-static {v9, v12, v14}, LE/h;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1344
    .line 1345
    .line 1346
    goto/16 :goto_19

    .line 1347
    .line 1348
    :cond_4d
    const/4 v15, 0x1

    .line 1349
    :try_start_5
    aget-object v4, v2, v15

    .line 1350
    .line 1351
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 1352
    .line 1353
    .line 1354
    move-result v4

    .line 1355
    const/4 v11, 0x2

    .line 1356
    aget-object v13, v2, v11

    .line 1357
    .line 1358
    const/4 v1, 0x0

    .line 1359
    invoke-virtual {v13, v1, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 1360
    .line 1361
    .line 1362
    move-result-object v1

    .line 1363
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 1364
    .line 1365
    .line 1366
    move-result v1

    .line 1367
    const/4 v13, 0x3

    .line 1368
    aget-object v2, v2, v13

    .line 1369
    .line 1370
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 1371
    .line 1372
    .line 1373
    move-result v2
    :try_end_5
    .catch Ljava/lang/NumberFormatException; {:try_start_5 .. :try_end_5} :catch_4

    .line 1374
    if-eqz v4, :cond_4e

    .line 1375
    .line 1376
    const-string v0, "Unknown AV1 profile: "

    .line 1377
    .line 1378
    invoke-static {v4, v0, v14}, LE/h;->s(ILjava/lang/String;Ljava/lang/String;)V

    .line 1379
    .line 1380
    .line 1381
    goto/16 :goto_19

    .line 1382
    .line 1383
    :cond_4e
    const/16 v4, 0x8

    .line 1384
    .line 1385
    if-eq v2, v4, :cond_4f

    .line 1386
    .line 1387
    const/16 v9, 0xa

    .line 1388
    .line 1389
    if-eq v2, v9, :cond_4f

    .line 1390
    .line 1391
    const-string v0, "Unknown AV1 bit depth: "

    .line 1392
    .line 1393
    invoke-static {v2, v0, v14}, LE/h;->s(ILjava/lang/String;Ljava/lang/String;)V

    .line 1394
    .line 1395
    .line 1396
    goto/16 :goto_19

    .line 1397
    .line 1398
    :cond_4f
    if-ne v2, v4, :cond_50

    .line 1399
    .line 1400
    const/4 v0, 0x1

    .line 1401
    goto :goto_16

    .line 1402
    :cond_50
    if-eqz v0, :cond_52

    .line 1403
    .line 1404
    iget-object v2, v0, LV/f;->d:[B

    .line 1405
    .line 1406
    if-nez v2, :cond_51

    .line 1407
    .line 1408
    iget v0, v0, LV/f;->c:I

    .line 1409
    .line 1410
    const/4 v2, 0x7

    .line 1411
    if-eq v0, v2, :cond_51

    .line 1412
    .line 1413
    const/4 v2, 0x6

    .line 1414
    if-ne v0, v2, :cond_52

    .line 1415
    .line 1416
    :cond_51
    const/16 v0, 0x1000

    .line 1417
    .line 1418
    goto :goto_16

    .line 1419
    :cond_52
    const/4 v0, 0x2

    .line 1420
    :goto_16
    packed-switch v1, :pswitch_data_a

    .line 1421
    .line 1422
    .line 1423
    const/4 v2, -0x1

    .line 1424
    const/4 v13, -0x1

    .line 1425
    goto/16 :goto_18

    .line 1426
    .line 1427
    :pswitch_37
    const/high16 v13, 0x800000

    .line 1428
    .line 1429
    :goto_17
    const/4 v2, -0x1

    .line 1430
    goto/16 :goto_18

    .line 1431
    .line 1432
    :pswitch_38
    const/high16 v13, 0x400000

    .line 1433
    .line 1434
    goto :goto_17

    .line 1435
    :pswitch_39
    const/high16 v13, 0x200000

    .line 1436
    .line 1437
    goto :goto_17

    .line 1438
    :pswitch_3a
    const/high16 v13, 0x100000

    .line 1439
    .line 1440
    goto :goto_17

    .line 1441
    :pswitch_3b
    const/high16 v13, 0x80000

    .line 1442
    .line 1443
    goto :goto_17

    .line 1444
    :pswitch_3c
    const/high16 v13, 0x40000

    .line 1445
    .line 1446
    goto :goto_17

    .line 1447
    :pswitch_3d
    const/high16 v13, 0x20000

    .line 1448
    .line 1449
    goto :goto_17

    .line 1450
    :pswitch_3e
    const/4 v2, -0x1

    .line 1451
    const/high16 v13, 0x10000

    .line 1452
    .line 1453
    goto :goto_18

    .line 1454
    :pswitch_3f
    const/4 v2, -0x1

    .line 1455
    const v13, 0x8000

    .line 1456
    .line 1457
    .line 1458
    goto :goto_18

    .line 1459
    :pswitch_40
    const/4 v2, -0x1

    .line 1460
    const/16 v13, 0x4000

    .line 1461
    .line 1462
    goto :goto_18

    .line 1463
    :pswitch_41
    const/4 v2, -0x1

    .line 1464
    const/16 v13, 0x2000

    .line 1465
    .line 1466
    goto :goto_18

    .line 1467
    :pswitch_42
    const/4 v2, -0x1

    .line 1468
    const/16 v13, 0x1000

    .line 1469
    .line 1470
    goto :goto_18

    .line 1471
    :pswitch_43
    const/4 v2, -0x1

    .line 1472
    const/16 v13, 0x800

    .line 1473
    .line 1474
    goto :goto_18

    .line 1475
    :pswitch_44
    const/4 v2, -0x1

    .line 1476
    const/16 v13, 0x400

    .line 1477
    .line 1478
    goto :goto_18

    .line 1479
    :pswitch_45
    const/4 v2, -0x1

    .line 1480
    const/16 v13, 0x200

    .line 1481
    .line 1482
    goto :goto_18

    .line 1483
    :pswitch_46
    const/4 v2, -0x1

    .line 1484
    const/16 v13, 0x100

    .line 1485
    .line 1486
    goto :goto_18

    .line 1487
    :pswitch_47
    const/4 v2, -0x1

    .line 1488
    const/16 v13, 0x80

    .line 1489
    .line 1490
    goto :goto_18

    .line 1491
    :pswitch_48
    const/4 v2, -0x1

    .line 1492
    const/16 v13, 0x40

    .line 1493
    .line 1494
    goto :goto_18

    .line 1495
    :pswitch_49
    const/4 v2, -0x1

    .line 1496
    const/16 v13, 0x20

    .line 1497
    .line 1498
    goto :goto_18

    .line 1499
    :pswitch_4a
    const/4 v2, -0x1

    .line 1500
    const/16 v13, 0x10

    .line 1501
    .line 1502
    goto :goto_18

    .line 1503
    :pswitch_4b
    const/4 v2, -0x1

    .line 1504
    const/16 v13, 0x8

    .line 1505
    .line 1506
    goto :goto_18

    .line 1507
    :pswitch_4c
    const/4 v2, -0x1

    .line 1508
    const/4 v13, 0x4

    .line 1509
    goto :goto_18

    .line 1510
    :pswitch_4d
    const/4 v2, -0x1

    .line 1511
    const/4 v13, 0x2

    .line 1512
    goto :goto_18

    .line 1513
    :pswitch_4e
    const/4 v2, -0x1

    .line 1514
    const/4 v13, 0x1

    .line 1515
    :goto_18
    if-ne v13, v2, :cond_53

    .line 1516
    .line 1517
    const-string v0, "Unknown AV1 level: "

    .line 1518
    .line 1519
    invoke-static {v1, v0, v14}, LE/h;->s(ILjava/lang/String;Ljava/lang/String;)V

    .line 1520
    .line 1521
    .line 1522
    goto :goto_19

    .line 1523
    :cond_53
    new-instance v1, Landroid/util/Pair;

    .line 1524
    .line 1525
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1526
    .line 1527
    .line 1528
    move-result-object v0

    .line 1529
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1530
    .line 1531
    .line 1532
    move-result-object v2

    .line 1533
    invoke-direct {v1, v0, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1534
    .line 1535
    .line 1536
    goto/16 :goto_10

    .line 1537
    .line 1538
    :catch_4
    invoke-static {v9, v12, v14}, LE/h;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1539
    .line 1540
    .line 1541
    :cond_54
    :goto_19
    return-object v18

    .line 1542
    nop

    .line 1543
    :sswitch_data_0
    .sparse-switch
        0x600 -> :sswitch_a
        0x601 -> :sswitch_9
        0x602 -> :sswitch_8
        0x603 -> :sswitch_7
        0x604 -> :sswitch_6
        0x605 -> :sswitch_5
        0x606 -> :sswitch_4
        0x607 -> :sswitch_3
        0x608 -> :sswitch_2
        0x609 -> :sswitch_1
        0x61f -> :sswitch_0
    .end sparse-switch

    .line 1544
    .line 1545
    .line 1546
    .line 1547
    .line 1548
    .line 1549
    .line 1550
    .line 1551
    .line 1552
    .line 1553
    .line 1554
    .line 1555
    .line 1556
    .line 1557
    .line 1558
    .line 1559
    .line 1560
    .line 1561
    .line 1562
    .line 1563
    .line 1564
    .line 1565
    .line 1566
    .line 1567
    .line 1568
    .line 1569
    .line 1570
    .line 1571
    .line 1572
    .line 1573
    .line 1574
    .line 1575
    .line 1576
    .line 1577
    .line 1578
    .line 1579
    .line 1580
    .line 1581
    .line 1582
    .line 1583
    .line 1584
    .line 1585
    .line 1586
    .line 1587
    .line 1588
    .line 1589
    :pswitch_data_0
    .packed-switch 0x0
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

    .line 1590
    .line 1591
    .line 1592
    .line 1593
    .line 1594
    .line 1595
    .line 1596
    .line 1597
    .line 1598
    .line 1599
    .line 1600
    .line 1601
    .line 1602
    .line 1603
    .line 1604
    .line 1605
    .line 1606
    .line 1607
    .line 1608
    .line 1609
    .line 1610
    .line 1611
    .line 1612
    .line 1613
    .line 1614
    .line 1615
    :sswitch_data_1
    .sparse-switch
        0x601 -> :sswitch_17
        0x602 -> :sswitch_16
        0x603 -> :sswitch_15
        0x604 -> :sswitch_14
        0x605 -> :sswitch_13
        0x606 -> :sswitch_12
        0x607 -> :sswitch_11
        0x608 -> :sswitch_10
        0x609 -> :sswitch_f
        0x61f -> :sswitch_e
        0x620 -> :sswitch_d
        0x621 -> :sswitch_c
        0x622 -> :sswitch_b
    .end sparse-switch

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
    .line 1640
    .line 1641
    .line 1642
    .line 1643
    .line 1644
    .line 1645
    .line 1646
    .line 1647
    .line 1648
    .line 1649
    .line 1650
    .line 1651
    .line 1652
    .line 1653
    .line 1654
    .line 1655
    .line 1656
    .line 1657
    .line 1658
    .line 1659
    .line 1660
    .line 1661
    .line 1662
    .line 1663
    .line 1664
    .line 1665
    .line 1666
    .line 1667
    .line 1668
    .line 1669
    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_17
        :pswitch_16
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
    .end packed-switch

    .line 1670
    .line 1671
    .line 1672
    .line 1673
    .line 1674
    .line 1675
    .line 1676
    .line 1677
    .line 1678
    .line 1679
    .line 1680
    .line 1681
    .line 1682
    .line 1683
    .line 1684
    .line 1685
    .line 1686
    .line 1687
    .line 1688
    .line 1689
    .line 1690
    .line 1691
    .line 1692
    .line 1693
    .line 1694
    .line 1695
    .line 1696
    .line 1697
    .line 1698
    .line 1699
    :sswitch_data_2
    .sparse-switch
        0x2dd8f6 -> :sswitch_1f
        0x2ddf23 -> :sswitch_1e
        0x2ddf24 -> :sswitch_1d
        0x30d038 -> :sswitch_1c
        0x310dbc -> :sswitch_1b
        0x333790 -> :sswitch_1a
        0x35091c -> :sswitch_19
        0x374e43 -> :sswitch_18
    .end sparse-switch

    .line 1700
    .line 1701
    .line 1702
    .line 1703
    .line 1704
    .line 1705
    .line 1706
    .line 1707
    .line 1708
    .line 1709
    .line 1710
    .line 1711
    .line 1712
    .line 1713
    .line 1714
    .line 1715
    .line 1716
    .line 1717
    .line 1718
    .line 1719
    .line 1720
    .line 1721
    .line 1722
    .line 1723
    .line 1724
    .line 1725
    .line 1726
    .line 1727
    .line 1728
    .line 1729
    .line 1730
    .line 1731
    .line 1732
    .line 1733
    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_36
        :pswitch_25
        :pswitch_25
        :pswitch_24
        :pswitch_24
        :pswitch_1d
        :pswitch_1c
        :pswitch_18
    .end packed-switch

    .line 1734
    .line 1735
    .line 1736
    .line 1737
    .line 1738
    .line 1739
    .line 1740
    .line 1741
    .line 1742
    .line 1743
    .line 1744
    .line 1745
    .line 1746
    .line 1747
    .line 1748
    .line 1749
    .line 1750
    .line 1751
    .line 1752
    .line 1753
    :pswitch_data_3
    .packed-switch 0x3c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
    .end packed-switch

    .line 1754
    .line 1755
    .line 1756
    .line 1757
    .line 1758
    .line 1759
    .line 1760
    .line 1761
    .line 1762
    .line 1763
    :pswitch_data_4
    .packed-switch 0x1
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
    .end packed-switch

    .line 1764
    .line 1765
    .line 1766
    .line 1767
    .line 1768
    .line 1769
    .line 1770
    .line 1771
    .line 1772
    .line 1773
    .line 1774
    .line 1775
    .line 1776
    .line 1777
    .line 1778
    .line 1779
    :pswitch_data_5
    .packed-switch 0xa
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
    .end packed-switch

    .line 1780
    .line 1781
    .line 1782
    .line 1783
    .line 1784
    .line 1785
    .line 1786
    .line 1787
    .line 1788
    .line 1789
    .line 1790
    .line 1791
    :pswitch_data_6
    .packed-switch 0x14
        :pswitch_31
        :pswitch_30
        :pswitch_2f
    .end packed-switch

    .line 1792
    .line 1793
    .line 1794
    .line 1795
    .line 1796
    .line 1797
    .line 1798
    .line 1799
    .line 1800
    .line 1801
    :pswitch_data_7
    .packed-switch 0x1e
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
    .end packed-switch

    .line 1802
    .line 1803
    .line 1804
    .line 1805
    .line 1806
    .line 1807
    .line 1808
    .line 1809
    .line 1810
    .line 1811
    :pswitch_data_8
    .packed-switch 0x28
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
    .end packed-switch

    .line 1812
    .line 1813
    .line 1814
    .line 1815
    .line 1816
    .line 1817
    .line 1818
    .line 1819
    .line 1820
    .line 1821
    :pswitch_data_9
    .packed-switch 0x32
        :pswitch_28
        :pswitch_27
        :pswitch_26
    .end packed-switch

    .line 1822
    .line 1823
    .line 1824
    .line 1825
    .line 1826
    .line 1827
    .line 1828
    .line 1829
    .line 1830
    .line 1831
    :pswitch_data_a
    .packed-switch 0x0
        :pswitch_4e
        :pswitch_4d
        :pswitch_4c
        :pswitch_4b
        :pswitch_4a
        :pswitch_49
        :pswitch_48
        :pswitch_47
        :pswitch_46
        :pswitch_45
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
    .end packed-switch
.end method

.method public static declared-synchronized e(Ljava/lang/String;ZZ)Ljava/util/List;
    .locals 5

    .line 1
    const-string v0, "MediaCodecList API didn\'t list secure decoder for: "

    .line 2
    .line 3
    const-class v1, Lk0/y;

    .line 4
    .line 5
    monitor-enter v1

    .line 6
    :try_start_0
    new-instance v2, Lk0/u;

    .line 7
    .line 8
    invoke-direct {v2, p0, p1, p2}, Lk0/u;-><init>(Ljava/lang/String;ZZ)V

    .line 9
    .line 10
    .line 11
    sget-object v3, Lk0/y;->a:Ljava/util/HashMap;

    .line 12
    .line 13
    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v4

    .line 17
    check-cast v4, Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 18
    .line 19
    if-eqz v4, :cond_0

    .line 20
    .line 21
    monitor-exit v1

    .line 22
    return-object v4

    .line 23
    :cond_0
    :try_start_1
    new-instance v4, LB/l;

    .line 24
    .line 25
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 26
    .line 27
    .line 28
    if-nez p1, :cond_2

    .line 29
    .line 30
    if-eqz p2, :cond_1

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_1
    const/4 p2, 0x0

    .line 34
    goto :goto_1

    .line 35
    :cond_2
    :goto_0
    const/4 p2, 0x1

    .line 36
    :goto_1
    iput p2, v4, LB/l;->g:I

    .line 37
    .line 38
    invoke-static {v2, v4}, Lk0/y;->f(Lk0/u;Lk0/w;)Ljava/util/ArrayList;

    .line 39
    .line 40
    .line 41
    move-result-object p2

    .line 42
    if-eqz p1, :cond_3

    .line 43
    .line 44
    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    .line 45
    .line 46
    .line 47
    move-result p1

    .line 48
    if-eqz p1, :cond_3

    .line 49
    .line 50
    sget p1, LY/x;->a:I

    .line 51
    .line 52
    const/16 v4, 0x17

    .line 53
    .line 54
    if-gt p1, v4, :cond_3

    .line 55
    .line 56
    new-instance p1, Lf1/d;

    .line 57
    .line 58
    const/4 p2, 0x7

    .line 59
    invoke-direct {p1, p2}, Lf1/d;-><init>(I)V

    .line 60
    .line 61
    .line 62
    invoke-static {v2, p1}, Lk0/y;->f(Lk0/u;Lk0/w;)Ljava/util/ArrayList;

    .line 63
    .line 64
    .line 65
    move-result-object p2

    .line 66
    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    .line 67
    .line 68
    .line 69
    move-result p1

    .line 70
    if-nez p1, :cond_3

    .line 71
    .line 72
    const-string p1, "MediaCodecUtil"

    .line 73
    .line 74
    new-instance v4, Ljava/lang/StringBuilder;

    .line 75
    .line 76
    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 77
    .line 78
    .line 79
    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 80
    .line 81
    .line 82
    const-string v0, ". Assuming: "

    .line 83
    .line 84
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    .line 86
    .line 87
    const/4 v0, 0x0

    .line 88
    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 89
    .line 90
    .line 91
    move-result-object v0

    .line 92
    check-cast v0, Lk0/o;

    .line 93
    .line 94
    iget-object v0, v0, Lk0/o;->a:Ljava/lang/String;

    .line 95
    .line 96
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 97
    .line 98
    .line 99
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object v0

    .line 103
    invoke-static {p1, v0}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    .line 105
    .line 106
    goto :goto_2

    .line 107
    :catchall_0
    move-exception p0

    .line 108
    goto :goto_3

    .line 109
    :cond_3
    :goto_2
    invoke-static {p0, p2}, Lk0/y;->a(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 110
    .line 111
    .line 112
    invoke-static {p2}, LG1/G;->j(Ljava/util/Collection;)LG1/G;

    .line 113
    .line 114
    .line 115
    move-result-object p0

    .line 116
    invoke-virtual {v3, v2, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 117
    .line 118
    .line 119
    monitor-exit v1

    .line 120
    return-object p0

    .line 121
    :goto_3
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 122
    throw p0
.end method

.method public static f(Lk0/u;Lk0/w;)Ljava/util/ArrayList;
    .locals 23

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v2, p1

    .line 4
    .line 5
    const-string v3, "secure-playback"

    .line 6
    .line 7
    const-string v4, "tunneled-playback"

    .line 8
    .line 9
    :try_start_0
    new-instance v5, Ljava/util/ArrayList;

    .line 10
    .line 11
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 12
    .line 13
    .line 14
    iget-object v14, v1, Lk0/u;->a:Ljava/lang/String;

    .line 15
    .line 16
    invoke-interface/range {p1 .. p1}, Lk0/w;->h()I

    .line 17
    .line 18
    .line 19
    move-result v15

    .line 20
    invoke-interface/range {p1 .. p1}, Lk0/w;->F()Z

    .line 21
    .line 22
    .line 23
    move-result v13

    .line 24
    const/16 v16, 0x0

    .line 25
    .line 26
    const/4 v12, 0x0

    .line 27
    :goto_0
    if-ge v12, v15, :cond_10

    .line 28
    .line 29
    invoke-interface {v2, v12}, Lk0/w;->m(I)Landroid/media/MediaCodecInfo;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    sget v6, LY/x;->a:I

    .line 34
    .line 35
    const/16 v7, 0x1d

    .line 36
    .line 37
    if-lt v6, v7, :cond_1

    .line 38
    .line 39
    invoke-static {v0}, Lk0/t;->k(Landroid/media/MediaCodecInfo;)Z

    .line 40
    .line 41
    .line 42
    move-result v8

    .line 43
    if-eqz v8, :cond_1

    .line 44
    .line 45
    :cond_0
    :goto_1
    move/from16 v18, v12

    .line 46
    .line 47
    move/from16 v22, v13

    .line 48
    .line 49
    goto/16 :goto_6

    .line 50
    .line 51
    :cond_1
    invoke-virtual {v0}, Landroid/media/MediaCodecInfo;->getName()Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object v11

    .line 55
    invoke-static {v0, v11, v13, v14}, Lk0/y;->h(Landroid/media/MediaCodecInfo;Ljava/lang/String;ZLjava/lang/String;)Z

    .line 56
    .line 57
    .line 58
    move-result v8

    .line 59
    if-nez v8, :cond_2

    .line 60
    .line 61
    goto :goto_1

    .line 62
    :cond_2
    invoke-static {v0, v11, v14}, Lk0/y;->c(Landroid/media/MediaCodecInfo;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v10
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_4

    .line 66
    if-nez v10, :cond_3

    .line 67
    .line 68
    goto :goto_1

    .line 69
    :cond_3
    :try_start_1
    invoke-virtual {v0, v10}, Landroid/media/MediaCodecInfo;->getCapabilitiesForType(Ljava/lang/String;)Landroid/media/MediaCodecInfo$CodecCapabilities;

    .line 70
    .line 71
    .line 72
    move-result-object v9

    .line 73
    invoke-interface {v2, v4, v10, v9}, Lk0/w;->y(Ljava/lang/String;Ljava/lang/String;Landroid/media/MediaCodecInfo$CodecCapabilities;)Z

    .line 74
    .line 75
    .line 76
    move-result v8

    .line 77
    invoke-interface {v2, v4, v9}, Lk0/w;->g(Ljava/lang/String;Landroid/media/MediaCodecInfo$CodecCapabilities;)Z

    .line 78
    .line 79
    .line 80
    move-result v17

    .line 81
    iget-boolean v7, v1, Lk0/u;->c:Z

    .line 82
    .line 83
    if-nez v7, :cond_4

    .line 84
    .line 85
    if-nez v17, :cond_0

    .line 86
    .line 87
    :cond_4
    if-eqz v7, :cond_5

    .line 88
    .line 89
    if-nez v8, :cond_5

    .line 90
    .line 91
    goto :goto_1

    .line 92
    :cond_5
    invoke-interface {v2, v3, v10, v9}, Lk0/w;->y(Ljava/lang/String;Ljava/lang/String;Landroid/media/MediaCodecInfo$CodecCapabilities;)Z

    .line 93
    .line 94
    .line 95
    move-result v7

    .line 96
    invoke-interface {v2, v3, v9}, Lk0/w;->g(Ljava/lang/String;Landroid/media/MediaCodecInfo$CodecCapabilities;)Z

    .line 97
    .line 98
    .line 99
    move-result v8
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    .line 100
    iget-boolean v2, v1, Lk0/u;->b:Z

    .line 101
    .line 102
    if-nez v2, :cond_6

    .line 103
    .line 104
    if-nez v8, :cond_0

    .line 105
    .line 106
    :cond_6
    if-eqz v2, :cond_7

    .line 107
    .line 108
    if-nez v7, :cond_7

    .line 109
    .line 110
    goto :goto_1

    .line 111
    :cond_7
    const/16 v8, 0x1d

    .line 112
    .line 113
    if-lt v6, v8, :cond_8

    .line 114
    .line 115
    :try_start_2
    invoke-static {v0}, LE/l0;->B(Landroid/media/MediaCodecInfo;)Z

    .line 116
    .line 117
    .line 118
    move-result v8

    .line 119
    move/from16 v19, v8

    .line 120
    .line 121
    const/16 v17, 0x1

    .line 122
    .line 123
    goto :goto_2

    .line 124
    :cond_8
    invoke-static {v0, v14}, Lk0/y;->i(Landroid/media/MediaCodecInfo;Ljava/lang/String;)Z

    .line 125
    .line 126
    .line 127
    move-result v8

    .line 128
    const/16 v17, 0x1

    .line 129
    .line 130
    xor-int/lit8 v8, v8, 0x1

    .line 131
    .line 132
    move/from16 v19, v8

    .line 133
    .line 134
    :goto_2
    invoke-static {v0, v14}, Lk0/y;->i(Landroid/media/MediaCodecInfo;Ljava/lang/String;)Z

    .line 135
    .line 136
    .line 137
    move-result v20

    .line 138
    const/16 v8, 0x1d

    .line 139
    .line 140
    if-lt v6, v8, :cond_9

    .line 141
    .line 142
    invoke-static {v0}, Lk0/t;->h(Landroid/media/MediaCodecInfo;)Z

    .line 143
    .line 144
    .line 145
    move-result v0

    .line 146
    goto :goto_4

    .line 147
    :cond_9
    invoke-virtual {v0}, Landroid/media/MediaCodecInfo;->getName()Ljava/lang/String;

    .line 148
    .line 149
    .line 150
    move-result-object v0

    .line 151
    invoke-static {v0}, Landroid/support/v4/media/session/b;->a0(Ljava/lang/String;)Ljava/lang/String;

    .line 152
    .line 153
    .line 154
    move-result-object v0

    .line 155
    const-string v6, "omx.google."

    .line 156
    .line 157
    invoke-virtual {v0, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 158
    .line 159
    .line 160
    move-result v6

    .line 161
    if-nez v6, :cond_a

    .line 162
    .line 163
    const-string v6, "c2.android."

    .line 164
    .line 165
    invoke-virtual {v0, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 166
    .line 167
    .line 168
    move-result v6

    .line 169
    if-nez v6, :cond_a

    .line 170
    .line 171
    const-string v6, "c2.google."

    .line 172
    .line 173
    invoke-virtual {v0, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 174
    .line 175
    .line 176
    move-result v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    .line 177
    if-nez v0, :cond_a

    .line 178
    .line 179
    const/4 v8, 0x1

    .line 180
    goto :goto_3

    .line 181
    :cond_a
    const/4 v8, 0x0

    .line 182
    :goto_3
    move v0, v8

    .line 183
    :goto_4
    if-eqz v13, :cond_b

    .line 184
    .line 185
    if-eq v2, v7, :cond_c

    .line 186
    .line 187
    :cond_b
    if-nez v13, :cond_d

    .line 188
    .line 189
    if-nez v2, :cond_d

    .line 190
    .line 191
    :cond_c
    const/4 v2, 0x0

    .line 192
    move-object v6, v11

    .line 193
    move-object v7, v14

    .line 194
    move-object v8, v10

    .line 195
    move-object/from16 v17, v10

    .line 196
    .line 197
    move/from16 v10, v19

    .line 198
    .line 199
    move-object/from16 v21, v11

    .line 200
    .line 201
    move/from16 v11, v20

    .line 202
    .line 203
    move/from16 v18, v12

    .line 204
    .line 205
    move v12, v0

    .line 206
    move/from16 v22, v13

    .line 207
    .line 208
    move v13, v2

    .line 209
    :try_start_3
    invoke-static/range {v6 .. v13}, Lk0/o;->h(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/media/MediaCodecInfo$CodecCapabilities;ZZZZ)Lk0/o;

    .line 210
    .line 211
    .line 212
    move-result-object v0

    .line 213
    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 214
    .line 215
    .line 216
    goto/16 :goto_6

    .line 217
    .line 218
    :catch_0
    move-exception v0

    .line 219
    move-object/from16 v1, v21

    .line 220
    .line 221
    goto :goto_5

    .line 222
    :cond_d
    move-object/from16 v17, v10

    .line 223
    .line 224
    move-object/from16 v21, v11

    .line 225
    .line 226
    move/from16 v18, v12

    .line 227
    .line 228
    move/from16 v22, v13

    .line 229
    .line 230
    if-nez v22, :cond_e

    .line 231
    .line 232
    if-eqz v7, :cond_e

    .line 233
    .line 234
    new-instance v2, Ljava/lang/StringBuilder;

    .line 235
    .line 236
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 237
    .line 238
    .line 239
    move-object/from16 v13, v21

    .line 240
    .line 241
    :try_start_4
    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 242
    .line 243
    .line 244
    const-string v6, ".secure"

    .line 245
    .line 246
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 247
    .line 248
    .line 249
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 250
    .line 251
    .line 252
    move-result-object v6
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    .line 253
    const/4 v2, 0x1

    .line 254
    move-object v7, v14

    .line 255
    move-object/from16 v8, v17

    .line 256
    .line 257
    move/from16 v10, v19

    .line 258
    .line 259
    move/from16 v11, v20

    .line 260
    .line 261
    move v12, v0

    .line 262
    move-object v1, v13

    .line 263
    move v13, v2

    .line 264
    :try_start_5
    invoke-static/range {v6 .. v13}, Lk0/o;->h(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/media/MediaCodecInfo$CodecCapabilities;ZZZZ)Lk0/o;

    .line 265
    .line 266
    .line 267
    move-result-object v0

    .line 268
    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    .line 269
    .line 270
    .line 271
    return-object v5

    .line 272
    :catch_1
    move-exception v0

    .line 273
    goto :goto_5

    .line 274
    :catch_2
    move-exception v0

    .line 275
    move-object v1, v13

    .line 276
    goto :goto_5

    .line 277
    :catch_3
    move-exception v0

    .line 278
    move-object/from16 v17, v10

    .line 279
    .line 280
    move-object v1, v11

    .line 281
    move/from16 v18, v12

    .line 282
    .line 283
    move/from16 v22, v13

    .line 284
    .line 285
    :goto_5
    :try_start_6
    sget v2, LY/x;->a:I
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_4

    .line 286
    .line 287
    const/16 v6, 0x17

    .line 288
    .line 289
    const-string v7, "MediaCodecUtil"

    .line 290
    .line 291
    if-gt v2, v6, :cond_f

    .line 292
    .line 293
    :try_start_7
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    .line 294
    .line 295
    .line 296
    move-result v2

    .line 297
    if-nez v2, :cond_f

    .line 298
    .line 299
    new-instance v0, Ljava/lang/StringBuilder;

    .line 300
    .line 301
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 302
    .line 303
    .line 304
    const-string v2, "Skipping codec "

    .line 305
    .line 306
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 307
    .line 308
    .line 309
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 310
    .line 311
    .line 312
    const-string v1, " (failed to query capabilities)"

    .line 313
    .line 314
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 315
    .line 316
    .line 317
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 318
    .line 319
    .line 320
    move-result-object v0

    .line 321
    invoke-static {v7, v0}, LY/l;->n(Ljava/lang/String;Ljava/lang/String;)V

    .line 322
    .line 323
    .line 324
    :cond_e
    :goto_6
    add-int/lit8 v12, v18, 0x1

    .line 325
    .line 326
    move-object/from16 v1, p0

    .line 327
    .line 328
    move-object/from16 v2, p1

    .line 329
    .line 330
    move/from16 v13, v22

    .line 331
    .line 332
    goto/16 :goto_0

    .line 333
    .line 334
    :catch_4
    move-exception v0

    .line 335
    goto :goto_7

    .line 336
    :cond_f
    new-instance v2, Ljava/lang/StringBuilder;

    .line 337
    .line 338
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 339
    .line 340
    .line 341
    const-string v3, "Failed to query codec "

    .line 342
    .line 343
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 344
    .line 345
    .line 346
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 347
    .line 348
    .line 349
    const-string v1, " ("

    .line 350
    .line 351
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 352
    .line 353
    .line 354
    move-object/from16 v1, v17

    .line 355
    .line 356
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 357
    .line 358
    .line 359
    const-string v1, ")"

    .line 360
    .line 361
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 362
    .line 363
    .line 364
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 365
    .line 366
    .line 367
    move-result-object v1

    .line 368
    invoke-static {v7, v1}, LY/l;->n(Ljava/lang/String;Ljava/lang/String;)V

    .line 369
    .line 370
    .line 371
    throw v0
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_4

    .line 372
    :cond_10
    return-object v5

    .line 373
    :goto_7
    new-instance v1, Lk0/v;

    .line 374
    .line 375
    const-string v2, "Failed to query underlying media codecs"

    .line 376
    .line 377
    invoke-direct {v1, v2, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 378
    .line 379
    .line 380
    throw v1
.end method

.method public static g(Lk0/j;LV/o;ZZ)LG1/Y;
    .locals 1

    .line 1
    iget-object v0, p1, LV/o;->n:Ljava/lang/String;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    invoke-static {v0, p2, p3}, Lk0/y;->e(Ljava/lang/String;ZZ)Ljava/util/List;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    invoke-static {p1}, Lk0/y;->b(LV/o;)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    if-nez p1, :cond_0

    .line 15
    .line 16
    sget-object p0, LG1/Y;->k:LG1/Y;

    .line 17
    .line 18
    goto :goto_0

    .line 19
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 20
    .line 21
    .line 22
    invoke-static {p1, p2, p3}, Lk0/y;->e(Ljava/lang/String;ZZ)Ljava/util/List;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    :goto_0
    invoke-static {}, LG1/G;->h()LG1/D;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    invoke-virtual {p1, v0}, LG1/A;->d(Ljava/util/List;)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {p1, p0}, LG1/A;->d(Ljava/util/List;)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {p1}, LG1/D;->g()LG1/Y;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    return-object p0
.end method

.method public static h(Landroid/media/MediaCodecInfo;Ljava/lang/String;ZLjava/lang/String;)Z
    .locals 2

    .line 1
    invoke-virtual {p0}, Landroid/media/MediaCodecInfo;->isEncoder()Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    const/4 v0, 0x0

    .line 6
    if-nez p0, :cond_5

    .line 7
    .line 8
    if-nez p2, :cond_0

    .line 9
    .line 10
    const-string p0, ".secure"

    .line 11
    .line 12
    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 13
    .line 14
    .line 15
    move-result p0

    .line 16
    if-eqz p0, :cond_0

    .line 17
    .line 18
    goto/16 :goto_0

    .line 19
    .line 20
    :cond_0
    sget p0, LY/x;->a:I

    .line 21
    .line 22
    const/16 p2, 0x18

    .line 23
    .line 24
    if-ge p0, p2, :cond_3

    .line 25
    .line 26
    const-string p2, "OMX.SEC.aac.dec"

    .line 27
    .line 28
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 29
    .line 30
    .line 31
    move-result p2

    .line 32
    if-nez p2, :cond_1

    .line 33
    .line 34
    const-string p2, "OMX.Exynos.AAC.Decoder"

    .line 35
    .line 36
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 37
    .line 38
    .line 39
    move-result p2

    .line 40
    if-eqz p2, :cond_3

    .line 41
    .line 42
    :cond_1
    const-string p2, "samsung"

    .line 43
    .line 44
    sget-object v1, LY/x;->c:Ljava/lang/String;

    .line 45
    .line 46
    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 47
    .line 48
    .line 49
    move-result p2

    .line 50
    if-eqz p2, :cond_3

    .line 51
    .line 52
    sget-object p2, LY/x;->b:Ljava/lang/String;

    .line 53
    .line 54
    const-string v1, "zeroflte"

    .line 55
    .line 56
    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 57
    .line 58
    .line 59
    move-result v1

    .line 60
    if-nez v1, :cond_2

    .line 61
    .line 62
    const-string v1, "zerolte"

    .line 63
    .line 64
    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 65
    .line 66
    .line 67
    move-result v1

    .line 68
    if-nez v1, :cond_2

    .line 69
    .line 70
    const-string v1, "zenlte"

    .line 71
    .line 72
    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 73
    .line 74
    .line 75
    move-result v1

    .line 76
    if-nez v1, :cond_2

    .line 77
    .line 78
    const-string v1, "SC-05G"

    .line 79
    .line 80
    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 81
    .line 82
    .line 83
    move-result v1

    .line 84
    if-nez v1, :cond_2

    .line 85
    .line 86
    const-string v1, "marinelteatt"

    .line 87
    .line 88
    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 89
    .line 90
    .line 91
    move-result v1

    .line 92
    if-nez v1, :cond_2

    .line 93
    .line 94
    const-string v1, "404SC"

    .line 95
    .line 96
    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 97
    .line 98
    .line 99
    move-result v1

    .line 100
    if-nez v1, :cond_2

    .line 101
    .line 102
    const-string v1, "SC-04G"

    .line 103
    .line 104
    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 105
    .line 106
    .line 107
    move-result v1

    .line 108
    if-nez v1, :cond_2

    .line 109
    .line 110
    const-string v1, "SCV31"

    .line 111
    .line 112
    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 113
    .line 114
    .line 115
    move-result p2

    .line 116
    if-eqz p2, :cond_3

    .line 117
    .line 118
    :cond_2
    return v0

    .line 119
    :cond_3
    const/16 p2, 0x17

    .line 120
    .line 121
    if-gt p0, p2, :cond_4

    .line 122
    .line 123
    const-string p0, "audio/eac3-joc"

    .line 124
    .line 125
    invoke-virtual {p0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 126
    .line 127
    .line 128
    move-result p0

    .line 129
    if-eqz p0, :cond_4

    .line 130
    .line 131
    const-string p0, "OMX.MTK.AUDIO.DECODER.DSPAC3"

    .line 132
    .line 133
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 134
    .line 135
    .line 136
    move-result p0

    .line 137
    if-eqz p0, :cond_4

    .line 138
    .line 139
    return v0

    .line 140
    :cond_4
    const/4 p0, 0x1

    .line 141
    return p0

    .line 142
    :cond_5
    :goto_0
    return v0
.end method

.method public static i(Landroid/media/MediaCodecInfo;Ljava/lang/String;)Z
    .locals 2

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
    invoke-static {p0}, LE/l0;->x(Landroid/media/MediaCodecInfo;)Z

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    return p0

    .line 12
    :cond_0
    invoke-static {p1}, LV/F;->h(Ljava/lang/String;)Z

    .line 13
    .line 14
    .line 15
    move-result p1

    .line 16
    const/4 v0, 0x1

    .line 17
    if-eqz p1, :cond_1

    .line 18
    .line 19
    return v0

    .line 20
    :cond_1
    invoke-virtual {p0}, Landroid/media/MediaCodecInfo;->getName()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    invoke-static {p0}, Landroid/support/v4/media/session/b;->a0(Ljava/lang/String;)Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    const-string p1, "arc."

    .line 29
    .line 30
    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 31
    .line 32
    .line 33
    move-result p1

    .line 34
    const/4 v1, 0x0

    .line 35
    if-eqz p1, :cond_2

    .line 36
    .line 37
    return v1

    .line 38
    :cond_2
    const-string p1, "omx.google."

    .line 39
    .line 40
    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 41
    .line 42
    .line 43
    move-result p1

    .line 44
    if-nez p1, :cond_5

    .line 45
    .line 46
    const-string p1, "omx.ffmpeg."

    .line 47
    .line 48
    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 49
    .line 50
    .line 51
    move-result p1

    .line 52
    if-nez p1, :cond_5

    .line 53
    .line 54
    const-string p1, "omx.sec."

    .line 55
    .line 56
    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 57
    .line 58
    .line 59
    move-result p1

    .line 60
    if-eqz p1, :cond_3

    .line 61
    .line 62
    const-string p1, ".sw."

    .line 63
    .line 64
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 65
    .line 66
    .line 67
    move-result p1

    .line 68
    if-nez p1, :cond_5

    .line 69
    .line 70
    :cond_3
    const-string p1, "omx.qcom.video.decoder.hevcswvdec"

    .line 71
    .line 72
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 73
    .line 74
    .line 75
    move-result p1

    .line 76
    if-nez p1, :cond_5

    .line 77
    .line 78
    const-string p1, "c2.android."

    .line 79
    .line 80
    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 81
    .line 82
    .line 83
    move-result p1

    .line 84
    if-nez p1, :cond_5

    .line 85
    .line 86
    const-string p1, "c2.google."

    .line 87
    .line 88
    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 89
    .line 90
    .line 91
    move-result p1

    .line 92
    if-nez p1, :cond_5

    .line 93
    .line 94
    const-string p1, "omx."

    .line 95
    .line 96
    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 97
    .line 98
    .line 99
    move-result p1

    .line 100
    if-nez p1, :cond_4

    .line 101
    .line 102
    const-string p1, "c2."

    .line 103
    .line 104
    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 105
    .line 106
    .line 107
    move-result p0

    .line 108
    if-nez p0, :cond_4

    .line 109
    .line 110
    goto :goto_0

    .line 111
    :cond_4
    const/4 v0, 0x0

    .line 112
    :cond_5
    :goto_0
    return v0
.end method
