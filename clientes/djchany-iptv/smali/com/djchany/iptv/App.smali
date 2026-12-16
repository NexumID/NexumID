.class public final Lcom/djchany/iptv/App;
.super Landroid/app/Application;
.source "SourceFile"

# interfaces
.implements Ln1/e;


# static fields
.field public static final synthetic g:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public final a()Ln1/j;
    .locals 20

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    new-instance v1, Le0/d;

    .line 4
    .line 5
    invoke-direct {v1, v0}, Le0/d;-><init>(Landroid/content/Context;)V

    .line 6
    .line 7
    .line 8
    new-instance v2, LC1/a;

    .line 9
    .line 10
    const/4 v3, 0x0

    .line 11
    invoke-direct {v2, v3}, LC1/a;-><init>(I)V

    .line 12
    .line 13
    .line 14
    new-instance v3, LM1/h;

    .line 15
    .line 16
    invoke-direct {v3, v2}, LM1/h;-><init>(LY1/a;)V

    .line 17
    .line 18
    .line 19
    iput-object v3, v1, Le0/d;->f:Ljava/lang/Object;

    .line 20
    .line 21
    new-instance v9, LA1/a;

    .line 22
    .line 23
    const/16 v2, 0x64

    .line 24
    .line 25
    invoke-direct {v9, v2}, LA1/a;-><init>(I)V

    .line 26
    .line 27
    .line 28
    iget-object v2, v1, Le0/d;->c:Ljava/lang/Object;

    .line 29
    .line 30
    check-cast v2, Lx1/c;

    .line 31
    .line 32
    iget-object v5, v2, Lx1/c;->a:Li2/o;

    .line 33
    .line 34
    new-instance v3, Lx1/c;

    .line 35
    .line 36
    iget-object v15, v2, Lx1/c;->n:Lx1/b;

    .line 37
    .line 38
    iget-object v14, v2, Lx1/c;->o:Lx1/b;

    .line 39
    .line 40
    iget-object v6, v2, Lx1/c;->b:Li2/o;

    .line 41
    .line 42
    iget-object v7, v2, Lx1/c;->c:Li2/o;

    .line 43
    .line 44
    iget-object v8, v2, Lx1/c;->d:Li2/o;

    .line 45
    .line 46
    iget-object v10, v2, Lx1/c;->f:Ly1/d;

    .line 47
    .line 48
    iget-object v11, v2, Lx1/c;->g:Landroid/graphics/Bitmap$Config;

    .line 49
    .line 50
    iget-boolean v12, v2, Lx1/c;->h:Z

    .line 51
    .line 52
    iget-boolean v13, v2, Lx1/c;->i:Z

    .line 53
    .line 54
    iget-object v4, v2, Lx1/c;->j:Landroid/graphics/drawable/Drawable;

    .line 55
    .line 56
    move-object/from16 v16, v15

    .line 57
    .line 58
    iget-object v15, v2, Lx1/c;->k:Landroid/graphics/drawable/Drawable;

    .line 59
    .line 60
    iget-object v0, v2, Lx1/c;->l:Landroid/graphics/drawable/Drawable;

    .line 61
    .line 62
    iget-object v2, v2, Lx1/c;->m:Lx1/b;

    .line 63
    .line 64
    move-object/from16 v17, v4

    .line 65
    .line 66
    move-object v4, v3

    .line 67
    move-object/from16 v19, v14

    .line 68
    .line 69
    move-object/from16 v14, v17

    .line 70
    .line 71
    move-object/from16 v18, v16

    .line 72
    .line 73
    move-object/from16 v16, v0

    .line 74
    .line 75
    move-object/from16 v17, v2

    .line 76
    .line 77
    invoke-direct/range {v4 .. v19}, Lx1/c;-><init>(Li2/o;Li2/o;Li2/o;Li2/o;LA1/e;Ly1/d;Landroid/graphics/Bitmap$Config;ZZLandroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Lx1/b;Lx1/b;Lx1/b;)V

    .line 78
    .line 79
    .line 80
    iput-object v3, v1, Le0/d;->c:Ljava/lang/Object;

    .line 81
    .line 82
    iget-object v0, v1, Le0/d;->g:Ljava/lang/Object;

    .line 83
    .line 84
    check-cast v0, LB1/j;

    .line 85
    .line 86
    iget-boolean v3, v0, LB1/j;->a:Z

    .line 87
    .line 88
    new-instance v8, LB1/j;

    .line 89
    .line 90
    iget v6, v0, LB1/j;->d:I

    .line 91
    .line 92
    iget-object v7, v0, LB1/j;->e:Lo1/j;

    .line 93
    .line 94
    iget-boolean v4, v0, LB1/j;->b:Z

    .line 95
    .line 96
    const/4 v5, 0x0

    .line 97
    move-object v2, v8

    .line 98
    invoke-direct/range {v2 .. v7}, LB1/j;-><init>(ZZZILo1/j;)V

    .line 99
    .line 100
    .line 101
    iput-object v8, v1, Le0/d;->g:Ljava/lang/Object;

    .line 102
    .line 103
    new-instance v0, LC1/b;

    .line 104
    .line 105
    const/4 v2, 0x0

    .line 106
    move-object/from16 v3, p0

    .line 107
    .line 108
    invoke-direct {v0, v3, v2}, LC1/b;-><init>(Lcom/djchany/iptv/App;I)V

    .line 109
    .line 110
    .line 111
    new-instance v2, LM1/h;

    .line 112
    .line 113
    invoke-direct {v2, v0}, LM1/h;-><init>(LY1/a;)V

    .line 114
    .line 115
    .line 116
    iput-object v2, v1, Le0/d;->d:Ljava/lang/Object;

    .line 117
    .line 118
    new-instance v0, LC1/b;

    .line 119
    .line 120
    const/4 v2, 0x1

    .line 121
    invoke-direct {v0, v3, v2}, LC1/b;-><init>(Lcom/djchany/iptv/App;I)V

    .line 122
    .line 123
    .line 124
    new-instance v2, LM1/h;

    .line 125
    .line 126
    invoke-direct {v2, v0}, LM1/h;-><init>(LY1/a;)V

    .line 127
    .line 128
    .line 129
    iput-object v2, v1, Le0/d;->e:Ljava/lang/Object;

    .line 130
    .line 131
    invoke-virtual {v1}, Le0/d;->c()Ln1/j;

    .line 132
    .line 133
    .line 134
    move-result-object v0

    .line 135
    return-object v0
.end method

.method public final onCreate()V
    .locals 5

    .line 1
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 2
    .line 3
    .line 4
    const-string v0, "djchany"

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    sput-object v0, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 12
    .line 13
    sget-object v0, LD1/p;->a:Landroid/content/Context;

    .line 14
    .line 15
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    sput-object v0, LD1/p;->a:Landroid/content/Context;

    .line 20
    .line 21
    sget-object v0, LD1/F;->a:LD1/F;

    .line 22
    .line 23
    sget-object v0, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 24
    .line 25
    const/4 v1, 0x0

    .line 26
    if-eqz v0, :cond_4

    .line 27
    .line 28
    const-string v2, "active"

    .line 29
    .line 30
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    if-eqz v0, :cond_2

    .line 35
    .line 36
    invoke-static {}, Ly2/l;->E()Ljava/util/List;

    .line 37
    .line 38
    .line 39
    move-result-object v2

    .line 40
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 41
    .line 42
    .line 43
    move-result-object v2

    .line 44
    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 45
    .line 46
    .line 47
    move-result v3

    .line 48
    if-eqz v3, :cond_1

    .line 49
    .line 50
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object v3

    .line 54
    move-object v4, v3

    .line 55
    check-cast v4, LD1/s;

    .line 56
    .line 57
    invoke-virtual {v4}, LD1/s;->b()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v4

    .line 61
    invoke-static {v4, v0}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 62
    .line 63
    .line 64
    move-result v4

    .line 65
    if-eqz v4, :cond_0

    .line 66
    .line 67
    goto :goto_0

    .line 68
    :cond_1
    move-object v3, v1

    .line 69
    :goto_0
    check-cast v3, LD1/s;

    .line 70
    .line 71
    goto :goto_1

    .line 72
    :cond_2
    move-object v3, v1

    .line 73
    :goto_1
    if-nez v3, :cond_3

    .line 74
    .line 75
    goto :goto_2

    .line 76
    :cond_3
    :try_start_0
    new-instance v0, LB/g;

    .line 77
    .line 78
    iget-object v2, v3, LD1/s;->b:Ljava/lang/String;

    .line 79
    .line 80
    iget-object v4, v3, LD1/s;->c:Ljava/lang/String;

    .line 81
    .line 82
    iget-object v3, v3, LD1/s;->d:Ljava/lang/String;

    .line 83
    .line 84
    invoke-direct {v0, v2, v4, v3}, LB/g;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 85
    .line 86
    .line 87
    move-object v1, v0

    .line 88
    :catch_0
    sput-object v1, LD1/F;->b:LB/g;

    .line 89
    .line 90
    :goto_2
    return-void

    .line 91
    :cond_4
    const-string v0, "sp"

    .line 92
    .line 93
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 94
    .line 95
    .line 96
    throw v1
.end method
