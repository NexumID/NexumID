.class public final Lq2/m;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:Ljava/lang/String;

.field public d:Ljava/lang/String;

.field public e:I

.field public final f:Ljava/util/ArrayList;

.field public g:Ljava/util/ArrayList;

.field public h:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, ""

    .line 5
    .line 6
    iput-object v0, p0, Lq2/m;->b:Ljava/lang/String;

    .line 7
    .line 8
    iput-object v0, p0, Lq2/m;->c:Ljava/lang/String;

    .line 9
    .line 10
    const/4 v1, -0x1

    .line 11
    iput v1, p0, Lq2/m;->e:I

    .line 12
    .line 13
    new-instance v1, Ljava/util/ArrayList;

    .line 14
    .line 15
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 16
    .line 17
    .line 18
    iput-object v1, p0, Lq2/m;->f:Ljava/util/ArrayList;

    .line 19
    .line 20
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 21
    .line 22
    .line 23
    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 10

    .line 1
    const-string v0, "name"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lq2/m;->g:Ljava/util/ArrayList;

    .line 7
    .line 8
    if-nez v0, :cond_0

    .line 9
    .line 10
    new-instance v0, Ljava/util/ArrayList;

    .line 11
    .line 12
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 13
    .line 14
    .line 15
    iput-object v0, p0, Lq2/m;->g:Ljava/util/ArrayList;

    .line 16
    .line 17
    :cond_0
    iget-object v0, p0, Lq2/m;->g:Ljava/util/ArrayList;

    .line 18
    .line 19
    invoke-static {v0}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 20
    .line 21
    .line 22
    const/4 v7, 0x1

    .line 23
    const/4 v8, 0x0

    .line 24
    const/4 v2, 0x0

    .line 25
    const/4 v3, 0x0

    .line 26
    const-string v4, " !\"#$&\'(),/:;<=>?@[]\\^`{|}~"

    .line 27
    .line 28
    const/4 v5, 0x0

    .line 29
    const/4 v6, 0x0

    .line 30
    const/16 v9, 0xdb

    .line 31
    .line 32
    move-object v1, p1

    .line 33
    invoke-static/range {v1 .. v9}, Lq2/b;->b(Ljava/lang/String;IILjava/lang/String;ZZZZI)Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    iget-object p1, p0, Lq2/m;->g:Ljava/util/ArrayList;

    .line 41
    .line 42
    invoke-static {p1}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    if-eqz p2, :cond_1

    .line 46
    .line 47
    const/4 v6, 0x1

    .line 48
    const/4 v7, 0x0

    .line 49
    const/4 v1, 0x0

    .line 50
    const/4 v2, 0x0

    .line 51
    const-string v3, " !\"#$&\'(),/:;<=>?@[]\\^`{|}~"

    .line 52
    .line 53
    const/4 v4, 0x0

    .line 54
    const/4 v5, 0x0

    .line 55
    const/16 v8, 0xdb

    .line 56
    .line 57
    move-object v0, p2

    .line 58
    invoke-static/range {v0 .. v8}, Lq2/b;->b(Ljava/lang/String;IILjava/lang/String;ZZZZI)Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object p2

    .line 62
    goto :goto_0

    .line 63
    :cond_1
    const/4 p2, 0x0

    .line 64
    :goto_0
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 65
    .line 66
    .line 67
    return-void
.end method

.method public final b()Lq2/n;
    .locals 14

    .line 1
    iget-object v1, p0, Lq2/m;->a:Ljava/lang/String;

    .line 2
    .line 3
    if-eqz v1, :cond_6

    .line 4
    .line 5
    iget-object v0, p0, Lq2/m;->b:Ljava/lang/String;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    const/4 v3, 0x7

    .line 9
    invoke-static {v0, v2, v2, v2, v3}, Lq2/b;->f(Ljava/lang/String;IIZI)Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v4

    .line 13
    iget-object v0, p0, Lq2/m;->c:Ljava/lang/String;

    .line 14
    .line 15
    invoke-static {v0, v2, v2, v2, v3}, Lq2/b;->f(Ljava/lang/String;IIZI)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v5

    .line 19
    iget-object v6, p0, Lq2/m;->d:Ljava/lang/String;

    .line 20
    .line 21
    if-eqz v6, :cond_5

    .line 22
    .line 23
    invoke-virtual {p0}, Lq2/m;->c()I

    .line 24
    .line 25
    .line 26
    move-result v7

    .line 27
    iget-object v0, p0, Lq2/m;->f:Ljava/util/ArrayList;

    .line 28
    .line 29
    new-instance v8, Ljava/util/ArrayList;

    .line 30
    .line 31
    const/16 v9, 0xa

    .line 32
    .line 33
    invoke-static {v0, v9}, LN1/k;->u0(Ljava/lang/Iterable;I)I

    .line 34
    .line 35
    .line 36
    move-result v10

    .line 37
    invoke-direct {v8, v10}, Ljava/util/ArrayList;-><init>(I)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 45
    .line 46
    .line 47
    move-result v10

    .line 48
    if-eqz v10, :cond_0

    .line 49
    .line 50
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object v10

    .line 54
    check-cast v10, Ljava/lang/String;

    .line 55
    .line 56
    invoke-static {v10, v2, v2, v2, v3}, Lq2/b;->f(Ljava/lang/String;IIZI)Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object v10

    .line 60
    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 61
    .line 62
    .line 63
    goto :goto_0

    .line 64
    :cond_0
    iget-object v0, p0, Lq2/m;->g:Ljava/util/ArrayList;

    .line 65
    .line 66
    const/4 v10, 0x0

    .line 67
    if-eqz v0, :cond_2

    .line 68
    .line 69
    new-instance v11, Ljava/util/ArrayList;

    .line 70
    .line 71
    invoke-static {v0, v9}, LN1/k;->u0(Ljava/lang/Iterable;I)I

    .line 72
    .line 73
    .line 74
    move-result v9

    .line 75
    invoke-direct {v11, v9}, Ljava/util/ArrayList;-><init>(I)V

    .line 76
    .line 77
    .line 78
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 79
    .line 80
    .line 81
    move-result-object v0

    .line 82
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 83
    .line 84
    .line 85
    move-result v9

    .line 86
    if-eqz v9, :cond_3

    .line 87
    .line 88
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 89
    .line 90
    .line 91
    move-result-object v9

    .line 92
    check-cast v9, Ljava/lang/String;

    .line 93
    .line 94
    if-eqz v9, :cond_1

    .line 95
    .line 96
    const/4 v12, 0x3

    .line 97
    const/4 v13, 0x1

    .line 98
    invoke-static {v9, v2, v2, v13, v12}, Lq2/b;->f(Ljava/lang/String;IIZI)Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object v9

    .line 102
    goto :goto_2

    .line 103
    :cond_1
    move-object v9, v10

    .line 104
    :goto_2
    invoke-virtual {v11, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 105
    .line 106
    .line 107
    goto :goto_1

    .line 108
    :cond_2
    move-object v11, v10

    .line 109
    :cond_3
    iget-object v0, p0, Lq2/m;->h:Ljava/lang/String;

    .line 110
    .line 111
    if-eqz v0, :cond_4

    .line 112
    .line 113
    invoke-static {v0, v2, v2, v2, v3}, Lq2/b;->f(Ljava/lang/String;IIZI)Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object v0

    .line 117
    move-object v10, v0

    .line 118
    :cond_4
    invoke-virtual {p0}, Lq2/m;->toString()Ljava/lang/String;

    .line 119
    .line 120
    .line 121
    move-result-object v9

    .line 122
    new-instance v12, Lq2/n;

    .line 123
    .line 124
    move-object v0, v12

    .line 125
    move-object v2, v4

    .line 126
    move-object v3, v5

    .line 127
    move-object v4, v6

    .line 128
    move v5, v7

    .line 129
    move-object v6, v8

    .line 130
    move-object v7, v11

    .line 131
    move-object v8, v10

    .line 132
    invoke-direct/range {v0 .. v9}, Lq2/n;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/util/ArrayList;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;)V

    .line 133
    .line 134
    .line 135
    return-object v12

    .line 136
    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 137
    .line 138
    const-string v1, "host == null"

    .line 139
    .line 140
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 141
    .line 142
    .line 143
    throw v0

    .line 144
    :cond_6
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 145
    .line 146
    const-string v1, "scheme == null"

    .line 147
    .line 148
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 149
    .line 150
    .line 151
    throw v0
.end method

.method public final c()I
    .locals 3

    .line 1
    iget v0, p0, Lq2/m;->e:I

    .line 2
    .line 3
    const/4 v1, -0x1

    .line 4
    if-eq v0, v1, :cond_0

    .line 5
    .line 6
    goto :goto_0

    .line 7
    :cond_0
    iget-object v0, p0, Lq2/m;->a:Ljava/lang/String;

    .line 8
    .line 9
    invoke-static {v0}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 10
    .line 11
    .line 12
    const-string v2, "http"

    .line 13
    .line 14
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    if-eqz v2, :cond_1

    .line 19
    .line 20
    const/16 v0, 0x50

    .line 21
    .line 22
    goto :goto_0

    .line 23
    :cond_1
    const-string v2, "https"

    .line 24
    .line 25
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    if-eqz v0, :cond_2

    .line 30
    .line 31
    const/16 v0, 0x1bb

    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_2
    const/4 v0, -0x1

    .line 35
    :goto_0
    return v0
.end method

.method public final d(Ljava/lang/String;)V
    .locals 2

    .line 1
    const-string v0, "host"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    const/4 v0, 0x7

    .line 7
    const/4 v1, 0x0

    .line 8
    invoke-static {p1, v1, v1, v1, v0}, Lq2/b;->f(Ljava/lang/String;IIZI)Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    invoke-static {v0}, Lk0/p;->r(Ljava/lang/String;)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    if-eqz v0, :cond_0

    .line 17
    .line 18
    iput-object v0, p0, Lq2/m;->d:Ljava/lang/String;

    .line 19
    .line 20
    return-void

    .line 21
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 22
    .line 23
    const-string v1, "unexpected host: "

    .line 24
    .line 25
    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    throw v0
.end method

.method public final e(Lq2/n;Ljava/lang/String;)V
    .locals 31

    .line 1
    move-object/from16 v6, p0

    .line 2
    .line 3
    move-object/from16 v0, p1

    .line 4
    .line 5
    move-object/from16 v5, p2

    .line 6
    .line 7
    const/4 v1, 0x6

    .line 8
    const/4 v4, 0x1

    .line 9
    sget-object v2, Lr2/b;->a:[B

    .line 10
    .line 11
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    .line 12
    .line 13
    .line 14
    move-result v2

    .line 15
    const/4 v3, 0x0

    .line 16
    invoke-static {v3, v2, v5}, Lr2/b;->m(IILjava/lang/String;)I

    .line 17
    .line 18
    .line 19
    move-result v2

    .line 20
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    .line 21
    .line 22
    .line 23
    move-result v7

    .line 24
    invoke-static {v2, v7, v5}, Lr2/b;->n(IILjava/lang/String;)I

    .line 25
    .line 26
    .line 27
    move-result v15

    .line 28
    sub-int v7, v15, v2

    .line 29
    .line 30
    const/4 v14, -0x1

    .line 31
    const/16 v13, 0x5b

    .line 32
    .line 33
    const/4 v8, 0x2

    .line 34
    const/16 v12, 0x3a

    .line 35
    .line 36
    if-ge v7, v8, :cond_1

    .line 37
    .line 38
    :cond_0
    :goto_0
    const/4 v7, -0x1

    .line 39
    goto :goto_3

    .line 40
    :cond_1
    invoke-virtual {v5, v2}, Ljava/lang/String;->charAt(I)C

    .line 41
    .line 42
    .line 43
    move-result v7

    .line 44
    const/16 v9, 0x61

    .line 45
    .line 46
    invoke-static {v7, v9}, LZ1/g;->f(II)I

    .line 47
    .line 48
    .line 49
    move-result v10

    .line 50
    const/16 v11, 0x41

    .line 51
    .line 52
    if-ltz v10, :cond_2

    .line 53
    .line 54
    const/16 v10, 0x7a

    .line 55
    .line 56
    invoke-static {v7, v10}, LZ1/g;->f(II)I

    .line 57
    .line 58
    .line 59
    move-result v10

    .line 60
    if-lez v10, :cond_3

    .line 61
    .line 62
    :cond_2
    invoke-static {v7, v11}, LZ1/g;->f(II)I

    .line 63
    .line 64
    .line 65
    move-result v10

    .line 66
    if-ltz v10, :cond_0

    .line 67
    .line 68
    const/16 v10, 0x5a

    .line 69
    .line 70
    invoke-static {v7, v10}, LZ1/g;->f(II)I

    .line 71
    .line 72
    .line 73
    move-result v7

    .line 74
    if-lez v7, :cond_3

    .line 75
    .line 76
    goto :goto_0

    .line 77
    :cond_3
    add-int/lit8 v7, v2, 0x1

    .line 78
    .line 79
    :goto_1
    if-ge v7, v15, :cond_0

    .line 80
    .line 81
    invoke-virtual {v5, v7}, Ljava/lang/String;->charAt(I)C

    .line 82
    .line 83
    .line 84
    move-result v10

    .line 85
    if-gt v9, v10, :cond_4

    .line 86
    .line 87
    const/16 v9, 0x7b

    .line 88
    .line 89
    if-ge v10, v9, :cond_4

    .line 90
    .line 91
    goto :goto_2

    .line 92
    :cond_4
    if-gt v11, v10, :cond_5

    .line 93
    .line 94
    if-ge v10, v13, :cond_5

    .line 95
    .line 96
    goto :goto_2

    .line 97
    :cond_5
    const/16 v9, 0x30

    .line 98
    .line 99
    if-gt v9, v10, :cond_6

    .line 100
    .line 101
    if-ge v10, v12, :cond_6

    .line 102
    .line 103
    goto :goto_2

    .line 104
    :cond_6
    const/16 v9, 0x2b

    .line 105
    .line 106
    if-ne v10, v9, :cond_7

    .line 107
    .line 108
    goto :goto_2

    .line 109
    :cond_7
    const/16 v9, 0x2d

    .line 110
    .line 111
    if-ne v10, v9, :cond_8

    .line 112
    .line 113
    goto :goto_2

    .line 114
    :cond_8
    const/16 v9, 0x2e

    .line 115
    .line 116
    if-ne v10, v9, :cond_9

    .line 117
    .line 118
    :goto_2
    add-int/2addr v7, v4

    .line 119
    const/16 v9, 0x61

    .line 120
    .line 121
    goto :goto_1

    .line 122
    :cond_9
    if-ne v10, v12, :cond_0

    .line 123
    .line 124
    :goto_3
    const-string v11, "http"

    .line 125
    .line 126
    const-string v10, "https"

    .line 127
    .line 128
    const-string v9, "this as java.lang.String\u2026ing(startIndex, endIndex)"

    .line 129
    .line 130
    if-eq v7, v14, :cond_c

    .line 131
    .line 132
    const-string v13, "https:"

    .line 133
    .line 134
    invoke-static {v2, v5, v13, v4}, Lh2/o;->z0(ILjava/lang/String;Ljava/lang/String;Z)Z

    .line 135
    .line 136
    .line 137
    move-result v13

    .line 138
    if-eqz v13, :cond_a

    .line 139
    .line 140
    iput-object v10, v6, Lq2/m;->a:Ljava/lang/String;

    .line 141
    .line 142
    add-int/2addr v2, v1

    .line 143
    goto :goto_4

    .line 144
    :cond_a
    const-string v1, "http:"

    .line 145
    .line 146
    invoke-static {v2, v5, v1, v4}, Lh2/o;->z0(ILjava/lang/String;Ljava/lang/String;Z)Z

    .line 147
    .line 148
    .line 149
    move-result v1

    .line 150
    if-eqz v1, :cond_b

    .line 151
    .line 152
    iput-object v11, v6, Lq2/m;->a:Ljava/lang/String;

    .line 153
    .line 154
    add-int/lit8 v2, v2, 0x5

    .line 155
    .line 156
    goto :goto_4

    .line 157
    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 158
    .line 159
    new-instance v1, Ljava/lang/StringBuilder;

    .line 160
    .line 161
    const-string v2, "Expected URL scheme \'http\' or \'https\' but was \'"

    .line 162
    .line 163
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 164
    .line 165
    .line 166
    invoke-virtual {v5, v3, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 167
    .line 168
    .line 169
    move-result-object v2

    .line 170
    invoke-static {v2, v9}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 171
    .line 172
    .line 173
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 174
    .line 175
    .line 176
    const/16 v2, 0x27

    .line 177
    .line 178
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 179
    .line 180
    .line 181
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 182
    .line 183
    .line 184
    move-result-object v1

    .line 185
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 186
    .line 187
    .line 188
    throw v0

    .line 189
    :cond_c
    if-eqz v0, :cond_2d

    .line 190
    .line 191
    iget-object v1, v0, Lq2/n;->a:Ljava/lang/String;

    .line 192
    .line 193
    iput-object v1, v6, Lq2/m;->a:Ljava/lang/String;

    .line 194
    .line 195
    :goto_4
    move v1, v2

    .line 196
    const/4 v7, 0x0

    .line 197
    :goto_5
    const/16 v13, 0x2f

    .line 198
    .line 199
    const/16 v3, 0x5c

    .line 200
    .line 201
    if-ge v1, v15, :cond_e

    .line 202
    .line 203
    invoke-virtual {v5, v1}, Ljava/lang/String;->charAt(I)C

    .line 204
    .line 205
    .line 206
    move-result v12

    .line 207
    if-eq v12, v3, :cond_d

    .line 208
    .line 209
    if-ne v12, v13, :cond_e

    .line 210
    .line 211
    :cond_d
    add-int/2addr v7, v4

    .line 212
    add-int/2addr v1, v4

    .line 213
    const/4 v3, 0x0

    .line 214
    const/16 v12, 0x3a

    .line 215
    .line 216
    goto :goto_5

    .line 217
    :cond_e
    iget-object v1, v6, Lq2/m;->f:Ljava/util/ArrayList;

    .line 218
    .line 219
    const/16 v4, 0x23

    .line 220
    .line 221
    if-ge v7, v8, :cond_13

    .line 222
    .line 223
    if-eqz v0, :cond_13

    .line 224
    .line 225
    iget-object v8, v6, Lq2/m;->a:Ljava/lang/String;

    .line 226
    .line 227
    iget-object v12, v0, Lq2/n;->a:Ljava/lang/String;

    .line 228
    .line 229
    invoke-static {v12, v8}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 230
    .line 231
    .line 232
    move-result v8

    .line 233
    if-nez v8, :cond_f

    .line 234
    .line 235
    goto :goto_7

    .line 236
    :cond_f
    invoke-virtual/range {p1 .. p1}, Lq2/n;->e()Ljava/lang/String;

    .line 237
    .line 238
    .line 239
    move-result-object v7

    .line 240
    iput-object v7, v6, Lq2/m;->b:Ljava/lang/String;

    .line 241
    .line 242
    invoke-virtual/range {p1 .. p1}, Lq2/n;->a()Ljava/lang/String;

    .line 243
    .line 244
    .line 245
    move-result-object v7

    .line 246
    iput-object v7, v6, Lq2/m;->c:Ljava/lang/String;

    .line 247
    .line 248
    iget-object v7, v0, Lq2/n;->d:Ljava/lang/String;

    .line 249
    .line 250
    iput-object v7, v6, Lq2/m;->d:Ljava/lang/String;

    .line 251
    .line 252
    iget v7, v0, Lq2/n;->e:I

    .line 253
    .line 254
    iput v7, v6, Lq2/m;->e:I

    .line 255
    .line 256
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 257
    .line 258
    .line 259
    invoke-virtual/range {p1 .. p1}, Lq2/n;->c()Ljava/util/ArrayList;

    .line 260
    .line 261
    .line 262
    move-result-object v7

    .line 263
    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 264
    .line 265
    .line 266
    if-eq v2, v15, :cond_10

    .line 267
    .line 268
    invoke-virtual {v5, v2}, Ljava/lang/String;->charAt(I)C

    .line 269
    .line 270
    .line 271
    move-result v7

    .line 272
    if-ne v7, v4, :cond_12

    .line 273
    .line 274
    :cond_10
    invoke-virtual/range {p1 .. p1}, Lq2/n;->d()Ljava/lang/String;

    .line 275
    .line 276
    .line 277
    move-result-object v17

    .line 278
    if-eqz v17, :cond_11

    .line 279
    .line 280
    const/16 v22, 0x0

    .line 281
    .line 282
    const/16 v25, 0xd3

    .line 283
    .line 284
    const/16 v18, 0x0

    .line 285
    .line 286
    const/16 v19, 0x0

    .line 287
    .line 288
    const-string v20, " \"\'<>#"

    .line 289
    .line 290
    const/16 v21, 0x1

    .line 291
    .line 292
    const/16 v23, 0x1

    .line 293
    .line 294
    const/16 v24, 0x0

    .line 295
    .line 296
    invoke-static/range {v17 .. v25}, Lq2/b;->b(Ljava/lang/String;IILjava/lang/String;ZZZZI)Ljava/lang/String;

    .line 297
    .line 298
    .line 299
    move-result-object v0

    .line 300
    invoke-static {v0}, Lq2/b;->g(Ljava/lang/String;)Ljava/util/ArrayList;

    .line 301
    .line 302
    .line 303
    move-result-object v0

    .line 304
    goto :goto_6

    .line 305
    :cond_11
    const/4 v0, 0x0

    .line 306
    :goto_6
    iput-object v0, v6, Lq2/m;->g:Ljava/util/ArrayList;

    .line 307
    .line 308
    :cond_12
    move-object/from16 v17, v1

    .line 309
    .line 310
    move v0, v15

    .line 311
    const/4 v10, 0x0

    .line 312
    goto/16 :goto_14

    .line 313
    .line 314
    :cond_13
    :goto_7
    add-int/2addr v2, v7

    .line 315
    const/4 v0, 0x0

    .line 316
    const/16 v17, 0x0

    .line 317
    .line 318
    :goto_8
    const-string v7, "@/\\?#"

    .line 319
    .line 320
    invoke-static {v2, v15, v5, v7}, Lr2/b;->e(IILjava/lang/String;Ljava/lang/String;)I

    .line 321
    .line 322
    .line 323
    move-result v12

    .line 324
    if-eq v12, v15, :cond_14

    .line 325
    .line 326
    invoke-virtual {v5, v12}, Ljava/lang/String;->charAt(I)C

    .line 327
    .line 328
    .line 329
    move-result v7

    .line 330
    goto :goto_9

    .line 331
    :cond_14
    const/4 v7, -0x1

    .line 332
    :goto_9
    if-eq v7, v14, :cond_19

    .line 333
    .line 334
    if-eq v7, v4, :cond_19

    .line 335
    .line 336
    if-eq v7, v13, :cond_19

    .line 337
    .line 338
    if-eq v7, v3, :cond_19

    .line 339
    .line 340
    const/16 v8, 0x3f

    .line 341
    .line 342
    if-eq v7, v8, :cond_19

    .line 343
    .line 344
    const/16 v4, 0x40

    .line 345
    .line 346
    if-eq v7, v4, :cond_15

    .line 347
    .line 348
    const/16 v4, 0x23

    .line 349
    .line 350
    goto :goto_8

    .line 351
    :cond_15
    const-string v4, "%40"

    .line 352
    .line 353
    if-nez v0, :cond_18

    .line 354
    .line 355
    const/16 v7, 0x3a

    .line 356
    .line 357
    invoke-static {v5, v7, v2, v12}, Lr2/b;->f(Ljava/lang/String;CII)I

    .line 358
    .line 359
    .line 360
    move-result v3

    .line 361
    const/16 v18, 0x0

    .line 362
    .line 363
    const/16 v19, 0x0

    .line 364
    .line 365
    const-string v20, " \"\':;<=>@[]^`{}|/\\?#"

    .line 366
    .line 367
    const/16 v21, 0x1

    .line 368
    .line 369
    const/16 v22, 0x0

    .line 370
    .line 371
    const/16 v23, 0xf0

    .line 372
    .line 373
    const/16 v24, 0x3a

    .line 374
    .line 375
    move-object/from16 v7, p2

    .line 376
    .line 377
    const/16 v25, 0x3f

    .line 378
    .line 379
    move v8, v2

    .line 380
    move-object v2, v9

    .line 381
    move v9, v3

    .line 382
    move-object/from16 v26, v10

    .line 383
    .line 384
    move-object/from16 v10, v20

    .line 385
    .line 386
    move-object/from16 v27, v11

    .line 387
    .line 388
    move/from16 v11, v21

    .line 389
    .line 390
    move/from16 v28, v12

    .line 391
    .line 392
    move/from16 v12, v22

    .line 393
    .line 394
    move/from16 v13, v18

    .line 395
    .line 396
    move/from16 v14, v19

    .line 397
    .line 398
    move/from16 p1, v0

    .line 399
    .line 400
    move v0, v15

    .line 401
    move/from16 v15, v23

    .line 402
    .line 403
    invoke-static/range {v7 .. v15}, Lq2/b;->b(Ljava/lang/String;IILjava/lang/String;ZZZZI)Ljava/lang/String;

    .line 404
    .line 405
    .line 406
    move-result-object v7

    .line 407
    if-eqz v17, :cond_16

    .line 408
    .line 409
    new-instance v8, Ljava/lang/StringBuilder;

    .line 410
    .line 411
    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 412
    .line 413
    .line 414
    iget-object v9, v6, Lq2/m;->b:Ljava/lang/String;

    .line 415
    .line 416
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 417
    .line 418
    .line 419
    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 420
    .line 421
    .line 422
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 423
    .line 424
    .line 425
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 426
    .line 427
    .line 428
    move-result-object v7

    .line 429
    :cond_16
    iput-object v7, v6, Lq2/m;->b:Ljava/lang/String;

    .line 430
    .line 431
    move/from16 v4, v28

    .line 432
    .line 433
    if-eq v3, v4, :cond_17

    .line 434
    .line 435
    const/4 v7, 0x1

    .line 436
    add-int/lit8 v8, v3, 0x1

    .line 437
    .line 438
    const/4 v13, 0x0

    .line 439
    const/4 v14, 0x0

    .line 440
    const-string v10, " \"\':;<=>@[]^`{}|/\\?#"

    .line 441
    .line 442
    const/4 v11, 0x1

    .line 443
    const/4 v12, 0x0

    .line 444
    const/16 v15, 0xf0

    .line 445
    .line 446
    move-object/from16 v7, p2

    .line 447
    .line 448
    move v9, v4

    .line 449
    invoke-static/range {v7 .. v15}, Lq2/b;->b(Ljava/lang/String;IILjava/lang/String;ZZZZI)Ljava/lang/String;

    .line 450
    .line 451
    .line 452
    move-result-object v3

    .line 453
    iput-object v3, v6, Lq2/m;->c:Ljava/lang/String;

    .line 454
    .line 455
    const/4 v3, 0x1

    .line 456
    goto :goto_a

    .line 457
    :cond_17
    move/from16 v3, p1

    .line 458
    .line 459
    :goto_a
    const/4 v7, 0x1

    .line 460
    const/16 v17, 0x1

    .line 461
    .line 462
    move/from16 v30, v3

    .line 463
    .line 464
    move-object v3, v2

    .line 465
    move/from16 v2, v30

    .line 466
    .line 467
    goto :goto_b

    .line 468
    :cond_18
    move/from16 p1, v0

    .line 469
    .line 470
    move-object v3, v9

    .line 471
    move-object/from16 v26, v10

    .line 472
    .line 473
    move-object/from16 v27, v11

    .line 474
    .line 475
    move v0, v15

    .line 476
    move v15, v12

    .line 477
    new-instance v14, Ljava/lang/StringBuilder;

    .line 478
    .line 479
    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    .line 480
    .line 481
    .line 482
    iget-object v7, v6, Lq2/m;->c:Ljava/lang/String;

    .line 483
    .line 484
    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 485
    .line 486
    .line 487
    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 488
    .line 489
    .line 490
    const/4 v13, 0x0

    .line 491
    const/4 v4, 0x0

    .line 492
    const-string v10, " \"\':;<=>@[]^`{}|/\\?#"

    .line 493
    .line 494
    const/4 v11, 0x1

    .line 495
    const/4 v12, 0x0

    .line 496
    const/16 v16, 0xf0

    .line 497
    .line 498
    move-object/from16 v7, p2

    .line 499
    .line 500
    move v8, v2

    .line 501
    move v9, v15

    .line 502
    move-object v2, v14

    .line 503
    move v14, v4

    .line 504
    move v4, v15

    .line 505
    move/from16 v15, v16

    .line 506
    .line 507
    invoke-static/range {v7 .. v15}, Lq2/b;->b(Ljava/lang/String;IILjava/lang/String;ZZZZI)Ljava/lang/String;

    .line 508
    .line 509
    .line 510
    move-result-object v7

    .line 511
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 512
    .line 513
    .line 514
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 515
    .line 516
    .line 517
    move-result-object v2

    .line 518
    iput-object v2, v6, Lq2/m;->c:Ljava/lang/String;

    .line 519
    .line 520
    move/from16 v2, p1

    .line 521
    .line 522
    const/4 v7, 0x1

    .line 523
    :goto_b
    add-int/2addr v4, v7

    .line 524
    move v15, v0

    .line 525
    move v0, v2

    .line 526
    move-object v9, v3

    .line 527
    move v2, v4

    .line 528
    move-object/from16 v10, v26

    .line 529
    .line 530
    move-object/from16 v11, v27

    .line 531
    .line 532
    const/16 v3, 0x5c

    .line 533
    .line 534
    const/16 v4, 0x23

    .line 535
    .line 536
    const/16 v13, 0x2f

    .line 537
    .line 538
    const/4 v14, -0x1

    .line 539
    goto/16 :goto_8

    .line 540
    .line 541
    :cond_19
    move-object v3, v9

    .line 542
    move-object/from16 v26, v10

    .line 543
    .line 544
    move-object/from16 v27, v11

    .line 545
    .line 546
    move v4, v12

    .line 547
    move v0, v15

    .line 548
    move v12, v2

    .line 549
    :goto_c
    if-ge v12, v4, :cond_1e

    .line 550
    .line 551
    invoke-virtual {v5, v12}, Ljava/lang/String;->charAt(I)C

    .line 552
    .line 553
    .line 554
    move-result v7

    .line 555
    const/16 v8, 0x5b

    .line 556
    .line 557
    if-ne v7, v8, :cond_1c

    .line 558
    .line 559
    :cond_1a
    const/4 v7, 0x1

    .line 560
    add-int/2addr v12, v7

    .line 561
    if-ge v12, v4, :cond_1b

    .line 562
    .line 563
    invoke-virtual {v5, v12}, Ljava/lang/String;->charAt(I)C

    .line 564
    .line 565
    .line 566
    move-result v7

    .line 567
    const/16 v9, 0x5d

    .line 568
    .line 569
    if-ne v7, v9, :cond_1a

    .line 570
    .line 571
    :cond_1b
    const/4 v7, 0x1

    .line 572
    const/16 v9, 0x3a

    .line 573
    .line 574
    goto :goto_d

    .line 575
    :cond_1c
    const/16 v9, 0x3a

    .line 576
    .line 577
    if-ne v7, v9, :cond_1d

    .line 578
    .line 579
    move v15, v12

    .line 580
    const/4 v7, 0x1

    .line 581
    goto :goto_e

    .line 582
    :cond_1d
    const/4 v7, 0x1

    .line 583
    :goto_d
    add-int/2addr v12, v7

    .line 584
    goto :goto_c

    .line 585
    :cond_1e
    const/4 v7, 0x1

    .line 586
    move v15, v4

    .line 587
    :goto_e
    add-int/lit8 v14, v15, 0x1

    .line 588
    .line 589
    const/4 v7, 0x4

    .line 590
    const/16 v13, 0x22

    .line 591
    .line 592
    if-ge v14, v4, :cond_21

    .line 593
    .line 594
    const/4 v8, 0x0

    .line 595
    invoke-static {v5, v2, v15, v8, v7}, Lq2/b;->f(Ljava/lang/String;IIZI)Ljava/lang/String;

    .line 596
    .line 597
    .line 598
    move-result-object v7

    .line 599
    invoke-static {v7}, Lk0/p;->r(Ljava/lang/String;)Ljava/lang/String;

    .line 600
    .line 601
    .line 602
    move-result-object v7

    .line 603
    iput-object v7, v6, Lq2/m;->d:Ljava/lang/String;

    .line 604
    .line 605
    :try_start_0
    const-string v10, ""
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_1

    .line 606
    .line 607
    const/16 v16, 0xf8

    .line 608
    .line 609
    const/4 v11, 0x0

    .line 610
    const/4 v12, 0x0

    .line 611
    const/16 v17, 0x0

    .line 612
    .line 613
    const/16 v18, 0x0

    .line 614
    .line 615
    move-object/from16 v7, p2

    .line 616
    .line 617
    move v8, v14

    .line 618
    move v9, v4

    .line 619
    move/from16 v13, v17

    .line 620
    .line 621
    move/from16 v29, v14

    .line 622
    .line 623
    move/from16 v14, v18

    .line 624
    .line 625
    move-object/from16 v17, v1

    .line 626
    .line 627
    move v1, v15

    .line 628
    move/from16 v15, v16

    .line 629
    .line 630
    :try_start_1
    invoke-static/range {v7 .. v15}, Lq2/b;->b(Ljava/lang/String;IILjava/lang/String;ZZZZI)Ljava/lang/String;

    .line 631
    .line 632
    .line 633
    move-result-object v7

    .line 634
    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 635
    .line 636
    .line 637
    move-result v14
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    .line 638
    const/4 v7, 0x1

    .line 639
    if-gt v7, v14, :cond_1f

    .line 640
    .line 641
    const/high16 v7, 0x10000

    .line 642
    .line 643
    if-ge v14, v7, :cond_1f

    .line 644
    .line 645
    goto :goto_11

    .line 646
    :catch_0
    :goto_f
    nop

    .line 647
    goto :goto_10

    .line 648
    :catch_1
    move-object/from16 v17, v1

    .line 649
    .line 650
    move/from16 v29, v14

    .line 651
    .line 652
    move v1, v15

    .line 653
    goto :goto_f

    .line 654
    :cond_1f
    :goto_10
    const/4 v14, -0x1

    .line 655
    :goto_11
    iput v14, v6, Lq2/m;->e:I

    .line 656
    .line 657
    const/4 v8, -0x1

    .line 658
    if-eq v14, v8, :cond_20

    .line 659
    .line 660
    const/16 v9, 0x22

    .line 661
    .line 662
    const/4 v10, 0x0

    .line 663
    goto :goto_13

    .line 664
    :cond_20
    new-instance v0, Ljava/lang/StringBuilder;

    .line 665
    .line 666
    const-string v1, "Invalid URL port: \""

    .line 667
    .line 668
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 669
    .line 670
    .line 671
    move/from16 v15, v29

    .line 672
    .line 673
    invoke-virtual {v5, v15, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 674
    .line 675
    .line 676
    move-result-object v1

    .line 677
    invoke-static {v1, v3}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 678
    .line 679
    .line 680
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 681
    .line 682
    .line 683
    const/16 v9, 0x22

    .line 684
    .line 685
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 686
    .line 687
    .line 688
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 689
    .line 690
    .line 691
    move-result-object v0

    .line 692
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 693
    .line 694
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 695
    .line 696
    .line 697
    move-result-object v0

    .line 698
    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 699
    .line 700
    .line 701
    throw v1

    .line 702
    :cond_21
    move-object/from16 v17, v1

    .line 703
    .line 704
    move v1, v15

    .line 705
    const/4 v8, -0x1

    .line 706
    const/16 v9, 0x22

    .line 707
    .line 708
    const/4 v10, 0x0

    .line 709
    invoke-static {v5, v2, v1, v10, v7}, Lq2/b;->f(Ljava/lang/String;IIZI)Ljava/lang/String;

    .line 710
    .line 711
    .line 712
    move-result-object v7

    .line 713
    invoke-static {v7}, Lk0/p;->r(Ljava/lang/String;)Ljava/lang/String;

    .line 714
    .line 715
    .line 716
    move-result-object v7

    .line 717
    iput-object v7, v6, Lq2/m;->d:Ljava/lang/String;

    .line 718
    .line 719
    iget-object v7, v6, Lq2/m;->a:Ljava/lang/String;

    .line 720
    .line 721
    invoke-static {v7}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 722
    .line 723
    .line 724
    move-object/from16 v11, v27

    .line 725
    .line 726
    invoke-virtual {v7, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 727
    .line 728
    .line 729
    move-result v11

    .line 730
    if-eqz v11, :cond_22

    .line 731
    .line 732
    const/16 v14, 0x50

    .line 733
    .line 734
    goto :goto_12

    .line 735
    :cond_22
    move-object/from16 v11, v26

    .line 736
    .line 737
    invoke-virtual {v7, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 738
    .line 739
    .line 740
    move-result v7

    .line 741
    if-eqz v7, :cond_23

    .line 742
    .line 743
    const/16 v14, 0x1bb

    .line 744
    .line 745
    goto :goto_12

    .line 746
    :cond_23
    const/4 v14, -0x1

    .line 747
    :goto_12
    iput v14, v6, Lq2/m;->e:I

    .line 748
    .line 749
    :goto_13
    iget-object v7, v6, Lq2/m;->d:Ljava/lang/String;

    .line 750
    .line 751
    if-eqz v7, :cond_2c

    .line 752
    .line 753
    move v2, v4

    .line 754
    :goto_14
    const-string v1, "?#"

    .line 755
    .line 756
    invoke-static {v2, v0, v5, v1}, Lr2/b;->e(IILjava/lang/String;Ljava/lang/String;)I

    .line 757
    .line 758
    .line 759
    move-result v7

    .line 760
    if-ne v2, v7, :cond_25

    .line 761
    .line 762
    :cond_24
    move v15, v0

    .line 763
    move-object v13, v5

    .line 764
    const/16 v14, 0x23

    .line 765
    .line 766
    const/16 v16, 0x1

    .line 767
    .line 768
    goto :goto_19

    .line 769
    :cond_25
    invoke-virtual {v5, v2}, Ljava/lang/String;->charAt(I)C

    .line 770
    .line 771
    .line 772
    move-result v1

    .line 773
    const-string v3, ""

    .line 774
    .line 775
    const/16 v4, 0x2f

    .line 776
    .line 777
    if-eq v1, v4, :cond_26

    .line 778
    .line 779
    const/16 v4, 0x5c

    .line 780
    .line 781
    if-ne v1, v4, :cond_27

    .line 782
    .line 783
    :cond_26
    move-object/from16 v8, v17

    .line 784
    .line 785
    const/4 v4, 0x1

    .line 786
    goto :goto_15

    .line 787
    :cond_27
    invoke-virtual/range {v17 .. v17}, Ljava/util/ArrayList;->size()I

    .line 788
    .line 789
    .line 790
    move-result v1

    .line 791
    const/4 v4, 0x1

    .line 792
    sub-int/2addr v1, v4

    .line 793
    move-object/from16 v8, v17

    .line 794
    .line 795
    invoke-virtual {v8, v1, v3}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 796
    .line 797
    .line 798
    goto :goto_16

    .line 799
    :goto_15
    invoke-virtual {v8}, Ljava/util/ArrayList;->clear()V

    .line 800
    .line 801
    .line 802
    invoke-virtual {v8, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 803
    .line 804
    .line 805
    add-int/2addr v2, v4

    .line 806
    :goto_16
    if-ge v2, v7, :cond_24

    .line 807
    .line 808
    const-string v1, "/\\"

    .line 809
    .line 810
    invoke-static {v2, v7, v5, v1}, Lr2/b;->e(IILjava/lang/String;Ljava/lang/String;)I

    .line 811
    .line 812
    .line 813
    move-result v8

    .line 814
    if-ge v8, v7, :cond_28

    .line 815
    .line 816
    const/4 v9, 0x1

    .line 817
    goto :goto_17

    .line 818
    :cond_28
    const/4 v9, 0x0

    .line 819
    :goto_17
    const/4 v11, 0x1

    .line 820
    move v15, v0

    .line 821
    move-object/from16 v0, p0

    .line 822
    .line 823
    move-object/from16 v1, p2

    .line 824
    .line 825
    move v3, v8

    .line 826
    const/16 v14, 0x23

    .line 827
    .line 828
    const/16 v16, 0x1

    .line 829
    .line 830
    move v4, v9

    .line 831
    move-object v13, v5

    .line 832
    move v5, v11

    .line 833
    invoke-virtual/range {v0 .. v5}, Lq2/m;->g(Ljava/lang/String;IIZZ)V

    .line 834
    .line 835
    .line 836
    if-eqz v9, :cond_29

    .line 837
    .line 838
    add-int/lit8 v2, v8, 0x1

    .line 839
    .line 840
    :goto_18
    move-object v5, v13

    .line 841
    move v0, v15

    .line 842
    const/4 v4, 0x1

    .line 843
    goto :goto_16

    .line 844
    :cond_29
    move v2, v8

    .line 845
    goto :goto_18

    .line 846
    :goto_19
    if-ge v7, v15, :cond_2a

    .line 847
    .line 848
    invoke-virtual {v13, v7}, Ljava/lang/String;->charAt(I)C

    .line 849
    .line 850
    .line 851
    move-result v0

    .line 852
    const/16 v1, 0x3f

    .line 853
    .line 854
    if-ne v0, v1, :cond_2a

    .line 855
    .line 856
    invoke-static {v13, v14, v7, v15}, Lr2/b;->f(Ljava/lang/String;CII)I

    .line 857
    .line 858
    .line 859
    move-result v0

    .line 860
    add-int/lit8 v8, v7, 0x1

    .line 861
    .line 862
    const/4 v1, 0x1

    .line 863
    const/4 v2, 0x0

    .line 864
    const-string v10, " \"\'<>#"

    .line 865
    .line 866
    const/4 v11, 0x1

    .line 867
    const/4 v12, 0x0

    .line 868
    const/16 v3, 0xd0

    .line 869
    .line 870
    move-object/from16 v7, p2

    .line 871
    .line 872
    move v9, v0

    .line 873
    move-object v4, v13

    .line 874
    move v13, v1

    .line 875
    const/16 v1, 0x23

    .line 876
    .line 877
    move v14, v2

    .line 878
    move v2, v15

    .line 879
    move v15, v3

    .line 880
    invoke-static/range {v7 .. v15}, Lq2/b;->b(Ljava/lang/String;IILjava/lang/String;ZZZZI)Ljava/lang/String;

    .line 881
    .line 882
    .line 883
    move-result-object v3

    .line 884
    invoke-static {v3}, Lq2/b;->g(Ljava/lang/String;)Ljava/util/ArrayList;

    .line 885
    .line 886
    .line 887
    move-result-object v3

    .line 888
    iput-object v3, v6, Lq2/m;->g:Ljava/util/ArrayList;

    .line 889
    .line 890
    move v7, v0

    .line 891
    goto :goto_1a

    .line 892
    :cond_2a
    move-object v4, v13

    .line 893
    move v2, v15

    .line 894
    const/16 v1, 0x23

    .line 895
    .line 896
    :goto_1a
    if-ge v7, v2, :cond_2b

    .line 897
    .line 898
    invoke-virtual {v4, v7}, Ljava/lang/String;->charAt(I)C

    .line 899
    .line 900
    .line 901
    move-result v0

    .line 902
    if-ne v0, v1, :cond_2b

    .line 903
    .line 904
    add-int/lit8 v8, v7, 0x1

    .line 905
    .line 906
    const/4 v13, 0x0

    .line 907
    const/4 v14, 0x1

    .line 908
    const-string v10, ""

    .line 909
    .line 910
    const/4 v11, 0x1

    .line 911
    const/4 v12, 0x0

    .line 912
    const/16 v15, 0xb0

    .line 913
    .line 914
    move-object/from16 v7, p2

    .line 915
    .line 916
    move v9, v2

    .line 917
    invoke-static/range {v7 .. v15}, Lq2/b;->b(Ljava/lang/String;IILjava/lang/String;ZZZZI)Ljava/lang/String;

    .line 918
    .line 919
    .line 920
    move-result-object v0

    .line 921
    iput-object v0, v6, Lq2/m;->h:Ljava/lang/String;

    .line 922
    .line 923
    :cond_2b
    return-void

    .line 924
    :cond_2c
    move-object v4, v5

    .line 925
    new-instance v0, Ljava/lang/StringBuilder;

    .line 926
    .line 927
    const-string v5, "Invalid URL host: \""

    .line 928
    .line 929
    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 930
    .line 931
    .line 932
    invoke-virtual {v4, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 933
    .line 934
    .line 935
    move-result-object v1

    .line 936
    invoke-static {v1, v3}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 937
    .line 938
    .line 939
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 940
    .line 941
    .line 942
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 943
    .line 944
    .line 945
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 946
    .line 947
    .line 948
    move-result-object v0

    .line 949
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 950
    .line 951
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 952
    .line 953
    .line 954
    move-result-object v0

    .line 955
    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 956
    .line 957
    .line 958
    throw v1

    .line 959
    :cond_2d
    move-object v4, v5

    .line 960
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    .line 961
    .line 962
    .line 963
    move-result v0

    .line 964
    if-le v0, v1, :cond_2e

    .line 965
    .line 966
    invoke-static {v1, v4}, Lh2/g;->W0(ILjava/lang/String;)Ljava/lang/String;

    .line 967
    .line 968
    .line 969
    move-result-object v0

    .line 970
    const-string v1, "..."

    .line 971
    .line 972
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 973
    .line 974
    .line 975
    move-result-object v0

    .line 976
    goto :goto_1b

    .line 977
    :cond_2e
    move-object v0, v4

    .line 978
    :goto_1b
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 979
    .line 980
    new-instance v2, Ljava/lang/StringBuilder;

    .line 981
    .line 982
    const-string v3, "Expected URL scheme \'http\' or \'https\' but no scheme was found for "

    .line 983
    .line 984
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 985
    .line 986
    .line 987
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 988
    .line 989
    .line 990
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 991
    .line 992
    .line 993
    move-result-object v0

    .line 994
    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 995
    .line 996
    .line 997
    throw v1
.end method

.method public final f(I)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    if-gt v0, p1, :cond_0

    .line 3
    .line 4
    const/high16 v0, 0x10000

    .line 5
    .line 6
    if-ge p1, v0, :cond_0

    .line 7
    .line 8
    iput p1, p0, Lq2/m;->e:I

    .line 9
    .line 10
    return-void

    .line 11
    :cond_0
    const-string v0, "unexpected port: "

    .line 12
    .line 13
    invoke-static {p1, v0}, LE/h;->k(ILjava/lang/String;)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 18
    .line 19
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    throw v0
.end method

.method public final g(Ljava/lang/String;IIZZ)V
    .locals 9

    .line 1
    const/4 v6, 0x0

    .line 2
    const/4 v7, 0x0

    .line 3
    const-string v3, " \"<>^`{}|/\\?#"

    .line 4
    .line 5
    const/4 v5, 0x0

    .line 6
    const/16 v8, 0xf0

    .line 7
    .line 8
    move-object v0, p1

    .line 9
    move v1, p2

    .line 10
    move v2, p3

    .line 11
    move v4, p5

    .line 12
    invoke-static/range {v0 .. v8}, Lq2/b;->b(Ljava/lang/String;IILjava/lang/String;ZZZZI)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    const-string p2, "."

    .line 17
    .line 18
    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 19
    .line 20
    .line 21
    move-result p2

    .line 22
    if-nez p2, :cond_6

    .line 23
    .line 24
    const-string p2, "%2e"

    .line 25
    .line 26
    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 27
    .line 28
    .line 29
    move-result p2

    .line 30
    if-eqz p2, :cond_0

    .line 31
    .line 32
    goto/16 :goto_2

    .line 33
    .line 34
    :cond_0
    const-string p2, ".."

    .line 35
    .line 36
    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 37
    .line 38
    .line 39
    move-result p2

    .line 40
    iget-object p3, p0, Lq2/m;->f:Ljava/util/ArrayList;

    .line 41
    .line 42
    const-string p5, ""

    .line 43
    .line 44
    if-nez p2, :cond_4

    .line 45
    .line 46
    const-string p2, "%2e."

    .line 47
    .line 48
    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 49
    .line 50
    .line 51
    move-result p2

    .line 52
    if-nez p2, :cond_4

    .line 53
    .line 54
    const-string p2, ".%2e"

    .line 55
    .line 56
    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 57
    .line 58
    .line 59
    move-result p2

    .line 60
    if-nez p2, :cond_4

    .line 61
    .line 62
    const-string p2, "%2e%2e"

    .line 63
    .line 64
    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 65
    .line 66
    .line 67
    move-result p2

    .line 68
    if-eqz p2, :cond_1

    .line 69
    .line 70
    goto :goto_1

    .line 71
    :cond_1
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    .line 72
    .line 73
    .line 74
    move-result p2

    .line 75
    add-int/lit8 p2, p2, -0x1

    .line 76
    .line 77
    invoke-virtual {p3, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object p2

    .line 81
    check-cast p2, Ljava/lang/CharSequence;

    .line 82
    .line 83
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    .line 84
    .line 85
    .line 86
    move-result p2

    .line 87
    if-nez p2, :cond_2

    .line 88
    .line 89
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    .line 90
    .line 91
    .line 92
    move-result p2

    .line 93
    add-int/lit8 p2, p2, -0x1

    .line 94
    .line 95
    invoke-virtual {p3, p2, p1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    goto :goto_0

    .line 99
    :cond_2
    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 100
    .line 101
    .line 102
    :goto_0
    if-eqz p4, :cond_3

    .line 103
    .line 104
    invoke-virtual {p3, p5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 105
    .line 106
    .line 107
    :cond_3
    return-void

    .line 108
    :cond_4
    :goto_1
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    .line 109
    .line 110
    .line 111
    move-result p1

    .line 112
    add-int/lit8 p1, p1, -0x1

    .line 113
    .line 114
    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 115
    .line 116
    .line 117
    move-result-object p1

    .line 118
    check-cast p1, Ljava/lang/String;

    .line 119
    .line 120
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 121
    .line 122
    .line 123
    move-result p1

    .line 124
    if-nez p1, :cond_5

    .line 125
    .line 126
    invoke-virtual {p3}, Ljava/util/ArrayList;->isEmpty()Z

    .line 127
    .line 128
    .line 129
    move-result p1

    .line 130
    if-nez p1, :cond_5

    .line 131
    .line 132
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    .line 133
    .line 134
    .line 135
    move-result p1

    .line 136
    add-int/lit8 p1, p1, -0x1

    .line 137
    .line 138
    invoke-virtual {p3, p1, p5}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 139
    .line 140
    .line 141
    goto :goto_2

    .line 142
    :cond_5
    invoke-virtual {p3, p5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 143
    .line 144
    .line 145
    :cond_6
    :goto_2
    return-void
.end method

.method public final h(Ljava/lang/String;)V
    .locals 2

    .line 1
    const-string v0, "scheme"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    const-string v0, "http"

    .line 7
    .line 8
    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    if-eqz v1, :cond_0

    .line 13
    .line 14
    iput-object v0, p0, Lq2/m;->a:Ljava/lang/String;

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    const-string v0, "https"

    .line 18
    .line 19
    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 20
    .line 21
    .line 22
    move-result v1

    .line 23
    if-eqz v1, :cond_1

    .line 24
    .line 25
    iput-object v0, p0, Lq2/m;->a:Ljava/lang/String;

    .line 26
    .line 27
    :goto_0
    return-void

    .line 28
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 29
    .line 30
    const-string v1, "unexpected scheme: "

    .line 31
    .line 32
    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    throw v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 6

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lq2/m;->a:Ljava/lang/String;

    .line 7
    .line 8
    if-eqz v1, :cond_0

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const-string v1, "://"

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    goto :goto_0

    .line 19
    :cond_0
    const-string v1, "//"

    .line 20
    .line 21
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    :goto_0
    iget-object v1, p0, Lq2/m;->b:Ljava/lang/String;

    .line 25
    .line 26
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 27
    .line 28
    .line 29
    move-result v1

    .line 30
    const/16 v2, 0x3a

    .line 31
    .line 32
    if-lez v1, :cond_1

    .line 33
    .line 34
    goto :goto_1

    .line 35
    :cond_1
    iget-object v1, p0, Lq2/m;->c:Ljava/lang/String;

    .line 36
    .line 37
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 38
    .line 39
    .line 40
    move-result v1

    .line 41
    if-lez v1, :cond_3

    .line 42
    .line 43
    :goto_1
    iget-object v1, p0, Lq2/m;->b:Ljava/lang/String;

    .line 44
    .line 45
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    iget-object v1, p0, Lq2/m;->c:Ljava/lang/String;

    .line 49
    .line 50
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 51
    .line 52
    .line 53
    move-result v1

    .line 54
    if-lez v1, :cond_2

    .line 55
    .line 56
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 57
    .line 58
    .line 59
    iget-object v1, p0, Lq2/m;->c:Ljava/lang/String;

    .line 60
    .line 61
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 62
    .line 63
    .line 64
    :cond_2
    const/16 v1, 0x40

    .line 65
    .line 66
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 67
    .line 68
    .line 69
    :cond_3
    iget-object v1, p0, Lq2/m;->d:Ljava/lang/String;

    .line 70
    .line 71
    if-eqz v1, :cond_5

    .line 72
    .line 73
    invoke-static {v1, v2}, Lh2/g;->C0(Ljava/lang/CharSequence;C)Z

    .line 74
    .line 75
    .line 76
    move-result v1

    .line 77
    if-eqz v1, :cond_4

    .line 78
    .line 79
    const/16 v1, 0x5b

    .line 80
    .line 81
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 82
    .line 83
    .line 84
    iget-object v1, p0, Lq2/m;->d:Ljava/lang/String;

    .line 85
    .line 86
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    .line 88
    .line 89
    const/16 v1, 0x5d

    .line 90
    .line 91
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 92
    .line 93
    .line 94
    goto :goto_2

    .line 95
    :cond_4
    iget-object v1, p0, Lq2/m;->d:Ljava/lang/String;

    .line 96
    .line 97
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 98
    .line 99
    .line 100
    :cond_5
    :goto_2
    iget v1, p0, Lq2/m;->e:I

    .line 101
    .line 102
    const/4 v3, -0x1

    .line 103
    if-ne v1, v3, :cond_6

    .line 104
    .line 105
    iget-object v1, p0, Lq2/m;->a:Ljava/lang/String;

    .line 106
    .line 107
    if-eqz v1, :cond_a

    .line 108
    .line 109
    :cond_6
    invoke-virtual {p0}, Lq2/m;->c()I

    .line 110
    .line 111
    .line 112
    move-result v1

    .line 113
    iget-object v4, p0, Lq2/m;->a:Ljava/lang/String;

    .line 114
    .line 115
    if-eqz v4, :cond_9

    .line 116
    .line 117
    const-string v5, "http"

    .line 118
    .line 119
    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 120
    .line 121
    .line 122
    move-result v5

    .line 123
    if-eqz v5, :cond_7

    .line 124
    .line 125
    const/16 v3, 0x50

    .line 126
    .line 127
    goto :goto_3

    .line 128
    :cond_7
    const-string v5, "https"

    .line 129
    .line 130
    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 131
    .line 132
    .line 133
    move-result v4

    .line 134
    if-eqz v4, :cond_8

    .line 135
    .line 136
    const/16 v3, 0x1bb

    .line 137
    .line 138
    :cond_8
    :goto_3
    if-eq v1, v3, :cond_a

    .line 139
    .line 140
    :cond_9
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 141
    .line 142
    .line 143
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 144
    .line 145
    .line 146
    :cond_a
    iget-object v1, p0, Lq2/m;->f:Ljava/util/ArrayList;

    .line 147
    .line 148
    const-string v2, "<this>"

    .line 149
    .line 150
    invoke-static {v1, v2}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 151
    .line 152
    .line 153
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 154
    .line 155
    .line 156
    move-result v2

    .line 157
    const/4 v3, 0x0

    .line 158
    :goto_4
    if-ge v3, v2, :cond_b

    .line 159
    .line 160
    const/16 v4, 0x2f

    .line 161
    .line 162
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 163
    .line 164
    .line 165
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 166
    .line 167
    .line 168
    move-result-object v4

    .line 169
    check-cast v4, Ljava/lang/String;

    .line 170
    .line 171
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 172
    .line 173
    .line 174
    add-int/lit8 v3, v3, 0x1

    .line 175
    .line 176
    goto :goto_4

    .line 177
    :cond_b
    iget-object v1, p0, Lq2/m;->g:Ljava/util/ArrayList;

    .line 178
    .line 179
    if-eqz v1, :cond_c

    .line 180
    .line 181
    const/16 v1, 0x3f

    .line 182
    .line 183
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 184
    .line 185
    .line 186
    iget-object v1, p0, Lq2/m;->g:Ljava/util/ArrayList;

    .line 187
    .line 188
    invoke-static {v1}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 189
    .line 190
    .line 191
    invoke-static {v1, v0}, Lq2/b;->h(Ljava/util/ArrayList;Ljava/lang/StringBuilder;)V

    .line 192
    .line 193
    .line 194
    :cond_c
    iget-object v1, p0, Lq2/m;->h:Ljava/lang/String;

    .line 195
    .line 196
    if-eqz v1, :cond_d

    .line 197
    .line 198
    const/16 v1, 0x23

    .line 199
    .line 200
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 201
    .line 202
    .line 203
    iget-object v1, p0, Lq2/m;->h:Ljava/lang/String;

    .line 204
    .line 205
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 206
    .line 207
    .line 208
    :cond_d
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 209
    .line 210
    .line 211
    move-result-object v0

    .line 212
    const-string v1, "StringBuilder().apply(builderAction).toString()"

    .line 213
    .line 214
    invoke-static {v0, v1}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 215
    .line 216
    .line 217
    return-object v0
.end method
