.class public final synthetic LE1/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LY1/q;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Lcom/djchany/iptv/ui/BrowseActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/djchany/iptv/ui/BrowseActivity;I)V
    .locals 0

    .line 1
    iput p2, p0, LE1/e;->g:I

    iput-object p1, p0, LE1/e;->h:Lcom/djchany/iptv/ui/BrowseActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final f(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    .line 1
    sget-object v0, LM1/k;->a:LM1/k;

    .line 2
    .line 3
    iget-object v1, p0, LE1/e;->h:Lcom/djchany/iptv/ui/BrowseActivity;

    .line 4
    .line 5
    const v2, 0x7f0a0141

    .line 6
    .line 7
    .line 8
    const-string v3, "v"

    .line 9
    .line 10
    iget v4, p0, LE1/e;->g:I

    .line 11
    .line 12
    check-cast p1, Landroid/view/View;

    .line 13
    .line 14
    packed-switch v4, :pswitch_data_0

    .line 15
    .line 16
    .line 17
    check-cast p2, LD1/q;

    .line 18
    .line 19
    check-cast p3, Ljava/lang/Integer;

    .line 20
    .line 21
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 22
    .line 23
    .line 24
    sget-object p3, Lcom/djchany/iptv/ui/BrowseActivity;->T:Ljava/util/List;

    .line 25
    .line 26
    invoke-static {p1, v3}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    const-string p3, "p"

    .line 30
    .line 31
    invoke-static {p2, p3}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    const p3, 0x7f0a00b3

    .line 35
    .line 36
    .line 37
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 38
    .line 39
    .line 40
    move-result-object p3

    .line 41
    const-string v3, "findViewById(...)"

    .line 42
    .line 43
    invoke-static {p3, v3}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    check-cast p3, Landroid/widget/ImageView;

    .line 47
    .line 48
    const v3, 0x7f0800c2

    .line 49
    .line 50
    .line 51
    iget-object v4, p2, LD1/q;->c:Ljava/lang/String;

    .line 52
    .line 53
    invoke-static {p3, v4, v3}, LE1/r0;->d(Landroid/widget/ImageView;Ljava/lang/String;I)V

    .line 54
    .line 55
    .line 56
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 57
    .line 58
    .line 59
    move-result-object p3

    .line 60
    check-cast p3, Landroid/widget/TextView;

    .line 61
    .line 62
    iget-object v2, p2, LD1/q;->b:Ljava/lang/String;

    .line 63
    .line 64
    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 65
    .line 66
    .line 67
    iget-wide v2, p2, LD1/q;->e:D

    .line 68
    .line 69
    invoke-static {v2, v3}, LE1/r0;->g(D)Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object p3

    .line 73
    const v2, 0x7f0a014b

    .line 74
    .line 75
    .line 76
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 77
    .line 78
    .line 79
    move-result-object v2

    .line 80
    check-cast v2, Landroid/widget/TextView;

    .line 81
    .line 82
    invoke-virtual {v2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 83
    .line 84
    .line 85
    const/4 v3, 0x0

    .line 86
    const/16 v4, 0x8

    .line 87
    .line 88
    if-nez p3, :cond_0

    .line 89
    .line 90
    const/16 p3, 0x8

    .line 91
    .line 92
    goto :goto_0

    .line 93
    :cond_0
    const/4 p3, 0x0

    .line 94
    :goto_0
    invoke-virtual {v2, p3}, Landroid/view/View;->setVisibility(I)V

    .line 95
    .line 96
    .line 97
    const p3, 0x7f0a013b

    .line 98
    .line 99
    .line 100
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 101
    .line 102
    .line 103
    move-result-object p3

    .line 104
    iget-object v2, v1, Lcom/djchany/iptv/ui/BrowseActivity;->R:Ljava/util/Set;

    .line 105
    .line 106
    iget p2, p2, LD1/q;->a:I

    .line 107
    .line 108
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 109
    .line 110
    .line 111
    move-result-object v5

    .line 112
    invoke-interface {v2, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 113
    .line 114
    .line 115
    move-result v2

    .line 116
    if-eqz v2, :cond_1

    .line 117
    .line 118
    const/4 v2, 0x0

    .line 119
    goto :goto_1

    .line 120
    :cond_1
    const/16 v2, 0x8

    .line 121
    .line 122
    :goto_1
    invoke-virtual {p3, v2}, Landroid/view/View;->setVisibility(I)V

    .line 123
    .line 124
    .line 125
    iget-object p3, v1, Lcom/djchany/iptv/ui/BrowseActivity;->E:Ljava/lang/String;

    .line 126
    .line 127
    const/4 v1, 0x0

    .line 128
    if-eqz p3, :cond_4

    .line 129
    .line 130
    const-string v2, "vod"

    .line 131
    .line 132
    invoke-virtual {p3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 133
    .line 134
    .line 135
    move-result p3

    .line 136
    if-eqz p3, :cond_2

    .line 137
    .line 138
    new-instance p3, Ljava/lang/StringBuilder;

    .line 139
    .line 140
    const-string v1, "vod:"

    .line 141
    .line 142
    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 143
    .line 144
    .line 145
    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 146
    .line 147
    .line 148
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 149
    .line 150
    .line 151
    move-result-object p2

    .line 152
    invoke-static {p2}, Ly2/l;->U(Ljava/lang/String;)LD1/t;

    .line 153
    .line 154
    .line 155
    move-result-object v1

    .line 156
    :cond_2
    const p2, 0x7f0a00d5

    .line 157
    .line 158
    .line 159
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 160
    .line 161
    .line 162
    move-result-object p1

    .line 163
    check-cast p1, Landroid/widget/ProgressBar;

    .line 164
    .line 165
    if-eqz v1, :cond_3

    .line 166
    .line 167
    const-wide/16 p2, 0x0

    .line 168
    .line 169
    iget-wide v5, v1, LD1/t;->h:J

    .line 170
    .line 171
    cmp-long v2, v5, p2

    .line 172
    .line 173
    if-lez v2, :cond_3

    .line 174
    .line 175
    invoke-virtual {p1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 176
    .line 177
    .line 178
    const/16 p2, 0x3e8

    .line 179
    .line 180
    int-to-long p2, p2

    .line 181
    iget-wide v1, v1, LD1/t;->g:J

    .line 182
    .line 183
    mul-long v1, v1, p2

    .line 184
    .line 185
    div-long/2addr v1, v5

    .line 186
    long-to-int p2, v1

    .line 187
    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 188
    .line 189
    .line 190
    goto :goto_2

    .line 191
    :cond_3
    invoke-virtual {p1, v4}, Landroid/view/View;->setVisibility(I)V

    .line 192
    .line 193
    .line 194
    :goto_2
    return-object v0

    .line 195
    :cond_4
    const-string p1, "type"

    .line 196
    .line 197
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 198
    .line 199
    .line 200
    throw v1

    .line 201
    :pswitch_0
    check-cast p2, LE1/g;

    .line 202
    .line 203
    check-cast p3, Ljava/lang/Integer;

    .line 204
    .line 205
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    .line 206
    .line 207
    .line 208
    sget-object p3, Lcom/djchany/iptv/ui/BrowseActivity;->T:Ljava/util/List;

    .line 209
    .line 210
    invoke-static {p1, v3}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 211
    .line 212
    .line 213
    const-string p3, "c"

    .line 214
    .line 215
    invoke-static {p2, p3}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 216
    .line 217
    .line 218
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 219
    .line 220
    .line 221
    move-result-object p3

    .line 222
    check-cast p3, Landroid/widget/TextView;

    .line 223
    .line 224
    iget-object v2, p2, LE1/g;->b:Ljava/lang/String;

    .line 225
    .line 226
    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 227
    .line 228
    .line 229
    const p3, 0x7f0a0137

    .line 230
    .line 231
    .line 232
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 233
    .line 234
    .line 235
    move-result-object p3

    .line 236
    check-cast p3, Landroid/widget/TextView;

    .line 237
    .line 238
    iget v2, p2, LE1/g;->c:I

    .line 239
    .line 240
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 241
    .line 242
    .line 243
    move-result-object v2

    .line 244
    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 245
    .line 246
    .line 247
    iget-object p3, v1, Lcom/djchany/iptv/ui/BrowseActivity;->P:Ljava/lang/String;

    .line 248
    .line 249
    iget-object p2, p2, LE1/g;->a:Ljava/lang/String;

    .line 250
    .line 251
    invoke-static {p2, p3}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 252
    .line 253
    .line 254
    move-result p2

    .line 255
    invoke-virtual {p1, p2}, Landroid/view/View;->setActivated(Z)V

    .line 256
    .line 257
    .line 258
    return-object v0

    .line 259
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
