.class public abstract Li/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static a:Ljava/lang/Boolean;


# direct methods
.method public static final a(Landroid/content/Context;LB1/m;)Lw1/e;
    .locals 12

    .line 1
    const/16 v0, 0x15

    .line 2
    .line 3
    const/4 v1, 0x2

    .line 4
    const/4 v2, 0x3

    .line 5
    const/4 v3, 0x1

    .line 6
    const/4 v4, 0x0

    .line 7
    const-class v5, Landroid/net/ConnectivityManager;

    .line 8
    .line 9
    invoke-static {p0, v5}, Lj/e;->l(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object v5

    .line 13
    check-cast v5, Landroid/net/ConnectivityManager;

    .line 14
    .line 15
    if-eqz v5, :cond_4

    .line 16
    .line 17
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 18
    .line 19
    const/16 v7, 0x21

    .line 20
    .line 21
    const-string v8, "android.permission.ACCESS_NETWORK_STATE"

    .line 22
    .line 23
    if-ge v6, v7, :cond_3

    .line 24
    .line 25
    const-string v7, "android.permission.POST_NOTIFICATIONS"

    .line 26
    .line 27
    invoke-static {v7, v8}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    .line 28
    .line 29
    .line 30
    move-result v7

    .line 31
    if-eqz v7, :cond_3

    .line 32
    .line 33
    new-instance v7, Lu/i;

    .line 34
    .line 35
    invoke-direct {v7, p0}, Lu/i;-><init>(Landroid/content/Context;)V

    .line 36
    .line 37
    .line 38
    const/16 v8, 0x18

    .line 39
    .line 40
    if-lt v6, v8, :cond_0

    .line 41
    .line 42
    iget-object p0, v7, Lu/i;->a:Landroid/app/NotificationManager;

    .line 43
    .line 44
    invoke-static {p0}, Lu/h;->a(Landroid/app/NotificationManager;)Z

    .line 45
    .line 46
    .line 47
    move-result v3

    .line 48
    goto :goto_0

    .line 49
    :cond_0
    const-string v6, "appops"

    .line 50
    .line 51
    invoke-virtual {p0, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    move-result-object v6

    .line 55
    check-cast v6, Landroid/app/AppOpsManager;

    .line 56
    .line 57
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    .line 58
    .line 59
    .line 60
    move-result-object v7

    .line 61
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object p0

    .line 69
    iget v7, v7, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 70
    .line 71
    :try_start_0
    const-class v8, Landroid/app/AppOpsManager;

    .line 72
    .line 73
    invoke-virtual {v8}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object v8

    .line 77
    invoke-static {v8}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 78
    .line 79
    .line 80
    move-result-object v8

    .line 81
    const-string v9, "checkOpNoThrow"

    .line 82
    .line 83
    new-array v10, v2, [Ljava/lang/Class;

    .line 84
    .line 85
    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    .line 86
    .line 87
    aput-object v11, v10, v4

    .line 88
    .line 89
    aput-object v11, v10, v3

    .line 90
    .line 91
    const-class v11, Ljava/lang/String;

    .line 92
    .line 93
    aput-object v11, v10, v1

    .line 94
    .line 95
    invoke-virtual {v8, v9, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 96
    .line 97
    .line 98
    move-result-object v9

    .line 99
    const-string v10, "OP_POST_NOTIFICATION"

    .line 100
    .line 101
    invoke-virtual {v8, v10}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 102
    .line 103
    .line 104
    move-result-object v8

    .line 105
    const-class v10, Ljava/lang/Integer;

    .line 106
    .line 107
    invoke-virtual {v8, v10}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    .line 109
    .line 110
    move-result-object v8

    .line 111
    check-cast v8, Ljava/lang/Integer;

    .line 112
    .line 113
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 114
    .line 115
    .line 116
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 117
    .line 118
    .line 119
    move-result-object v7

    .line 120
    new-array v2, v2, [Ljava/lang/Object;

    .line 121
    .line 122
    aput-object v8, v2, v4

    .line 123
    .line 124
    aput-object v7, v2, v3

    .line 125
    .line 126
    aput-object p0, v2, v1

    .line 127
    .line 128
    invoke-virtual {v9, v6, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 129
    .line 130
    .line 131
    move-result-object p0

    .line 132
    check-cast p0, Ljava/lang/Integer;

    .line 133
    .line 134
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 135
    .line 136
    .line 137
    move-result p0
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 138
    if-nez p0, :cond_1

    .line 139
    .line 140
    goto :goto_0

    .line 141
    :cond_1
    const/4 v3, 0x0

    .line 142
    goto :goto_0

    .line 143
    :catch_0
    nop

    .line 144
    :goto_0
    if-eqz v3, :cond_2

    .line 145
    .line 146
    goto :goto_1

    .line 147
    :cond_2
    const/4 v4, -0x1

    .line 148
    goto :goto_1

    .line 149
    :cond_3
    invoke-static {}, Landroid/os/Process;->myPid()I

    .line 150
    .line 151
    .line 152
    move-result v1

    .line 153
    invoke-static {}, Landroid/os/Process;->myUid()I

    .line 154
    .line 155
    .line 156
    move-result v2

    .line 157
    invoke-virtual {p0, v8, v1, v2}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    .line 158
    .line 159
    .line 160
    move-result v4

    .line 161
    :goto_1
    if-nez v4, :cond_4

    .line 162
    .line 163
    :try_start_1
    new-instance p0, LE/o;

    .line 164
    .line 165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 166
    .line 167
    .line 168
    iput-object v5, p0, LE/o;->g:Ljava/lang/Object;

    .line 169
    .line 170
    iput-object p1, p0, LE/o;->h:Ljava/lang/Object;

    .line 171
    .line 172
    new-instance p1, Lw1/f;

    .line 173
    .line 174
    invoke-direct {p1, p0}, Lw1/f;-><init>(LE/o;)V

    .line 175
    .line 176
    .line 177
    iput-object p1, p0, LE/o;->i:Ljava/lang/Object;

    .line 178
    .line 179
    new-instance v1, Landroid/net/NetworkRequest$Builder;

    .line 180
    .line 181
    invoke-direct {v1}, Landroid/net/NetworkRequest$Builder;-><init>()V

    .line 182
    .line 183
    .line 184
    const/16 v2, 0xc

    .line 185
    .line 186
    invoke-virtual {v1, v2}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    .line 187
    .line 188
    .line 189
    move-result-object v1

    .line 190
    invoke-virtual {v1}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    .line 191
    .line 192
    .line 193
    move-result-object v1

    .line 194
    invoke-virtual {v5, v1, p1}, Landroid/net/ConnectivityManager;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 195
    .line 196
    .line 197
    goto :goto_2

    .line 198
    :catch_1
    new-instance p0, Lf1/d;

    .line 199
    .line 200
    invoke-direct {p0, v0}, Lf1/d;-><init>(I)V

    .line 201
    .line 202
    .line 203
    :goto_2
    return-object p0

    .line 204
    :cond_4
    new-instance p0, Lf1/d;

    .line 205
    .line 206
    invoke-direct {p0, v0}, Lf1/d;-><init>(I)V

    .line 207
    .line 208
    .line 209
    return-object p0
.end method

.method public static e(Ljava/io/Closeable;)V
    .locals 0

    .line 1
    if-eqz p0, :cond_0

    .line 2
    .line 3
    :try_start_0
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 4
    .line 5
    .line 6
    :catch_0
    :cond_0
    return-void
.end method

.method public static final f(IIIILy1/g;)D
    .locals 4

    .line 1
    int-to-double v0, p2

    .line 2
    int-to-double v2, p0

    .line 3
    div-double/2addr v0, v2

    .line 4
    int-to-double p2, p3

    .line 5
    int-to-double p0, p1

    .line 6
    div-double/2addr p2, p0

    .line 7
    invoke-virtual {p4}, Ljava/lang/Enum;->ordinal()I

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    if-eqz p0, :cond_1

    .line 12
    .line 13
    const/4 p1, 0x1

    .line 14
    if-ne p0, p1, :cond_0

    .line 15
    .line 16
    invoke-static {v0, v1, p2, p3}, Ljava/lang/Math;->min(DD)D

    .line 17
    .line 18
    .line 19
    move-result-wide p0

    .line 20
    goto :goto_0

    .line 21
    :cond_0
    new-instance p0, LM1/d;

    .line 22
    .line 23
    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    .line 24
    .line 25
    .line 26
    throw p0

    .line 27
    :cond_1
    invoke-static {v0, v1, p2, p3}, Ljava/lang/Math;->max(DD)D

    .line 28
    .line 29
    .line 30
    move-result-wide p0

    .line 31
    :goto_0
    return-wide p0
.end method

.method public static g(Ljava/io/File;Landroid/content/res/Resources;I)Z
    .locals 0

    .line 1
    :try_start_0
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    .line 2
    .line 3
    .line 4
    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 5
    :try_start_1
    invoke-static {p0, p1}, Li/a;->h(Ljava/io/File;Ljava/io/InputStream;)Z

    .line 6
    .line 7
    .line 8
    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 9
    invoke-static {p1}, Li/a;->e(Ljava/io/Closeable;)V

    .line 10
    .line 11
    .line 12
    return p0

    .line 13
    :catchall_0
    move-exception p0

    .line 14
    goto :goto_0

    .line 15
    :catchall_1
    move-exception p0

    .line 16
    const/4 p1, 0x0

    .line 17
    :goto_0
    invoke-static {p1}, Li/a;->e(Ljava/io/Closeable;)V

    .line 18
    .line 19
    .line 20
    throw p0
.end method

.method public static h(Ljava/io/File;Ljava/io/InputStream;)Z
    .locals 5

    .line 1
    invoke-static {}, Landroid/os/StrictMode;->allowThreadDiskWrites()Landroid/os/StrictMode$ThreadPolicy;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const/4 v1, 0x0

    .line 6
    const/4 v2, 0x0

    .line 7
    :try_start_0
    new-instance v3, Ljava/io/FileOutputStream;

    .line 8
    .line 9
    invoke-direct {v3, p0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 10
    .line 11
    .line 12
    const/16 p0, 0x400

    .line 13
    .line 14
    :try_start_1
    new-array p0, p0, [B

    .line 15
    .line 16
    :goto_0
    invoke-virtual {p1, p0}, Ljava/io/InputStream;->read([B)I

    .line 17
    .line 18
    .line 19
    move-result v2

    .line 20
    const/4 v4, -0x1

    .line 21
    if-eq v2, v4, :cond_0

    .line 22
    .line 23
    invoke-virtual {v3, p0, v1, v2}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :catchall_0
    move-exception p0

    .line 28
    move-object v2, v3

    .line 29
    goto :goto_2

    .line 30
    :catch_0
    move-exception p0

    .line 31
    move-object v2, v3

    .line 32
    goto :goto_1

    .line 33
    :cond_0
    invoke-static {v3}, Li/a;->e(Ljava/io/Closeable;)V

    .line 34
    .line 35
    .line 36
    invoke-static {v0}, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V

    .line 37
    .line 38
    .line 39
    const/4 p0, 0x1

    .line 40
    return p0

    .line 41
    :catchall_1
    move-exception p0

    .line 42
    goto :goto_2

    .line 43
    :catch_1
    move-exception p0

    .line 44
    :goto_1
    :try_start_2
    const-string p1, "TypefaceCompatUtil"

    .line 45
    .line 46
    new-instance v3, Ljava/lang/StringBuilder;

    .line 47
    .line 48
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 49
    .line 50
    .line 51
    const-string v4, "Error copying resource contents to temp file: "

    .line 52
    .line 53
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 54
    .line 55
    .line 56
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object p0

    .line 60
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 61
    .line 62
    .line 63
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 68
    .line 69
    .line 70
    invoke-static {v2}, Li/a;->e(Ljava/io/Closeable;)V

    .line 71
    .line 72
    .line 73
    invoke-static {v0}, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V

    .line 74
    .line 75
    .line 76
    return v1

    .line 77
    :goto_2
    invoke-static {v2}, Li/a;->e(Ljava/io/Closeable;)V

    .line 78
    .line 79
    .line 80
    invoke-static {v0}, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V

    .line 81
    .line 82
    .line 83
    throw p0
.end method

.method public static i(Ljavax/net/ssl/SSLSession;)Lq2/k;
    .locals 6

    .line 1
    sget-object v0, LN1/r;->g:LN1/r;

    .line 2
    .line 3
    invoke-interface {p0}, Ljavax/net/ssl/SSLSession;->getCipherSuite()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    if-eqz v1, :cond_6

    .line 8
    .line 9
    const-string v2, "TLS_NULL_WITH_NULL_NULL"

    .line 10
    .line 11
    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    move-result v2

    .line 15
    if-eqz v2, :cond_0

    .line 16
    .line 17
    const/4 v2, 0x1

    .line 18
    goto :goto_0

    .line 19
    :cond_0
    const-string v2, "SSL_NULL_WITH_NULL_NULL"

    .line 20
    .line 21
    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result v2

    .line 25
    :goto_0
    if-nez v2, :cond_5

    .line 26
    .line 27
    sget-object v2, Lq2/h;->b:Lq2/b;

    .line 28
    .line 29
    invoke-virtual {v2, v1}, Lq2/b;->d(Ljava/lang/String;)Lq2/h;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    invoke-interface {p0}, Ljavax/net/ssl/SSLSession;->getProtocol()Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    if-eqz v2, :cond_4

    .line 38
    .line 39
    const-string v3, "NONE"

    .line 40
    .line 41
    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 42
    .line 43
    .line 44
    move-result v3

    .line 45
    if-nez v3, :cond_3

    .line 46
    .line 47
    invoke-static {v2}, Lj/e;->i(Ljava/lang/String;)Lq2/y;

    .line 48
    .line 49
    .line 50
    move-result-object v2

    .line 51
    :try_start_0
    invoke-interface {p0}, Ljavax/net/ssl/SSLSession;->getPeerCertificates()[Ljava/security/cert/Certificate;

    .line 52
    .line 53
    .line 54
    move-result-object v3

    .line 55
    if-eqz v3, :cond_1

    .line 56
    .line 57
    array-length v4, v3

    .line 58
    invoke-static {v3, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    move-result-object v3

    .line 62
    invoke-static {v3}, Lr2/b;->k([Ljava/lang/Object;)Ljava/util/List;

    .line 63
    .line 64
    .line 65
    move-result-object v3
    :try_end_0
    .catch Ljavax/net/ssl/SSLPeerUnverifiedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 66
    goto :goto_1

    .line 67
    :catch_0
    :cond_1
    move-object v3, v0

    .line 68
    :goto_1
    new-instance v4, Lq2/k;

    .line 69
    .line 70
    invoke-interface {p0}, Ljavax/net/ssl/SSLSession;->getLocalCertificates()[Ljava/security/cert/Certificate;

    .line 71
    .line 72
    .line 73
    move-result-object p0

    .line 74
    if-eqz p0, :cond_2

    .line 75
    .line 76
    array-length v0, p0

    .line 77
    invoke-static {p0, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object p0

    .line 81
    invoke-static {p0}, Lr2/b;->k([Ljava/lang/Object;)Ljava/util/List;

    .line 82
    .line 83
    .line 84
    move-result-object v0

    .line 85
    :cond_2
    new-instance p0, LE2/f;

    .line 86
    .line 87
    const/4 v5, 0x2

    .line 88
    invoke-direct {p0, v5, v3}, LE2/f;-><init>(ILjava/lang/Object;)V

    .line 89
    .line 90
    .line 91
    invoke-direct {v4, v2, v1, v0, p0}, Lq2/k;-><init>(Lq2/y;Lq2/h;Ljava/util/List;LY1/a;)V

    .line 92
    .line 93
    .line 94
    return-object v4

    .line 95
    :cond_3
    new-instance p0, Ljava/io/IOException;

    .line 96
    .line 97
    const-string v0, "tlsVersion == NONE"

    .line 98
    .line 99
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 100
    .line 101
    .line 102
    throw p0

    .line 103
    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 104
    .line 105
    const-string v0, "tlsVersion == null"

    .line 106
    .line 107
    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 108
    .line 109
    .line 110
    throw p0

    .line 111
    :cond_5
    new-instance p0, Ljava/io/IOException;

    .line 112
    .line 113
    const-string v0, "cipherSuite == "

    .line 114
    .line 115
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 116
    .line 117
    .line 118
    move-result-object v0

    .line 119
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 120
    .line 121
    .line 122
    throw p0

    .line 123
    :cond_6
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 124
    .line 125
    const-string v0, "cipherSuite == null"

    .line 126
    .line 127
    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 128
    .line 129
    .line 130
    throw p0
.end method

.method public static j(Ljava/lang/String;)Lq2/s;
    .locals 2

    .line 1
    const-string v0, "http/1.0"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    sget-object p0, Lq2/s;->h:Lq2/s;

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    const-string v0, "http/1.1"

    .line 13
    .line 14
    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    if-eqz v0, :cond_1

    .line 19
    .line 20
    sget-object p0, Lq2/s;->i:Lq2/s;

    .line 21
    .line 22
    goto :goto_0

    .line 23
    :cond_1
    const-string v0, "h2_prior_knowledge"

    .line 24
    .line 25
    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    if-eqz v0, :cond_2

    .line 30
    .line 31
    sget-object p0, Lq2/s;->l:Lq2/s;

    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_2
    const-string v0, "h2"

    .line 35
    .line 36
    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 37
    .line 38
    .line 39
    move-result v0

    .line 40
    if-eqz v0, :cond_3

    .line 41
    .line 42
    sget-object p0, Lq2/s;->k:Lq2/s;

    .line 43
    .line 44
    goto :goto_0

    .line 45
    :cond_3
    const-string v0, "spdy/3.1"

    .line 46
    .line 47
    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 48
    .line 49
    .line 50
    move-result v0

    .line 51
    if-eqz v0, :cond_4

    .line 52
    .line 53
    sget-object p0, Lq2/s;->j:Lq2/s;

    .line 54
    .line 55
    goto :goto_0

    .line 56
    :cond_4
    const-string v0, "quic"

    .line 57
    .line 58
    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 59
    .line 60
    .line 61
    move-result v0

    .line 62
    if-eqz v0, :cond_5

    .line 63
    .line 64
    sget-object p0, Lq2/s;->m:Lq2/s;

    .line 65
    .line 66
    :goto_0
    return-object p0

    .line 67
    :cond_5
    new-instance v0, Ljava/io/IOException;

    .line 68
    .line 69
    const-string v1, "Unexpected protocol: "

    .line 70
    .line 71
    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object p0

    .line 75
    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 76
    .line 77
    .line 78
    throw v0
.end method

.method public static k(Landroid/content/Context;I)Landroid/content/res/ColorStateList;
    .locals 8

    .line 1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    new-instance v1, Lw/l;

    .line 10
    .line 11
    invoke-direct {v1, v0, p0}, Lw/l;-><init>(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;)V

    .line 12
    .line 13
    .line 14
    sget-object v2, Lw/n;->c:Ljava/lang/Object;

    .line 15
    .line 16
    monitor-enter v2

    .line 17
    :try_start_0
    sget-object v3, Lw/n;->b:Ljava/util/WeakHashMap;

    .line 18
    .line 19
    invoke-virtual {v3, v1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object v3

    .line 23
    check-cast v3, Landroid/util/SparseArray;

    .line 24
    .line 25
    const/4 v4, 0x0

    .line 26
    if-eqz v3, :cond_3

    .line 27
    .line 28
    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    .line 29
    .line 30
    .line 31
    move-result v5

    .line 32
    if-lez v5, :cond_3

    .line 33
    .line 34
    invoke-virtual {v3, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v5

    .line 38
    check-cast v5, Lw/k;

    .line 39
    .line 40
    if-eqz v5, :cond_3

    .line 41
    .line 42
    iget-object v6, v5, Lw/k;->b:Landroid/content/res/Configuration;

    .line 43
    .line 44
    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 45
    .line 46
    .line 47
    move-result-object v7

    .line 48
    invoke-virtual {v6, v7}, Landroid/content/res/Configuration;->equals(Landroid/content/res/Configuration;)Z

    .line 49
    .line 50
    .line 51
    move-result v6

    .line 52
    if-eqz v6, :cond_2

    .line 53
    .line 54
    if-nez p0, :cond_0

    .line 55
    .line 56
    iget v6, v5, Lw/k;->c:I

    .line 57
    .line 58
    if-eqz v6, :cond_1

    .line 59
    .line 60
    goto :goto_0

    .line 61
    :catchall_0
    move-exception p0

    .line 62
    goto :goto_4

    .line 63
    :cond_0
    :goto_0
    if-eqz p0, :cond_2

    .line 64
    .line 65
    iget v6, v5, Lw/k;->c:I

    .line 66
    .line 67
    invoke-virtual {p0}, Landroid/content/res/Resources$Theme;->hashCode()I

    .line 68
    .line 69
    .line 70
    move-result v7

    .line 71
    if-ne v6, v7, :cond_2

    .line 72
    .line 73
    :cond_1
    iget-object v3, v5, Lw/k;->a:Landroid/content/res/ColorStateList;

    .line 74
    .line 75
    monitor-exit v2

    .line 76
    goto :goto_1

    .line 77
    :cond_2
    invoke-virtual {v3, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 78
    .line 79
    .line 80
    :cond_3
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 81
    move-object v3, v4

    .line 82
    :goto_1
    if-eqz v3, :cond_4

    .line 83
    .line 84
    goto :goto_3

    .line 85
    :cond_4
    sget-object v2, Lw/n;->a:Ljava/lang/ThreadLocal;

    .line 86
    .line 87
    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    move-result-object v3

    .line 91
    check-cast v3, Landroid/util/TypedValue;

    .line 92
    .line 93
    if-nez v3, :cond_5

    .line 94
    .line 95
    new-instance v3, Landroid/util/TypedValue;

    .line 96
    .line 97
    invoke-direct {v3}, Landroid/util/TypedValue;-><init>()V

    .line 98
    .line 99
    .line 100
    invoke-virtual {v2, v3}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 101
    .line 102
    .line 103
    :cond_5
    const/4 v2, 0x1

    .line 104
    invoke-virtual {v0, p1, v3, v2}, Landroid/content/res/Resources;->getValue(ILandroid/util/TypedValue;Z)V

    .line 105
    .line 106
    .line 107
    iget v2, v3, Landroid/util/TypedValue;->type:I

    .line 108
    .line 109
    const/16 v3, 0x1c

    .line 110
    .line 111
    if-lt v2, v3, :cond_6

    .line 112
    .line 113
    const/16 v3, 0x1f

    .line 114
    .line 115
    if-gt v2, v3, :cond_6

    .line 116
    .line 117
    goto :goto_2

    .line 118
    :cond_6
    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    .line 119
    .line 120
    .line 121
    move-result-object v2

    .line 122
    :try_start_1
    invoke-static {v0, v2, p0}, Lw/c;->a(Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Landroid/content/res/Resources$Theme;)Landroid/content/res/ColorStateList;

    .line 123
    .line 124
    .line 125
    move-result-object v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 126
    goto :goto_2

    .line 127
    :catch_0
    move-exception v2

    .line 128
    const-string v3, "ResourcesCompat"

    .line 129
    .line 130
    const-string v5, "Failed to inflate ColorStateList, leaving it to the framework"

    .line 131
    .line 132
    invoke-static {v3, v5, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 133
    .line 134
    .line 135
    :goto_2
    if-eqz v4, :cond_7

    .line 136
    .line 137
    invoke-static {v1, p1, v4, p0}, Lw/n;->a(Lw/l;ILandroid/content/res/ColorStateList;Landroid/content/res/Resources$Theme;)V

    .line 138
    .line 139
    .line 140
    move-object v3, v4

    .line 141
    goto :goto_3

    .line 142
    :cond_7
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 143
    .line 144
    const/16 v2, 0x17

    .line 145
    .line 146
    if-lt v1, v2, :cond_8

    .line 147
    .line 148
    invoke-static {v0, p1, p0}, Lw/j;->b(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/content/res/ColorStateList;

    .line 149
    .line 150
    .line 151
    move-result-object v3

    .line 152
    goto :goto_3

    .line 153
    :cond_8
    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getColorStateList(I)Landroid/content/res/ColorStateList;

    .line 154
    .line 155
    .line 156
    move-result-object v3

    .line 157
    :goto_3
    return-object v3

    .line 158
    :goto_4
    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 159
    throw p0
.end method

.method public static l(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 1
    invoke-static {}, Ln/N0;->d()Ln/N0;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p0, p1}, Ln/N0;->f(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method

.method public static m(Landroid/content/Context;)Ljava/io/File;
    .locals 5

    .line 1
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    const/4 v0, 0x0

    .line 6
    if-nez p0, :cond_0

    .line 7
    .line 8
    return-object v0

    .line 9
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    .line 10
    .line 11
    const-string v2, ".font"

    .line 12
    .line 13
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    invoke-static {}, Landroid/os/Process;->myPid()I

    .line 17
    .line 18
    .line 19
    move-result v2

    .line 20
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    const-string v2, "-"

    .line 24
    .line 25
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    invoke-static {}, Landroid/os/Process;->myTid()I

    .line 29
    .line 30
    .line 31
    move-result v3

    .line 32
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v1

    .line 42
    const/4 v2, 0x0

    .line 43
    :goto_0
    const/16 v3, 0x64

    .line 44
    .line 45
    if-ge v2, v3, :cond_2

    .line 46
    .line 47
    new-instance v3, Ljava/io/File;

    .line 48
    .line 49
    new-instance v4, Ljava/lang/StringBuilder;

    .line 50
    .line 51
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 52
    .line 53
    .line 54
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    .line 56
    .line 57
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 58
    .line 59
    .line 60
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v4

    .line 64
    invoke-direct {v3, p0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 65
    .line 66
    .line 67
    :try_start_0
    invoke-virtual {v3}, Ljava/io/File;->createNewFile()Z

    .line 68
    .line 69
    .line 70
    move-result v4
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 71
    if-eqz v4, :cond_1

    .line 72
    .line 73
    return-object v3

    .line 74
    :catch_0
    :cond_1
    add-int/lit8 v2, v2, 0x1

    .line 75
    .line 76
    goto :goto_0

    .line 77
    :cond_2
    return-object v0
.end method

.method public static n(Landroid/content/Context;Landroid/net/Uri;)Ljava/nio/MappedByteBuffer;
    .locals 8

    .line 1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    const/4 v0, 0x0

    .line 6
    :try_start_0
    const-string v1, "r"

    .line 7
    .line 8
    invoke-virtual {p0, p1, v1, v0}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/os/ParcelFileDescriptor;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    if-nez p0, :cond_1

    .line 13
    .line 14
    if-eqz p0, :cond_0

    .line 15
    .line 16
    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 17
    .line 18
    .line 19
    :cond_0
    return-object v0

    .line 20
    :cond_1
    :try_start_1
    new-instance p1, Ljava/io/FileInputStream;

    .line 21
    .line 22
    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    invoke-direct {p1, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/FileDescriptor;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 27
    .line 28
    .line 29
    :try_start_2
    invoke-virtual {p1}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    .line 30
    .line 31
    .line 32
    move-result-object v2

    .line 33
    invoke-virtual {v2}, Ljava/nio/channels/FileChannel;->size()J

    .line 34
    .line 35
    .line 36
    move-result-wide v6

    .line 37
    sget-object v3, Ljava/nio/channels/FileChannel$MapMode;->READ_ONLY:Ljava/nio/channels/FileChannel$MapMode;

    .line 38
    .line 39
    const-wide/16 v4, 0x0

    .line 40
    .line 41
    invoke-virtual/range {v2 .. v7}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    .line 42
    .line 43
    .line 44
    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 45
    :try_start_3
    invoke-virtual {p1}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 46
    .line 47
    .line 48
    :try_start_4
    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 49
    .line 50
    .line 51
    return-object v1

    .line 52
    :catchall_0
    move-exception p1

    .line 53
    goto :goto_1

    .line 54
    :catchall_1
    move-exception v1

    .line 55
    :try_start_5
    invoke-virtual {p1}, Ljava/io/FileInputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 56
    .line 57
    .line 58
    goto :goto_0

    .line 59
    :catchall_2
    move-exception p1

    .line 60
    :try_start_6
    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 61
    .line 62
    .line 63
    :goto_0
    throw v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 64
    :goto_1
    :try_start_7
    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 65
    .line 66
    .line 67
    goto :goto_2

    .line 68
    :catchall_3
    move-exception p0

    .line 69
    :try_start_8
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 70
    .line 71
    .line 72
    :goto_2
    throw p1
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_0

    .line 73
    :catch_0
    return-object v0
.end method

.method public static o(Lq2/l;)Lq2/c;
    .locals 25

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    const-string v1, "headers"

    .line 4
    .line 5
    invoke-static {v0, v1}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual/range {p0 .. p0}, Lq2/l;->size()I

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    const/4 v6, 0x0

    .line 13
    const/4 v7, 0x1

    .line 14
    const/4 v8, 0x0

    .line 15
    const/4 v9, 0x0

    .line 16
    const/4 v10, 0x0

    .line 17
    const/4 v11, -0x1

    .line 18
    const/4 v12, -0x1

    .line 19
    const/4 v13, 0x0

    .line 20
    const/4 v14, 0x0

    .line 21
    const/4 v15, 0x0

    .line 22
    const/16 v16, -0x1

    .line 23
    .line 24
    const/16 v17, -0x1

    .line 25
    .line 26
    const/16 v18, 0x0

    .line 27
    .line 28
    const/16 v19, 0x0

    .line 29
    .line 30
    const/16 v20, 0x0

    .line 31
    .line 32
    :goto_0
    if-ge v6, v1, :cond_1a

    .line 33
    .line 34
    invoke-virtual {v0, v6}, Lq2/l;->c(I)Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v5

    .line 38
    invoke-virtual {v0, v6}, Lq2/l;->f(I)Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v3

    .line 42
    const-string v2, "Cache-Control"

    .line 43
    .line 44
    invoke-static {v5, v2}, Lh2/o;->w0(Ljava/lang/String;Ljava/lang/String;)Z

    .line 45
    .line 46
    .line 47
    move-result v2

    .line 48
    if-eqz v2, :cond_1

    .line 49
    .line 50
    if-eqz v8, :cond_0

    .line 51
    .line 52
    :goto_1
    const/4 v7, 0x0

    .line 53
    goto :goto_2

    .line 54
    :cond_0
    move-object v8, v3

    .line 55
    goto :goto_2

    .line 56
    :cond_1
    const-string v2, "Pragma"

    .line 57
    .line 58
    invoke-static {v5, v2}, Lh2/o;->w0(Ljava/lang/String;Ljava/lang/String;)Z

    .line 59
    .line 60
    .line 61
    move-result v2

    .line 62
    if-eqz v2, :cond_19

    .line 63
    .line 64
    goto :goto_1

    .line 65
    :goto_2
    const/4 v2, 0x0

    .line 66
    :goto_3
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 67
    .line 68
    .line 69
    move-result v5

    .line 70
    if-ge v2, v5, :cond_18

    .line 71
    .line 72
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 73
    .line 74
    .line 75
    move-result v5

    .line 76
    move v4, v2

    .line 77
    :goto_4
    if-ge v4, v5, :cond_3

    .line 78
    .line 79
    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    .line 80
    .line 81
    .line 82
    move-result v0

    .line 83
    move/from16 v22, v1

    .line 84
    .line 85
    const-string v1, "=,;"

    .line 86
    .line 87
    invoke-static {v1, v0}, Lh2/g;->C0(Ljava/lang/CharSequence;C)Z

    .line 88
    .line 89
    .line 90
    move-result v0

    .line 91
    if-eqz v0, :cond_2

    .line 92
    .line 93
    goto :goto_5

    .line 94
    :cond_2
    const/4 v0, 0x1

    .line 95
    add-int/2addr v4, v0

    .line 96
    move-object/from16 v0, p0

    .line 97
    .line 98
    move/from16 v1, v22

    .line 99
    .line 100
    goto :goto_4

    .line 101
    :cond_3
    move/from16 v22, v1

    .line 102
    .line 103
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 104
    .line 105
    .line 106
    move-result v4

    .line 107
    :goto_5
    invoke-virtual {v3, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 108
    .line 109
    .line 110
    move-result-object v0

    .line 111
    const-string v1, "this as java.lang.String\u2026ing(startIndex, endIndex)"

    .line 112
    .line 113
    invoke-static {v0, v1}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 114
    .line 115
    .line 116
    invoke-static {v0}, Lh2/g;->X0(Ljava/lang/String;)Ljava/lang/CharSequence;

    .line 117
    .line 118
    .line 119
    move-result-object v0

    .line 120
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 121
    .line 122
    .line 123
    move-result-object v0

    .line 124
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 125
    .line 126
    .line 127
    move-result v2

    .line 128
    if-eq v4, v2, :cond_4

    .line 129
    .line 130
    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    .line 131
    .line 132
    .line 133
    move-result v2

    .line 134
    const/16 v5, 0x2c

    .line 135
    .line 136
    if-eq v2, v5, :cond_4

    .line 137
    .line 138
    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    .line 139
    .line 140
    .line 141
    move-result v2

    .line 142
    const/16 v5, 0x3b

    .line 143
    .line 144
    if-ne v2, v5, :cond_5

    .line 145
    .line 146
    :cond_4
    move/from16 v23, v7

    .line 147
    .line 148
    const/4 v2, 0x1

    .line 149
    goto/16 :goto_c

    .line 150
    .line 151
    :cond_5
    const/4 v2, 0x1

    .line 152
    add-int/2addr v4, v2

    .line 153
    sget-object v2, Lr2/b;->a:[B

    .line 154
    .line 155
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 156
    .line 157
    .line 158
    move-result v2

    .line 159
    :goto_6
    if-ge v4, v2, :cond_7

    .line 160
    .line 161
    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    .line 162
    .line 163
    .line 164
    move-result v5

    .line 165
    move/from16 v23, v2

    .line 166
    .line 167
    const/16 v2, 0x20

    .line 168
    .line 169
    if-eq v5, v2, :cond_6

    .line 170
    .line 171
    const/16 v2, 0x9

    .line 172
    .line 173
    if-eq v5, v2, :cond_6

    .line 174
    .line 175
    const/4 v2, 0x1

    .line 176
    goto :goto_7

    .line 177
    :cond_6
    const/4 v2, 0x1

    .line 178
    add-int/2addr v4, v2

    .line 179
    move/from16 v2, v23

    .line 180
    .line 181
    goto :goto_6

    .line 182
    :cond_7
    const/4 v2, 0x1

    .line 183
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 184
    .line 185
    .line 186
    move-result v4

    .line 187
    :goto_7
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 188
    .line 189
    .line 190
    move-result v5

    .line 191
    if-ge v4, v5, :cond_9

    .line 192
    .line 193
    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    .line 194
    .line 195
    .line 196
    move-result v5

    .line 197
    move/from16 v23, v7

    .line 198
    .line 199
    const/16 v7, 0x22

    .line 200
    .line 201
    if-ne v5, v7, :cond_8

    .line 202
    .line 203
    add-int/2addr v4, v2

    .line 204
    const/4 v5, 0x4

    .line 205
    const/4 v2, 0x0

    .line 206
    invoke-static {v3, v7, v4, v2, v5}, Lh2/g;->G0(Ljava/lang/CharSequence;CIZI)I

    .line 207
    .line 208
    .line 209
    move-result v5

    .line 210
    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 211
    .line 212
    .line 213
    move-result-object v4

    .line 214
    invoke-static {v4, v1}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 215
    .line 216
    .line 217
    const/4 v1, 0x1

    .line 218
    add-int/2addr v5, v1

    .line 219
    move v2, v5

    .line 220
    goto :goto_d

    .line 221
    :cond_8
    :goto_8
    const/4 v2, 0x0

    .line 222
    goto :goto_9

    .line 223
    :cond_9
    move/from16 v23, v7

    .line 224
    .line 225
    goto :goto_8

    .line 226
    :goto_9
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 227
    .line 228
    .line 229
    move-result v5

    .line 230
    move v7, v4

    .line 231
    :goto_a
    if-ge v7, v5, :cond_b

    .line 232
    .line 233
    invoke-virtual {v3, v7}, Ljava/lang/String;->charAt(I)C

    .line 234
    .line 235
    .line 236
    move-result v2

    .line 237
    move/from16 v24, v5

    .line 238
    .line 239
    const-string v5, ",;"

    .line 240
    .line 241
    invoke-static {v5, v2}, Lh2/g;->C0(Ljava/lang/CharSequence;C)Z

    .line 242
    .line 243
    .line 244
    move-result v2

    .line 245
    if-eqz v2, :cond_a

    .line 246
    .line 247
    const/4 v2, 0x1

    .line 248
    goto :goto_b

    .line 249
    :cond_a
    const/4 v2, 0x1

    .line 250
    add-int/2addr v7, v2

    .line 251
    move/from16 v5, v24

    .line 252
    .line 253
    const/4 v2, 0x0

    .line 254
    goto :goto_a

    .line 255
    :cond_b
    const/4 v2, 0x1

    .line 256
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 257
    .line 258
    .line 259
    move-result v7

    .line 260
    :goto_b
    invoke-virtual {v3, v4, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 261
    .line 262
    .line 263
    move-result-object v4

    .line 264
    invoke-static {v4, v1}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 265
    .line 266
    .line 267
    invoke-static {v4}, Lh2/g;->X0(Ljava/lang/String;)Ljava/lang/CharSequence;

    .line 268
    .line 269
    .line 270
    move-result-object v1

    .line 271
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 272
    .line 273
    .line 274
    move-result-object v4

    .line 275
    move v2, v7

    .line 276
    goto :goto_d

    .line 277
    :goto_c
    add-int/2addr v4, v2

    .line 278
    move v2, v4

    .line 279
    const/4 v4, 0x0

    .line 280
    :goto_d
    const-string v1, "no-cache"

    .line 281
    .line 282
    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 283
    .line 284
    .line 285
    move-result v1

    .line 286
    if-eqz v1, :cond_c

    .line 287
    .line 288
    move-object/from16 v0, p0

    .line 289
    .line 290
    move/from16 v1, v22

    .line 291
    .line 292
    move/from16 v7, v23

    .line 293
    .line 294
    const/4 v9, 0x1

    .line 295
    goto/16 :goto_3

    .line 296
    .line 297
    :cond_c
    const-string v1, "no-store"

    .line 298
    .line 299
    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 300
    .line 301
    .line 302
    move-result v1

    .line 303
    if-eqz v1, :cond_d

    .line 304
    .line 305
    move-object/from16 v0, p0

    .line 306
    .line 307
    move/from16 v1, v22

    .line 308
    .line 309
    move/from16 v7, v23

    .line 310
    .line 311
    const/4 v10, 0x1

    .line 312
    goto/16 :goto_3

    .line 313
    .line 314
    :cond_d
    const-string v1, "max-age"

    .line 315
    .line 316
    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 317
    .line 318
    .line 319
    move-result v1

    .line 320
    if-eqz v1, :cond_f

    .line 321
    .line 322
    const/4 v1, -0x1

    .line 323
    invoke-static {v1, v4}, Lr2/b;->x(ILjava/lang/String;)I

    .line 324
    .line 325
    .line 326
    move-result v11

    .line 327
    :cond_e
    :goto_e
    move-object/from16 v0, p0

    .line 328
    .line 329
    move/from16 v1, v22

    .line 330
    .line 331
    move/from16 v7, v23

    .line 332
    .line 333
    goto/16 :goto_3

    .line 334
    .line 335
    :cond_f
    const/4 v1, -0x1

    .line 336
    const-string v5, "s-maxage"

    .line 337
    .line 338
    invoke-virtual {v5, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 339
    .line 340
    .line 341
    move-result v5

    .line 342
    if-eqz v5, :cond_10

    .line 343
    .line 344
    invoke-static {v1, v4}, Lr2/b;->x(ILjava/lang/String;)I

    .line 345
    .line 346
    .line 347
    move-result v12

    .line 348
    goto :goto_e

    .line 349
    :cond_10
    const-string v1, "private"

    .line 350
    .line 351
    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 352
    .line 353
    .line 354
    move-result v1

    .line 355
    if-eqz v1, :cond_11

    .line 356
    .line 357
    move-object/from16 v0, p0

    .line 358
    .line 359
    move/from16 v1, v22

    .line 360
    .line 361
    move/from16 v7, v23

    .line 362
    .line 363
    const/4 v13, 0x1

    .line 364
    goto/16 :goto_3

    .line 365
    .line 366
    :cond_11
    const-string v1, "public"

    .line 367
    .line 368
    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 369
    .line 370
    .line 371
    move-result v1

    .line 372
    if-eqz v1, :cond_12

    .line 373
    .line 374
    move-object/from16 v0, p0

    .line 375
    .line 376
    move/from16 v1, v22

    .line 377
    .line 378
    move/from16 v7, v23

    .line 379
    .line 380
    const/4 v14, 0x1

    .line 381
    goto/16 :goto_3

    .line 382
    .line 383
    :cond_12
    const-string v1, "must-revalidate"

    .line 384
    .line 385
    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 386
    .line 387
    .line 388
    move-result v1

    .line 389
    if-eqz v1, :cond_13

    .line 390
    .line 391
    move-object/from16 v0, p0

    .line 392
    .line 393
    move/from16 v1, v22

    .line 394
    .line 395
    move/from16 v7, v23

    .line 396
    .line 397
    const/4 v15, 0x1

    .line 398
    goto/16 :goto_3

    .line 399
    .line 400
    :cond_13
    const-string v1, "max-stale"

    .line 401
    .line 402
    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 403
    .line 404
    .line 405
    move-result v1

    .line 406
    if-eqz v1, :cond_14

    .line 407
    .line 408
    const v0, 0x7fffffff

    .line 409
    .line 410
    .line 411
    invoke-static {v0, v4}, Lr2/b;->x(ILjava/lang/String;)I

    .line 412
    .line 413
    .line 414
    move-result v16

    .line 415
    goto :goto_e

    .line 416
    :cond_14
    const-string v1, "min-fresh"

    .line 417
    .line 418
    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 419
    .line 420
    .line 421
    move-result v1

    .line 422
    if-eqz v1, :cond_15

    .line 423
    .line 424
    const/4 v1, -0x1

    .line 425
    invoke-static {v1, v4}, Lr2/b;->x(ILjava/lang/String;)I

    .line 426
    .line 427
    .line 428
    move-result v17

    .line 429
    goto :goto_e

    .line 430
    :cond_15
    const/4 v1, -0x1

    .line 431
    const-string v4, "only-if-cached"

    .line 432
    .line 433
    invoke-virtual {v4, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 434
    .line 435
    .line 436
    move-result v4

    .line 437
    if-eqz v4, :cond_16

    .line 438
    .line 439
    move-object/from16 v0, p0

    .line 440
    .line 441
    move/from16 v1, v22

    .line 442
    .line 443
    move/from16 v7, v23

    .line 444
    .line 445
    const/16 v18, 0x1

    .line 446
    .line 447
    goto/16 :goto_3

    .line 448
    .line 449
    :cond_16
    const-string v4, "no-transform"

    .line 450
    .line 451
    invoke-virtual {v4, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 452
    .line 453
    .line 454
    move-result v4

    .line 455
    if-eqz v4, :cond_17

    .line 456
    .line 457
    move-object/from16 v0, p0

    .line 458
    .line 459
    move/from16 v1, v22

    .line 460
    .line 461
    move/from16 v7, v23

    .line 462
    .line 463
    const/16 v19, 0x1

    .line 464
    .line 465
    goto/16 :goto_3

    .line 466
    .line 467
    :cond_17
    const-string v4, "immutable"

    .line 468
    .line 469
    invoke-virtual {v4, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 470
    .line 471
    .line 472
    move-result v0

    .line 473
    if-eqz v0, :cond_e

    .line 474
    .line 475
    move-object/from16 v0, p0

    .line 476
    .line 477
    move/from16 v1, v22

    .line 478
    .line 479
    move/from16 v7, v23

    .line 480
    .line 481
    const/16 v20, 0x1

    .line 482
    .line 483
    goto/16 :goto_3

    .line 484
    .line 485
    :cond_18
    move/from16 v22, v1

    .line 486
    .line 487
    move/from16 v23, v7

    .line 488
    .line 489
    :goto_f
    const/4 v1, -0x1

    .line 490
    const/4 v0, 0x1

    .line 491
    goto :goto_10

    .line 492
    :cond_19
    move/from16 v22, v1

    .line 493
    .line 494
    goto :goto_f

    .line 495
    :goto_10
    add-int/2addr v6, v0

    .line 496
    move-object/from16 v0, p0

    .line 497
    .line 498
    move/from16 v1, v22

    .line 499
    .line 500
    goto/16 :goto_0

    .line 501
    .line 502
    :cond_1a
    if-nez v7, :cond_1b

    .line 503
    .line 504
    const/16 v21, 0x0

    .line 505
    .line 506
    goto :goto_11

    .line 507
    :cond_1b
    move-object/from16 v21, v8

    .line 508
    .line 509
    :goto_11
    new-instance v0, Lq2/c;

    .line 510
    .line 511
    move-object v8, v0

    .line 512
    invoke-direct/range {v8 .. v21}, Lq2/c;-><init>(ZZIIZZZIIZZZLjava/lang/String;)V

    .line 513
    .line 514
    .line 515
    return-object v0
.end method

.method public static p(LY/q;)Ljava/util/ArrayList;
    .locals 28

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    invoke-virtual/range {p0 .. p0}, LY/q;->u()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const/4 v2, 0x0

    .line 8
    if-eqz v1, :cond_0

    .line 9
    .line 10
    return-object v2

    .line 11
    :cond_0
    const/4 v1, 0x7

    .line 12
    invoke-virtual {v0, v1}, LY/q;->H(I)V

    .line 13
    .line 14
    .line 15
    invoke-virtual/range {p0 .. p0}, LY/q;->h()I

    .line 16
    .line 17
    .line 18
    move-result v3

    .line 19
    const v4, 0x64666c38

    .line 20
    .line 21
    .line 22
    const/4 v5, 0x1

    .line 23
    if-ne v3, v4, :cond_2

    .line 24
    .line 25
    new-instance v3, LY/q;

    .line 26
    .line 27
    invoke-direct {v3}, LY/q;-><init>()V

    .line 28
    .line 29
    .line 30
    new-instance v4, Ljava/util/zip/Inflater;

    .line 31
    .line 32
    invoke-direct {v4, v5}, Ljava/util/zip/Inflater;-><init>(Z)V

    .line 33
    .line 34
    .line 35
    :try_start_0
    invoke-static {v0, v3, v4}, LY/x;->F(LY/q;LY/q;Ljava/util/zip/Inflater;)Z

    .line 36
    .line 37
    .line 38
    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 39
    if-nez v0, :cond_1

    .line 40
    .line 41
    invoke-virtual {v4}, Ljava/util/zip/Inflater;->end()V

    .line 42
    .line 43
    .line 44
    return-object v2

    .line 45
    :cond_1
    invoke-virtual {v4}, Ljava/util/zip/Inflater;->end()V

    .line 46
    .line 47
    .line 48
    move-object v0, v3

    .line 49
    goto :goto_0

    .line 50
    :catchall_0
    move-exception v0

    .line 51
    move-object v1, v0

    .line 52
    invoke-virtual {v4}, Ljava/util/zip/Inflater;->end()V

    .line 53
    .line 54
    .line 55
    throw v1

    .line 56
    :cond_2
    const v4, 0x72617720

    .line 57
    .line 58
    .line 59
    if-eq v3, v4, :cond_3

    .line 60
    .line 61
    return-object v2

    .line 62
    :cond_3
    :goto_0
    new-instance v3, Ljava/util/ArrayList;

    .line 63
    .line 64
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 65
    .line 66
    .line 67
    iget v4, v0, LY/q;->b:I

    .line 68
    .line 69
    iget v6, v0, LY/q;->c:I

    .line 70
    .line 71
    :goto_1
    if-ge v4, v6, :cond_14

    .line 72
    .line 73
    invoke-virtual {v0}, LY/q;->h()I

    .line 74
    .line 75
    .line 76
    move-result v7

    .line 77
    add-int/2addr v7, v4

    .line 78
    if-le v7, v4, :cond_11

    .line 79
    .line 80
    if-le v7, v6, :cond_4

    .line 81
    .line 82
    goto/16 :goto_c

    .line 83
    .line 84
    :cond_4
    invoke-virtual {v0}, LY/q;->h()I

    .line 85
    .line 86
    .line 87
    move-result v4

    .line 88
    const v8, 0x6d657368

    .line 89
    .line 90
    .line 91
    if-ne v4, v8, :cond_13

    .line 92
    .line 93
    invoke-virtual {v0}, LY/q;->h()I

    .line 94
    .line 95
    .line 96
    move-result v4

    .line 97
    const/16 v8, 0x2710

    .line 98
    .line 99
    if-le v4, v8, :cond_5

    .line 100
    .line 101
    :goto_2
    move-object v1, v2

    .line 102
    move-object/from16 p0, v3

    .line 103
    .line 104
    move/from16 v19, v6

    .line 105
    .line 106
    :goto_3
    const/16 v20, 0x1

    .line 107
    .line 108
    goto/16 :goto_b

    .line 109
    .line 110
    :cond_5
    new-array v8, v4, [F

    .line 111
    .line 112
    const/4 v10, 0x0

    .line 113
    :goto_4
    if-ge v10, v4, :cond_6

    .line 114
    .line 115
    invoke-virtual {v0}, LY/q;->h()I

    .line 116
    .line 117
    .line 118
    move-result v11

    .line 119
    invoke-static {v11}, Ljava/lang/Float;->intBitsToFloat(I)F

    .line 120
    .line 121
    .line 122
    move-result v11

    .line 123
    aput v11, v8, v10

    .line 124
    .line 125
    add-int/lit8 v10, v10, 0x1

    .line 126
    .line 127
    goto :goto_4

    .line 128
    :cond_6
    invoke-virtual {v0}, LY/q;->h()I

    .line 129
    .line 130
    .line 131
    move-result v10

    .line 132
    const/16 v11, 0x7d00

    .line 133
    .line 134
    if-le v10, v11, :cond_7

    .line 135
    .line 136
    goto :goto_2

    .line 137
    :cond_7
    const-wide/high16 v11, 0x4000000000000000L    # 2.0

    .line 138
    .line 139
    invoke-static {v11, v12}, Ljava/lang/Math;->log(D)D

    .line 140
    .line 141
    .line 142
    move-result-wide v13

    .line 143
    move-object/from16 p0, v3

    .line 144
    .line 145
    int-to-double v2, v4

    .line 146
    mul-double v2, v2, v11

    .line 147
    .line 148
    invoke-static {v2, v3}, Ljava/lang/Math;->log(D)D

    .line 149
    .line 150
    .line 151
    move-result-wide v2

    .line 152
    div-double/2addr v2, v13

    .line 153
    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    .line 154
    .line 155
    .line 156
    move-result-wide v2

    .line 157
    double-to-int v2, v2

    .line 158
    new-instance v3, LT0/f;

    .line 159
    .line 160
    iget-object v9, v0, LY/q;->a:[B

    .line 161
    .line 162
    array-length v15, v9

    .line 163
    invoke-direct {v3, v9, v15}, LT0/f;-><init>([BI)V

    .line 164
    .line 165
    .line 166
    iget v9, v0, LY/q;->b:I

    .line 167
    .line 168
    const/16 v15, 0x8

    .line 169
    .line 170
    mul-int/lit8 v9, v9, 0x8

    .line 171
    .line 172
    invoke-virtual {v3, v9}, LT0/f;->r(I)V

    .line 173
    .line 174
    .line 175
    mul-int/lit8 v9, v10, 0x5

    .line 176
    .line 177
    new-array v9, v9, [F

    .line 178
    .line 179
    const/4 v11, 0x5

    .line 180
    new-array v12, v11, [I

    .line 181
    .line 182
    const/4 v15, 0x0

    .line 183
    const/16 v18, 0x0

    .line 184
    .line 185
    :goto_5
    if-ge v15, v10, :cond_b

    .line 186
    .line 187
    const/4 v1, 0x0

    .line 188
    :goto_6
    if-ge v1, v11, :cond_a

    .line 189
    .line 190
    aget v19, v12, v1

    .line 191
    .line 192
    invoke-virtual {v3, v2}, LT0/f;->i(I)I

    .line 193
    .line 194
    .line 195
    move-result v20

    .line 196
    shr-int/lit8 v21, v20, 0x1

    .line 197
    .line 198
    and-int/lit8 v11, v20, 0x1

    .line 199
    .line 200
    neg-int v11, v11

    .line 201
    xor-int v11, v21, v11

    .line 202
    .line 203
    add-int v11, v11, v19

    .line 204
    .line 205
    if-ge v11, v4, :cond_9

    .line 206
    .line 207
    if-gez v11, :cond_8

    .line 208
    .line 209
    goto :goto_7

    .line 210
    :cond_8
    add-int/lit8 v19, v18, 0x1

    .line 211
    .line 212
    aget v20, v8, v11

    .line 213
    .line 214
    aput v20, v9, v18

    .line 215
    .line 216
    aput v11, v12, v1

    .line 217
    .line 218
    add-int/lit8 v1, v1, 0x1

    .line 219
    .line 220
    move/from16 v18, v19

    .line 221
    .line 222
    const/4 v11, 0x5

    .line 223
    goto :goto_6

    .line 224
    :cond_9
    :goto_7
    move/from16 v19, v6

    .line 225
    .line 226
    const/4 v1, 0x0

    .line 227
    goto :goto_3

    .line 228
    :cond_a
    add-int/lit8 v15, v15, 0x1

    .line 229
    .line 230
    const/4 v1, 0x7

    .line 231
    const/4 v11, 0x5

    .line 232
    goto :goto_5

    .line 233
    :cond_b
    invoke-virtual {v3}, LT0/f;->g()I

    .line 234
    .line 235
    .line 236
    move-result v1

    .line 237
    const/4 v2, 0x7

    .line 238
    add-int/2addr v1, v2

    .line 239
    and-int/lit8 v1, v1, -0x8

    .line 240
    .line 241
    invoke-virtual {v3, v1}, LT0/f;->r(I)V

    .line 242
    .line 243
    .line 244
    const/16 v1, 0x20

    .line 245
    .line 246
    invoke-virtual {v3, v1}, LT0/f;->i(I)I

    .line 247
    .line 248
    .line 249
    move-result v4

    .line 250
    new-array v8, v4, [LP0/e;

    .line 251
    .line 252
    const/4 v11, 0x0

    .line 253
    :goto_8
    if-ge v11, v4, :cond_10

    .line 254
    .line 255
    const/16 v12, 0x8

    .line 256
    .line 257
    invoke-virtual {v3, v12}, LT0/f;->i(I)I

    .line 258
    .line 259
    .line 260
    move-result v15

    .line 261
    invoke-virtual {v3, v12}, LT0/f;->i(I)I

    .line 262
    .line 263
    .line 264
    move-result v2

    .line 265
    invoke-virtual {v3, v1}, LT0/f;->i(I)I

    .line 266
    .line 267
    .line 268
    move-result v12

    .line 269
    const v1, 0x1f400

    .line 270
    .line 271
    .line 272
    if-le v12, v1, :cond_c

    .line 273
    .line 274
    goto :goto_7

    .line 275
    :cond_c
    move/from16 v19, v6

    .line 276
    .line 277
    int-to-double v5, v10

    .line 278
    const-wide/high16 v16, 0x4000000000000000L    # 2.0

    .line 279
    .line 280
    mul-double v5, v5, v16

    .line 281
    .line 282
    invoke-static {v5, v6}, Ljava/lang/Math;->log(D)D

    .line 283
    .line 284
    .line 285
    move-result-wide v5

    .line 286
    div-double/2addr v5, v13

    .line 287
    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    .line 288
    .line 289
    .line 290
    move-result-wide v5

    .line 291
    double-to-int v5, v5

    .line 292
    mul-int/lit8 v6, v12, 0x3

    .line 293
    .line 294
    new-array v6, v6, [F

    .line 295
    .line 296
    mul-int/lit8 v1, v12, 0x2

    .line 297
    .line 298
    new-array v1, v1, [F

    .line 299
    .line 300
    move-object/from16 v21, v1

    .line 301
    .line 302
    const/4 v1, 0x0

    .line 303
    const/16 v22, 0x0

    .line 304
    .line 305
    :goto_9
    if-ge v1, v12, :cond_f

    .line 306
    .line 307
    invoke-virtual {v3, v5}, LT0/f;->i(I)I

    .line 308
    .line 309
    .line 310
    move-result v23

    .line 311
    shr-int/lit8 v24, v23, 0x1

    .line 312
    .line 313
    move-object/from16 v25, v3

    .line 314
    .line 315
    const/16 v20, 0x1

    .line 316
    .line 317
    and-int/lit8 v3, v23, 0x1

    .line 318
    .line 319
    move-object/from16 v27, v21

    .line 320
    .line 321
    move/from16 v21, v4

    .line 322
    .line 323
    move-object/from16 v4, v27

    .line 324
    .line 325
    neg-int v3, v3

    .line 326
    xor-int v3, v24, v3

    .line 327
    .line 328
    add-int v3, v3, v22

    .line 329
    .line 330
    if-ltz v3, :cond_d

    .line 331
    .line 332
    if-lt v3, v10, :cond_e

    .line 333
    .line 334
    :cond_d
    const/16 v20, 0x1

    .line 335
    .line 336
    goto :goto_a

    .line 337
    :cond_e
    mul-int/lit8 v22, v1, 0x3

    .line 338
    .line 339
    mul-int/lit8 v23, v3, 0x5

    .line 340
    .line 341
    aget v24, v9, v23

    .line 342
    .line 343
    aput v24, v6, v22

    .line 344
    .line 345
    add-int/lit8 v24, v22, 0x1

    .line 346
    .line 347
    add-int/lit8 v26, v23, 0x1

    .line 348
    .line 349
    aget v26, v9, v26

    .line 350
    .line 351
    aput v26, v6, v24

    .line 352
    .line 353
    add-int/lit8 v22, v22, 0x2

    .line 354
    .line 355
    add-int/lit8 v24, v23, 0x2

    .line 356
    .line 357
    aget v24, v9, v24

    .line 358
    .line 359
    aput v24, v6, v22

    .line 360
    .line 361
    mul-int/lit8 v22, v1, 0x2

    .line 362
    .line 363
    add-int/lit8 v24, v23, 0x3

    .line 364
    .line 365
    aget v24, v9, v24

    .line 366
    .line 367
    aput v24, v4, v22

    .line 368
    .line 369
    const/16 v20, 0x1

    .line 370
    .line 371
    add-int/lit8 v22, v22, 0x1

    .line 372
    .line 373
    add-int/lit8 v23, v23, 0x4

    .line 374
    .line 375
    aget v23, v9, v23

    .line 376
    .line 377
    aput v23, v4, v22

    .line 378
    .line 379
    add-int/lit8 v1, v1, 0x1

    .line 380
    .line 381
    move/from16 v22, v3

    .line 382
    .line 383
    move-object/from16 v3, v25

    .line 384
    .line 385
    move/from16 v27, v21

    .line 386
    .line 387
    move-object/from16 v21, v4

    .line 388
    .line 389
    move/from16 v4, v27

    .line 390
    .line 391
    goto :goto_9

    .line 392
    :goto_a
    const/4 v1, 0x0

    .line 393
    goto :goto_b

    .line 394
    :cond_f
    move-object/from16 v25, v3

    .line 395
    .line 396
    const/16 v20, 0x1

    .line 397
    .line 398
    move-object/from16 v27, v21

    .line 399
    .line 400
    move/from16 v21, v4

    .line 401
    .line 402
    move-object/from16 v4, v27

    .line 403
    .line 404
    new-instance v1, LP0/e;

    .line 405
    .line 406
    invoke-direct {v1, v15, v6, v4, v2}, LP0/e;-><init>(I[F[FI)V

    .line 407
    .line 408
    .line 409
    aput-object v1, v8, v11

    .line 410
    .line 411
    add-int/lit8 v11, v11, 0x1

    .line 412
    .line 413
    move/from16 v6, v19

    .line 414
    .line 415
    move/from16 v4, v21

    .line 416
    .line 417
    const/16 v1, 0x20

    .line 418
    .line 419
    const/4 v2, 0x7

    .line 420
    const/4 v5, 0x1

    .line 421
    goto/16 :goto_8

    .line 422
    .line 423
    :cond_10
    move/from16 v19, v6

    .line 424
    .line 425
    const/16 v20, 0x1

    .line 426
    .line 427
    new-instance v1, Lu0/e;

    .line 428
    .line 429
    invoke-direct {v1, v8}, Lu0/e;-><init>([LP0/e;)V

    .line 430
    .line 431
    .line 432
    :goto_b
    if-nez v1, :cond_12

    .line 433
    .line 434
    :cond_11
    :goto_c
    const/4 v2, 0x0

    .line 435
    goto :goto_e

    .line 436
    :cond_12
    move-object/from16 v2, p0

    .line 437
    .line 438
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 439
    .line 440
    .line 441
    goto :goto_d

    .line 442
    :cond_13
    move-object v2, v3

    .line 443
    move/from16 v19, v6

    .line 444
    .line 445
    const/16 v20, 0x1

    .line 446
    .line 447
    :goto_d
    invoke-virtual {v0, v7}, LY/q;->G(I)V

    .line 448
    .line 449
    .line 450
    move-object v3, v2

    .line 451
    move v4, v7

    .line 452
    move/from16 v6, v19

    .line 453
    .line 454
    const/4 v1, 0x7

    .line 455
    const/4 v2, 0x0

    .line 456
    const/4 v5, 0x1

    .line 457
    goto/16 :goto_1

    .line 458
    .line 459
    :cond_14
    move-object v2, v3

    .line 460
    :goto_e
    return-object v2
.end method

.method public static final q(Ljava/lang/String;)Z
    .locals 1

    .line 1
    const-string v0, "method"

    .line 2
    .line 3
    invoke-static {p0, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    const-string v0, "GET"

    .line 7
    .line 8
    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    if-nez v0, :cond_0

    .line 13
    .line 14
    const-string v0, "HEAD"

    .line 15
    .line 16
    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 17
    .line 18
    .line 19
    move-result p0

    .line 20
    if-nez p0, :cond_0

    .line 21
    .line 22
    const/4 p0, 0x1

    .line 23
    goto :goto_0

    .line 24
    :cond_0
    const/4 p0, 0x0

    .line 25
    :goto_0
    return p0
.end method

.method public static t(Landroid/view/View;Ljava/lang/CharSequence;)V
    .locals 2

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x1a

    .line 4
    .line 5
    if-lt v0, v1, :cond_0

    .line 6
    .line 7
    invoke-static {p0, p1}, Ln/f1;->a(Landroid/view/View;Ljava/lang/CharSequence;)V

    .line 8
    .line 9
    .line 10
    goto :goto_0

    .line 11
    :cond_0
    sget-object v0, Ln/h1;->q:Ln/h1;

    .line 12
    .line 13
    const/4 v1, 0x0

    .line 14
    if-eqz v0, :cond_1

    .line 15
    .line 16
    iget-object v0, v0, Ln/h1;->g:Landroid/view/View;

    .line 17
    .line 18
    if-ne v0, p0, :cond_1

    .line 19
    .line 20
    invoke-static {v1}, Ln/h1;->b(Ln/h1;)V

    .line 21
    .line 22
    .line 23
    :cond_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    if-eqz v0, :cond_3

    .line 28
    .line 29
    sget-object p1, Ln/h1;->r:Ln/h1;

    .line 30
    .line 31
    if-eqz p1, :cond_2

    .line 32
    .line 33
    iget-object v0, p1, Ln/h1;->g:Landroid/view/View;

    .line 34
    .line 35
    if-ne v0, p0, :cond_2

    .line 36
    .line 37
    invoke-virtual {p1}, Ln/h1;->a()V

    .line 38
    .line 39
    .line 40
    :cond_2
    invoke-virtual {p0, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 41
    .line 42
    .line 43
    const/4 p1, 0x0

    .line 44
    invoke-virtual {p0, p1}, Landroid/view/View;->setLongClickable(Z)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {p0, v1}, Landroid/view/View;->setOnHoverListener(Landroid/view/View$OnHoverListener;)V

    .line 48
    .line 49
    .line 50
    goto :goto_0

    .line 51
    :cond_3
    new-instance v0, Ln/h1;

    .line 52
    .line 53
    invoke-direct {v0, p0, p1}, Ln/h1;-><init>(Landroid/view/View;Ljava/lang/CharSequence;)V

    .line 54
    .line 55
    .line 56
    :goto_0
    return-void
.end method


# virtual methods
.method public abstract b(Ls/g;Ls/c;Ls/c;)Z
.end method

.method public abstract c(Ls/g;Ljava/lang/Object;Ljava/lang/Object;)Z
.end method

.method public abstract d(Ls/g;Ls/f;Ls/f;)Z
.end method

.method public abstract r(Ls/f;Ls/f;)V
.end method

.method public abstract s(Ls/f;Ljava/lang/Thread;)V
.end method
