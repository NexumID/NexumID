.class public abstract LZ/p;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:[B

.field public static final b:[F

.field public static final c:Ljava/lang/Object;

.field public static d:[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    const/4 v0, 0x4

    .line 2
    new-array v0, v0, [B

    .line 3
    .line 4
    fill-array-data v0, :array_0

    .line 5
    .line 6
    .line 7
    sput-object v0, LZ/p;->a:[B

    .line 8
    .line 9
    const/16 v0, 0x11

    .line 10
    .line 11
    new-array v0, v0, [F

    .line 12
    .line 13
    fill-array-data v0, :array_1

    .line 14
    .line 15
    .line 16
    sput-object v0, LZ/p;->b:[F

    .line 17
    .line 18
    new-instance v0, Ljava/lang/Object;

    .line 19
    .line 20
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 21
    .line 22
    .line 23
    sput-object v0, LZ/p;->c:Ljava/lang/Object;

    .line 24
    .line 25
    const/16 v0, 0xa

    .line 26
    .line 27
    new-array v0, v0, [I

    .line 28
    .line 29
    sput-object v0, LZ/p;->d:[I

    .line 30
    .line 31
    return-void

    .line 32
    nop

    .line 33
    :array_0
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x1t
    .end array-data

    .line 34
    .line 35
    .line 36
    .line 37
    .line 38
    .line 39
    :array_1
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f8ba2e9
        0x3f68ba2f
        0x3fba2e8c
        0x3f9b26ca
        0x400ba2e9
        0x3fe8ba2f
        0x403a2e8c
        0x401b26ca
        0x3fd1745d
        0x3fae8ba3
        0x3ff83e10
        0x3fcede62
        0x3faaaaab
        0x3fc00000    # 1.5f
        0x40000000    # 2.0f
    .end array-data
.end method

.method public static a([Z)V
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    aput-boolean v0, p0, v0

    .line 3
    .line 4
    const/4 v1, 0x1

    .line 5
    aput-boolean v0, p0, v1

    .line 6
    .line 7
    const/4 v1, 0x2

    .line 8
    aput-boolean v0, p0, v1

    .line 9
    .line 10
    return-void
.end method

.method public static b([BII[Z)I
    .locals 8

    .line 1
    sub-int v0, p2, p1

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x1

    .line 5
    if-ltz v0, :cond_0

    .line 6
    .line 7
    const/4 v3, 0x1

    .line 8
    goto :goto_0

    .line 9
    :cond_0
    const/4 v3, 0x0

    .line 10
    :goto_0
    invoke-static {v3}, LY/l;->i(Z)V

    .line 11
    .line 12
    .line 13
    if-nez v0, :cond_1

    .line 14
    .line 15
    return p2

    .line 16
    :cond_1
    aget-boolean v3, p3, v1

    .line 17
    .line 18
    if-eqz v3, :cond_2

    .line 19
    .line 20
    invoke-static {p3}, LZ/p;->a([Z)V

    .line 21
    .line 22
    .line 23
    add-int/lit8 p1, p1, -0x3

    .line 24
    .line 25
    return p1

    .line 26
    :cond_2
    const/4 v3, 0x2

    .line 27
    if-le v0, v2, :cond_3

    .line 28
    .line 29
    aget-boolean v4, p3, v2

    .line 30
    .line 31
    if-eqz v4, :cond_3

    .line 32
    .line 33
    aget-byte v4, p0, p1

    .line 34
    .line 35
    if-ne v4, v2, :cond_3

    .line 36
    .line 37
    invoke-static {p3}, LZ/p;->a([Z)V

    .line 38
    .line 39
    .line 40
    sub-int/2addr p1, v3

    .line 41
    return p1

    .line 42
    :cond_3
    if-le v0, v3, :cond_4

    .line 43
    .line 44
    aget-boolean v4, p3, v3

    .line 45
    .line 46
    if-eqz v4, :cond_4

    .line 47
    .line 48
    aget-byte v4, p0, p1

    .line 49
    .line 50
    if-nez v4, :cond_4

    .line 51
    .line 52
    add-int/lit8 v4, p1, 0x1

    .line 53
    .line 54
    aget-byte v4, p0, v4

    .line 55
    .line 56
    if-ne v4, v2, :cond_4

    .line 57
    .line 58
    invoke-static {p3}, LZ/p;->a([Z)V

    .line 59
    .line 60
    .line 61
    sub-int/2addr p1, v2

    .line 62
    return p1

    .line 63
    :cond_4
    add-int/lit8 v4, p2, -0x1

    .line 64
    .line 65
    add-int/2addr p1, v3

    .line 66
    :goto_1
    if-ge p1, v4, :cond_7

    .line 67
    .line 68
    aget-byte v5, p0, p1

    .line 69
    .line 70
    and-int/lit16 v6, v5, 0xfe

    .line 71
    .line 72
    if-eqz v6, :cond_5

    .line 73
    .line 74
    goto :goto_2

    .line 75
    :cond_5
    add-int/lit8 v6, p1, -0x2

    .line 76
    .line 77
    aget-byte v7, p0, v6

    .line 78
    .line 79
    if-nez v7, :cond_6

    .line 80
    .line 81
    add-int/lit8 v7, p1, -0x1

    .line 82
    .line 83
    aget-byte v7, p0, v7

    .line 84
    .line 85
    if-nez v7, :cond_6

    .line 86
    .line 87
    if-ne v5, v2, :cond_6

    .line 88
    .line 89
    invoke-static {p3}, LZ/p;->a([Z)V

    .line 90
    .line 91
    .line 92
    return v6

    .line 93
    :cond_6
    add-int/lit8 p1, p1, -0x2

    .line 94
    .line 95
    :goto_2
    add-int/lit8 p1, p1, 0x3

    .line 96
    .line 97
    goto :goto_1

    .line 98
    :cond_7
    if-le v0, v3, :cond_9

    .line 99
    .line 100
    add-int/lit8 p1, p2, -0x3

    .line 101
    .line 102
    aget-byte p1, p0, p1

    .line 103
    .line 104
    if-nez p1, :cond_8

    .line 105
    .line 106
    add-int/lit8 p1, p2, -0x2

    .line 107
    .line 108
    aget-byte p1, p0, p1

    .line 109
    .line 110
    if-nez p1, :cond_8

    .line 111
    .line 112
    aget-byte p1, p0, v4

    .line 113
    .line 114
    if-ne p1, v2, :cond_8

    .line 115
    .line 116
    :goto_3
    const/4 p1, 0x1

    .line 117
    goto :goto_4

    .line 118
    :cond_8
    const/4 p1, 0x0

    .line 119
    goto :goto_4

    .line 120
    :cond_9
    if-ne v0, v3, :cond_a

    .line 121
    .line 122
    aget-boolean p1, p3, v3

    .line 123
    .line 124
    if-eqz p1, :cond_8

    .line 125
    .line 126
    add-int/lit8 p1, p2, -0x2

    .line 127
    .line 128
    aget-byte p1, p0, p1

    .line 129
    .line 130
    if-nez p1, :cond_8

    .line 131
    .line 132
    aget-byte p1, p0, v4

    .line 133
    .line 134
    if-ne p1, v2, :cond_8

    .line 135
    .line 136
    goto :goto_3

    .line 137
    :cond_a
    aget-boolean p1, p3, v2

    .line 138
    .line 139
    if-eqz p1, :cond_8

    .line 140
    .line 141
    aget-byte p1, p0, v4

    .line 142
    .line 143
    if-ne p1, v2, :cond_8

    .line 144
    .line 145
    goto :goto_3

    .line 146
    :goto_4
    aput-boolean p1, p3, v1

    .line 147
    .line 148
    if-le v0, v2, :cond_c

    .line 149
    .line 150
    add-int/lit8 p1, p2, -0x2

    .line 151
    .line 152
    aget-byte p1, p0, p1

    .line 153
    .line 154
    if-nez p1, :cond_b

    .line 155
    .line 156
    aget-byte p1, p0, v4

    .line 157
    .line 158
    if-nez p1, :cond_b

    .line 159
    .line 160
    :goto_5
    const/4 p1, 0x1

    .line 161
    goto :goto_6

    .line 162
    :cond_b
    const/4 p1, 0x0

    .line 163
    goto :goto_6

    .line 164
    :cond_c
    aget-boolean p1, p3, v3

    .line 165
    .line 166
    if-eqz p1, :cond_b

    .line 167
    .line 168
    aget-byte p1, p0, v4

    .line 169
    .line 170
    if-nez p1, :cond_b

    .line 171
    .line 172
    goto :goto_5

    .line 173
    :goto_6
    aput-boolean p1, p3, v2

    .line 174
    .line 175
    aget-byte p0, p0, v4

    .line 176
    .line 177
    if-nez p0, :cond_d

    .line 178
    .line 179
    const/4 v1, 0x1

    .line 180
    :cond_d
    aput-boolean v1, p3, v3

    .line 181
    .line 182
    return p2
.end method

.method public static c(B)Z
    .locals 3

    .line 1
    and-int/lit8 v0, p0, 0x60

    .line 2
    .line 3
    shr-int/lit8 v0, v0, 0x5

    .line 4
    .line 5
    const/4 v1, 0x1

    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    return v1

    .line 9
    :cond_0
    and-int/lit8 p0, p0, 0x1f

    .line 10
    .line 11
    const/4 v0, 0x0

    .line 12
    if-ne p0, v1, :cond_1

    .line 13
    .line 14
    return v0

    .line 15
    :cond_1
    const/16 v2, 0x9

    .line 16
    .line 17
    if-ne p0, v2, :cond_2

    .line 18
    .line 19
    return v0

    .line 20
    :cond_2
    const/16 v2, 0xe

    .line 21
    .line 22
    if-ne p0, v2, :cond_3

    .line 23
    .line 24
    return v0

    .line 25
    :cond_3
    return v1
.end method

.method public static d(LT0/f;)LE/t;
    .locals 3

    .line 1
    invoke-virtual {p0}, LT0/f;->t()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x6

    .line 5
    invoke-virtual {p0, v0}, LT0/f;->i(I)I

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    invoke-virtual {p0, v0}, LT0/f;->i(I)I

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    const/4 v2, 0x3

    .line 14
    invoke-virtual {p0, v2}, LT0/f;->i(I)I

    .line 15
    .line 16
    .line 17
    new-instance p0, LE/t;

    .line 18
    .line 19
    invoke-direct {p0, v1, v0}, LE/t;-><init>(II)V

    .line 20
    .line 21
    .line 22
    return-object p0
.end method

.method public static e(LT0/f;ZILZ/h;)LZ/h;
    .locals 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move/from16 v1, p2

    .line 4
    .line 5
    move-object/from16 v2, p3

    .line 6
    .line 7
    const/4 v3, 0x6

    .line 8
    new-array v4, v3, [I

    .line 9
    .line 10
    const/4 v5, 0x2

    .line 11
    const/16 v6, 0x8

    .line 12
    .line 13
    const/4 v7, 0x0

    .line 14
    if-eqz p1, :cond_3

    .line 15
    .line 16
    invoke-virtual {v0, v5}, LT0/f;->i(I)I

    .line 17
    .line 18
    .line 19
    move-result v2

    .line 20
    invoke-virtual/range {p0 .. p0}, LT0/f;->h()Z

    .line 21
    .line 22
    .line 23
    move-result v8

    .line 24
    const/4 v9, 0x5

    .line 25
    invoke-virtual {v0, v9}, LT0/f;->i(I)I

    .line 26
    .line 27
    .line 28
    move-result v9

    .line 29
    const/4 v10, 0x0

    .line 30
    const/4 v11, 0x0

    .line 31
    :goto_0
    const/16 v12, 0x20

    .line 32
    .line 33
    if-ge v10, v12, :cond_1

    .line 34
    .line 35
    invoke-virtual/range {p0 .. p0}, LT0/f;->h()Z

    .line 36
    .line 37
    .line 38
    move-result v12

    .line 39
    if-eqz v12, :cond_0

    .line 40
    .line 41
    const/4 v12, 0x1

    .line 42
    shl-int/2addr v12, v10

    .line 43
    or-int/2addr v11, v12

    .line 44
    :cond_0
    add-int/lit8 v10, v10, 0x1

    .line 45
    .line 46
    goto :goto_0

    .line 47
    :cond_1
    const/4 v10, 0x0

    .line 48
    :goto_1
    if-ge v10, v3, :cond_2

    .line 49
    .line 50
    invoke-virtual {v0, v6}, LT0/f;->i(I)I

    .line 51
    .line 52
    .line 53
    move-result v12

    .line 54
    aput v12, v4, v10

    .line 55
    .line 56
    add-int/lit8 v10, v10, 0x1

    .line 57
    .line 58
    goto :goto_1

    .line 59
    :cond_2
    move v13, v2

    .line 60
    :goto_2
    move-object/from16 v17, v4

    .line 61
    .line 62
    move v14, v8

    .line 63
    move v15, v9

    .line 64
    move/from16 v16, v11

    .line 65
    .line 66
    goto :goto_3

    .line 67
    :cond_3
    if-eqz v2, :cond_4

    .line 68
    .line 69
    iget v3, v2, LZ/h;->a:I

    .line 70
    .line 71
    iget-boolean v8, v2, LZ/h;->b:Z

    .line 72
    .line 73
    iget v9, v2, LZ/h;->c:I

    .line 74
    .line 75
    iget v11, v2, LZ/h;->d:I

    .line 76
    .line 77
    iget-object v4, v2, LZ/h;->e:[I

    .line 78
    .line 79
    move v13, v3

    .line 80
    goto :goto_2

    .line 81
    :cond_4
    move-object/from16 v17, v4

    .line 82
    .line 83
    const/4 v13, 0x0

    .line 84
    const/4 v14, 0x0

    .line 85
    const/4 v15, 0x0

    .line 86
    const/16 v16, 0x0

    .line 87
    .line 88
    :goto_3
    invoke-virtual {v0, v6}, LT0/f;->i(I)I

    .line 89
    .line 90
    .line 91
    move-result v18

    .line 92
    const/4 v2, 0x0

    .line 93
    :goto_4
    if-ge v7, v1, :cond_7

    .line 94
    .line 95
    invoke-virtual/range {p0 .. p0}, LT0/f;->h()Z

    .line 96
    .line 97
    .line 98
    move-result v3

    .line 99
    if-eqz v3, :cond_5

    .line 100
    .line 101
    add-int/lit8 v2, v2, 0x58

    .line 102
    .line 103
    :cond_5
    invoke-virtual/range {p0 .. p0}, LT0/f;->h()Z

    .line 104
    .line 105
    .line 106
    move-result v3

    .line 107
    if-eqz v3, :cond_6

    .line 108
    .line 109
    add-int/lit8 v2, v2, 0x8

    .line 110
    .line 111
    :cond_6
    add-int/lit8 v7, v7, 0x1

    .line 112
    .line 113
    goto :goto_4

    .line 114
    :cond_7
    invoke-virtual {v0, v2}, LT0/f;->u(I)V

    .line 115
    .line 116
    .line 117
    if-lez v1, :cond_8

    .line 118
    .line 119
    sub-int/2addr v6, v1

    .line 120
    mul-int/lit8 v6, v6, 0x2

    .line 121
    .line 122
    invoke-virtual {v0, v6}, LT0/f;->u(I)V

    .line 123
    .line 124
    .line 125
    :cond_8
    new-instance v0, LZ/h;

    .line 126
    .line 127
    move-object v12, v0

    .line 128
    invoke-direct/range {v12 .. v18}, LZ/h;-><init>(IZII[II)V

    .line 129
    .line 130
    .line 131
    return-object v0
.end method

.method public static f([BII)LZ/k;
    .locals 9

    .line 1
    add-int/lit8 p1, p1, 0x2

    .line 2
    .line 3
    add-int/lit8 p2, p2, -0x1

    .line 4
    .line 5
    :goto_0
    aget-byte v0, p0, p2

    .line 6
    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    if-le p2, p1, :cond_0

    .line 10
    .line 11
    add-int/lit8 p2, p2, -0x1

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    const/4 v1, 0x0

    .line 15
    if-eqz v0, :cond_e

    .line 16
    .line 17
    if-gt p2, p1, :cond_1

    .line 18
    .line 19
    goto/16 :goto_7

    .line 20
    .line 21
    :cond_1
    new-instance v0, LT0/f;

    .line 22
    .line 23
    add-int/lit8 p2, p2, 0x1

    .line 24
    .line 25
    invoke-direct {v0, p0, p1, p2}, LT0/f;-><init>([BII)V

    .line 26
    .line 27
    .line 28
    :cond_2
    const/16 p0, 0x10

    .line 29
    .line 30
    invoke-virtual {v0, p0}, LT0/f;->d(I)Z

    .line 31
    .line 32
    .line 33
    move-result p0

    .line 34
    if-eqz p0, :cond_e

    .line 35
    .line 36
    const/16 p0, 0x8

    .line 37
    .line 38
    invoke-virtual {v0, p0}, LT0/f;->i(I)I

    .line 39
    .line 40
    .line 41
    move-result p1

    .line 42
    const/4 p2, 0x0

    .line 43
    const/4 v2, 0x0

    .line 44
    :goto_1
    const/16 v3, 0xff

    .line 45
    .line 46
    if-ne p1, v3, :cond_3

    .line 47
    .line 48
    add-int/lit16 v2, v2, 0xff

    .line 49
    .line 50
    invoke-virtual {v0, p0}, LT0/f;->i(I)I

    .line 51
    .line 52
    .line 53
    move-result p1

    .line 54
    goto :goto_1

    .line 55
    :cond_3
    add-int/2addr v2, p1

    .line 56
    invoke-virtual {v0, p0}, LT0/f;->i(I)I

    .line 57
    .line 58
    .line 59
    move-result p1

    .line 60
    const/4 v4, 0x0

    .line 61
    :goto_2
    if-ne p1, v3, :cond_4

    .line 62
    .line 63
    add-int/lit16 v4, v4, 0xff

    .line 64
    .line 65
    invoke-virtual {v0, p0}, LT0/f;->i(I)I

    .line 66
    .line 67
    .line 68
    move-result p1

    .line 69
    goto :goto_2

    .line 70
    :cond_4
    add-int/2addr v4, p1

    .line 71
    if-eqz v4, :cond_e

    .line 72
    .line 73
    invoke-virtual {v0, v4}, LT0/f;->d(I)Z

    .line 74
    .line 75
    .line 76
    move-result p0

    .line 77
    if-nez p0, :cond_5

    .line 78
    .line 79
    goto/16 :goto_7

    .line 80
    .line 81
    :cond_5
    const/16 p0, 0xb0

    .line 82
    .line 83
    if-ne v2, p0, :cond_2

    .line 84
    .line 85
    invoke-virtual {v0}, LT0/f;->m()I

    .line 86
    .line 87
    .line 88
    move-result p0

    .line 89
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 90
    .line 91
    .line 92
    move-result p1

    .line 93
    if-eqz p1, :cond_6

    .line 94
    .line 95
    invoke-virtual {v0}, LT0/f;->m()I

    .line 96
    .line 97
    .line 98
    move-result v2

    .line 99
    goto :goto_3

    .line 100
    :cond_6
    const/4 v2, 0x0

    .line 101
    :goto_3
    invoke-virtual {v0}, LT0/f;->m()I

    .line 102
    .line 103
    .line 104
    move-result v3

    .line 105
    const/4 v4, -0x1

    .line 106
    const/4 v5, 0x0

    .line 107
    :goto_4
    if-gt v5, v3, :cond_d

    .line 108
    .line 109
    invoke-virtual {v0}, LT0/f;->m()I

    .line 110
    .line 111
    .line 112
    move-result v4

    .line 113
    invoke-virtual {v0}, LT0/f;->m()I

    .line 114
    .line 115
    .line 116
    const/4 v6, 0x6

    .line 117
    invoke-virtual {v0, v6}, LT0/f;->i(I)I

    .line 118
    .line 119
    .line 120
    move-result v7

    .line 121
    const/16 v8, 0x3f

    .line 122
    .line 123
    if-ne v7, v8, :cond_7

    .line 124
    .line 125
    return-object v1

    .line 126
    :cond_7
    if-nez v7, :cond_8

    .line 127
    .line 128
    add-int/lit8 v7, p0, -0x1e

    .line 129
    .line 130
    invoke-static {p2, v7}, Ljava/lang/Math;->max(II)I

    .line 131
    .line 132
    .line 133
    move-result v7

    .line 134
    goto :goto_5

    .line 135
    :cond_8
    add-int/2addr v7, p0

    .line 136
    add-int/lit8 v7, v7, -0x1f

    .line 137
    .line 138
    invoke-static {p2, v7}, Ljava/lang/Math;->max(II)I

    .line 139
    .line 140
    .line 141
    move-result v7

    .line 142
    :goto_5
    invoke-virtual {v0, v7}, LT0/f;->i(I)I

    .line 143
    .line 144
    .line 145
    if-eqz p1, :cond_b

    .line 146
    .line 147
    invoke-virtual {v0, v6}, LT0/f;->i(I)I

    .line 148
    .line 149
    .line 150
    move-result v6

    .line 151
    if-ne v6, v8, :cond_9

    .line 152
    .line 153
    return-object v1

    .line 154
    :cond_9
    if-nez v6, :cond_a

    .line 155
    .line 156
    add-int/lit8 v6, v2, -0x1e

    .line 157
    .line 158
    invoke-static {p2, v6}, Ljava/lang/Math;->max(II)I

    .line 159
    .line 160
    .line 161
    move-result v6

    .line 162
    goto :goto_6

    .line 163
    :cond_a
    add-int/2addr v6, v2

    .line 164
    add-int/lit8 v6, v6, -0x1f

    .line 165
    .line 166
    invoke-static {p2, v6}, Ljava/lang/Math;->max(II)I

    .line 167
    .line 168
    .line 169
    move-result v6

    .line 170
    :goto_6
    invoke-virtual {v0, v6}, LT0/f;->i(I)I

    .line 171
    .line 172
    .line 173
    :cond_b
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 174
    .line 175
    .line 176
    move-result v6

    .line 177
    if-eqz v6, :cond_c

    .line 178
    .line 179
    const/16 v6, 0xa

    .line 180
    .line 181
    invoke-virtual {v0, v6}, LT0/f;->u(I)V

    .line 182
    .line 183
    .line 184
    :cond_c
    add-int/lit8 v5, v5, 0x1

    .line 185
    .line 186
    goto :goto_4

    .line 187
    :cond_d
    new-instance p0, LZ/k;

    .line 188
    .line 189
    invoke-direct {p0, v4}, LZ/k;-><init>(I)V

    .line 190
    .line 191
    .line 192
    return-object p0

    .line 193
    :cond_e
    :goto_7
    return-object v1
.end method

.method public static g([BIILM/v;)LZ/l;
    .locals 30

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move/from16 v1, p1

    .line 4
    .line 5
    move/from16 v2, p2

    .line 6
    .line 7
    move-object/from16 v3, p3

    .line 8
    .line 9
    new-instance v4, LT0/f;

    .line 10
    .line 11
    invoke-direct {v4, v0, v1, v2}, LT0/f;-><init>([BII)V

    .line 12
    .line 13
    .line 14
    invoke-static {v4}, LZ/p;->d(LT0/f;)LE/t;

    .line 15
    .line 16
    .line 17
    move-result-object v4

    .line 18
    const/4 v5, 0x2

    .line 19
    add-int/2addr v1, v5

    .line 20
    new-instance v6, LT0/f;

    .line 21
    .line 22
    invoke-direct {v6, v0, v1, v2}, LT0/f;-><init>([BII)V

    .line 23
    .line 24
    .line 25
    const/4 v0, 0x4

    .line 26
    invoke-virtual {v6, v0}, LT0/f;->u(I)V

    .line 27
    .line 28
    .line 29
    const/4 v1, 0x3

    .line 30
    invoke-virtual {v6, v1}, LT0/f;->i(I)I

    .line 31
    .line 32
    .line 33
    move-result v2

    .line 34
    const/4 v7, 0x1

    .line 35
    iget v4, v4, LE/t;->b:I

    .line 36
    .line 37
    if-eqz v4, :cond_0

    .line 38
    .line 39
    const/4 v9, 0x7

    .line 40
    if-ne v2, v9, :cond_0

    .line 41
    .line 42
    const/4 v9, 0x1

    .line 43
    goto :goto_0

    .line 44
    :cond_0
    const/4 v9, 0x0

    .line 45
    :goto_0
    if-eqz v3, :cond_1

    .line 46
    .line 47
    iget-object v10, v3, LM/v;->g:Ljava/lang/Object;

    .line 48
    .line 49
    check-cast v10, LG1/G;

    .line 50
    .line 51
    invoke-virtual {v10}, Ljava/util/AbstractCollection;->isEmpty()Z

    .line 52
    .line 53
    .line 54
    move-result v11

    .line 55
    if-nez v11, :cond_1

    .line 56
    .line 57
    invoke-virtual {v10}, Ljava/util/AbstractCollection;->size()I

    .line 58
    .line 59
    .line 60
    move-result v11

    .line 61
    sub-int/2addr v11, v7

    .line 62
    invoke-static {v4, v11}, Ljava/lang/Math;->min(II)I

    .line 63
    .line 64
    .line 65
    move-result v4

    .line 66
    invoke-interface {v10, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object v4

    .line 70
    check-cast v4, LZ/g;

    .line 71
    .line 72
    iget v4, v4, LZ/g;->a:I

    .line 73
    .line 74
    goto :goto_1

    .line 75
    :cond_1
    const/4 v4, 0x0

    .line 76
    :goto_1
    const/4 v10, 0x0

    .line 77
    if-nez v9, :cond_3

    .line 78
    .line 79
    invoke-virtual {v6}, LT0/f;->t()V

    .line 80
    .line 81
    .line 82
    invoke-static {v6, v7, v2, v10}, LZ/p;->e(LT0/f;ZILZ/h;)LZ/h;

    .line 83
    .line 84
    .line 85
    move-result-object v10

    .line 86
    :cond_2
    :goto_2
    move-object v12, v10

    .line 87
    goto :goto_3

    .line 88
    :cond_3
    if-eqz v3, :cond_2

    .line 89
    .line 90
    iget-object v11, v3, LM/v;->h:Ljava/lang/Object;

    .line 91
    .line 92
    check-cast v11, LZ/i;

    .line 93
    .line 94
    iget-object v12, v11, LZ/i;->b:[I

    .line 95
    .line 96
    aget v12, v12, v4

    .line 97
    .line 98
    iget-object v11, v11, LZ/i;->a:LG1/G;

    .line 99
    .line 100
    invoke-virtual {v11}, Ljava/util/AbstractCollection;->size()I

    .line 101
    .line 102
    .line 103
    move-result v13

    .line 104
    if-le v13, v12, :cond_2

    .line 105
    .line 106
    invoke-interface {v11, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    move-result-object v10

    .line 110
    check-cast v10, LZ/h;

    .line 111
    .line 112
    goto :goto_2

    .line 113
    :goto_3
    invoke-virtual {v6}, LT0/f;->o()I

    .line 114
    .line 115
    .line 116
    const/4 v10, -0x1

    .line 117
    const/16 v11, 0x8

    .line 118
    .line 119
    if-eqz v9, :cond_7

    .line 120
    .line 121
    invoke-virtual {v6}, LT0/f;->h()Z

    .line 122
    .line 123
    .line 124
    move-result v13

    .line 125
    if-eqz v13, :cond_4

    .line 126
    .line 127
    invoke-virtual {v6, v11}, LT0/f;->i(I)I

    .line 128
    .line 129
    .line 130
    move-result v13

    .line 131
    goto :goto_4

    .line 132
    :cond_4
    const/4 v13, -0x1

    .line 133
    :goto_4
    if-eqz v3, :cond_6

    .line 134
    .line 135
    iget-object v14, v3, LM/v;->i:Ljava/lang/Object;

    .line 136
    .line 137
    check-cast v14, LZ/i;

    .line 138
    .line 139
    if-eqz v14, :cond_6

    .line 140
    .line 141
    if-ne v13, v10, :cond_5

    .line 142
    .line 143
    iget-object v13, v14, LZ/i;->b:[I

    .line 144
    .line 145
    aget v13, v13, v4

    .line 146
    .line 147
    :cond_5
    if-eq v13, v10, :cond_6

    .line 148
    .line 149
    iget-object v14, v14, LZ/i;->a:LG1/G;

    .line 150
    .line 151
    invoke-virtual {v14}, Ljava/util/AbstractCollection;->size()I

    .line 152
    .line 153
    .line 154
    move-result v15

    .line 155
    if-le v15, v13, :cond_6

    .line 156
    .line 157
    invoke-interface {v14, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 158
    .line 159
    .line 160
    move-result-object v13

    .line 161
    check-cast v13, LZ/j;

    .line 162
    .line 163
    iget v14, v13, LZ/j;->a:I

    .line 164
    .line 165
    iget v14, v13, LZ/j;->d:I

    .line 166
    .line 167
    iget v15, v13, LZ/j;->e:I

    .line 168
    .line 169
    iget v10, v13, LZ/j;->b:I

    .line 170
    .line 171
    iget v13, v13, LZ/j;->c:I

    .line 172
    .line 173
    move/from16 v29, v13

    .line 174
    .line 175
    move v13, v10

    .line 176
    move v10, v15

    .line 177
    move v15, v14

    .line 178
    move/from16 v14, v29

    .line 179
    .line 180
    goto :goto_8

    .line 181
    :cond_6
    const/4 v10, 0x0

    .line 182
    const/4 v13, 0x0

    .line 183
    const/4 v14, 0x0

    .line 184
    const/4 v15, 0x0

    .line 185
    goto :goto_8

    .line 186
    :cond_7
    invoke-virtual {v6}, LT0/f;->o()I

    .line 187
    .line 188
    .line 189
    move-result v10

    .line 190
    if-ne v10, v1, :cond_8

    .line 191
    .line 192
    invoke-virtual {v6}, LT0/f;->t()V

    .line 193
    .line 194
    .line 195
    :cond_8
    invoke-virtual {v6}, LT0/f;->o()I

    .line 196
    .line 197
    .line 198
    move-result v13

    .line 199
    invoke-virtual {v6}, LT0/f;->o()I

    .line 200
    .line 201
    .line 202
    move-result v14

    .line 203
    invoke-virtual {v6}, LT0/f;->h()Z

    .line 204
    .line 205
    .line 206
    move-result v15

    .line 207
    if-eqz v15, :cond_c

    .line 208
    .line 209
    invoke-virtual {v6}, LT0/f;->o()I

    .line 210
    .line 211
    .line 212
    move-result v15

    .line 213
    invoke-virtual {v6}, LT0/f;->o()I

    .line 214
    .line 215
    .line 216
    move-result v16

    .line 217
    invoke-virtual {v6}, LT0/f;->o()I

    .line 218
    .line 219
    .line 220
    move-result v17

    .line 221
    invoke-virtual {v6}, LT0/f;->o()I

    .line 222
    .line 223
    .line 224
    move-result v18

    .line 225
    if-eq v10, v7, :cond_a

    .line 226
    .line 227
    if-ne v10, v5, :cond_9

    .line 228
    .line 229
    goto :goto_5

    .line 230
    :cond_9
    const/16 v19, 0x1

    .line 231
    .line 232
    goto :goto_6

    .line 233
    :cond_a
    :goto_5
    const/16 v19, 0x2

    .line 234
    .line 235
    :goto_6
    add-int v15, v15, v16

    .line 236
    .line 237
    mul-int v15, v15, v19

    .line 238
    .line 239
    sub-int/2addr v13, v15

    .line 240
    if-ne v10, v7, :cond_b

    .line 241
    .line 242
    const/4 v10, 0x2

    .line 243
    goto :goto_7

    .line 244
    :cond_b
    const/4 v10, 0x1

    .line 245
    :goto_7
    add-int v17, v17, v18

    .line 246
    .line 247
    mul-int v17, v17, v10

    .line 248
    .line 249
    sub-int v14, v14, v17

    .line 250
    .line 251
    :cond_c
    move v15, v14

    .line 252
    invoke-virtual {v6}, LT0/f;->o()I

    .line 253
    .line 254
    .line 255
    move-result v10

    .line 256
    invoke-virtual {v6}, LT0/f;->o()I

    .line 257
    .line 258
    .line 259
    move-result v14

    .line 260
    move/from16 v29, v13

    .line 261
    .line 262
    move v13, v10

    .line 263
    move v10, v15

    .line 264
    move/from16 v15, v29

    .line 265
    .line 266
    :goto_8
    invoke-virtual {v6}, LT0/f;->o()I

    .line 267
    .line 268
    .line 269
    move-result v16

    .line 270
    if-nez v9, :cond_f

    .line 271
    .line 272
    invoke-virtual {v6}, LT0/f;->h()Z

    .line 273
    .line 274
    .line 275
    move-result v17

    .line 276
    if-eqz v17, :cond_d

    .line 277
    .line 278
    const/16 v17, 0x0

    .line 279
    .line 280
    goto :goto_9

    .line 281
    :cond_d
    move/from16 v17, v2

    .line 282
    .line 283
    :goto_9
    move/from16 v8, v17

    .line 284
    .line 285
    const/4 v11, -0x1

    .line 286
    :goto_a
    if-gt v8, v2, :cond_e

    .line 287
    .line 288
    invoke-virtual {v6}, LT0/f;->o()I

    .line 289
    .line 290
    .line 291
    invoke-virtual {v6}, LT0/f;->o()I

    .line 292
    .line 293
    .line 294
    move-result v5

    .line 295
    invoke-static {v5, v11}, Ljava/lang/Math;->max(II)I

    .line 296
    .line 297
    .line 298
    move-result v11

    .line 299
    invoke-virtual {v6}, LT0/f;->o()I

    .line 300
    .line 301
    .line 302
    add-int/lit8 v8, v8, 0x1

    .line 303
    .line 304
    const/4 v5, 0x2

    .line 305
    goto :goto_a

    .line 306
    :cond_e
    move/from16 v18, v11

    .line 307
    .line 308
    goto :goto_b

    .line 309
    :cond_f
    const/16 v18, -0x1

    .line 310
    .line 311
    :goto_b
    invoke-virtual {v6}, LT0/f;->o()I

    .line 312
    .line 313
    .line 314
    invoke-virtual {v6}, LT0/f;->o()I

    .line 315
    .line 316
    .line 317
    invoke-virtual {v6}, LT0/f;->o()I

    .line 318
    .line 319
    .line 320
    invoke-virtual {v6}, LT0/f;->o()I

    .line 321
    .line 322
    .line 323
    invoke-virtual {v6}, LT0/f;->o()I

    .line 324
    .line 325
    .line 326
    invoke-virtual {v6}, LT0/f;->o()I

    .line 327
    .line 328
    .line 329
    invoke-virtual {v6}, LT0/f;->h()Z

    .line 330
    .line 331
    .line 332
    move-result v2

    .line 333
    if-eqz v2, :cond_11

    .line 334
    .line 335
    if-eqz v9, :cond_10

    .line 336
    .line 337
    invoke-virtual {v6}, LT0/f;->h()Z

    .line 338
    .line 339
    .line 340
    move-result v2

    .line 341
    goto :goto_c

    .line 342
    :cond_10
    const/4 v2, 0x0

    .line 343
    :goto_c
    const/4 v5, 0x6

    .line 344
    if-eqz v2, :cond_12

    .line 345
    .line 346
    invoke-virtual {v6, v5}, LT0/f;->u(I)V

    .line 347
    .line 348
    .line 349
    :cond_11
    const/4 v0, 0x2

    .line 350
    goto :goto_12

    .line 351
    :cond_12
    invoke-virtual {v6}, LT0/f;->h()Z

    .line 352
    .line 353
    .line 354
    move-result v2

    .line 355
    if-eqz v2, :cond_11

    .line 356
    .line 357
    const/4 v2, 0x0

    .line 358
    :goto_d
    if-ge v2, v0, :cond_11

    .line 359
    .line 360
    const/4 v8, 0x0

    .line 361
    :goto_e
    if-ge v8, v5, :cond_17

    .line 362
    .line 363
    invoke-virtual {v6}, LT0/f;->h()Z

    .line 364
    .line 365
    .line 366
    move-result v9

    .line 367
    if-nez v9, :cond_13

    .line 368
    .line 369
    invoke-virtual {v6}, LT0/f;->m()I

    .line 370
    .line 371
    .line 372
    goto :goto_10

    .line 373
    :cond_13
    shl-int/lit8 v9, v2, 0x1

    .line 374
    .line 375
    add-int/2addr v9, v0

    .line 376
    shl-int v9, v7, v9

    .line 377
    .line 378
    const/16 v11, 0x40

    .line 379
    .line 380
    invoke-static {v11, v9}, Ljava/lang/Math;->min(II)I

    .line 381
    .line 382
    .line 383
    move-result v9

    .line 384
    if-le v2, v7, :cond_14

    .line 385
    .line 386
    invoke-virtual {v6}, LT0/f;->n()I

    .line 387
    .line 388
    .line 389
    :cond_14
    const/4 v11, 0x0

    .line 390
    :goto_f
    if-ge v11, v9, :cond_15

    .line 391
    .line 392
    invoke-virtual {v6}, LT0/f;->n()I

    .line 393
    .line 394
    .line 395
    add-int/lit8 v11, v11, 0x1

    .line 396
    .line 397
    goto :goto_f

    .line 398
    :cond_15
    :goto_10
    if-ne v2, v1, :cond_16

    .line 399
    .line 400
    const/4 v9, 0x3

    .line 401
    goto :goto_11

    .line 402
    :cond_16
    const/4 v9, 0x1

    .line 403
    :goto_11
    add-int/2addr v8, v9

    .line 404
    goto :goto_e

    .line 405
    :cond_17
    add-int/lit8 v2, v2, 0x1

    .line 406
    .line 407
    goto :goto_d

    .line 408
    :goto_12
    invoke-virtual {v6, v0}, LT0/f;->u(I)V

    .line 409
    .line 410
    .line 411
    invoke-virtual {v6}, LT0/f;->h()Z

    .line 412
    .line 413
    .line 414
    move-result v0

    .line 415
    if-eqz v0, :cond_18

    .line 416
    .line 417
    const/16 v0, 0x8

    .line 418
    .line 419
    invoke-virtual {v6, v0}, LT0/f;->u(I)V

    .line 420
    .line 421
    .line 422
    invoke-virtual {v6}, LT0/f;->o()I

    .line 423
    .line 424
    .line 425
    invoke-virtual {v6}, LT0/f;->o()I

    .line 426
    .line 427
    .line 428
    invoke-virtual {v6}, LT0/f;->t()V

    .line 429
    .line 430
    .line 431
    :cond_18
    invoke-virtual {v6}, LT0/f;->m()I

    .line 432
    .line 433
    .line 434
    move-result v0

    .line 435
    const/4 v2, 0x0

    .line 436
    new-array v5, v2, [I

    .line 437
    .line 438
    new-array v8, v2, [I

    .line 439
    .line 440
    const/4 v2, -0x1

    .line 441
    const/4 v9, 0x0

    .line 442
    const/4 v11, -0x1

    .line 443
    :goto_13
    if-ge v9, v0, :cond_2a

    .line 444
    .line 445
    if-eqz v9, :cond_25

    .line 446
    .line 447
    invoke-virtual {v6}, LT0/f;->h()Z

    .line 448
    .line 449
    .line 450
    move-result v19

    .line 451
    if-eqz v19, :cond_25

    .line 452
    .line 453
    add-int v1, v11, v2

    .line 454
    .line 455
    invoke-virtual {v6}, LT0/f;->h()Z

    .line 456
    .line 457
    .line 458
    move-result v20

    .line 459
    invoke-virtual {v6}, LT0/f;->m()I

    .line 460
    .line 461
    .line 462
    move-result v21

    .line 463
    add-int/lit8 v21, v21, 0x1

    .line 464
    .line 465
    const/16 v17, 0x2

    .line 466
    .line 467
    mul-int/lit8 v20, v20, 0x2

    .line 468
    .line 469
    rsub-int/lit8 v20, v20, 0x1

    .line 470
    .line 471
    mul-int v20, v20, v21

    .line 472
    .line 473
    add-int/lit8 v7, v1, 0x1

    .line 474
    .line 475
    move/from16 v22, v0

    .line 476
    .line 477
    new-array v0, v7, [Z

    .line 478
    .line 479
    move/from16 v23, v15

    .line 480
    .line 481
    const/4 v15, 0x0

    .line 482
    :goto_14
    if-gt v15, v1, :cond_1a

    .line 483
    .line 484
    invoke-virtual {v6}, LT0/f;->h()Z

    .line 485
    .line 486
    .line 487
    move-result v24

    .line 488
    if-nez v24, :cond_19

    .line 489
    .line 490
    invoke-virtual {v6}, LT0/f;->h()Z

    .line 491
    .line 492
    .line 493
    move-result v24

    .line 494
    aput-boolean v24, v0, v15

    .line 495
    .line 496
    goto :goto_15

    .line 497
    :cond_19
    const/16 v21, 0x1

    .line 498
    .line 499
    aput-boolean v21, v0, v15

    .line 500
    .line 501
    :goto_15
    add-int/lit8 v15, v15, 0x1

    .line 502
    .line 503
    goto :goto_14

    .line 504
    :cond_1a
    new-array v15, v7, [I

    .line 505
    .line 506
    new-array v7, v7, [I

    .line 507
    .line 508
    add-int/lit8 v24, v2, -0x1

    .line 509
    .line 510
    const/16 v25, 0x0

    .line 511
    .line 512
    :goto_16
    if-ltz v24, :cond_1c

    .line 513
    .line 514
    aget v26, v8, v24

    .line 515
    .line 516
    add-int v26, v26, v20

    .line 517
    .line 518
    if-gez v26, :cond_1b

    .line 519
    .line 520
    add-int v27, v11, v24

    .line 521
    .line 522
    aget-boolean v27, v0, v27

    .line 523
    .line 524
    if-eqz v27, :cond_1b

    .line 525
    .line 526
    add-int/lit8 v27, v25, 0x1

    .line 527
    .line 528
    aput v26, v15, v25

    .line 529
    .line 530
    move/from16 v25, v27

    .line 531
    .line 532
    :cond_1b
    add-int/lit8 v24, v24, -0x1

    .line 533
    .line 534
    goto :goto_16

    .line 535
    :cond_1c
    if-gez v20, :cond_1d

    .line 536
    .line 537
    aget-boolean v24, v0, v1

    .line 538
    .line 539
    if-eqz v24, :cond_1d

    .line 540
    .line 541
    add-int/lit8 v24, v25, 0x1

    .line 542
    .line 543
    aput v20, v15, v25

    .line 544
    .line 545
    move/from16 v25, v24

    .line 546
    .line 547
    :cond_1d
    move/from16 v24, v14

    .line 548
    .line 549
    move/from16 v14, v25

    .line 550
    .line 551
    move/from16 v25, v13

    .line 552
    .line 553
    const/4 v13, 0x0

    .line 554
    :goto_17
    if-ge v13, v11, :cond_1f

    .line 555
    .line 556
    aget v26, v5, v13

    .line 557
    .line 558
    add-int v26, v26, v20

    .line 559
    .line 560
    if-gez v26, :cond_1e

    .line 561
    .line 562
    aget-boolean v27, v0, v13

    .line 563
    .line 564
    if-eqz v27, :cond_1e

    .line 565
    .line 566
    add-int/lit8 v27, v14, 0x1

    .line 567
    .line 568
    aput v26, v15, v14

    .line 569
    .line 570
    move/from16 v14, v27

    .line 571
    .line 572
    :cond_1e
    add-int/lit8 v13, v13, 0x1

    .line 573
    .line 574
    goto :goto_17

    .line 575
    :cond_1f
    invoke-static {v15, v14}, Ljava/util/Arrays;->copyOf([II)[I

    .line 576
    .line 577
    .line 578
    move-result-object v13

    .line 579
    add-int/lit8 v15, v11, -0x1

    .line 580
    .line 581
    const/16 v26, 0x0

    .line 582
    .line 583
    :goto_18
    if-ltz v15, :cond_21

    .line 584
    .line 585
    aget v27, v5, v15

    .line 586
    .line 587
    add-int v27, v27, v20

    .line 588
    .line 589
    if-lez v27, :cond_20

    .line 590
    .line 591
    aget-boolean v28, v0, v15

    .line 592
    .line 593
    if-eqz v28, :cond_20

    .line 594
    .line 595
    add-int/lit8 v28, v26, 0x1

    .line 596
    .line 597
    aput v27, v7, v26

    .line 598
    .line 599
    move/from16 v26, v28

    .line 600
    .line 601
    :cond_20
    add-int/lit8 v15, v15, -0x1

    .line 602
    .line 603
    goto :goto_18

    .line 604
    :cond_21
    if-lez v20, :cond_22

    .line 605
    .line 606
    aget-boolean v1, v0, v1

    .line 607
    .line 608
    if-eqz v1, :cond_22

    .line 609
    .line 610
    add-int/lit8 v1, v26, 0x1

    .line 611
    .line 612
    aput v20, v7, v26

    .line 613
    .line 614
    move/from16 v26, v1

    .line 615
    .line 616
    :cond_22
    move/from16 v1, v26

    .line 617
    .line 618
    const/4 v5, 0x0

    .line 619
    :goto_19
    if-ge v5, v2, :cond_24

    .line 620
    .line 621
    aget v15, v8, v5

    .line 622
    .line 623
    add-int v15, v15, v20

    .line 624
    .line 625
    if-lez v15, :cond_23

    .line 626
    .line 627
    add-int v26, v11, v5

    .line 628
    .line 629
    aget-boolean v26, v0, v26

    .line 630
    .line 631
    if-eqz v26, :cond_23

    .line 632
    .line 633
    add-int/lit8 v26, v1, 0x1

    .line 634
    .line 635
    aput v15, v7, v1

    .line 636
    .line 637
    move/from16 v1, v26

    .line 638
    .line 639
    :cond_23
    add-int/lit8 v5, v5, 0x1

    .line 640
    .line 641
    goto :goto_19

    .line 642
    :cond_24
    invoke-static {v7, v1}, Ljava/util/Arrays;->copyOf([II)[I

    .line 643
    .line 644
    .line 645
    move-result-object v0

    .line 646
    move-object v8, v0

    .line 647
    move v2, v1

    .line 648
    move-object v5, v13

    .line 649
    move v11, v14

    .line 650
    const/4 v13, 0x1

    .line 651
    goto :goto_1e

    .line 652
    :cond_25
    move/from16 v22, v0

    .line 653
    .line 654
    move/from16 v25, v13

    .line 655
    .line 656
    move/from16 v24, v14

    .line 657
    .line 658
    move/from16 v23, v15

    .line 659
    .line 660
    invoke-virtual {v6}, LT0/f;->m()I

    .line 661
    .line 662
    .line 663
    move-result v0

    .line 664
    invoke-virtual {v6}, LT0/f;->m()I

    .line 665
    .line 666
    .line 667
    move-result v1

    .line 668
    new-array v2, v0, [I

    .line 669
    .line 670
    const/4 v5, 0x0

    .line 671
    :goto_1a
    if-ge v5, v0, :cond_27

    .line 672
    .line 673
    if-lez v5, :cond_26

    .line 674
    .line 675
    add-int/lit8 v7, v5, -0x1

    .line 676
    .line 677
    aget v7, v2, v7

    .line 678
    .line 679
    goto :goto_1b

    .line 680
    :cond_26
    const/4 v7, 0x0

    .line 681
    :goto_1b
    invoke-virtual {v6}, LT0/f;->m()I

    .line 682
    .line 683
    .line 684
    move-result v8

    .line 685
    const/4 v11, 0x1

    .line 686
    add-int/2addr v8, v11

    .line 687
    sub-int/2addr v7, v8

    .line 688
    aput v7, v2, v5

    .line 689
    .line 690
    invoke-virtual {v6}, LT0/f;->t()V

    .line 691
    .line 692
    .line 693
    add-int/lit8 v5, v5, 0x1

    .line 694
    .line 695
    goto :goto_1a

    .line 696
    :cond_27
    new-array v5, v1, [I

    .line 697
    .line 698
    const/4 v7, 0x0

    .line 699
    :goto_1c
    if-ge v7, v1, :cond_29

    .line 700
    .line 701
    if-lez v7, :cond_28

    .line 702
    .line 703
    add-int/lit8 v8, v7, -0x1

    .line 704
    .line 705
    aget v8, v5, v8

    .line 706
    .line 707
    goto :goto_1d

    .line 708
    :cond_28
    const/4 v8, 0x0

    .line 709
    :goto_1d
    invoke-virtual {v6}, LT0/f;->m()I

    .line 710
    .line 711
    .line 712
    move-result v11

    .line 713
    const/4 v13, 0x1

    .line 714
    add-int/2addr v11, v13

    .line 715
    add-int/2addr v11, v8

    .line 716
    aput v11, v5, v7

    .line 717
    .line 718
    invoke-virtual {v6}, LT0/f;->t()V

    .line 719
    .line 720
    .line 721
    add-int/lit8 v7, v7, 0x1

    .line 722
    .line 723
    goto :goto_1c

    .line 724
    :cond_29
    const/4 v13, 0x1

    .line 725
    move v11, v0

    .line 726
    move-object v8, v5

    .line 727
    move-object v5, v2

    .line 728
    move v2, v1

    .line 729
    :goto_1e
    add-int/lit8 v9, v9, 0x1

    .line 730
    .line 731
    move/from16 v0, v22

    .line 732
    .line 733
    move/from16 v15, v23

    .line 734
    .line 735
    move/from16 v14, v24

    .line 736
    .line 737
    move/from16 v13, v25

    .line 738
    .line 739
    const/4 v1, 0x3

    .line 740
    const/4 v7, 0x1

    .line 741
    goto/16 :goto_13

    .line 742
    .line 743
    :cond_2a
    move/from16 v25, v13

    .line 744
    .line 745
    move/from16 v24, v14

    .line 746
    .line 747
    move/from16 v23, v15

    .line 748
    .line 749
    const/4 v13, 0x1

    .line 750
    invoke-virtual {v6}, LT0/f;->h()Z

    .line 751
    .line 752
    .line 753
    move-result v0

    .line 754
    if-eqz v0, :cond_2b

    .line 755
    .line 756
    invoke-virtual {v6}, LT0/f;->o()I

    .line 757
    .line 758
    .line 759
    move-result v0

    .line 760
    const/4 v8, 0x0

    .line 761
    :goto_1f
    if-ge v8, v0, :cond_2b

    .line 762
    .line 763
    add-int/lit8 v1, v16, 0x5

    .line 764
    .line 765
    invoke-virtual {v6, v1}, LT0/f;->u(I)V

    .line 766
    .line 767
    .line 768
    add-int/lit8 v8, v8, 0x1

    .line 769
    .line 770
    goto :goto_1f

    .line 771
    :cond_2b
    const/4 v0, 0x2

    .line 772
    invoke-virtual {v6, v0}, LT0/f;->u(I)V

    .line 773
    .line 774
    .line 775
    invoke-virtual {v6}, LT0/f;->h()Z

    .line 776
    .line 777
    .line 778
    move-result v1

    .line 779
    const/high16 v2, 0x3f800000    # 1.0f

    .line 780
    .line 781
    if-eqz v1, :cond_36

    .line 782
    .line 783
    invoke-virtual {v6}, LT0/f;->h()Z

    .line 784
    .line 785
    .line 786
    move-result v1

    .line 787
    if-eqz v1, :cond_2e

    .line 788
    .line 789
    const/16 v1, 0x8

    .line 790
    .line 791
    invoke-virtual {v6, v1}, LT0/f;->i(I)I

    .line 792
    .line 793
    .line 794
    move-result v5

    .line 795
    const/16 v1, 0xff

    .line 796
    .line 797
    if-ne v5, v1, :cond_2c

    .line 798
    .line 799
    const/16 v1, 0x10

    .line 800
    .line 801
    invoke-virtual {v6, v1}, LT0/f;->i(I)I

    .line 802
    .line 803
    .line 804
    move-result v5

    .line 805
    invoke-virtual {v6, v1}, LT0/f;->i(I)I

    .line 806
    .line 807
    .line 808
    move-result v1

    .line 809
    if-eqz v5, :cond_2e

    .line 810
    .line 811
    if-eqz v1, :cond_2e

    .line 812
    .line 813
    int-to-float v2, v5

    .line 814
    int-to-float v1, v1

    .line 815
    div-float/2addr v2, v1

    .line 816
    goto :goto_20

    .line 817
    :cond_2c
    const/16 v1, 0x11

    .line 818
    .line 819
    if-ge v5, v1, :cond_2d

    .line 820
    .line 821
    sget-object v1, LZ/p;->b:[F

    .line 822
    .line 823
    aget v2, v1, v5

    .line 824
    .line 825
    goto :goto_20

    .line 826
    :cond_2d
    const-string v1, "Unexpected aspect_ratio_idc value: "

    .line 827
    .line 828
    const-string v7, "NalUnitUtil"

    .line 829
    .line 830
    invoke-static {v5, v1, v7}, LE/h;->s(ILjava/lang/String;Ljava/lang/String;)V

    .line 831
    .line 832
    .line 833
    :cond_2e
    :goto_20
    invoke-virtual {v6}, LT0/f;->h()Z

    .line 834
    .line 835
    .line 836
    move-result v1

    .line 837
    if-eqz v1, :cond_2f

    .line 838
    .line 839
    invoke-virtual {v6}, LT0/f;->t()V

    .line 840
    .line 841
    .line 842
    :cond_2f
    invoke-virtual {v6}, LT0/f;->h()Z

    .line 843
    .line 844
    .line 845
    move-result v1

    .line 846
    if-eqz v1, :cond_32

    .line 847
    .line 848
    const/4 v1, 0x3

    .line 849
    invoke-virtual {v6, v1}, LT0/f;->u(I)V

    .line 850
    .line 851
    .line 852
    invoke-virtual {v6}, LT0/f;->h()Z

    .line 853
    .line 854
    .line 855
    move-result v1

    .line 856
    if-eqz v1, :cond_30

    .line 857
    .line 858
    const/4 v5, 0x1

    .line 859
    goto :goto_21

    .line 860
    :cond_30
    const/4 v5, 0x2

    .line 861
    :goto_21
    invoke-virtual {v6}, LT0/f;->h()Z

    .line 862
    .line 863
    .line 864
    move-result v0

    .line 865
    if-eqz v0, :cond_31

    .line 866
    .line 867
    const/16 v0, 0x8

    .line 868
    .line 869
    invoke-virtual {v6, v0}, LT0/f;->i(I)I

    .line 870
    .line 871
    .line 872
    move-result v1

    .line 873
    invoke-virtual {v6, v0}, LT0/f;->i(I)I

    .line 874
    .line 875
    .line 876
    move-result v3

    .line 877
    invoke-virtual {v6, v0}, LT0/f;->u(I)V

    .line 878
    .line 879
    .line 880
    invoke-static {v1}, LV/f;->f(I)I

    .line 881
    .line 882
    .line 883
    move-result v0

    .line 884
    invoke-static {v3}, LV/f;->g(I)I

    .line 885
    .line 886
    .line 887
    move-result v1

    .line 888
    goto :goto_22

    .line 889
    :cond_31
    const/4 v0, -0x1

    .line 890
    const/4 v1, -0x1

    .line 891
    goto :goto_22

    .line 892
    :cond_32
    if-eqz v3, :cond_33

    .line 893
    .line 894
    iget-object v0, v3, LM/v;->j:Ljava/lang/Object;

    .line 895
    .line 896
    check-cast v0, LZ/i;

    .line 897
    .line 898
    if-eqz v0, :cond_33

    .line 899
    .line 900
    iget-object v1, v0, LZ/i;->b:[I

    .line 901
    .line 902
    aget v1, v1, v4

    .line 903
    .line 904
    iget-object v0, v0, LZ/i;->a:LG1/G;

    .line 905
    .line 906
    invoke-virtual {v0}, Ljava/util/AbstractCollection;->size()I

    .line 907
    .line 908
    .line 909
    move-result v3

    .line 910
    if-le v3, v1, :cond_33

    .line 911
    .line 912
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 913
    .line 914
    .line 915
    move-result-object v0

    .line 916
    check-cast v0, LZ/m;

    .line 917
    .line 918
    iget v1, v0, LZ/m;->a:I

    .line 919
    .line 920
    iget v3, v0, LZ/m;->b:I

    .line 921
    .line 922
    iget v0, v0, LZ/m;->c:I

    .line 923
    .line 924
    move v5, v3

    .line 925
    move/from16 v29, v1

    .line 926
    .line 927
    move v1, v0

    .line 928
    move/from16 v0, v29

    .line 929
    .line 930
    goto :goto_22

    .line 931
    :cond_33
    const/4 v0, -0x1

    .line 932
    const/4 v1, -0x1

    .line 933
    const/4 v5, -0x1

    .line 934
    :goto_22
    invoke-virtual {v6}, LT0/f;->h()Z

    .line 935
    .line 936
    .line 937
    move-result v3

    .line 938
    if-eqz v3, :cond_34

    .line 939
    .line 940
    invoke-virtual {v6}, LT0/f;->o()I

    .line 941
    .line 942
    .line 943
    invoke-virtual {v6}, LT0/f;->o()I

    .line 944
    .line 945
    .line 946
    :cond_34
    invoke-virtual {v6}, LT0/f;->t()V

    .line 947
    .line 948
    .line 949
    invoke-virtual {v6}, LT0/f;->h()Z

    .line 950
    .line 951
    .line 952
    move-result v3

    .line 953
    if-eqz v3, :cond_35

    .line 954
    .line 955
    mul-int/lit8 v10, v10, 0x2

    .line 956
    .line 957
    :cond_35
    move/from16 v19, v0

    .line 958
    .line 959
    move/from16 v21, v1

    .line 960
    .line 961
    move/from16 v17, v2

    .line 962
    .line 963
    move/from16 v20, v5

    .line 964
    .line 965
    move/from16 v16, v10

    .line 966
    .line 967
    goto :goto_23

    .line 968
    :cond_36
    move/from16 v16, v10

    .line 969
    .line 970
    const/high16 v17, 0x3f800000    # 1.0f

    .line 971
    .line 972
    const/16 v19, -0x1

    .line 973
    .line 974
    const/16 v20, -0x1

    .line 975
    .line 976
    const/16 v21, -0x1

    .line 977
    .line 978
    :goto_23
    new-instance v0, LZ/l;

    .line 979
    .line 980
    move-object v11, v0

    .line 981
    move/from16 v13, v25

    .line 982
    .line 983
    move/from16 v14, v24

    .line 984
    .line 985
    move/from16 v15, v23

    .line 986
    .line 987
    invoke-direct/range {v11 .. v21}, LZ/l;-><init>(LZ/h;IIIIFIIII)V

    .line 988
    .line 989
    .line 990
    return-object v0
.end method

.method public static h([BII)LM/v;
    .locals 36

    .line 1
    new-instance v0, LT0/f;

    .line 2
    .line 3
    move-object/from16 v1, p0

    .line 4
    .line 5
    move/from16 v2, p1

    .line 6
    .line 7
    move/from16 v3, p2

    .line 8
    .line 9
    invoke-direct {v0, v1, v2, v3}, LT0/f;-><init>([BII)V

    .line 10
    .line 11
    .line 12
    invoke-static {v0}, LZ/p;->d(LT0/f;)LE/t;

    .line 13
    .line 14
    .line 15
    const/4 v1, 0x4

    .line 16
    invoke-virtual {v0, v1}, LT0/f;->u(I)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 20
    .line 21
    .line 22
    move-result v2

    .line 23
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 24
    .line 25
    .line 26
    move-result v3

    .line 27
    const/4 v4, 0x6

    .line 28
    invoke-virtual {v0, v4}, LT0/f;->i(I)I

    .line 29
    .line 30
    .line 31
    move-result v5

    .line 32
    add-int/lit8 v6, v5, 0x1

    .line 33
    .line 34
    const/4 v7, 0x3

    .line 35
    invoke-virtual {v0, v7}, LT0/f;->i(I)I

    .line 36
    .line 37
    .line 38
    move-result v8

    .line 39
    const/16 v9, 0x11

    .line 40
    .line 41
    invoke-virtual {v0, v9}, LT0/f;->u(I)V

    .line 42
    .line 43
    .line 44
    const/4 v9, 0x1

    .line 45
    const/4 v10, 0x0

    .line 46
    invoke-static {v0, v9, v8, v10}, LZ/p;->e(LT0/f;ZILZ/h;)LZ/h;

    .line 47
    .line 48
    .line 49
    move-result-object v11

    .line 50
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 51
    .line 52
    .line 53
    move-result v12

    .line 54
    const/4 v13, 0x0

    .line 55
    if-eqz v12, :cond_0

    .line 56
    .line 57
    const/4 v12, 0x0

    .line 58
    goto :goto_0

    .line 59
    :cond_0
    move v12, v8

    .line 60
    :goto_0
    if-gt v12, v8, :cond_1

    .line 61
    .line 62
    invoke-virtual {v0}, LT0/f;->o()I

    .line 63
    .line 64
    .line 65
    invoke-virtual {v0}, LT0/f;->o()I

    .line 66
    .line 67
    .line 68
    invoke-virtual {v0}, LT0/f;->o()I

    .line 69
    .line 70
    .line 71
    add-int/lit8 v12, v12, 0x1

    .line 72
    .line 73
    goto :goto_0

    .line 74
    :cond_1
    invoke-virtual {v0, v4}, LT0/f;->i(I)I

    .line 75
    .line 76
    .line 77
    move-result v12

    .line 78
    invoke-virtual {v0}, LT0/f;->o()I

    .line 79
    .line 80
    .line 81
    move-result v14

    .line 82
    add-int/2addr v14, v9

    .line 83
    invoke-static {v11}, LG1/G;->o(Ljava/lang/Object;)LG1/Y;

    .line 84
    .line 85
    .line 86
    move-result-object v15

    .line 87
    new-instance v4, LZ/i;

    .line 88
    .line 89
    new-array v7, v9, [I

    .line 90
    .line 91
    const/4 v10, 0x0

    .line 92
    invoke-direct {v4, v15, v7, v10}, LZ/i;-><init>(LG1/Y;[II)V

    .line 93
    .line 94
    .line 95
    const/4 v7, 0x2

    .line 96
    if-lt v6, v7, :cond_2

    .line 97
    .line 98
    if-lt v14, v7, :cond_2

    .line 99
    .line 100
    const/4 v10, 0x1

    .line 101
    goto :goto_1

    .line 102
    :cond_2
    const/4 v10, 0x0

    .line 103
    :goto_1
    if-eqz v2, :cond_3

    .line 104
    .line 105
    if-eqz v3, :cond_3

    .line 106
    .line 107
    const/4 v2, 0x1

    .line 108
    goto :goto_2

    .line 109
    :cond_3
    const/4 v2, 0x0

    .line 110
    :goto_2
    add-int/lit8 v3, v12, 0x1

    .line 111
    .line 112
    if-lt v3, v6, :cond_4

    .line 113
    .line 114
    const/4 v15, 0x1

    .line 115
    goto :goto_3

    .line 116
    :cond_4
    const/4 v15, 0x0

    .line 117
    :goto_3
    if-eqz v10, :cond_5

    .line 118
    .line 119
    if-eqz v2, :cond_5

    .line 120
    .line 121
    if-nez v15, :cond_6

    .line 122
    .line 123
    :cond_5
    const/4 v1, 0x0

    .line 124
    goto/16 :goto_5b

    .line 125
    .line 126
    :cond_6
    new-array v2, v7, [I

    .line 127
    .line 128
    aput v3, v2, v9

    .line 129
    .line 130
    aput v14, v2, v13

    .line 131
    .line 132
    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    .line 133
    .line 134
    invoke-static {v10, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    .line 135
    .line 136
    .line 137
    move-result-object v2

    .line 138
    check-cast v2, [[I

    .line 139
    .line 140
    new-array v10, v14, [I

    .line 141
    .line 142
    new-array v15, v14, [I

    .line 143
    .line 144
    aget-object v16, v2, v13

    .line 145
    .line 146
    aput v13, v16, v13

    .line 147
    .line 148
    aput v9, v10, v13

    .line 149
    .line 150
    aput v13, v15, v13

    .line 151
    .line 152
    const/4 v7, 0x1

    .line 153
    :goto_4
    if-ge v7, v14, :cond_9

    .line 154
    .line 155
    const/4 v9, 0x0

    .line 156
    const/16 v18, 0x0

    .line 157
    .line 158
    :goto_5
    if-gt v9, v12, :cond_8

    .line 159
    .line 160
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 161
    .line 162
    .line 163
    move-result v19

    .line 164
    if-eqz v19, :cond_7

    .line 165
    .line 166
    aget-object v19, v2, v7

    .line 167
    .line 168
    add-int/lit8 v20, v18, 0x1

    .line 169
    .line 170
    aput v9, v19, v18

    .line 171
    .line 172
    aput v9, v15, v7

    .line 173
    .line 174
    move/from16 v18, v20

    .line 175
    .line 176
    :cond_7
    aput v18, v10, v7

    .line 177
    .line 178
    add-int/lit8 v9, v9, 0x1

    .line 179
    .line 180
    goto :goto_5

    .line 181
    :cond_8
    add-int/lit8 v7, v7, 0x1

    .line 182
    .line 183
    const/4 v9, 0x1

    .line 184
    goto :goto_4

    .line 185
    :cond_9
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 186
    .line 187
    .line 188
    move-result v7

    .line 189
    const/16 v9, 0x8

    .line 190
    .line 191
    if-eqz v7, :cond_18

    .line 192
    .line 193
    const/16 v7, 0x40

    .line 194
    .line 195
    invoke-virtual {v0, v7}, LT0/f;->u(I)V

    .line 196
    .line 197
    .line 198
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 199
    .line 200
    .line 201
    move-result v7

    .line 202
    if-eqz v7, :cond_a

    .line 203
    .line 204
    invoke-virtual {v0}, LT0/f;->o()I

    .line 205
    .line 206
    .line 207
    :cond_a
    invoke-virtual {v0}, LT0/f;->o()I

    .line 208
    .line 209
    .line 210
    move-result v7

    .line 211
    :goto_6
    if-ge v13, v7, :cond_18

    .line 212
    .line 213
    invoke-virtual {v0}, LT0/f;->o()I

    .line 214
    .line 215
    .line 216
    if-eqz v13, :cond_d

    .line 217
    .line 218
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 219
    .line 220
    .line 221
    move-result v19

    .line 222
    if-eqz v19, :cond_b

    .line 223
    .line 224
    goto :goto_7

    .line 225
    :cond_b
    const/16 v19, 0x0

    .line 226
    .line 227
    const/16 v20, 0x0

    .line 228
    .line 229
    :cond_c
    const/16 v21, 0x0

    .line 230
    .line 231
    goto :goto_8

    .line 232
    :cond_d
    :goto_7
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 233
    .line 234
    .line 235
    move-result v19

    .line 236
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 237
    .line 238
    .line 239
    move-result v20

    .line 240
    if-nez v19, :cond_e

    .line 241
    .line 242
    if-eqz v20, :cond_c

    .line 243
    .line 244
    :cond_e
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 245
    .line 246
    .line 247
    move-result v21

    .line 248
    if-eqz v21, :cond_f

    .line 249
    .line 250
    const/16 v1, 0x13

    .line 251
    .line 252
    invoke-virtual {v0, v1}, LT0/f;->u(I)V

    .line 253
    .line 254
    .line 255
    :cond_f
    invoke-virtual {v0, v9}, LT0/f;->u(I)V

    .line 256
    .line 257
    .line 258
    if-eqz v21, :cond_10

    .line 259
    .line 260
    const/4 v1, 0x4

    .line 261
    invoke-virtual {v0, v1}, LT0/f;->u(I)V

    .line 262
    .line 263
    .line 264
    :cond_10
    const/16 v1, 0xf

    .line 265
    .line 266
    invoke-virtual {v0, v1}, LT0/f;->u(I)V

    .line 267
    .line 268
    .line 269
    :goto_8
    const/4 v1, 0x0

    .line 270
    :goto_9
    if-gt v1, v8, :cond_17

    .line 271
    .line 272
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 273
    .line 274
    .line 275
    move-result v22

    .line 276
    if-nez v22, :cond_11

    .line 277
    .line 278
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 279
    .line 280
    .line 281
    move-result v22

    .line 282
    :cond_11
    if-eqz v22, :cond_12

    .line 283
    .line 284
    invoke-virtual {v0}, LT0/f;->m()I

    .line 285
    .line 286
    .line 287
    const/16 v22, 0x0

    .line 288
    .line 289
    goto :goto_a

    .line 290
    :cond_12
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 291
    .line 292
    .line 293
    move-result v22

    .line 294
    :goto_a
    if-nez v22, :cond_13

    .line 295
    .line 296
    invoke-virtual {v0}, LT0/f;->m()I

    .line 297
    .line 298
    .line 299
    move-result v22

    .line 300
    move/from16 v23, v7

    .line 301
    .line 302
    move/from16 v9, v22

    .line 303
    .line 304
    goto :goto_b

    .line 305
    :cond_13
    move/from16 v23, v7

    .line 306
    .line 307
    const/4 v9, 0x0

    .line 308
    :goto_b
    add-int v7, v19, v20

    .line 309
    .line 310
    move-object/from16 v24, v15

    .line 311
    .line 312
    const/4 v15, 0x0

    .line 313
    :goto_c
    if-ge v15, v7, :cond_16

    .line 314
    .line 315
    move/from16 v25, v7

    .line 316
    .line 317
    const/4 v7, 0x0

    .line 318
    :goto_d
    if-gt v7, v9, :cond_15

    .line 319
    .line 320
    invoke-virtual {v0}, LT0/f;->m()I

    .line 321
    .line 322
    .line 323
    invoke-virtual {v0}, LT0/f;->m()I

    .line 324
    .line 325
    .line 326
    if-eqz v21, :cond_14

    .line 327
    .line 328
    invoke-virtual {v0}, LT0/f;->m()I

    .line 329
    .line 330
    .line 331
    invoke-virtual {v0}, LT0/f;->m()I

    .line 332
    .line 333
    .line 334
    :cond_14
    invoke-virtual {v0}, LT0/f;->t()V

    .line 335
    .line 336
    .line 337
    add-int/lit8 v7, v7, 0x1

    .line 338
    .line 339
    goto :goto_d

    .line 340
    :cond_15
    add-int/lit8 v15, v15, 0x1

    .line 341
    .line 342
    move/from16 v7, v25

    .line 343
    .line 344
    goto :goto_c

    .line 345
    :cond_16
    add-int/lit8 v1, v1, 0x1

    .line 346
    .line 347
    move/from16 v7, v23

    .line 348
    .line 349
    move-object/from16 v15, v24

    .line 350
    .line 351
    const/16 v9, 0x8

    .line 352
    .line 353
    goto :goto_9

    .line 354
    :cond_17
    move/from16 v23, v7

    .line 355
    .line 356
    move-object/from16 v24, v15

    .line 357
    .line 358
    add-int/lit8 v13, v13, 0x1

    .line 359
    .line 360
    const/4 v1, 0x4

    .line 361
    const/16 v9, 0x8

    .line 362
    .line 363
    goto/16 :goto_6

    .line 364
    .line 365
    :cond_18
    move-object/from16 v24, v15

    .line 366
    .line 367
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 368
    .line 369
    .line 370
    move-result v1

    .line 371
    if-nez v1, :cond_19

    .line 372
    .line 373
    new-instance v0, LM/v;

    .line 374
    .line 375
    const/4 v1, 0x0

    .line 376
    invoke-direct {v0, v1, v4, v1, v1}, LM/v;-><init>(LG1/Y;LZ/i;LZ/i;LZ/i;)V

    .line 377
    .line 378
    .line 379
    goto/16 :goto_5c

    .line 380
    .line 381
    :cond_19
    invoke-virtual {v0}, LT0/f;->c()V

    .line 382
    .line 383
    .line 384
    const/4 v1, 0x0

    .line 385
    invoke-static {v0, v1, v8, v11}, LZ/p;->e(LT0/f;ZILZ/h;)LZ/h;

    .line 386
    .line 387
    .line 388
    move-result-object v7

    .line 389
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 390
    .line 391
    .line 392
    move-result v1

    .line 393
    const/16 v9, 0x10

    .line 394
    .line 395
    new-array v13, v9, [Z

    .line 396
    .line 397
    move-object/from16 v19, v7

    .line 398
    .line 399
    const/4 v7, 0x0

    .line 400
    const/4 v15, 0x0

    .line 401
    :goto_e
    if-ge v15, v9, :cond_1b

    .line 402
    .line 403
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 404
    .line 405
    .line 406
    move-result v20

    .line 407
    aput-boolean v20, v13, v15

    .line 408
    .line 409
    if-eqz v20, :cond_1a

    .line 410
    .line 411
    add-int/lit8 v7, v7, 0x1

    .line 412
    .line 413
    :cond_1a
    add-int/lit8 v15, v15, 0x1

    .line 414
    .line 415
    goto :goto_e

    .line 416
    :cond_1b
    if-eqz v7, :cond_1c

    .line 417
    .line 418
    const/4 v15, 0x1

    .line 419
    aget-boolean v20, v13, v15

    .line 420
    .line 421
    if-nez v20, :cond_1d

    .line 422
    .line 423
    :cond_1c
    const/4 v1, 0x0

    .line 424
    goto/16 :goto_5a

    .line 425
    .line 426
    :cond_1d
    new-array v15, v7, [I

    .line 427
    .line 428
    move-object/from16 v21, v11

    .line 429
    .line 430
    const/4 v9, 0x0

    .line 431
    :goto_f
    sub-int v11, v7, v1

    .line 432
    .line 433
    if-ge v9, v11, :cond_1e

    .line 434
    .line 435
    const/4 v11, 0x3

    .line 436
    invoke-virtual {v0, v11}, LT0/f;->i(I)I

    .line 437
    .line 438
    .line 439
    move-result v23

    .line 440
    aput v23, v15, v9

    .line 441
    .line 442
    add-int/lit8 v9, v9, 0x1

    .line 443
    .line 444
    goto :goto_f

    .line 445
    :cond_1e
    add-int/lit8 v9, v7, 0x1

    .line 446
    .line 447
    new-array v9, v9, [I

    .line 448
    .line 449
    if-eqz v1, :cond_21

    .line 450
    .line 451
    const/4 v11, 0x1

    .line 452
    :goto_10
    if-ge v11, v7, :cond_20

    .line 453
    .line 454
    move-object/from16 v23, v2

    .line 455
    .line 456
    const/4 v2, 0x0

    .line 457
    :goto_11
    if-ge v2, v11, :cond_1f

    .line 458
    .line 459
    aget v25, v9, v11

    .line 460
    .line 461
    aget v26, v15, v2

    .line 462
    .line 463
    const/16 v17, 0x1

    .line 464
    .line 465
    add-int/lit8 v26, v26, 0x1

    .line 466
    .line 467
    add-int v26, v26, v25

    .line 468
    .line 469
    aput v26, v9, v11

    .line 470
    .line 471
    add-int/lit8 v2, v2, 0x1

    .line 472
    .line 473
    goto :goto_11

    .line 474
    :cond_1f
    add-int/lit8 v11, v11, 0x1

    .line 475
    .line 476
    move-object/from16 v2, v23

    .line 477
    .line 478
    goto :goto_10

    .line 479
    :cond_20
    move-object/from16 v23, v2

    .line 480
    .line 481
    const/4 v2, 0x6

    .line 482
    aput v2, v9, v7

    .line 483
    .line 484
    :goto_12
    const/4 v2, 0x2

    .line 485
    goto :goto_13

    .line 486
    :cond_21
    move-object/from16 v23, v2

    .line 487
    .line 488
    goto :goto_12

    .line 489
    :goto_13
    new-array v11, v2, [I

    .line 490
    .line 491
    const/4 v2, 0x1

    .line 492
    aput v7, v11, v2

    .line 493
    .line 494
    const/4 v2, 0x0

    .line 495
    aput v6, v11, v2

    .line 496
    .line 497
    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    .line 498
    .line 499
    invoke-static {v2, v11}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    .line 500
    .line 501
    .line 502
    move-result-object v2

    .line 503
    check-cast v2, [[I

    .line 504
    .line 505
    new-array v11, v6, [I

    .line 506
    .line 507
    const/16 v18, 0x0

    .line 508
    .line 509
    aput v18, v11, v18

    .line 510
    .line 511
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 512
    .line 513
    .line 514
    move-result v25

    .line 515
    move-object/from16 v26, v10

    .line 516
    .line 517
    const/4 v10, 0x1

    .line 518
    :goto_14
    if-ge v10, v6, :cond_26

    .line 519
    .line 520
    if-eqz v25, :cond_22

    .line 521
    .line 522
    move/from16 v27, v8

    .line 523
    .line 524
    const/4 v8, 0x6

    .line 525
    invoke-virtual {v0, v8}, LT0/f;->i(I)I

    .line 526
    .line 527
    .line 528
    move-result v28

    .line 529
    aput v28, v11, v10

    .line 530
    .line 531
    goto :goto_15

    .line 532
    :cond_22
    move/from16 v27, v8

    .line 533
    .line 534
    const/4 v8, 0x6

    .line 535
    aput v10, v11, v10

    .line 536
    .line 537
    :goto_15
    if-nez v1, :cond_24

    .line 538
    .line 539
    const/4 v8, 0x0

    .line 540
    :goto_16
    if-ge v8, v7, :cond_23

    .line 541
    .line 542
    aget-object v28, v2, v10

    .line 543
    .line 544
    aget v29, v15, v8

    .line 545
    .line 546
    move/from16 v30, v1

    .line 547
    .line 548
    const/16 v17, 0x1

    .line 549
    .line 550
    add-int/lit8 v1, v29, 0x1

    .line 551
    .line 552
    invoke-virtual {v0, v1}, LT0/f;->i(I)I

    .line 553
    .line 554
    .line 555
    move-result v1

    .line 556
    aput v1, v28, v8

    .line 557
    .line 558
    add-int/lit8 v8, v8, 0x1

    .line 559
    .line 560
    move/from16 v1, v30

    .line 561
    .line 562
    goto :goto_16

    .line 563
    :cond_23
    move/from16 v30, v1

    .line 564
    .line 565
    goto :goto_18

    .line 566
    :cond_24
    move/from16 v30, v1

    .line 567
    .line 568
    const/4 v1, 0x0

    .line 569
    :goto_17
    if-ge v1, v7, :cond_25

    .line 570
    .line 571
    aget-object v8, v2, v10

    .line 572
    .line 573
    aget v28, v11, v10

    .line 574
    .line 575
    add-int/lit8 v29, v1, 0x1

    .line 576
    .line 577
    aget v31, v9, v29

    .line 578
    .line 579
    const/16 v17, 0x1

    .line 580
    .line 581
    shl-int v31, v17, v31

    .line 582
    .line 583
    add-int/lit8 v31, v31, -0x1

    .line 584
    .line 585
    and-int v28, v28, v31

    .line 586
    .line 587
    aget v31, v9, v1

    .line 588
    .line 589
    shr-int v28, v28, v31

    .line 590
    .line 591
    aput v28, v8, v1

    .line 592
    .line 593
    move/from16 v1, v29

    .line 594
    .line 595
    goto :goto_17

    .line 596
    :cond_25
    :goto_18
    add-int/lit8 v10, v10, 0x1

    .line 597
    .line 598
    move/from16 v8, v27

    .line 599
    .line 600
    move/from16 v1, v30

    .line 601
    .line 602
    goto :goto_14

    .line 603
    :cond_26
    move/from16 v27, v8

    .line 604
    .line 605
    new-array v1, v3, [I

    .line 606
    .line 607
    const/4 v7, 0x1

    .line 608
    const/4 v8, 0x0

    .line 609
    :goto_19
    const/4 v9, -0x1

    .line 610
    if-ge v8, v6, :cond_2d

    .line 611
    .line 612
    aget v10, v11, v8

    .line 613
    .line 614
    aput v9, v1, v10

    .line 615
    .line 616
    const/4 v9, 0x0

    .line 617
    const/4 v10, 0x0

    .line 618
    :goto_1a
    const/16 v15, 0x10

    .line 619
    .line 620
    if-ge v9, v15, :cond_29

    .line 621
    .line 622
    aget-boolean v15, v13, v9

    .line 623
    .line 624
    if-eqz v15, :cond_28

    .line 625
    .line 626
    const/4 v15, 0x1

    .line 627
    if-ne v9, v15, :cond_27

    .line 628
    .line 629
    aget v15, v11, v8

    .line 630
    .line 631
    aget-object v25, v2, v8

    .line 632
    .line 633
    aget v25, v25, v10

    .line 634
    .line 635
    aput v25, v1, v15

    .line 636
    .line 637
    :cond_27
    add-int/lit8 v10, v10, 0x1

    .line 638
    .line 639
    :cond_28
    add-int/lit8 v9, v9, 0x1

    .line 640
    .line 641
    goto :goto_1a

    .line 642
    :cond_29
    if-lez v8, :cond_2c

    .line 643
    .line 644
    const/4 v9, 0x0

    .line 645
    :goto_1b
    if-ge v9, v8, :cond_2b

    .line 646
    .line 647
    aget v10, v11, v8

    .line 648
    .line 649
    aget v10, v1, v10

    .line 650
    .line 651
    aget v15, v11, v9

    .line 652
    .line 653
    aget v15, v1, v15

    .line 654
    .line 655
    if-ne v10, v15, :cond_2a

    .line 656
    .line 657
    const/4 v9, 0x0

    .line 658
    goto :goto_1c

    .line 659
    :cond_2a
    add-int/lit8 v9, v9, 0x1

    .line 660
    .line 661
    goto :goto_1b

    .line 662
    :cond_2b
    const/4 v9, 0x1

    .line 663
    :goto_1c
    if-eqz v9, :cond_2c

    .line 664
    .line 665
    add-int/lit8 v7, v7, 0x1

    .line 666
    .line 667
    :cond_2c
    add-int/lit8 v8, v8, 0x1

    .line 668
    .line 669
    goto :goto_19

    .line 670
    :cond_2d
    const/4 v8, 0x4

    .line 671
    invoke-virtual {v0, v8}, LT0/f;->i(I)I

    .line 672
    .line 673
    .line 674
    move-result v2

    .line 675
    const/4 v8, 0x2

    .line 676
    if-lt v7, v8, :cond_82

    .line 677
    .line 678
    if-nez v2, :cond_2e

    .line 679
    .line 680
    goto/16 :goto_59

    .line 681
    .line 682
    :cond_2e
    new-array v8, v7, [I

    .line 683
    .line 684
    const/4 v10, 0x0

    .line 685
    :goto_1d
    if-ge v10, v7, :cond_2f

    .line 686
    .line 687
    invoke-virtual {v0, v2}, LT0/f;->i(I)I

    .line 688
    .line 689
    .line 690
    move-result v13

    .line 691
    aput v13, v8, v10

    .line 692
    .line 693
    add-int/lit8 v10, v10, 0x1

    .line 694
    .line 695
    goto :goto_1d

    .line 696
    :cond_2f
    new-array v2, v3, [I

    .line 697
    .line 698
    const/4 v10, 0x0

    .line 699
    :goto_1e
    if-ge v10, v6, :cond_30

    .line 700
    .line 701
    aget v13, v11, v10

    .line 702
    .line 703
    invoke-static {v13, v12}, Ljava/lang/Math;->min(II)I

    .line 704
    .line 705
    .line 706
    move-result v13

    .line 707
    aput v10, v2, v13

    .line 708
    .line 709
    add-int/lit8 v10, v10, 0x1

    .line 710
    .line 711
    goto :goto_1e

    .line 712
    :cond_30
    invoke-static {}, LG1/G;->h()LG1/D;

    .line 713
    .line 714
    .line 715
    move-result-object v10

    .line 716
    const/4 v13, 0x0

    .line 717
    :goto_1f
    if-gt v13, v12, :cond_32

    .line 718
    .line 719
    aget v15, v1, v13

    .line 720
    .line 721
    const/16 v17, 0x1

    .line 722
    .line 723
    add-int/lit8 v9, v7, -0x1

    .line 724
    .line 725
    invoke-static {v15, v9}, Ljava/lang/Math;->min(II)I

    .line 726
    .line 727
    .line 728
    move-result v9

    .line 729
    if-ltz v9, :cond_31

    .line 730
    .line 731
    aget v9, v8, v9

    .line 732
    .line 733
    goto :goto_20

    .line 734
    :cond_31
    const/4 v9, -0x1

    .line 735
    :goto_20
    new-instance v15, LZ/g;

    .line 736
    .line 737
    move-object/from16 v25, v1

    .line 738
    .line 739
    aget v1, v2, v13

    .line 740
    .line 741
    invoke-direct {v15, v1, v9}, LZ/g;-><init>(II)V

    .line 742
    .line 743
    .line 744
    invoke-virtual {v10, v15}, LG1/D;->c(Ljava/lang/Object;)V

    .line 745
    .line 746
    .line 747
    add-int/lit8 v13, v13, 0x1

    .line 748
    .line 749
    move-object/from16 v1, v25

    .line 750
    .line 751
    const/4 v9, -0x1

    .line 752
    goto :goto_1f

    .line 753
    :cond_32
    invoke-virtual {v10}, LG1/D;->g()LG1/Y;

    .line 754
    .line 755
    .line 756
    move-result-object v1

    .line 757
    const/4 v2, 0x0

    .line 758
    invoke-virtual {v1, v2}, LG1/Y;->get(I)Ljava/lang/Object;

    .line 759
    .line 760
    .line 761
    move-result-object v7

    .line 762
    check-cast v7, LZ/g;

    .line 763
    .line 764
    iget v2, v7, LZ/g;->b:I

    .line 765
    .line 766
    const/4 v7, -0x1

    .line 767
    if-ne v2, v7, :cond_33

    .line 768
    .line 769
    new-instance v0, LM/v;

    .line 770
    .line 771
    const/4 v1, 0x0

    .line 772
    invoke-direct {v0, v1, v4, v1, v1}, LM/v;-><init>(LG1/Y;LZ/i;LZ/i;LZ/i;)V

    .line 773
    .line 774
    .line 775
    goto/16 :goto_5c

    .line 776
    .line 777
    :cond_33
    const/4 v2, 0x1

    .line 778
    :goto_21
    if-gt v2, v12, :cond_35

    .line 779
    .line 780
    invoke-virtual {v1, v2}, LG1/Y;->get(I)Ljava/lang/Object;

    .line 781
    .line 782
    .line 783
    move-result-object v8

    .line 784
    check-cast v8, LZ/g;

    .line 785
    .line 786
    iget v8, v8, LZ/g;->b:I

    .line 787
    .line 788
    if-eq v8, v7, :cond_34

    .line 789
    .line 790
    goto :goto_22

    .line 791
    :cond_34
    add-int/lit8 v2, v2, 0x1

    .line 792
    .line 793
    goto :goto_21

    .line 794
    :cond_35
    const/4 v2, -0x1

    .line 795
    :goto_22
    if-ne v2, v7, :cond_36

    .line 796
    .line 797
    new-instance v0, LM/v;

    .line 798
    .line 799
    const/4 v1, 0x0

    .line 800
    invoke-direct {v0, v1, v4, v1, v1}, LM/v;-><init>(LG1/Y;LZ/i;LZ/i;LZ/i;)V

    .line 801
    .line 802
    .line 803
    goto/16 :goto_5c

    .line 804
    .line 805
    :cond_36
    const/4 v7, 0x2

    .line 806
    new-array v8, v7, [I

    .line 807
    .line 808
    const/4 v9, 0x1

    .line 809
    aput v6, v8, v9

    .line 810
    .line 811
    const/4 v10, 0x0

    .line 812
    aput v6, v8, v10

    .line 813
    .line 814
    sget-object v12, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    .line 815
    .line 816
    invoke-static {v12, v8}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    .line 817
    .line 818
    .line 819
    move-result-object v8

    .line 820
    check-cast v8, [[Z

    .line 821
    .line 822
    new-array v13, v7, [I

    .line 823
    .line 824
    aput v6, v13, v9

    .line 825
    .line 826
    aput v6, v13, v10

    .line 827
    .line 828
    invoke-static {v12, v13}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    .line 829
    .line 830
    .line 831
    move-result-object v7

    .line 832
    check-cast v7, [[Z

    .line 833
    .line 834
    const/4 v9, 0x1

    .line 835
    :goto_23
    if-ge v9, v6, :cond_38

    .line 836
    .line 837
    const/4 v10, 0x0

    .line 838
    :goto_24
    if-ge v10, v9, :cond_37

    .line 839
    .line 840
    aget-object v12, v8, v9

    .line 841
    .line 842
    aget-object v13, v7, v9

    .line 843
    .line 844
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 845
    .line 846
    .line 847
    move-result v15

    .line 848
    aput-boolean v15, v13, v10

    .line 849
    .line 850
    aput-boolean v15, v12, v10

    .line 851
    .line 852
    add-int/lit8 v10, v10, 0x1

    .line 853
    .line 854
    goto :goto_24

    .line 855
    :cond_37
    add-int/lit8 v9, v9, 0x1

    .line 856
    .line 857
    goto :goto_23

    .line 858
    :cond_38
    const/4 v9, 0x1

    .line 859
    :goto_25
    if-ge v9, v6, :cond_3c

    .line 860
    .line 861
    const/4 v10, 0x0

    .line 862
    :goto_26
    if-ge v10, v5, :cond_3b

    .line 863
    .line 864
    const/4 v12, 0x0

    .line 865
    :goto_27
    if-ge v12, v9, :cond_3a

    .line 866
    .line 867
    aget-object v13, v7, v9

    .line 868
    .line 869
    aget-boolean v15, v13, v12

    .line 870
    .line 871
    if-eqz v15, :cond_39

    .line 872
    .line 873
    aget-object v15, v7, v12

    .line 874
    .line 875
    aget-boolean v15, v15, v10

    .line 876
    .line 877
    if-eqz v15, :cond_39

    .line 878
    .line 879
    const/4 v15, 0x1

    .line 880
    aput-boolean v15, v13, v10

    .line 881
    .line 882
    goto :goto_28

    .line 883
    :cond_39
    add-int/lit8 v12, v12, 0x1

    .line 884
    .line 885
    goto :goto_27

    .line 886
    :cond_3a
    :goto_28
    add-int/lit8 v10, v10, 0x1

    .line 887
    .line 888
    goto :goto_26

    .line 889
    :cond_3b
    add-int/lit8 v9, v9, 0x1

    .line 890
    .line 891
    goto :goto_25

    .line 892
    :cond_3c
    new-array v9, v3, [I

    .line 893
    .line 894
    const/4 v10, 0x0

    .line 895
    :goto_29
    if-ge v10, v6, :cond_3e

    .line 896
    .line 897
    const/4 v12, 0x0

    .line 898
    const/4 v13, 0x0

    .line 899
    :goto_2a
    if-ge v12, v10, :cond_3d

    .line 900
    .line 901
    aget-object v15, v8, v10

    .line 902
    .line 903
    aget-boolean v15, v15, v12

    .line 904
    .line 905
    add-int/2addr v13, v15

    .line 906
    add-int/lit8 v12, v12, 0x1

    .line 907
    .line 908
    goto :goto_2a

    .line 909
    :cond_3d
    aget v12, v11, v10

    .line 910
    .line 911
    aput v13, v9, v12

    .line 912
    .line 913
    add-int/lit8 v10, v10, 0x1

    .line 914
    .line 915
    goto :goto_29

    .line 916
    :cond_3e
    const/4 v10, 0x0

    .line 917
    const/4 v12, 0x0

    .line 918
    :goto_2b
    if-ge v10, v6, :cond_40

    .line 919
    .line 920
    aget v13, v11, v10

    .line 921
    .line 922
    aget v13, v9, v13

    .line 923
    .line 924
    if-nez v13, :cond_3f

    .line 925
    .line 926
    add-int/lit8 v12, v12, 0x1

    .line 927
    .line 928
    :cond_3f
    add-int/lit8 v10, v10, 0x1

    .line 929
    .line 930
    goto :goto_2b

    .line 931
    :cond_40
    const/4 v10, 0x1

    .line 932
    if-le v12, v10, :cond_41

    .line 933
    .line 934
    new-instance v0, LM/v;

    .line 935
    .line 936
    const/4 v1, 0x0

    .line 937
    invoke-direct {v0, v1, v4, v1, v1}, LM/v;-><init>(LG1/Y;LZ/i;LZ/i;LZ/i;)V

    .line 938
    .line 939
    .line 940
    goto/16 :goto_5c

    .line 941
    .line 942
    :cond_41
    new-array v10, v6, [I

    .line 943
    .line 944
    new-array v12, v14, [I

    .line 945
    .line 946
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 947
    .line 948
    .line 949
    move-result v13

    .line 950
    if-eqz v13, :cond_43

    .line 951
    .line 952
    const/4 v13, 0x0

    .line 953
    :goto_2c
    if-ge v13, v6, :cond_42

    .line 954
    .line 955
    const/4 v15, 0x3

    .line 956
    invoke-virtual {v0, v15}, LT0/f;->i(I)I

    .line 957
    .line 958
    .line 959
    move-result v25

    .line 960
    aput v25, v10, v13

    .line 961
    .line 962
    add-int/lit8 v13, v13, 0x1

    .line 963
    .line 964
    goto :goto_2c

    .line 965
    :cond_42
    move/from16 v13, v27

    .line 966
    .line 967
    goto :goto_2d

    .line 968
    :cond_43
    move/from16 v13, v27

    .line 969
    .line 970
    const/4 v15, 0x0

    .line 971
    invoke-static {v10, v15, v6, v13}, Ljava/util/Arrays;->fill([IIII)V

    .line 972
    .line 973
    .line 974
    :goto_2d
    const/4 v15, 0x0

    .line 975
    :goto_2e
    if-ge v15, v14, :cond_45

    .line 976
    .line 977
    move-object/from16 p0, v7

    .line 978
    .line 979
    move-object/from16 v27, v9

    .line 980
    .line 981
    move-object/from16 v25, v11

    .line 982
    .line 983
    const/4 v9, 0x0

    .line 984
    const/4 v11, 0x0

    .line 985
    :goto_2f
    aget v7, v26, v15

    .line 986
    .line 987
    if-ge v11, v7, :cond_44

    .line 988
    .line 989
    aget-object v7, v23, v15

    .line 990
    .line 991
    aget v7, v7, v11

    .line 992
    .line 993
    invoke-virtual {v1, v7}, LG1/Y;->get(I)Ljava/lang/Object;

    .line 994
    .line 995
    .line 996
    move-result-object v7

    .line 997
    check-cast v7, LZ/g;

    .line 998
    .line 999
    iget v7, v7, LZ/g;->a:I

    .line 1000
    .line 1001
    aget v7, v10, v7

    .line 1002
    .line 1003
    invoke-static {v9, v7}, Ljava/lang/Math;->max(II)I

    .line 1004
    .line 1005
    .line 1006
    move-result v9

    .line 1007
    add-int/lit8 v11, v11, 0x1

    .line 1008
    .line 1009
    goto :goto_2f

    .line 1010
    :cond_44
    add-int/lit8 v9, v9, 0x1

    .line 1011
    .line 1012
    aput v9, v12, v15

    .line 1013
    .line 1014
    add-int/lit8 v15, v15, 0x1

    .line 1015
    .line 1016
    move-object/from16 v7, p0

    .line 1017
    .line 1018
    move-object/from16 v11, v25

    .line 1019
    .line 1020
    move-object/from16 v9, v27

    .line 1021
    .line 1022
    goto :goto_2e

    .line 1023
    :cond_45
    move-object/from16 p0, v7

    .line 1024
    .line 1025
    move-object/from16 v27, v9

    .line 1026
    .line 1027
    move-object/from16 v25, v11

    .line 1028
    .line 1029
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 1030
    .line 1031
    .line 1032
    move-result v7

    .line 1033
    if-eqz v7, :cond_48

    .line 1034
    .line 1035
    const/4 v7, 0x0

    .line 1036
    :goto_30
    if-ge v7, v5, :cond_48

    .line 1037
    .line 1038
    add-int/lit8 v9, v7, 0x1

    .line 1039
    .line 1040
    move v10, v9

    .line 1041
    :goto_31
    if-ge v10, v6, :cond_47

    .line 1042
    .line 1043
    aget-object v11, v8, v10

    .line 1044
    .line 1045
    aget-boolean v11, v11, v7

    .line 1046
    .line 1047
    if-eqz v11, :cond_46

    .line 1048
    .line 1049
    const/4 v11, 0x3

    .line 1050
    invoke-virtual {v0, v11}, LT0/f;->u(I)V

    .line 1051
    .line 1052
    .line 1053
    :cond_46
    add-int/lit8 v10, v10, 0x1

    .line 1054
    .line 1055
    goto :goto_31

    .line 1056
    :cond_47
    move v7, v9

    .line 1057
    goto :goto_30

    .line 1058
    :cond_48
    invoke-virtual {v0}, LT0/f;->t()V

    .line 1059
    .line 1060
    .line 1061
    invoke-virtual {v0}, LT0/f;->o()I

    .line 1062
    .line 1063
    .line 1064
    move-result v5

    .line 1065
    const/4 v7, 0x1

    .line 1066
    add-int/2addr v5, v7

    .line 1067
    invoke-static {}, LG1/G;->h()LG1/D;

    .line 1068
    .line 1069
    .line 1070
    move-result-object v9

    .line 1071
    move-object/from16 v10, v21

    .line 1072
    .line 1073
    invoke-virtual {v9, v10}, LG1/D;->c(Ljava/lang/Object;)V

    .line 1074
    .line 1075
    .line 1076
    if-le v5, v7, :cond_49

    .line 1077
    .line 1078
    move-object/from16 v7, v19

    .line 1079
    .line 1080
    invoke-virtual {v9, v7}, LG1/D;->c(Ljava/lang/Object;)V

    .line 1081
    .line 1082
    .line 1083
    const/4 v10, 0x2

    .line 1084
    :goto_32
    if-ge v10, v5, :cond_49

    .line 1085
    .line 1086
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 1087
    .line 1088
    .line 1089
    move-result v11

    .line 1090
    invoke-static {v0, v11, v13, v7}, LZ/p;->e(LT0/f;ZILZ/h;)LZ/h;

    .line 1091
    .line 1092
    .line 1093
    move-result-object v7

    .line 1094
    invoke-virtual {v9, v7}, LG1/D;->c(Ljava/lang/Object;)V

    .line 1095
    .line 1096
    .line 1097
    add-int/lit8 v10, v10, 0x1

    .line 1098
    .line 1099
    goto :goto_32

    .line 1100
    :cond_49
    invoke-virtual {v9}, LG1/D;->g()LG1/Y;

    .line 1101
    .line 1102
    .line 1103
    move-result-object v7

    .line 1104
    invoke-virtual {v0}, LT0/f;->o()I

    .line 1105
    .line 1106
    .line 1107
    move-result v9

    .line 1108
    add-int/2addr v9, v14

    .line 1109
    if-le v9, v14, :cond_4a

    .line 1110
    .line 1111
    new-instance v0, LM/v;

    .line 1112
    .line 1113
    const/4 v1, 0x0

    .line 1114
    invoke-direct {v0, v1, v4, v1, v1}, LM/v;-><init>(LG1/Y;LZ/i;LZ/i;LZ/i;)V

    .line 1115
    .line 1116
    .line 1117
    goto/16 :goto_5c

    .line 1118
    .line 1119
    :cond_4a
    const/4 v10, 0x2

    .line 1120
    invoke-virtual {v0, v10}, LT0/f;->i(I)I

    .line 1121
    .line 1122
    .line 1123
    move-result v11

    .line 1124
    new-array v13, v10, [I

    .line 1125
    .line 1126
    const/4 v10, 0x1

    .line 1127
    aput v3, v13, v10

    .line 1128
    .line 1129
    const/4 v10, 0x0

    .line 1130
    aput v9, v13, v10

    .line 1131
    .line 1132
    sget-object v15, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    .line 1133
    .line 1134
    invoke-static {v15, v13}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    .line 1135
    .line 1136
    .line 1137
    move-result-object v13

    .line 1138
    check-cast v13, [[Z

    .line 1139
    .line 1140
    new-array v15, v9, [I

    .line 1141
    .line 1142
    new-array v10, v9, [I

    .line 1143
    .line 1144
    move-object/from16 v19, v7

    .line 1145
    .line 1146
    const/4 v7, 0x0

    .line 1147
    :goto_33
    if-ge v7, v14, :cond_4f

    .line 1148
    .line 1149
    move/from16 v21, v14

    .line 1150
    .line 1151
    const/4 v14, 0x0

    .line 1152
    aput v14, v15, v7

    .line 1153
    .line 1154
    aget v18, v24, v7

    .line 1155
    .line 1156
    aput v18, v10, v7

    .line 1157
    .line 1158
    if-nez v11, :cond_4b

    .line 1159
    .line 1160
    move-object/from16 v28, v8

    .line 1161
    .line 1162
    aget-object v8, v13, v7

    .line 1163
    .line 1164
    move-object/from16 v29, v12

    .line 1165
    .line 1166
    aget v12, v26, v7

    .line 1167
    .line 1168
    move/from16 v30, v6

    .line 1169
    .line 1170
    const/4 v6, 0x1

    .line 1171
    invoke-static {v8, v14, v12, v6}, Ljava/util/Arrays;->fill([ZIIZ)V

    .line 1172
    .line 1173
    .line 1174
    aget v8, v26, v7

    .line 1175
    .line 1176
    aput v8, v15, v7

    .line 1177
    .line 1178
    const/4 v6, 0x0

    .line 1179
    const/4 v8, 0x1

    .line 1180
    goto :goto_36

    .line 1181
    :cond_4b
    move/from16 v30, v6

    .line 1182
    .line 1183
    move-object/from16 v28, v8

    .line 1184
    .line 1185
    move-object/from16 v29, v12

    .line 1186
    .line 1187
    const/4 v6, 0x1

    .line 1188
    if-ne v11, v6, :cond_4e

    .line 1189
    .line 1190
    aget v6, v24, v7

    .line 1191
    .line 1192
    const/4 v8, 0x0

    .line 1193
    :goto_34
    aget v12, v26, v7

    .line 1194
    .line 1195
    if-ge v8, v12, :cond_4d

    .line 1196
    .line 1197
    aget-object v12, v13, v7

    .line 1198
    .line 1199
    aget-object v14, v23, v7

    .line 1200
    .line 1201
    aget v14, v14, v8

    .line 1202
    .line 1203
    if-ne v14, v6, :cond_4c

    .line 1204
    .line 1205
    const/4 v14, 0x1

    .line 1206
    goto :goto_35

    .line 1207
    :cond_4c
    const/4 v14, 0x0

    .line 1208
    :goto_35
    aput-boolean v14, v12, v8

    .line 1209
    .line 1210
    add-int/lit8 v8, v8, 0x1

    .line 1211
    .line 1212
    goto :goto_34

    .line 1213
    :cond_4d
    const/4 v8, 0x1

    .line 1214
    aput v8, v15, v7

    .line 1215
    .line 1216
    const/4 v6, 0x0

    .line 1217
    goto :goto_36

    .line 1218
    :cond_4e
    const/4 v6, 0x0

    .line 1219
    const/4 v8, 0x1

    .line 1220
    aget-object v12, v13, v6

    .line 1221
    .line 1222
    aput-boolean v8, v12, v6

    .line 1223
    .line 1224
    aput v8, v15, v6

    .line 1225
    .line 1226
    :goto_36
    add-int/lit8 v7, v7, 0x1

    .line 1227
    .line 1228
    move/from16 v14, v21

    .line 1229
    .line 1230
    move-object/from16 v8, v28

    .line 1231
    .line 1232
    move-object/from16 v12, v29

    .line 1233
    .line 1234
    move/from16 v6, v30

    .line 1235
    .line 1236
    goto :goto_33

    .line 1237
    :cond_4f
    move/from16 v30, v6

    .line 1238
    .line 1239
    move-object/from16 v28, v8

    .line 1240
    .line 1241
    move-object/from16 v29, v12

    .line 1242
    .line 1243
    move/from16 v21, v14

    .line 1244
    .line 1245
    const/4 v6, 0x0

    .line 1246
    const/4 v8, 0x1

    .line 1247
    new-array v7, v3, [I

    .line 1248
    .line 1249
    const/4 v12, 0x2

    .line 1250
    new-array v14, v12, [I

    .line 1251
    .line 1252
    aput v3, v14, v8

    .line 1253
    .line 1254
    aput v9, v14, v6

    .line 1255
    .line 1256
    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    .line 1257
    .line 1258
    invoke-static {v3, v14}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    .line 1259
    .line 1260
    .line 1261
    move-result-object v3

    .line 1262
    check-cast v3, [[Z

    .line 1263
    .line 1264
    const/4 v6, 0x0

    .line 1265
    const/4 v8, 0x1

    .line 1266
    :goto_37
    if-ge v8, v9, :cond_5b

    .line 1267
    .line 1268
    if-ne v11, v12, :cond_51

    .line 1269
    .line 1270
    const/4 v12, 0x0

    .line 1271
    :goto_38
    aget v14, v26, v8

    .line 1272
    .line 1273
    if-ge v12, v14, :cond_51

    .line 1274
    .line 1275
    aget-object v14, v13, v8

    .line 1276
    .line 1277
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 1278
    .line 1279
    .line 1280
    move-result v24

    .line 1281
    aput-boolean v24, v14, v12

    .line 1282
    .line 1283
    aget v14, v15, v8

    .line 1284
    .line 1285
    aget-object v24, v13, v8

    .line 1286
    .line 1287
    aget-boolean v24, v24, v12

    .line 1288
    .line 1289
    add-int v14, v14, v24

    .line 1290
    .line 1291
    aput v14, v15, v8

    .line 1292
    .line 1293
    if-eqz v24, :cond_50

    .line 1294
    .line 1295
    aget-object v14, v23, v8

    .line 1296
    .line 1297
    aget v14, v14, v12

    .line 1298
    .line 1299
    aput v14, v10, v8

    .line 1300
    .line 1301
    :cond_50
    add-int/lit8 v12, v12, 0x1

    .line 1302
    .line 1303
    goto :goto_38

    .line 1304
    :cond_51
    if-nez v6, :cond_53

    .line 1305
    .line 1306
    aget-object v12, v23, v8

    .line 1307
    .line 1308
    const/4 v14, 0x0

    .line 1309
    aget v12, v12, v14

    .line 1310
    .line 1311
    if-nez v12, :cond_53

    .line 1312
    .line 1313
    aget-object v12, v13, v8

    .line 1314
    .line 1315
    aget-boolean v12, v12, v14

    .line 1316
    .line 1317
    if-eqz v12, :cond_53

    .line 1318
    .line 1319
    const/4 v12, 0x1

    .line 1320
    :goto_39
    aget v14, v26, v8

    .line 1321
    .line 1322
    if-ge v12, v14, :cond_53

    .line 1323
    .line 1324
    aget-object v14, v23, v8

    .line 1325
    .line 1326
    aget v14, v14, v12

    .line 1327
    .line 1328
    if-ne v14, v2, :cond_52

    .line 1329
    .line 1330
    aget-object v14, v13, v8

    .line 1331
    .line 1332
    aget-boolean v14, v14, v2

    .line 1333
    .line 1334
    if-eqz v14, :cond_52

    .line 1335
    .line 1336
    move v6, v8

    .line 1337
    :cond_52
    add-int/lit8 v12, v12, 0x1

    .line 1338
    .line 1339
    goto :goto_39

    .line 1340
    :cond_53
    const/4 v12, 0x0

    .line 1341
    :goto_3a
    aget v14, v26, v8

    .line 1342
    .line 1343
    if-ge v12, v14, :cond_59

    .line 1344
    .line 1345
    const/4 v14, 0x1

    .line 1346
    if-le v5, v14, :cond_57

    .line 1347
    .line 1348
    aget-object v14, v3, v8

    .line 1349
    .line 1350
    aget-object v24, v13, v8

    .line 1351
    .line 1352
    aget-boolean v24, v24, v12

    .line 1353
    .line 1354
    aput-boolean v24, v14, v12

    .line 1355
    .line 1356
    move-object/from16 v24, v13

    .line 1357
    .line 1358
    int-to-double v13, v5

    .line 1359
    move/from16 v31, v2

    .line 1360
    .line 1361
    sget-object v2, Ljava/math/RoundingMode;->CEILING:Ljava/math/RoundingMode;

    .line 1362
    .line 1363
    invoke-static {v13, v14, v2}, LI1/b;->c(DLjava/math/RoundingMode;)I

    .line 1364
    .line 1365
    .line 1366
    move-result v2

    .line 1367
    aget-object v13, v3, v8

    .line 1368
    .line 1369
    aget-boolean v13, v13, v12

    .line 1370
    .line 1371
    if-nez v13, :cond_55

    .line 1372
    .line 1373
    aget-object v13, v23, v8

    .line 1374
    .line 1375
    aget v13, v13, v12

    .line 1376
    .line 1377
    invoke-virtual {v1, v13}, LG1/Y;->get(I)Ljava/lang/Object;

    .line 1378
    .line 1379
    .line 1380
    move-result-object v13

    .line 1381
    check-cast v13, LZ/g;

    .line 1382
    .line 1383
    const/4 v14, 0x0

    .line 1384
    :goto_3b
    if-ge v14, v12, :cond_55

    .line 1385
    .line 1386
    aget-object v32, v23, v8

    .line 1387
    .line 1388
    move/from16 v33, v5

    .line 1389
    .line 1390
    aget v5, v32, v14

    .line 1391
    .line 1392
    invoke-virtual {v1, v5}, LG1/Y;->get(I)Ljava/lang/Object;

    .line 1393
    .line 1394
    .line 1395
    move-result-object v5

    .line 1396
    check-cast v5, LZ/g;

    .line 1397
    .line 1398
    move/from16 v32, v11

    .line 1399
    .line 1400
    iget v11, v13, LZ/g;->a:I

    .line 1401
    .line 1402
    aget-object v11, p0, v11

    .line 1403
    .line 1404
    iget v5, v5, LZ/g;->a:I

    .line 1405
    .line 1406
    aget-boolean v5, v11, v5

    .line 1407
    .line 1408
    if-eqz v5, :cond_54

    .line 1409
    .line 1410
    aget-object v5, v3, v8

    .line 1411
    .line 1412
    const/4 v11, 0x1

    .line 1413
    aput-boolean v11, v5, v12

    .line 1414
    .line 1415
    goto :goto_3c

    .line 1416
    :cond_54
    add-int/lit8 v14, v14, 0x1

    .line 1417
    .line 1418
    move/from16 v11, v32

    .line 1419
    .line 1420
    move/from16 v5, v33

    .line 1421
    .line 1422
    goto :goto_3b

    .line 1423
    :cond_55
    move/from16 v33, v5

    .line 1424
    .line 1425
    move/from16 v32, v11

    .line 1426
    .line 1427
    :goto_3c
    aget-object v5, v3, v8

    .line 1428
    .line 1429
    aget-boolean v5, v5, v12

    .line 1430
    .line 1431
    if-eqz v5, :cond_58

    .line 1432
    .line 1433
    if-lez v6, :cond_56

    .line 1434
    .line 1435
    if-ne v8, v6, :cond_56

    .line 1436
    .line 1437
    invoke-virtual {v0, v2}, LT0/f;->i(I)I

    .line 1438
    .line 1439
    .line 1440
    move-result v2

    .line 1441
    aput v2, v7, v12

    .line 1442
    .line 1443
    goto :goto_3d

    .line 1444
    :cond_56
    invoke-virtual {v0, v2}, LT0/f;->u(I)V

    .line 1445
    .line 1446
    .line 1447
    goto :goto_3d

    .line 1448
    :cond_57
    move/from16 v31, v2

    .line 1449
    .line 1450
    move/from16 v33, v5

    .line 1451
    .line 1452
    move/from16 v32, v11

    .line 1453
    .line 1454
    move-object/from16 v24, v13

    .line 1455
    .line 1456
    :cond_58
    :goto_3d
    add-int/lit8 v12, v12, 0x1

    .line 1457
    .line 1458
    move-object/from16 v13, v24

    .line 1459
    .line 1460
    move/from16 v2, v31

    .line 1461
    .line 1462
    move/from16 v11, v32

    .line 1463
    .line 1464
    move/from16 v5, v33

    .line 1465
    .line 1466
    goto :goto_3a

    .line 1467
    :cond_59
    move/from16 v31, v2

    .line 1468
    .line 1469
    move/from16 v33, v5

    .line 1470
    .line 1471
    move/from16 v32, v11

    .line 1472
    .line 1473
    move-object/from16 v24, v13

    .line 1474
    .line 1475
    aget v2, v15, v8

    .line 1476
    .line 1477
    const/4 v5, 0x1

    .line 1478
    if-ne v2, v5, :cond_5a

    .line 1479
    .line 1480
    aget v2, v10, v8

    .line 1481
    .line 1482
    aget v2, v27, v2

    .line 1483
    .line 1484
    if-lez v2, :cond_5a

    .line 1485
    .line 1486
    invoke-virtual {v0}, LT0/f;->t()V

    .line 1487
    .line 1488
    .line 1489
    :cond_5a
    add-int/lit8 v8, v8, 0x1

    .line 1490
    .line 1491
    move-object/from16 v13, v24

    .line 1492
    .line 1493
    move/from16 v2, v31

    .line 1494
    .line 1495
    move/from16 v11, v32

    .line 1496
    .line 1497
    move/from16 v5, v33

    .line 1498
    .line 1499
    const/4 v12, 0x2

    .line 1500
    goto/16 :goto_37

    .line 1501
    .line 1502
    :cond_5b
    if-nez v6, :cond_5c

    .line 1503
    .line 1504
    new-instance v0, LM/v;

    .line 1505
    .line 1506
    const/4 v1, 0x0

    .line 1507
    invoke-direct {v0, v1, v4, v1, v1}, LM/v;-><init>(LG1/Y;LZ/i;LZ/i;LZ/i;)V

    .line 1508
    .line 1509
    .line 1510
    goto/16 :goto_5c

    .line 1511
    .line 1512
    :cond_5c
    invoke-virtual {v0}, LT0/f;->m()I

    .line 1513
    .line 1514
    .line 1515
    move-result v2

    .line 1516
    add-int/lit8 v4, v2, 0x1

    .line 1517
    .line 1518
    invoke-static {v4}, LG1/G;->i(I)LG1/D;

    .line 1519
    .line 1520
    .line 1521
    move-result-object v5

    .line 1522
    move/from16 v6, v30

    .line 1523
    .line 1524
    new-array v8, v6, [I

    .line 1525
    .line 1526
    const/4 v10, 0x0

    .line 1527
    :goto_3e
    if-ge v10, v4, :cond_63

    .line 1528
    .line 1529
    const/16 v11, 0x10

    .line 1530
    .line 1531
    invoke-virtual {v0, v11}, LT0/f;->i(I)I

    .line 1532
    .line 1533
    .line 1534
    move-result v12

    .line 1535
    invoke-virtual {v0, v11}, LT0/f;->i(I)I

    .line 1536
    .line 1537
    .line 1538
    move-result v13

    .line 1539
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 1540
    .line 1541
    .line 1542
    move-result v14

    .line 1543
    if-eqz v14, :cond_5e

    .line 1544
    .line 1545
    const/4 v14, 0x2

    .line 1546
    invoke-virtual {v0, v14}, LT0/f;->i(I)I

    .line 1547
    .line 1548
    .line 1549
    move-result v15

    .line 1550
    const/4 v14, 0x3

    .line 1551
    if-ne v15, v14, :cond_5d

    .line 1552
    .line 1553
    invoke-virtual {v0}, LT0/f;->t()V

    .line 1554
    .line 1555
    .line 1556
    :cond_5d
    const/4 v14, 0x4

    .line 1557
    invoke-virtual {v0, v14}, LT0/f;->i(I)I

    .line 1558
    .line 1559
    .line 1560
    move-result v20

    .line 1561
    invoke-virtual {v0, v14}, LT0/f;->i(I)I

    .line 1562
    .line 1563
    .line 1564
    move-result v23

    .line 1565
    move/from16 v32, v20

    .line 1566
    .line 1567
    move/from16 v33, v23

    .line 1568
    .line 1569
    goto :goto_3f

    .line 1570
    :cond_5e
    const/4 v15, 0x0

    .line 1571
    const/16 v32, 0x0

    .line 1572
    .line 1573
    const/16 v33, 0x0

    .line 1574
    .line 1575
    :goto_3f
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 1576
    .line 1577
    .line 1578
    move-result v14

    .line 1579
    if-eqz v14, :cond_62

    .line 1580
    .line 1581
    invoke-virtual {v0}, LT0/f;->m()I

    .line 1582
    .line 1583
    .line 1584
    move-result v14

    .line 1585
    invoke-virtual {v0}, LT0/f;->m()I

    .line 1586
    .line 1587
    .line 1588
    move-result v20

    .line 1589
    invoke-virtual {v0}, LT0/f;->m()I

    .line 1590
    .line 1591
    .line 1592
    move-result v23

    .line 1593
    invoke-virtual {v0}, LT0/f;->m()I

    .line 1594
    .line 1595
    .line 1596
    move-result v24

    .line 1597
    const/4 v11, 0x1

    .line 1598
    if-eq v15, v11, :cond_60

    .line 1599
    .line 1600
    const/4 v11, 0x2

    .line 1601
    if-ne v15, v11, :cond_5f

    .line 1602
    .line 1603
    goto :goto_40

    .line 1604
    :cond_5f
    const/4 v11, 0x1

    .line 1605
    goto :goto_41

    .line 1606
    :cond_60
    :goto_40
    const/4 v11, 0x2

    .line 1607
    :goto_41
    add-int v14, v14, v20

    .line 1608
    .line 1609
    mul-int v14, v14, v11

    .line 1610
    .line 1611
    sub-int/2addr v12, v14

    .line 1612
    const/4 v11, 0x1

    .line 1613
    if-ne v15, v11, :cond_61

    .line 1614
    .line 1615
    const/4 v11, 0x2

    .line 1616
    goto :goto_42

    .line 1617
    :cond_61
    const/4 v11, 0x1

    .line 1618
    :goto_42
    add-int v23, v23, v24

    .line 1619
    .line 1620
    mul-int v23, v23, v11

    .line 1621
    .line 1622
    sub-int v13, v13, v23

    .line 1623
    .line 1624
    :cond_62
    move/from16 v34, v12

    .line 1625
    .line 1626
    move/from16 v35, v13

    .line 1627
    .line 1628
    new-instance v11, LZ/j;

    .line 1629
    .line 1630
    move-object/from16 v30, v11

    .line 1631
    .line 1632
    move/from16 v31, v15

    .line 1633
    .line 1634
    invoke-direct/range {v30 .. v35}, LZ/j;-><init>(IIIII)V

    .line 1635
    .line 1636
    .line 1637
    invoke-virtual {v5, v11}, LG1/A;->a(Ljava/lang/Object;)V

    .line 1638
    .line 1639
    .line 1640
    add-int/lit8 v10, v10, 0x1

    .line 1641
    .line 1642
    goto :goto_3e

    .line 1643
    :cond_63
    const/4 v10, 0x1

    .line 1644
    if-le v4, v10, :cond_64

    .line 1645
    .line 1646
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 1647
    .line 1648
    .line 1649
    move-result v10

    .line 1650
    if-eqz v10, :cond_64

    .line 1651
    .line 1652
    int-to-double v10, v4

    .line 1653
    sget-object v2, Ljava/math/RoundingMode;->CEILING:Ljava/math/RoundingMode;

    .line 1654
    .line 1655
    invoke-static {v10, v11, v2}, LI1/b;->c(DLjava/math/RoundingMode;)I

    .line 1656
    .line 1657
    .line 1658
    move-result v2

    .line 1659
    const/4 v4, 0x1

    .line 1660
    :goto_43
    if-ge v4, v6, :cond_65

    .line 1661
    .line 1662
    invoke-virtual {v0, v2}, LT0/f;->i(I)I

    .line 1663
    .line 1664
    .line 1665
    move-result v10

    .line 1666
    aput v10, v8, v4

    .line 1667
    .line 1668
    add-int/lit8 v4, v4, 0x1

    .line 1669
    .line 1670
    goto :goto_43

    .line 1671
    :cond_64
    const/4 v4, 0x1

    .line 1672
    :goto_44
    if-ge v4, v6, :cond_65

    .line 1673
    .line 1674
    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I

    .line 1675
    .line 1676
    .line 1677
    move-result v10

    .line 1678
    aput v10, v8, v4

    .line 1679
    .line 1680
    add-int/lit8 v4, v4, 0x1

    .line 1681
    .line 1682
    goto :goto_44

    .line 1683
    :cond_65
    new-instance v2, LZ/i;

    .line 1684
    .line 1685
    invoke-virtual {v5}, LG1/D;->g()LG1/Y;

    .line 1686
    .line 1687
    .line 1688
    move-result-object v4

    .line 1689
    const/4 v5, 0x1

    .line 1690
    invoke-direct {v2, v4, v8, v5}, LZ/i;-><init>(LG1/Y;[II)V

    .line 1691
    .line 1692
    .line 1693
    const/4 v4, 0x2

    .line 1694
    invoke-virtual {v0, v4}, LT0/f;->u(I)V

    .line 1695
    .line 1696
    .line 1697
    const/4 v4, 0x1

    .line 1698
    :goto_45
    if-ge v4, v6, :cond_67

    .line 1699
    .line 1700
    aget v5, v25, v4

    .line 1701
    .line 1702
    aget v5, v27, v5

    .line 1703
    .line 1704
    if-nez v5, :cond_66

    .line 1705
    .line 1706
    invoke-virtual {v0}, LT0/f;->t()V

    .line 1707
    .line 1708
    .line 1709
    :cond_66
    add-int/lit8 v4, v4, 0x1

    .line 1710
    .line 1711
    goto :goto_45

    .line 1712
    :cond_67
    const/4 v4, 0x1

    .line 1713
    :goto_46
    if-ge v4, v9, :cond_6e

    .line 1714
    .line 1715
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 1716
    .line 1717
    .line 1718
    move-result v5

    .line 1719
    const/4 v8, 0x0

    .line 1720
    :goto_47
    aget v10, v29, v4

    .line 1721
    .line 1722
    if-ge v8, v10, :cond_6d

    .line 1723
    .line 1724
    if-lez v8, :cond_68

    .line 1725
    .line 1726
    if-eqz v5, :cond_68

    .line 1727
    .line 1728
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 1729
    .line 1730
    .line 1731
    move-result v10

    .line 1732
    goto :goto_48

    .line 1733
    :cond_68
    if-nez v8, :cond_69

    .line 1734
    .line 1735
    const/4 v10, 0x1

    .line 1736
    goto :goto_48

    .line 1737
    :cond_69
    const/4 v10, 0x0

    .line 1738
    :goto_48
    if-eqz v10, :cond_6c

    .line 1739
    .line 1740
    const/4 v10, 0x0

    .line 1741
    :goto_49
    aget v11, v26, v4

    .line 1742
    .line 1743
    if-ge v10, v11, :cond_6b

    .line 1744
    .line 1745
    aget-object v11, v3, v4

    .line 1746
    .line 1747
    aget-boolean v11, v11, v10

    .line 1748
    .line 1749
    if-eqz v11, :cond_6a

    .line 1750
    .line 1751
    invoke-virtual {v0}, LT0/f;->m()I

    .line 1752
    .line 1753
    .line 1754
    :cond_6a
    add-int/lit8 v10, v10, 0x1

    .line 1755
    .line 1756
    goto :goto_49

    .line 1757
    :cond_6b
    invoke-virtual {v0}, LT0/f;->m()I

    .line 1758
    .line 1759
    .line 1760
    invoke-virtual {v0}, LT0/f;->m()I

    .line 1761
    .line 1762
    .line 1763
    :cond_6c
    add-int/lit8 v8, v8, 0x1

    .line 1764
    .line 1765
    goto :goto_47

    .line 1766
    :cond_6d
    add-int/lit8 v4, v4, 0x1

    .line 1767
    .line 1768
    goto :goto_46

    .line 1769
    :cond_6e
    invoke-virtual {v0}, LT0/f;->m()I

    .line 1770
    .line 1771
    .line 1772
    move-result v3

    .line 1773
    const/4 v15, 0x2

    .line 1774
    add-int/2addr v3, v15

    .line 1775
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 1776
    .line 1777
    .line 1778
    move-result v4

    .line 1779
    if-eqz v4, :cond_6f

    .line 1780
    .line 1781
    invoke-virtual {v0, v3}, LT0/f;->u(I)V

    .line 1782
    .line 1783
    .line 1784
    goto :goto_4c

    .line 1785
    :cond_6f
    const/4 v4, 0x1

    .line 1786
    :goto_4a
    if-ge v4, v6, :cond_72

    .line 1787
    .line 1788
    const/4 v5, 0x0

    .line 1789
    :goto_4b
    if-ge v5, v4, :cond_71

    .line 1790
    .line 1791
    aget-object v8, v28, v4

    .line 1792
    .line 1793
    aget-boolean v8, v8, v5

    .line 1794
    .line 1795
    if-eqz v8, :cond_70

    .line 1796
    .line 1797
    invoke-virtual {v0, v3}, LT0/f;->u(I)V

    .line 1798
    .line 1799
    .line 1800
    :cond_70
    add-int/lit8 v5, v5, 0x1

    .line 1801
    .line 1802
    goto :goto_4b

    .line 1803
    :cond_71
    add-int/lit8 v4, v4, 0x1

    .line 1804
    .line 1805
    goto :goto_4a

    .line 1806
    :cond_72
    :goto_4c
    invoke-virtual {v0}, LT0/f;->m()I

    .line 1807
    .line 1808
    .line 1809
    move-result v3

    .line 1810
    const/4 v4, 0x1

    .line 1811
    :goto_4d
    if-gt v4, v3, :cond_73

    .line 1812
    .line 1813
    const/16 v5, 0x8

    .line 1814
    .line 1815
    invoke-virtual {v0, v5}, LT0/f;->u(I)V

    .line 1816
    .line 1817
    .line 1818
    add-int/lit8 v4, v4, 0x1

    .line 1819
    .line 1820
    goto :goto_4d

    .line 1821
    :cond_73
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 1822
    .line 1823
    .line 1824
    move-result v3

    .line 1825
    if-eqz v3, :cond_81

    .line 1826
    .line 1827
    invoke-virtual {v0}, LT0/f;->c()V

    .line 1828
    .line 1829
    .line 1830
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 1831
    .line 1832
    .line 1833
    move-result v3

    .line 1834
    if-nez v3, :cond_74

    .line 1835
    .line 1836
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 1837
    .line 1838
    .line 1839
    move-result v3

    .line 1840
    goto :goto_4e

    .line 1841
    :cond_74
    const/4 v3, 0x1

    .line 1842
    :goto_4e
    if-eqz v3, :cond_75

    .line 1843
    .line 1844
    invoke-virtual {v0}, LT0/f;->t()V

    .line 1845
    .line 1846
    .line 1847
    :cond_75
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 1848
    .line 1849
    .line 1850
    move-result v3

    .line 1851
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 1852
    .line 1853
    .line 1854
    move-result v4

    .line 1855
    if-nez v3, :cond_76

    .line 1856
    .line 1857
    if-eqz v4, :cond_7c

    .line 1858
    .line 1859
    :cond_76
    move/from16 v14, v21

    .line 1860
    .line 1861
    const/4 v5, 0x0

    .line 1862
    :goto_4f
    if-ge v5, v14, :cond_7c

    .line 1863
    .line 1864
    const/4 v8, 0x0

    .line 1865
    :goto_50
    aget v9, v29, v5

    .line 1866
    .line 1867
    if-ge v8, v9, :cond_7b

    .line 1868
    .line 1869
    if-eqz v3, :cond_77

    .line 1870
    .line 1871
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 1872
    .line 1873
    .line 1874
    move-result v9

    .line 1875
    goto :goto_51

    .line 1876
    :cond_77
    const/4 v9, 0x0

    .line 1877
    :goto_51
    if-eqz v4, :cond_78

    .line 1878
    .line 1879
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 1880
    .line 1881
    .line 1882
    move-result v10

    .line 1883
    goto :goto_52

    .line 1884
    :cond_78
    const/4 v10, 0x0

    .line 1885
    :goto_52
    if-eqz v9, :cond_79

    .line 1886
    .line 1887
    const/16 v9, 0x20

    .line 1888
    .line 1889
    invoke-virtual {v0, v9}, LT0/f;->u(I)V

    .line 1890
    .line 1891
    .line 1892
    :cond_79
    if-eqz v10, :cond_7a

    .line 1893
    .line 1894
    const/16 v9, 0x12

    .line 1895
    .line 1896
    invoke-virtual {v0, v9}, LT0/f;->u(I)V

    .line 1897
    .line 1898
    .line 1899
    :cond_7a
    add-int/lit8 v8, v8, 0x1

    .line 1900
    .line 1901
    goto :goto_50

    .line 1902
    :cond_7b
    add-int/lit8 v5, v5, 0x1

    .line 1903
    .line 1904
    goto :goto_4f

    .line 1905
    :cond_7c
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 1906
    .line 1907
    .line 1908
    move-result v3

    .line 1909
    if-eqz v3, :cond_7d

    .line 1910
    .line 1911
    const/4 v4, 0x4

    .line 1912
    invoke-virtual {v0, v4}, LT0/f;->i(I)I

    .line 1913
    .line 1914
    .line 1915
    move-result v5

    .line 1916
    const/4 v4, 0x1

    .line 1917
    add-int/2addr v5, v4

    .line 1918
    goto :goto_53

    .line 1919
    :cond_7d
    move v5, v6

    .line 1920
    :goto_53
    invoke-static {v5}, LG1/G;->i(I)LG1/D;

    .line 1921
    .line 1922
    .line 1923
    move-result-object v4

    .line 1924
    new-array v8, v6, [I

    .line 1925
    .line 1926
    const/4 v9, 0x0

    .line 1927
    :goto_54
    if-ge v9, v5, :cond_7f

    .line 1928
    .line 1929
    const/4 v10, 0x3

    .line 1930
    invoke-virtual {v0, v10}, LT0/f;->u(I)V

    .line 1931
    .line 1932
    .line 1933
    invoke-virtual {v0}, LT0/f;->h()Z

    .line 1934
    .line 1935
    .line 1936
    move-result v11

    .line 1937
    if-eqz v11, :cond_7e

    .line 1938
    .line 1939
    const/4 v11, 0x1

    .line 1940
    :goto_55
    const/16 v12, 0x8

    .line 1941
    .line 1942
    goto :goto_56

    .line 1943
    :cond_7e
    const/4 v11, 0x2

    .line 1944
    goto :goto_55

    .line 1945
    :goto_56
    invoke-virtual {v0, v12}, LT0/f;->i(I)I

    .line 1946
    .line 1947
    .line 1948
    move-result v13

    .line 1949
    invoke-static {v13}, LV/f;->f(I)I

    .line 1950
    .line 1951
    .line 1952
    move-result v13

    .line 1953
    invoke-virtual {v0, v12}, LT0/f;->i(I)I

    .line 1954
    .line 1955
    .line 1956
    move-result v14

    .line 1957
    invoke-static {v14}, LV/f;->g(I)I

    .line 1958
    .line 1959
    .line 1960
    move-result v14

    .line 1961
    invoke-virtual {v0, v12}, LT0/f;->u(I)V

    .line 1962
    .line 1963
    .line 1964
    new-instance v10, LZ/m;

    .line 1965
    .line 1966
    invoke-direct {v10, v13, v11, v14}, LZ/m;-><init>(III)V

    .line 1967
    .line 1968
    .line 1969
    invoke-virtual {v4, v10}, LG1/A;->a(Ljava/lang/Object;)V

    .line 1970
    .line 1971
    .line 1972
    add-int/lit8 v9, v9, 0x1

    .line 1973
    .line 1974
    goto :goto_54

    .line 1975
    :cond_7f
    if-eqz v3, :cond_80

    .line 1976
    .line 1977
    const/4 v3, 0x1

    .line 1978
    if-le v5, v3, :cond_80

    .line 1979
    .line 1980
    const/4 v13, 0x0

    .line 1981
    :goto_57
    if-ge v13, v6, :cond_80

    .line 1982
    .line 1983
    const/4 v3, 0x4

    .line 1984
    invoke-virtual {v0, v3}, LT0/f;->i(I)I

    .line 1985
    .line 1986
    .line 1987
    move-result v5

    .line 1988
    aput v5, v8, v13

    .line 1989
    .line 1990
    add-int/lit8 v13, v13, 0x1

    .line 1991
    .line 1992
    goto :goto_57

    .line 1993
    :cond_80
    new-instance v10, LZ/i;

    .line 1994
    .line 1995
    invoke-virtual {v4}, LG1/D;->g()LG1/Y;

    .line 1996
    .line 1997
    .line 1998
    move-result-object v0

    .line 1999
    const/4 v3, 0x2

    .line 2000
    invoke-direct {v10, v0, v8, v3}, LZ/i;-><init>(LG1/Y;[II)V

    .line 2001
    .line 2002
    .line 2003
    goto :goto_58

    .line 2004
    :cond_81
    const/4 v10, 0x0

    .line 2005
    :goto_58
    new-instance v0, LM/v;

    .line 2006
    .line 2007
    new-instance v3, LZ/i;

    .line 2008
    .line 2009
    const/4 v4, 0x0

    .line 2010
    move-object/from16 v5, v19

    .line 2011
    .line 2012
    invoke-direct {v3, v5, v7, v4}, LZ/i;-><init>(LG1/Y;[II)V

    .line 2013
    .line 2014
    .line 2015
    invoke-direct {v0, v1, v3, v2, v10}, LM/v;-><init>(LG1/Y;LZ/i;LZ/i;LZ/i;)V

    .line 2016
    .line 2017
    .line 2018
    goto :goto_5c

    .line 2019
    :cond_82
    :goto_59
    new-instance v0, LM/v;

    .line 2020
    .line 2021
    const/4 v1, 0x0

    .line 2022
    invoke-direct {v0, v1, v4, v1, v1}, LM/v;-><init>(LG1/Y;LZ/i;LZ/i;LZ/i;)V

    .line 2023
    .line 2024
    .line 2025
    goto :goto_5c

    .line 2026
    :goto_5a
    new-instance v0, LM/v;

    .line 2027
    .line 2028
    invoke-direct {v0, v1, v4, v1, v1}, LM/v;-><init>(LG1/Y;LZ/i;LZ/i;LZ/i;)V

    .line 2029
    .line 2030
    .line 2031
    goto :goto_5c

    .line 2032
    :goto_5b
    new-instance v0, LM/v;

    .line 2033
    .line 2034
    invoke-direct {v0, v1, v4, v1, v1}, LM/v;-><init>(LG1/Y;LZ/i;LZ/i;LZ/i;)V

    .line 2035
    .line 2036
    .line 2037
    :goto_5c
    return-object v0
.end method

.method public static i([BII)LZ/o;
    .locals 30

    .line 1
    const/4 v0, 0x1

    .line 2
    add-int/lit8 v1, p1, 0x1

    .line 3
    .line 4
    new-instance v2, LT0/f;

    .line 5
    .line 6
    move-object/from16 v3, p0

    .line 7
    .line 8
    move/from16 v4, p2

    .line 9
    .line 10
    invoke-direct {v2, v3, v1, v4}, LT0/f;-><init>([BII)V

    .line 11
    .line 12
    .line 13
    const/16 v1, 0x8

    .line 14
    .line 15
    invoke-virtual {v2, v1}, LT0/f;->i(I)I

    .line 16
    .line 17
    .line 18
    move-result v4

    .line 19
    invoke-virtual {v2, v1}, LT0/f;->i(I)I

    .line 20
    .line 21
    .line 22
    move-result v5

    .line 23
    invoke-virtual {v2, v1}, LT0/f;->i(I)I

    .line 24
    .line 25
    .line 26
    move-result v6

    .line 27
    invoke-virtual {v2}, LT0/f;->m()I

    .line 28
    .line 29
    .line 30
    move-result v7

    .line 31
    const/16 v3, 0x10

    .line 32
    .line 33
    const/16 v8, 0x56

    .line 34
    .line 35
    const/16 v9, 0x2c

    .line 36
    .line 37
    const/16 v10, 0xf4

    .line 38
    .line 39
    const/16 v11, 0x7a

    .line 40
    .line 41
    const/16 v12, 0x6e

    .line 42
    .line 43
    const/16 v13, 0x64

    .line 44
    .line 45
    const/4 v14, 0x3

    .line 46
    if-eq v4, v13, :cond_1

    .line 47
    .line 48
    if-eq v4, v12, :cond_1

    .line 49
    .line 50
    if-eq v4, v11, :cond_1

    .line 51
    .line 52
    if-eq v4, v10, :cond_1

    .line 53
    .line 54
    if-eq v4, v9, :cond_1

    .line 55
    .line 56
    const/16 v15, 0x53

    .line 57
    .line 58
    if-eq v4, v15, :cond_1

    .line 59
    .line 60
    if-eq v4, v8, :cond_1

    .line 61
    .line 62
    const/16 v15, 0x76

    .line 63
    .line 64
    if-eq v4, v15, :cond_1

    .line 65
    .line 66
    const/16 v15, 0x80

    .line 67
    .line 68
    if-eq v4, v15, :cond_1

    .line 69
    .line 70
    const/16 v15, 0x8a

    .line 71
    .line 72
    if-ne v4, v15, :cond_0

    .line 73
    .line 74
    goto :goto_0

    .line 75
    :cond_0
    const/4 v11, 0x0

    .line 76
    const/4 v12, 0x0

    .line 77
    const/4 v13, 0x0

    .line 78
    const/4 v15, 0x1

    .line 79
    goto/16 :goto_7

    .line 80
    .line 81
    :cond_1
    :goto_0
    invoke-virtual {v2}, LT0/f;->m()I

    .line 82
    .line 83
    .line 84
    move-result v15

    .line 85
    if-ne v15, v14, :cond_2

    .line 86
    .line 87
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 88
    .line 89
    .line 90
    move-result v16

    .line 91
    goto :goto_1

    .line 92
    :cond_2
    const/16 v16, 0x0

    .line 93
    .line 94
    :goto_1
    invoke-virtual {v2}, LT0/f;->m()I

    .line 95
    .line 96
    .line 97
    move-result v17

    .line 98
    invoke-virtual {v2}, LT0/f;->m()I

    .line 99
    .line 100
    .line 101
    move-result v18

    .line 102
    invoke-virtual {v2}, LT0/f;->t()V

    .line 103
    .line 104
    .line 105
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 106
    .line 107
    .line 108
    move-result v19

    .line 109
    if-eqz v19, :cond_8

    .line 110
    .line 111
    if-eq v15, v14, :cond_3

    .line 112
    .line 113
    goto :goto_2

    .line 114
    :cond_3
    const/16 v19, 0xc

    .line 115
    .line 116
    const/16 v1, 0xc

    .line 117
    .line 118
    :goto_2
    const/4 v10, 0x0

    .line 119
    :goto_3
    if-ge v10, v1, :cond_8

    .line 120
    .line 121
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 122
    .line 123
    .line 124
    move-result v19

    .line 125
    if-eqz v19, :cond_7

    .line 126
    .line 127
    const/4 v11, 0x6

    .line 128
    if-ge v10, v11, :cond_4

    .line 129
    .line 130
    const/16 v11, 0x10

    .line 131
    .line 132
    goto :goto_4

    .line 133
    :cond_4
    const/16 v11, 0x40

    .line 134
    .line 135
    :goto_4
    const/4 v12, 0x0

    .line 136
    const/16 v20, 0x8

    .line 137
    .line 138
    const/16 v21, 0x8

    .line 139
    .line 140
    :goto_5
    if-ge v12, v11, :cond_7

    .line 141
    .line 142
    if-eqz v20, :cond_5

    .line 143
    .line 144
    invoke-virtual {v2}, LT0/f;->n()I

    .line 145
    .line 146
    .line 147
    move-result v20

    .line 148
    add-int v13, v20, v21

    .line 149
    .line 150
    add-int/lit16 v13, v13, 0x100

    .line 151
    .line 152
    rem-int/lit16 v13, v13, 0x100

    .line 153
    .line 154
    move/from16 v20, v13

    .line 155
    .line 156
    :cond_5
    if-nez v20, :cond_6

    .line 157
    .line 158
    goto :goto_6

    .line 159
    :cond_6
    move/from16 v21, v20

    .line 160
    .line 161
    :goto_6
    add-int/lit8 v12, v12, 0x1

    .line 162
    .line 163
    const/16 v13, 0x64

    .line 164
    .line 165
    goto :goto_5

    .line 166
    :cond_7
    add-int/lit8 v10, v10, 0x1

    .line 167
    .line 168
    const/16 v11, 0x7a

    .line 169
    .line 170
    const/16 v12, 0x6e

    .line 171
    .line 172
    const/16 v13, 0x64

    .line 173
    .line 174
    goto :goto_3

    .line 175
    :cond_8
    move/from16 v13, v16

    .line 176
    .line 177
    move/from16 v11, v17

    .line 178
    .line 179
    move/from16 v12, v18

    .line 180
    .line 181
    :goto_7
    invoke-virtual {v2}, LT0/f;->m()I

    .line 182
    .line 183
    .line 184
    move-result v1

    .line 185
    add-int/lit8 v1, v1, 0x4

    .line 186
    .line 187
    invoke-virtual {v2}, LT0/f;->m()I

    .line 188
    .line 189
    .line 190
    move-result v10

    .line 191
    if-nez v10, :cond_9

    .line 192
    .line 193
    invoke-virtual {v2}, LT0/f;->m()I

    .line 194
    .line 195
    .line 196
    move-result v16

    .line 197
    add-int/lit8 v16, v16, 0x4

    .line 198
    .line 199
    move/from16 v20, v10

    .line 200
    .line 201
    move/from16 v23, v15

    .line 202
    .line 203
    move/from16 v24, v16

    .line 204
    .line 205
    :goto_8
    const/16 v25, 0x0

    .line 206
    .line 207
    goto :goto_a

    .line 208
    :cond_9
    if-ne v10, v0, :cond_b

    .line 209
    .line 210
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 211
    .line 212
    .line 213
    move-result v16

    .line 214
    invoke-virtual {v2}, LT0/f;->n()I

    .line 215
    .line 216
    .line 217
    invoke-virtual {v2}, LT0/f;->n()I

    .line 218
    .line 219
    .line 220
    invoke-virtual {v2}, LT0/f;->m()I

    .line 221
    .line 222
    .line 223
    move-result v8

    .line 224
    move/from16 v20, v10

    .line 225
    .line 226
    int-to-long v9, v8

    .line 227
    move/from16 v23, v15

    .line 228
    .line 229
    const/4 v8, 0x0

    .line 230
    :goto_9
    int-to-long v14, v8

    .line 231
    cmp-long v24, v14, v9

    .line 232
    .line 233
    if-gez v24, :cond_a

    .line 234
    .line 235
    invoke-virtual {v2}, LT0/f;->m()I

    .line 236
    .line 237
    .line 238
    add-int/lit8 v8, v8, 0x1

    .line 239
    .line 240
    goto :goto_9

    .line 241
    :cond_a
    move/from16 v25, v16

    .line 242
    .line 243
    const/16 v24, 0x0

    .line 244
    .line 245
    goto :goto_a

    .line 246
    :cond_b
    move/from16 v20, v10

    .line 247
    .line 248
    move/from16 v23, v15

    .line 249
    .line 250
    const/16 v24, 0x0

    .line 251
    .line 252
    goto :goto_8

    .line 253
    :goto_a
    invoke-virtual {v2}, LT0/f;->m()I

    .line 254
    .line 255
    .line 256
    invoke-virtual {v2}, LT0/f;->t()V

    .line 257
    .line 258
    .line 259
    invoke-virtual {v2}, LT0/f;->m()I

    .line 260
    .line 261
    .line 262
    move-result v8

    .line 263
    add-int/2addr v8, v0

    .line 264
    invoke-virtual {v2}, LT0/f;->m()I

    .line 265
    .line 266
    .line 267
    move-result v9

    .line 268
    add-int/2addr v9, v0

    .line 269
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 270
    .line 271
    .line 272
    move-result v14

    .line 273
    rsub-int/lit8 v10, v14, 0x2

    .line 274
    .line 275
    mul-int v9, v9, v10

    .line 276
    .line 277
    if-nez v14, :cond_c

    .line 278
    .line 279
    invoke-virtual {v2}, LT0/f;->t()V

    .line 280
    .line 281
    .line 282
    :cond_c
    invoke-virtual {v2}, LT0/f;->t()V

    .line 283
    .line 284
    .line 285
    mul-int/lit8 v8, v8, 0x10

    .line 286
    .line 287
    mul-int/lit8 v9, v9, 0x10

    .line 288
    .line 289
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 290
    .line 291
    .line 292
    move-result v15

    .line 293
    const/16 v16, 0x2

    .line 294
    .line 295
    if-eqz v15, :cond_10

    .line 296
    .line 297
    invoke-virtual {v2}, LT0/f;->m()I

    .line 298
    .line 299
    .line 300
    move-result v15

    .line 301
    invoke-virtual {v2}, LT0/f;->m()I

    .line 302
    .line 303
    .line 304
    move-result v26

    .line 305
    invoke-virtual {v2}, LT0/f;->m()I

    .line 306
    .line 307
    .line 308
    move-result v27

    .line 309
    invoke-virtual {v2}, LT0/f;->m()I

    .line 310
    .line 311
    .line 312
    move-result v28

    .line 313
    if-nez v23, :cond_d

    .line 314
    .line 315
    const/4 v3, 0x1

    .line 316
    const/16 v29, 0x1

    .line 317
    .line 318
    goto :goto_d

    .line 319
    :cond_d
    move/from16 v0, v23

    .line 320
    .line 321
    const/4 v3, 0x3

    .line 322
    if-ne v0, v3, :cond_e

    .line 323
    .line 324
    const/4 v3, 0x1

    .line 325
    const/16 v29, 0x1

    .line 326
    .line 327
    goto :goto_b

    .line 328
    :cond_e
    const/4 v3, 0x1

    .line 329
    const/16 v29, 0x2

    .line 330
    .line 331
    :goto_b
    if-ne v0, v3, :cond_f

    .line 332
    .line 333
    const/4 v0, 0x2

    .line 334
    goto :goto_c

    .line 335
    :cond_f
    const/4 v0, 0x1

    .line 336
    :goto_c
    mul-int v10, v10, v0

    .line 337
    .line 338
    :goto_d
    add-int v15, v15, v26

    .line 339
    .line 340
    mul-int v15, v15, v29

    .line 341
    .line 342
    sub-int/2addr v8, v15

    .line 343
    add-int v27, v27, v28

    .line 344
    .line 345
    mul-int v27, v27, v10

    .line 346
    .line 347
    sub-int v9, v9, v27

    .line 348
    .line 349
    :goto_e
    const/16 v0, 0x2c

    .line 350
    .line 351
    goto :goto_f

    .line 352
    :cond_10
    const/4 v3, 0x1

    .line 353
    goto :goto_e

    .line 354
    :goto_f
    if-eq v4, v0, :cond_11

    .line 355
    .line 356
    const/16 v0, 0x56

    .line 357
    .line 358
    if-eq v4, v0, :cond_11

    .line 359
    .line 360
    const/16 v0, 0x64

    .line 361
    .line 362
    if-eq v4, v0, :cond_11

    .line 363
    .line 364
    const/16 v0, 0x6e

    .line 365
    .line 366
    if-eq v4, v0, :cond_11

    .line 367
    .line 368
    const/16 v0, 0x7a

    .line 369
    .line 370
    if-eq v4, v0, :cond_11

    .line 371
    .line 372
    const/16 v0, 0xf4

    .line 373
    .line 374
    if-ne v4, v0, :cond_12

    .line 375
    .line 376
    :cond_11
    and-int/lit8 v0, v5, 0x10

    .line 377
    .line 378
    if-eqz v0, :cond_12

    .line 379
    .line 380
    const/4 v15, 0x0

    .line 381
    goto :goto_10

    .line 382
    :cond_12
    const/16 v15, 0x10

    .line 383
    .line 384
    :goto_10
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 385
    .line 386
    .line 387
    move-result v0

    .line 388
    const/high16 v17, 0x3f800000    # 1.0f

    .line 389
    .line 390
    if-eqz v0, :cond_21

    .line 391
    .line 392
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 393
    .line 394
    .line 395
    move-result v0

    .line 396
    if-eqz v0, :cond_15

    .line 397
    .line 398
    const/16 v0, 0x8

    .line 399
    .line 400
    invoke-virtual {v2, v0}, LT0/f;->i(I)I

    .line 401
    .line 402
    .line 403
    move-result v3

    .line 404
    const/16 v0, 0xff

    .line 405
    .line 406
    if-ne v3, v0, :cond_13

    .line 407
    .line 408
    const/16 v0, 0x10

    .line 409
    .line 410
    invoke-virtual {v2, v0}, LT0/f;->i(I)I

    .line 411
    .line 412
    .line 413
    move-result v3

    .line 414
    invoke-virtual {v2, v0}, LT0/f;->i(I)I

    .line 415
    .line 416
    .line 417
    move-result v0

    .line 418
    if-eqz v3, :cond_15

    .line 419
    .line 420
    if-eqz v0, :cond_15

    .line 421
    .line 422
    int-to-float v3, v3

    .line 423
    int-to-float v0, v0

    .line 424
    div-float v17, v3, v0

    .line 425
    .line 426
    goto :goto_11

    .line 427
    :cond_13
    const/16 v0, 0x11

    .line 428
    .line 429
    if-ge v3, v0, :cond_14

    .line 430
    .line 431
    sget-object v0, LZ/p;->b:[F

    .line 432
    .line 433
    aget v17, v0, v3

    .line 434
    .line 435
    goto :goto_11

    .line 436
    :cond_14
    const-string v0, "Unexpected aspect_ratio_idc value: "

    .line 437
    .line 438
    const-string v10, "NalUnitUtil"

    .line 439
    .line 440
    invoke-static {v3, v0, v10}, LE/h;->s(ILjava/lang/String;Ljava/lang/String;)V

    .line 441
    .line 442
    .line 443
    :cond_15
    :goto_11
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 444
    .line 445
    .line 446
    move-result v0

    .line 447
    if-eqz v0, :cond_16

    .line 448
    .line 449
    invoke-virtual {v2}, LT0/f;->t()V

    .line 450
    .line 451
    .line 452
    :cond_16
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 453
    .line 454
    .line 455
    move-result v0

    .line 456
    if-eqz v0, :cond_19

    .line 457
    .line 458
    const/4 v0, 0x3

    .line 459
    invoke-virtual {v2, v0}, LT0/f;->u(I)V

    .line 460
    .line 461
    .line 462
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 463
    .line 464
    .line 465
    move-result v0

    .line 466
    if-eqz v0, :cond_17

    .line 467
    .line 468
    const/4 v0, 0x1

    .line 469
    goto :goto_12

    .line 470
    :cond_17
    const/4 v0, 0x2

    .line 471
    :goto_12
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 472
    .line 473
    .line 474
    move-result v3

    .line 475
    if-eqz v3, :cond_18

    .line 476
    .line 477
    const/16 v3, 0x8

    .line 478
    .line 479
    invoke-virtual {v2, v3}, LT0/f;->i(I)I

    .line 480
    .line 481
    .line 482
    move-result v10

    .line 483
    invoke-virtual {v2, v3}, LT0/f;->i(I)I

    .line 484
    .line 485
    .line 486
    move-result v16

    .line 487
    invoke-virtual {v2, v3}, LT0/f;->u(I)V

    .line 488
    .line 489
    .line 490
    invoke-static {v10}, LV/f;->f(I)I

    .line 491
    .line 492
    .line 493
    move-result v10

    .line 494
    invoke-static/range {v16 .. v16}, LV/f;->g(I)I

    .line 495
    .line 496
    .line 497
    move-result v3

    .line 498
    goto :goto_14

    .line 499
    :cond_18
    :goto_13
    const/4 v3, -0x1

    .line 500
    const/4 v10, -0x1

    .line 501
    goto :goto_14

    .line 502
    :cond_19
    const/4 v0, -0x1

    .line 503
    goto :goto_13

    .line 504
    :goto_14
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 505
    .line 506
    .line 507
    move-result v16

    .line 508
    if-eqz v16, :cond_1a

    .line 509
    .line 510
    invoke-virtual {v2}, LT0/f;->m()I

    .line 511
    .line 512
    .line 513
    invoke-virtual {v2}, LT0/f;->m()I

    .line 514
    .line 515
    .line 516
    :cond_1a
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 517
    .line 518
    .line 519
    move-result v16

    .line 520
    move/from16 p0, v0

    .line 521
    .line 522
    if-eqz v16, :cond_1b

    .line 523
    .line 524
    const/16 v0, 0x41

    .line 525
    .line 526
    invoke-virtual {v2, v0}, LT0/f;->u(I)V

    .line 527
    .line 528
    .line 529
    :cond_1b
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 530
    .line 531
    .line 532
    move-result v0

    .line 533
    if-eqz v0, :cond_1c

    .line 534
    .line 535
    invoke-static {v2}, LZ/p;->j(LT0/f;)V

    .line 536
    .line 537
    .line 538
    :cond_1c
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 539
    .line 540
    .line 541
    move-result v16

    .line 542
    if-eqz v16, :cond_1d

    .line 543
    .line 544
    invoke-static {v2}, LZ/p;->j(LT0/f;)V

    .line 545
    .line 546
    .line 547
    :cond_1d
    if-nez v0, :cond_1e

    .line 548
    .line 549
    if-eqz v16, :cond_1f

    .line 550
    .line 551
    :cond_1e
    invoke-virtual {v2}, LT0/f;->t()V

    .line 552
    .line 553
    .line 554
    :cond_1f
    invoke-virtual {v2}, LT0/f;->t()V

    .line 555
    .line 556
    .line 557
    invoke-virtual {v2}, LT0/f;->h()Z

    .line 558
    .line 559
    .line 560
    move-result v0

    .line 561
    if-eqz v0, :cond_20

    .line 562
    .line 563
    invoke-virtual {v2}, LT0/f;->t()V

    .line 564
    .line 565
    .line 566
    invoke-virtual {v2}, LT0/f;->m()I

    .line 567
    .line 568
    .line 569
    invoke-virtual {v2}, LT0/f;->m()I

    .line 570
    .line 571
    .line 572
    invoke-virtual {v2}, LT0/f;->m()I

    .line 573
    .line 574
    .line 575
    invoke-virtual {v2}, LT0/f;->m()I

    .line 576
    .line 577
    .line 578
    invoke-virtual {v2}, LT0/f;->m()I

    .line 579
    .line 580
    .line 581
    move-result v0

    .line 582
    invoke-virtual {v2}, LT0/f;->m()I

    .line 583
    .line 584
    .line 585
    move/from16 v22, v0

    .line 586
    .line 587
    move/from16 v21, v3

    .line 588
    .line 589
    move/from16 v19, v10

    .line 590
    .line 591
    move/from16 v10, v17

    .line 592
    .line 593
    move/from16 v0, p0

    .line 594
    .line 595
    goto :goto_15

    .line 596
    :cond_20
    move/from16 v0, p0

    .line 597
    .line 598
    move/from16 v21, v3

    .line 599
    .line 600
    move/from16 v19, v10

    .line 601
    .line 602
    move/from16 v22, v15

    .line 603
    .line 604
    move/from16 v10, v17

    .line 605
    .line 606
    goto :goto_15

    .line 607
    :cond_21
    move/from16 v22, v15

    .line 608
    .line 609
    const/4 v0, -0x1

    .line 610
    const/high16 v10, 0x3f800000    # 1.0f

    .line 611
    .line 612
    const/16 v19, -0x1

    .line 613
    .line 614
    const/16 v21, -0x1

    .line 615
    .line 616
    :goto_15
    new-instance v2, LZ/o;

    .line 617
    .line 618
    move-object v3, v2

    .line 619
    move/from16 v16, v20

    .line 620
    .line 621
    move v15, v1

    .line 622
    move/from16 v17, v24

    .line 623
    .line 624
    move/from16 v18, v25

    .line 625
    .line 626
    move/from16 v20, v0

    .line 627
    .line 628
    invoke-direct/range {v3 .. v22}, LZ/o;-><init>(IIIIIIFIIZZIIIZIIII)V

    .line 629
    .line 630
    .line 631
    return-object v2
.end method

.method public static j(LT0/f;)V
    .locals 2

    .line 1
    invoke-virtual {p0}, LT0/f;->m()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    add-int/lit8 v0, v0, 0x1

    .line 6
    .line 7
    const/16 v1, 0x8

    .line 8
    .line 9
    invoke-virtual {p0, v1}, LT0/f;->u(I)V

    .line 10
    .line 11
    .line 12
    const/4 v1, 0x0

    .line 13
    :goto_0
    if-ge v1, v0, :cond_0

    .line 14
    .line 15
    invoke-virtual {p0}, LT0/f;->m()I

    .line 16
    .line 17
    .line 18
    invoke-virtual {p0}, LT0/f;->m()I

    .line 19
    .line 20
    .line 21
    invoke-virtual {p0}, LT0/f;->t()V

    .line 22
    .line 23
    .line 24
    add-int/lit8 v1, v1, 0x1

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_0
    const/16 v0, 0x14

    .line 28
    .line 29
    invoke-virtual {p0, v0}, LT0/f;->u(I)V

    .line 30
    .line 31
    .line 32
    return-void
.end method

.method public static k([BI)I
    .locals 8

    .line 1
    sget-object v0, LZ/p;->c:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    const/4 v1, 0x0

    .line 5
    const/4 v2, 0x0

    .line 6
    const/4 v3, 0x0

    .line 7
    :cond_0
    :goto_0
    if-ge v2, p1, :cond_4

    .line 8
    .line 9
    :goto_1
    add-int/lit8 v4, p1, -0x2

    .line 10
    .line 11
    if-ge v2, v4, :cond_2

    .line 12
    .line 13
    :try_start_0
    aget-byte v4, p0, v2

    .line 14
    .line 15
    if-nez v4, :cond_1

    .line 16
    .line 17
    add-int/lit8 v4, v2, 0x1

    .line 18
    .line 19
    aget-byte v4, p0, v4

    .line 20
    .line 21
    if-nez v4, :cond_1

    .line 22
    .line 23
    add-int/lit8 v4, v2, 0x2

    .line 24
    .line 25
    aget-byte v4, p0, v4

    .line 26
    .line 27
    const/4 v5, 0x3

    .line 28
    if-ne v4, v5, :cond_1

    .line 29
    .line 30
    goto :goto_2

    .line 31
    :cond_1
    add-int/lit8 v2, v2, 0x1

    .line 32
    .line 33
    goto :goto_1

    .line 34
    :cond_2
    move v2, p1

    .line 35
    :goto_2
    if-ge v2, p1, :cond_0

    .line 36
    .line 37
    sget-object v4, LZ/p;->d:[I

    .line 38
    .line 39
    array-length v5, v4

    .line 40
    if-gt v5, v3, :cond_3

    .line 41
    .line 42
    array-length v5, v4

    .line 43
    mul-int/lit8 v5, v5, 0x2

    .line 44
    .line 45
    invoke-static {v4, v5}, Ljava/util/Arrays;->copyOf([II)[I

    .line 46
    .line 47
    .line 48
    move-result-object v4

    .line 49
    sput-object v4, LZ/p;->d:[I

    .line 50
    .line 51
    goto :goto_3

    .line 52
    :catchall_0
    move-exception p0

    .line 53
    goto :goto_5

    .line 54
    :cond_3
    :goto_3
    sget-object v4, LZ/p;->d:[I

    .line 55
    .line 56
    add-int/lit8 v5, v3, 0x1

    .line 57
    .line 58
    aput v2, v4, v3

    .line 59
    .line 60
    add-int/lit8 v2, v2, 0x3

    .line 61
    .line 62
    move v3, v5

    .line 63
    goto :goto_0

    .line 64
    :cond_4
    sub-int/2addr p1, v3

    .line 65
    const/4 v2, 0x0

    .line 66
    const/4 v4, 0x0

    .line 67
    const/4 v5, 0x0

    .line 68
    :goto_4
    if-ge v2, v3, :cond_5

    .line 69
    .line 70
    sget-object v6, LZ/p;->d:[I

    .line 71
    .line 72
    aget v6, v6, v2

    .line 73
    .line 74
    sub-int/2addr v6, v5

    .line 75
    invoke-static {p0, v5, p0, v4, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 76
    .line 77
    .line 78
    add-int/2addr v4, v6

    .line 79
    add-int/lit8 v7, v4, 0x1

    .line 80
    .line 81
    aput-byte v1, p0, v4

    .line 82
    .line 83
    add-int/lit8 v4, v4, 0x2

    .line 84
    .line 85
    aput-byte v1, p0, v7

    .line 86
    .line 87
    add-int/lit8 v6, v6, 0x3

    .line 88
    .line 89
    add-int/2addr v5, v6

    .line 90
    add-int/lit8 v2, v2, 0x1

    .line 91
    .line 92
    goto :goto_4

    .line 93
    :cond_5
    sub-int v1, p1, v4

    .line 94
    .line 95
    invoke-static {p0, v5, p0, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 96
    .line 97
    .line 98
    monitor-exit v0

    .line 99
    return p1

    .line 100
    :goto_5
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 101
    throw p0
.end method
