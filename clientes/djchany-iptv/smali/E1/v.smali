.class public final synthetic LE1/v;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Lcom/djchany/iptv/ui/LiveActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/djchany/iptv/ui/LiveActivity;I)V
    .locals 0

    .line 1
    iput p2, p0, LE1/v;->g:I

    iput-object p1, p0, LE1/v;->h:Lcom/djchany/iptv/ui/LiveActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 1

    .line 1
    iget-object p1, p0, LE1/v;->h:Lcom/djchany/iptv/ui/LiveActivity;

    .line 2
    .line 3
    iget v0, p0, LE1/v;->g:I

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    iget-object v0, p1, Lcom/djchany/iptv/ui/LiveActivity;->Z:LD1/n;

    .line 9
    .line 10
    if-eqz v0, :cond_3

    .line 11
    .line 12
    iget-boolean v0, p1, Lcom/djchany/iptv/ui/LiveActivity;->c0:Z

    .line 13
    .line 14
    if-nez v0, :cond_0

    .line 15
    .line 16
    invoke-virtual {p1}, Lcom/djchany/iptv/ui/LiveActivity;->s()V

    .line 17
    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    iget-object v0, p1, Lcom/djchany/iptv/ui/LiveActivity;->O:Landroid/widget/LinearLayout;

    .line 21
    .line 22
    if-eqz v0, :cond_2

    .line 23
    .line 24
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    .line 25
    .line 26
    .line 27
    move-result v0

    .line 28
    if-nez v0, :cond_1

    .line 29
    .line 30
    iget-object p1, p1, Lcom/djchany/iptv/ui/LiveActivity;->i0:LE1/y;

    .line 31
    .line 32
    invoke-virtual {p1}, LE1/y;->run()V

    .line 33
    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_1
    invoke-virtual {p1}, Lcom/djchany/iptv/ui/LiveActivity;->B()V

    .line 37
    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_2
    const-string p1, "overlay"

    .line 41
    .line 42
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    const/4 p1, 0x0

    .line 46
    throw p1

    .line 47
    :cond_3
    :goto_0
    return-void

    .line 48
    :pswitch_0
    sget v0, Lcom/djchany/iptv/ui/LiveActivity;->n0:I

    .line 49
    .line 50
    invoke-virtual {p1}, Lcom/djchany/iptv/ui/LiveActivity;->u()V

    .line 51
    .line 52
    .line 53
    return-void

    .line 54
    :pswitch_1
    sget v0, Lcom/djchany/iptv/ui/LiveActivity;->n0:I

    .line 55
    .line 56
    invoke-virtual {p1}, Lcom/djchany/iptv/ui/LiveActivity;->r()V

    .line 57
    .line 58
    .line 59
    invoke-virtual {p1}, Lcom/djchany/iptv/ui/LiveActivity;->B()V

    .line 60
    .line 61
    .line 62
    return-void

    .line 63
    :pswitch_2
    sget v0, Lcom/djchany/iptv/ui/LiveActivity;->n0:I

    .line 64
    .line 65
    const/4 v0, 0x1

    .line 66
    invoke-virtual {p1, v0}, Lcom/djchany/iptv/ui/LiveActivity;->E(I)V

    .line 67
    .line 68
    .line 69
    return-void

    .line 70
    :pswitch_3
    sget v0, Lcom/djchany/iptv/ui/LiveActivity;->n0:I

    .line 71
    .line 72
    const/4 v0, -0x1

    .line 73
    invoke-virtual {p1, v0}, Lcom/djchany/iptv/ui/LiveActivity;->E(I)V

    .line 74
    .line 75
    .line 76
    return-void

    .line 77
    :pswitch_4
    sget v0, Lcom/djchany/iptv/ui/LiveActivity;->n0:I

    .line 78
    .line 79
    invoke-virtual {p1}, Lcom/djchany/iptv/ui/LiveActivity;->t()V

    .line 80
    .line 81
    .line 82
    return-void

    .line 83
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
