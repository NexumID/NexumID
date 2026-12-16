.class public final Ld0/P;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LV/Q;

.field public final b:LV/S;

.field public final c:Le0/e;

.field public final d:LY/u;

.field public final e:LA0/a;

.field public f:J

.field public g:I

.field public h:Z

.field public i:Ld0/N;

.field public j:Ld0/N;

.field public k:Ld0/N;

.field public l:Ld0/N;

.field public m:I

.field public n:Ljava/lang/Object;

.field public o:J

.field public p:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Le0/e;LY/u;LA0/a;Ld0/r;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Ld0/P;->c:Le0/e;

    .line 5
    .line 6
    iput-object p2, p0, Ld0/P;->d:LY/u;

    .line 7
    .line 8
    iput-object p3, p0, Ld0/P;->e:LA0/a;

    .line 9
    .line 10
    new-instance p1, LV/Q;

    .line 11
    .line 12
    invoke-direct {p1}, LV/Q;-><init>()V

    .line 13
    .line 14
    .line 15
    iput-object p1, p0, Ld0/P;->a:LV/Q;

    .line 16
    .line 17
    new-instance p1, LV/S;

    .line 18
    .line 19
    invoke-direct {p1}, LV/S;-><init>()V

    .line 20
    .line 21
    .line 22
    iput-object p1, p0, Ld0/P;->b:LV/S;

    .line 23
    .line 24
    new-instance p1, Ljava/util/ArrayList;

    .line 25
    .line 26
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 27
    .line 28
    .line 29
    iput-object p1, p0, Ld0/P;->p:Ljava/util/ArrayList;

    .line 30
    .line 31
    return-void
.end method

.method public static m(LV/T;Ljava/lang/Object;JJLV/S;LV/Q;)Ln0/A;
    .locals 10

    .line 1
    move-object v0, p0

    .line 2
    move-object v1, p1

    .line 3
    move-wide v2, p2

    .line 4
    move-object/from16 v4, p7

    .line 5
    .line 6
    invoke-virtual {p0, p1, v4}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 7
    .line 8
    .line 9
    iget v5, v4, LV/Q;->c:I

    .line 10
    .line 11
    move-object/from16 v6, p6

    .line 12
    .line 13
    invoke-virtual {p0, v5, v6}, LV/T;->n(ILV/S;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p0, p1}, LV/T;->b(Ljava/lang/Object;)I

    .line 17
    .line 18
    .line 19
    iget-object v5, v4, LV/Q;->g:LV/b;

    .line 20
    .line 21
    iget v5, v5, LV/b;->a:I

    .line 22
    .line 23
    if-eqz v5, :cond_1

    .line 24
    .line 25
    const/4 v6, 0x1

    .line 26
    const/4 v7, 0x0

    .line 27
    if-ne v5, v6, :cond_0

    .line 28
    .line 29
    invoke-virtual {v4, v7}, LV/Q;->f(I)Z

    .line 30
    .line 31
    .line 32
    :cond_0
    iget-object v5, v4, LV/Q;->g:LV/b;

    .line 33
    .line 34
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 35
    .line 36
    .line 37
    invoke-virtual {v4, v7}, LV/Q;->g(I)Z

    .line 38
    .line 39
    .line 40
    :cond_1
    invoke-virtual {p0, p1, v4}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 41
    .line 42
    .line 43
    invoke-virtual {v4, p2, p3}, LV/Q;->c(J)I

    .line 44
    .line 45
    .line 46
    move-result v5

    .line 47
    const/4 v0, -0x1

    .line 48
    if-ne v5, v0, :cond_2

    .line 49
    .line 50
    invoke-virtual {v4, p2, p3}, LV/Q;->b(J)I

    .line 51
    .line 52
    .line 53
    move-result v0

    .line 54
    new-instance v2, Ln0/A;

    .line 55
    .line 56
    move-wide v6, p4

    .line 57
    invoke-direct {v2, v0, p4, p5, p1}, Ln0/A;-><init>(IJLjava/lang/Object;)V

    .line 58
    .line 59
    .line 60
    return-object v2

    .line 61
    :cond_2
    move-wide v6, p4

    .line 62
    invoke-virtual {v4, v5}, LV/Q;->e(I)I

    .line 63
    .line 64
    .line 65
    move-result v3

    .line 66
    new-instance v8, Ln0/A;

    .line 67
    .line 68
    const/4 v9, -0x1

    .line 69
    move-object v0, v8

    .line 70
    move-object v1, p1

    .line 71
    move v2, v5

    .line 72
    move-wide v4, p4

    .line 73
    move v6, v9

    .line 74
    invoke-direct/range {v0 .. v6}, Ln0/A;-><init>(Ljava/lang/Object;IIJI)V

    .line 75
    .line 76
    .line 77
    return-object v8
.end method


# virtual methods
.method public final a()Ld0/N;
    .locals 3

    .line 1
    iget-object v0, p0, Ld0/P;->i:Ld0/N;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    return-object v1

    .line 7
    :cond_0
    iget-object v2, p0, Ld0/P;->j:Ld0/N;

    .line 8
    .line 9
    if-ne v0, v2, :cond_1

    .line 10
    .line 11
    iget-object v2, v0, Ld0/N;->m:Ld0/N;

    .line 12
    .line 13
    iput-object v2, p0, Ld0/P;->j:Ld0/N;

    .line 14
    .line 15
    :cond_1
    invoke-virtual {v0}, Ld0/N;->i()V

    .line 16
    .line 17
    .line 18
    iget v0, p0, Ld0/P;->m:I

    .line 19
    .line 20
    add-int/lit8 v0, v0, -0x1

    .line 21
    .line 22
    iput v0, p0, Ld0/P;->m:I

    .line 23
    .line 24
    if-nez v0, :cond_2

    .line 25
    .line 26
    iput-object v1, p0, Ld0/P;->k:Ld0/N;

    .line 27
    .line 28
    iget-object v0, p0, Ld0/P;->i:Ld0/N;

    .line 29
    .line 30
    iget-object v1, v0, Ld0/N;->b:Ljava/lang/Object;

    .line 31
    .line 32
    iput-object v1, p0, Ld0/P;->n:Ljava/lang/Object;

    .line 33
    .line 34
    iget-object v0, v0, Ld0/N;->g:Ld0/O;

    .line 35
    .line 36
    iget-object v0, v0, Ld0/O;->a:Ln0/A;

    .line 37
    .line 38
    iget-wide v0, v0, Ln0/A;->d:J

    .line 39
    .line 40
    iput-wide v0, p0, Ld0/P;->o:J

    .line 41
    .line 42
    :cond_2
    iget-object v0, p0, Ld0/P;->i:Ld0/N;

    .line 43
    .line 44
    iget-object v0, v0, Ld0/N;->m:Ld0/N;

    .line 45
    .line 46
    iput-object v0, p0, Ld0/P;->i:Ld0/N;

    .line 47
    .line 48
    invoke-virtual {p0}, Ld0/P;->k()V

    .line 49
    .line 50
    .line 51
    iget-object v0, p0, Ld0/P;->i:Ld0/N;

    .line 52
    .line 53
    return-object v0
.end method

.method public final b()V
    .locals 3

    .line 1
    iget v0, p0, Ld0/P;->m:I

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    iget-object v0, p0, Ld0/P;->i:Ld0/N;

    .line 7
    .line 8
    invoke-static {v0}, LY/l;->j(Ljava/lang/Object;)V

    .line 9
    .line 10
    .line 11
    iget-object v1, v0, Ld0/N;->b:Ljava/lang/Object;

    .line 12
    .line 13
    iput-object v1, p0, Ld0/P;->n:Ljava/lang/Object;

    .line 14
    .line 15
    iget-object v1, v0, Ld0/N;->g:Ld0/O;

    .line 16
    .line 17
    iget-object v1, v1, Ld0/O;->a:Ln0/A;

    .line 18
    .line 19
    iget-wide v1, v1, Ln0/A;->d:J

    .line 20
    .line 21
    iput-wide v1, p0, Ld0/P;->o:J

    .line 22
    .line 23
    :goto_0
    if-eqz v0, :cond_1

    .line 24
    .line 25
    invoke-virtual {v0}, Ld0/N;->i()V

    .line 26
    .line 27
    .line 28
    iget-object v0, v0, Ld0/N;->m:Ld0/N;

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_1
    const/4 v0, 0x0

    .line 32
    iput-object v0, p0, Ld0/P;->i:Ld0/N;

    .line 33
    .line 34
    iput-object v0, p0, Ld0/P;->k:Ld0/N;

    .line 35
    .line 36
    iput-object v0, p0, Ld0/P;->j:Ld0/N;

    .line 37
    .line 38
    const/4 v0, 0x0

    .line 39
    iput v0, p0, Ld0/P;->m:I

    .line 40
    .line 41
    invoke-virtual {p0}, Ld0/P;->k()V

    .line 42
    .line 43
    .line 44
    return-void
.end method

.method public final c(LV/T;Ld0/N;J)Ld0/O;
    .locals 19

    .line 1
    move-object/from16 v9, p0

    .line 2
    .line 3
    move-object/from16 v8, p1

    .line 4
    .line 5
    move-object/from16 v10, p2

    .line 6
    .line 7
    iget-object v11, v10, Ld0/N;->g:Ld0/O;

    .line 8
    .line 9
    iget-wide v0, v10, Ld0/N;->p:J

    .line 10
    .line 11
    iget-wide v2, v11, Ld0/O;->e:J

    .line 12
    .line 13
    add-long/2addr v0, v2

    .line 14
    sub-long v6, v0, p3

    .line 15
    .line 16
    iget-boolean v0, v11, Ld0/O;->g:Z

    .line 17
    .line 18
    if-eqz v0, :cond_6

    .line 19
    .line 20
    iget-object v11, v10, Ld0/N;->g:Ld0/O;

    .line 21
    .line 22
    iget-object v12, v11, Ld0/O;->a:Ln0/A;

    .line 23
    .line 24
    iget-object v0, v12, Ln0/A;->a:Ljava/lang/Object;

    .line 25
    .line 26
    invoke-virtual {v8, v0}, LV/T;->b(Ljava/lang/Object;)I

    .line 27
    .line 28
    .line 29
    move-result v1

    .line 30
    iget v4, v9, Ld0/P;->g:I

    .line 31
    .line 32
    iget-boolean v5, v9, Ld0/P;->h:Z

    .line 33
    .line 34
    iget-object v2, v9, Ld0/P;->a:LV/Q;

    .line 35
    .line 36
    iget-object v3, v9, Ld0/P;->b:LV/S;

    .line 37
    .line 38
    move-object/from16 v0, p1

    .line 39
    .line 40
    invoke-virtual/range {v0 .. v5}, LV/T;->d(ILV/Q;LV/S;IZ)I

    .line 41
    .line 42
    .line 43
    move-result v0

    .line 44
    const/4 v1, -0x1

    .line 45
    if-ne v0, v1, :cond_0

    .line 46
    .line 47
    :goto_0
    const/4 v13, 0x0

    .line 48
    goto/16 :goto_5

    .line 49
    .line 50
    :cond_0
    const/4 v1, 0x1

    .line 51
    iget-object v14, v9, Ld0/P;->a:LV/Q;

    .line 52
    .line 53
    invoke-virtual {v8, v0, v14, v1}, LV/T;->f(ILV/Q;Z)LV/Q;

    .line 54
    .line 55
    .line 56
    move-result-object v1

    .line 57
    iget v3, v1, LV/Q;->c:I

    .line 58
    .line 59
    iget-object v1, v14, LV/Q;->b:Ljava/lang/Object;

    .line 60
    .line 61
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 62
    .line 63
    .line 64
    iget-wide v4, v12, Ln0/A;->d:J

    .line 65
    .line 66
    iget-object v2, v9, Ld0/P;->b:LV/S;

    .line 67
    .line 68
    move-object/from16 p4, v14

    .line 69
    .line 70
    const-wide/16 v13, 0x0

    .line 71
    .line 72
    invoke-virtual {v8, v3, v2, v13, v14}, LV/T;->m(ILV/S;J)LV/S;

    .line 73
    .line 74
    .line 75
    move-result-object v2

    .line 76
    iget v2, v2, LV/S;->n:I

    .line 77
    .line 78
    const-wide v15, -0x7fffffffffffffffL    # -4.9E-324

    .line 79
    .line 80
    .line 81
    .line 82
    .line 83
    if-ne v2, v0, :cond_4

    .line 84
    .line 85
    invoke-static {v13, v14, v6, v7}, Ljava/lang/Math;->max(JJ)J

    .line 86
    .line 87
    .line 88
    move-result-wide v6

    .line 89
    iget-object v1, v9, Ld0/P;->b:LV/S;

    .line 90
    .line 91
    iget-object v2, v9, Ld0/P;->a:LV/Q;

    .line 92
    .line 93
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    .line 94
    .line 95
    .line 96
    .line 97
    .line 98
    move-object/from16 v0, p1

    .line 99
    .line 100
    invoke-virtual/range {v0 .. v7}, LV/T;->j(LV/S;LV/Q;IJJ)Landroid/util/Pair;

    .line 101
    .line 102
    .line 103
    move-result-object v0

    .line 104
    if-nez v0, :cond_1

    .line 105
    .line 106
    goto :goto_0

    .line 107
    :cond_1
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 108
    .line 109
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 110
    .line 111
    check-cast v0, Ljava/lang/Long;

    .line 112
    .line 113
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    .line 114
    .line 115
    .line 116
    move-result-wide v2

    .line 117
    iget-object v0, v10, Ld0/N;->m:Ld0/N;

    .line 118
    .line 119
    if-eqz v0, :cond_3

    .line 120
    .line 121
    iget-object v4, v0, Ld0/N;->b:Ljava/lang/Object;

    .line 122
    .line 123
    invoke-virtual {v4, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 124
    .line 125
    .line 126
    move-result v4

    .line 127
    if-eqz v4, :cond_3

    .line 128
    .line 129
    iget-object v0, v0, Ld0/N;->g:Ld0/O;

    .line 130
    .line 131
    iget-object v0, v0, Ld0/O;->a:Ln0/A;

    .line 132
    .line 133
    iget-wide v4, v0, Ln0/A;->d:J

    .line 134
    .line 135
    :cond_2
    :goto_1
    move-wide/from16 v17, v2

    .line 136
    .line 137
    move-wide v13, v15

    .line 138
    goto :goto_2

    .line 139
    :cond_3
    invoke-virtual {v9, v1}, Ld0/P;->o(Ljava/lang/Object;)J

    .line 140
    .line 141
    .line 142
    move-result-wide v4

    .line 143
    const-wide/16 v6, -0x1

    .line 144
    .line 145
    cmp-long v0, v4, v6

    .line 146
    .line 147
    if-nez v0, :cond_2

    .line 148
    .line 149
    iget-wide v4, v9, Ld0/P;->f:J

    .line 150
    .line 151
    const-wide/16 v6, 0x1

    .line 152
    .line 153
    add-long/2addr v6, v4

    .line 154
    iput-wide v6, v9, Ld0/P;->f:J

    .line 155
    .line 156
    goto :goto_1

    .line 157
    :cond_4
    move-wide/from16 v17, v13

    .line 158
    .line 159
    :goto_2
    iget-object v6, v9, Ld0/P;->b:LV/S;

    .line 160
    .line 161
    iget-object v7, v9, Ld0/P;->a:LV/Q;

    .line 162
    .line 163
    move-object/from16 v0, p1

    .line 164
    .line 165
    move-wide/from16 v2, v17

    .line 166
    .line 167
    invoke-static/range {v0 .. v7}, Ld0/P;->m(LV/T;Ljava/lang/Object;JJLV/S;LV/Q;)Ln0/A;

    .line 168
    .line 169
    .line 170
    move-result-object v2

    .line 171
    cmp-long v0, v13, v15

    .line 172
    .line 173
    if-eqz v0, :cond_5

    .line 174
    .line 175
    iget-wide v0, v11, Ld0/O;->c:J

    .line 176
    .line 177
    cmp-long v3, v0, v15

    .line 178
    .line 179
    if-eqz v3, :cond_5

    .line 180
    .line 181
    iget-object v0, v12, Ln0/A;->a:Ljava/lang/Object;

    .line 182
    .line 183
    move-object/from16 v1, p4

    .line 184
    .line 185
    invoke-virtual {v8, v0, v1}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 186
    .line 187
    .line 188
    move-result-object v0

    .line 189
    iget-object v0, v0, LV/Q;->g:LV/b;

    .line 190
    .line 191
    iget v0, v0, LV/b;->a:I

    .line 192
    .line 193
    iget-object v3, v1, LV/Q;->g:LV/b;

    .line 194
    .line 195
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 196
    .line 197
    .line 198
    if-lez v0, :cond_5

    .line 199
    .line 200
    const/4 v0, 0x0

    .line 201
    invoke-virtual {v1, v0}, LV/Q;->g(I)Z

    .line 202
    .line 203
    .line 204
    :cond_5
    move-object/from16 v0, p0

    .line 205
    .line 206
    move-object/from16 v1, p1

    .line 207
    .line 208
    move-wide v3, v13

    .line 209
    move-wide/from16 v5, v17

    .line 210
    .line 211
    invoke-virtual/range {v0 .. v6}, Ld0/P;->d(LV/T;Ln0/A;JJ)Ld0/O;

    .line 212
    .line 213
    .line 214
    move-result-object v13

    .line 215
    goto/16 :goto_5

    .line 216
    .line 217
    :cond_6
    iget-object v10, v11, Ld0/O;->a:Ln0/A;

    .line 218
    .line 219
    iget-object v0, v10, Ln0/A;->a:Ljava/lang/Object;

    .line 220
    .line 221
    iget-object v12, v9, Ld0/P;->a:LV/Q;

    .line 222
    .line 223
    invoke-virtual {v8, v0, v12}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 224
    .line 225
    .line 226
    invoke-virtual {v10}, Ln0/A;->b()Z

    .line 227
    .line 228
    .line 229
    move-result v0

    .line 230
    const/4 v1, -0x1

    .line 231
    iget-object v13, v10, Ln0/A;->a:Ljava/lang/Object;

    .line 232
    .line 233
    if-eqz v0, :cond_b

    .line 234
    .line 235
    iget-object v0, v12, LV/Q;->g:LV/b;

    .line 236
    .line 237
    iget v3, v10, Ln0/A;->b:I

    .line 238
    .line 239
    invoke-virtual {v0, v3}, LV/b;->a(I)LV/a;

    .line 240
    .line 241
    .line 242
    move-result-object v0

    .line 243
    iget v0, v0, LV/a;->a:I

    .line 244
    .line 245
    const/4 v14, 0x0

    .line 246
    if-ne v0, v1, :cond_7

    .line 247
    .line 248
    :goto_3
    move-object v13, v14

    .line 249
    goto/16 :goto_5

    .line 250
    .line 251
    :cond_7
    iget-object v1, v12, LV/Q;->g:LV/b;

    .line 252
    .line 253
    invoke-virtual {v1, v3}, LV/b;->a(I)LV/a;

    .line 254
    .line 255
    .line 256
    move-result-object v1

    .line 257
    iget v2, v10, Ln0/A;->c:I

    .line 258
    .line 259
    invoke-virtual {v1, v2}, LV/a;->a(I)I

    .line 260
    .line 261
    .line 262
    move-result v4

    .line 263
    if-ge v4, v0, :cond_8

    .line 264
    .line 265
    iget-object v2, v10, Ln0/A;->a:Ljava/lang/Object;

    .line 266
    .line 267
    iget-wide v5, v11, Ld0/O;->c:J

    .line 268
    .line 269
    iget-wide v10, v10, Ln0/A;->d:J

    .line 270
    .line 271
    move-object/from16 v0, p0

    .line 272
    .line 273
    move-object/from16 v1, p1

    .line 274
    .line 275
    move-wide v7, v10

    .line 276
    invoke-virtual/range {v0 .. v8}, Ld0/P;->e(LV/T;Ljava/lang/Object;IIJJ)Ld0/O;

    .line 277
    .line 278
    .line 279
    move-result-object v0

    .line 280
    :goto_4
    move-object v13, v0

    .line 281
    goto/16 :goto_5

    .line 282
    .line 283
    :cond_8
    const-wide/16 v4, 0x0

    .line 284
    .line 285
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 286
    .line 287
    .line 288
    .line 289
    .line 290
    iget-wide v2, v11, Ld0/O;->c:J

    .line 291
    .line 292
    cmp-long v15, v2, v0

    .line 293
    .line 294
    if-nez v15, :cond_a

    .line 295
    .line 296
    iget v3, v12, LV/Q;->c:I

    .line 297
    .line 298
    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    .line 299
    .line 300
    .line 301
    move-result-wide v6

    .line 302
    iget-object v1, v9, Ld0/P;->b:LV/S;

    .line 303
    .line 304
    const-wide v15, -0x7fffffffffffffffL    # -4.9E-324

    .line 305
    .line 306
    .line 307
    .line 308
    .line 309
    move-object/from16 v0, p1

    .line 310
    .line 311
    move-object v2, v12

    .line 312
    move-wide v4, v15

    .line 313
    invoke-virtual/range {v0 .. v7}, LV/T;->j(LV/S;LV/Q;IJJ)Landroid/util/Pair;

    .line 314
    .line 315
    .line 316
    move-result-object v0

    .line 317
    if-nez v0, :cond_9

    .line 318
    .line 319
    goto :goto_3

    .line 320
    :cond_9
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 321
    .line 322
    check-cast v0, Ljava/lang/Long;

    .line 323
    .line 324
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    .line 325
    .line 326
    .line 327
    move-result-wide v2

    .line 328
    :cond_a
    invoke-virtual {v8, v13, v12}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 329
    .line 330
    .line 331
    iget v0, v10, Ln0/A;->b:I

    .line 332
    .line 333
    invoke-virtual {v12, v0}, LV/Q;->d(I)J

    .line 334
    .line 335
    .line 336
    iget-object v1, v12, LV/Q;->g:LV/b;

    .line 337
    .line 338
    invoke-virtual {v1, v0}, LV/b;->a(I)LV/a;

    .line 339
    .line 340
    .line 341
    move-result-object v0

    .line 342
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 343
    .line 344
    .line 345
    const-wide/16 v0, 0x0

    .line 346
    .line 347
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    .line 348
    .line 349
    .line 350
    move-result-wide v3

    .line 351
    iget-object v2, v10, Ln0/A;->a:Ljava/lang/Object;

    .line 352
    .line 353
    iget-wide v5, v11, Ld0/O;->c:J

    .line 354
    .line 355
    iget-wide v10, v10, Ln0/A;->d:J

    .line 356
    .line 357
    move-object/from16 v0, p0

    .line 358
    .line 359
    move-object/from16 v1, p1

    .line 360
    .line 361
    move-wide v7, v10

    .line 362
    invoke-virtual/range {v0 .. v8}, Ld0/P;->f(LV/T;Ljava/lang/Object;JJJ)Ld0/O;

    .line 363
    .line 364
    .line 365
    move-result-object v0

    .line 366
    goto :goto_4

    .line 367
    :cond_b
    iget v0, v10, Ln0/A;->e:I

    .line 368
    .line 369
    if-eq v0, v1, :cond_c

    .line 370
    .line 371
    invoke-virtual {v12, v0}, LV/Q;->f(I)Z

    .line 372
    .line 373
    .line 374
    :cond_c
    invoke-virtual {v12, v0}, LV/Q;->e(I)I

    .line 375
    .line 376
    .line 377
    move-result v4

    .line 378
    invoke-virtual {v12, v0}, LV/Q;->g(I)Z

    .line 379
    .line 380
    .line 381
    iget-object v1, v12, LV/Q;->g:LV/b;

    .line 382
    .line 383
    invoke-virtual {v1, v0}, LV/b;->a(I)LV/a;

    .line 384
    .line 385
    .line 386
    move-result-object v1

    .line 387
    iget v1, v1, LV/a;->a:I

    .line 388
    .line 389
    if-eq v4, v1, :cond_d

    .line 390
    .line 391
    iget-wide v5, v11, Ld0/O;->e:J

    .line 392
    .line 393
    iget-wide v11, v10, Ln0/A;->d:J

    .line 394
    .line 395
    iget-object v2, v10, Ln0/A;->a:Ljava/lang/Object;

    .line 396
    .line 397
    iget v3, v10, Ln0/A;->e:I

    .line 398
    .line 399
    move-object/from16 v0, p0

    .line 400
    .line 401
    move-object/from16 v1, p1

    .line 402
    .line 403
    move-wide v7, v11

    .line 404
    invoke-virtual/range {v0 .. v8}, Ld0/P;->e(LV/T;Ljava/lang/Object;IIJJ)Ld0/O;

    .line 405
    .line 406
    .line 407
    move-result-object v0

    .line 408
    goto/16 :goto_4

    .line 409
    .line 410
    :cond_d
    invoke-virtual {v8, v13, v12}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 411
    .line 412
    .line 413
    invoke-virtual {v12, v0}, LV/Q;->d(I)J

    .line 414
    .line 415
    .line 416
    iget-object v1, v12, LV/Q;->g:LV/b;

    .line 417
    .line 418
    invoke-virtual {v1, v0}, LV/b;->a(I)LV/a;

    .line 419
    .line 420
    .line 421
    move-result-object v0

    .line 422
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 423
    .line 424
    .line 425
    iget-object v2, v10, Ln0/A;->a:Ljava/lang/Object;

    .line 426
    .line 427
    iget-wide v5, v11, Ld0/O;->e:J

    .line 428
    .line 429
    const-wide/16 v3, 0x0

    .line 430
    .line 431
    iget-wide v10, v10, Ln0/A;->d:J

    .line 432
    .line 433
    move-object/from16 v0, p0

    .line 434
    .line 435
    move-object/from16 v1, p1

    .line 436
    .line 437
    move-wide v7, v10

    .line 438
    invoke-virtual/range {v0 .. v8}, Ld0/P;->f(LV/T;Ljava/lang/Object;JJJ)Ld0/O;

    .line 439
    .line 440
    .line 441
    move-result-object v0

    .line 442
    goto/16 :goto_4

    .line 443
    .line 444
    :goto_5
    return-object v13
.end method

.method public final d(LV/T;Ln0/A;JJ)Ld0/O;
    .locals 12

    .line 1
    move-object v0, p2

    .line 2
    iget-object v1, v0, Ln0/A;->a:Ljava/lang/Object;

    .line 3
    .line 4
    move-object v11, p0

    .line 5
    iget-object v2, v11, Ld0/P;->a:LV/Q;

    .line 6
    .line 7
    move-object v3, p1

    .line 8
    invoke-virtual {p1, v1, v2}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 9
    .line 10
    .line 11
    invoke-virtual {p2}, Ln0/A;->b()Z

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    if-eqz v1, :cond_0

    .line 16
    .line 17
    iget v6, v0, Ln0/A;->c:I

    .line 18
    .line 19
    iget-wide v9, v0, Ln0/A;->d:J

    .line 20
    .line 21
    iget-object v4, v0, Ln0/A;->a:Ljava/lang/Object;

    .line 22
    .line 23
    iget v5, v0, Ln0/A;->b:I

    .line 24
    .line 25
    move-object v2, p0

    .line 26
    move-object v3, p1

    .line 27
    move-wide v7, p3

    .line 28
    invoke-virtual/range {v2 .. v10}, Ld0/P;->e(LV/T;Ljava/lang/Object;IIJJ)Ld0/O;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    return-object v0

    .line 33
    :cond_0
    iget-object v4, v0, Ln0/A;->a:Ljava/lang/Object;

    .line 34
    .line 35
    iget-wide v9, v0, Ln0/A;->d:J

    .line 36
    .line 37
    move-object v2, p0

    .line 38
    move-object v3, p1

    .line 39
    move-wide/from16 v5, p5

    .line 40
    .line 41
    move-wide v7, p3

    .line 42
    invoke-virtual/range {v2 .. v10}, Ld0/P;->f(LV/T;Ljava/lang/Object;JJJ)Ld0/O;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    return-object v0
.end method

.method public final e(LV/T;Ljava/lang/Object;IIJJ)Ld0/O;
    .locals 18

    .line 1
    move/from16 v7, p3

    .line 2
    .line 3
    move/from16 v8, p4

    .line 4
    .line 5
    new-instance v9, Ln0/A;

    .line 6
    .line 7
    const/4 v6, -0x1

    .line 8
    move-object v0, v9

    .line 9
    move-object/from16 v1, p2

    .line 10
    .line 11
    move/from16 v2, p3

    .line 12
    .line 13
    move/from16 v3, p4

    .line 14
    .line 15
    move-wide/from16 v4, p7

    .line 16
    .line 17
    invoke-direct/range {v0 .. v6}, Ln0/A;-><init>(Ljava/lang/Object;IIJI)V

    .line 18
    .line 19
    .line 20
    move-object/from16 v14, p0

    .line 21
    .line 22
    iget-object v0, v14, Ld0/P;->a:LV/Q;

    .line 23
    .line 24
    move-object/from16 v1, p1

    .line 25
    .line 26
    move-object/from16 v2, p2

    .line 27
    .line 28
    invoke-virtual {v1, v2, v0}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    invoke-virtual {v1, v7, v8}, LV/Q;->a(II)J

    .line 33
    .line 34
    .line 35
    move-result-wide v10

    .line 36
    invoke-virtual {v0, v7}, LV/Q;->e(I)I

    .line 37
    .line 38
    .line 39
    move-result v1

    .line 40
    if-ne v8, v1, :cond_0

    .line 41
    .line 42
    iget-object v1, v0, LV/Q;->g:LV/b;

    .line 43
    .line 44
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 45
    .line 46
    .line 47
    :cond_0
    invoke-virtual {v0, v7}, LV/Q;->g(I)Z

    .line 48
    .line 49
    .line 50
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 51
    .line 52
    .line 53
    .line 54
    .line 55
    const-wide/16 v2, 0x0

    .line 56
    .line 57
    cmp-long v4, v10, v0

    .line 58
    .line 59
    if-eqz v4, :cond_1

    .line 60
    .line 61
    cmp-long v0, v2, v10

    .line 62
    .line 63
    if-ltz v0, :cond_1

    .line 64
    .line 65
    const-wide/16 v0, 0x1

    .line 66
    .line 67
    sub-long v0, v10, v0

    .line 68
    .line 69
    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    .line 70
    .line 71
    .line 72
    move-result-wide v0

    .line 73
    move-wide v2, v0

    .line 74
    :cond_1
    new-instance v15, Ld0/O;

    .line 75
    .line 76
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    .line 77
    .line 78
    .line 79
    .line 80
    .line 81
    const/4 v12, 0x0

    .line 82
    const/4 v13, 0x0

    .line 83
    const/16 v16, 0x0

    .line 84
    .line 85
    const/16 v17, 0x0

    .line 86
    .line 87
    move-object v0, v15

    .line 88
    move-object v1, v9

    .line 89
    move-wide/from16 v4, p5

    .line 90
    .line 91
    move-wide v8, v10

    .line 92
    move v10, v13

    .line 93
    move v11, v12

    .line 94
    move/from16 v12, v16

    .line 95
    .line 96
    move/from16 v13, v17

    .line 97
    .line 98
    invoke-direct/range {v0 .. v13}, Ld0/O;-><init>(Ln0/A;JJJJZZZZ)V

    .line 99
    .line 100
    .line 101
    return-object v15
.end method

.method public final f(LV/T;Ljava/lang/Object;JJJ)Ld0/O;
    .locals 24

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p2

    .line 6
    .line 7
    move-wide/from16 v3, p3

    .line 8
    .line 9
    iget-object v5, v0, Ld0/P;->a:LV/Q;

    .line 10
    .line 11
    invoke-virtual {v1, v2, v5}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 12
    .line 13
    .line 14
    invoke-virtual {v5, v3, v4}, LV/Q;->b(J)I

    .line 15
    .line 16
    .line 17
    move-result v6

    .line 18
    const/4 v7, -0x1

    .line 19
    if-eq v6, v7, :cond_0

    .line 20
    .line 21
    invoke-virtual {v5, v6}, LV/Q;->f(I)Z

    .line 22
    .line 23
    .line 24
    :cond_0
    const/4 v8, 0x0

    .line 25
    if-ne v6, v7, :cond_1

    .line 26
    .line 27
    iget-object v9, v5, LV/Q;->g:LV/b;

    .line 28
    .line 29
    iget v9, v9, LV/b;->a:I

    .line 30
    .line 31
    if-lez v9, :cond_2

    .line 32
    .line 33
    invoke-virtual {v5, v8}, LV/Q;->g(I)Z

    .line 34
    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_1
    invoke-virtual {v5, v6}, LV/Q;->g(I)Z

    .line 38
    .line 39
    .line 40
    :cond_2
    :goto_0
    new-instance v11, Ln0/A;

    .line 41
    .line 42
    move-wide/from16 v9, p7

    .line 43
    .line 44
    invoke-direct {v11, v6, v9, v10, v2}, Ln0/A;-><init>(IJLjava/lang/Object;)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {v11}, Ln0/A;->b()Z

    .line 48
    .line 49
    .line 50
    move-result v2

    .line 51
    const/4 v9, 0x1

    .line 52
    if-nez v2, :cond_3

    .line 53
    .line 54
    if-ne v6, v7, :cond_3

    .line 55
    .line 56
    const/4 v8, 0x1

    .line 57
    :cond_3
    invoke-virtual {v0, v1, v11}, Ld0/P;->i(LV/T;Ln0/A;)Z

    .line 58
    .line 59
    .line 60
    move-result v22

    .line 61
    invoke-virtual {v0, v1, v11, v8}, Ld0/P;->h(LV/T;Ln0/A;Z)Z

    .line 62
    .line 63
    .line 64
    move-result v23

    .line 65
    if-eq v6, v7, :cond_4

    .line 66
    .line 67
    invoke-virtual {v5, v6}, LV/Q;->g(I)Z

    .line 68
    .line 69
    .line 70
    :cond_4
    const-wide/16 v1, 0x0

    .line 71
    .line 72
    const-wide v12, -0x7fffffffffffffffL    # -4.9E-324

    .line 73
    .line 74
    .line 75
    .line 76
    .line 77
    if-eq v6, v7, :cond_5

    .line 78
    .line 79
    invoke-virtual {v5, v6}, LV/Q;->d(I)J

    .line 80
    .line 81
    .line 82
    move-wide/from16 v16, v1

    .line 83
    .line 84
    goto :goto_1

    .line 85
    :cond_5
    move-wide/from16 v16, v12

    .line 86
    .line 87
    :goto_1
    cmp-long v6, v16, v12

    .line 88
    .line 89
    if-eqz v6, :cond_7

    .line 90
    .line 91
    const-wide/high16 v6, -0x8000000000000000L

    .line 92
    .line 93
    cmp-long v10, v16, v6

    .line 94
    .line 95
    if-nez v10, :cond_6

    .line 96
    .line 97
    goto :goto_2

    .line 98
    :cond_6
    move-wide/from16 v18, v16

    .line 99
    .line 100
    goto :goto_3

    .line 101
    :cond_7
    :goto_2
    iget-wide v5, v5, LV/Q;->d:J

    .line 102
    .line 103
    move-wide/from16 v18, v5

    .line 104
    .line 105
    :goto_3
    cmp-long v5, v18, v12

    .line 106
    .line 107
    if-eqz v5, :cond_8

    .line 108
    .line 109
    cmp-long v5, v3, v18

    .line 110
    .line 111
    if-ltz v5, :cond_8

    .line 112
    .line 113
    int-to-long v3, v9

    .line 114
    sub-long v3, v18, v3

    .line 115
    .line 116
    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    .line 117
    .line 118
    .line 119
    move-result-wide v1

    .line 120
    move-wide v12, v1

    .line 121
    goto :goto_4

    .line 122
    :cond_8
    move-wide v12, v3

    .line 123
    :goto_4
    new-instance v1, Ld0/O;

    .line 124
    .line 125
    const/16 v20, 0x0

    .line 126
    .line 127
    move-object v10, v1

    .line 128
    move-wide/from16 v14, p5

    .line 129
    .line 130
    move/from16 v21, v8

    .line 131
    .line 132
    invoke-direct/range {v10 .. v23}, Ld0/O;-><init>(Ln0/A;JJJJZZZZ)V

    .line 133
    .line 134
    .line 135
    return-object v1
.end method

.method public final g(LV/T;Ld0/O;)Ld0/O;
    .locals 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p2

    .line 6
    .line 7
    iget-object v3, v2, Ld0/O;->a:Ln0/A;

    .line 8
    .line 9
    invoke-virtual {v3}, Ln0/A;->b()Z

    .line 10
    .line 11
    .line 12
    move-result v4

    .line 13
    const/4 v5, -0x1

    .line 14
    iget v6, v3, Ln0/A;->e:I

    .line 15
    .line 16
    if-nez v4, :cond_0

    .line 17
    .line 18
    if-ne v6, v5, :cond_0

    .line 19
    .line 20
    const/4 v4, 0x1

    .line 21
    const/4 v12, 0x1

    .line 22
    goto :goto_0

    .line 23
    :cond_0
    const/4 v4, 0x0

    .line 24
    const/4 v12, 0x0

    .line 25
    :goto_0
    invoke-virtual {v0, v1, v3}, Ld0/P;->i(LV/T;Ln0/A;)Z

    .line 26
    .line 27
    .line 28
    move-result v13

    .line 29
    invoke-virtual {v0, v1, v3, v12}, Ld0/P;->h(LV/T;Ln0/A;Z)Z

    .line 30
    .line 31
    .line 32
    move-result v14

    .line 33
    iget-object v4, v3, Ln0/A;->a:Ljava/lang/Object;

    .line 34
    .line 35
    iget-object v7, v0, Ld0/P;->a:LV/Q;

    .line 36
    .line 37
    invoke-virtual {v1, v4, v7}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 38
    .line 39
    .line 40
    invoke-virtual {v3}, Ln0/A;->b()Z

    .line 41
    .line 42
    .line 43
    move-result v1

    .line 44
    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    .line 45
    .line 46
    .line 47
    .line 48
    .line 49
    if-nez v1, :cond_2

    .line 50
    .line 51
    if-ne v6, v5, :cond_1

    .line 52
    .line 53
    goto :goto_1

    .line 54
    :cond_1
    invoke-virtual {v7, v6}, LV/Q;->d(I)J

    .line 55
    .line 56
    .line 57
    const-wide/16 v10, 0x0

    .line 58
    .line 59
    goto :goto_2

    .line 60
    :cond_2
    :goto_1
    move-wide v10, v8

    .line 61
    :goto_2
    invoke-virtual {v3}, Ln0/A;->b()Z

    .line 62
    .line 63
    .line 64
    move-result v1

    .line 65
    iget v4, v3, Ln0/A;->b:I

    .line 66
    .line 67
    if-eqz v1, :cond_3

    .line 68
    .line 69
    iget v1, v3, Ln0/A;->c:I

    .line 70
    .line 71
    invoke-virtual {v7, v4, v1}, LV/Q;->a(II)J

    .line 72
    .line 73
    .line 74
    move-result-wide v8

    .line 75
    :goto_3
    move-wide v15, v8

    .line 76
    goto :goto_5

    .line 77
    :cond_3
    cmp-long v1, v10, v8

    .line 78
    .line 79
    if-eqz v1, :cond_5

    .line 80
    .line 81
    const-wide/high16 v8, -0x8000000000000000L

    .line 82
    .line 83
    cmp-long v1, v10, v8

    .line 84
    .line 85
    if-nez v1, :cond_4

    .line 86
    .line 87
    goto :goto_4

    .line 88
    :cond_4
    move-wide v15, v10

    .line 89
    goto :goto_5

    .line 90
    :cond_5
    :goto_4
    iget-wide v8, v7, LV/Q;->d:J

    .line 91
    .line 92
    goto :goto_3

    .line 93
    :goto_5
    invoke-virtual {v3}, Ln0/A;->b()Z

    .line 94
    .line 95
    .line 96
    move-result v1

    .line 97
    if-eqz v1, :cond_6

    .line 98
    .line 99
    invoke-virtual {v7, v4}, LV/Q;->g(I)Z

    .line 100
    .line 101
    .line 102
    goto :goto_6

    .line 103
    :cond_6
    if-eq v6, v5, :cond_7

    .line 104
    .line 105
    invoke-virtual {v7, v6}, LV/Q;->g(I)Z

    .line 106
    .line 107
    .line 108
    :cond_7
    :goto_6
    new-instance v17, Ld0/O;

    .line 109
    .line 110
    iget-wide v4, v2, Ld0/O;->b:J

    .line 111
    .line 112
    iget-wide v6, v2, Ld0/O;->c:J

    .line 113
    .line 114
    const/16 v18, 0x0

    .line 115
    .line 116
    move-object/from16 v1, v17

    .line 117
    .line 118
    move-object v2, v3

    .line 119
    move-wide v3, v4

    .line 120
    move-wide v5, v6

    .line 121
    move-wide v7, v10

    .line 122
    move-wide v9, v15

    .line 123
    move/from16 v11, v18

    .line 124
    .line 125
    invoke-direct/range {v1 .. v14}, Ld0/O;-><init>(Ln0/A;JJJJZZZZ)V

    .line 126
    .line 127
    .line 128
    return-object v17
.end method

.method public final h(LV/T;Ln0/A;Z)Z
    .locals 7

    .line 1
    iget-object p2, p2, Ln0/A;->a:Ljava/lang/Object;

    .line 2
    .line 3
    invoke-virtual {p1, p2}, LV/T;->b(Ljava/lang/Object;)I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    iget-object p2, p0, Ld0/P;->a:LV/Q;

    .line 8
    .line 9
    const/4 v6, 0x0

    .line 10
    invoke-virtual {p1, v1, p2, v6}, LV/T;->f(ILV/Q;Z)LV/Q;

    .line 11
    .line 12
    .line 13
    move-result-object p2

    .line 14
    iget p2, p2, LV/Q;->c:I

    .line 15
    .line 16
    const-wide/16 v2, 0x0

    .line 17
    .line 18
    iget-object v0, p0, Ld0/P;->b:LV/S;

    .line 19
    .line 20
    invoke-virtual {p1, p2, v0, v2, v3}, LV/T;->m(ILV/S;J)LV/S;

    .line 21
    .line 22
    .line 23
    move-result-object p2

    .line 24
    iget-boolean p2, p2, LV/S;->i:Z

    .line 25
    .line 26
    if-nez p2, :cond_0

    .line 27
    .line 28
    iget v4, p0, Ld0/P;->g:I

    .line 29
    .line 30
    iget-boolean v5, p0, Ld0/P;->h:Z

    .line 31
    .line 32
    iget-object v2, p0, Ld0/P;->a:LV/Q;

    .line 33
    .line 34
    iget-object v3, p0, Ld0/P;->b:LV/S;

    .line 35
    .line 36
    move-object v0, p1

    .line 37
    invoke-virtual/range {v0 .. v5}, LV/T;->d(ILV/Q;LV/S;IZ)I

    .line 38
    .line 39
    .line 40
    move-result p1

    .line 41
    const/4 p2, -0x1

    .line 42
    if-ne p1, p2, :cond_0

    .line 43
    .line 44
    if-eqz p3, :cond_0

    .line 45
    .line 46
    const/4 v6, 0x1

    .line 47
    :cond_0
    return v6
.end method

.method public final i(LV/T;Ln0/A;)Z
    .locals 6

    .line 1
    invoke-virtual {p2}, Ln0/A;->b()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    const/4 v2, 0x1

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    iget v0, p2, Ln0/A;->e:I

    .line 10
    .line 11
    const/4 v3, -0x1

    .line 12
    if-ne v0, v3, :cond_0

    .line 13
    .line 14
    const/4 v0, 0x1

    .line 15
    goto :goto_0

    .line 16
    :cond_0
    const/4 v0, 0x0

    .line 17
    :goto_0
    if-nez v0, :cond_1

    .line 18
    .line 19
    return v1

    .line 20
    :cond_1
    iget-object p2, p2, Ln0/A;->a:Ljava/lang/Object;

    .line 21
    .line 22
    iget-object v0, p0, Ld0/P;->a:LV/Q;

    .line 23
    .line 24
    invoke-virtual {p1, p2, v0}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    iget v0, v0, LV/Q;->c:I

    .line 29
    .line 30
    invoke-virtual {p1, p2}, LV/T;->b(Ljava/lang/Object;)I

    .line 31
    .line 32
    .line 33
    move-result p2

    .line 34
    const-wide/16 v3, 0x0

    .line 35
    .line 36
    iget-object v5, p0, Ld0/P;->b:LV/S;

    .line 37
    .line 38
    invoke-virtual {p1, v0, v5, v3, v4}, LV/T;->m(ILV/S;J)LV/S;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    iget p1, p1, LV/S;->o:I

    .line 43
    .line 44
    if-ne p1, p2, :cond_2

    .line 45
    .line 46
    const/4 v1, 0x1

    .line 47
    :cond_2
    return v1
.end method

.method public final j()V
    .locals 3

    .line 1
    iget-object v0, p0, Ld0/P;->l:Ld0/N;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0}, Ld0/N;->h()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    return-void

    .line 12
    :cond_0
    const/4 v0, 0x0

    .line 13
    iput-object v0, p0, Ld0/P;->l:Ld0/N;

    .line 14
    .line 15
    const/4 v0, 0x0

    .line 16
    :goto_0
    iget-object v1, p0, Ld0/P;->p:Ljava/util/ArrayList;

    .line 17
    .line 18
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 19
    .line 20
    .line 21
    move-result v1

    .line 22
    if-ge v0, v1, :cond_2

    .line 23
    .line 24
    iget-object v1, p0, Ld0/P;->p:Ljava/util/ArrayList;

    .line 25
    .line 26
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    check-cast v1, Ld0/N;

    .line 31
    .line 32
    invoke-virtual {v1}, Ld0/N;->h()Z

    .line 33
    .line 34
    .line 35
    move-result v2

    .line 36
    if-nez v2, :cond_1

    .line 37
    .line 38
    iput-object v1, p0, Ld0/P;->l:Ld0/N;

    .line 39
    .line 40
    goto :goto_1

    .line 41
    :cond_1
    add-int/lit8 v0, v0, 0x1

    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_2
    :goto_1
    return-void
.end method

.method public final k()V
    .locals 4

    .line 1
    invoke-static {}, LG1/G;->h()LG1/D;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v1, p0, Ld0/P;->i:Ld0/N;

    .line 6
    .line 7
    :goto_0
    if-eqz v1, :cond_0

    .line 8
    .line 9
    iget-object v2, v1, Ld0/N;->g:Ld0/O;

    .line 10
    .line 11
    iget-object v2, v2, Ld0/O;->a:Ln0/A;

    .line 12
    .line 13
    invoke-virtual {v0, v2}, LG1/A;->a(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    iget-object v1, v1, Ld0/N;->m:Ld0/N;

    .line 17
    .line 18
    goto :goto_0

    .line 19
    :cond_0
    iget-object v1, p0, Ld0/P;->j:Ld0/N;

    .line 20
    .line 21
    if-nez v1, :cond_1

    .line 22
    .line 23
    const/4 v1, 0x0

    .line 24
    goto :goto_1

    .line 25
    :cond_1
    iget-object v1, v1, Ld0/N;->g:Ld0/O;

    .line 26
    .line 27
    iget-object v1, v1, Ld0/O;->a:Ln0/A;

    .line 28
    .line 29
    :goto_1
    new-instance v2, LM/m;

    .line 30
    .line 31
    const/4 v3, 0x1

    .line 32
    invoke-direct {v2, p0, v0, v1, v3}, LM/m;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 33
    .line 34
    .line 35
    iget-object v0, p0, Ld0/P;->d:LY/u;

    .line 36
    .line 37
    invoke-virtual {v0, v2}, LY/u;->c(Ljava/lang/Runnable;)Z

    .line 38
    .line 39
    .line 40
    return-void
.end method

.method public final l(Ld0/N;)Z
    .locals 3

    .line 1
    invoke-static {p1}, LY/l;->j(Ljava/lang/Object;)V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Ld0/P;->k:Ld0/N;

    .line 5
    .line 6
    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    const/4 v1, 0x0

    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    return v1

    .line 14
    :cond_0
    iput-object p1, p0, Ld0/P;->k:Ld0/N;

    .line 15
    .line 16
    :goto_0
    iget-object p1, p1, Ld0/N;->m:Ld0/N;

    .line 17
    .line 18
    if-eqz p1, :cond_2

    .line 19
    .line 20
    iget-object v0, p0, Ld0/P;->j:Ld0/N;

    .line 21
    .line 22
    const/4 v2, 0x1

    .line 23
    if-ne p1, v0, :cond_1

    .line 24
    .line 25
    iget-object v0, p0, Ld0/P;->i:Ld0/N;

    .line 26
    .line 27
    iput-object v0, p0, Ld0/P;->j:Ld0/N;

    .line 28
    .line 29
    const/4 v1, 0x1

    .line 30
    :cond_1
    invoke-virtual {p1}, Ld0/N;->i()V

    .line 31
    .line 32
    .line 33
    iget v0, p0, Ld0/P;->m:I

    .line 34
    .line 35
    sub-int/2addr v0, v2

    .line 36
    iput v0, p0, Ld0/P;->m:I

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_2
    iget-object p1, p0, Ld0/P;->k:Ld0/N;

    .line 40
    .line 41
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 42
    .line 43
    .line 44
    iget-object v0, p1, Ld0/N;->m:Ld0/N;

    .line 45
    .line 46
    if-nez v0, :cond_3

    .line 47
    .line 48
    goto :goto_1

    .line 49
    :cond_3
    invoke-virtual {p1}, Ld0/N;->b()V

    .line 50
    .line 51
    .line 52
    const/4 v0, 0x0

    .line 53
    iput-object v0, p1, Ld0/N;->m:Ld0/N;

    .line 54
    .line 55
    invoke-virtual {p1}, Ld0/N;->c()V

    .line 56
    .line 57
    .line 58
    :goto_1
    invoke-virtual {p0}, Ld0/P;->k()V

    .line 59
    .line 60
    .line 61
    return v1
.end method

.method public final n(LV/T;Ljava/lang/Object;J)Ln0/A;
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p2

    .line 6
    .line 7
    iget-object v3, v0, Ld0/P;->a:LV/Q;

    .line 8
    .line 9
    invoke-virtual {v1, v2, v3}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 10
    .line 11
    .line 12
    move-result-object v4

    .line 13
    iget v4, v4, LV/Q;->c:I

    .line 14
    .line 15
    iget-object v5, v0, Ld0/P;->n:Ljava/lang/Object;

    .line 16
    .line 17
    const/4 v6, -0x1

    .line 18
    const/4 v7, 0x0

    .line 19
    if-eqz v5, :cond_1

    .line 20
    .line 21
    invoke-virtual {v1, v5}, LV/T;->b(Ljava/lang/Object;)I

    .line 22
    .line 23
    .line 24
    move-result v5

    .line 25
    if-eq v5, v6, :cond_1

    .line 26
    .line 27
    invoke-virtual {v1, v5, v3, v7}, LV/T;->f(ILV/Q;Z)LV/Q;

    .line 28
    .line 29
    .line 30
    move-result-object v5

    .line 31
    iget v5, v5, LV/Q;->c:I

    .line 32
    .line 33
    if-ne v5, v4, :cond_1

    .line 34
    .line 35
    iget-wide v4, v0, Ld0/P;->o:J

    .line 36
    .line 37
    :cond_0
    :goto_0
    move-wide v8, v4

    .line 38
    goto :goto_3

    .line 39
    :cond_1
    iget-object v5, v0, Ld0/P;->i:Ld0/N;

    .line 40
    .line 41
    :goto_1
    if-eqz v5, :cond_3

    .line 42
    .line 43
    iget-object v8, v5, Ld0/N;->b:Ljava/lang/Object;

    .line 44
    .line 45
    invoke-virtual {v8, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 46
    .line 47
    .line 48
    move-result v8

    .line 49
    if-eqz v8, :cond_2

    .line 50
    .line 51
    iget-object v4, v5, Ld0/N;->g:Ld0/O;

    .line 52
    .line 53
    iget-object v4, v4, Ld0/O;->a:Ln0/A;

    .line 54
    .line 55
    iget-wide v4, v4, Ln0/A;->d:J

    .line 56
    .line 57
    goto :goto_0

    .line 58
    :cond_2
    iget-object v5, v5, Ld0/N;->m:Ld0/N;

    .line 59
    .line 60
    goto :goto_1

    .line 61
    :cond_3
    iget-object v5, v0, Ld0/P;->i:Ld0/N;

    .line 62
    .line 63
    :goto_2
    if-eqz v5, :cond_5

    .line 64
    .line 65
    iget-object v8, v5, Ld0/N;->b:Ljava/lang/Object;

    .line 66
    .line 67
    invoke-virtual {v1, v8}, LV/T;->b(Ljava/lang/Object;)I

    .line 68
    .line 69
    .line 70
    move-result v8

    .line 71
    if-eq v8, v6, :cond_4

    .line 72
    .line 73
    invoke-virtual {v1, v8, v3, v7}, LV/T;->f(ILV/Q;Z)LV/Q;

    .line 74
    .line 75
    .line 76
    move-result-object v8

    .line 77
    iget v8, v8, LV/Q;->c:I

    .line 78
    .line 79
    if-ne v8, v4, :cond_4

    .line 80
    .line 81
    iget-object v4, v5, Ld0/N;->g:Ld0/O;

    .line 82
    .line 83
    iget-object v4, v4, Ld0/O;->a:Ln0/A;

    .line 84
    .line 85
    iget-wide v4, v4, Ln0/A;->d:J

    .line 86
    .line 87
    goto :goto_0

    .line 88
    :cond_4
    iget-object v5, v5, Ld0/N;->m:Ld0/N;

    .line 89
    .line 90
    goto :goto_2

    .line 91
    :cond_5
    invoke-virtual {v0, v2}, Ld0/P;->o(Ljava/lang/Object;)J

    .line 92
    .line 93
    .line 94
    move-result-wide v4

    .line 95
    const-wide/16 v8, -0x1

    .line 96
    .line 97
    cmp-long v10, v4, v8

    .line 98
    .line 99
    if-eqz v10, :cond_6

    .line 100
    .line 101
    goto :goto_0

    .line 102
    :cond_6
    iget-wide v4, v0, Ld0/P;->f:J

    .line 103
    .line 104
    const-wide/16 v8, 0x1

    .line 105
    .line 106
    add-long/2addr v8, v4

    .line 107
    iput-wide v8, v0, Ld0/P;->f:J

    .line 108
    .line 109
    iget-object v8, v0, Ld0/P;->i:Ld0/N;

    .line 110
    .line 111
    if-nez v8, :cond_0

    .line 112
    .line 113
    iput-object v2, v0, Ld0/P;->n:Ljava/lang/Object;

    .line 114
    .line 115
    iput-wide v4, v0, Ld0/P;->o:J

    .line 116
    .line 117
    goto :goto_0

    .line 118
    :goto_3
    invoke-virtual {v1, v2, v3}, LV/T;->g(Ljava/lang/Object;LV/Q;)LV/Q;

    .line 119
    .line 120
    .line 121
    iget v4, v3, LV/Q;->c:I

    .line 122
    .line 123
    iget-object v5, v0, Ld0/P;->b:LV/S;

    .line 124
    .line 125
    invoke-virtual {v1, v4, v5}, LV/T;->n(ILV/S;)V

    .line 126
    .line 127
    .line 128
    invoke-virtual/range {p1 .. p2}, LV/T;->b(Ljava/lang/Object;)I

    .line 129
    .line 130
    .line 131
    move-result v4

    .line 132
    const/4 v10, 0x0

    .line 133
    :goto_4
    iget v11, v5, LV/S;->n:I

    .line 134
    .line 135
    if-lt v4, v11, :cond_a

    .line 136
    .line 137
    const/4 v11, 0x1

    .line 138
    invoke-virtual {v1, v4, v3, v11}, LV/T;->f(ILV/Q;Z)LV/Q;

    .line 139
    .line 140
    .line 141
    iget-object v12, v3, LV/Q;->g:LV/b;

    .line 142
    .line 143
    iget v12, v12, LV/b;->a:I

    .line 144
    .line 145
    if-lez v12, :cond_7

    .line 146
    .line 147
    goto :goto_5

    .line 148
    :cond_7
    const/4 v11, 0x0

    .line 149
    :goto_5
    or-int/2addr v10, v11

    .line 150
    iget-wide v12, v3, LV/Q;->d:J

    .line 151
    .line 152
    invoke-virtual {v3, v12, v13}, LV/Q;->c(J)I

    .line 153
    .line 154
    .line 155
    move-result v12

    .line 156
    if-eq v12, v6, :cond_8

    .line 157
    .line 158
    iget-object v2, v3, LV/Q;->b:Ljava/lang/Object;

    .line 159
    .line 160
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 161
    .line 162
    .line 163
    :cond_8
    if-eqz v10, :cond_9

    .line 164
    .line 165
    if-eqz v11, :cond_a

    .line 166
    .line 167
    iget-wide v11, v3, LV/Q;->d:J

    .line 168
    .line 169
    const-wide/16 v13, 0x0

    .line 170
    .line 171
    cmp-long v15, v11, v13

    .line 172
    .line 173
    if-eqz v15, :cond_9

    .line 174
    .line 175
    goto :goto_6

    .line 176
    :cond_9
    add-int/lit8 v4, v4, -0x1

    .line 177
    .line 178
    goto :goto_4

    .line 179
    :cond_a
    :goto_6
    iget-object v7, v0, Ld0/P;->b:LV/S;

    .line 180
    .line 181
    iget-object v10, v0, Ld0/P;->a:LV/Q;

    .line 182
    .line 183
    move-object/from16 v1, p1

    .line 184
    .line 185
    move-wide/from16 v3, p3

    .line 186
    .line 187
    move-wide v5, v8

    .line 188
    move-object v8, v10

    .line 189
    invoke-static/range {v1 .. v8}, Ld0/P;->m(LV/T;Ljava/lang/Object;JJLV/S;LV/Q;)Ln0/A;

    .line 190
    .line 191
    .line 192
    move-result-object v1

    .line 193
    return-object v1
.end method

.method public final o(Ljava/lang/Object;)J
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    :goto_0
    iget-object v1, p0, Ld0/P;->p:Ljava/util/ArrayList;

    .line 3
    .line 4
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 5
    .line 6
    .line 7
    move-result v1

    .line 8
    if-ge v0, v1, :cond_1

    .line 9
    .line 10
    iget-object v1, p0, Ld0/P;->p:Ljava/util/ArrayList;

    .line 11
    .line 12
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    check-cast v1, Ld0/N;

    .line 17
    .line 18
    iget-object v2, v1, Ld0/N;->b:Ljava/lang/Object;

    .line 19
    .line 20
    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 21
    .line 22
    .line 23
    move-result v2

    .line 24
    if-eqz v2, :cond_0

    .line 25
    .line 26
    iget-object p1, v1, Ld0/N;->g:Ld0/O;

    .line 27
    .line 28
    iget-object p1, p1, Ld0/O;->a:Ln0/A;

    .line 29
    .line 30
    iget-wide v0, p1, Ln0/A;->d:J

    .line 31
    .line 32
    return-wide v0

    .line 33
    :cond_0
    add-int/lit8 v0, v0, 0x1

    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_1
    const-wide/16 v0, -0x1

    .line 37
    .line 38
    return-wide v0
.end method

.method public final p(LV/T;)Z
    .locals 8

    .line 1
    iget-object v0, p0, Ld0/P;->i:Ld0/N;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    return v1

    .line 7
    :cond_0
    iget-object v2, v0, Ld0/N;->b:Ljava/lang/Object;

    .line 8
    .line 9
    invoke-virtual {p1, v2}, LV/T;->b(Ljava/lang/Object;)I

    .line 10
    .line 11
    .line 12
    move-result v2

    .line 13
    move v3, v2

    .line 14
    :goto_0
    iget v6, p0, Ld0/P;->g:I

    .line 15
    .line 16
    iget-boolean v7, p0, Ld0/P;->h:Z

    .line 17
    .line 18
    iget-object v4, p0, Ld0/P;->a:LV/Q;

    .line 19
    .line 20
    iget-object v5, p0, Ld0/P;->b:LV/S;

    .line 21
    .line 22
    move-object v2, p1

    .line 23
    invoke-virtual/range {v2 .. v7}, LV/T;->d(ILV/Q;LV/S;IZ)I

    .line 24
    .line 25
    .line 26
    move-result v3

    .line 27
    :goto_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 28
    .line 29
    .line 30
    iget-object v2, v0, Ld0/N;->m:Ld0/N;

    .line 31
    .line 32
    if-eqz v2, :cond_1

    .line 33
    .line 34
    iget-object v4, v0, Ld0/N;->g:Ld0/O;

    .line 35
    .line 36
    iget-boolean v4, v4, Ld0/O;->g:Z

    .line 37
    .line 38
    if-nez v4, :cond_1

    .line 39
    .line 40
    move-object v0, v2

    .line 41
    goto :goto_1

    .line 42
    :cond_1
    const/4 v4, -0x1

    .line 43
    if-eq v3, v4, :cond_4

    .line 44
    .line 45
    if-nez v2, :cond_2

    .line 46
    .line 47
    goto :goto_2

    .line 48
    :cond_2
    iget-object v4, v2, Ld0/N;->b:Ljava/lang/Object;

    .line 49
    .line 50
    invoke-virtual {p1, v4}, LV/T;->b(Ljava/lang/Object;)I

    .line 51
    .line 52
    .line 53
    move-result v4

    .line 54
    if-eq v4, v3, :cond_3

    .line 55
    .line 56
    goto :goto_2

    .line 57
    :cond_3
    move-object v0, v2

    .line 58
    goto :goto_0

    .line 59
    :cond_4
    :goto_2
    invoke-virtual {p0, v0}, Ld0/P;->l(Ld0/N;)Z

    .line 60
    .line 61
    .line 62
    move-result v2

    .line 63
    iget-object v3, v0, Ld0/N;->g:Ld0/O;

    .line 64
    .line 65
    invoke-virtual {p0, p1, v3}, Ld0/P;->g(LV/T;Ld0/O;)Ld0/O;

    .line 66
    .line 67
    .line 68
    move-result-object p1

    .line 69
    iput-object p1, v0, Ld0/N;->g:Ld0/O;

    .line 70
    .line 71
    xor-int/lit8 p1, v2, 0x1

    .line 72
    .line 73
    return p1
.end method

.method public final q(LV/T;JJ)Z
    .locals 15

    .line 1
    move-object v0, p0

    .line 2
    move-object/from16 v1, p1

    .line 3
    .line 4
    iget-object v2, v0, Ld0/P;->i:Ld0/N;

    .line 5
    .line 6
    const/4 v3, 0x0

    .line 7
    :goto_0
    const/4 v4, 0x1

    .line 8
    if-eqz v2, :cond_9

    .line 9
    .line 10
    iget-object v5, v2, Ld0/N;->g:Ld0/O;

    .line 11
    .line 12
    if-nez v3, :cond_0

    .line 13
    .line 14
    invoke-virtual {p0, v1, v5}, Ld0/P;->g(LV/T;Ld0/O;)Ld0/O;

    .line 15
    .line 16
    .line 17
    move-result-object v3

    .line 18
    move-wide/from16 v6, p2

    .line 19
    .line 20
    goto :goto_1

    .line 21
    :cond_0
    move-wide/from16 v6, p2

    .line 22
    .line 23
    invoke-virtual {p0, v1, v3, v6, v7}, Ld0/P;->c(LV/T;Ld0/N;J)Ld0/O;

    .line 24
    .line 25
    .line 26
    move-result-object v8

    .line 27
    if-nez v8, :cond_1

    .line 28
    .line 29
    invoke-virtual {p0, v3}, Ld0/P;->l(Ld0/N;)Z

    .line 30
    .line 31
    .line 32
    move-result v1

    .line 33
    xor-int/2addr v1, v4

    .line 34
    return v1

    .line 35
    :cond_1
    iget-wide v9, v5, Ld0/O;->b:J

    .line 36
    .line 37
    iget-wide v11, v8, Ld0/O;->b:J

    .line 38
    .line 39
    cmp-long v13, v9, v11

    .line 40
    .line 41
    if-nez v13, :cond_8

    .line 42
    .line 43
    iget-object v9, v5, Ld0/O;->a:Ln0/A;

    .line 44
    .line 45
    iget-object v10, v8, Ld0/O;->a:Ln0/A;

    .line 46
    .line 47
    invoke-virtual {v9, v10}, Ln0/A;->equals(Ljava/lang/Object;)Z

    .line 48
    .line 49
    .line 50
    move-result v9

    .line 51
    if-eqz v9, :cond_8

    .line 52
    .line 53
    move-object v3, v8

    .line 54
    :goto_1
    iget-wide v8, v5, Ld0/O;->c:J

    .line 55
    .line 56
    invoke-virtual {v3, v8, v9}, Ld0/O;->a(J)Ld0/O;

    .line 57
    .line 58
    .line 59
    move-result-object v8

    .line 60
    iput-object v8, v2, Ld0/N;->g:Ld0/O;

    .line 61
    .line 62
    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    .line 63
    .line 64
    .line 65
    .line 66
    .line 67
    iget-wide v10, v5, Ld0/O;->e:J

    .line 68
    .line 69
    cmp-long v5, v10, v8

    .line 70
    .line 71
    if-eqz v5, :cond_7

    .line 72
    .line 73
    iget-wide v12, v3, Ld0/O;->e:J

    .line 74
    .line 75
    cmp-long v3, v10, v12

    .line 76
    .line 77
    if-nez v3, :cond_2

    .line 78
    .line 79
    goto :goto_5

    .line 80
    :cond_2
    invoke-virtual {v2}, Ld0/N;->k()V

    .line 81
    .line 82
    .line 83
    cmp-long v1, v12, v8

    .line 84
    .line 85
    if-nez v1, :cond_3

    .line 86
    .line 87
    const-wide v5, 0x7fffffffffffffffL

    .line 88
    .line 89
    .line 90
    .line 91
    .line 92
    goto :goto_2

    .line 93
    :cond_3
    iget-wide v5, v2, Ld0/N;->p:J

    .line 94
    .line 95
    add-long/2addr v5, v12

    .line 96
    :goto_2
    iget-object v1, v0, Ld0/P;->j:Ld0/N;

    .line 97
    .line 98
    const/4 v3, 0x0

    .line 99
    if-ne v2, v1, :cond_5

    .line 100
    .line 101
    iget-object v1, v2, Ld0/N;->g:Ld0/O;

    .line 102
    .line 103
    iget-boolean v1, v1, Ld0/O;->f:Z

    .line 104
    .line 105
    if-nez v1, :cond_5

    .line 106
    .line 107
    const-wide/high16 v7, -0x8000000000000000L

    .line 108
    .line 109
    cmp-long v1, p4, v7

    .line 110
    .line 111
    if-eqz v1, :cond_4

    .line 112
    .line 113
    cmp-long v1, p4, v5

    .line 114
    .line 115
    if-ltz v1, :cond_5

    .line 116
    .line 117
    :cond_4
    const/4 v1, 0x1

    .line 118
    goto :goto_3

    .line 119
    :cond_5
    const/4 v1, 0x0

    .line 120
    :goto_3
    invoke-virtual {p0, v2}, Ld0/P;->l(Ld0/N;)Z

    .line 121
    .line 122
    .line 123
    move-result v2

    .line 124
    if-nez v2, :cond_6

    .line 125
    .line 126
    if-nez v1, :cond_6

    .line 127
    .line 128
    goto :goto_4

    .line 129
    :cond_6
    const/4 v4, 0x0

    .line 130
    :goto_4
    return v4

    .line 131
    :cond_7
    :goto_5
    iget-object v3, v2, Ld0/N;->m:Ld0/N;

    .line 132
    .line 133
    move-object v14, v3

    .line 134
    move-object v3, v2

    .line 135
    move-object v2, v14

    .line 136
    goto/16 :goto_0

    .line 137
    .line 138
    :cond_8
    invoke-virtual {p0, v3}, Ld0/P;->l(Ld0/N;)Z

    .line 139
    .line 140
    .line 141
    move-result v1

    .line 142
    xor-int/2addr v1, v4

    .line 143
    return v1

    .line 144
    :cond_9
    return v4
.end method
