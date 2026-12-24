.class public final Ln0/l;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ln0/a0;


# instance fields
.field public final g:Ln0/a0;

.field public final h:LG1/G;


# direct methods
.method public constructor <init>(Ln0/a0;Ljava/util/List;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Ln0/l;->g:Ln0/a0;

    .line 5
    .line 6
    invoke-static {p2}, LG1/G;->j(Ljava/util/Collection;)LG1/G;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    iput-object p1, p0, Ln0/l;->h:LG1/G;

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 1

    .line 1
    iget-object v0, p0, Ln0/l;->g:Ln0/a0;

    .line 2
    .line 3
    invoke-interface {v0}, Ln0/a0;->a()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    return v0
.end method

.method public final b()LG1/G;
    .locals 1

    .line 1
    iget-object v0, p0, Ln0/l;->h:LG1/G;

    .line 2
    .line 3
    return-object v0
.end method

.method public final f()J
    .locals 2

    .line 1
    iget-object v0, p0, Ln0/l;->g:Ln0/a0;

    .line 2
    .line 3
    invoke-interface {v0}, Ln0/a0;->f()J

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    return-wide v0
.end method

.method public final h(Ld0/L;)Z
    .locals 1

    .line 1
    iget-object v0, p0, Ln0/l;->g:Ln0/a0;

    .line 2
    .line 3
    invoke-interface {v0, p1}, Ln0/a0;->h(Ld0/L;)Z

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    return p1
.end method

.method public final p()J
    .locals 2

    .line 1
    iget-object v0, p0, Ln0/l;->g:Ln0/a0;

    .line 2
    .line 3
    invoke-interface {v0}, Ln0/a0;->p()J

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    return-wide v0
.end method

.method public final t(J)V
    .locals 1

    .line 1
    iget-object v0, p0, Ln0/l;->g:Ln0/a0;

    .line 2
    .line 3
    invoke-interface {v0, p1, p2}, Ln0/a0;->t(J)V

    .line 4
    .line 5
    .line 6
    return-void
.end method
