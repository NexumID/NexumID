.class public final LE1/u0;
.super LS1/h;
.source "SourceFile"

# interfaces
.implements LY1/p;


# instance fields
.field public final synthetic k:Lh/l;

.field public final synthetic l:LE1/s0;

.field public final synthetic m:Landroid/widget/ProgressBar;


# direct methods
.method public constructor <init>(Lh/l;LE1/s0;Landroid/widget/ProgressBar;LQ1/d;)V
    .locals 0

    .line 1
    iput-object p1, p0, LE1/u0;->k:Lh/l;

    .line 2
    .line 3
    iput-object p2, p0, LE1/u0;->l:LE1/s0;

    .line 4
    .line 5
    iput-object p3, p0, LE1/u0;->m:Landroid/widget/ProgressBar;

    .line 6
    .line 7
    const/4 p1, 0x2

    .line 8
    invoke-direct {p0, p1, p4}, LS1/h;-><init>(ILQ1/d;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Li2/r;

    .line 2
    .line 3
    check-cast p2, LQ1/d;

    .line 4
    .line 5
    invoke-virtual {p0, p2, p1}, LE1/u0;->k(LQ1/d;Ljava/lang/Object;)LQ1/d;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    check-cast p1, LE1/u0;

    .line 10
    .line 11
    sget-object p2, LM1/k;->a:LM1/k;

    .line 12
    .line 13
    invoke-virtual {p1, p2}, LE1/u0;->l(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    return-object p1
.end method

.method public final k(LQ1/d;Ljava/lang/Object;)LQ1/d;
    .locals 3

    .line 1
    new-instance p2, LE1/u0;

    .line 2
    .line 3
    iget-object v0, p0, LE1/u0;->l:LE1/s0;

    .line 4
    .line 5
    iget-object v1, p0, LE1/u0;->m:Landroid/widget/ProgressBar;

    .line 6
    .line 7
    iget-object v2, p0, LE1/u0;->k:Lh/l;

    .line 8
    .line 9
    invoke-direct {p2, v2, v0, v1, p1}, LE1/u0;-><init>(Lh/l;LE1/s0;Landroid/widget/ProgressBar;LQ1/d;)V

    .line 10
    .line 11
    .line 12
    return-object p2
.end method

.method public final l(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    invoke-static/range {p1 .. p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    iget-object v0, v1, LE1/u0;->m:Landroid/widget/ProgressBar;

    .line 7
    .line 8
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 9
    .line 10
    iget-object v3, v1, LE1/u0;->k:Lh/l;

    .line 11
    .line 12
    const-string v4, "updates"

    .line 13
    .line 14
    const/16 v5, 0x18

    .line 15
    .line 16
    if-lt v2, v5, :cond_0

    .line 17
    .line 18
    new-instance v2, Ljava/io/File;

    .line 19
    .line 20
    invoke-virtual {v3}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    .line 21
    .line 22
    .line 23
    move-result-object v3

    .line 24
    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_0
    new-instance v2, Ljava/io/File;

    .line 29
    .line 30
    invoke-virtual {v3}, Landroid/content/Context;->getExternalCacheDir()Ljava/io/File;

    .line 31
    .line 32
    .line 33
    move-result-object v6

    .line 34
    if-nez v6, :cond_1

    .line 35
    .line 36
    invoke-virtual {v3}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    .line 37
    .line 38
    .line 39
    move-result-object v6

    .line 40
    :cond_1
    invoke-direct {v2, v6, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    :goto_0
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 44
    .line 45
    .line 46
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    .line 47
    .line 48
    .line 49
    move-result-object v3

    .line 50
    const/4 v4, 0x0

    .line 51
    if-eqz v3, :cond_2

    .line 52
    .line 53
    array-length v6, v3

    .line 54
    const/4 v7, 0x0

    .line 55
    :goto_1
    if-ge v7, v6, :cond_2

    .line 56
    .line 57
    aget-object v8, v3, v7

    .line 58
    .line 59
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    .line 60
    .line 61
    .line 62
    add-int/lit8 v7, v7, 0x1

    .line 63
    .line 64
    goto :goto_1

    .line 65
    :cond_2
    new-instance v3, Ljava/io/File;

    .line 66
    .line 67
    iget-object v6, v1, LE1/u0;->l:LE1/s0;

    .line 68
    .line 69
    iget-object v7, v6, LE1/s0;->b:Ljava/lang/String;

    .line 70
    .line 71
    const-string v8, "djchany-iptv-"

    .line 72
    .line 73
    const-string v9, ".apk"

    .line 74
    .line 75
    invoke-static {v8, v7, v9}, LE/h;->n(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object v7

    .line 79
    invoke-direct {v3, v2, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 80
    .line 81
    .line 82
    const-string v2, "SHA-256"

    .line 83
    .line 84
    invoke-static {v2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 85
    .line 86
    .line 87
    move-result-object v2

    .line 88
    invoke-static {}, LD1/p;->a()Lq2/r;

    .line 89
    .line 90
    .line 91
    move-result-object v7

    .line 92
    new-instance v8, LB/g;

    .line 93
    .line 94
    invoke-direct {v8}, LB/g;-><init>()V

    .line 95
    .line 96
    .line 97
    iget-object v9, v6, LE1/s0;->c:Ljava/lang/String;

    .line 98
    .line 99
    invoke-virtual {v8, v9}, LB/g;->C(Ljava/lang/String;)V

    .line 100
    .line 101
    .line 102
    invoke-virtual {v8}, LB/g;->f()Le0/d;

    .line 103
    .line 104
    .line 105
    move-result-object v8

    .line 106
    invoke-virtual {v7, v8}, Lq2/r;->a(Le0/d;)Lu2/j;

    .line 107
    .line 108
    .line 109
    move-result-object v7

    .line 110
    invoke-virtual {v7}, Lu2/j;->f()Lq2/v;

    .line 111
    .line 112
    .line 113
    move-result-object v7

    .line 114
    :try_start_0
    invoke-virtual {v7}, Lq2/v;->c()Z

    .line 115
    .line 116
    .line 117
    move-result v8

    .line 118
    if-eqz v8, :cond_9

    .line 119
    .line 120
    iget-object v8, v7, Lq2/v;->m:Lo1/n;

    .line 121
    .line 122
    if-eqz v8, :cond_8

    .line 123
    .line 124
    invoke-virtual {v8}, Lo1/n;->a()J

    .line 125
    .line 126
    .line 127
    move-result-wide v9

    .line 128
    invoke-virtual {v8}, Lo1/n;->f()LD2/j;

    .line 129
    .line 130
    .line 131
    move-result-object v8

    .line 132
    invoke-interface {v8}, LD2/j;->t()Ljava/io/InputStream;

    .line 133
    .line 134
    .line 135
    move-result-object v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 136
    :try_start_1
    new-instance v11, Ljava/io/FileOutputStream;

    .line 137
    .line 138
    invoke-direct {v11, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 139
    .line 140
    .line 141
    const/high16 v12, 0x10000

    .line 142
    .line 143
    :try_start_2
    new-array v12, v12, [B

    .line 144
    .line 145
    const-wide/16 v13, 0x0

    .line 146
    .line 147
    move-wide v15, v13

    .line 148
    :goto_2
    invoke-virtual {v8, v12}, Ljava/io/InputStream;->read([B)I

    .line 149
    .line 150
    .line 151
    move-result v5

    .line 152
    if-ltz v5, :cond_4

    .line 153
    .line 154
    invoke-virtual {v11, v12, v4, v5}, Ljava/io/FileOutputStream;->write([BII)V

    .line 155
    .line 156
    .line 157
    invoke-virtual {v2, v12, v4, v5}, Ljava/security/MessageDigest;->update([BII)V

    .line 158
    .line 159
    .line 160
    int-to-long v4, v5

    .line 161
    add-long/2addr v15, v4

    .line 162
    cmp-long v4, v9, v13

    .line 163
    .line 164
    if-lez v4, :cond_3

    .line 165
    .line 166
    const/16 v4, 0x64

    .line 167
    .line 168
    int-to-long v4, v4

    .line 169
    mul-long v4, v4, v15

    .line 170
    .line 171
    div-long/2addr v4, v9

    .line 172
    long-to-int v5, v4

    .line 173
    invoke-virtual {v0, v5}, Landroid/widget/ProgressBar;->setProgress(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 174
    .line 175
    .line 176
    goto :goto_3

    .line 177
    :catchall_0
    move-exception v0

    .line 178
    move-object v2, v0

    .line 179
    goto :goto_5

    .line 180
    :cond_3
    :goto_3
    const/4 v4, 0x0

    .line 181
    goto :goto_2

    .line 182
    :cond_4
    const/4 v0, 0x0

    .line 183
    :try_start_3
    invoke-static {v11, v0}, Ly2/d;->g(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 184
    .line 185
    .line 186
    :try_start_4
    invoke-static {v8, v0}, Ly2/d;->g(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 187
    .line 188
    .line 189
    invoke-static {v7, v0}, Ly2/d;->g(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 190
    .line 191
    .line 192
    invoke-virtual {v2}, Ljava/security/MessageDigest;->digest()[B

    .line 193
    .line 194
    .line 195
    move-result-object v0

    .line 196
    const-string v2, "digest(...)"

    .line 197
    .line 198
    invoke-static {v0, v2}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 199
    .line 200
    .line 201
    new-instance v2, LD1/b;

    .line 202
    .line 203
    const/4 v4, 0x6

    .line 204
    invoke-direct {v2, v4}, LD1/b;-><init>(I)V

    .line 205
    .line 206
    .line 207
    invoke-static {v0, v2}, LN1/h;->Z([BLY1/l;)Ljava/lang/String;

    .line 208
    .line 209
    .line 210
    move-result-object v0

    .line 211
    iget-object v2, v6, LE1/s0;->d:Ljava/lang/String;

    .line 212
    .line 213
    if-eqz v2, :cond_6

    .line 214
    .line 215
    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 216
    .line 217
    .line 218
    move-result v0

    .line 219
    if-eqz v0, :cond_5

    .line 220
    .line 221
    goto :goto_4

    .line 222
    :cond_5
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 223
    .line 224
    .line 225
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 226
    .line 227
    const-string v2, "La descarga est\u00e1 da\u00f1ada"

    .line 228
    .line 229
    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 230
    .line 231
    .line 232
    throw v0

    .line 233
    :cond_6
    :goto_4
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 234
    .line 235
    const/16 v2, 0x18

    .line 236
    .line 237
    if-ge v0, v2, :cond_7

    .line 238
    .line 239
    const/4 v0, 0x1

    .line 240
    const/4 v2, 0x0

    .line 241
    invoke-virtual {v3, v0, v2}, Ljava/io/File;->setReadable(ZZ)Z

    .line 242
    .line 243
    .line 244
    :cond_7
    return-object v3

    .line 245
    :catchall_1
    move-exception v0

    .line 246
    move-object v2, v0

    .line 247
    goto :goto_7

    .line 248
    :catchall_2
    move-exception v0

    .line 249
    move-object v2, v0

    .line 250
    goto :goto_6

    .line 251
    :goto_5
    :try_start_5
    throw v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 252
    :catchall_3
    move-exception v0

    .line 253
    move-object v3, v0

    .line 254
    :try_start_6
    invoke-static {v11, v2}, Ly2/d;->g(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 255
    .line 256
    .line 257
    throw v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 258
    :goto_6
    :try_start_7
    throw v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 259
    :catchall_4
    move-exception v0

    .line 260
    move-object v3, v0

    .line 261
    :try_start_8
    invoke-static {v8, v2}, Ly2/d;->g(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 262
    .line 263
    .line 264
    throw v3

    .line 265
    :cond_8
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 266
    .line 267
    const-string v2, "Sin contenido"

    .line 268
    .line 269
    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 270
    .line 271
    .line 272
    throw v0

    .line 273
    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 274
    .line 275
    iget v2, v7, Lq2/v;->j:I

    .line 276
    .line 277
    new-instance v3, Ljava/lang/StringBuilder;

    .line 278
    .line 279
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 280
    .line 281
    .line 282
    const-string v4, "HTTP "

    .line 283
    .line 284
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 285
    .line 286
    .line 287
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 288
    .line 289
    .line 290
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 291
    .line 292
    .line 293
    move-result-object v2

    .line 294
    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 295
    .line 296
    .line 297
    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 298
    :goto_7
    :try_start_9
    throw v2
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    .line 299
    :catchall_5
    move-exception v0

    .line 300
    move-object v3, v0

    .line 301
    invoke-static {v7, v2}, Ly2/d;->g(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 302
    .line 303
    .line 304
    throw v3
.end method
