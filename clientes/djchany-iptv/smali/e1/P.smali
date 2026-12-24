.class public final Le1/P;
.super Landroid/widget/FrameLayout;
.source "SourceFile"

# interfaces
.implements Le1/I;


# instance fields
.field public final g:Le1/c;

.field public final h:Le1/N;

.field public i:Ljava/util/List;

.field public j:Le1/d;

.field public k:F

.field public l:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, p1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 3
    .line 4
    .line 5
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    iput-object v1, p0, Le1/P;->i:Ljava/util/List;

    .line 10
    .line 11
    sget-object v1, Le1/d;->g:Le1/d;

    .line 12
    .line 13
    iput-object v1, p0, Le1/P;->j:Le1/d;

    .line 14
    .line 15
    const v1, 0x3d5a511a    # 0.0533f

    .line 16
    .line 17
    .line 18
    iput v1, p0, Le1/P;->k:F

    .line 19
    .line 20
    const v1, 0x3da3d70a    # 0.08f

    .line 21
    .line 22
    .line 23
    iput v1, p0, Le1/P;->l:F

    .line 24
    .line 25
    new-instance v1, Le1/c;

    .line 26
    .line 27
    invoke-direct {v1, p1}, Le1/c;-><init>(Landroid/content/Context;)V

    .line 28
    .line 29
    .line 30
    iput-object v1, p0, Le1/P;->g:Le1/c;

    .line 31
    .line 32
    new-instance v2, Le1/N;

    .line 33
    .line 34
    invoke-direct {v2, p1, v0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 35
    .line 36
    .line 37
    iput-object v2, p0, Le1/P;->h:Le1/N;

    .line 38
    .line 39
    const/4 p1, 0x0

    .line 40
    invoke-virtual {v2, p1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 41
    .line 42
    .line 43
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 47
    .line 48
    .line 49
    return-void
.end method


# virtual methods
.method public final a(Ljava/util/List;Le1/d;FF)V
    .locals 5

    .line 1
    iput-object p2, p0, Le1/P;->j:Le1/d;

    .line 2
    .line 3
    iput p3, p0, Le1/P;->k:F

    .line 4
    .line 5
    iput p4, p0, Le1/P;->l:F

    .line 6
    .line 7
    new-instance v0, Ljava/util/ArrayList;

    .line 8
    .line 9
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 10
    .line 11
    .line 12
    new-instance v1, Ljava/util/ArrayList;

    .line 13
    .line 14
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 15
    .line 16
    .line 17
    const/4 v2, 0x0

    .line 18
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 19
    .line 20
    .line 21
    move-result v3

    .line 22
    if-ge v2, v3, :cond_1

    .line 23
    .line 24
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v3

    .line 28
    check-cast v3, LX/b;

    .line 29
    .line 30
    iget-object v4, v3, LX/b;->d:Landroid/graphics/Bitmap;

    .line 31
    .line 32
    if-eqz v4, :cond_0

    .line 33
    .line 34
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 35
    .line 36
    .line 37
    goto :goto_1

    .line 38
    :cond_0
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 39
    .line 40
    .line 41
    :goto_1
    add-int/lit8 v2, v2, 0x1

    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_1
    iget-object p1, p0, Le1/P;->i:Ljava/util/List;

    .line 45
    .line 46
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 47
    .line 48
    .line 49
    move-result p1

    .line 50
    if-eqz p1, :cond_2

    .line 51
    .line 52
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 53
    .line 54
    .line 55
    move-result p1

    .line 56
    if-nez p1, :cond_3

    .line 57
    .line 58
    :cond_2
    iput-object v1, p0, Le1/P;->i:Ljava/util/List;

    .line 59
    .line 60
    invoke-virtual {p0}, Le1/P;->c()V

    .line 61
    .line 62
    .line 63
    :cond_3
    iget-object p1, p0, Le1/P;->g:Le1/c;

    .line 64
    .line 65
    invoke-virtual {p1, v0, p2, p3, p4}, Le1/c;->a(Ljava/util/List;Le1/d;FF)V

    .line 66
    .line 67
    .line 68
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 69
    .line 70
    .line 71
    return-void
.end method

.method public final b(IF)Ljava/lang/String;
    .locals 3

    .line 1
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    .line 10
    .line 11
    .line 12
    move-result v2

    .line 13
    sub-int/2addr v1, v2

    .line 14
    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    sub-int/2addr v1, v2

    .line 19
    invoke-static {p1, p2, v0, v1}, Landroid/support/v4/media/session/b;->R(IFII)F

    .line 20
    .line 21
    .line 22
    move-result p1

    .line 23
    const p2, -0x800001

    .line 24
    .line 25
    .line 26
    cmpl-float p2, p1, p2

    .line 27
    .line 28
    if-nez p2, :cond_0

    .line 29
    .line 30
    const-string p1, "unset"

    .line 31
    .line 32
    return-object p1

    .line 33
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 34
    .line 35
    .line 36
    move-result-object p2

    .line 37
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 38
    .line 39
    .line 40
    move-result-object p2

    .line 41
    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 42
    .line 43
    .line 44
    move-result-object p2

    .line 45
    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    .line 46
    .line 47
    div-float/2addr p1, p2

    .line 48
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    const/4 p2, 0x1

    .line 53
    new-array p2, p2, [Ljava/lang/Object;

    .line 54
    .line 55
    const/4 v0, 0x0

    .line 56
    aput-object p1, p2, v0

    .line 57
    .line 58
    sget p1, LY/x;->a:I

    .line 59
    .line 60
    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 61
    .line 62
    const-string v0, "%.2fpx"

    .line 63
    .line 64
    invoke-static {p1, v0, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object p1

    .line 68
    return-object p1
.end method

.method public final c()V
    .locals 45

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    const/4 v1, 0x4

    .line 4
    const/4 v2, 0x3

    .line 5
    const/4 v3, 0x2

    .line 6
    const/4 v4, 0x1

    .line 7
    new-instance v5, Ljava/lang/StringBuilder;

    .line 8
    .line 9
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 10
    .line 11
    .line 12
    iget-object v6, v0, Le1/P;->j:Le1/d;

    .line 13
    .line 14
    iget v6, v6, Le1/d;->a:I

    .line 15
    .line 16
    invoke-static {v6}, Ly2/l;->n0(I)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v6

    .line 20
    iget v7, v0, Le1/P;->k:F

    .line 21
    .line 22
    const/4 v8, 0x0

    .line 23
    invoke-virtual {v0, v8, v7}, Le1/P;->b(IF)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v7

    .line 27
    const v9, 0x3f99999a    # 1.2f

    .line 28
    .line 29
    .line 30
    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 31
    .line 32
    .line 33
    move-result-object v10

    .line 34
    iget-object v11, v0, Le1/P;->j:Le1/d;

    .line 35
    .line 36
    iget v12, v11, Le1/d;->d:I

    .line 37
    .line 38
    const-string v13, "unset"

    .line 39
    .line 40
    iget v11, v11, Le1/d;->e:I

    .line 41
    .line 42
    if-eq v12, v4, :cond_3

    .line 43
    .line 44
    if-eq v12, v3, :cond_2

    .line 45
    .line 46
    if-eq v12, v2, :cond_1

    .line 47
    .line 48
    if-eq v12, v1, :cond_0

    .line 49
    .line 50
    move-object v11, v13

    .line 51
    goto :goto_0

    .line 52
    :cond_0
    invoke-static {v11}, Ly2/l;->n0(I)Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v11

    .line 56
    sget v12, LY/x;->a:I

    .line 57
    .line 58
    sget-object v12, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 59
    .line 60
    const-string v12, "-0.05em -0.05em 0.15em "

    .line 61
    .line 62
    invoke-virtual {v12, v11}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v11

    .line 66
    goto :goto_0

    .line 67
    :cond_1
    invoke-static {v11}, Ly2/l;->n0(I)Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object v11

    .line 71
    sget v12, LY/x;->a:I

    .line 72
    .line 73
    sget-object v12, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 74
    .line 75
    const-string v12, "0.06em 0.08em 0.15em "

    .line 76
    .line 77
    invoke-virtual {v12, v11}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v11

    .line 81
    goto :goto_0

    .line 82
    :cond_2
    invoke-static {v11}, Ly2/l;->n0(I)Ljava/lang/String;

    .line 83
    .line 84
    .line 85
    move-result-object v11

    .line 86
    sget v12, LY/x;->a:I

    .line 87
    .line 88
    sget-object v12, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 89
    .line 90
    const-string v12, "0.1em 0.12em 0.15em "

    .line 91
    .line 92
    invoke-virtual {v12, v11}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object v11

    .line 96
    goto :goto_0

    .line 97
    :cond_3
    invoke-static {v11}, Ly2/l;->n0(I)Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object v11

    .line 101
    new-array v12, v4, [Ljava/lang/Object;

    .line 102
    .line 103
    aput-object v11, v12, v8

    .line 104
    .line 105
    sget v11, LY/x;->a:I

    .line 106
    .line 107
    sget-object v11, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 108
    .line 109
    const-string v14, "1px 1px 0 %1$s, 1px -1px 0 %1$s, -1px 1px 0 %1$s, -1px -1px 0 %1$s"

    .line 110
    .line 111
    invoke-static {v11, v14, v12}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 112
    .line 113
    .line 114
    move-result-object v11

    .line 115
    :goto_0
    new-array v12, v1, [Ljava/lang/Object;

    .line 116
    .line 117
    aput-object v6, v12, v8

    .line 118
    .line 119
    aput-object v7, v12, v4

    .line 120
    .line 121
    aput-object v10, v12, v3

    .line 122
    .line 123
    aput-object v11, v12, v2

    .line 124
    .line 125
    sget v6, LY/x;->a:I

    .line 126
    .line 127
    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 128
    .line 129
    const-string v7, "<body><div style=\'-webkit-user-select:none;position:fixed;top:0;bottom:0;left:0;right:0;color:%s;font-size:%s;line-height:%.2f;text-shadow:%s;\'>"

    .line 130
    .line 131
    invoke-static {v6, v7, v12}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 132
    .line 133
    .line 134
    move-result-object v6

    .line 135
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 136
    .line 137
    .line 138
    new-instance v6, Ljava/util/HashMap;

    .line 139
    .line 140
    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 141
    .line 142
    .line 143
    iget-object v7, v0, Le1/P;->j:Le1/d;

    .line 144
    .line 145
    iget v7, v7, Le1/d;->b:I

    .line 146
    .line 147
    invoke-static {v7}, Ly2/l;->n0(I)Ljava/lang/String;

    .line 148
    .line 149
    .line 150
    move-result-object v7

    .line 151
    new-instance v10, Ljava/lang/StringBuilder;

    .line 152
    .line 153
    const-string v11, "background-color:"

    .line 154
    .line 155
    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 156
    .line 157
    .line 158
    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 159
    .line 160
    .line 161
    const-string v7, ";"

    .line 162
    .line 163
    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 164
    .line 165
    .line 166
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 167
    .line 168
    .line 169
    move-result-object v10

    .line 170
    const-string v12, ".default_bg,.default_bg *"

    .line 171
    .line 172
    invoke-virtual {v6, v12, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 173
    .line 174
    .line 175
    const/4 v10, 0x0

    .line 176
    :goto_1
    iget-object v12, v0, Le1/P;->i:Ljava/util/List;

    .line 177
    .line 178
    invoke-interface {v12}, Ljava/util/List;->size()I

    .line 179
    .line 180
    .line 181
    move-result v12

    .line 182
    if-ge v10, v12, :cond_54

    .line 183
    .line 184
    iget-object v12, v0, Le1/P;->i:Ljava/util/List;

    .line 185
    .line 186
    invoke-interface {v12, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 187
    .line 188
    .line 189
    move-result-object v12

    .line 190
    check-cast v12, LX/b;

    .line 191
    .line 192
    iget v14, v12, LX/b;->h:F

    .line 193
    .line 194
    const v15, -0x800001

    .line 195
    .line 196
    .line 197
    const/high16 v16, 0x42c80000    # 100.0f

    .line 198
    .line 199
    cmpl-float v17, v14, v15

    .line 200
    .line 201
    if-eqz v17, :cond_4

    .line 202
    .line 203
    mul-float v14, v14, v16

    .line 204
    .line 205
    goto :goto_2

    .line 206
    :cond_4
    const/high16 v14, 0x42480000    # 50.0f

    .line 207
    .line 208
    :goto_2
    const/16 v17, -0x32

    .line 209
    .line 210
    const/16 v18, -0x64

    .line 211
    .line 212
    iget v1, v12, LX/b;->i:I

    .line 213
    .line 214
    if-eq v1, v4, :cond_6

    .line 215
    .line 216
    if-eq v1, v3, :cond_5

    .line 217
    .line 218
    const/4 v1, 0x0

    .line 219
    goto :goto_3

    .line 220
    :cond_5
    const/16 v1, -0x64

    .line 221
    .line 222
    goto :goto_3

    .line 223
    :cond_6
    const/16 v1, -0x32

    .line 224
    .line 225
    :goto_3
    const/high16 v19, 0x3f800000    # 1.0f

    .line 226
    .line 227
    const/16 v20, 0x0

    .line 228
    .line 229
    const-string v2, "%.2f%%"

    .line 230
    .line 231
    iget v9, v12, LX/b;->p:I

    .line 232
    .line 233
    iget v3, v12, LX/b;->e:F

    .line 234
    .line 235
    cmpl-float v21, v3, v15

    .line 236
    .line 237
    if-eqz v21, :cond_e

    .line 238
    .line 239
    iget v15, v12, LX/b;->f:I

    .line 240
    .line 241
    if-eq v15, v4, :cond_c

    .line 242
    .line 243
    mul-float v3, v3, v16

    .line 244
    .line 245
    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 246
    .line 247
    .line 248
    move-result-object v3

    .line 249
    new-array v15, v4, [Ljava/lang/Object;

    .line 250
    .line 251
    aput-object v3, v15, v8

    .line 252
    .line 253
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 254
    .line 255
    invoke-static {v3, v2, v15}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 256
    .line 257
    .line 258
    move-result-object v3

    .line 259
    iget v15, v12, LX/b;->g:I

    .line 260
    .line 261
    if-ne v9, v4, :cond_9

    .line 262
    .line 263
    if-eq v15, v4, :cond_8

    .line 264
    .line 265
    const/4 v8, 0x2

    .line 266
    if-eq v15, v8, :cond_7

    .line 267
    .line 268
    const/4 v15, 0x0

    .line 269
    goto :goto_4

    .line 270
    :cond_7
    const/16 v15, -0x64

    .line 271
    .line 272
    goto :goto_4

    .line 273
    :cond_8
    const/4 v8, 0x2

    .line 274
    const/16 v15, -0x32

    .line 275
    .line 276
    :goto_4
    neg-int v15, v15

    .line 277
    move/from16 v18, v15

    .line 278
    .line 279
    goto :goto_6

    .line 280
    :cond_9
    const/4 v8, 0x2

    .line 281
    if-eq v15, v4, :cond_b

    .line 282
    .line 283
    if-eq v15, v8, :cond_a

    .line 284
    .line 285
    const/16 v17, 0x0

    .line 286
    .line 287
    goto :goto_5

    .line 288
    :cond_a
    const/16 v17, -0x64

    .line 289
    .line 290
    :cond_b
    :goto_5
    move/from16 v18, v17

    .line 291
    .line 292
    :goto_6
    const/4 v8, 0x0

    .line 293
    goto :goto_8

    .line 294
    :cond_c
    const-string v8, "%.2fem"

    .line 295
    .line 296
    cmpl-float v15, v3, v20

    .line 297
    .line 298
    if-ltz v15, :cond_d

    .line 299
    .line 300
    const v15, 0x3f99999a    # 1.2f

    .line 301
    .line 302
    .line 303
    mul-float v3, v3, v15

    .line 304
    .line 305
    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 306
    .line 307
    .line 308
    move-result-object v3

    .line 309
    new-array v15, v4, [Ljava/lang/Object;

    .line 310
    .line 311
    const/16 v22, 0x0

    .line 312
    .line 313
    aput-object v3, v15, v22

    .line 314
    .line 315
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 316
    .line 317
    invoke-static {v3, v8, v15}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 318
    .line 319
    .line 320
    move-result-object v3

    .line 321
    const/4 v8, 0x0

    .line 322
    :goto_7
    const/16 v18, 0x0

    .line 323
    .line 324
    goto :goto_8

    .line 325
    :cond_d
    const/16 v22, 0x0

    .line 326
    .line 327
    neg-float v3, v3

    .line 328
    sub-float v3, v3, v19

    .line 329
    .line 330
    const v15, 0x3f99999a    # 1.2f

    .line 331
    .line 332
    .line 333
    mul-float v3, v3, v15

    .line 334
    .line 335
    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 336
    .line 337
    .line 338
    move-result-object v3

    .line 339
    new-array v15, v4, [Ljava/lang/Object;

    .line 340
    .line 341
    aput-object v3, v15, v22

    .line 342
    .line 343
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 344
    .line 345
    invoke-static {v3, v8, v15}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 346
    .line 347
    .line 348
    move-result-object v3

    .line 349
    const/4 v8, 0x1

    .line 350
    goto :goto_7

    .line 351
    :cond_e
    const/16 v22, 0x0

    .line 352
    .line 353
    iget v3, v0, Le1/P;->l:F

    .line 354
    .line 355
    sub-float v19, v19, v3

    .line 356
    .line 357
    mul-float v19, v19, v16

    .line 358
    .line 359
    invoke-static/range {v19 .. v19}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 360
    .line 361
    .line 362
    move-result-object v3

    .line 363
    new-array v8, v4, [Ljava/lang/Object;

    .line 364
    .line 365
    aput-object v3, v8, v22

    .line 366
    .line 367
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 368
    .line 369
    invoke-static {v3, v2, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 370
    .line 371
    .line 372
    move-result-object v3

    .line 373
    goto :goto_6

    .line 374
    :goto_8
    iget v15, v12, LX/b;->j:F

    .line 375
    .line 376
    const v17, -0x800001

    .line 377
    .line 378
    .line 379
    cmpl-float v17, v15, v17

    .line 380
    .line 381
    if-eqz v17, :cond_f

    .line 382
    .line 383
    mul-float v15, v15, v16

    .line 384
    .line 385
    invoke-static {v15}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 386
    .line 387
    .line 388
    move-result-object v15

    .line 389
    move/from16 v17, v1

    .line 390
    .line 391
    new-array v1, v4, [Ljava/lang/Object;

    .line 392
    .line 393
    const/16 v19, 0x0

    .line 394
    .line 395
    aput-object v15, v1, v19

    .line 396
    .line 397
    sget-object v15, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 398
    .line 399
    invoke-static {v15, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 400
    .line 401
    .line 402
    move-result-object v1

    .line 403
    goto :goto_9

    .line 404
    :cond_f
    move/from16 v17, v1

    .line 405
    .line 406
    const-string v1, "fit-content"

    .line 407
    .line 408
    :goto_9
    const-string v2, "start"

    .line 409
    .line 410
    const-string v15, "end"

    .line 411
    .line 412
    const-string v19, "center"

    .line 413
    .line 414
    iget-object v4, v12, LX/b;->b:Landroid/text/Layout$Alignment;

    .line 415
    .line 416
    if-nez v4, :cond_10

    .line 417
    .line 418
    move-object/from16 v23, v2

    .line 419
    .line 420
    move-object/from16 v24, v15

    .line 421
    .line 422
    move-object/from16 v4, v19

    .line 423
    .line 424
    const/4 v2, 0x2

    .line 425
    :goto_a
    const/4 v15, 0x1

    .line 426
    goto :goto_b

    .line 427
    :cond_10
    sget-object v23, Le1/O;->a:[I

    .line 428
    .line 429
    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    .line 430
    .line 431
    .line 432
    move-result v4

    .line 433
    aget v4, v23, v4

    .line 434
    .line 435
    move-object/from16 v23, v2

    .line 436
    .line 437
    const/4 v2, 0x1

    .line 438
    if-eq v4, v2, :cond_12

    .line 439
    .line 440
    const/4 v2, 0x2

    .line 441
    if-eq v4, v2, :cond_11

    .line 442
    .line 443
    move-object/from16 v24, v15

    .line 444
    .line 445
    move-object/from16 v4, v19

    .line 446
    .line 447
    goto :goto_a

    .line 448
    :cond_11
    move-object v4, v15

    .line 449
    move-object/from16 v24, v4

    .line 450
    .line 451
    goto :goto_a

    .line 452
    :cond_12
    const/4 v2, 0x2

    .line 453
    move-object/from16 v24, v15

    .line 454
    .line 455
    move-object/from16 v4, v23

    .line 456
    .line 457
    goto :goto_a

    .line 458
    :goto_b
    if-eq v9, v15, :cond_14

    .line 459
    .line 460
    if-eq v9, v2, :cond_13

    .line 461
    .line 462
    const-string v2, "horizontal-tb"

    .line 463
    .line 464
    goto :goto_c

    .line 465
    :cond_13
    const-string v2, "vertical-lr"

    .line 466
    .line 467
    goto :goto_c

    .line 468
    :cond_14
    const-string v2, "vertical-rl"

    .line 469
    .line 470
    :goto_c
    iget v15, v12, LX/b;->n:I

    .line 471
    .line 472
    move-object/from16 v25, v5

    .line 473
    .line 474
    iget v5, v12, LX/b;->o:F

    .line 475
    .line 476
    invoke-virtual {v0, v15, v5}, Le1/P;->b(IF)Ljava/lang/String;

    .line 477
    .line 478
    .line 479
    move-result-object v5

    .line 480
    iget-boolean v15, v12, LX/b;->l:Z

    .line 481
    .line 482
    if-eqz v15, :cond_15

    .line 483
    .line 484
    iget v15, v12, LX/b;->m:I

    .line 485
    .line 486
    goto :goto_d

    .line 487
    :cond_15
    iget-object v15, v0, Le1/P;->j:Le1/d;

    .line 488
    .line 489
    iget v15, v15, Le1/d;->c:I

    .line 490
    .line 491
    :goto_d
    invoke-static {v15}, Ly2/l;->n0(I)Ljava/lang/String;

    .line 492
    .line 493
    .line 494
    move-result-object v15

    .line 495
    const-string v26, "right"

    .line 496
    .line 497
    const-string v27, "top"

    .line 498
    .line 499
    const-string v28, "left"

    .line 500
    .line 501
    const/4 v0, 0x1

    .line 502
    if-eq v9, v0, :cond_1a

    .line 503
    .line 504
    const/4 v0, 0x2

    .line 505
    if-eq v9, v0, :cond_18

    .line 506
    .line 507
    if-eqz v8, :cond_16

    .line 508
    .line 509
    const-string v27, "bottom"

    .line 510
    .line 511
    :cond_16
    move-object/from16 v26, v27

    .line 512
    .line 513
    move-object/from16 v27, v28

    .line 514
    .line 515
    :cond_17
    :goto_e
    const/4 v0, 0x2

    .line 516
    goto :goto_10

    .line 517
    :cond_18
    if-eqz v8, :cond_19

    .line 518
    .line 519
    goto :goto_e

    .line 520
    :cond_19
    :goto_f
    move-object/from16 v26, v28

    .line 521
    .line 522
    goto :goto_e

    .line 523
    :cond_1a
    if-eqz v8, :cond_17

    .line 524
    .line 525
    goto :goto_f

    .line 526
    :goto_10
    if-eq v9, v0, :cond_1c

    .line 527
    .line 528
    const/4 v0, 0x1

    .line 529
    if-ne v9, v0, :cond_1b

    .line 530
    .line 531
    goto :goto_11

    .line 532
    :cond_1b
    const-string v0, "width"

    .line 533
    .line 534
    goto :goto_12

    .line 535
    :cond_1c
    :goto_11
    const-string v0, "height"

    .line 536
    .line 537
    move/from16 v44, v18

    .line 538
    .line 539
    move/from16 v18, v17

    .line 540
    .line 541
    move/from16 v17, v44

    .line 542
    .line 543
    :goto_12
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 544
    .line 545
    .line 546
    move-result-object v8

    .line 547
    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 548
    .line 549
    .line 550
    move-result-object v8

    .line 551
    invoke-virtual {v8}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 552
    .line 553
    .line 554
    move-result-object v8

    .line 555
    iget v8, v8, Landroid/util/DisplayMetrics;->density:F

    .line 556
    .line 557
    sget-object v28, Le1/G;->a:Ljava/util/regex/Pattern;

    .line 558
    .line 559
    move-object/from16 v28, v15

    .line 560
    .line 561
    const-string v15, "</span>"

    .line 562
    .line 563
    move-object/from16 v29, v15

    .line 564
    .line 565
    const-string v15, ";\'>"

    .line 566
    .line 567
    move-object/from16 v30, v5

    .line 568
    .line 569
    const-string v5, ""

    .line 570
    .line 571
    move-object/from16 v31, v2

    .line 572
    .line 573
    iget-object v2, v12, LX/b;->a:Ljava/lang/CharSequence;

    .line 574
    .line 575
    if-nez v2, :cond_1d

    .line 576
    .line 577
    new-instance v2, LF1/e;

    .line 578
    .line 579
    const/4 v8, 0x2

    .line 580
    invoke-direct {v2, v8, v5}, LF1/e;-><init>(ILjava/lang/String;)V

    .line 581
    .line 582
    .line 583
    move-object/from16 v35, v0

    .line 584
    .line 585
    move-object/from16 v34, v1

    .line 586
    .line 587
    move-object/from16 v37, v3

    .line 588
    .line 589
    move-object/from16 v33, v4

    .line 590
    .line 591
    move-object/from16 v32, v5

    .line 592
    .line 593
    :goto_13
    move-object/from16 v40, v7

    .line 594
    .line 595
    move-object/from16 v41, v11

    .line 596
    .line 597
    move-object/from16 v43, v15

    .line 598
    .line 599
    goto/16 :goto_25

    .line 600
    .line 601
    :cond_1d
    move-object/from16 v32, v5

    .line 602
    .line 603
    instance-of v5, v2, Landroid/text/Spanned;

    .line 604
    .line 605
    if-nez v5, :cond_1e

    .line 606
    .line 607
    new-instance v5, LF1/e;

    .line 608
    .line 609
    invoke-static {v2}, Le1/G;->a(Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 610
    .line 611
    .line 612
    move-result-object v2

    .line 613
    const/4 v8, 0x2

    .line 614
    invoke-direct {v5, v8, v2}, LF1/e;-><init>(ILjava/lang/String;)V

    .line 615
    .line 616
    .line 617
    move-object/from16 v35, v0

    .line 618
    .line 619
    move-object/from16 v34, v1

    .line 620
    .line 621
    move-object/from16 v37, v3

    .line 622
    .line 623
    move-object/from16 v33, v4

    .line 624
    .line 625
    move-object v2, v5

    .line 626
    goto :goto_13

    .line 627
    :cond_1e
    check-cast v2, Landroid/text/Spanned;

    .line 628
    .line 629
    new-instance v5, Ljava/util/HashSet;

    .line 630
    .line 631
    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 632
    .line 633
    .line 634
    move-object/from16 v33, v4

    .line 635
    .line 636
    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    .line 637
    .line 638
    .line 639
    move-result v4

    .line 640
    move-object/from16 v34, v1

    .line 641
    .line 642
    const-class v1, Landroid/text/style/BackgroundColorSpan;

    .line 643
    .line 644
    move-object/from16 v35, v0

    .line 645
    .line 646
    const/4 v0, 0x0

    .line 647
    invoke-interface {v2, v0, v4, v1}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    .line 648
    .line 649
    .line 650
    move-result-object v1

    .line 651
    check-cast v1, [Landroid/text/style/BackgroundColorSpan;

    .line 652
    .line 653
    array-length v0, v1

    .line 654
    const/4 v4, 0x0

    .line 655
    :goto_14
    if-ge v4, v0, :cond_1f

    .line 656
    .line 657
    aget-object v36, v1, v4

    .line 658
    .line 659
    invoke-virtual/range {v36 .. v36}, Landroid/text/style/BackgroundColorSpan;->getBackgroundColor()I

    .line 660
    .line 661
    .line 662
    move-result v36

    .line 663
    move/from16 v37, v0

    .line 664
    .line 665
    invoke-static/range {v36 .. v36}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 666
    .line 667
    .line 668
    move-result-object v0

    .line 669
    invoke-virtual {v5, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 670
    .line 671
    .line 672
    const/4 v0, 0x1

    .line 673
    add-int/2addr v4, v0

    .line 674
    move/from16 v0, v37

    .line 675
    .line 676
    goto :goto_14

    .line 677
    :cond_1f
    new-instance v0, Ljava/util/HashMap;

    .line 678
    .line 679
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 680
    .line 681
    .line 682
    invoke-virtual {v5}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 683
    .line 684
    .line 685
    move-result-object v1

    .line 686
    :goto_15
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 687
    .line 688
    .line 689
    move-result v4

    .line 690
    if-eqz v4, :cond_20

    .line 691
    .line 692
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 693
    .line 694
    .line 695
    move-result-object v4

    .line 696
    check-cast v4, Ljava/lang/Integer;

    .line 697
    .line 698
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 699
    .line 700
    .line 701
    move-result v4

    .line 702
    const-string v5, "bg_"

    .line 703
    .line 704
    invoke-static {v4, v5}, LE/h;->k(ILjava/lang/String;)Ljava/lang/String;

    .line 705
    .line 706
    .line 707
    move-result-object v5

    .line 708
    move-object/from16 v36, v1

    .line 709
    .line 710
    new-instance v1, Ljava/lang/StringBuilder;

    .line 711
    .line 712
    move-object/from16 v37, v3

    .line 713
    .line 714
    const-string v3, "."

    .line 715
    .line 716
    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 717
    .line 718
    .line 719
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 720
    .line 721
    .line 722
    const-string v3, ",."

    .line 723
    .line 724
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 725
    .line 726
    .line 727
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 728
    .line 729
    .line 730
    const-string v3, " *"

    .line 731
    .line 732
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 733
    .line 734
    .line 735
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 736
    .line 737
    .line 738
    move-result-object v1

    .line 739
    invoke-static {v4}, Ly2/l;->n0(I)Ljava/lang/String;

    .line 740
    .line 741
    .line 742
    move-result-object v3

    .line 743
    sget v4, LY/x;->a:I

    .line 744
    .line 745
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 746
    .line 747
    new-instance v4, Ljava/lang/StringBuilder;

    .line 748
    .line 749
    invoke-direct {v4, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 750
    .line 751
    .line 752
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 753
    .line 754
    .line 755
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 756
    .line 757
    .line 758
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 759
    .line 760
    .line 761
    move-result-object v3

    .line 762
    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 763
    .line 764
    .line 765
    move-object/from16 v1, v36

    .line 766
    .line 767
    move-object/from16 v3, v37

    .line 768
    .line 769
    goto :goto_15

    .line 770
    :cond_20
    move-object/from16 v37, v3

    .line 771
    .line 772
    new-instance v0, Landroid/util/SparseArray;

    .line 773
    .line 774
    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 775
    .line 776
    .line 777
    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    .line 778
    .line 779
    .line 780
    move-result v1

    .line 781
    const-class v3, Ljava/lang/Object;

    .line 782
    .line 783
    const/4 v4, 0x0

    .line 784
    invoke-interface {v2, v4, v1, v3}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    .line 785
    .line 786
    .line 787
    move-result-object v1

    .line 788
    array-length v3, v1

    .line 789
    const/4 v4, 0x0

    .line 790
    :goto_16
    if-ge v4, v3, :cond_47

    .line 791
    .line 792
    aget-object v5, v1, v4

    .line 793
    .line 794
    move-object/from16 v36, v1

    .line 795
    .line 796
    instance-of v1, v5, Landroid/text/style/StrikethroughSpan;

    .line 797
    .line 798
    const/16 v38, 0x0

    .line 799
    .line 800
    if-eqz v1, :cond_21

    .line 801
    .line 802
    const-string v39, "<span style=\'text-decoration:line-through;\'>"

    .line 803
    .line 804
    move-object/from16 v40, v7

    .line 805
    .line 806
    move/from16 v42, v8

    .line 807
    .line 808
    move-object/from16 v41, v11

    .line 809
    .line 810
    move-object/from16 v43, v15

    .line 811
    .line 812
    move-object/from16 v44, v39

    .line 813
    .line 814
    move/from16 v39, v3

    .line 815
    .line 816
    move-object/from16 v3, v44

    .line 817
    .line 818
    goto/16 :goto_1e

    .line 819
    .line 820
    :cond_21
    move/from16 v39, v3

    .line 821
    .line 822
    instance-of v3, v5, Landroid/text/style/ForegroundColorSpan;

    .line 823
    .line 824
    if-eqz v3, :cond_22

    .line 825
    .line 826
    move-object v3, v5

    .line 827
    check-cast v3, Landroid/text/style/ForegroundColorSpan;

    .line 828
    .line 829
    invoke-virtual {v3}, Landroid/text/style/ForegroundColorSpan;->getForegroundColor()I

    .line 830
    .line 831
    .line 832
    move-result v3

    .line 833
    invoke-static {v3}, Ly2/l;->n0(I)Ljava/lang/String;

    .line 834
    .line 835
    .line 836
    move-result-object v3

    .line 837
    sget v40, LY/x;->a:I

    .line 838
    .line 839
    sget-object v40, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 840
    .line 841
    move-object/from16 v40, v7

    .line 842
    .line 843
    const-string v7, "<span style=\'color:"

    .line 844
    .line 845
    invoke-static {v7, v3, v15}, LE/h;->n(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 846
    .line 847
    .line 848
    move-result-object v3

    .line 849
    move/from16 v42, v8

    .line 850
    .line 851
    move-object/from16 v41, v11

    .line 852
    .line 853
    :goto_17
    move-object/from16 v43, v15

    .line 854
    .line 855
    goto/16 :goto_1e

    .line 856
    .line 857
    :cond_22
    move-object/from16 v40, v7

    .line 858
    .line 859
    instance-of v3, v5, Landroid/text/style/BackgroundColorSpan;

    .line 860
    .line 861
    if-eqz v3, :cond_23

    .line 862
    .line 863
    move-object v3, v5

    .line 864
    check-cast v3, Landroid/text/style/BackgroundColorSpan;

    .line 865
    .line 866
    invoke-virtual {v3}, Landroid/text/style/BackgroundColorSpan;->getBackgroundColor()I

    .line 867
    .line 868
    .line 869
    move-result v3

    .line 870
    sget v7, LY/x;->a:I

    .line 871
    .line 872
    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 873
    .line 874
    new-instance v7, Ljava/lang/StringBuilder;

    .line 875
    .line 876
    move-object/from16 v41, v11

    .line 877
    .line 878
    const-string v11, "<span class=\'bg_"

    .line 879
    .line 880
    invoke-direct {v7, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 881
    .line 882
    .line 883
    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 884
    .line 885
    .line 886
    const-string v3, "\'>"

    .line 887
    .line 888
    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 889
    .line 890
    .line 891
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 892
    .line 893
    .line 894
    move-result-object v3

    .line 895
    :goto_18
    move/from16 v42, v8

    .line 896
    .line 897
    goto :goto_17

    .line 898
    :cond_23
    move-object/from16 v41, v11

    .line 899
    .line 900
    instance-of v3, v5, LX/e;

    .line 901
    .line 902
    if-eqz v3, :cond_24

    .line 903
    .line 904
    const-string v3, "<span style=\'text-combine-upright:all;\'>"

    .line 905
    .line 906
    goto :goto_18

    .line 907
    :cond_24
    instance-of v3, v5, Landroid/text/style/AbsoluteSizeSpan;

    .line 908
    .line 909
    if-eqz v3, :cond_26

    .line 910
    .line 911
    move-object v3, v5

    .line 912
    check-cast v3, Landroid/text/style/AbsoluteSizeSpan;

    .line 913
    .line 914
    invoke-virtual {v3}, Landroid/text/style/AbsoluteSizeSpan;->getDip()Z

    .line 915
    .line 916
    .line 917
    move-result v7

    .line 918
    if-eqz v7, :cond_25

    .line 919
    .line 920
    invoke-virtual {v3}, Landroid/text/style/AbsoluteSizeSpan;->getSize()I

    .line 921
    .line 922
    .line 923
    move-result v3

    .line 924
    int-to-float v3, v3

    .line 925
    goto :goto_19

    .line 926
    :cond_25
    invoke-virtual {v3}, Landroid/text/style/AbsoluteSizeSpan;->getSize()I

    .line 927
    .line 928
    .line 929
    move-result v3

    .line 930
    int-to-float v3, v3

    .line 931
    div-float/2addr v3, v8

    .line 932
    :goto_19
    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 933
    .line 934
    .line 935
    move-result-object v3

    .line 936
    const/4 v7, 0x1

    .line 937
    new-array v11, v7, [Ljava/lang/Object;

    .line 938
    .line 939
    const/4 v7, 0x0

    .line 940
    aput-object v3, v11, v7

    .line 941
    .line 942
    sget v3, LY/x;->a:I

    .line 943
    .line 944
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 945
    .line 946
    const-string v7, "<span style=\'font-size:%.2fpx;\'>"

    .line 947
    .line 948
    invoke-static {v3, v7, v11}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 949
    .line 950
    .line 951
    move-result-object v3

    .line 952
    goto :goto_18

    .line 953
    :cond_26
    instance-of v3, v5, Landroid/text/style/RelativeSizeSpan;

    .line 954
    .line 955
    if-eqz v3, :cond_27

    .line 956
    .line 957
    move-object v3, v5

    .line 958
    check-cast v3, Landroid/text/style/RelativeSizeSpan;

    .line 959
    .line 960
    invoke-virtual {v3}, Landroid/text/style/RelativeSizeSpan;->getSizeChange()F

    .line 961
    .line 962
    .line 963
    move-result v3

    .line 964
    mul-float v3, v3, v16

    .line 965
    .line 966
    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 967
    .line 968
    .line 969
    move-result-object v3

    .line 970
    const/4 v7, 0x1

    .line 971
    new-array v11, v7, [Ljava/lang/Object;

    .line 972
    .line 973
    const/4 v7, 0x0

    .line 974
    aput-object v3, v11, v7

    .line 975
    .line 976
    sget v3, LY/x;->a:I

    .line 977
    .line 978
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 979
    .line 980
    const-string v7, "<span style=\'font-size:%.2f%%;\'>"

    .line 981
    .line 982
    invoke-static {v3, v7, v11}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 983
    .line 984
    .line 985
    move-result-object v3

    .line 986
    goto :goto_18

    .line 987
    :cond_27
    instance-of v3, v5, Landroid/text/style/TypefaceSpan;

    .line 988
    .line 989
    if-eqz v3, :cond_29

    .line 990
    .line 991
    move-object v3, v5

    .line 992
    check-cast v3, Landroid/text/style/TypefaceSpan;

    .line 993
    .line 994
    invoke-virtual {v3}, Landroid/text/style/TypefaceSpan;->getFamily()Ljava/lang/String;

    .line 995
    .line 996
    .line 997
    move-result-object v3

    .line 998
    if-eqz v3, :cond_28

    .line 999
    .line 1000
    sget v7, LY/x;->a:I

    .line 1001
    .line 1002
    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 1003
    .line 1004
    const-string v7, "<span style=\'font-family:\""

    .line 1005
    .line 1006
    const-string v11, "\";\'>"

    .line 1007
    .line 1008
    invoke-static {v7, v3, v11}, LE/h;->n(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1009
    .line 1010
    .line 1011
    move-result-object v3

    .line 1012
    goto :goto_18

    .line 1013
    :cond_28
    move-object/from16 v3, v38

    .line 1014
    .line 1015
    goto :goto_18

    .line 1016
    :cond_29
    instance-of v3, v5, Landroid/text/style/StyleSpan;

    .line 1017
    .line 1018
    if-eqz v3, :cond_2e

    .line 1019
    .line 1020
    move-object v3, v5

    .line 1021
    check-cast v3, Landroid/text/style/StyleSpan;

    .line 1022
    .line 1023
    invoke-virtual {v3}, Landroid/text/style/StyleSpan;->getStyle()I

    .line 1024
    .line 1025
    .line 1026
    move-result v3

    .line 1027
    const/4 v7, 0x1

    .line 1028
    if-eq v3, v7, :cond_2d

    .line 1029
    .line 1030
    const/4 v7, 0x2

    .line 1031
    if-eq v3, v7, :cond_2c

    .line 1032
    .line 1033
    const/4 v7, 0x3

    .line 1034
    if-eq v3, v7, :cond_2b

    .line 1035
    .line 1036
    :cond_2a
    :goto_1a
    move/from16 v42, v8

    .line 1037
    .line 1038
    move-object/from16 v43, v15

    .line 1039
    .line 1040
    move-object/from16 v3, v38

    .line 1041
    .line 1042
    goto/16 :goto_1e

    .line 1043
    .line 1044
    :cond_2b
    const-string v3, "<b><i>"

    .line 1045
    .line 1046
    goto/16 :goto_18

    .line 1047
    .line 1048
    :cond_2c
    const-string v3, "<i>"

    .line 1049
    .line 1050
    goto/16 :goto_18

    .line 1051
    .line 1052
    :cond_2d
    const-string v3, "<b>"

    .line 1053
    .line 1054
    goto/16 :goto_18

    .line 1055
    .line 1056
    :cond_2e
    instance-of v3, v5, LX/g;

    .line 1057
    .line 1058
    if-eqz v3, :cond_32

    .line 1059
    .line 1060
    move-object v3, v5

    .line 1061
    check-cast v3, LX/g;

    .line 1062
    .line 1063
    iget v3, v3, LX/g;->b:I

    .line 1064
    .line 1065
    const/4 v7, -0x1

    .line 1066
    if-eq v3, v7, :cond_31

    .line 1067
    .line 1068
    const/4 v7, 0x1

    .line 1069
    if-eq v3, v7, :cond_30

    .line 1070
    .line 1071
    const/4 v7, 0x2

    .line 1072
    if-eq v3, v7, :cond_2f

    .line 1073
    .line 1074
    goto :goto_1a

    .line 1075
    :cond_2f
    const-string v3, "<ruby style=\'ruby-position:under;\'>"

    .line 1076
    .line 1077
    goto/16 :goto_18

    .line 1078
    .line 1079
    :cond_30
    const-string v3, "<ruby style=\'ruby-position:over;\'>"

    .line 1080
    .line 1081
    goto/16 :goto_18

    .line 1082
    .line 1083
    :cond_31
    const-string v3, "<ruby style=\'ruby-position:unset;\'>"

    .line 1084
    .line 1085
    goto/16 :goto_18

    .line 1086
    .line 1087
    :cond_32
    instance-of v3, v5, Landroid/text/style/UnderlineSpan;

    .line 1088
    .line 1089
    if-eqz v3, :cond_33

    .line 1090
    .line 1091
    const-string v3, "<u>"

    .line 1092
    .line 1093
    goto/16 :goto_18

    .line 1094
    .line 1095
    :cond_33
    instance-of v3, v5, LX/h;

    .line 1096
    .line 1097
    if-eqz v3, :cond_2a

    .line 1098
    .line 1099
    move-object v3, v5

    .line 1100
    check-cast v3, LX/h;

    .line 1101
    .line 1102
    iget v7, v3, LX/h;->a:I

    .line 1103
    .line 1104
    new-instance v11, Ljava/lang/StringBuilder;

    .line 1105
    .line 1106
    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    .line 1107
    .line 1108
    .line 1109
    move/from16 v42, v8

    .line 1110
    .line 1111
    iget v8, v3, LX/h;->b:I

    .line 1112
    .line 1113
    move-object/from16 v43, v15

    .line 1114
    .line 1115
    const/4 v15, 0x1

    .line 1116
    if-eq v8, v15, :cond_35

    .line 1117
    .line 1118
    const/4 v15, 0x2

    .line 1119
    if-eq v8, v15, :cond_34

    .line 1120
    .line 1121
    goto :goto_1b

    .line 1122
    :cond_34
    const-string v8, "open "

    .line 1123
    .line 1124
    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1125
    .line 1126
    .line 1127
    goto :goto_1b

    .line 1128
    :cond_35
    const/4 v15, 0x2

    .line 1129
    const-string v8, "filled "

    .line 1130
    .line 1131
    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1132
    .line 1133
    .line 1134
    :goto_1b
    if-eqz v7, :cond_39

    .line 1135
    .line 1136
    const/4 v8, 0x1

    .line 1137
    if-eq v7, v8, :cond_38

    .line 1138
    .line 1139
    if-eq v7, v15, :cond_37

    .line 1140
    .line 1141
    const/4 v8, 0x3

    .line 1142
    if-eq v7, v8, :cond_36

    .line 1143
    .line 1144
    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1145
    .line 1146
    .line 1147
    goto :goto_1c

    .line 1148
    :cond_36
    const-string v7, "sesame"

    .line 1149
    .line 1150
    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1151
    .line 1152
    .line 1153
    goto :goto_1c

    .line 1154
    :cond_37
    const-string v7, "dot"

    .line 1155
    .line 1156
    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1157
    .line 1158
    .line 1159
    goto :goto_1c

    .line 1160
    :cond_38
    const-string v7, "circle"

    .line 1161
    .line 1162
    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1163
    .line 1164
    .line 1165
    goto :goto_1c

    .line 1166
    :cond_39
    const-string v7, "none"

    .line 1167
    .line 1168
    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1169
    .line 1170
    .line 1171
    :goto_1c
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1172
    .line 1173
    .line 1174
    move-result-object v7

    .line 1175
    iget v3, v3, LX/h;->c:I

    .line 1176
    .line 1177
    const/4 v8, 0x2

    .line 1178
    if-eq v3, v8, :cond_3a

    .line 1179
    .line 1180
    const-string v3, "over right"

    .line 1181
    .line 1182
    goto :goto_1d

    .line 1183
    :cond_3a
    const-string v3, "under left"

    .line 1184
    .line 1185
    :goto_1d
    new-array v11, v8, [Ljava/lang/Object;

    .line 1186
    .line 1187
    const/4 v8, 0x0

    .line 1188
    aput-object v7, v11, v8

    .line 1189
    .line 1190
    const/4 v7, 0x1

    .line 1191
    aput-object v3, v11, v7

    .line 1192
    .line 1193
    sget v3, LY/x;->a:I

    .line 1194
    .line 1195
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 1196
    .line 1197
    const-string v7, "<span style=\'-webkit-text-emphasis-style:%1$s;text-emphasis-style:%1$s;-webkit-text-emphasis-position:%2$s;text-emphasis-position:%2$s;display:inline-block;\'>"

    .line 1198
    .line 1199
    invoke-static {v3, v7, v11}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 1200
    .line 1201
    .line 1202
    move-result-object v3

    .line 1203
    :goto_1e
    if-nez v1, :cond_43

    .line 1204
    .line 1205
    instance-of v1, v5, Landroid/text/style/ForegroundColorSpan;

    .line 1206
    .line 1207
    if-nez v1, :cond_43

    .line 1208
    .line 1209
    instance-of v1, v5, Landroid/text/style/BackgroundColorSpan;

    .line 1210
    .line 1211
    if-nez v1, :cond_43

    .line 1212
    .line 1213
    instance-of v1, v5, LX/e;

    .line 1214
    .line 1215
    if-nez v1, :cond_43

    .line 1216
    .line 1217
    instance-of v1, v5, Landroid/text/style/AbsoluteSizeSpan;

    .line 1218
    .line 1219
    if-nez v1, :cond_43

    .line 1220
    .line 1221
    instance-of v1, v5, Landroid/text/style/RelativeSizeSpan;

    .line 1222
    .line 1223
    if-nez v1, :cond_43

    .line 1224
    .line 1225
    instance-of v1, v5, LX/h;

    .line 1226
    .line 1227
    if-eqz v1, :cond_3b

    .line 1228
    .line 1229
    goto :goto_20

    .line 1230
    :cond_3b
    instance-of v1, v5, Landroid/text/style/TypefaceSpan;

    .line 1231
    .line 1232
    if-eqz v1, :cond_3d

    .line 1233
    .line 1234
    move-object v1, v5

    .line 1235
    check-cast v1, Landroid/text/style/TypefaceSpan;

    .line 1236
    .line 1237
    invoke-virtual {v1}, Landroid/text/style/TypefaceSpan;->getFamily()Ljava/lang/String;

    .line 1238
    .line 1239
    .line 1240
    move-result-object v1

    .line 1241
    if-eqz v1, :cond_3c

    .line 1242
    .line 1243
    move-object/from16 v38, v29

    .line 1244
    .line 1245
    :cond_3c
    :goto_1f
    move-object/from16 v1, v38

    .line 1246
    .line 1247
    goto :goto_21

    .line 1248
    :cond_3d
    instance-of v1, v5, Landroid/text/style/StyleSpan;

    .line 1249
    .line 1250
    if-eqz v1, :cond_41

    .line 1251
    .line 1252
    move-object v1, v5

    .line 1253
    check-cast v1, Landroid/text/style/StyleSpan;

    .line 1254
    .line 1255
    invoke-virtual {v1}, Landroid/text/style/StyleSpan;->getStyle()I

    .line 1256
    .line 1257
    .line 1258
    move-result v1

    .line 1259
    const/4 v7, 0x1

    .line 1260
    if-eq v1, v7, :cond_40

    .line 1261
    .line 1262
    const/4 v7, 0x2

    .line 1263
    if-eq v1, v7, :cond_3f

    .line 1264
    .line 1265
    const/4 v7, 0x3

    .line 1266
    if-eq v1, v7, :cond_3e

    .line 1267
    .line 1268
    goto :goto_1f

    .line 1269
    :cond_3e
    const-string v38, "</i></b>"

    .line 1270
    .line 1271
    goto :goto_1f

    .line 1272
    :cond_3f
    const-string v38, "</i>"

    .line 1273
    .line 1274
    goto :goto_1f

    .line 1275
    :cond_40
    const-string v38, "</b>"

    .line 1276
    .line 1277
    goto :goto_1f

    .line 1278
    :cond_41
    instance-of v1, v5, LX/g;

    .line 1279
    .line 1280
    if-eqz v1, :cond_42

    .line 1281
    .line 1282
    move-object v1, v5

    .line 1283
    check-cast v1, LX/g;

    .line 1284
    .line 1285
    new-instance v7, Ljava/lang/StringBuilder;

    .line 1286
    .line 1287
    const-string v8, "<rt>"

    .line 1288
    .line 1289
    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1290
    .line 1291
    .line 1292
    iget-object v1, v1, LX/g;->a:Ljava/lang/String;

    .line 1293
    .line 1294
    invoke-static {v1}, Le1/G;->a(Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 1295
    .line 1296
    .line 1297
    move-result-object v1

    .line 1298
    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1299
    .line 1300
    .line 1301
    const-string v1, "</rt></ruby>"

    .line 1302
    .line 1303
    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1304
    .line 1305
    .line 1306
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1307
    .line 1308
    .line 1309
    move-result-object v38

    .line 1310
    goto :goto_1f

    .line 1311
    :cond_42
    instance-of v1, v5, Landroid/text/style/UnderlineSpan;

    .line 1312
    .line 1313
    if-eqz v1, :cond_3c

    .line 1314
    .line 1315
    const-string v38, "</u>"

    .line 1316
    .line 1317
    goto :goto_1f

    .line 1318
    :cond_43
    :goto_20
    move-object/from16 v1, v29

    .line 1319
    .line 1320
    :goto_21
    invoke-interface {v2, v5}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    .line 1321
    .line 1322
    .line 1323
    move-result v7

    .line 1324
    invoke-interface {v2, v5}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    .line 1325
    .line 1326
    .line 1327
    move-result v5

    .line 1328
    if-eqz v3, :cond_46

    .line 1329
    .line 1330
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1331
    .line 1332
    .line 1333
    new-instance v8, Le1/E;

    .line 1334
    .line 1335
    invoke-direct {v8, v7, v5, v3, v1}, Le1/E;-><init>(IILjava/lang/String;Ljava/lang/String;)V

    .line 1336
    .line 1337
    .line 1338
    invoke-virtual {v0, v7}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 1339
    .line 1340
    .line 1341
    move-result-object v1

    .line 1342
    check-cast v1, Le1/F;

    .line 1343
    .line 1344
    if-nez v1, :cond_44

    .line 1345
    .line 1346
    new-instance v1, Le1/F;

    .line 1347
    .line 1348
    invoke-direct {v1}, Le1/F;-><init>()V

    .line 1349
    .line 1350
    .line 1351
    invoke-virtual {v0, v7, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1352
    .line 1353
    .line 1354
    :cond_44
    iget-object v1, v1, Le1/F;->a:Ljava/util/ArrayList;

    .line 1355
    .line 1356
    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1357
    .line 1358
    .line 1359
    invoke-virtual {v0, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 1360
    .line 1361
    .line 1362
    move-result-object v1

    .line 1363
    check-cast v1, Le1/F;

    .line 1364
    .line 1365
    if-nez v1, :cond_45

    .line 1366
    .line 1367
    new-instance v1, Le1/F;

    .line 1368
    .line 1369
    invoke-direct {v1}, Le1/F;-><init>()V

    .line 1370
    .line 1371
    .line 1372
    invoke-virtual {v0, v5, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1373
    .line 1374
    .line 1375
    :cond_45
    iget-object v1, v1, Le1/F;->b:Ljava/util/ArrayList;

    .line 1376
    .line 1377
    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1378
    .line 1379
    .line 1380
    :cond_46
    const/4 v1, 0x1

    .line 1381
    add-int/2addr v4, v1

    .line 1382
    move-object/from16 v1, v36

    .line 1383
    .line 1384
    move/from16 v3, v39

    .line 1385
    .line 1386
    move-object/from16 v7, v40

    .line 1387
    .line 1388
    move-object/from16 v11, v41

    .line 1389
    .line 1390
    move/from16 v8, v42

    .line 1391
    .line 1392
    move-object/from16 v15, v43

    .line 1393
    .line 1394
    goto/16 :goto_16

    .line 1395
    .line 1396
    :cond_47
    move-object/from16 v40, v7

    .line 1397
    .line 1398
    move-object/from16 v41, v11

    .line 1399
    .line 1400
    move-object/from16 v43, v15

    .line 1401
    .line 1402
    new-instance v1, Ljava/lang/StringBuilder;

    .line 1403
    .line 1404
    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    .line 1405
    .line 1406
    .line 1407
    move-result v3

    .line 1408
    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1409
    .line 1410
    .line 1411
    const/4 v3, 0x0

    .line 1412
    const/4 v4, 0x0

    .line 1413
    :goto_22
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    .line 1414
    .line 1415
    .line 1416
    move-result v5

    .line 1417
    if-ge v3, v5, :cond_4a

    .line 1418
    .line 1419
    invoke-virtual {v0, v3}, Landroid/util/SparseArray;->keyAt(I)I

    .line 1420
    .line 1421
    .line 1422
    move-result v5

    .line 1423
    invoke-interface {v2, v4, v5}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    .line 1424
    .line 1425
    .line 1426
    move-result-object v4

    .line 1427
    invoke-static {v4}, Le1/G;->a(Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 1428
    .line 1429
    .line 1430
    move-result-object v4

    .line 1431
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1432
    .line 1433
    .line 1434
    invoke-virtual {v0, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 1435
    .line 1436
    .line 1437
    move-result-object v4

    .line 1438
    check-cast v4, Le1/F;

    .line 1439
    .line 1440
    iget-object v7, v4, Le1/F;->b:Ljava/util/ArrayList;

    .line 1441
    .line 1442
    sget-object v8, Le1/E;->f:LB/d;

    .line 1443
    .line 1444
    invoke-static {v7, v8}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 1445
    .line 1446
    .line 1447
    iget-object v7, v4, Le1/F;->b:Ljava/util/ArrayList;

    .line 1448
    .line 1449
    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 1450
    .line 1451
    .line 1452
    move-result-object v7

    .line 1453
    :goto_23
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    .line 1454
    .line 1455
    .line 1456
    move-result v8

    .line 1457
    if-eqz v8, :cond_48

    .line 1458
    .line 1459
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1460
    .line 1461
    .line 1462
    move-result-object v8

    .line 1463
    check-cast v8, Le1/E;

    .line 1464
    .line 1465
    iget-object v8, v8, Le1/E;->d:Ljava/lang/String;

    .line 1466
    .line 1467
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1468
    .line 1469
    .line 1470
    goto :goto_23

    .line 1471
    :cond_48
    iget-object v4, v4, Le1/F;->a:Ljava/util/ArrayList;

    .line 1472
    .line 1473
    sget-object v7, Le1/E;->e:LB/d;

    .line 1474
    .line 1475
    invoke-static {v4, v7}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 1476
    .line 1477
    .line 1478
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 1479
    .line 1480
    .line 1481
    move-result-object v4

    .line 1482
    :goto_24
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 1483
    .line 1484
    .line 1485
    move-result v7

    .line 1486
    if-eqz v7, :cond_49

    .line 1487
    .line 1488
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1489
    .line 1490
    .line 1491
    move-result-object v7

    .line 1492
    check-cast v7, Le1/E;

    .line 1493
    .line 1494
    iget-object v7, v7, Le1/E;->c:Ljava/lang/String;

    .line 1495
    .line 1496
    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1497
    .line 1498
    .line 1499
    goto :goto_24

    .line 1500
    :cond_49
    const/4 v7, 0x1

    .line 1501
    add-int/2addr v3, v7

    .line 1502
    move v4, v5

    .line 1503
    goto :goto_22

    .line 1504
    :cond_4a
    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    .line 1505
    .line 1506
    .line 1507
    move-result v0

    .line 1508
    invoke-interface {v2, v4, v0}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    .line 1509
    .line 1510
    .line 1511
    move-result-object v0

    .line 1512
    invoke-static {v0}, Le1/G;->a(Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 1513
    .line 1514
    .line 1515
    move-result-object v0

    .line 1516
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1517
    .line 1518
    .line 1519
    new-instance v2, LF1/e;

    .line 1520
    .line 1521
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1522
    .line 1523
    .line 1524
    move-result-object v0

    .line 1525
    const/4 v1, 0x2

    .line 1526
    invoke-direct {v2, v1, v0}, LF1/e;-><init>(ILjava/lang/String;)V

    .line 1527
    .line 1528
    .line 1529
    :goto_25
    invoke-virtual {v6}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    .line 1530
    .line 1531
    .line 1532
    move-result-object v0

    .line 1533
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 1534
    .line 1535
    .line 1536
    move-result-object v0

    .line 1537
    :goto_26
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 1538
    .line 1539
    .line 1540
    move-result v1

    .line 1541
    if-eqz v1, :cond_4d

    .line 1542
    .line 1543
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1544
    .line 1545
    .line 1546
    move-result-object v1

    .line 1547
    check-cast v1, Ljava/lang/String;

    .line 1548
    .line 1549
    invoke-virtual {v6, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1550
    .line 1551
    .line 1552
    move-result-object v3

    .line 1553
    check-cast v3, Ljava/lang/String;

    .line 1554
    .line 1555
    invoke-virtual {v6, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1556
    .line 1557
    .line 1558
    move-result-object v3

    .line 1559
    check-cast v3, Ljava/lang/String;

    .line 1560
    .line 1561
    if-eqz v3, :cond_4c

    .line 1562
    .line 1563
    invoke-virtual {v6, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1564
    .line 1565
    .line 1566
    move-result-object v1

    .line 1567
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1568
    .line 1569
    .line 1570
    move-result v1

    .line 1571
    if-eqz v1, :cond_4b

    .line 1572
    .line 1573
    goto :goto_27

    .line 1574
    :cond_4b
    const/4 v1, 0x0

    .line 1575
    goto :goto_28

    .line 1576
    :cond_4c
    :goto_27
    const/4 v1, 0x1

    .line 1577
    :goto_28
    invoke-static {v1}, LY/l;->i(Z)V

    .line 1578
    .line 1579
    .line 1580
    goto :goto_26

    .line 1581
    :cond_4d
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1582
    .line 1583
    .line 1584
    move-result-object v0

    .line 1585
    invoke-static {v14}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 1586
    .line 1587
    .line 1588
    move-result-object v1

    .line 1589
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1590
    .line 1591
    .line 1592
    move-result-object v3

    .line 1593
    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1594
    .line 1595
    .line 1596
    move-result-object v4

    .line 1597
    iget v5, v12, LX/b;->q:F

    .line 1598
    .line 1599
    cmpl-float v7, v5, v20

    .line 1600
    .line 1601
    if-eqz v7, :cond_50

    .line 1602
    .line 1603
    const/4 v7, 0x2

    .line 1604
    const/4 v8, 0x1

    .line 1605
    if-eq v9, v7, :cond_4f

    .line 1606
    .line 1607
    if-ne v9, v8, :cond_4e

    .line 1608
    .line 1609
    goto :goto_29

    .line 1610
    :cond_4e
    const-string v9, "skewX"

    .line 1611
    .line 1612
    goto :goto_2a

    .line 1613
    :cond_4f
    :goto_29
    const-string v9, "skewY"

    .line 1614
    .line 1615
    :goto_2a
    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 1616
    .line 1617
    .line 1618
    move-result-object v5

    .line 1619
    new-array v11, v7, [Ljava/lang/Object;

    .line 1620
    .line 1621
    const/4 v7, 0x0

    .line 1622
    aput-object v9, v11, v7

    .line 1623
    .line 1624
    aput-object v5, v11, v8

    .line 1625
    .line 1626
    sget v5, LY/x;->a:I

    .line 1627
    .line 1628
    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 1629
    .line 1630
    const-string v7, "%s(%.2fdeg)"

    .line 1631
    .line 1632
    invoke-static {v5, v7, v11}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 1633
    .line 1634
    .line 1635
    move-result-object v5

    .line 1636
    goto :goto_2b

    .line 1637
    :cond_50
    move-object/from16 v5, v32

    .line 1638
    .line 1639
    :goto_2b
    const/16 v7, 0xe

    .line 1640
    .line 1641
    new-array v7, v7, [Ljava/lang/Object;

    .line 1642
    .line 1643
    const/4 v8, 0x0

    .line 1644
    aput-object v0, v7, v8

    .line 1645
    .line 1646
    const/4 v0, 0x1

    .line 1647
    aput-object v27, v7, v0

    .line 1648
    .line 1649
    const/4 v0, 0x2

    .line 1650
    aput-object v1, v7, v0

    .line 1651
    .line 1652
    const/4 v0, 0x3

    .line 1653
    aput-object v26, v7, v0

    .line 1654
    .line 1655
    const/4 v1, 0x4

    .line 1656
    aput-object v37, v7, v1

    .line 1657
    .line 1658
    const/4 v8, 0x5

    .line 1659
    aput-object v35, v7, v8

    .line 1660
    .line 1661
    const/4 v8, 0x6

    .line 1662
    aput-object v34, v7, v8

    .line 1663
    .line 1664
    const/4 v8, 0x7

    .line 1665
    aput-object v33, v7, v8

    .line 1666
    .line 1667
    const/16 v8, 0x8

    .line 1668
    .line 1669
    aput-object v31, v7, v8

    .line 1670
    .line 1671
    const/16 v8, 0x9

    .line 1672
    .line 1673
    aput-object v30, v7, v8

    .line 1674
    .line 1675
    const/16 v8, 0xa

    .line 1676
    .line 1677
    aput-object v28, v7, v8

    .line 1678
    .line 1679
    const/16 v8, 0xb

    .line 1680
    .line 1681
    aput-object v3, v7, v8

    .line 1682
    .line 1683
    const/16 v3, 0xc

    .line 1684
    .line 1685
    aput-object v4, v7, v3

    .line 1686
    .line 1687
    const/16 v3, 0xd

    .line 1688
    .line 1689
    aput-object v5, v7, v3

    .line 1690
    .line 1691
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 1692
    .line 1693
    const-string v4, "<div style=\'position:absolute;z-index:%s;%s:%.2f%%;%s:%s;%s:%s;text-align:%s;writing-mode:%s;font-size:%s;background-color:%s;transform:translate(%s%%,%s%%)%s;\'>"

    .line 1694
    .line 1695
    invoke-static {v3, v4, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 1696
    .line 1697
    .line 1698
    move-result-object v3

    .line 1699
    move-object/from16 v4, v25

    .line 1700
    .line 1701
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1702
    .line 1703
    .line 1704
    const-string v3, "<span class=\'default_bg\'>"

    .line 1705
    .line 1706
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1707
    .line 1708
    .line 1709
    iget-object v2, v2, LF1/e;->h:Ljava/lang/String;

    .line 1710
    .line 1711
    iget-object v3, v12, LX/b;->c:Landroid/text/Layout$Alignment;

    .line 1712
    .line 1713
    if-eqz v3, :cond_53

    .line 1714
    .line 1715
    sget-object v5, Le1/O;->a:[I

    .line 1716
    .line 1717
    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    .line 1718
    .line 1719
    .line 1720
    move-result v3

    .line 1721
    aget v3, v5, v3

    .line 1722
    .line 1723
    const/4 v5, 0x1

    .line 1724
    if-eq v3, v5, :cond_52

    .line 1725
    .line 1726
    const/4 v5, 0x2

    .line 1727
    if-eq v3, v5, :cond_51

    .line 1728
    .line 1729
    move-object/from16 v3, v19

    .line 1730
    .line 1731
    goto :goto_2c

    .line 1732
    :cond_51
    move-object/from16 v3, v24

    .line 1733
    .line 1734
    goto :goto_2c

    .line 1735
    :cond_52
    const/4 v5, 0x2

    .line 1736
    move-object/from16 v3, v23

    .line 1737
    .line 1738
    :goto_2c
    new-instance v7, Ljava/lang/StringBuilder;

    .line 1739
    .line 1740
    const-string v8, "<span style=\'display:inline-block; text-align:"

    .line 1741
    .line 1742
    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1743
    .line 1744
    .line 1745
    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1746
    .line 1747
    .line 1748
    move-object/from16 v3, v43

    .line 1749
    .line 1750
    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1751
    .line 1752
    .line 1753
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1754
    .line 1755
    .line 1756
    move-result-object v3

    .line 1757
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1758
    .line 1759
    .line 1760
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1761
    .line 1762
    .line 1763
    move-object/from16 v2, v29

    .line 1764
    .line 1765
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1766
    .line 1767
    .line 1768
    goto :goto_2d

    .line 1769
    :cond_53
    const/4 v5, 0x2

    .line 1770
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1771
    .line 1772
    .line 1773
    :goto_2d
    const-string v2, "</span></div>"

    .line 1774
    .line 1775
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1776
    .line 1777
    .line 1778
    const/4 v2, 0x1

    .line 1779
    add-int/2addr v10, v2

    .line 1780
    const/4 v2, 0x3

    .line 1781
    const/4 v3, 0x2

    .line 1782
    const/4 v8, 0x0

    .line 1783
    const v9, 0x3f99999a    # 1.2f

    .line 1784
    .line 1785
    .line 1786
    move-object/from16 v0, p0

    .line 1787
    .line 1788
    move-object v5, v4

    .line 1789
    move-object/from16 v7, v40

    .line 1790
    .line 1791
    move-object/from16 v11, v41

    .line 1792
    .line 1793
    const/4 v4, 0x1

    .line 1794
    goto/16 :goto_1

    .line 1795
    .line 1796
    :cond_54
    move-object v4, v5

    .line 1797
    const-string v0, "</div></body></html>"

    .line 1798
    .line 1799
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1800
    .line 1801
    .line 1802
    new-instance v0, Ljava/lang/StringBuilder;

    .line 1803
    .line 1804
    const-string v1, "<html><head><style>"

    .line 1805
    .line 1806
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1807
    .line 1808
    .line 1809
    invoke-virtual {v6}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    .line 1810
    .line 1811
    .line 1812
    move-result-object v1

    .line 1813
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 1814
    .line 1815
    .line 1816
    move-result-object v1

    .line 1817
    :goto_2e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 1818
    .line 1819
    .line 1820
    move-result v2

    .line 1821
    if-eqz v2, :cond_55

    .line 1822
    .line 1823
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1824
    .line 1825
    .line 1826
    move-result-object v2

    .line 1827
    check-cast v2, Ljava/lang/String;

    .line 1828
    .line 1829
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1830
    .line 1831
    .line 1832
    const-string v3, "{"

    .line 1833
    .line 1834
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1835
    .line 1836
    .line 1837
    invoke-virtual {v6, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1838
    .line 1839
    .line 1840
    move-result-object v2

    .line 1841
    check-cast v2, Ljava/lang/String;

    .line 1842
    .line 1843
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1844
    .line 1845
    .line 1846
    const-string v2, "}"

    .line 1847
    .line 1848
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1849
    .line 1850
    .line 1851
    goto :goto_2e

    .line 1852
    :cond_55
    const-string v1, "</style></head>"

    .line 1853
    .line 1854
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1855
    .line 1856
    .line 1857
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1858
    .line 1859
    .line 1860
    move-result-object v0

    .line 1861
    const/4 v1, 0x0

    .line 1862
    invoke-virtual {v4, v1, v0}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    .line 1863
    .line 1864
    .line 1865
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1866
    .line 1867
    .line 1868
    move-result-object v0

    .line 1869
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 1870
    .line 1871
    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 1872
    .line 1873
    .line 1874
    move-result-object v0

    .line 1875
    const/4 v1, 0x1

    .line 1876
    invoke-static {v0, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    .line 1877
    .line 1878
    .line 1879
    move-result-object v0

    .line 1880
    const-string v1, "text/html"

    .line 1881
    .line 1882
    const-string v2, "base64"

    .line 1883
    .line 1884
    move-object/from16 v3, p0

    .line 1885
    .line 1886
    iget-object v4, v3, Le1/P;->h:Le1/N;

    .line 1887
    .line 1888
    invoke-virtual {v4, v0, v1, v2}, Landroid/webkit/WebView;->loadData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1889
    .line 1890
    .line 1891
    return-void
.end method

.method public final onLayout(ZIIII)V
    .locals 0

    .line 1
    invoke-super/range {p0 .. p5}, Landroid/widget/FrameLayout;->onLayout(ZIIII)V

    .line 2
    .line 3
    .line 4
    if-eqz p1, :cond_0

    .line 5
    .line 6
    iget-object p1, p0, Le1/P;->i:Ljava/util/List;

    .line 7
    .line 8
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 9
    .line 10
    .line 11
    move-result p1

    .line 12
    if-nez p1, :cond_0

    .line 13
    .line 14
    invoke-virtual {p0}, Le1/P;->c()V

    .line 15
    .line 16
    .line 17
    :cond_0
    return-void
.end method
