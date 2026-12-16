.class public final LE/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LE/e;
.implements LE/g;
.implements LM/j;
.implements LS0/d;
.implements Lq2/e;
.implements Le1/K;
.implements Lf1/e;


# instance fields
.field public final synthetic g:I

.field public h:Ljava/lang/Object;


# direct methods
.method public constructor <init>(I)V
    .locals 0

    iput p1, p0, LE/d;->g:I

    sparse-switch p1, :sswitch_data_0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    new-instance p1, LV/l;

    invoke-direct {p1}, LV/l;-><init>()V

    iput-object p1, p0, LE/d;->h:Ljava/lang/Object;

    return-void

    .line 48
    :sswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LE/d;->h:Ljava/lang/Object;

    return-void

    .line 50
    :sswitch_1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x17 -> :sswitch_1
        0x1c -> :sswitch_0
    .end sparse-switch
.end method

.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, LE/d;->g:I

    iput-object p2, p0, LE/d;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(LV/c;)V
    .locals 2

    const/16 v0, 0x11

    iput v0, p0, LE/d;->g:I

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    new-instance v0, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v0}, Landroid/media/AudioAttributes$Builder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p1, 0x0

    .line 7
    invoke-virtual {v0, p1}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v0

    .line 8
    invoke-virtual {v0, p1}, Landroid/media/AudioAttributes$Builder;->setFlags(I)Landroid/media/AudioAttributes$Builder;

    move-result-object p1

    const/4 v0, 0x1

    .line 9
    invoke-virtual {p1, v0}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object p1

    .line 10
    sget v0, LY/x;->a:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_0

    .line 11
    invoke-static {p1}, LE/l0;->m(Landroid/media/AudioAttributes$Builder;)V

    :cond_0
    const/16 v1, 0x20

    if-lt v0, v1, :cond_1

    .line 12
    invoke-static {p1}, LF/c;->d(Landroid/media/AudioAttributes$Builder;)V

    .line 13
    :cond_1
    invoke-virtual {p1}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object p1

    iput-object p1, p0, LE/d;->h:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/ClipData;I)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, LE/d;->g:I

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    invoke-static {p1, p2}, LE/c;->j(Landroid/content/ClipData;I)Landroid/view/ContentInfo$Builder;

    move-result-object p1

    iput-object p1, p0, LE/d;->h:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/16 v0, 0x8

    iput v0, p0, LE/d;->g:I

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, LE/d;->h:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/res/Resources;)V
    .locals 1

    const/16 v0, 0x16

    iput v0, p0, LE/d;->g:I

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    iput-object p1, p0, LE/d;->h:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/net/Uri;Landroid/content/ClipDescription;Landroid/net/Uri;)V
    .locals 2

    const/4 v0, 0x6

    iput v0, p0, LE/d;->g:I

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x19

    if-lt v0, v1, :cond_0

    .line 34
    new-instance v0, LI/f;

    invoke-direct {v0, p1, p2, p3}, LI/f;-><init>(Landroid/net/Uri;Landroid/content/ClipDescription;Landroid/net/Uri;)V

    iput-object v0, p0, LE/d;->h:Ljava/lang/Object;

    goto :goto_0

    .line 35
    :cond_0
    new-instance v0, LE/o;

    .line 36
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, v0, LE/o;->g:Ljava/lang/Object;

    .line 38
    iput-object p2, v0, LE/o;->h:Ljava/lang/Object;

    .line 39
    iput-object p3, v0, LE/o;->i:Ljava/lang/Object;

    .line 40
    iput-object v0, p0, LE/d;->h:Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method public constructor <init>(Landroid/view/ContentInfo;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, LE/d;->g:I

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 45
    invoke-static {p1}, LE/c;->l(Ljava/lang/Object;)Landroid/view/ContentInfo;

    move-result-object p1

    iput-object p1, p0, LE/d;->h:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/view/View;)V
    .locals 2

    const/4 v0, 0x2

    iput v0, p0, LE/d;->g:I

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    .line 16
    new-instance v0, LE/B;

    .line 17
    invoke-direct {v0, p1}, LE/y;-><init>(Landroid/view/View;)V

    .line 18
    iput-object p1, v0, LE/B;->b:Landroid/view/View;

    .line 19
    iput-object v0, p0, LE/d;->h:Ljava/lang/Object;

    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, LE/y;

    invoke-direct {v0, p1}, LE/y;-><init>(Landroid/view/View;)V

    iput-object v0, p0, LE/d;->h:Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method public constructor <init>(Landroid/widget/EditText;)V
    .locals 1

    const/16 v0, 0xa

    iput v0, p0, LE/d;->g:I

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, LB/c;

    invoke-direct {v0, p1}, LB/c;-><init>(Landroid/widget/EditText;)V

    iput-object v0, p0, LE/d;->h:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/widget/TextView;)V
    .locals 1

    const/16 v0, 0xb

    iput v0, p0, LE/d;->g:I

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, LO/g;

    invoke-direct {v0, p1}, LO/g;-><init>(Landroid/widget/TextView;)V

    iput-object v0, p0, LE/d;->h:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroidx/lifecycle/N;Landroidx/lifecycle/M;)V
    .locals 2

    const/16 v0, 0x14

    iput v0, p0, LE/d;->g:I

    const-string v0, "store"

    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 21
    sget-object v0, LS/a;->b:LS/a;

    .line 22
    const-string v1, "defaultCreationExtras"

    invoke-static {v0, v1}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    new-instance v1, LE/o;

    invoke-direct {v1, p1, p2, v0}, LE/o;-><init>(Landroidx/lifecycle/N;Landroidx/lifecycle/M;LB0/e;)V

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object v1, p0, LE/d;->h:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/util/UUID;I[B)V
    .locals 0

    const/16 p2, 0xe

    iput p2, p0, LE/d;->g:I

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p1, p0, LE/d;->h:Ljava/lang/Object;

    return-void
.end method

.method public static x(Landroid/support/v4/media/session/b;)Ly2/l;
    .locals 3

    .line 1
    new-instance v0, LB/c;

    .line 2
    .line 3
    const/4 v1, 0x6

    .line 4
    const/4 v2, 0x0

    .line 5
    invoke-direct {v0, v1, v2}, LB/c;-><init>(IB)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    .line 10
    .line 11
    new-instance p0, Ljava/util/HashMap;

    .line 12
    .line 13
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 14
    .line 15
    .line 16
    const/4 p0, 0x0

    .line 17
    throw p0
.end method


# virtual methods
.method public A()Lc0/a;
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    return-object v0
.end method

.method public B()Lg0/b;
    .locals 1

    .line 1
    iget-object v0, p0, LE/d;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lg0/b;

    .line 4
    .line 5
    return-object v0
.end method

.method public C()Ljava/util/UUID;
    .locals 1

    .line 1
    sget-object v0, LV/e;->a:Ljava/util/UUID;

    .line 2
    .line 3
    return-object v0
.end method

.method public D()I
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    return v0
.end method

.method public E(LV/o;)Ljava/lang/String;
    .locals 14

    .line 1
    const/4 v0, 0x2

    .line 2
    const/4 v1, 0x0

    .line 3
    const/4 v2, 0x1

    .line 4
    iget-object v3, p1, LV/o;->n:Ljava/lang/String;

    .line 5
    .line 6
    invoke-static {v3}, LV/F;->g(Ljava/lang/String;)I

    .line 7
    .line 8
    .line 9
    move-result v3

    .line 10
    const/4 v4, -0x1

    .line 11
    iget v5, p1, LV/o;->C:I

    .line 12
    .line 13
    iget v6, p1, LV/o;->v:I

    .line 14
    .line 15
    iget v7, p1, LV/o;->u:I

    .line 16
    .line 17
    if-eq v3, v4, :cond_0

    .line 18
    .line 19
    goto :goto_6

    .line 20
    :cond_0
    const/4 v3, 0x0

    .line 21
    iget-object v8, p1, LV/o;->k:Ljava/lang/String;

    .line 22
    .line 23
    if-nez v8, :cond_2

    .line 24
    .line 25
    :cond_1
    move-object v12, v3

    .line 26
    goto :goto_1

    .line 27
    :cond_2
    invoke-static {v8}, LY/x;->V(Ljava/lang/String;)[Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v9

    .line 31
    array-length v10, v9

    .line 32
    const/4 v11, 0x0

    .line 33
    :goto_0
    if-ge v11, v10, :cond_1

    .line 34
    .line 35
    aget-object v12, v9, v11

    .line 36
    .line 37
    invoke-static {v12}, LV/F;->c(Ljava/lang/String;)Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v12

    .line 41
    if-eqz v12, :cond_3

    .line 42
    .line 43
    invoke-static {v12}, LV/F;->k(Ljava/lang/String;)Z

    .line 44
    .line 45
    .line 46
    move-result v13

    .line 47
    if-eqz v13, :cond_3

    .line 48
    .line 49
    goto :goto_1

    .line 50
    :cond_3
    add-int/2addr v11, v2

    .line 51
    goto :goto_0

    .line 52
    :goto_1
    if-eqz v12, :cond_5

    .line 53
    .line 54
    :cond_4
    :goto_2
    const/4 v3, 0x2

    .line 55
    goto :goto_6

    .line 56
    :cond_5
    if-nez v8, :cond_6

    .line 57
    .line 58
    goto :goto_4

    .line 59
    :cond_6
    invoke-static {v8}, LY/x;->V(Ljava/lang/String;)[Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v8

    .line 63
    array-length v9, v8

    .line 64
    const/4 v10, 0x0

    .line 65
    :goto_3
    if-ge v10, v9, :cond_8

    .line 66
    .line 67
    aget-object v11, v8, v10

    .line 68
    .line 69
    invoke-static {v11}, LV/F;->c(Ljava/lang/String;)Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object v11

    .line 73
    if-eqz v11, :cond_7

    .line 74
    .line 75
    invoke-static {v11}, LV/F;->h(Ljava/lang/String;)Z

    .line 76
    .line 77
    .line 78
    move-result v12

    .line 79
    if-eqz v12, :cond_7

    .line 80
    .line 81
    move-object v3, v11

    .line 82
    goto :goto_4

    .line 83
    :cond_7
    add-int/2addr v10, v2

    .line 84
    goto :goto_3

    .line 85
    :cond_8
    :goto_4
    if-eqz v3, :cond_a

    .line 86
    .line 87
    :cond_9
    :goto_5
    const/4 v3, 0x1

    .line 88
    goto :goto_6

    .line 89
    :cond_a
    if-ne v7, v4, :cond_4

    .line 90
    .line 91
    if-eq v6, v4, :cond_b

    .line 92
    .line 93
    goto :goto_2

    .line 94
    :cond_b
    if-ne v5, v4, :cond_9

    .line 95
    .line 96
    iget v3, p1, LV/o;->D:I

    .line 97
    .line 98
    if-eq v3, v4, :cond_c

    .line 99
    .line 100
    goto :goto_5

    .line 101
    :cond_c
    const/4 v3, -0x1

    .line 102
    :goto_6
    const v8, 0x7f110048

    .line 103
    .line 104
    .line 105
    const v9, 0x49742400    # 1000000.0f

    .line 106
    .line 107
    .line 108
    iget-object v10, p0, LE/d;->h:Ljava/lang/Object;

    .line 109
    .line 110
    check-cast v10, Landroid/content/res/Resources;

    .line 111
    .line 112
    const-string v11, ""

    .line 113
    .line 114
    iget v12, p1, LV/o;->j:I

    .line 115
    .line 116
    if-ne v3, v0, :cond_10

    .line 117
    .line 118
    invoke-virtual {p0, p1}, LE/d;->w(LV/o;)Ljava/lang/String;

    .line 119
    .line 120
    .line 121
    move-result-object v3

    .line 122
    if-eq v7, v4, :cond_e

    .line 123
    .line 124
    if-ne v6, v4, :cond_d

    .line 125
    .line 126
    goto :goto_7

    .line 127
    :cond_d
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 128
    .line 129
    .line 130
    move-result-object v5

    .line 131
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 132
    .line 133
    .line 134
    move-result-object v6

    .line 135
    new-array v0, v0, [Ljava/lang/Object;

    .line 136
    .line 137
    aput-object v5, v0, v1

    .line 138
    .line 139
    aput-object v6, v0, v2

    .line 140
    .line 141
    const v5, 0x7f11004a

    .line 142
    .line 143
    .line 144
    invoke-virtual {v10, v5, v0}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 145
    .line 146
    .line 147
    move-result-object v0

    .line 148
    goto :goto_8

    .line 149
    :cond_e
    :goto_7
    move-object v0, v11

    .line 150
    :goto_8
    if-ne v12, v4, :cond_f

    .line 151
    .line 152
    goto :goto_9

    .line 153
    :cond_f
    int-to-float v4, v12

    .line 154
    div-float/2addr v4, v9

    .line 155
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 156
    .line 157
    .line 158
    move-result-object v4

    .line 159
    new-array v5, v2, [Ljava/lang/Object;

    .line 160
    .line 161
    aput-object v4, v5, v1

    .line 162
    .line 163
    invoke-virtual {v10, v8, v5}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 164
    .line 165
    .line 166
    move-result-object v11

    .line 167
    :goto_9
    filled-new-array {v3, v0, v11}, [Ljava/lang/String;

    .line 168
    .line 169
    .line 170
    move-result-object v0

    .line 171
    invoke-virtual {p0, v0}, LE/d;->G([Ljava/lang/String;)Ljava/lang/String;

    .line 172
    .line 173
    .line 174
    move-result-object v0

    .line 175
    goto :goto_d

    .line 176
    :cond_10
    if-ne v3, v2, :cond_18

    .line 177
    .line 178
    invoke-virtual {p0, p1}, LE/d;->v(LV/o;)Ljava/lang/String;

    .line 179
    .line 180
    .line 181
    move-result-object v3

    .line 182
    if-eq v5, v4, :cond_16

    .line 183
    .line 184
    if-ge v5, v2, :cond_11

    .line 185
    .line 186
    goto :goto_a

    .line 187
    :cond_11
    if-eq v5, v2, :cond_15

    .line 188
    .line 189
    if-eq v5, v0, :cond_14

    .line 190
    .line 191
    const/4 v0, 0x6

    .line 192
    if-eq v5, v0, :cond_13

    .line 193
    .line 194
    const/4 v0, 0x7

    .line 195
    if-eq v5, v0, :cond_13

    .line 196
    .line 197
    const/16 v0, 0x8

    .line 198
    .line 199
    if-eq v5, v0, :cond_12

    .line 200
    .line 201
    const v0, 0x7f110053

    .line 202
    .line 203
    .line 204
    invoke-virtual {v10, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 205
    .line 206
    .line 207
    move-result-object v0

    .line 208
    goto :goto_b

    .line 209
    :cond_12
    const v0, 0x7f110055

    .line 210
    .line 211
    .line 212
    invoke-virtual {v10, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 213
    .line 214
    .line 215
    move-result-object v0

    .line 216
    goto :goto_b

    .line 217
    :cond_13
    const v0, 0x7f110054

    .line 218
    .line 219
    .line 220
    invoke-virtual {v10, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 221
    .line 222
    .line 223
    move-result-object v0

    .line 224
    goto :goto_b

    .line 225
    :cond_14
    const v0, 0x7f110052

    .line 226
    .line 227
    .line 228
    invoke-virtual {v10, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 229
    .line 230
    .line 231
    move-result-object v0

    .line 232
    goto :goto_b

    .line 233
    :cond_15
    const v0, 0x7f110049

    .line 234
    .line 235
    .line 236
    invoke-virtual {v10, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 237
    .line 238
    .line 239
    move-result-object v0

    .line 240
    goto :goto_b

    .line 241
    :cond_16
    :goto_a
    move-object v0, v11

    .line 242
    :goto_b
    if-ne v12, v4, :cond_17

    .line 243
    .line 244
    goto :goto_c

    .line 245
    :cond_17
    int-to-float v4, v12

    .line 246
    div-float/2addr v4, v9

    .line 247
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 248
    .line 249
    .line 250
    move-result-object v4

    .line 251
    new-array v5, v2, [Ljava/lang/Object;

    .line 252
    .line 253
    aput-object v4, v5, v1

    .line 254
    .line 255
    invoke-virtual {v10, v8, v5}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 256
    .line 257
    .line 258
    move-result-object v11

    .line 259
    :goto_c
    filled-new-array {v3, v0, v11}, [Ljava/lang/String;

    .line 260
    .line 261
    .line 262
    move-result-object v0

    .line 263
    invoke-virtual {p0, v0}, LE/d;->G([Ljava/lang/String;)Ljava/lang/String;

    .line 264
    .line 265
    .line 266
    move-result-object v0

    .line 267
    goto :goto_d

    .line 268
    :cond_18
    invoke-virtual {p0, p1}, LE/d;->v(LV/o;)Ljava/lang/String;

    .line 269
    .line 270
    .line 271
    move-result-object v0

    .line 272
    :goto_d
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 273
    .line 274
    .line 275
    move-result v3

    .line 276
    if-eqz v3, :cond_19

    .line 277
    .line 278
    return-object v0

    .line 279
    :cond_19
    iget-object p1, p1, LV/o;->d:Ljava/lang/String;

    .line 280
    .line 281
    if-eqz p1, :cond_1b

    .line 282
    .line 283
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 284
    .line 285
    .line 286
    move-result-object v0

    .line 287
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    .line 288
    .line 289
    .line 290
    move-result v0

    .line 291
    if-eqz v0, :cond_1a

    .line 292
    .line 293
    goto :goto_e

    .line 294
    :cond_1a
    const v0, 0x7f110057

    .line 295
    .line 296
    .line 297
    new-array v2, v2, [Ljava/lang/Object;

    .line 298
    .line 299
    aput-object p1, v2, v1

    .line 300
    .line 301
    invoke-virtual {v10, v0, v2}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 302
    .line 303
    .line 304
    move-result-object p1

    .line 305
    goto :goto_f

    .line 306
    :cond_1b
    :goto_e
    const p1, 0x7f110056

    .line 307
    .line 308
    .line 309
    invoke-virtual {v10, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 310
    .line 311
    .line 312
    move-result-object p1

    .line 313
    :goto_f
    return-object p1
.end method

.method public F(IJ)V
    .locals 9

    .line 1
    iget-object v0, p0, LE/d;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, LN0/d;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    const/16 v1, 0x5031

    .line 9
    .line 10
    const/4 v2, 0x0

    .line 11
    const-string v3, " not supported"

    .line 12
    .line 13
    if-eq p1, v1, :cond_13

    .line 14
    .line 15
    const/16 v1, 0x5032

    .line 16
    .line 17
    const-wide/16 v4, 0x1

    .line 18
    .line 19
    if-eq p1, v1, :cond_11

    .line 20
    .line 21
    const/4 v1, 0x0

    .line 22
    const/4 v6, 0x3

    .line 23
    const/4 v7, 0x2

    .line 24
    const/4 v8, 0x1

    .line 25
    sparse-switch p1, :sswitch_data_0

    .line 26
    .line 27
    .line 28
    const/4 v1, -0x1

    .line 29
    packed-switch p1, :pswitch_data_0

    .line 30
    .line 31
    .line 32
    goto/16 :goto_0

    .line 33
    .line 34
    :pswitch_0
    invoke-virtual {v0, p1}, LN0/d;->f(I)V

    .line 35
    .line 36
    .line 37
    iget-object p1, v0, LN0/d;->w:LN0/c;

    .line 38
    .line 39
    long-to-int p3, p2

    .line 40
    iput p3, p1, LN0/c;->D:I

    .line 41
    .line 42
    goto/16 :goto_0

    .line 43
    .line 44
    :pswitch_1
    invoke-virtual {v0, p1}, LN0/d;->f(I)V

    .line 45
    .line 46
    .line 47
    iget-object p1, v0, LN0/d;->w:LN0/c;

    .line 48
    .line 49
    long-to-int p3, p2

    .line 50
    iput p3, p1, LN0/c;->C:I

    .line 51
    .line 52
    goto/16 :goto_0

    .line 53
    .line 54
    :pswitch_2
    invoke-virtual {v0, p1}, LN0/d;->f(I)V

    .line 55
    .line 56
    .line 57
    iget-object p1, v0, LN0/d;->w:LN0/c;

    .line 58
    .line 59
    iput-boolean v8, p1, LN0/c;->y:Z

    .line 60
    .line 61
    long-to-int p1, p2

    .line 62
    invoke-static {p1}, LV/f;->f(I)I

    .line 63
    .line 64
    .line 65
    move-result p1

    .line 66
    if-eq p1, v1, :cond_14

    .line 67
    .line 68
    iget-object p2, v0, LN0/d;->w:LN0/c;

    .line 69
    .line 70
    iput p1, p2, LN0/c;->z:I

    .line 71
    .line 72
    goto/16 :goto_0

    .line 73
    .line 74
    :pswitch_3
    invoke-virtual {v0, p1}, LN0/d;->f(I)V

    .line 75
    .line 76
    .line 77
    long-to-int p1, p2

    .line 78
    invoke-static {p1}, LV/f;->g(I)I

    .line 79
    .line 80
    .line 81
    move-result p1

    .line 82
    if-eq p1, v1, :cond_14

    .line 83
    .line 84
    iget-object p2, v0, LN0/d;->w:LN0/c;

    .line 85
    .line 86
    iput p1, p2, LN0/c;->A:I

    .line 87
    .line 88
    goto/16 :goto_0

    .line 89
    .line 90
    :pswitch_4
    invoke-virtual {v0, p1}, LN0/d;->f(I)V

    .line 91
    .line 92
    .line 93
    long-to-int p1, p2

    .line 94
    if-eq p1, v8, :cond_1

    .line 95
    .line 96
    if-eq p1, v7, :cond_0

    .line 97
    .line 98
    goto/16 :goto_0

    .line 99
    .line 100
    :cond_0
    iget-object p1, v0, LN0/d;->w:LN0/c;

    .line 101
    .line 102
    iput v8, p1, LN0/c;->B:I

    .line 103
    .line 104
    goto/16 :goto_0

    .line 105
    .line 106
    :cond_1
    iget-object p1, v0, LN0/d;->w:LN0/c;

    .line 107
    .line 108
    iput v7, p1, LN0/c;->B:I

    .line 109
    .line 110
    goto/16 :goto_0

    .line 111
    .line 112
    :sswitch_0
    iput-wide p2, v0, LN0/d;->t:J

    .line 113
    .line 114
    goto/16 :goto_0

    .line 115
    .line 116
    :sswitch_1
    invoke-virtual {v0, p1}, LN0/d;->f(I)V

    .line 117
    .line 118
    .line 119
    iget-object p1, v0, LN0/d;->w:LN0/c;

    .line 120
    .line 121
    long-to-int p3, p2

    .line 122
    iput p3, p1, LN0/c;->e:I

    .line 123
    .line 124
    goto/16 :goto_0

    .line 125
    .line 126
    :sswitch_2
    invoke-virtual {v0, p1}, LN0/d;->f(I)V

    .line 127
    .line 128
    .line 129
    long-to-int p1, p2

    .line 130
    if-eqz p1, :cond_5

    .line 131
    .line 132
    if-eq p1, v8, :cond_4

    .line 133
    .line 134
    if-eq p1, v7, :cond_3

    .line 135
    .line 136
    if-eq p1, v6, :cond_2

    .line 137
    .line 138
    goto/16 :goto_0

    .line 139
    .line 140
    :cond_2
    iget-object p1, v0, LN0/d;->w:LN0/c;

    .line 141
    .line 142
    iput v6, p1, LN0/c;->s:I

    .line 143
    .line 144
    goto/16 :goto_0

    .line 145
    .line 146
    :cond_3
    iget-object p1, v0, LN0/d;->w:LN0/c;

    .line 147
    .line 148
    iput v7, p1, LN0/c;->s:I

    .line 149
    .line 150
    goto/16 :goto_0

    .line 151
    .line 152
    :cond_4
    iget-object p1, v0, LN0/d;->w:LN0/c;

    .line 153
    .line 154
    iput v8, p1, LN0/c;->s:I

    .line 155
    .line 156
    goto/16 :goto_0

    .line 157
    .line 158
    :cond_5
    iget-object p1, v0, LN0/d;->w:LN0/c;

    .line 159
    .line 160
    iput v1, p1, LN0/c;->s:I

    .line 161
    .line 162
    goto/16 :goto_0

    .line 163
    .line 164
    :sswitch_3
    iput-wide p2, v0, LN0/d;->T:J

    .line 165
    .line 166
    goto/16 :goto_0

    .line 167
    .line 168
    :sswitch_4
    invoke-virtual {v0, p1}, LN0/d;->f(I)V

    .line 169
    .line 170
    .line 171
    iget-object p1, v0, LN0/d;->w:LN0/c;

    .line 172
    .line 173
    long-to-int p3, p2

    .line 174
    iput p3, p1, LN0/c;->Q:I

    .line 175
    .line 176
    goto/16 :goto_0

    .line 177
    .line 178
    :sswitch_5
    invoke-virtual {v0, p1}, LN0/d;->f(I)V

    .line 179
    .line 180
    .line 181
    iget-object p1, v0, LN0/d;->w:LN0/c;

    .line 182
    .line 183
    iput-wide p2, p1, LN0/c;->T:J

    .line 184
    .line 185
    goto/16 :goto_0

    .line 186
    .line 187
    :sswitch_6
    invoke-virtual {v0, p1}, LN0/d;->f(I)V

    .line 188
    .line 189
    .line 190
    iget-object p1, v0, LN0/d;->w:LN0/c;

    .line 191
    .line 192
    iput-wide p2, p1, LN0/c;->S:J

    .line 193
    .line 194
    goto/16 :goto_0

    .line 195
    .line 196
    :sswitch_7
    invoke-virtual {v0, p1}, LN0/d;->f(I)V

    .line 197
    .line 198
    .line 199
    iget-object p1, v0, LN0/d;->w:LN0/c;

    .line 200
    .line 201
    long-to-int p3, p2

    .line 202
    iput p3, p1, LN0/c;->f:I

    .line 203
    .line 204
    goto/16 :goto_0

    .line 205
    .line 206
    :sswitch_8
    invoke-virtual {v0, p1}, LN0/d;->f(I)V

    .line 207
    .line 208
    .line 209
    iget-object p1, v0, LN0/d;->w:LN0/c;

    .line 210
    .line 211
    iput-boolean v8, p1, LN0/c;->y:Z

    .line 212
    .line 213
    long-to-int p3, p2

    .line 214
    iput p3, p1, LN0/c;->o:I

    .line 215
    .line 216
    goto/16 :goto_0

    .line 217
    .line 218
    :sswitch_9
    invoke-virtual {v0, p1}, LN0/d;->f(I)V

    .line 219
    .line 220
    .line 221
    iget-object p1, v0, LN0/d;->w:LN0/c;

    .line 222
    .line 223
    cmp-long v0, p2, v4

    .line 224
    .line 225
    if-nez v0, :cond_6

    .line 226
    .line 227
    const/4 v1, 0x1

    .line 228
    :cond_6
    iput-boolean v1, p1, LN0/c;->V:Z

    .line 229
    .line 230
    goto/16 :goto_0

    .line 231
    .line 232
    :sswitch_a
    invoke-virtual {v0, p1}, LN0/d;->f(I)V

    .line 233
    .line 234
    .line 235
    iget-object p1, v0, LN0/d;->w:LN0/c;

    .line 236
    .line 237
    long-to-int p3, p2

    .line 238
    iput p3, p1, LN0/c;->q:I

    .line 239
    .line 240
    goto/16 :goto_0

    .line 241
    .line 242
    :sswitch_b
    invoke-virtual {v0, p1}, LN0/d;->f(I)V

    .line 243
    .line 244
    .line 245
    iget-object p1, v0, LN0/d;->w:LN0/c;

    .line 246
    .line 247
    long-to-int p3, p2

    .line 248
    iput p3, p1, LN0/c;->r:I

    .line 249
    .line 250
    goto/16 :goto_0

    .line 251
    .line 252
    :sswitch_c
    invoke-virtual {v0, p1}, LN0/d;->f(I)V

    .line 253
    .line 254
    .line 255
    iget-object p1, v0, LN0/d;->w:LN0/c;

    .line 256
    .line 257
    long-to-int p3, p2

    .line 258
    iput p3, p1, LN0/c;->p:I

    .line 259
    .line 260
    goto/16 :goto_0

    .line 261
    .line 262
    :sswitch_d
    long-to-int p3, p2

    .line 263
    invoke-virtual {v0, p1}, LN0/d;->f(I)V

    .line 264
    .line 265
    .line 266
    if-eqz p3, :cond_a

    .line 267
    .line 268
    if-eq p3, v8, :cond_9

    .line 269
    .line 270
    if-eq p3, v6, :cond_8

    .line 271
    .line 272
    const/16 p1, 0xf

    .line 273
    .line 274
    if-eq p3, p1, :cond_7

    .line 275
    .line 276
    goto/16 :goto_0

    .line 277
    .line 278
    :cond_7
    iget-object p1, v0, LN0/d;->w:LN0/c;

    .line 279
    .line 280
    iput v6, p1, LN0/c;->x:I

    .line 281
    .line 282
    goto/16 :goto_0

    .line 283
    .line 284
    :cond_8
    iget-object p1, v0, LN0/d;->w:LN0/c;

    .line 285
    .line 286
    iput v8, p1, LN0/c;->x:I

    .line 287
    .line 288
    goto/16 :goto_0

    .line 289
    .line 290
    :cond_9
    iget-object p1, v0, LN0/d;->w:LN0/c;

    .line 291
    .line 292
    iput v7, p1, LN0/c;->x:I

    .line 293
    .line 294
    goto/16 :goto_0

    .line 295
    .line 296
    :cond_a
    iget-object p1, v0, LN0/d;->w:LN0/c;

    .line 297
    .line 298
    iput v1, p1, LN0/c;->x:I

    .line 299
    .line 300
    goto/16 :goto_0

    .line 301
    .line 302
    :sswitch_e
    iget-wide v1, v0, LN0/d;->s:J

    .line 303
    .line 304
    add-long/2addr p2, v1

    .line 305
    iput-wide p2, v0, LN0/d;->z:J

    .line 306
    .line 307
    goto/16 :goto_0

    .line 308
    .line 309
    :sswitch_f
    cmp-long p1, p2, v4

    .line 310
    .line 311
    if-nez p1, :cond_b

    .line 312
    .line 313
    goto/16 :goto_0

    .line 314
    .line 315
    :cond_b
    new-instance p1, Ljava/lang/StringBuilder;

    .line 316
    .line 317
    const-string v0, "AESSettingsCipherMode "

    .line 318
    .line 319
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 320
    .line 321
    .line 322
    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 323
    .line 324
    .line 325
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 326
    .line 327
    .line 328
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 329
    .line 330
    .line 331
    move-result-object p1

    .line 332
    invoke-static {v2, p1}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 333
    .line 334
    .line 335
    move-result-object p1

    .line 336
    throw p1

    .line 337
    :sswitch_10
    const-wide/16 v0, 0x5

    .line 338
    .line 339
    cmp-long p1, p2, v0

    .line 340
    .line 341
    if-nez p1, :cond_c

    .line 342
    .line 343
    goto/16 :goto_0

    .line 344
    .line 345
    :cond_c
    new-instance p1, Ljava/lang/StringBuilder;

    .line 346
    .line 347
    const-string v0, "ContentEncAlgo "

    .line 348
    .line 349
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 350
    .line 351
    .line 352
    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 353
    .line 354
    .line 355
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 356
    .line 357
    .line 358
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 359
    .line 360
    .line 361
    move-result-object p1

    .line 362
    invoke-static {v2, p1}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 363
    .line 364
    .line 365
    move-result-object p1

    .line 366
    throw p1

    .line 367
    :sswitch_11
    cmp-long p1, p2, v4

    .line 368
    .line 369
    if-nez p1, :cond_d

    .line 370
    .line 371
    goto/16 :goto_0

    .line 372
    .line 373
    :cond_d
    new-instance p1, Ljava/lang/StringBuilder;

    .line 374
    .line 375
    const-string v0, "EBMLReadVersion "

    .line 376
    .line 377
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 378
    .line 379
    .line 380
    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 381
    .line 382
    .line 383
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 384
    .line 385
    .line 386
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 387
    .line 388
    .line 389
    move-result-object p1

    .line 390
    invoke-static {v2, p1}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 391
    .line 392
    .line 393
    move-result-object p1

    .line 394
    throw p1

    .line 395
    :sswitch_12
    cmp-long p1, p2, v4

    .line 396
    .line 397
    if-ltz p1, :cond_e

    .line 398
    .line 399
    const-wide/16 v0, 0x2

    .line 400
    .line 401
    cmp-long p1, p2, v0

    .line 402
    .line 403
    if-gtz p1, :cond_e

    .line 404
    .line 405
    goto/16 :goto_0

    .line 406
    .line 407
    :cond_e
    new-instance p1, Ljava/lang/StringBuilder;

    .line 408
    .line 409
    const-string v0, "DocTypeReadVersion "

    .line 410
    .line 411
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 412
    .line 413
    .line 414
    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 415
    .line 416
    .line 417
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 418
    .line 419
    .line 420
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 421
    .line 422
    .line 423
    move-result-object p1

    .line 424
    invoke-static {v2, p1}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 425
    .line 426
    .line 427
    move-result-object p1

    .line 428
    throw p1

    .line 429
    :sswitch_13
    const-wide/16 v0, 0x3

    .line 430
    .line 431
    cmp-long p1, p2, v0

    .line 432
    .line 433
    if-nez p1, :cond_f

    .line 434
    .line 435
    goto/16 :goto_0

    .line 436
    .line 437
    :cond_f
    new-instance p1, Ljava/lang/StringBuilder;

    .line 438
    .line 439
    const-string v0, "ContentCompAlgo "

    .line 440
    .line 441
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 442
    .line 443
    .line 444
    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 445
    .line 446
    .line 447
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 448
    .line 449
    .line 450
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 451
    .line 452
    .line 453
    move-result-object p1

    .line 454
    invoke-static {v2, p1}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 455
    .line 456
    .line 457
    move-result-object p1

    .line 458
    throw p1

    .line 459
    :sswitch_14
    invoke-virtual {v0, p1}, LN0/d;->f(I)V

    .line 460
    .line 461
    .line 462
    iget-object p1, v0, LN0/d;->w:LN0/c;

    .line 463
    .line 464
    long-to-int p3, p2

    .line 465
    iput p3, p1, LN0/c;->g:I

    .line 466
    .line 467
    goto/16 :goto_0

    .line 468
    .line 469
    :sswitch_15
    iput-boolean v8, v0, LN0/d;->S:Z

    .line 470
    .line 471
    goto/16 :goto_0

    .line 472
    .line 473
    :sswitch_16
    iget-boolean v1, v0, LN0/d;->G:Z

    .line 474
    .line 475
    if-nez v1, :cond_14

    .line 476
    .line 477
    invoke-virtual {v0, p1}, LN0/d;->b(I)V

    .line 478
    .line 479
    .line 480
    iget-object p1, v0, LN0/d;->F:LB/l;

    .line 481
    .line 482
    invoke-virtual {p1, p2, p3}, LB/l;->c(J)V

    .line 483
    .line 484
    .line 485
    iput-boolean v8, v0, LN0/d;->G:Z

    .line 486
    .line 487
    goto/16 :goto_0

    .line 488
    .line 489
    :sswitch_17
    long-to-int p1, p2

    .line 490
    iput p1, v0, LN0/d;->R:I

    .line 491
    .line 492
    goto/16 :goto_0

    .line 493
    .line 494
    :sswitch_18
    invoke-virtual {v0, p2, p3}, LN0/d;->n(J)J

    .line 495
    .line 496
    .line 497
    move-result-wide p1

    .line 498
    iput-wide p1, v0, LN0/d;->D:J

    .line 499
    .line 500
    goto/16 :goto_0

    .line 501
    .line 502
    :sswitch_19
    invoke-virtual {v0, p1}, LN0/d;->f(I)V

    .line 503
    .line 504
    .line 505
    iget-object p1, v0, LN0/d;->w:LN0/c;

    .line 506
    .line 507
    long-to-int p3, p2

    .line 508
    iput p3, p1, LN0/c;->c:I

    .line 509
    .line 510
    goto :goto_0

    .line 511
    :sswitch_1a
    invoke-virtual {v0, p1}, LN0/d;->f(I)V

    .line 512
    .line 513
    .line 514
    iget-object p1, v0, LN0/d;->w:LN0/c;

    .line 515
    .line 516
    long-to-int p3, p2

    .line 517
    iput p3, p1, LN0/c;->n:I

    .line 518
    .line 519
    goto :goto_0

    .line 520
    :sswitch_1b
    invoke-virtual {v0, p1}, LN0/d;->b(I)V

    .line 521
    .line 522
    .line 523
    iget-object p1, v0, LN0/d;->E:LB/l;

    .line 524
    .line 525
    invoke-virtual {v0, p2, p3}, LN0/d;->n(J)J

    .line 526
    .line 527
    .line 528
    move-result-wide p2

    .line 529
    invoke-virtual {p1, p2, p3}, LB/l;->c(J)V

    .line 530
    .line 531
    .line 532
    goto :goto_0

    .line 533
    :sswitch_1c
    invoke-virtual {v0, p1}, LN0/d;->f(I)V

    .line 534
    .line 535
    .line 536
    iget-object p1, v0, LN0/d;->w:LN0/c;

    .line 537
    .line 538
    long-to-int p3, p2

    .line 539
    iput p3, p1, LN0/c;->m:I

    .line 540
    .line 541
    goto :goto_0

    .line 542
    :sswitch_1d
    invoke-virtual {v0, p1}, LN0/d;->f(I)V

    .line 543
    .line 544
    .line 545
    iget-object p1, v0, LN0/d;->w:LN0/c;

    .line 546
    .line 547
    long-to-int p3, p2

    .line 548
    iput p3, p1, LN0/c;->P:I

    .line 549
    .line 550
    goto :goto_0

    .line 551
    :sswitch_1e
    invoke-virtual {v0, p2, p3}, LN0/d;->n(J)J

    .line 552
    .line 553
    .line 554
    move-result-wide p1

    .line 555
    iput-wide p1, v0, LN0/d;->K:J

    .line 556
    .line 557
    goto :goto_0

    .line 558
    :sswitch_1f
    invoke-virtual {v0, p1}, LN0/d;->f(I)V

    .line 559
    .line 560
    .line 561
    iget-object p1, v0, LN0/d;->w:LN0/c;

    .line 562
    .line 563
    cmp-long v0, p2, v4

    .line 564
    .line 565
    if-nez v0, :cond_10

    .line 566
    .line 567
    const/4 v1, 0x1

    .line 568
    :cond_10
    iput-boolean v1, p1, LN0/c;->W:Z

    .line 569
    .line 570
    goto :goto_0

    .line 571
    :sswitch_20
    invoke-virtual {v0, p1}, LN0/d;->f(I)V

    .line 572
    .line 573
    .line 574
    iget-object p1, v0, LN0/d;->w:LN0/c;

    .line 575
    .line 576
    long-to-int p3, p2

    .line 577
    iput p3, p1, LN0/c;->d:I

    .line 578
    .line 579
    goto :goto_0

    .line 580
    :cond_11
    cmp-long p1, p2, v4

    .line 581
    .line 582
    if-nez p1, :cond_12

    .line 583
    .line 584
    goto :goto_0

    .line 585
    :cond_12
    new-instance p1, Ljava/lang/StringBuilder;

    .line 586
    .line 587
    const-string v0, "ContentEncodingScope "

    .line 588
    .line 589
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 590
    .line 591
    .line 592
    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 593
    .line 594
    .line 595
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 596
    .line 597
    .line 598
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 599
    .line 600
    .line 601
    move-result-object p1

    .line 602
    invoke-static {v2, p1}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 603
    .line 604
    .line 605
    move-result-object p1

    .line 606
    throw p1

    .line 607
    :cond_13
    const-wide/16 v0, 0x0

    .line 608
    .line 609
    cmp-long p1, p2, v0

    .line 610
    .line 611
    if-nez p1, :cond_15

    .line 612
    .line 613
    :cond_14
    :goto_0
    return-void

    .line 614
    :cond_15
    new-instance p1, Ljava/lang/StringBuilder;

    .line 615
    .line 616
    const-string v0, "ContentEncodingOrder "

    .line 617
    .line 618
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 619
    .line 620
    .line 621
    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 622
    .line 623
    .line 624
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 625
    .line 626
    .line 627
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 628
    .line 629
    .line 630
    move-result-object p1

    .line 631
    invoke-static {v2, p1}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 632
    .line 633
    .line 634
    move-result-object p1

    .line 635
    throw p1

    .line 636
    nop

    .line 637
    :sswitch_data_0
    .sparse-switch
        0x83 -> :sswitch_20
        0x88 -> :sswitch_1f
        0x9b -> :sswitch_1e
        0x9f -> :sswitch_1d
        0xb0 -> :sswitch_1c
        0xb3 -> :sswitch_1b
        0xba -> :sswitch_1a
        0xd7 -> :sswitch_19
        0xe7 -> :sswitch_18
        0xee -> :sswitch_17
        0xf1 -> :sswitch_16
        0xfb -> :sswitch_15
        0x41e7 -> :sswitch_14
        0x4254 -> :sswitch_13
        0x4285 -> :sswitch_12
        0x42f7 -> :sswitch_11
        0x47e1 -> :sswitch_10
        0x47e8 -> :sswitch_f
        0x53ac -> :sswitch_e
        0x53b8 -> :sswitch_d
        0x54b0 -> :sswitch_c
        0x54b2 -> :sswitch_b
        0x54ba -> :sswitch_a
        0x55aa -> :sswitch_9
        0x55b2 -> :sswitch_8
        0x55ee -> :sswitch_7
        0x56aa -> :sswitch_6
        0x56bb -> :sswitch_5
        0x6264 -> :sswitch_4
        0x75a2 -> :sswitch_3
        0x7671 -> :sswitch_2
        0x23e383 -> :sswitch_1
        0x2ad7b1 -> :sswitch_0
    .end sparse-switch

    .line 638
    .line 639
    .line 640
    .line 641
    .line 642
    .line 643
    .line 644
    .line 645
    .line 646
    .line 647
    .line 648
    .line 649
    .line 650
    .line 651
    .line 652
    .line 653
    .line 654
    .line 655
    .line 656
    .line 657
    .line 658
    .line 659
    .line 660
    .line 661
    .line 662
    .line 663
    .line 664
    .line 665
    .line 666
    .line 667
    .line 668
    .line 669
    .line 670
    .line 671
    .line 672
    .line 673
    .line 674
    .line 675
    .line 676
    .line 677
    .line 678
    .line 679
    .line 680
    .line 681
    .line 682
    .line 683
    .line 684
    .line 685
    .line 686
    .line 687
    .line 688
    .line 689
    .line 690
    .line 691
    .line 692
    .line 693
    .line 694
    .line 695
    .line 696
    .line 697
    .line 698
    .line 699
    .line 700
    .line 701
    .line 702
    .line 703
    .line 704
    .line 705
    .line 706
    .line 707
    .line 708
    .line 709
    .line 710
    .line 711
    .line 712
    .line 713
    .line 714
    .line 715
    .line 716
    .line 717
    .line 718
    .line 719
    .line 720
    .line 721
    .line 722
    .line 723
    .line 724
    .line 725
    .line 726
    .line 727
    .line 728
    .line 729
    .line 730
    .line 731
    .line 732
    .line 733
    .line 734
    .line 735
    .line 736
    .line 737
    .line 738
    .line 739
    .line 740
    .line 741
    .line 742
    .line 743
    .line 744
    .line 745
    .line 746
    .line 747
    .line 748
    .line 749
    .line 750
    .line 751
    .line 752
    .line 753
    .line 754
    .line 755
    .line 756
    .line 757
    .line 758
    .line 759
    .line 760
    .line 761
    .line 762
    .line 763
    .line 764
    .line 765
    .line 766
    .line 767
    .line 768
    .line 769
    .line 770
    .line 771
    :pswitch_data_0
    .packed-switch 0x55b9
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public varargs G([Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 1
    const/4 v0, 0x1

    .line 2
    array-length v1, p1

    .line 3
    const-string v2, ""

    .line 4
    .line 5
    const/4 v3, 0x0

    .line 6
    const/4 v4, 0x0

    .line 7
    :goto_0
    if-ge v4, v1, :cond_2

    .line 8
    .line 9
    aget-object v5, p1, v4

    .line 10
    .line 11
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    .line 12
    .line 13
    .line 14
    move-result v6

    .line 15
    if-lez v6, :cond_1

    .line 16
    .line 17
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 18
    .line 19
    .line 20
    move-result v6

    .line 21
    if-eqz v6, :cond_0

    .line 22
    .line 23
    move-object v2, v5

    .line 24
    goto :goto_1

    .line 25
    :cond_0
    const/4 v6, 0x2

    .line 26
    new-array v6, v6, [Ljava/lang/Object;

    .line 27
    .line 28
    aput-object v2, v6, v3

    .line 29
    .line 30
    aput-object v5, v6, v0

    .line 31
    .line 32
    iget-object v2, p0, LE/d;->h:Ljava/lang/Object;

    .line 33
    .line 34
    check-cast v2, Landroid/content/res/Resources;

    .line 35
    .line 36
    const v5, 0x7f110047

    .line 37
    .line 38
    .line 39
    invoke-virtual {v2, v5, v6}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v2

    .line 43
    :cond_1
    :goto_1
    add-int/2addr v4, v0

    .line 44
    goto :goto_0

    .line 45
    :cond_2
    return-object v2
.end method

.method public H()V
    .locals 2

    .line 1
    iget-object v0, p0, LE/d;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, LR/h;

    .line 4
    .line 5
    iget-object v0, v0, LR/h;->i:LR/s;

    .line 6
    .line 7
    iget-object v1, v0, LR/s;->r:LR/h;

    .line 8
    .line 9
    if-nez v1, :cond_0

    .line 10
    .line 11
    goto :goto_1

    .line 12
    :cond_0
    const/4 v1, 0x0

    .line 13
    iput-boolean v1, v0, LR/s;->y:Z

    .line 14
    .line 15
    iput-boolean v1, v0, LR/s;->z:Z

    .line 16
    .line 17
    iget-object v1, v0, LR/s;->E:LR/u;

    .line 18
    .line 19
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 20
    .line 21
    .line 22
    iget-object v0, v0, LR/s;->c:LM/v;

    .line 23
    .line 24
    invoke-virtual {v0}, LM/v;->h()Ljava/util/List;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 33
    .line 34
    .line 35
    move-result v1

    .line 36
    if-eqz v1, :cond_2

    .line 37
    .line 38
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object v1

    .line 42
    if-nez v1, :cond_1

    .line 43
    .line 44
    goto :goto_0

    .line 45
    :cond_1
    new-instance v0, Ljava/lang/ClassCastException;

    .line 46
    .line 47
    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    .line 48
    .line 49
    .line 50
    throw v0

    .line 51
    :cond_2
    :goto_1
    return-void
.end method

.method public I(Ljava/lang/Exception;)V
    .locals 4

    .line 1
    const-string v0, "MediaCodecAudioRenderer"

    .line 2
    .line 3
    const-string v1, "Audio sink error"

    .line 4
    .line 5
    invoke-static {v0, v1, p1}, LY/l;->o(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, LE/d;->h:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast v0, Lf0/C;

    .line 11
    .line 12
    iget-object v0, v0, Lf0/C;->K0:Lf0/i;

    .line 13
    .line 14
    iget-object v1, v0, Lf0/i;->b:Landroid/os/Handler;

    .line 15
    .line 16
    if-eqz v1, :cond_0

    .line 17
    .line 18
    new-instance v2, Lf0/g;

    .line 19
    .line 20
    const/4 v3, 0x4

    .line 21
    invoke-direct {v2, v0, p1, v3}, Lf0/g;-><init>(Lf0/i;Ljava/lang/Object;I)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 25
    .line 26
    .line 27
    :cond_0
    return-void
.end method

.method public J(Lg0/d;)V
    .locals 0

    .line 1
    return-void
.end method

.method public K(Ljava/lang/String;)Z
    .locals 0

    .line 1
    const/4 p1, 0x0

    .line 2
    return p1
.end method

.method public L(IJJ)V
    .locals 8

    .line 1
    iget-object v0, p0, LE/d;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, LN0/d;

    .line 4
    .line 5
    iget-object v1, v0, LN0/d;->d0:Lv0/p;

    .line 6
    .line 7
    invoke-static {v1}, LY/l;->j(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    const/16 v1, 0xa0

    .line 11
    .line 12
    const-wide/16 v2, 0x0

    .line 13
    .line 14
    const/4 v4, 0x0

    .line 15
    if-eq p1, v1, :cond_b

    .line 16
    .line 17
    const/16 v1, 0xae

    .line 18
    .line 19
    const/4 v5, -0x1

    .line 20
    const/4 v6, 0x0

    .line 21
    const/4 v7, 0x1

    .line 22
    if-eq p1, v1, :cond_a

    .line 23
    .line 24
    const/16 v1, 0xbb

    .line 25
    .line 26
    if-eq p1, v1, :cond_9

    .line 27
    .line 28
    const/16 v1, 0x4dbb

    .line 29
    .line 30
    const-wide/16 v2, -0x1

    .line 31
    .line 32
    if-eq p1, v1, :cond_8

    .line 33
    .line 34
    const/16 v1, 0x5035

    .line 35
    .line 36
    if-eq p1, v1, :cond_7

    .line 37
    .line 38
    const/16 v1, 0x55d0

    .line 39
    .line 40
    if-eq p1, v1, :cond_6

    .line 41
    .line 42
    const v1, 0x18538067

    .line 43
    .line 44
    .line 45
    if-eq p1, v1, :cond_3

    .line 46
    .line 47
    const p2, 0x1c53bb6b

    .line 48
    .line 49
    .line 50
    if-eq p1, p2, :cond_2

    .line 51
    .line 52
    const p2, 0x1f43b675

    .line 53
    .line 54
    .line 55
    if-eq p1, p2, :cond_0

    .line 56
    .line 57
    goto/16 :goto_1

    .line 58
    .line 59
    :cond_0
    iget-boolean p1, v0, LN0/d;->x:Z

    .line 60
    .line 61
    if-nez p1, :cond_c

    .line 62
    .line 63
    iget-boolean p1, v0, LN0/d;->d:Z

    .line 64
    .line 65
    if-eqz p1, :cond_1

    .line 66
    .line 67
    iget-wide p1, v0, LN0/d;->B:J

    .line 68
    .line 69
    cmp-long p3, p1, v2

    .line 70
    .line 71
    if-eqz p3, :cond_1

    .line 72
    .line 73
    iput-boolean v7, v0, LN0/d;->A:Z

    .line 74
    .line 75
    goto/16 :goto_1

    .line 76
    .line 77
    :cond_1
    iget-object p1, v0, LN0/d;->d0:Lv0/p;

    .line 78
    .line 79
    new-instance p2, Lv0/r;

    .line 80
    .line 81
    iget-wide p3, v0, LN0/d;->v:J

    .line 82
    .line 83
    invoke-direct {p2, p3, p4}, Lv0/r;-><init>(J)V

    .line 84
    .line 85
    .line 86
    invoke-interface {p1, p2}, Lv0/p;->v(Lv0/z;)V

    .line 87
    .line 88
    .line 89
    iput-boolean v7, v0, LN0/d;->x:Z

    .line 90
    .line 91
    goto/16 :goto_1

    .line 92
    .line 93
    :cond_2
    new-instance p1, LB/l;

    .line 94
    .line 95
    const/4 p2, 0x3

    .line 96
    const/4 p3, 0x0

    .line 97
    invoke-direct {p1, p2, p3}, LB/l;-><init>(IB)V

    .line 98
    .line 99
    .line 100
    iput-object p1, v0, LN0/d;->E:LB/l;

    .line 101
    .line 102
    new-instance p1, LB/l;

    .line 103
    .line 104
    invoke-direct {p1, p2, p3}, LB/l;-><init>(IB)V

    .line 105
    .line 106
    .line 107
    iput-object p1, v0, LN0/d;->F:LB/l;

    .line 108
    .line 109
    goto/16 :goto_1

    .line 110
    .line 111
    :cond_3
    iget-wide v4, v0, LN0/d;->s:J

    .line 112
    .line 113
    cmp-long p1, v4, v2

    .line 114
    .line 115
    if-eqz p1, :cond_5

    .line 116
    .line 117
    cmp-long p1, v4, p2

    .line 118
    .line 119
    if-nez p1, :cond_4

    .line 120
    .line 121
    goto :goto_0

    .line 122
    :cond_4
    const-string p1, "Multiple Segment elements not supported"

    .line 123
    .line 124
    invoke-static {v6, p1}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 125
    .line 126
    .line 127
    move-result-object p1

    .line 128
    throw p1

    .line 129
    :cond_5
    :goto_0
    iput-wide p2, v0, LN0/d;->s:J

    .line 130
    .line 131
    iput-wide p4, v0, LN0/d;->r:J

    .line 132
    .line 133
    goto/16 :goto_1

    .line 134
    .line 135
    :cond_6
    invoke-virtual {v0, p1}, LN0/d;->f(I)V

    .line 136
    .line 137
    .line 138
    iget-object p1, v0, LN0/d;->w:LN0/c;

    .line 139
    .line 140
    iput-boolean v7, p1, LN0/c;->y:Z

    .line 141
    .line 142
    goto :goto_1

    .line 143
    :cond_7
    invoke-virtual {v0, p1}, LN0/d;->f(I)V

    .line 144
    .line 145
    .line 146
    iget-object p1, v0, LN0/d;->w:LN0/c;

    .line 147
    .line 148
    iput-boolean v7, p1, LN0/c;->h:Z

    .line 149
    .line 150
    goto :goto_1

    .line 151
    :cond_8
    iput v5, v0, LN0/d;->y:I

    .line 152
    .line 153
    iput-wide v2, v0, LN0/d;->z:J

    .line 154
    .line 155
    goto :goto_1

    .line 156
    :cond_9
    iput-boolean v4, v0, LN0/d;->G:Z

    .line 157
    .line 158
    goto :goto_1

    .line 159
    :cond_a
    new-instance p1, LN0/c;

    .line 160
    .line 161
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 162
    .line 163
    .line 164
    iput v5, p1, LN0/c;->m:I

    .line 165
    .line 166
    iput v5, p1, LN0/c;->n:I

    .line 167
    .line 168
    iput v5, p1, LN0/c;->o:I

    .line 169
    .line 170
    iput v5, p1, LN0/c;->p:I

    .line 171
    .line 172
    iput v5, p1, LN0/c;->q:I

    .line 173
    .line 174
    iput v4, p1, LN0/c;->r:I

    .line 175
    .line 176
    iput v5, p1, LN0/c;->s:I

    .line 177
    .line 178
    const/4 p2, 0x0

    .line 179
    iput p2, p1, LN0/c;->t:F

    .line 180
    .line 181
    iput p2, p1, LN0/c;->u:F

    .line 182
    .line 183
    iput p2, p1, LN0/c;->v:F

    .line 184
    .line 185
    iput-object v6, p1, LN0/c;->w:[B

    .line 186
    .line 187
    iput v5, p1, LN0/c;->x:I

    .line 188
    .line 189
    iput-boolean v4, p1, LN0/c;->y:Z

    .line 190
    .line 191
    iput v5, p1, LN0/c;->z:I

    .line 192
    .line 193
    iput v5, p1, LN0/c;->A:I

    .line 194
    .line 195
    iput v5, p1, LN0/c;->B:I

    .line 196
    .line 197
    const/16 p2, 0x3e8

    .line 198
    .line 199
    iput p2, p1, LN0/c;->C:I

    .line 200
    .line 201
    const/16 p2, 0xc8

    .line 202
    .line 203
    iput p2, p1, LN0/c;->D:I

    .line 204
    .line 205
    const/high16 p2, -0x40800000    # -1.0f

    .line 206
    .line 207
    iput p2, p1, LN0/c;->E:F

    .line 208
    .line 209
    iput p2, p1, LN0/c;->F:F

    .line 210
    .line 211
    iput p2, p1, LN0/c;->G:F

    .line 212
    .line 213
    iput p2, p1, LN0/c;->H:F

    .line 214
    .line 215
    iput p2, p1, LN0/c;->I:F

    .line 216
    .line 217
    iput p2, p1, LN0/c;->J:F

    .line 218
    .line 219
    iput p2, p1, LN0/c;->K:F

    .line 220
    .line 221
    iput p2, p1, LN0/c;->L:F

    .line 222
    .line 223
    iput p2, p1, LN0/c;->M:F

    .line 224
    .line 225
    iput p2, p1, LN0/c;->N:F

    .line 226
    .line 227
    iput v7, p1, LN0/c;->P:I

    .line 228
    .line 229
    iput v5, p1, LN0/c;->Q:I

    .line 230
    .line 231
    const/16 p2, 0x1f40

    .line 232
    .line 233
    iput p2, p1, LN0/c;->R:I

    .line 234
    .line 235
    iput-wide v2, p1, LN0/c;->S:J

    .line 236
    .line 237
    iput-wide v2, p1, LN0/c;->T:J

    .line 238
    .line 239
    iput-boolean v7, p1, LN0/c;->W:Z

    .line 240
    .line 241
    const-string p2, "eng"

    .line 242
    .line 243
    iput-object p2, p1, LN0/c;->X:Ljava/lang/String;

    .line 244
    .line 245
    iput-object p1, v0, LN0/d;->w:LN0/c;

    .line 246
    .line 247
    goto :goto_1

    .line 248
    :cond_b
    iput-boolean v4, v0, LN0/d;->S:Z

    .line 249
    .line 250
    iput-wide v2, v0, LN0/d;->T:J

    .line 251
    .line 252
    :cond_c
    :goto_1
    return-void
.end method

.method public a(J)I
    .locals 3

    .line 1
    const-wide/16 v0, 0x0

    .line 2
    .line 3
    cmp-long v2, p1, v0

    .line 4
    .line 5
    if-gez v2, :cond_0

    .line 6
    .line 7
    const/4 p1, 0x0

    .line 8
    goto :goto_0

    .line 9
    :cond_0
    const/4 p1, -0x1

    .line 10
    :goto_0
    return p1
.end method

.method public b(Landroid/support/v4/media/session/b;)V
    .locals 9

    .line 1
    new-instance v7, LM/a;

    .line 2
    .line 3
    const-string v0, "EmojiCompatInitializer"

    .line 4
    .line 5
    const/4 v1, 0x0

    .line 6
    invoke-direct {v7, v1, v0}, LM/a;-><init>(ILjava/lang/String;)V

    .line 7
    .line 8
    .line 9
    new-instance v8, Ljava/util/concurrent/ThreadPoolExecutor;

    .line 10
    .line 11
    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 12
    .line 13
    new-instance v6, Ljava/util/concurrent/LinkedBlockingDeque;

    .line 14
    .line 15
    invoke-direct {v6}, Ljava/util/concurrent/LinkedBlockingDeque;-><init>()V

    .line 16
    .line 17
    .line 18
    const-wide/16 v3, 0xf

    .line 19
    .line 20
    const/4 v2, 0x1

    .line 21
    move-object v0, v8

    .line 22
    invoke-direct/range {v0 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    .line 23
    .line 24
    .line 25
    const/4 v0, 0x1

    .line 26
    invoke-virtual {v8, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    .line 27
    .line 28
    .line 29
    new-instance v0, LM/m;

    .line 30
    .line 31
    const/4 v1, 0x0

    .line 32
    invoke-direct {v0, p0, p1, v8, v1}, LM/m;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {v8, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    .line 36
    .line 37
    .line 38
    return-void
.end method

.method public c()Landroid/content/ClipData;
    .locals 1

    .line 1
    iget-object v0, p0, LE/d;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/view/ContentInfo;

    .line 4
    .line 5
    invoke-static {v0}, LE/c;->c(Landroid/view/ContentInfo;)Landroid/content/ClipData;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    return-object v0
.end method

.method public d()LE/i;
    .locals 3

    .line 1
    new-instance v0, LE/i;

    .line 2
    .line 3
    new-instance v1, LE/d;

    .line 4
    .line 5
    iget-object v2, p0, LE/d;->h:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v2, Landroid/view/ContentInfo$Builder;

    .line 8
    .line 9
    invoke-static {v2}, LE/c;->k(Landroid/view/ContentInfo$Builder;)Landroid/view/ContentInfo;

    .line 10
    .line 11
    .line 12
    move-result-object v2

    .line 13
    invoke-direct {v1, v2}, LE/d;-><init>(Landroid/view/ContentInfo;)V

    .line 14
    .line 15
    .line 16
    invoke-direct {v0, v1}, LE/i;-><init>(LE/g;)V

    .line 17
    .line 18
    .line 19
    return-object v0
.end method

.method public e()I
    .locals 1

    .line 1
    iget-object v0, p0, LE/d;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/view/ContentInfo;

    .line 4
    .line 5
    invoke-static {v0}, LE/c;->b(Landroid/view/ContentInfo;)I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    return v0
.end method

.method public f()Landroid/view/ContentInfo;
    .locals 1

    .line 1
    iget-object v0, p0, LE/d;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/view/ContentInfo;

    .line 4
    .line 5
    return-object v0
.end method

.method public g(Lq2/v;)V
    .locals 3

    .line 1
    iget-object v0, p0, LE/d;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, LK1/p;

    .line 4
    .line 5
    sget-object v1, LK1/m;->o:Landroid/support/v4/media/session/b;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    invoke-virtual {v1, v0, v2, p1}, Landroid/support/v4/media/session/b;->f(LK1/m;Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 9
    .line 10
    .line 11
    move-result p1

    .line 12
    if-eqz p1, :cond_0

    .line 13
    .line 14
    invoke-static {v0}, LK1/m;->R(LK1/m;)V

    .line 15
    .line 16
    .line 17
    :cond_0
    return-void
.end method

.method public h(J)Ljava/util/List;
    .locals 3

    .line 1
    const-wide/16 v0, 0x0

    .line 2
    .line 3
    cmp-long v2, p1, v0

    .line 4
    .line 5
    if-ltz v2, :cond_0

    .line 6
    .line 7
    iget-object p1, p0, LE/d;->h:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p1, Ljava/util/List;

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    :goto_0
    return-object p1
.end method

.method public i(Landroid/os/Bundle;)V
    .locals 1

    .line 1
    iget-object v0, p0, LE/d;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/view/ContentInfo$Builder;

    .line 4
    .line 5
    invoke-static {v0, p1}, LE/c;->u(Landroid/view/ContentInfo$Builder;Landroid/os/Bundle;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public j(Landroid/net/Uri;)V
    .locals 1

    .line 1
    iget-object v0, p0, LE/d;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/view/ContentInfo$Builder;

    .line 4
    .line 5
    invoke-static {v0, p1}, LE/c;->t(Landroid/view/ContentInfo$Builder;Landroid/net/Uri;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public k()I
    .locals 1

    .line 1
    iget-object v0, p0, LE/d;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/view/ContentInfo;

    .line 4
    .line 5
    invoke-static {v0}, LE/c;->w(Landroid/view/ContentInfo;)I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    return v0
.end method

.method public l(I)J
    .locals 2

    .line 1
    if-nez p1, :cond_0

    .line 2
    .line 3
    const/4 p1, 0x1

    .line 4
    goto :goto_0

    .line 5
    :cond_0
    const/4 p1, 0x0

    .line 6
    :goto_0
    invoke-static {p1}, LY/l;->d(Z)V

    .line 7
    .line 8
    .line 9
    const-wide/16 v0, 0x0

    .line 10
    .line 11
    return-wide v0
.end method

.method public m(Lu2/j;Ljava/io/IOException;)V
    .locals 2

    .line 1
    iget-object p1, p0, LE/d;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p1, LK1/p;

    .line 4
    .line 5
    new-instance v0, LK1/c;

    .line 6
    .line 7
    invoke-direct {v0, p2}, LK1/c;-><init>(Ljava/lang/Throwable;)V

    .line 8
    .line 9
    .line 10
    sget-object p2, LK1/m;->o:Landroid/support/v4/media/session/b;

    .line 11
    .line 12
    const/4 v1, 0x0

    .line 13
    invoke-virtual {p2, p1, v1, v0}, Landroid/support/v4/media/session/b;->f(LK1/m;Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    move-result p2

    .line 17
    if-eqz p2, :cond_0

    .line 18
    .line 19
    invoke-static {p1}, LK1/m;->R(LK1/m;)V

    .line 20
    .line 21
    .line 22
    :cond_0
    return-void
.end method

.method public n(ILjava/io/Serializable;)V
    .locals 3

    .line 1
    packed-switch p1, :pswitch_data_0

    .line 2
    .line 3
    .line 4
    :pswitch_0
    const-string v0, ""

    .line 5
    .line 6
    goto :goto_0

    .line 7
    :pswitch_1
    const-string v0, "RESULT_DELETE_SKIP_FILE_SUCCESS"

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :pswitch_2
    const-string v0, "RESULT_INSTALL_SKIP_FILE_SUCCESS"

    .line 11
    .line 12
    goto :goto_0

    .line 13
    :pswitch_3
    const-string v0, "RESULT_PARSE_EXCEPTION"

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :pswitch_4
    const-string v0, "RESULT_IO_EXCEPTION"

    .line 17
    .line 18
    goto :goto_0

    .line 19
    :pswitch_5
    const-string v0, "RESULT_BASELINE_PROFILE_NOT_FOUND"

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :pswitch_6
    const-string v0, "RESULT_DESIRED_FORMAT_UNSUPPORTED"

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :pswitch_7
    const-string v0, "RESULT_NOT_WRITABLE"

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :pswitch_8
    const-string v0, "RESULT_UNSUPPORTED_ART_VERSION"

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :pswitch_9
    const-string v0, "RESULT_ALREADY_INSTALLED"

    .line 32
    .line 33
    goto :goto_0

    .line 34
    :pswitch_a
    const-string v0, "RESULT_INSTALL_SUCCESS"

    .line 35
    .line 36
    :goto_0
    const/4 v1, 0x6

    .line 37
    const-string v2, "ProfileInstaller"

    .line 38
    .line 39
    if-eq p1, v1, :cond_0

    .line 40
    .line 41
    const/4 v1, 0x7

    .line 42
    if-eq p1, v1, :cond_0

    .line 43
    .line 44
    const/16 v1, 0x8

    .line 45
    .line 46
    if-eq p1, v1, :cond_0

    .line 47
    .line 48
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    .line 50
    .line 51
    goto :goto_1

    .line 52
    :cond_0
    check-cast p2, Ljava/lang/Throwable;

    .line 53
    .line 54
    invoke-static {v2, v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 55
    .line 56
    .line 57
    :goto_1
    iget-object p2, p0, LE/d;->h:Ljava/lang/Object;

    .line 58
    .line 59
    check-cast p2, Landroidx/profileinstaller/ProfileInstallReceiver;

    .line 60
    .line 61
    invoke-virtual {p2, p1}, Landroid/content/BroadcastReceiver;->setResultCode(I)V

    .line 62
    .line 63
    .line 64
    return-void

    .line 65
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public o(I)V
    .locals 1

    .line 1
    iget-object v0, p0, LE/d;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/view/ContentInfo$Builder;

    .line 4
    .line 5
    invoke-static {v0, p1}, LE/c;->s(Landroid/view/ContentInfo$Builder;I)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public p()V
    .locals 2

    .line 1
    const-string v0, "ProfileInstaller"

    .line 2
    .line 3
    const-string v1, "DIAGNOSTIC_PROFILE_IS_COMPRESSED"

    .line 4
    .line 5
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public q()I
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    return v0
.end method

.method public r(Lg0/d;)V
    .locals 0

    .line 1
    return-void
.end method

.method public s(IZ)V
    .locals 1

    .line 1
    iget-object v0, p0, LE/d;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, LV/l;

    .line 4
    .line 5
    if-eqz p2, :cond_0

    .line 6
    .line 7
    invoke-virtual {v0, p1}, LV/l;->a(I)V

    .line 8
    .line 9
    .line 10
    goto :goto_0

    .line 11
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    .line 13
    .line 14
    :goto_0
    return-void
.end method

.method public t(IILv0/k;)V
    .locals 19

    .line 1
    move/from16 v0, p1

    .line 2
    .line 3
    move/from16 v1, p2

    .line 4
    .line 5
    move-object/from16 v2, p3

    .line 6
    .line 7
    move-object/from16 v3, p0

    .line 8
    .line 9
    iget-object v4, v3, LE/d;->h:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v4, LN0/d;

    .line 12
    .line 13
    iget-object v5, v4, LN0/d;->c:Landroid/util/SparseArray;

    .line 14
    .line 15
    const/4 v6, 0x4

    .line 16
    const/4 v7, 0x2

    .line 17
    const/4 v12, 0x0

    .line 18
    const/4 v13, 0x1

    .line 19
    const/16 v8, 0xa1

    .line 20
    .line 21
    const/16 v9, 0xa3

    .line 22
    .line 23
    const/4 v10, 0x0

    .line 24
    if-eq v0, v8, :cond_b

    .line 25
    .line 26
    if-eq v0, v9, :cond_b

    .line 27
    .line 28
    const/16 v8, 0xa5

    .line 29
    .line 30
    if-eq v0, v8, :cond_8

    .line 31
    .line 32
    const/16 v5, 0x41ed

    .line 33
    .line 34
    if-eq v0, v5, :cond_5

    .line 35
    .line 36
    const/16 v5, 0x4255

    .line 37
    .line 38
    if-eq v0, v5, :cond_4

    .line 39
    .line 40
    const/16 v5, 0x47e2

    .line 41
    .line 42
    if-eq v0, v5, :cond_3

    .line 43
    .line 44
    const/16 v5, 0x53ab

    .line 45
    .line 46
    if-eq v0, v5, :cond_2

    .line 47
    .line 48
    const/16 v5, 0x63a2

    .line 49
    .line 50
    if-eq v0, v5, :cond_1

    .line 51
    .line 52
    const/16 v5, 0x7672

    .line 53
    .line 54
    if-ne v0, v5, :cond_0

    .line 55
    .line 56
    invoke-virtual {v4, v0}, LN0/d;->f(I)V

    .line 57
    .line 58
    .line 59
    iget-object v0, v4, LN0/d;->w:LN0/c;

    .line 60
    .line 61
    new-array v4, v1, [B

    .line 62
    .line 63
    iput-object v4, v0, LN0/c;->w:[B

    .line 64
    .line 65
    invoke-virtual {v2, v4, v12, v1, v12}, Lv0/k;->c([BIIZ)Z

    .line 66
    .line 67
    .line 68
    goto/16 :goto_12

    .line 69
    .line 70
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    .line 71
    .line 72
    const-string v2, "Unexpected id: "

    .line 73
    .line 74
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 75
    .line 76
    .line 77
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 78
    .line 79
    .line 80
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 81
    .line 82
    .line 83
    move-result-object v0

    .line 84
    invoke-static {v10, v0}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 85
    .line 86
    .line 87
    move-result-object v0

    .line 88
    throw v0

    .line 89
    :cond_1
    invoke-virtual {v4, v0}, LN0/d;->f(I)V

    .line 90
    .line 91
    .line 92
    iget-object v0, v4, LN0/d;->w:LN0/c;

    .line 93
    .line 94
    new-array v4, v1, [B

    .line 95
    .line 96
    iput-object v4, v0, LN0/c;->k:[B

    .line 97
    .line 98
    invoke-virtual {v2, v4, v12, v1, v12}, Lv0/k;->c([BIIZ)Z

    .line 99
    .line 100
    .line 101
    goto/16 :goto_12

    .line 102
    .line 103
    :cond_2
    iget-object v0, v4, LN0/d;->k:LY/q;

    .line 104
    .line 105
    iget-object v5, v0, LY/q;->a:[B

    .line 106
    .line 107
    invoke-static {v5, v12}, Ljava/util/Arrays;->fill([BB)V

    .line 108
    .line 109
    .line 110
    iget-object v5, v0, LY/q;->a:[B

    .line 111
    .line 112
    rsub-int/lit8 v6, v1, 0x4

    .line 113
    .line 114
    invoke-virtual {v2, v5, v6, v1, v12}, Lv0/k;->c([BIIZ)Z

    .line 115
    .line 116
    .line 117
    invoke-virtual {v0, v12}, LY/q;->G(I)V

    .line 118
    .line 119
    .line 120
    invoke-virtual {v0}, LY/q;->w()J

    .line 121
    .line 122
    .line 123
    move-result-wide v0

    .line 124
    long-to-int v1, v0

    .line 125
    iput v1, v4, LN0/d;->y:I

    .line 126
    .line 127
    goto/16 :goto_12

    .line 128
    .line 129
    :cond_3
    new-array v5, v1, [B

    .line 130
    .line 131
    invoke-virtual {v2, v5, v12, v1, v12}, Lv0/k;->c([BIIZ)Z

    .line 132
    .line 133
    .line 134
    invoke-virtual {v4, v0}, LN0/d;->f(I)V

    .line 135
    .line 136
    .line 137
    iget-object v0, v4, LN0/d;->w:LN0/c;

    .line 138
    .line 139
    new-instance v1, Lv0/E;

    .line 140
    .line 141
    invoke-direct {v1, v13, v12, v12, v5}, Lv0/E;-><init>(III[B)V

    .line 142
    .line 143
    .line 144
    iput-object v1, v0, LN0/c;->j:Lv0/E;

    .line 145
    .line 146
    goto/16 :goto_12

    .line 147
    .line 148
    :cond_4
    invoke-virtual {v4, v0}, LN0/d;->f(I)V

    .line 149
    .line 150
    .line 151
    iget-object v0, v4, LN0/d;->w:LN0/c;

    .line 152
    .line 153
    new-array v4, v1, [B

    .line 154
    .line 155
    iput-object v4, v0, LN0/c;->i:[B

    .line 156
    .line 157
    invoke-virtual {v2, v4, v12, v1, v12}, Lv0/k;->c([BIIZ)Z

    .line 158
    .line 159
    .line 160
    goto/16 :goto_12

    .line 161
    .line 162
    :cond_5
    invoke-virtual {v4, v0}, LN0/d;->f(I)V

    .line 163
    .line 164
    .line 165
    iget-object v0, v4, LN0/d;->w:LN0/c;

    .line 166
    .line 167
    iget v4, v0, LN0/c;->g:I

    .line 168
    .line 169
    const v5, 0x64767643

    .line 170
    .line 171
    .line 172
    if-eq v4, v5, :cond_7

    .line 173
    .line 174
    const v5, 0x64766343

    .line 175
    .line 176
    .line 177
    if-ne v4, v5, :cond_6

    .line 178
    .line 179
    goto :goto_0

    .line 180
    :cond_6
    invoke-virtual {v2, v1}, Lv0/k;->b(I)V

    .line 181
    .line 182
    .line 183
    goto/16 :goto_12

    .line 184
    .line 185
    :cond_7
    :goto_0
    new-array v4, v1, [B

    .line 186
    .line 187
    iput-object v4, v0, LN0/c;->O:[B

    .line 188
    .line 189
    invoke-virtual {v2, v4, v12, v1, v12}, Lv0/k;->c([BIIZ)Z

    .line 190
    .line 191
    .line 192
    goto/16 :goto_12

    .line 193
    .line 194
    :cond_8
    iget v0, v4, LN0/d;->I:I

    .line 195
    .line 196
    if-eq v0, v7, :cond_9

    .line 197
    .line 198
    goto/16 :goto_12

    .line 199
    .line 200
    :cond_9
    iget v0, v4, LN0/d;->O:I

    .line 201
    .line 202
    invoke-virtual {v5, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 203
    .line 204
    .line 205
    move-result-object v0

    .line 206
    check-cast v0, LN0/c;

    .line 207
    .line 208
    iget v5, v4, LN0/d;->R:I

    .line 209
    .line 210
    if-ne v5, v6, :cond_a

    .line 211
    .line 212
    const-string v5, "V_VP9"

    .line 213
    .line 214
    iget-object v0, v0, LN0/c;->b:Ljava/lang/String;

    .line 215
    .line 216
    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 217
    .line 218
    .line 219
    move-result v0

    .line 220
    if-eqz v0, :cond_a

    .line 221
    .line 222
    iget-object v0, v4, LN0/d;->p:LY/q;

    .line 223
    .line 224
    invoke-virtual {v0, v1}, LY/q;->D(I)V

    .line 225
    .line 226
    .line 227
    iget-object v0, v0, LY/q;->a:[B

    .line 228
    .line 229
    invoke-virtual {v2, v0, v12, v1, v12}, Lv0/k;->c([BIIZ)Z

    .line 230
    .line 231
    .line 232
    goto/16 :goto_12

    .line 233
    .line 234
    :cond_a
    invoke-virtual {v2, v1}, Lv0/k;->b(I)V

    .line 235
    .line 236
    .line 237
    goto/16 :goto_12

    .line 238
    .line 239
    :cond_b
    iget v8, v4, LN0/d;->I:I

    .line 240
    .line 241
    const/16 v11, 0x8

    .line 242
    .line 243
    iget-object v14, v4, LN0/d;->i:LY/q;

    .line 244
    .line 245
    if-nez v8, :cond_c

    .line 246
    .line 247
    iget-object v8, v4, LN0/d;->b:LN0/e;

    .line 248
    .line 249
    invoke-virtual {v8, v2, v12, v13, v11}, LN0/e;->c(Lv0/k;ZZI)J

    .line 250
    .line 251
    .line 252
    move-result-wide v9

    .line 253
    long-to-int v10, v9

    .line 254
    iput v10, v4, LN0/d;->O:I

    .line 255
    .line 256
    iget v8, v8, LN0/e;->c:I

    .line 257
    .line 258
    iput v8, v4, LN0/d;->P:I

    .line 259
    .line 260
    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    .line 261
    .line 262
    .line 263
    .line 264
    .line 265
    iput-wide v8, v4, LN0/d;->K:J

    .line 266
    .line 267
    iput v13, v4, LN0/d;->I:I

    .line 268
    .line 269
    invoke-virtual {v14, v12}, LY/q;->D(I)V

    .line 270
    .line 271
    .line 272
    :cond_c
    iget v8, v4, LN0/d;->O:I

    .line 273
    .line 274
    invoke-virtual {v5, v8}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 275
    .line 276
    .line 277
    move-result-object v5

    .line 278
    move-object v10, v5

    .line 279
    check-cast v10, LN0/c;

    .line 280
    .line 281
    if-nez v10, :cond_d

    .line 282
    .line 283
    iget v0, v4, LN0/d;->P:I

    .line 284
    .line 285
    sub-int v0, v1, v0

    .line 286
    .line 287
    invoke-virtual {v2, v0}, Lv0/k;->b(I)V

    .line 288
    .line 289
    .line 290
    iput v12, v4, LN0/d;->I:I

    .line 291
    .line 292
    goto/16 :goto_12

    .line 293
    .line 294
    :cond_d
    iget-object v5, v10, LN0/c;->Y:Lv0/F;

    .line 295
    .line 296
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 297
    .line 298
    .line 299
    iget v5, v4, LN0/d;->I:I

    .line 300
    .line 301
    if-ne v5, v13, :cond_22

    .line 302
    .line 303
    const/4 v5, 0x3

    .line 304
    invoke-virtual {v4, v2, v5}, LN0/d;->j(Lv0/k;I)V

    .line 305
    .line 306
    .line 307
    iget-object v8, v14, LY/q;->a:[B

    .line 308
    .line 309
    aget-byte v8, v8, v7

    .line 310
    .line 311
    and-int/lit8 v8, v8, 0x6

    .line 312
    .line 313
    shr-int/2addr v8, v13

    .line 314
    const/16 v9, 0xff

    .line 315
    .line 316
    if-nez v8, :cond_10

    .line 317
    .line 318
    iput v13, v4, LN0/d;->M:I

    .line 319
    .line 320
    iget-object v6, v4, LN0/d;->N:[I

    .line 321
    .line 322
    if-nez v6, :cond_e

    .line 323
    .line 324
    new-array v6, v13, [I

    .line 325
    .line 326
    goto :goto_1

    .line 327
    :cond_e
    array-length v8, v6

    .line 328
    if-lt v8, v13, :cond_f

    .line 329
    .line 330
    goto :goto_1

    .line 331
    :cond_f
    array-length v6, v6

    .line 332
    mul-int/lit8 v6, v6, 0x2

    .line 333
    .line 334
    invoke-static {v6, v13}, Ljava/lang/Math;->max(II)I

    .line 335
    .line 336
    .line 337
    move-result v6

    .line 338
    new-array v6, v6, [I

    .line 339
    .line 340
    :goto_1
    iput-object v6, v4, LN0/d;->N:[I

    .line 341
    .line 342
    iget v8, v4, LN0/d;->P:I

    .line 343
    .line 344
    sub-int/2addr v1, v8

    .line 345
    sub-int/2addr v1, v5

    .line 346
    aput v1, v6, v12

    .line 347
    .line 348
    :goto_2
    move-object/from16 v18, v10

    .line 349
    .line 350
    goto/16 :goto_b

    .line 351
    .line 352
    :cond_10
    invoke-virtual {v4, v2, v6}, LN0/d;->j(Lv0/k;I)V

    .line 353
    .line 354
    .line 355
    iget-object v15, v14, LY/q;->a:[B

    .line 356
    .line 357
    aget-byte v15, v15, v5

    .line 358
    .line 359
    and-int/2addr v15, v9

    .line 360
    add-int/2addr v15, v13

    .line 361
    iput v15, v4, LN0/d;->M:I

    .line 362
    .line 363
    iget-object v11, v4, LN0/d;->N:[I

    .line 364
    .line 365
    if-nez v11, :cond_11

    .line 366
    .line 367
    new-array v11, v15, [I

    .line 368
    .line 369
    goto :goto_3

    .line 370
    :cond_11
    array-length v5, v11

    .line 371
    if-lt v5, v15, :cond_12

    .line 372
    .line 373
    goto :goto_3

    .line 374
    :cond_12
    array-length v5, v11

    .line 375
    mul-int/lit8 v5, v5, 0x2

    .line 376
    .line 377
    invoke-static {v5, v15}, Ljava/lang/Math;->max(II)I

    .line 378
    .line 379
    .line 380
    move-result v5

    .line 381
    new-array v11, v5, [I

    .line 382
    .line 383
    :goto_3
    iput-object v11, v4, LN0/d;->N:[I

    .line 384
    .line 385
    if-ne v8, v7, :cond_13

    .line 386
    .line 387
    iget v5, v4, LN0/d;->P:I

    .line 388
    .line 389
    sub-int/2addr v1, v5

    .line 390
    sub-int/2addr v1, v6

    .line 391
    iget v5, v4, LN0/d;->M:I

    .line 392
    .line 393
    div-int/2addr v1, v5

    .line 394
    invoke-static {v11, v12, v5, v1}, Ljava/util/Arrays;->fill([IIII)V

    .line 395
    .line 396
    .line 397
    goto :goto_2

    .line 398
    :cond_13
    if-ne v8, v13, :cond_16

    .line 399
    .line 400
    const/4 v5, 0x0

    .line 401
    const/4 v8, 0x0

    .line 402
    :goto_4
    iget v11, v4, LN0/d;->M:I

    .line 403
    .line 404
    sub-int/2addr v11, v13

    .line 405
    if-ge v5, v11, :cond_15

    .line 406
    .line 407
    iget-object v11, v4, LN0/d;->N:[I

    .line 408
    .line 409
    aput v12, v11, v5

    .line 410
    .line 411
    :goto_5
    add-int/lit8 v11, v6, 0x1

    .line 412
    .line 413
    invoke-virtual {v4, v2, v11}, LN0/d;->j(Lv0/k;I)V

    .line 414
    .line 415
    .line 416
    iget-object v15, v14, LY/q;->a:[B

    .line 417
    .line 418
    aget-byte v6, v15, v6

    .line 419
    .line 420
    and-int/2addr v6, v9

    .line 421
    iget-object v15, v4, LN0/d;->N:[I

    .line 422
    .line 423
    aget v16, v15, v5

    .line 424
    .line 425
    add-int v16, v16, v6

    .line 426
    .line 427
    aput v16, v15, v5

    .line 428
    .line 429
    if-eq v6, v9, :cond_14

    .line 430
    .line 431
    add-int v8, v8, v16

    .line 432
    .line 433
    add-int/lit8 v5, v5, 0x1

    .line 434
    .line 435
    move v6, v11

    .line 436
    goto :goto_4

    .line 437
    :cond_14
    move v6, v11

    .line 438
    goto :goto_5

    .line 439
    :cond_15
    iget-object v5, v4, LN0/d;->N:[I

    .line 440
    .line 441
    iget v15, v4, LN0/d;->P:I

    .line 442
    .line 443
    sub-int/2addr v1, v15

    .line 444
    sub-int/2addr v1, v6

    .line 445
    sub-int/2addr v1, v8

    .line 446
    aput v1, v5, v11

    .line 447
    .line 448
    goto :goto_2

    .line 449
    :cond_16
    const/4 v5, 0x3

    .line 450
    if-ne v8, v5, :cond_21

    .line 451
    .line 452
    const/4 v5, 0x0

    .line 453
    const/4 v8, 0x0

    .line 454
    :goto_6
    iget v11, v4, LN0/d;->M:I

    .line 455
    .line 456
    sub-int/2addr v11, v13

    .line 457
    if-ge v5, v11, :cond_1e

    .line 458
    .line 459
    iget-object v11, v4, LN0/d;->N:[I

    .line 460
    .line 461
    aput v12, v11, v5

    .line 462
    .line 463
    add-int/lit8 v11, v6, 0x1

    .line 464
    .line 465
    invoke-virtual {v4, v2, v11}, LN0/d;->j(Lv0/k;I)V

    .line 466
    .line 467
    .line 468
    iget-object v15, v14, LY/q;->a:[B

    .line 469
    .line 470
    aget-byte v15, v15, v6

    .line 471
    .line 472
    if-eqz v15, :cond_1d

    .line 473
    .line 474
    const/4 v7, 0x0

    .line 475
    :goto_7
    const/16 v15, 0x8

    .line 476
    .line 477
    if-ge v7, v15, :cond_1a

    .line 478
    .line 479
    rsub-int/lit8 v15, v7, 0x7

    .line 480
    .line 481
    shl-int v15, v13, v15

    .line 482
    .line 483
    iget-object v13, v14, LY/q;->a:[B

    .line 484
    .line 485
    aget-byte v13, v13, v6

    .line 486
    .line 487
    and-int/2addr v13, v15

    .line 488
    if-eqz v13, :cond_19

    .line 489
    .line 490
    add-int v13, v11, v7

    .line 491
    .line 492
    invoke-virtual {v4, v2, v13}, LN0/d;->j(Lv0/k;I)V

    .line 493
    .line 494
    .line 495
    iget-object v12, v14, LY/q;->a:[B

    .line 496
    .line 497
    aget-byte v6, v12, v6

    .line 498
    .line 499
    and-int/2addr v6, v9

    .line 500
    not-int v12, v15

    .line 501
    and-int/2addr v6, v12

    .line 502
    move-object v12, v10

    .line 503
    int-to-long v9, v6

    .line 504
    :goto_8
    if-ge v11, v13, :cond_17

    .line 505
    .line 506
    const/16 v6, 0x8

    .line 507
    .line 508
    shl-long/2addr v9, v6

    .line 509
    iget-object v6, v14, LY/q;->a:[B

    .line 510
    .line 511
    add-int/lit8 v17, v11, 0x1

    .line 512
    .line 513
    aget-byte v6, v6, v11

    .line 514
    .line 515
    const/16 v11, 0xff

    .line 516
    .line 517
    and-int/2addr v6, v11

    .line 518
    move-object/from16 v18, v12

    .line 519
    .line 520
    int-to-long v11, v6

    .line 521
    or-long/2addr v9, v11

    .line 522
    move/from16 v11, v17

    .line 523
    .line 524
    move-object/from16 v12, v18

    .line 525
    .line 526
    goto :goto_8

    .line 527
    :cond_17
    move-object/from16 v18, v12

    .line 528
    .line 529
    if-lez v5, :cond_18

    .line 530
    .line 531
    mul-int/lit8 v7, v7, 0x7

    .line 532
    .line 533
    add-int/lit8 v7, v7, 0x6

    .line 534
    .line 535
    const-wide/16 v11, 0x1

    .line 536
    .line 537
    shl-long v6, v11, v7

    .line 538
    .line 539
    sub-long/2addr v6, v11

    .line 540
    sub-long/2addr v9, v6

    .line 541
    :cond_18
    move v6, v13

    .line 542
    goto :goto_9

    .line 543
    :cond_19
    move-object/from16 v18, v10

    .line 544
    .line 545
    add-int/lit8 v7, v7, 0x1

    .line 546
    .line 547
    const/16 v9, 0xff

    .line 548
    .line 549
    const/4 v12, 0x0

    .line 550
    const/4 v13, 0x1

    .line 551
    goto :goto_7

    .line 552
    :cond_1a
    move-object/from16 v18, v10

    .line 553
    .line 554
    const-wide/16 v9, 0x0

    .line 555
    .line 556
    move v6, v11

    .line 557
    :goto_9
    const-wide/32 v11, -0x80000000

    .line 558
    .line 559
    .line 560
    cmp-long v7, v9, v11

    .line 561
    .line 562
    if-ltz v7, :cond_1c

    .line 563
    .line 564
    const-wide/32 v11, 0x7fffffff

    .line 565
    .line 566
    .line 567
    cmp-long v7, v9, v11

    .line 568
    .line 569
    if-gtz v7, :cond_1c

    .line 570
    .line 571
    long-to-int v7, v9

    .line 572
    iget-object v9, v4, LN0/d;->N:[I

    .line 573
    .line 574
    if-nez v5, :cond_1b

    .line 575
    .line 576
    goto :goto_a

    .line 577
    :cond_1b
    add-int/lit8 v10, v5, -0x1

    .line 578
    .line 579
    aget v10, v9, v10

    .line 580
    .line 581
    add-int/2addr v7, v10

    .line 582
    :goto_a
    aput v7, v9, v5

    .line 583
    .line 584
    add-int/2addr v8, v7

    .line 585
    add-int/lit8 v5, v5, 0x1

    .line 586
    .line 587
    move-object/from16 v10, v18

    .line 588
    .line 589
    const/4 v7, 0x2

    .line 590
    const/16 v9, 0xff

    .line 591
    .line 592
    const/4 v12, 0x0

    .line 593
    const/4 v13, 0x1

    .line 594
    goto/16 :goto_6

    .line 595
    .line 596
    :cond_1c
    const-string v0, "EBML lacing sample size out of range."

    .line 597
    .line 598
    const/4 v1, 0x0

    .line 599
    invoke-static {v1, v0}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 600
    .line 601
    .line 602
    move-result-object v0

    .line 603
    throw v0

    .line 604
    :cond_1d
    const/4 v1, 0x0

    .line 605
    const-string v0, "No valid varint length mask found"

    .line 606
    .line 607
    invoke-static {v1, v0}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 608
    .line 609
    .line 610
    move-result-object v0

    .line 611
    throw v0

    .line 612
    :cond_1e
    move-object/from16 v18, v10

    .line 613
    .line 614
    iget-object v5, v4, LN0/d;->N:[I

    .line 615
    .line 616
    iget v7, v4, LN0/d;->P:I

    .line 617
    .line 618
    sub-int/2addr v1, v7

    .line 619
    sub-int/2addr v1, v6

    .line 620
    sub-int/2addr v1, v8

    .line 621
    aput v1, v5, v11

    .line 622
    .line 623
    :goto_b
    iget-object v1, v14, LY/q;->a:[B

    .line 624
    .line 625
    const/4 v5, 0x0

    .line 626
    aget-byte v6, v1, v5

    .line 627
    .line 628
    const/16 v5, 0x8

    .line 629
    .line 630
    shl-int/lit8 v5, v6, 0x8

    .line 631
    .line 632
    const/4 v6, 0x1

    .line 633
    aget-byte v1, v1, v6

    .line 634
    .line 635
    const/16 v6, 0xff

    .line 636
    .line 637
    and-int/2addr v1, v6

    .line 638
    or-int/2addr v1, v5

    .line 639
    iget-wide v5, v4, LN0/d;->D:J

    .line 640
    .line 641
    int-to-long v7, v1

    .line 642
    invoke-virtual {v4, v7, v8}, LN0/d;->n(J)J

    .line 643
    .line 644
    .line 645
    move-result-wide v7

    .line 646
    add-long/2addr v7, v5

    .line 647
    iput-wide v7, v4, LN0/d;->J:J

    .line 648
    .line 649
    move-object/from16 v1, v18

    .line 650
    .line 651
    iget v5, v1, LN0/c;->d:I

    .line 652
    .line 653
    const/4 v6, 0x2

    .line 654
    if-eq v5, v6, :cond_20

    .line 655
    .line 656
    const/16 v5, 0xa3

    .line 657
    .line 658
    if-ne v0, v5, :cond_1f

    .line 659
    .line 660
    iget-object v5, v14, LY/q;->a:[B

    .line 661
    .line 662
    aget-byte v5, v5, v6

    .line 663
    .line 664
    const/16 v7, 0x80

    .line 665
    .line 666
    and-int/2addr v5, v7

    .line 667
    if-ne v5, v7, :cond_1f

    .line 668
    .line 669
    goto :goto_c

    .line 670
    :cond_1f
    const/4 v5, 0x0

    .line 671
    goto :goto_d

    .line 672
    :cond_20
    :goto_c
    const/4 v5, 0x1

    .line 673
    :goto_d
    iput v5, v4, LN0/d;->Q:I

    .line 674
    .line 675
    iput v6, v4, LN0/d;->I:I

    .line 676
    .line 677
    const/4 v5, 0x0

    .line 678
    iput v5, v4, LN0/d;->L:I

    .line 679
    .line 680
    :goto_e
    const/16 v5, 0xa3

    .line 681
    .line 682
    goto :goto_f

    .line 683
    :cond_21
    new-instance v0, Ljava/lang/StringBuilder;

    .line 684
    .line 685
    const-string v1, "Unexpected lacing value: "

    .line 686
    .line 687
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 688
    .line 689
    .line 690
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 691
    .line 692
    .line 693
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 694
    .line 695
    .line 696
    move-result-object v0

    .line 697
    const/4 v1, 0x0

    .line 698
    invoke-static {v1, v0}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 699
    .line 700
    .line 701
    move-result-object v0

    .line 702
    throw v0

    .line 703
    :cond_22
    move-object v1, v10

    .line 704
    goto :goto_e

    .line 705
    :goto_f
    if-ne v0, v5, :cond_24

    .line 706
    .line 707
    :goto_10
    iget v0, v4, LN0/d;->L:I

    .line 708
    .line 709
    iget v5, v4, LN0/d;->M:I

    .line 710
    .line 711
    if-ge v0, v5, :cond_23

    .line 712
    .line 713
    iget-object v5, v4, LN0/d;->N:[I

    .line 714
    .line 715
    aget v0, v5, v0

    .line 716
    .line 717
    const/4 v5, 0x0

    .line 718
    invoke-virtual {v4, v2, v1, v0, v5}, LN0/d;->o(Lv0/k;LN0/c;IZ)I

    .line 719
    .line 720
    .line 721
    move-result v10

    .line 722
    iget-wide v5, v4, LN0/d;->J:J

    .line 723
    .line 724
    iget v0, v4, LN0/d;->L:I

    .line 725
    .line 726
    iget v7, v1, LN0/c;->e:I

    .line 727
    .line 728
    mul-int v0, v0, v7

    .line 729
    .line 730
    div-int/lit16 v0, v0, 0x3e8

    .line 731
    .line 732
    int-to-long v7, v0

    .line 733
    add-long/2addr v7, v5

    .line 734
    iget v9, v4, LN0/d;->Q:I

    .line 735
    .line 736
    const/4 v11, 0x0

    .line 737
    move-object v5, v4

    .line 738
    move-object v6, v1

    .line 739
    move-object v0, v1

    .line 740
    invoke-virtual/range {v5 .. v11}, LN0/d;->g(LN0/c;JIII)V

    .line 741
    .line 742
    .line 743
    iget v1, v4, LN0/d;->L:I

    .line 744
    .line 745
    const/4 v5, 0x1

    .line 746
    add-int/2addr v1, v5

    .line 747
    iput v1, v4, LN0/d;->L:I

    .line 748
    .line 749
    move-object v1, v0

    .line 750
    goto :goto_10

    .line 751
    :cond_23
    const/4 v1, 0x0

    .line 752
    iput v1, v4, LN0/d;->I:I

    .line 753
    .line 754
    goto :goto_12

    .line 755
    :cond_24
    move-object v0, v1

    .line 756
    const/4 v5, 0x1

    .line 757
    :goto_11
    iget v1, v4, LN0/d;->L:I

    .line 758
    .line 759
    iget v6, v4, LN0/d;->M:I

    .line 760
    .line 761
    if-ge v1, v6, :cond_25

    .line 762
    .line 763
    iget-object v6, v4, LN0/d;->N:[I

    .line 764
    .line 765
    aget v7, v6, v1

    .line 766
    .line 767
    invoke-virtual {v4, v2, v0, v7, v5}, LN0/d;->o(Lv0/k;LN0/c;IZ)I

    .line 768
    .line 769
    .line 770
    move-result v7

    .line 771
    aput v7, v6, v1

    .line 772
    .line 773
    iget v1, v4, LN0/d;->L:I

    .line 774
    .line 775
    add-int/2addr v1, v5

    .line 776
    iput v1, v4, LN0/d;->L:I

    .line 777
    .line 778
    goto :goto_11

    .line 779
    :cond_25
    :goto_12
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 1
    iget v0, p0, LE/d;->g:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    return-object v0

    .line 11
    :pswitch_0
    new-instance v0, Ljava/lang/StringBuilder;

    .line 12
    .line 13
    const-string v1, "ContentInfoCompat{"

    .line 14
    .line 15
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    iget-object v1, p0, LE/d;->h:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast v1, Landroid/view/ContentInfo;

    .line 21
    .line 22
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 23
    .line 24
    .line 25
    const-string v1, "}"

    .line 26
    .line 27
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    return-object v0

    .line 35
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public u()LG1/V;
    .locals 3

    .line 1
    iget-object v0, p0, LE/d;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, LG1/q;

    .line 4
    .line 5
    invoke-virtual {v0}, LG1/q;->d()Ljava/util/Map;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    new-instance v1, LG1/U;

    .line 10
    .line 11
    invoke-direct {v1}, LG1/U;-><init>()V

    .line 12
    .line 13
    .line 14
    new-instance v2, LG1/V;

    .line 15
    .line 16
    invoke-direct {v2, v0}, LG1/V;-><init>(Ljava/util/Map;)V

    .line 17
    .line 18
    .line 19
    iput-object v1, v2, LG1/V;->l:LG1/U;

    .line 20
    .line 21
    return-object v2
.end method

.method public v(LV/o;)Ljava/lang/String;
    .locals 6

    .line 1
    iget-object v0, p1, LV/o;->d:Ljava/lang/String;

    .line 2
    .line 3
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const-string v2, ""

    .line 8
    .line 9
    if-nez v1, :cond_2

    .line 10
    .line 11
    const-string v1, "und"

    .line 12
    .line 13
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    if-eqz v1, :cond_0

    .line 18
    .line 19
    goto :goto_1

    .line 20
    :cond_0
    invoke-static {v0}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    sget v1, LY/x;->a:I

    .line 25
    .line 26
    const/16 v3, 0x18

    .line 27
    .line 28
    if-lt v1, v3, :cond_1

    .line 29
    .line 30
    invoke-static {}, LA/g;->m()Ljava/util/Locale$Category;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    invoke-static {v1}, LA/g;->o(Ljava/util/Locale$Category;)Ljava/util/Locale;

    .line 35
    .line 36
    .line 37
    move-result-object v1

    .line 38
    goto :goto_0

    .line 39
    :cond_1
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    .line 40
    .line 41
    .line 42
    move-result-object v1

    .line 43
    :goto_0
    invoke-virtual {v0, v1}, Ljava/util/Locale;->getDisplayName(Ljava/util/Locale;)Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 48
    .line 49
    .line 50
    move-result v3

    .line 51
    if-eqz v3, :cond_3

    .line 52
    .line 53
    :cond_2
    :goto_1
    move-object v0, v2

    .line 54
    goto :goto_2

    .line 55
    :cond_3
    const/4 v3, 0x1

    .line 56
    const/4 v4, 0x0

    .line 57
    :try_start_0
    invoke-virtual {v0, v4, v3}, Ljava/lang/String;->offsetByCodePoints(II)I

    .line 58
    .line 59
    .line 60
    move-result v3

    .line 61
    new-instance v5, Ljava/lang/StringBuilder;

    .line 62
    .line 63
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 64
    .line 65
    .line 66
    invoke-virtual {v0, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object v4

    .line 70
    invoke-virtual {v4, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object v1

    .line 74
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    .line 76
    .line 77
    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v1

    .line 81
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    .line 83
    .line 84
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 85
    .line 86
    .line 87
    move-result-object v0
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 88
    goto :goto_2

    .line 89
    :catch_0
    nop

    .line 90
    :goto_2
    invoke-virtual {p0, p1}, LE/d;->w(LV/o;)Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object v1

    .line 94
    filled-new-array {v0, v1}, [Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object v0

    .line 98
    invoke-virtual {p0, v0}, LE/d;->G([Ljava/lang/String;)Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object v0

    .line 102
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 103
    .line 104
    .line 105
    move-result v1

    .line 106
    if-eqz v1, :cond_5

    .line 107
    .line 108
    iget-object p1, p1, LV/o;->b:Ljava/lang/String;

    .line 109
    .line 110
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 111
    .line 112
    .line 113
    move-result v0

    .line 114
    if-eqz v0, :cond_4

    .line 115
    .line 116
    goto :goto_3

    .line 117
    :cond_4
    move-object v2, p1

    .line 118
    :goto_3
    move-object v0, v2

    .line 119
    :cond_5
    return-object v0
.end method

.method public w(LV/o;)Ljava/lang/String;
    .locals 3

    .line 1
    iget v0, p1, LV/o;->f:I

    .line 2
    .line 3
    and-int/lit8 v0, v0, 0x2

    .line 4
    .line 5
    iget-object v1, p0, LE/d;->h:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Landroid/content/res/Resources;

    .line 8
    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    const v0, 0x7f11004b

    .line 12
    .line 13
    .line 14
    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    goto :goto_0

    .line 19
    :cond_0
    const-string v0, ""

    .line 20
    .line 21
    :goto_0
    iget p1, p1, LV/o;->f:I

    .line 22
    .line 23
    and-int/lit8 v2, p1, 0x4

    .line 24
    .line 25
    if-eqz v2, :cond_1

    .line 26
    .line 27
    const v2, 0x7f11004e

    .line 28
    .line 29
    .line 30
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object v2

    .line 34
    filled-new-array {v0, v2}, [Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    invoke-virtual {p0, v0}, LE/d;->G([Ljava/lang/String;)Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    :cond_1
    and-int/lit8 v2, p1, 0x8

    .line 43
    .line 44
    if-eqz v2, :cond_2

    .line 45
    .line 46
    const v2, 0x7f11004d

    .line 47
    .line 48
    .line 49
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v2

    .line 53
    filled-new-array {v0, v2}, [Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    invoke-virtual {p0, v0}, LE/d;->G([Ljava/lang/String;)Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v0

    .line 61
    :cond_2
    and-int/lit16 p1, p1, 0x440

    .line 62
    .line 63
    if-eqz p1, :cond_3

    .line 64
    .line 65
    const p1, 0x7f11004c

    .line 66
    .line 67
    .line 68
    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object p1

    .line 72
    filled-new-array {v0, p1}, [Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object p1

    .line 76
    invoke-virtual {p0, p1}, LE/d;->G([Ljava/lang/String;)Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object v0

    .line 80
    :cond_3
    return-object v0
.end method

.method public y(Ljava/lang/Class;)Landroidx/lifecycle/L;
    .locals 4

    .line 1
    invoke-static {p1}, LZ1/n;->a(Ljava/lang/Class;)LZ1/d;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    const-string v0, "jClass"

    .line 6
    .line 7
    iget-object v1, p1, LZ1/d;->a:Ljava/lang/Class;

    .line 8
    .line 9
    invoke-static {v1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {v1}, Ljava/lang/Class;->isAnonymousClass()Z

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    const/4 v2, 0x0

    .line 17
    if-eqz v0, :cond_0

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    invoke-virtual {v1}, Ljava/lang/Class;->isLocalClass()Z

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    if-eqz v0, :cond_1

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_1
    invoke-virtual {v1}, Ljava/lang/Class;->isArray()Z

    .line 28
    .line 29
    .line 30
    move-result v0

    .line 31
    sget-object v3, LZ1/d;->c:Ljava/util/HashMap;

    .line 32
    .line 33
    if-eqz v0, :cond_3

    .line 34
    .line 35
    invoke-virtual {v1}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    invoke-virtual {v0}, Ljava/lang/Class;->isPrimitive()Z

    .line 40
    .line 41
    .line 42
    move-result v1

    .line 43
    if-eqz v1, :cond_2

    .line 44
    .line 45
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    check-cast v0, Ljava/lang/String;

    .line 54
    .line 55
    if-eqz v0, :cond_2

    .line 56
    .line 57
    const-string v1, "Array"

    .line 58
    .line 59
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v2

    .line 63
    :cond_2
    if-nez v2, :cond_4

    .line 64
    .line 65
    const-string v2, "kotlin.Array"

    .line 66
    .line 67
    goto :goto_0

    .line 68
    :cond_3
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object v0

    .line 72
    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    move-result-object v0

    .line 76
    move-object v2, v0

    .line 77
    check-cast v2, Ljava/lang/String;

    .line 78
    .line 79
    if-nez v2, :cond_4

    .line 80
    .line 81
    invoke-virtual {v1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    .line 82
    .line 83
    .line 84
    move-result-object v2

    .line 85
    :cond_4
    :goto_0
    if-eqz v2, :cond_5

    .line 86
    .line 87
    const-string v0, "androidx.lifecycle.ViewModelProvider.DefaultKey:"

    .line 88
    .line 89
    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object v0

    .line 93
    iget-object v1, p0, LE/d;->h:Ljava/lang/Object;

    .line 94
    .line 95
    check-cast v1, LE/o;

    .line 96
    .line 97
    invoke-virtual {v1, p1, v0}, LE/o;->z(LZ1/d;Ljava/lang/String;)Landroidx/lifecycle/L;

    .line 98
    .line 99
    .line 100
    move-result-object p1

    .line 101
    return-object p1

    .line 102
    :cond_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 103
    .line 104
    const-string v0, "Local and anonymous classes can not be ViewModels"

    .line 105
    .line 106
    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 107
    .line 108
    .line 109
    throw p1
.end method

.method public z(LV/z;)Lg0/g;
    .locals 1

    .line 1
    iget-object v0, p1, LV/z;->b:LV/w;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    iget-object p1, p1, LV/z;->b:LV/w;

    .line 7
    .line 8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    .line 10
    .line 11
    sget-object p1, Lg0/g;->a:Lf1/d;

    .line 12
    .line 13
    return-object p1
.end method
