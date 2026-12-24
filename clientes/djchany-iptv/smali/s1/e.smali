.class public final Ls1/e;
.super LS1/c;
.source "SourceFile"


# instance fields
.field public j:Ls1/h;

.field public k:Ln1/b;

.field public l:Lx1/i;

.field public m:Ljava/lang/Object;

.field public n:Lx1/m;

.field public o:Ln1/c;

.field public p:I

.field public synthetic q:Ljava/lang/Object;

.field public final synthetic r:Ls1/h;

.field public s:I


# direct methods
.method public constructor <init>(Ls1/h;LS1/c;)V
    .locals 0

    .line 1
    iput-object p1, p0, Ls1/e;->r:Ls1/h;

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
    .locals 7

    .line 1
    iput-object p1, p0, Ls1/e;->q:Ljava/lang/Object;

    .line 2
    .line 3
    iget p1, p0, Ls1/e;->s:I

    .line 4
    .line 5
    const/high16 v0, -0x80000000

    .line 6
    .line 7
    or-int/2addr p1, v0

    .line 8
    iput p1, p0, Ls1/e;->s:I

    .line 9
    .line 10
    const/4 v4, 0x0

    .line 11
    const/4 v5, 0x0

    .line 12
    iget-object v0, p0, Ls1/e;->r:Ls1/h;

    .line 13
    .line 14
    const/4 v1, 0x0

    .line 15
    const/4 v2, 0x0

    .line 16
    const/4 v3, 0x0

    .line 17
    move-object v6, p0

    .line 18
    invoke-virtual/range {v0 .. v6}, Ls1/h;->c(Ln1/b;Lx1/i;Ljava/lang/Object;Lx1/m;Ln1/c;LS1/c;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    return-object p1
.end method
