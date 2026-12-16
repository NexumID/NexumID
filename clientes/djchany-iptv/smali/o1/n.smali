.class public abstract Lo1/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/io/Closeable;


# virtual methods
.method public abstract a()J
.end method

.method public abstract c()Lq2/p;
.end method

.method public close()V
    .locals 1

    .line 1
    invoke-virtual {p0}, Lo1/n;->f()LD2/j;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lr2/b;->c(Ljava/io/Closeable;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public abstract d()Lj/e;
.end method

.method public abstract f()LD2/j;
.end method

.method public h()Ljava/lang/String;
    .locals 8

    .line 1
    invoke-virtual {p0}, Lo1/n;->f()LD2/j;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    :try_start_0
    invoke-virtual {p0}, Lo1/n;->c()Lq2/p;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    const/4 v2, 0x0

    .line 10
    if-eqz v1, :cond_3

    .line 11
    .line 12
    sget-object v3, Lh2/a;->a:Ljava/nio/charset/Charset;

    .line 13
    .line 14
    iget-object v1, v1, Lq2/p;->b:[Ljava/lang/String;

    .line 15
    .line 16
    array-length v4, v1

    .line 17
    add-int/lit8 v4, v4, -0x1

    .line 18
    .line 19
    const/4 v5, 0x2

    .line 20
    const/4 v6, 0x0

    .line 21
    invoke-static {v6, v4, v5}, Ly2/d;->x(III)I

    .line 22
    .line 23
    .line 24
    move-result v4

    .line 25
    if-ltz v4, :cond_1

    .line 26
    .line 27
    :goto_0
    aget-object v5, v1, v6

    .line 28
    .line 29
    const-string v7, "charset"

    .line 30
    .line 31
    invoke-static {v5, v7}, Lh2/o;->w0(Ljava/lang/String;Ljava/lang/String;)Z

    .line 32
    .line 33
    .line 34
    move-result v5

    .line 35
    if-eqz v5, :cond_0

    .line 36
    .line 37
    add-int/lit8 v6, v6, 0x1

    .line 38
    .line 39
    aget-object v1, v1, v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 40
    .line 41
    goto :goto_1

    .line 42
    :cond_0
    if-eq v6, v4, :cond_1

    .line 43
    .line 44
    add-int/lit8 v6, v6, 0x2

    .line 45
    .line 46
    goto :goto_0

    .line 47
    :cond_1
    move-object v1, v2

    .line 48
    :goto_1
    if-nez v1, :cond_2

    .line 49
    .line 50
    goto :goto_2

    .line 51
    :cond_2
    :try_start_1
    invoke-static {v1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    .line 52
    .line 53
    .line 54
    move-result-object v3
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 55
    goto :goto_2

    .line 56
    :catch_0
    nop

    .line 57
    :goto_2
    if-nez v3, :cond_4

    .line 58
    .line 59
    :cond_3
    :try_start_2
    sget-object v3, Lh2/a;->a:Ljava/nio/charset/Charset;

    .line 60
    .line 61
    :cond_4
    invoke-static {v0, v3}, Lr2/b;->r(LD2/j;Ljava/nio/charset/Charset;)Ljava/nio/charset/Charset;

    .line 62
    .line 63
    .line 64
    move-result-object v1

    .line 65
    invoke-interface {v0, v1}, LD2/j;->s(Ljava/nio/charset/Charset;)Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 69
    invoke-static {v0, v2}, Ly2/d;->g(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 70
    .line 71
    .line 72
    return-object v1

    .line 73
    :catchall_0
    move-exception v1

    .line 74
    :try_start_3
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 75
    :catchall_1
    move-exception v2

    .line 76
    invoke-static {v0, v1}, Ly2/d;->g(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 77
    .line 78
    .line 79
    throw v2
.end method
