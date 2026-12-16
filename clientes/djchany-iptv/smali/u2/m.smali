.class public final Lu2/m;
.super Lx2/h;
.source "SourceFile"


# instance fields
.field public final b:Lq2/x;

.field public c:Ljava/net/Socket;

.field public d:Ljava/net/Socket;

.field public e:Lq2/k;

.field public f:Lq2/s;

.field public g:Lx2/o;

.field public h:LD2/B;

.field public i:LD2/A;

.field public j:Z

.field public k:Z

.field public l:I

.field public m:I

.field public n:I

.field public o:I

.field public final p:Ljava/util/ArrayList;

.field public q:J


# direct methods
.method public constructor <init>(Lu2/n;Lq2/x;)V
    .locals 1

    .line 1
    const-string v0, "connectionPool"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    const-string p1, "route"

    .line 7
    .line 8
    invoke-static {p2, p1}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    .line 13
    .line 14
    iput-object p2, p0, Lu2/m;->b:Lq2/x;

    .line 15
    .line 16
    const/4 p1, 0x1

    .line 17
    iput p1, p0, Lu2/m;->o:I

    .line 18
    .line 19
    new-instance p1, Ljava/util/ArrayList;

    .line 20
    .line 21
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 22
    .line 23
    .line 24
    iput-object p1, p0, Lu2/m;->p:Ljava/util/ArrayList;

    .line 25
    .line 26
    const-wide p1, 0x7fffffffffffffffL

    .line 27
    .line 28
    .line 29
    .line 30
    .line 31
    iput-wide p1, p0, Lu2/m;->q:J

    .line 32
    .line 33
    return-void
.end method

.method public static d(Lq2/r;Lq2/x;Ljava/io/IOException;)V
    .locals 3

    .line 1
    const-string v0, "client"

    .line 2
    .line 3
    invoke-static {p0, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    const-string v0, "failedRoute"

    .line 7
    .line 8
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    const-string v0, "failure"

    .line 12
    .line 13
    invoke-static {p2, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    iget-object v0, p1, Lq2/x;->b:Ljava/net/Proxy;

    .line 17
    .line 18
    invoke-virtual {v0}, Ljava/net/Proxy;->type()Ljava/net/Proxy$Type;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    sget-object v1, Ljava/net/Proxy$Type;->DIRECT:Ljava/net/Proxy$Type;

    .line 23
    .line 24
    if-eq v0, v1, :cond_0

    .line 25
    .line 26
    iget-object v0, p1, Lq2/x;->a:Lq2/a;

    .line 27
    .line 28
    iget-object v1, v0, Lq2/a;->g:Ljava/net/ProxySelector;

    .line 29
    .line 30
    iget-object v0, v0, Lq2/a;->h:Lq2/n;

    .line 31
    .line 32
    invoke-virtual {v0}, Lq2/n;->i()Ljava/net/URI;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    iget-object v2, p1, Lq2/x;->b:Ljava/net/Proxy;

    .line 37
    .line 38
    invoke-virtual {v2}, Ljava/net/Proxy;->address()Ljava/net/SocketAddress;

    .line 39
    .line 40
    .line 41
    move-result-object v2

    .line 42
    invoke-virtual {v1, v0, v2, p2}, Ljava/net/ProxySelector;->connectFailed(Ljava/net/URI;Ljava/net/SocketAddress;Ljava/io/IOException;)V

    .line 43
    .line 44
    .line 45
    :cond_0
    iget-object p0, p0, Lq2/r;->E:Lh/M;

    .line 46
    .line 47
    monitor-enter p0

    .line 48
    :try_start_0
    iget-object p2, p0, Lh/M;->g:Ljava/lang/Object;

    .line 49
    .line 50
    check-cast p2, Ljava/util/LinkedHashSet;

    .line 51
    .line 52
    invoke-interface {p2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 53
    .line 54
    .line 55
    monitor-exit p0

    .line 56
    return-void

    .line 57
    :catchall_0
    move-exception p1

    .line 58
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 59
    throw p1
.end method


# virtual methods
.method public final declared-synchronized a(Lx2/o;Lx2/A;)V
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    const-string v0, "connection"

    .line 3
    .line 4
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5
    .line 6
    .line 7
    const-string p1, "settings"

    .line 8
    .line 9
    invoke-static {p2, p1}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    iget p1, p2, Lx2/A;->a:I

    .line 13
    .line 14
    and-int/lit8 p1, p1, 0x10

    .line 15
    .line 16
    if-eqz p1, :cond_0

    .line 17
    .line 18
    iget-object p1, p2, Lx2/A;->b:[I

    .line 19
    .line 20
    const/4 p2, 0x4

    .line 21
    aget p1, p1, p2

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    const p1, 0x7fffffff

    .line 25
    .line 26
    .line 27
    :goto_0
    iput p1, p0, Lu2/m;->o:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 28
    .line 29
    monitor-exit p0

    .line 30
    return-void

    .line 31
    :catchall_0
    move-exception p1

    .line 32
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 33
    throw p1
.end method

.method public final b(Lx2/w;)V
    .locals 2

    .line 1
    const/16 v0, 0x8

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-virtual {p1, v0, v1}, Lx2/w;->c(ILjava/io/IOException;)V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method public final c(IIIZLu2/j;)V
    .locals 7

    .line 1
    const-string v0, "inetSocketAddress"

    .line 2
    .line 3
    const-string v1, "call"

    .line 4
    .line 5
    invoke-static {p5, v1}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, Lu2/m;->f:Lq2/s;

    .line 9
    .line 10
    if-nez v1, :cond_e

    .line 11
    .line 12
    iget-object v1, p0, Lu2/m;->b:Lq2/x;

    .line 13
    .line 14
    iget-object v1, v1, Lq2/x;->a:Lq2/a;

    .line 15
    .line 16
    iget-object v1, v1, Lq2/a;->j:Ljava/util/List;

    .line 17
    .line 18
    new-instance v2, Lu2/b;

    .line 19
    .line 20
    invoke-direct {v2, v1}, Lu2/b;-><init>(Ljava/util/List;)V

    .line 21
    .line 22
    .line 23
    iget-object v3, p0, Lu2/m;->b:Lq2/x;

    .line 24
    .line 25
    iget-object v3, v3, Lq2/x;->a:Lq2/a;

    .line 26
    .line 27
    iget-object v4, v3, Lq2/a;->c:Ljavax/net/ssl/SSLSocketFactory;

    .line 28
    .line 29
    if-nez v4, :cond_2

    .line 30
    .line 31
    sget-object v3, Lq2/i;->f:Lq2/i;

    .line 32
    .line 33
    invoke-interface {v1, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    move-result v1

    .line 37
    if-eqz v1, :cond_1

    .line 38
    .line 39
    iget-object v1, p0, Lu2/m;->b:Lq2/x;

    .line 40
    .line 41
    iget-object v1, v1, Lq2/x;->a:Lq2/a;

    .line 42
    .line 43
    iget-object v1, v1, Lq2/a;->h:Lq2/n;

    .line 44
    .line 45
    iget-object v1, v1, Lq2/n;->d:Ljava/lang/String;

    .line 46
    .line 47
    sget-object v3, Ly2/n;->a:Ly2/n;

    .line 48
    .line 49
    sget-object v3, Ly2/n;->a:Ly2/n;

    .line 50
    .line 51
    invoke-virtual {v3, v1}, Ly2/n;->h(Ljava/lang/String;)Z

    .line 52
    .line 53
    .line 54
    move-result v3

    .line 55
    if-eqz v3, :cond_0

    .line 56
    .line 57
    goto :goto_0

    .line 58
    :cond_0
    new-instance p1, Lu2/o;

    .line 59
    .line 60
    new-instance p2, Ljava/net/UnknownServiceException;

    .line 61
    .line 62
    const-string p3, "CLEARTEXT communication to "

    .line 63
    .line 64
    const-string p4, " not permitted by network security policy"

    .line 65
    .line 66
    invoke-static {p3, v1, p4}, LE/h;->n(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object p3

    .line 70
    invoke-direct {p2, p3}, Ljava/net/UnknownServiceException;-><init>(Ljava/lang/String;)V

    .line 71
    .line 72
    .line 73
    invoke-direct {p1, p2}, Lu2/o;-><init>(Ljava/io/IOException;)V

    .line 74
    .line 75
    .line 76
    throw p1

    .line 77
    :cond_1
    new-instance p1, Lu2/o;

    .line 78
    .line 79
    new-instance p2, Ljava/net/UnknownServiceException;

    .line 80
    .line 81
    const-string p3, "CLEARTEXT communication not enabled for client"

    .line 82
    .line 83
    invoke-direct {p2, p3}, Ljava/net/UnknownServiceException;-><init>(Ljava/lang/String;)V

    .line 84
    .line 85
    .line 86
    invoke-direct {p1, p2}, Lu2/o;-><init>(Ljava/io/IOException;)V

    .line 87
    .line 88
    .line 89
    throw p1

    .line 90
    :cond_2
    iget-object v1, v3, Lq2/a;->i:Ljava/util/List;

    .line 91
    .line 92
    sget-object v3, Lq2/s;->l:Lq2/s;

    .line 93
    .line 94
    invoke-interface {v1, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 95
    .line 96
    .line 97
    move-result v1

    .line 98
    if-nez v1, :cond_d

    .line 99
    .line 100
    :goto_0
    const/4 v1, 0x0

    .line 101
    move-object v3, v1

    .line 102
    :goto_1
    const/4 v4, 0x1

    .line 103
    :try_start_0
    iget-object v5, p0, Lu2/m;->b:Lq2/x;

    .line 104
    .line 105
    iget-object v6, v5, Lq2/x;->a:Lq2/a;

    .line 106
    .line 107
    iget-object v6, v6, Lq2/a;->c:Ljavax/net/ssl/SSLSocketFactory;

    .line 108
    .line 109
    if-eqz v6, :cond_3

    .line 110
    .line 111
    iget-object v5, v5, Lq2/x;->b:Ljava/net/Proxy;

    .line 112
    .line 113
    invoke-virtual {v5}, Ljava/net/Proxy;->type()Ljava/net/Proxy$Type;

    .line 114
    .line 115
    .line 116
    move-result-object v5

    .line 117
    sget-object v6, Ljava/net/Proxy$Type;->HTTP:Ljava/net/Proxy$Type;

    .line 118
    .line 119
    if-ne v5, v6, :cond_3

    .line 120
    .line 121
    const/4 v5, 0x1

    .line 122
    goto :goto_2

    .line 123
    :cond_3
    const/4 v5, 0x0

    .line 124
    :goto_2
    if-eqz v5, :cond_4

    .line 125
    .line 126
    invoke-virtual {p0, p1, p2, p3, p5}, Lu2/m;->f(IIILu2/j;)V

    .line 127
    .line 128
    .line 129
    iget-object v5, p0, Lu2/m;->c:Ljava/net/Socket;

    .line 130
    .line 131
    if-nez v5, :cond_5

    .line 132
    .line 133
    goto :goto_3

    .line 134
    :catch_0
    move-exception v5

    .line 135
    goto :goto_5

    .line 136
    :cond_4
    invoke-virtual {p0, p1, p2, p5}, Lu2/m;->e(IILu2/j;)V

    .line 137
    .line 138
    .line 139
    :cond_5
    invoke-virtual {p0, v2, p5}, Lu2/m;->g(Lu2/b;Lu2/j;)V

    .line 140
    .line 141
    .line 142
    iget-object v5, p0, Lu2/m;->b:Lq2/x;

    .line 143
    .line 144
    iget-object v5, v5, Lq2/x;->c:Ljava/net/InetSocketAddress;

    .line 145
    .line 146
    invoke-static {v5, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 147
    .line 148
    .line 149
    :goto_3
    iget-object p1, p0, Lu2/m;->b:Lq2/x;

    .line 150
    .line 151
    iget-object p2, p1, Lq2/x;->a:Lq2/a;

    .line 152
    .line 153
    iget-object p2, p2, Lq2/a;->c:Ljavax/net/ssl/SSLSocketFactory;

    .line 154
    .line 155
    if-eqz p2, :cond_7

    .line 156
    .line 157
    iget-object p1, p1, Lq2/x;->b:Ljava/net/Proxy;

    .line 158
    .line 159
    invoke-virtual {p1}, Ljava/net/Proxy;->type()Ljava/net/Proxy$Type;

    .line 160
    .line 161
    .line 162
    move-result-object p1

    .line 163
    sget-object p2, Ljava/net/Proxy$Type;->HTTP:Ljava/net/Proxy$Type;

    .line 164
    .line 165
    if-ne p1, p2, :cond_7

    .line 166
    .line 167
    iget-object p1, p0, Lu2/m;->c:Ljava/net/Socket;

    .line 168
    .line 169
    if-eqz p1, :cond_6

    .line 170
    .line 171
    goto :goto_4

    .line 172
    :cond_6
    new-instance p1, Lu2/o;

    .line 173
    .line 174
    new-instance p2, Ljava/net/ProtocolException;

    .line 175
    .line 176
    const-string p3, "Too many tunnel connections attempted: 21"

    .line 177
    .line 178
    invoke-direct {p2, p3}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    .line 179
    .line 180
    .line 181
    invoke-direct {p1, p2}, Lu2/o;-><init>(Ljava/io/IOException;)V

    .line 182
    .line 183
    .line 184
    throw p1

    .line 185
    :cond_7
    :goto_4
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    .line 186
    .line 187
    .line 188
    move-result-wide p1

    .line 189
    iput-wide p1, p0, Lu2/m;->q:J

    .line 190
    .line 191
    return-void

    .line 192
    :goto_5
    iget-object v6, p0, Lu2/m;->d:Ljava/net/Socket;

    .line 193
    .line 194
    if-eqz v6, :cond_8

    .line 195
    .line 196
    invoke-static {v6}, Lr2/b;->d(Ljava/net/Socket;)V

    .line 197
    .line 198
    .line 199
    :cond_8
    iget-object v6, p0, Lu2/m;->c:Ljava/net/Socket;

    .line 200
    .line 201
    if-eqz v6, :cond_9

    .line 202
    .line 203
    invoke-static {v6}, Lr2/b;->d(Ljava/net/Socket;)V

    .line 204
    .line 205
    .line 206
    :cond_9
    iput-object v1, p0, Lu2/m;->d:Ljava/net/Socket;

    .line 207
    .line 208
    iput-object v1, p0, Lu2/m;->c:Ljava/net/Socket;

    .line 209
    .line 210
    iput-object v1, p0, Lu2/m;->h:LD2/B;

    .line 211
    .line 212
    iput-object v1, p0, Lu2/m;->i:LD2/A;

    .line 213
    .line 214
    iput-object v1, p0, Lu2/m;->e:Lq2/k;

    .line 215
    .line 216
    iput-object v1, p0, Lu2/m;->f:Lq2/s;

    .line 217
    .line 218
    iput-object v1, p0, Lu2/m;->g:Lx2/o;

    .line 219
    .line 220
    iput v4, p0, Lu2/m;->o:I

    .line 221
    .line 222
    iget-object v6, p0, Lu2/m;->b:Lq2/x;

    .line 223
    .line 224
    iget-object v6, v6, Lq2/x;->c:Ljava/net/InetSocketAddress;

    .line 225
    .line 226
    invoke-static {v6, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 227
    .line 228
    .line 229
    if-nez v3, :cond_a

    .line 230
    .line 231
    new-instance v3, Lu2/o;

    .line 232
    .line 233
    invoke-direct {v3, v5}, Lu2/o;-><init>(Ljava/io/IOException;)V

    .line 234
    .line 235
    .line 236
    goto :goto_6

    .line 237
    :cond_a
    iget-object v6, v3, Lu2/o;->g:Ljava/io/IOException;

    .line 238
    .line 239
    invoke-static {v6, v5}, Landroid/support/v4/media/session/b;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    .line 240
    .line 241
    .line 242
    iput-object v5, v3, Lu2/o;->h:Ljava/io/IOException;

    .line 243
    .line 244
    :goto_6
    if-eqz p4, :cond_c

    .line 245
    .line 246
    iput-boolean v4, v2, Lu2/b;->d:Z

    .line 247
    .line 248
    iget-boolean v4, v2, Lu2/b;->c:Z

    .line 249
    .line 250
    if-eqz v4, :cond_c

    .line 251
    .line 252
    instance-of v4, v5, Ljava/net/ProtocolException;

    .line 253
    .line 254
    if-nez v4, :cond_c

    .line 255
    .line 256
    instance-of v4, v5, Ljava/io/InterruptedIOException;

    .line 257
    .line 258
    if-nez v4, :cond_c

    .line 259
    .line 260
    instance-of v4, v5, Ljavax/net/ssl/SSLHandshakeException;

    .line 261
    .line 262
    if-eqz v4, :cond_b

    .line 263
    .line 264
    invoke-virtual {v5}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 265
    .line 266
    .line 267
    move-result-object v4

    .line 268
    instance-of v4, v4, Ljava/security/cert/CertificateException;

    .line 269
    .line 270
    if-nez v4, :cond_c

    .line 271
    .line 272
    :cond_b
    instance-of v4, v5, Ljavax/net/ssl/SSLPeerUnverifiedException;

    .line 273
    .line 274
    if-nez v4, :cond_c

    .line 275
    .line 276
    instance-of v4, v5, Ljavax/net/ssl/SSLException;

    .line 277
    .line 278
    if-eqz v4, :cond_c

    .line 279
    .line 280
    goto/16 :goto_1

    .line 281
    .line 282
    :cond_c
    throw v3

    .line 283
    :cond_d
    new-instance p1, Lu2/o;

    .line 284
    .line 285
    new-instance p2, Ljava/net/UnknownServiceException;

    .line 286
    .line 287
    const-string p3, "H2_PRIOR_KNOWLEDGE cannot be used with HTTPS"

    .line 288
    .line 289
    invoke-direct {p2, p3}, Ljava/net/UnknownServiceException;-><init>(Ljava/lang/String;)V

    .line 290
    .line 291
    .line 292
    invoke-direct {p1, p2}, Lu2/o;-><init>(Ljava/io/IOException;)V

    .line 293
    .line 294
    .line 295
    throw p1

    .line 296
    :cond_e
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 297
    .line 298
    const-string p2, "already connected"

    .line 299
    .line 300
    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 301
    .line 302
    .line 303
    throw p1
.end method

.method public final e(IILu2/j;)V
    .locals 4

    .line 1
    iget-object v0, p0, Lu2/m;->b:Lq2/x;

    .line 2
    .line 3
    iget-object v1, v0, Lq2/x;->b:Ljava/net/Proxy;

    .line 4
    .line 5
    iget-object v0, v0, Lq2/x;->a:Lq2/a;

    .line 6
    .line 7
    invoke-virtual {v1}, Ljava/net/Proxy;->type()Ljava/net/Proxy$Type;

    .line 8
    .line 9
    .line 10
    move-result-object v2

    .line 11
    if-nez v2, :cond_0

    .line 12
    .line 13
    const/4 v2, -0x1

    .line 14
    goto :goto_0

    .line 15
    :cond_0
    sget-object v3, Lu2/k;->a:[I

    .line 16
    .line 17
    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    .line 18
    .line 19
    .line 20
    move-result v2

    .line 21
    aget v2, v3, v2

    .line 22
    .line 23
    :goto_0
    const/4 v3, 0x1

    .line 24
    if-eq v2, v3, :cond_1

    .line 25
    .line 26
    const/4 v3, 0x2

    .line 27
    if-eq v2, v3, :cond_1

    .line 28
    .line 29
    new-instance v0, Ljava/net/Socket;

    .line 30
    .line 31
    invoke-direct {v0, v1}, Ljava/net/Socket;-><init>(Ljava/net/Proxy;)V

    .line 32
    .line 33
    .line 34
    goto :goto_1

    .line 35
    :cond_1
    iget-object v0, v0, Lq2/a;->b:Ljavax/net/SocketFactory;

    .line 36
    .line 37
    invoke-virtual {v0}, Ljavax/net/SocketFactory;->createSocket()Ljava/net/Socket;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    invoke-static {v0}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 42
    .line 43
    .line 44
    :goto_1
    iput-object v0, p0, Lu2/m;->c:Ljava/net/Socket;

    .line 45
    .line 46
    iget-object v1, p0, Lu2/m;->b:Lq2/x;

    .line 47
    .line 48
    iget-object v1, v1, Lq2/x;->c:Ljava/net/InetSocketAddress;

    .line 49
    .line 50
    const-string v2, "call"

    .line 51
    .line 52
    invoke-static {p3, v2}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    const-string p3, "inetSocketAddress"

    .line 56
    .line 57
    invoke-static {v1, p3}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    invoke-virtual {v0, p2}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 61
    .line 62
    .line 63
    :try_start_0
    sget-object p2, Ly2/n;->a:Ly2/n;

    .line 64
    .line 65
    sget-object p2, Ly2/n;->a:Ly2/n;

    .line 66
    .line 67
    iget-object p3, p0, Lu2/m;->b:Lq2/x;

    .line 68
    .line 69
    iget-object p3, p3, Lq2/x;->c:Ljava/net/InetSocketAddress;

    .line 70
    .line 71
    invoke-virtual {p2, v0, p3, p1}, Ly2/n;->e(Ljava/net/Socket;Ljava/net/InetSocketAddress;I)V
    :try_end_0
    .catch Ljava/net/ConnectException; {:try_start_0 .. :try_end_0} :catch_1

    .line 72
    .line 73
    .line 74
    :try_start_1
    invoke-static {v0}, Ly2/l;->l0(Ljava/net/Socket;)LD2/d;

    .line 75
    .line 76
    .line 77
    move-result-object p1

    .line 78
    invoke-static {p1}, Ly2/l;->i(LD2/H;)LD2/B;

    .line 79
    .line 80
    .line 81
    move-result-object p1

    .line 82
    iput-object p1, p0, Lu2/m;->h:LD2/B;

    .line 83
    .line 84
    invoke-static {v0}, Ly2/l;->g0(Ljava/net/Socket;)LD2/c;

    .line 85
    .line 86
    .line 87
    move-result-object p1

    .line 88
    invoke-static {p1}, Ly2/l;->h(LD2/F;)LD2/A;

    .line 89
    .line 90
    .line 91
    move-result-object p1

    .line 92
    iput-object p1, p0, Lu2/m;->i:LD2/A;
    :try_end_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_0

    .line 93
    .line 94
    goto :goto_2

    .line 95
    :catch_0
    move-exception p1

    .line 96
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object p2

    .line 100
    const-string p3, "throw with null exception"

    .line 101
    .line 102
    invoke-static {p2, p3}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 103
    .line 104
    .line 105
    move-result p2

    .line 106
    if-nez p2, :cond_2

    .line 107
    .line 108
    :goto_2
    return-void

    .line 109
    :cond_2
    new-instance p2, Ljava/io/IOException;

    .line 110
    .line 111
    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    .line 112
    .line 113
    .line 114
    throw p2

    .line 115
    :catch_1
    move-exception p1

    .line 116
    new-instance p2, Ljava/net/ConnectException;

    .line 117
    .line 118
    new-instance p3, Ljava/lang/StringBuilder;

    .line 119
    .line 120
    const-string v0, "Failed to connect to "

    .line 121
    .line 122
    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 123
    .line 124
    .line 125
    iget-object v0, p0, Lu2/m;->b:Lq2/x;

    .line 126
    .line 127
    iget-object v0, v0, Lq2/x;->c:Ljava/net/InetSocketAddress;

    .line 128
    .line 129
    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 130
    .line 131
    .line 132
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 133
    .line 134
    .line 135
    move-result-object p3

    .line 136
    invoke-direct {p2, p3}, Ljava/net/ConnectException;-><init>(Ljava/lang/String;)V

    .line 137
    .line 138
    .line 139
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 140
    .line 141
    .line 142
    throw p2
.end method

.method public final f(IIILu2/j;)V
    .locals 9

    .line 1
    new-instance v0, LB/g;

    .line 2
    .line 3
    invoke-direct {v0}, LB/g;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lu2/m;->b:Lq2/x;

    .line 7
    .line 8
    iget-object v2, v1, Lq2/x;->a:Lq2/a;

    .line 9
    .line 10
    const-string v3, "url"

    .line 11
    .line 12
    iget-object v2, v2, Lq2/a;->h:Lq2/n;

    .line 13
    .line 14
    invoke-static {v2, v3}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    iput-object v2, v0, LB/g;->i:Ljava/lang/Object;

    .line 18
    .line 19
    const-string v2, "CONNECT"

    .line 20
    .line 21
    const/4 v3, 0x0

    .line 22
    invoke-virtual {v0, v2, v3}, LB/g;->v(Ljava/lang/String;Lq2/t;)V

    .line 23
    .line 24
    .line 25
    iget-object v1, v1, Lq2/x;->a:Lq2/a;

    .line 26
    .line 27
    iget-object v2, v1, Lq2/a;->h:Lq2/n;

    .line 28
    .line 29
    const/4 v4, 0x1

    .line 30
    invoke-static {v2, v4}, Lr2/b;->v(Lq2/n;Z)Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object v2

    .line 34
    const-string v5, "Host"

    .line 35
    .line 36
    invoke-virtual {v0, v5, v2}, LB/g;->p(Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    const-string v2, "Proxy-Connection"

    .line 40
    .line 41
    const-string v5, "Keep-Alive"

    .line 42
    .line 43
    invoke-virtual {v0, v2, v5}, LB/g;->p(Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    const-string v2, "User-Agent"

    .line 47
    .line 48
    const-string v5, "okhttp/4.12.0"

    .line 49
    .line 50
    invoke-virtual {v0, v2, v5}, LB/g;->p(Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {v0}, LB/g;->f()Le0/d;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    new-instance v2, Lp0/c;

    .line 58
    .line 59
    const/4 v5, 0x1

    .line 60
    invoke-direct {v2, v5}, Lp0/c;-><init>(I)V

    .line 61
    .line 62
    .line 63
    const-string v5, "Proxy-Authenticate"

    .line 64
    .line 65
    invoke-static {v5}, Lj/e;->c(Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    const-string v6, "OkHttp-Preemptive"

    .line 69
    .line 70
    invoke-static {v6, v5}, Lj/e;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    .line 72
    .line 73
    invoke-virtual {v2, v5}, Lp0/c;->j(Ljava/lang/String;)V

    .line 74
    .line 75
    .line 76
    invoke-virtual {v2, v5, v6}, Lp0/c;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    .line 78
    .line 79
    invoke-virtual {v2}, Lp0/c;->h()Lq2/l;

    .line 80
    .line 81
    .line 82
    iget-object v2, v1, Lq2/a;->f:Lq2/b;

    .line 83
    .line 84
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 85
    .line 86
    .line 87
    invoke-virtual {p0, p1, p2, p4}, Lu2/m;->e(IILu2/j;)V

    .line 88
    .line 89
    .line 90
    new-instance p1, Ljava/lang/StringBuilder;

    .line 91
    .line 92
    const-string p4, "CONNECT "

    .line 93
    .line 94
    invoke-direct {p1, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 95
    .line 96
    .line 97
    iget-object p4, v0, Le0/d;->b:Ljava/lang/Object;

    .line 98
    .line 99
    check-cast p4, Lq2/n;

    .line 100
    .line 101
    invoke-static {p4, v4}, Lr2/b;->v(Lq2/n;Z)Ljava/lang/String;

    .line 102
    .line 103
    .line 104
    move-result-object p4

    .line 105
    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 106
    .line 107
    .line 108
    const-string p4, " HTTP/1.1"

    .line 109
    .line 110
    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 111
    .line 112
    .line 113
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object p1

    .line 117
    iget-object p4, p0, Lu2/m;->h:LD2/B;

    .line 118
    .line 119
    invoke-static {p4}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 120
    .line 121
    .line 122
    iget-object v2, p0, Lu2/m;->i:LD2/A;

    .line 123
    .line 124
    invoke-static {v2}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 125
    .line 126
    .line 127
    new-instance v4, Lu2/p;

    .line 128
    .line 129
    invoke-direct {v4, v3, p0, p4, v2}, Lu2/p;-><init>(Lq2/r;Lu2/m;LD2/B;LD2/A;)V

    .line 130
    .line 131
    .line 132
    iget-object v3, p4, LD2/B;->g:LD2/H;

    .line 133
    .line 134
    invoke-interface {v3}, LD2/H;->b()LD2/J;

    .line 135
    .line 136
    .line 137
    move-result-object v3

    .line 138
    int-to-long v5, p2

    .line 139
    sget-object p2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 140
    .line 141
    invoke-virtual {v3, v5, v6, p2}, LD2/J;->g(JLjava/util/concurrent/TimeUnit;)LD2/J;

    .line 142
    .line 143
    .line 144
    iget-object v3, v2, LD2/A;->g:LD2/F;

    .line 145
    .line 146
    invoke-interface {v3}, LD2/F;->b()LD2/J;

    .line 147
    .line 148
    .line 149
    move-result-object v3

    .line 150
    int-to-long v5, p3

    .line 151
    invoke-virtual {v3, v5, v6, p2}, LD2/J;->g(JLjava/util/concurrent/TimeUnit;)LD2/J;

    .line 152
    .line 153
    .line 154
    iget-object p3, v0, Le0/d;->d:Ljava/lang/Object;

    .line 155
    .line 156
    check-cast p3, Lq2/l;

    .line 157
    .line 158
    invoke-virtual {v4, p3, p1}, Lu2/p;->l(Lq2/l;Ljava/lang/String;)V

    .line 159
    .line 160
    .line 161
    invoke-virtual {v4}, Lu2/p;->e()V

    .line 162
    .line 163
    .line 164
    const/4 p1, 0x0

    .line 165
    invoke-virtual {v4, p1}, Lu2/p;->g(Z)Lq2/u;

    .line 166
    .line 167
    .line 168
    move-result-object p1

    .line 169
    invoke-static {p1}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 170
    .line 171
    .line 172
    iput-object v0, p1, Lq2/u;->a:Le0/d;

    .line 173
    .line 174
    invoke-virtual {p1}, Lq2/u;->a()Lq2/v;

    .line 175
    .line 176
    .line 177
    move-result-object p1

    .line 178
    invoke-static {p1}, Lr2/b;->j(Lq2/v;)J

    .line 179
    .line 180
    .line 181
    move-result-wide v5

    .line 182
    const-wide/16 v7, -0x1

    .line 183
    .line 184
    cmp-long p3, v5, v7

    .line 185
    .line 186
    if-nez p3, :cond_0

    .line 187
    .line 188
    goto :goto_0

    .line 189
    :cond_0
    invoke-virtual {v4, v5, v6}, Lu2/p;->j(J)Lw2/d;

    .line 190
    .line 191
    .line 192
    move-result-object p3

    .line 193
    const v0, 0x7fffffff

    .line 194
    .line 195
    .line 196
    invoke-static {p3, v0, p2}, Lr2/b;->t(LD2/H;ILjava/util/concurrent/TimeUnit;)Z

    .line 197
    .line 198
    .line 199
    invoke-virtual {p3}, Lw2/d;->close()V

    .line 200
    .line 201
    .line 202
    :goto_0
    const/16 p2, 0xc8

    .line 203
    .line 204
    iget p1, p1, Lq2/v;->j:I

    .line 205
    .line 206
    if-eq p1, p2, :cond_2

    .line 207
    .line 208
    const/16 p2, 0x197

    .line 209
    .line 210
    if-ne p1, p2, :cond_1

    .line 211
    .line 212
    iget-object p1, v1, Lq2/a;->f:Lq2/b;

    .line 213
    .line 214
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 215
    .line 216
    .line 217
    new-instance p1, Ljava/io/IOException;

    .line 218
    .line 219
    const-string p2, "Failed to authenticate with proxy"

    .line 220
    .line 221
    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 222
    .line 223
    .line 224
    throw p1

    .line 225
    :cond_1
    new-instance p2, Ljava/io/IOException;

    .line 226
    .line 227
    const-string p3, "Unexpected response code for CONNECT: "

    .line 228
    .line 229
    invoke-static {p1, p3}, LE/h;->k(ILjava/lang/String;)Ljava/lang/String;

    .line 230
    .line 231
    .line 232
    move-result-object p1

    .line 233
    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 234
    .line 235
    .line 236
    throw p2

    .line 237
    :cond_2
    iget-object p1, p4, LD2/B;->h:LD2/h;

    .line 238
    .line 239
    invoke-virtual {p1}, LD2/h;->d()Z

    .line 240
    .line 241
    .line 242
    move-result p1

    .line 243
    if-eqz p1, :cond_3

    .line 244
    .line 245
    iget-object p1, v2, LD2/A;->h:LD2/h;

    .line 246
    .line 247
    invoke-virtual {p1}, LD2/h;->d()Z

    .line 248
    .line 249
    .line 250
    move-result p1

    .line 251
    if-eqz p1, :cond_3

    .line 252
    .line 253
    return-void

    .line 254
    :cond_3
    new-instance p1, Ljava/io/IOException;

    .line 255
    .line 256
    const-string p2, "TLS tunnel buffered too many bytes!"

    .line 257
    .line 258
    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 259
    .line 260
    .line 261
    throw p1
.end method

.method public final g(Lu2/b;Lu2/j;)V
    .locals 10

    .line 1
    iget-object v0, p0, Lu2/m;->b:Lq2/x;

    .line 2
    .line 3
    iget-object v0, v0, Lq2/x;->a:Lq2/a;

    .line 4
    .line 5
    iget-object v1, v0, Lq2/a;->c:Ljavax/net/ssl/SSLSocketFactory;

    .line 6
    .line 7
    sget-object v2, Lq2/s;->i:Lq2/s;

    .line 8
    .line 9
    if-nez v1, :cond_1

    .line 10
    .line 11
    iget-object p1, v0, Lq2/a;->i:Ljava/util/List;

    .line 12
    .line 13
    sget-object p2, Lq2/s;->l:Lq2/s;

    .line 14
    .line 15
    invoke-interface {p1, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    move-result p1

    .line 19
    if-eqz p1, :cond_0

    .line 20
    .line 21
    iget-object p1, p0, Lu2/m;->c:Ljava/net/Socket;

    .line 22
    .line 23
    iput-object p1, p0, Lu2/m;->d:Ljava/net/Socket;

    .line 24
    .line 25
    iput-object p2, p0, Lu2/m;->f:Lq2/s;

    .line 26
    .line 27
    invoke-virtual {p0}, Lu2/m;->m()V

    .line 28
    .line 29
    .line 30
    return-void

    .line 31
    :cond_0
    iget-object p1, p0, Lu2/m;->c:Ljava/net/Socket;

    .line 32
    .line 33
    iput-object p1, p0, Lu2/m;->d:Ljava/net/Socket;

    .line 34
    .line 35
    iput-object v2, p0, Lu2/m;->f:Lq2/s;

    .line 36
    .line 37
    return-void

    .line 38
    :cond_1
    const-string v0, "call"

    .line 39
    .line 40
    invoke-static {p2, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    const-string p2, "Hostname "

    .line 44
    .line 45
    const-string v0, "\n              |Hostname "

    .line 46
    .line 47
    iget-object v1, p0, Lu2/m;->b:Lq2/x;

    .line 48
    .line 49
    iget-object v1, v1, Lq2/x;->a:Lq2/a;

    .line 50
    .line 51
    iget-object v3, v1, Lq2/a;->c:Ljavax/net/ssl/SSLSocketFactory;

    .line 52
    .line 53
    const/4 v4, 0x0

    .line 54
    :try_start_0
    invoke-static {v3}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 55
    .line 56
    .line 57
    iget-object v5, p0, Lu2/m;->c:Ljava/net/Socket;

    .line 58
    .line 59
    iget-object v6, v1, Lq2/a;->h:Lq2/n;

    .line 60
    .line 61
    iget-object v7, v6, Lq2/n;->d:Ljava/lang/String;

    .line 62
    .line 63
    iget v6, v6, Lq2/n;->e:I

    .line 64
    .line 65
    const/4 v8, 0x1

    .line 66
    invoke-virtual {v3, v5, v7, v6, v8}, Ljavax/net/ssl/SSLSocketFactory;->createSocket(Ljava/net/Socket;Ljava/lang/String;IZ)Ljava/net/Socket;

    .line 67
    .line 68
    .line 69
    move-result-object v3

    .line 70
    const-string v5, "null cannot be cast to non-null type javax.net.ssl.SSLSocket"

    .line 71
    .line 72
    invoke-static {v3, v5}, LZ1/g;->c(Ljava/lang/Object;Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    check-cast v3, Ljavax/net/ssl/SSLSocket;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 76
    .line 77
    :try_start_1
    invoke-virtual {p1, v3}, Lu2/b;->a(Ljavax/net/ssl/SSLSocket;)Lq2/i;

    .line 78
    .line 79
    .line 80
    move-result-object p1

    .line 81
    iget-boolean v5, p1, Lq2/i;->b:Z

    .line 82
    .line 83
    if-eqz v5, :cond_2

    .line 84
    .line 85
    sget-object v5, Ly2/n;->a:Ly2/n;

    .line 86
    .line 87
    sget-object v5, Ly2/n;->a:Ly2/n;

    .line 88
    .line 89
    iget-object v6, v1, Lq2/a;->h:Lq2/n;

    .line 90
    .line 91
    iget-object v6, v6, Lq2/n;->d:Ljava/lang/String;

    .line 92
    .line 93
    iget-object v7, v1, Lq2/a;->i:Ljava/util/List;

    .line 94
    .line 95
    invoke-virtual {v5, v3, v6, v7}, Ly2/n;->d(Ljavax/net/ssl/SSLSocket;Ljava/lang/String;Ljava/util/List;)V

    .line 96
    .line 97
    .line 98
    goto :goto_0

    .line 99
    :catchall_0
    move-exception p1

    .line 100
    move-object v4, v3

    .line 101
    goto/16 :goto_1

    .line 102
    .line 103
    :cond_2
    :goto_0
    invoke-virtual {v3}, Ljavax/net/ssl/SSLSocket;->startHandshake()V

    .line 104
    .line 105
    .line 106
    invoke-virtual {v3}, Ljavax/net/ssl/SSLSocket;->getSession()Ljavax/net/ssl/SSLSession;

    .line 107
    .line 108
    .line 109
    move-result-object v5

    .line 110
    const-string v6, "sslSocketSession"

    .line 111
    .line 112
    invoke-static {v5, v6}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 113
    .line 114
    .line 115
    invoke-static {v5}, Li/a;->i(Ljavax/net/ssl/SSLSession;)Lq2/k;

    .line 116
    .line 117
    .line 118
    move-result-object v6

    .line 119
    iget-object v7, v1, Lq2/a;->d:Ljavax/net/ssl/HostnameVerifier;

    .line 120
    .line 121
    invoke-static {v7}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 122
    .line 123
    .line 124
    iget-object v8, v1, Lq2/a;->h:Lq2/n;

    .line 125
    .line 126
    iget-object v8, v8, Lq2/n;->d:Ljava/lang/String;

    .line 127
    .line 128
    invoke-interface {v7, v8, v5}, Ljavax/net/ssl/HostnameVerifier;->verify(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z

    .line 129
    .line 130
    .line 131
    move-result v5

    .line 132
    if-nez v5, :cond_4

    .line 133
    .line 134
    invoke-virtual {v6}, Lq2/k;->a()Ljava/util/List;

    .line 135
    .line 136
    .line 137
    move-result-object p1

    .line 138
    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    .line 139
    .line 140
    .line 141
    move-result v2

    .line 142
    if-nez v2, :cond_3

    .line 143
    .line 144
    const/4 p2, 0x0

    .line 145
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 146
    .line 147
    .line 148
    move-result-object p1

    .line 149
    const-string p2, "null cannot be cast to non-null type java.security.cert.X509Certificate"

    .line 150
    .line 151
    invoke-static {p1, p2}, LZ1/g;->c(Ljava/lang/Object;Ljava/lang/String;)V

    .line 152
    .line 153
    .line 154
    check-cast p1, Ljava/security/cert/X509Certificate;

    .line 155
    .line 156
    new-instance p2, Ljavax/net/ssl/SSLPeerUnverifiedException;

    .line 157
    .line 158
    new-instance v2, Ljava/lang/StringBuilder;

    .line 159
    .line 160
    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 161
    .line 162
    .line 163
    iget-object v0, v1, Lq2/a;->h:Lq2/n;

    .line 164
    .line 165
    iget-object v0, v0, Lq2/n;->d:Ljava/lang/String;

    .line 166
    .line 167
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 168
    .line 169
    .line 170
    const-string v0, " not verified:\n              |    certificate: "

    .line 171
    .line 172
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 173
    .line 174
    .line 175
    sget-object v0, Lq2/f;->c:Lq2/f;

    .line 176
    .line 177
    invoke-static {p1}, Lj/e;->p(Ljava/security/cert/X509Certificate;)Ljava/lang/String;

    .line 178
    .line 179
    .line 180
    move-result-object v0

    .line 181
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 182
    .line 183
    .line 184
    const-string v0, "\n              |    DN: "

    .line 185
    .line 186
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 187
    .line 188
    .line 189
    invoke-virtual {p1}, Ljava/security/cert/X509Certificate;->getSubjectDN()Ljava/security/Principal;

    .line 190
    .line 191
    .line 192
    move-result-object v0

    .line 193
    invoke-interface {v0}, Ljava/security/Principal;->getName()Ljava/lang/String;

    .line 194
    .line 195
    .line 196
    move-result-object v0

    .line 197
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 198
    .line 199
    .line 200
    const-string v0, "\n              |    subjectAltNames: "

    .line 201
    .line 202
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 203
    .line 204
    .line 205
    const/4 v0, 0x7

    .line 206
    invoke-static {p1, v0}, LC2/c;->a(Ljava/security/cert/X509Certificate;I)Ljava/util/List;

    .line 207
    .line 208
    .line 209
    move-result-object v0

    .line 210
    const/4 v1, 0x2

    .line 211
    invoke-static {p1, v1}, LC2/c;->a(Ljava/security/cert/X509Certificate;I)Ljava/util/List;

    .line 212
    .line 213
    .line 214
    move-result-object p1

    .line 215
    invoke-static {v0, p1}, LN1/i;->F0(Ljava/util/List;Ljava/lang/Iterable;)Ljava/util/ArrayList;

    .line 216
    .line 217
    .line 218
    move-result-object p1

    .line 219
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 220
    .line 221
    .line 222
    const-string p1, "\n              "

    .line 223
    .line 224
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 225
    .line 226
    .line 227
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 228
    .line 229
    .line 230
    move-result-object p1

    .line 231
    invoke-static {p1}, Lh2/h;->r0(Ljava/lang/String;)Ljava/lang/String;

    .line 232
    .line 233
    .line 234
    move-result-object p1

    .line 235
    invoke-direct {p2, p1}, Ljavax/net/ssl/SSLPeerUnverifiedException;-><init>(Ljava/lang/String;)V

    .line 236
    .line 237
    .line 238
    throw p2

    .line 239
    :cond_3
    new-instance p1, Ljavax/net/ssl/SSLPeerUnverifiedException;

    .line 240
    .line 241
    new-instance v0, Ljava/lang/StringBuilder;

    .line 242
    .line 243
    invoke-direct {v0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 244
    .line 245
    .line 246
    iget-object p2, v1, Lq2/a;->h:Lq2/n;

    .line 247
    .line 248
    iget-object p2, p2, Lq2/n;->d:Ljava/lang/String;

    .line 249
    .line 250
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 251
    .line 252
    .line 253
    const-string p2, " not verified (no certificates)"

    .line 254
    .line 255
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 256
    .line 257
    .line 258
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 259
    .line 260
    .line 261
    move-result-object p2

    .line 262
    invoke-direct {p1, p2}, Ljavax/net/ssl/SSLPeerUnverifiedException;-><init>(Ljava/lang/String;)V

    .line 263
    .line 264
    .line 265
    throw p1

    .line 266
    :cond_4
    iget-object p2, v1, Lq2/a;->e:Lq2/f;

    .line 267
    .line 268
    invoke-static {p2}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 269
    .line 270
    .line 271
    new-instance v0, Lq2/k;

    .line 272
    .line 273
    iget-object v5, v6, Lq2/k;->a:Lq2/y;

    .line 274
    .line 275
    iget-object v7, v6, Lq2/k;->b:Lq2/h;

    .line 276
    .line 277
    iget-object v8, v6, Lq2/k;->c:Ljava/util/List;

    .line 278
    .line 279
    new-instance v9, Lu2/l;

    .line 280
    .line 281
    invoke-direct {v9, p2, v6, v1}, Lu2/l;-><init>(Lq2/f;Lq2/k;Lq2/a;)V

    .line 282
    .line 283
    .line 284
    invoke-direct {v0, v5, v7, v8, v9}, Lq2/k;-><init>(Lq2/y;Lq2/h;Ljava/util/List;LY1/a;)V

    .line 285
    .line 286
    .line 287
    iput-object v0, p0, Lu2/m;->e:Lq2/k;

    .line 288
    .line 289
    iget-object v0, v1, Lq2/a;->h:Lq2/n;

    .line 290
    .line 291
    iget-object v0, v0, Lq2/n;->d:Ljava/lang/String;

    .line 292
    .line 293
    const-string v1, "hostname"

    .line 294
    .line 295
    invoke-static {v0, v1}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 296
    .line 297
    .line 298
    iget-object p2, p2, Lq2/f;->a:Ljava/util/Set;

    .line 299
    .line 300
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 301
    .line 302
    .line 303
    move-result-object p2

    .line 304
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 305
    .line 306
    .line 307
    move-result v0

    .line 308
    if-nez v0, :cond_8

    .line 309
    .line 310
    iget-boolean p1, p1, Lq2/i;->b:Z

    .line 311
    .line 312
    if-eqz p1, :cond_5

    .line 313
    .line 314
    sget-object p1, Ly2/n;->a:Ly2/n;

    .line 315
    .line 316
    sget-object p1, Ly2/n;->a:Ly2/n;

    .line 317
    .line 318
    invoke-virtual {p1, v3}, Ly2/n;->f(Ljavax/net/ssl/SSLSocket;)Ljava/lang/String;

    .line 319
    .line 320
    .line 321
    move-result-object v4

    .line 322
    :cond_5
    iput-object v3, p0, Lu2/m;->d:Ljava/net/Socket;

    .line 323
    .line 324
    invoke-static {v3}, Ly2/l;->l0(Ljava/net/Socket;)LD2/d;

    .line 325
    .line 326
    .line 327
    move-result-object p1

    .line 328
    invoke-static {p1}, Ly2/l;->i(LD2/H;)LD2/B;

    .line 329
    .line 330
    .line 331
    move-result-object p1

    .line 332
    iput-object p1, p0, Lu2/m;->h:LD2/B;

    .line 333
    .line 334
    invoke-static {v3}, Ly2/l;->g0(Ljava/net/Socket;)LD2/c;

    .line 335
    .line 336
    .line 337
    move-result-object p1

    .line 338
    invoke-static {p1}, Ly2/l;->h(LD2/F;)LD2/A;

    .line 339
    .line 340
    .line 341
    move-result-object p1

    .line 342
    iput-object p1, p0, Lu2/m;->i:LD2/A;

    .line 343
    .line 344
    if-eqz v4, :cond_6

    .line 345
    .line 346
    invoke-static {v4}, Li/a;->j(Ljava/lang/String;)Lq2/s;

    .line 347
    .line 348
    .line 349
    move-result-object v2

    .line 350
    :cond_6
    iput-object v2, p0, Lu2/m;->f:Lq2/s;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 351
    .line 352
    sget-object p1, Ly2/n;->a:Ly2/n;

    .line 353
    .line 354
    sget-object p1, Ly2/n;->a:Ly2/n;

    .line 355
    .line 356
    invoke-virtual {p1, v3}, Ly2/n;->a(Ljavax/net/ssl/SSLSocket;)V

    .line 357
    .line 358
    .line 359
    iget-object p1, p0, Lu2/m;->f:Lq2/s;

    .line 360
    .line 361
    sget-object p2, Lq2/s;->k:Lq2/s;

    .line 362
    .line 363
    if-ne p1, p2, :cond_7

    .line 364
    .line 365
    invoke-virtual {p0}, Lu2/m;->m()V

    .line 366
    .line 367
    .line 368
    :cond_7
    return-void

    .line 369
    :cond_8
    :try_start_2
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 370
    .line 371
    .line 372
    move-result-object p1

    .line 373
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 374
    .line 375
    .line 376
    new-instance p1, Ljava/lang/ClassCastException;

    .line 377
    .line 378
    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    .line 379
    .line 380
    .line 381
    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 382
    :catchall_1
    move-exception p1

    .line 383
    :goto_1
    if-eqz v4, :cond_9

    .line 384
    .line 385
    sget-object p2, Ly2/n;->a:Ly2/n;

    .line 386
    .line 387
    sget-object p2, Ly2/n;->a:Ly2/n;

    .line 388
    .line 389
    invoke-virtual {p2, v4}, Ly2/n;->a(Ljavax/net/ssl/SSLSocket;)V

    .line 390
    .line 391
    .line 392
    :cond_9
    if-eqz v4, :cond_a

    .line 393
    .line 394
    invoke-static {v4}, Lr2/b;->d(Ljava/net/Socket;)V

    .line 395
    .line 396
    .line 397
    :cond_a
    throw p1
.end method

.method public final declared-synchronized h()V
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget v0, p0, Lu2/m;->m:I

    .line 3
    .line 4
    add-int/lit8 v0, v0, 0x1

    .line 5
    .line 6
    iput v0, p0, Lu2/m;->m:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 7
    .line 8
    monitor-exit p0

    .line 9
    return-void

    .line 10
    :catchall_0
    move-exception v0

    .line 11
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 12
    throw v0
.end method

.method public final i(Lq2/a;Ljava/util/List;)Z
    .locals 9

    .line 1
    const-string v0, "hostname"

    .line 2
    .line 3
    sget-object v1, Lr2/b;->a:[B

    .line 4
    .line 5
    iget-object v1, p0, Lu2/m;->p:Ljava/util/ArrayList;

    .line 6
    .line 7
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    iget v2, p0, Lu2/m;->o:I

    .line 12
    .line 13
    const/4 v3, 0x0

    .line 14
    if-ge v1, v2, :cond_a

    .line 15
    .line 16
    iget-boolean v1, p0, Lu2/m;->j:Z

    .line 17
    .line 18
    if-eqz v1, :cond_0

    .line 19
    .line 20
    goto/16 :goto_1

    .line 21
    .line 22
    :cond_0
    iget-object v1, p0, Lu2/m;->b:Lq2/x;

    .line 23
    .line 24
    iget-object v2, v1, Lq2/x;->a:Lq2/a;

    .line 25
    .line 26
    invoke-virtual {v2, p1}, Lq2/a;->a(Lq2/a;)Z

    .line 27
    .line 28
    .line 29
    move-result v2

    .line 30
    if-nez v2, :cond_1

    .line 31
    .line 32
    return v3

    .line 33
    :cond_1
    iget-object v2, p1, Lq2/a;->h:Lq2/n;

    .line 34
    .line 35
    iget-object v4, v2, Lq2/n;->d:Ljava/lang/String;

    .line 36
    .line 37
    iget-object v5, v1, Lq2/x;->a:Lq2/a;

    .line 38
    .line 39
    iget-object v6, v5, Lq2/a;->h:Lq2/n;

    .line 40
    .line 41
    iget-object v6, v6, Lq2/n;->d:Ljava/lang/String;

    .line 42
    .line 43
    invoke-static {v4, v6}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 44
    .line 45
    .line 46
    move-result v4

    .line 47
    const/4 v6, 0x1

    .line 48
    if-eqz v4, :cond_2

    .line 49
    .line 50
    return v6

    .line 51
    :cond_2
    iget-object v4, p0, Lu2/m;->g:Lx2/o;

    .line 52
    .line 53
    if-nez v4, :cond_3

    .line 54
    .line 55
    return v3

    .line 56
    :cond_3
    if-eqz p2, :cond_a

    .line 57
    .line 58
    invoke-interface {p2}, Ljava/util/Collection;->isEmpty()Z

    .line 59
    .line 60
    .line 61
    move-result v4

    .line 62
    if-eqz v4, :cond_4

    .line 63
    .line 64
    goto/16 :goto_1

    .line 65
    .line 66
    :cond_4
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 67
    .line 68
    .line 69
    move-result-object p2

    .line 70
    :cond_5
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 71
    .line 72
    .line 73
    move-result v4

    .line 74
    if-eqz v4, :cond_a

    .line 75
    .line 76
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object v4

    .line 80
    check-cast v4, Lq2/x;

    .line 81
    .line 82
    iget-object v7, v4, Lq2/x;->b:Ljava/net/Proxy;

    .line 83
    .line 84
    invoke-virtual {v7}, Ljava/net/Proxy;->type()Ljava/net/Proxy$Type;

    .line 85
    .line 86
    .line 87
    move-result-object v7

    .line 88
    sget-object v8, Ljava/net/Proxy$Type;->DIRECT:Ljava/net/Proxy$Type;

    .line 89
    .line 90
    if-ne v7, v8, :cond_5

    .line 91
    .line 92
    iget-object v7, v1, Lq2/x;->b:Ljava/net/Proxy;

    .line 93
    .line 94
    invoke-virtual {v7}, Ljava/net/Proxy;->type()Ljava/net/Proxy$Type;

    .line 95
    .line 96
    .line 97
    move-result-object v7

    .line 98
    if-ne v7, v8, :cond_5

    .line 99
    .line 100
    iget-object v4, v4, Lq2/x;->c:Ljava/net/InetSocketAddress;

    .line 101
    .line 102
    iget-object v7, v1, Lq2/x;->c:Ljava/net/InetSocketAddress;

    .line 103
    .line 104
    invoke-static {v7, v4}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 105
    .line 106
    .line 107
    move-result v4

    .line 108
    if-eqz v4, :cond_5

    .line 109
    .line 110
    sget-object p2, LC2/c;->a:LC2/c;

    .line 111
    .line 112
    iget-object v1, p1, Lq2/a;->d:Ljavax/net/ssl/HostnameVerifier;

    .line 113
    .line 114
    if-eq v1, p2, :cond_6

    .line 115
    .line 116
    return v3

    .line 117
    :cond_6
    sget-object p2, Lr2/b;->a:[B

    .line 118
    .line 119
    iget-object p2, v5, Lq2/a;->h:Lq2/n;

    .line 120
    .line 121
    iget v1, p2, Lq2/n;->e:I

    .line 122
    .line 123
    iget v4, v2, Lq2/n;->e:I

    .line 124
    .line 125
    if-eq v4, v1, :cond_7

    .line 126
    .line 127
    goto :goto_1

    .line 128
    :cond_7
    iget-object p2, p2, Lq2/n;->d:Ljava/lang/String;

    .line 129
    .line 130
    iget-object v1, v2, Lq2/n;->d:Ljava/lang/String;

    .line 131
    .line 132
    invoke-static {v1, p2}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 133
    .line 134
    .line 135
    move-result p2

    .line 136
    if-eqz p2, :cond_8

    .line 137
    .line 138
    goto :goto_0

    .line 139
    :cond_8
    iget-boolean p2, p0, Lu2/m;->k:Z

    .line 140
    .line 141
    if-nez p2, :cond_a

    .line 142
    .line 143
    iget-object p2, p0, Lu2/m;->e:Lq2/k;

    .line 144
    .line 145
    if-eqz p2, :cond_a

    .line 146
    .line 147
    invoke-virtual {p2}, Lq2/k;->a()Ljava/util/List;

    .line 148
    .line 149
    .line 150
    move-result-object p2

    .line 151
    invoke-interface {p2}, Ljava/util/Collection;->isEmpty()Z

    .line 152
    .line 153
    .line 154
    move-result v2

    .line 155
    if-nez v2, :cond_a

    .line 156
    .line 157
    invoke-interface {p2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 158
    .line 159
    .line 160
    move-result-object p2

    .line 161
    const-string v2, "null cannot be cast to non-null type java.security.cert.X509Certificate"

    .line 162
    .line 163
    invoke-static {p2, v2}, LZ1/g;->c(Ljava/lang/Object;Ljava/lang/String;)V

    .line 164
    .line 165
    .line 166
    check-cast p2, Ljava/security/cert/X509Certificate;

    .line 167
    .line 168
    invoke-static {v1, p2}, LC2/c;->c(Ljava/lang/String;Ljava/security/cert/X509Certificate;)Z

    .line 169
    .line 170
    .line 171
    move-result p2

    .line 172
    if-eqz p2, :cond_a

    .line 173
    .line 174
    :goto_0
    :try_start_0
    iget-object p1, p1, Lq2/a;->e:Lq2/f;

    .line 175
    .line 176
    invoke-static {p1}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 177
    .line 178
    .line 179
    iget-object p2, p0, Lu2/m;->e:Lq2/k;

    .line 180
    .line 181
    invoke-static {p2}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 182
    .line 183
    .line 184
    invoke-virtual {p2}, Lq2/k;->a()Ljava/util/List;

    .line 185
    .line 186
    .line 187
    move-result-object p2

    .line 188
    invoke-static {v1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 189
    .line 190
    .line 191
    const-string v0, "peerCertificates"

    .line 192
    .line 193
    invoke-static {p2, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 194
    .line 195
    .line 196
    iget-object p1, p1, Lq2/f;->a:Ljava/util/Set;

    .line 197
    .line 198
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 199
    .line 200
    .line 201
    move-result-object p1

    .line 202
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 203
    .line 204
    .line 205
    move-result p2

    .line 206
    if-nez p2, :cond_9

    .line 207
    .line 208
    return v6

    .line 209
    :cond_9
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 210
    .line 211
    .line 212
    move-result-object p1

    .line 213
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 214
    .line 215
    .line 216
    new-instance p1, Ljava/lang/ClassCastException;

    .line 217
    .line 218
    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    .line 219
    .line 220
    .line 221
    throw p1
    :try_end_0
    .catch Ljavax/net/ssl/SSLPeerUnverifiedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 222
    :catch_0
    :cond_a
    :goto_1
    return v3
.end method

.method public final j(Z)Z
    .locals 9

    .line 1
    sget-object v0, Lr2/b;->a:[B

    .line 2
    .line 3
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    iget-object v2, p0, Lu2/m;->c:Ljava/net/Socket;

    .line 8
    .line 9
    invoke-static {v2}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 10
    .line 11
    .line 12
    iget-object v3, p0, Lu2/m;->d:Ljava/net/Socket;

    .line 13
    .line 14
    invoke-static {v3}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 15
    .line 16
    .line 17
    iget-object v4, p0, Lu2/m;->h:LD2/B;

    .line 18
    .line 19
    invoke-static {v4}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {v2}, Ljava/net/Socket;->isClosed()Z

    .line 23
    .line 24
    .line 25
    move-result v2

    .line 26
    const/4 v5, 0x0

    .line 27
    if-nez v2, :cond_3

    .line 28
    .line 29
    invoke-virtual {v3}, Ljava/net/Socket;->isClosed()Z

    .line 30
    .line 31
    .line 32
    move-result v2

    .line 33
    if-nez v2, :cond_3

    .line 34
    .line 35
    invoke-virtual {v3}, Ljava/net/Socket;->isInputShutdown()Z

    .line 36
    .line 37
    .line 38
    move-result v2

    .line 39
    if-nez v2, :cond_3

    .line 40
    .line 41
    invoke-virtual {v3}, Ljava/net/Socket;->isOutputShutdown()Z

    .line 42
    .line 43
    .line 44
    move-result v2

    .line 45
    if-eqz v2, :cond_0

    .line 46
    .line 47
    goto :goto_1

    .line 48
    :cond_0
    iget-object v2, p0, Lu2/m;->g:Lx2/o;

    .line 49
    .line 50
    if-eqz v2, :cond_1

    .line 51
    .line 52
    invoke-virtual {v2, v0, v1}, Lx2/o;->d(J)Z

    .line 53
    .line 54
    .line 55
    move-result p1

    .line 56
    return p1

    .line 57
    :cond_1
    monitor-enter p0

    .line 58
    :try_start_0
    iget-wide v6, p0, Lu2/m;->q:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 59
    .line 60
    sub-long/2addr v0, v6

    .line 61
    monitor-exit p0

    .line 62
    const-wide v6, 0x2540be400L

    .line 63
    .line 64
    .line 65
    .line 66
    .line 67
    const/4 v2, 0x1

    .line 68
    cmp-long v8, v0, v6

    .line 69
    .line 70
    if-ltz v8, :cond_2

    .line 71
    .line 72
    if-eqz p1, :cond_2

    .line 73
    .line 74
    :try_start_1
    invoke-virtual {v3}, Ljava/net/Socket;->getSoTimeout()I

    .line 75
    .line 76
    .line 77
    move-result p1
    :try_end_1
    .catch Ljava/net/SocketTimeoutException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 78
    :try_start_2
    invoke-virtual {v3, v2}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 79
    .line 80
    .line 81
    invoke-virtual {v4}, LD2/B;->a()Z

    .line 82
    .line 83
    .line 84
    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 85
    xor-int/2addr v0, v2

    .line 86
    :try_start_3
    invoke-virtual {v3, p1}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 87
    .line 88
    .line 89
    move v5, v0

    .line 90
    goto :goto_0

    .line 91
    :catchall_0
    move-exception v0

    .line 92
    invoke-virtual {v3, p1}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 93
    .line 94
    .line 95
    throw v0
    :try_end_3
    .catch Ljava/net/SocketTimeoutException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    .line 96
    :catch_0
    const/4 v5, 0x1

    .line 97
    :catch_1
    :goto_0
    return v5

    .line 98
    :cond_2
    return v2

    .line 99
    :catchall_1
    move-exception p1

    .line 100
    monitor-exit p0

    .line 101
    throw p1

    .line 102
    :cond_3
    :goto_1
    return v5
.end method

.method public final k(Lq2/r;Lv2/f;)Lv2/d;
    .locals 6

    .line 1
    const-string v0, "client"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lu2/m;->d:Ljava/net/Socket;

    .line 7
    .line 8
    invoke-static {v0}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 9
    .line 10
    .line 11
    iget-object v1, p0, Lu2/m;->h:LD2/B;

    .line 12
    .line 13
    invoke-static {v1}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    iget-object v2, p0, Lu2/m;->i:LD2/A;

    .line 17
    .line 18
    invoke-static {v2}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 19
    .line 20
    .line 21
    iget-object v3, p0, Lu2/m;->g:Lx2/o;

    .line 22
    .line 23
    if-eqz v3, :cond_0

    .line 24
    .line 25
    new-instance v0, Lx2/p;

    .line 26
    .line 27
    invoke-direct {v0, p1, p0, p2, v3}, Lx2/p;-><init>(Lq2/r;Lu2/m;Lv2/f;Lx2/o;)V

    .line 28
    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_0
    iget v3, p2, Lv2/f;->g:I

    .line 32
    .line 33
    invoke-virtual {v0, v3}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 34
    .line 35
    .line 36
    iget-object v0, v1, LD2/B;->g:LD2/H;

    .line 37
    .line 38
    invoke-interface {v0}, LD2/H;->b()LD2/J;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    int-to-long v3, v3

    .line 43
    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 44
    .line 45
    invoke-virtual {v0, v3, v4, v5}, LD2/J;->g(JLjava/util/concurrent/TimeUnit;)LD2/J;

    .line 46
    .line 47
    .line 48
    iget-object v0, v2, LD2/A;->g:LD2/F;

    .line 49
    .line 50
    invoke-interface {v0}, LD2/F;->b()LD2/J;

    .line 51
    .line 52
    .line 53
    move-result-object v0

    .line 54
    iget p2, p2, Lv2/f;->h:I

    .line 55
    .line 56
    int-to-long v3, p2

    .line 57
    invoke-virtual {v0, v3, v4, v5}, LD2/J;->g(JLjava/util/concurrent/TimeUnit;)LD2/J;

    .line 58
    .line 59
    .line 60
    new-instance v0, Lu2/p;

    .line 61
    .line 62
    invoke-direct {v0, p1, p0, v1, v2}, Lu2/p;-><init>(Lq2/r;Lu2/m;LD2/B;LD2/A;)V

    .line 63
    .line 64
    .line 65
    :goto_0
    return-object v0
.end method

.method public final declared-synchronized l()V
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    const/4 v0, 0x1

    .line 3
    :try_start_0
    iput-boolean v0, p0, Lu2/m;->j:Z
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

.method public final m()V
    .locals 8

    .line 1
    iget-object v0, p0, Lu2/m;->d:Ljava/net/Socket;

    .line 2
    .line 3
    invoke-static {v0}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lu2/m;->h:LD2/B;

    .line 7
    .line 8
    invoke-static {v1}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 9
    .line 10
    .line 11
    iget-object v2, p0, Lu2/m;->i:LD2/A;

    .line 12
    .line 13
    invoke-static {v2}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    const/4 v3, 0x0

    .line 17
    invoke-virtual {v0, v3}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 18
    .line 19
    .line 20
    new-instance v4, Le0/d;

    .line 21
    .line 22
    sget-object v5, Lt2/d;->h:Lt2/d;

    .line 23
    .line 24
    invoke-direct {v4, v5}, Le0/d;-><init>(Lt2/d;)V

    .line 25
    .line 26
    .line 27
    iget-object v6, p0, Lu2/m;->b:Lq2/x;

    .line 28
    .line 29
    iget-object v6, v6, Lq2/x;->a:Lq2/a;

    .line 30
    .line 31
    iget-object v6, v6, Lq2/a;->h:Lq2/n;

    .line 32
    .line 33
    iget-object v6, v6, Lq2/n;->d:Ljava/lang/String;

    .line 34
    .line 35
    const-string v7, "peerName"

    .line 36
    .line 37
    invoke-static {v6, v7}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    iput-object v0, v4, Le0/d;->c:Ljava/lang/Object;

    .line 41
    .line 42
    new-instance v0, Ljava/lang/StringBuilder;

    .line 43
    .line 44
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 45
    .line 46
    .line 47
    sget-object v7, Lr2/b;->g:Ljava/lang/String;

    .line 48
    .line 49
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 50
    .line 51
    .line 52
    const/16 v7, 0x20

    .line 53
    .line 54
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 55
    .line 56
    .line 57
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 58
    .line 59
    .line 60
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v0

    .line 64
    const-string v6, "<set-?>"

    .line 65
    .line 66
    invoke-static {v0, v6}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 67
    .line 68
    .line 69
    iput-object v0, v4, Le0/d;->d:Ljava/lang/Object;

    .line 70
    .line 71
    iput-object v1, v4, Le0/d;->e:Ljava/lang/Object;

    .line 72
    .line 73
    iput-object v2, v4, Le0/d;->f:Ljava/lang/Object;

    .line 74
    .line 75
    iput-object p0, v4, Le0/d;->g:Ljava/lang/Object;

    .line 76
    .line 77
    new-instance v0, Lx2/o;

    .line 78
    .line 79
    invoke-direct {v0, v4}, Lx2/o;-><init>(Le0/d;)V

    .line 80
    .line 81
    .line 82
    iput-object v0, p0, Lu2/m;->g:Lx2/o;

    .line 83
    .line 84
    sget-object v1, Lx2/o;->F:Lx2/A;

    .line 85
    .line 86
    iget v2, v1, Lx2/A;->a:I

    .line 87
    .line 88
    and-int/lit8 v2, v2, 0x10

    .line 89
    .line 90
    if-eqz v2, :cond_0

    .line 91
    .line 92
    iget-object v1, v1, Lx2/A;->b:[I

    .line 93
    .line 94
    const/4 v2, 0x4

    .line 95
    aget v1, v1, v2

    .line 96
    .line 97
    goto :goto_0

    .line 98
    :cond_0
    const v1, 0x7fffffff

    .line 99
    .line 100
    .line 101
    :goto_0
    iput v1, p0, Lu2/m;->o:I

    .line 102
    .line 103
    iget-object v1, v0, Lx2/o;->C:Lx2/x;

    .line 104
    .line 105
    const-string v2, ">> CONNECTION "

    .line 106
    .line 107
    monitor-enter v1

    .line 108
    :try_start_0
    iget-boolean v4, v1, Lx2/x;->j:Z

    .line 109
    .line 110
    if-nez v4, :cond_4

    .line 111
    .line 112
    sget-object v4, Lx2/x;->l:Ljava/util/logging/Logger;

    .line 113
    .line 114
    sget-object v6, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    .line 115
    .line 116
    invoke-virtual {v4, v6}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    .line 117
    .line 118
    .line 119
    move-result v6

    .line 120
    if-eqz v6, :cond_1

    .line 121
    .line 122
    new-instance v6, Ljava/lang/StringBuilder;

    .line 123
    .line 124
    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 125
    .line 126
    .line 127
    sget-object v2, Lx2/f;->a:LD2/k;

    .line 128
    .line 129
    invoke-virtual {v2}, LD2/k;->d()Ljava/lang/String;

    .line 130
    .line 131
    .line 132
    move-result-object v2

    .line 133
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 134
    .line 135
    .line 136
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 137
    .line 138
    .line 139
    move-result-object v2

    .line 140
    new-array v6, v3, [Ljava/lang/Object;

    .line 141
    .line 142
    invoke-static {v2, v6}, Lr2/b;->h(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 143
    .line 144
    .line 145
    move-result-object v2

    .line 146
    invoke-virtual {v4, v2}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 147
    .line 148
    .line 149
    goto :goto_1

    .line 150
    :catchall_0
    move-exception v0

    .line 151
    goto :goto_2

    .line 152
    :cond_1
    :goto_1
    iget-object v2, v1, Lx2/x;->g:LD2/A;

    .line 153
    .line 154
    sget-object v4, Lx2/f;->a:LD2/k;

    .line 155
    .line 156
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 157
    .line 158
    .line 159
    const-string v6, "byteString"

    .line 160
    .line 161
    invoke-static {v4, v6}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 162
    .line 163
    .line 164
    iget-boolean v6, v2, LD2/A;->i:Z

    .line 165
    .line 166
    if-nez v6, :cond_3

    .line 167
    .line 168
    iget-object v6, v2, LD2/A;->h:LD2/h;

    .line 169
    .line 170
    invoke-virtual {v6, v4}, LD2/h;->D(LD2/k;)V

    .line 171
    .line 172
    .line 173
    invoke-virtual {v2}, LD2/A;->a()LD2/i;

    .line 174
    .line 175
    .line 176
    iget-object v2, v1, Lx2/x;->g:LD2/A;

    .line 177
    .line 178
    invoke-virtual {v2}, LD2/A;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 179
    .line 180
    .line 181
    monitor-exit v1

    .line 182
    iget-object v1, v0, Lx2/o;->C:Lx2/x;

    .line 183
    .line 184
    iget-object v2, v0, Lx2/o;->v:Lx2/A;

    .line 185
    .line 186
    invoke-virtual {v1, v2}, Lx2/x;->l(Lx2/A;)V

    .line 187
    .line 188
    .line 189
    iget-object v1, v0, Lx2/o;->v:Lx2/A;

    .line 190
    .line 191
    invoke-virtual {v1}, Lx2/A;->a()I

    .line 192
    .line 193
    .line 194
    move-result v1

    .line 195
    const v2, 0xffff

    .line 196
    .line 197
    .line 198
    if-eq v1, v2, :cond_2

    .line 199
    .line 200
    iget-object v4, v0, Lx2/o;->C:Lx2/x;

    .line 201
    .line 202
    sub-int/2addr v1, v2

    .line 203
    int-to-long v1, v1

    .line 204
    invoke-virtual {v4, v3, v1, v2}, Lx2/x;->n(IJ)V

    .line 205
    .line 206
    .line 207
    :cond_2
    invoke-virtual {v5}, Lt2/d;->e()Lt2/c;

    .line 208
    .line 209
    .line 210
    move-result-object v1

    .line 211
    iget-object v2, v0, Lx2/o;->i:Ljava/lang/String;

    .line 212
    .line 213
    iget-object v0, v0, Lx2/o;->D:Lx2/k;

    .line 214
    .line 215
    new-instance v3, Lt2/b;

    .line 216
    .line 217
    const/4 v4, 0x0

    .line 218
    invoke-direct {v3, v2, v0, v4}, Lt2/b;-><init>(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 219
    .line 220
    .line 221
    const-wide/16 v4, 0x0

    .line 222
    .line 223
    invoke-virtual {v1, v3, v4, v5}, Lt2/c;->c(Lt2/a;J)V

    .line 224
    .line 225
    .line 226
    return-void

    .line 227
    :cond_3
    :try_start_1
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 228
    .line 229
    const-string v2, "closed"

    .line 230
    .line 231
    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 232
    .line 233
    .line 234
    throw v0

    .line 235
    :cond_4
    new-instance v0, Ljava/io/IOException;

    .line 236
    .line 237
    const-string v2, "closed"

    .line 238
    .line 239
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 240
    .line 241
    .line 242
    throw v0

    .line 243
    :goto_2
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 244
    throw v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "Connection{"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, Lu2/m;->b:Lq2/x;

    .line 9
    .line 10
    iget-object v2, v1, Lq2/x;->a:Lq2/a;

    .line 11
    .line 12
    iget-object v2, v2, Lq2/a;->h:Lq2/n;

    .line 13
    .line 14
    iget-object v2, v2, Lq2/n;->d:Ljava/lang/String;

    .line 15
    .line 16
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    const/16 v2, 0x3a

    .line 20
    .line 21
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    iget-object v2, v1, Lq2/x;->a:Lq2/a;

    .line 25
    .line 26
    iget-object v2, v2, Lq2/a;->h:Lq2/n;

    .line 27
    .line 28
    iget v2, v2, Lq2/n;->e:I

    .line 29
    .line 30
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    const-string v2, ", proxy="

    .line 34
    .line 35
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    iget-object v2, v1, Lq2/x;->b:Ljava/net/Proxy;

    .line 39
    .line 40
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    const-string v2, " hostAddress="

    .line 44
    .line 45
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    iget-object v1, v1, Lq2/x;->c:Ljava/net/InetSocketAddress;

    .line 49
    .line 50
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 51
    .line 52
    .line 53
    const-string v1, " cipherSuite="

    .line 54
    .line 55
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    .line 58
    iget-object v1, p0, Lu2/m;->e:Lq2/k;

    .line 59
    .line 60
    if-eqz v1, :cond_0

    .line 61
    .line 62
    iget-object v1, v1, Lq2/k;->b:Lq2/h;

    .line 63
    .line 64
    if-nez v1, :cond_1

    .line 65
    .line 66
    :cond_0
    const-string v1, "none"

    .line 67
    .line 68
    :cond_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 69
    .line 70
    .line 71
    const-string v1, " protocol="

    .line 72
    .line 73
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 74
    .line 75
    .line 76
    iget-object v1, p0, Lu2/m;->f:Lq2/s;

    .line 77
    .line 78
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 79
    .line 80
    .line 81
    const/16 v1, 0x7d

    .line 82
    .line 83
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 84
    .line 85
    .line 86
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object v0

    .line 90
    return-object v0
.end method
