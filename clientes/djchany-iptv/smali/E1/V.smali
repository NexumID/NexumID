.class public final LE1/V;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/text/TextWatcher;


# instance fields
.field public final synthetic g:Lcom/djchany/iptv/ui/SearchActivity;


# direct methods
.method public constructor <init>(Lcom/djchany/iptv/ui/SearchActivity;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, LE1/V;->g:Lcom/djchany/iptv/ui/SearchActivity;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final afterTextChanged(Landroid/text/Editable;)V
    .locals 5

    .line 1
    iget-object v0, p0, LE1/V;->g:Lcom/djchany/iptv/ui/SearchActivity;

    .line 2
    .line 3
    iget-object v1, v0, Lcom/djchany/iptv/ui/SearchActivity;->K:LM1/h;

    .line 4
    .line 5
    invoke-virtual {v1}, LM1/h;->getValue()Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    check-cast v1, LE1/m;

    .line 10
    .line 11
    new-instance v2, LE1/j;

    .line 12
    .line 13
    const/4 v3, 0x0

    .line 14
    const/4 v4, 0x3

    .line 15
    invoke-direct {v2, v0, p1, v3, v4}, LE1/j;-><init>(Lh/l;Ljava/lang/Object;LQ1/d;I)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {v1, v2}, LE1/m;->a(LY1/l;)V

    .line 19
    .line 20
    .line 21
    return-void
.end method

.method public final beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 1
    return-void
.end method

.method public final onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 1
    return-void
.end method
