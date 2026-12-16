.class public final synthetic LM/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;

.field public final synthetic j:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 1
    iput p4, p0, LM/m;->g:I

    iput-object p1, p0, LM/m;->h:Ljava/lang/Object;

    iput-object p2, p0, LM/m;->i:Ljava/lang/Object;

    iput-object p3, p0, LM/m;->j:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 1
    iget v0, p0, LM/m;->g:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, LM/m;->h:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v0, LE/d;

    .line 9
    .line 10
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    iget-object v1, p0, LM/m;->i:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast v1, Landroid/view/SurfaceView;

    .line 16
    .line 17
    invoke-static {v1}, Le0/i;->f(Landroid/view/SurfaceView;)Landroid/view/AttachedSurfaceControl;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    if-nez v1, :cond_0

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    invoke-static {}, Le1/y;->a()Landroid/window/SurfaceSyncGroup;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    iput-object v2, v0, LE/d;->h:Ljava/lang/Object;

    .line 29
    .line 30
    new-instance v0, Le1/C;

    .line 31
    .line 32
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 33
    .line 34
    .line 35
    invoke-static {v2, v1, v0}, Le1/y;->d(Landroid/window/SurfaceSyncGroup;Landroid/view/AttachedSurfaceControl;Le1/C;)Z

    .line 36
    .line 37
    .line 38
    move-result v0

    .line 39
    invoke-static {v0}, LY/l;->i(Z)V

    .line 40
    .line 41
    .line 42
    iget-object v0, p0, LM/m;->j:Ljava/lang/Object;

    .line 43
    .line 44
    check-cast v0, LE/x;

    .line 45
    .line 46
    invoke-virtual {v0}, LE/x;->run()V

    .line 47
    .line 48
    .line 49
    invoke-static {}, LE/l0;->d()Landroid/view/SurfaceControl$Transaction;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    invoke-static {v1, v0}, Le0/i;->n(Landroid/view/AttachedSurfaceControl;Landroid/view/SurfaceControl$Transaction;)V

    .line 54
    .line 55
    .line 56
    :goto_0
    return-void

    .line 57
    :pswitch_0
    iget-object v0, p0, LM/m;->h:Ljava/lang/Object;

    .line 58
    .line 59
    check-cast v0, Ld0/P;

    .line 60
    .line 61
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 62
    .line 63
    .line 64
    iget-object v1, p0, LM/m;->i:Ljava/lang/Object;

    .line 65
    .line 66
    check-cast v1, LG1/D;

    .line 67
    .line 68
    invoke-virtual {v1}, LG1/D;->g()LG1/Y;

    .line 69
    .line 70
    .line 71
    move-result-object v1

    .line 72
    iget-object v0, v0, Ld0/P;->c:Le0/e;

    .line 73
    .line 74
    iget-object v2, v0, Le0/e;->m:LV/N;

    .line 75
    .line 76
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 77
    .line 78
    .line 79
    iget-object v0, v0, Le0/e;->j:Le0/d;

    .line 80
    .line 81
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 82
    .line 83
    .line 84
    invoke-static {v1}, LG1/G;->j(Ljava/util/Collection;)LG1/G;

    .line 85
    .line 86
    .line 87
    move-result-object v3

    .line 88
    iput-object v3, v0, Le0/d;->c:Ljava/lang/Object;

    .line 89
    .line 90
    invoke-virtual {v1}, Ljava/util/AbstractCollection;->isEmpty()Z

    .line 91
    .line 92
    .line 93
    move-result v3

    .line 94
    if-nez v3, :cond_1

    .line 95
    .line 96
    const/4 v3, 0x0

    .line 97
    invoke-virtual {v1, v3}, LG1/Y;->get(I)Ljava/lang/Object;

    .line 98
    .line 99
    .line 100
    move-result-object v1

    .line 101
    check-cast v1, Ln0/A;

    .line 102
    .line 103
    iput-object v1, v0, Le0/d;->f:Ljava/lang/Object;

    .line 104
    .line 105
    iget-object v1, p0, LM/m;->j:Ljava/lang/Object;

    .line 106
    .line 107
    check-cast v1, Ln0/A;

    .line 108
    .line 109
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 110
    .line 111
    .line 112
    iput-object v1, v0, Le0/d;->g:Ljava/lang/Object;

    .line 113
    .line 114
    :cond_1
    iget-object v1, v0, Le0/d;->e:Ljava/lang/Object;

    .line 115
    .line 116
    check-cast v1, Ln0/A;

    .line 117
    .line 118
    if-nez v1, :cond_2

    .line 119
    .line 120
    iget-object v1, v0, Le0/d;->c:Ljava/lang/Object;

    .line 121
    .line 122
    check-cast v1, LG1/G;

    .line 123
    .line 124
    iget-object v3, v0, Le0/d;->f:Ljava/lang/Object;

    .line 125
    .line 126
    check-cast v3, Ln0/A;

    .line 127
    .line 128
    iget-object v4, v0, Le0/d;->b:Ljava/lang/Object;

    .line 129
    .line 130
    check-cast v4, LV/Q;

    .line 131
    .line 132
    invoke-static {v2, v1, v3, v4}, Le0/d;->f(LV/N;LG1/G;Ln0/A;LV/Q;)Ln0/A;

    .line 133
    .line 134
    .line 135
    move-result-object v1

    .line 136
    iput-object v1, v0, Le0/d;->e:Ljava/lang/Object;

    .line 137
    .line 138
    :cond_2
    check-cast v2, Ld0/D;

    .line 139
    .line 140
    invoke-virtual {v2}, Ld0/D;->B()LV/T;

    .line 141
    .line 142
    .line 143
    move-result-object v1

    .line 144
    invoke-virtual {v0, v1}, Le0/d;->l(LV/T;)V

    .line 145
    .line 146
    .line 147
    return-void

    .line 148
    :pswitch_1
    iget-object v0, p0, LM/m;->h:Ljava/lang/Object;

    .line 149
    .line 150
    check-cast v0, LE/d;

    .line 151
    .line 152
    iget-object v1, p0, LM/m;->i:Ljava/lang/Object;

    .line 153
    .line 154
    check-cast v1, Landroid/support/v4/media/session/b;

    .line 155
    .line 156
    iget-object v2, p0, LM/m;->j:Ljava/lang/Object;

    .line 157
    .line 158
    check-cast v2, Ljava/util/concurrent/ThreadPoolExecutor;

    .line 159
    .line 160
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 161
    .line 162
    .line 163
    :try_start_0
    iget-object v0, v0, LE/d;->h:Ljava/lang/Object;

    .line 164
    .line 165
    check-cast v0, Landroid/content/Context;

    .line 166
    .line 167
    invoke-static {v0}, Ly2/l;->w(Landroid/content/Context;)LM/t;

    .line 168
    .line 169
    .line 170
    move-result-object v0

    .line 171
    if-eqz v0, :cond_3

    .line 172
    .line 173
    iget-object v3, v0, LM/g;->b:Ljava/lang/Object;

    .line 174
    .line 175
    check-cast v3, LM/j;

    .line 176
    .line 177
    check-cast v3, LM/s;

    .line 178
    .line 179
    iget-object v4, v3, LM/s;->j:Ljava/lang/Object;

    .line 180
    .line 181
    monitor-enter v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 182
    :try_start_1
    iput-object v2, v3, LM/s;->l:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 183
    .line 184
    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 185
    :try_start_2
    iget-object v0, v0, LM/g;->b:Ljava/lang/Object;

    .line 186
    .line 187
    check-cast v0, LM/j;

    .line 188
    .line 189
    new-instance v3, LM/n;

    .line 190
    .line 191
    invoke-direct {v3, v1, v2}, LM/n;-><init>(Landroid/support/v4/media/session/b;Ljava/util/concurrent/ThreadPoolExecutor;)V

    .line 192
    .line 193
    .line 194
    invoke-interface {v0, v3}, LM/j;->b(Landroid/support/v4/media/session/b;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 195
    .line 196
    .line 197
    goto :goto_2

    .line 198
    :catchall_0
    move-exception v0

    .line 199
    goto :goto_1

    .line 200
    :catchall_1
    move-exception v0

    .line 201
    :try_start_3
    monitor-exit v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 202
    :try_start_4
    throw v0

    .line 203
    :cond_3
    new-instance v0, Ljava/lang/RuntimeException;

    .line 204
    .line 205
    const-string v3, "EmojiCompat font provider not available on this device."

    .line 206
    .line 207
    invoke-direct {v0, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 208
    .line 209
    .line 210
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 211
    :goto_1
    invoke-virtual {v1, v0}, Landroid/support/v4/media/session/b;->H(Ljava/lang/Throwable;)V

    .line 212
    .line 213
    .line 214
    invoke-virtual {v2}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdown()V

    .line 215
    .line 216
    .line 217
    :goto_2
    return-void

    .line 218
    nop

    .line 219
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
