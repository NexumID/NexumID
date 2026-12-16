.class public Lm2/r;
.super Li2/a;
.source "SourceFile"

# interfaces
.implements LS1/d;


# instance fields
.field public final j:LQ1/d;


# direct methods
.method public constructor <init>(LQ1/i;LQ1/d;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, p1, v0}, Li2/a;-><init>(LQ1/i;Z)V

    .line 3
    .line 4
    .line 5
    iput-object p2, p0, Lm2/r;->j:LQ1/d;

    .line 6
    .line 7
    return-void
.end method


# virtual methods
.method public final E()Z
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    return v0
.end method

.method public final e()LS1/d;
    .locals 2

    .line 1
    iget-object v0, p0, Lm2/r;->j:LQ1/d;

    .line 2
    .line 3
    instance-of v1, v0, LS1/d;

    .line 4
    .line 5
    if-eqz v1, :cond_0

    .line 6
    .line 7
    check-cast v0, LS1/d;

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    const/4 v0, 0x0

    .line 11
    :goto_0
    return-object v0
.end method

.method public n(Ljava/lang/Object;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lm2/r;->j:LQ1/d;

    .line 2
    .line 3
    invoke-static {v0}, Ly2/l;->L(LQ1/d;)LQ1/d;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-static {p1}, Li2/u;->m(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    invoke-static {v0, p1}, Lm2/a;->f(LQ1/d;Ljava/lang/Object;)V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method public o(Ljava/lang/Object;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lm2/r;->j:LQ1/d;

    .line 2
    .line 3
    invoke-static {p1}, Li2/u;->m(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-interface {v0, p1}, LQ1/d;->i(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method
