.class public final Ls1/g;
.super LS1/h;
.source "SourceFile"

# interfaces
.implements LY1/p;


# instance fields
.field public k:I

.field public final synthetic l:Ls1/h;

.field public final synthetic m:Lx1/i;

.field public final synthetic n:Ljava/lang/Object;

.field public final synthetic o:Lx1/m;

.field public final synthetic p:Ln1/c;

.field public final synthetic q:Lv1/b;

.field public final synthetic r:Ls1/j;


# direct methods
.method public constructor <init>(Ls1/h;Lx1/i;Ljava/lang/Object;Lx1/m;Ln1/c;Lv1/b;Ls1/j;LQ1/d;)V
    .locals 0

    .line 1
    iput-object p1, p0, Ls1/g;->l:Ls1/h;

    .line 2
    .line 3
    iput-object p2, p0, Ls1/g;->m:Lx1/i;

    .line 4
    .line 5
    iput-object p3, p0, Ls1/g;->n:Ljava/lang/Object;

    .line 6
    .line 7
    iput-object p4, p0, Ls1/g;->o:Lx1/m;

    .line 8
    .line 9
    iput-object p5, p0, Ls1/g;->p:Ln1/c;

    .line 10
    .line 11
    iput-object p6, p0, Ls1/g;->q:Lv1/b;

    .line 12
    .line 13
    iput-object p7, p0, Ls1/g;->r:Ls1/j;

    .line 14
    .line 15
    const/4 p1, 0x2

    .line 16
    invoke-direct {p0, p1, p8}, LS1/h;-><init>(ILQ1/d;)V

    .line 17
    .line 18
    .line 19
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
    invoke-virtual {p0, p2, p1}, Ls1/g;->k(LQ1/d;Ljava/lang/Object;)LQ1/d;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    check-cast p1, Ls1/g;

    .line 10
    .line 11
    sget-object p2, LM1/k;->a:LM1/k;

    .line 12
    .line 13
    invoke-virtual {p1, p2}, Ls1/g;->l(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    return-object p1
.end method

.method public final k(LQ1/d;Ljava/lang/Object;)LQ1/d;
    .locals 9

    .line 1
    new-instance p2, Ls1/g;

    .line 2
    .line 3
    iget-object v4, p0, Ls1/g;->o:Lx1/m;

    .line 4
    .line 5
    iget-object v5, p0, Ls1/g;->p:Ln1/c;

    .line 6
    .line 7
    iget-object v1, p0, Ls1/g;->l:Ls1/h;

    .line 8
    .line 9
    iget-object v2, p0, Ls1/g;->m:Lx1/i;

    .line 10
    .line 11
    iget-object v3, p0, Ls1/g;->n:Ljava/lang/Object;

    .line 12
    .line 13
    iget-object v6, p0, Ls1/g;->q:Lv1/b;

    .line 14
    .line 15
    iget-object v7, p0, Ls1/g;->r:Ls1/j;

    .line 16
    .line 17
    move-object v0, p2

    .line 18
    move-object v8, p1

    .line 19
    invoke-direct/range {v0 .. v8}, Ls1/g;-><init>(Ls1/h;Lx1/i;Ljava/lang/Object;Lx1/m;Ln1/c;Lv1/b;Ls1/j;LQ1/d;)V

    .line 20
    .line 21
    .line 22
    return-object p2
.end method

.method public final l(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    .line 1
    sget-object v0, LR1/a;->g:LR1/a;

    .line 2
    .line 3
    iget v1, p0, Ls1/g;->k:I

    .line 4
    .line 5
    const/4 v2, 0x1

    .line 6
    if-eqz v1, :cond_1

    .line 7
    .line 8
    if-ne v1, v2, :cond_0

    .line 9
    .line 10
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 11
    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 15
    .line 16
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 17
    .line 18
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    throw p1

    .line 22
    :cond_1
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 23
    .line 24
    .line 25
    iget-object v3, p0, Ls1/g;->l:Ls1/h;

    .line 26
    .line 27
    iget-object v4, p0, Ls1/g;->m:Lx1/i;

    .line 28
    .line 29
    iget-object v5, p0, Ls1/g;->n:Ljava/lang/Object;

    .line 30
    .line 31
    iget-object v6, p0, Ls1/g;->o:Lx1/m;

    .line 32
    .line 33
    iget-object v7, p0, Ls1/g;->p:Ln1/c;

    .line 34
    .line 35
    iput v2, p0, Ls1/g;->k:I

    .line 36
    .line 37
    move-object v8, p0

    .line 38
    invoke-static/range {v3 .. v8}, Ls1/h;->b(Ls1/h;Lx1/i;Ljava/lang/Object;Lx1/m;Ln1/c;LS1/c;)Ljava/lang/Object;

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
    check-cast p1, Ls1/a;

    .line 46
    .line 47
    iget-object v0, p0, Ls1/g;->l:Ls1/h;

    .line 48
    .line 49
    iget-object v0, v0, Ls1/h;->b:LB1/m;

    .line 50
    .line 51
    monitor-enter v0

    .line 52
    :try_start_0
    iget-object v1, v0, LB1/m;->g:Ljava/lang/ref/WeakReference;

    .line 53
    .line 54
    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object v1

    .line 58
    check-cast v1, Ln1/j;

    .line 59
    .line 60
    if-eqz v1, :cond_3

    .line 61
    .line 62
    iget-object v3, v0, LB1/m;->h:Landroid/content/Context;

    .line 63
    .line 64
    if-nez v3, :cond_4

    .line 65
    .line 66
    iget-object v1, v1, Ln1/j;->a:Landroid/content/Context;

    .line 67
    .line 68
    iput-object v1, v0, LB1/m;->h:Landroid/content/Context;

    .line 69
    .line 70
    invoke-virtual {v1, v0}, Landroid/content/Context;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    .line 71
    .line 72
    .line 73
    goto :goto_1

    .line 74
    :catchall_0
    move-exception p1

    .line 75
    goto/16 :goto_7

    .line 76
    .line 77
    :cond_3
    invoke-virtual {v0}, LB1/m;->b()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 78
    .line 79
    .line 80
    :cond_4
    :goto_1
    monitor-exit v0

    .line 81
    iget-object v0, p0, Ls1/g;->l:Ls1/h;

    .line 82
    .line 83
    iget-object v0, v0, Ls1/h;->d:Lh/M;

    .line 84
    .line 85
    iget-object v1, p0, Ls1/g;->q:Lv1/b;

    .line 86
    .line 87
    iget-object v3, p0, Ls1/g;->m:Lx1/i;

    .line 88
    .line 89
    iget-object v3, v3, Lx1/i;->n:Lx1/b;

    .line 90
    .line 91
    iget-boolean v3, v3, Lx1/b;->h:Z

    .line 92
    .line 93
    const/4 v4, 0x0

    .line 94
    const/4 v5, 0x0

    .line 95
    if-nez v3, :cond_6

    .line 96
    .line 97
    :cond_5
    :goto_2
    const/4 v0, 0x0

    .line 98
    goto :goto_4

    .line 99
    :cond_6
    iget-object v0, v0, Lh/M;->g:Ljava/lang/Object;

    .line 100
    .line 101
    check-cast v0, Ln1/j;

    .line 102
    .line 103
    iget-object v0, v0, Ln1/j;->c:LM1/h;

    .line 104
    .line 105
    invoke-virtual {v0}, LM1/h;->getValue()Ljava/lang/Object;

    .line 106
    .line 107
    .line 108
    move-result-object v0

    .line 109
    check-cast v0, Lv1/d;

    .line 110
    .line 111
    if-eqz v0, :cond_5

    .line 112
    .line 113
    if-nez v1, :cond_7

    .line 114
    .line 115
    goto :goto_2

    .line 116
    :cond_7
    iget-object v3, p1, Ls1/a;->a:Landroid/graphics/drawable/Drawable;

    .line 117
    .line 118
    instance-of v6, v3, Landroid/graphics/drawable/BitmapDrawable;

    .line 119
    .line 120
    if-eqz v6, :cond_8

    .line 121
    .line 122
    check-cast v3, Landroid/graphics/drawable/BitmapDrawable;

    .line 123
    .line 124
    goto :goto_3

    .line 125
    :cond_8
    move-object v3, v5

    .line 126
    :goto_3
    if-eqz v3, :cond_5

    .line 127
    .line 128
    invoke-virtual {v3}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    .line 129
    .line 130
    .line 131
    move-result-object v3

    .line 132
    if-nez v3, :cond_9

    .line 133
    .line 134
    goto :goto_2

    .line 135
    :cond_9
    new-instance v6, Ljava/util/LinkedHashMap;

    .line 136
    .line 137
    invoke-direct {v6}, Ljava/util/LinkedHashMap;-><init>()V

    .line 138
    .line 139
    .line 140
    iget-boolean v7, p1, Ls1/a;->b:Z

    .line 141
    .line 142
    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 143
    .line 144
    .line 145
    move-result-object v7

    .line 146
    const-string v8, "coil#is_sampled"

    .line 147
    .line 148
    invoke-interface {v6, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 149
    .line 150
    .line 151
    iget-object v7, p1, Ls1/a;->d:Ljava/lang/String;

    .line 152
    .line 153
    if-eqz v7, :cond_a

    .line 154
    .line 155
    const-string v8, "coil#disk_cache_key"

    .line 156
    .line 157
    invoke-interface {v6, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 158
    .line 159
    .line 160
    :cond_a
    iget-object v7, v1, Lv1/b;->h:Ljava/util/Map;

    .line 161
    .line 162
    invoke-static {v7}, Ly2/d;->N(Ljava/util/Map;)Ljava/util/Map;

    .line 163
    .line 164
    .line 165
    move-result-object v7

    .line 166
    new-instance v8, Lv1/b;

    .line 167
    .line 168
    iget-object v1, v1, Lv1/b;->g:Ljava/lang/String;

    .line 169
    .line 170
    invoke-direct {v8, v1, v7}, Lv1/b;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    .line 171
    .line 172
    .line 173
    invoke-static {v6}, Ly2/d;->N(Ljava/util/Map;)Ljava/util/Map;

    .line 174
    .line 175
    .line 176
    move-result-object v1

    .line 177
    iget-object v0, v0, Lv1/d;->a:Lv1/i;

    .line 178
    .line 179
    invoke-interface {v0, v8, v3, v1}, Lv1/i;->f(Lv1/b;Landroid/graphics/Bitmap;Ljava/util/Map;)V

    .line 180
    .line 181
    .line 182
    const/4 v0, 0x1

    .line 183
    :goto_4
    iget-object v7, p1, Ls1/a;->a:Landroid/graphics/drawable/Drawable;

    .line 184
    .line 185
    iget-object v8, p0, Ls1/g;->m:Lx1/i;

    .line 186
    .line 187
    iget-object v9, p1, Ls1/a;->c:Lo1/f;

    .line 188
    .line 189
    iget-object v1, p0, Ls1/g;->q:Lv1/b;

    .line 190
    .line 191
    if-eqz v0, :cond_b

    .line 192
    .line 193
    move-object v10, v1

    .line 194
    goto :goto_5

    .line 195
    :cond_b
    move-object v10, v5

    .line 196
    :goto_5
    iget-object v11, p1, Ls1/a;->d:Ljava/lang/String;

    .line 197
    .line 198
    iget-boolean v12, p1, Ls1/a;->b:Z

    .line 199
    .line 200
    iget-object p1, p0, Ls1/g;->r:Ls1/j;

    .line 201
    .line 202
    sget-object v0, LB1/f;->a:Landroid/graphics/Bitmap$Config;

    .line 203
    .line 204
    instance-of v0, p1, Ls1/j;

    .line 205
    .line 206
    if-eqz v0, :cond_c

    .line 207
    .line 208
    iget-boolean p1, p1, Ls1/j;->g:Z

    .line 209
    .line 210
    if-eqz p1, :cond_c

    .line 211
    .line 212
    const/4 v13, 0x1

    .line 213
    goto :goto_6

    .line 214
    :cond_c
    const/4 v13, 0x0

    .line 215
    :goto_6
    new-instance p1, Lx1/p;

    .line 216
    .line 217
    move-object v6, p1

    .line 218
    invoke-direct/range {v6 .. v13}, Lx1/p;-><init>(Landroid/graphics/drawable/Drawable;Lx1/i;Lo1/f;Lv1/b;Ljava/lang/String;ZZ)V

    .line 219
    .line 220
    .line 221
    return-object p1

    .line 222
    :goto_7
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 223
    throw p1
.end method
