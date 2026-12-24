.class public final LD1/w;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/Object;

.field public final b:Ljava/lang/Object;

.field public volatile c:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, LD1/w;->a:Ljava/lang/Object;

    .line 3
    const-class v0, LK1/m;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, LD1/w;->b:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(LY1/l;)V
    .locals 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    check-cast p1, LS1/h;

    iput-object p1, p0, LD1/w;->a:Ljava/lang/Object;

    .line 5
    new-instance p1, Lp2/d;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Lp2/d;-><init>(Z)V

    .line 6
    iput-object p1, p0, LD1/w;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a(LS1/c;)Ljava/lang/Object;
    .locals 9

    .line 1
    instance-of v0, p1, LD1/v;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p1

    .line 6
    check-cast v0, LD1/v;

    .line 7
    .line 8
    iget v1, v0, LD1/v;->n:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, LD1/v;->n:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, LD1/v;

    .line 21
    .line 22
    invoke-direct {v0, p0, p1}, LD1/v;-><init>(LD1/w;LS1/c;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p1, v0, LD1/v;->l:Ljava/lang/Object;

    .line 26
    .line 27
    sget-object v1, LR1/a;->g:LR1/a;

    .line 28
    .line 29
    iget v2, v0, LD1/v;->n:I

    .line 30
    .line 31
    const/4 v3, 0x1

    .line 32
    const/4 v4, 0x2

    .line 33
    const/4 v5, 0x0

    .line 34
    if-eqz v2, :cond_3

    .line 35
    .line 36
    if-eq v2, v3, :cond_2

    .line 37
    .line 38
    if-ne v2, v4, :cond_1

    .line 39
    .line 40
    iget-object v1, v0, LD1/v;->k:Lp2/a;

    .line 41
    .line 42
    iget-object v0, v0, LD1/v;->j:LD1/w;

    .line 43
    .line 44
    :try_start_0
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 45
    .line 46
    .line 47
    goto/16 :goto_7

    .line 48
    .line 49
    :catchall_0
    move-exception p1

    .line 50
    goto/16 :goto_9

    .line 51
    .line 52
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 53
    .line 54
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 55
    .line 56
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    throw p1

    .line 60
    :cond_2
    iget-object v2, v0, LD1/v;->k:Lp2/a;

    .line 61
    .line 62
    iget-object v3, v0, LD1/v;->j:LD1/w;

    .line 63
    .line 64
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 65
    .line 66
    .line 67
    goto/16 :goto_6

    .line 68
    .line 69
    :cond_3
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 70
    .line 71
    .line 72
    iget-object p1, p0, LD1/w;->c:Ljava/lang/Object;

    .line 73
    .line 74
    if-nez p1, :cond_11

    .line 75
    .line 76
    iget-object p1, p0, LD1/w;->b:Ljava/lang/Object;

    .line 77
    .line 78
    move-object v2, p1

    .line 79
    check-cast v2, Lp2/d;

    .line 80
    .line 81
    iput-object p0, v0, LD1/v;->j:LD1/w;

    .line 82
    .line 83
    iput-object v2, v0, LD1/v;->k:Lp2/a;

    .line 84
    .line 85
    iput v3, v0, LD1/v;->n:I

    .line 86
    .line 87
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 88
    .line 89
    .line 90
    :cond_4
    :goto_1
    sget-object p1, Lp2/i;->g:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    .line 91
    .line 92
    invoke-virtual {p1, v2}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    .line 93
    .line 94
    .line 95
    move-result v6

    .line 96
    iget v7, v2, Lp2/i;->a:I

    .line 97
    .line 98
    if-le v6, v7, :cond_6

    .line 99
    .line 100
    :cond_5
    sget-object p1, Lp2/i;->g:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    .line 101
    .line 102
    invoke-virtual {p1, v2}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    .line 103
    .line 104
    .line 105
    move-result v6

    .line 106
    iget v7, v2, Lp2/i;->a:I

    .line 107
    .line 108
    if-le v6, v7, :cond_4

    .line 109
    .line 110
    invoke-virtual {p1, v2, v6, v7}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->compareAndSet(Ljava/lang/Object;II)Z

    .line 111
    .line 112
    .line 113
    move-result p1

    .line 114
    if-eqz p1, :cond_5

    .line 115
    .line 116
    goto :goto_1

    .line 117
    :cond_6
    sget-object v7, Lp2/d;->h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 118
    .line 119
    if-gtz v6, :cond_7

    .line 120
    .line 121
    const/4 p1, 0x1

    .line 122
    goto :goto_2

    .line 123
    :cond_7
    add-int/lit8 v8, v6, -0x1

    .line 124
    .line 125
    invoke-virtual {p1, v2, v6, v8}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->compareAndSet(Ljava/lang/Object;II)Z

    .line 126
    .line 127
    .line 128
    move-result p1

    .line 129
    if-eqz p1, :cond_4

    .line 130
    .line 131
    invoke-virtual {v7, v2, v5}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 132
    .line 133
    .line 134
    const/4 p1, 0x0

    .line 135
    :goto_2
    sget-object v6, LM1/k;->a:LM1/k;

    .line 136
    .line 137
    if-eqz p1, :cond_d

    .line 138
    .line 139
    if-eq p1, v3, :cond_9

    .line 140
    .line 141
    if-eq p1, v4, :cond_8

    .line 142
    .line 143
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 144
    .line 145
    const-string v0, "unexpected"

    .line 146
    .line 147
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 148
    .line 149
    .line 150
    throw p1

    .line 151
    :cond_8
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 152
    .line 153
    const-string v0, "This mutex is already locked by the specified owner: null"

    .line 154
    .line 155
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 156
    .line 157
    .line 158
    throw p1

    .line 159
    :cond_9
    invoke-static {v0}, Ly2/l;->L(LQ1/d;)LQ1/d;

    .line 160
    .line 161
    .line 162
    move-result-object p1

    .line 163
    invoke-static {p1}, Li2/u;->h(LQ1/d;)Li2/g;

    .line 164
    .line 165
    .line 166
    move-result-object p1

    .line 167
    :try_start_1
    new-instance v3, Lp2/c;

    .line 168
    .line 169
    invoke-direct {v3, v2, p1}, Lp2/c;-><init>(Lp2/d;Li2/g;)V

    .line 170
    .line 171
    .line 172
    :cond_a
    sget-object v7, Lp2/i;->g:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    .line 173
    .line 174
    invoke-virtual {v7, v2}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->getAndDecrement(Ljava/lang/Object;)I

    .line 175
    .line 176
    .line 177
    move-result v7

    .line 178
    iget v8, v2, Lp2/i;->a:I

    .line 179
    .line 180
    if-gt v7, v8, :cond_a

    .line 181
    .line 182
    if-lez v7, :cond_b

    .line 183
    .line 184
    iget-object v7, v2, Lp2/i;->b:Li2/f;

    .line 185
    .line 186
    invoke-virtual {v3, v7}, Lp2/c;->j(Li2/f;)V

    .line 187
    .line 188
    .line 189
    goto :goto_3

    .line 190
    :cond_b
    invoke-virtual {v2, v3}, Lp2/i;->a(Li2/n0;)Z

    .line 191
    .line 192
    .line 193
    move-result v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 194
    if-eqz v7, :cond_a

    .line 195
    .line 196
    :goto_3
    invoke-virtual {p1}, Li2/g;->u()Ljava/lang/Object;

    .line 197
    .line 198
    .line 199
    move-result-object p1

    .line 200
    if-ne p1, v1, :cond_c

    .line 201
    .line 202
    goto :goto_4

    .line 203
    :cond_c
    move-object p1, v6

    .line 204
    :goto_4
    if-ne p1, v1, :cond_d

    .line 205
    .line 206
    move-object v6, p1

    .line 207
    goto :goto_5

    .line 208
    :catchall_1
    move-exception v0

    .line 209
    invoke-virtual {p1}, Li2/g;->C()V

    .line 210
    .line 211
    .line 212
    throw v0

    .line 213
    :cond_d
    :goto_5
    if-ne v6, v1, :cond_e

    .line 214
    .line 215
    return-object v1

    .line 216
    :cond_e
    move-object v3, p0

    .line 217
    :goto_6
    :try_start_2
    iget-object p1, v3, LD1/w;->c:Ljava/lang/Object;

    .line 218
    .line 219
    if-nez p1, :cond_10

    .line 220
    .line 221
    iget-object p1, v3, LD1/w;->a:Ljava/lang/Object;

    .line 222
    .line 223
    check-cast p1, LS1/h;

    .line 224
    .line 225
    iput-object v3, v0, LD1/v;->j:LD1/w;

    .line 226
    .line 227
    iput-object v2, v0, LD1/v;->k:Lp2/a;

    .line 228
    .line 229
    iput v4, v0, LD1/v;->n:I

    .line 230
    .line 231
    invoke-interface {p1, v0}, LY1/l;->b(Ljava/lang/Object;)Ljava/lang/Object;

    .line 232
    .line 233
    .line 234
    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 235
    if-ne p1, v1, :cond_f

    .line 236
    .line 237
    return-object v1

    .line 238
    :cond_f
    move-object v1, v2

    .line 239
    move-object v0, v3

    .line 240
    :goto_7
    :try_start_3
    iput-object p1, v0, LD1/w;->c:Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 241
    .line 242
    move-object v2, v1

    .line 243
    goto :goto_8

    .line 244
    :catchall_2
    move-exception p1

    .line 245
    move-object v1, v2

    .line 246
    goto :goto_9

    .line 247
    :cond_10
    :goto_8
    check-cast v2, Lp2/d;

    .line 248
    .line 249
    invoke-virtual {v2, v5}, Lp2/d;->c(Ljava/lang/Object;)V

    .line 250
    .line 251
    .line 252
    goto :goto_a

    .line 253
    :goto_9
    check-cast v1, Lp2/d;

    .line 254
    .line 255
    invoke-virtual {v1, v5}, Lp2/d;->c(Ljava/lang/Object;)V

    .line 256
    .line 257
    .line 258
    throw p1

    .line 259
    :cond_11
    :goto_a
    return-object p1
.end method

.method public b()Ljava/util/logging/Logger;
    .locals 2

    .line 1
    iget-object v0, p0, LD1/w;->c:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/util/logging/Logger;

    .line 4
    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    return-object v0

    .line 8
    :cond_0
    iget-object v0, p0, LD1/w;->a:Ljava/lang/Object;

    .line 9
    .line 10
    monitor-enter v0

    .line 11
    :try_start_0
    iget-object v1, p0, LD1/w;->c:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast v1, Ljava/util/logging/Logger;

    .line 14
    .line 15
    if-eqz v1, :cond_1

    .line 16
    .line 17
    monitor-exit v0

    .line 18
    return-object v1

    .line 19
    :catchall_0
    move-exception v1

    .line 20
    goto :goto_0

    .line 21
    :cond_1
    iget-object v1, p0, LD1/w;->b:Ljava/lang/Object;

    .line 22
    .line 23
    check-cast v1, Ljava/lang/String;

    .line 24
    .line 25
    invoke-static {v1}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    iput-object v1, p0, LD1/w;->c:Ljava/lang/Object;

    .line 30
    .line 31
    monitor-exit v0

    .line 32
    return-object v1

    .line 33
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 34
    throw v1
.end method
