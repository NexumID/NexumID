.class public final synthetic LE1/a0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LY1/q;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Lcom/djchany/iptv/ui/SeriesDetailActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/djchany/iptv/ui/SeriesDetailActivity;I)V
    .locals 0

    .line 1
    iput p2, p0, LE1/a0;->g:I

    iput-object p1, p0, LE1/a0;->h:Lcom/djchany/iptv/ui/SeriesDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final f(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    .line 1
    sget-object v0, LM1/k;->a:LM1/k;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    iget-object v2, p0, LE1/a0;->h:Lcom/djchany/iptv/ui/SeriesDetailActivity;

    .line 5
    .line 6
    const-string v3, "v"

    .line 7
    .line 8
    iget v4, p0, LE1/a0;->g:I

    .line 9
    .line 10
    check-cast p1, Landroid/view/View;

    .line 11
    .line 12
    packed-switch v4, :pswitch_data_0

    .line 13
    .line 14
    .line 15
    check-cast p2, LD1/m;

    .line 16
    .line 17
    check-cast p3, Ljava/lang/Integer;

    .line 18
    .line 19
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 20
    .line 21
    .line 22
    sget p3, Lcom/djchany/iptv/ui/SeriesDetailActivity;->P:I

    .line 23
    .line 24
    invoke-static {p1, v3}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    const-string p3, "e"

    .line 28
    .line 29
    invoke-static {p2, p3}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    const p3, 0x7f0a00b4

    .line 33
    .line 34
    .line 35
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 36
    .line 37
    .line 38
    move-result-object p3

    .line 39
    const-string v3, "findViewById(...)"

    .line 40
    .line 41
    invoke-static {p3, v3}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    check-cast p3, Landroid/widget/ImageView;

    .line 45
    .line 46
    const/4 v3, 0x0

    .line 47
    iget-object v4, p2, LD1/m;->g:Ljava/lang/String;

    .line 48
    .line 49
    if-nez v4, :cond_1

    .line 50
    .line 51
    iget-object v4, v2, Lcom/djchany/iptv/ui/SeriesDetailActivity;->H:LD1/G;

    .line 52
    .line 53
    if-eqz v4, :cond_0

    .line 54
    .line 55
    iget-object v4, v4, LD1/G;->b:Ljava/lang/String;

    .line 56
    .line 57
    goto :goto_0

    .line 58
    :cond_0
    move-object v4, v3

    .line 59
    :goto_0
    if-nez v4, :cond_1

    .line 60
    .line 61
    iget-object v4, v2, Lcom/djchany/iptv/ui/SeriesDetailActivity;->G:Ljava/lang/String;

    .line 62
    .line 63
    :cond_1
    const v5, 0x7f0800c9

    .line 64
    .line 65
    .line 66
    invoke-static {p3, v4, v5}, LE1/r0;->d(Landroid/widget/ImageView;Ljava/lang/String;I)V

    .line 67
    .line 68
    .line 69
    const p3, 0x7f0a0141

    .line 70
    .line 71
    .line 72
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 73
    .line 74
    .line 75
    move-result-object p3

    .line 76
    check-cast p3, Landroid/widget/TextView;

    .line 77
    .line 78
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 79
    .line 80
    .line 81
    iget-object v2, p2, LD1/m;->d:Ljava/lang/String;

    .line 82
    .line 83
    invoke-static {v2}, Lcom/djchany/iptv/ui/SeriesDetailActivity;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object v2

    .line 87
    new-instance v4, Ljava/lang/StringBuilder;

    .line 88
    .line 89
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 90
    .line 91
    .line 92
    iget v5, p2, LD1/m;->c:I

    .line 93
    .line 94
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 95
    .line 96
    .line 97
    const-string v6, ". "

    .line 98
    .line 99
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 100
    .line 101
    .line 102
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    .line 104
    .line 105
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object v2

    .line 109
    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 110
    .line 111
    .line 112
    const p3, 0x7f0a013f

    .line 113
    .line 114
    .line 115
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 116
    .line 117
    .line 118
    move-result-object p3

    .line 119
    check-cast p3, Landroid/widget/TextView;

    .line 120
    .line 121
    new-instance v2, Ljava/lang/StringBuilder;

    .line 122
    .line 123
    const-string v4, "T"

    .line 124
    .line 125
    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 126
    .line 127
    .line 128
    iget v4, p2, LD1/m;->b:I

    .line 129
    .line 130
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 131
    .line 132
    .line 133
    const-string v4, " E"

    .line 134
    .line 135
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 136
    .line 137
    .line 138
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 139
    .line 140
    .line 141
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 142
    .line 143
    .line 144
    move-result-object v2

    .line 145
    iget v4, p2, LD1/m;->h:I

    .line 146
    .line 147
    invoke-static {v4}, LE1/r0;->e(I)Ljava/lang/String;

    .line 148
    .line 149
    .line 150
    move-result-object v4

    .line 151
    invoke-static {v4}, Lh2/g;->J0(Ljava/lang/CharSequence;)Z

    .line 152
    .line 153
    .line 154
    move-result v5

    .line 155
    if-eqz v5, :cond_2

    .line 156
    .line 157
    goto :goto_1

    .line 158
    :cond_2
    move-object v3, v4

    .line 159
    :goto_1
    filled-new-array {v2, v3}, [Ljava/lang/String;

    .line 160
    .line 161
    .line 162
    move-result-object v2

    .line 163
    invoke-static {v2}, LN1/h;->Y([Ljava/lang/Object;)Ljava/util/ArrayList;

    .line 164
    .line 165
    .line 166
    move-result-object v3

    .line 167
    const/4 v6, 0x0

    .line 168
    const/4 v7, 0x0

    .line 169
    const-string v4, "  \u00b7  "

    .line 170
    .line 171
    const/4 v5, 0x0

    .line 172
    const/16 v8, 0x3e

    .line 173
    .line 174
    invoke-static/range {v3 .. v8}, LN1/i;->D0(Ljava/util/Collection;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;LN1/a;I)Ljava/lang/String;

    .line 175
    .line 176
    .line 177
    move-result-object v2

    .line 178
    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 179
    .line 180
    .line 181
    const p3, 0x7f0a0149

    .line 182
    .line 183
    .line 184
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 185
    .line 186
    .line 187
    move-result-object p3

    .line 188
    check-cast p3, Landroid/widget/TextView;

    .line 189
    .line 190
    iget-object v2, p2, LD1/m;->f:Ljava/lang/String;

    .line 191
    .line 192
    if-eqz v2, :cond_3

    .line 193
    .line 194
    goto :goto_2

    .line 195
    :cond_3
    const-string v2, ""

    .line 196
    .line 197
    :goto_2
    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 198
    .line 199
    .line 200
    iget-object p2, p2, LD1/m;->a:Ljava/lang/String;

    .line 201
    .line 202
    const-string p3, "ep:"

    .line 203
    .line 204
    invoke-virtual {p3, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 205
    .line 206
    .line 207
    move-result-object p2

    .line 208
    invoke-static {p2}, Ly2/l;->U(Ljava/lang/String;)LD1/t;

    .line 209
    .line 210
    .line 211
    move-result-object p2

    .line 212
    const p3, 0x7f0a00d5

    .line 213
    .line 214
    .line 215
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 216
    .line 217
    .line 218
    move-result-object p1

    .line 219
    check-cast p1, Landroid/widget/ProgressBar;

    .line 220
    .line 221
    if-eqz p2, :cond_4

    .line 222
    .line 223
    const-wide/16 v2, 0x0

    .line 224
    .line 225
    iget-wide v4, p2, LD1/t;->h:J

    .line 226
    .line 227
    cmp-long p3, v4, v2

    .line 228
    .line 229
    if-lez p3, :cond_4

    .line 230
    .line 231
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 232
    .line 233
    .line 234
    const/16 p3, 0x3e8

    .line 235
    .line 236
    int-to-long v1, p3

    .line 237
    iget-wide p2, p2, LD1/t;->g:J

    .line 238
    .line 239
    mul-long p2, p2, v1

    .line 240
    .line 241
    div-long/2addr p2, v4

    .line 242
    long-to-int p3, p2

    .line 243
    invoke-virtual {p1, p3}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 244
    .line 245
    .line 246
    goto :goto_3

    .line 247
    :cond_4
    const/16 p2, 0x8

    .line 248
    .line 249
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 250
    .line 251
    .line 252
    :goto_3
    return-object v0

    .line 253
    :pswitch_0
    check-cast p2, Ljava/lang/Integer;

    .line 254
    .line 255
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    .line 256
    .line 257
    .line 258
    move-result p2

    .line 259
    check-cast p3, Ljava/lang/Integer;

    .line 260
    .line 261
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 262
    .line 263
    .line 264
    sget p3, Lcom/djchany/iptv/ui/SeriesDetailActivity;->P:I

    .line 265
    .line 266
    invoke-static {p1, v3}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 267
    .line 268
    .line 269
    check-cast p1, Landroid/widget/TextView;

    .line 270
    .line 271
    new-instance p3, Ljava/lang/StringBuilder;

    .line 272
    .line 273
    const-string v3, "Temporada "

    .line 274
    .line 275
    invoke-direct {p3, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 276
    .line 277
    .line 278
    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 279
    .line 280
    .line 281
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 282
    .line 283
    .line 284
    move-result-object p3

    .line 285
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 286
    .line 287
    .line 288
    iget p3, v2, Lcom/djchany/iptv/ui/SeriesDetailActivity;->I:I

    .line 289
    .line 290
    if-ne p2, p3, :cond_5

    .line 291
    .line 292
    const/4 v1, 0x1

    .line 293
    :cond_5
    invoke-virtual {p1, v1}, Landroid/view/View;->setActivated(Z)V

    .line 294
    .line 295
    .line 296
    return-object v0

    .line 297
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
