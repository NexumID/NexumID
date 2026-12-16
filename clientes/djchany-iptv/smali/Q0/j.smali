.class public final LQ0/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lb1/B;


# instance fields
.field public final synthetic g:I

.field public h:I

.field public final i:Ljava/lang/Object;

.field public final j:Ljava/lang/Object;

.field public final k:Ljava/lang/Cloneable;

.field public l:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lb1/D;I)V
    .locals 2

    const/4 v0, 0x2

    iput v0, p0, LQ0/j;->g:I

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LQ0/j;->l:Ljava/lang/Object;

    .line 63
    new-instance p1, LT0/f;

    const/4 v0, 0x5

    new-array v1, v0, [B

    .line 64
    invoke-direct {p1, v1, v0}, LT0/f;-><init>([BI)V

    .line 65
    iput-object p1, p0, LQ0/j;->i:Ljava/lang/Object;

    .line 66
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, LQ0/j;->j:Ljava/lang/Object;

    .line 67
    new-instance p1, Landroid/util/SparseIntArray;

    invoke-direct {p1}, Landroid/util/SparseIntArray;-><init>()V

    iput-object p1, p0, LQ0/j;->k:Ljava/lang/Cloneable;

    .line 68
    iput p2, p0, LQ0/j;->h:I

    return-void
.end method

.method public constructor <init>(Lh1/x;)V
    .locals 1

    const/4 v0, 0x3

    iput v0, p0, LQ0/j;->g:I

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput v0, p0, LQ0/j;->h:I

    .line 3
    iput-object p1, p0, LQ0/j;->i:Ljava/lang/Object;

    .line 4
    new-instance p1, LD0/c;

    invoke-direct {p1}, LD0/c;-><init>()V

    iput-object p1, p0, LQ0/j;->j:Ljava/lang/Object;

    .line 5
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, LQ0/j;->k:Ljava/lang/Cloneable;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 19

    move-object/from16 v0, p0

    const/4 v1, 0x1

    iput v1, v0, LQ0/j;->g:I

    .line 6
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 7
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v1

    iput v1, v0, LQ0/j;->h:I

    .line 8
    invoke-static {}, LY/l;->e()V

    const v2, 0x8b31

    move-object/from16 v3, p1

    .line 9
    invoke-static {v1, v2, v3}, LQ0/j;->a(IILjava/lang/String;)V

    const v2, 0x8b30

    move-object/from16 v3, p2

    .line 10
    invoke-static {v1, v2, v3}, LQ0/j;->a(IILjava/lang/String;)V

    .line 11
    invoke-static {v1}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    const/4 v2, 0x0

    .line 12
    filled-new-array {v2}, [I

    move-result-object v3

    const v4, 0x8b82

    .line 13
    invoke-static {v1, v4, v3, v2}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 14
    aget v3, v3, v2

    const/4 v4, 0x1

    if-ne v3, v4, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Unable to link shader program: \n"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 15
    invoke-static {v1}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 16
    invoke-static {v5, v3}, LY/l;->f(Ljava/lang/String;Z)V

    .line 17
    invoke-static {v1}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 18
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, v0, LQ0/j;->k:Ljava/lang/Cloneable;

    .line 19
    new-array v3, v4, [I

    const v5, 0x8b89

    .line 20
    invoke-static {v1, v5, v3, v2}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 21
    aget v1, v3, v2

    new-array v1, v1, [LB2/a;

    iput-object v1, v0, LQ0/j;->i:Ljava/lang/Object;

    const/4 v1, 0x0

    .line 22
    :goto_1
    aget v5, v3, v2

    if-ge v1, v5, :cond_3

    .line 23
    iget v15, v0, LQ0/j;->h:I

    .line 24
    new-array v5, v4, [I

    const v6, 0x8b8a

    .line 25
    invoke-static {v15, v6, v5, v2}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 26
    aget v14, v5, v2

    new-array v13, v14, [B

    .line 27
    new-array v8, v4, [I

    new-array v10, v4, [I

    new-array v12, v4, [I

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    move v5, v15

    move v6, v1

    move v7, v14

    move-object/from16 p1, v13

    move/from16 v13, v16

    move v4, v14

    move-object/from16 v14, p1

    move/from16 v18, v15

    move/from16 v15, v17

    invoke-static/range {v5 .. v15}, Landroid/opengl/GLES20;->glGetActiveAttrib(III[II[II[II[BI)V

    .line 28
    new-instance v5, Ljava/lang/String;

    const/4 v14, 0x0

    :goto_2
    if-ge v14, v4, :cond_2

    move-object/from16 v6, p1

    .line 29
    aget-byte v7, v6, v14

    if-nez v7, :cond_1

    goto :goto_3

    :cond_1
    add-int/lit8 v14, v14, 0x1

    move-object/from16 p1, v6

    goto :goto_2

    :cond_2
    move-object/from16 v6, p1

    move v14, v4

    .line 30
    :goto_3
    invoke-direct {v5, v6, v2, v14}, Ljava/lang/String;-><init>([BII)V

    move/from16 v4, v18

    .line 31
    invoke-static {v4, v5}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    .line 32
    new-instance v4, LB2/a;

    const/16 v6, 0x15

    .line 33
    invoke-direct {v4, v6}, LB2/a;-><init>(I)V

    .line 34
    iget-object v6, v0, LQ0/j;->i:Ljava/lang/Object;

    check-cast v6, [LB2/a;

    aput-object v4, v6, v1

    .line 35
    iget-object v6, v0, LQ0/j;->k:Ljava/lang/Cloneable;

    check-cast v6, Ljava/util/HashMap;

    invoke-virtual {v6, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    const/4 v4, 0x1

    goto :goto_1

    .line 36
    :cond_3
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, v0, LQ0/j;->l:Ljava/lang/Object;

    const/4 v1, 0x1

    .line 37
    new-array v3, v1, [I

    .line 38
    iget v1, v0, LQ0/j;->h:I

    const v4, 0x8b86

    invoke-static {v1, v4, v3, v2}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 39
    aget v1, v3, v2

    new-array v1, v1, [LB2/a;

    iput-object v1, v0, LQ0/j;->j:Ljava/lang/Object;

    const/4 v1, 0x0

    .line 40
    :goto_4
    aget v4, v3, v2

    if-ge v1, v4, :cond_6

    .line 41
    iget v15, v0, LQ0/j;->h:I

    const/4 v14, 0x1

    .line 42
    new-array v4, v14, [I

    const v5, 0x8b87

    .line 43
    invoke-static {v15, v5, v4, v2}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 44
    new-array v11, v14, [I

    .line 45
    aget v13, v4, v2

    new-array v12, v13, [B

    .line 46
    new-array v7, v14, [I

    new-array v9, v14, [I

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    move v4, v15

    move v5, v1

    move v6, v13

    move-object/from16 p1, v12

    move/from16 v12, v16

    move v2, v13

    move-object/from16 v13, p1

    const/16 v16, 0x1

    move/from16 v14, v17

    invoke-static/range {v4 .. v14}, Landroid/opengl/GLES20;->glGetActiveUniform(III[II[II[II[BI)V

    .line 47
    new-instance v4, Ljava/lang/String;

    const/4 v13, 0x0

    :goto_5
    if-ge v13, v2, :cond_5

    move-object/from16 v5, p1

    .line 48
    aget-byte v6, v5, v13

    if-nez v6, :cond_4

    :goto_6
    const/4 v2, 0x0

    goto :goto_7

    :cond_4
    add-int/lit8 v13, v13, 0x1

    move-object/from16 p1, v5

    goto :goto_5

    :cond_5
    move-object/from16 v5, p1

    move v13, v2

    goto :goto_6

    .line 49
    :goto_7
    invoke-direct {v4, v5, v2, v13}, Ljava/lang/String;-><init>([BII)V

    .line 50
    invoke-static {v15, v4}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    .line 51
    new-instance v5, LB2/a;

    const/16 v6, 0x16

    .line 52
    invoke-direct {v5, v6}, LB2/a;-><init>(I)V

    .line 53
    iget-object v6, v0, LQ0/j;->j:Ljava/lang/Object;

    check-cast v6, [LB2/a;

    aput-object v5, v6, v1

    .line 54
    iget-object v6, v0, LQ0/j;->l:Ljava/lang/Object;

    check-cast v6, Ljava/util/HashMap;

    invoke-virtual {v6, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 55
    :cond_6
    invoke-static {}, LY/l;->e()V

    return-void
.end method

.method public constructor <init>(Lv0/x;Lh/M;[B[LB1/k;I)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, LQ0/j;->g:I

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    iput-object p1, p0, LQ0/j;->i:Ljava/lang/Object;

    .line 58
    iput-object p2, p0, LQ0/j;->j:Ljava/lang/Object;

    .line 59
    iput-object p3, p0, LQ0/j;->k:Ljava/lang/Cloneable;

    .line 60
    iput-object p4, p0, LQ0/j;->l:Ljava/lang/Object;

    .line 61
    iput p5, p0, LQ0/j;->h:I

    return-void
.end method

.method public static a(IILjava/lang/String;)V
    .locals 3

    .line 1
    invoke-static {p1}, Landroid/opengl/GLES20;->glCreateShader(I)I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    invoke-static {p1, p2}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    .line 6
    .line 7
    .line 8
    invoke-static {p1}, Landroid/opengl/GLES20;->glCompileShader(I)V

    .line 9
    .line 10
    .line 11
    const/4 v0, 0x0

    .line 12
    filled-new-array {v0}, [I

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    const v2, 0x8b81

    .line 17
    .line 18
    .line 19
    invoke-static {p1, v2, v1, v0}, Landroid/opengl/GLES20;->glGetShaderiv(II[II)V

    .line 20
    .line 21
    .line 22
    aget v1, v1, v0

    .line 23
    .line 24
    const/4 v2, 0x1

    .line 25
    if-ne v1, v2, :cond_0

    .line 26
    .line 27
    const/4 v0, 0x1

    .line 28
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    .line 29
    .line 30
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 31
    .line 32
    .line 33
    invoke-static {p1}, Landroid/opengl/GLES20;->glGetShaderInfoLog(I)Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    const-string v2, ", source: \n"

    .line 41
    .line 42
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 43
    .line 44
    .line 45
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object p2

    .line 52
    invoke-static {p2, v0}, LY/l;->f(Ljava/lang/String;Z)V

    .line 53
    .line 54
    .line 55
    invoke-static {p0, p1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 56
    .line 57
    .line 58
    invoke-static {p1}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 59
    .line 60
    .line 61
    invoke-static {}, LY/l;->e()V

    .line 62
    .line 63
    .line 64
    return-void
.end method


# virtual methods
.method public b(Landroid/view/View;IZ)V
    .locals 2

    .line 1
    iget-object v0, p0, LQ0/j;->i:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lh1/x;

    .line 4
    .line 5
    iget-object v0, v0, Lh1/x;->a:Landroidx/recyclerview/widget/RecyclerView;

    .line 6
    .line 7
    if-gez p2, :cond_0

    .line 8
    .line 9
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    .line 10
    .line 11
    .line 12
    move-result p2

    .line 13
    goto :goto_0

    .line 14
    :cond_0
    invoke-virtual {p0, p2}, LQ0/j;->j(I)I

    .line 15
    .line 16
    .line 17
    move-result p2

    .line 18
    :goto_0
    iget-object v1, p0, LQ0/j;->j:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast v1, LD0/c;

    .line 21
    .line 22
    invoke-virtual {v1, p2, p3}, LD0/c;->u(IZ)V

    .line 23
    .line 24
    .line 25
    if-eqz p3, :cond_1

    .line 26
    .line 27
    invoke-virtual {p0, p1}, LQ0/j;->m(Landroid/view/View;)V

    .line 28
    .line 29
    .line 30
    :cond_1
    invoke-virtual {v0, p1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 31
    .line 32
    .line 33
    invoke-static {p1}, Landroidx/recyclerview/widget/RecyclerView;->H(Landroid/view/View;)Lh1/U;

    .line 34
    .line 35
    .line 36
    return-void
.end method

.method public c(LY/q;)V
    .locals 35

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    invoke-virtual/range {p1 .. p1}, LY/q;->u()I

    .line 6
    .line 7
    .line 8
    move-result v2

    .line 9
    const/4 v3, 0x2

    .line 10
    if-eq v2, v3, :cond_0

    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    iget-object v2, v0, LQ0/j;->l:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast v2, Lb1/D;

    .line 16
    .line 17
    iget v4, v2, Lb1/D;->a:I

    .line 18
    .line 19
    const/4 v5, 0x1

    .line 20
    const/4 v6, 0x0

    .line 21
    iget-object v7, v2, Lb1/D;->c:Ljava/util/List;

    .line 22
    .line 23
    if-eq v4, v5, :cond_2

    .line 24
    .line 25
    if-eq v4, v3, :cond_2

    .line 26
    .line 27
    iget v4, v2, Lb1/D;->n:I

    .line 28
    .line 29
    if-ne v4, v5, :cond_1

    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_1
    new-instance v4, LY/v;

    .line 33
    .line 34
    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v8

    .line 38
    check-cast v8, LY/v;

    .line 39
    .line 40
    invoke-virtual {v8}, LY/v;->d()J

    .line 41
    .line 42
    .line 43
    move-result-wide v8

    .line 44
    invoke-direct {v4, v8, v9}, LY/v;-><init>(J)V

    .line 45
    .line 46
    .line 47
    invoke-interface {v7, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 48
    .line 49
    .line 50
    goto :goto_1

    .line 51
    :cond_2
    :goto_0
    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    move-result-object v4

    .line 55
    check-cast v4, LY/v;

    .line 56
    .line 57
    :goto_1
    invoke-virtual/range {p1 .. p1}, LY/q;->u()I

    .line 58
    .line 59
    .line 60
    move-result v7

    .line 61
    and-int/lit16 v7, v7, 0x80

    .line 62
    .line 63
    if-nez v7, :cond_3

    .line 64
    .line 65
    return-void

    .line 66
    :cond_3
    invoke-virtual {v1, v5}, LY/q;->H(I)V

    .line 67
    .line 68
    .line 69
    invoke-virtual/range {p1 .. p1}, LY/q;->A()I

    .line 70
    .line 71
    .line 72
    move-result v7

    .line 73
    const/4 v8, 0x3

    .line 74
    invoke-virtual {v1, v8}, LY/q;->H(I)V

    .line 75
    .line 76
    .line 77
    iget-object v9, v0, LQ0/j;->i:Ljava/lang/Object;

    .line 78
    .line 79
    check-cast v9, LT0/f;

    .line 80
    .line 81
    iget-object v10, v9, LT0/f;->b:[B

    .line 82
    .line 83
    invoke-virtual {v1, v10, v6, v3}, LY/q;->f([BII)V

    .line 84
    .line 85
    .line 86
    invoke-virtual {v9, v6}, LT0/f;->r(I)V

    .line 87
    .line 88
    .line 89
    invoke-virtual {v9, v8}, LT0/f;->u(I)V

    .line 90
    .line 91
    .line 92
    const/16 v10, 0xd

    .line 93
    .line 94
    invoke-virtual {v9, v10}, LT0/f;->i(I)I

    .line 95
    .line 96
    .line 97
    move-result v11

    .line 98
    iput v11, v2, Lb1/D;->t:I

    .line 99
    .line 100
    iget-object v11, v9, LT0/f;->b:[B

    .line 101
    .line 102
    invoke-virtual {v1, v11, v6, v3}, LY/q;->f([BII)V

    .line 103
    .line 104
    .line 105
    invoke-virtual {v9, v6}, LT0/f;->r(I)V

    .line 106
    .line 107
    .line 108
    const/4 v11, 0x4

    .line 109
    invoke-virtual {v9, v11}, LT0/f;->u(I)V

    .line 110
    .line 111
    .line 112
    const/16 v12, 0xc

    .line 113
    .line 114
    invoke-virtual {v9, v12}, LT0/f;->i(I)I

    .line 115
    .line 116
    .line 117
    move-result v13

    .line 118
    invoke-virtual {v1, v13}, LY/q;->H(I)V

    .line 119
    .line 120
    .line 121
    iget-object v13, v2, Lb1/D;->f:LB/l;

    .line 122
    .line 123
    iget v14, v2, Lb1/D;->a:I

    .line 124
    .line 125
    const/16 v15, 0x2000

    .line 126
    .line 127
    const/16 v5, 0x15

    .line 128
    .line 129
    if-ne v14, v3, :cond_4

    .line 130
    .line 131
    iget-object v3, v2, Lb1/D;->r:Lb1/G;

    .line 132
    .line 133
    if-nez v3, :cond_4

    .line 134
    .line 135
    new-instance v3, LY/p;

    .line 136
    .line 137
    sget-object v21, LY/x;->f:[B

    .line 138
    .line 139
    const/16 v18, 0x0

    .line 140
    .line 141
    const/16 v19, 0x0

    .line 142
    .line 143
    const/16 v17, 0x15

    .line 144
    .line 145
    const/16 v20, 0x0

    .line 146
    .line 147
    move-object/from16 v16, v3

    .line 148
    .line 149
    invoke-direct/range {v16 .. v21}, LY/p;-><init>(ILjava/lang/String;ILjava/util/ArrayList;[B)V

    .line 150
    .line 151
    .line 152
    invoke-virtual {v13, v5, v3}, LB/l;->i(ILY/p;)Lb1/G;

    .line 153
    .line 154
    .line 155
    move-result-object v3

    .line 156
    iput-object v3, v2, Lb1/D;->r:Lb1/G;

    .line 157
    .line 158
    if-eqz v3, :cond_4

    .line 159
    .line 160
    iget-object v12, v2, Lb1/D;->m:Lv0/p;

    .line 161
    .line 162
    new-instance v11, Lb1/F;

    .line 163
    .line 164
    invoke-direct {v11, v7, v5, v15}, Lb1/F;-><init>(III)V

    .line 165
    .line 166
    .line 167
    invoke-interface {v3, v4, v12, v11}, Lb1/G;->g(LY/v;Lv0/p;Lb1/F;)V

    .line 168
    .line 169
    .line 170
    :cond_4
    iget-object v3, v0, LQ0/j;->j:Ljava/lang/Object;

    .line 171
    .line 172
    check-cast v3, Landroid/util/SparseArray;

    .line 173
    .line 174
    invoke-virtual {v3}, Landroid/util/SparseArray;->clear()V

    .line 175
    .line 176
    .line 177
    iget-object v11, v0, LQ0/j;->k:Ljava/lang/Cloneable;

    .line 178
    .line 179
    check-cast v11, Landroid/util/SparseIntArray;

    .line 180
    .line 181
    invoke-virtual {v11}, Landroid/util/SparseIntArray;->clear()V

    .line 182
    .line 183
    .line 184
    invoke-virtual/range {p1 .. p1}, LY/q;->a()I

    .line 185
    .line 186
    .line 187
    move-result v12

    .line 188
    :goto_2
    iget-object v15, v2, Lb1/D;->i:Landroid/util/SparseBooleanArray;

    .line 189
    .line 190
    if-lez v12, :cond_1d

    .line 191
    .line 192
    iget-object v5, v9, LT0/f;->b:[B

    .line 193
    .line 194
    const/4 v10, 0x5

    .line 195
    invoke-virtual {v1, v5, v6, v10}, LY/q;->f([BII)V

    .line 196
    .line 197
    .line 198
    invoke-virtual {v9, v6}, LT0/f;->r(I)V

    .line 199
    .line 200
    .line 201
    const/16 v5, 0x8

    .line 202
    .line 203
    invoke-virtual {v9, v5}, LT0/f;->i(I)I

    .line 204
    .line 205
    .line 206
    move-result v5

    .line 207
    invoke-virtual {v9, v8}, LT0/f;->u(I)V

    .line 208
    .line 209
    .line 210
    const/16 v6, 0xd

    .line 211
    .line 212
    invoke-virtual {v9, v6}, LT0/f;->i(I)I

    .line 213
    .line 214
    .line 215
    move-result v8

    .line 216
    const/4 v6, 0x4

    .line 217
    invoke-virtual {v9, v6}, LT0/f;->u(I)V

    .line 218
    .line 219
    .line 220
    const/16 v6, 0xc

    .line 221
    .line 222
    invoke-virtual {v9, v6}, LT0/f;->i(I)I

    .line 223
    .line 224
    .line 225
    move-result v16

    .line 226
    iget v6, v1, LY/q;->b:I

    .line 227
    .line 228
    add-int v10, v6, v16

    .line 229
    .line 230
    const/16 v22, 0x0

    .line 231
    .line 232
    const/16 v23, -0x1

    .line 233
    .line 234
    move-object/from16 v26, v22

    .line 235
    .line 236
    move-object/from16 v28, v26

    .line 237
    .line 238
    const/16 v27, 0x0

    .line 239
    .line 240
    move-object/from16 v22, v9

    .line 241
    .line 242
    :goto_3
    iget v9, v1, LY/q;->b:I

    .line 243
    .line 244
    if-ge v9, v10, :cond_5

    .line 245
    .line 246
    invoke-virtual/range {p1 .. p1}, LY/q;->u()I

    .line 247
    .line 248
    .line 249
    move-result v9

    .line 250
    invoke-virtual/range {p1 .. p1}, LY/q;->u()I

    .line 251
    .line 252
    .line 253
    move-result v24

    .line 254
    iget v0, v1, LY/q;->b:I

    .line 255
    .line 256
    add-int v0, v0, v24

    .line 257
    .line 258
    if-le v0, v10, :cond_6

    .line 259
    .line 260
    :cond_5
    move-object/from16 v17, v3

    .line 261
    .line 262
    move-object/from16 v30, v4

    .line 263
    .line 264
    move/from16 v31, v7

    .line 265
    .line 266
    move/from16 v32, v8

    .line 267
    .line 268
    const/4 v7, 0x4

    .line 269
    goto/16 :goto_9

    .line 270
    .line 271
    :cond_6
    const/16 v24, 0xac

    .line 272
    .line 273
    const/16 v25, 0x87

    .line 274
    .line 275
    const/16 v29, 0x81

    .line 276
    .line 277
    move-object/from16 v30, v4

    .line 278
    .line 279
    const/4 v4, 0x5

    .line 280
    if-ne v9, v4, :cond_b

    .line 281
    .line 282
    invoke-virtual/range {p1 .. p1}, LY/q;->w()J

    .line 283
    .line 284
    .line 285
    move-result-wide v31

    .line 286
    const-wide/32 v33, 0x41432d33

    .line 287
    .line 288
    .line 289
    cmp-long v4, v31, v33

    .line 290
    .line 291
    if-nez v4, :cond_7

    .line 292
    .line 293
    const/16 v23, 0x81

    .line 294
    .line 295
    goto :goto_5

    .line 296
    :cond_7
    const-wide/32 v33, 0x45414333

    .line 297
    .line 298
    .line 299
    cmp-long v4, v31, v33

    .line 300
    .line 301
    if-nez v4, :cond_8

    .line 302
    .line 303
    const/16 v23, 0x87

    .line 304
    .line 305
    goto :goto_5

    .line 306
    :cond_8
    const-wide/32 v33, 0x41432d34

    .line 307
    .line 308
    .line 309
    cmp-long v4, v31, v33

    .line 310
    .line 311
    if-nez v4, :cond_9

    .line 312
    .line 313
    :goto_4
    const/16 v23, 0xac

    .line 314
    .line 315
    goto :goto_5

    .line 316
    :cond_9
    const-wide/32 v24, 0x48455643

    .line 317
    .line 318
    .line 319
    cmp-long v4, v31, v24

    .line 320
    .line 321
    if-nez v4, :cond_a

    .line 322
    .line 323
    const/16 v23, 0x24

    .line 324
    .line 325
    :cond_a
    :goto_5
    move-object/from16 v17, v3

    .line 326
    .line 327
    :goto_6
    move/from16 v31, v7

    .line 328
    .line 329
    move/from16 v32, v8

    .line 330
    .line 331
    const/4 v7, 0x4

    .line 332
    goto/16 :goto_8

    .line 333
    .line 334
    :cond_b
    const/16 v4, 0x6a

    .line 335
    .line 336
    if-ne v9, v4, :cond_c

    .line 337
    .line 338
    move-object/from16 v17, v3

    .line 339
    .line 340
    move/from16 v31, v7

    .line 341
    .line 342
    move/from16 v32, v8

    .line 343
    .line 344
    const/4 v7, 0x4

    .line 345
    const/16 v23, 0x81

    .line 346
    .line 347
    goto/16 :goto_8

    .line 348
    .line 349
    :cond_c
    const/16 v4, 0x7a

    .line 350
    .line 351
    if-ne v9, v4, :cond_d

    .line 352
    .line 353
    move-object/from16 v17, v3

    .line 354
    .line 355
    move/from16 v31, v7

    .line 356
    .line 357
    move/from16 v32, v8

    .line 358
    .line 359
    const/4 v7, 0x4

    .line 360
    const/16 v23, 0x87

    .line 361
    .line 362
    goto/16 :goto_8

    .line 363
    .line 364
    :cond_d
    const/16 v4, 0x7f

    .line 365
    .line 366
    if-ne v9, v4, :cond_10

    .line 367
    .line 368
    invoke-virtual/range {p1 .. p1}, LY/q;->u()I

    .line 369
    .line 370
    .line 371
    move-result v4

    .line 372
    const/16 v9, 0x15

    .line 373
    .line 374
    if-ne v4, v9, :cond_e

    .line 375
    .line 376
    goto :goto_4

    .line 377
    :cond_e
    const/16 v9, 0xe

    .line 378
    .line 379
    if-ne v4, v9, :cond_f

    .line 380
    .line 381
    const/16 v23, 0x88

    .line 382
    .line 383
    goto :goto_5

    .line 384
    :cond_f
    const/16 v9, 0x21

    .line 385
    .line 386
    if-ne v4, v9, :cond_a

    .line 387
    .line 388
    const/16 v23, 0x8b

    .line 389
    .line 390
    goto :goto_5

    .line 391
    :cond_10
    const/16 v4, 0x7b

    .line 392
    .line 393
    if-ne v9, v4, :cond_11

    .line 394
    .line 395
    const/16 v4, 0x8a

    .line 396
    .line 397
    move-object/from16 v17, v3

    .line 398
    .line 399
    move/from16 v31, v7

    .line 400
    .line 401
    move/from16 v32, v8

    .line 402
    .line 403
    const/4 v7, 0x4

    .line 404
    const/16 v23, 0x8a

    .line 405
    .line 406
    goto/16 :goto_8

    .line 407
    .line 408
    :cond_11
    const/16 v4, 0xa

    .line 409
    .line 410
    if-ne v9, v4, :cond_12

    .line 411
    .line 412
    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 413
    .line 414
    const/4 v9, 0x3

    .line 415
    invoke-virtual {v1, v9, v4}, LY/q;->s(ILjava/nio/charset/Charset;)Ljava/lang/String;

    .line 416
    .line 417
    .line 418
    move-result-object v4

    .line 419
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 420
    .line 421
    .line 422
    move-result-object v4

    .line 423
    invoke-virtual/range {p1 .. p1}, LY/q;->u()I

    .line 424
    .line 425
    .line 426
    move-result v27

    .line 427
    move-object/from16 v17, v3

    .line 428
    .line 429
    move-object/from16 v26, v4

    .line 430
    .line 431
    goto :goto_6

    .line 432
    :cond_12
    const/16 v4, 0x59

    .line 433
    .line 434
    if-ne v9, v4, :cond_14

    .line 435
    .line 436
    new-instance v9, Ljava/util/ArrayList;

    .line 437
    .line 438
    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 439
    .line 440
    .line 441
    :goto_7
    iget v4, v1, LY/q;->b:I

    .line 442
    .line 443
    if-ge v4, v0, :cond_13

    .line 444
    .line 445
    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 446
    .line 447
    move/from16 v31, v7

    .line 448
    .line 449
    const/4 v7, 0x3

    .line 450
    invoke-virtual {v1, v7, v4}, LY/q;->s(ILjava/nio/charset/Charset;)Ljava/lang/String;

    .line 451
    .line 452
    .line 453
    move-result-object v4

    .line 454
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 455
    .line 456
    .line 457
    move-result-object v4

    .line 458
    invoke-virtual/range {p1 .. p1}, LY/q;->u()I

    .line 459
    .line 460
    .line 461
    move-object/from16 v17, v3

    .line 462
    .line 463
    const/4 v7, 0x4

    .line 464
    new-array v3, v7, [B

    .line 465
    .line 466
    move/from16 v32, v8

    .line 467
    .line 468
    const/4 v8, 0x0

    .line 469
    invoke-virtual {v1, v3, v8, v7}, LY/q;->f([BII)V

    .line 470
    .line 471
    .line 472
    new-instance v8, Lb1/E;

    .line 473
    .line 474
    invoke-direct {v8, v4, v3}, Lb1/E;-><init>(Ljava/lang/String;[B)V

    .line 475
    .line 476
    .line 477
    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 478
    .line 479
    .line 480
    move-object/from16 v3, v17

    .line 481
    .line 482
    move/from16 v7, v31

    .line 483
    .line 484
    move/from16 v8, v32

    .line 485
    .line 486
    goto :goto_7

    .line 487
    :cond_13
    move-object/from16 v17, v3

    .line 488
    .line 489
    move/from16 v31, v7

    .line 490
    .line 491
    move/from16 v32, v8

    .line 492
    .line 493
    const/4 v7, 0x4

    .line 494
    move-object/from16 v28, v9

    .line 495
    .line 496
    const/16 v23, 0x59

    .line 497
    .line 498
    goto :goto_8

    .line 499
    :cond_14
    move-object/from16 v17, v3

    .line 500
    .line 501
    move/from16 v31, v7

    .line 502
    .line 503
    move/from16 v32, v8

    .line 504
    .line 505
    const/4 v7, 0x4

    .line 506
    const/16 v3, 0x6f

    .line 507
    .line 508
    if-ne v9, v3, :cond_15

    .line 509
    .line 510
    const/16 v3, 0x101

    .line 511
    .line 512
    const/16 v23, 0x101

    .line 513
    .line 514
    :cond_15
    :goto_8
    iget v3, v1, LY/q;->b:I

    .line 515
    .line 516
    sub-int/2addr v0, v3

    .line 517
    invoke-virtual {v1, v0}, LY/q;->H(I)V

    .line 518
    .line 519
    .line 520
    move-object/from16 v0, p0

    .line 521
    .line 522
    move-object/from16 v3, v17

    .line 523
    .line 524
    move-object/from16 v4, v30

    .line 525
    .line 526
    move/from16 v7, v31

    .line 527
    .line 528
    move/from16 v8, v32

    .line 529
    .line 530
    goto/16 :goto_3

    .line 531
    .line 532
    :goto_9
    invoke-virtual {v1, v10}, LY/q;->G(I)V

    .line 533
    .line 534
    .line 535
    new-instance v0, LY/p;

    .line 536
    .line 537
    iget-object v3, v1, LY/q;->a:[B

    .line 538
    .line 539
    invoke-static {v3, v6, v10}, Ljava/util/Arrays;->copyOfRange([BII)[B

    .line 540
    .line 541
    .line 542
    move-result-object v29

    .line 543
    move-object/from16 v24, v0

    .line 544
    .line 545
    move/from16 v25, v23

    .line 546
    .line 547
    invoke-direct/range {v24 .. v29}, LY/p;-><init>(ILjava/lang/String;ILjava/util/ArrayList;[B)V

    .line 548
    .line 549
    .line 550
    const/4 v3, 0x6

    .line 551
    if-eq v5, v3, :cond_16

    .line 552
    .line 553
    const/4 v3, 0x5

    .line 554
    if-ne v5, v3, :cond_17

    .line 555
    .line 556
    :cond_16
    move/from16 v5, v23

    .line 557
    .line 558
    :cond_17
    add-int/lit8 v16, v16, 0x5

    .line 559
    .line 560
    sub-int v12, v12, v16

    .line 561
    .line 562
    const/4 v3, 0x2

    .line 563
    if-ne v14, v3, :cond_18

    .line 564
    .line 565
    move v4, v5

    .line 566
    goto :goto_a

    .line 567
    :cond_18
    move/from16 v4, v32

    .line 568
    .line 569
    :goto_a
    invoke-virtual {v15, v4}, Landroid/util/SparseBooleanArray;->get(I)Z

    .line 570
    .line 571
    .line 572
    move-result v6

    .line 573
    if-eqz v6, :cond_19

    .line 574
    .line 575
    move-object/from16 v3, v17

    .line 576
    .line 577
    const/16 v6, 0x15

    .line 578
    .line 579
    goto :goto_d

    .line 580
    :cond_19
    const/16 v6, 0x15

    .line 581
    .line 582
    if-ne v14, v3, :cond_1a

    .line 583
    .line 584
    if-ne v5, v6, :cond_1a

    .line 585
    .line 586
    iget-object v0, v2, Lb1/D;->r:Lb1/G;

    .line 587
    .line 588
    goto :goto_b

    .line 589
    :cond_1a
    invoke-virtual {v13, v5, v0}, LB/l;->i(ILY/p;)Lb1/G;

    .line 590
    .line 591
    .line 592
    move-result-object v0

    .line 593
    :goto_b
    if-ne v14, v3, :cond_1c

    .line 594
    .line 595
    const/16 v3, 0x2000

    .line 596
    .line 597
    invoke-virtual {v11, v4, v3}, Landroid/util/SparseIntArray;->get(II)I

    .line 598
    .line 599
    .line 600
    move-result v5

    .line 601
    move/from16 v3, v32

    .line 602
    .line 603
    if-ge v3, v5, :cond_1b

    .line 604
    .line 605
    goto :goto_c

    .line 606
    :cond_1b
    move-object/from16 v3, v17

    .line 607
    .line 608
    goto :goto_d

    .line 609
    :cond_1c
    move/from16 v3, v32

    .line 610
    .line 611
    :goto_c
    invoke-virtual {v11, v4, v3}, Landroid/util/SparseIntArray;->put(II)V

    .line 612
    .line 613
    .line 614
    move-object/from16 v3, v17

    .line 615
    .line 616
    invoke-virtual {v3, v4, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 617
    .line 618
    .line 619
    :goto_d
    move-object/from16 v0, p0

    .line 620
    .line 621
    move-object/from16 v9, v22

    .line 622
    .line 623
    move-object/from16 v4, v30

    .line 624
    .line 625
    move/from16 v7, v31

    .line 626
    .line 627
    const/16 v5, 0x15

    .line 628
    .line 629
    const/4 v6, 0x0

    .line 630
    const/4 v8, 0x3

    .line 631
    const/16 v10, 0xd

    .line 632
    .line 633
    goto/16 :goto_2

    .line 634
    .line 635
    :cond_1d
    move-object/from16 v30, v4

    .line 636
    .line 637
    move/from16 v31, v7

    .line 638
    .line 639
    invoke-virtual {v11}, Landroid/util/SparseIntArray;->size()I

    .line 640
    .line 641
    .line 642
    move-result v0

    .line 643
    const/4 v8, 0x0

    .line 644
    :goto_e
    iget-object v1, v2, Lb1/D;->h:Landroid/util/SparseArray;

    .line 645
    .line 646
    if-ge v8, v0, :cond_20

    .line 647
    .line 648
    invoke-virtual {v11, v8}, Landroid/util/SparseIntArray;->keyAt(I)I

    .line 649
    .line 650
    .line 651
    move-result v4

    .line 652
    invoke-virtual {v11, v8}, Landroid/util/SparseIntArray;->valueAt(I)I

    .line 653
    .line 654
    .line 655
    move-result v5

    .line 656
    const/4 v6, 0x1

    .line 657
    invoke-virtual {v15, v4, v6}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 658
    .line 659
    .line 660
    iget-object v7, v2, Lb1/D;->j:Landroid/util/SparseBooleanArray;

    .line 661
    .line 662
    invoke-virtual {v7, v5, v6}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 663
    .line 664
    .line 665
    invoke-virtual {v3, v8}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 666
    .line 667
    .line 668
    move-result-object v6

    .line 669
    check-cast v6, Lb1/G;

    .line 670
    .line 671
    if-eqz v6, :cond_1f

    .line 672
    .line 673
    iget-object v7, v2, Lb1/D;->r:Lb1/G;

    .line 674
    .line 675
    if-eq v6, v7, :cond_1e

    .line 676
    .line 677
    iget-object v7, v2, Lb1/D;->m:Lv0/p;

    .line 678
    .line 679
    new-instance v9, Lb1/F;

    .line 680
    .line 681
    move/from16 v10, v31

    .line 682
    .line 683
    const/16 v12, 0x2000

    .line 684
    .line 685
    invoke-direct {v9, v10, v4, v12}, Lb1/F;-><init>(III)V

    .line 686
    .line 687
    .line 688
    move-object/from16 v4, v30

    .line 689
    .line 690
    invoke-interface {v6, v4, v7, v9}, Lb1/G;->g(LY/v;Lv0/p;Lb1/F;)V

    .line 691
    .line 692
    .line 693
    goto :goto_f

    .line 694
    :cond_1e
    move-object/from16 v4, v30

    .line 695
    .line 696
    move/from16 v10, v31

    .line 697
    .line 698
    const/16 v12, 0x2000

    .line 699
    .line 700
    :goto_f
    invoke-virtual {v1, v5, v6}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 701
    .line 702
    .line 703
    goto :goto_10

    .line 704
    :cond_1f
    move-object/from16 v4, v30

    .line 705
    .line 706
    move/from16 v10, v31

    .line 707
    .line 708
    const/16 v12, 0x2000

    .line 709
    .line 710
    :goto_10
    add-int/lit8 v8, v8, 0x1

    .line 711
    .line 712
    move-object/from16 v30, v4

    .line 713
    .line 714
    move/from16 v31, v10

    .line 715
    .line 716
    goto :goto_e

    .line 717
    :cond_20
    const/4 v5, 0x2

    .line 718
    if-ne v14, v5, :cond_22

    .line 719
    .line 720
    iget-boolean v0, v2, Lb1/D;->o:Z

    .line 721
    .line 722
    if-nez v0, :cond_21

    .line 723
    .line 724
    iget-object v0, v2, Lb1/D;->m:Lv0/p;

    .line 725
    .line 726
    invoke-interface {v0}, Lv0/p;->o()V

    .line 727
    .line 728
    .line 729
    const/4 v0, 0x0

    .line 730
    iput v0, v2, Lb1/D;->n:I

    .line 731
    .line 732
    const/4 v3, 0x1

    .line 733
    iput-boolean v3, v2, Lb1/D;->o:Z

    .line 734
    .line 735
    :cond_21
    move-object/from16 v4, p0

    .line 736
    .line 737
    goto :goto_12

    .line 738
    :cond_22
    move-object/from16 v4, p0

    .line 739
    .line 740
    const/4 v0, 0x0

    .line 741
    const/4 v3, 0x1

    .line 742
    iget v5, v4, LQ0/j;->h:I

    .line 743
    .line 744
    invoke-virtual {v1, v5}, Landroid/util/SparseArray;->remove(I)V

    .line 745
    .line 746
    .line 747
    if-ne v14, v3, :cond_23

    .line 748
    .line 749
    const/4 v6, 0x0

    .line 750
    goto :goto_11

    .line 751
    :cond_23
    iget v0, v2, Lb1/D;->n:I

    .line 752
    .line 753
    add-int/lit8 v6, v0, -0x1

    .line 754
    .line 755
    :goto_11
    iput v6, v2, Lb1/D;->n:I

    .line 756
    .line 757
    if-nez v6, :cond_24

    .line 758
    .line 759
    iget-object v0, v2, Lb1/D;->m:Lv0/p;

    .line 760
    .line 761
    invoke-interface {v0}, Lv0/p;->o()V

    .line 762
    .line 763
    .line 764
    iput-boolean v3, v2, Lb1/D;->o:Z

    .line 765
    .line 766
    :cond_24
    :goto_12
    return-void
.end method

.method public d(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;Z)V
    .locals 3

    .line 1
    iget-object v0, p0, LQ0/j;->i:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lh1/x;

    .line 4
    .line 5
    iget-object v0, v0, Lh1/x;->a:Landroidx/recyclerview/widget/RecyclerView;

    .line 6
    .line 7
    if-gez p2, :cond_0

    .line 8
    .line 9
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    .line 10
    .line 11
    .line 12
    move-result p2

    .line 13
    goto :goto_0

    .line 14
    :cond_0
    invoke-virtual {p0, p2}, LQ0/j;->j(I)I

    .line 15
    .line 16
    .line 17
    move-result p2

    .line 18
    :goto_0
    iget-object v1, p0, LQ0/j;->j:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast v1, LD0/c;

    .line 21
    .line 22
    invoke-virtual {v1, p2, p4}, LD0/c;->u(IZ)V

    .line 23
    .line 24
    .line 25
    if-eqz p4, :cond_1

    .line 26
    .line 27
    invoke-virtual {p0, p1}, LQ0/j;->m(Landroid/view/View;)V

    .line 28
    .line 29
    .line 30
    :cond_1
    invoke-static {p1}, Landroidx/recyclerview/widget/RecyclerView;->H(Landroid/view/View;)Lh1/U;

    .line 31
    .line 32
    .line 33
    move-result-object p4

    .line 34
    if-eqz p4, :cond_5

    .line 35
    .line 36
    invoke-virtual {p4}, Lh1/U;->k()Z

    .line 37
    .line 38
    .line 39
    move-result v1

    .line 40
    if-nez v1, :cond_3

    .line 41
    .line 42
    invoke-virtual {p4}, Lh1/U;->p()Z

    .line 43
    .line 44
    .line 45
    move-result v1

    .line 46
    if-eqz v1, :cond_2

    .line 47
    .line 48
    goto :goto_1

    .line 49
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 50
    .line 51
    new-instance p2, Ljava/lang/StringBuilder;

    .line 52
    .line 53
    const-string p3, "Called attach on a child which is not detached: "

    .line 54
    .line 55
    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    invoke-static {v0, p2}, LE/h;->l(Landroidx/recyclerview/widget/RecyclerView;Ljava/lang/StringBuilder;)Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object p2

    .line 65
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    throw p1

    .line 69
    :cond_3
    :goto_1
    sget-boolean v1, Landroidx/recyclerview/widget/RecyclerView;->F0:Z

    .line 70
    .line 71
    if-eqz v1, :cond_4

    .line 72
    .line 73
    new-instance v1, Ljava/lang/StringBuilder;

    .line 74
    .line 75
    const-string v2, "reAttach "

    .line 76
    .line 77
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 78
    .line 79
    .line 80
    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 81
    .line 82
    .line 83
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object v1

    .line 87
    const-string v2, "RecyclerView"

    .line 88
    .line 89
    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    .line 91
    .line 92
    :cond_4
    iget v1, p4, Lh1/U;->i:I

    .line 93
    .line 94
    and-int/lit16 v1, v1, -0x101

    .line 95
    .line 96
    iput v1, p4, Lh1/U;->i:I

    .line 97
    .line 98
    goto :goto_2

    .line 99
    :cond_5
    sget-boolean p4, Landroidx/recyclerview/widget/RecyclerView;->E0:Z

    .line 100
    .line 101
    if-nez p4, :cond_6

    .line 102
    .line 103
    :goto_2
    invoke-static {v0, p1, p2, p3}, Landroidx/recyclerview/widget/RecyclerView;->a(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 104
    .line 105
    .line 106
    return-void

    .line 107
    :cond_6
    new-instance p3, Ljava/lang/IllegalArgumentException;

    .line 108
    .line 109
    new-instance p4, Ljava/lang/StringBuilder;

    .line 110
    .line 111
    const-string v1, "No ViewHolder found for child: "

    .line 112
    .line 113
    invoke-direct {p4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 114
    .line 115
    .line 116
    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 117
    .line 118
    .line 119
    const-string p1, ", index: "

    .line 120
    .line 121
    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 122
    .line 123
    .line 124
    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 125
    .line 126
    .line 127
    invoke-static {v0, p4}, LE/h;->l(Landroidx/recyclerview/widget/RecyclerView;Ljava/lang/StringBuilder;)Ljava/lang/String;

    .line 128
    .line 129
    .line 130
    move-result-object p1

    .line 131
    invoke-direct {p3, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 132
    .line 133
    .line 134
    throw p3
.end method

.method public e(I)V
    .locals 4

    .line 1
    invoke-virtual {p0, p1}, LQ0/j;->j(I)I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    iget-object v0, p0, LQ0/j;->j:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v0, LD0/c;

    .line 8
    .line 9
    invoke-virtual {v0, p1}, LD0/c;->x(I)Z

    .line 10
    .line 11
    .line 12
    iget-object v0, p0, LQ0/j;->i:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast v0, Lh1/x;

    .line 15
    .line 16
    iget-object v0, v0, Lh1/x;->a:Landroidx/recyclerview/widget/RecyclerView;

    .line 17
    .line 18
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    if-eqz v1, :cond_3

    .line 23
    .line 24
    invoke-static {v1}, Landroidx/recyclerview/widget/RecyclerView;->H(Landroid/view/View;)Lh1/U;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    if-eqz v1, :cond_4

    .line 29
    .line 30
    invoke-virtual {v1}, Lh1/U;->k()Z

    .line 31
    .line 32
    .line 33
    move-result v2

    .line 34
    if-eqz v2, :cond_1

    .line 35
    .line 36
    invoke-virtual {v1}, Lh1/U;->p()Z

    .line 37
    .line 38
    .line 39
    move-result v2

    .line 40
    if-eqz v2, :cond_0

    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 44
    .line 45
    new-instance v2, Ljava/lang/StringBuilder;

    .line 46
    .line 47
    const-string v3, "called detach on an already detached child "

    .line 48
    .line 49
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 53
    .line 54
    .line 55
    invoke-static {v0, v2}, LE/h;->l(Landroidx/recyclerview/widget/RecyclerView;Ljava/lang/StringBuilder;)Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object v0

    .line 59
    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    throw p1

    .line 63
    :cond_1
    :goto_0
    sget-boolean v2, Landroidx/recyclerview/widget/RecyclerView;->F0:Z

    .line 64
    .line 65
    if-eqz v2, :cond_2

    .line 66
    .line 67
    new-instance v2, Ljava/lang/StringBuilder;

    .line 68
    .line 69
    const-string v3, "tmpDetach "

    .line 70
    .line 71
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 72
    .line 73
    .line 74
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 75
    .line 76
    .line 77
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v2

    .line 81
    const-string v3, "RecyclerView"

    .line 82
    .line 83
    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    .line 85
    .line 86
    :cond_2
    const/16 v2, 0x100

    .line 87
    .line 88
    invoke-virtual {v1, v2}, Lh1/U;->a(I)V

    .line 89
    .line 90
    .line 91
    goto :goto_1

    .line 92
    :cond_3
    sget-boolean v1, Landroidx/recyclerview/widget/RecyclerView;->E0:Z

    .line 93
    .line 94
    if-nez v1, :cond_5

    .line 95
    .line 96
    :cond_4
    :goto_1
    invoke-static {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->b(Landroidx/recyclerview/widget/RecyclerView;I)V

    .line 97
    .line 98
    .line 99
    return-void

    .line 100
    :cond_5
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 101
    .line 102
    new-instance v2, Ljava/lang/StringBuilder;

    .line 103
    .line 104
    const-string v3, "No view at offset "

    .line 105
    .line 106
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 107
    .line 108
    .line 109
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 110
    .line 111
    .line 112
    invoke-static {v0, v2}, LE/h;->l(Landroidx/recyclerview/widget/RecyclerView;Ljava/lang/StringBuilder;)Ljava/lang/String;

    .line 113
    .line 114
    .line 115
    move-result-object p1

    .line 116
    invoke-direct {v1, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 117
    .line 118
    .line 119
    throw v1
.end method

.method public f(Ljava/lang/String;)I
    .locals 1

    .line 1
    iget v0, p0, LQ0/j;->h:I

    .line 2
    .line 3
    invoke-static {v0, p1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    invoke-static {p1}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 8
    .line 9
    .line 10
    invoke-static {}, LY/l;->e()V

    .line 11
    .line 12
    .line 13
    return p1
.end method

.method public g(LY/v;Lv0/p;Lb1/F;)V
    .locals 0

    .line 1
    return-void
.end method

.method public h(I)Landroid/view/View;
    .locals 1

    .line 1
    invoke-virtual {p0, p1}, LQ0/j;->j(I)I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    iget-object v0, p0, LQ0/j;->i:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v0, Lh1/x;

    .line 8
    .line 9
    iget-object v0, v0, Lh1/x;->a:Landroidx/recyclerview/widget/RecyclerView;

    .line 10
    .line 11
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    return-object p1
.end method

.method public i()I
    .locals 2

    .line 1
    iget-object v0, p0, LQ0/j;->i:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lh1/x;

    .line 4
    .line 5
    iget-object v0, v0, Lh1/x;->a:Landroidx/recyclerview/widget/RecyclerView;

    .line 6
    .line 7
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    iget-object v1, p0, LQ0/j;->k:Ljava/lang/Cloneable;

    .line 12
    .line 13
    check-cast v1, Ljava/util/ArrayList;

    .line 14
    .line 15
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    sub-int/2addr v0, v1

    .line 20
    return v0
.end method

.method public j(I)I
    .locals 5

    .line 1
    const/4 v0, -0x1

    .line 2
    if-gez p1, :cond_0

    .line 3
    .line 4
    return v0

    .line 5
    :cond_0
    iget-object v1, p0, LQ0/j;->i:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Lh1/x;

    .line 8
    .line 9
    iget-object v1, v1, Lh1/x;->a:Landroidx/recyclerview/widget/RecyclerView;

    .line 10
    .line 11
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    move v2, p1

    .line 16
    :goto_0
    if-ge v2, v1, :cond_3

    .line 17
    .line 18
    iget-object v3, p0, LQ0/j;->j:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast v3, LD0/c;

    .line 21
    .line 22
    invoke-virtual {v3, v2}, LD0/c;->q(I)I

    .line 23
    .line 24
    .line 25
    move-result v4

    .line 26
    sub-int v4, v2, v4

    .line 27
    .line 28
    sub-int v4, p1, v4

    .line 29
    .line 30
    if-nez v4, :cond_2

    .line 31
    .line 32
    :goto_1
    invoke-virtual {v3, v2}, LD0/c;->t(I)Z

    .line 33
    .line 34
    .line 35
    move-result p1

    .line 36
    if-eqz p1, :cond_1

    .line 37
    .line 38
    add-int/lit8 v2, v2, 0x1

    .line 39
    .line 40
    goto :goto_1

    .line 41
    :cond_1
    return v2

    .line 42
    :cond_2
    add-int/2addr v2, v4

    .line 43
    goto :goto_0

    .line 44
    :cond_3
    return v0
.end method

.method public k(I)Landroid/view/View;
    .locals 1

    .line 1
    iget-object v0, p0, LQ0/j;->i:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lh1/x;

    .line 4
    .line 5
    iget-object v0, v0, Lh1/x;->a:Landroidx/recyclerview/widget/RecyclerView;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    return-object p1
.end method

.method public l()I
    .locals 1

    .line 1
    iget-object v0, p0, LQ0/j;->i:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lh1/x;

    .line 4
    .line 5
    iget-object v0, v0, Lh1/x;->a:Landroidx/recyclerview/widget/RecyclerView;

    .line 6
    .line 7
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    return v0
.end method

.method public m(Landroid/view/View;)V
    .locals 4

    .line 1
    iget-object v0, p0, LQ0/j;->k:Ljava/lang/Cloneable;

    .line 2
    .line 3
    check-cast v0, Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, LQ0/j;->i:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast v0, Lh1/x;

    .line 11
    .line 12
    invoke-static {p1}, Landroidx/recyclerview/widget/RecyclerView;->H(Landroid/view/View;)Lh1/U;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    if-eqz p1, :cond_2

    .line 17
    .line 18
    iget v1, p1, Lh1/U;->p:I

    .line 19
    .line 20
    const/4 v2, -0x1

    .line 21
    iget-object v3, p1, Lh1/U;->a:Landroid/view/View;

    .line 22
    .line 23
    if-eq v1, v2, :cond_0

    .line 24
    .line 25
    iput v1, p1, Lh1/U;->o:I

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_0
    sget-object v1, LE/Y;->a:Ljava/util/WeakHashMap;

    .line 29
    .line 30
    invoke-virtual {v3}, Landroid/view/View;->getImportantForAccessibility()I

    .line 31
    .line 32
    .line 33
    move-result v1

    .line 34
    iput v1, p1, Lh1/U;->o:I

    .line 35
    .line 36
    :goto_0
    iget-object v0, v0, Lh1/x;->a:Landroidx/recyclerview/widget/RecyclerView;

    .line 37
    .line 38
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->K()Z

    .line 39
    .line 40
    .line 41
    move-result v1

    .line 42
    const/4 v2, 0x4

    .line 43
    if-eqz v1, :cond_1

    .line 44
    .line 45
    iput v2, p1, Lh1/U;->p:I

    .line 46
    .line 47
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->y0:Ljava/util/ArrayList;

    .line 48
    .line 49
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 50
    .line 51
    .line 52
    goto :goto_1

    .line 53
    :cond_1
    sget-object p1, LE/Y;->a:Ljava/util/WeakHashMap;

    .line 54
    .line 55
    invoke-virtual {v3, v2}, Landroid/view/View;->setImportantForAccessibility(I)V

    .line 56
    .line 57
    .line 58
    :cond_2
    :goto_1
    return-void
.end method

.method public n(Landroid/view/View;)V
    .locals 3

    .line 1
    iget-object v0, p0, LQ0/j;->k:Ljava/lang/Cloneable;

    .line 2
    .line 3
    check-cast v0, Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_1

    .line 10
    .line 11
    iget-object v0, p0, LQ0/j;->i:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast v0, Lh1/x;

    .line 14
    .line 15
    invoke-static {p1}, Landroidx/recyclerview/widget/RecyclerView;->H(Landroid/view/View;)Lh1/U;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    if-eqz p1, :cond_1

    .line 20
    .line 21
    iget v1, p1, Lh1/U;->o:I

    .line 22
    .line 23
    iget-object v0, v0, Lh1/x;->a:Landroidx/recyclerview/widget/RecyclerView;

    .line 24
    .line 25
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->K()Z

    .line 26
    .line 27
    .line 28
    move-result v2

    .line 29
    if-eqz v2, :cond_0

    .line 30
    .line 31
    iput v1, p1, Lh1/U;->p:I

    .line 32
    .line 33
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->y0:Ljava/util/ArrayList;

    .line 34
    .line 35
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 36
    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_0
    sget-object v0, LE/Y;->a:Ljava/util/WeakHashMap;

    .line 40
    .line 41
    iget-object v0, p1, Lh1/U;->a:Landroid/view/View;

    .line 42
    .line 43
    invoke-virtual {v0, v1}, Landroid/view/View;->setImportantForAccessibility(I)V

    .line 44
    .line 45
    .line 46
    :goto_0
    const/4 v0, 0x0

    .line 47
    iput v0, p1, Lh1/U;->o:I

    .line 48
    .line 49
    :cond_1
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 1
    iget v0, p0, LQ0/j;->g:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    return-object v0

    .line 11
    :pswitch_0
    new-instance v0, Ljava/lang/StringBuilder;

    .line 12
    .line 13
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 14
    .line 15
    .line 16
    iget-object v1, p0, LQ0/j;->j:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast v1, LD0/c;

    .line 19
    .line 20
    invoke-virtual {v1}, LD0/c;->toString()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    const-string v1, ", hidden list:"

    .line 28
    .line 29
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    .line 31
    .line 32
    iget-object v1, p0, LQ0/j;->k:Ljava/lang/Cloneable;

    .line 33
    .line 34
    check-cast v1, Ljava/util/ArrayList;

    .line 35
    .line 36
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 37
    .line 38
    .line 39
    move-result v1

    .line 40
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    return-object v0

    .line 48
    nop

    .line 49
    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_0
    .end packed-switch
.end method
