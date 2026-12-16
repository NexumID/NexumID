.class public final LP0/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/n;


# static fields
.field public static final K:[B

.field public static final L:LV/o;


# instance fields
.field public A:LP0/l;

.field public B:I

.field public C:I

.field public D:I

.field public E:Z

.field public F:Z

.field public G:Lv0/p;

.field public H:[Lv0/F;

.field public I:[Lv0/F;

.field public J:Z

.field public final a:LS0/h;

.field public final b:I

.field public final c:Ljava/util/List;

.field public final d:Landroid/util/SparseArray;

.field public final e:LY/q;

.field public final f:LY/q;

.field public final g:LY/q;

.field public final h:[B

.field public final i:LY/q;

.field public final j:LY/v;

.field public final k:LB/c;

.field public final l:LY/q;

.field public final m:Ljava/util/ArrayDeque;

.field public final n:Ljava/util/ArrayDeque;

.field public final o:LZ/s;

.field public p:LG1/Y;

.field public q:I

.field public r:I

.field public s:J

.field public t:I

.field public u:LY/q;

.field public v:J

.field public w:I

.field public x:J

.field public y:J

.field public z:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    const/16 v0, 0x10

    .line 2
    .line 3
    new-array v0, v0, [B

    .line 4
    .line 5
    fill-array-data v0, :array_0

    .line 6
    .line 7
    .line 8
    sput-object v0, LP0/m;->K:[B

    .line 9
    .line 10
    new-instance v0, LV/n;

    .line 11
    .line 12
    invoke-direct {v0}, LV/n;-><init>()V

    .line 13
    .line 14
    .line 15
    const-string v1, "application/x-emsg"

    .line 16
    .line 17
    invoke-static {v1}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    iput-object v1, v0, LV/n;->m:Ljava/lang/String;

    .line 22
    .line 23
    new-instance v1, LV/o;

    .line 24
    .line 25
    invoke-direct {v1, v0}, LV/o;-><init>(LV/n;)V

    .line 26
    .line 27
    .line 28
    sput-object v1, LP0/m;->L:LV/o;

    .line 29
    .line 30
    return-void

    .line 31
    :array_0
    .array-data 1
        -0x5et
        0x39t
        0x4ft
        0x52t
        0x5at
        -0x65t
        0x4ft
        0x14t
        -0x5et
        0x44t
        0x6ct
        0x42t
        0x7ct
        0x64t
        -0x73t
        -0xct
    .end array-data
.end method

.method public constructor <init>(LS0/h;ILY/v;Ljava/util/List;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, LP0/m;->a:LS0/h;

    .line 5
    .line 6
    iput p2, p0, LP0/m;->b:I

    .line 7
    .line 8
    iput-object p3, p0, LP0/m;->j:LY/v;

    .line 9
    .line 10
    invoke-static {p4}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    iput-object p1, p0, LP0/m;->c:Ljava/util/List;

    .line 15
    .line 16
    new-instance p1, LB/c;

    .line 17
    .line 18
    const/4 p2, 0x1

    .line 19
    const/4 p3, 0x0

    .line 20
    invoke-direct {p1, p2, p3}, LB/c;-><init>(IB)V

    .line 21
    .line 22
    .line 23
    iput-object p1, p0, LP0/m;->k:LB/c;

    .line 24
    .line 25
    new-instance p1, LY/q;

    .line 26
    .line 27
    const/16 p2, 0x10

    .line 28
    .line 29
    invoke-direct {p1, p2}, LY/q;-><init>(I)V

    .line 30
    .line 31
    .line 32
    iput-object p1, p0, LP0/m;->l:LY/q;

    .line 33
    .line 34
    new-instance p1, LY/q;

    .line 35
    .line 36
    sget-object p4, LZ/p;->a:[B

    .line 37
    .line 38
    invoke-direct {p1, p4}, LY/q;-><init>([B)V

    .line 39
    .line 40
    .line 41
    iput-object p1, p0, LP0/m;->e:LY/q;

    .line 42
    .line 43
    new-instance p1, LY/q;

    .line 44
    .line 45
    const/4 p4, 0x5

    .line 46
    invoke-direct {p1, p4}, LY/q;-><init>(I)V

    .line 47
    .line 48
    .line 49
    iput-object p1, p0, LP0/m;->f:LY/q;

    .line 50
    .line 51
    new-instance p1, LY/q;

    .line 52
    .line 53
    invoke-direct {p1}, LY/q;-><init>()V

    .line 54
    .line 55
    .line 56
    iput-object p1, p0, LP0/m;->g:LY/q;

    .line 57
    .line 58
    new-array p1, p2, [B

    .line 59
    .line 60
    iput-object p1, p0, LP0/m;->h:[B

    .line 61
    .line 62
    new-instance p2, LY/q;

    .line 63
    .line 64
    invoke-direct {p2, p1}, LY/q;-><init>([B)V

    .line 65
    .line 66
    .line 67
    iput-object p2, p0, LP0/m;->i:LY/q;

    .line 68
    .line 69
    new-instance p1, Ljava/util/ArrayDeque;

    .line 70
    .line 71
    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    .line 72
    .line 73
    .line 74
    iput-object p1, p0, LP0/m;->m:Ljava/util/ArrayDeque;

    .line 75
    .line 76
    new-instance p1, Ljava/util/ArrayDeque;

    .line 77
    .line 78
    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    .line 79
    .line 80
    .line 81
    iput-object p1, p0, LP0/m;->n:Ljava/util/ArrayDeque;

    .line 82
    .line 83
    new-instance p1, Landroid/util/SparseArray;

    .line 84
    .line 85
    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    .line 86
    .line 87
    .line 88
    iput-object p1, p0, LP0/m;->d:Landroid/util/SparseArray;

    .line 89
    .line 90
    sget-object p1, LG1/G;->h:LG1/E;

    .line 91
    .line 92
    sget-object p1, LG1/Y;->k:LG1/Y;

    .line 93
    .line 94
    iput-object p1, p0, LP0/m;->p:LG1/Y;

    .line 95
    .line 96
    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    .line 97
    .line 98
    .line 99
    .line 100
    .line 101
    iput-wide p1, p0, LP0/m;->y:J

    .line 102
    .line 103
    iput-wide p1, p0, LP0/m;->x:J

    .line 104
    .line 105
    iput-wide p1, p0, LP0/m;->z:J

    .line 106
    .line 107
    sget-object p1, Lv0/p;->f:Lf1/d;

    .line 108
    .line 109
    iput-object p1, p0, LP0/m;->G:Lv0/p;

    .line 110
    .line 111
    new-array p1, p3, [Lv0/F;

    .line 112
    .line 113
    iput-object p1, p0, LP0/m;->H:[Lv0/F;

    .line 114
    .line 115
    new-array p1, p3, [Lv0/F;

    .line 116
    .line 117
    iput-object p1, p0, LP0/m;->I:[Lv0/F;

    .line 118
    .line 119
    new-instance p1, LZ/s;

    .line 120
    .line 121
    new-instance p2, LP0/j;

    .line 122
    .line 123
    invoke-direct {p2, p0}, LP0/j;-><init>(LP0/m;)V

    .line 124
    .line 125
    .line 126
    invoke-direct {p1, p2}, LZ/s;-><init>(LZ/r;)V

    .line 127
    .line 128
    .line 129
    iput-object p1, p0, LP0/m;->o:LZ/s;

    .line 130
    .line 131
    return-void
.end method

.method public static b(Ljava/util/ArrayList;)LV/j;
    .locals 19

    .line 1
    invoke-virtual/range {p0 .. p0}, Ljava/util/ArrayList;->size()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v3, 0x0

    .line 6
    const/4 v4, 0x0

    .line 7
    :goto_0
    if-ge v3, v0, :cond_a

    .line 8
    .line 9
    move-object/from16 v5, p0

    .line 10
    .line 11
    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v6

    .line 15
    check-cast v6, LZ/c;

    .line 16
    .line 17
    iget v7, v6, LZ/d;->h:I

    .line 18
    .line 19
    const v8, 0x70737368    # 3.013775E29f

    .line 20
    .line 21
    .line 22
    if-ne v7, v8, :cond_9

    .line 23
    .line 24
    if-nez v4, :cond_0

    .line 25
    .line 26
    new-instance v4, Ljava/util/ArrayList;

    .line 27
    .line 28
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 29
    .line 30
    .line 31
    :cond_0
    iget-object v6, v6, LZ/c;->i:LY/q;

    .line 32
    .line 33
    iget-object v6, v6, LY/q;->a:[B

    .line 34
    .line 35
    new-instance v7, LY/q;

    .line 36
    .line 37
    invoke-direct {v7, v6}, LY/q;-><init>([B)V

    .line 38
    .line 39
    .line 40
    iget v8, v7, LY/q;->c:I

    .line 41
    .line 42
    const/16 v9, 0x20

    .line 43
    .line 44
    const/4 v10, 0x0

    .line 45
    if-ge v8, v9, :cond_1

    .line 46
    .line 47
    :goto_1
    move/from16 v16, v3

    .line 48
    .line 49
    goto/16 :goto_3

    .line 50
    .line 51
    :cond_1
    const/4 v8, 0x0

    .line 52
    invoke-virtual {v7, v8}, LY/q;->G(I)V

    .line 53
    .line 54
    .line 55
    invoke-virtual {v7}, LY/q;->a()I

    .line 56
    .line 57
    .line 58
    move-result v9

    .line 59
    invoke-virtual {v7}, LY/q;->h()I

    .line 60
    .line 61
    .line 62
    move-result v11

    .line 63
    const-string v12, "PsshAtomUtil"

    .line 64
    .line 65
    if-eq v11, v9, :cond_2

    .line 66
    .line 67
    new-instance v7, Ljava/lang/StringBuilder;

    .line 68
    .line 69
    const-string v8, "Advertised atom size ("

    .line 70
    .line 71
    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 72
    .line 73
    .line 74
    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 75
    .line 76
    .line 77
    const-string v8, ") does not match buffer size: "

    .line 78
    .line 79
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 80
    .line 81
    .line 82
    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 83
    .line 84
    .line 85
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object v7

    .line 89
    invoke-static {v12, v7}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    .line 91
    .line 92
    goto :goto_1

    .line 93
    :cond_2
    invoke-virtual {v7}, LY/q;->h()I

    .line 94
    .line 95
    .line 96
    move-result v9

    .line 97
    const v11, 0x70737368    # 3.013775E29f

    .line 98
    .line 99
    .line 100
    if-eq v9, v11, :cond_3

    .line 101
    .line 102
    const-string v7, "Atom type is not pssh: "

    .line 103
    .line 104
    invoke-static {v9, v7, v12}, LE/h;->s(ILjava/lang/String;Ljava/lang/String;)V

    .line 105
    .line 106
    .line 107
    goto :goto_1

    .line 108
    :cond_3
    invoke-virtual {v7}, LY/q;->h()I

    .line 109
    .line 110
    .line 111
    move-result v9

    .line 112
    invoke-static {v9}, LP0/h;->c(I)I

    .line 113
    .line 114
    .line 115
    move-result v9

    .line 116
    const/4 v11, 0x1

    .line 117
    if-le v9, v11, :cond_4

    .line 118
    .line 119
    const-string v7, "Unsupported pssh version: "

    .line 120
    .line 121
    invoke-static {v9, v7, v12}, LE/h;->s(ILjava/lang/String;Ljava/lang/String;)V

    .line 122
    .line 123
    .line 124
    goto :goto_1

    .line 125
    :cond_4
    new-instance v13, Ljava/util/UUID;

    .line 126
    .line 127
    invoke-virtual {v7}, LY/q;->o()J

    .line 128
    .line 129
    .line 130
    move-result-wide v14

    .line 131
    move/from16 v16, v3

    .line 132
    .line 133
    invoke-virtual {v7}, LY/q;->o()J

    .line 134
    .line 135
    .line 136
    move-result-wide v2

    .line 137
    invoke-direct {v13, v14, v15, v2, v3}, Ljava/util/UUID;-><init>(JJ)V

    .line 138
    .line 139
    .line 140
    if-ne v9, v11, :cond_5

    .line 141
    .line 142
    invoke-virtual {v7}, LY/q;->y()I

    .line 143
    .line 144
    .line 145
    move-result v2

    .line 146
    new-array v3, v2, [Ljava/util/UUID;

    .line 147
    .line 148
    const/4 v11, 0x0

    .line 149
    :goto_2
    if-ge v11, v2, :cond_5

    .line 150
    .line 151
    new-instance v14, Ljava/util/UUID;

    .line 152
    .line 153
    move/from16 v17, v2

    .line 154
    .line 155
    invoke-virtual {v7}, LY/q;->o()J

    .line 156
    .line 157
    .line 158
    move-result-wide v1

    .line 159
    move/from16 v18, v9

    .line 160
    .line 161
    invoke-virtual {v7}, LY/q;->o()J

    .line 162
    .line 163
    .line 164
    move-result-wide v8

    .line 165
    invoke-direct {v14, v1, v2, v8, v9}, Ljava/util/UUID;-><init>(JJ)V

    .line 166
    .line 167
    .line 168
    aput-object v14, v3, v11

    .line 169
    .line 170
    add-int/lit8 v11, v11, 0x1

    .line 171
    .line 172
    move/from16 v2, v17

    .line 173
    .line 174
    move/from16 v9, v18

    .line 175
    .line 176
    const/4 v8, 0x0

    .line 177
    goto :goto_2

    .line 178
    :cond_5
    move/from16 v18, v9

    .line 179
    .line 180
    invoke-virtual {v7}, LY/q;->y()I

    .line 181
    .line 182
    .line 183
    move-result v1

    .line 184
    invoke-virtual {v7}, LY/q;->a()I

    .line 185
    .line 186
    .line 187
    move-result v2

    .line 188
    if-eq v1, v2, :cond_6

    .line 189
    .line 190
    new-instance v3, Ljava/lang/StringBuilder;

    .line 191
    .line 192
    const-string v7, "Atom data size ("

    .line 193
    .line 194
    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 195
    .line 196
    .line 197
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 198
    .line 199
    .line 200
    const-string v1, ") does not match the bytes left: "

    .line 201
    .line 202
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 203
    .line 204
    .line 205
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 206
    .line 207
    .line 208
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 209
    .line 210
    .line 211
    move-result-object v1

    .line 212
    invoke-static {v12, v1}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    .line 214
    .line 215
    goto :goto_3

    .line 216
    :cond_6
    new-array v2, v1, [B

    .line 217
    .line 218
    const/4 v3, 0x0

    .line 219
    invoke-virtual {v7, v2, v3, v1}, LY/q;->f([BII)V

    .line 220
    .line 221
    .line 222
    new-instance v10, LE/d;

    .line 223
    .line 224
    move/from16 v1, v18

    .line 225
    .line 226
    invoke-direct {v10, v13, v1, v2}, LE/d;-><init>(Ljava/util/UUID;I[B)V

    .line 227
    .line 228
    .line 229
    :goto_3
    if-nez v10, :cond_7

    .line 230
    .line 231
    const/4 v1, 0x0

    .line 232
    goto :goto_4

    .line 233
    :cond_7
    iget-object v1, v10, LE/d;->h:Ljava/lang/Object;

    .line 234
    .line 235
    check-cast v1, Ljava/util/UUID;

    .line 236
    .line 237
    :goto_4
    if-nez v1, :cond_8

    .line 238
    .line 239
    const-string v1, "FragmentedMp4Extractor"

    .line 240
    .line 241
    const-string v2, "Skipped pssh atom (failed to extract uuid)"

    .line 242
    .line 243
    invoke-static {v1, v2}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V

    .line 244
    .line 245
    .line 246
    goto :goto_5

    .line 247
    :cond_8
    new-instance v2, LV/i;

    .line 248
    .line 249
    const-string v3, "video/mp4"

    .line 250
    .line 251
    const/4 v7, 0x0

    .line 252
    invoke-direct {v2, v1, v7, v3, v6}, LV/i;-><init>(Ljava/util/UUID;Ljava/lang/String;Ljava/lang/String;[B)V

    .line 253
    .line 254
    .line 255
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 256
    .line 257
    .line 258
    goto :goto_5

    .line 259
    :cond_9
    move/from16 v16, v3

    .line 260
    .line 261
    :goto_5
    add-int/lit8 v3, v16, 0x1

    .line 262
    .line 263
    goto/16 :goto_0

    .line 264
    .line 265
    :cond_a
    if-nez v4, :cond_b

    .line 266
    .line 267
    const/4 v1, 0x0

    .line 268
    goto :goto_6

    .line 269
    :cond_b
    new-instance v0, LV/j;

    .line 270
    .line 271
    const/4 v1, 0x0

    .line 272
    new-array v2, v1, [LV/i;

    .line 273
    .line 274
    invoke-interface {v4, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 275
    .line 276
    .line 277
    move-result-object v2

    .line 278
    check-cast v2, [LV/i;

    .line 279
    .line 280
    const/4 v3, 0x0

    .line 281
    invoke-direct {v0, v3, v1, v2}, LV/j;-><init>(Ljava/lang/String;Z[LV/i;)V

    .line 282
    .line 283
    .line 284
    move-object v1, v0

    .line 285
    :goto_6
    return-object v1
.end method

.method public static f(LY/q;ILP0/v;)V
    .locals 4

    .line 1
    const/4 v0, 0x1

    .line 2
    add-int/lit8 p1, p1, 0x8

    .line 3
    .line 4
    invoke-virtual {p0, p1}, LY/q;->G(I)V

    .line 5
    .line 6
    .line 7
    invoke-virtual {p0}, LY/q;->h()I

    .line 8
    .line 9
    .line 10
    move-result p1

    .line 11
    sget-object v1, LP0/h;->a:[B

    .line 12
    .line 13
    and-int/lit8 v1, p1, 0x1

    .line 14
    .line 15
    if-nez v1, :cond_3

    .line 16
    .line 17
    and-int/lit8 p1, p1, 0x2

    .line 18
    .line 19
    const/4 v1, 0x0

    .line 20
    if-eqz p1, :cond_0

    .line 21
    .line 22
    const/4 p1, 0x1

    .line 23
    goto :goto_0

    .line 24
    :cond_0
    const/4 p1, 0x0

    .line 25
    :goto_0
    invoke-virtual {p0}, LY/q;->y()I

    .line 26
    .line 27
    .line 28
    move-result v2

    .line 29
    if-nez v2, :cond_1

    .line 30
    .line 31
    iget-object p0, p2, LP0/v;->l:[Z

    .line 32
    .line 33
    iget p1, p2, LP0/v;->e:I

    .line 34
    .line 35
    invoke-static {p0, v1, p1, v1}, Ljava/util/Arrays;->fill([ZIIZ)V

    .line 36
    .line 37
    .line 38
    return-void

    .line 39
    :cond_1
    iget v3, p2, LP0/v;->e:I

    .line 40
    .line 41
    if-ne v2, v3, :cond_2

    .line 42
    .line 43
    iget-object v3, p2, LP0/v;->l:[Z

    .line 44
    .line 45
    invoke-static {v3, v1, v2, p1}, Ljava/util/Arrays;->fill([ZIIZ)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {p0}, LY/q;->a()I

    .line 49
    .line 50
    .line 51
    move-result p1

    .line 52
    iget-object v2, p2, LP0/v;->n:LY/q;

    .line 53
    .line 54
    invoke-virtual {v2, p1}, LY/q;->D(I)V

    .line 55
    .line 56
    .line 57
    iput-boolean v0, p2, LP0/v;->k:Z

    .line 58
    .line 59
    iput-boolean v0, p2, LP0/v;->o:Z

    .line 60
    .line 61
    iget-object p1, v2, LY/q;->a:[B

    .line 62
    .line 63
    iget v0, v2, LY/q;->c:I

    .line 64
    .line 65
    invoke-virtual {p0, p1, v1, v0}, LY/q;->f([BII)V

    .line 66
    .line 67
    .line 68
    invoke-virtual {v2, v1}, LY/q;->G(I)V

    .line 69
    .line 70
    .line 71
    iput-boolean v1, p2, LP0/v;->o:Z

    .line 72
    .line 73
    return-void

    .line 74
    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    .line 75
    .line 76
    const-string p1, "Senc sample count "

    .line 77
    .line 78
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 79
    .line 80
    .line 81
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 82
    .line 83
    .line 84
    const-string p1, " is different from fragment sample count"

    .line 85
    .line 86
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    .line 88
    .line 89
    iget p1, p2, LP0/v;->e:I

    .line 90
    .line 91
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 92
    .line 93
    .line 94
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object p0

    .line 98
    const/4 p1, 0x0

    .line 99
    invoke-static {p1, p0}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 100
    .line 101
    .line 102
    move-result-object p0

    .line 103
    throw p0

    .line 104
    :cond_3
    const-string p0, "Overriding TrackEncryptionBox parameters is unsupported."

    .line 105
    .line 106
    invoke-static {p0}, LV/G;->c(Ljava/lang/String;)LV/G;

    .line 107
    .line 108
    .line 109
    move-result-object p0

    .line 110
    throw p0
.end method


# virtual methods
.method public final a()V
    .locals 0

    .line 1
    return-void
.end method

.method public final c(Lv0/o;LV/r;)I
    .locals 33

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v0, p1

    .line 4
    .line 5
    :goto_0
    const/4 v2, 0x1

    .line 6
    :goto_1
    iget v3, v1, LP0/m;->q:I

    .line 7
    .line 8
    iget-object v4, v1, LP0/m;->m:Ljava/util/ArrayDeque;

    .line 9
    .line 10
    iget-object v5, v1, LP0/m;->d:Landroid/util/SparseArray;

    .line 11
    .line 12
    iget-object v9, v1, LP0/m;->o:LZ/s;

    .line 13
    .line 14
    const/4 v13, 0x2

    .line 15
    if-eqz v3, :cond_47

    .line 16
    .line 17
    iget-object v14, v1, LP0/m;->n:Ljava/util/ArrayDeque;

    .line 18
    .line 19
    iget-object v15, v1, LP0/m;->j:LY/v;

    .line 20
    .line 21
    const-string v8, "FragmentedMp4Extractor"

    .line 22
    .line 23
    if-eq v3, v2, :cond_36

    .line 24
    .line 25
    const-wide v16, 0x7fffffffffffffffL

    .line 26
    .line 27
    .line 28
    .line 29
    .line 30
    if-eq v3, v13, :cond_31

    .line 31
    .line 32
    iget-object v3, v1, LP0/m;->A:LP0/l;

    .line 33
    .line 34
    if-nez v3, :cond_9

    .line 35
    .line 36
    invoke-virtual {v5}, Landroid/util/SparseArray;->size()I

    .line 37
    .line 38
    .line 39
    move-result v3

    .line 40
    const/4 v10, 0x0

    .line 41
    const/4 v13, 0x0

    .line 42
    :goto_2
    if-ge v13, v3, :cond_4

    .line 43
    .line 44
    invoke-virtual {v5, v13}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    move-result-object v20

    .line 48
    move-object/from16 v7, v20

    .line 49
    .line 50
    check-cast v7, LP0/l;

    .line 51
    .line 52
    iget-boolean v11, v7, LP0/l;->l:Z

    .line 53
    .line 54
    if-nez v11, :cond_0

    .line 55
    .line 56
    iget v4, v7, LP0/l;->f:I

    .line 57
    .line 58
    iget-object v12, v7, LP0/l;->d:LP0/w;

    .line 59
    .line 60
    iget v12, v12, LP0/w;->b:I

    .line 61
    .line 62
    if-eq v4, v12, :cond_3

    .line 63
    .line 64
    :cond_0
    iget-object v4, v7, LP0/l;->b:LP0/v;

    .line 65
    .line 66
    if-eqz v11, :cond_1

    .line 67
    .line 68
    iget v12, v7, LP0/l;->h:I

    .line 69
    .line 70
    iget v6, v4, LP0/v;->d:I

    .line 71
    .line 72
    if-ne v12, v6, :cond_1

    .line 73
    .line 74
    goto :goto_4

    .line 75
    :cond_1
    if-nez v11, :cond_2

    .line 76
    .line 77
    iget-object v4, v7, LP0/l;->d:LP0/w;

    .line 78
    .line 79
    iget-object v4, v4, LP0/w;->c:[J

    .line 80
    .line 81
    iget v6, v7, LP0/l;->f:I

    .line 82
    .line 83
    aget-wide v11, v4, v6

    .line 84
    .line 85
    goto :goto_3

    .line 86
    :cond_2
    iget-object v4, v4, LP0/v;->f:[J

    .line 87
    .line 88
    iget v6, v7, LP0/l;->h:I

    .line 89
    .line 90
    aget-wide v11, v4, v6

    .line 91
    .line 92
    :goto_3
    cmp-long v4, v11, v16

    .line 93
    .line 94
    if-gez v4, :cond_3

    .line 95
    .line 96
    move-object v10, v7

    .line 97
    move-wide/from16 v16, v11

    .line 98
    .line 99
    :cond_3
    :goto_4
    add-int/2addr v13, v2

    .line 100
    goto :goto_2

    .line 101
    :cond_4
    if-nez v10, :cond_6

    .line 102
    .line 103
    iget-wide v3, v1, LP0/m;->v:J

    .line 104
    .line 105
    move-object v5, v0

    .line 106
    check-cast v5, Lv0/k;

    .line 107
    .line 108
    iget-wide v5, v5, Lv0/k;->j:J

    .line 109
    .line 110
    sub-long/2addr v3, v5

    .line 111
    long-to-int v4, v3

    .line 112
    if-ltz v4, :cond_5

    .line 113
    .line 114
    move-object v3, v0

    .line 115
    check-cast v3, Lv0/k;

    .line 116
    .line 117
    invoke-virtual {v3, v4}, Lv0/k;->b(I)V

    .line 118
    .line 119
    .line 120
    const/4 v3, 0x0

    .line 121
    iput v3, v1, LP0/m;->q:I

    .line 122
    .line 123
    iput v3, v1, LP0/m;->t:I

    .line 124
    .line 125
    goto :goto_1

    .line 126
    :cond_5
    const-string v0, "Offset to end of mdat was negative."

    .line 127
    .line 128
    const/4 v2, 0x0

    .line 129
    invoke-static {v2, v0}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 130
    .line 131
    .line 132
    move-result-object v0

    .line 133
    throw v0

    .line 134
    :cond_6
    iget-boolean v3, v10, LP0/l;->l:Z

    .line 135
    .line 136
    if-nez v3, :cond_7

    .line 137
    .line 138
    iget-object v3, v10, LP0/l;->d:LP0/w;

    .line 139
    .line 140
    iget-object v3, v3, LP0/w;->c:[J

    .line 141
    .line 142
    iget v4, v10, LP0/l;->f:I

    .line 143
    .line 144
    aget-wide v4, v3, v4

    .line 145
    .line 146
    goto :goto_5

    .line 147
    :cond_7
    iget-object v3, v10, LP0/l;->b:LP0/v;

    .line 148
    .line 149
    iget-object v3, v3, LP0/v;->f:[J

    .line 150
    .line 151
    iget v4, v10, LP0/l;->h:I

    .line 152
    .line 153
    aget-wide v4, v3, v4

    .line 154
    .line 155
    :goto_5
    move-object v3, v0

    .line 156
    check-cast v3, Lv0/k;

    .line 157
    .line 158
    iget-wide v6, v3, Lv0/k;->j:J

    .line 159
    .line 160
    sub-long/2addr v4, v6

    .line 161
    long-to-int v3, v4

    .line 162
    if-gez v3, :cond_8

    .line 163
    .line 164
    const-string v3, "Ignoring negative offset to sample data."

    .line 165
    .line 166
    invoke-static {v8, v3}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V

    .line 167
    .line 168
    .line 169
    const/4 v3, 0x0

    .line 170
    :cond_8
    move-object v4, v0

    .line 171
    check-cast v4, Lv0/k;

    .line 172
    .line 173
    invoke-virtual {v4, v3}, Lv0/k;->b(I)V

    .line 174
    .line 175
    .line 176
    iput-object v10, v1, LP0/m;->A:LP0/l;

    .line 177
    .line 178
    move-object v3, v10

    .line 179
    :cond_9
    iget v4, v1, LP0/m;->q:I

    .line 180
    .line 181
    const/4 v5, 0x6

    .line 182
    iget v6, v1, LP0/m;->b:I

    .line 183
    .line 184
    const-string v7, "video/avc"

    .line 185
    .line 186
    iget-object v8, v3, LP0/l;->b:LP0/v;

    .line 187
    .line 188
    const/4 v10, 0x3

    .line 189
    if-ne v4, v10, :cond_14

    .line 190
    .line 191
    iget-boolean v4, v3, LP0/l;->l:Z

    .line 192
    .line 193
    if-nez v4, :cond_a

    .line 194
    .line 195
    iget-object v4, v3, LP0/l;->d:LP0/w;

    .line 196
    .line 197
    iget-object v4, v4, LP0/w;->d:[I

    .line 198
    .line 199
    iget v10, v3, LP0/l;->f:I

    .line 200
    .line 201
    aget v4, v4, v10

    .line 202
    .line 203
    goto :goto_6

    .line 204
    :cond_a
    iget-object v4, v8, LP0/v;->h:[I

    .line 205
    .line 206
    iget v10, v3, LP0/l;->f:I

    .line 207
    .line 208
    aget v4, v4, v10

    .line 209
    .line 210
    :goto_6
    iput v4, v1, LP0/m;->B:I

    .line 211
    .line 212
    and-int/lit8 v4, v6, 0x40

    .line 213
    .line 214
    if-eqz v4, :cond_c

    .line 215
    .line 216
    iget-object v4, v3, LP0/l;->d:LP0/w;

    .line 217
    .line 218
    iget-object v4, v4, LP0/w;->a:LP0/t;

    .line 219
    .line 220
    iget-object v4, v4, LP0/t;->g:LV/o;

    .line 221
    .line 222
    iget-object v4, v4, LV/o;->n:Ljava/lang/String;

    .line 223
    .line 224
    invoke-static {v4, v7}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 225
    .line 226
    .line 227
    move-result v4

    .line 228
    if-nez v4, :cond_b

    .line 229
    .line 230
    goto :goto_7

    .line 231
    :cond_b
    const/4 v4, 0x0

    .line 232
    goto :goto_8

    .line 233
    :cond_c
    :goto_7
    const/4 v4, 0x1

    .line 234
    :goto_8
    iput-boolean v4, v1, LP0/m;->E:Z

    .line 235
    .line 236
    iget v4, v3, LP0/l;->f:I

    .line 237
    .line 238
    iget v10, v3, LP0/l;->i:I

    .line 239
    .line 240
    if-ge v4, v10, :cond_11

    .line 241
    .line 242
    iget v2, v1, LP0/m;->B:I

    .line 243
    .line 244
    check-cast v0, Lv0/k;

    .line 245
    .line 246
    invoke-virtual {v0, v2}, Lv0/k;->b(I)V

    .line 247
    .line 248
    .line 249
    invoke-virtual {v3}, LP0/l;->b()LP0/u;

    .line 250
    .line 251
    .line 252
    move-result-object v0

    .line 253
    if-nez v0, :cond_d

    .line 254
    .line 255
    goto :goto_9

    .line 256
    :cond_d
    iget-object v2, v8, LP0/v;->n:LY/q;

    .line 257
    .line 258
    iget v0, v0, LP0/u;->d:I

    .line 259
    .line 260
    if-eqz v0, :cond_e

    .line 261
    .line 262
    invoke-virtual {v2, v0}, LY/q;->H(I)V

    .line 263
    .line 264
    .line 265
    :cond_e
    iget v0, v3, LP0/l;->f:I

    .line 266
    .line 267
    iget-boolean v4, v8, LP0/v;->k:Z

    .line 268
    .line 269
    if-eqz v4, :cond_f

    .line 270
    .line 271
    iget-object v4, v8, LP0/v;->l:[Z

    .line 272
    .line 273
    aget-boolean v0, v4, v0

    .line 274
    .line 275
    if-eqz v0, :cond_f

    .line 276
    .line 277
    invoke-virtual {v2}, LY/q;->A()I

    .line 278
    .line 279
    .line 280
    move-result v0

    .line 281
    mul-int/lit8 v0, v0, 0x6

    .line 282
    .line 283
    invoke-virtual {v2, v0}, LY/q;->H(I)V

    .line 284
    .line 285
    .line 286
    :cond_f
    :goto_9
    invoke-virtual {v3}, LP0/l;->c()Z

    .line 287
    .line 288
    .line 289
    move-result v0

    .line 290
    if-nez v0, :cond_10

    .line 291
    .line 292
    const/4 v0, 0x0

    .line 293
    iput-object v0, v1, LP0/m;->A:LP0/l;

    .line 294
    .line 295
    :cond_10
    const/4 v0, 0x3

    .line 296
    iput v0, v1, LP0/m;->q:I

    .line 297
    .line 298
    :goto_a
    const/4 v0, 0x0

    .line 299
    goto/16 :goto_1c

    .line 300
    .line 301
    :cond_11
    iget-object v4, v3, LP0/l;->d:LP0/w;

    .line 302
    .line 303
    iget-object v4, v4, LP0/w;->a:LP0/t;

    .line 304
    .line 305
    iget v4, v4, LP0/t;->h:I

    .line 306
    .line 307
    if-ne v4, v2, :cond_12

    .line 308
    .line 309
    iget v4, v1, LP0/m;->B:I

    .line 310
    .line 311
    const/16 v10, 0x8

    .line 312
    .line 313
    sub-int/2addr v4, v10

    .line 314
    iput v4, v1, LP0/m;->B:I

    .line 315
    .line 316
    move-object v4, v0

    .line 317
    check-cast v4, Lv0/k;

    .line 318
    .line 319
    invoke-virtual {v4, v10}, Lv0/k;->b(I)V

    .line 320
    .line 321
    .line 322
    :cond_12
    iget-object v4, v3, LP0/l;->d:LP0/w;

    .line 323
    .line 324
    iget-object v4, v4, LP0/w;->a:LP0/t;

    .line 325
    .line 326
    iget-object v4, v4, LP0/t;->g:LV/o;

    .line 327
    .line 328
    iget-object v4, v4, LV/o;->n:Ljava/lang/String;

    .line 329
    .line 330
    const-string v10, "audio/ac4"

    .line 331
    .line 332
    invoke-virtual {v10, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 333
    .line 334
    .line 335
    move-result v4

    .line 336
    if-eqz v4, :cond_13

    .line 337
    .line 338
    iget v4, v1, LP0/m;->B:I

    .line 339
    .line 340
    const/4 v10, 0x7

    .line 341
    invoke-virtual {v3, v4, v10}, LP0/l;->d(II)I

    .line 342
    .line 343
    .line 344
    move-result v4

    .line 345
    iput v4, v1, LP0/m;->C:I

    .line 346
    .line 347
    iget v4, v1, LP0/m;->B:I

    .line 348
    .line 349
    iget-object v11, v1, LP0/m;->i:LY/q;

    .line 350
    .line 351
    invoke-static {v4, v11}, Lv0/b;->g(ILY/q;)V

    .line 352
    .line 353
    .line 354
    iget-object v4, v3, LP0/l;->a:Lv0/F;

    .line 355
    .line 356
    invoke-interface {v4, v10, v11}, Lv0/F;->a(ILY/q;)V

    .line 357
    .line 358
    .line 359
    iget v4, v1, LP0/m;->C:I

    .line 360
    .line 361
    add-int/2addr v4, v10

    .line 362
    iput v4, v1, LP0/m;->C:I

    .line 363
    .line 364
    const/4 v10, 0x0

    .line 365
    goto :goto_b

    .line 366
    :cond_13
    iget v4, v1, LP0/m;->B:I

    .line 367
    .line 368
    const/4 v10, 0x0

    .line 369
    invoke-virtual {v3, v4, v10}, LP0/l;->d(II)I

    .line 370
    .line 371
    .line 372
    move-result v4

    .line 373
    iput v4, v1, LP0/m;->C:I

    .line 374
    .line 375
    :goto_b
    iget v4, v1, LP0/m;->B:I

    .line 376
    .line 377
    iget v11, v1, LP0/m;->C:I

    .line 378
    .line 379
    add-int/2addr v4, v11

    .line 380
    iput v4, v1, LP0/m;->B:I

    .line 381
    .line 382
    const/4 v4, 0x4

    .line 383
    iput v4, v1, LP0/m;->q:I

    .line 384
    .line 385
    iput v10, v1, LP0/m;->D:I

    .line 386
    .line 387
    :cond_14
    iget-object v4, v3, LP0/l;->d:LP0/w;

    .line 388
    .line 389
    iget-boolean v10, v3, LP0/l;->l:Z

    .line 390
    .line 391
    if-nez v10, :cond_15

    .line 392
    .line 393
    iget-object v8, v4, LP0/w;->f:[J

    .line 394
    .line 395
    iget v10, v3, LP0/l;->f:I

    .line 396
    .line 397
    aget-wide v10, v8, v10

    .line 398
    .line 399
    goto :goto_c

    .line 400
    :cond_15
    iget v10, v3, LP0/l;->f:I

    .line 401
    .line 402
    iget-object v8, v8, LP0/v;->i:[J

    .line 403
    .line 404
    aget-wide v10, v8, v10

    .line 405
    .line 406
    :goto_c
    if-eqz v15, :cond_16

    .line 407
    .line 408
    invoke-virtual {v15, v10, v11}, LY/v;->a(J)J

    .line 409
    .line 410
    .line 411
    move-result-wide v10

    .line 412
    :cond_16
    iget-object v4, v4, LP0/w;->a:LP0/t;

    .line 413
    .line 414
    iget v8, v4, LP0/t;->k:I

    .line 415
    .line 416
    iget-object v12, v3, LP0/l;->a:Lv0/F;

    .line 417
    .line 418
    if-eqz v8, :cond_28

    .line 419
    .line 420
    iget-object v13, v1, LP0/m;->f:LY/q;

    .line 421
    .line 422
    iget-object v5, v13, LY/q;->a:[B

    .line 423
    .line 424
    const/16 v17, 0x0

    .line 425
    .line 426
    aput-byte v17, v5, v17

    .line 427
    .line 428
    aput-byte v17, v5, v2

    .line 429
    .line 430
    const/16 v19, 0x2

    .line 431
    .line 432
    aput-byte v17, v5, v19

    .line 433
    .line 434
    move-object/from16 v30, v15

    .line 435
    .line 436
    add-int/lit8 v15, v8, 0x1

    .line 437
    .line 438
    const/16 v17, 0x4

    .line 439
    .line 440
    rsub-int/lit8 v8, v8, 0x4

    .line 441
    .line 442
    :goto_d
    iget v2, v1, LP0/m;->C:I

    .line 443
    .line 444
    move-object/from16 v31, v14

    .line 445
    .line 446
    iget v14, v1, LP0/m;->B:I

    .line 447
    .line 448
    if-ge v2, v14, :cond_27

    .line 449
    .line 450
    iget v2, v1, LP0/m;->D:I

    .line 451
    .line 452
    const-string v14, "video/hevc"

    .line 453
    .line 454
    move/from16 v17, v6

    .line 455
    .line 456
    iget-object v6, v4, LP0/t;->g:LV/o;

    .line 457
    .line 458
    if-nez v2, :cond_1f

    .line 459
    .line 460
    move-object v2, v0

    .line 461
    check-cast v2, Lv0/k;

    .line 462
    .line 463
    move-object/from16 v19, v4

    .line 464
    .line 465
    const/4 v4, 0x0

    .line 466
    invoke-virtual {v2, v5, v8, v15, v4}, Lv0/k;->c([BIIZ)Z

    .line 467
    .line 468
    .line 469
    invoke-virtual {v13, v4}, LY/q;->G(I)V

    .line 470
    .line 471
    .line 472
    invoke-virtual {v13}, LY/q;->h()I

    .line 473
    .line 474
    .line 475
    move-result v2

    .line 476
    const/4 v4, 0x1

    .line 477
    if-lt v2, v4, :cond_1e

    .line 478
    .line 479
    sub-int/2addr v2, v4

    .line 480
    iput v2, v1, LP0/m;->D:I

    .line 481
    .line 482
    iget-object v2, v1, LP0/m;->e:LY/q;

    .line 483
    .line 484
    const/4 v4, 0x0

    .line 485
    invoke-virtual {v2, v4}, LY/q;->G(I)V

    .line 486
    .line 487
    .line 488
    const/4 v4, 0x4

    .line 489
    invoke-interface {v12, v4, v2}, Lv0/F;->a(ILY/q;)V

    .line 490
    .line 491
    .line 492
    const/4 v2, 0x1

    .line 493
    invoke-interface {v12, v2, v13}, Lv0/F;->a(ILY/q;)V

    .line 494
    .line 495
    .line 496
    iget-object v2, v1, LP0/m;->I:[Lv0/F;

    .line 497
    .line 498
    array-length v2, v2

    .line 499
    if-lez v2, :cond_1b

    .line 500
    .line 501
    aget-byte v2, v5, v4

    .line 502
    .line 503
    iget-object v4, v6, LV/o;->n:Ljava/lang/String;

    .line 504
    .line 505
    invoke-static {v4, v7}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 506
    .line 507
    .line 508
    move-result v4

    .line 509
    move-object/from16 v20, v13

    .line 510
    .line 511
    iget-object v13, v6, LV/o;->k:Ljava/lang/String;

    .line 512
    .line 513
    if-nez v4, :cond_18

    .line 514
    .line 515
    invoke-static {v13, v7}, LV/F;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 516
    .line 517
    .line 518
    move-result-object v4

    .line 519
    if-eqz v4, :cond_17

    .line 520
    .line 521
    goto :goto_e

    .line 522
    :cond_17
    move/from16 v23, v15

    .line 523
    .line 524
    const/4 v15, 0x6

    .line 525
    goto :goto_f

    .line 526
    :cond_18
    :goto_e
    and-int/lit8 v4, v2, 0x1f

    .line 527
    .line 528
    move/from16 v23, v15

    .line 529
    .line 530
    const/4 v15, 0x6

    .line 531
    if-eq v4, v15, :cond_1a

    .line 532
    .line 533
    :goto_f
    iget-object v4, v6, LV/o;->n:Ljava/lang/String;

    .line 534
    .line 535
    invoke-static {v4, v14}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 536
    .line 537
    .line 538
    move-result v4

    .line 539
    if-nez v4, :cond_19

    .line 540
    .line 541
    invoke-static {v13, v14}, LV/F;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 542
    .line 543
    .line 544
    move-result-object v4

    .line 545
    if-eqz v4, :cond_1c

    .line 546
    .line 547
    :cond_19
    and-int/lit8 v2, v2, 0x7e

    .line 548
    .line 549
    const/4 v4, 0x1

    .line 550
    shr-int/2addr v2, v4

    .line 551
    const/16 v4, 0x27

    .line 552
    .line 553
    if-ne v2, v4, :cond_1c

    .line 554
    .line 555
    :cond_1a
    const/4 v2, 0x1

    .line 556
    goto :goto_10

    .line 557
    :cond_1b
    move-object/from16 v20, v13

    .line 558
    .line 559
    move/from16 v23, v15

    .line 560
    .line 561
    const/4 v15, 0x6

    .line 562
    :cond_1c
    const/4 v2, 0x0

    .line 563
    :goto_10
    iput-boolean v2, v1, LP0/m;->F:Z

    .line 564
    .line 565
    iget v2, v1, LP0/m;->C:I

    .line 566
    .line 567
    add-int/lit8 v2, v2, 0x5

    .line 568
    .line 569
    iput v2, v1, LP0/m;->C:I

    .line 570
    .line 571
    iget v2, v1, LP0/m;->B:I

    .line 572
    .line 573
    add-int/2addr v2, v8

    .line 574
    iput v2, v1, LP0/m;->B:I

    .line 575
    .line 576
    iget-boolean v2, v1, LP0/m;->E:Z

    .line 577
    .line 578
    if-nez v2, :cond_1d

    .line 579
    .line 580
    iget-object v2, v3, LP0/l;->d:LP0/w;

    .line 581
    .line 582
    iget-object v2, v2, LP0/w;->a:LP0/t;

    .line 583
    .line 584
    iget-object v2, v2, LP0/t;->g:LV/o;

    .line 585
    .line 586
    iget-object v2, v2, LV/o;->n:Ljava/lang/String;

    .line 587
    .line 588
    invoke-static {v2, v7}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 589
    .line 590
    .line 591
    move-result v2

    .line 592
    if-eqz v2, :cond_1d

    .line 593
    .line 594
    const/4 v2, 0x4

    .line 595
    aget-byte v4, v5, v2

    .line 596
    .line 597
    invoke-static {v4}, LZ/p;->c(B)Z

    .line 598
    .line 599
    .line 600
    move-result v2

    .line 601
    if-eqz v2, :cond_1d

    .line 602
    .line 603
    const/4 v2, 0x1

    .line 604
    iput-boolean v2, v1, LP0/m;->E:Z

    .line 605
    .line 606
    :cond_1d
    move/from16 v6, v17

    .line 607
    .line 608
    move-object/from16 v4, v19

    .line 609
    .line 610
    move-object/from16 v13, v20

    .line 611
    .line 612
    move/from16 v15, v23

    .line 613
    .line 614
    :goto_11
    move-object/from16 v14, v31

    .line 615
    .line 616
    goto/16 :goto_d

    .line 617
    .line 618
    :cond_1e
    const-string v0, "Invalid NAL length"

    .line 619
    .line 620
    const/4 v2, 0x0

    .line 621
    invoke-static {v2, v0}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 622
    .line 623
    .line 624
    move-result-object v0

    .line 625
    throw v0

    .line 626
    :cond_1f
    move-object/from16 v19, v4

    .line 627
    .line 628
    move-object/from16 v20, v13

    .line 629
    .line 630
    move/from16 v23, v15

    .line 631
    .line 632
    const/4 v15, 0x6

    .line 633
    iget-boolean v4, v1, LP0/m;->F:Z

    .line 634
    .line 635
    if-eqz v4, :cond_26

    .line 636
    .line 637
    iget-object v4, v1, LP0/m;->g:LY/q;

    .line 638
    .line 639
    invoke-virtual {v4, v2}, LY/q;->D(I)V

    .line 640
    .line 641
    .line 642
    iget-object v2, v4, LY/q;->a:[B

    .line 643
    .line 644
    iget v13, v1, LP0/m;->D:I

    .line 645
    .line 646
    move-object v15, v0

    .line 647
    check-cast v15, Lv0/k;

    .line 648
    .line 649
    move-object/from16 v24, v5

    .line 650
    .line 651
    const/4 v5, 0x0

    .line 652
    invoke-virtual {v15, v2, v5, v13, v5}, Lv0/k;->c([BIIZ)Z

    .line 653
    .line 654
    .line 655
    iget v2, v1, LP0/m;->D:I

    .line 656
    .line 657
    invoke-interface {v12, v2, v4}, Lv0/F;->a(ILY/q;)V

    .line 658
    .line 659
    .line 660
    iget v2, v1, LP0/m;->D:I

    .line 661
    .line 662
    iget-object v5, v4, LY/q;->a:[B

    .line 663
    .line 664
    iget v13, v4, LY/q;->c:I

    .line 665
    .line 666
    invoke-static {v5, v13}, LZ/p;->k([BI)I

    .line 667
    .line 668
    .line 669
    move-result v5

    .line 670
    iget-object v13, v6, LV/o;->n:Ljava/lang/String;

    .line 671
    .line 672
    invoke-static {v13, v14}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 673
    .line 674
    .line 675
    move-result v13

    .line 676
    if-nez v13, :cond_21

    .line 677
    .line 678
    iget-object v13, v6, LV/o;->k:Ljava/lang/String;

    .line 679
    .line 680
    invoke-static {v13, v14}, LV/F;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 681
    .line 682
    .line 683
    move-result-object v13

    .line 684
    if-eqz v13, :cond_20

    .line 685
    .line 686
    goto :goto_12

    .line 687
    :cond_20
    const/4 v13, 0x0

    .line 688
    goto :goto_13

    .line 689
    :cond_21
    :goto_12
    const/4 v13, 0x1

    .line 690
    :goto_13
    invoke-virtual {v4, v13}, LY/q;->G(I)V

    .line 691
    .line 692
    .line 693
    invoke-virtual {v4, v5}, LY/q;->F(I)V

    .line 694
    .line 695
    .line 696
    iget v5, v6, LV/o;->p:I

    .line 697
    .line 698
    const/4 v6, -0x1

    .line 699
    if-ne v5, v6, :cond_22

    .line 700
    .line 701
    iget v5, v9, LZ/s;->a:I

    .line 702
    .line 703
    if-eqz v5, :cond_24

    .line 704
    .line 705
    const/4 v5, 0x0

    .line 706
    iput v5, v9, LZ/s;->a:I

    .line 707
    .line 708
    invoke-virtual {v9, v5}, LZ/s;->i(I)V

    .line 709
    .line 710
    .line 711
    goto :goto_15

    .line 712
    :cond_22
    iget v6, v9, LZ/s;->a:I

    .line 713
    .line 714
    if-eq v6, v5, :cond_24

    .line 715
    .line 716
    if-ltz v5, :cond_23

    .line 717
    .line 718
    const/4 v6, 0x1

    .line 719
    goto :goto_14

    .line 720
    :cond_23
    const/4 v6, 0x0

    .line 721
    :goto_14
    invoke-static {v6}, LY/l;->i(Z)V

    .line 722
    .line 723
    .line 724
    iput v5, v9, LZ/s;->a:I

    .line 725
    .line 726
    invoke-virtual {v9, v5}, LZ/s;->i(I)V

    .line 727
    .line 728
    .line 729
    :cond_24
    :goto_15
    invoke-virtual {v9, v10, v11, v4}, LZ/s;->a(JLY/q;)V

    .line 730
    .line 731
    .line 732
    invoke-virtual {v3}, LP0/l;->a()I

    .line 733
    .line 734
    .line 735
    move-result v4

    .line 736
    const/4 v5, 0x4

    .line 737
    and-int/2addr v4, v5

    .line 738
    if-eqz v4, :cond_25

    .line 739
    .line 740
    const/4 v4, 0x0

    .line 741
    invoke-virtual {v9, v4}, LZ/s;->i(I)V

    .line 742
    .line 743
    .line 744
    goto :goto_16

    .line 745
    :cond_25
    const/4 v4, 0x0

    .line 746
    goto :goto_16

    .line 747
    :cond_26
    move-object/from16 v24, v5

    .line 748
    .line 749
    const/4 v4, 0x0

    .line 750
    invoke-interface {v12, v0, v2, v4}, Lv0/F;->c(LV/g;IZ)I

    .line 751
    .line 752
    .line 753
    move-result v2

    .line 754
    :goto_16
    iget v4, v1, LP0/m;->C:I

    .line 755
    .line 756
    add-int/2addr v4, v2

    .line 757
    iput v4, v1, LP0/m;->C:I

    .line 758
    .line 759
    iget v4, v1, LP0/m;->D:I

    .line 760
    .line 761
    sub-int/2addr v4, v2

    .line 762
    iput v4, v1, LP0/m;->D:I

    .line 763
    .line 764
    move/from16 v6, v17

    .line 765
    .line 766
    move-object/from16 v4, v19

    .line 767
    .line 768
    move-object/from16 v13, v20

    .line 769
    .line 770
    move/from16 v15, v23

    .line 771
    .line 772
    move-object/from16 v5, v24

    .line 773
    .line 774
    goto/16 :goto_11

    .line 775
    .line 776
    :cond_27
    move/from16 v17, v6

    .line 777
    .line 778
    goto :goto_18

    .line 779
    :cond_28
    move/from16 v17, v6

    .line 780
    .line 781
    move-object/from16 v31, v14

    .line 782
    .line 783
    move-object/from16 v30, v15

    .line 784
    .line 785
    :goto_17
    iget v2, v1, LP0/m;->C:I

    .line 786
    .line 787
    iget v4, v1, LP0/m;->B:I

    .line 788
    .line 789
    if-ge v2, v4, :cond_29

    .line 790
    .line 791
    sub-int/2addr v4, v2

    .line 792
    const/4 v2, 0x0

    .line 793
    invoke-interface {v12, v0, v4, v2}, Lv0/F;->c(LV/g;IZ)I

    .line 794
    .line 795
    .line 796
    move-result v4

    .line 797
    iget v2, v1, LP0/m;->C:I

    .line 798
    .line 799
    add-int/2addr v2, v4

    .line 800
    iput v2, v1, LP0/m;->C:I

    .line 801
    .line 802
    goto :goto_17

    .line 803
    :cond_29
    :goto_18
    invoke-virtual {v3}, LP0/l;->a()I

    .line 804
    .line 805
    .line 806
    move-result v0

    .line 807
    and-int/lit8 v2, v17, 0x40

    .line 808
    .line 809
    if-eqz v2, :cond_2a

    .line 810
    .line 811
    iget-boolean v2, v1, LP0/m;->E:Z

    .line 812
    .line 813
    if-nez v2, :cond_2a

    .line 814
    .line 815
    const/high16 v2, 0x4000000

    .line 816
    .line 817
    or-int/2addr v0, v2

    .line 818
    :cond_2a
    move/from16 v26, v0

    .line 819
    .line 820
    invoke-virtual {v3}, LP0/l;->b()LP0/u;

    .line 821
    .line 822
    .line 823
    move-result-object v0

    .line 824
    if-eqz v0, :cond_2b

    .line 825
    .line 826
    iget-object v0, v0, LP0/u;->c:Lv0/E;

    .line 827
    .line 828
    move-object/from16 v29, v0

    .line 829
    .line 830
    goto :goto_19

    .line 831
    :cond_2b
    const/16 v29, 0x0

    .line 832
    .line 833
    :goto_19
    iget v0, v1, LP0/m;->B:I

    .line 834
    .line 835
    const/16 v28, 0x0

    .line 836
    .line 837
    move-object/from16 v23, v12

    .line 838
    .line 839
    move-wide/from16 v24, v10

    .line 840
    .line 841
    move/from16 v27, v0

    .line 842
    .line 843
    invoke-interface/range {v23 .. v29}, Lv0/F;->e(JIIILv0/E;)V

    .line 844
    .line 845
    .line 846
    :goto_1a
    invoke-virtual/range {v31 .. v31}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 847
    .line 848
    .line 849
    move-result v0

    .line 850
    if-nez v0, :cond_2f

    .line 851
    .line 852
    invoke-virtual/range {v31 .. v31}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    .line 853
    .line 854
    .line 855
    move-result-object v0

    .line 856
    check-cast v0, LP0/k;

    .line 857
    .line 858
    iget v2, v1, LP0/m;->w:I

    .line 859
    .line 860
    iget v4, v0, LP0/k;->c:I

    .line 861
    .line 862
    sub-int/2addr v2, v4

    .line 863
    iput v2, v1, LP0/m;->w:I

    .line 864
    .line 865
    iget-boolean v2, v0, LP0/k;->b:Z

    .line 866
    .line 867
    iget-wide v4, v0, LP0/k;->a:J

    .line 868
    .line 869
    if-eqz v2, :cond_2c

    .line 870
    .line 871
    add-long/2addr v4, v10

    .line 872
    :cond_2c
    move-object/from16 v2, v30

    .line 873
    .line 874
    if-eqz v30, :cond_2d

    .line 875
    .line 876
    invoke-virtual {v2, v4, v5}, LY/v;->a(J)J

    .line 877
    .line 878
    .line 879
    move-result-wide v4

    .line 880
    :cond_2d
    iget-object v6, v1, LP0/m;->H:[Lv0/F;

    .line 881
    .line 882
    array-length v7, v6

    .line 883
    const/4 v8, 0x0

    .line 884
    :goto_1b
    if-ge v8, v7, :cond_2e

    .line 885
    .line 886
    aget-object v12, v6, v8

    .line 887
    .line 888
    iget v9, v1, LP0/m;->w:I

    .line 889
    .line 890
    const/16 v18, 0x0

    .line 891
    .line 892
    const/4 v15, 0x1

    .line 893
    iget v13, v0, LP0/k;->c:I

    .line 894
    .line 895
    move/from16 v16, v13

    .line 896
    .line 897
    move-wide v13, v4

    .line 898
    move/from16 v17, v9

    .line 899
    .line 900
    invoke-interface/range {v12 .. v18}, Lv0/F;->e(JIIILv0/E;)V

    .line 901
    .line 902
    .line 903
    const/4 v9, 0x1

    .line 904
    add-int/2addr v8, v9

    .line 905
    goto :goto_1b

    .line 906
    :cond_2e
    move-object/from16 v30, v2

    .line 907
    .line 908
    goto :goto_1a

    .line 909
    :cond_2f
    invoke-virtual {v3}, LP0/l;->c()Z

    .line 910
    .line 911
    .line 912
    move-result v0

    .line 913
    if-nez v0, :cond_30

    .line 914
    .line 915
    const/4 v0, 0x0

    .line 916
    iput-object v0, v1, LP0/m;->A:LP0/l;

    .line 917
    .line 918
    :cond_30
    const/4 v0, 0x3

    .line 919
    iput v0, v1, LP0/m;->q:I

    .line 920
    .line 921
    goto/16 :goto_a

    .line 922
    .line 923
    :goto_1c
    return v0

    .line 924
    :cond_31
    invoke-virtual {v5}, Landroid/util/SparseArray;->size()I

    .line 925
    .line 926
    .line 927
    move-result v2

    .line 928
    const/4 v3, 0x0

    .line 929
    const/4 v4, 0x0

    .line 930
    :goto_1d
    if-ge v4, v2, :cond_33

    .line 931
    .line 932
    invoke-virtual {v5, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 933
    .line 934
    .line 935
    move-result-object v6

    .line 936
    check-cast v6, LP0/l;

    .line 937
    .line 938
    iget-object v6, v6, LP0/l;->b:LP0/v;

    .line 939
    .line 940
    iget-boolean v7, v6, LP0/v;->o:Z

    .line 941
    .line 942
    if-eqz v7, :cond_32

    .line 943
    .line 944
    iget-wide v6, v6, LP0/v;->c:J

    .line 945
    .line 946
    cmp-long v8, v6, v16

    .line 947
    .line 948
    if-gez v8, :cond_32

    .line 949
    .line 950
    invoke-virtual {v5, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 951
    .line 952
    .line 953
    move-result-object v3

    .line 954
    check-cast v3, LP0/l;

    .line 955
    .line 956
    move-wide/from16 v16, v6

    .line 957
    .line 958
    :cond_32
    const/4 v6, 0x1

    .line 959
    add-int/2addr v4, v6

    .line 960
    goto :goto_1d

    .line 961
    :cond_33
    if-nez v3, :cond_34

    .line 962
    .line 963
    const/4 v2, 0x3

    .line 964
    iput v2, v1, LP0/m;->q:I

    .line 965
    .line 966
    goto/16 :goto_0

    .line 967
    .line 968
    :cond_34
    move-object v2, v0

    .line 969
    check-cast v2, Lv0/k;

    .line 970
    .line 971
    iget-wide v4, v2, Lv0/k;->j:J

    .line 972
    .line 973
    sub-long v4, v16, v4

    .line 974
    .line 975
    long-to-int v2, v4

    .line 976
    if-ltz v2, :cond_35

    .line 977
    .line 978
    move-object v4, v0

    .line 979
    check-cast v4, Lv0/k;

    .line 980
    .line 981
    invoke-virtual {v4, v2}, Lv0/k;->b(I)V

    .line 982
    .line 983
    .line 984
    iget-object v2, v3, LP0/l;->b:LP0/v;

    .line 985
    .line 986
    iget-object v3, v2, LP0/v;->n:LY/q;

    .line 987
    .line 988
    iget-object v5, v3, LY/q;->a:[B

    .line 989
    .line 990
    iget v6, v3, LY/q;->c:I

    .line 991
    .line 992
    const/4 v7, 0x0

    .line 993
    invoke-virtual {v4, v5, v7, v6, v7}, Lv0/k;->c([BIIZ)Z

    .line 994
    .line 995
    .line 996
    invoke-virtual {v3, v7}, LY/q;->G(I)V

    .line 997
    .line 998
    .line 999
    iput-boolean v7, v2, LP0/v;->o:Z

    .line 1000
    .line 1001
    goto/16 :goto_0

    .line 1002
    .line 1003
    :cond_35
    const-string v0, "Offset to encryption data was negative."

    .line 1004
    .line 1005
    const/4 v2, 0x0

    .line 1006
    invoke-static {v2, v0}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 1007
    .line 1008
    .line 1009
    move-result-object v0

    .line 1010
    throw v0

    .line 1011
    :cond_36
    move-object/from16 v31, v14

    .line 1012
    .line 1013
    move-object v2, v15

    .line 1014
    iget-wide v5, v1, LP0/m;->s:J

    .line 1015
    .line 1016
    long-to-int v3, v5

    .line 1017
    iget v5, v1, LP0/m;->t:I

    .line 1018
    .line 1019
    sub-int/2addr v3, v5

    .line 1020
    iget-object v5, v1, LP0/m;->u:LY/q;

    .line 1021
    .line 1022
    if-eqz v5, :cond_45

    .line 1023
    .line 1024
    iget-object v6, v5, LY/q;->a:[B

    .line 1025
    .line 1026
    move-object v7, v0

    .line 1027
    check-cast v7, Lv0/k;

    .line 1028
    .line 1029
    const/4 v9, 0x0

    .line 1030
    const/16 v10, 0x8

    .line 1031
    .line 1032
    invoke-virtual {v7, v6, v10, v3, v9}, Lv0/k;->c([BIIZ)Z

    .line 1033
    .line 1034
    .line 1035
    new-instance v3, LZ/c;

    .line 1036
    .line 1037
    iget v6, v1, LP0/m;->r:I

    .line 1038
    .line 1039
    invoke-direct {v3, v6, v5}, LZ/c;-><init>(ILY/q;)V

    .line 1040
    .line 1041
    .line 1042
    move-object v7, v0

    .line 1043
    check-cast v7, Lv0/k;

    .line 1044
    .line 1045
    iget-wide v9, v7, Lv0/k;->j:J

    .line 1046
    .line 1047
    invoke-virtual {v4}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 1048
    .line 1049
    .line 1050
    move-result v7

    .line 1051
    if-nez v7, :cond_37

    .line 1052
    .line 1053
    invoke-virtual {v4}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    .line 1054
    .line 1055
    .line 1056
    move-result-object v2

    .line 1057
    check-cast v2, LZ/b;

    .line 1058
    .line 1059
    iget-object v2, v2, LZ/b;->j:Ljava/util/ArrayList;

    .line 1060
    .line 1061
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1062
    .line 1063
    .line 1064
    goto/16 :goto_25

    .line 1065
    .line 1066
    :cond_37
    const v3, 0x73696478

    .line 1067
    .line 1068
    .line 1069
    if-ne v6, v3, :cond_3b

    .line 1070
    .line 1071
    const/16 v3, 0x8

    .line 1072
    .line 1073
    invoke-virtual {v5, v3}, LY/q;->G(I)V

    .line 1074
    .line 1075
    .line 1076
    invoke-virtual {v5}, LY/q;->h()I

    .line 1077
    .line 1078
    .line 1079
    move-result v2

    .line 1080
    invoke-static {v2}, LP0/h;->c(I)I

    .line 1081
    .line 1082
    .line 1083
    move-result v2

    .line 1084
    const/4 v3, 0x4

    .line 1085
    invoke-virtual {v5, v3}, LY/q;->H(I)V

    .line 1086
    .line 1087
    .line 1088
    invoke-virtual {v5}, LY/q;->w()J

    .line 1089
    .line 1090
    .line 1091
    move-result-wide v3

    .line 1092
    if-nez v2, :cond_38

    .line 1093
    .line 1094
    invoke-virtual {v5}, LY/q;->w()J

    .line 1095
    .line 1096
    .line 1097
    move-result-wide v6

    .line 1098
    invoke-virtual {v5}, LY/q;->w()J

    .line 1099
    .line 1100
    .line 1101
    move-result-wide v11

    .line 1102
    :goto_1e
    add-long/2addr v11, v9

    .line 1103
    move-wide v8, v11

    .line 1104
    goto :goto_1f

    .line 1105
    :cond_38
    invoke-virtual {v5}, LY/q;->z()J

    .line 1106
    .line 1107
    .line 1108
    move-result-wide v6

    .line 1109
    invoke-virtual {v5}, LY/q;->z()J

    .line 1110
    .line 1111
    .line 1112
    move-result-wide v11

    .line 1113
    goto :goto_1e

    .line 1114
    :goto_1f
    sget v2, LY/x;->a:I

    .line 1115
    .line 1116
    sget-object v17, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    .line 1117
    .line 1118
    const-wide/32 v13, 0xf4240

    .line 1119
    .line 1120
    .line 1121
    move-wide v11, v6

    .line 1122
    move-wide v15, v3

    .line 1123
    invoke-static/range {v11 .. v17}, LY/x;->R(JJJLjava/math/RoundingMode;)J

    .line 1124
    .line 1125
    .line 1126
    move-result-wide v23

    .line 1127
    const/4 v2, 0x2

    .line 1128
    invoke-virtual {v5, v2}, LY/q;->H(I)V

    .line 1129
    .line 1130
    .line 1131
    invoke-virtual {v5}, LY/q;->A()I

    .line 1132
    .line 1133
    .line 1134
    move-result v2

    .line 1135
    new-array v10, v2, [I

    .line 1136
    .line 1137
    new-array v15, v2, [J

    .line 1138
    .line 1139
    new-array v13, v2, [J

    .line 1140
    .line 1141
    new-array v14, v2, [J

    .line 1142
    .line 1143
    move-wide/from16 v18, v8

    .line 1144
    .line 1145
    move-wide/from16 v11, v23

    .line 1146
    .line 1147
    move-wide v7, v6

    .line 1148
    const/4 v6, 0x0

    .line 1149
    :goto_20
    if-ge v6, v2, :cond_3a

    .line 1150
    .line 1151
    invoke-virtual {v5}, LY/q;->h()I

    .line 1152
    .line 1153
    .line 1154
    move-result v9

    .line 1155
    const/high16 v16, -0x80000000

    .line 1156
    .line 1157
    and-int v16, v9, v16

    .line 1158
    .line 1159
    if-nez v16, :cond_39

    .line 1160
    .line 1161
    invoke-virtual {v5}, LY/q;->w()J

    .line 1162
    .line 1163
    .line 1164
    move-result-wide v16

    .line 1165
    const v20, 0x7fffffff

    .line 1166
    .line 1167
    .line 1168
    and-int v9, v9, v20

    .line 1169
    .line 1170
    aput v9, v10, v6

    .line 1171
    .line 1172
    aput-wide v18, v15, v6

    .line 1173
    .line 1174
    aput-wide v11, v14, v6

    .line 1175
    .line 1176
    add-long v7, v7, v16

    .line 1177
    .line 1178
    sget-object v17, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    .line 1179
    .line 1180
    const-wide/32 v25, 0xf4240

    .line 1181
    .line 1182
    .line 1183
    move-wide v11, v7

    .line 1184
    move/from16 p2, v2

    .line 1185
    .line 1186
    move-object v9, v13

    .line 1187
    move-object v2, v14

    .line 1188
    move-wide/from16 v13, v25

    .line 1189
    .line 1190
    move-object/from16 v32, v15

    .line 1191
    .line 1192
    move-wide v15, v3

    .line 1193
    invoke-static/range {v11 .. v17}, LY/x;->R(JJJLjava/math/RoundingMode;)J

    .line 1194
    .line 1195
    .line 1196
    move-result-wide v11

    .line 1197
    aget-wide v13, v2, v6

    .line 1198
    .line 1199
    sub-long v13, v11, v13

    .line 1200
    .line 1201
    aput-wide v13, v9, v6

    .line 1202
    .line 1203
    const/4 v13, 0x4

    .line 1204
    invoke-virtual {v5, v13}, LY/q;->H(I)V

    .line 1205
    .line 1206
    .line 1207
    aget v14, v10, v6

    .line 1208
    .line 1209
    int-to-long v14, v14

    .line 1210
    add-long v18, v18, v14

    .line 1211
    .line 1212
    const/4 v14, 0x1

    .line 1213
    add-int/2addr v6, v14

    .line 1214
    move-object v14, v2

    .line 1215
    move-object v13, v9

    .line 1216
    move-object/from16 v15, v32

    .line 1217
    .line 1218
    move/from16 v2, p2

    .line 1219
    .line 1220
    goto :goto_20

    .line 1221
    :cond_39
    const-string v0, "Unhandled indirect reference"

    .line 1222
    .line 1223
    const/4 v2, 0x0

    .line 1224
    invoke-static {v2, v0}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 1225
    .line 1226
    .line 1227
    move-result-object v0

    .line 1228
    throw v0

    .line 1229
    :cond_3a
    move-object v9, v13

    .line 1230
    move-object v2, v14

    .line 1231
    move-object/from16 v32, v15

    .line 1232
    .line 1233
    invoke-static/range {v23 .. v24}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 1234
    .line 1235
    .line 1236
    move-result-object v3

    .line 1237
    new-instance v4, Lv0/i;

    .line 1238
    .line 1239
    move-object/from16 v5, v32

    .line 1240
    .line 1241
    invoke-direct {v4, v10, v5, v9, v2}, Lv0/i;-><init>([I[J[J[J)V

    .line 1242
    .line 1243
    .line 1244
    invoke-static {v3, v4}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 1245
    .line 1246
    .line 1247
    move-result-object v2

    .line 1248
    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 1249
    .line 1250
    check-cast v3, Ljava/lang/Long;

    .line 1251
    .line 1252
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    .line 1253
    .line 1254
    .line 1255
    move-result-wide v3

    .line 1256
    iput-wide v3, v1, LP0/m;->z:J

    .line 1257
    .line 1258
    iget-object v3, v1, LP0/m;->G:Lv0/p;

    .line 1259
    .line 1260
    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 1261
    .line 1262
    check-cast v2, Lv0/z;

    .line 1263
    .line 1264
    invoke-interface {v3, v2}, Lv0/p;->v(Lv0/z;)V

    .line 1265
    .line 1266
    .line 1267
    const/4 v2, 0x1

    .line 1268
    iput-boolean v2, v1, LP0/m;->J:Z

    .line 1269
    .line 1270
    goto/16 :goto_25

    .line 1271
    .line 1272
    :cond_3b
    const v3, 0x656d7367

    .line 1273
    .line 1274
    .line 1275
    if-ne v6, v3, :cond_46

    .line 1276
    .line 1277
    iget-object v3, v1, LP0/m;->H:[Lv0/F;

    .line 1278
    .line 1279
    array-length v3, v3

    .line 1280
    if-nez v3, :cond_3c

    .line 1281
    .line 1282
    goto/16 :goto_25

    .line 1283
    .line 1284
    :cond_3c
    const/16 v3, 0x8

    .line 1285
    .line 1286
    invoke-virtual {v5, v3}, LY/q;->G(I)V

    .line 1287
    .line 1288
    .line 1289
    invoke-virtual {v5}, LY/q;->h()I

    .line 1290
    .line 1291
    .line 1292
    move-result v3

    .line 1293
    invoke-static {v3}, LP0/h;->c(I)I

    .line 1294
    .line 1295
    .line 1296
    move-result v3

    .line 1297
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    .line 1298
    .line 1299
    .line 1300
    .line 1301
    .line 1302
    if-eqz v3, :cond_3e

    .line 1303
    .line 1304
    const/4 v4, 0x1

    .line 1305
    if-eq v3, v4, :cond_3d

    .line 1306
    .line 1307
    const-string v2, "Skipping unsupported emsg version: "

    .line 1308
    .line 1309
    invoke-static {v3, v2, v8}, LE/h;->s(ILjava/lang/String;Ljava/lang/String;)V

    .line 1310
    .line 1311
    .line 1312
    goto/16 :goto_25

    .line 1313
    .line 1314
    :cond_3d
    invoke-virtual {v5}, LY/q;->w()J

    .line 1315
    .line 1316
    .line 1317
    move-result-wide v3

    .line 1318
    invoke-virtual {v5}, LY/q;->z()J

    .line 1319
    .line 1320
    .line 1321
    move-result-wide v9

    .line 1322
    sget-object v8, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    .line 1323
    .line 1324
    const-wide/32 v11, 0xf4240

    .line 1325
    .line 1326
    .line 1327
    move-wide v13, v3

    .line 1328
    move-object v15, v8

    .line 1329
    invoke-static/range {v9 .. v15}, LY/x;->R(JJJLjava/math/RoundingMode;)J

    .line 1330
    .line 1331
    .line 1332
    move-result-wide v16

    .line 1333
    invoke-virtual {v5}, LY/q;->w()J

    .line 1334
    .line 1335
    .line 1336
    move-result-wide v9

    .line 1337
    const-wide/16 v11, 0x3e8

    .line 1338
    .line 1339
    move-wide v13, v3

    .line 1340
    move-object v15, v8

    .line 1341
    invoke-static/range {v9 .. v15}, LY/x;->R(JJJLjava/math/RoundingMode;)J

    .line 1342
    .line 1343
    .line 1344
    move-result-wide v3

    .line 1345
    invoke-virtual {v5}, LY/q;->w()J

    .line 1346
    .line 1347
    .line 1348
    move-result-wide v8

    .line 1349
    invoke-virtual {v5}, LY/q;->p()Ljava/lang/String;

    .line 1350
    .line 1351
    .line 1352
    move-result-object v10

    .line 1353
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1354
    .line 1355
    .line 1356
    invoke-virtual {v5}, LY/q;->p()Ljava/lang/String;

    .line 1357
    .line 1358
    .line 1359
    move-result-object v11

    .line 1360
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1361
    .line 1362
    .line 1363
    move-wide v14, v6

    .line 1364
    move-wide/from16 v12, v16

    .line 1365
    .line 1366
    goto :goto_22

    .line 1367
    :cond_3e
    invoke-virtual {v5}, LY/q;->p()Ljava/lang/String;

    .line 1368
    .line 1369
    .line 1370
    move-result-object v10

    .line 1371
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1372
    .line 1373
    .line 1374
    invoke-virtual {v5}, LY/q;->p()Ljava/lang/String;

    .line 1375
    .line 1376
    .line 1377
    move-result-object v11

    .line 1378
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1379
    .line 1380
    .line 1381
    invoke-virtual {v5}, LY/q;->w()J

    .line 1382
    .line 1383
    .line 1384
    move-result-wide v3

    .line 1385
    invoke-virtual {v5}, LY/q;->w()J

    .line 1386
    .line 1387
    .line 1388
    move-result-wide v12

    .line 1389
    sget-object v8, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    .line 1390
    .line 1391
    const-wide/32 v14, 0xf4240

    .line 1392
    .line 1393
    .line 1394
    move-wide/from16 v16, v3

    .line 1395
    .line 1396
    move-object/from16 v18, v8

    .line 1397
    .line 1398
    invoke-static/range {v12 .. v18}, LY/x;->R(JJJLjava/math/RoundingMode;)J

    .line 1399
    .line 1400
    .line 1401
    move-result-wide v19

    .line 1402
    iget-wide v12, v1, LP0/m;->z:J

    .line 1403
    .line 1404
    cmp-long v9, v12, v6

    .line 1405
    .line 1406
    if-eqz v9, :cond_3f

    .line 1407
    .line 1408
    add-long v12, v12, v19

    .line 1409
    .line 1410
    move-wide/from16 v21, v12

    .line 1411
    .line 1412
    goto :goto_21

    .line 1413
    :cond_3f
    move-wide/from16 v21, v6

    .line 1414
    .line 1415
    :goto_21
    invoke-virtual {v5}, LY/q;->w()J

    .line 1416
    .line 1417
    .line 1418
    move-result-wide v12

    .line 1419
    const-wide/16 v14, 0x3e8

    .line 1420
    .line 1421
    move-wide/from16 v16, v3

    .line 1422
    .line 1423
    move-object/from16 v18, v8

    .line 1424
    .line 1425
    invoke-static/range {v12 .. v18}, LY/x;->R(JJJLjava/math/RoundingMode;)J

    .line 1426
    .line 1427
    .line 1428
    move-result-wide v3

    .line 1429
    invoke-virtual {v5}, LY/q;->w()J

    .line 1430
    .line 1431
    .line 1432
    move-result-wide v8

    .line 1433
    move-wide/from16 v14, v19

    .line 1434
    .line 1435
    move-wide/from16 v12, v21

    .line 1436
    .line 1437
    :goto_22
    invoke-virtual {v5}, LY/q;->a()I

    .line 1438
    .line 1439
    .line 1440
    move-result v6

    .line 1441
    new-array v6, v6, [B

    .line 1442
    .line 1443
    invoke-virtual {v5}, LY/q;->a()I

    .line 1444
    .line 1445
    .line 1446
    move-result v7

    .line 1447
    const/4 v0, 0x0

    .line 1448
    invoke-virtual {v5, v6, v0, v7}, LY/q;->f([BII)V

    .line 1449
    .line 1450
    .line 1451
    new-instance v0, LG0/a;

    .line 1452
    .line 1453
    new-instance v0, LY/q;

    .line 1454
    .line 1455
    iget-object v5, v1, LP0/m;->k:LB/c;

    .line 1456
    .line 1457
    iget-object v7, v5, LB/c;->h:Ljava/lang/Object;

    .line 1458
    .line 1459
    check-cast v7, Ljava/io/ByteArrayOutputStream;

    .line 1460
    .line 1461
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 1462
    .line 1463
    .line 1464
    iget-object v5, v5, LB/c;->i:Ljava/lang/Object;

    .line 1465
    .line 1466
    check-cast v5, Ljava/io/DataOutputStream;

    .line 1467
    .line 1468
    :try_start_0
    invoke-virtual {v5, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 1469
    .line 1470
    .line 1471
    const/4 v10, 0x0

    .line 1472
    invoke-virtual {v5, v10}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 1473
    .line 1474
    .line 1475
    invoke-virtual {v5, v11}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 1476
    .line 1477
    .line 1478
    invoke-virtual {v5, v10}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 1479
    .line 1480
    .line 1481
    invoke-virtual {v5, v3, v4}, Ljava/io/DataOutputStream;->writeLong(J)V

    .line 1482
    .line 1483
    .line 1484
    invoke-virtual {v5, v8, v9}, Ljava/io/DataOutputStream;->writeLong(J)V

    .line 1485
    .line 1486
    .line 1487
    invoke-virtual {v5, v6}, Ljava/io/OutputStream;->write([B)V

    .line 1488
    .line 1489
    .line 1490
    invoke-virtual {v5}, Ljava/io/DataOutputStream;->flush()V

    .line 1491
    .line 1492
    .line 1493
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 1494
    .line 1495
    .line 1496
    move-result-object v3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1497
    invoke-direct {v0, v3}, LY/q;-><init>([B)V

    .line 1498
    .line 1499
    .line 1500
    invoke-virtual {v0}, LY/q;->a()I

    .line 1501
    .line 1502
    .line 1503
    move-result v3

    .line 1504
    iget-object v4, v1, LP0/m;->H:[Lv0/F;

    .line 1505
    .line 1506
    array-length v5, v4

    .line 1507
    const/4 v6, 0x0

    .line 1508
    :goto_23
    if-ge v6, v5, :cond_40

    .line 1509
    .line 1510
    aget-object v7, v4, v6

    .line 1511
    .line 1512
    const/4 v8, 0x0

    .line 1513
    invoke-virtual {v0, v8}, LY/q;->G(I)V

    .line 1514
    .line 1515
    .line 1516
    invoke-interface {v7, v3, v0}, Lv0/F;->a(ILY/q;)V

    .line 1517
    .line 1518
    .line 1519
    const/4 v7, 0x1

    .line 1520
    add-int/2addr v6, v7

    .line 1521
    goto :goto_23

    .line 1522
    :cond_40
    const/4 v7, 0x1

    .line 1523
    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    .line 1524
    .line 1525
    .line 1526
    .line 1527
    .line 1528
    cmp-long v0, v12, v8

    .line 1529
    .line 1530
    if-nez v0, :cond_41

    .line 1531
    .line 1532
    new-instance v0, LP0/k;

    .line 1533
    .line 1534
    invoke-direct {v0, v3, v14, v15, v7}, LP0/k;-><init>(IJZ)V

    .line 1535
    .line 1536
    .line 1537
    move-object/from16 v4, v31

    .line 1538
    .line 1539
    invoke-virtual {v4, v0}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 1540
    .line 1541
    .line 1542
    iget v0, v1, LP0/m;->w:I

    .line 1543
    .line 1544
    add-int/2addr v0, v3

    .line 1545
    iput v0, v1, LP0/m;->w:I

    .line 1546
    .line 1547
    goto :goto_25

    .line 1548
    :cond_41
    move-object/from16 v4, v31

    .line 1549
    .line 1550
    invoke-virtual {v4}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 1551
    .line 1552
    .line 1553
    move-result v0

    .line 1554
    if-nez v0, :cond_42

    .line 1555
    .line 1556
    new-instance v0, LP0/k;

    .line 1557
    .line 1558
    const/4 v5, 0x0

    .line 1559
    invoke-direct {v0, v3, v12, v13, v5}, LP0/k;-><init>(IJZ)V

    .line 1560
    .line 1561
    .line 1562
    invoke-virtual {v4, v0}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 1563
    .line 1564
    .line 1565
    iget v0, v1, LP0/m;->w:I

    .line 1566
    .line 1567
    add-int/2addr v0, v3

    .line 1568
    iput v0, v1, LP0/m;->w:I

    .line 1569
    .line 1570
    goto :goto_25

    .line 1571
    :cond_42
    const/4 v5, 0x0

    .line 1572
    if-eqz v2, :cond_43

    .line 1573
    .line 1574
    invoke-virtual {v2}, LY/v;->f()Z

    .line 1575
    .line 1576
    .line 1577
    move-result v0

    .line 1578
    if-nez v0, :cond_43

    .line 1579
    .line 1580
    new-instance v0, LP0/k;

    .line 1581
    .line 1582
    invoke-direct {v0, v3, v12, v13, v5}, LP0/k;-><init>(IJZ)V

    .line 1583
    .line 1584
    .line 1585
    invoke-virtual {v4, v0}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 1586
    .line 1587
    .line 1588
    iget v0, v1, LP0/m;->w:I

    .line 1589
    .line 1590
    add-int/2addr v0, v3

    .line 1591
    iput v0, v1, LP0/m;->w:I

    .line 1592
    .line 1593
    goto :goto_25

    .line 1594
    :cond_43
    if-eqz v2, :cond_44

    .line 1595
    .line 1596
    invoke-virtual {v2, v12, v13}, LY/v;->a(J)J

    .line 1597
    .line 1598
    .line 1599
    move-result-wide v12

    .line 1600
    :cond_44
    iget-object v0, v1, LP0/m;->H:[Lv0/F;

    .line 1601
    .line 1602
    array-length v2, v0

    .line 1603
    const/4 v11, 0x0

    .line 1604
    :goto_24
    if-ge v11, v2, :cond_46

    .line 1605
    .line 1606
    aget-object v4, v0, v11

    .line 1607
    .line 1608
    const/4 v10, 0x0

    .line 1609
    const/4 v7, 0x1

    .line 1610
    const/4 v9, 0x0

    .line 1611
    move-wide v5, v12

    .line 1612
    move v8, v3

    .line 1613
    invoke-interface/range {v4 .. v10}, Lv0/F;->e(JIIILv0/E;)V

    .line 1614
    .line 1615
    .line 1616
    const/4 v4, 0x1

    .line 1617
    add-int/2addr v11, v4

    .line 1618
    goto :goto_24

    .line 1619
    :catch_0
    move-exception v0

    .line 1620
    new-instance v2, Ljava/lang/RuntimeException;

    .line 1621
    .line 1622
    invoke-direct {v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 1623
    .line 1624
    .line 1625
    throw v2

    .line 1626
    :cond_45
    move-object/from16 v0, p1

    .line 1627
    .line 1628
    check-cast v0, Lv0/k;

    .line 1629
    .line 1630
    invoke-virtual {v0, v3}, Lv0/k;->b(I)V

    .line 1631
    .line 1632
    .line 1633
    :cond_46
    :goto_25
    move-object/from16 v0, p1

    .line 1634
    .line 1635
    check-cast v0, Lv0/k;

    .line 1636
    .line 1637
    iget-wide v2, v0, Lv0/k;->j:J

    .line 1638
    .line 1639
    invoke-virtual {v1, v2, v3}, LP0/m;->g(J)V

    .line 1640
    .line 1641
    .line 1642
    move-object/from16 v0, p1

    .line 1643
    .line 1644
    goto/16 :goto_0

    .line 1645
    .line 1646
    :cond_47
    iget v0, v1, LP0/m;->t:I

    .line 1647
    .line 1648
    iget-object v2, v1, LP0/m;->l:LY/q;

    .line 1649
    .line 1650
    if-nez v0, :cond_49

    .line 1651
    .line 1652
    iget-object v0, v2, LY/q;->a:[B

    .line 1653
    .line 1654
    move-object/from16 v3, p1

    .line 1655
    .line 1656
    check-cast v3, Lv0/k;

    .line 1657
    .line 1658
    const/4 v6, 0x0

    .line 1659
    const/16 v7, 0x8

    .line 1660
    .line 1661
    const/4 v8, 0x1

    .line 1662
    invoke-virtual {v3, v0, v6, v7, v8}, Lv0/k;->c([BIIZ)Z

    .line 1663
    .line 1664
    .line 1665
    move-result v0

    .line 1666
    if-nez v0, :cond_48

    .line 1667
    .line 1668
    invoke-virtual {v9, v6}, LZ/s;->i(I)V

    .line 1669
    .line 1670
    .line 1671
    const/4 v0, -0x1

    .line 1672
    return v0

    .line 1673
    :cond_48
    iput v7, v1, LP0/m;->t:I

    .line 1674
    .line 1675
    invoke-virtual {v2, v6}, LY/q;->G(I)V

    .line 1676
    .line 1677
    .line 1678
    invoke-virtual {v2}, LY/q;->w()J

    .line 1679
    .line 1680
    .line 1681
    move-result-wide v6

    .line 1682
    iput-wide v6, v1, LP0/m;->s:J

    .line 1683
    .line 1684
    invoke-virtual {v2}, LY/q;->h()I

    .line 1685
    .line 1686
    .line 1687
    move-result v0

    .line 1688
    iput v0, v1, LP0/m;->r:I

    .line 1689
    .line 1690
    :cond_49
    iget-wide v6, v1, LP0/m;->s:J

    .line 1691
    .line 1692
    const-wide/16 v8, 0x1

    .line 1693
    .line 1694
    cmp-long v0, v6, v8

    .line 1695
    .line 1696
    if-nez v0, :cond_4a

    .line 1697
    .line 1698
    iget-object v0, v2, LY/q;->a:[B

    .line 1699
    .line 1700
    move-object/from16 v3, p1

    .line 1701
    .line 1702
    check-cast v3, Lv0/k;

    .line 1703
    .line 1704
    const/4 v6, 0x0

    .line 1705
    const/16 v7, 0x8

    .line 1706
    .line 1707
    invoke-virtual {v3, v0, v7, v7, v6}, Lv0/k;->c([BIIZ)Z

    .line 1708
    .line 1709
    .line 1710
    iget v0, v1, LP0/m;->t:I

    .line 1711
    .line 1712
    add-int/2addr v0, v7

    .line 1713
    iput v0, v1, LP0/m;->t:I

    .line 1714
    .line 1715
    invoke-virtual {v2}, LY/q;->z()J

    .line 1716
    .line 1717
    .line 1718
    move-result-wide v6

    .line 1719
    iput-wide v6, v1, LP0/m;->s:J

    .line 1720
    .line 1721
    goto :goto_26

    .line 1722
    :cond_4a
    const-wide/16 v8, 0x0

    .line 1723
    .line 1724
    cmp-long v0, v6, v8

    .line 1725
    .line 1726
    if-nez v0, :cond_4c

    .line 1727
    .line 1728
    move-object/from16 v0, p1

    .line 1729
    .line 1730
    check-cast v0, Lv0/k;

    .line 1731
    .line 1732
    iget-wide v6, v0, Lv0/k;->i:J

    .line 1733
    .line 1734
    const-wide/16 v8, -0x1

    .line 1735
    .line 1736
    cmp-long v0, v6, v8

    .line 1737
    .line 1738
    if-nez v0, :cond_4b

    .line 1739
    .line 1740
    invoke-virtual {v4}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 1741
    .line 1742
    .line 1743
    move-result v0

    .line 1744
    if-nez v0, :cond_4b

    .line 1745
    .line 1746
    invoke-virtual {v4}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    .line 1747
    .line 1748
    .line 1749
    move-result-object v0

    .line 1750
    check-cast v0, LZ/b;

    .line 1751
    .line 1752
    iget-wide v6, v0, LZ/b;->i:J

    .line 1753
    .line 1754
    :cond_4b
    cmp-long v0, v6, v8

    .line 1755
    .line 1756
    if-eqz v0, :cond_4c

    .line 1757
    .line 1758
    move-object/from16 v0, p1

    .line 1759
    .line 1760
    check-cast v0, Lv0/k;

    .line 1761
    .line 1762
    iget-wide v8, v0, Lv0/k;->j:J

    .line 1763
    .line 1764
    sub-long/2addr v6, v8

    .line 1765
    iget v0, v1, LP0/m;->t:I

    .line 1766
    .line 1767
    int-to-long v8, v0

    .line 1768
    add-long/2addr v6, v8

    .line 1769
    iput-wide v6, v1, LP0/m;->s:J

    .line 1770
    .line 1771
    :cond_4c
    :goto_26
    iget-wide v6, v1, LP0/m;->s:J

    .line 1772
    .line 1773
    iget v0, v1, LP0/m;->t:I

    .line 1774
    .line 1775
    int-to-long v8, v0

    .line 1776
    cmp-long v3, v6, v8

    .line 1777
    .line 1778
    if-ltz v3, :cond_59

    .line 1779
    .line 1780
    move-object/from16 v3, p1

    .line 1781
    .line 1782
    check-cast v3, Lv0/k;

    .line 1783
    .line 1784
    iget-wide v6, v3, Lv0/k;->j:J

    .line 1785
    .line 1786
    int-to-long v8, v0

    .line 1787
    sub-long/2addr v6, v8

    .line 1788
    iget v0, v1, LP0/m;->r:I

    .line 1789
    .line 1790
    const v3, 0x6d646174

    .line 1791
    .line 1792
    .line 1793
    const v8, 0x6d6f6f66

    .line 1794
    .line 1795
    .line 1796
    if-eq v0, v8, :cond_4d

    .line 1797
    .line 1798
    if-ne v0, v3, :cond_4e

    .line 1799
    .line 1800
    :cond_4d
    iget-boolean v0, v1, LP0/m;->J:Z

    .line 1801
    .line 1802
    if-nez v0, :cond_4e

    .line 1803
    .line 1804
    iget-object v0, v1, LP0/m;->G:Lv0/p;

    .line 1805
    .line 1806
    new-instance v9, Lv0/r;

    .line 1807
    .line 1808
    iget-wide v10, v1, LP0/m;->y:J

    .line 1809
    .line 1810
    invoke-direct {v9, v10, v11, v6, v7}, Lv0/r;-><init>(JJ)V

    .line 1811
    .line 1812
    .line 1813
    invoke-interface {v0, v9}, Lv0/p;->v(Lv0/z;)V

    .line 1814
    .line 1815
    .line 1816
    const/4 v0, 0x1

    .line 1817
    iput-boolean v0, v1, LP0/m;->J:Z

    .line 1818
    .line 1819
    :cond_4e
    iget v0, v1, LP0/m;->r:I

    .line 1820
    .line 1821
    if-ne v0, v8, :cond_4f

    .line 1822
    .line 1823
    invoke-virtual {v5}, Landroid/util/SparseArray;->size()I

    .line 1824
    .line 1825
    .line 1826
    move-result v0

    .line 1827
    const/4 v9, 0x0

    .line 1828
    :goto_27
    if-ge v9, v0, :cond_4f

    .line 1829
    .line 1830
    invoke-virtual {v5, v9}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 1831
    .line 1832
    .line 1833
    move-result-object v10

    .line 1834
    check-cast v10, LP0/l;

    .line 1835
    .line 1836
    iget-object v10, v10, LP0/l;->b:LP0/v;

    .line 1837
    .line 1838
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1839
    .line 1840
    .line 1841
    iput-wide v6, v10, LP0/v;->c:J

    .line 1842
    .line 1843
    iput-wide v6, v10, LP0/v;->b:J

    .line 1844
    .line 1845
    const/4 v10, 0x1

    .line 1846
    add-int/2addr v9, v10

    .line 1847
    goto :goto_27

    .line 1848
    :cond_4f
    iget v0, v1, LP0/m;->r:I

    .line 1849
    .line 1850
    if-ne v0, v3, :cond_50

    .line 1851
    .line 1852
    const/4 v3, 0x0

    .line 1853
    iput-object v3, v1, LP0/m;->A:LP0/l;

    .line 1854
    .line 1855
    iget-wide v2, v1, LP0/m;->s:J

    .line 1856
    .line 1857
    add-long/2addr v6, v2

    .line 1858
    iput-wide v6, v1, LP0/m;->v:J

    .line 1859
    .line 1860
    const/4 v0, 0x2

    .line 1861
    iput v0, v1, LP0/m;->q:I

    .line 1862
    .line 1863
    :goto_28
    const/4 v2, 0x1

    .line 1864
    goto/16 :goto_2b

    .line 1865
    .line 1866
    :cond_50
    const v3, 0x6d6f6f76

    .line 1867
    .line 1868
    .line 1869
    if-eq v0, v3, :cond_51

    .line 1870
    .line 1871
    const v3, 0x7472616b

    .line 1872
    .line 1873
    .line 1874
    if-eq v0, v3, :cond_51

    .line 1875
    .line 1876
    const v3, 0x6d646961

    .line 1877
    .line 1878
    .line 1879
    if-eq v0, v3, :cond_51

    .line 1880
    .line 1881
    const v3, 0x6d696e66

    .line 1882
    .line 1883
    .line 1884
    if-eq v0, v3, :cond_51

    .line 1885
    .line 1886
    const v3, 0x7374626c

    .line 1887
    .line 1888
    .line 1889
    if-eq v0, v3, :cond_51

    .line 1890
    .line 1891
    if-eq v0, v8, :cond_51

    .line 1892
    .line 1893
    const v3, 0x74726166

    .line 1894
    .line 1895
    .line 1896
    if-eq v0, v3, :cond_51

    .line 1897
    .line 1898
    const v3, 0x6d766578

    .line 1899
    .line 1900
    .line 1901
    if-eq v0, v3, :cond_51

    .line 1902
    .line 1903
    const v3, 0x65647473

    .line 1904
    .line 1905
    .line 1906
    if-ne v0, v3, :cond_52

    .line 1907
    .line 1908
    :cond_51
    const/4 v2, 0x1

    .line 1909
    goto/16 :goto_2a

    .line 1910
    .line 1911
    :cond_52
    const v3, 0x68646c72    # 4.3148E24f

    .line 1912
    .line 1913
    .line 1914
    const-wide/32 v4, 0x7fffffff

    .line 1915
    .line 1916
    .line 1917
    if-eq v0, v3, :cond_55

    .line 1918
    .line 1919
    const v3, 0x6d646864

    .line 1920
    .line 1921
    .line 1922
    if-eq v0, v3, :cond_55

    .line 1923
    .line 1924
    const v3, 0x6d766864

    .line 1925
    .line 1926
    .line 1927
    if-eq v0, v3, :cond_55

    .line 1928
    .line 1929
    const v3, 0x73696478

    .line 1930
    .line 1931
    .line 1932
    if-eq v0, v3, :cond_55

    .line 1933
    .line 1934
    const v3, 0x73747364

    .line 1935
    .line 1936
    .line 1937
    if-eq v0, v3, :cond_55

    .line 1938
    .line 1939
    const v3, 0x73747473

    .line 1940
    .line 1941
    .line 1942
    if-eq v0, v3, :cond_55

    .line 1943
    .line 1944
    const v3, 0x63747473

    .line 1945
    .line 1946
    .line 1947
    if-eq v0, v3, :cond_55

    .line 1948
    .line 1949
    const v3, 0x73747363

    .line 1950
    .line 1951
    .line 1952
    if-eq v0, v3, :cond_55

    .line 1953
    .line 1954
    const v3, 0x7374737a

    .line 1955
    .line 1956
    .line 1957
    if-eq v0, v3, :cond_55

    .line 1958
    .line 1959
    const v3, 0x73747a32

    .line 1960
    .line 1961
    .line 1962
    if-eq v0, v3, :cond_55

    .line 1963
    .line 1964
    const v3, 0x7374636f

    .line 1965
    .line 1966
    .line 1967
    if-eq v0, v3, :cond_55

    .line 1968
    .line 1969
    const v3, 0x636f3634

    .line 1970
    .line 1971
    .line 1972
    if-eq v0, v3, :cond_55

    .line 1973
    .line 1974
    const v3, 0x73747373

    .line 1975
    .line 1976
    .line 1977
    if-eq v0, v3, :cond_55

    .line 1978
    .line 1979
    const v3, 0x74666474

    .line 1980
    .line 1981
    .line 1982
    if-eq v0, v3, :cond_55

    .line 1983
    .line 1984
    const v3, 0x74666864

    .line 1985
    .line 1986
    .line 1987
    if-eq v0, v3, :cond_55

    .line 1988
    .line 1989
    const v3, 0x746b6864

    .line 1990
    .line 1991
    .line 1992
    if-eq v0, v3, :cond_55

    .line 1993
    .line 1994
    const v3, 0x74726578

    .line 1995
    .line 1996
    .line 1997
    if-eq v0, v3, :cond_55

    .line 1998
    .line 1999
    const v3, 0x7472756e

    .line 2000
    .line 2001
    .line 2002
    if-eq v0, v3, :cond_55

    .line 2003
    .line 2004
    const v3, 0x70737368    # 3.013775E29f

    .line 2005
    .line 2006
    .line 2007
    if-eq v0, v3, :cond_55

    .line 2008
    .line 2009
    const v3, 0x7361697a

    .line 2010
    .line 2011
    .line 2012
    if-eq v0, v3, :cond_55

    .line 2013
    .line 2014
    const v3, 0x7361696f

    .line 2015
    .line 2016
    .line 2017
    if-eq v0, v3, :cond_55

    .line 2018
    .line 2019
    const v3, 0x73656e63

    .line 2020
    .line 2021
    .line 2022
    if-eq v0, v3, :cond_55

    .line 2023
    .line 2024
    const v3, 0x75756964

    .line 2025
    .line 2026
    .line 2027
    if-eq v0, v3, :cond_55

    .line 2028
    .line 2029
    const v3, 0x73626770

    .line 2030
    .line 2031
    .line 2032
    if-eq v0, v3, :cond_55

    .line 2033
    .line 2034
    const v3, 0x73677064

    .line 2035
    .line 2036
    .line 2037
    if-eq v0, v3, :cond_55

    .line 2038
    .line 2039
    const v3, 0x656c7374

    .line 2040
    .line 2041
    .line 2042
    if-eq v0, v3, :cond_55

    .line 2043
    .line 2044
    const v3, 0x6d656864

    .line 2045
    .line 2046
    .line 2047
    if-eq v0, v3, :cond_55

    .line 2048
    .line 2049
    const v3, 0x656d7367

    .line 2050
    .line 2051
    .line 2052
    if-ne v0, v3, :cond_53

    .line 2053
    .line 2054
    goto :goto_29

    .line 2055
    :cond_53
    iget-wide v2, v1, LP0/m;->s:J

    .line 2056
    .line 2057
    cmp-long v0, v2, v4

    .line 2058
    .line 2059
    if-gtz v0, :cond_54

    .line 2060
    .line 2061
    const/4 v0, 0x0

    .line 2062
    iput-object v0, v1, LP0/m;->u:LY/q;

    .line 2063
    .line 2064
    const/4 v0, 0x1

    .line 2065
    iput v0, v1, LP0/m;->q:I

    .line 2066
    .line 2067
    goto/16 :goto_28

    .line 2068
    .line 2069
    :cond_54
    const-string v0, "Skipping atom with length > 2147483647 (unsupported)."

    .line 2070
    .line 2071
    invoke-static {v0}, LV/G;->c(Ljava/lang/String;)LV/G;

    .line 2072
    .line 2073
    .line 2074
    move-result-object v0

    .line 2075
    throw v0

    .line 2076
    :cond_55
    :goto_29
    iget v0, v1, LP0/m;->t:I

    .line 2077
    .line 2078
    const/16 v3, 0x8

    .line 2079
    .line 2080
    if-ne v0, v3, :cond_57

    .line 2081
    .line 2082
    iget-wide v6, v1, LP0/m;->s:J

    .line 2083
    .line 2084
    cmp-long v0, v6, v4

    .line 2085
    .line 2086
    if-gtz v0, :cond_56

    .line 2087
    .line 2088
    new-instance v0, LY/q;

    .line 2089
    .line 2090
    iget-wide v3, v1, LP0/m;->s:J

    .line 2091
    .line 2092
    long-to-int v4, v3

    .line 2093
    invoke-direct {v0, v4}, LY/q;-><init>(I)V

    .line 2094
    .line 2095
    .line 2096
    iget-object v2, v2, LY/q;->a:[B

    .line 2097
    .line 2098
    iget-object v3, v0, LY/q;->a:[B

    .line 2099
    .line 2100
    const/4 v4, 0x0

    .line 2101
    const/16 v5, 0x8

    .line 2102
    .line 2103
    invoke-static {v2, v4, v3, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2104
    .line 2105
    .line 2106
    iput-object v0, v1, LP0/m;->u:LY/q;

    .line 2107
    .line 2108
    const/4 v2, 0x1

    .line 2109
    iput v2, v1, LP0/m;->q:I

    .line 2110
    .line 2111
    goto :goto_2b

    .line 2112
    :cond_56
    const-string v0, "Leaf atom with length > 2147483647 (unsupported)."

    .line 2113
    .line 2114
    invoke-static {v0}, LV/G;->c(Ljava/lang/String;)LV/G;

    .line 2115
    .line 2116
    .line 2117
    move-result-object v0

    .line 2118
    throw v0

    .line 2119
    :cond_57
    const-string v0, "Leaf atom defines extended atom size (unsupported)."

    .line 2120
    .line 2121
    invoke-static {v0}, LV/G;->c(Ljava/lang/String;)LV/G;

    .line 2122
    .line 2123
    .line 2124
    move-result-object v0

    .line 2125
    throw v0

    .line 2126
    :goto_2a
    move-object/from16 v3, p1

    .line 2127
    .line 2128
    check-cast v3, Lv0/k;

    .line 2129
    .line 2130
    iget-wide v5, v3, Lv0/k;->j:J

    .line 2131
    .line 2132
    iget-wide v7, v1, LP0/m;->s:J

    .line 2133
    .line 2134
    add-long/2addr v5, v7

    .line 2135
    const-wide/16 v7, 0x8

    .line 2136
    .line 2137
    sub-long/2addr v5, v7

    .line 2138
    new-instance v3, LZ/b;

    .line 2139
    .line 2140
    invoke-direct {v3, v0, v5, v6}, LZ/b;-><init>(IJ)V

    .line 2141
    .line 2142
    .line 2143
    invoke-virtual {v4, v3}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    .line 2144
    .line 2145
    .line 2146
    iget-wide v3, v1, LP0/m;->s:J

    .line 2147
    .line 2148
    iget v0, v1, LP0/m;->t:I

    .line 2149
    .line 2150
    int-to-long v7, v0

    .line 2151
    cmp-long v0, v3, v7

    .line 2152
    .line 2153
    if-nez v0, :cond_58

    .line 2154
    .line 2155
    invoke-virtual {v1, v5, v6}, LP0/m;->g(J)V

    .line 2156
    .line 2157
    .line 2158
    goto :goto_2b

    .line 2159
    :cond_58
    const/4 v0, 0x0

    .line 2160
    iput v0, v1, LP0/m;->q:I

    .line 2161
    .line 2162
    iput v0, v1, LP0/m;->t:I

    .line 2163
    .line 2164
    :goto_2b
    move-object/from16 v0, p1

    .line 2165
    .line 2166
    goto/16 :goto_1

    .line 2167
    .line 2168
    :cond_59
    const-string v0, "Atom size less than header length (unsupported)."

    .line 2169
    .line 2170
    invoke-static {v0}, LV/G;->c(Ljava/lang/String;)LV/G;

    .line 2171
    .line 2172
    .line 2173
    move-result-object v0

    .line 2174
    throw v0
.end method

.method public final d(Lv0/p;)V
    .locals 6

    .line 1
    iget v0, p0, LP0/m;->b:I

    .line 2
    .line 3
    and-int/lit8 v1, v0, 0x20

    .line 4
    .line 5
    if-nez v1, :cond_0

    .line 6
    .line 7
    new-instance v1, LE/o;

    .line 8
    .line 9
    iget-object v2, p0, LP0/m;->a:LS0/h;

    .line 10
    .line 11
    invoke-direct {v1, p1, v2}, LE/o;-><init>(Lv0/p;LS0/h;)V

    .line 12
    .line 13
    .line 14
    move-object p1, v1

    .line 15
    :cond_0
    iput-object p1, p0, LP0/m;->G:Lv0/p;

    .line 16
    .line 17
    const/4 v1, 0x0

    .line 18
    iput v1, p0, LP0/m;->q:I

    .line 19
    .line 20
    iput v1, p0, LP0/m;->t:I

    .line 21
    .line 22
    const/4 v2, 0x2

    .line 23
    new-array v2, v2, [Lv0/F;

    .line 24
    .line 25
    iput-object v2, p0, LP0/m;->H:[Lv0/F;

    .line 26
    .line 27
    and-int/lit8 v0, v0, 0x4

    .line 28
    .line 29
    const/16 v3, 0x64

    .line 30
    .line 31
    if-eqz v0, :cond_1

    .line 32
    .line 33
    const/4 v0, 0x5

    .line 34
    invoke-interface {p1, v3, v0}, Lv0/p;->s(II)Lv0/F;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    aput-object p1, v2, v1

    .line 39
    .line 40
    const/4 p1, 0x1

    .line 41
    const/16 v3, 0x65

    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_1
    const/4 p1, 0x0

    .line 45
    :goto_0
    iget-object v0, p0, LP0/m;->H:[Lv0/F;

    .line 46
    .line 47
    invoke-static {p1, v0}, LY/x;->N(I[Ljava/lang/Object;)[Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object p1

    .line 51
    check-cast p1, [Lv0/F;

    .line 52
    .line 53
    iput-object p1, p0, LP0/m;->H:[Lv0/F;

    .line 54
    .line 55
    array-length v0, p1

    .line 56
    const/4 v2, 0x0

    .line 57
    :goto_1
    if-ge v2, v0, :cond_2

    .line 58
    .line 59
    aget-object v4, p1, v2

    .line 60
    .line 61
    sget-object v5, LP0/m;->L:LV/o;

    .line 62
    .line 63
    invoke-interface {v4, v5}, Lv0/F;->b(LV/o;)V

    .line 64
    .line 65
    .line 66
    add-int/lit8 v2, v2, 0x1

    .line 67
    .line 68
    goto :goto_1

    .line 69
    :cond_2
    iget-object p1, p0, LP0/m;->c:Ljava/util/List;

    .line 70
    .line 71
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 72
    .line 73
    .line 74
    move-result v0

    .line 75
    new-array v0, v0, [Lv0/F;

    .line 76
    .line 77
    iput-object v0, p0, LP0/m;->I:[Lv0/F;

    .line 78
    .line 79
    :goto_2
    iget-object v0, p0, LP0/m;->I:[Lv0/F;

    .line 80
    .line 81
    array-length v0, v0

    .line 82
    if-ge v1, v0, :cond_3

    .line 83
    .line 84
    iget-object v0, p0, LP0/m;->G:Lv0/p;

    .line 85
    .line 86
    add-int/lit8 v2, v3, 0x1

    .line 87
    .line 88
    const/4 v4, 0x3

    .line 89
    invoke-interface {v0, v3, v4}, Lv0/p;->s(II)Lv0/F;

    .line 90
    .line 91
    .line 92
    move-result-object v0

    .line 93
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 94
    .line 95
    .line 96
    move-result-object v3

    .line 97
    check-cast v3, LV/o;

    .line 98
    .line 99
    invoke-interface {v0, v3}, Lv0/F;->b(LV/o;)V

    .line 100
    .line 101
    .line 102
    iget-object v3, p0, LP0/m;->I:[Lv0/F;

    .line 103
    .line 104
    aput-object v0, v3, v1

    .line 105
    .line 106
    add-int/lit8 v1, v1, 0x1

    .line 107
    .line 108
    move v3, v2

    .line 109
    goto :goto_2

    .line 110
    :cond_3
    return-void
.end method

.method public final e()Lv0/n;
    .locals 0

    .line 1
    return-object p0
.end method

.method public final g(J)V
    .locals 53

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    :goto_0
    const/4 v5, 0x1

    .line 4
    iget-object v6, v0, LP0/m;->m:Ljava/util/ArrayDeque;

    .line 5
    .line 6
    invoke-virtual {v6}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 7
    .line 8
    .line 9
    move-result v7

    .line 10
    if-nez v7, :cond_5b

    .line 11
    .line 12
    invoke-virtual {v6}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v7

    .line 16
    check-cast v7, LZ/b;

    .line 17
    .line 18
    iget-wide v9, v7, LZ/b;->i:J

    .line 19
    .line 20
    cmp-long v7, v9, p1

    .line 21
    .line 22
    if-nez v7, :cond_5b

    .line 23
    .line 24
    invoke-virtual {v6}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v7

    .line 28
    move-object v9, v7

    .line 29
    check-cast v9, LZ/b;

    .line 30
    .line 31
    iget v7, v9, LZ/d;->h:I

    .line 32
    .line 33
    iget-object v15, v0, LP0/m;->d:Landroid/util/SparseArray;

    .line 34
    .line 35
    iget-object v10, v9, LZ/b;->j:Ljava/util/ArrayList;

    .line 36
    .line 37
    const v11, 0x6d6f6f76

    .line 38
    .line 39
    .line 40
    iget v12, v0, LP0/m;->b:I

    .line 41
    .line 42
    const/16 v13, 0xc

    .line 43
    .line 44
    if-ne v7, v11, :cond_b

    .line 45
    .line 46
    invoke-static {v10}, LP0/m;->b(Ljava/util/ArrayList;)LV/j;

    .line 47
    .line 48
    .line 49
    move-result-object v6

    .line 50
    const v7, 0x6d766578

    .line 51
    .line 52
    .line 53
    invoke-virtual {v9, v7}, LZ/b;->e(I)LZ/b;

    .line 54
    .line 55
    .line 56
    move-result-object v7

    .line 57
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 58
    .line 59
    .line 60
    new-instance v14, Landroid/util/SparseArray;

    .line 61
    .line 62
    invoke-direct {v14}, Landroid/util/SparseArray;-><init>()V

    .line 63
    .line 64
    .line 65
    iget-object v7, v7, LZ/b;->j:Ljava/util/ArrayList;

    .line 66
    .line 67
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    .line 68
    .line 69
    .line 70
    move-result v10

    .line 71
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    .line 72
    .line 73
    .line 74
    .line 75
    .line 76
    const/4 v11, 0x0

    .line 77
    :goto_1
    if-ge v11, v10, :cond_3

    .line 78
    .line 79
    invoke-virtual {v7, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    move-result-object v16

    .line 83
    move-object/from16 v1, v16

    .line 84
    .line 85
    check-cast v1, LZ/c;

    .line 86
    .line 87
    iget v8, v1, LZ/d;->h:I

    .line 88
    .line 89
    const v2, 0x74726578

    .line 90
    .line 91
    .line 92
    iget-object v1, v1, LZ/c;->i:LY/q;

    .line 93
    .line 94
    if-ne v8, v2, :cond_0

    .line 95
    .line 96
    invoke-virtual {v1, v13}, LY/q;->G(I)V

    .line 97
    .line 98
    .line 99
    invoke-virtual {v1}, LY/q;->h()I

    .line 100
    .line 101
    .line 102
    move-result v2

    .line 103
    invoke-virtual {v1}, LY/q;->h()I

    .line 104
    .line 105
    .line 106
    move-result v8

    .line 107
    sub-int/2addr v8, v5

    .line 108
    invoke-virtual {v1}, LY/q;->h()I

    .line 109
    .line 110
    .line 111
    move-result v13

    .line 112
    invoke-virtual {v1}, LY/q;->h()I

    .line 113
    .line 114
    .line 115
    move-result v5

    .line 116
    invoke-virtual {v1}, LY/q;->h()I

    .line 117
    .line 118
    .line 119
    move-result v1

    .line 120
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 121
    .line 122
    .line 123
    move-result-object v2

    .line 124
    move-object/from16 v19, v7

    .line 125
    .line 126
    new-instance v7, LP0/i;

    .line 127
    .line 128
    invoke-direct {v7, v8, v13, v5, v1}, LP0/i;-><init>(IIII)V

    .line 129
    .line 130
    .line 131
    invoke-static {v2, v7}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 132
    .line 133
    .line 134
    move-result-object v1

    .line 135
    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 136
    .line 137
    check-cast v2, Ljava/lang/Integer;

    .line 138
    .line 139
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 140
    .line 141
    .line 142
    move-result v2

    .line 143
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 144
    .line 145
    check-cast v1, LP0/i;

    .line 146
    .line 147
    invoke-virtual {v14, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 148
    .line 149
    .line 150
    goto :goto_3

    .line 151
    :cond_0
    move-object/from16 v19, v7

    .line 152
    .line 153
    const v2, 0x6d656864

    .line 154
    .line 155
    .line 156
    if-ne v8, v2, :cond_2

    .line 157
    .line 158
    const/16 v2, 0x8

    .line 159
    .line 160
    invoke-virtual {v1, v2}, LY/q;->G(I)V

    .line 161
    .line 162
    .line 163
    invoke-virtual {v1}, LY/q;->h()I

    .line 164
    .line 165
    .line 166
    move-result v2

    .line 167
    invoke-static {v2}, LP0/h;->c(I)I

    .line 168
    .line 169
    .line 170
    move-result v2

    .line 171
    if-nez v2, :cond_1

    .line 172
    .line 173
    invoke-virtual {v1}, LY/q;->w()J

    .line 174
    .line 175
    .line 176
    move-result-wide v1

    .line 177
    :goto_2
    move-wide v3, v1

    .line 178
    goto :goto_3

    .line 179
    :cond_1
    invoke-virtual {v1}, LY/q;->z()J

    .line 180
    .line 181
    .line 182
    move-result-wide v1

    .line 183
    goto :goto_2

    .line 184
    :cond_2
    :goto_3
    const/4 v1, 0x1

    .line 185
    add-int/2addr v11, v1

    .line 186
    move-object/from16 v7, v19

    .line 187
    .line 188
    const/4 v5, 0x1

    .line 189
    const/16 v13, 0xc

    .line 190
    .line 191
    goto :goto_1

    .line 192
    :cond_3
    new-instance v10, Lv0/u;

    .line 193
    .line 194
    invoke-direct {v10}, Lv0/u;-><init>()V

    .line 195
    .line 196
    .line 197
    const/16 v1, 0x10

    .line 198
    .line 199
    and-int/lit8 v2, v12, 0x10

    .line 200
    .line 201
    if-eqz v2, :cond_4

    .line 202
    .line 203
    const/4 v1, 0x1

    .line 204
    goto :goto_4

    .line 205
    :cond_4
    const/4 v1, 0x0

    .line 206
    :goto_4
    new-instance v2, LP0/j;

    .line 207
    .line 208
    invoke-direct {v2, v0}, LP0/j;-><init>(LP0/m;)V

    .line 209
    .line 210
    .line 211
    const/4 v5, 0x0

    .line 212
    move-wide v11, v3

    .line 213
    move-object v13, v6

    .line 214
    move-object v3, v14

    .line 215
    move v14, v1

    .line 216
    move-object v1, v15

    .line 217
    move v15, v5

    .line 218
    move-object/from16 v16, v2

    .line 219
    .line 220
    invoke-static/range {v9 .. v16}, LP0/h;->g(LZ/b;Lv0/u;JLV/j;ZZLF1/d;)Ljava/util/ArrayList;

    .line 221
    .line 222
    .line 223
    move-result-object v2

    .line 224
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 225
    .line 226
    .line 227
    move-result v4

    .line 228
    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    .line 229
    .line 230
    .line 231
    move-result v5

    .line 232
    if-nez v5, :cond_7

    .line 233
    .line 234
    const/4 v5, 0x0

    .line 235
    :goto_5
    if-ge v5, v4, :cond_6

    .line 236
    .line 237
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 238
    .line 239
    .line 240
    move-result-object v6

    .line 241
    check-cast v6, LP0/w;

    .line 242
    .line 243
    iget-object v7, v6, LP0/w;->a:LP0/t;

    .line 244
    .line 245
    new-instance v8, LP0/l;

    .line 246
    .line 247
    iget-object v9, v0, LP0/m;->G:Lv0/p;

    .line 248
    .line 249
    iget v10, v7, LP0/t;->b:I

    .line 250
    .line 251
    invoke-interface {v9, v5, v10}, Lv0/p;->s(II)Lv0/F;

    .line 252
    .line 253
    .line 254
    move-result-object v9

    .line 255
    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    .line 256
    .line 257
    .line 258
    move-result v10

    .line 259
    iget v11, v7, LP0/t;->a:I

    .line 260
    .line 261
    const/4 v12, 0x1

    .line 262
    if-ne v10, v12, :cond_5

    .line 263
    .line 264
    const/4 v10, 0x0

    .line 265
    invoke-virtual {v3, v10}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 266
    .line 267
    .line 268
    move-result-object v12

    .line 269
    check-cast v12, LP0/i;

    .line 270
    .line 271
    goto :goto_6

    .line 272
    :cond_5
    invoke-virtual {v3, v11}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 273
    .line 274
    .line 275
    move-result-object v10

    .line 276
    move-object v12, v10

    .line 277
    check-cast v12, LP0/i;

    .line 278
    .line 279
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 280
    .line 281
    .line 282
    :goto_6
    invoke-direct {v8, v9, v6, v12}, LP0/l;-><init>(Lv0/F;LP0/w;LP0/i;)V

    .line 283
    .line 284
    .line 285
    invoke-virtual {v1, v11, v8}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 286
    .line 287
    .line 288
    iget-wide v8, v0, LP0/m;->y:J

    .line 289
    .line 290
    iget-wide v6, v7, LP0/t;->e:J

    .line 291
    .line 292
    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->max(JJ)J

    .line 293
    .line 294
    .line 295
    move-result-wide v6

    .line 296
    iput-wide v6, v0, LP0/m;->y:J

    .line 297
    .line 298
    const/4 v6, 0x1

    .line 299
    add-int/2addr v5, v6

    .line 300
    goto :goto_5

    .line 301
    :cond_6
    iget-object v1, v0, LP0/m;->G:Lv0/p;

    .line 302
    .line 303
    invoke-interface {v1}, Lv0/p;->o()V

    .line 304
    .line 305
    .line 306
    goto :goto_a

    .line 307
    :cond_7
    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    .line 308
    .line 309
    .line 310
    move-result v5

    .line 311
    if-ne v5, v4, :cond_8

    .line 312
    .line 313
    const/4 v5, 0x1

    .line 314
    goto :goto_7

    .line 315
    :cond_8
    const/4 v5, 0x0

    .line 316
    :goto_7
    invoke-static {v5}, LY/l;->i(Z)V

    .line 317
    .line 318
    .line 319
    const/4 v5, 0x0

    .line 320
    :goto_8
    if-ge v5, v4, :cond_a

    .line 321
    .line 322
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 323
    .line 324
    .line 325
    move-result-object v6

    .line 326
    check-cast v6, LP0/w;

    .line 327
    .line 328
    iget-object v7, v6, LP0/w;->a:LP0/t;

    .line 329
    .line 330
    iget v8, v7, LP0/t;->a:I

    .line 331
    .line 332
    invoke-virtual {v1, v8}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 333
    .line 334
    .line 335
    move-result-object v8

    .line 336
    check-cast v8, LP0/l;

    .line 337
    .line 338
    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    .line 339
    .line 340
    .line 341
    move-result v9

    .line 342
    const/4 v10, 0x1

    .line 343
    if-ne v9, v10, :cond_9

    .line 344
    .line 345
    const/4 v9, 0x0

    .line 346
    invoke-virtual {v3, v9}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 347
    .line 348
    .line 349
    move-result-object v7

    .line 350
    check-cast v7, LP0/i;

    .line 351
    .line 352
    goto :goto_9

    .line 353
    :cond_9
    iget v7, v7, LP0/t;->a:I

    .line 354
    .line 355
    invoke-virtual {v3, v7}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 356
    .line 357
    .line 358
    move-result-object v7

    .line 359
    check-cast v7, LP0/i;

    .line 360
    .line 361
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 362
    .line 363
    .line 364
    :goto_9
    iput-object v6, v8, LP0/l;->d:LP0/w;

    .line 365
    .line 366
    iput-object v7, v8, LP0/l;->e:LP0/i;

    .line 367
    .line 368
    iget-object v6, v6, LP0/w;->a:LP0/t;

    .line 369
    .line 370
    iget-object v6, v6, LP0/t;->g:LV/o;

    .line 371
    .line 372
    iget-object v7, v8, LP0/l;->a:Lv0/F;

    .line 373
    .line 374
    invoke-interface {v7, v6}, Lv0/F;->b(LV/o;)V

    .line 375
    .line 376
    .line 377
    invoke-virtual {v8}, LP0/l;->e()V

    .line 378
    .line 379
    .line 380
    const/4 v6, 0x1

    .line 381
    add-int/2addr v5, v6

    .line 382
    goto :goto_8

    .line 383
    :cond_a
    :goto_a
    move-object v5, v0

    .line 384
    const/16 v2, 0x8

    .line 385
    .line 386
    const/4 v3, 0x2

    .line 387
    const/16 v8, 0x10

    .line 388
    .line 389
    const/4 v11, 0x1

    .line 390
    const/4 v15, 0x4

    .line 391
    goto/16 :goto_43

    .line 392
    .line 393
    :cond_b
    move-object v1, v15

    .line 394
    const v2, 0x6d6f6f66

    .line 395
    .line 396
    .line 397
    if-ne v7, v2, :cond_59

    .line 398
    .line 399
    iget-object v2, v9, LZ/b;->k:Ljava/util/ArrayList;

    .line 400
    .line 401
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 402
    .line 403
    .line 404
    move-result v5

    .line 405
    const/4 v6, 0x0

    .line 406
    :goto_b
    if-ge v6, v5, :cond_52

    .line 407
    .line 408
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 409
    .line 410
    .line 411
    move-result-object v8

    .line 412
    check-cast v8, LZ/b;

    .line 413
    .line 414
    iget v9, v8, LZ/d;->h:I

    .line 415
    .line 416
    const v11, 0x74726166

    .line 417
    .line 418
    .line 419
    if-ne v9, v11, :cond_51

    .line 420
    .line 421
    const v9, 0x74666864

    .line 422
    .line 423
    .line 424
    invoke-virtual {v8, v9}, LZ/b;->f(I)LZ/c;

    .line 425
    .line 426
    .line 427
    move-result-object v9

    .line 428
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 429
    .line 430
    .line 431
    iget-object v9, v9, LZ/c;->i:LY/q;

    .line 432
    .line 433
    const/16 v11, 0x8

    .line 434
    .line 435
    invoke-virtual {v9, v11}, LY/q;->G(I)V

    .line 436
    .line 437
    .line 438
    invoke-virtual {v9}, LY/q;->h()I

    .line 439
    .line 440
    .line 441
    move-result v11

    .line 442
    sget-object v13, LP0/h;->a:[B

    .line 443
    .line 444
    invoke-virtual {v9}, LY/q;->h()I

    .line 445
    .line 446
    .line 447
    move-result v13

    .line 448
    invoke-virtual {v1, v13}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 449
    .line 450
    .line 451
    move-result-object v13

    .line 452
    check-cast v13, LP0/l;

    .line 453
    .line 454
    if-nez v13, :cond_c

    .line 455
    .line 456
    const/4 v13, 0x0

    .line 457
    goto :goto_12

    .line 458
    :cond_c
    const/4 v14, 0x1

    .line 459
    and-int/lit8 v15, v11, 0x1

    .line 460
    .line 461
    iget-object v14, v13, LP0/l;->b:LP0/v;

    .line 462
    .line 463
    if-eqz v15, :cond_d

    .line 464
    .line 465
    invoke-virtual {v9}, LY/q;->z()J

    .line 466
    .line 467
    .line 468
    move-result-wide v3

    .line 469
    iput-wide v3, v14, LP0/v;->b:J

    .line 470
    .line 471
    iput-wide v3, v14, LP0/v;->c:J

    .line 472
    .line 473
    :cond_d
    iget-object v3, v13, LP0/l;->e:LP0/i;

    .line 474
    .line 475
    const/4 v4, 0x2

    .line 476
    and-int/lit8 v15, v11, 0x2

    .line 477
    .line 478
    if-eqz v15, :cond_e

    .line 479
    .line 480
    invoke-virtual {v9}, LY/q;->h()I

    .line 481
    .line 482
    .line 483
    move-result v4

    .line 484
    const/4 v15, 0x1

    .line 485
    sub-int/2addr v4, v15

    .line 486
    :goto_c
    const/16 v15, 0x8

    .line 487
    .line 488
    goto :goto_d

    .line 489
    :cond_e
    iget v4, v3, LP0/i;->a:I

    .line 490
    .line 491
    goto :goto_c

    .line 492
    :goto_d
    and-int/lit8 v20, v11, 0x8

    .line 493
    .line 494
    if-eqz v20, :cond_f

    .line 495
    .line 496
    invoke-virtual {v9}, LY/q;->h()I

    .line 497
    .line 498
    .line 499
    move-result v15

    .line 500
    :goto_e
    const/16 v17, 0x10

    .line 501
    .line 502
    goto :goto_f

    .line 503
    :cond_f
    iget v15, v3, LP0/i;->b:I

    .line 504
    .line 505
    goto :goto_e

    .line 506
    :goto_f
    and-int/lit8 v20, v11, 0x10

    .line 507
    .line 508
    if-eqz v20, :cond_10

    .line 509
    .line 510
    invoke-virtual {v9}, LY/q;->h()I

    .line 511
    .line 512
    .line 513
    move-result v20

    .line 514
    move/from16 v7, v20

    .line 515
    .line 516
    goto :goto_10

    .line 517
    :cond_10
    iget v7, v3, LP0/i;->c:I

    .line 518
    .line 519
    :goto_10
    and-int/lit8 v11, v11, 0x20

    .line 520
    .line 521
    if-eqz v11, :cond_11

    .line 522
    .line 523
    invoke-virtual {v9}, LY/q;->h()I

    .line 524
    .line 525
    .line 526
    move-result v3

    .line 527
    goto :goto_11

    .line 528
    :cond_11
    iget v3, v3, LP0/i;->d:I

    .line 529
    .line 530
    :goto_11
    new-instance v9, LP0/i;

    .line 531
    .line 532
    invoke-direct {v9, v4, v15, v7, v3}, LP0/i;-><init>(IIII)V

    .line 533
    .line 534
    .line 535
    iput-object v9, v14, LP0/v;->a:LP0/i;

    .line 536
    .line 537
    :goto_12
    if-nez v13, :cond_12

    .line 538
    .line 539
    goto/16 :goto_3d

    .line 540
    .line 541
    :cond_12
    iget-object v3, v13, LP0/l;->b:LP0/v;

    .line 542
    .line 543
    iget-wide v14, v3, LP0/v;->p:J

    .line 544
    .line 545
    iget-boolean v4, v3, LP0/v;->q:Z

    .line 546
    .line 547
    invoke-virtual {v13}, LP0/l;->e()V

    .line 548
    .line 549
    .line 550
    const/4 v7, 0x1

    .line 551
    iput-boolean v7, v13, LP0/l;->l:Z

    .line 552
    .line 553
    const v9, 0x74666474

    .line 554
    .line 555
    .line 556
    invoke-virtual {v8, v9}, LZ/b;->f(I)LZ/c;

    .line 557
    .line 558
    .line 559
    move-result-object v9

    .line 560
    if-eqz v9, :cond_14

    .line 561
    .line 562
    const/4 v11, 0x2

    .line 563
    and-int/lit8 v18, v12, 0x2

    .line 564
    .line 565
    if-nez v18, :cond_14

    .line 566
    .line 567
    iget-object v4, v9, LZ/c;->i:LY/q;

    .line 568
    .line 569
    const/16 v9, 0x8

    .line 570
    .line 571
    invoke-virtual {v4, v9}, LY/q;->G(I)V

    .line 572
    .line 573
    .line 574
    invoke-virtual {v4}, LY/q;->h()I

    .line 575
    .line 576
    .line 577
    move-result v9

    .line 578
    invoke-static {v9}, LP0/h;->c(I)I

    .line 579
    .line 580
    .line 581
    move-result v9

    .line 582
    if-ne v9, v7, :cond_13

    .line 583
    .line 584
    invoke-virtual {v4}, LY/q;->z()J

    .line 585
    .line 586
    .line 587
    move-result-wide v14

    .line 588
    goto :goto_13

    .line 589
    :cond_13
    invoke-virtual {v4}, LY/q;->w()J

    .line 590
    .line 591
    .line 592
    move-result-wide v14

    .line 593
    :goto_13
    iput-wide v14, v3, LP0/v;->p:J

    .line 594
    .line 595
    iput-boolean v7, v3, LP0/v;->q:Z

    .line 596
    .line 597
    goto :goto_14

    .line 598
    :cond_14
    iput-wide v14, v3, LP0/v;->p:J

    .line 599
    .line 600
    iput-boolean v4, v3, LP0/v;->q:Z

    .line 601
    .line 602
    :goto_14
    iget-object v4, v8, LZ/b;->j:Ljava/util/ArrayList;

    .line 603
    .line 604
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 605
    .line 606
    .line 607
    move-result v7

    .line 608
    const/4 v9, 0x0

    .line 609
    const/4 v11, 0x0

    .line 610
    const/4 v14, 0x0

    .line 611
    :goto_15
    const v15, 0x7472756e

    .line 612
    .line 613
    .line 614
    if-ge v9, v7, :cond_16

    .line 615
    .line 616
    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 617
    .line 618
    .line 619
    move-result-object v21

    .line 620
    move-object/from16 v22, v2

    .line 621
    .line 622
    move-object/from16 v2, v21

    .line 623
    .line 624
    check-cast v2, LZ/c;

    .line 625
    .line 626
    move/from16 v21, v5

    .line 627
    .line 628
    iget v5, v2, LZ/d;->h:I

    .line 629
    .line 630
    if-ne v5, v15, :cond_15

    .line 631
    .line 632
    iget-object v2, v2, LZ/c;->i:LY/q;

    .line 633
    .line 634
    const/16 v5, 0xc

    .line 635
    .line 636
    invoke-virtual {v2, v5}, LY/q;->G(I)V

    .line 637
    .line 638
    .line 639
    invoke-virtual {v2}, LY/q;->y()I

    .line 640
    .line 641
    .line 642
    move-result v2

    .line 643
    if-lez v2, :cond_15

    .line 644
    .line 645
    add-int/2addr v14, v2

    .line 646
    const/4 v2, 0x1

    .line 647
    add-int/2addr v11, v2

    .line 648
    goto :goto_16

    .line 649
    :cond_15
    const/4 v2, 0x1

    .line 650
    :goto_16
    add-int/2addr v9, v2

    .line 651
    move/from16 v5, v21

    .line 652
    .line 653
    move-object/from16 v2, v22

    .line 654
    .line 655
    goto :goto_15

    .line 656
    :cond_16
    move-object/from16 v22, v2

    .line 657
    .line 658
    move/from16 v21, v5

    .line 659
    .line 660
    const/4 v2, 0x0

    .line 661
    iput v2, v13, LP0/l;->h:I

    .line 662
    .line 663
    iput v2, v13, LP0/l;->g:I

    .line 664
    .line 665
    iput v2, v13, LP0/l;->f:I

    .line 666
    .line 667
    iput v11, v3, LP0/v;->d:I

    .line 668
    .line 669
    iput v14, v3, LP0/v;->e:I

    .line 670
    .line 671
    iget-object v2, v3, LP0/v;->g:[I

    .line 672
    .line 673
    array-length v2, v2

    .line 674
    if-ge v2, v11, :cond_17

    .line 675
    .line 676
    new-array v2, v11, [J

    .line 677
    .line 678
    iput-object v2, v3, LP0/v;->f:[J

    .line 679
    .line 680
    new-array v2, v11, [I

    .line 681
    .line 682
    iput-object v2, v3, LP0/v;->g:[I

    .line 683
    .line 684
    :cond_17
    iget-object v2, v3, LP0/v;->h:[I

    .line 685
    .line 686
    array-length v2, v2

    .line 687
    if-ge v2, v14, :cond_18

    .line 688
    .line 689
    mul-int/lit8 v14, v14, 0x7d

    .line 690
    .line 691
    div-int/lit8 v14, v14, 0x64

    .line 692
    .line 693
    new-array v2, v14, [I

    .line 694
    .line 695
    iput-object v2, v3, LP0/v;->h:[I

    .line 696
    .line 697
    new-array v2, v14, [J

    .line 698
    .line 699
    iput-object v2, v3, LP0/v;->i:[J

    .line 700
    .line 701
    new-array v2, v14, [Z

    .line 702
    .line 703
    iput-object v2, v3, LP0/v;->j:[Z

    .line 704
    .line 705
    new-array v2, v14, [Z

    .line 706
    .line 707
    iput-object v2, v3, LP0/v;->l:[Z

    .line 708
    .line 709
    :cond_18
    const/4 v2, 0x0

    .line 710
    const/4 v5, 0x0

    .line 711
    const/4 v9, 0x0

    .line 712
    :goto_17
    const-wide/16 v23, 0x0

    .line 713
    .line 714
    if-ge v2, v7, :cond_32

    .line 715
    .line 716
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 717
    .line 718
    .line 719
    move-result-object v11

    .line 720
    check-cast v11, LZ/c;

    .line 721
    .line 722
    iget v14, v11, LZ/d;->h:I

    .line 723
    .line 724
    if-ne v14, v15, :cond_31

    .line 725
    .line 726
    const/4 v14, 0x1

    .line 727
    add-int/lit8 v25, v5, 0x1

    .line 728
    .line 729
    iget-object v11, v11, LZ/c;->i:LY/q;

    .line 730
    .line 731
    const/16 v14, 0x8

    .line 732
    .line 733
    invoke-virtual {v11, v14}, LY/q;->G(I)V

    .line 734
    .line 735
    .line 736
    invoke-virtual {v11}, LY/q;->h()I

    .line 737
    .line 738
    .line 739
    move-result v14

    .line 740
    sget-object v26, LP0/h;->a:[B

    .line 741
    .line 742
    iget-object v15, v13, LP0/l;->d:LP0/w;

    .line 743
    .line 744
    move/from16 v27, v7

    .line 745
    .line 746
    iget-object v7, v3, LP0/v;->a:LP0/i;

    .line 747
    .line 748
    sget v28, LY/x;->a:I

    .line 749
    .line 750
    move-object/from16 v28, v1

    .line 751
    .line 752
    iget-object v1, v3, LP0/v;->g:[I

    .line 753
    .line 754
    invoke-virtual {v11}, LY/q;->y()I

    .line 755
    .line 756
    .line 757
    move-result v29

    .line 758
    aput v29, v1, v5

    .line 759
    .line 760
    iget-object v1, v3, LP0/v;->f:[J

    .line 761
    .line 762
    move-object/from16 v29, v8

    .line 763
    .line 764
    move/from16 v30, v9

    .line 765
    .line 766
    iget-wide v8, v3, LP0/v;->b:J

    .line 767
    .line 768
    aput-wide v8, v1, v5

    .line 769
    .line 770
    const/16 v18, 0x1

    .line 771
    .line 772
    and-int/lit8 v31, v14, 0x1

    .line 773
    .line 774
    if-eqz v31, :cond_19

    .line 775
    .line 776
    move-object/from16 v31, v10

    .line 777
    .line 778
    invoke-virtual {v11}, LY/q;->h()I

    .line 779
    .line 780
    .line 781
    move-result v10

    .line 782
    move/from16 v32, v12

    .line 783
    .line 784
    move-object/from16 v33, v13

    .line 785
    .line 786
    int-to-long v12, v10

    .line 787
    add-long/2addr v8, v12

    .line 788
    aput-wide v8, v1, v5

    .line 789
    .line 790
    :goto_18
    const/4 v1, 0x4

    .line 791
    goto :goto_19

    .line 792
    :cond_19
    move-object/from16 v31, v10

    .line 793
    .line 794
    move/from16 v32, v12

    .line 795
    .line 796
    move-object/from16 v33, v13

    .line 797
    .line 798
    goto :goto_18

    .line 799
    :goto_19
    and-int/lit8 v8, v14, 0x4

    .line 800
    .line 801
    if-eqz v8, :cond_1a

    .line 802
    .line 803
    const/4 v1, 0x1

    .line 804
    goto :goto_1a

    .line 805
    :cond_1a
    const/4 v1, 0x0

    .line 806
    :goto_1a
    iget v8, v7, LP0/i;->d:I

    .line 807
    .line 808
    if-eqz v1, :cond_1b

    .line 809
    .line 810
    invoke-virtual {v11}, LY/q;->h()I

    .line 811
    .line 812
    .line 813
    move-result v8

    .line 814
    :cond_1b
    and-int/lit16 v9, v14, 0x100

    .line 815
    .line 816
    if-eqz v9, :cond_1c

    .line 817
    .line 818
    const/4 v9, 0x1

    .line 819
    goto :goto_1b

    .line 820
    :cond_1c
    const/4 v9, 0x0

    .line 821
    :goto_1b
    and-int/lit16 v10, v14, 0x200

    .line 822
    .line 823
    if-eqz v10, :cond_1d

    .line 824
    .line 825
    const/4 v10, 0x1

    .line 826
    goto :goto_1c

    .line 827
    :cond_1d
    const/4 v10, 0x0

    .line 828
    :goto_1c
    and-int/lit16 v12, v14, 0x400

    .line 829
    .line 830
    if-eqz v12, :cond_1e

    .line 831
    .line 832
    const/4 v12, 0x1

    .line 833
    goto :goto_1d

    .line 834
    :cond_1e
    const/4 v12, 0x0

    .line 835
    :goto_1d
    and-int/lit16 v13, v14, 0x800

    .line 836
    .line 837
    if-eqz v13, :cond_1f

    .line 838
    .line 839
    const/4 v13, 0x1

    .line 840
    goto :goto_1e

    .line 841
    :cond_1f
    const/4 v13, 0x0

    .line 842
    :goto_1e
    iget-object v14, v15, LP0/w;->a:LP0/t;

    .line 843
    .line 844
    iget-object v15, v14, LP0/t;->i:[J

    .line 845
    .line 846
    if-eqz v15, :cond_23

    .line 847
    .line 848
    move/from16 v34, v8

    .line 849
    .line 850
    array-length v8, v15

    .line 851
    move/from16 v35, v6

    .line 852
    .line 853
    const/4 v6, 0x1

    .line 854
    if-ne v8, v6, :cond_20

    .line 855
    .line 856
    iget-object v6, v14, LP0/t;->j:[J

    .line 857
    .line 858
    if-nez v6, :cond_21

    .line 859
    .line 860
    :cond_20
    move v8, v1

    .line 861
    move v15, v12

    .line 862
    move/from16 v36, v13

    .line 863
    .line 864
    goto :goto_21

    .line 865
    :cond_21
    const/4 v8, 0x0

    .line 866
    aget-wide v36, v15, v8

    .line 867
    .line 868
    cmp-long v8, v36, v23

    .line 869
    .line 870
    if-nez v8, :cond_22

    .line 871
    .line 872
    move v8, v1

    .line 873
    move v15, v12

    .line 874
    move/from16 v36, v13

    .line 875
    .line 876
    :goto_1f
    const/4 v0, 0x0

    .line 877
    goto :goto_20

    .line 878
    :cond_22
    sget-object v44, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    .line 879
    .line 880
    const-wide/32 v38, 0xf4240

    .line 881
    .line 882
    .line 883
    move v8, v1

    .line 884
    iget-wide v0, v14, LP0/t;->d:J

    .line 885
    .line 886
    move-wide/from16 v40, v0

    .line 887
    .line 888
    move-object/from16 v42, v44

    .line 889
    .line 890
    invoke-static/range {v36 .. v42}, LY/x;->R(JJJLjava/math/RoundingMode;)J

    .line 891
    .line 892
    .line 893
    move-result-wide v0

    .line 894
    const/4 v15, 0x0

    .line 895
    aget-wide v38, v6, v15

    .line 896
    .line 897
    const-wide/32 v40, 0xf4240

    .line 898
    .line 899
    .line 900
    move v15, v12

    .line 901
    move/from16 v36, v13

    .line 902
    .line 903
    iget-wide v12, v14, LP0/t;->c:J

    .line 904
    .line 905
    move-wide/from16 v42, v12

    .line 906
    .line 907
    invoke-static/range {v38 .. v44}, LY/x;->R(JJJLjava/math/RoundingMode;)J

    .line 908
    .line 909
    .line 910
    move-result-wide v12

    .line 911
    add-long/2addr v0, v12

    .line 912
    iget-wide v12, v14, LP0/t;->e:J

    .line 913
    .line 914
    cmp-long v37, v0, v12

    .line 915
    .line 916
    if-ltz v37, :cond_24

    .line 917
    .line 918
    goto :goto_1f

    .line 919
    :goto_20
    aget-wide v23, v6, v0

    .line 920
    .line 921
    goto :goto_21

    .line 922
    :cond_23
    move/from16 v35, v6

    .line 923
    .line 924
    move/from16 v34, v8

    .line 925
    .line 926
    move v15, v12

    .line 927
    move/from16 v36, v13

    .line 928
    .line 929
    move v8, v1

    .line 930
    :cond_24
    :goto_21
    iget-object v0, v3, LP0/v;->h:[I

    .line 931
    .line 932
    iget-object v1, v3, LP0/v;->i:[J

    .line 933
    .line 934
    iget-object v6, v3, LP0/v;->j:[Z

    .line 935
    .line 936
    iget v12, v14, LP0/t;->b:I

    .line 937
    .line 938
    const/4 v13, 0x2

    .line 939
    if-ne v12, v13, :cond_25

    .line 940
    .line 941
    const/4 v12, 0x1

    .line 942
    and-int/lit8 v13, v32, 0x1

    .line 943
    .line 944
    if-eqz v13, :cond_25

    .line 945
    .line 946
    const/4 v12, 0x1

    .line 947
    goto :goto_22

    .line 948
    :cond_25
    const/4 v12, 0x0

    .line 949
    :goto_22
    iget-object v13, v3, LP0/v;->g:[I

    .line 950
    .line 951
    aget v5, v13, v5

    .line 952
    .line 953
    add-int v5, v30, v5

    .line 954
    .line 955
    move/from16 v37, v12

    .line 956
    .line 957
    iget-wide v12, v3, LP0/v;->p:J

    .line 958
    .line 959
    move/from16 v38, v2

    .line 960
    .line 961
    move-wide/from16 v51, v12

    .line 962
    .line 963
    move-object v13, v3

    .line 964
    move-wide/from16 v2, v51

    .line 965
    .line 966
    move/from16 v12, v30

    .line 967
    .line 968
    :goto_23
    if-ge v12, v5, :cond_30

    .line 969
    .line 970
    if-eqz v9, :cond_26

    .line 971
    .line 972
    invoke-virtual {v11}, LY/q;->h()I

    .line 973
    .line 974
    .line 975
    move-result v30

    .line 976
    move/from16 v39, v5

    .line 977
    .line 978
    move/from16 v40, v9

    .line 979
    .line 980
    move/from16 v5, v30

    .line 981
    .line 982
    goto :goto_24

    .line 983
    :cond_26
    move/from16 v39, v5

    .line 984
    .line 985
    iget v5, v7, LP0/i;->b:I

    .line 986
    .line 987
    move/from16 v40, v9

    .line 988
    .line 989
    :goto_24
    const-string v9, "Unexpected negative value: "

    .line 990
    .line 991
    if-ltz v5, :cond_2f

    .line 992
    .line 993
    if-eqz v10, :cond_27

    .line 994
    .line 995
    invoke-virtual {v11}, LY/q;->h()I

    .line 996
    .line 997
    .line 998
    move-result v30

    .line 999
    move/from16 v41, v10

    .line 1000
    .line 1001
    move/from16 v10, v30

    .line 1002
    .line 1003
    goto :goto_25

    .line 1004
    :cond_27
    move/from16 v41, v10

    .line 1005
    .line 1006
    iget v10, v7, LP0/i;->c:I

    .line 1007
    .line 1008
    :goto_25
    if-ltz v10, :cond_2e

    .line 1009
    .line 1010
    if-eqz v15, :cond_28

    .line 1011
    .line 1012
    invoke-virtual {v11}, LY/q;->h()I

    .line 1013
    .line 1014
    .line 1015
    move-result v9

    .line 1016
    goto :goto_26

    .line 1017
    :cond_28
    if-nez v12, :cond_29

    .line 1018
    .line 1019
    if-eqz v8, :cond_29

    .line 1020
    .line 1021
    move/from16 v9, v34

    .line 1022
    .line 1023
    goto :goto_26

    .line 1024
    :cond_29
    iget v9, v7, LP0/i;->d:I

    .line 1025
    .line 1026
    :goto_26
    if-eqz v36, :cond_2a

    .line 1027
    .line 1028
    invoke-virtual {v11}, LY/q;->h()I

    .line 1029
    .line 1030
    .line 1031
    move-result v30

    .line 1032
    move-object/from16 v42, v7

    .line 1033
    .line 1034
    move/from16 v43, v8

    .line 1035
    .line 1036
    move/from16 v7, v30

    .line 1037
    .line 1038
    goto :goto_27

    .line 1039
    :cond_2a
    move-object/from16 v42, v7

    .line 1040
    .line 1041
    move/from16 v43, v8

    .line 1042
    .line 1043
    const/4 v7, 0x0

    .line 1044
    :goto_27
    int-to-long v7, v7

    .line 1045
    add-long/2addr v7, v2

    .line 1046
    sub-long v44, v7, v23

    .line 1047
    .line 1048
    sget-object v50, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    .line 1049
    .line 1050
    const-wide/32 v46, 0xf4240

    .line 1051
    .line 1052
    .line 1053
    iget-wide v7, v14, LP0/t;->c:J

    .line 1054
    .line 1055
    move-wide/from16 v48, v7

    .line 1056
    .line 1057
    invoke-static/range {v44 .. v50}, LY/x;->R(JJJLjava/math/RoundingMode;)J

    .line 1058
    .line 1059
    .line 1060
    move-result-wide v7

    .line 1061
    aput-wide v7, v1, v12

    .line 1062
    .line 1063
    move-object/from16 v44, v11

    .line 1064
    .line 1065
    iget-boolean v11, v13, LP0/v;->q:Z

    .line 1066
    .line 1067
    if-nez v11, :cond_2b

    .line 1068
    .line 1069
    move-object/from16 v11, v33

    .line 1070
    .line 1071
    move-object/from16 v33, v14

    .line 1072
    .line 1073
    iget-object v14, v11, LP0/l;->d:LP0/w;

    .line 1074
    .line 1075
    move/from16 v45, v15

    .line 1076
    .line 1077
    iget-wide v14, v14, LP0/w;->h:J

    .line 1078
    .line 1079
    add-long/2addr v7, v14

    .line 1080
    aput-wide v7, v1, v12

    .line 1081
    .line 1082
    goto :goto_28

    .line 1083
    :cond_2b
    move/from16 v45, v15

    .line 1084
    .line 1085
    move-object/from16 v11, v33

    .line 1086
    .line 1087
    move-object/from16 v33, v14

    .line 1088
    .line 1089
    :goto_28
    aput v10, v0, v12

    .line 1090
    .line 1091
    const/16 v7, 0x10

    .line 1092
    .line 1093
    shr-int/lit8 v8, v9, 0x10

    .line 1094
    .line 1095
    const/4 v7, 0x1

    .line 1096
    and-int/2addr v8, v7

    .line 1097
    if-nez v8, :cond_2d

    .line 1098
    .line 1099
    if-eqz v37, :cond_2c

    .line 1100
    .line 1101
    if-nez v12, :cond_2d

    .line 1102
    .line 1103
    :cond_2c
    const/4 v7, 0x1

    .line 1104
    goto :goto_29

    .line 1105
    :cond_2d
    const/4 v7, 0x0

    .line 1106
    :goto_29
    aput-boolean v7, v6, v12

    .line 1107
    .line 1108
    int-to-long v7, v5

    .line 1109
    add-long/2addr v2, v7

    .line 1110
    const/4 v5, 0x1

    .line 1111
    add-int/2addr v12, v5

    .line 1112
    move-object/from16 v14, v33

    .line 1113
    .line 1114
    move/from16 v5, v39

    .line 1115
    .line 1116
    move/from16 v9, v40

    .line 1117
    .line 1118
    move/from16 v10, v41

    .line 1119
    .line 1120
    move-object/from16 v7, v42

    .line 1121
    .line 1122
    move/from16 v8, v43

    .line 1123
    .line 1124
    move/from16 v15, v45

    .line 1125
    .line 1126
    move-object/from16 v33, v11

    .line 1127
    .line 1128
    move-object/from16 v11, v44

    .line 1129
    .line 1130
    goto/16 :goto_23

    .line 1131
    .line 1132
    :cond_2e
    new-instance v0, Ljava/lang/StringBuilder;

    .line 1133
    .line 1134
    invoke-direct {v0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1135
    .line 1136
    .line 1137
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1138
    .line 1139
    .line 1140
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1141
    .line 1142
    .line 1143
    move-result-object v0

    .line 1144
    const/4 v1, 0x0

    .line 1145
    invoke-static {v1, v0}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 1146
    .line 1147
    .line 1148
    move-result-object v0

    .line 1149
    throw v0

    .line 1150
    :cond_2f
    const/4 v1, 0x0

    .line 1151
    new-instance v0, Ljava/lang/StringBuilder;

    .line 1152
    .line 1153
    invoke-direct {v0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1154
    .line 1155
    .line 1156
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1157
    .line 1158
    .line 1159
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1160
    .line 1161
    .line 1162
    move-result-object v0

    .line 1163
    invoke-static {v1, v0}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 1164
    .line 1165
    .line 1166
    move-result-object v0

    .line 1167
    throw v0

    .line 1168
    :cond_30
    move/from16 v39, v5

    .line 1169
    .line 1170
    move-object/from16 v11, v33

    .line 1171
    .line 1172
    iput-wide v2, v13, LP0/v;->p:J

    .line 1173
    .line 1174
    move/from16 v5, v25

    .line 1175
    .line 1176
    move/from16 v9, v39

    .line 1177
    .line 1178
    :goto_2a
    const/4 v0, 0x1

    .line 1179
    goto :goto_2b

    .line 1180
    :cond_31
    move-object/from16 v28, v1

    .line 1181
    .line 1182
    move/from16 v38, v2

    .line 1183
    .line 1184
    move/from16 v35, v6

    .line 1185
    .line 1186
    move/from16 v27, v7

    .line 1187
    .line 1188
    move-object/from16 v29, v8

    .line 1189
    .line 1190
    move/from16 v30, v9

    .line 1191
    .line 1192
    move-object/from16 v31, v10

    .line 1193
    .line 1194
    move/from16 v32, v12

    .line 1195
    .line 1196
    move-object v11, v13

    .line 1197
    move-object v13, v3

    .line 1198
    goto :goto_2a

    .line 1199
    :goto_2b
    add-int/lit8 v2, v38, 0x1

    .line 1200
    .line 1201
    move-object/from16 v0, p0

    .line 1202
    .line 1203
    move-object v3, v13

    .line 1204
    move/from16 v7, v27

    .line 1205
    .line 1206
    move-object/from16 v1, v28

    .line 1207
    .line 1208
    move-object/from16 v8, v29

    .line 1209
    .line 1210
    move-object/from16 v10, v31

    .line 1211
    .line 1212
    move/from16 v12, v32

    .line 1213
    .line 1214
    move/from16 v6, v35

    .line 1215
    .line 1216
    const v15, 0x7472756e

    .line 1217
    .line 1218
    .line 1219
    move-object v13, v11

    .line 1220
    goto/16 :goto_17

    .line 1221
    .line 1222
    :cond_32
    move-object/from16 v28, v1

    .line 1223
    .line 1224
    move/from16 v35, v6

    .line 1225
    .line 1226
    move-object/from16 v29, v8

    .line 1227
    .line 1228
    move-object/from16 v31, v10

    .line 1229
    .line 1230
    move/from16 v32, v12

    .line 1231
    .line 1232
    move-object v11, v13

    .line 1233
    move-object v13, v3

    .line 1234
    iget-object v0, v11, LP0/l;->d:LP0/w;

    .line 1235
    .line 1236
    iget-object v1, v13, LP0/v;->a:LP0/i;

    .line 1237
    .line 1238
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1239
    .line 1240
    .line 1241
    iget-object v0, v0, LP0/w;->a:LP0/t;

    .line 1242
    .line 1243
    iget-object v0, v0, LP0/t;->l:[LP0/u;

    .line 1244
    .line 1245
    iget v1, v1, LP0/i;->a:I

    .line 1246
    .line 1247
    aget-object v0, v0, v1

    .line 1248
    .line 1249
    const v1, 0x7361697a

    .line 1250
    .line 1251
    .line 1252
    move-object/from16 v8, v29

    .line 1253
    .line 1254
    invoke-virtual {v8, v1}, LZ/b;->f(I)LZ/c;

    .line 1255
    .line 1256
    .line 1257
    move-result-object v1

    .line 1258
    if-eqz v1, :cond_39

    .line 1259
    .line 1260
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1261
    .line 1262
    .line 1263
    iget-object v1, v1, LZ/c;->i:LY/q;

    .line 1264
    .line 1265
    const/16 v2, 0x8

    .line 1266
    .line 1267
    invoke-virtual {v1, v2}, LY/q;->G(I)V

    .line 1268
    .line 1269
    .line 1270
    invoke-virtual {v1}, LY/q;->h()I

    .line 1271
    .line 1272
    .line 1273
    move-result v3

    .line 1274
    sget-object v5, LP0/h;->a:[B

    .line 1275
    .line 1276
    const/4 v5, 0x1

    .line 1277
    and-int/2addr v3, v5

    .line 1278
    if-ne v3, v5, :cond_33

    .line 1279
    .line 1280
    invoke-virtual {v1, v2}, LY/q;->H(I)V

    .line 1281
    .line 1282
    .line 1283
    :cond_33
    invoke-virtual {v1}, LY/q;->u()I

    .line 1284
    .line 1285
    .line 1286
    move-result v2

    .line 1287
    invoke-virtual {v1}, LY/q;->y()I

    .line 1288
    .line 1289
    .line 1290
    move-result v3

    .line 1291
    iget v5, v13, LP0/v;->e:I

    .line 1292
    .line 1293
    if-gt v3, v5, :cond_38

    .line 1294
    .line 1295
    iget v5, v0, LP0/u;->d:I

    .line 1296
    .line 1297
    if-nez v2, :cond_36

    .line 1298
    .line 1299
    iget-object v2, v13, LP0/v;->l:[Z

    .line 1300
    .line 1301
    const/4 v6, 0x0

    .line 1302
    const/4 v7, 0x0

    .line 1303
    :goto_2c
    if-ge v6, v3, :cond_35

    .line 1304
    .line 1305
    invoke-virtual {v1}, LY/q;->u()I

    .line 1306
    .line 1307
    .line 1308
    move-result v9

    .line 1309
    add-int/2addr v7, v9

    .line 1310
    if-le v9, v5, :cond_34

    .line 1311
    .line 1312
    const/4 v9, 0x1

    .line 1313
    goto :goto_2d

    .line 1314
    :cond_34
    const/4 v9, 0x0

    .line 1315
    :goto_2d
    aput-boolean v9, v2, v6

    .line 1316
    .line 1317
    const/4 v9, 0x1

    .line 1318
    add-int/2addr v6, v9

    .line 1319
    goto :goto_2c

    .line 1320
    :cond_35
    const/4 v5, 0x0

    .line 1321
    goto :goto_2f

    .line 1322
    :cond_36
    if-le v2, v5, :cond_37

    .line 1323
    .line 1324
    const/4 v1, 0x1

    .line 1325
    goto :goto_2e

    .line 1326
    :cond_37
    const/4 v1, 0x0

    .line 1327
    :goto_2e
    mul-int v7, v2, v3

    .line 1328
    .line 1329
    iget-object v2, v13, LP0/v;->l:[Z

    .line 1330
    .line 1331
    const/4 v5, 0x0

    .line 1332
    invoke-static {v2, v5, v3, v1}, Ljava/util/Arrays;->fill([ZIIZ)V

    .line 1333
    .line 1334
    .line 1335
    :goto_2f
    iget-object v1, v13, LP0/v;->l:[Z

    .line 1336
    .line 1337
    iget v2, v13, LP0/v;->e:I

    .line 1338
    .line 1339
    invoke-static {v1, v3, v2, v5}, Ljava/util/Arrays;->fill([ZIIZ)V

    .line 1340
    .line 1341
    .line 1342
    if-lez v7, :cond_39

    .line 1343
    .line 1344
    iget-object v1, v13, LP0/v;->n:LY/q;

    .line 1345
    .line 1346
    invoke-virtual {v1, v7}, LY/q;->D(I)V

    .line 1347
    .line 1348
    .line 1349
    const/4 v1, 0x1

    .line 1350
    iput-boolean v1, v13, LP0/v;->k:Z

    .line 1351
    .line 1352
    iput-boolean v1, v13, LP0/v;->o:Z

    .line 1353
    .line 1354
    goto :goto_30

    .line 1355
    :cond_38
    new-instance v0, Ljava/lang/StringBuilder;

    .line 1356
    .line 1357
    const-string v1, "Saiz sample count "

    .line 1358
    .line 1359
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1360
    .line 1361
    .line 1362
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1363
    .line 1364
    .line 1365
    const-string v1, " is greater than fragment sample count"

    .line 1366
    .line 1367
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1368
    .line 1369
    .line 1370
    iget v1, v13, LP0/v;->e:I

    .line 1371
    .line 1372
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1373
    .line 1374
    .line 1375
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1376
    .line 1377
    .line 1378
    move-result-object v0

    .line 1379
    const/4 v1, 0x0

    .line 1380
    invoke-static {v1, v0}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 1381
    .line 1382
    .line 1383
    move-result-object v0

    .line 1384
    throw v0

    .line 1385
    :cond_39
    :goto_30
    const v1, 0x7361696f

    .line 1386
    .line 1387
    .line 1388
    invoke-virtual {v8, v1}, LZ/b;->f(I)LZ/c;

    .line 1389
    .line 1390
    .line 1391
    move-result-object v1

    .line 1392
    if-eqz v1, :cond_3c

    .line 1393
    .line 1394
    iget-object v1, v1, LZ/c;->i:LY/q;

    .line 1395
    .line 1396
    const/16 v2, 0x8

    .line 1397
    .line 1398
    invoke-virtual {v1, v2}, LY/q;->G(I)V

    .line 1399
    .line 1400
    .line 1401
    invoke-virtual {v1}, LY/q;->h()I

    .line 1402
    .line 1403
    .line 1404
    move-result v3

    .line 1405
    sget-object v5, LP0/h;->a:[B

    .line 1406
    .line 1407
    const/4 v5, 0x1

    .line 1408
    and-int/lit8 v6, v3, 0x1

    .line 1409
    .line 1410
    if-ne v6, v5, :cond_3a

    .line 1411
    .line 1412
    invoke-virtual {v1, v2}, LY/q;->H(I)V

    .line 1413
    .line 1414
    .line 1415
    :cond_3a
    invoke-virtual {v1}, LY/q;->y()I

    .line 1416
    .line 1417
    .line 1418
    move-result v2

    .line 1419
    if-ne v2, v5, :cond_3d

    .line 1420
    .line 1421
    invoke-static {v3}, LP0/h;->c(I)I

    .line 1422
    .line 1423
    .line 1424
    move-result v2

    .line 1425
    iget-wide v5, v13, LP0/v;->c:J

    .line 1426
    .line 1427
    if-nez v2, :cond_3b

    .line 1428
    .line 1429
    invoke-virtual {v1}, LY/q;->w()J

    .line 1430
    .line 1431
    .line 1432
    move-result-wide v1

    .line 1433
    goto :goto_31

    .line 1434
    :cond_3b
    invoke-virtual {v1}, LY/q;->z()J

    .line 1435
    .line 1436
    .line 1437
    move-result-wide v1

    .line 1438
    :goto_31
    add-long/2addr v5, v1

    .line 1439
    iput-wide v5, v13, LP0/v;->c:J

    .line 1440
    .line 1441
    :cond_3c
    const/4 v1, 0x0

    .line 1442
    goto :goto_32

    .line 1443
    :cond_3d
    new-instance v0, Ljava/lang/StringBuilder;

    .line 1444
    .line 1445
    const-string v1, "Unexpected saio entry count: "

    .line 1446
    .line 1447
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1448
    .line 1449
    .line 1450
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1451
    .line 1452
    .line 1453
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1454
    .line 1455
    .line 1456
    move-result-object v0

    .line 1457
    const/4 v1, 0x0

    .line 1458
    invoke-static {v1, v0}, LV/G;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)LV/G;

    .line 1459
    .line 1460
    .line 1461
    move-result-object v0

    .line 1462
    throw v0

    .line 1463
    :goto_32
    const v2, 0x73656e63

    .line 1464
    .line 1465
    .line 1466
    invoke-virtual {v8, v2}, LZ/b;->f(I)LZ/c;

    .line 1467
    .line 1468
    .line 1469
    move-result-object v2

    .line 1470
    if-eqz v2, :cond_3e

    .line 1471
    .line 1472
    iget-object v2, v2, LZ/c;->i:LY/q;

    .line 1473
    .line 1474
    const/4 v3, 0x0

    .line 1475
    invoke-static {v2, v3, v13}, LP0/m;->f(LY/q;ILP0/v;)V

    .line 1476
    .line 1477
    .line 1478
    :cond_3e
    if-eqz v0, :cond_3f

    .line 1479
    .line 1480
    iget-object v0, v0, LP0/u;->b:Ljava/lang/String;

    .line 1481
    .line 1482
    move-object v7, v0

    .line 1483
    goto :goto_33

    .line 1484
    :cond_3f
    move-object v7, v1

    .line 1485
    :goto_33
    move-object v0, v1

    .line 1486
    move-object v2, v0

    .line 1487
    const/4 v3, 0x0

    .line 1488
    :goto_34
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 1489
    .line 1490
    .line 1491
    move-result v5

    .line 1492
    if-ge v3, v5, :cond_42

    .line 1493
    .line 1494
    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1495
    .line 1496
    .line 1497
    move-result-object v5

    .line 1498
    check-cast v5, LZ/c;

    .line 1499
    .line 1500
    iget-object v6, v5, LZ/c;->i:LY/q;

    .line 1501
    .line 1502
    const v8, 0x73626770

    .line 1503
    .line 1504
    .line 1505
    const v9, 0x73656967

    .line 1506
    .line 1507
    .line 1508
    iget v5, v5, LZ/d;->h:I

    .line 1509
    .line 1510
    if-ne v5, v8, :cond_41

    .line 1511
    .line 1512
    const/16 v14, 0xc

    .line 1513
    .line 1514
    invoke-virtual {v6, v14}, LY/q;->G(I)V

    .line 1515
    .line 1516
    .line 1517
    invoke-virtual {v6}, LY/q;->h()I

    .line 1518
    .line 1519
    .line 1520
    move-result v5

    .line 1521
    if-ne v5, v9, :cond_40

    .line 1522
    .line 1523
    move-object v0, v6

    .line 1524
    :cond_40
    :goto_35
    const/4 v5, 0x1

    .line 1525
    goto :goto_36

    .line 1526
    :cond_41
    const/16 v14, 0xc

    .line 1527
    .line 1528
    const v8, 0x73677064

    .line 1529
    .line 1530
    .line 1531
    if-ne v5, v8, :cond_40

    .line 1532
    .line 1533
    invoke-virtual {v6, v14}, LY/q;->G(I)V

    .line 1534
    .line 1535
    .line 1536
    invoke-virtual {v6}, LY/q;->h()I

    .line 1537
    .line 1538
    .line 1539
    move-result v5

    .line 1540
    if-ne v5, v9, :cond_40

    .line 1541
    .line 1542
    move-object v2, v6

    .line 1543
    goto :goto_35

    .line 1544
    :goto_36
    add-int/2addr v3, v5

    .line 1545
    goto :goto_34

    .line 1546
    :cond_42
    const/4 v5, 0x1

    .line 1547
    const/16 v14, 0xc

    .line 1548
    .line 1549
    if-eqz v0, :cond_43

    .line 1550
    .line 1551
    if-nez v2, :cond_44

    .line 1552
    .line 1553
    :cond_43
    const/4 v3, 0x2

    .line 1554
    const/4 v15, 0x4

    .line 1555
    goto/16 :goto_39

    .line 1556
    .line 1557
    :cond_44
    const/16 v3, 0x8

    .line 1558
    .line 1559
    invoke-virtual {v0, v3}, LY/q;->G(I)V

    .line 1560
    .line 1561
    .line 1562
    invoke-virtual {v0}, LY/q;->h()I

    .line 1563
    .line 1564
    .line 1565
    move-result v6

    .line 1566
    invoke-static {v6}, LP0/h;->c(I)I

    .line 1567
    .line 1568
    .line 1569
    move-result v6

    .line 1570
    const/4 v15, 0x4

    .line 1571
    invoke-virtual {v0, v15}, LY/q;->H(I)V

    .line 1572
    .line 1573
    .line 1574
    if-ne v6, v5, :cond_45

    .line 1575
    .line 1576
    invoke-virtual {v0, v15}, LY/q;->H(I)V

    .line 1577
    .line 1578
    .line 1579
    :cond_45
    invoke-virtual {v0}, LY/q;->h()I

    .line 1580
    .line 1581
    .line 1582
    move-result v0

    .line 1583
    if-ne v0, v5, :cond_4d

    .line 1584
    .line 1585
    invoke-virtual {v2, v3}, LY/q;->G(I)V

    .line 1586
    .line 1587
    .line 1588
    invoke-virtual {v2}, LY/q;->h()I

    .line 1589
    .line 1590
    .line 1591
    move-result v0

    .line 1592
    invoke-static {v0}, LP0/h;->c(I)I

    .line 1593
    .line 1594
    .line 1595
    move-result v0

    .line 1596
    invoke-virtual {v2, v15}, LY/q;->H(I)V

    .line 1597
    .line 1598
    .line 1599
    if-ne v0, v5, :cond_47

    .line 1600
    .line 1601
    invoke-virtual {v2}, LY/q;->w()J

    .line 1602
    .line 1603
    .line 1604
    move-result-wide v5

    .line 1605
    cmp-long v0, v5, v23

    .line 1606
    .line 1607
    if-eqz v0, :cond_46

    .line 1608
    .line 1609
    const/4 v3, 0x2

    .line 1610
    goto :goto_37

    .line 1611
    :cond_46
    const-string v0, "Variable length description in sgpd found (unsupported)"

    .line 1612
    .line 1613
    invoke-static {v0}, LV/G;->c(Ljava/lang/String;)LV/G;

    .line 1614
    .line 1615
    .line 1616
    move-result-object v0

    .line 1617
    throw v0

    .line 1618
    :cond_47
    const/4 v3, 0x2

    .line 1619
    if-lt v0, v3, :cond_48

    .line 1620
    .line 1621
    invoke-virtual {v2, v15}, LY/q;->H(I)V

    .line 1622
    .line 1623
    .line 1624
    :cond_48
    :goto_37
    invoke-virtual {v2}, LY/q;->w()J

    .line 1625
    .line 1626
    .line 1627
    move-result-wide v5

    .line 1628
    const-wide/16 v8, 0x1

    .line 1629
    .line 1630
    cmp-long v0, v5, v8

    .line 1631
    .line 1632
    if-nez v0, :cond_4c

    .line 1633
    .line 1634
    const/4 v0, 0x1

    .line 1635
    invoke-virtual {v2, v0}, LY/q;->H(I)V

    .line 1636
    .line 1637
    .line 1638
    invoke-virtual {v2}, LY/q;->u()I

    .line 1639
    .line 1640
    .line 1641
    move-result v5

    .line 1642
    and-int/lit16 v6, v5, 0xf0

    .line 1643
    .line 1644
    shr-int/lit8 v10, v6, 0x4

    .line 1645
    .line 1646
    and-int/lit8 v11, v5, 0xf

    .line 1647
    .line 1648
    invoke-virtual {v2}, LY/q;->u()I

    .line 1649
    .line 1650
    .line 1651
    move-result v5

    .line 1652
    if-ne v5, v0, :cond_49

    .line 1653
    .line 1654
    const/4 v6, 0x1

    .line 1655
    goto :goto_38

    .line 1656
    :cond_49
    const/4 v6, 0x0

    .line 1657
    :goto_38
    if-nez v6, :cond_4a

    .line 1658
    .line 1659
    goto :goto_39

    .line 1660
    :cond_4a
    invoke-virtual {v2}, LY/q;->u()I

    .line 1661
    .line 1662
    .line 1663
    move-result v8

    .line 1664
    const/16 v0, 0x10

    .line 1665
    .line 1666
    new-array v9, v0, [B

    .line 1667
    .line 1668
    const/4 v5, 0x0

    .line 1669
    invoke-virtual {v2, v9, v5, v0}, LY/q;->f([BII)V

    .line 1670
    .line 1671
    .line 1672
    if-nez v8, :cond_4b

    .line 1673
    .line 1674
    invoke-virtual {v2}, LY/q;->u()I

    .line 1675
    .line 1676
    .line 1677
    move-result v0

    .line 1678
    new-array v1, v0, [B

    .line 1679
    .line 1680
    invoke-virtual {v2, v1, v5, v0}, LY/q;->f([BII)V

    .line 1681
    .line 1682
    .line 1683
    :cond_4b
    move-object v12, v1

    .line 1684
    const/4 v0, 0x1

    .line 1685
    iput-boolean v0, v13, LP0/v;->k:Z

    .line 1686
    .line 1687
    new-instance v0, LP0/u;

    .line 1688
    .line 1689
    move-object v5, v0

    .line 1690
    invoke-direct/range {v5 .. v12}, LP0/u;-><init>(ZLjava/lang/String;I[BII[B)V

    .line 1691
    .line 1692
    .line 1693
    iput-object v0, v13, LP0/v;->m:LP0/u;

    .line 1694
    .line 1695
    goto :goto_39

    .line 1696
    :cond_4c
    const-string v0, "Entry count in sgpd != 1 (unsupported)."

    .line 1697
    .line 1698
    invoke-static {v0}, LV/G;->c(Ljava/lang/String;)LV/G;

    .line 1699
    .line 1700
    .line 1701
    move-result-object v0

    .line 1702
    throw v0

    .line 1703
    :cond_4d
    const-string v0, "Entry count in sbgp != 1 (unsupported)."

    .line 1704
    .line 1705
    invoke-static {v0}, LV/G;->c(Ljava/lang/String;)LV/G;

    .line 1706
    .line 1707
    .line 1708
    move-result-object v0

    .line 1709
    throw v0

    .line 1710
    :goto_39
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 1711
    .line 1712
    .line 1713
    move-result v0

    .line 1714
    const/4 v10, 0x0

    .line 1715
    :goto_3a
    if-ge v10, v0, :cond_50

    .line 1716
    .line 1717
    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1718
    .line 1719
    .line 1720
    move-result-object v1

    .line 1721
    check-cast v1, LZ/c;

    .line 1722
    .line 1723
    iget v2, v1, LZ/d;->h:I

    .line 1724
    .line 1725
    const v5, 0x75756964

    .line 1726
    .line 1727
    .line 1728
    if-ne v2, v5, :cond_4f

    .line 1729
    .line 1730
    iget-object v1, v1, LZ/c;->i:LY/q;

    .line 1731
    .line 1732
    const/16 v2, 0x8

    .line 1733
    .line 1734
    invoke-virtual {v1, v2}, LY/q;->G(I)V

    .line 1735
    .line 1736
    .line 1737
    move-object/from16 v5, p0

    .line 1738
    .line 1739
    iget-object v6, v5, LP0/m;->h:[B

    .line 1740
    .line 1741
    const/4 v7, 0x0

    .line 1742
    const/16 v8, 0x10

    .line 1743
    .line 1744
    invoke-virtual {v1, v6, v7, v8}, LY/q;->f([BII)V

    .line 1745
    .line 1746
    .line 1747
    sget-object v7, LP0/m;->K:[B

    .line 1748
    .line 1749
    invoke-static {v6, v7}, Ljava/util/Arrays;->equals([B[B)Z

    .line 1750
    .line 1751
    .line 1752
    move-result v6

    .line 1753
    if-nez v6, :cond_4e

    .line 1754
    .line 1755
    goto :goto_3b

    .line 1756
    :cond_4e
    invoke-static {v1, v8, v13}, LP0/m;->f(LY/q;ILP0/v;)V

    .line 1757
    .line 1758
    .line 1759
    :goto_3b
    const/4 v1, 0x1

    .line 1760
    goto :goto_3c

    .line 1761
    :cond_4f
    const/16 v2, 0x8

    .line 1762
    .line 1763
    const/16 v8, 0x10

    .line 1764
    .line 1765
    move-object/from16 v5, p0

    .line 1766
    .line 1767
    goto :goto_3b

    .line 1768
    :goto_3c
    add-int/2addr v10, v1

    .line 1769
    goto :goto_3a

    .line 1770
    :cond_50
    const/4 v1, 0x1

    .line 1771
    const/16 v2, 0x8

    .line 1772
    .line 1773
    const/16 v8, 0x10

    .line 1774
    .line 1775
    move-object/from16 v5, p0

    .line 1776
    .line 1777
    goto :goto_3e

    .line 1778
    :cond_51
    :goto_3d
    move-object/from16 v28, v1

    .line 1779
    .line 1780
    move-object/from16 v22, v2

    .line 1781
    .line 1782
    move/from16 v21, v5

    .line 1783
    .line 1784
    move/from16 v35, v6

    .line 1785
    .line 1786
    move-object/from16 v31, v10

    .line 1787
    .line 1788
    move/from16 v32, v12

    .line 1789
    .line 1790
    const/4 v1, 0x1

    .line 1791
    const/16 v2, 0x8

    .line 1792
    .line 1793
    const/4 v3, 0x2

    .line 1794
    const/16 v8, 0x10

    .line 1795
    .line 1796
    const/16 v14, 0xc

    .line 1797
    .line 1798
    const/4 v15, 0x4

    .line 1799
    move-object v5, v0

    .line 1800
    :goto_3e
    add-int/lit8 v6, v35, 0x1

    .line 1801
    .line 1802
    move-object v0, v5

    .line 1803
    move/from16 v5, v21

    .line 1804
    .line 1805
    move-object/from16 v2, v22

    .line 1806
    .line 1807
    move-object/from16 v1, v28

    .line 1808
    .line 1809
    move-object/from16 v10, v31

    .line 1810
    .line 1811
    move/from16 v12, v32

    .line 1812
    .line 1813
    goto/16 :goto_b

    .line 1814
    .line 1815
    :cond_52
    move-object v5, v0

    .line 1816
    move-object/from16 v28, v1

    .line 1817
    .line 1818
    move-object/from16 v31, v10

    .line 1819
    .line 1820
    const/4 v1, 0x0

    .line 1821
    const/16 v2, 0x8

    .line 1822
    .line 1823
    const/4 v3, 0x2

    .line 1824
    const/16 v8, 0x10

    .line 1825
    .line 1826
    const/4 v15, 0x4

    .line 1827
    invoke-static/range {v31 .. v31}, LP0/m;->b(Ljava/util/ArrayList;)LV/j;

    .line 1828
    .line 1829
    .line 1830
    move-result-object v0

    .line 1831
    if-eqz v0, :cond_54

    .line 1832
    .line 1833
    invoke-virtual/range {v28 .. v28}, Landroid/util/SparseArray;->size()I

    .line 1834
    .line 1835
    .line 1836
    move-result v4

    .line 1837
    const/4 v10, 0x0

    .line 1838
    :goto_3f
    if-ge v10, v4, :cond_54

    .line 1839
    .line 1840
    move-object/from16 v6, v28

    .line 1841
    .line 1842
    invoke-virtual {v6, v10}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 1843
    .line 1844
    .line 1845
    move-result-object v7

    .line 1846
    check-cast v7, LP0/l;

    .line 1847
    .line 1848
    iget-object v9, v7, LP0/l;->d:LP0/w;

    .line 1849
    .line 1850
    iget-object v11, v7, LP0/l;->b:LP0/v;

    .line 1851
    .line 1852
    iget-object v11, v11, LP0/v;->a:LP0/i;

    .line 1853
    .line 1854
    sget v12, LY/x;->a:I

    .line 1855
    .line 1856
    iget v11, v11, LP0/i;->a:I

    .line 1857
    .line 1858
    iget-object v9, v9, LP0/w;->a:LP0/t;

    .line 1859
    .line 1860
    iget-object v9, v9, LP0/t;->l:[LP0/u;

    .line 1861
    .line 1862
    aget-object v9, v9, v11

    .line 1863
    .line 1864
    if-eqz v9, :cond_53

    .line 1865
    .line 1866
    iget-object v9, v9, LP0/u;->b:Ljava/lang/String;

    .line 1867
    .line 1868
    goto :goto_40

    .line 1869
    :cond_53
    move-object v9, v1

    .line 1870
    :goto_40
    invoke-virtual {v0, v9}, LV/j;->d(Ljava/lang/String;)LV/j;

    .line 1871
    .line 1872
    .line 1873
    move-result-object v9

    .line 1874
    iget-object v11, v7, LP0/l;->d:LP0/w;

    .line 1875
    .line 1876
    iget-object v11, v11, LP0/w;->a:LP0/t;

    .line 1877
    .line 1878
    iget-object v11, v11, LP0/t;->g:LV/o;

    .line 1879
    .line 1880
    invoke-virtual {v11}, LV/o;->a()LV/n;

    .line 1881
    .line 1882
    .line 1883
    move-result-object v11

    .line 1884
    iput-object v9, v11, LV/n;->q:LV/j;

    .line 1885
    .line 1886
    new-instance v9, LV/o;

    .line 1887
    .line 1888
    invoke-direct {v9, v11}, LV/o;-><init>(LV/n;)V

    .line 1889
    .line 1890
    .line 1891
    iget-object v7, v7, LP0/l;->a:Lv0/F;

    .line 1892
    .line 1893
    invoke-interface {v7, v9}, Lv0/F;->b(LV/o;)V

    .line 1894
    .line 1895
    .line 1896
    const/4 v7, 0x1

    .line 1897
    add-int/2addr v10, v7

    .line 1898
    move-object/from16 v28, v6

    .line 1899
    .line 1900
    goto :goto_3f

    .line 1901
    :cond_54
    move-object/from16 v6, v28

    .line 1902
    .line 1903
    iget-wide v0, v5, LP0/m;->x:J

    .line 1904
    .line 1905
    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    .line 1906
    .line 1907
    .line 1908
    .line 1909
    .line 1910
    cmp-long v4, v0, v9

    .line 1911
    .line 1912
    if-eqz v4, :cond_58

    .line 1913
    .line 1914
    invoke-virtual {v6}, Landroid/util/SparseArray;->size()I

    .line 1915
    .line 1916
    .line 1917
    move-result v0

    .line 1918
    const/4 v1, 0x0

    .line 1919
    :goto_41
    if-ge v1, v0, :cond_57

    .line 1920
    .line 1921
    invoke-virtual {v6, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 1922
    .line 1923
    .line 1924
    move-result-object v4

    .line 1925
    check-cast v4, LP0/l;

    .line 1926
    .line 1927
    iget-wide v9, v5, LP0/m;->x:J

    .line 1928
    .line 1929
    iget v7, v4, LP0/l;->f:I

    .line 1930
    .line 1931
    :goto_42
    iget-object v11, v4, LP0/l;->b:LP0/v;

    .line 1932
    .line 1933
    iget v12, v11, LP0/v;->e:I

    .line 1934
    .line 1935
    if-ge v7, v12, :cond_56

    .line 1936
    .line 1937
    iget-object v12, v11, LP0/v;->i:[J

    .line 1938
    .line 1939
    aget-wide v13, v12, v7

    .line 1940
    .line 1941
    cmp-long v12, v13, v9

    .line 1942
    .line 1943
    if-gtz v12, :cond_56

    .line 1944
    .line 1945
    iget-object v11, v11, LP0/v;->j:[Z

    .line 1946
    .line 1947
    aget-boolean v11, v11, v7

    .line 1948
    .line 1949
    if-eqz v11, :cond_55

    .line 1950
    .line 1951
    iput v7, v4, LP0/l;->i:I

    .line 1952
    .line 1953
    :cond_55
    const/4 v11, 0x1

    .line 1954
    add-int/2addr v7, v11

    .line 1955
    goto :goto_42

    .line 1956
    :cond_56
    const/4 v11, 0x1

    .line 1957
    add-int/2addr v1, v11

    .line 1958
    goto :goto_41

    .line 1959
    :cond_57
    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    .line 1960
    .line 1961
    .line 1962
    .line 1963
    .line 1964
    const/4 v11, 0x1

    .line 1965
    iput-wide v9, v5, LP0/m;->x:J

    .line 1966
    .line 1967
    goto :goto_43

    .line 1968
    :cond_58
    const/4 v11, 0x1

    .line 1969
    goto :goto_43

    .line 1970
    :cond_59
    move-object v5, v0

    .line 1971
    const/16 v2, 0x8

    .line 1972
    .line 1973
    const/4 v3, 0x2

    .line 1974
    const/16 v8, 0x10

    .line 1975
    .line 1976
    const/4 v11, 0x1

    .line 1977
    const/4 v15, 0x4

    .line 1978
    invoke-virtual {v6}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 1979
    .line 1980
    .line 1981
    move-result v0

    .line 1982
    if-nez v0, :cond_5a

    .line 1983
    .line 1984
    invoke-virtual {v6}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    .line 1985
    .line 1986
    .line 1987
    move-result-object v0

    .line 1988
    check-cast v0, LZ/b;

    .line 1989
    .line 1990
    iget-object v0, v0, LZ/b;->k:Ljava/util/ArrayList;

    .line 1991
    .line 1992
    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1993
    .line 1994
    .line 1995
    :cond_5a
    :goto_43
    move-object v0, v5

    .line 1996
    goto/16 :goto_0

    .line 1997
    .line 1998
    :cond_5b
    move-object v5, v0

    .line 1999
    const/4 v0, 0x0

    .line 2000
    iput v0, v5, LP0/m;->q:I

    .line 2001
    .line 2002
    iput v0, v5, LP0/m;->t:I

    .line 2003
    .line 2004
    return-void
.end method

.method public final i(JJ)V
    .locals 3

    .line 1
    iget-object p1, p0, LP0/m;->d:Landroid/util/SparseArray;

    .line 2
    .line 3
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    .line 4
    .line 5
    .line 6
    move-result p2

    .line 7
    const/4 v0, 0x0

    .line 8
    const/4 v1, 0x0

    .line 9
    :goto_0
    if-ge v1, p2, :cond_0

    .line 10
    .line 11
    invoke-virtual {p1, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    check-cast v2, LP0/l;

    .line 16
    .line 17
    invoke-virtual {v2}, LP0/l;->e()V

    .line 18
    .line 19
    .line 20
    add-int/lit8 v1, v1, 0x1

    .line 21
    .line 22
    goto :goto_0

    .line 23
    :cond_0
    iget-object p1, p0, LP0/m;->n:Ljava/util/ArrayDeque;

    .line 24
    .line 25
    invoke-virtual {p1}, Ljava/util/ArrayDeque;->clear()V

    .line 26
    .line 27
    .line 28
    iput v0, p0, LP0/m;->w:I

    .line 29
    .line 30
    iget-object p1, p0, LP0/m;->o:LZ/s;

    .line 31
    .line 32
    invoke-virtual {p1, v0}, LZ/s;->i(I)V

    .line 33
    .line 34
    .line 35
    iput-wide p3, p0, LP0/m;->x:J

    .line 36
    .line 37
    iget-object p1, p0, LP0/m;->m:Ljava/util/ArrayDeque;

    .line 38
    .line 39
    invoke-virtual {p1}, Ljava/util/ArrayDeque;->clear()V

    .line 40
    .line 41
    .line 42
    iput v0, p0, LP0/m;->q:I

    .line 43
    .line 44
    iput v0, p0, LP0/m;->t:I

    .line 45
    .line 46
    return-void
.end method

.method public final l(Lv0/o;)Z
    .locals 3

    .line 1
    const/4 v0, 0x1

    .line 2
    const/4 v1, 0x0

    .line 3
    invoke-static {p1, v0, v1}, LP0/s;->i(Lv0/o;ZZ)Lv0/D;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    if-eqz p1, :cond_0

    .line 8
    .line 9
    invoke-static {p1}, LG1/G;->o(Ljava/lang/Object;)LG1/Y;

    .line 10
    .line 11
    .line 12
    move-result-object v2

    .line 13
    goto :goto_0

    .line 14
    :cond_0
    sget-object v2, LG1/G;->h:LG1/E;

    .line 15
    .line 16
    sget-object v2, LG1/Y;->k:LG1/Y;

    .line 17
    .line 18
    :goto_0
    iput-object v2, p0, LP0/m;->p:LG1/Y;

    .line 19
    .line 20
    if-nez p1, :cond_1

    .line 21
    .line 22
    goto :goto_1

    .line 23
    :cond_1
    const/4 v0, 0x0

    .line 24
    :goto_1
    return v0
.end method

.method public final m()Ljava/util/List;
    .locals 1

    .line 1
    iget-object v0, p0, LP0/m;->p:LG1/Y;

    .line 2
    .line 3
    return-object v0
.end method
