.class public final LE1/n0;
.super Lh1/y;
.source "SourceFile"


# instance fields
.field public final c:I

.field public final d:F

.field public final e:LY1/q;

.field public f:LY1/p;

.field public g:LY1/p;

.field public h:LY1/p;

.field public i:Ljava/util/List;


# direct methods
.method public constructor <init>(IFLY1/q;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lh1/y;-><init>()V

    .line 2
    .line 3
    .line 4
    iput p1, p0, LE1/n0;->c:I

    .line 5
    .line 6
    iput p2, p0, LE1/n0;->d:F

    .line 7
    .line 8
    iput-object p3, p0, LE1/n0;->e:LY1/q;

    .line 9
    .line 10
    sget-object p1, LN1/r;->g:LN1/r;

    .line 11
    .line 12
    iput-object p1, p0, LE1/n0;->i:Ljava/util/List;

    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    .line 1
    iget-object v0, p0, LE1/n0;->i:Ljava/util/List;

    .line 2
    .line 3
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    return v0
.end method

.method public final b(Lh1/U;I)V
    .locals 2

    .line 1
    check-cast p1, LE1/m0;

    .line 2
    .line 3
    const-string v0, "itemView"

    .line 4
    .line 5
    iget-object p1, p1, Lh1/U;->a:Landroid/view/View;

    .line 6
    .line 7
    invoke-static {p1, v0}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    iget-object v0, p0, LE1/n0;->i:Ljava/util/List;

    .line 11
    .line 12
    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 17
    .line 18
    .line 19
    move-result-object p2

    .line 20
    iget-object v1, p0, LE1/n0;->e:LY1/q;

    .line 21
    .line 22
    invoke-interface {v1, p1, v0, p2}, LY1/q;->f(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public final c(Landroid/view/ViewGroup;)Lh1/U;
    .locals 3

    .line 1
    const-string v0, "parent"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    iget v1, p0, LE1/n0;->c:I

    .line 15
    .line 16
    const/4 v2, 0x0

    .line 17
    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    new-instance v0, LE1/m0;

    .line 22
    .line 23
    invoke-static {p1}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 24
    .line 25
    .line 26
    invoke-direct {v0, p1}, Lh1/U;-><init>(Landroid/view/View;)V

    .line 27
    .line 28
    .line 29
    const/4 v1, 0x1

    .line 30
    invoke-virtual {p1, v1}, Landroid/view/View;->setFocusable(Z)V

    .line 31
    .line 32
    .line 33
    new-instance v1, LE1/a;

    .line 34
    .line 35
    const/4 v2, 0x2

    .line 36
    invoke-direct {v1, p0, v2, v0}, LE1/a;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 40
    .line 41
    .line 42
    new-instance v1, LE1/k0;

    .line 43
    .line 44
    invoke-direct {v1, p0, v0}, LE1/k0;-><init>(LE1/n0;LE1/m0;)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {p1, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 48
    .line 49
    .line 50
    new-instance v1, LE1/l0;

    .line 51
    .line 52
    invoke-direct {v1, p0, v0}, LE1/l0;-><init>(LE1/n0;LE1/m0;)V

    .line 53
    .line 54
    .line 55
    invoke-virtual {p1, v1}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 56
    .line 57
    .line 58
    return-object v0
.end method

.method public final d(LE1/m0;)Ljava/lang/Integer;
    .locals 2

    .line 1
    invoke-virtual {p1}, Lh1/U;->b()I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    const/4 v1, -0x1

    .line 10
    if-eq p1, v1, :cond_0

    .line 11
    .line 12
    iget-object v1, p0, LE1/n0;->i:Ljava/util/List;

    .line 13
    .line 14
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    if-ge p1, v1, :cond_0

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_0
    const/4 v0, 0x0

    .line 22
    :goto_0
    return-object v0
.end method

.method public final e(I)V
    .locals 2

    .line 1
    if-ltz p1, :cond_0

    .line 2
    .line 3
    iget-object v0, p0, LE1/n0;->i:Ljava/util/List;

    .line 4
    .line 5
    invoke-interface {v0}, Ljava/util/Collection;->size()I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-ge p1, v0, :cond_0

    .line 10
    .line 11
    iget-object v0, p0, Lh1/y;->a:Lh1/z;

    .line 12
    .line 13
    const/4 v1, 0x1

    .line 14
    invoke-virtual {v0, p1, v1}, Lh1/z;->b(II)V

    .line 15
    .line 16
    .line 17
    :cond_0
    return-void
.end method

.method public final f(Ljava/util/List;)V
    .locals 1

    .line 1
    const-string v0, "v"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iput-object p1, p0, LE1/n0;->i:Ljava/util/List;

    .line 7
    .line 8
    iget-object p1, p0, Lh1/y;->a:Lh1/z;

    .line 9
    .line 10
    invoke-virtual {p1}, Lh1/z;->a()V

    .line 11
    .line 12
    .line 13
    return-void
.end method
