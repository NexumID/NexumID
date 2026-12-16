.class public final synthetic LE1/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, LE1/b;->g:I

    iput-object p2, p0, LE1/b;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 5

    .line 1
    const/16 v0, 0x1d

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    iget-object v2, p0, LE1/b;->h:Ljava/lang/Object;

    .line 5
    .line 6
    iget v3, p0, LE1/b;->g:I

    .line 7
    .line 8
    packed-switch v3, :pswitch_data_0

    .line 9
    .line 10
    .line 11
    check-cast v2, Le1/w;

    .line 12
    .line 13
    invoke-virtual {v2}, Le1/w;->g()V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    const v1, 0x7f0a0084

    .line 21
    .line 22
    .line 23
    if-ne v0, v1, :cond_0

    .line 24
    .line 25
    iget-object p1, v2, Le1/w;->q:Landroid/animation/ValueAnimator;

    .line 26
    .line 27
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 28
    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    .line 32
    .line 33
    .line 34
    move-result p1

    .line 35
    const v0, 0x7f0a0083

    .line 36
    .line 37
    .line 38
    if-ne p1, v0, :cond_1

    .line 39
    .line 40
    iget-object p1, v2, Le1/w;->r:Landroid/animation/ValueAnimator;

    .line 41
    .line 42
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 43
    .line 44
    .line 45
    :cond_1
    :goto_0
    return-void

    .line 46
    :pswitch_0
    check-cast v2, Le1/f;

    .line 47
    .line 48
    iget-object p1, v2, Le1/f;->f:Le1/r;

    .line 49
    .line 50
    iget-object v1, p1, Le1/r;->p0:LV/N;

    .line 51
    .line 52
    if-eqz v1, :cond_2

    .line 53
    .line 54
    check-cast v1, LB0/e;

    .line 55
    .line 56
    invoke-virtual {v1, v0}, LB0/e;->e(I)Z

    .line 57
    .line 58
    .line 59
    move-result v0

    .line 60
    if-eqz v0, :cond_2

    .line 61
    .line 62
    iget-object v0, p1, Le1/r;->p0:LV/N;

    .line 63
    .line 64
    check-cast v0, Ld0/D;

    .line 65
    .line 66
    invoke-virtual {v0}, Ld0/D;->I()Lq0/j;

    .line 67
    .line 68
    .line 69
    move-result-object v0

    .line 70
    iget-object v1, p1, Le1/r;->p0:LV/N;

    .line 71
    .line 72
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 73
    .line 74
    .line 75
    new-instance v2, Lq0/i;

    .line 76
    .line 77
    invoke-direct {v2, v0}, Lq0/i;-><init>(Lq0/j;)V

    .line 78
    .line 79
    .line 80
    const/4 v0, 0x3

    .line 81
    invoke-virtual {v2, v0}, LV/X;->a(I)V

    .line 82
    .line 83
    .line 84
    const/4 v0, -0x3

    .line 85
    iput v0, v2, LV/X;->p:I

    .line 86
    .line 87
    const/4 v0, 0x0

    .line 88
    new-array v3, v0, [Ljava/lang/String;

    .line 89
    .line 90
    invoke-virtual {v2, v3}, Lq0/i;->c([Ljava/lang/String;)LV/X;

    .line 91
    .line 92
    .line 93
    iput v0, v2, LV/X;->o:I

    .line 94
    .line 95
    new-instance v0, Lq0/j;

    .line 96
    .line 97
    invoke-direct {v0, v2}, Lq0/j;-><init>(Lq0/i;)V

    .line 98
    .line 99
    .line 100
    check-cast v1, Ld0/D;

    .line 101
    .line 102
    invoke-virtual {v1, v0}, Ld0/D;->W(LV/Y;)V

    .line 103
    .line 104
    .line 105
    iget-object p1, p1, Le1/r;->q:Landroid/widget/PopupWindow;

    .line 106
    .line 107
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    .line 108
    .line 109
    .line 110
    :cond_2
    return-void

    .line 111
    :pswitch_1
    check-cast v2, Le1/l;

    .line 112
    .line 113
    invoke-virtual {v2}, Lh1/U;->b()I

    .line 114
    .line 115
    .line 116
    move-result p1

    .line 117
    iget-object v0, v2, Le1/l;->w:Le1/r;

    .line 118
    .line 119
    iget-object v2, v0, Le1/r;->F:Landroid/view/View;

    .line 120
    .line 121
    if-nez p1, :cond_3

    .line 122
    .line 123
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 124
    .line 125
    .line 126
    iget-object p1, v0, Le1/r;->m:Le1/j;

    .line 127
    .line 128
    invoke-virtual {v0, p1, v2}, Le1/r;->d(Lh1/y;Landroid/view/View;)V

    .line 129
    .line 130
    .line 131
    goto :goto_1

    .line 132
    :cond_3
    if-ne p1, v1, :cond_4

    .line 133
    .line 134
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 135
    .line 136
    .line 137
    iget-object p1, v0, Le1/r;->o:Le1/f;

    .line 138
    .line 139
    invoke-virtual {v0, p1, v2}, Le1/r;->d(Lh1/y;Landroid/view/View;)V

    .line 140
    .line 141
    .line 142
    goto :goto_1

    .line 143
    :cond_4
    iget-object p1, v0, Le1/r;->q:Landroid/widget/PopupWindow;

    .line 144
    .line 145
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    .line 146
    .line 147
    .line 148
    :goto_1
    return-void

    .line 149
    :pswitch_2
    check-cast v2, Le1/f;

    .line 150
    .line 151
    iget-object p1, v2, Le1/f;->f:Le1/r;

    .line 152
    .line 153
    iget-object v2, p1, Le1/r;->p0:LV/N;

    .line 154
    .line 155
    if-eqz v2, :cond_6

    .line 156
    .line 157
    check-cast v2, LB0/e;

    .line 158
    .line 159
    invoke-virtual {v2, v0}, LB0/e;->e(I)Z

    .line 160
    .line 161
    .line 162
    move-result v0

    .line 163
    if-nez v0, :cond_5

    .line 164
    .line 165
    goto :goto_2

    .line 166
    :cond_5
    iget-object v0, p1, Le1/r;->p0:LV/N;

    .line 167
    .line 168
    check-cast v0, Ld0/D;

    .line 169
    .line 170
    invoke-virtual {v0}, Ld0/D;->I()Lq0/j;

    .line 171
    .line 172
    .line 173
    move-result-object v0

    .line 174
    iget-object v2, p1, Le1/r;->p0:LV/N;

    .line 175
    .line 176
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 177
    .line 178
    .line 179
    new-instance v3, Lq0/i;

    .line 180
    .line 181
    invoke-direct {v3, v0}, Lq0/i;-><init>(Lq0/j;)V

    .line 182
    .line 183
    .line 184
    invoke-virtual {v3, v1}, LV/X;->a(I)V

    .line 185
    .line 186
    .line 187
    invoke-virtual {v3, v1}, Lq0/i;->f(I)V

    .line 188
    .line 189
    .line 190
    new-instance v0, Lq0/j;

    .line 191
    .line 192
    invoke-direct {v0, v3}, Lq0/j;-><init>(Lq0/i;)V

    .line 193
    .line 194
    .line 195
    check-cast v2, Ld0/D;

    .line 196
    .line 197
    invoke-virtual {v2, v0}, Ld0/D;->W(LV/Y;)V

    .line 198
    .line 199
    .line 200
    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    .line 201
    .line 202
    .line 203
    move-result-object v0

    .line 204
    const v2, 0x7f11004f

    .line 205
    .line 206
    .line 207
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 208
    .line 209
    .line 210
    move-result-object v0

    .line 211
    iget-object v2, p1, Le1/r;->l:Le1/m;

    .line 212
    .line 213
    iget-object v2, v2, Le1/m;->d:[Ljava/lang/String;

    .line 214
    .line 215
    aput-object v0, v2, v1

    .line 216
    .line 217
    iget-object p1, p1, Le1/r;->q:Landroid/widget/PopupWindow;

    .line 218
    .line 219
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    .line 220
    .line 221
    .line 222
    :cond_6
    :goto_2
    return-void

    .line 223
    :pswitch_3
    check-cast v2, Le1/r;

    .line 224
    .line 225
    iget-boolean p1, v2, Le1/r;->r0:Z

    .line 226
    .line 227
    xor-int/2addr p1, v1

    .line 228
    invoke-virtual {v2, p1}, Le1/r;->k(Z)V

    .line 229
    .line 230
    .line 231
    return-void

    .line 232
    :pswitch_4
    sget p1, Lcom/djchany/iptv/ui/SplashActivity;->H:I

    .line 233
    .line 234
    check-cast v2, Lcom/djchany/iptv/ui/SplashActivity;

    .line 235
    .line 236
    invoke-virtual {v2}, Lcom/djchany/iptv/ui/SplashActivity;->n()V

    .line 237
    .line 238
    .line 239
    return-void

    .line 240
    :pswitch_5
    sget p1, Lcom/djchany/iptv/ui/HomeActivity;->I:I

    .line 241
    .line 242
    check-cast v2, LY1/a;

    .line 243
    .line 244
    invoke-interface {v2}, LY1/a;->a()Ljava/lang/Object;

    .line 245
    .line 246
    .line 247
    return-void

    .line 248
    :pswitch_6
    check-cast v2, Lcom/djchany/iptv/ui/BrowseActivity;

    .line 249
    .line 250
    iget p1, v2, Lcom/djchany/iptv/ui/BrowseActivity;->Q:I

    .line 251
    .line 252
    add-int/2addr p1, v1

    .line 253
    sget-object v0, Lcom/djchany/iptv/ui/BrowseActivity;->T:Ljava/util/List;

    .line 254
    .line 255
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 256
    .line 257
    .line 258
    move-result v3

    .line 259
    rem-int/2addr p1, v3

    .line 260
    iput p1, v2, Lcom/djchany/iptv/ui/BrowseActivity;->Q:I

    .line 261
    .line 262
    iget-object v3, v2, Lcom/djchany/iptv/ui/BrowseActivity;->I:Landroid/widget/TextView;

    .line 263
    .line 264
    if-eqz v3, :cond_8

    .line 265
    .line 266
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 267
    .line 268
    .line 269
    move-result-object p1

    .line 270
    new-instance v0, Ljava/lang/StringBuilder;

    .line 271
    .line 272
    const-string v4, "Orden: "

    .line 273
    .line 274
    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 275
    .line 276
    .line 277
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 278
    .line 279
    .line 280
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 281
    .line 282
    .line 283
    move-result-object p1

    .line 284
    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 285
    .line 286
    .line 287
    iget-object p1, v2, Lcom/djchany/iptv/ui/BrowseActivity;->P:Ljava/lang/String;

    .line 288
    .line 289
    if-eqz p1, :cond_7

    .line 290
    .line 291
    invoke-virtual {v2, p1, v1}, Lcom/djchany/iptv/ui/BrowseActivity;->n(Ljava/lang/String;Z)V

    .line 292
    .line 293
    .line 294
    :cond_7
    return-void

    .line 295
    :cond_8
    const-string p1, "btnSort"

    .line 296
    .line 297
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 298
    .line 299
    .line 300
    const/4 p1, 0x0

    .line 301
    throw p1

    .line 302
    :pswitch_7
    sget p1, Lcom/djchany/iptv/ui/ActivationActivity;->H:I

    .line 303
    .line 304
    check-cast v2, Lcom/djchany/iptv/ui/ActivationActivity;

    .line 305
    .line 306
    invoke-virtual {v2}, Landroid/app/Activity;->finish()V

    .line 307
    .line 308
    .line 309
    return-void

    .line 310
    nop

    .line 311
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
