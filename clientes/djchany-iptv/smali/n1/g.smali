.class public final Ln1/g;
.super LS1/c;
.source "SourceFile"


# instance fields
.field public j:Ln1/j;

.field public k:Lx1/o;

.field public l:Lx1/i;

.field public m:Ln1/c;

.field public n:Landroid/graphics/Bitmap;

.field public synthetic o:Ljava/lang/Object;

.field public final synthetic p:Ln1/j;

.field public q:I


# direct methods
.method public constructor <init>(Ln1/j;LS1/c;)V
    .locals 0

    .line 1
    iput-object p1, p0, Ln1/g;->p:Ln1/j;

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
    iput-object p1, p0, Ln1/g;->o:Ljava/lang/Object;

    .line 2
    .line 3
    iget p1, p0, Ln1/g;->q:I

    .line 4
    .line 5
    const/high16 v0, -0x80000000

    .line 6
    .line 7
    or-int/2addr p1, v0

    .line 8
    iput p1, p0, Ln1/g;->q:I

    .line 9
    .line 10
    const/4 p1, 0x0

    .line 11
    iget-object v0, p0, Ln1/g;->p:Ln1/j;

    .line 12
    .line 13
    invoke-static {v0, p1, p0}, Ln1/j;->a(Ln1/j;Lx1/i;LS1/c;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    return-object p1
.end method
