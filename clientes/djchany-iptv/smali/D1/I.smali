.class public final LD1/I;
.super LS1/h;
.source "SourceFile"

# interfaces
.implements LY1/p;


# instance fields
.field public final synthetic k:LB/g;

.field public final synthetic l:Ljava/lang/String;

.field public final synthetic m:[LM1/e;


# direct methods
.method public constructor <init>(LB/g;Ljava/lang/String;[LM1/e;LQ1/d;)V
    .locals 0

    .line 1
    iput-object p1, p0, LD1/I;->k:LB/g;

    .line 2
    .line 3
    iput-object p2, p0, LD1/I;->l:Ljava/lang/String;

    .line 4
    .line 5
    iput-object p3, p0, LD1/I;->m:[LM1/e;

    .line 6
    .line 7
    const/4 p1, 0x2

    .line 8
    invoke-direct {p0, p1, p4}, LS1/h;-><init>(ILQ1/d;)V

    .line 9
    .line 10
    .line 11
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
    invoke-virtual {p0, p2, p1}, LD1/I;->k(LQ1/d;Ljava/lang/Object;)LQ1/d;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    check-cast p1, LD1/I;

    .line 10
    .line 11
    sget-object p2, LM1/k;->a:LM1/k;

    .line 12
    .line 13
    invoke-virtual {p1, p2}, LD1/I;->l(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    return-object p1
.end method

.method public final k(LQ1/d;Ljava/lang/Object;)LQ1/d;
    .locals 3

    .line 1
    new-instance p2, LD1/I;

    .line 2
    .line 3
    iget-object v0, p0, LD1/I;->m:[LM1/e;

    .line 4
    .line 5
    iget-object v1, p0, LD1/I;->k:LB/g;

    .line 6
    .line 7
    iget-object v2, p0, LD1/I;->l:Ljava/lang/String;

    .line 8
    .line 9
    invoke-direct {p2, v1, v2, v0, p1}, LD1/I;-><init>(LB/g;Ljava/lang/String;[LM1/e;LQ1/d;)V

    .line 10
    .line 11
    .line 12
    return-object p2
.end method

.method public final l(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    .line 1
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 2
    .line 3
    .line 4
    iget-object p1, p0, LD1/I;->k:LB/g;

    .line 5
    .line 6
    iget-object v0, p1, LB/g;->k:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v0, Lq2/n;

    .line 9
    .line 10
    invoke-virtual {v0}, Lq2/n;->f()Lq2/m;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    const/16 v4, 0xe

    .line 15
    .line 16
    const/4 v5, 0x0

    .line 17
    const-string v2, "player_api.php"

    .line 18
    .line 19
    const/4 v3, 0x0

    .line 20
    const/4 v6, 0x0

    .line 21
    move-object v1, v0

    .line 22
    invoke-virtual/range {v1 .. v6}, Lq2/m;->g(Ljava/lang/String;IIZZ)V

    .line 23
    .line 24
    .line 25
    const-string v1, "username"

    .line 26
    .line 27
    iget-object v2, p1, LB/g;->h:Ljava/lang/Object;

    .line 28
    .line 29
    check-cast v2, Ljava/lang/String;

    .line 30
    .line 31
    invoke-virtual {v0, v1, v2}, Lq2/m;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    const-string v1, "password"

    .line 35
    .line 36
    iget-object p1, p1, LB/g;->i:Ljava/lang/Object;

    .line 37
    .line 38
    check-cast p1, Ljava/lang/String;

    .line 39
    .line 40
    invoke-virtual {v0, v1, p1}, Lq2/m;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    iget-object p1, p0, LD1/I;->l:Ljava/lang/String;

    .line 44
    .line 45
    if-eqz p1, :cond_0

    .line 46
    .line 47
    const-string v1, "action"

    .line 48
    .line 49
    invoke-virtual {v0, v1, p1}, Lq2/m;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    :cond_0
    iget-object p1, p0, LD1/I;->m:[LM1/e;

    .line 53
    .line 54
    array-length v1, p1

    .line 55
    const/4 v2, 0x0

    .line 56
    const/4 v3, 0x0

    .line 57
    :goto_0
    if-ge v3, v1, :cond_1

    .line 58
    .line 59
    aget-object v4, p1, v3

    .line 60
    .line 61
    iget-object v5, v4, LM1/e;->g:Ljava/lang/Object;

    .line 62
    .line 63
    check-cast v5, Ljava/lang/String;

    .line 64
    .line 65
    iget-object v4, v4, LM1/e;->h:Ljava/lang/Object;

    .line 66
    .line 67
    check-cast v4, Ljava/lang/String;

    .line 68
    .line 69
    invoke-virtual {v0, v5, v4}, Lq2/m;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    .line 71
    .line 72
    add-int/lit8 v3, v3, 0x1

    .line 73
    .line 74
    goto :goto_0

    .line 75
    :cond_1
    new-instance p1, Ljava/util/LinkedHashMap;

    .line 76
    .line 77
    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 78
    .line 79
    .line 80
    new-instance v1, Ljava/util/ArrayList;

    .line 81
    .line 82
    const/16 v3, 0x14

    .line 83
    .line 84
    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 85
    .line 86
    .line 87
    invoke-virtual {v0}, Lq2/m;->b()Lq2/n;

    .line 88
    .line 89
    .line 90
    move-result-object v5

    .line 91
    new-instance v7, Lq2/l;

    .line 92
    .line 93
    new-array v0, v2, [Ljava/lang/String;

    .line 94
    .line 95
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    move-result-object v0

    .line 99
    check-cast v0, [Ljava/lang/String;

    .line 100
    .line 101
    invoke-direct {v7, v0}, Lq2/l;-><init>([Ljava/lang/String;)V

    .line 102
    .line 103
    .line 104
    sget-object v0, Lr2/b;->a:[B

    .line 105
    .line 106
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    .line 107
    .line 108
    .line 109
    move-result v0

    .line 110
    if-eqz v0, :cond_2

    .line 111
    .line 112
    sget-object p1, LN1/s;->g:LN1/s;

    .line 113
    .line 114
    :goto_1
    move-object v9, p1

    .line 115
    goto :goto_2

    .line 116
    :cond_2
    new-instance v0, Ljava/util/LinkedHashMap;

    .line 117
    .line 118
    invoke-direct {v0, p1}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    .line 119
    .line 120
    .line 121
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 122
    .line 123
    .line 124
    move-result-object p1

    .line 125
    const-string v0, "{\n    Collections.unmodi\u2026(LinkedHashMap(this))\n  }"

    .line 126
    .line 127
    invoke-static {p1, v0}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 128
    .line 129
    .line 130
    goto :goto_1

    .line 131
    :goto_2
    new-instance p1, Le0/d;

    .line 132
    .line 133
    const-string v6, "GET"

    .line 134
    .line 135
    const/4 v8, 0x0

    .line 136
    move-object v4, p1

    .line 137
    invoke-direct/range {v4 .. v9}, Le0/d;-><init>(Lq2/n;Ljava/lang/String;Lq2/l;Lq2/t;Ljava/util/Map;)V

    .line 138
    .line 139
    .line 140
    invoke-static {}, LD1/p;->a()Lq2/r;

    .line 141
    .line 142
    .line 143
    move-result-object v0

    .line 144
    invoke-virtual {v0, p1}, Lq2/r;->a(Le0/d;)Lu2/j;

    .line 145
    .line 146
    .line 147
    move-result-object p1

    .line 148
    invoke-virtual {p1}, Lu2/j;->f()Lq2/v;

    .line 149
    .line 150
    .line 151
    move-result-object p1

    .line 152
    const/16 v0, 0x191

    .line 153
    .line 154
    iget v1, p1, Lq2/v;->j:I

    .line 155
    .line 156
    if-eq v1, v0, :cond_7

    .line 157
    .line 158
    const/16 v0, 0x193

    .line 159
    .line 160
    if-eq v1, v0, :cond_7

    .line 161
    .line 162
    const/16 v0, 0x194

    .line 163
    .line 164
    if-eq v1, v0, :cond_6

    .line 165
    .line 166
    :try_start_0
    invoke-virtual {p1}, Lq2/v;->c()Z

    .line 167
    .line 168
    .line 169
    move-result v0

    .line 170
    if-eqz v0, :cond_5

    .line 171
    .line 172
    iget-object v0, p1, Lq2/v;->m:Lo1/n;

    .line 173
    .line 174
    const/4 v1, 0x0

    .line 175
    if-eqz v0, :cond_3

    .line 176
    .line 177
    invoke-virtual {v0}, Lo1/n;->h()Ljava/lang/String;

    .line 178
    .line 179
    .line 180
    move-result-object v0

    .line 181
    goto :goto_3

    .line 182
    :catchall_0
    move-exception v0

    .line 183
    goto :goto_4

    .line 184
    :cond_3
    move-object v0, v1

    .line 185
    :goto_3
    if-nez v0, :cond_4

    .line 186
    .line 187
    const-string v0, ""
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 188
    .line 189
    :cond_4
    invoke-static {p1, v1}, Ly2/d;->g(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 190
    .line 191
    .line 192
    return-object v0

    .line 193
    :cond_5
    :try_start_1
    new-instance v0, LD1/S;

    .line 194
    .line 195
    new-instance v2, Ljava/lang/StringBuilder;

    .line 196
    .line 197
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 198
    .line 199
    .line 200
    const-string v3, "El servidor respondi\u00f3 con error "

    .line 201
    .line 202
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 203
    .line 204
    .line 205
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 206
    .line 207
    .line 208
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 209
    .line 210
    .line 211
    move-result-object v1

    .line 212
    invoke-direct {v0, v1}, LD1/S;-><init>(Ljava/lang/String;)V

    .line 213
    .line 214
    .line 215
    throw v0

    .line 216
    :cond_6
    new-instance v0, LD1/S;

    .line 217
    .line 218
    const-string v1, "Ese servidor no tiene la API de Xtream (error 404). Usa el DNS y los datos de una L\u00cdNEA (los del enlace M3U), no los del panel de revendedor. Tambi\u00e9n puedes pegar el enlace M3U completo en el campo Servidor."

    .line 219
    .line 220
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 221
    .line 222
    .line 223
    throw v0

    .line 224
    :cond_7
    new-instance v0, LD1/S;

    .line 225
    .line 226
    const-string v1, "Usuario o contrase\u00f1a incorrectos"

    .line 227
    .line 228
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 229
    .line 230
    .line 231
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 232
    :goto_4
    :try_start_2
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 233
    :catchall_1
    move-exception v1

    .line 234
    invoke-static {p1, v0}, Ly2/d;->g(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 235
    .line 236
    .line 237
    throw v1
.end method
