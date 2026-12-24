.class public final LA0/c;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lv0/d;

.field public final b:Lv0/h;

.field public c:Lv0/e;

.field public final d:I


# direct methods
.method public constructor <init>(Lv0/f;Lv0/h;JJJJJI)V
    .locals 14

    .line 1
    move-object v0, p0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    .line 4
    .line 5
    move-object/from16 v1, p2

    .line 6
    .line 7
    iput-object v1, v0, LA0/c;->b:Lv0/h;

    .line 8
    .line 9
    move/from16 v1, p13

    .line 10
    .line 11
    iput v1, v0, LA0/c;->d:I

    .line 12
    .line 13
    new-instance v13, Lv0/d;

    .line 14
    .line 15
    move-object v1, v13

    .line 16
    move-object v2, p1

    .line 17
    move-wide/from16 v3, p3

    .line 18
    .line 19
    move-wide/from16 v5, p5

    .line 20
    .line 21
    move-wide/from16 v7, p7

    .line 22
    .line 23
    move-wide/from16 v9, p9

    .line 24
    .line 25
    move-wide/from16 v11, p11

    .line 26
    .line 27
    invoke-direct/range {v1 .. v12}, Lv0/d;-><init>(Lv0/f;JJJJJ)V

    .line 28
    .line 29
    .line 30
    iput-object v13, v0, LA0/c;->a:Lv0/d;

    .line 31
    .line 32
    return-void
.end method

.method public static a([BI)I
    .locals 2

    .line 1
    aget-byte v0, p0, p1

    .line 2
    .line 3
    and-int/lit16 v0, v0, 0xff

    .line 4
    .line 5
    shl-int/lit8 v0, v0, 0x18

    .line 6
    .line 7
    add-int/lit8 v1, p1, 0x1

    .line 8
    .line 9
    aget-byte v1, p0, v1

    .line 10
    .line 11
    and-int/lit16 v1, v1, 0xff

    .line 12
    .line 13
    shl-int/lit8 v1, v1, 0x10

    .line 14
    .line 15
    or-int/2addr v0, v1

    .line 16
    add-int/lit8 v1, p1, 0x2

    .line 17
    .line 18
    aget-byte v1, p0, v1

    .line 19
    .line 20
    and-int/lit16 v1, v1, 0xff

    .line 21
    .line 22
    shl-int/lit8 v1, v1, 0x8

    .line 23
    .line 24
    or-int/2addr v0, v1

    .line 25
    add-int/lit8 p1, p1, 0x3

    .line 26
    .line 27
    aget-byte p0, p0, p1

    .line 28
    .line 29
    and-int/lit16 p0, p0, 0xff

    .line 30
    .line 31
    or-int/2addr p0, v0

    .line 32
    return p0
.end method

.method public static c(Lv0/k;JLV/r;)I
    .locals 2

    .line 1
    iget-wide v0, p0, Lv0/k;->j:J

    .line 2
    .line 3
    cmp-long p0, p1, v0

    .line 4
    .line 5
    if-nez p0, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x0

    .line 8
    return p0

    .line 9
    :cond_0
    iput-wide p1, p3, LV/r;->a:J

    .line 10
    .line 11
    const/4 p0, 0x1

    .line 12
    return p0
.end method


# virtual methods
.method public final b(Lv0/k;LV/r;)I
    .locals 27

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
    :goto_0
    iget-object v3, v0, LA0/c;->c:Lv0/e;

    .line 8
    .line 9
    invoke-static {v3}, LY/l;->j(Ljava/lang/Object;)V

    .line 10
    .line 11
    .line 12
    iget-wide v4, v3, Lv0/e;->f:J

    .line 13
    .line 14
    iget-wide v6, v3, Lv0/e;->g:J

    .line 15
    .line 16
    iget-wide v8, v3, Lv0/e;->h:J

    .line 17
    .line 18
    sub-long/2addr v6, v4

    .line 19
    iget v10, v0, LA0/c;->d:I

    .line 20
    .line 21
    int-to-long v10, v10

    .line 22
    const/4 v12, 0x0

    .line 23
    iget-object v13, v0, LA0/c;->b:Lv0/h;

    .line 24
    .line 25
    cmp-long v14, v6, v10

    .line 26
    .line 27
    if-gtz v14, :cond_0

    .line 28
    .line 29
    iput-object v12, v0, LA0/c;->c:Lv0/e;

    .line 30
    .line 31
    invoke-interface {v13}, Lv0/h;->u()V

    .line 32
    .line 33
    .line 34
    invoke-static {v1, v4, v5, v2}, LA0/c;->c(Lv0/k;JLV/r;)I

    .line 35
    .line 36
    .line 37
    move-result v1

    .line 38
    return v1

    .line 39
    :cond_0
    iget-wide v4, v1, Lv0/k;->j:J

    .line 40
    .line 41
    sub-long v4, v8, v4

    .line 42
    .line 43
    const-wide/16 v6, 0x0

    .line 44
    .line 45
    cmp-long v10, v4, v6

    .line 46
    .line 47
    if-ltz v10, :cond_6

    .line 48
    .line 49
    const-wide/32 v10, 0x40000

    .line 50
    .line 51
    .line 52
    cmp-long v14, v4, v10

    .line 53
    .line 54
    if-gtz v14, :cond_6

    .line 55
    .line 56
    long-to-int v5, v4

    .line 57
    invoke-virtual {v1, v5}, Lv0/k;->b(I)V

    .line 58
    .line 59
    .line 60
    const/4 v4, 0x0

    .line 61
    iput v4, v1, Lv0/k;->l:I

    .line 62
    .line 63
    iget-wide v4, v3, Lv0/e;->b:J

    .line 64
    .line 65
    invoke-interface {v13, v1, v4, v5}, Lv0/h;->q(Lv0/k;J)Lv0/g;

    .line 66
    .line 67
    .line 68
    move-result-object v4

    .line 69
    const/4 v5, -0x3

    .line 70
    iget v14, v4, Lv0/g;->a:I

    .line 71
    .line 72
    if-eq v14, v5, :cond_5

    .line 73
    .line 74
    const/4 v5, -0x2

    .line 75
    iget-wide v8, v4, Lv0/g;->b:J

    .line 76
    .line 77
    move-object/from16 v16, v13

    .line 78
    .line 79
    iget-wide v12, v4, Lv0/g;->c:J

    .line 80
    .line 81
    if-eq v14, v5, :cond_4

    .line 82
    .line 83
    const/4 v4, -0x1

    .line 84
    if-eq v14, v4, :cond_3

    .line 85
    .line 86
    if-nez v14, :cond_2

    .line 87
    .line 88
    iget-wide v3, v1, Lv0/k;->j:J

    .line 89
    .line 90
    sub-long v3, v12, v3

    .line 91
    .line 92
    cmp-long v5, v3, v6

    .line 93
    .line 94
    if-ltz v5, :cond_1

    .line 95
    .line 96
    cmp-long v5, v3, v10

    .line 97
    .line 98
    if-gtz v5, :cond_1

    .line 99
    .line 100
    long-to-int v4, v3

    .line 101
    invoke-virtual {v1, v4}, Lv0/k;->b(I)V

    .line 102
    .line 103
    .line 104
    :cond_1
    const/4 v3, 0x0

    .line 105
    iput-object v3, v0, LA0/c;->c:Lv0/e;

    .line 106
    .line 107
    invoke-interface/range {v16 .. v16}, Lv0/h;->u()V

    .line 108
    .line 109
    .line 110
    invoke-static {v1, v12, v13, v2}, LA0/c;->c(Lv0/k;JLV/r;)I

    .line 111
    .line 112
    .line 113
    move-result v1

    .line 114
    return v1

    .line 115
    :cond_2
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 116
    .line 117
    const-string v2, "Invalid case"

    .line 118
    .line 119
    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 120
    .line 121
    .line 122
    throw v1

    .line 123
    :cond_3
    iput-wide v8, v3, Lv0/e;->e:J

    .line 124
    .line 125
    iput-wide v12, v3, Lv0/e;->g:J

    .line 126
    .line 127
    iget-wide v4, v3, Lv0/e;->d:J

    .line 128
    .line 129
    iget-wide v6, v3, Lv0/e;->f:J

    .line 130
    .line 131
    iget-wide v10, v3, Lv0/e;->c:J

    .line 132
    .line 133
    iget-wide v14, v3, Lv0/e;->b:J

    .line 134
    .line 135
    move-wide v15, v14

    .line 136
    move-wide/from16 v17, v4

    .line 137
    .line 138
    move-wide/from16 v19, v8

    .line 139
    .line 140
    move-wide/from16 v21, v6

    .line 141
    .line 142
    move-wide/from16 v23, v12

    .line 143
    .line 144
    move-wide/from16 v25, v10

    .line 145
    .line 146
    invoke-static/range {v15 .. v26}, Lv0/e;->a(JJJJJJ)J

    .line 147
    .line 148
    .line 149
    move-result-wide v4

    .line 150
    iput-wide v4, v3, Lv0/e;->h:J

    .line 151
    .line 152
    goto/16 :goto_0

    .line 153
    .line 154
    :cond_4
    iput-wide v8, v3, Lv0/e;->d:J

    .line 155
    .line 156
    iput-wide v12, v3, Lv0/e;->f:J

    .line 157
    .line 158
    iget-wide v4, v3, Lv0/e;->e:J

    .line 159
    .line 160
    iget-wide v6, v3, Lv0/e;->g:J

    .line 161
    .line 162
    iget-wide v10, v3, Lv0/e;->c:J

    .line 163
    .line 164
    iget-wide v14, v3, Lv0/e;->b:J

    .line 165
    .line 166
    move-wide v15, v14

    .line 167
    move-wide/from16 v17, v8

    .line 168
    .line 169
    move-wide/from16 v19, v4

    .line 170
    .line 171
    move-wide/from16 v21, v12

    .line 172
    .line 173
    move-wide/from16 v23, v6

    .line 174
    .line 175
    move-wide/from16 v25, v10

    .line 176
    .line 177
    invoke-static/range {v15 .. v26}, Lv0/e;->a(JJJJJJ)J

    .line 178
    .line 179
    .line 180
    move-result-wide v4

    .line 181
    iput-wide v4, v3, Lv0/e;->h:J

    .line 182
    .line 183
    goto/16 :goto_0

    .line 184
    .line 185
    :cond_5
    move-object v3, v12

    .line 186
    move-object/from16 v16, v13

    .line 187
    .line 188
    iput-object v3, v0, LA0/c;->c:Lv0/e;

    .line 189
    .line 190
    invoke-interface/range {v16 .. v16}, Lv0/h;->u()V

    .line 191
    .line 192
    .line 193
    invoke-static {v1, v8, v9, v2}, LA0/c;->c(Lv0/k;JLV/r;)I

    .line 194
    .line 195
    .line 196
    move-result v1

    .line 197
    return v1

    .line 198
    :cond_6
    invoke-static {v1, v8, v9, v2}, LA0/c;->c(Lv0/k;JLV/r;)I

    .line 199
    .line 200
    .line 201
    move-result v1

    .line 202
    return v1
.end method

.method public final d(J)V
    .locals 15

    .line 1
    move-object v0, p0

    .line 2
    move-wide/from16 v2, p1

    .line 3
    .line 4
    iget-object v1, v0, LA0/c;->c:Lv0/e;

    .line 5
    .line 6
    if-eqz v1, :cond_0

    .line 7
    .line 8
    iget-wide v4, v1, Lv0/e;->a:J

    .line 9
    .line 10
    cmp-long v1, v4, v2

    .line 11
    .line 12
    if-nez v1, :cond_0

    .line 13
    .line 14
    return-void

    .line 15
    :cond_0
    new-instance v14, Lv0/e;

    .line 16
    .line 17
    iget-object v1, v0, LA0/c;->a:Lv0/d;

    .line 18
    .line 19
    iget-object v4, v1, Lv0/d;->a:Lv0/f;

    .line 20
    .line 21
    invoke-interface {v4, v2, v3}, Lv0/f;->f(J)J

    .line 22
    .line 23
    .line 24
    move-result-wide v4

    .line 25
    iget-wide v10, v1, Lv0/d;->e:J

    .line 26
    .line 27
    iget-wide v12, v1, Lv0/d;->f:J

    .line 28
    .line 29
    iget-wide v6, v1, Lv0/d;->c:J

    .line 30
    .line 31
    iget-wide v8, v1, Lv0/d;->d:J

    .line 32
    .line 33
    move-object v1, v14

    .line 34
    move-wide/from16 v2, p1

    .line 35
    .line 36
    invoke-direct/range {v1 .. v13}, Lv0/e;-><init>(JJJJJJ)V

    .line 37
    .line 38
    .line 39
    iput-object v14, v0, LA0/c;->c:Lv0/e;

    .line 40
    .line 41
    return-void
.end method
