.class public final Lr0/n;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final d:Lc1/e;

.field public static final e:Lc1/e;

.field public static final f:Lc1/e;


# instance fields
.field public final a:Ls0/a;

.field public b:Lr0/j;

.field public c:Ljava/io/IOException;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 1
    new-instance v0, Lc1/e;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    .line 5
    .line 6
    .line 7
    .line 8
    .line 9
    const/4 v4, 0x0

    .line 10
    invoke-direct {v0, v1, v2, v3, v4}, Lc1/e;-><init>(IJZ)V

    .line 11
    .line 12
    .line 13
    sput-object v0, Lr0/n;->d:Lc1/e;

    .line 14
    .line 15
    new-instance v0, Lc1/e;

    .line 16
    .line 17
    const/4 v1, 0x2

    .line 18
    const/4 v4, 0x0

    .line 19
    invoke-direct {v0, v1, v2, v3, v4}, Lc1/e;-><init>(IJZ)V

    .line 20
    .line 21
    .line 22
    sput-object v0, Lr0/n;->e:Lc1/e;

    .line 23
    .line 24
    new-instance v0, Lc1/e;

    .line 25
    .line 26
    const/4 v1, 0x3

    .line 27
    invoke-direct {v0, v1, v2, v3, v4}, Lc1/e;-><init>(IJZ)V

    .line 28
    .line 29
    .line 30
    sput-object v0, Lr0/n;->f:Lc1/e;

    .line 31
    .line 32
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 1
    const-string v0, "ExoPlayer:Loader:"

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2
    sget v0, LY/x;->a:I

    .line 3
    new-instance v0, LM/a;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p1}, LM/a;-><init>(ILjava/lang/String;)V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    .line 4
    new-instance v0, Li0/a;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Li0/a;-><init>(I)V

    .line 5
    new-instance v1, Ls0/a;

    invoke-direct {v1, p1, v0}, Ls0/a;-><init>(Ljava/util/concurrent/ExecutorService;Li0/a;)V

    .line 6
    invoke-direct {p0, v1}, Lr0/n;-><init>(Ls0/a;)V

    return-void
.end method

.method public constructor <init>(Ls0/a;)V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    iput-object p1, p0, Lr0/n;->a:Ls0/a;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    .line 1
    iget-object v0, p0, Lr0/n;->b:Lr0/j;

    .line 2
    .line 3
    invoke-static {v0}, LY/l;->j(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-virtual {v0, v1}, Lr0/j;->a(Z)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public final b()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lr0/n;->b:Lr0/j;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    const/4 v0, 0x1

    .line 6
    goto :goto_0

    .line 7
    :cond_0
    const/4 v0, 0x0

    .line 8
    :goto_0
    return v0
.end method

.method public final c(Lr0/l;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lr0/n;->b:Lr0/j;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    const/4 v1, 0x1

    .line 6
    invoke-virtual {v0, v1}, Lr0/j;->a(Z)V

    .line 7
    .line 8
    .line 9
    :cond_0
    iget-object v0, p0, Lr0/n;->a:Ls0/a;

    .line 10
    .line 11
    if-eqz p1, :cond_1

    .line 12
    .line 13
    new-instance v1, LB/b;

    .line 14
    .line 15
    const/16 v2, 0xa

    .line 16
    .line 17
    invoke-direct {v1, v2, p1}, LB/b;-><init>(ILjava/lang/Object;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {v0, v1}, Ls0/a;->execute(Ljava/lang/Runnable;)V

    .line 21
    .line 22
    .line 23
    :cond_1
    iget-object p1, v0, Ls0/a;->h:Li0/a;

    .line 24
    .line 25
    iget-object p1, v0, Ls0/a;->g:Ljava/util/concurrent/ExecutorService;

    .line 26
    .line 27
    invoke-interface {p1}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 28
    .line 29
    .line 30
    return-void
.end method

.method public final d(Lr0/k;Lr0/i;I)J
    .locals 11

    .line 1
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    .line 2
    .line 3
    .line 4
    move-result-object v2

    .line 5
    invoke-static {v2}, LY/l;->j(Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    const/4 v0, 0x0

    .line 9
    iput-object v0, p0, Lr0/n;->c:Ljava/io/IOException;

    .line 10
    .line 11
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 12
    .line 13
    .line 14
    move-result-wide v8

    .line 15
    new-instance v10, Lr0/j;

    .line 16
    .line 17
    move-object v0, v10

    .line 18
    move-object v1, p0

    .line 19
    move-object v3, p1

    .line 20
    move-object v4, p2

    .line 21
    move v5, p3

    .line 22
    move-wide v6, v8

    .line 23
    invoke-direct/range {v0 .. v7}, Lr0/j;-><init>(Lr0/n;Landroid/os/Looper;Lr0/k;Lr0/i;IJ)V

    .line 24
    .line 25
    .line 26
    iget-object p1, p0, Lr0/n;->b:Lr0/j;

    .line 27
    .line 28
    if-nez p1, :cond_0

    .line 29
    .line 30
    const/4 p1, 0x1

    .line 31
    goto :goto_0

    .line 32
    :cond_0
    const/4 p1, 0x0

    .line 33
    :goto_0
    invoke-static {p1}, LY/l;->i(Z)V

    .line 34
    .line 35
    .line 36
    iput-object v10, p0, Lr0/n;->b:Lr0/j;

    .line 37
    .line 38
    invoke-virtual {v10}, Lr0/j;->b()V

    .line 39
    .line 40
    .line 41
    return-wide v8
.end method
