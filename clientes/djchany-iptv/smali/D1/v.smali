.class public final LD1/v;
.super LS1/c;
.source "SourceFile"


# instance fields
.field public j:LD1/w;

.field public k:Lp2/a;

.field public synthetic l:Ljava/lang/Object;

.field public final synthetic m:LD1/w;

.field public n:I


# direct methods
.method public constructor <init>(LD1/w;LS1/c;)V
    .locals 0

    .line 1
    iput-object p1, p0, LD1/v;->m:LD1/w;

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
    iput-object p1, p0, LD1/v;->l:Ljava/lang/Object;

    .line 2
    .line 3
    iget p1, p0, LD1/v;->n:I

    .line 4
    .line 5
    const/high16 v0, -0x80000000

    .line 6
    .line 7
    or-int/2addr p1, v0

    .line 8
    iput p1, p0, LD1/v;->n:I

    .line 9
    .line 10
    iget-object p1, p0, LD1/v;->m:LD1/w;

    .line 11
    .line 12
    invoke-virtual {p1, p0}, LD1/w;->a(LS1/c;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    return-object p1
.end method
