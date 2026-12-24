.class public final Lx2/u;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LD2/H;


# instance fields
.field public final g:J

.field public h:Z

.field public final i:LD2/h;

.field public final j:LD2/h;

.field public k:Z

.field public final synthetic l:Lx2/w;


# direct methods
.method public constructor <init>(Lx2/w;JZ)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lx2/u;->l:Lx2/w;

    .line 5
    .line 6
    iput-wide p2, p0, Lx2/u;->g:J

    .line 7
    .line 8
    iput-boolean p4, p0, Lx2/u;->h:Z

    .line 9
    .line 10
    new-instance p1, LD2/h;

    .line 11
    .line 12
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 13
    .line 14
    .line 15
    iput-object p1, p0, Lx2/u;->i:LD2/h;

    .line 16
    .line 17
    new-instance p1, LD2/h;

    .line 18
    .line 19
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 20
    .line 21
    .line 22
    iput-object p1, p0, Lx2/u;->j:LD2/h;

    .line 23
    .line 24
    return-void
.end method


# virtual methods
.method public final b()LD2/J;
    .locals 1

    .line 1
    iget-object v0, p0, Lx2/u;->l:Lx2/w;

    .line 2
    .line 3
    iget-object v0, v0, Lx2/w;->k:Lx2/v;

    .line 4
    .line 5
    return-object v0
.end method

.method public final close()V
    .locals 5

    .line 1
    iget-object v0, p0, Lx2/u;->l:Lx2/w;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    const/4 v1, 0x1

    .line 5
    :try_start_0
    iput-boolean v1, p0, Lx2/u;->k:Z

    .line 6
    .line 7
    iget-object v1, p0, Lx2/u;->j:LD2/h;

    .line 8
    .line 9
    iget-wide v2, v1, LD2/h;->h:J

    .line 10
    .line 11
    invoke-virtual {v1, v2, v3}, LD2/h;->A(J)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 15
    .line 16
    .line 17
    monitor-exit v0

    .line 18
    const-wide/16 v0, 0x0

    .line 19
    .line 20
    cmp-long v4, v2, v0

    .line 21
    .line 22
    if-lez v4, :cond_0

    .line 23
    .line 24
    sget-object v0, Lr2/b;->a:[B

    .line 25
    .line 26
    iget-object v0, p0, Lx2/u;->l:Lx2/w;

    .line 27
    .line 28
    iget-object v0, v0, Lx2/w;->b:Lx2/o;

    .line 29
    .line 30
    invoke-virtual {v0, v2, v3}, Lx2/o;->j(J)V

    .line 31
    .line 32
    .line 33
    :cond_0
    iget-object v0, p0, Lx2/u;->l:Lx2/w;

    .line 34
    .line 35
    invoke-virtual {v0}, Lx2/w;->a()V

    .line 36
    .line 37
    .line 38
    return-void

    .line 39
    :catchall_0
    move-exception v1

    .line 40
    monitor-exit v0

    .line 41
    throw v1
.end method

.method public final g(LD2/h;J)J
    .locals 16

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v0, p1

    .line 4
    .line 5
    move-wide/from16 v2, p2

    .line 6
    .line 7
    const-string v4, "sink"

    .line 8
    .line 9
    invoke-static {v0, v4}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    const-wide/16 v4, 0x0

    .line 13
    .line 14
    cmp-long v6, v2, v4

    .line 15
    .line 16
    if-ltz v6, :cond_9

    .line 17
    .line 18
    :goto_0
    iget-object v6, v1, Lx2/u;->l:Lx2/w;

    .line 19
    .line 20
    monitor-enter v6

    .line 21
    :try_start_0
    iget-object v7, v6, Lx2/w;->k:Lx2/v;

    .line 22
    .line 23
    invoke-virtual {v7}, LD2/e;->h()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 24
    .line 25
    .line 26
    :try_start_1
    invoke-virtual {v6}, Lx2/w;->f()I

    .line 27
    .line 28
    .line 29
    move-result v7

    .line 30
    if-eqz v7, :cond_0

    .line 31
    .line 32
    iget-boolean v7, v1, Lx2/u;->h:Z

    .line 33
    .line 34
    if-nez v7, :cond_0

    .line 35
    .line 36
    iget-object v7, v6, Lx2/w;->n:Ljava/io/IOException;

    .line 37
    .line 38
    if-nez v7, :cond_1

    .line 39
    .line 40
    new-instance v7, Lx2/B;

    .line 41
    .line 42
    invoke-virtual {v6}, Lx2/w;->f()I

    .line 43
    .line 44
    .line 45
    move-result v8

    .line 46
    invoke-static {v8}, LE/h;->p(I)V

    .line 47
    .line 48
    .line 49
    invoke-direct {v7, v8}, Lx2/B;-><init>(I)V

    .line 50
    .line 51
    .line 52
    goto :goto_1

    .line 53
    :catchall_0
    move-exception v0

    .line 54
    goto :goto_3

    .line 55
    :cond_0
    const/4 v7, 0x0

    .line 56
    :cond_1
    :goto_1
    iget-boolean v8, v1, Lx2/u;->k:Z

    .line 57
    .line 58
    if-nez v8, :cond_8

    .line 59
    .line 60
    iget-object v8, v1, Lx2/u;->j:LD2/h;

    .line 61
    .line 62
    iget-wide v9, v8, LD2/h;->h:J

    .line 63
    .line 64
    const-wide/16 v11, -0x1

    .line 65
    .line 66
    const/4 v13, 0x0

    .line 67
    cmp-long v14, v9, v4

    .line 68
    .line 69
    if-lez v14, :cond_2

    .line 70
    .line 71
    invoke-static {v2, v3, v9, v10}, Ljava/lang/Math;->min(JJ)J

    .line 72
    .line 73
    .line 74
    move-result-wide v9

    .line 75
    invoke-virtual {v8, v0, v9, v10}, LD2/h;->g(LD2/h;J)J

    .line 76
    .line 77
    .line 78
    move-result-wide v8

    .line 79
    iget-wide v14, v6, Lx2/w;->c:J

    .line 80
    .line 81
    add-long/2addr v14, v8

    .line 82
    iput-wide v14, v6, Lx2/w;->c:J

    .line 83
    .line 84
    iget-wide v4, v6, Lx2/w;->d:J

    .line 85
    .line 86
    sub-long/2addr v14, v4

    .line 87
    if-nez v7, :cond_4

    .line 88
    .line 89
    iget-object v4, v6, Lx2/w;->b:Lx2/o;

    .line 90
    .line 91
    iget-object v4, v4, Lx2/o;->v:Lx2/A;

    .line 92
    .line 93
    invoke-virtual {v4}, Lx2/A;->a()I

    .line 94
    .line 95
    .line 96
    move-result v4

    .line 97
    div-int/lit8 v4, v4, 0x2

    .line 98
    .line 99
    int-to-long v4, v4

    .line 100
    cmp-long v10, v14, v4

    .line 101
    .line 102
    if-ltz v10, :cond_4

    .line 103
    .line 104
    iget-object v4, v6, Lx2/w;->b:Lx2/o;

    .line 105
    .line 106
    iget v5, v6, Lx2/w;->a:I

    .line 107
    .line 108
    invoke-virtual {v4, v5, v14, v15}, Lx2/o;->n(IJ)V

    .line 109
    .line 110
    .line 111
    iget-wide v4, v6, Lx2/w;->c:J

    .line 112
    .line 113
    iput-wide v4, v6, Lx2/w;->d:J

    .line 114
    .line 115
    goto :goto_2

    .line 116
    :cond_2
    iget-boolean v4, v1, Lx2/u;->h:Z

    .line 117
    .line 118
    if-nez v4, :cond_3

    .line 119
    .line 120
    if-nez v7, :cond_3

    .line 121
    .line 122
    invoke-virtual {v6}, Lx2/w;->l()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 123
    .line 124
    .line 125
    const/4 v13, 0x1

    .line 126
    :cond_3
    move-wide v8, v11

    .line 127
    :cond_4
    :goto_2
    :try_start_2
    iget-object v4, v6, Lx2/w;->k:Lx2/v;

    .line 128
    .line 129
    invoke-virtual {v4}, Lx2/v;->k()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 130
    .line 131
    .line 132
    monitor-exit v6

    .line 133
    if-eqz v13, :cond_5

    .line 134
    .line 135
    const-wide/16 v4, 0x0

    .line 136
    .line 137
    goto :goto_0

    .line 138
    :cond_5
    cmp-long v0, v8, v11

    .line 139
    .line 140
    if-eqz v0, :cond_6

    .line 141
    .line 142
    return-wide v8

    .line 143
    :cond_6
    if-nez v7, :cond_7

    .line 144
    .line 145
    return-wide v11

    .line 146
    :cond_7
    throw v7

    .line 147
    :catchall_1
    move-exception v0

    .line 148
    goto :goto_4

    .line 149
    :cond_8
    :try_start_3
    new-instance v0, Ljava/io/IOException;

    .line 150
    .line 151
    const-string v2, "stream closed"

    .line 152
    .line 153
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 154
    .line 155
    .line 156
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 157
    :goto_3
    :try_start_4
    iget-object v2, v6, Lx2/w;->k:Lx2/v;

    .line 158
    .line 159
    invoke-virtual {v2}, Lx2/v;->k()V

    .line 160
    .line 161
    .line 162
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 163
    :goto_4
    monitor-exit v6

    .line 164
    throw v0

    .line 165
    :cond_9
    const-string v0, "byteCount < 0: "

    .line 166
    .line 167
    invoke-static {v0, v2, v3}, LE/h;->m(Ljava/lang/String;J)Ljava/lang/String;

    .line 168
    .line 169
    .line 170
    move-result-object v0

    .line 171
    new-instance v2, Ljava/lang/IllegalArgumentException;

    .line 172
    .line 173
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 174
    .line 175
    .line 176
    move-result-object v0

    .line 177
    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 178
    .line 179
    .line 180
    throw v2
.end method
