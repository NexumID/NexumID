.class public final Ls1/h;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ln1/j;

.field public final b:LB1/m;

.field public final c:LE/o;

.field public final d:Lh/M;


# direct methods
.method public constructor <init>(Ln1/j;LB1/m;LE/o;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Ls1/h;->a:Ln1/j;

    .line 5
    .line 6
    iput-object p2, p0, Ls1/h;->b:LB1/m;

    .line 7
    .line 8
    iput-object p3, p0, Ls1/h;->c:LE/o;

    .line 9
    .line 10
    new-instance p2, Lh/M;

    .line 11
    .line 12
    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    .line 13
    .line 14
    .line 15
    iput-object p1, p2, Lh/M;->g:Ljava/lang/Object;

    .line 16
    .line 17
    iput-object p2, p0, Ls1/h;->d:Lh/M;

    .line 18
    .line 19
    return-void
.end method

.method public static final a(Ls1/h;Lr1/m;Ln1/b;Lx1/i;Ljava/lang/Object;Lx1/m;Ln1/c;LS1/c;)Ljava/lang/Object;
    .locals 19

    .line 1
    move-object/from16 v0, p7

    .line 2
    .line 3
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    instance-of v1, v0, Ls1/b;

    .line 7
    .line 8
    if-eqz v1, :cond_0

    .line 9
    .line 10
    move-object v1, v0

    .line 11
    check-cast v1, Ls1/b;

    .line 12
    .line 13
    iget v2, v1, Ls1/b;->t:I

    .line 14
    .line 15
    const/high16 v3, -0x80000000

    .line 16
    .line 17
    and-int v4, v2, v3

    .line 18
    .line 19
    if-eqz v4, :cond_0

    .line 20
    .line 21
    sub-int/2addr v2, v3

    .line 22
    iput v2, v1, Ls1/b;->t:I

    .line 23
    .line 24
    move-object/from16 v2, p0

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_0
    new-instance v1, Ls1/b;

    .line 28
    .line 29
    move-object/from16 v2, p0

    .line 30
    .line 31
    invoke-direct {v1, v2, v0}, Ls1/b;-><init>(Ls1/h;LS1/c;)V

    .line 32
    .line 33
    .line 34
    :goto_0
    iget-object v0, v1, Ls1/b;->r:Ljava/lang/Object;

    .line 35
    .line 36
    sget-object v3, LR1/a;->g:LR1/a;

    .line 37
    .line 38
    iget v4, v1, Ls1/b;->t:I

    .line 39
    .line 40
    const/4 v5, 0x0

    .line 41
    const/4 v6, 0x1

    .line 42
    if-eqz v4, :cond_2

    .line 43
    .line 44
    if-ne v4, v6, :cond_1

    .line 45
    .line 46
    iget v2, v1, Ls1/b;->q:I

    .line 47
    .line 48
    iget-object v4, v1, Ls1/b;->p:Ln1/c;

    .line 49
    .line 50
    iget-object v7, v1, Ls1/b;->o:Lx1/m;

    .line 51
    .line 52
    iget-object v8, v1, Ls1/b;->n:Ljava/lang/Object;

    .line 53
    .line 54
    iget-object v9, v1, Ls1/b;->m:Lx1/i;

    .line 55
    .line 56
    iget-object v10, v1, Ls1/b;->l:Ln1/b;

    .line 57
    .line 58
    iget-object v11, v1, Ls1/b;->k:Lr1/m;

    .line 59
    .line 60
    iget-object v12, v1, Ls1/b;->j:Ls1/h;

    .line 61
    .line 62
    invoke-static {v0}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 63
    .line 64
    .line 65
    move-object/from16 v16, v12

    .line 66
    .line 67
    move-object v12, v1

    .line 68
    move-object v1, v10

    .line 69
    move v10, v2

    .line 70
    move-object/from16 v2, v16

    .line 71
    .line 72
    move-object/from16 v17, v9

    .line 73
    .line 74
    move-object v9, v4

    .line 75
    move-object/from16 v4, v17

    .line 76
    .line 77
    move-object/from16 v18, v8

    .line 78
    .line 79
    move-object v8, v7

    .line 80
    move-object/from16 v7, v18

    .line 81
    .line 82
    goto/16 :goto_3

    .line 83
    .line 84
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 85
    .line 86
    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    .line 87
    .line 88
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 89
    .line 90
    .line 91
    throw v0

    .line 92
    :cond_2
    invoke-static {v0}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 93
    .line 94
    .line 95
    const/4 v0, 0x0

    .line 96
    move-object/from16 v0, p1

    .line 97
    .line 98
    move-object/from16 v4, p3

    .line 99
    .line 100
    move-object/from16 v7, p4

    .line 101
    .line 102
    move-object/from16 v8, p5

    .line 103
    .line 104
    move-object/from16 v9, p6

    .line 105
    .line 106
    move-object v11, v1

    .line 107
    const/4 v10, 0x0

    .line 108
    move-object/from16 v1, p2

    .line 109
    .line 110
    :goto_1
    iget-object v12, v2, Ls1/h;->a:Ln1/j;

    .line 111
    .line 112
    iget-object v12, v1, Ln1/b;->e:Ljava/util/List;

    .line 113
    .line 114
    invoke-interface {v12}, Ljava/util/List;->size()I

    .line 115
    .line 116
    .line 117
    move-result v13

    .line 118
    if-ge v10, v13, :cond_3

    .line 119
    .line 120
    invoke-interface {v12, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 121
    .line 122
    .line 123
    move-result-object v12

    .line 124
    check-cast v12, Lo1/c;

    .line 125
    .line 126
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 127
    .line 128
    .line 129
    new-instance v13, Lo1/e;

    .line 130
    .line 131
    iget-object v14, v0, Lr1/m;->a:Lo1/n;

    .line 132
    .line 133
    iget-object v15, v12, Lo1/c;->b:Lp2/j;

    .line 134
    .line 135
    iget-object v12, v12, Lo1/c;->a:Lo1/j;

    .line 136
    .line 137
    invoke-direct {v13, v14, v8, v15, v12}, Lo1/e;-><init>(Lo1/n;Lx1/m;Lp2/j;Lo1/j;)V

    .line 138
    .line 139
    .line 140
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 141
    .line 142
    .line 143
    move-result-object v10

    .line 144
    new-instance v12, LM1/e;

    .line 145
    .line 146
    invoke-direct {v12, v13, v10}, LM1/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 147
    .line 148
    .line 149
    goto :goto_2

    .line 150
    :cond_3
    move-object v12, v5

    .line 151
    :goto_2
    if-eqz v12, :cond_8

    .line 152
    .line 153
    iget-object v10, v12, LM1/e;->g:Ljava/lang/Object;

    .line 154
    .line 155
    check-cast v10, Lo1/e;

    .line 156
    .line 157
    iget-object v12, v12, LM1/e;->h:Ljava/lang/Object;

    .line 158
    .line 159
    check-cast v12, Ljava/lang/Number;

    .line 160
    .line 161
    invoke-virtual {v12}, Ljava/lang/Number;->intValue()I

    .line 162
    .line 163
    .line 164
    move-result v12

    .line 165
    add-int/2addr v12, v6

    .line 166
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 167
    .line 168
    .line 169
    iput-object v2, v11, Ls1/b;->j:Ls1/h;

    .line 170
    .line 171
    iput-object v0, v11, Ls1/b;->k:Lr1/m;

    .line 172
    .line 173
    iput-object v1, v11, Ls1/b;->l:Ln1/b;

    .line 174
    .line 175
    iput-object v4, v11, Ls1/b;->m:Lx1/i;

    .line 176
    .line 177
    iput-object v7, v11, Ls1/b;->n:Ljava/lang/Object;

    .line 178
    .line 179
    iput-object v8, v11, Ls1/b;->o:Lx1/m;

    .line 180
    .line 181
    iput-object v9, v11, Ls1/b;->p:Ln1/c;

    .line 182
    .line 183
    iput v12, v11, Ls1/b;->q:I

    .line 184
    .line 185
    iput v6, v11, Ls1/b;->t:I

    .line 186
    .line 187
    invoke-virtual {v10, v11}, Lo1/e;->a(LS1/c;)Ljava/lang/Object;

    .line 188
    .line 189
    .line 190
    move-result-object v10

    .line 191
    if-ne v10, v3, :cond_4

    .line 192
    .line 193
    goto :goto_5

    .line 194
    :cond_4
    move-object/from16 v16, v11

    .line 195
    .line 196
    move-object v11, v0

    .line 197
    move-object v0, v10

    .line 198
    move v10, v12

    .line 199
    move-object/from16 v12, v16

    .line 200
    .line 201
    :goto_3
    check-cast v0, Lo1/g;

    .line 202
    .line 203
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 204
    .line 205
    .line 206
    if-eqz v0, :cond_7

    .line 207
    .line 208
    new-instance v3, Ls1/a;

    .line 209
    .line 210
    iget-object v1, v11, Lr1/m;->c:Lo1/f;

    .line 211
    .line 212
    iget-object v2, v11, Lr1/m;->a:Lo1/n;

    .line 213
    .line 214
    instance-of v4, v2, Lo1/m;

    .line 215
    .line 216
    if-eqz v4, :cond_5

    .line 217
    .line 218
    check-cast v2, Lo1/m;

    .line 219
    .line 220
    goto :goto_4

    .line 221
    :cond_5
    move-object v2, v5

    .line 222
    :goto_4
    if-eqz v2, :cond_6

    .line 223
    .line 224
    iget-object v5, v2, Lo1/m;->i:Ljava/lang/String;

    .line 225
    .line 226
    :cond_6
    iget-object v2, v0, Lo1/g;->a:Landroid/graphics/drawable/BitmapDrawable;

    .line 227
    .line 228
    iget-boolean v0, v0, Lo1/g;->b:Z

    .line 229
    .line 230
    invoke-direct {v3, v2, v0, v1, v5}, Ls1/a;-><init>(Landroid/graphics/drawable/Drawable;ZLo1/f;Ljava/lang/String;)V

    .line 231
    .line 232
    .line 233
    :goto_5
    return-object v3

    .line 234
    :cond_7
    move-object v0, v11

    .line 235
    move-object v11, v12

    .line 236
    goto :goto_1

    .line 237
    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    .line 238
    .line 239
    const-string v1, "Unable to create a decoder that supports: "

    .line 240
    .line 241
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 242
    .line 243
    .line 244
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 245
    .line 246
    .line 247
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 248
    .line 249
    .line 250
    move-result-object v0

    .line 251
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 252
    .line 253
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 254
    .line 255
    .line 256
    move-result-object v0

    .line 257
    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 258
    .line 259
    .line 260
    throw v1
.end method

.method public static final b(Ls1/h;Lx1/i;Ljava/lang/Object;Lx1/m;Ln1/c;LS1/c;)Ljava/lang/Object;
    .locals 25

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p5

    .line 4
    .line 5
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    instance-of v2, v1, Ls1/c;

    .line 9
    .line 10
    if-eqz v2, :cond_0

    .line 11
    .line 12
    move-object v2, v1

    .line 13
    check-cast v2, Ls1/c;

    .line 14
    .line 15
    iget v3, v2, Ls1/c;->t:I

    .line 16
    .line 17
    const/high16 v4, -0x80000000

    .line 18
    .line 19
    and-int v5, v3, v4

    .line 20
    .line 21
    if-eqz v5, :cond_0

    .line 22
    .line 23
    sub-int/2addr v3, v4

    .line 24
    iput v3, v2, Ls1/c;->t:I

    .line 25
    .line 26
    :goto_0
    move-object v8, v2

    .line 27
    goto :goto_1

    .line 28
    :cond_0
    new-instance v2, Ls1/c;

    .line 29
    .line 30
    invoke-direct {v2, v0, v1}, Ls1/c;-><init>(Ls1/h;LS1/c;)V

    .line 31
    .line 32
    .line 33
    goto :goto_0

    .line 34
    :goto_1
    iget-object v1, v8, Ls1/c;->r:Ljava/lang/Object;

    .line 35
    .line 36
    sget-object v9, LR1/a;->g:LR1/a;

    .line 37
    .line 38
    iget v2, v8, Ls1/c;->t:I

    .line 39
    .line 40
    const/4 v10, 0x3

    .line 41
    const/4 v11, 0x2

    .line 42
    const/4 v3, 0x1

    .line 43
    const/4 v12, 0x0

    .line 44
    if-eqz v2, :cond_4

    .line 45
    .line 46
    if-eq v2, v3, :cond_3

    .line 47
    .line 48
    if-eq v2, v11, :cond_2

    .line 49
    .line 50
    if-ne v2, v10, :cond_1

    .line 51
    .line 52
    invoke-static {v1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 53
    .line 54
    .line 55
    goto/16 :goto_6

    .line 56
    .line 57
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 58
    .line 59
    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    .line 60
    .line 61
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    throw v0

    .line 65
    :cond_2
    iget-object v2, v8, Ls1/c;->n:LZ1/m;

    .line 66
    .line 67
    iget-object v0, v8, Ls1/c;->m:Ljava/lang/Object;

    .line 68
    .line 69
    check-cast v0, LZ1/m;

    .line 70
    .line 71
    iget-object v3, v8, Ls1/c;->l:Ljava/lang/Object;

    .line 72
    .line 73
    check-cast v3, Ln1/c;

    .line 74
    .line 75
    iget-object v3, v8, Ls1/c;->k:Lx1/i;

    .line 76
    .line 77
    iget-object v4, v8, Ls1/c;->j:Ls1/h;

    .line 78
    .line 79
    :try_start_0
    invoke-static {v1}, Ly2/l;->m0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 80
    .line 81
    .line 82
    goto/16 :goto_3

    .line 83
    .line 84
    :catchall_0
    move-exception v0

    .line 85
    goto/16 :goto_9

    .line 86
    .line 87
    :cond_3
    iget-object v0, v8, Ls1/c;->q:LZ1/m;

    .line 88
    .line 89
    iget-object v2, v8, Ls1/c;->p:LZ1/m;

    .line 90
    .line 91
    iget-object v3, v8, Ls1/c;->o:LZ1/m;

    .line 92
    .line 93
    iget-object v4, v8, Ls1/c;->n:LZ1/m;

    .line 94
    .line 95
    iget-object v5, v8, Ls1/c;->m:Ljava/lang/Object;

    .line 96
    .line 97
    check-cast v5, Ln1/c;

    .line 98
    .line 99
    iget-object v6, v8, Ls1/c;->l:Ljava/lang/Object;

    .line 100
    .line 101
    iget-object v7, v8, Ls1/c;->k:Lx1/i;

    .line 102
    .line 103
    iget-object v13, v8, Ls1/c;->j:Ls1/h;

    .line 104
    .line 105
    :try_start_1
    invoke-static {v1}, Ly2/l;->m0(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 106
    .line 107
    .line 108
    move-object/from16 v19, v3

    .line 109
    .line 110
    move-object/from16 v21, v6

    .line 111
    .line 112
    goto/16 :goto_2

    .line 113
    .line 114
    :cond_4
    invoke-static {v1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 115
    .line 116
    .line 117
    new-instance v13, LZ1/m;

    .line 118
    .line 119
    invoke-direct {v13}, Ljava/lang/Object;-><init>()V

    .line 120
    .line 121
    .line 122
    move-object/from16 v1, p3

    .line 123
    .line 124
    iput-object v1, v13, LZ1/m;->g:Ljava/lang/Object;

    .line 125
    .line 126
    new-instance v14, LZ1/m;

    .line 127
    .line 128
    invoke-direct {v14}, Ljava/lang/Object;-><init>()V

    .line 129
    .line 130
    .line 131
    iget-object v1, v0, Ls1/h;->a:Ln1/j;

    .line 132
    .line 133
    iget-object v1, v1, Ln1/j;->g:Ln1/b;

    .line 134
    .line 135
    iput-object v1, v14, LZ1/m;->g:Ljava/lang/Object;

    .line 136
    .line 137
    new-instance v15, LZ1/m;

    .line 138
    .line 139
    invoke-direct {v15}, Ljava/lang/Object;-><init>()V

    .line 140
    .line 141
    .line 142
    :try_start_2
    iget-object v1, v0, Ls1/h;->c:LE/o;

    .line 143
    .line 144
    iget-object v2, v13, LZ1/m;->g:Ljava/lang/Object;

    .line 145
    .line 146
    check-cast v2, Lx1/m;

    .line 147
    .line 148
    invoke-virtual {v1, v2}, LE/o;->O(Lx1/m;)Lx1/m;

    .line 149
    .line 150
    .line 151
    move-result-object v1

    .line 152
    iput-object v1, v13, LZ1/m;->g:Ljava/lang/Object;

    .line 153
    .line 154
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 155
    .line 156
    .line 157
    iget-object v1, v14, LZ1/m;->g:Ljava/lang/Object;

    .line 158
    .line 159
    move-object v2, v1

    .line 160
    check-cast v2, Ln1/b;

    .line 161
    .line 162
    iget-object v1, v13, LZ1/m;->g:Ljava/lang/Object;

    .line 163
    .line 164
    move-object v5, v1

    .line 165
    check-cast v5, Lx1/m;

    .line 166
    .line 167
    iput-object v0, v8, Ls1/c;->j:Ls1/h;

    .line 168
    .line 169
    move-object/from16 v7, p1

    .line 170
    .line 171
    iput-object v7, v8, Ls1/c;->k:Lx1/i;

    .line 172
    .line 173
    move-object/from16 v6, p2

    .line 174
    .line 175
    iput-object v6, v8, Ls1/c;->l:Ljava/lang/Object;

    .line 176
    .line 177
    move-object/from16 v4, p4

    .line 178
    .line 179
    iput-object v4, v8, Ls1/c;->m:Ljava/lang/Object;

    .line 180
    .line 181
    iput-object v13, v8, Ls1/c;->n:LZ1/m;

    .line 182
    .line 183
    iput-object v14, v8, Ls1/c;->o:LZ1/m;

    .line 184
    .line 185
    iput-object v15, v8, Ls1/c;->p:LZ1/m;

    .line 186
    .line 187
    iput-object v15, v8, Ls1/c;->q:LZ1/m;

    .line 188
    .line 189
    iput v3, v8, Ls1/c;->t:I

    .line 190
    .line 191
    move-object/from16 v1, p0

    .line 192
    .line 193
    move-object/from16 v3, p1

    .line 194
    .line 195
    move-object/from16 v4, p2

    .line 196
    .line 197
    move-object/from16 v6, p4

    .line 198
    .line 199
    move-object v7, v8

    .line 200
    invoke-virtual/range {v1 .. v7}, Ls1/h;->c(Ln1/b;Lx1/i;Ljava/lang/Object;Lx1/m;Ln1/c;LS1/c;)Ljava/lang/Object;

    .line 201
    .line 202
    .line 203
    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 204
    if-ne v1, v9, :cond_5

    .line 205
    .line 206
    goto/16 :goto_7

    .line 207
    .line 208
    :cond_5
    move-object/from16 v7, p1

    .line 209
    .line 210
    move-object/from16 v21, p2

    .line 211
    .line 212
    move-object/from16 v5, p4

    .line 213
    .line 214
    move-object v4, v13

    .line 215
    move-object/from16 v19, v14

    .line 216
    .line 217
    move-object v2, v15

    .line 218
    move-object v13, v0

    .line 219
    move-object v0, v2

    .line 220
    :goto_2
    :try_start_3
    iput-object v1, v0, LZ1/m;->g:Ljava/lang/Object;

    .line 221
    .line 222
    iget-object v0, v2, LZ1/m;->g:Ljava/lang/Object;

    .line 223
    .line 224
    move-object v1, v0

    .line 225
    check-cast v1, Lr1/e;

    .line 226
    .line 227
    instance-of v3, v1, Lr1/m;

    .line 228
    .line 229
    if-eqz v3, :cond_7

    .line 230
    .line 231
    iget-object v0, v7, Lx1/i;->s:Li2/o;

    .line 232
    .line 233
    new-instance v1, Ls1/d;

    .line 234
    .line 235
    const/16 v24, 0x0

    .line 236
    .line 237
    move-object/from16 v16, v1

    .line 238
    .line 239
    move-object/from16 v17, v13

    .line 240
    .line 241
    move-object/from16 v18, v2

    .line 242
    .line 243
    move-object/from16 v20, v7

    .line 244
    .line 245
    move-object/from16 v22, v4

    .line 246
    .line 247
    move-object/from16 v23, v5

    .line 248
    .line 249
    invoke-direct/range {v16 .. v24}, Ls1/d;-><init>(Ls1/h;LZ1/m;LZ1/m;Lx1/i;Ljava/lang/Object;LZ1/m;Ln1/c;LQ1/d;)V

    .line 250
    .line 251
    .line 252
    iput-object v13, v8, Ls1/c;->j:Ls1/h;

    .line 253
    .line 254
    iput-object v7, v8, Ls1/c;->k:Lx1/i;

    .line 255
    .line 256
    iput-object v5, v8, Ls1/c;->l:Ljava/lang/Object;

    .line 257
    .line 258
    iput-object v4, v8, Ls1/c;->m:Ljava/lang/Object;

    .line 259
    .line 260
    iput-object v2, v8, Ls1/c;->n:LZ1/m;

    .line 261
    .line 262
    iput-object v12, v8, Ls1/c;->o:LZ1/m;

    .line 263
    .line 264
    iput-object v12, v8, Ls1/c;->p:LZ1/m;

    .line 265
    .line 266
    iput-object v12, v8, Ls1/c;->q:LZ1/m;

    .line 267
    .line 268
    iput v11, v8, Ls1/c;->t:I

    .line 269
    .line 270
    invoke-static {v0, v1, v8}, Li2/u;->r(LQ1/i;LY1/p;LQ1/d;)Ljava/lang/Object;

    .line 271
    .line 272
    .line 273
    move-result-object v1

    .line 274
    if-ne v1, v9, :cond_6

    .line 275
    .line 276
    goto/16 :goto_7

    .line 277
    .line 278
    :cond_6
    move-object v0, v4

    .line 279
    move-object v3, v7

    .line 280
    move-object v4, v13

    .line 281
    :goto_3
    check-cast v1, Ls1/a;

    .line 282
    .line 283
    move-object v7, v3

    .line 284
    move-object v13, v4

    .line 285
    move-object v4, v0

    .line 286
    goto :goto_4

    .line 287
    :cond_7
    instance-of v1, v1, Lr1/d;

    .line 288
    .line 289
    if-eqz v1, :cond_d

    .line 290
    .line 291
    new-instance v1, Ls1/a;

    .line 292
    .line 293
    move-object v3, v0

    .line 294
    check-cast v3, Lr1/d;

    .line 295
    .line 296
    iget-object v3, v3, Lr1/d;->a:Landroid/graphics/drawable/Drawable;

    .line 297
    .line 298
    move-object v5, v0

    .line 299
    check-cast v5, Lr1/d;

    .line 300
    .line 301
    iget-boolean v5, v5, Lr1/d;->b:Z

    .line 302
    .line 303
    check-cast v0, Lr1/d;

    .line 304
    .line 305
    iget-object v0, v0, Lr1/d;->c:Lo1/f;

    .line 306
    .line 307
    invoke-direct {v1, v3, v5, v0, v12}, Ls1/a;-><init>(Landroid/graphics/drawable/Drawable;ZLo1/f;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 308
    .line 309
    .line 310
    :goto_4
    iget-object v0, v2, LZ1/m;->g:Ljava/lang/Object;

    .line 311
    .line 312
    instance-of v2, v0, Lr1/m;

    .line 313
    .line 314
    if-eqz v2, :cond_8

    .line 315
    .line 316
    check-cast v0, Lr1/m;

    .line 317
    .line 318
    goto :goto_5

    .line 319
    :cond_8
    move-object v0, v12

    .line 320
    :goto_5
    if-eqz v0, :cond_9

    .line 321
    .line 322
    iget-object v0, v0, Lr1/m;->a:Lo1/n;

    .line 323
    .line 324
    invoke-static {v0}, LB1/f;->a(Ljava/io/Closeable;)V

    .line 325
    .line 326
    .line 327
    :cond_9
    iget-object v0, v4, LZ1/m;->g:Ljava/lang/Object;

    .line 328
    .line 329
    check-cast v0, Lx1/m;

    .line 330
    .line 331
    iput-object v12, v8, Ls1/c;->j:Ls1/h;

    .line 332
    .line 333
    iput-object v12, v8, Ls1/c;->k:Lx1/i;

    .line 334
    .line 335
    iput-object v12, v8, Ls1/c;->l:Ljava/lang/Object;

    .line 336
    .line 337
    iput-object v12, v8, Ls1/c;->m:Ljava/lang/Object;

    .line 338
    .line 339
    iput-object v12, v8, Ls1/c;->n:LZ1/m;

    .line 340
    .line 341
    iput-object v12, v8, Ls1/c;->o:LZ1/m;

    .line 342
    .line 343
    iput-object v12, v8, Ls1/c;->p:LZ1/m;

    .line 344
    .line 345
    iput-object v12, v8, Ls1/c;->q:LZ1/m;

    .line 346
    .line 347
    iput v10, v8, Ls1/c;->t:I

    .line 348
    .line 349
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 350
    .line 351
    .line 352
    iget-object v0, v7, Lx1/i;->f:LN1/r;

    .line 353
    .line 354
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 355
    .line 356
    .line 357
    if-ne v1, v9, :cond_a

    .line 358
    .line 359
    goto :goto_7

    .line 360
    :cond_a
    :goto_6
    move-object v9, v1

    .line 361
    check-cast v9, Ls1/a;

    .line 362
    .line 363
    iget-object v0, v9, Ls1/a;->a:Landroid/graphics/drawable/Drawable;

    .line 364
    .line 365
    instance-of v1, v0, Landroid/graphics/drawable/BitmapDrawable;

    .line 366
    .line 367
    if-eqz v1, :cond_b

    .line 368
    .line 369
    move-object v12, v0

    .line 370
    check-cast v12, Landroid/graphics/drawable/BitmapDrawable;

    .line 371
    .line 372
    :cond_b
    if-eqz v12, :cond_c

    .line 373
    .line 374
    invoke-virtual {v12}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    .line 375
    .line 376
    .line 377
    move-result-object v0

    .line 378
    if-eqz v0, :cond_c

    .line 379
    .line 380
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->prepareToDraw()V

    .line 381
    .line 382
    .line 383
    :cond_c
    :goto_7
    return-object v9

    .line 384
    :cond_d
    :try_start_4
    new-instance v0, LM1/d;

    .line 385
    .line 386
    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    .line 387
    .line 388
    .line 389
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 390
    :goto_8
    move-object v2, v15

    .line 391
    goto :goto_9

    .line 392
    :catchall_1
    move-exception v0

    .line 393
    goto :goto_8

    .line 394
    :goto_9
    iget-object v1, v2, LZ1/m;->g:Ljava/lang/Object;

    .line 395
    .line 396
    instance-of v2, v1, Lr1/m;

    .line 397
    .line 398
    if-eqz v2, :cond_e

    .line 399
    .line 400
    move-object v12, v1

    .line 401
    check-cast v12, Lr1/m;

    .line 402
    .line 403
    :cond_e
    if-eqz v12, :cond_f

    .line 404
    .line 405
    iget-object v1, v12, Lr1/m;->a:Lo1/n;

    .line 406
    .line 407
    invoke-static {v1}, LB1/f;->a(Ljava/io/Closeable;)V

    .line 408
    .line 409
    .line 410
    :cond_f
    throw v0
.end method


# virtual methods
.method public final c(Ln1/b;Lx1/i;Ljava/lang/Object;Lx1/m;Ln1/c;LS1/c;)Ljava/lang/Object;
    .locals 19

    .line 1
    move-object/from16 v0, p6

    .line 2
    .line 3
    instance-of v1, v0, Ls1/e;

    .line 4
    .line 5
    if-eqz v1, :cond_0

    .line 6
    .line 7
    move-object v1, v0

    .line 8
    check-cast v1, Ls1/e;

    .line 9
    .line 10
    iget v2, v1, Ls1/e;->s:I

    .line 11
    .line 12
    const/high16 v3, -0x80000000

    .line 13
    .line 14
    and-int v4, v2, v3

    .line 15
    .line 16
    if-eqz v4, :cond_0

    .line 17
    .line 18
    sub-int/2addr v2, v3

    .line 19
    iput v2, v1, Ls1/e;->s:I

    .line 20
    .line 21
    move-object/from16 v2, p0

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    new-instance v1, Ls1/e;

    .line 25
    .line 26
    move-object/from16 v2, p0

    .line 27
    .line 28
    invoke-direct {v1, v2, v0}, Ls1/e;-><init>(Ls1/h;LS1/c;)V

    .line 29
    .line 30
    .line 31
    :goto_0
    iget-object v0, v1, Ls1/e;->q:Ljava/lang/Object;

    .line 32
    .line 33
    sget-object v3, LR1/a;->g:LR1/a;

    .line 34
    .line 35
    iget v4, v1, Ls1/e;->s:I

    .line 36
    .line 37
    const/4 v5, 0x1

    .line 38
    if-eqz v4, :cond_2

    .line 39
    .line 40
    if-ne v4, v5, :cond_1

    .line 41
    .line 42
    iget v4, v1, Ls1/e;->p:I

    .line 43
    .line 44
    iget-object v7, v1, Ls1/e;->o:Ln1/c;

    .line 45
    .line 46
    iget-object v8, v1, Ls1/e;->n:Lx1/m;

    .line 47
    .line 48
    iget-object v9, v1, Ls1/e;->m:Ljava/lang/Object;

    .line 49
    .line 50
    iget-object v10, v1, Ls1/e;->l:Lx1/i;

    .line 51
    .line 52
    iget-object v11, v1, Ls1/e;->k:Ln1/b;

    .line 53
    .line 54
    iget-object v12, v1, Ls1/e;->j:Ls1/h;

    .line 55
    .line 56
    invoke-static {v0}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 57
    .line 58
    .line 59
    move-object/from16 v16, v10

    .line 60
    .line 61
    move-object v10, v1

    .line 62
    move-object/from16 v1, v16

    .line 63
    .line 64
    move-object/from16 v17, v9

    .line 65
    .line 66
    move v9, v4

    .line 67
    move-object/from16 v4, v17

    .line 68
    .line 69
    move-object/from16 v18, v8

    .line 70
    .line 71
    move-object v8, v7

    .line 72
    move-object/from16 v7, v18

    .line 73
    .line 74
    goto/16 :goto_4

    .line 75
    .line 76
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 77
    .line 78
    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    .line 79
    .line 80
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 81
    .line 82
    .line 83
    throw v0

    .line 84
    :cond_2
    invoke-static {v0}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 85
    .line 86
    .line 87
    const/4 v0, 0x0

    .line 88
    move-object/from16 v0, p1

    .line 89
    .line 90
    move-object/from16 v4, p3

    .line 91
    .line 92
    move-object/from16 v7, p4

    .line 93
    .line 94
    move-object/from16 v8, p5

    .line 95
    .line 96
    move-object v10, v1

    .line 97
    move-object v12, v2

    .line 98
    const/4 v9, 0x0

    .line 99
    move-object/from16 v1, p2

    .line 100
    .line 101
    :goto_1
    iget-object v11, v12, Ls1/h;->a:Ln1/j;

    .line 102
    .line 103
    iget-object v11, v0, Ln1/b;->d:Ljava/util/List;

    .line 104
    .line 105
    invoke-interface {v11}, Ljava/util/List;->size()I

    .line 106
    .line 107
    .line 108
    move-result v13

    .line 109
    :goto_2
    if-ge v9, v13, :cond_4

    .line 110
    .line 111
    invoke-interface {v11, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 112
    .line 113
    .line 114
    move-result-object v14

    .line 115
    check-cast v14, LM1/e;

    .line 116
    .line 117
    iget-object v15, v14, LM1/e;->g:Ljava/lang/Object;

    .line 118
    .line 119
    check-cast v15, Lr1/f;

    .line 120
    .line 121
    iget-object v14, v14, LM1/e;->h:Ljava/lang/Object;

    .line 122
    .line 123
    check-cast v14, Ljava/lang/Class;

    .line 124
    .line 125
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 126
    .line 127
    .line 128
    move-result-object v6

    .line 129
    invoke-virtual {v14, v6}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 130
    .line 131
    .line 132
    move-result v6

    .line 133
    if-eqz v6, :cond_3

    .line 134
    .line 135
    const-string v6, "null cannot be cast to non-null type coil.fetch.Fetcher.Factory<kotlin.Any>"

    .line 136
    .line 137
    invoke-static {v15, v6}, LZ1/g;->c(Ljava/lang/Object;Ljava/lang/String;)V

    .line 138
    .line 139
    .line 140
    invoke-interface {v15, v4, v7}, Lr1/f;->a(Ljava/lang/Object;Lx1/m;)Lr1/g;

    .line 141
    .line 142
    .line 143
    move-result-object v6

    .line 144
    if-eqz v6, :cond_3

    .line 145
    .line 146
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 147
    .line 148
    .line 149
    move-result-object v9

    .line 150
    new-instance v11, LM1/e;

    .line 151
    .line 152
    invoke-direct {v11, v6, v9}, LM1/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 153
    .line 154
    .line 155
    goto :goto_3

    .line 156
    :cond_3
    add-int/lit8 v9, v9, 0x1

    .line 157
    .line 158
    goto :goto_2

    .line 159
    :cond_4
    const/4 v11, 0x0

    .line 160
    :goto_3
    if-eqz v11, :cond_9

    .line 161
    .line 162
    iget-object v6, v11, LM1/e;->g:Ljava/lang/Object;

    .line 163
    .line 164
    check-cast v6, Lr1/g;

    .line 165
    .line 166
    iget-object v9, v11, LM1/e;->h:Ljava/lang/Object;

    .line 167
    .line 168
    check-cast v9, Ljava/lang/Number;

    .line 169
    .line 170
    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    .line 171
    .line 172
    .line 173
    move-result v9

    .line 174
    add-int/2addr v9, v5

    .line 175
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 176
    .line 177
    .line 178
    iput-object v12, v10, Ls1/e;->j:Ls1/h;

    .line 179
    .line 180
    iput-object v0, v10, Ls1/e;->k:Ln1/b;

    .line 181
    .line 182
    iput-object v1, v10, Ls1/e;->l:Lx1/i;

    .line 183
    .line 184
    iput-object v4, v10, Ls1/e;->m:Ljava/lang/Object;

    .line 185
    .line 186
    iput-object v7, v10, Ls1/e;->n:Lx1/m;

    .line 187
    .line 188
    iput-object v8, v10, Ls1/e;->o:Ln1/c;

    .line 189
    .line 190
    iput v9, v10, Ls1/e;->p:I

    .line 191
    .line 192
    iput v5, v10, Ls1/e;->s:I

    .line 193
    .line 194
    invoke-interface {v6, v10}, Lr1/g;->a(LQ1/d;)Ljava/lang/Object;

    .line 195
    .line 196
    .line 197
    move-result-object v6

    .line 198
    if-ne v6, v3, :cond_5

    .line 199
    .line 200
    return-object v3

    .line 201
    :cond_5
    move-object v11, v0

    .line 202
    move-object v0, v6

    .line 203
    :goto_4
    move-object v6, v0

    .line 204
    check-cast v6, Lr1/e;

    .line 205
    .line 206
    :try_start_0
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 207
    .line 208
    .line 209
    if-eqz v6, :cond_6

    .line 210
    .line 211
    return-object v6

    .line 212
    :cond_6
    move-object v0, v11

    .line 213
    goto :goto_1

    .line 214
    :catchall_0
    move-exception v0

    .line 215
    move-object v1, v0

    .line 216
    instance-of v0, v6, Lr1/m;

    .line 217
    .line 218
    if-eqz v0, :cond_7

    .line 219
    .line 220
    check-cast v6, Lr1/m;

    .line 221
    .line 222
    goto :goto_5

    .line 223
    :cond_7
    const/4 v6, 0x0

    .line 224
    :goto_5
    if-eqz v6, :cond_8

    .line 225
    .line 226
    iget-object v0, v6, Lr1/m;->a:Lo1/n;

    .line 227
    .line 228
    invoke-static {v0}, LB1/f;->a(Ljava/io/Closeable;)V

    .line 229
    .line 230
    .line 231
    :cond_8
    throw v1

    .line 232
    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    .line 233
    .line 234
    const-string v1, "Unable to create a fetcher that supports: "

    .line 235
    .line 236
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 237
    .line 238
    .line 239
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 240
    .line 241
    .line 242
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 243
    .line 244
    .line 245
    move-result-object v0

    .line 246
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 247
    .line 248
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 249
    .line 250
    .line 251
    move-result-object v0

    .line 252
    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 253
    .line 254
    .line 255
    throw v1
.end method

.method public final d(Ls1/j;LS1/c;)Ljava/lang/Object;
    .locals 16

    .line 1
    move-object/from16 v10, p0

    .line 2
    .line 3
    move-object/from16 v11, p1

    .line 4
    .line 5
    move-object/from16 v0, p2

    .line 6
    .line 7
    const/4 v12, 0x1

    .line 8
    iget-object v1, v10, Ls1/h;->d:Lh/M;

    .line 9
    .line 10
    instance-of v2, v0, Ls1/f;

    .line 11
    .line 12
    if-eqz v2, :cond_0

    .line 13
    .line 14
    move-object v2, v0

    .line 15
    check-cast v2, Ls1/f;

    .line 16
    .line 17
    iget v3, v2, Ls1/f;->n:I

    .line 18
    .line 19
    const/high16 v4, -0x80000000

    .line 20
    .line 21
    and-int v5, v3, v4

    .line 22
    .line 23
    if-eqz v5, :cond_0

    .line 24
    .line 25
    sub-int/2addr v3, v4

    .line 26
    iput v3, v2, Ls1/f;->n:I

    .line 27
    .line 28
    :goto_0
    move-object v0, v2

    .line 29
    goto :goto_1

    .line 30
    :cond_0
    new-instance v2, Ls1/f;

    .line 31
    .line 32
    invoke-direct {v2, v10, v0}, Ls1/f;-><init>(Ls1/h;LS1/c;)V

    .line 33
    .line 34
    .line 35
    goto :goto_0

    .line 36
    :goto_1
    iget-object v2, v0, Ls1/f;->l:Ljava/lang/Object;

    .line 37
    .line 38
    sget-object v13, LR1/a;->g:LR1/a;

    .line 39
    .line 40
    iget v3, v0, Ls1/f;->n:I

    .line 41
    .line 42
    if-eqz v3, :cond_2

    .line 43
    .line 44
    if-ne v3, v12, :cond_1

    .line 45
    .line 46
    iget-object v1, v0, Ls1/f;->k:Ls1/j;

    .line 47
    .line 48
    iget-object v3, v0, Ls1/f;->j:Ls1/h;

    .line 49
    .line 50
    :try_start_0
    invoke-static {v2}, Ly2/l;->m0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 51
    .line 52
    .line 53
    goto/16 :goto_4

    .line 54
    .line 55
    :catchall_0
    move-exception v0

    .line 56
    move-object v11, v1

    .line 57
    goto/16 :goto_5

    .line 58
    .line 59
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 60
    .line 61
    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    .line 62
    .line 63
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 64
    .line 65
    .line 66
    throw v0

    .line 67
    :cond_2
    invoke-static {v2}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 68
    .line 69
    .line 70
    :try_start_1
    iget-object v3, v11, Ls1/j;->d:Lx1/i;

    .line 71
    .line 72
    iget-object v2, v3, Lx1/i;->b:Ljava/lang/Object;

    .line 73
    .line 74
    iget-object v4, v11, Ls1/j;->e:Ly1/h;

    .line 75
    .line 76
    sget-object v5, LB1/f;->a:Landroid/graphics/Bitmap$Config;

    .line 77
    .line 78
    iget-object v6, v11, Ls1/j;->f:Ln1/c;

    .line 79
    .line 80
    iget-object v5, v10, Ls1/h;->c:LE/o;

    .line 81
    .line 82
    invoke-virtual {v5, v3, v4}, LE/o;->K(Lx1/i;Ly1/h;)Lx1/m;

    .line 83
    .line 84
    .line 85
    move-result-object v5

    .line 86
    iget-object v7, v5, Lx1/m;->e:Ly1/g;

    .line 87
    .line 88
    iget-object v8, v10, Ls1/h;->a:Ln1/j;

    .line 89
    .line 90
    iget-object v8, v8, Ln1/j;->g:Ln1/b;

    .line 91
    .line 92
    iget-object v8, v8, Ln1/b;->b:Ljava/util/List;

    .line 93
    .line 94
    invoke-interface {v8}, Ljava/util/Collection;->size()I

    .line 95
    .line 96
    .line 97
    move-result v9

    .line 98
    const/4 v14, 0x0

    .line 99
    move-object v14, v2

    .line 100
    const/4 v2, 0x0

    .line 101
    :goto_2
    if-ge v2, v9, :cond_4

    .line 102
    .line 103
    invoke-interface {v8, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    move-result-object v15

    .line 107
    check-cast v15, LM1/e;

    .line 108
    .line 109
    iget-object v12, v15, LM1/e;->g:Ljava/lang/Object;

    .line 110
    .line 111
    check-cast v12, Lu1/a;

    .line 112
    .line 113
    iget-object v15, v15, LM1/e;->h:Ljava/lang/Object;

    .line 114
    .line 115
    check-cast v15, Ljava/lang/Class;

    .line 116
    .line 117
    move-object/from16 p2, v8

    .line 118
    .line 119
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 120
    .line 121
    .line 122
    move-result-object v8

    .line 123
    invoke-virtual {v15, v8}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 124
    .line 125
    .line 126
    move-result v8

    .line 127
    if-eqz v8, :cond_3

    .line 128
    .line 129
    const-string v8, "null cannot be cast to non-null type coil.map.Mapper<kotlin.Any, *>"

    .line 130
    .line 131
    invoke-static {v12, v8}, LZ1/g;->c(Ljava/lang/Object;Ljava/lang/String;)V

    .line 132
    .line 133
    .line 134
    invoke-virtual {v12, v14, v5}, Lu1/a;->a(Ljava/lang/Object;Lx1/m;)Ljava/lang/Object;

    .line 135
    .line 136
    .line 137
    move-result-object v8

    .line 138
    if-eqz v8, :cond_3

    .line 139
    .line 140
    move-object v14, v8

    .line 141
    :cond_3
    const/4 v8, 0x1

    .line 142
    add-int/2addr v2, v8

    .line 143
    move-object/from16 v8, p2

    .line 144
    .line 145
    const/4 v12, 0x1

    .line 146
    goto :goto_2

    .line 147
    :cond_4
    invoke-virtual {v1, v3, v14, v5, v6}, Lh/M;->r(Lx1/i;Ljava/lang/Object;Lx1/m;Ln1/c;)Lv1/b;

    .line 148
    .line 149
    .line 150
    move-result-object v8

    .line 151
    if-eqz v8, :cond_5

    .line 152
    .line 153
    invoke-virtual {v1, v3, v8, v4, v7}, Lh/M;->q(Lx1/i;Lv1/b;Ly1/h;Ly1/g;)Lv1/c;

    .line 154
    .line 155
    .line 156
    move-result-object v1

    .line 157
    goto :goto_3

    .line 158
    :catchall_1
    move-exception v0

    .line 159
    move-object v3, v10

    .line 160
    goto :goto_5

    .line 161
    :cond_5
    const/4 v1, 0x0

    .line 162
    :goto_3
    if-eqz v1, :cond_6

    .line 163
    .line 164
    invoke-static {v11, v3, v8, v1}, Lh/M;->s(Ls1/j;Lx1/i;Lv1/b;Lv1/c;)Lx1/p;

    .line 165
    .line 166
    .line 167
    move-result-object v0

    .line 168
    return-object v0

    .line 169
    :cond_6
    iget-object v12, v3, Lx1/i;->r:Li2/o;

    .line 170
    .line 171
    new-instance v15, Ls1/g;

    .line 172
    .line 173
    const/4 v9, 0x0

    .line 174
    move-object v1, v15

    .line 175
    move-object/from16 v2, p0

    .line 176
    .line 177
    move-object v4, v14

    .line 178
    move-object v7, v8

    .line 179
    move-object/from16 v8, p1

    .line 180
    .line 181
    invoke-direct/range {v1 .. v9}, Ls1/g;-><init>(Ls1/h;Lx1/i;Ljava/lang/Object;Lx1/m;Ln1/c;Lv1/b;Ls1/j;LQ1/d;)V

    .line 182
    .line 183
    .line 184
    iput-object v10, v0, Ls1/f;->j:Ls1/h;

    .line 185
    .line 186
    iput-object v11, v0, Ls1/f;->k:Ls1/j;

    .line 187
    .line 188
    const/4 v1, 0x1

    .line 189
    iput v1, v0, Ls1/f;->n:I

    .line 190
    .line 191
    invoke-static {v12, v15, v0}, Li2/u;->r(LQ1/i;LY1/p;LQ1/d;)Ljava/lang/Object;

    .line 192
    .line 193
    .line 194
    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 195
    if-ne v2, v13, :cond_7

    .line 196
    .line 197
    return-object v13

    .line 198
    :cond_7
    :goto_4
    return-object v2

    .line 199
    :goto_5
    instance-of v1, v0, Ljava/util/concurrent/CancellationException;

    .line 200
    .line 201
    if-nez v1, :cond_8

    .line 202
    .line 203
    iget-object v1, v3, Ls1/h;->c:LE/o;

    .line 204
    .line 205
    iget-object v1, v11, Ls1/j;->d:Lx1/i;

    .line 206
    .line 207
    invoke-static {v1, v0}, LE/o;->r(Lx1/i;Ljava/lang/Throwable;)Lx1/e;

    .line 208
    .line 209
    .line 210
    move-result-object v0

    .line 211
    return-object v0

    .line 212
    :cond_8
    throw v0
.end method
