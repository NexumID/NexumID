.class public final LD1/F;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LD1/F;

.field public static volatile b:LB/g;

.field public static volatile c:LD1/a;

.field public static final d:LD1/w;

.field public static final e:LD1/w;

.field public static final f:LD1/w;

.field public static final g:LD1/w;

.field public static final h:LD1/w;

.field public static final i:LD1/w;

.field public static final j:Ljava/util/concurrent/ConcurrentHashMap;

.field public static final k:Lh2/e;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 1
    new-instance v0, LD1/F;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, LD1/F;->a:LD1/F;

    .line 7
    .line 8
    new-instance v0, LD1/w;

    .line 9
    .line 10
    new-instance v1, LD1/y;

    .line 11
    .line 12
    const/4 v2, 0x1

    .line 13
    const/4 v3, 0x0

    .line 14
    const/4 v4, 0x1

    .line 15
    invoke-direct {v1, v2, v3, v4}, LD1/y;-><init>(ILQ1/d;I)V

    .line 16
    .line 17
    .line 18
    invoke-direct {v0, v1}, LD1/w;-><init>(LY1/l;)V

    .line 19
    .line 20
    .line 21
    sput-object v0, LD1/F;->d:LD1/w;

    .line 22
    .line 23
    new-instance v0, LD1/w;

    .line 24
    .line 25
    new-instance v1, LD1/y;

    .line 26
    .line 27
    const/4 v4, 0x5

    .line 28
    invoke-direct {v1, v2, v3, v4}, LD1/y;-><init>(ILQ1/d;I)V

    .line 29
    .line 30
    .line 31
    invoke-direct {v0, v1}, LD1/w;-><init>(LY1/l;)V

    .line 32
    .line 33
    .line 34
    sput-object v0, LD1/F;->e:LD1/w;

    .line 35
    .line 36
    new-instance v0, LD1/w;

    .line 37
    .line 38
    new-instance v1, LD1/y;

    .line 39
    .line 40
    const/4 v4, 0x3

    .line 41
    invoke-direct {v1, v2, v3, v4}, LD1/y;-><init>(ILQ1/d;I)V

    .line 42
    .line 43
    .line 44
    invoke-direct {v0, v1}, LD1/w;-><init>(LY1/l;)V

    .line 45
    .line 46
    .line 47
    sput-object v0, LD1/F;->f:LD1/w;

    .line 48
    .line 49
    new-instance v0, LD1/w;

    .line 50
    .line 51
    new-instance v1, LD1/y;

    .line 52
    .line 53
    const/4 v4, 0x0

    .line 54
    invoke-direct {v1, v2, v3, v4}, LD1/y;-><init>(ILQ1/d;I)V

    .line 55
    .line 56
    .line 57
    invoke-direct {v0, v1}, LD1/w;-><init>(LY1/l;)V

    .line 58
    .line 59
    .line 60
    sput-object v0, LD1/F;->g:LD1/w;

    .line 61
    .line 62
    new-instance v0, LD1/w;

    .line 63
    .line 64
    new-instance v1, LD1/y;

    .line 65
    .line 66
    const/4 v4, 0x4

    .line 67
    invoke-direct {v1, v2, v3, v4}, LD1/y;-><init>(ILQ1/d;I)V

    .line 68
    .line 69
    .line 70
    invoke-direct {v0, v1}, LD1/w;-><init>(LY1/l;)V

    .line 71
    .line 72
    .line 73
    sput-object v0, LD1/F;->h:LD1/w;

    .line 74
    .line 75
    new-instance v0, LD1/w;

    .line 76
    .line 77
    new-instance v1, LD1/y;

    .line 78
    .line 79
    const/4 v4, 0x2

    .line 80
    invoke-direct {v1, v2, v3, v4}, LD1/y;-><init>(ILQ1/d;I)V

    .line 81
    .line 82
    .line 83
    invoke-direct {v0, v1}, LD1/w;-><init>(LY1/l;)V

    .line 84
    .line 85
    .line 86
    sput-object v0, LD1/F;->i:LD1/w;

    .line 87
    .line 88
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    .line 89
    .line 90
    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 91
    .line 92
    .line 93
    sput-object v0, LD1/F;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 94
    .line 95
    new-instance v0, Lh2/e;

    .line 96
    .line 97
    const-string v1, "(?i)(xxx|adult|adulto|\\+18|18\\+|porn|erotic|er[o\u00f3]tico)"

    .line 98
    .line 99
    invoke-direct {v0, v1}, Lh2/e;-><init>(Ljava/lang/String;)V

    .line 100
    .line 101
    .line 102
    sput-object v0, LD1/F;->k:Lh2/e;

    .line 103
    .line 104
    return-void
.end method

.method public static a()V
    .locals 2

    .line 1
    sget-object v0, LD1/F;->d:LD1/w;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    iput-object v1, v0, LD1/w;->c:Ljava/lang/Object;

    .line 5
    .line 6
    sget-object v0, LD1/F;->e:LD1/w;

    .line 7
    .line 8
    iput-object v1, v0, LD1/w;->c:Ljava/lang/Object;

    .line 9
    .line 10
    sget-object v0, LD1/F;->f:LD1/w;

    .line 11
    .line 12
    iput-object v1, v0, LD1/w;->c:Ljava/lang/Object;

    .line 13
    .line 14
    sget-object v0, LD1/F;->g:LD1/w;

    .line 15
    .line 16
    iput-object v1, v0, LD1/w;->c:Ljava/lang/Object;

    .line 17
    .line 18
    sget-object v0, LD1/F;->h:LD1/w;

    .line 19
    .line 20
    iput-object v1, v0, LD1/w;->c:Ljava/lang/Object;

    .line 21
    .line 22
    sget-object v0, LD1/F;->i:LD1/w;

    .line 23
    .line 24
    iput-object v1, v0, LD1/w;->c:Ljava/lang/Object;

    .line 25
    .line 26
    sget-object v0, LD1/F;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 27
    .line 28
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 29
    .line 30
    .line 31
    return-void
.end method

.method public static c(Ljava/util/List;)Ljava/util/Set;
    .locals 4

    .line 1
    sget-object v0, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 2
    .line 3
    if-eqz v0, :cond_4

    .line 4
    .line 5
    const-string v1, "hide_adult"

    .line 6
    .line 7
    const/4 v2, 0x1

    .line 8
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    if-eqz v0, :cond_3

    .line 13
    .line 14
    new-instance v0, Ljava/util/ArrayList;

    .line 15
    .line 16
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 17
    .line 18
    .line 19
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 24
    .line 25
    .line 26
    move-result v1

    .line 27
    if-eqz v1, :cond_1

    .line 28
    .line 29
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    move-object v2, v1

    .line 34
    check-cast v2, LD1/k;

    .line 35
    .line 36
    const-string v3, "c"

    .line 37
    .line 38
    invoke-static {v2, v3}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    sget-object v3, LD1/F;->k:Lh2/e;

    .line 42
    .line 43
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 44
    .line 45
    .line 46
    iget-object v2, v2, LD1/k;->b:Ljava/lang/String;

    .line 47
    .line 48
    iget-object v3, v3, Lh2/e;->g:Ljava/util/regex/Pattern;

    .line 49
    .line 50
    invoke-virtual {v3, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 51
    .line 52
    .line 53
    move-result-object v2

    .line 54
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    .line 55
    .line 56
    .line 57
    move-result v2

    .line 58
    if-eqz v2, :cond_0

    .line 59
    .line 60
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 61
    .line 62
    .line 63
    goto :goto_0

    .line 64
    :cond_1
    new-instance p0, Ljava/util/ArrayList;

    .line 65
    .line 66
    const/16 v1, 0xa

    .line 67
    .line 68
    invoke-static {v0, v1}, LN1/k;->u0(Ljava/lang/Iterable;I)I

    .line 69
    .line 70
    .line 71
    move-result v1

    .line 72
    invoke-direct {p0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 73
    .line 74
    .line 75
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 80
    .line 81
    .line 82
    move-result v1

    .line 83
    if-eqz v1, :cond_2

    .line 84
    .line 85
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 86
    .line 87
    .line 88
    move-result-object v1

    .line 89
    check-cast v1, LD1/k;

    .line 90
    .line 91
    iget-object v1, v1, LD1/k;->a:Ljava/lang/String;

    .line 92
    .line 93
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 94
    .line 95
    .line 96
    goto :goto_1

    .line 97
    :cond_2
    new-instance v0, Ljava/util/HashSet;

    .line 98
    .line 99
    const/16 v1, 0xc

    .line 100
    .line 101
    invoke-static {p0, v1}, LN1/k;->u0(Ljava/lang/Iterable;I)I

    .line 102
    .line 103
    .line 104
    move-result v1

    .line 105
    invoke-static {v1}, LN1/u;->P(I)I

    .line 106
    .line 107
    .line 108
    move-result v1

    .line 109
    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    .line 110
    .line 111
    .line 112
    invoke-static {p0, v0}, LN1/i;->J0(Ljava/lang/Iterable;Ljava/util/AbstractCollection;)V

    .line 113
    .line 114
    .line 115
    goto :goto_2

    .line 116
    :cond_3
    sget-object v0, LN1/t;->g:LN1/t;

    .line 117
    .line 118
    :goto_2
    return-object v0

    .line 119
    :cond_4
    const-string p0, "sp"

    .line 120
    .line 121
    invoke-static {p0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 122
    .line 123
    .line 124
    const/4 p0, 0x0

    .line 125
    throw p0
.end method

.method public static f(Ljava/util/List;)LM1/e;
    .locals 8

    .line 1
    const-string v0, "list"

    .line 2
    .line 3
    invoke-static {p0, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 7
    .line 8
    .line 9
    move-result-wide v0

    .line 10
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 11
    .line 12
    .line 13
    move-result-object v2

    .line 14
    const/4 v3, 0x0

    .line 15
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 16
    .line 17
    .line 18
    move-result v4

    .line 19
    if-eqz v4, :cond_1

    .line 20
    .line 21
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v4

    .line 25
    check-cast v4, LD1/l;

    .line 26
    .line 27
    iget-wide v5, v4, LD1/l;->c:J

    .line 28
    .line 29
    cmp-long v7, v0, v5

    .line 30
    .line 31
    if-ltz v7, :cond_0

    .line 32
    .line 33
    iget-wide v4, v4, LD1/l;->d:J

    .line 34
    .line 35
    cmp-long v6, v0, v4

    .line 36
    .line 37
    if-gez v6, :cond_0

    .line 38
    .line 39
    goto :goto_1

    .line 40
    :cond_0
    add-int/lit8 v3, v3, 0x1

    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_1
    const/4 v3, -0x1

    .line 44
    :goto_1
    if-gez v3, :cond_4

    .line 45
    .line 46
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 51
    .line 52
    .line 53
    move-result v2

    .line 54
    const/4 v3, 0x0

    .line 55
    if-eqz v2, :cond_3

    .line 56
    .line 57
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object v2

    .line 61
    move-object v4, v2

    .line 62
    check-cast v4, LD1/l;

    .line 63
    .line 64
    iget-wide v4, v4, LD1/l;->c:J

    .line 65
    .line 66
    cmp-long v6, v4, v0

    .line 67
    .line 68
    if-lez v6, :cond_2

    .line 69
    .line 70
    goto :goto_2

    .line 71
    :cond_3
    move-object v2, v3

    .line 72
    :goto_2
    new-instance p0, LM1/e;

    .line 73
    .line 74
    invoke-direct {p0, v3, v2}, LM1/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 75
    .line 76
    .line 77
    return-object p0

    .line 78
    :cond_4
    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    move-result-object v0

    .line 82
    add-int/lit8 v3, v3, 0x1

    .line 83
    .line 84
    invoke-static {v3, p0}, LN1/i;->B0(ILjava/util/List;)Ljava/lang/Object;

    .line 85
    .line 86
    .line 87
    move-result-object p0

    .line 88
    new-instance v1, LM1/e;

    .line 89
    .line 90
    invoke-direct {v1, v0, p0}, LM1/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 91
    .line 92
    .line 93
    return-object v1
.end method

.method public static g()LB/g;
    .locals 2

    .line 1
    sget-object v0, LD1/F;->b:LB/g;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    return-object v0

    .line 6
    :cond_0
    new-instance v0, LD1/S;

    .line 7
    .line 8
    const-string v1, "La sesi\u00f3n se cerr\u00f3, vuelve a iniciar sesi\u00f3n"

    .line 9
    .line 10
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    throw v0
.end method

.method public static j(LD1/s;LD1/a;)V
    .locals 3

    .line 1
    new-instance v0, LB/g;

    .line 2
    .line 3
    iget-object v1, p0, LD1/s;->b:Ljava/lang/String;

    .line 4
    .line 5
    iget-object v2, p0, LD1/s;->c:Ljava/lang/String;

    .line 6
    .line 7
    iget-object p0, p0, LD1/s;->d:Ljava/lang/String;

    .line 8
    .line 9
    invoke-direct {v0, v1, v2, p0}, LB/g;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    sput-object v0, LD1/F;->b:LB/g;

    .line 13
    .line 14
    sput-object p1, LD1/F;->c:LD1/a;

    .line 15
    .line 16
    invoke-static {}, LD1/F;->a()V

    .line 17
    .line 18
    .line 19
    return-void
.end method

.method public static k(Ljava/util/List;)Ljava/util/List;
    .locals 4

    .line 1
    sget-object v0, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 2
    .line 3
    if-eqz v0, :cond_3

    .line 4
    .line 5
    const-string v1, "hide_adult"

    .line 6
    .line 7
    const/4 v2, 0x1

    .line 8
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    if-eqz v0, :cond_2

    .line 13
    .line 14
    new-instance v0, Ljava/util/ArrayList;

    .line 15
    .line 16
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 17
    .line 18
    .line 19
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 24
    .line 25
    .line 26
    move-result v1

    .line 27
    if-eqz v1, :cond_1

    .line 28
    .line 29
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    move-object v2, v1

    .line 34
    check-cast v2, LD1/k;

    .line 35
    .line 36
    const-string v3, "c"

    .line 37
    .line 38
    invoke-static {v2, v3}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    sget-object v3, LD1/F;->k:Lh2/e;

    .line 42
    .line 43
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 44
    .line 45
    .line 46
    iget-object v2, v2, LD1/k;->b:Ljava/lang/String;

    .line 47
    .line 48
    iget-object v3, v3, Lh2/e;->g:Ljava/util/regex/Pattern;

    .line 49
    .line 50
    invoke-virtual {v3, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 51
    .line 52
    .line 53
    move-result-object v2

    .line 54
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    .line 55
    .line 56
    .line 57
    move-result v2

    .line 58
    if-nez v2, :cond_0

    .line 59
    .line 60
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 61
    .line 62
    .line 63
    goto :goto_0

    .line 64
    :cond_1
    move-object p0, v0

    .line 65
    :cond_2
    return-object p0

    .line 66
    :cond_3
    const-string p0, "sp"

    .line 67
    .line 68
    invoke-static {p0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 69
    .line 70
    .line 71
    const/4 p0, 0x0

    .line 72
    throw p0
.end method


# virtual methods
.method public final b(ILS1/c;)Ljava/lang/Object;
    .locals 11

    .line 1
    instance-of v0, p2, LD1/x;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, LD1/x;

    .line 7
    .line 8
    iget v1, v0, LD1/x;->n:I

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
    iput v1, v0, LD1/x;->n:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, LD1/x;

    .line 21
    .line 22
    invoke-direct {v0, p0, p2}, LD1/x;-><init>(LD1/F;LS1/c;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p2, v0, LD1/x;->l:Ljava/lang/Object;

    .line 26
    .line 27
    sget-object v1, LR1/a;->g:LR1/a;

    .line 28
    .line 29
    iget v2, v0, LD1/x;->n:I

    .line 30
    .line 31
    sget-object v3, LD1/F;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 32
    .line 33
    const/4 v4, 0x1

    .line 34
    if-eqz v2, :cond_2

    .line 35
    .line 36
    if-ne v2, v4, :cond_1

    .line 37
    .line 38
    iget-wide v1, v0, LD1/x;->k:J

    .line 39
    .line 40
    iget p1, v0, LD1/x;->j:I

    .line 41
    .line 42
    :try_start_0
    invoke-static {p2}, Ly2/l;->m0(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 43
    .line 44
    .line 45
    goto :goto_1

    .line 46
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 47
    .line 48
    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    .line 49
    .line 50
    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    throw p1

    .line 54
    :cond_2
    invoke-static {p2}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 55
    .line 56
    .line 57
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 58
    .line 59
    .line 60
    move-result-wide v5

    .line 61
    new-instance p2, Ljava/lang/Integer;

    .line 62
    .line 63
    invoke-direct {p2, p1}, Ljava/lang/Integer;-><init>(I)V

    .line 64
    .line 65
    .line 66
    invoke-virtual {v3, p2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object p2

    .line 70
    check-cast p2, LM1/e;

    .line 71
    .line 72
    if-eqz p2, :cond_4

    .line 73
    .line 74
    iget-object v2, p2, LM1/e;->g:Ljava/lang/Object;

    .line 75
    .line 76
    check-cast v2, Ljava/lang/Number;

    .line 77
    .line 78
    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    .line 79
    .line 80
    .line 81
    move-result-wide v7

    .line 82
    iget-object p2, p2, LM1/e;->h:Ljava/lang/Object;

    .line 83
    .line 84
    check-cast p2, Ljava/util/List;

    .line 85
    .line 86
    sub-long v7, v5, v7

    .line 87
    .line 88
    const-wide/32 v9, 0xdbba0

    .line 89
    .line 90
    .line 91
    cmp-long v2, v7, v9

    .line 92
    .line 93
    if-gez v2, :cond_4

    .line 94
    .line 95
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    .line 96
    .line 97
    .line 98
    move-result v2

    .line 99
    if-nez v2, :cond_3

    .line 100
    .line 101
    invoke-static {p2}, LN1/i;->E0(Ljava/util/List;)Ljava/lang/Object;

    .line 102
    .line 103
    .line 104
    move-result-object v2

    .line 105
    check-cast v2, LD1/l;

    .line 106
    .line 107
    iget-wide v7, v2, LD1/l;->d:J

    .line 108
    .line 109
    cmp-long v2, v7, v5

    .line 110
    .line 111
    if-lez v2, :cond_4

    .line 112
    .line 113
    :cond_3
    return-object p2

    .line 114
    :cond_4
    :try_start_1
    invoke-static {}, LD1/F;->g()LB/g;

    .line 115
    .line 116
    .line 117
    move-result-object p2

    .line 118
    iput p1, v0, LD1/x;->j:I

    .line 119
    .line 120
    iput-wide v5, v0, LD1/x;->k:J

    .line 121
    .line 122
    iput v4, v0, LD1/x;->n:I

    .line 123
    .line 124
    const/4 v2, 0x6

    .line 125
    invoke-virtual {p2, p1, v2, v0}, LB/g;->A(IILS1/c;)Ljava/lang/Object;

    .line 126
    .line 127
    .line 128
    move-result-object p2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 129
    if-ne p2, v1, :cond_5

    .line 130
    .line 131
    return-object v1

    .line 132
    :cond_5
    move-wide v1, v5

    .line 133
    :goto_1
    :try_start_2
    check-cast p2, Ljava/util/List;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 134
    .line 135
    goto :goto_2

    .line 136
    :catch_0
    move-wide v1, v5

    .line 137
    :catch_1
    sget-object p2, LN1/r;->g:LN1/r;

    .line 138
    .line 139
    :goto_2
    new-instance v0, Ljava/lang/Integer;

    .line 140
    .line 141
    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    .line 142
    .line 143
    .line 144
    new-instance p1, Ljava/lang/Long;

    .line 145
    .line 146
    invoke-direct {p1, v1, v2}, Ljava/lang/Long;-><init>(J)V

    .line 147
    .line 148
    .line 149
    new-instance v1, LM1/e;

    .line 150
    .line 151
    invoke-direct {v1, p1, p2}, LM1/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 152
    .line 153
    .line 154
    invoke-virtual {v3, v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 155
    .line 156
    .line 157
    return-object p2
.end method

.method public final d(LS1/c;)Ljava/lang/Object;
    .locals 4

    .line 1
    instance-of v0, p1, LD1/z;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p1

    .line 6
    check-cast v0, LD1/z;

    .line 7
    .line 8
    iget v1, v0, LD1/z;->m:I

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
    iput v1, v0, LD1/z;->m:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, LD1/z;

    .line 21
    .line 22
    invoke-direct {v0, p0, p1}, LD1/z;-><init>(LD1/F;LS1/c;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p1, v0, LD1/z;->k:Ljava/lang/Object;

    .line 26
    .line 27
    sget-object v1, LR1/a;->g:LR1/a;

    .line 28
    .line 29
    iget v2, v0, LD1/z;->m:I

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
    iget-object v0, v0, LD1/z;->j:LD1/F;

    .line 37
    .line 38
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 39
    .line 40
    .line 41
    goto :goto_1

    .line 42
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 43
    .line 44
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 45
    .line 46
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    throw p1

    .line 50
    :cond_2
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 51
    .line 52
    .line 53
    iput-object p0, v0, LD1/z;->j:LD1/F;

    .line 54
    .line 55
    iput v3, v0, LD1/z;->m:I

    .line 56
    .line 57
    sget-object p1, LD1/F;->d:LD1/w;

    .line 58
    .line 59
    invoke-virtual {p1, v0}, LD1/w;->a(LS1/c;)Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object p1

    .line 63
    if-ne p1, v1, :cond_3

    .line 64
    .line 65
    return-object v1

    .line 66
    :cond_3
    move-object v0, p0

    .line 67
    :goto_1
    check-cast p1, Ljava/util/List;

    .line 68
    .line 69
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 70
    .line 71
    .line 72
    invoke-static {p1}, LD1/F;->k(Ljava/util/List;)Ljava/util/List;

    .line 73
    .line 74
    .line 75
    move-result-object p1

    .line 76
    return-object p1
.end method

.method public final e(LS1/c;)Ljava/lang/Object;
    .locals 6

    .line 1
    instance-of v0, p1, LD1/A;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p1

    .line 6
    check-cast v0, LD1/A;

    .line 7
    .line 8
    iget v1, v0, LD1/A;->m:I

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
    iput v1, v0, LD1/A;->m:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, LD1/A;

    .line 21
    .line 22
    invoke-direct {v0, p0, p1}, LD1/A;-><init>(LD1/F;LS1/c;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p1, v0, LD1/A;->k:Ljava/lang/Object;

    .line 26
    .line 27
    sget-object v1, LR1/a;->g:LR1/a;

    .line 28
    .line 29
    iget v2, v0, LD1/A;->m:I

    .line 30
    .line 31
    const/4 v3, 0x2

    .line 32
    const/4 v4, 0x1

    .line 33
    if-eqz v2, :cond_3

    .line 34
    .line 35
    if-eq v2, v4, :cond_2

    .line 36
    .line 37
    if-ne v2, v3, :cond_1

    .line 38
    .line 39
    iget-object v0, v0, LD1/A;->j:Ljava/lang/Object;

    .line 40
    .line 41
    check-cast v0, Ljava/util/Set;

    .line 42
    .line 43
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 44
    .line 45
    .line 46
    goto :goto_2

    .line 47
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 48
    .line 49
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 50
    .line 51
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    throw p1

    .line 55
    :cond_2
    iget-object v2, v0, LD1/A;->j:Ljava/lang/Object;

    .line 56
    .line 57
    check-cast v2, LD1/F;

    .line 58
    .line 59
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 60
    .line 61
    .line 62
    goto :goto_1

    .line 63
    :cond_3
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 64
    .line 65
    .line 66
    iput-object p0, v0, LD1/A;->j:Ljava/lang/Object;

    .line 67
    .line 68
    iput v4, v0, LD1/A;->m:I

    .line 69
    .line 70
    sget-object p1, LD1/F;->d:LD1/w;

    .line 71
    .line 72
    invoke-virtual {p1, v0}, LD1/w;->a(LS1/c;)Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    move-result-object p1

    .line 76
    if-ne p1, v1, :cond_4

    .line 77
    .line 78
    return-object v1

    .line 79
    :cond_4
    move-object v2, p0

    .line 80
    :goto_1
    check-cast p1, Ljava/util/List;

    .line 81
    .line 82
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 83
    .line 84
    .line 85
    invoke-static {p1}, LD1/F;->c(Ljava/util/List;)Ljava/util/Set;

    .line 86
    .line 87
    .line 88
    move-result-object p1

    .line 89
    iput-object p1, v0, LD1/A;->j:Ljava/lang/Object;

    .line 90
    .line 91
    iput v3, v0, LD1/A;->m:I

    .line 92
    .line 93
    sget-object v2, LD1/F;->g:LD1/w;

    .line 94
    .line 95
    invoke-virtual {v2, v0}, LD1/w;->a(LS1/c;)Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    move-result-object v0

    .line 99
    if-ne v0, v1, :cond_5

    .line 100
    .line 101
    return-object v1

    .line 102
    :cond_5
    move-object v5, v0

    .line 103
    move-object v0, p1

    .line 104
    move-object p1, v5

    .line 105
    :goto_2
    check-cast p1, Ljava/util/List;

    .line 106
    .line 107
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    .line 108
    .line 109
    .line 110
    move-result v1

    .line 111
    if-eqz v1, :cond_6

    .line 112
    .line 113
    goto :goto_4

    .line 114
    :cond_6
    new-instance v1, Ljava/util/ArrayList;

    .line 115
    .line 116
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 117
    .line 118
    .line 119
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 120
    .line 121
    .line 122
    move-result-object p1

    .line 123
    :cond_7
    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 124
    .line 125
    .line 126
    move-result v2

    .line 127
    if-eqz v2, :cond_8

    .line 128
    .line 129
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 130
    .line 131
    .line 132
    move-result-object v2

    .line 133
    move-object v3, v2

    .line 134
    check-cast v3, LD1/n;

    .line 135
    .line 136
    iget-object v3, v3, LD1/n;->e:Ljava/lang/String;

    .line 137
    .line 138
    invoke-interface {v0, v3}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    .line 139
    .line 140
    .line 141
    move-result v3

    .line 142
    if-nez v3, :cond_7

    .line 143
    .line 144
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 145
    .line 146
    .line 147
    goto :goto_3

    .line 148
    :cond_8
    move-object p1, v1

    .line 149
    :goto_4
    return-object p1
.end method

.method public final h(LS1/c;)Ljava/lang/Object;
    .locals 6

    .line 1
    instance-of v0, p1, LD1/B;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p1

    .line 6
    check-cast v0, LD1/B;

    .line 7
    .line 8
    iget v1, v0, LD1/B;->m:I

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
    iput v1, v0, LD1/B;->m:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, LD1/B;

    .line 21
    .line 22
    invoke-direct {v0, p0, p1}, LD1/B;-><init>(LD1/F;LS1/c;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p1, v0, LD1/B;->k:Ljava/lang/Object;

    .line 26
    .line 27
    sget-object v1, LR1/a;->g:LR1/a;

    .line 28
    .line 29
    iget v2, v0, LD1/B;->m:I

    .line 30
    .line 31
    const/4 v3, 0x2

    .line 32
    const/4 v4, 0x1

    .line 33
    if-eqz v2, :cond_3

    .line 34
    .line 35
    if-eq v2, v4, :cond_2

    .line 36
    .line 37
    if-ne v2, v3, :cond_1

    .line 38
    .line 39
    iget-object v0, v0, LD1/B;->j:Ljava/lang/Object;

    .line 40
    .line 41
    check-cast v0, Ljava/util/Set;

    .line 42
    .line 43
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 44
    .line 45
    .line 46
    goto :goto_2

    .line 47
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 48
    .line 49
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 50
    .line 51
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    throw p1

    .line 55
    :cond_2
    iget-object v2, v0, LD1/B;->j:Ljava/lang/Object;

    .line 56
    .line 57
    check-cast v2, LD1/F;

    .line 58
    .line 59
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 60
    .line 61
    .line 62
    goto :goto_1

    .line 63
    :cond_3
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 64
    .line 65
    .line 66
    iput-object p0, v0, LD1/B;->j:Ljava/lang/Object;

    .line 67
    .line 68
    iput v4, v0, LD1/B;->m:I

    .line 69
    .line 70
    sget-object p1, LD1/F;->f:LD1/w;

    .line 71
    .line 72
    invoke-virtual {p1, v0}, LD1/w;->a(LS1/c;)Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    move-result-object p1

    .line 76
    if-ne p1, v1, :cond_4

    .line 77
    .line 78
    return-object v1

    .line 79
    :cond_4
    move-object v2, p0

    .line 80
    :goto_1
    check-cast p1, Ljava/util/List;

    .line 81
    .line 82
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 83
    .line 84
    .line 85
    invoke-static {p1}, LD1/F;->c(Ljava/util/List;)Ljava/util/Set;

    .line 86
    .line 87
    .line 88
    move-result-object p1

    .line 89
    iput-object p1, v0, LD1/B;->j:Ljava/lang/Object;

    .line 90
    .line 91
    iput v3, v0, LD1/B;->m:I

    .line 92
    .line 93
    sget-object v2, LD1/F;->i:LD1/w;

    .line 94
    .line 95
    invoke-virtual {v2, v0}, LD1/w;->a(LS1/c;)Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    move-result-object v0

    .line 99
    if-ne v0, v1, :cond_5

    .line 100
    .line 101
    return-object v1

    .line 102
    :cond_5
    move-object v5, v0

    .line 103
    move-object v0, p1

    .line 104
    move-object p1, v5

    .line 105
    :goto_2
    check-cast p1, Ljava/util/List;

    .line 106
    .line 107
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    .line 108
    .line 109
    .line 110
    move-result v1

    .line 111
    if-eqz v1, :cond_6

    .line 112
    .line 113
    goto :goto_4

    .line 114
    :cond_6
    new-instance v1, Ljava/util/ArrayList;

    .line 115
    .line 116
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 117
    .line 118
    .line 119
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 120
    .line 121
    .line 122
    move-result-object p1

    .line 123
    :cond_7
    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 124
    .line 125
    .line 126
    move-result v2

    .line 127
    if-eqz v2, :cond_8

    .line 128
    .line 129
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 130
    .line 131
    .line 132
    move-result-object v2

    .line 133
    move-object v3, v2

    .line 134
    check-cast v3, LD1/q;

    .line 135
    .line 136
    iget-object v3, v3, LD1/q;->d:Ljava/lang/String;

    .line 137
    .line 138
    invoke-interface {v0, v3}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    .line 139
    .line 140
    .line 141
    move-result v3

    .line 142
    if-nez v3, :cond_7

    .line 143
    .line 144
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 145
    .line 146
    .line 147
    goto :goto_3

    .line 148
    :cond_8
    move-object p1, v1

    .line 149
    :goto_4
    return-object p1
.end method

.method public final i(LS1/c;)Ljava/lang/Object;
    .locals 4

    .line 1
    instance-of v0, p1, LD1/C;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p1

    .line 6
    check-cast v0, LD1/C;

    .line 7
    .line 8
    iget v1, v0, LD1/C;->m:I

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
    iput v1, v0, LD1/C;->m:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, LD1/C;

    .line 21
    .line 22
    invoke-direct {v0, p0, p1}, LD1/C;-><init>(LD1/F;LS1/c;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p1, v0, LD1/C;->k:Ljava/lang/Object;

    .line 26
    .line 27
    sget-object v1, LR1/a;->g:LR1/a;

    .line 28
    .line 29
    iget v2, v0, LD1/C;->m:I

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
    iget-object v0, v0, LD1/C;->j:LD1/F;

    .line 37
    .line 38
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 39
    .line 40
    .line 41
    goto :goto_1

    .line 42
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 43
    .line 44
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 45
    .line 46
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    throw p1

    .line 50
    :cond_2
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 51
    .line 52
    .line 53
    iput-object p0, v0, LD1/C;->j:LD1/F;

    .line 54
    .line 55
    iput v3, v0, LD1/C;->m:I

    .line 56
    .line 57
    sget-object p1, LD1/F;->f:LD1/w;

    .line 58
    .line 59
    invoke-virtual {p1, v0}, LD1/w;->a(LS1/c;)Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object p1

    .line 63
    if-ne p1, v1, :cond_3

    .line 64
    .line 65
    return-object v1

    .line 66
    :cond_3
    move-object v0, p0

    .line 67
    :goto_1
    check-cast p1, Ljava/util/List;

    .line 68
    .line 69
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 70
    .line 71
    .line 72
    invoke-static {p1}, LD1/F;->k(Ljava/util/List;)Ljava/util/List;

    .line 73
    .line 74
    .line 75
    move-result-object p1

    .line 76
    return-object p1
.end method

.method public final l(LS1/c;)Ljava/lang/Object;
    .locals 4

    .line 1
    instance-of v0, p1, LD1/D;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p1

    .line 6
    check-cast v0, LD1/D;

    .line 7
    .line 8
    iget v1, v0, LD1/D;->m:I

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
    iput v1, v0, LD1/D;->m:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, LD1/D;

    .line 21
    .line 22
    invoke-direct {v0, p0, p1}, LD1/D;-><init>(LD1/F;LS1/c;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p1, v0, LD1/D;->k:Ljava/lang/Object;

    .line 26
    .line 27
    sget-object v1, LR1/a;->g:LR1/a;

    .line 28
    .line 29
    iget v2, v0, LD1/D;->m:I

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
    iget-object v0, v0, LD1/D;->j:LD1/F;

    .line 37
    .line 38
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 39
    .line 40
    .line 41
    goto :goto_1

    .line 42
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 43
    .line 44
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 45
    .line 46
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    throw p1

    .line 50
    :cond_2
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 51
    .line 52
    .line 53
    iput-object p0, v0, LD1/D;->j:LD1/F;

    .line 54
    .line 55
    iput v3, v0, LD1/D;->m:I

    .line 56
    .line 57
    sget-object p1, LD1/F;->e:LD1/w;

    .line 58
    .line 59
    invoke-virtual {p1, v0}, LD1/w;->a(LS1/c;)Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object p1

    .line 63
    if-ne p1, v1, :cond_3

    .line 64
    .line 65
    return-object v1

    .line 66
    :cond_3
    move-object v0, p0

    .line 67
    :goto_1
    check-cast p1, Ljava/util/List;

    .line 68
    .line 69
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 70
    .line 71
    .line 72
    invoke-static {p1}, LD1/F;->k(Ljava/util/List;)Ljava/util/List;

    .line 73
    .line 74
    .line 75
    move-result-object p1

    .line 76
    return-object p1
.end method

.method public final m(LS1/c;)Ljava/lang/Object;
    .locals 6

    .line 1
    instance-of v0, p1, LD1/E;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p1

    .line 6
    check-cast v0, LD1/E;

    .line 7
    .line 8
    iget v1, v0, LD1/E;->m:I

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
    iput v1, v0, LD1/E;->m:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, LD1/E;

    .line 21
    .line 22
    invoke-direct {v0, p0, p1}, LD1/E;-><init>(LD1/F;LS1/c;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p1, v0, LD1/E;->k:Ljava/lang/Object;

    .line 26
    .line 27
    sget-object v1, LR1/a;->g:LR1/a;

    .line 28
    .line 29
    iget v2, v0, LD1/E;->m:I

    .line 30
    .line 31
    const/4 v3, 0x2

    .line 32
    const/4 v4, 0x1

    .line 33
    if-eqz v2, :cond_3

    .line 34
    .line 35
    if-eq v2, v4, :cond_2

    .line 36
    .line 37
    if-ne v2, v3, :cond_1

    .line 38
    .line 39
    iget-object v0, v0, LD1/E;->j:Ljava/lang/Object;

    .line 40
    .line 41
    check-cast v0, Ljava/util/Set;

    .line 42
    .line 43
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 44
    .line 45
    .line 46
    goto :goto_2

    .line 47
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 48
    .line 49
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 50
    .line 51
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    throw p1

    .line 55
    :cond_2
    iget-object v2, v0, LD1/E;->j:Ljava/lang/Object;

    .line 56
    .line 57
    check-cast v2, LD1/F;

    .line 58
    .line 59
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 60
    .line 61
    .line 62
    goto :goto_1

    .line 63
    :cond_3
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 64
    .line 65
    .line 66
    iput-object p0, v0, LD1/E;->j:Ljava/lang/Object;

    .line 67
    .line 68
    iput v4, v0, LD1/E;->m:I

    .line 69
    .line 70
    sget-object p1, LD1/F;->e:LD1/w;

    .line 71
    .line 72
    invoke-virtual {p1, v0}, LD1/w;->a(LS1/c;)Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    move-result-object p1

    .line 76
    if-ne p1, v1, :cond_4

    .line 77
    .line 78
    return-object v1

    .line 79
    :cond_4
    move-object v2, p0

    .line 80
    :goto_1
    check-cast p1, Ljava/util/List;

    .line 81
    .line 82
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 83
    .line 84
    .line 85
    invoke-static {p1}, LD1/F;->c(Ljava/util/List;)Ljava/util/Set;

    .line 86
    .line 87
    .line 88
    move-result-object p1

    .line 89
    iput-object p1, v0, LD1/E;->j:Ljava/lang/Object;

    .line 90
    .line 91
    iput v3, v0, LD1/E;->m:I

    .line 92
    .line 93
    sget-object v2, LD1/F;->h:LD1/w;

    .line 94
    .line 95
    invoke-virtual {v2, v0}, LD1/w;->a(LS1/c;)Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    move-result-object v0

    .line 99
    if-ne v0, v1, :cond_5

    .line 100
    .line 101
    return-object v1

    .line 102
    :cond_5
    move-object v5, v0

    .line 103
    move-object v0, p1

    .line 104
    move-object p1, v5

    .line 105
    :goto_2
    check-cast p1, Ljava/util/List;

    .line 106
    .line 107
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    .line 108
    .line 109
    .line 110
    move-result v1

    .line 111
    if-eqz v1, :cond_6

    .line 112
    .line 113
    goto :goto_4

    .line 114
    :cond_6
    new-instance v1, Ljava/util/ArrayList;

    .line 115
    .line 116
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 117
    .line 118
    .line 119
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 120
    .line 121
    .line 122
    move-result-object p1

    .line 123
    :cond_7
    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 124
    .line 125
    .line 126
    move-result v2

    .line 127
    if-eqz v2, :cond_8

    .line 128
    .line 129
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 130
    .line 131
    .line 132
    move-result-object v2

    .line 133
    move-object v3, v2

    .line 134
    check-cast v3, LD1/q;

    .line 135
    .line 136
    iget-object v3, v3, LD1/q;->d:Ljava/lang/String;

    .line 137
    .line 138
    invoke-interface {v0, v3}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    .line 139
    .line 140
    .line 141
    move-result v3

    .line 142
    if-nez v3, :cond_7

    .line 143
    .line 144
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 145
    .line 146
    .line 147
    goto :goto_3

    .line 148
    :cond_8
    move-object p1, v1

    .line 149
    :goto_4
    return-object p1
.end method
