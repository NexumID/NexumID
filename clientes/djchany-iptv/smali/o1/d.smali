.class public final Lo1/d;
.super LS1/c;
.source "SourceFile"


# instance fields
.field public j:Ljava/lang/Object;

.field public k:Lp2/j;

.field public synthetic l:Ljava/lang/Object;

.field public final synthetic m:Lo1/e;

.field public n:I


# direct methods
.method public constructor <init>(Lo1/e;LS1/c;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lo1/d;->m:Lo1/e;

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
    iput-object p1, p0, Lo1/d;->l:Ljava/lang/Object;

    .line 2
    .line 3
    iget p1, p0, Lo1/d;->n:I

    .line 4
    .line 5
    const/high16 v0, -0x80000000

    .line 6
    .line 7
    or-int/2addr p1, v0

    .line 8
    iput p1, p0, Lo1/d;->n:I

    .line 9
    .line 10
    iget-object p1, p0, Lo1/d;->m:Lo1/e;

    .line 11
    .line 12
    invoke-virtual {p1, p0}, Lo1/e;->a(LS1/c;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    return-object p1
.end method
