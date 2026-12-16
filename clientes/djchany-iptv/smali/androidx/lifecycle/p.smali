.class public final Landroidx/lifecycle/p;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/s;
.implements Li2/r;


# instance fields
.field public final g:LB0/e;

.field public final h:LQ1/i;


# direct methods
.method public constructor <init>(LB0/e;LQ1/i;)V
    .locals 2

    .line 1
    const-string v0, "coroutineContext"

    .line 2
    .line 3
    invoke-static {p2, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object p1, p0, Landroidx/lifecycle/p;->g:LB0/e;

    .line 10
    .line 11
    iput-object p2, p0, Landroidx/lifecycle/p;->h:LQ1/i;

    .line 12
    .line 13
    invoke-virtual {p1}, LB0/e;->c()Landroidx/lifecycle/n;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    sget-object v0, Landroidx/lifecycle/n;->g:Landroidx/lifecycle/n;

    .line 18
    .line 19
    if-ne p1, v0, :cond_0

    .line 20
    .line 21
    sget-object p1, Li2/p;->h:Li2/p;

    .line 22
    .line 23
    invoke-interface {p2, p1}, LQ1/i;->l(LQ1/h;)LQ1/g;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    check-cast p1, Li2/S;

    .line 28
    .line 29
    if-eqz p1, :cond_0

    .line 30
    .line 31
    check-cast p1, Li2/a0;

    .line 32
    .line 33
    new-instance p2, Li2/T;

    .line 34
    .line 35
    invoke-virtual {p1}, Li2/a0;->r()Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    const/4 v1, 0x0

    .line 40
    invoke-direct {p2, v0, v1, p1}, Li2/T;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Li2/a0;)V

    .line 41
    .line 42
    .line 43
    invoke-virtual {p1, p2}, Li2/a0;->p(Ljava/lang/Object;)Z

    .line 44
    .line 45
    .line 46
    :cond_0
    return-void
.end method


# virtual methods
.method public final b()LQ1/i;
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/lifecycle/p;->h:LQ1/i;

    .line 2
    .line 3
    return-object v0
.end method

.method public final f(Landroidx/lifecycle/u;Landroidx/lifecycle/m;)V
    .locals 2

    .line 1
    iget-object p1, p0, Landroidx/lifecycle/p;->g:LB0/e;

    .line 2
    .line 3
    invoke-virtual {p1}, LB0/e;->c()Landroidx/lifecycle/n;

    .line 4
    .line 5
    .line 6
    move-result-object p2

    .line 7
    sget-object v0, Landroidx/lifecycle/n;->g:Landroidx/lifecycle/n;

    .line 8
    .line 9
    invoke-virtual {p2, v0}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 10
    .line 11
    .line 12
    move-result p2

    .line 13
    if-gtz p2, :cond_0

    .line 14
    .line 15
    invoke-virtual {p1, p0}, LB0/e;->k(Landroidx/lifecycle/t;)V

    .line 16
    .line 17
    .line 18
    sget-object p1, Li2/p;->h:Li2/p;

    .line 19
    .line 20
    iget-object p2, p0, Landroidx/lifecycle/p;->h:LQ1/i;

    .line 21
    .line 22
    invoke-interface {p2, p1}, LQ1/i;->l(LQ1/h;)LQ1/g;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    check-cast p1, Li2/S;

    .line 27
    .line 28
    if-eqz p1, :cond_0

    .line 29
    .line 30
    check-cast p1, Li2/a0;

    .line 31
    .line 32
    new-instance p2, Li2/T;

    .line 33
    .line 34
    invoke-virtual {p1}, Li2/a0;->r()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    const/4 v1, 0x0

    .line 39
    invoke-direct {p2, v0, v1, p1}, Li2/T;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Li2/a0;)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {p1, p2}, Li2/a0;->p(Ljava/lang/Object;)Z

    .line 43
    .line 44
    .line 45
    :cond_0
    return-void
.end method
