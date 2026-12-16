.class public final LD1/j;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static a:Ljava/lang/String;

.field public static b:LD1/c;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 1
    return-void
.end method

.method public static a(LD1/c;)Z
    .locals 15

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x1

    .line 3
    const-string v2, "p"

    .line 4
    .line 5
    invoke-static {p0, v2}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    sget-object v2, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 9
    .line 10
    const-string v3, "sp"

    .line 11
    .line 12
    const/4 v4, 0x0

    .line 13
    if-eqz v2, :cond_e

    .line 14
    .line 15
    const-string v5, "active"

    .line 16
    .line 17
    invoke-interface {v2, v5, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    if-eqz v2, :cond_2

    .line 22
    .line 23
    invoke-static {}, Ly2/l;->E()Ljava/util/List;

    .line 24
    .line 25
    .line 26
    move-result-object v5

    .line 27
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 28
    .line 29
    .line 30
    move-result-object v5

    .line 31
    :cond_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 32
    .line 33
    .line 34
    move-result v6

    .line 35
    if-eqz v6, :cond_1

    .line 36
    .line 37
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    move-result-object v6

    .line 41
    move-object v7, v6

    .line 42
    check-cast v7, LD1/s;

    .line 43
    .line 44
    invoke-virtual {v7}, LD1/s;->b()Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object v7

    .line 48
    invoke-static {v7, v2}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 49
    .line 50
    .line 51
    move-result v7

    .line 52
    if-eqz v7, :cond_0

    .line 53
    .line 54
    goto :goto_0

    .line 55
    :cond_1
    move-object v6, v4

    .line 56
    :goto_0
    check-cast v6, LD1/s;

    .line 57
    .line 58
    goto :goto_1

    .line 59
    :cond_2
    move-object v6, v4

    .line 60
    :goto_1
    new-instance v2, Ljava/util/ArrayList;

    .line 61
    .line 62
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 63
    .line 64
    .line 65
    iget-object v5, p0, LD1/c;->a:Ljava/util/ArrayList;

    .line 66
    .line 67
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 68
    .line 69
    .line 70
    move-result-object v5

    .line 71
    :cond_3
    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 72
    .line 73
    .line 74
    move-result v7

    .line 75
    if-eqz v7, :cond_9

    .line 76
    .line 77
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object v7

    .line 81
    check-cast v7, LD1/d;

    .line 82
    .line 83
    iget-object v8, v7, LD1/d;->b:Ljava/lang/String;

    .line 84
    .line 85
    iget-object v9, v7, LD1/d;->c:Ljava/lang/String;

    .line 86
    .line 87
    invoke-static {v9}, Lh2/g;->J0(Ljava/lang/CharSequence;)Z

    .line 88
    .line 89
    .line 90
    move-result v10

    .line 91
    if-eqz v10, :cond_4

    .line 92
    .line 93
    invoke-static {v8}, Landroid/support/v4/media/session/b;->L(Ljava/lang/String;)LM1/i;

    .line 94
    .line 95
    .line 96
    move-result-object v10

    .line 97
    if-eqz v10, :cond_4

    .line 98
    .line 99
    iget-object v8, v10, LM1/i;->g:Ljava/lang/Object;

    .line 100
    .line 101
    check-cast v8, Ljava/lang/String;

    .line 102
    .line 103
    iget-object v9, v10, LM1/i;->h:Ljava/lang/Object;

    .line 104
    .line 105
    check-cast v9, Ljava/lang/String;

    .line 106
    .line 107
    iget-object v10, v10, LM1/i;->i:Ljava/lang/Object;

    .line 108
    .line 109
    check-cast v10, Ljava/lang/String;

    .line 110
    .line 111
    :goto_3
    move-object v12, v9

    .line 112
    move-object v13, v10

    .line 113
    goto :goto_4

    .line 114
    :cond_4
    iget-object v10, v7, LD1/d;->d:Ljava/lang/String;

    .line 115
    .line 116
    goto :goto_3

    .line 117
    :goto_4
    invoke-static {v8}, Landroid/support/v4/media/session/b;->G(Ljava/lang/String;)Lq2/n;

    .line 118
    .line 119
    .line 120
    move-result-object v8

    .line 121
    if-nez v8, :cond_6

    .line 122
    .line 123
    :cond_5
    :goto_5
    move-object v7, v4

    .line 124
    goto :goto_7

    .line 125
    :cond_6
    invoke-static {v12}, Lh2/g;->J0(Ljava/lang/CharSequence;)Z

    .line 126
    .line 127
    .line 128
    move-result v9

    .line 129
    if-nez v9, :cond_5

    .line 130
    .line 131
    invoke-static {v13}, Lh2/g;->J0(Ljava/lang/CharSequence;)Z

    .line 132
    .line 133
    .line 134
    move-result v9

    .line 135
    if-eqz v9, :cond_7

    .line 136
    .line 137
    goto :goto_5

    .line 138
    :cond_7
    iget-object v7, v7, LD1/d;->a:Ljava/lang/String;

    .line 139
    .line 140
    invoke-static {v7}, Lh2/g;->J0(Ljava/lang/CharSequence;)Z

    .line 141
    .line 142
    .line 143
    move-result v9

    .line 144
    if-eqz v9, :cond_8

    .line 145
    .line 146
    move-object v10, v12

    .line 147
    goto :goto_6

    .line 148
    :cond_8
    move-object v10, v7

    .line 149
    :goto_6
    new-array v7, v1, [C

    .line 150
    .line 151
    const/16 v9, 0x2f

    .line 152
    .line 153
    aput-char v9, v7, v0

    .line 154
    .line 155
    iget-object v8, v8, Lq2/n;->h:Ljava/lang/String;

    .line 156
    .line 157
    invoke-static {v8, v7}, Lh2/g;->Y0(Ljava/lang/String;[C)Ljava/lang/String;

    .line 158
    .line 159
    .line 160
    move-result-object v11

    .line 161
    new-instance v7, LD1/s;

    .line 162
    .line 163
    const/4 v14, 0x1

    .line 164
    move-object v9, v7

    .line 165
    invoke-direct/range {v9 .. v14}, LD1/s;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 166
    .line 167
    .line 168
    :goto_7
    if-eqz v7, :cond_3

    .line 169
    .line 170
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 171
    .line 172
    .line 173
    goto :goto_2

    .line 174
    :cond_9
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    .line 175
    .line 176
    .line 177
    move-result v5

    .line 178
    if-eqz v5, :cond_a

    .line 179
    .line 180
    return v0

    .line 181
    :cond_a
    invoke-static {v2}, Ly2/l;->S(Ljava/util/List;)V

    .line 182
    .line 183
    .line 184
    sget-object v2, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 185
    .line 186
    if-eqz v2, :cond_d

    .line 187
    .line 188
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 189
    .line 190
    .line 191
    move-result-object v2

    .line 192
    const-string v5, "activated"

    .line 193
    .line 194
    invoke-interface {v2, v5, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 195
    .line 196
    .line 197
    move-result-object v2

    .line 198
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 199
    .line 200
    .line 201
    sget-object v2, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 202
    .line 203
    if-eqz v2, :cond_c

    .line 204
    .line 205
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 206
    .line 207
    .line 208
    move-result-object v2

    .line 209
    const-string v3, "activation_stamp"

    .line 210
    .line 211
    iget-wide v7, p0, LD1/c;->b:J

    .line 212
    .line 213
    invoke-interface {v2, v3, v7, v8}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 214
    .line 215
    .line 216
    move-result-object p0

    .line 217
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 218
    .line 219
    .line 220
    invoke-static {}, Ly2/l;->B()LD1/s;

    .line 221
    .line 222
    .line 223
    move-result-object p0

    .line 224
    if-eqz p0, :cond_b

    .line 225
    .line 226
    invoke-virtual {p0, v6}, LD1/s;->equals(Ljava/lang/Object;)Z

    .line 227
    .line 228
    .line 229
    move-result v2

    .line 230
    if-nez v2, :cond_b

    .line 231
    .line 232
    sget-object v0, LD1/F;->a:LD1/F;

    .line 233
    .line 234
    invoke-static {p0, v4}, LD1/F;->j(LD1/s;LD1/a;)V

    .line 235
    .line 236
    .line 237
    return v1

    .line 238
    :cond_b
    return v0

    .line 239
    :cond_c
    invoke-static {v3}, LZ1/g;->h(Ljava/lang/String;)V

    .line 240
    .line 241
    .line 242
    throw v4

    .line 243
    :cond_d
    invoke-static {v3}, LZ1/g;->h(Ljava/lang/String;)V

    .line 244
    .line 245
    .line 246
    throw v4

    .line 247
    :cond_e
    invoke-static {v3}, LZ1/g;->h(Ljava/lang/String;)V

    .line 248
    .line 249
    .line 250
    throw v4
.end method

.method public static b(Ljava/lang/String;Ljava/lang/String;)LD1/c;
    .locals 18

    .line 1
    const/16 v1, 0x20

    .line 2
    .line 3
    const/4 v2, 0x1

    .line 4
    new-instance v3, Lorg/json/JSONObject;

    .line 5
    .line 6
    move-object/from16 v4, p0

    .line 7
    .line 8
    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    const-string v4, "salt"

    .line 12
    .line 13
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v4

    .line 17
    const/4 v5, 0x0

    .line 18
    invoke-static {v4, v5}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 19
    .line 20
    .line 21
    move-result-object v4

    .line 22
    const-string v6, "iv"

    .line 23
    .line 24
    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object v6

    .line 28
    invoke-static {v6, v5}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 29
    .line 30
    .line 31
    move-result-object v6

    .line 32
    const-string v7, "data"

    .line 33
    .line 34
    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v7

    .line 38
    invoke-static {v7, v5}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 39
    .line 40
    .line 41
    move-result-object v7

    .line 42
    const-string v8, "iter"

    .line 43
    .line 44
    const v9, 0xea60

    .line 45
    .line 46
    .line 47
    invoke-virtual {v3, v8, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 48
    .line 49
    .line 50
    move-result v3

    .line 51
    sget-object v8, Lh2/a;->a:Ljava/nio/charset/Charset;

    .line 52
    .line 53
    move-object/from16 v9, p1

    .line 54
    .line 55
    invoke-virtual {v9, v8}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 56
    .line 57
    .line 58
    move-result-object v8

    .line 59
    const-string v9, "getBytes(...)"

    .line 60
    .line 61
    invoke-static {v8, v9}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    invoke-static {v4}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 65
    .line 66
    .line 67
    const-string v9, "HmacSHA256"

    .line 68
    .line 69
    invoke-static {v9}, Ljavax/crypto/Mac;->getInstance(Ljava/lang/String;)Ljavax/crypto/Mac;

    .line 70
    .line 71
    .line 72
    move-result-object v10

    .line 73
    new-instance v11, Ljavax/crypto/spec/SecretKeySpec;

    .line 74
    .line 75
    invoke-direct {v11, v8, v9}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    .line 76
    .line 77
    .line 78
    invoke-virtual {v10, v11}, Ljavax/crypto/Mac;->init(Ljava/security/Key;)V

    .line 79
    .line 80
    .line 81
    invoke-virtual {v10}, Ljavax/crypto/Mac;->getMacLength()I

    .line 82
    .line 83
    .line 84
    move-result v8

    .line 85
    new-array v9, v1, [B

    .line 86
    .line 87
    add-int/lit8 v11, v8, 0x1f

    .line 88
    .line 89
    div-int/2addr v11, v8

    .line 90
    if-gt v2, v11, :cond_2

    .line 91
    .line 92
    const/4 v12, 0x1

    .line 93
    :goto_0
    invoke-virtual {v10, v4}, Ljavax/crypto/Mac;->update([B)V

    .line 94
    .line 95
    .line 96
    ushr-int/lit8 v13, v12, 0x18

    .line 97
    .line 98
    int-to-byte v13, v13

    .line 99
    ushr-int/lit8 v14, v12, 0x10

    .line 100
    .line 101
    int-to-byte v14, v14

    .line 102
    ushr-int/lit8 v15, v12, 0x8

    .line 103
    .line 104
    int-to-byte v15, v15

    .line 105
    int-to-byte v1, v12

    .line 106
    const/4 v0, 0x4

    .line 107
    new-array v0, v0, [B

    .line 108
    .line 109
    aput-byte v13, v0, v5

    .line 110
    .line 111
    aput-byte v14, v0, v2

    .line 112
    .line 113
    const/4 v13, 0x2

    .line 114
    aput-byte v15, v0, v13

    .line 115
    .line 116
    const/4 v13, 0x3

    .line 117
    aput-byte v1, v0, v13

    .line 118
    .line 119
    invoke-virtual {v10, v0}, Ljavax/crypto/Mac;->update([B)V

    .line 120
    .line 121
    .line 122
    invoke-virtual {v10}, Ljavax/crypto/Mac;->doFinal()[B

    .line 123
    .line 124
    .line 125
    move-result-object v0

    .line 126
    invoke-static {v0}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 127
    .line 128
    .line 129
    array-length v1, v0

    .line 130
    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    .line 131
    .line 132
    .line 133
    move-result-object v1

    .line 134
    const-string v13, "copyOf(...)"

    .line 135
    .line 136
    invoke-static {v1, v13}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 137
    .line 138
    .line 139
    const/4 v13, 0x1

    .line 140
    :goto_1
    if-ge v13, v3, :cond_1

    .line 141
    .line 142
    invoke-virtual {v10, v0}, Ljavax/crypto/Mac;->doFinal([B)[B

    .line 143
    .line 144
    .line 145
    move-result-object v0

    .line 146
    array-length v14, v1

    .line 147
    const/4 v15, 0x0

    .line 148
    :goto_2
    if-ge v15, v14, :cond_0

    .line 149
    .line 150
    aget-byte v16, v1, v15

    .line 151
    .line 152
    aget-byte v17, v0, v15

    .line 153
    .line 154
    xor-int v5, v16, v17

    .line 155
    .line 156
    int-to-byte v5, v5

    .line 157
    aput-byte v5, v1, v15

    .line 158
    .line 159
    add-int/2addr v15, v2

    .line 160
    const/4 v5, 0x0

    .line 161
    goto :goto_2

    .line 162
    :cond_0
    add-int/2addr v13, v2

    .line 163
    const/4 v5, 0x0

    .line 164
    goto :goto_1

    .line 165
    :cond_1
    add-int/lit8 v0, v12, -0x1

    .line 166
    .line 167
    mul-int v0, v0, v8

    .line 168
    .line 169
    const/16 v5, 0x20

    .line 170
    .line 171
    rsub-int/lit8 v13, v0, 0x20

    .line 172
    .line 173
    invoke-static {v8, v13}, Ljava/lang/Math;->min(II)I

    .line 174
    .line 175
    .line 176
    move-result v13

    .line 177
    const/4 v14, 0x0

    .line 178
    invoke-static {v1, v14, v9, v0, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 179
    .line 180
    .line 181
    if-eq v12, v11, :cond_2

    .line 182
    .line 183
    add-int/2addr v12, v2

    .line 184
    const/16 v1, 0x20

    .line 185
    .line 186
    const/4 v5, 0x0

    .line 187
    goto :goto_0

    .line 188
    :cond_2
    const-string v0, "AES/GCM/NoPadding"

    .line 189
    .line 190
    invoke-static {v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    .line 191
    .line 192
    .line 193
    move-result-object v0

    .line 194
    new-instance v1, Ljavax/crypto/spec/SecretKeySpec;

    .line 195
    .line 196
    const-string v2, "AES"

    .line 197
    .line 198
    invoke-direct {v1, v9, v2}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    .line 199
    .line 200
    .line 201
    new-instance v2, Ljavax/crypto/spec/GCMParameterSpec;

    .line 202
    .line 203
    const/16 v3, 0x80

    .line 204
    .line 205
    invoke-direct {v2, v3, v6}, Ljavax/crypto/spec/GCMParameterSpec;-><init>(I[B)V

    .line 206
    .line 207
    .line 208
    const/4 v3, 0x2

    .line 209
    invoke-virtual {v0, v3, v1, v2}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 210
    .line 211
    .line 212
    new-instance v1, Lorg/json/JSONObject;

    .line 213
    .line 214
    invoke-virtual {v0, v7}, Ljavax/crypto/Cipher;->doFinal([B)[B

    .line 215
    .line 216
    .line 217
    move-result-object v0

    .line 218
    const-string v2, "doFinal(...)"

    .line 219
    .line 220
    invoke-static {v0, v2}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 221
    .line 222
    .line 223
    sget-object v2, Lh2/a;->a:Ljava/nio/charset/Charset;

    .line 224
    .line 225
    new-instance v3, Ljava/lang/String;

    .line 226
    .line 227
    invoke-direct {v3, v0, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 228
    .line 229
    .line 230
    invoke-direct {v1, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 231
    .line 232
    .line 233
    const-string v0, "lists"

    .line 234
    .line 235
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 236
    .line 237
    .line 238
    move-result-object v0

    .line 239
    if-eqz v0, :cond_3

    .line 240
    .line 241
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    .line 242
    .line 243
    .line 244
    move-result v14

    .line 245
    const/4 v2, 0x0

    .line 246
    goto :goto_3

    .line 247
    :cond_3
    const/4 v2, 0x0

    .line 248
    const/4 v14, 0x0

    .line 249
    :goto_3
    invoke-static {v2, v14}, Ly2/d;->O(II)Le2/c;

    .line 250
    .line 251
    .line 252
    move-result-object v2

    .line 253
    new-instance v3, Ljava/util/ArrayList;

    .line 254
    .line 255
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 256
    .line 257
    .line 258
    invoke-virtual {v2}, Le2/a;->iterator()Ljava/util/Iterator;

    .line 259
    .line 260
    .line 261
    move-result-object v2

    .line 262
    :cond_4
    :goto_4
    move-object v4, v2

    .line 263
    check-cast v4, Le2/b;

    .line 264
    .line 265
    iget-boolean v4, v4, Le2/b;->i:Z

    .line 266
    .line 267
    const/4 v5, 0x0

    .line 268
    if-eqz v4, :cond_6

    .line 269
    .line 270
    move-object v4, v2

    .line 271
    check-cast v4, Le2/b;

    .line 272
    .line 273
    invoke-virtual {v4}, Le2/b;->a()I

    .line 274
    .line 275
    .line 276
    move-result v4

    .line 277
    if-eqz v0, :cond_5

    .line 278
    .line 279
    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 280
    .line 281
    .line 282
    move-result-object v4

    .line 283
    if-eqz v4, :cond_5

    .line 284
    .line 285
    new-instance v5, LD1/d;

    .line 286
    .line 287
    const-string v6, "name"

    .line 288
    .line 289
    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 290
    .line 291
    .line 292
    move-result-object v6

    .line 293
    const-string v7, "optString(...)"

    .line 294
    .line 295
    invoke-static {v6, v7}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 296
    .line 297
    .line 298
    const-string v8, "server"

    .line 299
    .line 300
    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 301
    .line 302
    .line 303
    move-result-object v8

    .line 304
    invoke-static {v8, v7}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 305
    .line 306
    .line 307
    const-string v9, "user"

    .line 308
    .line 309
    invoke-virtual {v4, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 310
    .line 311
    .line 312
    move-result-object v9

    .line 313
    invoke-static {v9, v7}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 314
    .line 315
    .line 316
    const-string v10, "pass"

    .line 317
    .line 318
    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 319
    .line 320
    .line 321
    move-result-object v4

    .line 322
    invoke-static {v4, v7}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 323
    .line 324
    .line 325
    invoke-direct {v5, v6, v8, v9, v4}, LD1/d;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 326
    .line 327
    .line 328
    :cond_5
    if-eqz v5, :cond_4

    .line 329
    .line 330
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 331
    .line 332
    .line 333
    goto :goto_4

    .line 334
    :cond_6
    const-string v0, "updated"

    .line 335
    .line 336
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    .line 337
    .line 338
    .line 339
    move-result-wide v6

    .line 340
    const-string v0, "message"

    .line 341
    .line 342
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 343
    .line 344
    .line 345
    move-result-object v0

    .line 346
    invoke-static {v0}, Lh2/g;->J0(Ljava/lang/CharSequence;)Z

    .line 347
    .line 348
    .line 349
    move-result v1

    .line 350
    if-eqz v1, :cond_7

    .line 351
    .line 352
    goto :goto_5

    .line 353
    :cond_7
    move-object v5, v0

    .line 354
    :goto_5
    new-instance v0, LD1/c;

    .line 355
    .line 356
    invoke-direct {v0, v6, v7, v5, v3}, LD1/c;-><init>(JLjava/lang/String;Ljava/util/ArrayList;)V

    .line 357
    .line 358
    .line 359
    return-object v0
.end method

.method public static c()Ljava/lang/String;
    .locals 4

    .line 1
    invoke-static {}, LD1/j;->d()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const/4 v1, 0x0

    .line 6
    const/4 v2, 0x5

    .line 7
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    const-string v3, "substring(...)"

    .line 12
    .line 13
    invoke-static {v1, v3}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    invoke-static {v0, v3}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    new-instance v2, Ljava/lang/StringBuilder;

    .line 24
    .line 25
    const-string v3, "DJ-"

    .line 26
    .line 27
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    const-string v1, "-"

    .line 34
    .line 35
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 39
    .line 40
    .line 41
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    return-object v0
.end method

.method public static d()Ljava/lang/String;
    .locals 13

    .line 1
    sget-object v0, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const-string v2, "sp"

    .line 5
    .line 6
    if-eqz v0, :cond_3

    .line 7
    .line 8
    const-string v3, "device_code"

    .line 9
    .line 10
    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    if-nez v0, :cond_2

    .line 15
    .line 16
    new-instance v0, Ljava/security/SecureRandom;

    .line 17
    .line 18
    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    .line 19
    .line 20
    .line 21
    new-instance v4, Le2/c;

    .line 22
    .line 23
    const/4 v5, 0x1

    .line 24
    const/16 v6, 0xa

    .line 25
    .line 26
    invoke-direct {v4, v5, v6, v5}, Le2/a;-><init>(III)V

    .line 27
    .line 28
    .line 29
    new-instance v7, Ljava/util/ArrayList;

    .line 30
    .line 31
    invoke-static {v4, v6}, LN1/k;->u0(Ljava/lang/Iterable;I)I

    .line 32
    .line 33
    .line 34
    move-result v5

    .line 35
    invoke-direct {v7, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {v4}, Le2/a;->iterator()Ljava/util/Iterator;

    .line 39
    .line 40
    .line 41
    move-result-object v4

    .line 42
    :goto_0
    move-object v5, v4

    .line 43
    check-cast v5, Le2/b;

    .line 44
    .line 45
    iget-boolean v5, v5, Le2/b;->i:Z

    .line 46
    .line 47
    if-eqz v5, :cond_0

    .line 48
    .line 49
    move-object v5, v4

    .line 50
    check-cast v5, Le2/b;

    .line 51
    .line 52
    invoke-virtual {v5}, Le2/b;->a()I

    .line 53
    .line 54
    .line 55
    const/16 v5, 0x20

    .line 56
    .line 57
    invoke-virtual {v0, v5}, Ljava/util/Random;->nextInt(I)I

    .line 58
    .line 59
    .line 60
    move-result v5

    .line 61
    const-string v6, "23456789ABCDEFGHJKLMNPQRSTUVWXYZ"

    .line 62
    .line 63
    invoke-virtual {v6, v5}, Ljava/lang/String;->charAt(I)C

    .line 64
    .line 65
    .line 66
    move-result v5

    .line 67
    invoke-static {v5}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    .line 68
    .line 69
    .line 70
    move-result-object v5

    .line 71
    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 72
    .line 73
    .line 74
    goto :goto_0

    .line 75
    :cond_0
    const/4 v10, 0x0

    .line 76
    const/16 v12, 0x3e

    .line 77
    .line 78
    const-string v8, ""

    .line 79
    .line 80
    const/4 v9, 0x0

    .line 81
    const/4 v11, 0x0

    .line 82
    invoke-static/range {v7 .. v12}, LN1/i;->D0(Ljava/util/Collection;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;LN1/a;I)Ljava/lang/String;

    .line 83
    .line 84
    .line 85
    move-result-object v0

    .line 86
    sget-object v4, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 87
    .line 88
    if-eqz v4, :cond_1

    .line 89
    .line 90
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 91
    .line 92
    .line 93
    move-result-object v1

    .line 94
    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 95
    .line 96
    .line 97
    move-result-object v1

    .line 98
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 99
    .line 100
    .line 101
    goto :goto_1

    .line 102
    :cond_1
    invoke-static {v2}, LZ1/g;->h(Ljava/lang/String;)V

    .line 103
    .line 104
    .line 105
    throw v1

    .line 106
    :cond_2
    :goto_1
    return-object v0

    .line 107
    :cond_3
    invoke-static {v2}, LZ1/g;->h(Ljava/lang/String;)V

    .line 108
    .line 109
    .line 110
    throw v1
.end method
