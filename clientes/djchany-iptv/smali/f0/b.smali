.class public final Lf0/b;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final c:Lf0/b;

.field public static final d:LG1/Y;

.field public static final e:LG1/d0;


# instance fields
.field public final a:Landroid/util/SparseArray;

.field public final b:I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 1
    const/4 v0, 0x3

    .line 2
    new-instance v1, Lf0/b;

    .line 3
    .line 4
    sget-object v2, Lf0/a;->d:Lf0/a;

    .line 5
    .line 6
    invoke-static {v2}, LG1/G;->o(Ljava/lang/Object;)LG1/Y;

    .line 7
    .line 8
    .line 9
    move-result-object v2

    .line 10
    invoke-direct {v1, v2}, Lf0/b;-><init>(LG1/Y;)V

    .line 11
    .line 12
    .line 13
    sput-object v1, Lf0/b;->c:Lf0/b;

    .line 14
    .line 15
    const/4 v1, 0x2

    .line 16
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    const/4 v3, 0x5

    .line 21
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 22
    .line 23
    .line 24
    move-result-object v3

    .line 25
    const/4 v4, 0x6

    .line 26
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 27
    .line 28
    .line 29
    move-result-object v4

    .line 30
    new-array v5, v0, [Ljava/lang/Object;

    .line 31
    .line 32
    const/4 v6, 0x0

    .line 33
    aput-object v2, v5, v6

    .line 34
    .line 35
    const/4 v2, 0x1

    .line 36
    aput-object v3, v5, v2

    .line 37
    .line 38
    aput-object v4, v5, v1

    .line 39
    .line 40
    invoke-static {v0, v5}, LG1/q;->b(I[Ljava/lang/Object;)V

    .line 41
    .line 42
    .line 43
    invoke-static {v0, v5}, LG1/G;->g(I[Ljava/lang/Object;)LG1/Y;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    sput-object v0, Lf0/b;->d:LG1/Y;

    .line 48
    .line 49
    new-instance v0, LA0/b;

    .line 50
    .line 51
    const/4 v1, 0x4

    .line 52
    invoke-direct {v0, v1}, LA0/b;-><init>(I)V

    .line 53
    .line 54
    .line 55
    invoke-virtual {v0, v3, v4}, LA0/b;->g(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 56
    .line 57
    .line 58
    const/16 v1, 0x11

    .line 59
    .line 60
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 61
    .line 62
    .line 63
    move-result-object v1

    .line 64
    invoke-virtual {v0, v1, v4}, LA0/b;->g(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 65
    .line 66
    .line 67
    const/4 v1, 0x7

    .line 68
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 69
    .line 70
    .line 71
    move-result-object v1

    .line 72
    invoke-virtual {v0, v1, v4}, LA0/b;->g(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 73
    .line 74
    .line 75
    const/16 v1, 0x1e

    .line 76
    .line 77
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 78
    .line 79
    .line 80
    move-result-object v1

    .line 81
    const/16 v2, 0xa

    .line 82
    .line 83
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 84
    .line 85
    .line 86
    move-result-object v2

    .line 87
    invoke-virtual {v0, v1, v2}, LA0/b;->g(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 88
    .line 89
    .line 90
    const/16 v1, 0x12

    .line 91
    .line 92
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 93
    .line 94
    .line 95
    move-result-object v1

    .line 96
    invoke-virtual {v0, v1, v4}, LA0/b;->g(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 97
    .line 98
    .line 99
    const/16 v1, 0x8

    .line 100
    .line 101
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 102
    .line 103
    .line 104
    move-result-object v2

    .line 105
    invoke-virtual {v0, v4, v2}, LA0/b;->g(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 106
    .line 107
    .line 108
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 109
    .line 110
    .line 111
    move-result-object v2

    .line 112
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 113
    .line 114
    .line 115
    move-result-object v3

    .line 116
    invoke-virtual {v0, v2, v3}, LA0/b;->g(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 117
    .line 118
    .line 119
    const/16 v2, 0xe

    .line 120
    .line 121
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 122
    .line 123
    .line 124
    move-result-object v2

    .line 125
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 126
    .line 127
    .line 128
    move-result-object v1

    .line 129
    invoke-virtual {v0, v2, v1}, LA0/b;->g(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 130
    .line 131
    .line 132
    invoke-virtual {v0}, LA0/b;->a()LG1/d0;

    .line 133
    .line 134
    .line 135
    move-result-object v0

    .line 136
    sput-object v0, Lf0/b;->e:LG1/d0;

    .line 137
    .line 138
    return-void
.end method

.method public constructor <init>(LG1/Y;)V
    .locals 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Landroid/util/SparseArray;

    .line 5
    .line 6
    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lf0/b;->a:Landroid/util/SparseArray;

    .line 10
    .line 11
    const/4 v0, 0x0

    .line 12
    const/4 v1, 0x0

    .line 13
    :goto_0
    iget v2, p1, LG1/Y;->j:I

    .line 14
    .line 15
    if-ge v1, v2, :cond_0

    .line 16
    .line 17
    invoke-virtual {p1, v1}, LG1/Y;->get(I)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    check-cast v2, Lf0/a;

    .line 22
    .line 23
    iget-object v3, p0, Lf0/b;->a:Landroid/util/SparseArray;

    .line 24
    .line 25
    iget v4, v2, Lf0/a;->a:I

    .line 26
    .line 27
    invoke-virtual {v3, v4, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 28
    .line 29
    .line 30
    add-int/lit8 v1, v1, 0x1

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_0
    const/4 p1, 0x0

    .line 34
    :goto_1
    iget-object v1, p0, Lf0/b;->a:Landroid/util/SparseArray;

    .line 35
    .line 36
    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    .line 37
    .line 38
    .line 39
    move-result v1

    .line 40
    if-ge v0, v1, :cond_1

    .line 41
    .line 42
    iget-object v1, p0, Lf0/b;->a:Landroid/util/SparseArray;

    .line 43
    .line 44
    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    move-result-object v1

    .line 48
    check-cast v1, Lf0/a;

    .line 49
    .line 50
    iget v1, v1, Lf0/a;->b:I

    .line 51
    .line 52
    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    .line 53
    .line 54
    .line 55
    move-result p1

    .line 56
    add-int/lit8 v0, v0, 0x1

    .line 57
    .line 58
    goto :goto_1

    .line 59
    :cond_1
    iput p1, p0, Lf0/b;->b:I

    .line 60
    .line 61
    return-void
.end method

.method public static a([II)LG1/Y;
    .locals 4

    .line 1
    invoke-static {}, LG1/G;->h()LG1/D;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-nez p0, :cond_0

    .line 7
    .line 8
    new-array p0, v1, [I

    .line 9
    .line 10
    :cond_0
    :goto_0
    array-length v2, p0

    .line 11
    if-ge v1, v2, :cond_1

    .line 12
    .line 13
    aget v2, p0, v1

    .line 14
    .line 15
    new-instance v3, Lf0/a;

    .line 16
    .line 17
    invoke-direct {v3, v2, p1}, Lf0/a;-><init>(II)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {v0, v3}, LG1/A;->a(Ljava/lang/Object;)V

    .line 21
    .line 22
    .line 23
    add-int/lit8 v1, v1, 0x1

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_1
    invoke-virtual {v0}, LG1/D;->g()LG1/Y;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    return-object p0
.end method

.method public static b(Landroid/content/Context;LV/c;LE/d;)Lf0/b;
    .locals 2

    .line 1
    new-instance v0, Landroid/content/IntentFilter;

    .line 2
    .line 3
    const-string v1, "android.media.action.HDMI_AUDIO_PLUG"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    const/4 v1, 0x0

    .line 9
    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-static {p0, v0, p1, p2}, Lf0/b;->c(Landroid/content/Context;Landroid/content/Intent;LV/c;LE/d;)Lf0/b;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    return-object p0
.end method

.method public static c(Landroid/content/Context;Landroid/content/Intent;LV/c;LE/d;)Lf0/b;
    .locals 16

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    const/4 v1, 0x2

    .line 4
    const/4 v2, 0x0

    .line 5
    const/4 v3, 0x1

    .line 6
    const-string v4, "audio"

    .line 7
    .line 8
    move-object/from16 v5, p0

    .line 9
    .line 10
    invoke-virtual {v5, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object v4

    .line 14
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 15
    .line 16
    .line 17
    check-cast v4, Landroid/media/AudioManager;

    .line 18
    .line 19
    const/16 v6, 0x21

    .line 20
    .line 21
    if-eqz p3, :cond_0

    .line 22
    .line 23
    move-object/from16 v8, p3

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    sget v7, LY/x;->a:I

    .line 27
    .line 28
    const/4 v8, 0x0

    .line 29
    if-lt v7, v6, :cond_2

    .line 30
    .line 31
    :try_start_0
    invoke-virtual/range {p2 .. p2}, LV/c;->a()LE/d;

    .line 32
    .line 33
    .line 34
    move-result-object v7

    .line 35
    iget-object v7, v7, LE/d;->h:Ljava/lang/Object;

    .line 36
    .line 37
    check-cast v7, Landroid/media/AudioAttributes;

    .line 38
    .line 39
    invoke-static {v4, v7}, LF/d;->f(Landroid/media/AudioManager;Landroid/media/AudioAttributes;)Ljava/util/List;

    .line 40
    .line 41
    .line 42
    move-result-object v7
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 43
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    .line 44
    .line 45
    .line 46
    move-result v9

    .line 47
    if-eqz v9, :cond_1

    .line 48
    .line 49
    goto :goto_0

    .line 50
    :cond_1
    new-instance v8, LE/d;

    .line 51
    .line 52
    invoke-interface {v7, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    move-result-object v7

    .line 56
    invoke-static {v7}, LF/b;->g(Ljava/lang/Object;)Landroid/media/AudioDeviceInfo;

    .line 57
    .line 58
    .line 59
    move-result-object v7

    .line 60
    const/16 v9, 0x18

    .line 61
    .line 62
    invoke-direct {v8, v9, v7}, LE/d;-><init>(ILjava/lang/Object;)V

    .line 63
    .line 64
    .line 65
    goto :goto_0

    .line 66
    :catch_0
    nop

    .line 67
    :cond_2
    :goto_0
    sget v7, LY/x;->a:I

    .line 68
    .line 69
    const-string v9, "android.hardware.type.automotive"

    .line 70
    .line 71
    const/16 v10, 0x17

    .line 72
    .line 73
    sget-object v11, Lf0/b;->e:LG1/d0;

    .line 74
    .line 75
    const/16 v12, 0xc

    .line 76
    .line 77
    if-lt v7, v6, :cond_9

    .line 78
    .line 79
    invoke-static/range {p0 .. p0}, LY/x;->K(Landroid/content/Context;)Z

    .line 80
    .line 81
    .line 82
    move-result v13

    .line 83
    if-nez v13, :cond_3

    .line 84
    .line 85
    if-lt v7, v10, :cond_9

    .line 86
    .line 87
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 88
    .line 89
    .line 90
    move-result-object v13

    .line 91
    invoke-virtual {v13, v9}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    .line 92
    .line 93
    .line 94
    move-result v13

    .line 95
    if-eqz v13, :cond_9

    .line 96
    .line 97
    :cond_3
    invoke-virtual/range {p2 .. p2}, LV/c;->a()LE/d;

    .line 98
    .line 99
    .line 100
    move-result-object v0

    .line 101
    iget-object v0, v0, LE/d;->h:Ljava/lang/Object;

    .line 102
    .line 103
    check-cast v0, Landroid/media/AudioAttributes;

    .line 104
    .line 105
    invoke-static {v4, v0}, LF/d;->i(Landroid/media/AudioManager;Landroid/media/AudioAttributes;)Ljava/util/List;

    .line 106
    .line 107
    .line 108
    move-result-object v0

    .line 109
    new-instance v4, Lf0/b;

    .line 110
    .line 111
    new-instance v5, Ljava/util/HashMap;

    .line 112
    .line 113
    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 114
    .line 115
    .line 116
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 117
    .line 118
    .line 119
    move-result-object v1

    .line 120
    new-instance v6, Ljava/util/HashSet;

    .line 121
    .line 122
    filled-new-array {v12}, [I

    .line 123
    .line 124
    .line 125
    move-result-object v7

    .line 126
    invoke-static {v7}, Landroid/support/v4/media/session/b;->c([I)Ljava/util/List;

    .line 127
    .line 128
    .line 129
    move-result-object v7

    .line 130
    invoke-direct {v6, v7}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 131
    .line 132
    .line 133
    invoke-virtual {v5, v1, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 134
    .line 135
    .line 136
    :goto_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 137
    .line 138
    .line 139
    move-result v1

    .line 140
    if-ge v2, v1, :cond_7

    .line 141
    .line 142
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 143
    .line 144
    .line 145
    move-result-object v1

    .line 146
    invoke-static {v1}, Le0/i;->c(Ljava/lang/Object;)Landroid/media/AudioProfile;

    .line 147
    .line 148
    .line 149
    move-result-object v1

    .line 150
    invoke-static {v1}, Le0/i;->b(Landroid/media/AudioProfile;)I

    .line 151
    .line 152
    .line 153
    move-result v6

    .line 154
    if-ne v6, v3, :cond_4

    .line 155
    .line 156
    goto :goto_2

    .line 157
    :cond_4
    invoke-static {v1}, Le0/i;->q(Landroid/media/AudioProfile;)I

    .line 158
    .line 159
    .line 160
    move-result v6

    .line 161
    invoke-static {v6}, LY/x;->H(I)Z

    .line 162
    .line 163
    .line 164
    move-result v7

    .line 165
    if-nez v7, :cond_5

    .line 166
    .line 167
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 168
    .line 169
    .line 170
    move-result-object v7

    .line 171
    invoke-virtual {v11, v7}, LG1/d0;->containsKey(Ljava/lang/Object;)Z

    .line 172
    .line 173
    .line 174
    move-result v7

    .line 175
    if-nez v7, :cond_5

    .line 176
    .line 177
    goto :goto_2

    .line 178
    :cond_5
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 179
    .line 180
    .line 181
    move-result-object v7

    .line 182
    invoke-virtual {v5, v7}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 183
    .line 184
    .line 185
    move-result v7

    .line 186
    if-eqz v7, :cond_6

    .line 187
    .line 188
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 189
    .line 190
    .line 191
    move-result-object v6

    .line 192
    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 193
    .line 194
    .line 195
    move-result-object v6

    .line 196
    check-cast v6, Ljava/util/Set;

    .line 197
    .line 198
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 199
    .line 200
    .line 201
    invoke-static {v1}, Le0/i;->p(Landroid/media/AudioProfile;)[I

    .line 202
    .line 203
    .line 204
    move-result-object v1

    .line 205
    invoke-static {v1}, Landroid/support/v4/media/session/b;->c([I)Ljava/util/List;

    .line 206
    .line 207
    .line 208
    move-result-object v1

    .line 209
    invoke-interface {v6, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 210
    .line 211
    .line 212
    goto :goto_2

    .line 213
    :cond_6
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 214
    .line 215
    .line 216
    move-result-object v6

    .line 217
    new-instance v7, Ljava/util/HashSet;

    .line 218
    .line 219
    invoke-static {v1}, Le0/i;->p(Landroid/media/AudioProfile;)[I

    .line 220
    .line 221
    .line 222
    move-result-object v1

    .line 223
    invoke-static {v1}, Landroid/support/v4/media/session/b;->c([I)Ljava/util/List;

    .line 224
    .line 225
    .line 226
    move-result-object v1

    .line 227
    invoke-direct {v7, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 228
    .line 229
    .line 230
    invoke-virtual {v5, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 231
    .line 232
    .line 233
    :goto_2
    add-int/2addr v2, v3

    .line 234
    goto :goto_1

    .line 235
    :cond_7
    invoke-static {}, LG1/G;->h()LG1/D;

    .line 236
    .line 237
    .line 238
    move-result-object v0

    .line 239
    invoke-virtual {v5}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    .line 240
    .line 241
    .line 242
    move-result-object v1

    .line 243
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 244
    .line 245
    .line 246
    move-result-object v1

    .line 247
    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 248
    .line 249
    .line 250
    move-result v2

    .line 251
    if-eqz v2, :cond_8

    .line 252
    .line 253
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 254
    .line 255
    .line 256
    move-result-object v2

    .line 257
    check-cast v2, Ljava/util/Map$Entry;

    .line 258
    .line 259
    new-instance v3, Lf0/a;

    .line 260
    .line 261
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 262
    .line 263
    .line 264
    move-result-object v5

    .line 265
    check-cast v5, Ljava/lang/Integer;

    .line 266
    .line 267
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 268
    .line 269
    .line 270
    move-result v5

    .line 271
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 272
    .line 273
    .line 274
    move-result-object v2

    .line 275
    check-cast v2, Ljava/util/Set;

    .line 276
    .line 277
    invoke-direct {v3, v5, v2}, Lf0/a;-><init>(ILjava/util/Set;)V

    .line 278
    .line 279
    .line 280
    invoke-virtual {v0, v3}, LG1/A;->a(Ljava/lang/Object;)V

    .line 281
    .line 282
    .line 283
    goto :goto_3

    .line 284
    :cond_8
    invoke-virtual {v0}, LG1/D;->g()LG1/Y;

    .line 285
    .line 286
    .line 287
    move-result-object v0

    .line 288
    invoke-direct {v4, v0}, Lf0/b;-><init>(LG1/Y;)V

    .line 289
    .line 290
    .line 291
    return-object v4

    .line 292
    :cond_9
    const/4 v13, 0x4

    .line 293
    if-lt v7, v10, :cond_e

    .line 294
    .line 295
    if-nez v8, :cond_a

    .line 296
    .line 297
    invoke-static {v4}, LF/b;->t(Landroid/media/AudioManager;)[Landroid/media/AudioDeviceInfo;

    .line 298
    .line 299
    .line 300
    move-result-object v4

    .line 301
    goto :goto_4

    .line 302
    :cond_a
    new-array v4, v3, [Landroid/media/AudioDeviceInfo;

    .line 303
    .line 304
    iget-object v8, v8, LE/d;->h:Ljava/lang/Object;

    .line 305
    .line 306
    check-cast v8, Landroid/media/AudioDeviceInfo;

    .line 307
    .line 308
    aput-object v8, v4, v2

    .line 309
    .line 310
    :goto_4
    new-instance v8, LG1/I;

    .line 311
    .line 312
    invoke-direct {v8, v13}, LG1/A;-><init>(I)V

    .line 313
    .line 314
    .line 315
    const/16 v14, 0x8

    .line 316
    .line 317
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 318
    .line 319
    .line 320
    move-result-object v14

    .line 321
    const/4 v15, 0x7

    .line 322
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 323
    .line 324
    .line 325
    move-result-object v15

    .line 326
    new-array v12, v1, [Ljava/lang/Integer;

    .line 327
    .line 328
    aput-object v14, v12, v2

    .line 329
    .line 330
    aput-object v15, v12, v3

    .line 331
    .line 332
    invoke-static {v1, v12}, LG1/q;->b(I[Ljava/lang/Object;)V

    .line 333
    .line 334
    .line 335
    invoke-virtual {v8, v1}, LG1/A;->e(I)V

    .line 336
    .line 337
    .line 338
    iget-object v14, v8, LG1/A;->a:[Ljava/lang/Object;

    .line 339
    .line 340
    iget v15, v8, LG1/A;->b:I

    .line 341
    .line 342
    invoke-static {v12, v2, v14, v15, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 343
    .line 344
    .line 345
    iget v12, v8, LG1/A;->b:I

    .line 346
    .line 347
    add-int/2addr v12, v1

    .line 348
    iput v12, v8, LG1/A;->b:I

    .line 349
    .line 350
    const/16 v12, 0x1f

    .line 351
    .line 352
    if-lt v7, v12, :cond_b

    .line 353
    .line 354
    const/16 v12, 0x1a

    .line 355
    .line 356
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 357
    .line 358
    .line 359
    move-result-object v12

    .line 360
    const/16 v14, 0x1b

    .line 361
    .line 362
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 363
    .line 364
    .line 365
    move-result-object v14

    .line 366
    new-array v15, v1, [Ljava/lang/Integer;

    .line 367
    .line 368
    aput-object v12, v15, v2

    .line 369
    .line 370
    aput-object v14, v15, v3

    .line 371
    .line 372
    invoke-static {v1, v15}, LG1/q;->b(I[Ljava/lang/Object;)V

    .line 373
    .line 374
    .line 375
    invoke-virtual {v8, v1}, LG1/A;->e(I)V

    .line 376
    .line 377
    .line 378
    iget-object v12, v8, LG1/A;->a:[Ljava/lang/Object;

    .line 379
    .line 380
    iget v14, v8, LG1/A;->b:I

    .line 381
    .line 382
    invoke-static {v15, v2, v12, v14, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 383
    .line 384
    .line 385
    iget v12, v8, LG1/A;->b:I

    .line 386
    .line 387
    add-int/2addr v12, v1

    .line 388
    iput v12, v8, LG1/A;->b:I

    .line 389
    .line 390
    :cond_b
    if-lt v7, v6, :cond_c

    .line 391
    .line 392
    const/16 v6, 0x1e

    .line 393
    .line 394
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 395
    .line 396
    .line 397
    move-result-object v6

    .line 398
    invoke-virtual {v8, v6}, LG1/A;->a(Ljava/lang/Object;)V

    .line 399
    .line 400
    .line 401
    :cond_c
    invoke-virtual {v8}, LG1/I;->g()LG1/J;

    .line 402
    .line 403
    .line 404
    move-result-object v6

    .line 405
    array-length v7, v4

    .line 406
    const/4 v8, 0x0

    .line 407
    :goto_5
    if-ge v8, v7, :cond_e

    .line 408
    .line 409
    aget-object v12, v4, v8

    .line 410
    .line 411
    invoke-static {v12}, LF/b;->d(Landroid/media/AudioDeviceInfo;)I

    .line 412
    .line 413
    .line 414
    move-result v12

    .line 415
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 416
    .line 417
    .line 418
    move-result-object v12

    .line 419
    invoke-virtual {v6, v12}, LG1/B;->contains(Ljava/lang/Object;)Z

    .line 420
    .line 421
    .line 422
    move-result v12

    .line 423
    if-eqz v12, :cond_d

    .line 424
    .line 425
    sget-object v0, Lf0/b;->c:Lf0/b;

    .line 426
    .line 427
    return-object v0

    .line 428
    :cond_d
    add-int/2addr v8, v3

    .line 429
    goto :goto_5

    .line 430
    :cond_e
    new-instance v4, LG1/I;

    .line 431
    .line 432
    invoke-direct {v4, v13}, LG1/A;-><init>(I)V

    .line 433
    .line 434
    .line 435
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 436
    .line 437
    .line 438
    move-result-object v6

    .line 439
    invoke-virtual {v4, v6}, LG1/A;->a(Ljava/lang/Object;)V

    .line 440
    .line 441
    .line 442
    sget v6, LY/x;->a:I

    .line 443
    .line 444
    const/16 v7, 0x1d

    .line 445
    .line 446
    const/16 v8, 0xa

    .line 447
    .line 448
    if-lt v6, v7, :cond_14

    .line 449
    .line 450
    invoke-static/range {p0 .. p0}, LY/x;->K(Landroid/content/Context;)Z

    .line 451
    .line 452
    .line 453
    move-result v7

    .line 454
    if-nez v7, :cond_f

    .line 455
    .line 456
    if-lt v6, v10, :cond_14

    .line 457
    .line 458
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 459
    .line 460
    .line 461
    move-result-object v6

    .line 462
    invoke-virtual {v6, v9}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    .line 463
    .line 464
    .line 465
    move-result v6

    .line 466
    if-eqz v6, :cond_14

    .line 467
    .line 468
    :cond_f
    invoke-static {}, LG1/G;->h()LG1/D;

    .line 469
    .line 470
    .line 471
    move-result-object v0

    .line 472
    iget-object v3, v11, LG1/d0;->h:LG1/b0;

    .line 473
    .line 474
    if-nez v3, :cond_10

    .line 475
    .line 476
    new-instance v3, LG1/c0;

    .line 477
    .line 478
    iget-object v5, v11, LG1/d0;->k:[Ljava/lang/Object;

    .line 479
    .line 480
    iget v6, v11, LG1/d0;->l:I

    .line 481
    .line 482
    invoke-direct {v3, v5, v2, v6}, LG1/c0;-><init>([Ljava/lang/Object;II)V

    .line 483
    .line 484
    .line 485
    new-instance v2, LG1/b0;

    .line 486
    .line 487
    invoke-direct {v2, v11, v3}, LG1/b0;-><init>(LG1/d0;LG1/c0;)V

    .line 488
    .line 489
    .line 490
    iput-object v2, v11, LG1/d0;->h:LG1/b0;

    .line 491
    .line 492
    move-object v3, v2

    .line 493
    :cond_10
    invoke-virtual {v3}, LG1/b0;->k()LG1/n0;

    .line 494
    .line 495
    .line 496
    move-result-object v2

    .line 497
    :cond_11
    :goto_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 498
    .line 499
    .line 500
    move-result v3

    .line 501
    if-eqz v3, :cond_13

    .line 502
    .line 503
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 504
    .line 505
    .line 506
    move-result-object v3

    .line 507
    check-cast v3, Ljava/lang/Integer;

    .line 508
    .line 509
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 510
    .line 511
    .line 512
    move-result v5

    .line 513
    sget v6, LY/x;->a:I

    .line 514
    .line 515
    invoke-static {v5}, LY/x;->o(I)I

    .line 516
    .line 517
    .line 518
    move-result v7

    .line 519
    if-ge v6, v7, :cond_12

    .line 520
    .line 521
    goto :goto_6

    .line 522
    :cond_12
    new-instance v6, Landroid/media/AudioFormat$Builder;

    .line 523
    .line 524
    invoke-direct {v6}, Landroid/media/AudioFormat$Builder;-><init>()V

    .line 525
    .line 526
    .line 527
    const/16 v7, 0xc

    .line 528
    .line 529
    invoke-virtual {v6, v7}, Landroid/media/AudioFormat$Builder;->setChannelMask(I)Landroid/media/AudioFormat$Builder;

    .line 530
    .line 531
    .line 532
    move-result-object v6

    .line 533
    invoke-virtual {v6, v5}, Landroid/media/AudioFormat$Builder;->setEncoding(I)Landroid/media/AudioFormat$Builder;

    .line 534
    .line 535
    .line 536
    move-result-object v5

    .line 537
    const v6, 0xbb80

    .line 538
    .line 539
    .line 540
    invoke-virtual {v5, v6}, Landroid/media/AudioFormat$Builder;->setSampleRate(I)Landroid/media/AudioFormat$Builder;

    .line 541
    .line 542
    .line 543
    move-result-object v5

    .line 544
    invoke-virtual {v5}, Landroid/media/AudioFormat$Builder;->build()Landroid/media/AudioFormat;

    .line 545
    .line 546
    .line 547
    move-result-object v5

    .line 548
    invoke-virtual/range {p2 .. p2}, LV/c;->a()LE/d;

    .line 549
    .line 550
    .line 551
    move-result-object v6

    .line 552
    iget-object v6, v6, LE/d;->h:Ljava/lang/Object;

    .line 553
    .line 554
    check-cast v6, Landroid/media/AudioAttributes;

    .line 555
    .line 556
    invoke-static {v5, v6}, LE/l0;->u(Landroid/media/AudioFormat;Landroid/media/AudioAttributes;)Z

    .line 557
    .line 558
    .line 559
    move-result v5

    .line 560
    if-eqz v5, :cond_11

    .line 561
    .line 562
    invoke-virtual {v0, v3}, LG1/A;->a(Ljava/lang/Object;)V

    .line 563
    .line 564
    .line 565
    goto :goto_6

    .line 566
    :cond_13
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 567
    .line 568
    .line 569
    move-result-object v1

    .line 570
    invoke-virtual {v0, v1}, LG1/A;->a(Ljava/lang/Object;)V

    .line 571
    .line 572
    .line 573
    invoke-virtual {v0}, LG1/D;->g()LG1/Y;

    .line 574
    .line 575
    .line 576
    move-result-object v0

    .line 577
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 578
    .line 579
    .line 580
    invoke-virtual {v4, v0}, LG1/A;->d(Ljava/util/List;)V

    .line 581
    .line 582
    .line 583
    new-instance v0, Lf0/b;

    .line 584
    .line 585
    invoke-virtual {v4}, LG1/I;->g()LG1/J;

    .line 586
    .line 587
    .line 588
    move-result-object v1

    .line 589
    invoke-static {v1}, Landroid/support/v4/media/session/b;->Y(Ljava/util/Collection;)[I

    .line 590
    .line 591
    .line 592
    move-result-object v1

    .line 593
    invoke-static {v1, v8}, Lf0/b;->a([II)LG1/Y;

    .line 594
    .line 595
    .line 596
    move-result-object v1

    .line 597
    invoke-direct {v0, v1}, Lf0/b;-><init>(LG1/Y;)V

    .line 598
    .line 599
    .line 600
    return-object v0

    .line 601
    :cond_14
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 602
    .line 603
    .line 604
    move-result-object v1

    .line 605
    const-string v5, "use_external_surround_sound_flag"

    .line 606
    .line 607
    invoke-static {v1, v5, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    .line 608
    .line 609
    .line 610
    move-result v5

    .line 611
    if-ne v5, v3, :cond_15

    .line 612
    .line 613
    const/4 v5, 0x1

    .line 614
    goto :goto_7

    .line 615
    :cond_15
    const/4 v5, 0x0

    .line 616
    :goto_7
    if-nez v5, :cond_16

    .line 617
    .line 618
    sget-object v6, LY/x;->c:Ljava/lang/String;

    .line 619
    .line 620
    const-string v7, "Amazon"

    .line 621
    .line 622
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 623
    .line 624
    .line 625
    move-result v7

    .line 626
    if-nez v7, :cond_16

    .line 627
    .line 628
    const-string v7, "Xiaomi"

    .line 629
    .line 630
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 631
    .line 632
    .line 633
    move-result v6

    .line 634
    if-eqz v6, :cond_17

    .line 635
    .line 636
    :cond_16
    const-string v6, "external_surround_sound_enabled"

    .line 637
    .line 638
    invoke-static {v1, v6, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    .line 639
    .line 640
    .line 641
    move-result v1

    .line 642
    if-ne v1, v3, :cond_17

    .line 643
    .line 644
    sget-object v1, Lf0/b;->d:LG1/Y;

    .line 645
    .line 646
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 647
    .line 648
    .line 649
    invoke-virtual {v4, v1}, LG1/A;->d(Ljava/util/List;)V

    .line 650
    .line 651
    .line 652
    :cond_17
    if-eqz v0, :cond_19

    .line 653
    .line 654
    if-nez v5, :cond_19

    .line 655
    .line 656
    const-string v1, "android.media.extra.AUDIO_PLUG_STATE"

    .line 657
    .line 658
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    .line 659
    .line 660
    .line 661
    move-result v1

    .line 662
    if-ne v1, v3, :cond_19

    .line 663
    .line 664
    const-string v1, "android.media.extra.ENCODINGS"

    .line 665
    .line 666
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getIntArrayExtra(Ljava/lang/String;)[I

    .line 667
    .line 668
    .line 669
    move-result-object v1

    .line 670
    if-eqz v1, :cond_18

    .line 671
    .line 672
    invoke-static {v1}, Landroid/support/v4/media/session/b;->c([I)Ljava/util/List;

    .line 673
    .line 674
    .line 675
    move-result-object v1

    .line 676
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 677
    .line 678
    .line 679
    invoke-virtual {v4, v1}, LG1/A;->d(Ljava/util/List;)V

    .line 680
    .line 681
    .line 682
    :cond_18
    new-instance v1, Lf0/b;

    .line 683
    .line 684
    invoke-virtual {v4}, LG1/I;->g()LG1/J;

    .line 685
    .line 686
    .line 687
    move-result-object v2

    .line 688
    invoke-static {v2}, Landroid/support/v4/media/session/b;->Y(Ljava/util/Collection;)[I

    .line 689
    .line 690
    .line 691
    move-result-object v2

    .line 692
    const-string v3, "android.media.extra.MAX_CHANNEL_COUNT"

    .line 693
    .line 694
    invoke-virtual {v0, v3, v8}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    .line 695
    .line 696
    .line 697
    move-result v0

    .line 698
    invoke-static {v2, v0}, Lf0/b;->a([II)LG1/Y;

    .line 699
    .line 700
    .line 701
    move-result-object v0

    .line 702
    invoke-direct {v1, v0}, Lf0/b;-><init>(LG1/Y;)V

    .line 703
    .line 704
    .line 705
    return-object v1

    .line 706
    :cond_19
    new-instance v0, Lf0/b;

    .line 707
    .line 708
    invoke-virtual {v4}, LG1/I;->g()LG1/J;

    .line 709
    .line 710
    .line 711
    move-result-object v1

    .line 712
    invoke-static {v1}, Landroid/support/v4/media/session/b;->Y(Ljava/util/Collection;)[I

    .line 713
    .line 714
    .line 715
    move-result-object v1

    .line 716
    invoke-static {v1, v8}, Lf0/b;->a([II)LG1/Y;

    .line 717
    .line 718
    .line 719
    move-result-object v1

    .line 720
    invoke-direct {v0, v1}, Lf0/b;-><init>(LG1/Y;)V

    .line 721
    .line 722
    .line 723
    return-object v0
.end method


# virtual methods
.method public final d(LV/c;LV/o;)Landroid/util/Pair;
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
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    iget-object v3, v1, LV/o;->k:Ljava/lang/String;

    .line 11
    .line 12
    invoke-static {v2, v3}, LV/F;->b(Ljava/lang/String;Ljava/lang/String;)I

    .line 13
    .line 14
    .line 15
    move-result v2

    .line 16
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 17
    .line 18
    .line 19
    move-result-object v3

    .line 20
    sget-object v4, Lf0/b;->e:LG1/d0;

    .line 21
    .line 22
    invoke-virtual {v4, v3}, LG1/d0;->containsKey(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    move-result v3

    .line 26
    const/4 v5, 0x0

    .line 27
    if-nez v3, :cond_0

    .line 28
    .line 29
    return-object v5

    .line 30
    :cond_0
    const/4 v3, 0x7

    .line 31
    const/16 v7, 0x8

    .line 32
    .line 33
    const/16 v8, 0x12

    .line 34
    .line 35
    if-ne v2, v8, :cond_1

    .line 36
    .line 37
    invoke-virtual {v0, v8}, Lf0/b;->e(I)Z

    .line 38
    .line 39
    .line 40
    move-result v9

    .line 41
    if-nez v9, :cond_1

    .line 42
    .line 43
    const/4 v2, 0x6

    .line 44
    goto :goto_0

    .line 45
    :cond_1
    if-ne v2, v7, :cond_2

    .line 46
    .line 47
    invoke-virtual {v0, v7}, Lf0/b;->e(I)Z

    .line 48
    .line 49
    .line 50
    move-result v9

    .line 51
    if-eqz v9, :cond_3

    .line 52
    .line 53
    :cond_2
    const/16 v9, 0x1e

    .line 54
    .line 55
    if-ne v2, v9, :cond_4

    .line 56
    .line 57
    invoke-virtual {v0, v9}, Lf0/b;->e(I)Z

    .line 58
    .line 59
    .line 60
    move-result v9

    .line 61
    if-nez v9, :cond_4

    .line 62
    .line 63
    :cond_3
    const/4 v2, 0x7

    .line 64
    :cond_4
    :goto_0
    invoke-virtual {v0, v2}, Lf0/b;->e(I)Z

    .line 65
    .line 66
    .line 67
    move-result v9

    .line 68
    if-nez v9, :cond_5

    .line 69
    .line 70
    return-object v5

    .line 71
    :cond_5
    iget-object v9, v0, Lf0/b;->a:Landroid/util/SparseArray;

    .line 72
    .line 73
    invoke-virtual {v9, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    move-result-object v9

    .line 77
    check-cast v9, Lf0/a;

    .line 78
    .line 79
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 80
    .line 81
    .line 82
    const/4 v10, -0x1

    .line 83
    const/4 v11, 0x1

    .line 84
    const/4 v12, 0x0

    .line 85
    const/16 v13, 0xa

    .line 86
    .line 87
    iget v14, v9, Lf0/a;->b:I

    .line 88
    .line 89
    iget-object v15, v9, Lf0/a;->c:LG1/J;

    .line 90
    .line 91
    iget v6, v1, LV/o;->C:I

    .line 92
    .line 93
    if-eq v6, v10, :cond_b

    .line 94
    .line 95
    if-ne v2, v8, :cond_6

    .line 96
    .line 97
    goto :goto_2

    .line 98
    :cond_6
    iget-object v1, v1, LV/o;->n:Ljava/lang/String;

    .line 99
    .line 100
    const-string v4, "audio/vnd.dts.uhd;profile=p2"

    .line 101
    .line 102
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 103
    .line 104
    .line 105
    move-result v1

    .line 106
    if-eqz v1, :cond_7

    .line 107
    .line 108
    sget v1, LY/x;->a:I

    .line 109
    .line 110
    const/16 v4, 0x21

    .line 111
    .line 112
    if-ge v1, v4, :cond_7

    .line 113
    .line 114
    if-le v6, v13, :cond_13

    .line 115
    .line 116
    return-object v5

    .line 117
    :cond_7
    if-nez v15, :cond_8

    .line 118
    .line 119
    if-gt v6, v14, :cond_a

    .line 120
    .line 121
    const/4 v12, 0x1

    .line 122
    goto :goto_1

    .line 123
    :cond_8
    invoke-static {v6}, LY/x;->q(I)I

    .line 124
    .line 125
    .line 126
    move-result v1

    .line 127
    if-nez v1, :cond_9

    .line 128
    .line 129
    goto :goto_1

    .line 130
    :cond_9
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 131
    .line 132
    .line 133
    move-result-object v1

    .line 134
    invoke-virtual {v15, v1}, LG1/B;->contains(Ljava/lang/Object;)Z

    .line 135
    .line 136
    .line 137
    move-result v12

    .line 138
    :cond_a
    :goto_1
    if-nez v12, :cond_13

    .line 139
    .line 140
    return-object v5

    .line 141
    :cond_b
    :goto_2
    iget v1, v1, LV/o;->D:I

    .line 142
    .line 143
    if-eq v1, v10, :cond_c

    .line 144
    .line 145
    goto :goto_3

    .line 146
    :cond_c
    const v1, 0xbb80

    .line 147
    .line 148
    .line 149
    :goto_3
    if-eqz v15, :cond_d

    .line 150
    .line 151
    goto :goto_7

    .line 152
    :cond_d
    sget v6, LY/x;->a:I

    .line 153
    .line 154
    const/16 v8, 0x1d

    .line 155
    .line 156
    iget v9, v9, Lf0/a;->a:I

    .line 157
    .line 158
    if-lt v6, v8, :cond_11

    .line 159
    .line 160
    :goto_4
    if-lez v13, :cond_10

    .line 161
    .line 162
    invoke-static {v13}, LY/x;->q(I)I

    .line 163
    .line 164
    .line 165
    move-result v4

    .line 166
    if-nez v4, :cond_e

    .line 167
    .line 168
    goto :goto_5

    .line 169
    :cond_e
    new-instance v6, Landroid/media/AudioFormat$Builder;

    .line 170
    .line 171
    invoke-direct {v6}, Landroid/media/AudioFormat$Builder;-><init>()V

    .line 172
    .line 173
    .line 174
    invoke-virtual {v6, v9}, Landroid/media/AudioFormat$Builder;->setEncoding(I)Landroid/media/AudioFormat$Builder;

    .line 175
    .line 176
    .line 177
    move-result-object v6

    .line 178
    invoke-virtual {v6, v1}, Landroid/media/AudioFormat$Builder;->setSampleRate(I)Landroid/media/AudioFormat$Builder;

    .line 179
    .line 180
    .line 181
    move-result-object v6

    .line 182
    invoke-virtual {v6, v4}, Landroid/media/AudioFormat$Builder;->setChannelMask(I)Landroid/media/AudioFormat$Builder;

    .line 183
    .line 184
    .line 185
    move-result-object v4

    .line 186
    invoke-virtual {v4}, Landroid/media/AudioFormat$Builder;->build()Landroid/media/AudioFormat;

    .line 187
    .line 188
    .line 189
    move-result-object v4

    .line 190
    invoke-virtual/range {p1 .. p1}, LV/c;->a()LE/d;

    .line 191
    .line 192
    .line 193
    move-result-object v6

    .line 194
    iget-object v6, v6, LE/d;->h:Ljava/lang/Object;

    .line 195
    .line 196
    check-cast v6, Landroid/media/AudioAttributes;

    .line 197
    .line 198
    invoke-static {v4, v6}, LE/l0;->u(Landroid/media/AudioFormat;Landroid/media/AudioAttributes;)Z

    .line 199
    .line 200
    .line 201
    move-result v4

    .line 202
    if-eqz v4, :cond_f

    .line 203
    .line 204
    move v12, v13

    .line 205
    goto :goto_6

    .line 206
    :cond_f
    :goto_5
    add-int/lit8 v13, v13, -0x1

    .line 207
    .line 208
    goto :goto_4

    .line 209
    :cond_10
    :goto_6
    move v14, v12

    .line 210
    goto :goto_7

    .line 211
    :cond_11
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 212
    .line 213
    .line 214
    move-result-object v1

    .line 215
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 216
    .line 217
    .line 218
    move-result-object v6

    .line 219
    invoke-virtual {v4, v1}, LG1/d0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 220
    .line 221
    .line 222
    move-result-object v1

    .line 223
    if-eqz v1, :cond_12

    .line 224
    .line 225
    move-object v6, v1

    .line 226
    :cond_12
    check-cast v6, Ljava/lang/Integer;

    .line 227
    .line 228
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    .line 229
    .line 230
    .line 231
    move-result v14

    .line 232
    :goto_7
    move v6, v14

    .line 233
    :cond_13
    sget v1, LY/x;->a:I

    .line 234
    .line 235
    const/16 v4, 0x1c

    .line 236
    .line 237
    if-gt v1, v4, :cond_16

    .line 238
    .line 239
    if-ne v6, v3, :cond_14

    .line 240
    .line 241
    const/16 v6, 0x8

    .line 242
    .line 243
    goto :goto_8

    .line 244
    :cond_14
    const/4 v3, 0x3

    .line 245
    if-eq v6, v3, :cond_15

    .line 246
    .line 247
    const/4 v3, 0x4

    .line 248
    if-eq v6, v3, :cond_15

    .line 249
    .line 250
    const/4 v3, 0x5

    .line 251
    if-ne v6, v3, :cond_16

    .line 252
    .line 253
    :cond_15
    const/4 v6, 0x6

    .line 254
    :cond_16
    :goto_8
    const/16 v3, 0x1a

    .line 255
    .line 256
    if-gt v1, v3, :cond_17

    .line 257
    .line 258
    const-string v1, "fugu"

    .line 259
    .line 260
    sget-object v3, LY/x;->b:Ljava/lang/String;

    .line 261
    .line 262
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 263
    .line 264
    .line 265
    move-result v1

    .line 266
    if-eqz v1, :cond_17

    .line 267
    .line 268
    if-ne v6, v11, :cond_17

    .line 269
    .line 270
    const/4 v6, 0x2

    .line 271
    :cond_17
    invoke-static {v6}, LY/x;->q(I)I

    .line 272
    .line 273
    .line 274
    move-result v1

    .line 275
    if-nez v1, :cond_18

    .line 276
    .line 277
    return-object v5

    .line 278
    :cond_18
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 279
    .line 280
    .line 281
    move-result-object v2

    .line 282
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 283
    .line 284
    .line 285
    move-result-object v1

    .line 286
    invoke-static {v2, v1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 287
    .line 288
    .line 289
    move-result-object v1

    .line 290
    return-object v1
.end method

.method public final e(I)Z
    .locals 2

    .line 1
    iget-object v0, p0, Lf0/b;->a:Landroid/util/SparseArray;

    .line 2
    .line 3
    sget v1, LY/x;->a:I

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->indexOfKey(I)I

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    if-ltz p1, :cond_0

    .line 10
    .line 11
    const/4 p1, 0x1

    .line 12
    goto :goto_0

    .line 13
    :cond_0
    const/4 p1, 0x0

    .line 14
    :goto_0
    return p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 8

    .line 1
    const/4 v0, 0x1

    .line 2
    if-ne p0, p1, :cond_0

    .line 3
    .line 4
    return v0

    .line 5
    :cond_0
    instance-of v1, p1, Lf0/b;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    if-nez v1, :cond_1

    .line 9
    .line 10
    return v2

    .line 11
    :cond_1
    check-cast p1, Lf0/b;

    .line 12
    .line 13
    iget-object v1, p0, Lf0/b;->a:Landroid/util/SparseArray;

    .line 14
    .line 15
    iget-object v3, p1, Lf0/b;->a:Landroid/util/SparseArray;

    .line 16
    .line 17
    sget v4, LY/x;->a:I

    .line 18
    .line 19
    if-nez v1, :cond_2

    .line 20
    .line 21
    if-nez v3, :cond_3

    .line 22
    .line 23
    goto :goto_2

    .line 24
    :cond_2
    if-nez v3, :cond_4

    .line 25
    .line 26
    :cond_3
    :goto_0
    const/4 v1, 0x0

    .line 27
    goto :goto_3

    .line 28
    :cond_4
    sget v4, LY/x;->a:I

    .line 29
    .line 30
    const/16 v5, 0x1f

    .line 31
    .line 32
    if-lt v4, v5, :cond_5

    .line 33
    .line 34
    invoke-static {v1, v3}, LE/c;->v(Landroid/util/SparseArray;Landroid/util/SparseArray;)Z

    .line 35
    .line 36
    .line 37
    move-result v1

    .line 38
    goto :goto_3

    .line 39
    :cond_5
    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    .line 40
    .line 41
    .line 42
    move-result v4

    .line 43
    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    .line 44
    .line 45
    .line 46
    move-result v5

    .line 47
    if-eq v4, v5, :cond_6

    .line 48
    .line 49
    goto :goto_0

    .line 50
    :cond_6
    const/4 v5, 0x0

    .line 51
    :goto_1
    if-ge v5, v4, :cond_8

    .line 52
    .line 53
    invoke-virtual {v1, v5}, Landroid/util/SparseArray;->keyAt(I)I

    .line 54
    .line 55
    .line 56
    move-result v6

    .line 57
    invoke-virtual {v1, v5}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object v7

    .line 61
    invoke-virtual {v3, v6}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    move-result-object v6

    .line 65
    invoke-static {v7, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 66
    .line 67
    .line 68
    move-result v6

    .line 69
    if-nez v6, :cond_7

    .line 70
    .line 71
    goto :goto_0

    .line 72
    :cond_7
    add-int/2addr v5, v0

    .line 73
    goto :goto_1

    .line 74
    :cond_8
    :goto_2
    const/4 v1, 0x1

    .line 75
    :goto_3
    if-eqz v1, :cond_9

    .line 76
    .line 77
    iget v1, p0, Lf0/b;->b:I

    .line 78
    .line 79
    iget p1, p1, Lf0/b;->b:I

    .line 80
    .line 81
    if-ne v1, p1, :cond_9

    .line 82
    .line 83
    goto :goto_4

    .line 84
    :cond_9
    const/4 v0, 0x0

    .line 85
    :goto_4
    return v0
.end method

.method public final hashCode()I
    .locals 5

    .line 1
    iget-object v0, p0, Lf0/b;->a:Landroid/util/SparseArray;

    .line 2
    .line 3
    sget v1, LY/x;->a:I

    .line 4
    .line 5
    const/16 v2, 0x1f

    .line 6
    .line 7
    if-lt v1, v2, :cond_0

    .line 8
    .line 9
    invoke-static {v0}, LE/c;->a(Landroid/util/SparseArray;)I

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    goto :goto_1

    .line 14
    :cond_0
    const/16 v1, 0x11

    .line 15
    .line 16
    const/4 v3, 0x0

    .line 17
    :goto_0
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    .line 18
    .line 19
    .line 20
    move-result v4

    .line 21
    if-ge v3, v4, :cond_1

    .line 22
    .line 23
    mul-int/lit8 v1, v1, 0x1f

    .line 24
    .line 25
    invoke-virtual {v0, v3}, Landroid/util/SparseArray;->keyAt(I)I

    .line 26
    .line 27
    .line 28
    move-result v4

    .line 29
    add-int/2addr v4, v1

    .line 30
    mul-int/lit8 v4, v4, 0x1f

    .line 31
    .line 32
    invoke-virtual {v0, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    invoke-static {v1}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    .line 37
    .line 38
    .line 39
    move-result v1

    .line 40
    add-int/2addr v1, v4

    .line 41
    add-int/lit8 v3, v3, 0x1

    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_1
    move v0, v1

    .line 45
    :goto_1
    mul-int/lit8 v0, v0, 0x1f

    .line 46
    .line 47
    iget v1, p0, Lf0/b;->b:I

    .line 48
    .line 49
    add-int/2addr v0, v1

    .line 50
    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "AudioCapabilities[maxChannelCount="

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget v1, p0, Lf0/b;->b:I

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const-string v1, ", audioProfiles="

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    iget-object v1, p0, Lf0/b;->a:Landroid/util/SparseArray;

    .line 19
    .line 20
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    const-string v1, "]"

    .line 24
    .line 25
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    return-object v0
.end method
