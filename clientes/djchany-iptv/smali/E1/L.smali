.class public final LE1/L;
.super LS1/h;
.source "SourceFile"

# interfaces
.implements LY1/p;


# instance fields
.field public k:LB/g;

.field public l:I

.field public final synthetic m:LD1/s;

.field public final synthetic n:Lcom/djchany/iptv/ui/LoginActivity;


# direct methods
.method public constructor <init>(LD1/s;Lcom/djchany/iptv/ui/LoginActivity;LQ1/d;)V
    .locals 0

    .line 1
    iput-object p1, p0, LE1/L;->m:LD1/s;

    .line 2
    .line 3
    iput-object p2, p0, LE1/L;->n:Lcom/djchany/iptv/ui/LoginActivity;

    .line 4
    .line 5
    const/4 p1, 0x2

    .line 6
    invoke-direct {p0, p1, p3}, LS1/h;-><init>(ILQ1/d;)V

    .line 7
    .line 8
    .line 9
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
    invoke-virtual {p0, p2, p1}, LE1/L;->k(LQ1/d;Ljava/lang/Object;)LQ1/d;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    check-cast p1, LE1/L;

    .line 10
    .line 11
    sget-object p2, LM1/k;->a:LM1/k;

    .line 12
    .line 13
    invoke-virtual {p1, p2}, LE1/L;->l(Ljava/lang/Object;)Ljava/lang/Object;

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
    new-instance p2, LE1/L;

    .line 2
    .line 3
    iget-object v0, p0, LE1/L;->m:LD1/s;

    .line 4
    .line 5
    iget-object v1, p0, LE1/L;->n:Lcom/djchany/iptv/ui/LoginActivity;

    .line 6
    .line 7
    invoke-direct {p2, v0, v1, p1}, LE1/L;-><init>(LD1/s;Lcom/djchany/iptv/ui/LoginActivity;LQ1/d;)V

    .line 8
    .line 9
    .line 10
    return-object p2
.end method

.method public final l(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    .line 1
    const-string v0, "No se pudo conectar con el servidor: "

    .line 2
    .line 3
    const-string v1, "Error: "

    .line 4
    .line 5
    const-string v2, "La cuenta no est\u00e1 activa (estado: "

    .line 6
    .line 7
    sget-object v3, LR1/a;->g:LR1/a;

    .line 8
    .line 9
    iget v4, p0, LE1/L;->l:I

    .line 10
    .line 11
    iget-object v5, p0, LE1/L;->m:LD1/s;

    .line 12
    .line 13
    const/4 v6, 0x1

    .line 14
    const/4 v7, 0x0

    .line 15
    iget-object v8, p0, LE1/L;->n:Lcom/djchany/iptv/ui/LoginActivity;

    .line 16
    .line 17
    if-eqz v4, :cond_1

    .line 18
    .line 19
    if-ne v4, v6, :cond_0

    .line 20
    .line 21
    iget-object v3, p0, LE1/L;->k:LB/g;

    .line 22
    .line 23
    :try_start_0
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_3
    .catch LD1/S; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :catchall_0
    move-exception p1

    .line 28
    goto/16 :goto_7

    .line 29
    .line 30
    :catch_0
    move-exception p1

    .line 31
    goto/16 :goto_2

    .line 32
    .line 33
    :catch_1
    move-exception p1

    .line 34
    goto/16 :goto_3

    .line 35
    .line 36
    :catch_2
    move-exception p1

    .line 37
    goto/16 :goto_4

    .line 38
    .line 39
    :catch_3
    move-exception p1

    .line 40
    goto/16 :goto_6

    .line 41
    .line 42
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 43
    .line 44
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 45
    .line 46
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    throw p1

    .line 50
    :cond_1
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 51
    .line 52
    .line 53
    :try_start_1
    new-instance p1, LB/g;

    .line 54
    .line 55
    iget-object v4, v5, LD1/s;->b:Ljava/lang/String;

    .line 56
    .line 57
    iget-object v9, v5, LD1/s;->c:Ljava/lang/String;

    .line 58
    .line 59
    iget-object v10, v5, LD1/s;->d:Ljava/lang/String;

    .line 60
    .line 61
    invoke-direct {p1, v4, v9, v10}, LB/g;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    iput-object p1, p0, LE1/L;->k:LB/g;

    .line 65
    .line 66
    iput v6, p0, LE1/L;->l:I

    .line 67
    .line 68
    invoke-virtual {p1, p0}, LB/g;->t(LS1/c;)Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    move-result-object v4

    .line 72
    if-ne v4, v3, :cond_2

    .line 73
    .line 74
    return-object v3

    .line 75
    :cond_2
    move-object v3, p1

    .line 76
    move-object p1, v4

    .line 77
    :goto_0
    check-cast p1, LD1/a;

    .line 78
    .line 79
    iget-object v4, p1, LD1/a;->b:Ljava/lang/String;

    .line 80
    .line 81
    const-string v6, "Active"

    .line 82
    .line 83
    invoke-virtual {v4, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 84
    .line 85
    .line 86
    move-result v4

    .line 87
    if-eqz v4, :cond_3

    .line 88
    .line 89
    iget-object v2, v3, LB/g;->j:Ljava/lang/Object;

    .line 90
    .line 91
    check-cast v2, Ljava/lang/String;

    .line 92
    .line 93
    invoke-static {v5, v2}, LD1/s;->a(LD1/s;Ljava/lang/String;)LD1/s;

    .line 94
    .line 95
    .line 96
    move-result-object v2

    .line 97
    invoke-static {v2}, Ly2/l;->X(LD1/s;)V

    .line 98
    .line 99
    .line 100
    sget-object v3, LD1/F;->a:LD1/F;

    .line 101
    .line 102
    invoke-static {v2, p1}, LD1/F;->j(LD1/s;LD1/a;)V

    .line 103
    .line 104
    .line 105
    sget p1, Lcom/djchany/iptv/ui/LoginActivity;->O:I

    .line 106
    .line 107
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 108
    .line 109
    .line 110
    new-instance p1, Landroid/content/Intent;

    .line 111
    .line 112
    const-class v2, Lcom/djchany/iptv/ui/HomeActivity;

    .line 113
    .line 114
    invoke-direct {p1, v8, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 115
    .line 116
    .line 117
    const v2, 0x10008000

    .line 118
    .line 119
    .line 120
    invoke-virtual {p1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 121
    .line 122
    .line 123
    move-result-object p1

    .line 124
    invoke-virtual {v8, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 125
    .line 126
    .line 127
    invoke-virtual {v8}, Landroid/app/Activity;->finish()V
    :try_end_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_3
    .catch LD1/S; {:try_start_1 .. :try_end_1} :catch_2
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 128
    .line 129
    .line 130
    :goto_1
    invoke-virtual {v8, v7}, Lcom/djchany/iptv/ui/LoginActivity;->p(Z)V

    .line 131
    .line 132
    .line 133
    goto :goto_5

    .line 134
    :cond_3
    :try_start_2
    new-instance v3, LD1/S;

    .line 135
    .line 136
    iget-object p1, p1, LD1/a;->b:Ljava/lang/String;

    .line 137
    .line 138
    new-instance v4, Ljava/lang/StringBuilder;

    .line 139
    .line 140
    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 141
    .line 142
    .line 143
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 144
    .line 145
    .line 146
    const-string p1, ")"

    .line 147
    .line 148
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 149
    .line 150
    .line 151
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 152
    .line 153
    .line 154
    move-result-object p1

    .line 155
    invoke-direct {v3, p1}, LD1/S;-><init>(Ljava/lang/String;)V

    .line 156
    .line 157
    .line 158
    throw v3
    :try_end_2
    .catch Ljava/util/concurrent/CancellationException; {:try_start_2 .. :try_end_2} :catch_3
    .catch LD1/S; {:try_start_2 .. :try_end_2} :catch_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 159
    :goto_2
    :try_start_3
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 160
    .line 161
    .line 162
    move-result-object v0

    .line 163
    if-nez v0, :cond_4

    .line 164
    .line 165
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 166
    .line 167
    .line 168
    move-result-object p1

    .line 169
    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 170
    .line 171
    .line 172
    move-result-object v0

    .line 173
    :cond_4
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 174
    .line 175
    .line 176
    move-result-object p1

    .line 177
    sget v0, Lcom/djchany/iptv/ui/LoginActivity;->O:I

    .line 178
    .line 179
    invoke-virtual {v8, p1}, Lcom/djchany/iptv/ui/LoginActivity;->q(Ljava/lang/String;)V

    .line 180
    .line 181
    .line 182
    goto :goto_1

    .line 183
    :goto_3
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 184
    .line 185
    .line 186
    move-result-object v1

    .line 187
    if-nez v1, :cond_5

    .line 188
    .line 189
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 190
    .line 191
    .line 192
    move-result-object p1

    .line 193
    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 194
    .line 195
    .line 196
    move-result-object v1

    .line 197
    :cond_5
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 198
    .line 199
    .line 200
    move-result-object p1

    .line 201
    sget v0, Lcom/djchany/iptv/ui/LoginActivity;->O:I

    .line 202
    .line 203
    invoke-virtual {v8, p1}, Lcom/djchany/iptv/ui/LoginActivity;->q(Ljava/lang/String;)V

    .line 204
    .line 205
    .line 206
    goto :goto_1

    .line 207
    :catch_4
    const-string p1, "El servidor no respondi\u00f3 como un panel Xtream Codes"

    .line 208
    .line 209
    sget v0, Lcom/djchany/iptv/ui/LoginActivity;->O:I

    .line 210
    .line 211
    invoke-virtual {v8, p1}, Lcom/djchany/iptv/ui/LoginActivity;->q(Ljava/lang/String;)V

    .line 212
    .line 213
    .line 214
    goto :goto_1

    .line 215
    :goto_4
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 216
    .line 217
    .line 218
    move-result-object p1

    .line 219
    if-nez p1, :cond_6

    .line 220
    .line 221
    const-string p1, "No se pudo iniciar sesi\u00f3n"

    .line 222
    .line 223
    :cond_6
    sget v0, Lcom/djchany/iptv/ui/LoginActivity;->O:I

    .line 224
    .line 225
    invoke-virtual {v8, p1}, Lcom/djchany/iptv/ui/LoginActivity;->q(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 226
    .line 227
    .line 228
    goto :goto_1

    .line 229
    :goto_5
    sget-object p1, LM1/k;->a:LM1/k;

    .line 230
    .line 231
    return-object p1

    .line 232
    :goto_6
    :try_start_4
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 233
    :goto_7
    sget v0, Lcom/djchany/iptv/ui/LoginActivity;->O:I

    .line 234
    .line 235
    invoke-virtual {v8, v7}, Lcom/djchany/iptv/ui/LoginActivity;->p(Z)V

    .line 236
    .line 237
    .line 238
    throw p1
.end method
