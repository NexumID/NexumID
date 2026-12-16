.class public final Lw2/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LD2/F;


# instance fields
.field public final g:LD2/q;

.field public h:Z

.field public final synthetic i:Lu2/p;


# direct methods
.method public constructor <init>(Lu2/p;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lw2/b;->i:Lu2/p;

    .line 5
    .line 6
    new-instance v0, LD2/q;

    .line 7
    .line 8
    iget-object p1, p1, Lu2/p;->e:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast p1, LD2/A;

    .line 11
    .line 12
    iget-object p1, p1, LD2/A;->g:LD2/F;

    .line 13
    .line 14
    invoke-interface {p1}, LD2/F;->b()LD2/J;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    invoke-direct {v0, p1}, LD2/q;-><init>(LD2/J;)V

    .line 19
    .line 20
    .line 21
    iput-object v0, p0, Lw2/b;->g:LD2/q;

    .line 22
    .line 23
    return-void
.end method


# virtual methods
.method public final b()LD2/J;
    .locals 1

    .line 1
    iget-object v0, p0, Lw2/b;->g:LD2/q;

    .line 2
    .line 3
    return-object v0
.end method

.method public final declared-synchronized close()V
    .locals 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Lw2/b;->h:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3
    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    monitor-exit p0

    .line 7
    return-void

    .line 8
    :cond_0
    const/4 v0, 0x1

    .line 9
    :try_start_1
    iput-boolean v0, p0, Lw2/b;->h:Z

    .line 10
    .line 11
    iget-object v0, p0, Lw2/b;->i:Lu2/p;

    .line 12
    .line 13
    iget-object v0, v0, Lu2/p;->e:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast v0, LD2/A;

    .line 16
    .line 17
    const-string v1, "0\r\n\r\n"

    .line 18
    .line 19
    invoke-virtual {v0, v1}, LD2/A;->m(Ljava/lang/String;)LD2/i;

    .line 20
    .line 21
    .line 22
    iget-object v0, p0, Lw2/b;->i:Lu2/p;

    .line 23
    .line 24
    iget-object v1, p0, Lw2/b;->g:LD2/q;

    .line 25
    .line 26
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 27
    .line 28
    .line 29
    iget-object v0, v1, LD2/q;->e:LD2/J;

    .line 30
    .line 31
    sget-object v2, LD2/J;->d:LD2/I;

    .line 32
    .line 33
    iput-object v2, v1, LD2/q;->e:LD2/J;

    .line 34
    .line 35
    invoke-virtual {v0}, LD2/J;->a()LD2/J;

    .line 36
    .line 37
    .line 38
    invoke-virtual {v0}, LD2/J;->b()LD2/J;

    .line 39
    .line 40
    .line 41
    iget-object v0, p0, Lw2/b;->i:Lu2/p;

    .line 42
    .line 43
    const/4 v1, 0x3

    .line 44
    iput v1, v0, Lu2/p;->a:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 45
    .line 46
    monitor-exit p0

    .line 47
    return-void

    .line 48
    :catchall_0
    move-exception v0

    .line 49
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 50
    throw v0
.end method

.method public final declared-synchronized flush()V
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Lw2/b;->h:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3
    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    monitor-exit p0

    .line 7
    return-void

    .line 8
    :cond_0
    :try_start_1
    iget-object v0, p0, Lw2/b;->i:Lu2/p;

    .line 9
    .line 10
    iget-object v0, v0, Lu2/p;->e:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast v0, LD2/A;

    .line 13
    .line 14
    invoke-virtual {v0}, LD2/A;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 15
    .line 16
    .line 17
    monitor-exit p0

    .line 18
    return-void

    .line 19
    :catchall_0
    move-exception v0

    .line 20
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 21
    throw v0
.end method

.method public final r(LD2/h;J)V
    .locals 4

    .line 1
    const-string v0, "source"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-boolean v0, p0, Lw2/b;->h:Z

    .line 7
    .line 8
    const-string v1, "closed"

    .line 9
    .line 10
    if-nez v0, :cond_2

    .line 11
    .line 12
    const-wide/16 v2, 0x0

    .line 13
    .line 14
    cmp-long v0, p2, v2

    .line 15
    .line 16
    if-nez v0, :cond_0

    .line 17
    .line 18
    return-void

    .line 19
    :cond_0
    iget-object v0, p0, Lw2/b;->i:Lu2/p;

    .line 20
    .line 21
    iget-object v2, v0, Lu2/p;->e:Ljava/lang/Object;

    .line 22
    .line 23
    check-cast v2, LD2/A;

    .line 24
    .line 25
    iget-boolean v3, v2, LD2/A;->i:Z

    .line 26
    .line 27
    if-nez v3, :cond_1

    .line 28
    .line 29
    iget-object v1, v2, LD2/A;->h:LD2/h;

    .line 30
    .line 31
    invoke-virtual {v1, p2, p3}, LD2/h;->H(J)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {v2}, LD2/A;->a()LD2/i;

    .line 35
    .line 36
    .line 37
    iget-object v0, v0, Lu2/p;->e:Ljava/lang/Object;

    .line 38
    .line 39
    check-cast v0, LD2/A;

    .line 40
    .line 41
    const-string v1, "\r\n"

    .line 42
    .line 43
    invoke-virtual {v0, v1}, LD2/A;->m(Ljava/lang/String;)LD2/i;

    .line 44
    .line 45
    .line 46
    invoke-virtual {v0, p1, p2, p3}, LD2/A;->r(LD2/h;J)V

    .line 47
    .line 48
    .line 49
    invoke-virtual {v0, v1}, LD2/A;->m(Ljava/lang/String;)LD2/i;

    .line 50
    .line 51
    .line 52
    return-void

    .line 53
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 54
    .line 55
    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 56
    .line 57
    .line 58
    throw p1

    .line 59
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 60
    .line 61
    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    throw p1
.end method
