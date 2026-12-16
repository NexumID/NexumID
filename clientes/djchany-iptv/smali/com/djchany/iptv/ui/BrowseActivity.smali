.class public final Lcom/djchany/iptv/ui/BrowseActivity;
.super Lh/l;
.source "SourceFile"


# static fields
.field public static final T:Ljava/util/List;


# instance fields
.field public E:Ljava/lang/String;

.field public F:Landroidx/recyclerview/widget/RecyclerView;

.field public G:Landroidx/recyclerview/widget/RecyclerView;

.field public H:Landroid/widget/TextView;

.field public I:Landroid/widget/TextView;

.field public J:Landroid/widget/ProgressBar;

.field public K:Landroid/widget/TextView;

.field public L:LE1/n0;

.field public M:LE1/n0;

.field public N:Ljava/util/List;

.field public O:Ljava/lang/Object;

.field public P:Ljava/lang/String;

.field public Q:I

.field public R:Ljava/util/Set;

.field public final S:LM1/h;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    const-string v0, "Por defecto"

    .line 2
    .line 3
    const-string v1, "Recientes"

    .line 4
    .line 5
    const-string v2, "A - Z"

    .line 6
    .line 7
    const-string v3, "Puntuaci\u00f3n"

    .line 8
    .line 9
    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-static {v0}, LN1/j;->s0([Ljava/lang/Object;)Ljava/util/List;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    sput-object v0, Lcom/djchany/iptv/ui/BrowseActivity;->T:Ljava/util/List;

    .line 18
    .line 19
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Lh/l;-><init>()V

    .line 2
    .line 3
    .line 4
    sget-object v0, LN1/r;->g:LN1/r;

    .line 5
    .line 6
    iput-object v0, p0, Lcom/djchany/iptv/ui/BrowseActivity;->N:Ljava/util/List;

    .line 7
    .line 8
    iput-object v0, p0, Lcom/djchany/iptv/ui/BrowseActivity;->O:Ljava/lang/Object;

    .line 9
    .line 10
    sget-object v0, LN1/t;->g:LN1/t;

    .line 11
    .line 12
    iput-object v0, p0, Lcom/djchany/iptv/ui/BrowseActivity;->R:Ljava/util/Set;

    .line 13
    .line 14
    new-instance v0, LE1/d;

    .line 15
    .line 16
    const/4 v1, 0x0

    .line 17
    invoke-direct {v0, v1, p0}, LE1/d;-><init>(ILjava/lang/Object;)V

    .line 18
    .line 19
    .line 20
    new-instance v1, LM1/h;

    .line 21
    .line 22
    invoke-direct {v1, v0}, LM1/h;-><init>(LY1/a;)V

    .line 23
    .line 24
    .line 25
    iput-object v1, p0, Lcom/djchany/iptv/ui/BrowseActivity;->S:LM1/h;

    .line 26
    .line 27
    return-void
.end method


# virtual methods
.method public final dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 5

    .line 1
    const-string v0, "event"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-nez v0, :cond_4

    .line 11
    .line 12
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    const/16 v1, 0x52

    .line 17
    .line 18
    if-ne v0, v1, :cond_4

    .line 19
    .line 20
    invoke-virtual {p0}, Landroid/app/Activity;->getCurrentFocus()Landroid/view/View;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    const/4 v1, 0x0

    .line 25
    const/4 v2, -0x1

    .line 26
    if-eqz v0, :cond_2

    .line 27
    .line 28
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 29
    .line 30
    .line 31
    move-result-object v3

    .line 32
    iget-object v4, p0, Lcom/djchany/iptv/ui/BrowseActivity;->G:Landroidx/recyclerview/widget/RecyclerView;

    .line 33
    .line 34
    if-eqz v4, :cond_1

    .line 35
    .line 36
    if-ne v3, v4, :cond_2

    .line 37
    .line 38
    invoke-static {v0}, Landroidx/recyclerview/widget/RecyclerView;->H(Landroid/view/View;)Lh1/U;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    if-eqz v0, :cond_2

    .line 43
    .line 44
    iget-object v3, v0, Lh1/U;->q:Landroidx/recyclerview/widget/RecyclerView;

    .line 45
    .line 46
    if-nez v3, :cond_0

    .line 47
    .line 48
    goto :goto_0

    .line 49
    :cond_0
    invoke-virtual {v3, v0}, Landroidx/recyclerview/widget/RecyclerView;->F(Lh1/U;)I

    .line 50
    .line 51
    .line 52
    move-result v0

    .line 53
    goto :goto_1

    .line 54
    :cond_1
    const-string p1, "rvGrid"

    .line 55
    .line 56
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    throw v1

    .line 60
    :cond_2
    :goto_0
    const/4 v0, -0x1

    .line 61
    :goto_1
    if-eq v0, v2, :cond_4

    .line 62
    .line 63
    iget-object p1, p0, Lcom/djchany/iptv/ui/BrowseActivity;->M:LE1/n0;

    .line 64
    .line 65
    if-eqz p1, :cond_3

    .line 66
    .line 67
    iget-object p1, p1, LE1/n0;->i:Ljava/util/List;

    .line 68
    .line 69
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    move-result-object p1

    .line 73
    check-cast p1, LD1/q;

    .line 74
    .line 75
    invoke-virtual {p0, p1, v0}, Lcom/djchany/iptv/ui/BrowseActivity;->o(LD1/q;I)V

    .line 76
    .line 77
    .line 78
    const/4 p1, 0x1

    .line 79
    return p1

    .line 80
    :cond_3
    const-string p1, "gridAdapter"

    .line 81
    .line 82
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 83
    .line 84
    .line 85
    throw v1

    .line 86
    :cond_4
    invoke-super {p0, p1}, Lh/l;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    .line 87
    .line 88
    .line 89
    move-result p1

    .line 90
    return p1
.end method

.method public final n(Ljava/lang/String;Z)V
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/djchany/iptv/ui/BrowseActivity;->P:Ljava/lang/String;

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    if-nez p2, :cond_0

    .line 10
    .line 11
    return-void

    .line 12
    :cond_0
    iget-object p2, p0, Lcom/djchany/iptv/ui/BrowseActivity;->O:Ljava/lang/Object;

    .line 13
    .line 14
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 15
    .line 16
    .line 17
    move-result-object p2

    .line 18
    const/4 v0, 0x0

    .line 19
    const/4 v1, 0x0

    .line 20
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 21
    .line 22
    .line 23
    move-result v2

    .line 24
    const/4 v3, -0x1

    .line 25
    if-eqz v2, :cond_2

    .line 26
    .line 27
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    check-cast v2, LE1/g;

    .line 32
    .line 33
    iget-object v2, v2, LE1/g;->a:Ljava/lang/String;

    .line 34
    .line 35
    iget-object v4, p0, Lcom/djchany/iptv/ui/BrowseActivity;->P:Ljava/lang/String;

    .line 36
    .line 37
    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    move-result v2

    .line 41
    if-eqz v2, :cond_1

    .line 42
    .line 43
    goto :goto_1

    .line 44
    :cond_1
    add-int/lit8 v1, v1, 0x1

    .line 45
    .line 46
    goto :goto_0

    .line 47
    :cond_2
    const/4 v1, -0x1

    .line 48
    :goto_1
    iput-object p1, p0, Lcom/djchany/iptv/ui/BrowseActivity;->P:Ljava/lang/String;

    .line 49
    .line 50
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    .line 51
    .line 52
    .line 53
    move-result p2

    .line 54
    const v2, 0x56761c1

    .line 55
    .line 56
    .line 57
    const-string v4, "__fav"

    .line 58
    .line 59
    if-eq p2, v2, :cond_9

    .line 60
    .line 61
    const v2, 0x567733b

    .line 62
    .line 63
    .line 64
    if-eq p2, v2, :cond_5

    .line 65
    .line 66
    const v2, 0x56791c0

    .line 67
    .line 68
    .line 69
    if-eq p2, v2, :cond_3

    .line 70
    .line 71
    goto :goto_3

    .line 72
    :cond_3
    const-string p2, "__new"

    .line 73
    .line 74
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 75
    .line 76
    .line 77
    move-result p2

    .line 78
    if-nez p2, :cond_4

    .line 79
    .line 80
    goto :goto_3

    .line 81
    :cond_4
    iget-object p2, p0, Lcom/djchany/iptv/ui/BrowseActivity;->N:Ljava/util/List;

    .line 82
    .line 83
    new-instance v2, LE1/k;

    .line 84
    .line 85
    const/4 v5, 0x1

    .line 86
    invoke-direct {v2, v5}, LE1/k;-><init>(I)V

    .line 87
    .line 88
    .line 89
    invoke-static {p2, v2}, LN1/i;->H0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    .line 90
    .line 91
    .line 92
    move-result-object p2

    .line 93
    const/16 v2, 0x64

    .line 94
    .line 95
    invoke-static {v2, p2}, LN1/i;->I0(ILjava/util/List;)Ljava/util/List;

    .line 96
    .line 97
    .line 98
    move-result-object p2

    .line 99
    goto :goto_5

    .line 100
    :cond_5
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 101
    .line 102
    .line 103
    move-result p2

    .line 104
    if-nez p2, :cond_6

    .line 105
    .line 106
    goto :goto_3

    .line 107
    :cond_6
    iget-object p2, p0, Lcom/djchany/iptv/ui/BrowseActivity;->N:Ljava/util/List;

    .line 108
    .line 109
    new-instance v2, Ljava/util/ArrayList;

    .line 110
    .line 111
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 112
    .line 113
    .line 114
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 115
    .line 116
    .line 117
    move-result-object p2

    .line 118
    :cond_7
    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 119
    .line 120
    .line 121
    move-result v5

    .line 122
    if-eqz v5, :cond_8

    .line 123
    .line 124
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 125
    .line 126
    .line 127
    move-result-object v5

    .line 128
    move-object v6, v5

    .line 129
    check-cast v6, LD1/q;

    .line 130
    .line 131
    iget-object v7, p0, Lcom/djchany/iptv/ui/BrowseActivity;->R:Ljava/util/Set;

    .line 132
    .line 133
    iget v6, v6, LD1/q;->a:I

    .line 134
    .line 135
    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 136
    .line 137
    .line 138
    move-result-object v6

    .line 139
    invoke-interface {v7, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 140
    .line 141
    .line 142
    move-result v6

    .line 143
    if-eqz v6, :cond_7

    .line 144
    .line 145
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 146
    .line 147
    .line 148
    goto :goto_2

    .line 149
    :cond_8
    move-object p2, v2

    .line 150
    goto :goto_5

    .line 151
    :cond_9
    const-string p2, "__all"

    .line 152
    .line 153
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 154
    .line 155
    .line 156
    move-result p2

    .line 157
    if-nez p2, :cond_b

    .line 158
    .line 159
    :goto_3
    iget-object p2, p0, Lcom/djchany/iptv/ui/BrowseActivity;->N:Ljava/util/List;

    .line 160
    .line 161
    new-instance v2, Ljava/util/ArrayList;

    .line 162
    .line 163
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 164
    .line 165
    .line 166
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 167
    .line 168
    .line 169
    move-result-object p2

    .line 170
    :cond_a
    :goto_4
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 171
    .line 172
    .line 173
    move-result v5

    .line 174
    if-eqz v5, :cond_8

    .line 175
    .line 176
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 177
    .line 178
    .line 179
    move-result-object v5

    .line 180
    move-object v6, v5

    .line 181
    check-cast v6, LD1/q;

    .line 182
    .line 183
    iget-object v6, v6, LD1/q;->d:Ljava/lang/String;

    .line 184
    .line 185
    invoke-static {v6, p1}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 186
    .line 187
    .line 188
    move-result v6

    .line 189
    if-eqz v6, :cond_a

    .line 190
    .line 191
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 192
    .line 193
    .line 194
    goto :goto_4

    .line 195
    :cond_b
    iget-object p2, p0, Lcom/djchany/iptv/ui/BrowseActivity;->N:Ljava/util/List;

    .line 196
    .line 197
    :goto_5
    iget v2, p0, Lcom/djchany/iptv/ui/BrowseActivity;->Q:I

    .line 198
    .line 199
    const/4 v5, 0x1

    .line 200
    if-eq v2, v5, :cond_e

    .line 201
    .line 202
    const/4 v5, 0x2

    .line 203
    if-eq v2, v5, :cond_d

    .line 204
    .line 205
    const/4 v5, 0x3

    .line 206
    if-eq v2, v5, :cond_c

    .line 207
    .line 208
    goto :goto_6

    .line 209
    :cond_c
    new-instance v2, LE1/k;

    .line 210
    .line 211
    const/4 v5, 0x3

    .line 212
    invoke-direct {v2, v5}, LE1/k;-><init>(I)V

    .line 213
    .line 214
    .line 215
    invoke-static {p2, v2}, LN1/i;->H0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    .line 216
    .line 217
    .line 218
    move-result-object p2

    .line 219
    goto :goto_6

    .line 220
    :cond_d
    new-instance v2, LE1/k;

    .line 221
    .line 222
    const/4 v5, 0x0

    .line 223
    invoke-direct {v2, v5}, LE1/k;-><init>(I)V

    .line 224
    .line 225
    .line 226
    invoke-static {p2, v2}, LN1/i;->H0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    .line 227
    .line 228
    .line 229
    move-result-object p2

    .line 230
    goto :goto_6

    .line 231
    :cond_e
    new-instance v2, LE1/k;

    .line 232
    .line 233
    const/4 v5, 0x2

    .line 234
    invoke-direct {v2, v5}, LE1/k;-><init>(I)V

    .line 235
    .line 236
    .line 237
    invoke-static {p2, v2}, LN1/i;->H0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    .line 238
    .line 239
    .line 240
    move-result-object p2

    .line 241
    :goto_6
    iget-object v2, p0, Lcom/djchany/iptv/ui/BrowseActivity;->M:LE1/n0;

    .line 242
    .line 243
    const/4 v5, 0x0

    .line 244
    if-eqz v2, :cond_1d

    .line 245
    .line 246
    invoke-virtual {v2, p2}, LE1/n0;->f(Ljava/util/List;)V

    .line 247
    .line 248
    .line 249
    iget-object v2, p0, Lcom/djchany/iptv/ui/BrowseActivity;->G:Landroidx/recyclerview/widget/RecyclerView;

    .line 250
    .line 251
    if-eqz v2, :cond_1c

    .line 252
    .line 253
    invoke-virtual {v2, v0}, Landroidx/recyclerview/widget/RecyclerView;->a0(I)V

    .line 254
    .line 255
    .line 256
    iget-object v2, p0, Lcom/djchany/iptv/ui/BrowseActivity;->H:Landroid/widget/TextView;

    .line 257
    .line 258
    if-eqz v2, :cond_1b

    .line 259
    .line 260
    iget-object v6, p0, Lcom/djchany/iptv/ui/BrowseActivity;->O:Ljava/lang/Object;

    .line 261
    .line 262
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 263
    .line 264
    .line 265
    move-result-object v6

    .line 266
    :cond_f
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 267
    .line 268
    .line 269
    move-result v7

    .line 270
    if-eqz v7, :cond_10

    .line 271
    .line 272
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 273
    .line 274
    .line 275
    move-result-object v7

    .line 276
    move-object v8, v7

    .line 277
    check-cast v8, LE1/g;

    .line 278
    .line 279
    iget-object v8, v8, LE1/g;->a:Ljava/lang/String;

    .line 280
    .line 281
    invoke-virtual {v8, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 282
    .line 283
    .line 284
    move-result v8

    .line 285
    if-eqz v8, :cond_f

    .line 286
    .line 287
    goto :goto_7

    .line 288
    :cond_10
    move-object v7, v5

    .line 289
    :goto_7
    check-cast v7, LE1/g;

    .line 290
    .line 291
    if-eqz v7, :cond_11

    .line 292
    .line 293
    iget-object v6, v7, LE1/g;->b:Ljava/lang/String;

    .line 294
    .line 295
    goto :goto_8

    .line 296
    :cond_11
    const-string v6, ""

    .line 297
    .line 298
    :goto_8
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 299
    .line 300
    .line 301
    move-result v7

    .line 302
    new-instance v8, Ljava/lang/StringBuilder;

    .line 303
    .line 304
    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 305
    .line 306
    .line 307
    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 308
    .line 309
    .line 310
    const-string v6, "  \u00b7  "

    .line 311
    .line 312
    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 313
    .line 314
    .line 315
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 316
    .line 317
    .line 318
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 319
    .line 320
    .line 321
    move-result-object v6

    .line 322
    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 323
    .line 324
    .line 325
    iget-object v2, p0, Lcom/djchany/iptv/ui/BrowseActivity;->K:Landroid/widget/TextView;

    .line 326
    .line 327
    const-string v6, "tvEmpty"

    .line 328
    .line 329
    if-eqz v2, :cond_1a

    .line 330
    .line 331
    invoke-virtual {p1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 332
    .line 333
    .line 334
    move-result v4

    .line 335
    if-eqz v4, :cond_13

    .line 336
    .line 337
    invoke-static {}, Ly2/l;->N()Z

    .line 338
    .line 339
    .line 340
    move-result v4

    .line 341
    if-eqz v4, :cond_12

    .line 342
    .line 343
    const-string v4, "Mant\u00e9n presionado"

    .line 344
    .line 345
    goto :goto_9

    .line 346
    :cond_12
    const-string v4, "Mant\u00e9n OK"

    .line 347
    .line 348
    :goto_9
    const-string v7, "A\u00fan no tienes favoritos.\n"

    .line 349
    .line 350
    const-string v8, " sobre un p\u00f3ster para agregarlo."

    .line 351
    .line 352
    invoke-static {v7, v4, v8}, LE/h;->n(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 353
    .line 354
    .line 355
    move-result-object v4

    .line 356
    goto :goto_a

    .line 357
    :cond_13
    const-string v4, "No hay contenido en esta categor\u00eda"

    .line 358
    .line 359
    :goto_a
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 360
    .line 361
    .line 362
    iget-object v2, p0, Lcom/djchany/iptv/ui/BrowseActivity;->K:Landroid/widget/TextView;

    .line 363
    .line 364
    if-eqz v2, :cond_19

    .line 365
    .line 366
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    .line 367
    .line 368
    .line 369
    move-result p2

    .line 370
    if-eqz p2, :cond_14

    .line 371
    .line 372
    const/4 p2, 0x0

    .line 373
    goto :goto_b

    .line 374
    :cond_14
    const/16 p2, 0x8

    .line 375
    .line 376
    :goto_b
    invoke-virtual {v2, p2}, Landroid/view/View;->setVisibility(I)V

    .line 377
    .line 378
    .line 379
    iget-object p2, p0, Lcom/djchany/iptv/ui/BrowseActivity;->L:LE1/n0;

    .line 380
    .line 381
    const-string v2, "catAdapter"

    .line 382
    .line 383
    if-eqz p2, :cond_18

    .line 384
    .line 385
    invoke-virtual {p2, v1}, LE1/n0;->e(I)V

    .line 386
    .line 387
    .line 388
    iget-object p2, p0, Lcom/djchany/iptv/ui/BrowseActivity;->L:LE1/n0;

    .line 389
    .line 390
    if-eqz p2, :cond_17

    .line 391
    .line 392
    iget-object v1, p0, Lcom/djchany/iptv/ui/BrowseActivity;->O:Ljava/lang/Object;

    .line 393
    .line 394
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 395
    .line 396
    .line 397
    move-result-object v1

    .line 398
    :goto_c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 399
    .line 400
    .line 401
    move-result v2

    .line 402
    if-eqz v2, :cond_16

    .line 403
    .line 404
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 405
    .line 406
    .line 407
    move-result-object v2

    .line 408
    check-cast v2, LE1/g;

    .line 409
    .line 410
    iget-object v2, v2, LE1/g;->a:Ljava/lang/String;

    .line 411
    .line 412
    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 413
    .line 414
    .line 415
    move-result v2

    .line 416
    if-eqz v2, :cond_15

    .line 417
    .line 418
    move v3, v0

    .line 419
    goto :goto_d

    .line 420
    :cond_15
    add-int/lit8 v0, v0, 0x1

    .line 421
    .line 422
    goto :goto_c

    .line 423
    :cond_16
    :goto_d
    invoke-virtual {p2, v3}, LE1/n0;->e(I)V

    .line 424
    .line 425
    .line 426
    return-void

    .line 427
    :cond_17
    invoke-static {v2}, LZ1/g;->h(Ljava/lang/String;)V

    .line 428
    .line 429
    .line 430
    throw v5

    .line 431
    :cond_18
    invoke-static {v2}, LZ1/g;->h(Ljava/lang/String;)V

    .line 432
    .line 433
    .line 434
    throw v5

    .line 435
    :cond_19
    invoke-static {v6}, LZ1/g;->h(Ljava/lang/String;)V

    .line 436
    .line 437
    .line 438
    throw v5

    .line 439
    :cond_1a
    invoke-static {v6}, LZ1/g;->h(Ljava/lang/String;)V

    .line 440
    .line 441
    .line 442
    throw v5

    .line 443
    :cond_1b
    const-string p1, "tvCat"

    .line 444
    .line 445
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 446
    .line 447
    .line 448
    throw v5

    .line 449
    :cond_1c
    const-string p1, "rvGrid"

    .line 450
    .line 451
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 452
    .line 453
    .line 454
    throw v5

    .line 455
    :cond_1d
    const-string p1, "gridAdapter"

    .line 456
    .line 457
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 458
    .line 459
    .line 460
    throw v5
.end method

.method public final o(LD1/q;I)V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/djchany/iptv/ui/BrowseActivity;->E:Ljava/lang/String;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const-string v2, "type"

    .line 5
    .line 6
    if-eqz v0, :cond_8

    .line 7
    .line 8
    iget p1, p1, LD1/q;->a:I

    .line 9
    .line 10
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    invoke-static {v0, p1}, Ly2/l;->o0(Ljava/lang/String;Ljava/lang/Integer;)Z

    .line 15
    .line 16
    .line 17
    move-result p1

    .line 18
    iget-object v0, p0, Lcom/djchany/iptv/ui/BrowseActivity;->E:Ljava/lang/String;

    .line 19
    .line 20
    if-eqz v0, :cond_7

    .line 21
    .line 22
    invoke-static {v0}, Ly2/l;->z(Ljava/lang/String;)Ljava/util/Set;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    iput-object v0, p0, Lcom/djchany/iptv/ui/BrowseActivity;->R:Ljava/util/Set;

    .line 27
    .line 28
    if-eqz p1, :cond_0

    .line 29
    .line 30
    const-string p1, "\u2605 Agregado a favoritos"

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_0
    const-string p1, "Quitado de favoritos"

    .line 34
    .line 35
    :goto_0
    invoke-static {p0, p1}, LE1/r0;->h(Landroid/content/Context;Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    iget-object p1, p0, Lcom/djchany/iptv/ui/BrowseActivity;->M:LE1/n0;

    .line 39
    .line 40
    if-eqz p1, :cond_6

    .line 41
    .line 42
    invoke-virtual {p1, p2}, LE1/n0;->e(I)V

    .line 43
    .line 44
    .line 45
    iget-object p1, p0, Lcom/djchany/iptv/ui/BrowseActivity;->O:Ljava/lang/Object;

    .line 46
    .line 47
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 48
    .line 49
    .line 50
    move-result-object p1

    .line 51
    const/4 p2, 0x0

    .line 52
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 53
    .line 54
    .line 55
    move-result v0

    .line 56
    if-eqz v0, :cond_2

    .line 57
    .line 58
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    move-result-object v0

    .line 62
    check-cast v0, LE1/g;

    .line 63
    .line 64
    iget-object v0, v0, LE1/g;->a:Ljava/lang/String;

    .line 65
    .line 66
    const-string v2, "__fav"

    .line 67
    .line 68
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 69
    .line 70
    .line 71
    move-result v0

    .line 72
    if-eqz v0, :cond_1

    .line 73
    .line 74
    goto :goto_2

    .line 75
    :cond_1
    add-int/lit8 p2, p2, 0x1

    .line 76
    .line 77
    goto :goto_1

    .line 78
    :cond_2
    const/4 p2, -0x1

    .line 79
    :goto_2
    if-ltz p2, :cond_5

    .line 80
    .line 81
    iget-object p1, p0, Lcom/djchany/iptv/ui/BrowseActivity;->O:Ljava/lang/Object;

    .line 82
    .line 83
    invoke-static {p1}, LN1/i;->L0(Ljava/util/Collection;)Ljava/util/ArrayList;

    .line 84
    .line 85
    .line 86
    move-result-object p1

    .line 87
    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    move-result-object v0

    .line 91
    check-cast v0, LE1/g;

    .line 92
    .line 93
    iget-object v2, p0, Lcom/djchany/iptv/ui/BrowseActivity;->R:Ljava/util/Set;

    .line 94
    .line 95
    invoke-interface {v2}, Ljava/util/Set;->size()I

    .line 96
    .line 97
    .line 98
    move-result v2

    .line 99
    iget-object v3, v0, LE1/g;->a:Ljava/lang/String;

    .line 100
    .line 101
    iget-object v0, v0, LE1/g;->b:Ljava/lang/String;

    .line 102
    .line 103
    new-instance v4, LE1/g;

    .line 104
    .line 105
    invoke-direct {v4, v2, v3, v0}, LE1/g;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 106
    .line 107
    .line 108
    invoke-virtual {p1, p2, v4}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 109
    .line 110
    .line 111
    iput-object p1, p0, Lcom/djchany/iptv/ui/BrowseActivity;->O:Ljava/lang/Object;

    .line 112
    .line 113
    iget-object p1, p0, Lcom/djchany/iptv/ui/BrowseActivity;->L:LE1/n0;

    .line 114
    .line 115
    const-string v0, "catAdapter"

    .line 116
    .line 117
    if-eqz p1, :cond_4

    .line 118
    .line 119
    invoke-virtual {p1, p2}, LE1/n0;->e(I)V

    .line 120
    .line 121
    .line 122
    iget-object p1, p0, Lcom/djchany/iptv/ui/BrowseActivity;->L:LE1/n0;

    .line 123
    .line 124
    if-eqz p1, :cond_3

    .line 125
    .line 126
    iget-object p2, p0, Lcom/djchany/iptv/ui/BrowseActivity;->O:Ljava/lang/Object;

    .line 127
    .line 128
    invoke-virtual {p1, p2}, LE1/n0;->f(Ljava/util/List;)V

    .line 129
    .line 130
    .line 131
    goto :goto_3

    .line 132
    :cond_3
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 133
    .line 134
    .line 135
    throw v1

    .line 136
    :cond_4
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 137
    .line 138
    .line 139
    throw v1

    .line 140
    :cond_5
    :goto_3
    return-void

    .line 141
    :cond_6
    const-string p1, "gridAdapter"

    .line 142
    .line 143
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 144
    .line 145
    .line 146
    throw v1

    .line 147
    :cond_7
    invoke-static {v2}, LZ1/g;->h(Ljava/lang/String;)V

    .line 148
    .line 149
    .line 150
    throw v1

    .line 151
    :cond_8
    invoke-static {v2}, LZ1/g;->h(Ljava/lang/String;)V

    .line 152
    .line 153
    .line 154
    throw v1
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 9

    .line 1
    const/4 v0, 0x3

    .line 2
    const/4 v1, 0x0

    .line 3
    const/4 v2, 0x1

    .line 4
    invoke-super {p0, p1}, Lh/l;->onCreate(Landroid/os/Bundle;)V

    .line 5
    .line 6
    .line 7
    sget-object p1, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 8
    .line 9
    const/4 v3, 0x0

    .line 10
    if-eqz p1, :cond_14

    .line 11
    .line 12
    const-string v4, "device_mode"

    .line 13
    .line 14
    invoke-interface {p1, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    const-string v4, "mobile"

    .line 19
    .line 20
    invoke-static {p1, v4}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 21
    .line 22
    .line 23
    move-result p1

    .line 24
    if-eqz p1, :cond_0

    .line 25
    .line 26
    const/4 p1, 0x7

    .line 27
    goto :goto_0

    .line 28
    :cond_0
    const/4 p1, 0x6

    .line 29
    :goto_0
    invoke-virtual {p0, p1}, Landroid/app/Activity;->setRequestedOrientation(I)V

    .line 30
    .line 31
    .line 32
    sget-object p1, LD1/F;->a:LD1/F;

    .line 33
    .line 34
    sget-object p1, LD1/F;->b:LB/g;

    .line 35
    .line 36
    if-nez p1, :cond_1

    .line 37
    .line 38
    new-instance p1, Landroid/content/Intent;

    .line 39
    .line 40
    const-class v0, Lcom/djchany/iptv/ui/LoginActivity;

    .line 41
    .line 42
    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 49
    .line 50
    .line 51
    return-void

    .line 52
    :cond_1
    const p1, 0x7f0d001d

    .line 53
    .line 54
    .line 55
    invoke-virtual {p0, p1}, Lh/l;->setContentView(I)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 59
    .line 60
    .line 61
    move-result-object p1

    .line 62
    const-string v4, "type"

    .line 63
    .line 64
    invoke-virtual {p1, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object p1

    .line 68
    const-string v5, "vod"

    .line 69
    .line 70
    if-nez p1, :cond_2

    .line 71
    .line 72
    move-object p1, v5

    .line 73
    :cond_2
    iput-object p1, p0, Lcom/djchany/iptv/ui/BrowseActivity;->E:Ljava/lang/String;

    .line 74
    .line 75
    const p1, 0x7f0a00e4

    .line 76
    .line 77
    .line 78
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 79
    .line 80
    .line 81
    move-result-object p1

    .line 82
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    .line 83
    .line 84
    iput-object p1, p0, Lcom/djchany/iptv/ui/BrowseActivity;->F:Landroidx/recyclerview/widget/RecyclerView;

    .line 85
    .line 86
    const p1, 0x7f0a00e7

    .line 87
    .line 88
    .line 89
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 90
    .line 91
    .line 92
    move-result-object p1

    .line 93
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    .line 94
    .line 95
    iput-object p1, p0, Lcom/djchany/iptv/ui/BrowseActivity;->G:Landroidx/recyclerview/widget/RecyclerView;

    .line 96
    .line 97
    const p1, 0x7f0a0134

    .line 98
    .line 99
    .line 100
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 101
    .line 102
    .line 103
    move-result-object p1

    .line 104
    check-cast p1, Landroid/widget/TextView;

    .line 105
    .line 106
    iput-object p1, p0, Lcom/djchany/iptv/ui/BrowseActivity;->H:Landroid/widget/TextView;

    .line 107
    .line 108
    const p1, 0x7f0a004f

    .line 109
    .line 110
    .line 111
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 112
    .line 113
    .line 114
    move-result-object p1

    .line 115
    check-cast p1, Landroid/widget/TextView;

    .line 116
    .line 117
    iput-object p1, p0, Lcom/djchany/iptv/ui/BrowseActivity;->I:Landroid/widget/TextView;

    .line 118
    .line 119
    const p1, 0x7f0a00d2

    .line 120
    .line 121
    .line 122
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 123
    .line 124
    .line 125
    move-result-object p1

    .line 126
    check-cast p1, Landroid/widget/ProgressBar;

    .line 127
    .line 128
    iput-object p1, p0, Lcom/djchany/iptv/ui/BrowseActivity;->J:Landroid/widget/ProgressBar;

    .line 129
    .line 130
    const p1, 0x7f0a0139

    .line 131
    .line 132
    .line 133
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 134
    .line 135
    .line 136
    move-result-object p1

    .line 137
    check-cast p1, Landroid/widget/TextView;

    .line 138
    .line 139
    iput-object p1, p0, Lcom/djchany/iptv/ui/BrowseActivity;->K:Landroid/widget/TextView;

    .line 140
    .line 141
    const p1, 0x7f0a0157

    .line 142
    .line 143
    .line 144
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 145
    .line 146
    .line 147
    move-result-object p1

    .line 148
    check-cast p1, Landroid/widget/TextView;

    .line 149
    .line 150
    iget-object v6, p0, Lcom/djchany/iptv/ui/BrowseActivity;->E:Ljava/lang/String;

    .line 151
    .line 152
    if-eqz v6, :cond_13

    .line 153
    .line 154
    invoke-virtual {v6, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 155
    .line 156
    .line 157
    move-result v4

    .line 158
    if-eqz v4, :cond_3

    .line 159
    .line 160
    const-string v4, "Pel\u00edculas"

    .line 161
    .line 162
    goto :goto_1

    .line 163
    :cond_3
    const-string v4, "Series"

    .line 164
    .line 165
    :goto_1
    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 166
    .line 167
    .line 168
    invoke-virtual {p0}, Lh/l;->getResources()Landroid/content/res/Resources;

    .line 169
    .line 170
    .line 171
    move-result-object p1

    .line 172
    const v4, 0x7f050002

    .line 173
    .line 174
    .line 175
    invoke-virtual {p1, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    .line 176
    .line 177
    .line 178
    move-result p1

    .line 179
    new-instance v4, LE1/n0;

    .line 180
    .line 181
    if-eqz p1, :cond_4

    .line 182
    .line 183
    const v5, 0x7f0d0038

    .line 184
    .line 185
    .line 186
    goto :goto_2

    .line 187
    :cond_4
    const v5, 0x7f0d0035

    .line 188
    .line 189
    .line 190
    :goto_2
    new-instance v6, LE1/e;

    .line 191
    .line 192
    invoke-direct {v6, p0, v1}, LE1/e;-><init>(Lcom/djchany/iptv/ui/BrowseActivity;I)V

    .line 193
    .line 194
    .line 195
    const/high16 v7, 0x3f800000    # 1.0f

    .line 196
    .line 197
    invoke-direct {v4, v5, v7, v6}, LE1/n0;-><init>(IFLY1/q;)V

    .line 198
    .line 199
    .line 200
    iput-object v4, p0, Lcom/djchany/iptv/ui/BrowseActivity;->L:LE1/n0;

    .line 201
    .line 202
    new-instance v5, LE1/f;

    .line 203
    .line 204
    invoke-direct {v5, p0, v1}, LE1/f;-><init>(Lcom/djchany/iptv/ui/BrowseActivity;I)V

    .line 205
    .line 206
    .line 207
    iput-object v5, v4, LE1/n0;->h:LY1/p;

    .line 208
    .line 209
    new-instance v5, LE1/f;

    .line 210
    .line 211
    invoke-direct {v5, p0, v2}, LE1/f;-><init>(Lcom/djchany/iptv/ui/BrowseActivity;I)V

    .line 212
    .line 213
    .line 214
    iput-object v5, v4, LE1/n0;->f:LY1/p;

    .line 215
    .line 216
    iget-object v4, p0, Lcom/djchany/iptv/ui/BrowseActivity;->F:Landroidx/recyclerview/widget/RecyclerView;

    .line 217
    .line 218
    const-string v5, "rvCats"

    .line 219
    .line 220
    if-eqz v4, :cond_12

    .line 221
    .line 222
    new-instance v6, Landroidx/recyclerview/widget/LinearLayoutManager;

    .line 223
    .line 224
    xor-int/lit8 v7, p1, 0x1

    .line 225
    .line 226
    invoke-direct {v6, v7}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(I)V

    .line 227
    .line 228
    .line 229
    invoke-virtual {v4, v6}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Lh1/F;)V

    .line 230
    .line 231
    .line 232
    iget-object v4, p0, Lcom/djchany/iptv/ui/BrowseActivity;->F:Landroidx/recyclerview/widget/RecyclerView;

    .line 233
    .line 234
    if-eqz v4, :cond_11

    .line 235
    .line 236
    iget-object v6, p0, Lcom/djchany/iptv/ui/BrowseActivity;->L:LE1/n0;

    .line 237
    .line 238
    if-eqz v6, :cond_10

    .line 239
    .line 240
    invoke-virtual {v4, v6}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Lh1/y;)V

    .line 241
    .line 242
    .line 243
    iget-object v4, p0, Lcom/djchany/iptv/ui/BrowseActivity;->F:Landroidx/recyclerview/widget/RecyclerView;

    .line 244
    .line 245
    if-eqz v4, :cond_f

    .line 246
    .line 247
    invoke-virtual {v4, v3}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Lh1/C;)V

    .line 248
    .line 249
    .line 250
    new-instance v4, LE1/n0;

    .line 251
    .line 252
    new-instance v5, LE1/e;

    .line 253
    .line 254
    invoke-direct {v5, p0, v2}, LE1/e;-><init>(Lcom/djchany/iptv/ui/BrowseActivity;I)V

    .line 255
    .line 256
    .line 257
    const v6, 0x7f0d003a

    .line 258
    .line 259
    .line 260
    const v7, 0x3f88f5c3    # 1.07f

    .line 261
    .line 262
    .line 263
    invoke-direct {v4, v6, v7, v5}, LE1/n0;-><init>(IFLY1/q;)V

    .line 264
    .line 265
    .line 266
    iput-object v4, p0, Lcom/djchany/iptv/ui/BrowseActivity;->M:LE1/n0;

    .line 267
    .line 268
    new-instance v5, LE1/f;

    .line 269
    .line 270
    const/4 v6, 0x2

    .line 271
    invoke-direct {v5, p0, v6}, LE1/f;-><init>(Lcom/djchany/iptv/ui/BrowseActivity;I)V

    .line 272
    .line 273
    .line 274
    iput-object v5, v4, LE1/n0;->f:LY1/p;

    .line 275
    .line 276
    new-instance v5, LE1/f;

    .line 277
    .line 278
    invoke-direct {v5, p0, v0}, LE1/f;-><init>(Lcom/djchany/iptv/ui/BrowseActivity;I)V

    .line 279
    .line 280
    .line 281
    iput-object v5, v4, LE1/n0;->g:LY1/p;

    .line 282
    .line 283
    invoke-virtual {p0}, Lh/l;->getResources()Landroid/content/res/Resources;

    .line 284
    .line 285
    .line 286
    move-result-object v4

    .line 287
    invoke-virtual {v4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 288
    .line 289
    .line 290
    move-result-object v4

    .line 291
    iget v4, v4, Landroid/content/res/Configuration;->screenWidthDp:I

    .line 292
    .line 293
    if-eqz p1, :cond_5

    .line 294
    .line 295
    add-int/lit8 v4, v4, -0xc

    .line 296
    .line 297
    div-int/lit8 v4, v4, 0x70

    .line 298
    .line 299
    goto :goto_3

    .line 300
    :cond_5
    add-int/lit16 v4, v4, -0x104

    .line 301
    .line 302
    const/16 p1, 0x12c

    .line 303
    .line 304
    if-ge v4, p1, :cond_6

    .line 305
    .line 306
    const/16 v4, 0x12c

    .line 307
    .line 308
    :cond_6
    div-int/lit8 v4, v4, 0x7d

    .line 309
    .line 310
    :goto_3
    iget-object p1, p0, Lcom/djchany/iptv/ui/BrowseActivity;->G:Landroidx/recyclerview/widget/RecyclerView;

    .line 311
    .line 312
    const-string v5, "rvGrid"

    .line 313
    .line 314
    if-eqz p1, :cond_e

    .line 315
    .line 316
    new-instance v6, Landroidx/recyclerview/widget/GridLayoutManager;

    .line 317
    .line 318
    const/16 v7, 0x8

    .line 319
    .line 320
    invoke-static {v4, v0, v7}, Ly2/d;->i(III)I

    .line 321
    .line 322
    .line 323
    move-result v4

    .line 324
    invoke-direct {v6, v4}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(I)V

    .line 325
    .line 326
    .line 327
    invoke-virtual {p1, v6}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Lh1/F;)V

    .line 328
    .line 329
    .line 330
    iget-object p1, p0, Lcom/djchany/iptv/ui/BrowseActivity;->G:Landroidx/recyclerview/widget/RecyclerView;

    .line 331
    .line 332
    if-eqz p1, :cond_d

    .line 333
    .line 334
    iget-object v4, p0, Lcom/djchany/iptv/ui/BrowseActivity;->M:LE1/n0;

    .line 335
    .line 336
    if-eqz v4, :cond_c

    .line 337
    .line 338
    invoke-virtual {p1, v4}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Lh1/y;)V

    .line 339
    .line 340
    .line 341
    iget-object p1, p0, Lcom/djchany/iptv/ui/BrowseActivity;->G:Landroidx/recyclerview/widget/RecyclerView;

    .line 342
    .line 343
    if-eqz p1, :cond_b

    .line 344
    .line 345
    invoke-virtual {p1, v3}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Lh1/C;)V

    .line 346
    .line 347
    .line 348
    iget-object p1, p0, Lcom/djchany/iptv/ui/BrowseActivity;->I:Landroid/widget/TextView;

    .line 349
    .line 350
    const-string v4, "btnSort"

    .line 351
    .line 352
    if-eqz p1, :cond_a

    .line 353
    .line 354
    sget-object v5, Lcom/djchany/iptv/ui/BrowseActivity;->T:Ljava/util/List;

    .line 355
    .line 356
    iget v6, p0, Lcom/djchany/iptv/ui/BrowseActivity;->Q:I

    .line 357
    .line 358
    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 359
    .line 360
    .line 361
    move-result-object v5

    .line 362
    new-instance v6, Ljava/lang/StringBuilder;

    .line 363
    .line 364
    const-string v8, "Orden: "

    .line 365
    .line 366
    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 367
    .line 368
    .line 369
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 370
    .line 371
    .line 372
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 373
    .line 374
    .line 375
    move-result-object v5

    .line 376
    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 377
    .line 378
    .line 379
    iget-object p1, p0, Lcom/djchany/iptv/ui/BrowseActivity;->I:Landroid/widget/TextView;

    .line 380
    .line 381
    if-eqz p1, :cond_9

    .line 382
    .line 383
    new-instance v4, LE1/b;

    .line 384
    .line 385
    invoke-direct {v4, v2, p0}, LE1/b;-><init>(ILjava/lang/Object;)V

    .line 386
    .line 387
    .line 388
    invoke-virtual {p1, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 389
    .line 390
    .line 391
    iget-object p1, p0, Lcom/djchany/iptv/ui/BrowseActivity;->J:Landroid/widget/ProgressBar;

    .line 392
    .line 393
    if-eqz p1, :cond_8

    .line 394
    .line 395
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 396
    .line 397
    .line 398
    iget-object p1, p0, Lcom/djchany/iptv/ui/BrowseActivity;->K:Landroid/widget/TextView;

    .line 399
    .line 400
    if-eqz p1, :cond_7

    .line 401
    .line 402
    invoke-virtual {p1, v7}, Landroid/view/View;->setVisibility(I)V

    .line 403
    .line 404
    .line 405
    invoke-static {p0}, Landroidx/lifecycle/H;->d(Landroidx/lifecycle/u;)Landroidx/lifecycle/p;

    .line 406
    .line 407
    .line 408
    move-result-object p1

    .line 409
    new-instance v1, LE1/i;

    .line 410
    .line 411
    invoke-direct {v1, p0, v3}, LE1/i;-><init>(Lcom/djchany/iptv/ui/BrowseActivity;LQ1/d;)V

    .line 412
    .line 413
    .line 414
    invoke-static {p1, v3, v1, v0}, Li2/u;->l(Li2/r;Lj2/c;LY1/p;I)Li2/f0;

    .line 415
    .line 416
    .line 417
    return-void

    .line 418
    :cond_7
    const-string p1, "tvEmpty"

    .line 419
    .line 420
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 421
    .line 422
    .line 423
    throw v3

    .line 424
    :cond_8
    const-string p1, "pbLoading"

    .line 425
    .line 426
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 427
    .line 428
    .line 429
    throw v3

    .line 430
    :cond_9
    invoke-static {v4}, LZ1/g;->h(Ljava/lang/String;)V

    .line 431
    .line 432
    .line 433
    throw v3

    .line 434
    :cond_a
    invoke-static {v4}, LZ1/g;->h(Ljava/lang/String;)V

    .line 435
    .line 436
    .line 437
    throw v3

    .line 438
    :cond_b
    invoke-static {v5}, LZ1/g;->h(Ljava/lang/String;)V

    .line 439
    .line 440
    .line 441
    throw v3

    .line 442
    :cond_c
    const-string p1, "gridAdapter"

    .line 443
    .line 444
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 445
    .line 446
    .line 447
    throw v3

    .line 448
    :cond_d
    invoke-static {v5}, LZ1/g;->h(Ljava/lang/String;)V

    .line 449
    .line 450
    .line 451
    throw v3

    .line 452
    :cond_e
    invoke-static {v5}, LZ1/g;->h(Ljava/lang/String;)V

    .line 453
    .line 454
    .line 455
    throw v3

    .line 456
    :cond_f
    invoke-static {v5}, LZ1/g;->h(Ljava/lang/String;)V

    .line 457
    .line 458
    .line 459
    throw v3

    .line 460
    :cond_10
    const-string p1, "catAdapter"

    .line 461
    .line 462
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 463
    .line 464
    .line 465
    throw v3

    .line 466
    :cond_11
    invoke-static {v5}, LZ1/g;->h(Ljava/lang/String;)V

    .line 467
    .line 468
    .line 469
    throw v3

    .line 470
    :cond_12
    invoke-static {v5}, LZ1/g;->h(Ljava/lang/String;)V

    .line 471
    .line 472
    .line 473
    throw v3

    .line 474
    :cond_13
    invoke-static {v4}, LZ1/g;->h(Ljava/lang/String;)V

    .line 475
    .line 476
    .line 477
    throw v3

    .line 478
    :cond_14
    const-string p1, "sp"

    .line 479
    .line 480
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 481
    .line 482
    .line 483
    throw v3
.end method

.method public final onResume()V
    .locals 3

    .line 1
    invoke-super {p0}, Lh/l;->onResume()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/djchany/iptv/ui/BrowseActivity;->M:LE1/n0;

    .line 5
    .line 6
    if-eqz v0, :cond_2

    .line 7
    .line 8
    iget-object v0, p0, Lcom/djchany/iptv/ui/BrowseActivity;->N:Ljava/util/List;

    .line 9
    .line 10
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    if-nez v0, :cond_2

    .line 15
    .line 16
    iget-object v0, p0, Lcom/djchany/iptv/ui/BrowseActivity;->E:Ljava/lang/String;

    .line 17
    .line 18
    const/4 v1, 0x0

    .line 19
    if-eqz v0, :cond_1

    .line 20
    .line 21
    invoke-static {v0}, Ly2/l;->z(Ljava/lang/String;)Ljava/util/Set;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    iput-object v0, p0, Lcom/djchany/iptv/ui/BrowseActivity;->R:Ljava/util/Set;

    .line 26
    .line 27
    iget-object v0, p0, Lcom/djchany/iptv/ui/BrowseActivity;->M:LE1/n0;

    .line 28
    .line 29
    if-eqz v0, :cond_0

    .line 30
    .line 31
    iget-object v1, v0, LE1/n0;->i:Ljava/util/List;

    .line 32
    .line 33
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 34
    .line 35
    .line 36
    move-result v1

    .line 37
    const/4 v2, 0x0

    .line 38
    iget-object v0, v0, Lh1/y;->a:Lh1/z;

    .line 39
    .line 40
    invoke-virtual {v0, v2, v1}, Lh1/z;->b(II)V

    .line 41
    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_0
    const-string v0, "gridAdapter"

    .line 45
    .line 46
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    throw v1

    .line 50
    :cond_1
    const-string v0, "type"

    .line 51
    .line 52
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    throw v1

    .line 56
    :cond_2
    :goto_0
    return-void
.end method
