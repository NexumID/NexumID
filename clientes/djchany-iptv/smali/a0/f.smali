.class public final La0/f;
.super La0/c;
.source "SourceFile"


# instance fields
.field public k:La0/k;

.field public l:[B

.field public m:I

.field public n:I


# virtual methods
.method public final close()V
    .locals 2

    .line 1
    iget-object v0, p0, La0/f;->l:[B

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    iput-object v1, p0, La0/f;->l:[B

    .line 7
    .line 8
    invoke-virtual {p0}, La0/c;->p()V

    .line 9
    .line 10
    .line 11
    :cond_0
    iput-object v1, p0, La0/f;->k:La0/k;

    .line 12
    .line 13
    return-void
.end method

.method public final f()Landroid/net/Uri;
    .locals 1

    .line 1
    iget-object v0, p0, La0/f;->k:La0/k;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object v0, v0, La0/k;->a:Landroid/net/Uri;

    .line 6
    .line 7
    goto :goto_0

    .line 8
    :cond_0
    const/4 v0, 0x0

    .line 9
    :goto_0
    return-object v0
.end method

.method public final i(La0/k;)J
    .locals 7

    .line 1
    invoke-virtual {p0}, La0/c;->q()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, La0/f;->k:La0/k;

    .line 5
    .line 6
    iget-object v0, p1, La0/k;->a:Landroid/net/Uri;

    .line 7
    .line 8
    invoke-virtual {v0}, Landroid/net/Uri;->normalizeScheme()Landroid/net/Uri;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    const-string v2, "data"

    .line 17
    .line 18
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 19
    .line 20
    .line 21
    move-result v2

    .line 22
    new-instance v3, Ljava/lang/StringBuilder;

    .line 23
    .line 24
    const-string v4, "Unsupported scheme: "

    .line 25
    .line 26
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    .line 31
    .line 32
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    invoke-static {v1, v2}, LY/l;->c(Ljava/lang/String;Z)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {v0}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v1

    .line 43
    sget v2, LY/x;->a:I

    .line 44
    .line 45
    const/4 v2, -0x1

    .line 46
    const-string v3, ","

    .line 47
    .line 48
    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object v1

    .line 52
    array-length v2, v1

    .line 53
    const/4 v3, 0x0

    .line 54
    const/4 v4, 0x1

    .line 55
    const/4 v5, 0x2

    .line 56
    const/4 v6, 0x0

    .line 57
    if-ne v2, v5, :cond_4

    .line 58
    .line 59
    aget-object v0, v1, v4

    .line 60
    .line 61
    aget-object v1, v1, v3

    .line 62
    .line 63
    const-string v2, ";base64"

    .line 64
    .line 65
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 66
    .line 67
    .line 68
    move-result v1

    .line 69
    if-eqz v1, :cond_0

    .line 70
    .line 71
    :try_start_0
    invoke-static {v0, v3}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 72
    .line 73
    .line 74
    move-result-object v1

    .line 75
    iput-object v1, p0, La0/f;->l:[B
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 76
    .line 77
    goto :goto_0

    .line 78
    :catch_0
    move-exception p1

    .line 79
    new-instance v1, Ljava/lang/StringBuilder;

    .line 80
    .line 81
    const-string v2, "Error while parsing Base64 encoded string: "

    .line 82
    .line 83
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 84
    .line 85
    .line 86
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    .line 88
    .line 89
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object v0

    .line 93
    new-instance v1, LV/G;

    .line 94
    .line 95
    invoke-direct {v1, v0, p1, v4, v3}, LV/G;-><init>(Ljava/lang/String;Ljava/lang/RuntimeException;ZI)V

    .line 96
    .line 97
    .line 98
    throw v1

    .line 99
    :cond_0
    sget-object v1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    .line 100
    .line 101
    invoke-virtual {v1}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    .line 102
    .line 103
    .line 104
    move-result-object v1

    .line 105
    invoke-static {v0, v1}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object v0

    .line 109
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 110
    .line 111
    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 112
    .line 113
    .line 114
    move-result-object v0

    .line 115
    iput-object v0, p0, La0/f;->l:[B

    .line 116
    .line 117
    :goto_0
    iget-object v0, p0, La0/f;->l:[B

    .line 118
    .line 119
    array-length v1, v0

    .line 120
    int-to-long v1, v1

    .line 121
    iget-wide v3, p1, La0/k;->e:J

    .line 122
    .line 123
    cmp-long v5, v3, v1

    .line 124
    .line 125
    if-gtz v5, :cond_3

    .line 126
    .line 127
    long-to-int v1, v3

    .line 128
    iput v1, p0, La0/f;->m:I

    .line 129
    .line 130
    array-length v0, v0

    .line 131
    sub-int/2addr v0, v1

    .line 132
    iput v0, p0, La0/f;->n:I

    .line 133
    .line 134
    const-wide/16 v1, -0x1

    .line 135
    .line 136
    iget-wide v3, p1, La0/k;->f:J

    .line 137
    .line 138
    cmp-long v5, v3, v1

    .line 139
    .line 140
    if-eqz v5, :cond_1

    .line 141
    .line 142
    int-to-long v0, v0

    .line 143
    invoke-static {v0, v1, v3, v4}, Ljava/lang/Math;->min(JJ)J

    .line 144
    .line 145
    .line 146
    move-result-wide v0

    .line 147
    long-to-int v1, v0

    .line 148
    iput v1, p0, La0/f;->n:I

    .line 149
    .line 150
    :cond_1
    invoke-virtual {p0, p1}, La0/c;->r(La0/k;)V

    .line 151
    .line 152
    .line 153
    if-eqz v5, :cond_2

    .line 154
    .line 155
    goto :goto_1

    .line 156
    :cond_2
    iget p1, p0, La0/f;->n:I

    .line 157
    .line 158
    int-to-long v3, p1

    .line 159
    :goto_1
    return-wide v3

    .line 160
    :cond_3
    iput-object v6, p0, La0/f;->l:[B

    .line 161
    .line 162
    new-instance p1, La0/i;

    .line 163
    .line 164
    const/16 v0, 0x7d8

    .line 165
    .line 166
    invoke-direct {p1, v0}, La0/i;-><init>(I)V

    .line 167
    .line 168
    .line 169
    throw p1

    .line 170
    :cond_4
    new-instance p1, Ljava/lang/StringBuilder;

    .line 171
    .line 172
    const-string v1, "Unexpected URI format: "

    .line 173
    .line 174
    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 175
    .line 176
    .line 177
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 178
    .line 179
    .line 180
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 181
    .line 182
    .line 183
    move-result-object p1

    .line 184
    new-instance v0, LV/G;

    .line 185
    .line 186
    invoke-direct {v0, p1, v6, v4, v3}, LV/G;-><init>(Ljava/lang/String;Ljava/lang/RuntimeException;ZI)V

    .line 187
    .line 188
    .line 189
    throw v0
.end method

.method public final m([BII)I
    .locals 2

    .line 1
    if-nez p3, :cond_0

    .line 2
    .line 3
    const/4 p1, 0x0

    .line 4
    return p1

    .line 5
    :cond_0
    iget v0, p0, La0/f;->n:I

    .line 6
    .line 7
    if-nez v0, :cond_1

    .line 8
    .line 9
    const/4 p1, -0x1

    .line 10
    return p1

    .line 11
    :cond_1
    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    .line 12
    .line 13
    .line 14
    move-result p3

    .line 15
    iget-object v0, p0, La0/f;->l:[B

    .line 16
    .line 17
    sget v1, LY/x;->a:I

    .line 18
    .line 19
    iget v1, p0, La0/f;->m:I

    .line 20
    .line 21
    invoke-static {v0, v1, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 22
    .line 23
    .line 24
    iget p1, p0, La0/f;->m:I

    .line 25
    .line 26
    add-int/2addr p1, p3

    .line 27
    iput p1, p0, La0/f;->m:I

    .line 28
    .line 29
    iget p1, p0, La0/f;->n:I

    .line 30
    .line 31
    sub-int/2addr p1, p3

    .line 32
    iput p1, p0, La0/f;->n:I

    .line 33
    .line 34
    invoke-virtual {p0, p3}, La0/c;->o(I)V

    .line 35
    .line 36
    .line 37
    return p3
.end method
