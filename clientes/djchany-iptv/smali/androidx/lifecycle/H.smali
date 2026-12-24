.class public abstract Landroidx/lifecycle/H;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/M;


# static fields
.field public static final b:LB2/a;

.field public static final c:LB2/a;

.field public static final d:LB2/a;

.field public static final e:LB2/a;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, LB2/a;

    .line 2
    .line 3
    const/16 v1, 0x18

    .line 4
    .line 5
    invoke-direct {v0, v1}, LB2/a;-><init>(I)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Landroidx/lifecycle/H;->b:LB2/a;

    .line 9
    .line 10
    new-instance v0, LB2/a;

    .line 11
    .line 12
    const/16 v1, 0x19

    .line 13
    .line 14
    invoke-direct {v0, v1}, LB2/a;-><init>(I)V

    .line 15
    .line 16
    .line 17
    sput-object v0, Landroidx/lifecycle/H;->c:LB2/a;

    .line 18
    .line 19
    new-instance v0, LB2/a;

    .line 20
    .line 21
    const/16 v1, 0x17

    .line 22
    .line 23
    invoke-direct {v0, v1}, LB2/a;-><init>(I)V

    .line 24
    .line 25
    .line 26
    sput-object v0, Landroidx/lifecycle/H;->d:LB2/a;

    .line 27
    .line 28
    new-instance v0, LB2/a;

    .line 29
    .line 30
    const/16 v1, 0x1b

    .line 31
    .line 32
    invoke-direct {v0, v1}, LB2/a;-><init>(I)V

    .line 33
    .line 34
    .line 35
    sput-object v0, Landroidx/lifecycle/H;->e:LB2/a;

    .line 36
    .line 37
    return-void
.end method

.method public static final c(Landroidx/lifecycle/L;Li1/d;LB0/e;)V
    .locals 1

    .line 1
    const-string v0, "registry"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    const-string p1, "lifecycle"

    .line 7
    .line 8
    invoke-static {p2, p1}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    const-string p1, "androidx.lifecycle.savedstate.vm.tag"

    .line 12
    .line 13
    iget-object p0, p0, Landroidx/lifecycle/L;->a:LT/a;

    .line 14
    .line 15
    if-eqz p0, :cond_0

    .line 16
    .line 17
    iget-object p2, p0, LT/a;->a:LT/b;

    .line 18
    .line 19
    monitor-enter p2

    .line 20
    :try_start_0
    iget-object p0, p0, LT/a;->b:Ljava/util/LinkedHashMap;

    .line 21
    .line 22
    invoke-virtual {p0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    check-cast p0, Ljava/lang/AutoCloseable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 27
    .line 28
    monitor-exit p2

    .line 29
    goto :goto_0

    .line 30
    :catchall_0
    move-exception p0

    .line 31
    monitor-exit p2

    .line 32
    throw p0

    .line 33
    :cond_0
    const/4 p0, 0x0

    .line 34
    :goto_0
    check-cast p0, Landroidx/lifecycle/G;

    .line 35
    .line 36
    return-void
.end method

.method public static final d(Landroidx/lifecycle/u;)Landroidx/lifecycle/p;
    .locals 5

    .line 1
    const-string v0, "<this>"

    .line 2
    .line 3
    invoke-static {p0, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    invoke-interface {p0}, Landroidx/lifecycle/u;->d()LB0/e;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    invoke-static {p0, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    :goto_0
    iget-object v0, p0, LB0/e;->a:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast v0, Ljava/util/concurrent/atomic/AtomicReference;

    .line 16
    .line 17
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    check-cast v1, Landroidx/lifecycle/p;

    .line 22
    .line 23
    if-eqz v1, :cond_0

    .line 24
    .line 25
    goto :goto_1

    .line 26
    :cond_0
    new-instance v1, Landroidx/lifecycle/p;

    .line 27
    .line 28
    new-instance v2, Li2/g0;

    .line 29
    .line 30
    const/4 v3, 0x0

    .line 31
    invoke-direct {v2, v3}, Li2/U;-><init>(Li2/S;)V

    .line 32
    .line 33
    .line 34
    sget-object v4, Li2/C;->a:Lo2/e;

    .line 35
    .line 36
    sget-object v4, Lm2/n;->a:Lj2/c;

    .line 37
    .line 38
    iget-object v4, v4, Lj2/c;->l:Lj2/c;

    .line 39
    .line 40
    invoke-static {v2, v4}, Ly2/d;->F(LQ1/g;LQ1/i;)LQ1/i;

    .line 41
    .line 42
    .line 43
    move-result-object v2

    .line 44
    invoke-direct {v1, p0, v2}, Landroidx/lifecycle/p;-><init>(LB0/e;LQ1/i;)V

    .line 45
    .line 46
    .line 47
    :cond_1
    invoke-virtual {v0, v3, v1}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 48
    .line 49
    .line 50
    move-result v2

    .line 51
    if-eqz v2, :cond_2

    .line 52
    .line 53
    sget-object p0, Li2/C;->a:Lo2/e;

    .line 54
    .line 55
    sget-object p0, Lm2/n;->a:Lj2/c;

    .line 56
    .line 57
    iget-object p0, p0, Lj2/c;->l:Lj2/c;

    .line 58
    .line 59
    new-instance v0, Landroidx/lifecycle/o;

    .line 60
    .line 61
    invoke-direct {v0, v1, v3}, Landroidx/lifecycle/o;-><init>(Landroidx/lifecycle/p;LQ1/d;)V

    .line 62
    .line 63
    .line 64
    const/4 v2, 0x2

    .line 65
    invoke-static {v1, p0, v0, v2}, Li2/u;->l(Li2/r;Lj2/c;LY1/p;I)Li2/f0;

    .line 66
    .line 67
    .line 68
    :goto_1
    return-object v1

    .line 69
    :cond_2
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    move-result-object v2

    .line 73
    if-eqz v2, :cond_1

    .line 74
    .line 75
    goto :goto_0
.end method

.method public static final f(Landroidx/lifecycle/O;)Landroidx/lifecycle/J;
    .locals 7

    .line 1
    new-instance v0, LB2/a;

    .line 2
    .line 3
    const/16 v1, 0x1a

    .line 4
    .line 5
    invoke-direct {v0, v1}, LB2/a;-><init>(I)V

    .line 6
    .line 7
    .line 8
    invoke-interface {p0}, Landroidx/lifecycle/O;->c()Landroidx/lifecycle/N;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    instance-of v2, p0, Landroidx/lifecycle/i;

    .line 13
    .line 14
    if-eqz v2, :cond_2

    .line 15
    .line 16
    check-cast p0, Landroidx/lifecycle/i;

    .line 17
    .line 18
    check-cast p0, Lb/l;

    .line 19
    .line 20
    new-instance v2, LS/b;

    .line 21
    .line 22
    sget-object v3, LS/a;->b:LS/a;

    .line 23
    .line 24
    invoke-direct {v2, v3}, LS/b;-><init>(LB0/e;)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {p0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    .line 28
    .line 29
    .line 30
    move-result-object v3

    .line 31
    iget-object v4, v2, LB0/e;->a:Ljava/lang/Object;

    .line 32
    .line 33
    check-cast v4, Ljava/util/LinkedHashMap;

    .line 34
    .line 35
    if-eqz v3, :cond_0

    .line 36
    .line 37
    sget-object v3, Landroidx/lifecycle/H;->e:LB2/a;

    .line 38
    .line 39
    invoke-virtual {p0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    .line 40
    .line 41
    .line 42
    move-result-object v5

    .line 43
    const-string v6, "application"

    .line 44
    .line 45
    invoke-static {v5, v6}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    invoke-interface {v4, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    :cond_0
    sget-object v3, Landroidx/lifecycle/H;->b:LB2/a;

    .line 52
    .line 53
    invoke-interface {v4, v3, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    sget-object v3, Landroidx/lifecycle/H;->c:LB2/a;

    .line 57
    .line 58
    invoke-interface {v4, v3, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    if-eqz p0, :cond_1

    .line 66
    .line 67
    invoke-virtual {p0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    .line 68
    .line 69
    .line 70
    move-result-object p0

    .line 71
    goto :goto_0

    .line 72
    :cond_1
    const/4 p0, 0x0

    .line 73
    :goto_0
    if-eqz p0, :cond_3

    .line 74
    .line 75
    sget-object v3, Landroidx/lifecycle/H;->d:LB2/a;

    .line 76
    .line 77
    invoke-interface {v4, v3, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    goto :goto_1

    .line 81
    :cond_2
    sget-object v2, LS/a;->b:LS/a;

    .line 82
    .line 83
    :cond_3
    :goto_1
    const-string p0, "defaultCreationExtras"

    .line 84
    .line 85
    invoke-static {v2, p0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 86
    .line 87
    .line 88
    new-instance p0, LE/o;

    .line 89
    .line 90
    invoke-direct {p0, v1, v0, v2}, LE/o;-><init>(Landroidx/lifecycle/N;Landroidx/lifecycle/M;LB0/e;)V

    .line 91
    .line 92
    .line 93
    const-class v0, Landroidx/lifecycle/J;

    .line 94
    .line 95
    invoke-static {v0}, LZ1/n;->a(Ljava/lang/Class;)LZ1/d;

    .line 96
    .line 97
    .line 98
    move-result-object v0

    .line 99
    const-string v1, "androidx.lifecycle.internal.SavedStateHandlesVM"

    .line 100
    .line 101
    invoke-virtual {p0, v0, v1}, LE/o;->z(LZ1/d;Ljava/lang/String;)Landroidx/lifecycle/L;

    .line 102
    .line 103
    .line 104
    move-result-object p0

    .line 105
    check-cast p0, Landroidx/lifecycle/J;

    .line 106
    .line 107
    return-object p0
.end method
