.class public final Lh/e;
.super Landroid/os/Handler;
.source "SourceFile"


# instance fields
.field public final synthetic a:I

.field public b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    iput v0, p0, Lh/e;->a:I

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method public constructor <init>(Lk0/f;Landroid/os/Looper;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lh/e;->a:I

    .line 2
    iput-object p1, p0, Lh/e;->b:Ljava/lang/Object;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .locals 11

    .line 1
    iget v0, p0, Lh/e;->a:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lh/e;->b:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v0, Lk0/f;

    .line 9
    .line 10
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    iget v1, p1, Landroid/os/Message;->what:I

    .line 14
    .line 15
    const/4 v2, 0x1

    .line 16
    const/4 v3, 0x0

    .line 17
    if-eq v1, v2, :cond_9

    .line 18
    .line 19
    const/4 v2, 0x2

    .line 20
    if-eq v1, v2, :cond_6

    .line 21
    .line 22
    const/4 v2, 0x3

    .line 23
    if-eq v1, v2, :cond_5

    .line 24
    .line 25
    const/4 v2, 0x4

    .line 26
    if-eq v1, v2, :cond_2

    .line 27
    .line 28
    iget-object v1, v0, Lk0/f;->d:Ljava/util/concurrent/atomic/AtomicReference;

    .line 29
    .line 30
    new-instance v2, Ljava/lang/IllegalStateException;

    .line 31
    .line 32
    iget p1, p1, Landroid/os/Message;->what:I

    .line 33
    .line 34
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    invoke-direct {v2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    :cond_0
    invoke-virtual {v1, v3, v2}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 42
    .line 43
    .line 44
    move-result p1

    .line 45
    if-eqz p1, :cond_1

    .line 46
    .line 47
    goto/16 :goto_2

    .line 48
    .line 49
    :cond_1
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    move-result-object p1

    .line 53
    if-eqz p1, :cond_0

    .line 54
    .line 55
    goto/16 :goto_2

    .line 56
    .line 57
    :cond_2
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 58
    .line 59
    check-cast p1, Landroid/os/Bundle;

    .line 60
    .line 61
    :try_start_0
    iget-object v1, v0, Lk0/f;->a:Landroid/media/MediaCodec;

    .line 62
    .line 63
    invoke-virtual {v1, p1}, Landroid/media/MediaCodec;->setParameters(Landroid/os/Bundle;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 64
    .line 65
    .line 66
    goto/16 :goto_2

    .line 67
    .line 68
    :catch_0
    move-exception p1

    .line 69
    iget-object v1, v0, Lk0/f;->d:Ljava/util/concurrent/atomic/AtomicReference;

    .line 70
    .line 71
    :cond_3
    invoke-virtual {v1, v3, p1}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 72
    .line 73
    .line 74
    move-result v0

    .line 75
    if-eqz v0, :cond_4

    .line 76
    .line 77
    goto :goto_2

    .line 78
    :cond_4
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    move-result-object v0

    .line 82
    if-eqz v0, :cond_3

    .line 83
    .line 84
    goto :goto_2

    .line 85
    :cond_5
    iget-object p1, v0, Lk0/f;->e:LB1/k;

    .line 86
    .line 87
    invoke-virtual {p1}, LB1/k;->e()Z

    .line 88
    .line 89
    .line 90
    goto :goto_2

    .line 91
    :cond_6
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 92
    .line 93
    move-object v1, p1

    .line 94
    check-cast v1, Lk0/e;

    .line 95
    .line 96
    iget v5, v1, Lk0/e;->a:I

    .line 97
    .line 98
    iget-object v7, v1, Lk0/e;->c:Landroid/media/MediaCodec$CryptoInfo;

    .line 99
    .line 100
    iget-wide v8, v1, Lk0/e;->d:J

    .line 101
    .line 102
    iget v10, v1, Lk0/e;->e:I

    .line 103
    .line 104
    :try_start_1
    sget-object p1, Lk0/f;->h:Ljava/lang/Object;

    .line 105
    .line 106
    monitor-enter p1
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    .line 107
    :try_start_2
    iget-object v4, v0, Lk0/f;->a:Landroid/media/MediaCodec;

    .line 108
    .line 109
    const/4 v6, 0x0

    .line 110
    invoke-virtual/range {v4 .. v10}, Landroid/media/MediaCodec;->queueSecureInputBuffer(IILandroid/media/MediaCodec$CryptoInfo;JI)V

    .line 111
    .line 112
    .line 113
    monitor-exit p1

    .line 114
    goto :goto_0

    .line 115
    :catchall_0
    move-exception v2

    .line 116
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 117
    :try_start_3
    throw v2
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_1

    .line 118
    :catch_1
    move-exception p1

    .line 119
    move-object v2, p1

    .line 120
    iget-object v4, v0, Lk0/f;->d:Ljava/util/concurrent/atomic/AtomicReference;

    .line 121
    .line 122
    :cond_7
    invoke-virtual {v4, v3, v2}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 123
    .line 124
    .line 125
    move-result p1

    .line 126
    if-eqz p1, :cond_8

    .line 127
    .line 128
    goto :goto_0

    .line 129
    :cond_8
    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 130
    .line 131
    .line 132
    move-result-object p1

    .line 133
    if-eqz p1, :cond_7

    .line 134
    .line 135
    :goto_0
    move-object v3, v1

    .line 136
    goto :goto_2

    .line 137
    :cond_9
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 138
    .line 139
    move-object v1, p1

    .line 140
    check-cast v1, Lk0/e;

    .line 141
    .line 142
    iget v5, v1, Lk0/e;->a:I

    .line 143
    .line 144
    iget v7, v1, Lk0/e;->b:I

    .line 145
    .line 146
    iget-wide v8, v1, Lk0/e;->d:J

    .line 147
    .line 148
    iget v10, v1, Lk0/e;->e:I

    .line 149
    .line 150
    :try_start_4
    iget-object v4, v0, Lk0/f;->a:Landroid/media/MediaCodec;

    .line 151
    .line 152
    const/4 v6, 0x0

    .line 153
    invoke-virtual/range {v4 .. v10}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_2

    .line 154
    .line 155
    .line 156
    goto :goto_1

    .line 157
    :catch_2
    move-exception p1

    .line 158
    move-object v2, p1

    .line 159
    iget-object v0, v0, Lk0/f;->d:Ljava/util/concurrent/atomic/AtomicReference;

    .line 160
    .line 161
    :cond_a
    invoke-virtual {v0, v3, v2}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 162
    .line 163
    .line 164
    move-result p1

    .line 165
    if-eqz p1, :cond_b

    .line 166
    .line 167
    goto :goto_1

    .line 168
    :cond_b
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 169
    .line 170
    .line 171
    move-result-object p1

    .line 172
    if-eqz p1, :cond_a

    .line 173
    .line 174
    :goto_1
    goto :goto_0

    .line 175
    :goto_2
    if-eqz v3, :cond_c

    .line 176
    .line 177
    invoke-static {v3}, Lk0/f;->c(Lk0/e;)V

    .line 178
    .line 179
    .line 180
    :cond_c
    return-void

    .line 181
    :pswitch_0
    iget v0, p1, Landroid/os/Message;->what:I

    .line 182
    .line 183
    const/4 v1, -0x3

    .line 184
    if-eq v0, v1, :cond_e

    .line 185
    .line 186
    const/4 v1, -0x2

    .line 187
    if-eq v0, v1, :cond_e

    .line 188
    .line 189
    const/4 v1, -0x1

    .line 190
    if-eq v0, v1, :cond_e

    .line 191
    .line 192
    const/4 v1, 0x1

    .line 193
    if-eq v0, v1, :cond_d

    .line 194
    .line 195
    goto :goto_3

    .line 196
    :cond_d
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 197
    .line 198
    check-cast p1, Landroid/content/DialogInterface;

    .line 199
    .line 200
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 201
    .line 202
    .line 203
    goto :goto_3

    .line 204
    :cond_e
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 205
    .line 206
    check-cast v0, Landroid/content/DialogInterface$OnClickListener;

    .line 207
    .line 208
    iget-object v1, p0, Lh/e;->b:Ljava/lang/Object;

    .line 209
    .line 210
    check-cast v1, Ljava/lang/ref/WeakReference;

    .line 211
    .line 212
    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 213
    .line 214
    .line 215
    move-result-object v1

    .line 216
    check-cast v1, Landroid/content/DialogInterface;

    .line 217
    .line 218
    iget p1, p1, Landroid/os/Message;->what:I

    .line 219
    .line 220
    invoke-interface {v0, v1, p1}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    .line 221
    .line 222
    .line 223
    :goto_3
    return-void

    .line 224
    nop

    .line 225
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
