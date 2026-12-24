.class public final synthetic LE1/b0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LY1/p;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Lcom/djchany/iptv/ui/SeriesDetailActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/djchany/iptv/ui/SeriesDetailActivity;I)V
    .locals 0

    .line 1
    iput p2, p0, LE1/b0;->g:I

    iput-object p1, p0, LE1/b0;->h:Lcom/djchany/iptv/ui/SeriesDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 1
    sget-object v0, LM1/k;->a:LM1/k;

    .line 2
    .line 3
    iget-object v1, p0, LE1/b0;->h:Lcom/djchany/iptv/ui/SeriesDetailActivity;

    .line 4
    .line 5
    iget v2, p0, LE1/b0;->g:I

    .line 6
    .line 7
    packed-switch v2, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    check-cast p1, LD1/m;

    .line 11
    .line 12
    check-cast p2, Ljava/lang/Integer;

    .line 13
    .line 14
    sget p2, Lcom/djchany/iptv/ui/SeriesDetailActivity;->P:I

    .line 15
    .line 16
    const-string p2, "e"

    .line 17
    .line 18
    invoke-static {p1, p2}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {v1, p1}, Lcom/djchany/iptv/ui/SeriesDetailActivity;->p(LD1/m;)V

    .line 22
    .line 23
    .line 24
    return-object v0

    .line 25
    :pswitch_0
    check-cast p1, Ljava/lang/Integer;

    .line 26
    .line 27
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 28
    .line 29
    .line 30
    move-result p1

    .line 31
    check-cast p2, Ljava/lang/Integer;

    .line 32
    .line 33
    sget p2, Lcom/djchany/iptv/ui/SeriesDetailActivity;->P:I

    .line 34
    .line 35
    invoke-virtual {v1, p1}, Lcom/djchany/iptv/ui/SeriesDetailActivity;->q(I)V

    .line 36
    .line 37
    .line 38
    iget-object p1, v1, Lcom/djchany/iptv/ui/SeriesDetailActivity;->M:Landroidx/recyclerview/widget/RecyclerView;

    .line 39
    .line 40
    if-eqz p1, :cond_0

    .line 41
    .line 42
    const/4 p2, 0x0

    .line 43
    invoke-static {p1, p2}, Landroid/support/v4/media/session/b;->t(Landroidx/recyclerview/widget/RecyclerView;I)V

    .line 44
    .line 45
    .line 46
    return-object v0

    .line 47
    :cond_0
    const-string p1, "rvEpisodes"

    .line 48
    .line 49
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    const/4 p1, 0x0

    .line 53
    throw p1

    .line 54
    :pswitch_1
    check-cast p1, Ljava/lang/Integer;

    .line 55
    .line 56
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 57
    .line 58
    .line 59
    move-result p1

    .line 60
    check-cast p2, Ljava/lang/Integer;

    .line 61
    .line 62
    iget p2, v1, Lcom/djchany/iptv/ui/SeriesDetailActivity;->I:I

    .line 63
    .line 64
    if-eq p1, p2, :cond_1

    .line 65
    .line 66
    invoke-virtual {v1, p1}, Lcom/djchany/iptv/ui/SeriesDetailActivity;->q(I)V

    .line 67
    .line 68
    .line 69
    :cond_1
    return-object v0

    .line 70
    nop

    .line 71
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
