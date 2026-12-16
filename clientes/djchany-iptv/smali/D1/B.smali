.class public final LD1/B;
.super LS1/c;
.source "SourceFile"


# instance fields
.field public j:Ljava/lang/Object;

.field public synthetic k:Ljava/lang/Object;

.field public final synthetic l:LD1/F;

.field public m:I


# direct methods
.method public constructor <init>(LD1/F;LS1/c;)V
    .locals 0

    .line 1
    iput-object p1, p0, LD1/B;->l:LD1/F;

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
    iput-object p1, p0, LD1/B;->k:Ljava/lang/Object;

    .line 2
    .line 3
    iget p1, p0, LD1/B;->m:I

    .line 4
    .line 5
    const/high16 v0, -0x80000000

    .line 6
    .line 7
    or-int/2addr p1, v0

    .line 8
    iput p1, p0, LD1/B;->m:I

    .line 9
    .line 10
    iget-object p1, p0, LD1/B;->l:LD1/F;

    .line 11
    .line 12
    invoke-virtual {p1, p0}, LD1/F;->h(LS1/c;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    return-object p1
.end method
