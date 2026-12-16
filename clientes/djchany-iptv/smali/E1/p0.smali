.class public final synthetic LE1/p0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Lcom/djchany/iptv/ui/SplashActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/djchany/iptv/ui/SplashActivity;I)V
    .locals 0

    .line 1
    iput p2, p0, LE1/p0;->g:I

    iput-object p1, p0, LE1/p0;->h:Lcom/djchany/iptv/ui/SplashActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 1
    iget-object v0, p0, LE1/p0;->h:Lcom/djchany/iptv/ui/SplashActivity;

    .line 2
    .line 3
    iget v1, p0, LE1/p0;->g:I

    .line 4
    .line 5
    packed-switch v1, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    sget v1, Lcom/djchany/iptv/ui/SplashActivity;->H:I

    .line 9
    .line 10
    invoke-virtual {v0}, Lcom/djchany/iptv/ui/SplashActivity;->n()V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :pswitch_0
    sget v1, Lcom/djchany/iptv/ui/SplashActivity;->H:I

    .line 15
    .line 16
    const v1, 0x7f0a0154

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0, v1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    const/4 v1, 0x0

    .line 24
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 25
    .line 26
    .line 27
    return-void

    .line 28
    nop

    .line 29
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
