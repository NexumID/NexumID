.class public final Lcom/djchany/iptv/ui/SplashActivity;
.super Lh/l;
.source "SourceFile"


# static fields
.field public static final synthetic H:I


# instance fields
.field public E:Ld0/D;

.field public F:Z

.field public final G:Landroid/os/Handler;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Lh/l;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Landroid/os/Handler;

    .line 5
    .line 6
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 11
    .line 12
    .line 13
    iput-object v0, p0, Lcom/djchany/iptv/ui/SplashActivity;->G:Landroid/os/Handler;

    .line 14
    .line 15
    return-void
.end method


# virtual methods
.method public final dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 3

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
    const/4 v1, 0x1

    .line 11
    if-ne v0, v1, :cond_1

    .line 12
    .line 13
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    const/16 v2, 0x18

    .line 18
    .line 19
    if-eq v0, v2, :cond_1

    .line 20
    .line 21
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    const/16 v2, 0x19

    .line 26
    .line 27
    if-eq v0, v2, :cond_1

    .line 28
    .line 29
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    const/16 v2, 0xa4

    .line 34
    .line 35
    if-eq v0, v2, :cond_1

    .line 36
    .line 37
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 38
    .line 39
    .line 40
    move-result p1

    .line 41
    const/4 v0, 0x4

    .line 42
    if-ne p1, v0, :cond_0

    .line 43
    .line 44
    iput-boolean v1, p0, Lcom/djchany/iptv/ui/SplashActivity;->F:Z

    .line 45
    .line 46
    invoke-virtual {p0}, Landroid/app/Activity;->finishAffinity()V

    .line 47
    .line 48
    .line 49
    goto :goto_0

    .line 50
    :cond_0
    invoke-virtual {p0}, Lcom/djchany/iptv/ui/SplashActivity;->n()V

    .line 51
    .line 52
    .line 53
    :goto_0
    return v1

    .line 54
    :cond_1
    invoke-super {p0, p1}, Lh/l;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    .line 55
    .line 56
    .line 57
    move-result p1

    .line 58
    return p1
.end method

.method public final n()V
    .locals 2

    .line 1
    iget-boolean v0, p0, Lcom/djchany/iptv/ui/SplashActivity;->F:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    const/4 v0, 0x1

    .line 7
    iput-boolean v0, p0, Lcom/djchany/iptv/ui/SplashActivity;->F:Z

    .line 8
    .line 9
    iget-object v0, p0, Lcom/djchany/iptv/ui/SplashActivity;->G:Landroid/os/Handler;

    .line 10
    .line 11
    const/4 v1, 0x0

    .line 12
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    iget-object v0, p0, Lcom/djchany/iptv/ui/SplashActivity;->E:Ld0/D;

    .line 16
    .line 17
    if-eqz v0, :cond_1

    .line 18
    .line 19
    invoke-virtual {v0}, Ld0/D;->O()V

    .line 20
    .line 21
    .line 22
    :cond_1
    iput-object v1, p0, Lcom/djchany/iptv/ui/SplashActivity;->E:Ld0/D;

    .line 23
    .line 24
    new-instance v0, Landroid/content/Intent;

    .line 25
    .line 26
    const-class v1, Lcom/djchany/iptv/ui/LoginActivity;

    .line 27
    .line 28
    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 32
    .line 33
    .line 34
    const/high16 v0, 0x10a0000

    .line 35
    .line 36
    const v1, 0x10a0001

    .line 37
    .line 38
    .line 39
    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->overridePendingTransition(II)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 43
    .line 44
    .line 45
    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x1

    .line 5
    invoke-super/range {p0 .. p1}, Lh/l;->onCreate(Landroid/os/Bundle;)V

    .line 6
    .line 7
    .line 8
    sget-object v3, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 9
    .line 10
    if-eqz v3, :cond_5

    .line 11
    .line 12
    const-string v4, "show_splash"

    .line 13
    .line 14
    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 15
    .line 16
    .line 17
    move-result v3

    .line 18
    if-nez v3, :cond_0

    .line 19
    .line 20
    invoke-virtual/range {p0 .. p0}, Lcom/djchany/iptv/ui/SplashActivity;->n()V

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :cond_0
    const v3, 0x7f0d0026

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0, v3}, Lh/l;->setContentView(I)V

    .line 28
    .line 29
    .line 30
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 31
    .line 32
    .line 33
    move-result-object v3

    .line 34
    const/16 v4, 0x80

    .line 35
    .line 36
    invoke-virtual {v3, v4}, Landroid/view/Window;->addFlags(I)V

    .line 37
    .line 38
    .line 39
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 40
    .line 41
    .line 42
    move-result-object v3

    .line 43
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 44
    .line 45
    .line 46
    move-result-object v4

    .line 47
    invoke-virtual {v4}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 48
    .line 49
    .line 50
    move-result-object v4

    .line 51
    new-instance v5, LE/d;

    .line 52
    .line 53
    invoke-direct {v5, v4}, LE/d;-><init>(Landroid/view/View;)V

    .line 54
    .line 55
    .line 56
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 57
    .line 58
    const/16 v6, 0x1e

    .line 59
    .line 60
    if-lt v4, v6, :cond_1

    .line 61
    .line 62
    new-instance v4, LE/z0;

    .line 63
    .line 64
    invoke-direct {v4, v3, v5}, LE/z0;-><init>(Landroid/view/Window;LE/d;)V

    .line 65
    .line 66
    .line 67
    goto :goto_0

    .line 68
    :cond_1
    const/16 v6, 0x1a

    .line 69
    .line 70
    if-lt v4, v6, :cond_2

    .line 71
    .line 72
    new-instance v4, LE/y0;

    .line 73
    .line 74
    invoke-direct {v4, v3, v5}, LE/w0;-><init>(Landroid/view/Window;LE/d;)V

    .line 75
    .line 76
    .line 77
    goto :goto_0

    .line 78
    :cond_2
    const/16 v6, 0x17

    .line 79
    .line 80
    if-lt v4, v6, :cond_3

    .line 81
    .line 82
    new-instance v4, LE/x0;

    .line 83
    .line 84
    invoke-direct {v4, v3, v5}, LE/w0;-><init>(Landroid/view/Window;LE/d;)V

    .line 85
    .line 86
    .line 87
    goto :goto_0

    .line 88
    :cond_3
    new-instance v4, LE/w0;

    .line 89
    .line 90
    invoke-direct {v4, v3, v5}, LE/w0;-><init>(Landroid/view/Window;LE/d;)V

    .line 91
    .line 92
    .line 93
    :goto_0
    invoke-virtual {v4}, Landroid/support/v4/media/session/b;->W()V

    .line 94
    .line 95
    .line 96
    invoke-virtual {v4}, Landroid/support/v4/media/session/b;->C()V

    .line 97
    .line 98
    .line 99
    const v3, 0x7f0a00d8

    .line 100
    .line 101
    .line 102
    invoke-virtual {v0, v3}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 103
    .line 104
    .line 105
    move-result-object v3

    .line 106
    check-cast v3, Landroidx/media3/ui/PlayerView;

    .line 107
    .line 108
    invoke-virtual {v3, v1}, Landroidx/media3/ui/PlayerView;->setUseController(Z)V

    .line 109
    .line 110
    .line 111
    invoke-virtual {v3, v1}, Landroidx/media3/ui/PlayerView;->setShowBuffering(I)V

    .line 112
    .line 113
    .line 114
    const/4 v4, 0x4

    .line 115
    invoke-virtual {v3, v4}, Landroidx/media3/ui/PlayerView;->setResizeMode(I)V

    .line 116
    .line 117
    .line 118
    new-instance v4, Ld0/q;

    .line 119
    .line 120
    new-instance v5, Ld0/p;

    .line 121
    .line 122
    invoke-direct {v5, v0, v1}, Ld0/p;-><init>(Lcom/djchany/iptv/ui/SplashActivity;I)V

    .line 123
    .line 124
    .line 125
    new-instance v6, Ld0/p;

    .line 126
    .line 127
    invoke-direct {v6, v0, v2}, Ld0/p;-><init>(Lcom/djchany/iptv/ui/SplashActivity;I)V

    .line 128
    .line 129
    .line 130
    invoke-direct {v4, v0, v5, v6}, Ld0/q;-><init>(Lh/l;LF1/i;LF1/i;)V

    .line 131
    .line 132
    .line 133
    iget-boolean v5, v4, Ld0/q;->w:Z

    .line 134
    .line 135
    xor-int/2addr v5, v2

    .line 136
    invoke-static {v5}, LY/l;->i(Z)V

    .line 137
    .line 138
    .line 139
    iput-boolean v2, v4, Ld0/q;->w:Z

    .line 140
    .line 141
    sget v5, LY/x;->a:I

    .line 142
    .line 143
    new-instance v5, Ld0/D;

    .line 144
    .line 145
    invoke-direct {v5, v4}, Ld0/D;-><init>(Ld0/q;)V

    .line 146
    .line 147
    .line 148
    iput-object v5, v0, Lcom/djchany/iptv/ui/SplashActivity;->E:Ld0/D;

    .line 149
    .line 150
    invoke-virtual {v3, v5}, Landroidx/media3/ui/PlayerView;->setPlayer(LV/N;)V

    .line 151
    .line 152
    .line 153
    new-instance v3, LE1/F;

    .line 154
    .line 155
    const/4 v4, 0x2

    .line 156
    invoke-direct {v3, v0, v4}, LE1/F;-><init>(Lh/l;I)V

    .line 157
    .line 158
    .line 159
    iget-object v4, v5, Ld0/D;->l:LY/k;

    .line 160
    .line 161
    invoke-virtual {v4, v3}, LY/k;->a(Ljava/lang/Object;)V

    .line 162
    .line 163
    .line 164
    const v3, 0x7f100002

    .line 165
    .line 166
    .line 167
    invoke-static {v3}, La0/x;->buildRawResourceUri(I)Landroid/net/Uri;

    .line 168
    .line 169
    .line 170
    move-result-object v7

    .line 171
    new-instance v3, LV/r;

    .line 172
    .line 173
    invoke-direct {v3}, LV/r;-><init>()V

    .line 174
    .line 175
    .line 176
    sget-object v4, LG1/G;->h:LG1/E;

    .line 177
    .line 178
    sget-object v4, LG1/Y;->k:LG1/Y;

    .line 179
    .line 180
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    .line 181
    .line 182
    .line 183
    move-result-object v10

    .line 184
    sget-object v11, LG1/Y;->k:LG1/Y;

    .line 185
    .line 186
    new-instance v4, LV/u;

    .line 187
    .line 188
    invoke-direct {v4}, LV/u;-><init>()V

    .line 189
    .line 190
    .line 191
    sget-object v18, LV/x;->a:LV/x;

    .line 192
    .line 193
    const/4 v9, 0x0

    .line 194
    if-eqz v7, :cond_4

    .line 195
    .line 196
    new-instance v14, LV/w;

    .line 197
    .line 198
    const-wide v12, -0x7fffffffffffffffL    # -4.9E-324

    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    const/4 v8, 0x0

    .line 204
    move-object v6, v14

    .line 205
    invoke-direct/range {v6 .. v13}, LV/w;-><init>(Landroid/net/Uri;Ljava/lang/String;Landroid/support/v4/media/session/b;Ljava/util/List;LG1/G;J)V

    .line 206
    .line 207
    .line 208
    move-object v15, v14

    .line 209
    goto :goto_1

    .line 210
    :cond_4
    move-object v15, v9

    .line 211
    :goto_1
    new-instance v6, LV/z;

    .line 212
    .line 213
    new-instance v14, LV/t;

    .line 214
    .line 215
    invoke-direct {v14, v3}, LV/s;-><init>(LV/r;)V

    .line 216
    .line 217
    .line 218
    new-instance v3, LV/v;

    .line 219
    .line 220
    invoke-direct {v3, v4}, LV/v;-><init>(LV/u;)V

    .line 221
    .line 222
    .line 223
    sget-object v17, LV/C;->B:LV/C;

    .line 224
    .line 225
    const-string v13, ""

    .line 226
    .line 227
    move-object v12, v6

    .line 228
    move-object/from16 v16, v3

    .line 229
    .line 230
    invoke-direct/range {v12 .. v18}, LV/z;-><init>(Ljava/lang/String;LV/t;LV/w;LV/v;LV/C;LV/x;)V

    .line 231
    .line 232
    .line 233
    invoke-static {v6}, LG1/G;->o(Ljava/lang/Object;)LG1/Y;

    .line 234
    .line 235
    .line 236
    move-result-object v3

    .line 237
    invoke-virtual {v5}, Ld0/D;->d0()V

    .line 238
    .line 239
    .line 240
    invoke-virtual {v5, v3}, Ld0/D;->s(Ljava/util/List;)Ljava/util/ArrayList;

    .line 241
    .line 242
    .line 243
    move-result-object v7

    .line 244
    invoke-virtual {v5}, Ld0/D;->d0()V

    .line 245
    .line 246
    .line 247
    const/4 v8, -0x1

    .line 248
    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    const/4 v11, 0x1

    .line 254
    move-object v6, v5

    .line 255
    invoke-virtual/range {v6 .. v11}, Ld0/D;->S(Ljava/util/ArrayList;IJZ)V

    .line 256
    .line 257
    .line 258
    invoke-virtual {v5}, Ld0/D;->N()V

    .line 259
    .line 260
    .line 261
    invoke-virtual {v5}, LB0/e;->j()V

    .line 262
    .line 263
    .line 264
    const v3, 0x7f0a00e3

    .line 265
    .line 266
    .line 267
    invoke-virtual {v0, v3}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 268
    .line 269
    .line 270
    move-result-object v3

    .line 271
    new-instance v4, LE1/b;

    .line 272
    .line 273
    const/4 v5, 0x3

    .line 274
    invoke-direct {v4, v5, v0}, LE1/b;-><init>(ILjava/lang/Object;)V

    .line 275
    .line 276
    .line 277
    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 278
    .line 279
    .line 280
    iget-object v3, v0, Lcom/djchany/iptv/ui/SplashActivity;->G:Landroid/os/Handler;

    .line 281
    .line 282
    new-instance v4, LE1/p0;

    .line 283
    .line 284
    invoke-direct {v4, v0, v1}, LE1/p0;-><init>(Lcom/djchany/iptv/ui/SplashActivity;I)V

    .line 285
    .line 286
    .line 287
    const-wide/16 v5, 0x4b0

    .line 288
    .line 289
    invoke-virtual {v3, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 290
    .line 291
    .line 292
    new-instance v1, LE1/p0;

    .line 293
    .line 294
    invoke-direct {v1, v0, v2}, LE1/p0;-><init>(Lcom/djchany/iptv/ui/SplashActivity;I)V

    .line 295
    .line 296
    .line 297
    const-wide/16 v4, 0x2ee0

    .line 298
    .line 299
    invoke-virtual {v3, v1, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 300
    .line 301
    .line 302
    return-void

    .line 303
    :cond_5
    const-string v1, "sp"

    .line 304
    .line 305
    invoke-static {v1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 306
    .line 307
    .line 308
    const/4 v1, 0x0

    .line 309
    throw v1
.end method

.method public final onDestroy()V
    .locals 2

    .line 1
    invoke-super {p0}, Lh/l;->onDestroy()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/djchany/iptv/ui/SplashActivity;->G:Landroid/os/Handler;

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    iget-object v0, p0, Lcom/djchany/iptv/ui/SplashActivity;->E:Ld0/D;

    .line 11
    .line 12
    if-eqz v0, :cond_0

    .line 13
    .line 14
    invoke-virtual {v0}, Ld0/D;->O()V

    .line 15
    .line 16
    .line 17
    :cond_0
    return-void
.end method

.method public final onRestart()V
    .locals 0

    .line 1
    invoke-super {p0}, Landroid/app/Activity;->onRestart()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lcom/djchany/iptv/ui/SplashActivity;->n()V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method public final onStop()V
    .locals 1

    .line 1
    invoke-super {p0}, Lh/l;->onStop()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/djchany/iptv/ui/SplashActivity;->E:Ld0/D;

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    invoke-virtual {v0}, LB0/e;->i()V

    .line 9
    .line 10
    .line 11
    :cond_0
    return-void
.end method
