.class public final LE1/m;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroidx/lifecycle/p;

.field public final b:J

.field public c:Li2/f0;


# direct methods
.method public constructor <init>(Landroidx/lifecycle/p;J)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, LE1/m;->a:Landroidx/lifecycle/p;

    .line 5
    .line 6
    iput-wide p2, p0, LE1/m;->b:J

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final a(LY1/l;)V
    .locals 3

    .line 1
    iget-object v0, p0, LE1/m;->c:Li2/f0;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-static {v0}, Li2/u;->b(Li2/S;)V

    .line 6
    .line 7
    .line 8
    :cond_0
    new-instance v0, LE1/l;

    .line 9
    .line 10
    const/4 v1, 0x0

    .line 11
    invoke-direct {v0, p0, p1, v1}, LE1/l;-><init>(LE1/m;LY1/l;LQ1/d;)V

    .line 12
    .line 13
    .line 14
    iget-object p1, p0, LE1/m;->a:Landroidx/lifecycle/p;

    .line 15
    .line 16
    const/4 v2, 0x3

    .line 17
    invoke-static {p1, v1, v0, v2}, Li2/u;->l(Li2/r;Lj2/c;LY1/p;I)Li2/f0;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    iput-object p1, p0, LE1/m;->c:Li2/f0;

    .line 22
    .line 23
    return-void
.end method
