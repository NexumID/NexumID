.class public final synthetic LE1/O;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Lcom/djchany/iptv/ui/PlayerActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/djchany/iptv/ui/PlayerActivity;I)V
    .locals 0

    .line 1
    iput p2, p0, LE1/O;->g:I

    iput-object p1, p0, LE1/O;->h:Lcom/djchany/iptv/ui/PlayerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 1
    iget v0, p0, LE1/O;->g:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, LE1/O;->h:Lcom/djchany/iptv/ui/PlayerActivity;

    .line 7
    .line 8
    iget-object v1, v0, Lcom/djchany/iptv/ui/PlayerActivity;->H:Ld0/D;

    .line 9
    .line 10
    const/4 v2, 0x0

    .line 11
    const-string v3, "player"

    .line 12
    .line 13
    if-eqz v1, :cond_1

    .line 14
    .line 15
    invoke-virtual {v1}, Ld0/D;->N()V

    .line 16
    .line 17
    .line 18
    iget-object v0, v0, Lcom/djchany/iptv/ui/PlayerActivity;->H:Ld0/D;

    .line 19
    .line 20
    if-eqz v0, :cond_0

    .line 21
    .line 22
    invoke-virtual {v0}, LB0/e;->j()V

    .line 23
    .line 24
    .line 25
    return-void

    .line 26
    :cond_0
    invoke-static {v3}, LZ1/g;->h(Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    throw v2

    .line 30
    :cond_1
    invoke-static {v3}, LZ1/g;->h(Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    throw v2

    .line 34
    :pswitch_0
    iget-object v0, p0, LE1/O;->h:Lcom/djchany/iptv/ui/PlayerActivity;

    .line 35
    .line 36
    iget-object v0, v0, Lcom/djchany/iptv/ui/PlayerActivity;->G:Landroid/widget/TextView;

    .line 37
    .line 38
    if-eqz v0, :cond_2

    .line 39
    .line 40
    const/16 v1, 0x8

    .line 41
    .line 42
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 43
    .line 44
    .line 45
    return-void

    .line 46
    :cond_2
    const-string v0, "tvSeek"

    .line 47
    .line 48
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    const/4 v0, 0x0

    .line 52
    throw v0

    .line 53
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
