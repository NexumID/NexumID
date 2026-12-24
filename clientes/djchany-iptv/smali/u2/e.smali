.class public final Lu2/e;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lu2/j;

.field public final b:Lu2/f;

.field public final c:Lv2/d;

.field public d:Z

.field public final e:Lu2/m;


# direct methods
.method public constructor <init>(Lu2/j;Lu2/f;Lv2/d;)V
    .locals 1

    .line 1
    const-string v0, "call"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    const-string v0, "finder"

    .line 7
    .line 8
    invoke-static {p2, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    .line 13
    .line 14
    iput-object p1, p0, Lu2/e;->a:Lu2/j;

    .line 15
    .line 16
    iput-object p2, p0, Lu2/e;->b:Lu2/f;

    .line 17
    .line 18
    iput-object p3, p0, Lu2/e;->c:Lv2/d;

    .line 19
    .line 20
    invoke-interface {p3}, Lv2/d;->h()Lu2/m;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    iput-object p1, p0, Lu2/e;->e:Lu2/m;

    .line 25
    .line 26
    return-void
.end method


# virtual methods
.method public final a(ZZLjava/io/IOException;)Ljava/io/IOException;
    .locals 2

    .line 1
    if-eqz p3, :cond_0

    .line 2
    .line 3
    invoke-virtual {p0, p3}, Lu2/e;->d(Ljava/io/IOException;)V

    .line 4
    .line 5
    .line 6
    :cond_0
    const-string v0, "call"

    .line 7
    .line 8
    iget-object v1, p0, Lu2/e;->a:Lu2/j;

    .line 9
    .line 10
    if-eqz p2, :cond_2

    .line 11
    .line 12
    if-eqz p3, :cond_1

    .line 13
    .line 14
    invoke-static {v1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_1
    invoke-static {v1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    :cond_2
    :goto_0
    if-eqz p1, :cond_4

    .line 22
    .line 23
    if-eqz p3, :cond_3

    .line 24
    .line 25
    invoke-static {v1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    goto :goto_1

    .line 29
    :cond_3
    invoke-static {v1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    :cond_4
    :goto_1
    invoke-virtual {v1, p0, p2, p1, p3}, Lu2/j;->i(Lu2/e;ZZLjava/io/IOException;)Ljava/io/IOException;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    return-object p1
.end method

.method public final b(Lq2/v;)Lq2/w;
    .locals 8

    .line 1
    iget-object v0, p0, Lu2/e;->c:Lv2/d;

    .line 2
    .line 3
    :try_start_0
    const-string v1, "Content-Type"

    .line 4
    .line 5
    invoke-static {v1, p1}, Lq2/v;->a(Ljava/lang/String;Lq2/v;)Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v3

    .line 9
    invoke-interface {v0, p1}, Lv2/d;->a(Lq2/v;)J

    .line 10
    .line 11
    .line 12
    move-result-wide v4

    .line 13
    invoke-interface {v0, p1}, Lv2/d;->c(Lq2/v;)LD2/H;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    new-instance v0, Lu2/d;

    .line 18
    .line 19
    invoke-direct {v0, p0, p1, v4, v5}, Lu2/d;-><init>(Lu2/e;LD2/H;J)V

    .line 20
    .line 21
    .line 22
    new-instance p1, Lq2/w;

    .line 23
    .line 24
    invoke-static {v0}, Ly2/l;->i(LD2/H;)LD2/B;

    .line 25
    .line 26
    .line 27
    move-result-object v6

    .line 28
    const/4 v7, 0x1

    .line 29
    move-object v2, p1

    .line 30
    invoke-direct/range {v2 .. v7}, Lq2/w;-><init>(Ljava/lang/Object;JLD2/j;I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 31
    .line 32
    .line 33
    return-object p1

    .line 34
    :catch_0
    move-exception p1

    .line 35
    const-string v0, "call"

    .line 36
    .line 37
    iget-object v1, p0, Lu2/e;->a:Lu2/j;

    .line 38
    .line 39
    invoke-static {v1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {p0, p1}, Lu2/e;->d(Ljava/io/IOException;)V

    .line 43
    .line 44
    .line 45
    throw p1
.end method

.method public final c(Z)Lq2/u;
    .locals 2

    .line 1
    :try_start_0
    iget-object v0, p0, Lu2/e;->c:Lv2/d;

    .line 2
    .line 3
    invoke-interface {v0, p1}, Lv2/d;->g(Z)Lq2/u;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    if-eqz p1, :cond_0

    .line 8
    .line 9
    iput-object p0, p1, Lq2/u;->m:Lu2/e;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 10
    .line 11
    :cond_0
    return-object p1

    .line 12
    :catch_0
    move-exception p1

    .line 13
    const-string v0, "call"

    .line 14
    .line 15
    iget-object v1, p0, Lu2/e;->a:Lu2/j;

    .line 16
    .line 17
    invoke-static {v1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {p0, p1}, Lu2/e;->d(Ljava/io/IOException;)V

    .line 21
    .line 22
    .line 23
    throw p1
.end method

.method public final d(Ljava/io/IOException;)V
    .locals 5

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lu2/e;->d:Z

    .line 3
    .line 4
    iget-object v1, p0, Lu2/e;->b:Lu2/f;

    .line 5
    .line 6
    invoke-virtual {v1, p1}, Lu2/f;->c(Ljava/io/IOException;)V

    .line 7
    .line 8
    .line 9
    iget-object v1, p0, Lu2/e;->c:Lv2/d;

    .line 10
    .line 11
    invoke-interface {v1}, Lv2/d;->h()Lu2/m;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    iget-object v2, p0, Lu2/e;->a:Lu2/j;

    .line 16
    .line 17
    monitor-enter v1

    .line 18
    :try_start_0
    const-string v3, "call"

    .line 19
    .line 20
    invoke-static {v2, v3}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    instance-of v3, p1, Lx2/B;

    .line 24
    .line 25
    if-eqz v3, :cond_2

    .line 26
    .line 27
    move-object v3, p1

    .line 28
    check-cast v3, Lx2/B;

    .line 29
    .line 30
    iget v3, v3, Lx2/B;->g:I

    .line 31
    .line 32
    const/16 v4, 0x8

    .line 33
    .line 34
    if-ne v3, v4, :cond_0

    .line 35
    .line 36
    iget p1, v1, Lu2/m;->n:I

    .line 37
    .line 38
    add-int/2addr p1, v0

    .line 39
    iput p1, v1, Lu2/m;->n:I

    .line 40
    .line 41
    if-le p1, v0, :cond_5

    .line 42
    .line 43
    iput-boolean v0, v1, Lu2/m;->j:Z

    .line 44
    .line 45
    iget p1, v1, Lu2/m;->l:I

    .line 46
    .line 47
    add-int/2addr p1, v0

    .line 48
    iput p1, v1, Lu2/m;->l:I

    .line 49
    .line 50
    goto :goto_1

    .line 51
    :catchall_0
    move-exception p1

    .line 52
    goto :goto_2

    .line 53
    :cond_0
    check-cast p1, Lx2/B;

    .line 54
    .line 55
    iget p1, p1, Lx2/B;->g:I

    .line 56
    .line 57
    const/16 v3, 0x9

    .line 58
    .line 59
    if-ne p1, v3, :cond_1

    .line 60
    .line 61
    iget-boolean p1, v2, Lu2/j;->s:Z

    .line 62
    .line 63
    if-nez p1, :cond_5

    .line 64
    .line 65
    :cond_1
    iput-boolean v0, v1, Lu2/m;->j:Z

    .line 66
    .line 67
    iget p1, v1, Lu2/m;->l:I

    .line 68
    .line 69
    add-int/2addr p1, v0

    .line 70
    iput p1, v1, Lu2/m;->l:I

    .line 71
    .line 72
    goto :goto_1

    .line 73
    :cond_2
    iget-object v3, v1, Lu2/m;->g:Lx2/o;

    .line 74
    .line 75
    if-eqz v3, :cond_3

    .line 76
    .line 77
    const/4 v3, 0x1

    .line 78
    goto :goto_0

    .line 79
    :cond_3
    const/4 v3, 0x0

    .line 80
    :goto_0
    if-eqz v3, :cond_4

    .line 81
    .line 82
    instance-of v3, p1, Lx2/a;

    .line 83
    .line 84
    if-eqz v3, :cond_5

    .line 85
    .line 86
    :cond_4
    iput-boolean v0, v1, Lu2/m;->j:Z

    .line 87
    .line 88
    iget v3, v1, Lu2/m;->m:I

    .line 89
    .line 90
    if-nez v3, :cond_5

    .line 91
    .line 92
    iget-object v2, v2, Lu2/j;->g:Lq2/r;

    .line 93
    .line 94
    iget-object v3, v1, Lu2/m;->b:Lq2/x;

    .line 95
    .line 96
    invoke-static {v2, v3, p1}, Lu2/m;->d(Lq2/r;Lq2/x;Ljava/io/IOException;)V

    .line 97
    .line 98
    .line 99
    iget p1, v1, Lu2/m;->l:I

    .line 100
    .line 101
    add-int/2addr p1, v0

    .line 102
    iput p1, v1, Lu2/m;->l:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 103
    .line 104
    :cond_5
    :goto_1
    monitor-exit v1

    .line 105
    return-void

    .line 106
    :goto_2
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 107
    throw p1
.end method
