.class public final LB1/b;
.super LS1/c;
.source "SourceFile"


# instance fields
.field public j:LB0/e;

.field public k:LZ1/m;

.field public synthetic l:Ljava/lang/Object;

.field public m:I


# virtual methods
.method public final l(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    iput-object p1, p0, LB1/b;->l:Ljava/lang/Object;

    .line 2
    .line 3
    iget p1, p0, LB1/b;->m:I

    .line 4
    .line 5
    const/high16 v0, -0x80000000

    .line 6
    .line 7
    or-int/2addr p1, v0

    .line 8
    iput p1, p0, LB1/b;->m:I

    .line 9
    .line 10
    const/4 p1, 0x0

    .line 11
    invoke-static {p1, p0}, Landroid/support/v4/media/session/b;->d(LB0/e;LS1/c;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    return-object p1
.end method
