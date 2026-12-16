.class public final synthetic Ld0/U;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;

.field public final synthetic j:Ljava/lang/Object;

.field public final synthetic k:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 1
    iput p5, p0, Ld0/U;->g:I

    iput-object p1, p0, Ld0/U;->h:Ljava/lang/Object;

    iput-object p2, p0, Ld0/U;->i:Ljava/lang/Object;

    iput-object p3, p0, Ld0/U;->j:Ljava/lang/Object;

    iput-object p4, p0, Ld0/U;->k:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 1
    iget v0, p0, Ld0/U;->g:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Ld0/U;->h:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v0, Landroid/media/AudioTrack;

    .line 9
    .line 10
    iget-object v1, p0, Ld0/U;->i:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast v1, LE/d;

    .line 13
    .line 14
    iget-object v2, p0, Ld0/U;->j:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast v2, Landroid/os/Handler;

    .line 17
    .line 18
    iget-object v3, p0, Ld0/U;->k:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast v3, Lf0/j;

    .line 21
    .line 22
    const/4 v4, 0x0

    .line 23
    :try_start_0
    invoke-virtual {v0}, Landroid/media/AudioTrack;->flush()V

    .line 24
    .line 25
    .line 26
    invoke-virtual {v0}, Landroid/media/AudioTrack;->release()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 27
    .line 28
    .line 29
    if-eqz v1, :cond_0

    .line 30
    .line 31
    invoke-virtual {v2}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    .line 40
    .line 41
    .line 42
    move-result v0

    .line 43
    if-eqz v0, :cond_0

    .line 44
    .line 45
    new-instance v0, LY/m;

    .line 46
    .line 47
    const/4 v5, 0x6

    .line 48
    invoke-direct {v0, v1, v5, v3}, LY/m;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 49
    .line 50
    .line 51
    invoke-virtual {v2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 52
    .line 53
    .line 54
    :cond_0
    sget-object v0, Lf0/A;->j0:Ljava/lang/Object;

    .line 55
    .line 56
    monitor-enter v0

    .line 57
    :try_start_1
    sget v1, Lf0/A;->l0:I

    .line 58
    .line 59
    add-int/lit8 v1, v1, -0x1

    .line 60
    .line 61
    sput v1, Lf0/A;->l0:I

    .line 62
    .line 63
    if-nez v1, :cond_1

    .line 64
    .line 65
    sget-object v1, Lf0/A;->k0:Ljava/util/concurrent/ScheduledExecutorService;

    .line 66
    .line 67
    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 68
    .line 69
    .line 70
    sput-object v4, Lf0/A;->k0:Ljava/util/concurrent/ScheduledExecutorService;

    .line 71
    .line 72
    goto :goto_0

    .line 73
    :catchall_0
    move-exception v1

    .line 74
    goto :goto_1

    .line 75
    :cond_1
    :goto_0
    monitor-exit v0

    .line 76
    return-void

    .line 77
    :goto_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 78
    throw v1

    .line 79
    :catchall_1
    move-exception v0

    .line 80
    if-eqz v1, :cond_2

    .line 81
    .line 82
    invoke-virtual {v2}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    .line 83
    .line 84
    .line 85
    move-result-object v5

    .line 86
    invoke-virtual {v5}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    .line 87
    .line 88
    .line 89
    move-result-object v5

    .line 90
    invoke-virtual {v5}, Ljava/lang/Thread;->isAlive()Z

    .line 91
    .line 92
    .line 93
    move-result v5

    .line 94
    if-eqz v5, :cond_2

    .line 95
    .line 96
    new-instance v5, LY/m;

    .line 97
    .line 98
    const/4 v6, 0x6

    .line 99
    invoke-direct {v5, v1, v6, v3}, LY/m;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 100
    .line 101
    .line 102
    invoke-virtual {v2, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 103
    .line 104
    .line 105
    :cond_2
    sget-object v1, Lf0/A;->j0:Ljava/lang/Object;

    .line 106
    .line 107
    monitor-enter v1

    .line 108
    :try_start_2
    sget v2, Lf0/A;->l0:I

    .line 109
    .line 110
    add-int/lit8 v2, v2, -0x1

    .line 111
    .line 112
    sput v2, Lf0/A;->l0:I

    .line 113
    .line 114
    if-nez v2, :cond_3

    .line 115
    .line 116
    sget-object v2, Lf0/A;->k0:Ljava/util/concurrent/ScheduledExecutorService;

    .line 117
    .line 118
    invoke-interface {v2}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 119
    .line 120
    .line 121
    sput-object v4, Lf0/A;->k0:Ljava/util/concurrent/ScheduledExecutorService;

    .line 122
    .line 123
    goto :goto_2

    .line 124
    :catchall_2
    move-exception v0

    .line 125
    goto :goto_3

    .line 126
    :cond_3
    :goto_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 127
    throw v0

    .line 128
    :goto_3
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 129
    throw v0

    .line 130
    :pswitch_0
    iget-object v0, p0, Ld0/U;->h:Ljava/lang/Object;

    .line 131
    .line 132
    check-cast v0, Ld0/W;

    .line 133
    .line 134
    iget-object v0, v0, Ld0/W;->h:Ld0/Z;

    .line 135
    .line 136
    iget-object v0, v0, Ld0/Z;->h:Le0/e;

    .line 137
    .line 138
    iget-object v1, p0, Ld0/U;->i:Ljava/lang/Object;

    .line 139
    .line 140
    check-cast v1, Landroid/util/Pair;

    .line 141
    .line 142
    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 143
    .line 144
    check-cast v2, Ljava/lang/Integer;

    .line 145
    .line 146
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 147
    .line 148
    .line 149
    move-result v2

    .line 150
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 151
    .line 152
    check-cast v1, Ln0/A;

    .line 153
    .line 154
    iget-object v3, p0, Ld0/U;->j:Ljava/lang/Object;

    .line 155
    .line 156
    check-cast v3, Ln0/r;

    .line 157
    .line 158
    iget-object v4, p0, Ld0/U;->k:Ljava/lang/Object;

    .line 159
    .line 160
    check-cast v4, Ln0/w;

    .line 161
    .line 162
    invoke-virtual {v0, v2, v1, v3, v4}, Le0/e;->D(ILn0/A;Ln0/r;Ln0/w;)V

    .line 163
    .line 164
    .line 165
    return-void

    .line 166
    :pswitch_1
    iget-object v0, p0, Ld0/U;->h:Ljava/lang/Object;

    .line 167
    .line 168
    check-cast v0, Ld0/W;

    .line 169
    .line 170
    iget-object v0, v0, Ld0/W;->h:Ld0/Z;

    .line 171
    .line 172
    iget-object v0, v0, Ld0/Z;->h:Le0/e;

    .line 173
    .line 174
    iget-object v1, p0, Ld0/U;->i:Ljava/lang/Object;

    .line 175
    .line 176
    check-cast v1, Landroid/util/Pair;

    .line 177
    .line 178
    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 179
    .line 180
    check-cast v2, Ljava/lang/Integer;

    .line 181
    .line 182
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 183
    .line 184
    .line 185
    move-result v2

    .line 186
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 187
    .line 188
    check-cast v1, Ln0/A;

    .line 189
    .line 190
    iget-object v3, p0, Ld0/U;->j:Ljava/lang/Object;

    .line 191
    .line 192
    check-cast v3, Ln0/r;

    .line 193
    .line 194
    iget-object v4, p0, Ld0/U;->k:Ljava/lang/Object;

    .line 195
    .line 196
    check-cast v4, Ln0/w;

    .line 197
    .line 198
    invoke-virtual {v0, v2, v1, v3, v4}, Le0/e;->x(ILn0/A;Ln0/r;Ln0/w;)V

    .line 199
    .line 200
    .line 201
    return-void

    .line 202
    :pswitch_2
    iget-object v0, p0, Ld0/U;->h:Ljava/lang/Object;

    .line 203
    .line 204
    check-cast v0, Ld0/W;

    .line 205
    .line 206
    iget-object v0, v0, Ld0/W;->h:Ld0/Z;

    .line 207
    .line 208
    iget-object v0, v0, Ld0/Z;->h:Le0/e;

    .line 209
    .line 210
    iget-object v1, p0, Ld0/U;->i:Ljava/lang/Object;

    .line 211
    .line 212
    check-cast v1, Landroid/util/Pair;

    .line 213
    .line 214
    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 215
    .line 216
    check-cast v2, Ljava/lang/Integer;

    .line 217
    .line 218
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 219
    .line 220
    .line 221
    move-result v2

    .line 222
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 223
    .line 224
    check-cast v1, Ln0/A;

    .line 225
    .line 226
    iget-object v3, p0, Ld0/U;->j:Ljava/lang/Object;

    .line 227
    .line 228
    check-cast v3, Ln0/r;

    .line 229
    .line 230
    iget-object v4, p0, Ld0/U;->k:Ljava/lang/Object;

    .line 231
    .line 232
    check-cast v4, Ln0/w;

    .line 233
    .line 234
    invoke-virtual {v0, v2, v1, v3, v4}, Le0/e;->g(ILn0/A;Ln0/r;Ln0/w;)V

    .line 235
    .line 236
    .line 237
    return-void

    .line 238
    nop

    .line 239
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
