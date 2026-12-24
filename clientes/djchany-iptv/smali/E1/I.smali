.class public final synthetic LE1/I;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# instance fields
.field public final synthetic a:Lcom/djchany/iptv/ui/LoginActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/djchany/iptv/ui/LoginActivity;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LE1/I;->a:Lcom/djchany/iptv/ui/LoginActivity;

    return-void
.end method


# virtual methods
.method public final onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 1
    sget p1, Lcom/djchany/iptv/ui/LoginActivity;->O:I

    .line 2
    .line 3
    const/4 p1, 0x2

    .line 4
    if-eq p2, p1, :cond_0

    .line 5
    .line 6
    const/4 p1, 0x6

    .line 7
    if-eq p2, p1, :cond_0

    .line 8
    .line 9
    const/4 p1, 0x0

    .line 10
    goto :goto_0

    .line 11
    :cond_0
    iget-object p1, p0, LE1/I;->a:Lcom/djchany/iptv/ui/LoginActivity;

    .line 12
    .line 13
    iget-object p1, p1, Lcom/djchany/iptv/ui/LoginActivity;->J:Landroid/widget/Button;

    .line 14
    .line 15
    if-eqz p1, :cond_1

    .line 16
    .line 17
    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    .line 18
    .line 19
    .line 20
    const/4 p1, 0x1

    .line 21
    :goto_0
    return p1

    .line 22
    :cond_1
    const-string p1, "btnLogin"

    .line 23
    .line 24
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    const/4 p1, 0x0

    .line 28
    throw p1
.end method
