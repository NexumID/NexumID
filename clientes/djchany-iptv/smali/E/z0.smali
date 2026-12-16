.class public final LE/z0;
.super Landroid/support/v4/media/session/b;
.source "SourceFile"


# instance fields
.field public final a:Landroid/view/WindowInsetsController;


# direct methods
.method public constructor <init>(Landroid/view/Window;LE/d;)V
    .locals 0

    .line 1
    invoke-static {p1}, LE/z;->e(Landroid/view/Window;)Landroid/view/WindowInsetsController;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    iput-object p1, p0, LE/z0;->a:Landroid/view/WindowInsetsController;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final C()V
    .locals 2

    .line 1
    iget-object v0, p0, LE/z0;->a:Landroid/view/WindowInsetsController;

    .line 2
    .line 3
    const/4 v1, 0x7

    .line 4
    invoke-static {v0, v1}, LE/z;->l(Landroid/view/WindowInsetsController;I)V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method public final W()V
    .locals 1

    .line 1
    iget-object v0, p0, LE/z0;->a:Landroid/view/WindowInsetsController;

    .line 2
    .line 3
    invoke-static {v0}, LE/z;->h(Landroid/view/WindowInsetsController;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final X()V
    .locals 2

    .line 1
    iget-object v0, p0, LE/z0;->a:Landroid/view/WindowInsetsController;

    .line 2
    .line 3
    const/4 v1, 0x2

    .line 4
    invoke-static {v0, v1}, LE/z;->i(Landroid/view/WindowInsetsController;I)V

    .line 5
    .line 6
    .line 7
    return-void
.end method
