.class public abstract LQ1/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LQ1/g;


# instance fields
.field public final g:LQ1/h;


# direct methods
.method public constructor <init>(LQ1/h;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, LQ1/a;->g:LQ1/h;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;LY1/p;)Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-interface {p2, p1, p0}, LY1/p;->h(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    return-object p1
.end method

.method public f(LQ1/h;)LQ1/i;
    .locals 0

    .line 1
    invoke-static {p0, p1}, Ly2/d;->D(LQ1/g;LQ1/h;)LQ1/i;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    return-object p1
.end method

.method public final getKey()LQ1/h;
    .locals 1

    .line 1
    iget-object v0, p0, LQ1/a;->g:LQ1/h;

    .line 2
    .line 3
    return-object v0
.end method

.method public final k(LQ1/i;)LQ1/i;
    .locals 0

    .line 1
    invoke-static {p0, p1}, Ly2/d;->F(LQ1/g;LQ1/i;)LQ1/i;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    return-object p1
.end method

.method public l(LQ1/h;)LQ1/g;
    .locals 0

    .line 1
    invoke-static {p0, p1}, Ly2/d;->t(LQ1/g;LQ1/h;)LQ1/g;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    return-object p1
.end method
