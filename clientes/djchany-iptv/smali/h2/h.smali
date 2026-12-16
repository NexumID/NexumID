.class public abstract Lh2/h;
.super Ly2/l;
.source "SourceFile"


# direct methods
.method public static r0(Ljava/lang/String;)Ljava/lang/String;
    .locals 13

    .line 1
    const-string v0, "<this>"

    .line 2
    .line 3
    invoke-static {p0, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    const-string v0, "|"

    .line 7
    .line 8
    invoke-static {v0}, Lh2/g;->J0(Ljava/lang/CharSequence;)Z

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    if-nez v1, :cond_b

    .line 13
    .line 14
    const-string v1, "\r\n"

    .line 15
    .line 16
    const-string v2, "\n"

    .line 17
    .line 18
    const-string v3, "\r"

    .line 19
    .line 20
    filled-new-array {v1, v2, v3}, [Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    const/4 v2, 0x0

    .line 25
    invoke-static {p0, v1, v2, v2}, Lh2/g;->M0(Ljava/lang/String;[Ljava/lang/String;ZI)Lh2/c;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    new-instance v3, LN1/a;

    .line 30
    .line 31
    const/4 v4, 0x1

    .line 32
    invoke-direct {v3, v4, p0}, LN1/a;-><init>(ILjava/lang/Object;)V

    .line 33
    .line 34
    .line 35
    new-instance v4, Lg2/o;

    .line 36
    .line 37
    const/4 v5, 0x1

    .line 38
    invoke-direct {v4, v1, v3, v5}, Lg2/o;-><init>(Lg2/i;Ljava/lang/Object;I)V

    .line 39
    .line 40
    .line 41
    invoke-static {v4}, Lg2/k;->f0(Lg2/i;)Ljava/util/List;

    .line 42
    .line 43
    .line 44
    move-result-object v1

    .line 45
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 46
    .line 47
    .line 48
    move-result p0

    .line 49
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 50
    .line 51
    .line 52
    invoke-static {v1}, LN1/j;->r0(Ljava/util/List;)I

    .line 53
    .line 54
    .line 55
    move-result v3

    .line 56
    new-instance v4, Ljava/util/ArrayList;

    .line 57
    .line 58
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 59
    .line 60
    .line 61
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 62
    .line 63
    .line 64
    move-result-object v1

    .line 65
    const/4 v5, 0x0

    .line 66
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 67
    .line 68
    .line 69
    move-result v6

    .line 70
    if-eqz v6, :cond_a

    .line 71
    .line 72
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    move-result-object v6

    .line 76
    add-int/lit8 v7, v5, 0x1

    .line 77
    .line 78
    if-ltz v5, :cond_9

    .line 79
    .line 80
    check-cast v6, Ljava/lang/String;

    .line 81
    .line 82
    const/4 v8, 0x0

    .line 83
    if-eqz v5, :cond_0

    .line 84
    .line 85
    if-ne v5, v3, :cond_1

    .line 86
    .line 87
    :cond_0
    invoke-static {v6}, Lh2/g;->J0(Ljava/lang/CharSequence;)Z

    .line 88
    .line 89
    .line 90
    move-result v5

    .line 91
    if-eqz v5, :cond_1

    .line 92
    .line 93
    :goto_1
    move-object v6, v8

    .line 94
    goto :goto_4

    .line 95
    :cond_1
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    .line 96
    .line 97
    .line 98
    move-result v5

    .line 99
    const/4 v9, 0x0

    .line 100
    :goto_2
    const/4 v10, -0x1

    .line 101
    if-ge v9, v5, :cond_3

    .line 102
    .line 103
    invoke-virtual {v6, v9}, Ljava/lang/String;->charAt(I)C

    .line 104
    .line 105
    .line 106
    move-result v11

    .line 107
    invoke-static {v11}, Ljava/lang/Character;->isWhitespace(C)Z

    .line 108
    .line 109
    .line 110
    move-result v12

    .line 111
    if-nez v12, :cond_2

    .line 112
    .line 113
    invoke-static {v11}, Ljava/lang/Character;->isSpaceChar(C)Z

    .line 114
    .line 115
    .line 116
    move-result v11

    .line 117
    if-eqz v11, :cond_4

    .line 118
    .line 119
    :cond_2
    add-int/lit8 v9, v9, 0x1

    .line 120
    .line 121
    goto :goto_2

    .line 122
    :cond_3
    const/4 v9, -0x1

    .line 123
    :cond_4
    if-ne v9, v10, :cond_5

    .line 124
    .line 125
    goto :goto_3

    .line 126
    :cond_5
    invoke-static {v9, v6, v0, v2}, Lh2/o;->z0(ILjava/lang/String;Ljava/lang/String;Z)Z

    .line 127
    .line 128
    .line 129
    move-result v5

    .line 130
    if-eqz v5, :cond_6

    .line 131
    .line 132
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 133
    .line 134
    .line 135
    move-result v5

    .line 136
    add-int/2addr v5, v9

    .line 137
    invoke-virtual {v6, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 138
    .line 139
    .line 140
    move-result-object v8

    .line 141
    const-string v5, "substring(...)"

    .line 142
    .line 143
    invoke-static {v8, v5}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 144
    .line 145
    .line 146
    :cond_6
    :goto_3
    if-eqz v8, :cond_7

    .line 147
    .line 148
    goto :goto_1

    .line 149
    :cond_7
    :goto_4
    if-eqz v6, :cond_8

    .line 150
    .line 151
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 152
    .line 153
    .line 154
    :cond_8
    move v5, v7

    .line 155
    goto :goto_0

    .line 156
    :cond_9
    new-instance p0, Ljava/lang/ArithmeticException;

    .line 157
    .line 158
    const-string v0, "Index overflow has happened."

    .line 159
    .line 160
    invoke-direct {p0, v0}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    .line 161
    .line 162
    .line 163
    throw p0

    .line 164
    :cond_a
    new-instance v0, Ljava/lang/StringBuilder;

    .line 165
    .line 166
    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 167
    .line 168
    .line 169
    const-string v10, "..."

    .line 170
    .line 171
    const/4 v11, 0x0

    .line 172
    const-string v6, "\n"

    .line 173
    .line 174
    const-string v8, ""

    .line 175
    .line 176
    const/4 v9, -0x1

    .line 177
    move-object v5, v0

    .line 178
    move-object v7, v8

    .line 179
    invoke-static/range {v4 .. v11}, LN1/i;->C0(Ljava/util/Collection;Ljava/lang/StringBuilder;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;LY1/l;)V

    .line 180
    .line 181
    .line 182
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 183
    .line 184
    .line 185
    move-result-object p0

    .line 186
    const-string v0, "toString(...)"

    .line 187
    .line 188
    invoke-static {p0, v0}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 189
    .line 190
    .line 191
    return-object p0

    .line 192
    :cond_b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 193
    .line 194
    const-string v0, "marginPrefix must be non-blank string."

    .line 195
    .line 196
    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 197
    .line 198
    .line 199
    throw p0
.end method
