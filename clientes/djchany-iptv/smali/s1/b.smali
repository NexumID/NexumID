.class public final Ls1/b;
.super LS1/c;
.source "SourceFile"


# instance fields
.field public j:Ls1/h;

.field public k:Lr1/m;

.field public l:Ln1/b;

.field public m:Lx1/i;

.field public n:Ljava/lang/Object;

.field public o:Lx1/m;

.field public p:Ln1/c;

.field public q:I

.field public synthetic r:Ljava/lang/Object;

.field public final synthetic s:Ls1/h;

.field public t:I


# direct methods
.method public constructor <init>(Ls1/h;LS1/c;)V
    .locals 0

    .line 1
    iput-object p1, p0, Ls1/b;->s:Ls1/h;

    .line 2
    .line 3
    invoke-direct {p0, p2}, LS1/c;-><init>(LQ1/d;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final l(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    .line 1
    iput-object p1, p0, Ls1/b;->r:Ljava/lang/Object;

    .line 2
    .line 3
    iget p1, p0, Ls1/b;->t:I

    .line 4
    .line 5
    const/high16 v0, -0x80000000

    .line 6
    .line 7
    or-int/2addr p1, v0

    .line 8
    iput p1, p0, Ls1/b;->t:I

    .line 9
    .line 10
    const/4 v3, 0x0

    .line 11
    const/4 v4, 0x0

    .line 12
    iget-object v0, p0, Ls1/b;->s:Ls1/h;

    .line 13
    .line 14
    const/4 v1, 0x0

    .line 15
    const/4 v2, 0x0

    .line 16
    const/4 v5, 0x0

    .line 17
    const/4 v6, 0x0

    .line 18
    move-object v7, p0

    .line 19
    invoke-static/range {v0 .. v7}, Ls1/h;->a(Ls1/h;Lr1/m;Ln1/b;Lx1/i;Ljava/lang/Object;Lx1/m;Ln1/c;LS1/c;)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    return-object p1
.end method
