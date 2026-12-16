.class public final Ls1/f;
.super LS1/c;
.source "SourceFile"


# instance fields
.field public j:Ls1/h;

.field public k:Ls1/j;

.field public synthetic l:Ljava/lang/Object;

.field public final synthetic m:Ls1/h;

.field public n:I


# direct methods
.method public constructor <init>(Ls1/h;LS1/c;)V
    .locals 0

    .line 1
    iput-object p1, p0, Ls1/f;->m:Ls1/h;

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
    .locals 1

    .line 1
    iput-object p1, p0, Ls1/f;->l:Ljava/lang/Object;

    .line 2
    .line 3
    iget p1, p0, Ls1/f;->n:I

    .line 4
    .line 5
    const/high16 v0, -0x80000000

    .line 6
    .line 7
    or-int/2addr p1, v0

    .line 8
    iput p1, p0, Ls1/f;->n:I

    .line 9
    .line 10
    iget-object p1, p0, Ls1/f;->m:Ls1/h;

    .line 11
    .line 12
    const/4 v0, 0x0

    .line 13
    invoke-virtual {p1, v0, p0}, Ls1/h;->d(Ls1/j;LS1/c;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    return-object p1
.end method
