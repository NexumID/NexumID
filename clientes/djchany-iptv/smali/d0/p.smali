.class public final synthetic Ld0/p;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LF1/i;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Lcom/djchany/iptv/ui/SplashActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/djchany/iptv/ui/SplashActivity;I)V
    .locals 0

    .line 1
    iput p2, p0, Ld0/p;->g:I

    iput-object p1, p0, Ld0/p;->h:Lcom/djchany/iptv/ui/SplashActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 3

    .line 1
    iget v0, p0, Ld0/p;->g:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    new-instance v0, Ln0/o;

    .line 7
    .line 8
    new-instance v1, Lv0/l;

    .line 9
    .line 10
    invoke-direct {v1}, Lv0/l;-><init>()V

    .line 11
    .line 12
    .line 13
    iget-object v2, p0, Ld0/p;->h:Lcom/djchany/iptv/ui/SplashActivity;

    .line 14
    .line 15
    invoke-direct {v0, v2, v1}, Ln0/o;-><init>(Lh/l;Lv0/l;)V

    .line 16
    .line 17
    .line 18
    return-object v0

    .line 19
    :pswitch_0
    new-instance v0, Ld0/m;

    .line 20
    .line 21
    iget-object v1, p0, Ld0/p;->h:Lcom/djchany/iptv/ui/SplashActivity;

    .line 22
    .line 23
    invoke-direct {v0, v1}, Ld0/m;-><init>(Lh/l;)V

    .line 24
    .line 25
    .line 26
    return-object v0

    .line 27
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
