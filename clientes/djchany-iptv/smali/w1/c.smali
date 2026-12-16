.class public final Lw1/c;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Le0/d;

.field public final b:Lw1/b;

.field public final c:Ljava/util/Date;

.field public final d:Ljava/lang/String;

.field public final e:Ljava/util/Date;

.field public final f:Ljava/lang/String;

.field public final g:Ljava/util/Date;

.field public final h:J

.field public final i:J

.field public final j:Ljava/lang/String;

.field public final k:I


# direct methods
.method public constructor <init>(Le0/d;Lw1/b;)V
    .locals 13

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lw1/c;->a:Le0/d;

    .line 5
    .line 6
    iput-object p2, p0, Lw1/c;->b:Lw1/b;

    .line 7
    .line 8
    const/4 p1, -0x1

    .line 9
    iput p1, p0, Lw1/c;->k:I

    .line 10
    .line 11
    if-eqz p2, :cond_e

    .line 12
    .line 13
    iget-wide v0, p2, Lw1/b;->c:J

    .line 14
    .line 15
    iput-wide v0, p0, Lw1/c;->h:J

    .line 16
    .line 17
    iget-wide v0, p2, Lw1/b;->d:J

    .line 18
    .line 19
    iput-wide v0, p0, Lw1/c;->i:J

    .line 20
    .line 21
    iget-object p2, p2, Lw1/b;->f:Lq2/l;

    .line 22
    .line 23
    invoke-virtual {p2}, Lq2/l;->size()I

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    const/4 v1, 0x0

    .line 28
    const/4 v2, 0x0

    .line 29
    :goto_0
    if-ge v2, v0, :cond_e

    .line 30
    .line 31
    invoke-virtual {p2, v2}, Lq2/l;->c(I)Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v3

    .line 35
    const-string v4, "Date"

    .line 36
    .line 37
    invoke-static {v3, v4}, Lh2/o;->w0(Ljava/lang/String;Ljava/lang/String;)Z

    .line 38
    .line 39
    .line 40
    move-result v5

    .line 41
    if-eqz v5, :cond_6

    .line 42
    .line 43
    invoke-virtual {p2, v4}, Lq2/l;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v3

    .line 47
    const/4 v4, 0x0

    .line 48
    if-eqz v3, :cond_5

    .line 49
    .line 50
    sget-object v5, Lv2/c;->a:Lc2/b;

    .line 51
    .line 52
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 53
    .line 54
    .line 55
    move-result v5

    .line 56
    if-nez v5, :cond_0

    .line 57
    .line 58
    goto :goto_4

    .line 59
    :cond_0
    new-instance v5, Ljava/text/ParsePosition;

    .line 60
    .line 61
    invoke-direct {v5, v1}, Ljava/text/ParsePosition;-><init>(I)V

    .line 62
    .line 63
    .line 64
    sget-object v6, Lv2/c;->a:Lc2/b;

    .line 65
    .line 66
    invoke-virtual {v6}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object v6

    .line 70
    check-cast v6, Ljava/text/DateFormat;

    .line 71
    .line 72
    invoke-virtual {v6, v3, v5}, Ljava/text/DateFormat;->parse(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/util/Date;

    .line 73
    .line 74
    .line 75
    move-result-object v6

    .line 76
    invoke-virtual {v5}, Ljava/text/ParsePosition;->getIndex()I

    .line 77
    .line 78
    .line 79
    move-result v7

    .line 80
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 81
    .line 82
    .line 83
    move-result v8

    .line 84
    if-ne v7, v8, :cond_1

    .line 85
    .line 86
    move-object v4, v6

    .line 87
    goto :goto_4

    .line 88
    :cond_1
    sget-object v6, Lv2/c;->b:[Ljava/lang/String;

    .line 89
    .line 90
    monitor-enter v6

    .line 91
    :try_start_0
    array-length v7, v6

    .line 92
    const/4 v8, 0x0

    .line 93
    :goto_1
    if-ge v8, v7, :cond_4

    .line 94
    .line 95
    sget-object v9, Lv2/c;->c:[Ljava/text/DateFormat;

    .line 96
    .line 97
    aget-object v10, v9, v8

    .line 98
    .line 99
    if-nez v10, :cond_2

    .line 100
    .line 101
    new-instance v10, Ljava/text/SimpleDateFormat;

    .line 102
    .line 103
    sget-object v11, Lv2/c;->b:[Ljava/lang/String;

    .line 104
    .line 105
    aget-object v11, v11, v8

    .line 106
    .line 107
    sget-object v12, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 108
    .line 109
    invoke-direct {v10, v11, v12}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 110
    .line 111
    .line 112
    sget-object v11, Lr2/b;->e:Ljava/util/TimeZone;

    .line 113
    .line 114
    invoke-virtual {v10, v11}, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 115
    .line 116
    .line 117
    aput-object v10, v9, v8

    .line 118
    .line 119
    goto :goto_2

    .line 120
    :catchall_0
    move-exception p1

    .line 121
    goto :goto_3

    .line 122
    :cond_2
    :goto_2
    invoke-virtual {v5, v1}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 123
    .line 124
    .line 125
    invoke-virtual {v10, v3, v5}, Ljava/text/DateFormat;->parse(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/util/Date;

    .line 126
    .line 127
    .line 128
    move-result-object v9

    .line 129
    invoke-virtual {v5}, Ljava/text/ParsePosition;->getIndex()I

    .line 130
    .line 131
    .line 132
    move-result v10
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 133
    if-eqz v10, :cond_3

    .line 134
    .line 135
    monitor-exit v6

    .line 136
    move-object v4, v9

    .line 137
    goto :goto_4

    .line 138
    :cond_3
    add-int/lit8 v8, v8, 0x1

    .line 139
    .line 140
    goto :goto_1

    .line 141
    :cond_4
    monitor-exit v6

    .line 142
    goto :goto_4

    .line 143
    :goto_3
    monitor-exit v6

    .line 144
    throw p1

    .line 145
    :cond_5
    :goto_4
    iput-object v4, p0, Lw1/c;->c:Ljava/util/Date;

    .line 146
    .line 147
    invoke-virtual {p2, v2}, Lq2/l;->f(I)Ljava/lang/String;

    .line 148
    .line 149
    .line 150
    move-result-object v3

    .line 151
    iput-object v3, p0, Lw1/c;->d:Ljava/lang/String;

    .line 152
    .line 153
    goto :goto_6

    .line 154
    :cond_6
    const-string v4, "Expires"

    .line 155
    .line 156
    invoke-static {v3, v4}, Lh2/o;->w0(Ljava/lang/String;Ljava/lang/String;)Z

    .line 157
    .line 158
    .line 159
    move-result v5

    .line 160
    if-eqz v5, :cond_7

    .line 161
    .line 162
    invoke-virtual {p2, v4}, Lq2/l;->b(Ljava/lang/String;)Ljava/util/Date;

    .line 163
    .line 164
    .line 165
    move-result-object v3

    .line 166
    iput-object v3, p0, Lw1/c;->g:Ljava/util/Date;

    .line 167
    .line 168
    goto :goto_6

    .line 169
    :cond_7
    const-string v4, "Last-Modified"

    .line 170
    .line 171
    invoke-static {v3, v4}, Lh2/o;->w0(Ljava/lang/String;Ljava/lang/String;)Z

    .line 172
    .line 173
    .line 174
    move-result v5

    .line 175
    if-eqz v5, :cond_8

    .line 176
    .line 177
    invoke-virtual {p2, v4}, Lq2/l;->b(Ljava/lang/String;)Ljava/util/Date;

    .line 178
    .line 179
    .line 180
    move-result-object v3

    .line 181
    iput-object v3, p0, Lw1/c;->e:Ljava/util/Date;

    .line 182
    .line 183
    invoke-virtual {p2, v2}, Lq2/l;->f(I)Ljava/lang/String;

    .line 184
    .line 185
    .line 186
    move-result-object v3

    .line 187
    iput-object v3, p0, Lw1/c;->f:Ljava/lang/String;

    .line 188
    .line 189
    goto :goto_6

    .line 190
    :cond_8
    const-string v4, "ETag"

    .line 191
    .line 192
    invoke-static {v3, v4}, Lh2/o;->w0(Ljava/lang/String;Ljava/lang/String;)Z

    .line 193
    .line 194
    .line 195
    move-result v4

    .line 196
    if-eqz v4, :cond_9

    .line 197
    .line 198
    invoke-virtual {p2, v2}, Lq2/l;->f(I)Ljava/lang/String;

    .line 199
    .line 200
    .line 201
    move-result-object v3

    .line 202
    iput-object v3, p0, Lw1/c;->j:Ljava/lang/String;

    .line 203
    .line 204
    goto :goto_6

    .line 205
    :cond_9
    const-string v4, "Age"

    .line 206
    .line 207
    invoke-static {v3, v4}, Lh2/o;->w0(Ljava/lang/String;Ljava/lang/String;)Z

    .line 208
    .line 209
    .line 210
    move-result v3

    .line 211
    if-eqz v3, :cond_d

    .line 212
    .line 213
    invoke-virtual {p2, v2}, Lq2/l;->f(I)Ljava/lang/String;

    .line 214
    .line 215
    .line 216
    move-result-object v3

    .line 217
    sget-object v4, LB1/f;->a:Landroid/graphics/Bitmap$Config;

    .line 218
    .line 219
    invoke-static {v3}, Lh2/n;->u0(Ljava/lang/String;)Ljava/lang/Long;

    .line 220
    .line 221
    .line 222
    move-result-object v3

    .line 223
    if-eqz v3, :cond_c

    .line 224
    .line 225
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    .line 226
    .line 227
    .line 228
    move-result-wide v3

    .line 229
    const-wide/32 v5, 0x7fffffff

    .line 230
    .line 231
    .line 232
    cmp-long v7, v3, v5

    .line 233
    .line 234
    if-lez v7, :cond_a

    .line 235
    .line 236
    const v3, 0x7fffffff

    .line 237
    .line 238
    .line 239
    goto :goto_5

    .line 240
    :cond_a
    const-wide/16 v5, 0x0

    .line 241
    .line 242
    cmp-long v7, v3, v5

    .line 243
    .line 244
    if-gez v7, :cond_b

    .line 245
    .line 246
    const/4 v3, 0x0

    .line 247
    goto :goto_5

    .line 248
    :cond_b
    long-to-int v3, v3

    .line 249
    goto :goto_5

    .line 250
    :cond_c
    const/4 v3, -0x1

    .line 251
    :goto_5
    iput v3, p0, Lw1/c;->k:I

    .line 252
    .line 253
    :cond_d
    :goto_6
    add-int/lit8 v2, v2, 0x1

    .line 254
    .line 255
    goto/16 :goto_0

    .line 256
    .line 257
    :cond_e
    return-void
.end method


# virtual methods
.method public final a()Lw1/d;
    .locals 23

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lw1/c;->a:Le0/d;

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    iget-object v3, v0, Lw1/c;->b:Lw1/b;

    .line 7
    .line 8
    if-nez v3, :cond_0

    .line 9
    .line 10
    new-instance v3, Lw1/d;

    .line 11
    .line 12
    invoke-direct {v3, v1, v2}, Lw1/d;-><init>(Le0/d;Lw1/b;)V

    .line 13
    .line 14
    .line 15
    return-object v3

    .line 16
    :cond_0
    iget-object v4, v1, Le0/d;->b:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast v4, Lq2/n;

    .line 19
    .line 20
    iget-boolean v5, v4, Lq2/n;->i:Z

    .line 21
    .line 22
    if-eqz v5, :cond_1

    .line 23
    .line 24
    iget-boolean v5, v3, Lw1/b;->e:Z

    .line 25
    .line 26
    if-nez v5, :cond_1

    .line 27
    .line 28
    new-instance v3, Lw1/d;

    .line 29
    .line 30
    invoke-direct {v3, v1, v2}, Lw1/d;-><init>(Le0/d;Lw1/b;)V

    .line 31
    .line 32
    .line 33
    return-object v3

    .line 34
    :cond_1
    iget-object v5, v3, Lw1/b;->a:Ljava/lang/Object;

    .line 35
    .line 36
    invoke-interface {v5}, LM1/b;->getValue()Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v6

    .line 40
    check-cast v6, Lq2/c;

    .line 41
    .line 42
    invoke-virtual {v1}, Le0/d;->d()Lq2/c;

    .line 43
    .line 44
    .line 45
    move-result-object v7

    .line 46
    iget-boolean v7, v7, Lq2/c;->b:Z

    .line 47
    .line 48
    if-nez v7, :cond_15

    .line 49
    .line 50
    invoke-interface {v5}, LM1/b;->getValue()Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object v7

    .line 54
    check-cast v7, Lq2/c;

    .line 55
    .line 56
    iget-boolean v7, v7, Lq2/c;->b:Z

    .line 57
    .line 58
    if-nez v7, :cond_15

    .line 59
    .line 60
    const-string v7, "Vary"

    .line 61
    .line 62
    iget-object v8, v3, Lw1/b;->f:Lq2/l;

    .line 63
    .line 64
    invoke-virtual {v8, v7}, Lq2/l;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object v7

    .line 68
    const-string v8, "*"

    .line 69
    .line 70
    invoke-static {v7, v8}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 71
    .line 72
    .line 73
    move-result v7

    .line 74
    if-nez v7, :cond_15

    .line 75
    .line 76
    invoke-virtual {v1}, Le0/d;->d()Lq2/c;

    .line 77
    .line 78
    .line 79
    move-result-object v7

    .line 80
    iget-boolean v8, v7, Lq2/c;->a:Z

    .line 81
    .line 82
    if-nez v8, :cond_14

    .line 83
    .line 84
    iget-object v8, v1, Le0/d;->d:Ljava/lang/Object;

    .line 85
    .line 86
    check-cast v8, Lq2/l;

    .line 87
    .line 88
    const-string v9, "If-Modified-Since"

    .line 89
    .line 90
    invoke-virtual {v8, v9}, Lq2/l;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object v10

    .line 94
    if-nez v10, :cond_14

    .line 95
    .line 96
    const-string v10, "If-None-Match"

    .line 97
    .line 98
    invoke-virtual {v8, v10}, Lq2/l;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object v8

    .line 102
    if-eqz v8, :cond_2

    .line 103
    .line 104
    goto/16 :goto_9

    .line 105
    .line 106
    :cond_2
    iget-wide v11, v0, Lw1/c;->i:J

    .line 107
    .line 108
    iget-object v8, v0, Lw1/c;->c:Ljava/util/Date;

    .line 109
    .line 110
    const-wide/16 v13, 0x0

    .line 111
    .line 112
    if-eqz v8, :cond_3

    .line 113
    .line 114
    invoke-virtual {v8}, Ljava/util/Date;->getTime()J

    .line 115
    .line 116
    .line 117
    move-result-wide v15

    .line 118
    move-object/from16 v17, v3

    .line 119
    .line 120
    sub-long v2, v11, v15

    .line 121
    .line 122
    invoke-static {v13, v14, v2, v3}, Ljava/lang/Math;->max(JJ)J

    .line 123
    .line 124
    .line 125
    move-result-wide v2

    .line 126
    goto :goto_0

    .line 127
    :cond_3
    move-object/from16 v17, v3

    .line 128
    .line 129
    move-wide v2, v13

    .line 130
    :goto_0
    iget v15, v0, Lw1/c;->k:I

    .line 131
    .line 132
    const/4 v13, -0x1

    .line 133
    if-eq v15, v13, :cond_4

    .line 134
    .line 135
    sget-object v14, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 136
    .line 137
    move-object/from16 v16, v9

    .line 138
    .line 139
    move-object/from16 v20, v10

    .line 140
    .line 141
    int-to-long v9, v15

    .line 142
    invoke-virtual {v14, v9, v10}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    .line 143
    .line 144
    .line 145
    move-result-wide v9

    .line 146
    invoke-static {v2, v3, v9, v10}, Ljava/lang/Math;->max(JJ)J

    .line 147
    .line 148
    .line 149
    move-result-wide v2

    .line 150
    goto :goto_1

    .line 151
    :cond_4
    move-object/from16 v16, v9

    .line 152
    .line 153
    move-object/from16 v20, v10

    .line 154
    .line 155
    :goto_1
    iget-wide v9, v0, Lw1/c;->h:J

    .line 156
    .line 157
    sub-long v14, v11, v9

    .line 158
    .line 159
    sget-object v21, LB1/o;->a:LB1/n;

    .line 160
    .line 161
    invoke-virtual/range {v21 .. v21}, LB1/n;->a()Ljava/lang/Object;

    .line 162
    .line 163
    .line 164
    move-result-object v21

    .line 165
    check-cast v21, Ljava/lang/Number;

    .line 166
    .line 167
    invoke-virtual/range {v21 .. v21}, Ljava/lang/Number;->longValue()J

    .line 168
    .line 169
    .line 170
    move-result-wide v21

    .line 171
    sub-long v21, v21, v11

    .line 172
    .line 173
    add-long/2addr v2, v14

    .line 174
    add-long v2, v2, v21

    .line 175
    .line 176
    invoke-interface {v5}, LM1/b;->getValue()Ljava/lang/Object;

    .line 177
    .line 178
    .line 179
    move-result-object v5

    .line 180
    check-cast v5, Lq2/c;

    .line 181
    .line 182
    iget v5, v5, Lq2/c;->c:I

    .line 183
    .line 184
    iget-object v14, v0, Lw1/c;->e:Ljava/util/Date;

    .line 185
    .line 186
    if-eq v5, v13, :cond_5

    .line 187
    .line 188
    sget-object v4, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 189
    .line 190
    int-to-long v9, v5

    .line 191
    invoke-virtual {v4, v9, v10}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    .line 192
    .line 193
    .line 194
    move-result-wide v4

    .line 195
    :goto_2
    move-wide v9, v4

    .line 196
    const-wide/16 v4, 0x0

    .line 197
    .line 198
    goto :goto_4

    .line 199
    :cond_5
    iget-object v5, v0, Lw1/c;->g:Ljava/util/Date;

    .line 200
    .line 201
    if-eqz v5, :cond_8

    .line 202
    .line 203
    if-eqz v8, :cond_6

    .line 204
    .line 205
    invoke-virtual {v8}, Ljava/util/Date;->getTime()J

    .line 206
    .line 207
    .line 208
    move-result-wide v11

    .line 209
    :cond_6
    invoke-virtual {v5}, Ljava/util/Date;->getTime()J

    .line 210
    .line 211
    .line 212
    move-result-wide v4

    .line 213
    sub-long/2addr v4, v11

    .line 214
    const-wide/16 v9, 0x0

    .line 215
    .line 216
    cmp-long v11, v4, v9

    .line 217
    .line 218
    if-lez v11, :cond_7

    .line 219
    .line 220
    goto :goto_2

    .line 221
    :cond_7
    const-wide/16 v4, 0x0

    .line 222
    .line 223
    goto :goto_2

    .line 224
    :cond_8
    if-eqz v14, :cond_b

    .line 225
    .line 226
    iget-object v4, v4, Lq2/n;->f:Ljava/util/ArrayList;

    .line 227
    .line 228
    if-nez v4, :cond_9

    .line 229
    .line 230
    const/4 v4, 0x0

    .line 231
    goto :goto_3

    .line 232
    :cond_9
    new-instance v5, Ljava/lang/StringBuilder;

    .line 233
    .line 234
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 235
    .line 236
    .line 237
    invoke-static {v4, v5}, Lq2/b;->h(Ljava/util/ArrayList;Ljava/lang/StringBuilder;)V

    .line 238
    .line 239
    .line 240
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 241
    .line 242
    .line 243
    move-result-object v4

    .line 244
    :goto_3
    if-nez v4, :cond_b

    .line 245
    .line 246
    if-eqz v8, :cond_a

    .line 247
    .line 248
    invoke-virtual {v8}, Ljava/util/Date;->getTime()J

    .line 249
    .line 250
    .line 251
    move-result-wide v9

    .line 252
    :cond_a
    invoke-virtual {v14}, Ljava/util/Date;->getTime()J

    .line 253
    .line 254
    .line 255
    move-result-wide v4

    .line 256
    sub-long/2addr v9, v4

    .line 257
    const-wide/16 v4, 0x0

    .line 258
    .line 259
    cmp-long v11, v9, v4

    .line 260
    .line 261
    if-lez v11, :cond_c

    .line 262
    .line 263
    const/16 v11, 0xa

    .line 264
    .line 265
    int-to-long v11, v11

    .line 266
    div-long/2addr v9, v11

    .line 267
    goto :goto_4

    .line 268
    :cond_b
    const-wide/16 v4, 0x0

    .line 269
    .line 270
    :cond_c
    move-wide v9, v4

    .line 271
    :goto_4
    iget v11, v7, Lq2/c;->c:I

    .line 272
    .line 273
    if-eq v11, v13, :cond_d

    .line 274
    .line 275
    sget-object v12, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 276
    .line 277
    int-to-long v4, v11

    .line 278
    invoke-virtual {v12, v4, v5}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    .line 279
    .line 280
    .line 281
    move-result-wide v4

    .line 282
    invoke-static {v9, v10, v4, v5}, Ljava/lang/Math;->min(JJ)J

    .line 283
    .line 284
    .line 285
    move-result-wide v9

    .line 286
    :cond_d
    iget v4, v7, Lq2/c;->i:I

    .line 287
    .line 288
    if-eq v4, v13, :cond_e

    .line 289
    .line 290
    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 291
    .line 292
    int-to-long v11, v4

    .line 293
    invoke-virtual {v5, v11, v12}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    .line 294
    .line 295
    .line 296
    move-result-wide v4

    .line 297
    goto :goto_5

    .line 298
    :cond_e
    const-wide/16 v4, 0x0

    .line 299
    .line 300
    :goto_5
    iget-boolean v11, v6, Lq2/c;->g:Z

    .line 301
    .line 302
    if-nez v11, :cond_f

    .line 303
    .line 304
    iget v7, v7, Lq2/c;->h:I

    .line 305
    .line 306
    if-eq v7, v13, :cond_f

    .line 307
    .line 308
    sget-object v11, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 309
    .line 310
    int-to-long v12, v7

    .line 311
    invoke-virtual {v11, v12, v13}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    .line 312
    .line 313
    .line 314
    move-result-wide v11

    .line 315
    move-wide/from16 v18, v11

    .line 316
    .line 317
    goto :goto_6

    .line 318
    :cond_f
    const-wide/16 v18, 0x0

    .line 319
    .line 320
    :goto_6
    iget-boolean v6, v6, Lq2/c;->a:Z

    .line 321
    .line 322
    if-nez v6, :cond_10

    .line 323
    .line 324
    add-long/2addr v2, v4

    .line 325
    add-long v9, v9, v18

    .line 326
    .line 327
    cmp-long v4, v2, v9

    .line 328
    .line 329
    if-gez v4, :cond_10

    .line 330
    .line 331
    new-instance v1, Lw1/d;

    .line 332
    .line 333
    move-object/from16 v3, v17

    .line 334
    .line 335
    const/4 v2, 0x0

    .line 336
    invoke-direct {v1, v2, v3}, Lw1/d;-><init>(Le0/d;Lw1/b;)V

    .line 337
    .line 338
    .line 339
    return-object v1

    .line 340
    :cond_10
    move-object/from16 v3, v17

    .line 341
    .line 342
    iget-object v2, v0, Lw1/c;->j:Ljava/lang/String;

    .line 343
    .line 344
    if-eqz v2, :cond_11

    .line 345
    .line 346
    move-object/from16 v9, v20

    .line 347
    .line 348
    goto :goto_8

    .line 349
    :cond_11
    if-eqz v14, :cond_12

    .line 350
    .line 351
    iget-object v2, v0, Lw1/c;->f:Ljava/lang/String;

    .line 352
    .line 353
    invoke-static {v2}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 354
    .line 355
    .line 356
    :goto_7
    move-object/from16 v9, v16

    .line 357
    .line 358
    goto :goto_8

    .line 359
    :cond_12
    if-eqz v8, :cond_13

    .line 360
    .line 361
    iget-object v2, v0, Lw1/c;->d:Ljava/lang/String;

    .line 362
    .line 363
    invoke-static {v2}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 364
    .line 365
    .line 366
    goto :goto_7

    .line 367
    :goto_8
    invoke-virtual {v1}, Le0/d;->j()LB/g;

    .line 368
    .line 369
    .line 370
    move-result-object v1

    .line 371
    invoke-virtual {v1, v9, v2}, LB/g;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 372
    .line 373
    .line 374
    invoke-virtual {v1}, LB/g;->f()Le0/d;

    .line 375
    .line 376
    .line 377
    move-result-object v1

    .line 378
    new-instance v2, Lw1/d;

    .line 379
    .line 380
    invoke-direct {v2, v1, v3}, Lw1/d;-><init>(Le0/d;Lw1/b;)V

    .line 381
    .line 382
    .line 383
    return-object v2

    .line 384
    :cond_13
    new-instance v2, Lw1/d;

    .line 385
    .line 386
    const/4 v3, 0x0

    .line 387
    invoke-direct {v2, v1, v3}, Lw1/d;-><init>(Le0/d;Lw1/b;)V

    .line 388
    .line 389
    .line 390
    return-object v2

    .line 391
    :cond_14
    :goto_9
    move-object v3, v2

    .line 392
    new-instance v2, Lw1/d;

    .line 393
    .line 394
    invoke-direct {v2, v1, v3}, Lw1/d;-><init>(Le0/d;Lw1/b;)V

    .line 395
    .line 396
    .line 397
    return-object v2

    .line 398
    :cond_15
    move-object v3, v2

    .line 399
    new-instance v2, Lw1/d;

    .line 400
    .line 401
    invoke-direct {v2, v1, v3}, Lw1/d;-><init>(Le0/d;Lw1/b;)V

    .line 402
    .line 403
    .line 404
    return-object v2
.end method
