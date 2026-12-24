.class public final LE1/s;
.super LS1/h;
.source "SourceFile"

# interfaces
.implements LY1/p;


# instance fields
.field public k:I

.field public final synthetic l:Lcom/djchany/iptv/ui/HomeActivity;


# direct methods
.method public constructor <init>(Lcom/djchany/iptv/ui/HomeActivity;LQ1/d;)V
    .locals 0

    .line 1
    iput-object p1, p0, LE1/s;->l:Lcom/djchany/iptv/ui/HomeActivity;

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
    invoke-virtual {p0, p2, p1}, LE1/s;->k(LQ1/d;Ljava/lang/Object;)LQ1/d;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    check-cast p1, LE1/s;

    .line 10
    .line 11
    sget-object p2, LM1/k;->a:LM1/k;

    .line 12
    .line 13
    invoke-virtual {p1, p2}, LE1/s;->l(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    return-object p1
.end method

.method public final k(LQ1/d;Ljava/lang/Object;)LQ1/d;
    .locals 1

    .line 1
    new-instance p2, LE1/s;

    .line 2
    .line 3
    iget-object v0, p0, LE1/s;->l:Lcom/djchany/iptv/ui/HomeActivity;

    .line 4
    .line 5
    invoke-direct {p2, v0, p1}, LE1/s;-><init>(Lcom/djchany/iptv/ui/HomeActivity;LQ1/d;)V

    .line 6
    .line 7
    .line 8
    return-object p2
.end method

.method public final l(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    .line 1
    sget-object v0, LR1/a;->g:LR1/a;

    .line 2
    .line 3
    iget v1, p0, LE1/s;->k:I

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    const/4 v3, 0x1

    .line 7
    if-eqz v1, :cond_1

    .line 8
    .line 9
    if-ne v1, v3, :cond_0

    .line 10
    .line 11
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 12
    .line 13
    .line 14
    goto :goto_0

    .line 15
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 16
    .line 17
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 18
    .line 19
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    throw p1

    .line 23
    :cond_1
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 24
    .line 25
    .line 26
    iput v3, p0, LE1/s;->k:I

    .line 27
    .line 28
    sget-object p1, Li2/C;->a:Lo2/e;

    .line 29
    .line 30
    sget-object p1, Lo2/d;->i:Lo2/d;

    .line 31
    .line 32
    new-instance v1, LD1/i;

    .line 33
    .line 34
    const/4 v3, 0x2

    .line 35
    invoke-direct {v1, v3, v2}, LS1/h;-><init>(ILQ1/d;)V

    .line 36
    .line 37
    .line 38
    invoke-static {p1, v1, p0}, Li2/u;->r(LQ1/i;LY1/p;LQ1/d;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    if-ne p1, v0, :cond_2

    .line 43
    .line 44
    return-object v0

    .line 45
    :cond_2
    :goto_0
    check-cast p1, LD1/h;

    .line 46
    .line 47
    instance-of v0, p1, LD1/f;

    .line 48
    .line 49
    const-string v1, "activation_stamp"

    .line 50
    .line 51
    const-string v3, "sp"

    .line 52
    .line 53
    const-wide/16 v4, 0x0

    .line 54
    .line 55
    if-eqz v0, :cond_5

    .line 56
    .line 57
    check-cast p1, LD1/f;

    .line 58
    .line 59
    iget-object v0, p1, LD1/f;->a:LD1/c;

    .line 60
    .line 61
    iget-wide v6, v0, LD1/c;->b:J

    .line 62
    .line 63
    sget-object v0, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 64
    .line 65
    if-eqz v0, :cond_4

    .line 66
    .line 67
    invoke-interface {v0, v1, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    .line 68
    .line 69
    .line 70
    move-result-wide v0

    .line 71
    cmp-long v3, v6, v0

    .line 72
    .line 73
    if-eqz v3, :cond_3

    .line 74
    .line 75
    iget-object v0, p1, LD1/f;->a:LD1/c;

    .line 76
    .line 77
    invoke-static {v0}, LD1/j;->a(LD1/c;)Z

    .line 78
    .line 79
    .line 80
    move-result v0

    .line 81
    iget-object v1, p0, LE1/s;->l:Lcom/djchany/iptv/ui/HomeActivity;

    .line 82
    .line 83
    const-string v3, "Tu proveedor actualiz\u00f3 tu lista"

    .line 84
    .line 85
    invoke-static {v1, v3}, LE1/r0;->h(Landroid/content/Context;Ljava/lang/String;)V

    .line 86
    .line 87
    .line 88
    if-eqz v0, :cond_3

    .line 89
    .line 90
    sget-object v0, LD1/F;->a:LD1/F;

    .line 91
    .line 92
    sput-object v2, LD1/F;->c:LD1/a;

    .line 93
    .line 94
    iget-object v0, p0, LE1/s;->l:Lcom/djchany/iptv/ui/HomeActivity;

    .line 95
    .line 96
    invoke-virtual {v0}, Landroid/app/Activity;->recreate()V

    .line 97
    .line 98
    .line 99
    :cond_3
    iget-object p1, p1, LD1/f;->a:LD1/c;

    .line 100
    .line 101
    iget-object p1, p1, LD1/c;->c:Ljava/lang/String;

    .line 102
    .line 103
    if-eqz p1, :cond_c

    .line 104
    .line 105
    iget-object v0, p0, LE1/s;->l:Lcom/djchany/iptv/ui/HomeActivity;

    .line 106
    .line 107
    invoke-static {v0, p1}, Lcom/djchany/iptv/ui/HomeActivity;->n(Lcom/djchany/iptv/ui/HomeActivity;Ljava/lang/String;)V

    .line 108
    .line 109
    .line 110
    goto/16 :goto_2

    .line 111
    .line 112
    :cond_4
    invoke-static {v3}, LZ1/g;->h(Ljava/lang/String;)V

    .line 113
    .line 114
    .line 115
    throw v2

    .line 116
    :cond_5
    instance-of v0, p1, LD1/g;

    .line 117
    .line 118
    if-eqz v0, :cond_b

    .line 119
    .line 120
    sget-object p1, LN1/r;->g:LN1/r;

    .line 121
    .line 122
    invoke-static {p1}, Ly2/l;->S(Ljava/util/List;)V

    .line 123
    .line 124
    .line 125
    sget-object p1, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 126
    .line 127
    if-eqz p1, :cond_a

    .line 128
    .line 129
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 130
    .line 131
    .line 132
    move-result-object p1

    .line 133
    const-string v0, "activated"

    .line 134
    .line 135
    const/4 v6, 0x0

    .line 136
    invoke-interface {p1, v0, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 137
    .line 138
    .line 139
    move-result-object p1

    .line 140
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 141
    .line 142
    .line 143
    sget-object p1, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 144
    .line 145
    if-eqz p1, :cond_9

    .line 146
    .line 147
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 148
    .line 149
    .line 150
    move-result-object p1

    .line 151
    invoke-interface {p1, v1, v4, v5}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 152
    .line 153
    .line 154
    move-result-object p1

    .line 155
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 156
    .line 157
    .line 158
    invoke-static {}, Ly2/l;->B()LD1/s;

    .line 159
    .line 160
    .line 161
    move-result-object p1

    .line 162
    if-nez p1, :cond_6

    .line 163
    .line 164
    sget-object p1, LD1/F;->a:LD1/F;

    .line 165
    .line 166
    sput-object v2, LD1/F;->b:LB/g;

    .line 167
    .line 168
    sput-object v2, LD1/F;->c:LD1/a;

    .line 169
    .line 170
    invoke-static {}, LD1/F;->a()V

    .line 171
    .line 172
    .line 173
    goto :goto_1

    .line 174
    :cond_6
    invoke-static {}, Ly2/l;->B()LD1/s;

    .line 175
    .line 176
    .line 177
    move-result-object p1

    .line 178
    if-eqz p1, :cond_7

    .line 179
    .line 180
    sget-object v0, LD1/F;->a:LD1/F;

    .line 181
    .line 182
    invoke-static {p1, v2}, LD1/F;->j(LD1/s;LD1/a;)V

    .line 183
    .line 184
    .line 185
    :cond_7
    :goto_1
    sget-object p1, LD1/F;->a:LD1/F;

    .line 186
    .line 187
    sget-object p1, LD1/F;->b:LB/g;

    .line 188
    .line 189
    if-nez p1, :cond_8

    .line 190
    .line 191
    iget-object p1, p0, LE1/s;->l:Lcom/djchany/iptv/ui/HomeActivity;

    .line 192
    .line 193
    const-string v0, "Este equipo fue desactivado por tu proveedor"

    .line 194
    .line 195
    invoke-static {p1, v0}, LE1/r0;->h(Landroid/content/Context;Ljava/lang/String;)V

    .line 196
    .line 197
    .line 198
    iget-object p1, p0, LE1/s;->l:Lcom/djchany/iptv/ui/HomeActivity;

    .line 199
    .line 200
    new-instance v0, Landroid/content/Intent;

    .line 201
    .line 202
    iget-object v1, p0, LE1/s;->l:Lcom/djchany/iptv/ui/HomeActivity;

    .line 203
    .line 204
    const-class v2, Lcom/djchany/iptv/ui/LoginActivity;

    .line 205
    .line 206
    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 207
    .line 208
    .line 209
    const v1, 0x10008000

    .line 210
    .line 211
    .line 212
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 213
    .line 214
    .line 215
    move-result-object v0

    .line 216
    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 217
    .line 218
    .line 219
    iget-object p1, p0, LE1/s;->l:Lcom/djchany/iptv/ui/HomeActivity;

    .line 220
    .line 221
    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    .line 222
    .line 223
    .line 224
    goto :goto_2

    .line 225
    :cond_8
    iget-object p1, p0, LE1/s;->l:Lcom/djchany/iptv/ui/HomeActivity;

    .line 226
    .line 227
    invoke-virtual {p1}, Landroid/app/Activity;->recreate()V

    .line 228
    .line 229
    .line 230
    goto :goto_2

    .line 231
    :cond_9
    invoke-static {v3}, LZ1/g;->h(Ljava/lang/String;)V

    .line 232
    .line 233
    .line 234
    throw v2

    .line 235
    :cond_a
    invoke-static {v3}, LZ1/g;->h(Ljava/lang/String;)V

    .line 236
    .line 237
    .line 238
    throw v2

    .line 239
    :cond_b
    instance-of p1, p1, LD1/e;

    .line 240
    .line 241
    if-eqz p1, :cond_d

    .line 242
    .line 243
    :cond_c
    :goto_2
    sget-object p1, LM1/k;->a:LM1/k;

    .line 244
    .line 245
    return-object p1

    .line 246
    :cond_d
    new-instance p1, LM1/d;

    .line 247
    .line 248
    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    .line 249
    .line 250
    .line 251
    throw p1
.end method
