.class public final LD1/y;
.super LS1/h;
.source "SourceFile"

# interfaces
.implements LY1/l;


# instance fields
.field public final synthetic k:I

.field public l:I


# direct methods
.method public synthetic constructor <init>(ILQ1/d;I)V
    .locals 0

    .line 1
    iput p3, p0, LD1/y;->k:I

    invoke-direct {p0, p1, p2}, LS1/h;-><init>(ILQ1/d;)V

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 1
    iget v0, p0, LD1/y;->k:I

    .line 2
    .line 3
    check-cast p1, LQ1/d;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    new-instance v0, LD1/y;

    .line 9
    .line 10
    const/4 v1, 0x1

    .line 11
    const/4 v2, 0x5

    .line 12
    invoke-direct {v0, v1, p1, v2}, LD1/y;-><init>(ILQ1/d;I)V

    .line 13
    .line 14
    .line 15
    sget-object p1, LM1/k;->a:LM1/k;

    .line 16
    .line 17
    invoke-virtual {v0, p1}, LD1/y;->l(Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    return-object p1

    .line 22
    :pswitch_0
    new-instance v0, LD1/y;

    .line 23
    .line 24
    const/4 v1, 0x1

    .line 25
    const/4 v2, 0x4

    .line 26
    invoke-direct {v0, v1, p1, v2}, LD1/y;-><init>(ILQ1/d;I)V

    .line 27
    .line 28
    .line 29
    sget-object p1, LM1/k;->a:LM1/k;

    .line 30
    .line 31
    invoke-virtual {v0, p1}, LD1/y;->l(Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object p1

    .line 35
    return-object p1

    .line 36
    :pswitch_1
    new-instance v0, LD1/y;

    .line 37
    .line 38
    const/4 v1, 0x1

    .line 39
    const/4 v2, 0x3

    .line 40
    invoke-direct {v0, v1, p1, v2}, LD1/y;-><init>(ILQ1/d;I)V

    .line 41
    .line 42
    .line 43
    sget-object p1, LM1/k;->a:LM1/k;

    .line 44
    .line 45
    invoke-virtual {v0, p1}, LD1/y;->l(Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object p1

    .line 49
    return-object p1

    .line 50
    :pswitch_2
    new-instance v0, LD1/y;

    .line 51
    .line 52
    const/4 v1, 0x1

    .line 53
    const/4 v2, 0x2

    .line 54
    invoke-direct {v0, v1, p1, v2}, LD1/y;-><init>(ILQ1/d;I)V

    .line 55
    .line 56
    .line 57
    sget-object p1, LM1/k;->a:LM1/k;

    .line 58
    .line 59
    invoke-virtual {v0, p1}, LD1/y;->l(Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object p1

    .line 63
    return-object p1

    .line 64
    :pswitch_3
    new-instance v0, LD1/y;

    .line 65
    .line 66
    const/4 v1, 0x1

    .line 67
    const/4 v2, 0x1

    .line 68
    invoke-direct {v0, v1, p1, v2}, LD1/y;-><init>(ILQ1/d;I)V

    .line 69
    .line 70
    .line 71
    sget-object p1, LM1/k;->a:LM1/k;

    .line 72
    .line 73
    invoke-virtual {v0, p1}, LD1/y;->l(Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    move-result-object p1

    .line 77
    return-object p1

    .line 78
    :pswitch_4
    new-instance v0, LD1/y;

    .line 79
    .line 80
    const/4 v1, 0x1

    .line 81
    const/4 v2, 0x0

    .line 82
    invoke-direct {v0, v1, p1, v2}, LD1/y;-><init>(ILQ1/d;I)V

    .line 83
    .line 84
    .line 85
    sget-object p1, LM1/k;->a:LM1/k;

    .line 86
    .line 87
    invoke-virtual {v0, p1}, LD1/y;->l(Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    move-result-object p1

    .line 91
    return-object p1

    .line 92
    nop

    .line 93
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final l(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    .line 1
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    sget-object v2, LR1/a;->g:LR1/a;

    .line 5
    .line 6
    iget v3, p0, LD1/y;->k:I

    .line 7
    .line 8
    packed-switch v3, :pswitch_data_0

    .line 9
    .line 10
    .line 11
    iget v3, p0, LD1/y;->l:I

    .line 12
    .line 13
    if-eqz v3, :cond_1

    .line 14
    .line 15
    if-ne v3, v1, :cond_0

    .line 16
    .line 17
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 18
    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 22
    .line 23
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    throw p1

    .line 27
    :cond_1
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 28
    .line 29
    .line 30
    sget-object p1, LD1/F;->a:LD1/F;

    .line 31
    .line 32
    invoke-static {}, LD1/F;->g()LB/g;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    iput v1, p0, LD1/y;->l:I

    .line 37
    .line 38
    const-string v0, "get_vod_categories"

    .line 39
    .line 40
    invoke-virtual {p1, v0, p0}, LB/g;->j(Ljava/lang/String;LS1/c;)Ljava/io/Serializable;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    if-ne p1, v2, :cond_2

    .line 45
    .line 46
    goto :goto_1

    .line 47
    :cond_2
    :goto_0
    move-object v2, p1

    .line 48
    :goto_1
    return-object v2

    .line 49
    :pswitch_0
    iget v3, p0, LD1/y;->l:I

    .line 50
    .line 51
    if-eqz v3, :cond_4

    .line 52
    .line 53
    if-ne v3, v1, :cond_3

    .line 54
    .line 55
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 56
    .line 57
    .line 58
    goto :goto_2

    .line 59
    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 60
    .line 61
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    throw p1

    .line 65
    :cond_4
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 66
    .line 67
    .line 68
    sget-object p1, LD1/F;->a:LD1/F;

    .line 69
    .line 70
    invoke-static {}, LD1/F;->g()LB/g;

    .line 71
    .line 72
    .line 73
    move-result-object p1

    .line 74
    iput v1, p0, LD1/y;->l:I

    .line 75
    .line 76
    invoke-virtual {p1, p0}, LB/g;->E(LS1/c;)Ljava/io/Serializable;

    .line 77
    .line 78
    .line 79
    move-result-object p1

    .line 80
    if-ne p1, v2, :cond_5

    .line 81
    .line 82
    goto :goto_3

    .line 83
    :cond_5
    :goto_2
    move-object v2, p1

    .line 84
    :goto_3
    return-object v2

    .line 85
    :pswitch_1
    iget v3, p0, LD1/y;->l:I

    .line 86
    .line 87
    if-eqz v3, :cond_7

    .line 88
    .line 89
    if-ne v3, v1, :cond_6

    .line 90
    .line 91
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 92
    .line 93
    .line 94
    goto :goto_4

    .line 95
    :cond_6
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 96
    .line 97
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 98
    .line 99
    .line 100
    throw p1

    .line 101
    :cond_7
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 102
    .line 103
    .line 104
    sget-object p1, LD1/F;->a:LD1/F;

    .line 105
    .line 106
    invoke-static {}, LD1/F;->g()LB/g;

    .line 107
    .line 108
    .line 109
    move-result-object p1

    .line 110
    iput v1, p0, LD1/y;->l:I

    .line 111
    .line 112
    const-string v0, "get_series_categories"

    .line 113
    .line 114
    invoke-virtual {p1, v0, p0}, LB/g;->j(Ljava/lang/String;LS1/c;)Ljava/io/Serializable;

    .line 115
    .line 116
    .line 117
    move-result-object p1

    .line 118
    if-ne p1, v2, :cond_8

    .line 119
    .line 120
    goto :goto_5

    .line 121
    :cond_8
    :goto_4
    move-object v2, p1

    .line 122
    :goto_5
    return-object v2

    .line 123
    :pswitch_2
    iget v3, p0, LD1/y;->l:I

    .line 124
    .line 125
    if-eqz v3, :cond_a

    .line 126
    .line 127
    if-ne v3, v1, :cond_9

    .line 128
    .line 129
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 130
    .line 131
    .line 132
    goto :goto_6

    .line 133
    :cond_9
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 134
    .line 135
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 136
    .line 137
    .line 138
    throw p1

    .line 139
    :cond_a
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 140
    .line 141
    .line 142
    sget-object p1, LD1/F;->a:LD1/F;

    .line 143
    .line 144
    invoke-static {}, LD1/F;->g()LB/g;

    .line 145
    .line 146
    .line 147
    move-result-object p1

    .line 148
    iput v1, p0, LD1/y;->l:I

    .line 149
    .line 150
    invoke-virtual {p1, p0}, LB/g;->y(LS1/c;)Ljava/io/Serializable;

    .line 151
    .line 152
    .line 153
    move-result-object p1

    .line 154
    if-ne p1, v2, :cond_b

    .line 155
    .line 156
    goto :goto_7

    .line 157
    :cond_b
    :goto_6
    move-object v2, p1

    .line 158
    :goto_7
    return-object v2

    .line 159
    :pswitch_3
    iget v3, p0, LD1/y;->l:I

    .line 160
    .line 161
    if-eqz v3, :cond_d

    .line 162
    .line 163
    if-ne v3, v1, :cond_c

    .line 164
    .line 165
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 166
    .line 167
    .line 168
    goto :goto_8

    .line 169
    :cond_c
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 170
    .line 171
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 172
    .line 173
    .line 174
    throw p1

    .line 175
    :cond_d
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 176
    .line 177
    .line 178
    sget-object p1, LD1/F;->a:LD1/F;

    .line 179
    .line 180
    invoke-static {}, LD1/F;->g()LB/g;

    .line 181
    .line 182
    .line 183
    move-result-object p1

    .line 184
    iput v1, p0, LD1/y;->l:I

    .line 185
    .line 186
    const-string v0, "get_live_categories"

    .line 187
    .line 188
    invoke-virtual {p1, v0, p0}, LB/g;->j(Ljava/lang/String;LS1/c;)Ljava/io/Serializable;

    .line 189
    .line 190
    .line 191
    move-result-object p1

    .line 192
    if-ne p1, v2, :cond_e

    .line 193
    .line 194
    goto :goto_9

    .line 195
    :cond_e
    :goto_8
    move-object v2, p1

    .line 196
    :goto_9
    return-object v2

    .line 197
    :pswitch_4
    iget v3, p0, LD1/y;->l:I

    .line 198
    .line 199
    if-eqz v3, :cond_10

    .line 200
    .line 201
    if-ne v3, v1, :cond_f

    .line 202
    .line 203
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 204
    .line 205
    .line 206
    goto :goto_a

    .line 207
    :cond_f
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 208
    .line 209
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 210
    .line 211
    .line 212
    throw p1

    .line 213
    :cond_10
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 214
    .line 215
    .line 216
    sget-object p1, LD1/F;->a:LD1/F;

    .line 217
    .line 218
    invoke-static {}, LD1/F;->g()LB/g;

    .line 219
    .line 220
    .line 221
    move-result-object p1

    .line 222
    iput v1, p0, LD1/y;->l:I

    .line 223
    .line 224
    invoke-virtual {p1, p0}, LB/g;->s(LS1/c;)Ljava/io/Serializable;

    .line 225
    .line 226
    .line 227
    move-result-object p1

    .line 228
    if-ne p1, v2, :cond_11

    .line 229
    .line 230
    goto :goto_b

    .line 231
    :cond_11
    :goto_a
    move-object v2, p1

    .line 232
    :goto_b
    return-object v2

    .line 233
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
