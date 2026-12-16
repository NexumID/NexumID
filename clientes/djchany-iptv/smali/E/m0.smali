.class public LE/m0;
.super LE/o0;
.source "SourceFile"


# instance fields
.field public final a:Landroid/view/WindowInsets$Builder;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, LE/o0;-><init>()V

    .line 2
    invoke-static {}, LE/l0;->e()Landroid/view/WindowInsets$Builder;

    move-result-object v0

    iput-object v0, p0, LE/m0;->a:Landroid/view/WindowInsets$Builder;

    return-void
.end method

.method public constructor <init>(LE/v0;)V
    .locals 0

    .line 3
    invoke-direct {p0, p1}, LE/o0;-><init>(LE/v0;)V

    .line 4
    invoke-virtual {p1}, LE/v0;->b()Landroid/view/WindowInsets;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 5
    invoke-static {p1}, LE/l0;->f(Landroid/view/WindowInsets;)Landroid/view/WindowInsets$Builder;

    move-result-object p1

    goto :goto_0

    .line 6
    :cond_0
    invoke-static {}, LE/l0;->e()Landroid/view/WindowInsets$Builder;

    move-result-object p1

    :goto_0
    iput-object p1, p0, LE/m0;->a:Landroid/view/WindowInsets$Builder;

    return-void
.end method


# virtual methods
.method public b()LE/v0;
    .locals 3

    .line 1
    invoke-virtual {p0}, LE/o0;->a()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, LE/m0;->a:Landroid/view/WindowInsets$Builder;

    .line 5
    .line 6
    invoke-static {v0}, LE/l0;->g(Landroid/view/WindowInsets$Builder;)Landroid/view/WindowInsets;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    const/4 v1, 0x0

    .line 11
    invoke-static {v0, v1}, LE/v0;->c(Landroid/view/WindowInsets;Landroid/view/View;)LE/v0;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    iget-object v2, v0, LE/v0;->a:LE/u0;

    .line 16
    .line 17
    invoke-virtual {v2, v1}, LE/u0;->k([Lx/c;)V

    .line 18
    .line 19
    .line 20
    return-object v0
.end method

.method public c(Lx/c;)V
    .locals 1

    .line 1
    iget-object v0, p0, LE/m0;->a:Landroid/view/WindowInsets$Builder;

    .line 2
    .line 3
    invoke-virtual {p1}, Lx/c;->b()Landroid/graphics/Insets;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-static {v0, p1}, LE/l0;->z(Landroid/view/WindowInsets$Builder;Landroid/graphics/Insets;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public d(Lx/c;)V
    .locals 1

    .line 1
    iget-object v0, p0, LE/m0;->a:Landroid/view/WindowInsets$Builder;

    .line 2
    .line 3
    invoke-virtual {p1}, Lx/c;->b()Landroid/graphics/Insets;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-static {v0, p1}, LE/l0;->s(Landroid/view/WindowInsets$Builder;Landroid/graphics/Insets;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method
