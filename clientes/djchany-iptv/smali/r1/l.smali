.class public final Lr1/l;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lr1/g;


# static fields
.field public static final f:Lq2/c;

.field public static final g:Lq2/c;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Lx1/m;

.field public final c:LM1/h;

.field public final d:LM1/h;

.field public final e:Z


# direct methods
.method static constructor <clinit>()V
    .locals 29

    .line 1
    new-instance v14, Lq2/c;

    .line 2
    .line 3
    const/4 v10, 0x0

    .line 4
    const/4 v13, 0x0

    .line 5
    const/4 v1, 0x1

    .line 6
    const/4 v2, 0x1

    .line 7
    const/4 v3, -0x1

    .line 8
    const/4 v4, -0x1

    .line 9
    const/4 v5, 0x0

    .line 10
    const/4 v6, 0x0

    .line 11
    const/4 v7, 0x0

    .line 12
    const/4 v8, -0x1

    .line 13
    const/4 v9, -0x1

    .line 14
    const/4 v11, 0x0

    .line 15
    const/4 v12, 0x0

    .line 16
    move-object v0, v14

    .line 17
    invoke-direct/range {v0 .. v13}, Lq2/c;-><init>(ZZIIZZZIIZZZLjava/lang/String;)V

    .line 18
    .line 19
    .line 20
    sput-object v14, Lr1/l;->f:Lq2/c;

    .line 21
    .line 22
    new-instance v0, Lq2/c;

    .line 23
    .line 24
    const/16 v25, 0x1

    .line 25
    .line 26
    const/16 v28, 0x0

    .line 27
    .line 28
    const/16 v16, 0x1

    .line 29
    .line 30
    const/16 v17, 0x0

    .line 31
    .line 32
    const/16 v18, -0x1

    .line 33
    .line 34
    const/16 v19, -0x1

    .line 35
    .line 36
    const/16 v20, 0x0

    .line 37
    .line 38
    const/16 v21, 0x0

    .line 39
    .line 40
    const/16 v22, 0x0

    .line 41
    .line 42
    const/16 v23, -0x1

    .line 43
    .line 44
    const/16 v24, -0x1

    .line 45
    .line 46
    const/16 v26, 0x0

    .line 47
    .line 48
    const/16 v27, 0x0

    .line 49
    .line 50
    move-object v15, v0

    .line 51
    invoke-direct/range {v15 .. v28}, Lq2/c;-><init>(ZZIIZZZIIZZZLjava/lang/String;)V

    .line 52
    .line 53
    .line 54
    sput-object v0, Lr1/l;->g:Lq2/c;

    .line 55
    .line 56
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lx1/m;LM1/h;LM1/h;Z)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lr1/l;->a:Ljava/lang/String;

    .line 5
    .line 6
    iput-object p2, p0, Lr1/l;->b:Lx1/m;

    .line 7
    .line 8
    iput-object p3, p0, Lr1/l;->c:LM1/h;

    .line 9
    .line 10
    iput-object p4, p0, Lr1/l;->d:LM1/h;

    .line 11
    .line 12
    iput-boolean p5, p0, Lr1/l;->e:Z

    .line 13
    .line 14
    return-void
.end method

.method public static d(Ljava/lang/String;Lq2/p;)Ljava/lang/String;
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    if-eqz p1, :cond_0

    .line 3
    .line 4
    iget-object p1, p1, Lq2/p;->a:Ljava/lang/String;

    .line 5
    .line 6
    goto :goto_0

    .line 7
    :cond_0
    move-object p1, v0

    .line 8
    :goto_0
    if-eqz p1, :cond_1

    .line 9
    .line 10
    const/4 v1, 0x0

    .line 11
    const-string v2, "text/plain"

    .line 12
    .line 13
    invoke-static {p1, v2, v1}, Lh2/o;->A0(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    if-eqz v1, :cond_2

    .line 18
    .line 19
    :cond_1
    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    invoke-static {v1, p0}, LB1/f;->b(Landroid/webkit/MimeTypeMap;Ljava/lang/String;)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    if-eqz p0, :cond_2

    .line 28
    .line 29
    return-object p0

    .line 30
    :cond_2
    if-eqz p1, :cond_4

    .line 31
    .line 32
    const/16 p0, 0x3b

    .line 33
    .line 34
    const/4 v0, 0x6

    .line 35
    const/4 v1, 0x0

    .line 36
    invoke-static {p1, p0, v1, v1, v0}, Lh2/g;->G0(Ljava/lang/CharSequence;CIZI)I

    .line 37
    .line 38
    .line 39
    move-result p0

    .line 40
    const/4 v0, -0x1

    .line 41
    if-ne p0, v0, :cond_3

    .line 42
    .line 43
    move-object v0, p1

    .line 44
    goto :goto_1

    .line 45
    :cond_3
    invoke-virtual {p1, v1, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    const-string p1, "substring(...)"

    .line 50
    .line 51
    invoke-static {p0, p1}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    move-object v0, p0

    .line 55
    :cond_4
    :goto_1
    return-object v0
.end method


# virtual methods
.method public final a(LQ1/d;)Ljava/lang/Object;
    .locals 17

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v0, p1

    .line 4
    .line 5
    instance-of v2, v0, Lr1/k;

    .line 6
    .line 7
    if-eqz v2, :cond_0

    .line 8
    .line 9
    move-object v2, v0

    .line 10
    check-cast v2, Lr1/k;

    .line 11
    .line 12
    iget v3, v2, Lr1/k;->o:I

    .line 13
    .line 14
    const/high16 v4, -0x80000000

    .line 15
    .line 16
    and-int v5, v3, v4

    .line 17
    .line 18
    if-eqz v5, :cond_0

    .line 19
    .line 20
    sub-int/2addr v3, v4

    .line 21
    iput v3, v2, Lr1/k;->o:I

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    new-instance v2, Lr1/k;

    .line 25
    .line 26
    check-cast v0, LS1/c;

    .line 27
    .line 28
    invoke-direct {v2, v1, v0}, Lr1/k;-><init>(Lr1/l;LS1/c;)V

    .line 29
    .line 30
    .line 31
    :goto_0
    iget-object v0, v2, Lr1/k;->m:Ljava/lang/Object;

    .line 32
    .line 33
    sget-object v3, LR1/a;->g:LR1/a;

    .line 34
    .line 35
    iget v4, v2, Lr1/k;->o:I

    .line 36
    .line 37
    const-string v5, "response body == null"

    .line 38
    .line 39
    sget-object v6, Lo1/f;->j:Lo1/f;

    .line 40
    .line 41
    const/4 v7, 0x0

    .line 42
    sget-object v8, Lo1/f;->i:Lo1/f;

    .line 43
    .line 44
    const/4 v9, 0x2

    .line 45
    const/4 v10, 0x1

    .line 46
    if-eqz v4, :cond_3

    .line 47
    .line 48
    if-eq v4, v10, :cond_2

    .line 49
    .line 50
    if-ne v4, v9, :cond_1

    .line 51
    .line 52
    iget-object v3, v2, Lr1/k;->l:Ljava/lang/Object;

    .line 53
    .line 54
    check-cast v3, Lq2/v;

    .line 55
    .line 56
    iget-object v4, v2, Lr1/k;->k:Lp1/i;

    .line 57
    .line 58
    iget-object v2, v2, Lr1/k;->j:Lr1/l;

    .line 59
    .line 60
    :try_start_0
    invoke-static {v0}, Ly2/l;->m0(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 61
    .line 62
    .line 63
    goto/16 :goto_7

    .line 64
    .line 65
    :catch_0
    move-exception v0

    .line 66
    goto/16 :goto_9

    .line 67
    .line 68
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 69
    .line 70
    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    .line 71
    .line 72
    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    throw v0

    .line 76
    :cond_2
    iget-object v4, v2, Lr1/k;->l:Ljava/lang/Object;

    .line 77
    .line 78
    check-cast v4, Lw1/d;

    .line 79
    .line 80
    iget-object v10, v2, Lr1/k;->k:Lp1/i;

    .line 81
    .line 82
    iget-object v11, v2, Lr1/k;->j:Lr1/l;

    .line 83
    .line 84
    :try_start_1
    invoke-static {v0}, Ly2/l;->m0(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 85
    .line 86
    .line 87
    move-object/from16 v16, v10

    .line 88
    .line 89
    move-object v10, v4

    .line 90
    move-object/from16 v4, v16

    .line 91
    .line 92
    goto/16 :goto_3

    .line 93
    .line 94
    :catch_1
    move-exception v0

    .line 95
    goto/16 :goto_a

    .line 96
    .line 97
    :cond_3
    invoke-static {v0}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 98
    .line 99
    .line 100
    iget-object v0, v1, Lr1/l;->b:Lx1/m;

    .line 101
    .line 102
    iget-object v4, v0, Lx1/m;->n:Lx1/b;

    .line 103
    .line 104
    iget-boolean v4, v4, Lx1/b;->g:Z

    .line 105
    .line 106
    iget-object v11, v1, Lr1/l;->a:Ljava/lang/String;

    .line 107
    .line 108
    if-eqz v4, :cond_5

    .line 109
    .line 110
    iget-object v4, v1, Lr1/l;->d:LM1/h;

    .line 111
    .line 112
    invoke-virtual {v4}, LM1/h;->getValue()Ljava/lang/Object;

    .line 113
    .line 114
    .line 115
    move-result-object v4

    .line 116
    check-cast v4, Lp1/j;

    .line 117
    .line 118
    if-eqz v4, :cond_5

    .line 119
    .line 120
    iget-object v0, v0, Lx1/m;->i:Ljava/lang/String;

    .line 121
    .line 122
    if-nez v0, :cond_4

    .line 123
    .line 124
    move-object v0, v11

    .line 125
    :cond_4
    sget-object v12, LD2/k;->j:LD2/k;

    .line 126
    .line 127
    invoke-static {v0}, LB2/a;->o(Ljava/lang/String;)LD2/k;

    .line 128
    .line 129
    .line 130
    move-result-object v0

    .line 131
    const-string v12, "SHA-256"

    .line 132
    .line 133
    invoke-virtual {v0, v12}, LD2/k;->b(Ljava/lang/String;)LD2/k;

    .line 134
    .line 135
    .line 136
    move-result-object v0

    .line 137
    invoke-virtual {v0}, LD2/k;->d()Ljava/lang/String;

    .line 138
    .line 139
    .line 140
    move-result-object v0

    .line 141
    iget-object v4, v4, Lp1/j;->b:Lp1/g;

    .line 142
    .line 143
    invoke-virtual {v4, v0}, Lp1/g;->d(Ljava/lang/String;)Lp1/d;

    .line 144
    .line 145
    .line 146
    move-result-object v0

    .line 147
    if-eqz v0, :cond_5

    .line 148
    .line 149
    new-instance v4, Lp1/i;

    .line 150
    .line 151
    invoke-direct {v4, v0}, Lp1/i;-><init>(Lp1/d;)V

    .line 152
    .line 153
    .line 154
    goto :goto_1

    .line 155
    :cond_5
    move-object v4, v7

    .line 156
    :goto_1
    if-eqz v4, :cond_b

    .line 157
    .line 158
    :try_start_2
    invoke-virtual/range {p0 .. p0}, Lr1/l;->c()LD2/n;

    .line 159
    .line 160
    .line 161
    move-result-object v0

    .line 162
    iget-object v12, v4, Lp1/i;->g:Lp1/d;

    .line 163
    .line 164
    iget-boolean v13, v12, Lp1/d;->h:Z

    .line 165
    .line 166
    if-nez v13, :cond_a

    .line 167
    .line 168
    iget-object v12, v12, Lp1/d;->g:Lp1/c;

    .line 169
    .line 170
    iget-object v12, v12, Lp1/c;->c:Ljava/util/ArrayList;

    .line 171
    .line 172
    const/4 v13, 0x0

    .line 173
    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 174
    .line 175
    .line 176
    move-result-object v12

    .line 177
    check-cast v12, LD2/y;

    .line 178
    .line 179
    invoke-virtual {v0, v12}, LD2/n;->e(LD2/y;)LD2/m;

    .line 180
    .line 181
    .line 182
    move-result-object v0

    .line 183
    iget-object v0, v0, LD2/m;->d:Ljava/lang/Long;

    .line 184
    .line 185
    if-nez v0, :cond_6

    .line 186
    .line 187
    goto :goto_2

    .line 188
    :cond_6
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    .line 189
    .line 190
    .line 191
    move-result-wide v12

    .line 192
    const-wide/16 v14, 0x0

    .line 193
    .line 194
    cmp-long v0, v12, v14

    .line 195
    .line 196
    if-nez v0, :cond_7

    .line 197
    .line 198
    new-instance v0, Lr1/m;

    .line 199
    .line 200
    invoke-virtual {v1, v4}, Lr1/l;->g(Lp1/i;)Lo1/m;

    .line 201
    .line 202
    .line 203
    move-result-object v2

    .line 204
    invoke-static {v11, v7}, Lr1/l;->d(Ljava/lang/String;Lq2/p;)Ljava/lang/String;

    .line 205
    .line 206
    .line 207
    move-result-object v3

    .line 208
    invoke-direct {v0, v2, v3, v8}, Lr1/m;-><init>(Lo1/n;Ljava/lang/String;Lo1/f;)V

    .line 209
    .line 210
    .line 211
    return-object v0

    .line 212
    :catch_2
    move-exception v0

    .line 213
    move-object v10, v4

    .line 214
    goto/16 :goto_a

    .line 215
    .line 216
    :cond_7
    :goto_2
    iget-boolean v0, v1, Lr1/l;->e:Z

    .line 217
    .line 218
    if-eqz v0, :cond_8

    .line 219
    .line 220
    new-instance v0, Lw1/c;

    .line 221
    .line 222
    invoke-virtual/range {p0 .. p0}, Lr1/l;->e()Le0/d;

    .line 223
    .line 224
    .line 225
    move-result-object v12

    .line 226
    invoke-virtual {v1, v4}, Lr1/l;->f(Lp1/i;)Lw1/b;

    .line 227
    .line 228
    .line 229
    move-result-object v13

    .line 230
    invoke-direct {v0, v12, v13}, Lw1/c;-><init>(Le0/d;Lw1/b;)V

    .line 231
    .line 232
    .line 233
    invoke-virtual {v0}, Lw1/c;->a()Lw1/d;

    .line 234
    .line 235
    .line 236
    move-result-object v0

    .line 237
    iget-object v12, v0, Lw1/d;->a:Le0/d;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 238
    .line 239
    if-nez v12, :cond_c

    .line 240
    .line 241
    iget-object v12, v0, Lw1/d;->b:Lw1/b;

    .line 242
    .line 243
    if-eqz v12, :cond_c

    .line 244
    .line 245
    :try_start_3
    new-instance v0, Lr1/m;

    .line 246
    .line 247
    invoke-virtual {v1, v4}, Lr1/l;->g(Lp1/i;)Lo1/m;

    .line 248
    .line 249
    .line 250
    move-result-object v2

    .line 251
    iget-object v3, v12, Lw1/b;->b:Ljava/lang/Object;

    .line 252
    .line 253
    invoke-interface {v3}, LM1/b;->getValue()Ljava/lang/Object;

    .line 254
    .line 255
    .line 256
    move-result-object v3

    .line 257
    check-cast v3, Lq2/p;

    .line 258
    .line 259
    invoke-static {v11, v3}, Lr1/l;->d(Ljava/lang/String;Lq2/p;)Ljava/lang/String;

    .line 260
    .line 261
    .line 262
    move-result-object v3

    .line 263
    invoke-direct {v0, v2, v3, v8}, Lr1/m;-><init>(Lo1/n;Ljava/lang/String;Lo1/f;)V

    .line 264
    .line 265
    .line 266
    return-object v0

    .line 267
    :cond_8
    new-instance v0, Lr1/m;

    .line 268
    .line 269
    invoke-virtual {v1, v4}, Lr1/l;->g(Lp1/i;)Lo1/m;

    .line 270
    .line 271
    .line 272
    move-result-object v2

    .line 273
    invoke-virtual {v1, v4}, Lr1/l;->f(Lp1/i;)Lw1/b;

    .line 274
    .line 275
    .line 276
    move-result-object v3

    .line 277
    if-eqz v3, :cond_9

    .line 278
    .line 279
    iget-object v3, v3, Lw1/b;->b:Ljava/lang/Object;

    .line 280
    .line 281
    invoke-interface {v3}, LM1/b;->getValue()Ljava/lang/Object;

    .line 282
    .line 283
    .line 284
    move-result-object v3

    .line 285
    move-object v7, v3

    .line 286
    check-cast v7, Lq2/p;

    .line 287
    .line 288
    :cond_9
    invoke-static {v11, v7}, Lr1/l;->d(Ljava/lang/String;Lq2/p;)Ljava/lang/String;

    .line 289
    .line 290
    .line 291
    move-result-object v3

    .line 292
    invoke-direct {v0, v2, v3, v8}, Lr1/m;-><init>(Lo1/n;Ljava/lang/String;Lo1/f;)V

    .line 293
    .line 294
    .line 295
    return-object v0

    .line 296
    :cond_a
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 297
    .line 298
    const-string v2, "snapshot is closed"

    .line 299
    .line 300
    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 301
    .line 302
    .line 303
    throw v0

    .line 304
    :cond_b
    new-instance v0, Lw1/c;

    .line 305
    .line 306
    invoke-virtual/range {p0 .. p0}, Lr1/l;->e()Le0/d;

    .line 307
    .line 308
    .line 309
    move-result-object v11

    .line 310
    invoke-direct {v0, v11, v7}, Lw1/c;-><init>(Le0/d;Lw1/b;)V

    .line 311
    .line 312
    .line 313
    invoke-virtual {v0}, Lw1/c;->a()Lw1/d;

    .line 314
    .line 315
    .line 316
    move-result-object v0

    .line 317
    :cond_c
    iget-object v11, v0, Lw1/d;->a:Le0/d;

    .line 318
    .line 319
    invoke-static {v11}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 320
    .line 321
    .line 322
    iput-object v1, v2, Lr1/k;->j:Lr1/l;

    .line 323
    .line 324
    iput-object v4, v2, Lr1/k;->k:Lp1/i;

    .line 325
    .line 326
    iput-object v0, v2, Lr1/k;->l:Ljava/lang/Object;

    .line 327
    .line 328
    iput v10, v2, Lr1/k;->o:I

    .line 329
    .line 330
    invoke-virtual {v1, v11, v2}, Lr1/l;->b(Le0/d;LS1/c;)Ljava/lang/Object;

    .line 331
    .line 332
    .line 333
    move-result-object v10

    .line 334
    if-ne v10, v3, :cond_d

    .line 335
    .line 336
    return-object v3

    .line 337
    :cond_d
    move-object v11, v1

    .line 338
    move-object/from16 v16, v10

    .line 339
    .line 340
    move-object v10, v0

    .line 341
    move-object/from16 v0, v16

    .line 342
    .line 343
    :goto_3
    move-object v12, v0

    .line 344
    check-cast v12, Lq2/v;

    .line 345
    .line 346
    sget-object v0, LB1/f;->a:Landroid/graphics/Bitmap$Config;

    .line 347
    .line 348
    iget-object v0, v12, Lq2/v;->m:Lo1/n;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    .line 349
    .line 350
    if-eqz v0, :cond_15

    .line 351
    .line 352
    :try_start_4
    iget-object v13, v10, Lw1/d;->a:Le0/d;

    .line 353
    .line 354
    iget-object v10, v10, Lw1/d;->b:Lw1/b;

    .line 355
    .line 356
    invoke-virtual {v11, v4, v13, v12, v10}, Lr1/l;->h(Lp1/i;Le0/d;Lq2/v;Lw1/b;)Lp1/i;

    .line 357
    .line 358
    .line 359
    move-result-object v4
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    .line 360
    iget-object v10, v11, Lr1/l;->a:Ljava/lang/String;

    .line 361
    .line 362
    if-eqz v4, :cond_f

    .line 363
    .line 364
    :try_start_5
    new-instance v0, Lr1/m;

    .line 365
    .line 366
    invoke-virtual {v11, v4}, Lr1/l;->g(Lp1/i;)Lo1/m;

    .line 367
    .line 368
    .line 369
    move-result-object v2

    .line 370
    invoke-virtual {v11, v4}, Lr1/l;->f(Lp1/i;)Lw1/b;

    .line 371
    .line 372
    .line 373
    move-result-object v3

    .line 374
    if-eqz v3, :cond_e

    .line 375
    .line 376
    iget-object v3, v3, Lw1/b;->b:Ljava/lang/Object;

    .line 377
    .line 378
    invoke-interface {v3}, LM1/b;->getValue()Ljava/lang/Object;

    .line 379
    .line 380
    .line 381
    move-result-object v3

    .line 382
    move-object v7, v3

    .line 383
    check-cast v7, Lq2/p;

    .line 384
    .line 385
    goto :goto_5

    .line 386
    :goto_4
    move-object v3, v12

    .line 387
    goto/16 :goto_9

    .line 388
    .line 389
    :cond_e
    :goto_5
    invoke-static {v10, v7}, Lr1/l;->d(Ljava/lang/String;Lq2/p;)Ljava/lang/String;

    .line 390
    .line 391
    .line 392
    move-result-object v3

    .line 393
    invoke-direct {v0, v2, v3, v6}, Lr1/m;-><init>(Lo1/n;Ljava/lang/String;Lo1/f;)V

    .line 394
    .line 395
    .line 396
    return-object v0

    .line 397
    :catch_3
    move-exception v0

    .line 398
    goto :goto_4

    .line 399
    :cond_f
    invoke-virtual {v0}, Lo1/n;->f()LD2/j;

    .line 400
    .line 401
    .line 402
    move-result-object v13

    .line 403
    const-wide/16 v14, 0x1

    .line 404
    .line 405
    invoke-interface {v13, v14, v15}, LD2/j;->e(J)Z

    .line 406
    .line 407
    .line 408
    move-result v13

    .line 409
    if-eqz v13, :cond_11

    .line 410
    .line 411
    new-instance v2, Lr1/m;

    .line 412
    .line 413
    invoke-virtual {v0}, Lo1/n;->f()LD2/j;

    .line 414
    .line 415
    .line 416
    move-result-object v3

    .line 417
    iget-object v5, v11, Lr1/l;->b:Lx1/m;

    .line 418
    .line 419
    iget-object v5, v5, Lx1/m;->a:Landroid/content/Context;

    .line 420
    .line 421
    new-instance v5, Lo1/p;

    .line 422
    .line 423
    invoke-direct {v5, v3, v7}, Lo1/p;-><init>(LD2/j;Lj/e;)V

    .line 424
    .line 425
    .line 426
    invoke-virtual {v0}, Lo1/n;->c()Lq2/p;

    .line 427
    .line 428
    .line 429
    move-result-object v0

    .line 430
    invoke-static {v10, v0}, Lr1/l;->d(Ljava/lang/String;Lq2/p;)Ljava/lang/String;

    .line 431
    .line 432
    .line 433
    move-result-object v0

    .line 434
    iget-object v3, v12, Lq2/v;->n:Lq2/v;

    .line 435
    .line 436
    if-eqz v3, :cond_10

    .line 437
    .line 438
    goto :goto_6

    .line 439
    :cond_10
    move-object v6, v8

    .line 440
    :goto_6
    invoke-direct {v2, v5, v0, v6}, Lr1/m;-><init>(Lo1/n;Ljava/lang/String;Lo1/f;)V

    .line 441
    .line 442
    .line 443
    return-object v2

    .line 444
    :cond_11
    invoke-static {v12}, LB1/f;->a(Ljava/io/Closeable;)V

    .line 445
    .line 446
    .line 447
    invoke-virtual {v11}, Lr1/l;->e()Le0/d;

    .line 448
    .line 449
    .line 450
    move-result-object v0

    .line 451
    iput-object v11, v2, Lr1/k;->j:Lr1/l;

    .line 452
    .line 453
    iput-object v4, v2, Lr1/k;->k:Lp1/i;

    .line 454
    .line 455
    iput-object v12, v2, Lr1/k;->l:Ljava/lang/Object;

    .line 456
    .line 457
    iput v9, v2, Lr1/k;->o:I

    .line 458
    .line 459
    invoke-virtual {v11, v0, v2}, Lr1/l;->b(Le0/d;LS1/c;)Ljava/lang/Object;

    .line 460
    .line 461
    .line 462
    move-result-object v0
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    .line 463
    if-ne v0, v3, :cond_12

    .line 464
    .line 465
    return-object v3

    .line 466
    :cond_12
    move-object v2, v11

    .line 467
    move-object v3, v12

    .line 468
    :goto_7
    :try_start_6
    move-object v9, v0

    .line 469
    check-cast v9, Lq2/v;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    .line 470
    .line 471
    :try_start_7
    sget-object v0, LB1/f;->a:Landroid/graphics/Bitmap$Config;

    .line 472
    .line 473
    iget-object v0, v9, Lq2/v;->m:Lo1/n;

    .line 474
    .line 475
    if-eqz v0, :cond_14

    .line 476
    .line 477
    new-instance v3, Lr1/m;

    .line 478
    .line 479
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 480
    .line 481
    .line 482
    invoke-virtual {v0}, Lo1/n;->f()LD2/j;

    .line 483
    .line 484
    .line 485
    move-result-object v5

    .line 486
    iget-object v10, v2, Lr1/l;->b:Lx1/m;

    .line 487
    .line 488
    iget-object v10, v10, Lx1/m;->a:Landroid/content/Context;

    .line 489
    .line 490
    new-instance v10, Lo1/p;

    .line 491
    .line 492
    invoke-direct {v10, v5, v7}, Lo1/p;-><init>(LD2/j;Lj/e;)V

    .line 493
    .line 494
    .line 495
    iget-object v2, v2, Lr1/l;->a:Ljava/lang/String;

    .line 496
    .line 497
    invoke-virtual {v0}, Lo1/n;->c()Lq2/p;

    .line 498
    .line 499
    .line 500
    move-result-object v0

    .line 501
    invoke-static {v2, v0}, Lr1/l;->d(Ljava/lang/String;Lq2/p;)Ljava/lang/String;

    .line 502
    .line 503
    .line 504
    move-result-object v0

    .line 505
    iget-object v2, v9, Lq2/v;->n:Lq2/v;

    .line 506
    .line 507
    if-eqz v2, :cond_13

    .line 508
    .line 509
    goto :goto_8

    .line 510
    :cond_13
    move-object v6, v8

    .line 511
    :goto_8
    invoke-direct {v3, v10, v0, v6}, Lr1/m;-><init>(Lo1/n;Ljava/lang/String;Lo1/f;)V

    .line 512
    .line 513
    .line 514
    return-object v3

    .line 515
    :catch_4
    move-exception v0

    .line 516
    move-object v3, v9

    .line 517
    goto :goto_9

    .line 518
    :cond_14
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 519
    .line 520
    invoke-direct {v0, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 521
    .line 522
    .line 523
    throw v0
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_4

    .line 524
    :goto_9
    :try_start_8
    invoke-static {v3}, LB1/f;->a(Ljava/io/Closeable;)V

    .line 525
    .line 526
    .line 527
    throw v0

    .line 528
    :cond_15
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 529
    .line 530
    invoke-direct {v0, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 531
    .line 532
    .line 533
    throw v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2

    .line 534
    :goto_a
    if-eqz v10, :cond_16

    .line 535
    .line 536
    invoke-static {v10}, LB1/f;->a(Ljava/io/Closeable;)V

    .line 537
    .line 538
    .line 539
    :cond_16
    throw v0
.end method

.method public final b(Le0/d;LS1/c;)Ljava/lang/Object;
    .locals 4

    .line 1
    instance-of v0, p2, Lr1/j;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, Lr1/j;

    .line 7
    .line 8
    iget v1, v0, Lr1/j;->l:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lr1/j;->l:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lr1/j;

    .line 21
    .line 22
    invoke-direct {v0, p0, p2}, Lr1/j;-><init>(Lr1/l;LS1/c;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p2, v0, Lr1/j;->j:Ljava/lang/Object;

    .line 26
    .line 27
    sget-object v1, LR1/a;->g:LR1/a;

    .line 28
    .line 29
    iget v2, v0, Lr1/j;->l:I

    .line 30
    .line 31
    const/4 v3, 0x1

    .line 32
    if-eqz v2, :cond_2

    .line 33
    .line 34
    if-ne v2, v3, :cond_1

    .line 35
    .line 36
    invoke-static {p2}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 37
    .line 38
    .line 39
    goto :goto_1

    .line 40
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 41
    .line 42
    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    .line 43
    .line 44
    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    throw p1

    .line 48
    :cond_2
    invoke-static {p2}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 49
    .line 50
    .line 51
    sget-object p2, LB1/f;->a:Landroid/graphics/Bitmap$Config;

    .line 52
    .line 53
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    .line 54
    .line 55
    .line 56
    move-result-object p2

    .line 57
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 58
    .line 59
    .line 60
    move-result-object v2

    .line 61
    invoke-static {p2, v2}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 62
    .line 63
    .line 64
    move-result p2

    .line 65
    iget-object v2, p0, Lr1/l;->c:LM1/h;

    .line 66
    .line 67
    if-eqz p2, :cond_4

    .line 68
    .line 69
    iget-object p2, p0, Lr1/l;->b:Lx1/m;

    .line 70
    .line 71
    iget-object p2, p2, Lx1/m;->o:Lx1/b;

    .line 72
    .line 73
    iget-boolean p2, p2, Lx1/b;->g:Z

    .line 74
    .line 75
    if-nez p2, :cond_3

    .line 76
    .line 77
    invoke-virtual {v2}, LM1/h;->getValue()Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object p2

    .line 81
    check-cast p2, Lq2/d;

    .line 82
    .line 83
    check-cast p2, Lq2/r;

    .line 84
    .line 85
    invoke-virtual {p2, p1}, Lq2/r;->a(Le0/d;)Lu2/j;

    .line 86
    .line 87
    .line 88
    move-result-object p1

    .line 89
    invoke-virtual {p1}, Lu2/j;->f()Lq2/v;

    .line 90
    .line 91
    .line 92
    move-result-object p1

    .line 93
    goto :goto_2

    .line 94
    :cond_3
    new-instance p1, Landroid/os/NetworkOnMainThreadException;

    .line 95
    .line 96
    invoke-direct {p1}, Landroid/os/NetworkOnMainThreadException;-><init>()V

    .line 97
    .line 98
    .line 99
    throw p1

    .line 100
    :cond_4
    invoke-virtual {v2}, LM1/h;->getValue()Ljava/lang/Object;

    .line 101
    .line 102
    .line 103
    move-result-object p2

    .line 104
    check-cast p2, Lq2/d;

    .line 105
    .line 106
    check-cast p2, Lq2/r;

    .line 107
    .line 108
    invoke-virtual {p2, p1}, Lq2/r;->a(Le0/d;)Lu2/j;

    .line 109
    .line 110
    .line 111
    move-result-object p1

    .line 112
    iput v3, v0, Lr1/j;->l:I

    .line 113
    .line 114
    new-instance p2, Li2/g;

    .line 115
    .line 116
    invoke-static {v0}, Ly2/l;->L(LQ1/d;)LQ1/d;

    .line 117
    .line 118
    .line 119
    move-result-object v0

    .line 120
    invoke-direct {p2, v3, v0}, Li2/g;-><init>(ILQ1/d;)V

    .line 121
    .line 122
    .line 123
    invoke-virtual {p2}, Li2/g;->v()V

    .line 124
    .line 125
    .line 126
    new-instance v0, LB1/g;

    .line 127
    .line 128
    invoke-direct {v0, p1, p2}, LB1/g;-><init>(Lu2/j;Li2/g;)V

    .line 129
    .line 130
    .line 131
    invoke-virtual {p1, v0}, Lu2/j;->e(Lq2/e;)V

    .line 132
    .line 133
    .line 134
    invoke-virtual {p2, v0}, Li2/g;->x(LY1/l;)V

    .line 135
    .line 136
    .line 137
    invoke-virtual {p2}, Li2/g;->u()Ljava/lang/Object;

    .line 138
    .line 139
    .line 140
    move-result-object p2

    .line 141
    if-ne p2, v1, :cond_5

    .line 142
    .line 143
    return-object v1

    .line 144
    :cond_5
    :goto_1
    move-object p1, p2

    .line 145
    check-cast p1, Lq2/v;

    .line 146
    .line 147
    :goto_2
    invoke-virtual {p1}, Lq2/v;->c()Z

    .line 148
    .line 149
    .line 150
    move-result p2

    .line 151
    if-nez p2, :cond_7

    .line 152
    .line 153
    const/16 p2, 0x130

    .line 154
    .line 155
    iget v0, p1, Lq2/v;->j:I

    .line 156
    .line 157
    if-eq v0, p2, :cond_7

    .line 158
    .line 159
    iget-object p2, p1, Lq2/v;->m:Lo1/n;

    .line 160
    .line 161
    if-eqz p2, :cond_6

    .line 162
    .line 163
    invoke-static {p2}, LB1/f;->a(Ljava/io/Closeable;)V

    .line 164
    .line 165
    .line 166
    :cond_6
    new-instance p2, LM1/d;

    .line 167
    .line 168
    new-instance v1, Ljava/lang/StringBuilder;

    .line 169
    .line 170
    const-string v2, "HTTP "

    .line 171
    .line 172
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 173
    .line 174
    .line 175
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 176
    .line 177
    .line 178
    const-string v0, ": "

    .line 179
    .line 180
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 181
    .line 182
    .line 183
    iget-object p1, p1, Lq2/v;->i:Ljava/lang/String;

    .line 184
    .line 185
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 186
    .line 187
    .line 188
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 189
    .line 190
    .line 191
    move-result-object p1

    .line 192
    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 193
    .line 194
    .line 195
    throw p2

    .line 196
    :cond_7
    return-object p1
.end method

.method public final c()LD2/n;
    .locals 1

    .line 1
    iget-object v0, p0, Lr1/l;->d:LM1/h;

    .line 2
    .line 3
    invoke-virtual {v0}, LM1/h;->getValue()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-static {v0}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    check-cast v0, Lp1/j;

    .line 11
    .line 12
    iget-object v0, v0, Lp1/j;->a:LD2/u;

    .line 13
    .line 14
    return-object v0
.end method

.method public final e()Le0/d;
    .locals 6

    .line 1
    new-instance v0, LB/g;

    .line 2
    .line 3
    invoke-direct {v0}, LB/g;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lr1/l;->a:Ljava/lang/String;

    .line 7
    .line 8
    invoke-virtual {v0, v1}, LB/g;->C(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    iget-object v1, p0, Lr1/l;->b:Lx1/m;

    .line 12
    .line 13
    iget-object v2, v1, Lx1/m;->j:Lq2/l;

    .line 14
    .line 15
    const-string v3, "headers"

    .line 16
    .line 17
    invoke-static {v2, v3}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {v2}, Lq2/l;->d()Lp0/c;

    .line 21
    .line 22
    .line 23
    move-result-object v2

    .line 24
    iput-object v2, v0, LB/g;->j:Ljava/lang/Object;

    .line 25
    .line 26
    iget-object v2, v1, Lx1/m;->k:Lx1/q;

    .line 27
    .line 28
    iget-object v2, v2, Lx1/q;->a:Ljava/util/Map;

    .line 29
    .line 30
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 31
    .line 32
    .line 33
    move-result-object v2

    .line 34
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 35
    .line 36
    .line 37
    move-result-object v2

    .line 38
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 39
    .line 40
    .line 41
    move-result v3

    .line 42
    if-eqz v3, :cond_2

    .line 43
    .line 44
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    move-result-object v3

    .line 48
    check-cast v3, Ljava/util/Map$Entry;

    .line 49
    .line 50
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object v4

    .line 54
    const-string v5, "null cannot be cast to non-null type java.lang.Class<kotlin.Any>"

    .line 55
    .line 56
    invoke-static {v4, v5}, LZ1/g;->c(Ljava/lang/Object;Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    check-cast v4, Ljava/lang/Class;

    .line 60
    .line 61
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    move-result-object v3

    .line 65
    if-nez v3, :cond_0

    .line 66
    .line 67
    iget-object v3, v0, LB/g;->l:Ljava/lang/Object;

    .line 68
    .line 69
    check-cast v3, Ljava/util/LinkedHashMap;

    .line 70
    .line 71
    invoke-interface {v3, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    goto :goto_0

    .line 75
    :cond_0
    iget-object v5, v0, LB/g;->l:Ljava/lang/Object;

    .line 76
    .line 77
    check-cast v5, Ljava/util/LinkedHashMap;

    .line 78
    .line 79
    invoke-interface {v5}, Ljava/util/Map;->isEmpty()Z

    .line 80
    .line 81
    .line 82
    move-result v5

    .line 83
    if-eqz v5, :cond_1

    .line 84
    .line 85
    new-instance v5, Ljava/util/LinkedHashMap;

    .line 86
    .line 87
    invoke-direct {v5}, Ljava/util/LinkedHashMap;-><init>()V

    .line 88
    .line 89
    .line 90
    iput-object v5, v0, LB/g;->l:Ljava/lang/Object;

    .line 91
    .line 92
    :cond_1
    iget-object v5, v0, LB/g;->l:Ljava/lang/Object;

    .line 93
    .line 94
    check-cast v5, Ljava/util/LinkedHashMap;

    .line 95
    .line 96
    invoke-virtual {v4, v3}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-result-object v3

    .line 100
    invoke-static {v3}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 101
    .line 102
    .line 103
    invoke-interface {v5, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    goto :goto_0

    .line 107
    :cond_2
    iget-object v2, v1, Lx1/m;->n:Lx1/b;

    .line 108
    .line 109
    iget-boolean v3, v2, Lx1/b;->g:Z

    .line 110
    .line 111
    iget-object v1, v1, Lx1/m;->o:Lx1/b;

    .line 112
    .line 113
    iget-boolean v1, v1, Lx1/b;->g:Z

    .line 114
    .line 115
    if-nez v1, :cond_3

    .line 116
    .line 117
    if-eqz v3, :cond_3

    .line 118
    .line 119
    sget-object v1, Lq2/c;->o:Lq2/c;

    .line 120
    .line 121
    invoke-virtual {v0, v1}, LB/g;->g(Lq2/c;)V

    .line 122
    .line 123
    .line 124
    goto :goto_1

    .line 125
    :cond_3
    if-eqz v1, :cond_5

    .line 126
    .line 127
    if-nez v3, :cond_5

    .line 128
    .line 129
    iget-boolean v1, v2, Lx1/b;->h:Z

    .line 130
    .line 131
    if-eqz v1, :cond_4

    .line 132
    .line 133
    sget-object v1, Lq2/c;->n:Lq2/c;

    .line 134
    .line 135
    invoke-virtual {v0, v1}, LB/g;->g(Lq2/c;)V

    .line 136
    .line 137
    .line 138
    goto :goto_1

    .line 139
    :cond_4
    sget-object v1, Lr1/l;->f:Lq2/c;

    .line 140
    .line 141
    invoke-virtual {v0, v1}, LB/g;->g(Lq2/c;)V

    .line 142
    .line 143
    .line 144
    goto :goto_1

    .line 145
    :cond_5
    if-nez v1, :cond_6

    .line 146
    .line 147
    if-nez v3, :cond_6

    .line 148
    .line 149
    sget-object v1, Lr1/l;->g:Lq2/c;

    .line 150
    .line 151
    invoke-virtual {v0, v1}, LB/g;->g(Lq2/c;)V

    .line 152
    .line 153
    .line 154
    :cond_6
    :goto_1
    invoke-virtual {v0}, LB/g;->f()Le0/d;

    .line 155
    .line 156
    .line 157
    move-result-object v0

    .line 158
    return-object v0
.end method

.method public final f(Lp1/i;)Lw1/b;
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    :try_start_0
    invoke-virtual {p0}, Lr1/l;->c()LD2/n;

    .line 3
    .line 4
    .line 5
    move-result-object v1

    .line 6
    iget-object p1, p1, Lp1/i;->g:Lp1/d;

    .line 7
    .line 8
    iget-boolean v2, p1, Lp1/d;->h:Z

    .line 9
    .line 10
    if-nez v2, :cond_1

    .line 11
    .line 12
    iget-object p1, p1, Lp1/d;->g:Lp1/c;

    .line 13
    .line 14
    iget-object p1, p1, Lp1/c;->c:Ljava/util/ArrayList;

    .line 15
    .line 16
    const/4 v2, 0x0

    .line 17
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    check-cast p1, LD2/y;

    .line 22
    .line 23
    invoke-virtual {v1, p1}, LD2/n;->i(LD2/y;)LD2/H;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    invoke-static {p1}, Ly2/l;->i(LD2/H;)LD2/B;

    .line 28
    .line 29
    .line 30
    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 31
    :try_start_1
    new-instance v1, Lw1/b;

    .line 32
    .line 33
    invoke-direct {v1, p1}, Lw1/b;-><init>(LD2/B;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 34
    .line 35
    .line 36
    :try_start_2
    invoke-virtual {p1}, LD2/B;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 37
    .line 38
    .line 39
    move-object p1, v0

    .line 40
    goto :goto_1

    .line 41
    :catchall_0
    move-exception p1

    .line 42
    goto :goto_1

    .line 43
    :catchall_1
    move-exception v1

    .line 44
    :try_start_3
    invoke-virtual {p1}, LD2/B;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 45
    .line 46
    .line 47
    goto :goto_0

    .line 48
    :catchall_2
    move-exception p1

    .line 49
    :try_start_4
    invoke-static {v1, p1}, Landroid/support/v4/media/session/b;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    .line 50
    .line 51
    .line 52
    :goto_0
    move-object p1, v1

    .line 53
    move-object v1, v0

    .line 54
    :goto_1
    if-nez p1, :cond_0

    .line 55
    .line 56
    return-object v1

    .line 57
    :cond_0
    throw p1

    .line 58
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 59
    .line 60
    const-string v1, "snapshot is closed"

    .line 61
    .line 62
    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 63
    .line 64
    .line 65
    throw p1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 66
    :catch_0
    return-object v0
.end method

.method public final g(Lp1/i;)Lo1/m;
    .locals 4

    .line 1
    iget-object v0, p1, Lp1/i;->g:Lp1/d;

    .line 2
    .line 3
    iget-boolean v1, v0, Lp1/d;->h:Z

    .line 4
    .line 5
    if-nez v1, :cond_1

    .line 6
    .line 7
    iget-object v0, v0, Lp1/d;->g:Lp1/c;

    .line 8
    .line 9
    iget-object v0, v0, Lp1/c;->c:Ljava/util/ArrayList;

    .line 10
    .line 11
    const/4 v1, 0x1

    .line 12
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    check-cast v0, LD2/y;

    .line 17
    .line 18
    invoke-virtual {p0}, Lr1/l;->c()LD2/n;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    iget-object v2, p0, Lr1/l;->b:Lx1/m;

    .line 23
    .line 24
    iget-object v2, v2, Lx1/m;->i:Ljava/lang/String;

    .line 25
    .line 26
    if-nez v2, :cond_0

    .line 27
    .line 28
    iget-object v2, p0, Lr1/l;->a:Ljava/lang/String;

    .line 29
    .line 30
    :cond_0
    new-instance v3, Lo1/m;

    .line 31
    .line 32
    invoke-direct {v3, v0, v1, v2, p1}, Lo1/m;-><init>(LD2/y;LD2/n;Ljava/lang/String;Ljava/io/Closeable;)V

    .line 33
    .line 34
    .line 35
    return-object v3

    .line 36
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 37
    .line 38
    const-string v0, "snapshot is closed"

    .line 39
    .line 40
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    throw p1
.end method

.method public final h(Lp1/i;Le0/d;Lq2/v;Lw1/b;)Lp1/i;
    .locals 3

    .line 1
    iget-object v0, p0, Lr1/l;->b:Lx1/m;

    .line 2
    .line 3
    iget-object v0, v0, Lx1/m;->n:Lx1/b;

    .line 4
    .line 5
    iget-boolean v0, v0, Lx1/b;->h:Z

    .line 6
    .line 7
    const/4 v1, 0x0

    .line 8
    if-eqz v0, :cond_a

    .line 9
    .line 10
    iget-boolean v0, p0, Lr1/l;->e:Z

    .line 11
    .line 12
    if-eqz v0, :cond_1

    .line 13
    .line 14
    invoke-virtual {p2}, Le0/d;->d()Lq2/c;

    .line 15
    .line 16
    .line 17
    move-result-object p2

    .line 18
    iget-boolean p2, p2, Lq2/c;->b:Z

    .line 19
    .line 20
    if-nez p2, :cond_a

    .line 21
    .line 22
    iget-object p2, p3, Lq2/v;->t:Lq2/c;

    .line 23
    .line 24
    if-nez p2, :cond_0

    .line 25
    .line 26
    sget-object p2, Lq2/c;->n:Lq2/c;

    .line 27
    .line 28
    iget-object p2, p3, Lq2/v;->l:Lq2/l;

    .line 29
    .line 30
    invoke-static {p2}, Li/a;->o(Lq2/l;)Lq2/c;

    .line 31
    .line 32
    .line 33
    move-result-object p2

    .line 34
    iput-object p2, p3, Lq2/v;->t:Lq2/c;

    .line 35
    .line 36
    :cond_0
    iget-boolean p2, p2, Lq2/c;->b:Z

    .line 37
    .line 38
    if-nez p2, :cond_a

    .line 39
    .line 40
    const-string p2, "Vary"

    .line 41
    .line 42
    iget-object v0, p3, Lq2/v;->l:Lq2/l;

    .line 43
    .line 44
    invoke-virtual {v0, p2}, Lq2/l;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object p2

    .line 48
    const-string v0, "*"

    .line 49
    .line 50
    invoke-static {p2, v0}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 51
    .line 52
    .line 53
    move-result p2

    .line 54
    if-nez p2, :cond_a

    .line 55
    .line 56
    :cond_1
    if-eqz p1, :cond_2

    .line 57
    .line 58
    iget-object p1, p1, Lp1/i;->g:Lp1/d;

    .line 59
    .line 60
    iget-object p2, p1, Lp1/d;->i:Lp1/g;

    .line 61
    .line 62
    monitor-enter p2

    .line 63
    :try_start_0
    invoke-virtual {p1}, Lp1/d;->close()V

    .line 64
    .line 65
    .line 66
    iget-object p1, p1, Lp1/d;->g:Lp1/c;

    .line 67
    .line 68
    iget-object p1, p1, Lp1/c;->a:Ljava/lang/String;

    .line 69
    .line 70
    invoke-virtual {p2, p1}, Lp1/g;->c(Ljava/lang/String;)Lp1/b;

    .line 71
    .line 72
    .line 73
    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 74
    monitor-exit p2

    .line 75
    if-eqz p1, :cond_4

    .line 76
    .line 77
    new-instance p2, Lh/M;

    .line 78
    .line 79
    invoke-direct {p2, p1}, Lh/M;-><init>(Ljava/lang/Object;)V

    .line 80
    .line 81
    .line 82
    goto :goto_0

    .line 83
    :catchall_0
    move-exception p1

    .line 84
    monitor-exit p2

    .line 85
    throw p1

    .line 86
    :cond_2
    iget-object p1, p0, Lr1/l;->d:LM1/h;

    .line 87
    .line 88
    invoke-virtual {p1}, LM1/h;->getValue()Ljava/lang/Object;

    .line 89
    .line 90
    .line 91
    move-result-object p1

    .line 92
    check-cast p1, Lp1/j;

    .line 93
    .line 94
    if-eqz p1, :cond_4

    .line 95
    .line 96
    iget-object p2, p0, Lr1/l;->b:Lx1/m;

    .line 97
    .line 98
    iget-object p2, p2, Lx1/m;->i:Ljava/lang/String;

    .line 99
    .line 100
    if-nez p2, :cond_3

    .line 101
    .line 102
    iget-object p2, p0, Lr1/l;->a:Ljava/lang/String;

    .line 103
    .line 104
    :cond_3
    iget-object p1, p1, Lp1/j;->b:Lp1/g;

    .line 105
    .line 106
    sget-object v0, LD2/k;->j:LD2/k;

    .line 107
    .line 108
    invoke-static {p2}, LB2/a;->o(Ljava/lang/String;)LD2/k;

    .line 109
    .line 110
    .line 111
    move-result-object p2

    .line 112
    const-string v0, "SHA-256"

    .line 113
    .line 114
    invoke-virtual {p2, v0}, LD2/k;->b(Ljava/lang/String;)LD2/k;

    .line 115
    .line 116
    .line 117
    move-result-object p2

    .line 118
    invoke-virtual {p2}, LD2/k;->d()Ljava/lang/String;

    .line 119
    .line 120
    .line 121
    move-result-object p2

    .line 122
    invoke-virtual {p1, p2}, Lp1/g;->c(Ljava/lang/String;)Lp1/b;

    .line 123
    .line 124
    .line 125
    move-result-object p1

    .line 126
    if-eqz p1, :cond_4

    .line 127
    .line 128
    new-instance p2, Lh/M;

    .line 129
    .line 130
    invoke-direct {p2, p1}, Lh/M;-><init>(Ljava/lang/Object;)V

    .line 131
    .line 132
    .line 133
    goto :goto_0

    .line 134
    :cond_4
    move-object p2, v1

    .line 135
    :goto_0
    if-nez p2, :cond_5

    .line 136
    .line 137
    return-object v1

    .line 138
    :cond_5
    const/4 p1, 0x0

    .line 139
    :try_start_1
    iget v0, p3, Lq2/v;->j:I

    .line 140
    .line 141
    const/16 v2, 0x130

    .line 142
    .line 143
    if-ne v0, v2, :cond_7

    .line 144
    .line 145
    if-eqz p4, :cond_7

    .line 146
    .line 147
    invoke-virtual {p3}, Lq2/v;->d()Lq2/u;

    .line 148
    .line 149
    .line 150
    move-result-object v0

    .line 151
    iget-object p4, p4, Lw1/b;->f:Lq2/l;

    .line 152
    .line 153
    iget-object v2, p3, Lq2/v;->l:Lq2/l;

    .line 154
    .line 155
    invoke-static {p4, v2}, Lk0/p;->c(Lq2/l;Lq2/l;)Lq2/l;

    .line 156
    .line 157
    .line 158
    move-result-object p4

    .line 159
    invoke-virtual {p4}, Lq2/l;->d()Lp0/c;

    .line 160
    .line 161
    .line 162
    move-result-object p4

    .line 163
    iput-object p4, v0, Lq2/u;->f:Lp0/c;

    .line 164
    .line 165
    invoke-virtual {v0}, Lq2/u;->a()Lq2/v;

    .line 166
    .line 167
    .line 168
    move-result-object p4

    .line 169
    invoke-virtual {p0}, Lr1/l;->c()LD2/n;

    .line 170
    .line 171
    .line 172
    move-result-object v0

    .line 173
    iget-object v2, p2, Lh/M;->g:Ljava/lang/Object;

    .line 174
    .line 175
    check-cast v2, Lp1/b;

    .line 176
    .line 177
    invoke-virtual {v2, p1}, Lp1/b;->d(I)LD2/y;

    .line 178
    .line 179
    .line 180
    move-result-object v2

    .line 181
    invoke-virtual {v0, v2}, LD2/n;->h(LD2/y;)LD2/F;

    .line 182
    .line 183
    .line 184
    move-result-object v0

    .line 185
    invoke-static {v0}, Ly2/l;->h(LD2/F;)LD2/A;

    .line 186
    .line 187
    .line 188
    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 189
    :try_start_2
    new-instance v2, Lw1/b;

    .line 190
    .line 191
    invoke-direct {v2, p4}, Lw1/b;-><init>(Lq2/v;)V

    .line 192
    .line 193
    .line 194
    invoke-virtual {v2, v0}, Lw1/b;->a(LD2/A;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 195
    .line 196
    .line 197
    :try_start_3
    invoke-virtual {v0}, LD2/A;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 198
    .line 199
    .line 200
    goto :goto_3

    .line 201
    :catchall_1
    move-exception v1

    .line 202
    goto :goto_3

    .line 203
    :goto_1
    move-object v1, p4

    .line 204
    goto :goto_2

    .line 205
    :catchall_2
    move-exception p4

    .line 206
    goto :goto_1

    .line 207
    :goto_2
    :try_start_4
    invoke-virtual {v0}, LD2/A;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 208
    .line 209
    .line 210
    goto :goto_3

    .line 211
    :catchall_3
    move-exception p4

    .line 212
    :try_start_5
    invoke-static {v1, p4}, Landroid/support/v4/media/session/b;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    .line 213
    .line 214
    .line 215
    :goto_3
    if-nez v1, :cond_6

    .line 216
    .line 217
    goto/16 :goto_9

    .line 218
    .line 219
    :cond_6
    throw v1

    .line 220
    :catchall_4
    move-exception p1

    .line 221
    goto/16 :goto_b

    .line 222
    .line 223
    :catch_0
    move-exception p4

    .line 224
    goto/16 :goto_a

    .line 225
    .line 226
    :cond_7
    invoke-virtual {p0}, Lr1/l;->c()LD2/n;

    .line 227
    .line 228
    .line 229
    move-result-object p4

    .line 230
    iget-object v0, p2, Lh/M;->g:Ljava/lang/Object;

    .line 231
    .line 232
    check-cast v0, Lp1/b;

    .line 233
    .line 234
    invoke-virtual {v0, p1}, Lp1/b;->d(I)LD2/y;

    .line 235
    .line 236
    .line 237
    move-result-object v0

    .line 238
    invoke-virtual {p4, v0}, LD2/n;->h(LD2/y;)LD2/F;

    .line 239
    .line 240
    .line 241
    move-result-object p4

    .line 242
    invoke-static {p4}, Ly2/l;->h(LD2/F;)LD2/A;

    .line 243
    .line 244
    .line 245
    move-result-object p4
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 246
    :try_start_6
    new-instance v0, Lw1/b;

    .line 247
    .line 248
    invoke-direct {v0, p3}, Lw1/b;-><init>(Lq2/v;)V

    .line 249
    .line 250
    .line 251
    invoke-virtual {v0, p4}, Lw1/b;->a(LD2/A;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    .line 252
    .line 253
    .line 254
    :try_start_7
    invoke-virtual {p4}, LD2/A;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    .line 255
    .line 256
    .line 257
    move-object p4, v1

    .line 258
    goto :goto_5

    .line 259
    :catchall_5
    move-exception p4

    .line 260
    goto :goto_5

    .line 261
    :catchall_6
    move-exception v0

    .line 262
    :try_start_8
    invoke-virtual {p4}, LD2/A;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    .line 263
    .line 264
    .line 265
    goto :goto_4

    .line 266
    :catchall_7
    move-exception p4

    .line 267
    :try_start_9
    invoke-static {v0, p4}, Landroid/support/v4/media/session/b;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    .line 268
    .line 269
    .line 270
    :goto_4
    move-object p4, v0

    .line 271
    :goto_5
    if-nez p4, :cond_9

    .line 272
    .line 273
    invoke-virtual {p0}, Lr1/l;->c()LD2/n;

    .line 274
    .line 275
    .line 276
    move-result-object p4

    .line 277
    iget-object v0, p2, Lh/M;->g:Ljava/lang/Object;

    .line 278
    .line 279
    check-cast v0, Lp1/b;

    .line 280
    .line 281
    const/4 v2, 0x1

    .line 282
    invoke-virtual {v0, v2}, Lp1/b;->d(I)LD2/y;

    .line 283
    .line 284
    .line 285
    move-result-object v0

    .line 286
    invoke-virtual {p4, v0}, LD2/n;->h(LD2/y;)LD2/F;

    .line 287
    .line 288
    .line 289
    move-result-object p4

    .line 290
    invoke-static {p4}, Ly2/l;->h(LD2/F;)LD2/A;

    .line 291
    .line 292
    .line 293
    move-result-object p4
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 294
    :try_start_a
    iget-object v0, p3, Lq2/v;->m:Lo1/n;

    .line 295
    .line 296
    invoke-static {v0}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 297
    .line 298
    .line 299
    invoke-virtual {v0}, Lo1/n;->f()LD2/j;

    .line 300
    .line 301
    .line 302
    move-result-object v0

    .line 303
    invoke-interface {v0, p4}, LD2/j;->i(LD2/A;)J
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_9

    .line 304
    .line 305
    .line 306
    :try_start_b
    invoke-virtual {p4}, LD2/A;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_8

    .line 307
    .line 308
    .line 309
    goto :goto_8

    .line 310
    :catchall_8
    move-exception v1

    .line 311
    goto :goto_8

    .line 312
    :goto_6
    move-object v1, v0

    .line 313
    goto :goto_7

    .line 314
    :catchall_9
    move-exception v0

    .line 315
    goto :goto_6

    .line 316
    :goto_7
    :try_start_c
    invoke-virtual {p4}, LD2/A;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_a

    .line 317
    .line 318
    .line 319
    goto :goto_8

    .line 320
    :catchall_a
    move-exception p4

    .line 321
    :try_start_d
    invoke-static {v1, p4}, Landroid/support/v4/media/session/b;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    .line 322
    .line 323
    .line 324
    :goto_8
    if-nez v1, :cond_8

    .line 325
    .line 326
    :goto_9
    invoke-virtual {p2}, Lh/M;->n()Lp1/i;

    .line 327
    .line 328
    .line 329
    move-result-object p1
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_0
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    .line 330
    invoke-static {p3}, LB1/f;->a(Ljava/io/Closeable;)V

    .line 331
    .line 332
    .line 333
    return-object p1

    .line 334
    :cond_8
    :try_start_e
    throw v1

    .line 335
    :cond_9
    throw p4
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_0
    .catchall {:try_start_e .. :try_end_e} :catchall_4

    .line 336
    :goto_a
    :try_start_f
    sget-object v0, LB1/f;->a:Landroid/graphics/Bitmap$Config;
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_4

    .line 337
    .line 338
    :try_start_10
    iget-object p2, p2, Lh/M;->g:Ljava/lang/Object;

    .line 339
    .line 340
    check-cast p2, Lp1/b;

    .line 341
    .line 342
    invoke-virtual {p2, p1}, Lp1/b;->b(Z)V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_1
    .catchall {:try_start_10 .. :try_end_10} :catchall_4

    .line 343
    .line 344
    .line 345
    :catch_1
    :try_start_11
    throw p4
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_4

    .line 346
    :goto_b
    invoke-static {p3}, LB1/f;->a(Ljava/io/Closeable;)V

    .line 347
    .line 348
    .line 349
    throw p1

    .line 350
    :cond_a
    if-eqz p1, :cond_b

    .line 351
    .line 352
    invoke-static {p1}, LB1/f;->a(Ljava/io/Closeable;)V

    .line 353
    .line 354
    .line 355
    :cond_b
    return-object v1
.end method
