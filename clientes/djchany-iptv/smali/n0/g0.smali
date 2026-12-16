.class public abstract Ln0/g0;
.super Ln0/k;
.source "SourceFile"


# instance fields
.field public final k:Ln0/a;


# direct methods
.method public constructor <init>(Ln0/a;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ln0/k;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Ln0/g0;->k:Ln0/a;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public A()V
    .locals 0

    .line 1
    invoke-virtual {p0}, Ln0/g0;->z()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public final f()LV/T;
    .locals 1

    .line 1
    iget-object v0, p0, Ln0/g0;->k:Ln0/a;

    .line 2
    .line 3
    invoke-virtual {v0}, Ln0/a;->f()LV/T;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    return-object v0
.end method

.method public final g()LV/z;
    .locals 1

    .line 1
    iget-object v0, p0, Ln0/g0;->k:Ln0/a;

    .line 2
    .line 3
    invoke-virtual {v0}, Ln0/a;->g()LV/z;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    return-object v0
.end method

.method public final h()Z
    .locals 1

    .line 1
    iget-object v0, p0, Ln0/g0;->k:Ln0/a;

    .line 2
    .line 3
    invoke-virtual {v0}, Ln0/a;->h()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    return v0
.end method

.method public final k(La0/z;)V
    .locals 0

    .line 1
    iput-object p1, p0, Ln0/k;->j:La0/z;

    .line 2
    .line 3
    const/4 p1, 0x0

    .line 4
    invoke-static {p1}, LY/x;->m(Lt0/f;)Landroid/os/Handler;

    .line 5
    .line 6
    .line 7
    move-result-object p1

    .line 8
    iput-object p1, p0, Ln0/k;->i:Landroid/os/Handler;

    .line 9
    .line 10
    invoke-virtual {p0}, Ln0/g0;->A()V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public r(LV/z;)V
    .locals 1

    .line 1
    iget-object v0, p0, Ln0/g0;->k:Ln0/a;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Ln0/a;->r(LV/z;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final s(Ljava/lang/Object;Ln0/A;)Ln0/A;
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/Void;

    .line 2
    .line 3
    invoke-virtual {p0, p2}, Ln0/g0;->x(Ln0/A;)Ln0/A;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    return-object p1
.end method

.method public final t(JLjava/lang/Object;)J
    .locals 0

    .line 1
    check-cast p3, Ljava/lang/Void;

    .line 2
    .line 3
    return-wide p1
.end method

.method public final u(ILjava/lang/Object;)I
    .locals 0

    .line 1
    check-cast p2, Ljava/lang/Void;

    .line 2
    .line 3
    return p1
.end method

.method public final v(Ljava/lang/Object;Ln0/a;LV/T;)V
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/Void;

    .line 2
    .line 3
    invoke-virtual {p0, p3}, Ln0/g0;->y(LV/T;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public x(Ln0/A;)Ln0/A;
    .locals 0

    .line 1
    return-object p1
.end method

.method public abstract y(LV/T;)V
.end method

.method public final z()V
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    iget-object v1, p0, Ln0/g0;->k:Ln0/a;

    .line 3
    .line 4
    invoke-virtual {p0, v0, v1}, Ln0/k;->w(Ljava/lang/Object;Ln0/a;)V

    .line 5
    .line 6
    .line 7
    return-void
.end method
