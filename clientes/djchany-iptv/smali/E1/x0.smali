.class public final synthetic LE1/x0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Lcom/djchany/iptv/ui/VodDetailActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/djchany/iptv/ui/VodDetailActivity;I)V
    .locals 0

    .line 1
    iput p2, p0, LE1/x0;->g:I

    iput-object p1, p0, LE1/x0;->h:Lcom/djchany/iptv/ui/VodDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 1
    iget-object p1, p0, LE1/x0;->h:Lcom/djchany/iptv/ui/VodDetailActivity;

    .line 2
    .line 3
    iget v0, p0, LE1/x0;->g:I

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    iget v0, p1, Lcom/djchany/iptv/ui/VodDetailActivity;->E:I

    .line 9
    .line 10
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    const-string v1, "vod"

    .line 15
    .line 16
    invoke-static {v1, v0}, Ly2/l;->o0(Ljava/lang/String;Ljava/lang/Integer;)Z

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    if-eqz v0, :cond_0

    .line 21
    .line 22
    const-string v0, "\u2605 Agregada a favoritos"

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_0
    const-string v0, "Quitada de favoritos"

    .line 26
    .line 27
    :goto_0
    invoke-static {p1, v0}, LE1/r0;->h(Landroid/content/Context;Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {p1}, Lcom/djchany/iptv/ui/VodDetailActivity;->o()V

    .line 31
    .line 32
    .line 33
    return-void

    .line 34
    :pswitch_0
    sget v0, Lcom/djchany/iptv/ui/VodDetailActivity;->L:I

    .line 35
    .line 36
    const/4 v0, 0x1

    .line 37
    invoke-virtual {p1, v0}, Lcom/djchany/iptv/ui/VodDetailActivity;->n(Z)V

    .line 38
    .line 39
    .line 40
    return-void

    .line 41
    :pswitch_1
    sget v0, Lcom/djchany/iptv/ui/VodDetailActivity;->L:I

    .line 42
    .line 43
    const/4 v0, 0x0

    .line 44
    invoke-virtual {p1, v0}, Lcom/djchany/iptv/ui/VodDetailActivity;->n(Z)V

    .line 45
    .line 46
    .line 47
    return-void

    .line 48
    nop

    .line 49
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
