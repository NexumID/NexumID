.class public final synthetic LE1/u;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LY1/a;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Lcom/djchany/iptv/ui/LiveActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/djchany/iptv/ui/LiveActivity;I)V
    .locals 0

    .line 1
    iput p2, p0, LE1/u;->g:I

    iput-object p1, p0, LE1/u;->h:Lcom/djchany/iptv/ui/LiveActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .locals 4

    .line 1
    iget-object v0, p0, LE1/u;->h:Lcom/djchany/iptv/ui/LiveActivity;

    .line 2
    .line 3
    iget v1, p0, LE1/u;->g:I

    .line 4
    .line 5
    packed-switch v1, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    sget v1, Lcom/djchany/iptv/ui/LiveActivity;->n0:I

    .line 9
    .line 10
    new-instance v1, LE1/m;

    .line 11
    .line 12
    invoke-static {v0}, Landroidx/lifecycle/H;->d(Landroidx/lifecycle/u;)Landroidx/lifecycle/p;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    const-wide/16 v2, 0x140

    .line 17
    .line 18
    invoke-direct {v1, v0, v2, v3}, LE1/m;-><init>(Landroidx/lifecycle/p;J)V

    .line 19
    .line 20
    .line 21
    return-object v1

    .line 22
    :pswitch_0
    sget v1, Lcom/djchany/iptv/ui/LiveActivity;->n0:I

    .line 23
    .line 24
    new-instance v1, LE1/m;

    .line 25
    .line 26
    invoke-static {v0}, Landroidx/lifecycle/H;->d(Landroidx/lifecycle/u;)Landroidx/lifecycle/p;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    const-wide/16 v2, 0xdc

    .line 31
    .line 32
    invoke-direct {v1, v0, v2, v3}, LE1/m;-><init>(Landroidx/lifecycle/p;J)V

    .line 33
    .line 34
    .line 35
    return-object v1

    .line 36
    nop

    .line 37
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
