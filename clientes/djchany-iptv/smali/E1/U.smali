.class public final LE1/U;
.super LS1/h;
.source "SourceFile"

# interfaces
.implements LY1/p;


# instance fields
.field public k:Ljava/lang/Object;

.field public l:Lcom/djchany/iptv/ui/SearchActivity;

.field public m:I

.field public synthetic n:Ljava/lang/Object;

.field public final synthetic o:Lcom/djchany/iptv/ui/SearchActivity;


# direct methods
.method public constructor <init>(Lcom/djchany/iptv/ui/SearchActivity;LQ1/d;)V
    .locals 0

    .line 1
    iput-object p1, p0, LE1/U;->o:Lcom/djchany/iptv/ui/SearchActivity;

    .line 2
    .line 3
    const/4 p1, 0x2

    .line 4
    invoke-direct {p0, p1, p2}, LS1/h;-><init>(ILQ1/d;)V

    .line 5
    .line 6
    .line 7
    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Li2/r;

    .line 2
    .line 3
    check-cast p2, LQ1/d;

    .line 4
    .line 5
    invoke-virtual {p0, p2, p1}, LE1/U;->k(LQ1/d;Ljava/lang/Object;)LQ1/d;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    check-cast p1, LE1/U;

    .line 10
    .line 11
    sget-object p2, LM1/k;->a:LM1/k;

    .line 12
    .line 13
    invoke-virtual {p1, p2}, LE1/U;->l(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    return-object p1
.end method

.method public final k(LQ1/d;Ljava/lang/Object;)LQ1/d;
    .locals 2

    .line 1
    new-instance v0, LE1/U;

    .line 2
    .line 3
    iget-object v1, p0, LE1/U;->o:Lcom/djchany/iptv/ui/SearchActivity;

    .line 4
    .line 5
    invoke-direct {v0, v1, p1}, LE1/U;-><init>(Lcom/djchany/iptv/ui/SearchActivity;LQ1/d;)V

    .line 6
    .line 7
    .line 8
    iput-object p2, v0, LE1/U;->n:Ljava/lang/Object;

    .line 9
    .line 10
    return-object v0
.end method

.method public final l(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    .line 1
    sget-object v0, LR1/a;->g:LR1/a;

    .line 2
    .line 3
    iget v1, p0, LE1/U;->m:I

    .line 4
    .line 5
    const/4 v2, 0x3

    .line 6
    const/4 v3, 0x1

    .line 7
    const/16 v4, 0xa

    .line 8
    .line 9
    iget-object v5, p0, LE1/U;->o:Lcom/djchany/iptv/ui/SearchActivity;

    .line 10
    .line 11
    const/4 v6, 0x0

    .line 12
    const/4 v7, 0x2

    .line 13
    if-eqz v1, :cond_3

    .line 14
    .line 15
    if-eq v1, v3, :cond_2

    .line 16
    .line 17
    if-eq v1, v7, :cond_1

    .line 18
    .line 19
    if-ne v1, v2, :cond_0

    .line 20
    .line 21
    iget-object v0, p0, LE1/U;->n:Ljava/lang/Object;

    .line 22
    .line 23
    move-object v5, v0

    .line 24
    check-cast v5, Lcom/djchany/iptv/ui/SearchActivity;

    .line 25
    .line 26
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 27
    .line 28
    .line 29
    goto/16 :goto_4

    .line 30
    .line 31
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 32
    .line 33
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 34
    .line 35
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    throw p1

    .line 39
    :cond_1
    iget-object v1, p0, LE1/U;->k:Ljava/lang/Object;

    .line 40
    .line 41
    check-cast v1, Lcom/djchany/iptv/ui/SearchActivity;

    .line 42
    .line 43
    iget-object v3, p0, LE1/U;->n:Ljava/lang/Object;

    .line 44
    .line 45
    check-cast v3, Li2/x;

    .line 46
    .line 47
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 48
    .line 49
    .line 50
    goto/16 :goto_2

    .line 51
    .line 52
    :cond_2
    iget-object v1, p0, LE1/U;->l:Lcom/djchany/iptv/ui/SearchActivity;

    .line 53
    .line 54
    iget-object v3, p0, LE1/U;->k:Ljava/lang/Object;

    .line 55
    .line 56
    check-cast v3, Li2/x;

    .line 57
    .line 58
    iget-object v8, p0, LE1/U;->n:Ljava/lang/Object;

    .line 59
    .line 60
    check-cast v8, Li2/x;

    .line 61
    .line 62
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 63
    .line 64
    .line 65
    goto :goto_0

    .line 66
    :cond_3
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 67
    .line 68
    .line 69
    iget-object p1, p0, LE1/U;->n:Ljava/lang/Object;

    .line 70
    .line 71
    check-cast p1, Li2/r;

    .line 72
    .line 73
    new-instance v1, LE1/Q;

    .line 74
    .line 75
    invoke-direct {v1, v7, v6}, LS1/h;-><init>(ILQ1/d;)V

    .line 76
    .line 77
    .line 78
    invoke-static {p1, v1}, Li2/u;->a(Li2/r;LY1/p;)Li2/y;

    .line 79
    .line 80
    .line 81
    move-result-object v1

    .line 82
    new-instance v8, LE1/T;

    .line 83
    .line 84
    invoke-direct {v8, v7, v6}, LS1/h;-><init>(ILQ1/d;)V

    .line 85
    .line 86
    .line 87
    invoke-static {p1, v8}, Li2/u;->a(Li2/r;LY1/p;)Li2/y;

    .line 88
    .line 89
    .line 90
    move-result-object v8

    .line 91
    new-instance v9, LE1/S;

    .line 92
    .line 93
    invoke-direct {v9, v7, v6}, LS1/h;-><init>(ILQ1/d;)V

    .line 94
    .line 95
    .line 96
    invoke-static {p1, v9}, Li2/u;->a(Li2/r;LY1/p;)Li2/y;

    .line 97
    .line 98
    .line 99
    move-result-object p1

    .line 100
    iput-object v8, p0, LE1/U;->n:Ljava/lang/Object;

    .line 101
    .line 102
    iput-object p1, p0, LE1/U;->k:Ljava/lang/Object;

    .line 103
    .line 104
    iput-object v5, p0, LE1/U;->l:Lcom/djchany/iptv/ui/SearchActivity;

    .line 105
    .line 106
    iput v3, p0, LE1/U;->m:I

    .line 107
    .line 108
    invoke-virtual {v1, p0}, Li2/y;->R(LE1/U;)Ljava/lang/Object;

    .line 109
    .line 110
    .line 111
    move-result-object v1

    .line 112
    if-ne v1, v0, :cond_4

    .line 113
    .line 114
    return-object v0

    .line 115
    :cond_4
    move-object v3, p1

    .line 116
    move-object p1, v1

    .line 117
    move-object v1, v5

    .line 118
    :goto_0
    check-cast p1, Ljava/lang/Iterable;

    .line 119
    .line 120
    new-instance v9, Ljava/util/ArrayList;

    .line 121
    .line 122
    invoke-static {p1, v4}, LN1/k;->u0(Ljava/lang/Iterable;I)I

    .line 123
    .line 124
    .line 125
    move-result v10

    .line 126
    invoke-direct {v9, v10}, Ljava/util/ArrayList;-><init>(I)V

    .line 127
    .line 128
    .line 129
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 130
    .line 131
    .line 132
    move-result-object p1

    .line 133
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 134
    .line 135
    .line 136
    move-result v10

    .line 137
    if-eqz v10, :cond_5

    .line 138
    .line 139
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 140
    .line 141
    .line 142
    move-result-object v10

    .line 143
    check-cast v10, LD1/n;

    .line 144
    .line 145
    iget-object v11, v10, LD1/n;->c:Ljava/lang/String;

    .line 146
    .line 147
    invoke-static {v11}, LE1/r0;->f(Ljava/lang/String;)Ljava/lang/String;

    .line 148
    .line 149
    .line 150
    move-result-object v11

    .line 151
    new-instance v12, LM1/e;

    .line 152
    .line 153
    invoke-direct {v12, v11, v10}, LM1/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 154
    .line 155
    .line 156
    invoke-virtual {v9, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 157
    .line 158
    .line 159
    goto :goto_1

    .line 160
    :cond_5
    iput-object v9, v1, Lcom/djchany/iptv/ui/SearchActivity;->L:Ljava/util/ArrayList;

    .line 161
    .line 162
    iput-object v3, p0, LE1/U;->n:Ljava/lang/Object;

    .line 163
    .line 164
    iput-object v5, p0, LE1/U;->k:Ljava/lang/Object;

    .line 165
    .line 166
    iput-object v6, p0, LE1/U;->l:Lcom/djchany/iptv/ui/SearchActivity;

    .line 167
    .line 168
    iput v7, p0, LE1/U;->m:I

    .line 169
    .line 170
    check-cast v8, Li2/y;

    .line 171
    .line 172
    invoke-virtual {v8, p0}, Li2/y;->R(LE1/U;)Ljava/lang/Object;

    .line 173
    .line 174
    .line 175
    move-result-object p1

    .line 176
    if-ne p1, v0, :cond_6

    .line 177
    .line 178
    return-object v0

    .line 179
    :cond_6
    move-object v1, v5

    .line 180
    :goto_2
    check-cast p1, Ljava/lang/Iterable;

    .line 181
    .line 182
    new-instance v7, Ljava/util/ArrayList;

    .line 183
    .line 184
    invoke-static {p1, v4}, LN1/k;->u0(Ljava/lang/Iterable;I)I

    .line 185
    .line 186
    .line 187
    move-result v8

    .line 188
    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    .line 189
    .line 190
    .line 191
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 192
    .line 193
    .line 194
    move-result-object p1

    .line 195
    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 196
    .line 197
    .line 198
    move-result v8

    .line 199
    if-eqz v8, :cond_7

    .line 200
    .line 201
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 202
    .line 203
    .line 204
    move-result-object v8

    .line 205
    check-cast v8, LD1/q;

    .line 206
    .line 207
    iget-object v9, v8, LD1/q;->b:Ljava/lang/String;

    .line 208
    .line 209
    invoke-static {v9}, LE1/r0;->f(Ljava/lang/String;)Ljava/lang/String;

    .line 210
    .line 211
    .line 212
    move-result-object v9

    .line 213
    new-instance v10, LM1/e;

    .line 214
    .line 215
    invoke-direct {v10, v9, v8}, LM1/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 216
    .line 217
    .line 218
    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 219
    .line 220
    .line 221
    goto :goto_3

    .line 222
    :cond_7
    iput-object v7, v1, Lcom/djchany/iptv/ui/SearchActivity;->M:Ljava/util/ArrayList;

    .line 223
    .line 224
    iput-object v5, p0, LE1/U;->n:Ljava/lang/Object;

    .line 225
    .line 226
    iput-object v6, p0, LE1/U;->k:Ljava/lang/Object;

    .line 227
    .line 228
    iput v2, p0, LE1/U;->m:I

    .line 229
    .line 230
    check-cast v3, Li2/y;

    .line 231
    .line 232
    invoke-virtual {v3, p0}, Li2/y;->R(LE1/U;)Ljava/lang/Object;

    .line 233
    .line 234
    .line 235
    move-result-object p1

    .line 236
    if-ne p1, v0, :cond_8

    .line 237
    .line 238
    return-object v0

    .line 239
    :cond_8
    :goto_4
    check-cast p1, Ljava/lang/Iterable;

    .line 240
    .line 241
    new-instance v0, Ljava/util/ArrayList;

    .line 242
    .line 243
    invoke-static {p1, v4}, LN1/k;->u0(Ljava/lang/Iterable;I)I

    .line 244
    .line 245
    .line 246
    move-result v1

    .line 247
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 248
    .line 249
    .line 250
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 251
    .line 252
    .line 253
    move-result-object p1

    .line 254
    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 255
    .line 256
    .line 257
    move-result v1

    .line 258
    if-eqz v1, :cond_9

    .line 259
    .line 260
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 261
    .line 262
    .line 263
    move-result-object v1

    .line 264
    check-cast v1, LD1/q;

    .line 265
    .line 266
    iget-object v2, v1, LD1/q;->b:Ljava/lang/String;

    .line 267
    .line 268
    invoke-static {v2}, LE1/r0;->f(Ljava/lang/String;)Ljava/lang/String;

    .line 269
    .line 270
    .line 271
    move-result-object v2

    .line 272
    new-instance v3, LM1/e;

    .line 273
    .line 274
    invoke-direct {v3, v2, v1}, LM1/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 275
    .line 276
    .line 277
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 278
    .line 279
    .line 280
    goto :goto_5

    .line 281
    :cond_9
    iput-object v0, v5, Lcom/djchany/iptv/ui/SearchActivity;->N:Ljava/util/ArrayList;

    .line 282
    .line 283
    sget-object p1, LM1/k;->a:LM1/k;

    .line 284
    .line 285
    return-object p1
.end method
