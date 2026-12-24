.class public final synthetic LE1/K;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p2, p0, LE1/K;->g:I

    iput-object p1, p0, LE1/K;->h:Ljava/lang/Object;

    iput-object p3, p0, LE1/K;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 8

    .line 1
    const/4 v0, 0x0

    .line 2
    iget v1, p0, LE1/K;->g:I

    .line 3
    .line 4
    packed-switch v1, :pswitch_data_0

    .line 5
    .line 6
    .line 7
    new-instance v6, Landroid/widget/ProgressBar;

    .line 8
    .line 9
    iget-object p1, p0, LE1/K;->h:Ljava/lang/Object;

    .line 10
    .line 11
    move-object v4, p1

    .line 12
    check-cast v4, Lh/l;

    .line 13
    .line 14
    const p1, 0x1010078

    .line 15
    .line 16
    .line 17
    invoke-direct {v6, v4, v0, p1}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 18
    .line 19
    .line 20
    const/16 p1, 0x64

    .line 21
    .line 22
    invoke-virtual {v6, p1}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 23
    .line 24
    .line 25
    const/16 p1, 0x30

    .line 26
    .line 27
    const/16 p2, 0x20

    .line 28
    .line 29
    invoke-virtual {v6, p1, p2, p1, p2}, Landroid/view/View;->setPadding(IIII)V

    .line 30
    .line 31
    .line 32
    new-instance p1, Lh/h;

    .line 33
    .line 34
    invoke-direct {p1, v4}, Lh/h;-><init>(Landroid/content/Context;)V

    .line 35
    .line 36
    .line 37
    iget-object p2, p0, LE1/K;->i:Ljava/lang/Object;

    .line 38
    .line 39
    move-object v5, p2

    .line 40
    check-cast v5, LE1/s0;

    .line 41
    .line 42
    iget-object p2, v5, LE1/s0;->b:Ljava/lang/String;

    .line 43
    .line 44
    new-instance v1, Ljava/lang/StringBuilder;

    .line 45
    .line 46
    const-string v2, "Descargando "

    .line 47
    .line 48
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    const-string p2, "\u2026"

    .line 55
    .line 56
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    .line 58
    .line 59
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object p2

    .line 63
    invoke-virtual {p1, p2}, Lh/h;->setTitle(Ljava/lang/CharSequence;)Lh/h;

    .line 64
    .line 65
    .line 66
    move-result-object p1

    .line 67
    invoke-virtual {p1, v6}, Lh/h;->setView(Landroid/view/View;)Lh/h;

    .line 68
    .line 69
    .line 70
    move-result-object p1

    .line 71
    iget-object p2, p1, Lh/h;->a:Lh/d;

    .line 72
    .line 73
    const/4 v1, 0x0

    .line 74
    iput-boolean v1, p2, Lh/d;->k:Z

    .line 75
    .line 76
    invoke-virtual {p1}, Lh/h;->a()Lh/i;

    .line 77
    .line 78
    .line 79
    move-result-object v3

    .line 80
    invoke-static {v4}, Landroidx/lifecycle/H;->d(Landroidx/lifecycle/u;)Landroidx/lifecycle/p;

    .line 81
    .line 82
    .line 83
    move-result-object p1

    .line 84
    new-instance p2, LE1/v0;

    .line 85
    .line 86
    const/4 v7, 0x0

    .line 87
    move-object v2, p2

    .line 88
    invoke-direct/range {v2 .. v7}, LE1/v0;-><init>(Lh/i;Lh/l;LE1/s0;Landroid/widget/ProgressBar;LQ1/d;)V

    .line 89
    .line 90
    .line 91
    const/4 v1, 0x3

    .line 92
    invoke-static {p1, v0, p2, v1}, Li2/u;->l(Li2/r;Lj2/c;LY1/p;I)Li2/f0;

    .line 93
    .line 94
    .line 95
    return-void

    .line 96
    :pswitch_0
    sget v0, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 97
    .line 98
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 99
    .line 100
    .line 101
    move-result-object p2

    .line 102
    iget-object v0, p0, LE1/K;->h:Ljava/lang/Object;

    .line 103
    .line 104
    check-cast v0, LY1/l;

    .line 105
    .line 106
    invoke-interface {v0, p2}, LY1/l;->b(Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 110
    .line 111
    .line 112
    iget-object p1, p0, LE1/K;->i:Ljava/lang/Object;

    .line 113
    .line 114
    check-cast p1, Lcom/djchany/iptv/ui/SettingsActivity;

    .line 115
    .line 116
    invoke-virtual {p1}, Lcom/djchany/iptv/ui/SettingsActivity;->q()V

    .line 117
    .line 118
    .line 119
    const-string p2, "Guardado. Se aplica al abrir el pr\u00f3ximo canal o video."

    .line 120
    .line 121
    invoke-static {p1, p2}, LE1/r0;->h(Landroid/content/Context;Ljava/lang/String;)V

    .line 122
    .line 123
    .line 124
    return-void

    .line 125
    :pswitch_1
    sget p1, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 126
    .line 127
    iget-object p1, p0, LE1/K;->h:Ljava/lang/Object;

    .line 128
    .line 129
    check-cast p1, LY1/a;

    .line 130
    .line 131
    invoke-interface {p1}, LY1/a;->a()Ljava/lang/Object;

    .line 132
    .line 133
    .line 134
    iget-object p1, p0, LE1/K;->i:Ljava/lang/Object;

    .line 135
    .line 136
    check-cast p1, Lcom/djchany/iptv/ui/SettingsActivity;

    .line 137
    .line 138
    invoke-virtual {p1}, Lcom/djchany/iptv/ui/SettingsActivity;->q()V

    .line 139
    .line 140
    .line 141
    return-void

    .line 142
    :pswitch_2
    sget p1, Lcom/djchany/iptv/ui/LoginActivity;->O:I

    .line 143
    .line 144
    iget-object p1, p0, LE1/K;->h:Ljava/lang/Object;

    .line 145
    .line 146
    check-cast p1, LD1/s;

    .line 147
    .line 148
    const-string p2, "p"

    .line 149
    .line 150
    invoke-static {p1, p2}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 151
    .line 152
    .line 153
    invoke-static {}, Ly2/l;->E()Ljava/util/List;

    .line 154
    .line 155
    .line 156
    move-result-object p2

    .line 157
    new-instance v1, Ljava/util/ArrayList;

    .line 158
    .line 159
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 160
    .line 161
    .line 162
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 163
    .line 164
    .line 165
    move-result-object p2

    .line 166
    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 167
    .line 168
    .line 169
    move-result v2

    .line 170
    if-eqz v2, :cond_1

    .line 171
    .line 172
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 173
    .line 174
    .line 175
    move-result-object v2

    .line 176
    move-object v3, v2

    .line 177
    check-cast v3, LD1/s;

    .line 178
    .line 179
    invoke-virtual {v3}, LD1/s;->b()Ljava/lang/String;

    .line 180
    .line 181
    .line 182
    move-result-object v3

    .line 183
    invoke-virtual {p1}, LD1/s;->b()Ljava/lang/String;

    .line 184
    .line 185
    .line 186
    move-result-object v4

    .line 187
    invoke-static {v3, v4}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 188
    .line 189
    .line 190
    move-result v3

    .line 191
    if-nez v3, :cond_0

    .line 192
    .line 193
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 194
    .line 195
    .line 196
    goto :goto_0

    .line 197
    :cond_1
    invoke-static {v1}, Ly2/l;->f0(Ljava/util/ArrayList;)V

    .line 198
    .line 199
    .line 200
    sget-object p2, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 201
    .line 202
    const-string v1, "sp"

    .line 203
    .line 204
    if-eqz p2, :cond_8

    .line 205
    .line 206
    const-string v2, "active"

    .line 207
    .line 208
    invoke-interface {p2, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 209
    .line 210
    .line 211
    move-result-object p2

    .line 212
    invoke-virtual {p1}, LD1/s;->b()Ljava/lang/String;

    .line 213
    .line 214
    .line 215
    move-result-object p1

    .line 216
    invoke-static {p2, p1}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 217
    .line 218
    .line 219
    move-result p1

    .line 220
    if-eqz p1, :cond_2

    .line 221
    .line 222
    invoke-static {v0}, Ly2/l;->a0(Ljava/lang/String;)V

    .line 223
    .line 224
    .line 225
    :cond_2
    sget-object p1, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 226
    .line 227
    if-eqz p1, :cond_7

    .line 228
    .line 229
    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 230
    .line 231
    .line 232
    move-result-object p1

    .line 233
    if-eqz p1, :cond_5

    .line 234
    .line 235
    invoke-static {}, Ly2/l;->E()Ljava/util/List;

    .line 236
    .line 237
    .line 238
    move-result-object p2

    .line 239
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 240
    .line 241
    .line 242
    move-result-object p2

    .line 243
    :cond_3
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 244
    .line 245
    .line 246
    move-result v1

    .line 247
    if-eqz v1, :cond_4

    .line 248
    .line 249
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 250
    .line 251
    .line 252
    move-result-object v1

    .line 253
    move-object v2, v1

    .line 254
    check-cast v2, LD1/s;

    .line 255
    .line 256
    invoke-virtual {v2}, LD1/s;->b()Ljava/lang/String;

    .line 257
    .line 258
    .line 259
    move-result-object v2

    .line 260
    invoke-static {v2, p1}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 261
    .line 262
    .line 263
    move-result v2

    .line 264
    if-eqz v2, :cond_3

    .line 265
    .line 266
    goto :goto_1

    .line 267
    :cond_4
    move-object v1, v0

    .line 268
    :goto_1
    check-cast v1, LD1/s;

    .line 269
    .line 270
    goto :goto_2

    .line 271
    :cond_5
    move-object v1, v0

    .line 272
    :goto_2
    if-nez v1, :cond_6

    .line 273
    .line 274
    sget-object p1, LD1/F;->a:LD1/F;

    .line 275
    .line 276
    sput-object v0, LD1/F;->b:LB/g;

    .line 277
    .line 278
    sput-object v0, LD1/F;->c:LD1/a;

    .line 279
    .line 280
    invoke-static {}, LD1/F;->a()V

    .line 281
    .line 282
    .line 283
    :cond_6
    iget-object p1, p0, LE1/K;->i:Ljava/lang/Object;

    .line 284
    .line 285
    check-cast p1, Lcom/djchany/iptv/ui/LoginActivity;

    .line 286
    .line 287
    invoke-virtual {p1}, Lcom/djchany/iptv/ui/LoginActivity;->o()V

    .line 288
    .line 289
    .line 290
    return-void

    .line 291
    :cond_7
    invoke-static {v1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 292
    .line 293
    .line 294
    throw v0

    .line 295
    :cond_8
    invoke-static {v1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 296
    .line 297
    .line 298
    throw v0

    .line 299
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
