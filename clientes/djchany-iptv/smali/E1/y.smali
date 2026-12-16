.class public final synthetic LE1/y;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Lcom/djchany/iptv/ui/LiveActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/djchany/iptv/ui/LiveActivity;I)V
    .locals 0

    .line 1
    iput p2, p0, LE1/y;->g:I

    iput-object p1, p0, LE1/y;->h:Lcom/djchany/iptv/ui/LiveActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    .line 1
    const-string v0, "rvChannels"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/16 v2, 0x8

    .line 5
    .line 6
    const/4 v3, 0x0

    .line 7
    iget-object v4, p0, LE1/y;->h:Lcom/djchany/iptv/ui/LiveActivity;

    .line 8
    .line 9
    iget v5, p0, LE1/y;->g:I

    .line 10
    .line 11
    packed-switch v5, :pswitch_data_0

    .line 12
    .line 13
    .line 14
    sget v0, Lcom/djchany/iptv/ui/LiveActivity;->n0:I

    .line 15
    .line 16
    invoke-virtual {v4}, Lcom/djchany/iptv/ui/LiveActivity;->C()V

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    :pswitch_0
    iget-object v5, v4, Lcom/djchany/iptv/ui/LiveActivity;->k0:Ljava/lang/String;

    .line 21
    .line 22
    invoke-static {v5}, Lh2/n;->t0(Ljava/lang/String;)Ljava/lang/Integer;

    .line 23
    .line 24
    .line 25
    move-result-object v5

    .line 26
    const-string v6, ""

    .line 27
    .line 28
    iput-object v6, v4, Lcom/djchany/iptv/ui/LiveActivity;->k0:Ljava/lang/String;

    .line 29
    .line 30
    iget-object v6, v4, Lcom/djchany/iptv/ui/LiveActivity;->Q:Landroid/widget/TextView;

    .line 31
    .line 32
    if-eqz v6, :cond_c

    .line 33
    .line 34
    invoke-virtual {v6, v2}, Landroid/view/View;->setVisibility(I)V

    .line 35
    .line 36
    .line 37
    if-eqz v5, :cond_b

    .line 38
    .line 39
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 40
    .line 41
    .line 42
    move-result v2

    .line 43
    iget-object v5, v4, Lcom/djchany/iptv/ui/LiveActivity;->V:Ljava/util/List;

    .line 44
    .line 45
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 46
    .line 47
    .line 48
    move-result-object v5

    .line 49
    :cond_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 50
    .line 51
    .line 52
    move-result v6

    .line 53
    if-eqz v6, :cond_1

    .line 54
    .line 55
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 56
    .line 57
    .line 58
    move-result-object v6

    .line 59
    move-object v7, v6

    .line 60
    check-cast v7, LD1/n;

    .line 61
    .line 62
    iget v7, v7, LD1/n;->b:I

    .line 63
    .line 64
    if-ne v7, v2, :cond_0

    .line 65
    .line 66
    goto :goto_0

    .line 67
    :cond_1
    move-object v6, v3

    .line 68
    :goto_0
    check-cast v6, LD1/n;

    .line 69
    .line 70
    if-nez v6, :cond_2

    .line 71
    .line 72
    iget-object v5, v4, Lcom/djchany/iptv/ui/LiveActivity;->Y:Ljava/util/List;

    .line 73
    .line 74
    add-int/lit8 v6, v2, -0x1

    .line 75
    .line 76
    invoke-static {v6, v5}, LN1/i;->B0(ILjava/util/List;)Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object v5

    .line 80
    move-object v6, v5

    .line 81
    check-cast v6, LD1/n;

    .line 82
    .line 83
    :cond_2
    if-nez v6, :cond_3

    .line 84
    .line 85
    new-instance v0, Ljava/lang/StringBuilder;

    .line 86
    .line 87
    const-string v1, "No existe el canal "

    .line 88
    .line 89
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 90
    .line 91
    .line 92
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 93
    .line 94
    .line 95
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    move-result-object v0

    .line 99
    invoke-static {v4, v0}, LE1/r0;->h(Landroid/content/Context;Ljava/lang/String;)V

    .line 100
    .line 101
    .line 102
    goto :goto_5

    .line 103
    :cond_3
    iget-object v2, v4, Lcom/djchany/iptv/ui/LiveActivity;->Y:Ljava/util/List;

    .line 104
    .line 105
    instance-of v5, v2, Ljava/util/Collection;

    .line 106
    .line 107
    iget v7, v6, LD1/n;->a:I

    .line 108
    .line 109
    if-eqz v5, :cond_4

    .line 110
    .line 111
    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    .line 112
    .line 113
    .line 114
    move-result v5

    .line 115
    if-eqz v5, :cond_4

    .line 116
    .line 117
    goto :goto_1

    .line 118
    :cond_4
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 119
    .line 120
    .line 121
    move-result-object v2

    .line 122
    :cond_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 123
    .line 124
    .line 125
    move-result v5

    .line 126
    if-eqz v5, :cond_6

    .line 127
    .line 128
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 129
    .line 130
    .line 131
    move-result-object v5

    .line 132
    check-cast v5, LD1/n;

    .line 133
    .line 134
    iget v5, v5, LD1/n;->a:I

    .line 135
    .line 136
    if-ne v5, v7, :cond_5

    .line 137
    .line 138
    goto :goto_2

    .line 139
    :cond_6
    :goto_1
    const-string v2, "__all"

    .line 140
    .line 141
    invoke-virtual {v4, v2}, Lcom/djchany/iptv/ui/LiveActivity;->z(Ljava/lang/String;)V

    .line 142
    .line 143
    .line 144
    :goto_2
    invoke-virtual {v4, v6}, Lcom/djchany/iptv/ui/LiveActivity;->w(LD1/n;)V

    .line 145
    .line 146
    .line 147
    iget-boolean v2, v4, Lcom/djchany/iptv/ui/LiveActivity;->c0:Z

    .line 148
    .line 149
    if-eqz v2, :cond_7

    .line 150
    .line 151
    invoke-virtual {v4}, Lcom/djchany/iptv/ui/LiveActivity;->B()V

    .line 152
    .line 153
    .line 154
    goto :goto_5

    .line 155
    :cond_7
    iget-object v2, v4, Lcom/djchany/iptv/ui/LiveActivity;->N:Landroidx/recyclerview/widget/RecyclerView;

    .line 156
    .line 157
    if-eqz v2, :cond_a

    .line 158
    .line 159
    iget-object v0, v4, Lcom/djchany/iptv/ui/LiveActivity;->Y:Ljava/util/List;

    .line 160
    .line 161
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 162
    .line 163
    .line 164
    move-result-object v0

    .line 165
    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 166
    .line 167
    .line 168
    move-result v3

    .line 169
    if-eqz v3, :cond_9

    .line 170
    .line 171
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 172
    .line 173
    .line 174
    move-result-object v3

    .line 175
    check-cast v3, LD1/n;

    .line 176
    .line 177
    iget v3, v3, LD1/n;->a:I

    .line 178
    .line 179
    if-ne v3, v7, :cond_8

    .line 180
    .line 181
    goto :goto_4

    .line 182
    :cond_8
    add-int/lit8 v1, v1, 0x1

    .line 183
    .line 184
    goto :goto_3

    .line 185
    :cond_9
    const/4 v1, -0x1

    .line 186
    :goto_4
    invoke-static {v2, v1}, Landroid/support/v4/media/session/b;->t(Landroidx/recyclerview/widget/RecyclerView;I)V

    .line 187
    .line 188
    .line 189
    goto :goto_5

    .line 190
    :cond_a
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 191
    .line 192
    .line 193
    throw v3

    .line 194
    :cond_b
    :goto_5
    return-void

    .line 195
    :cond_c
    const-string v0, "tvZap"

    .line 196
    .line 197
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 198
    .line 199
    .line 200
    throw v3

    .line 201
    :pswitch_1
    iget-object v0, v4, Lcom/djchany/iptv/ui/LiveActivity;->Z:LD1/n;

    .line 202
    .line 203
    if-eqz v0, :cond_f

    .line 204
    .line 205
    iget-object v0, v4, Lcom/djchany/iptv/ui/LiveActivity;->S:Ld0/D;

    .line 206
    .line 207
    const-string v1, "player"

    .line 208
    .line 209
    if-eqz v0, :cond_e

    .line 210
    .line 211
    invoke-virtual {v0}, Ld0/D;->N()V

    .line 212
    .line 213
    .line 214
    iget-object v0, v4, Lcom/djchany/iptv/ui/LiveActivity;->S:Ld0/D;

    .line 215
    .line 216
    if-eqz v0, :cond_d

    .line 217
    .line 218
    invoke-virtual {v0}, LB0/e;->j()V

    .line 219
    .line 220
    .line 221
    goto :goto_6

    .line 222
    :cond_d
    invoke-static {v1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 223
    .line 224
    .line 225
    throw v3

    .line 226
    :cond_e
    invoke-static {v1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 227
    .line 228
    .line 229
    throw v3

    .line 230
    :cond_f
    :goto_6
    return-void

    .line 231
    :pswitch_2
    iget-object v0, v4, Lcom/djchany/iptv/ui/LiveActivity;->O:Landroid/widget/LinearLayout;

    .line 232
    .line 233
    if-eqz v0, :cond_11

    .line 234
    .line 235
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 236
    .line 237
    .line 238
    iget-object v0, v4, Lcom/djchany/iptv/ui/LiveActivity;->P:Landroid/view/View;

    .line 239
    .line 240
    if-eqz v0, :cond_10

    .line 241
    .line 242
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 243
    .line 244
    .line 245
    return-void

    .line 246
    :cond_10
    const-string v0, "touchBar"

    .line 247
    .line 248
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 249
    .line 250
    .line 251
    throw v3

    .line 252
    :cond_11
    const-string v0, "overlay"

    .line 253
    .line 254
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 255
    .line 256
    .line 257
    throw v3

    .line 258
    :pswitch_3
    iget-object v2, v4, Lcom/djchany/iptv/ui/LiveActivity;->N:Landroidx/recyclerview/widget/RecyclerView;

    .line 259
    .line 260
    if-eqz v2, :cond_12

    .line 261
    .line 262
    invoke-static {v2, v1}, Landroid/support/v4/media/session/b;->t(Landroidx/recyclerview/widget/RecyclerView;I)V

    .line 263
    .line 264
    .line 265
    return-void

    .line 266
    :cond_12
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 267
    .line 268
    .line 269
    throw v3

    .line 270
    nop

    .line 271
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
