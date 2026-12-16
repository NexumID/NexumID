.class public final Ld0/m;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lh/l;

.field public final b:Lh/M;

.field public c:Z


# direct methods
.method public constructor <init>(Lh/l;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Ld0/m;->a:Lh/l;

    .line 5
    .line 6
    new-instance v0, Lh/M;

    .line 7
    .line 8
    invoke-direct {v0, p1}, Lh/M;-><init>(Ljava/lang/Object;)V

    .line 9
    .line 10
    .line 11
    iput-object v0, p0, Ld0/m;->b:Lh/M;

    .line 12
    .line 13
    return-void
.end method


# virtual methods
.method public final a(Landroid/os/Handler;Ld0/A;Ld0/A;Ld0/A;Ld0/A;)[Ld0/f;
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    new-instance v1, Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 6
    .line 7
    .line 8
    iget-boolean v5, v0, Ld0/m;->c:Z

    .line 9
    .line 10
    new-instance v8, Lt0/g;

    .line 11
    .line 12
    iget-object v11, v0, Ld0/m;->b:Lh/M;

    .line 13
    .line 14
    iget-object v10, v0, Ld0/m;->a:Lh/l;

    .line 15
    .line 16
    move-object v2, v8

    .line 17
    move-object v3, v10

    .line 18
    move-object v4, v11

    .line 19
    move-object/from16 v6, p1

    .line 20
    .line 21
    move-object/from16 v7, p2

    .line 22
    .line 23
    invoke-direct/range {v2 .. v7}, Lt0/g;-><init>(Lh/l;Lk0/k;ZLandroid/os/Handler;Ld0/A;)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    new-instance v2, Lf0/t;

    .line 30
    .line 31
    invoke-direct {v2, v10}, Lf0/t;-><init>(Lh/l;)V

    .line 32
    .line 33
    .line 34
    iget-boolean v3, v2, Lf0/t;->a:Z

    .line 35
    .line 36
    const/4 v4, 0x1

    .line 37
    xor-int/2addr v3, v4

    .line 38
    invoke-static {v3}, LY/l;->i(Z)V

    .line 39
    .line 40
    .line 41
    iput-boolean v4, v2, Lf0/t;->a:Z

    .line 42
    .line 43
    iget-object v3, v2, Lf0/t;->c:Ljava/lang/Object;

    .line 44
    .line 45
    check-cast v3, LE/o;

    .line 46
    .line 47
    const/4 v4, 0x0

    .line 48
    if-nez v3, :cond_0

    .line 49
    .line 50
    new-instance v3, LE/o;

    .line 51
    .line 52
    new-array v5, v4, [LW/d;

    .line 53
    .line 54
    new-instance v6, Lf0/E;

    .line 55
    .line 56
    invoke-direct {v6}, Lf0/E;-><init>()V

    .line 57
    .line 58
    .line 59
    new-instance v7, LW/g;

    .line 60
    .line 61
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 62
    .line 63
    .line 64
    const/high16 v8, 0x3f800000    # 1.0f

    .line 65
    .line 66
    iput v8, v7, LW/g;->c:F

    .line 67
    .line 68
    iput v8, v7, LW/g;->d:F

    .line 69
    .line 70
    sget-object v8, LW/b;->e:LW/b;

    .line 71
    .line 72
    iput-object v8, v7, LW/g;->e:LW/b;

    .line 73
    .line 74
    iput-object v8, v7, LW/g;->f:LW/b;

    .line 75
    .line 76
    iput-object v8, v7, LW/g;->g:LW/b;

    .line 77
    .line 78
    iput-object v8, v7, LW/g;->h:LW/b;

    .line 79
    .line 80
    sget-object v8, LW/d;->a:Ljava/nio/ByteBuffer;

    .line 81
    .line 82
    iput-object v8, v7, LW/g;->k:Ljava/nio/ByteBuffer;

    .line 83
    .line 84
    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    .line 85
    .line 86
    .line 87
    move-result-object v9

    .line 88
    iput-object v9, v7, LW/g;->l:Ljava/nio/ShortBuffer;

    .line 89
    .line 90
    iput-object v8, v7, LW/g;->m:Ljava/nio/ByteBuffer;

    .line 91
    .line 92
    const/4 v8, -0x1

    .line 93
    iput v8, v7, LW/g;->b:I

    .line 94
    .line 95
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 96
    .line 97
    .line 98
    array-length v8, v5

    .line 99
    add-int/lit8 v8, v8, 0x2

    .line 100
    .line 101
    new-array v8, v8, [LW/d;

    .line 102
    .line 103
    iput-object v8, v3, LE/o;->g:Ljava/lang/Object;

    .line 104
    .line 105
    const/4 v9, 0x0

    .line 106
    array-length v12, v5

    .line 107
    invoke-static {v5, v9, v8, v9, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 108
    .line 109
    .line 110
    iput-object v6, v3, LE/o;->h:Ljava/lang/Object;

    .line 111
    .line 112
    iput-object v7, v3, LE/o;->i:Ljava/lang/Object;

    .line 113
    .line 114
    array-length v9, v5

    .line 115
    aput-object v6, v8, v9

    .line 116
    .line 117
    array-length v5, v5

    .line 118
    add-int/lit8 v5, v5, 0x1

    .line 119
    .line 120
    aput-object v7, v8, v5

    .line 121
    .line 122
    iput-object v3, v2, Lf0/t;->c:Ljava/lang/Object;

    .line 123
    .line 124
    :cond_0
    iget-object v3, v2, Lf0/t;->f:Ljava/lang/Object;

    .line 125
    .line 126
    check-cast v3, LB/c;

    .line 127
    .line 128
    if-nez v3, :cond_1

    .line 129
    .line 130
    new-instance v3, LB/c;

    .line 131
    .line 132
    invoke-direct {v3, v10}, LB/c;-><init>(Lh/l;)V

    .line 133
    .line 134
    .line 135
    iput-object v3, v2, Lf0/t;->f:Ljava/lang/Object;

    .line 136
    .line 137
    :cond_1
    new-instance v15, Lf0/A;

    .line 138
    .line 139
    invoke-direct {v15, v2}, Lf0/A;-><init>(Lf0/t;)V

    .line 140
    .line 141
    .line 142
    iget-boolean v12, v0, Ld0/m;->c:Z

    .line 143
    .line 144
    new-instance v2, Lf0/C;

    .line 145
    .line 146
    move-object v9, v2

    .line 147
    move-object/from16 v13, p1

    .line 148
    .line 149
    move-object/from16 v14, p3

    .line 150
    .line 151
    invoke-direct/range {v9 .. v15}, Lf0/C;-><init>(Lh/l;Lk0/k;ZLandroid/os/Handler;Ld0/A;Lf0/A;)V

    .line 152
    .line 153
    .line 154
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 155
    .line 156
    .line 157
    invoke-virtual/range {p1 .. p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    .line 158
    .line 159
    .line 160
    move-result-object v2

    .line 161
    new-instance v3, Lp0/e;

    .line 162
    .line 163
    move-object/from16 v5, p4

    .line 164
    .line 165
    invoke-direct {v3, v5, v2}, Lp0/e;-><init>(Ld0/A;Landroid/os/Looper;)V

    .line 166
    .line 167
    .line 168
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 169
    .line 170
    .line 171
    invoke-virtual/range {p1 .. p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    .line 172
    .line 173
    .line 174
    move-result-object v2

    .line 175
    new-instance v3, Ll0/b;

    .line 176
    .line 177
    move-object/from16 v5, p5

    .line 178
    .line 179
    invoke-direct {v3, v5, v2}, Ll0/b;-><init>(Ld0/A;Landroid/os/Looper;)V

    .line 180
    .line 181
    .line 182
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 183
    .line 184
    .line 185
    new-instance v2, Lu0/b;

    .line 186
    .line 187
    invoke-direct {v2}, Lu0/b;-><init>()V

    .line 188
    .line 189
    .line 190
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 191
    .line 192
    .line 193
    new-instance v2, Lj0/h;

    .line 194
    .line 195
    sget-object v3, Lj0/c;->b:Lh/M;

    .line 196
    .line 197
    invoke-direct {v2, v3}, Lj0/h;-><init>(Lh/M;)V

    .line 198
    .line 199
    .line 200
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 201
    .line 202
    .line 203
    new-array v2, v4, [Ld0/f;

    .line 204
    .line 205
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 206
    .line 207
    .line 208
    move-result-object v1

    .line 209
    check-cast v1, [Ld0/f;

    .line 210
    .line 211
    return-object v1
.end method
