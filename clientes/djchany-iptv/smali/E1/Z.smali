.class public final synthetic LE1/Z;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Lcom/djchany/iptv/ui/SeriesDetailActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/djchany/iptv/ui/SeriesDetailActivity;I)V
    .locals 0

    .line 1
    iput p2, p0, LE1/Z;->g:I

    iput-object p1, p0, LE1/Z;->h:Lcom/djchany/iptv/ui/SeriesDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 6

    .line 1
    iget p1, p0, LE1/Z;->g:I

    .line 2
    .line 3
    packed-switch p1, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object p1, p0, LE1/Z;->h:Lcom/djchany/iptv/ui/SeriesDetailActivity;

    .line 7
    .line 8
    iget-object v0, p1, Lcom/djchany/iptv/ui/SeriesDetailActivity;->H:LD1/G;

    .line 9
    .line 10
    if-nez v0, :cond_0

    .line 11
    .line 12
    goto :goto_0

    .line 13
    :cond_0
    invoke-virtual {p1}, Lcom/djchany/iptv/ui/SeriesDetailActivity;->o()LD1/t;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    iget-object v0, v0, LD1/G;->j:Ljava/util/ArrayList;

    .line 18
    .line 19
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 20
    .line 21
    .line 22
    move-result-object v2

    .line 23
    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 24
    .line 25
    .line 26
    move-result v3

    .line 27
    const/4 v4, 0x0

    .line 28
    if-eqz v3, :cond_3

    .line 29
    .line 30
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object v3

    .line 34
    move-object v5, v3

    .line 35
    check-cast v5, LD1/m;

    .line 36
    .line 37
    iget-object v5, v5, LD1/m;->a:Ljava/lang/String;

    .line 38
    .line 39
    if-eqz v1, :cond_2

    .line 40
    .line 41
    iget-object v4, v1, LD1/t;->c:Ljava/lang/String;

    .line 42
    .line 43
    :cond_2
    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 44
    .line 45
    .line 46
    move-result v4

    .line 47
    if-eqz v4, :cond_1

    .line 48
    .line 49
    move-object v4, v3

    .line 50
    :cond_3
    check-cast v4, LD1/m;

    .line 51
    .line 52
    if-nez v4, :cond_4

    .line 53
    .line 54
    invoke-static {v0}, LN1/i;->z0(Ljava/util/List;)Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object v0

    .line 58
    move-object v4, v0

    .line 59
    check-cast v4, LD1/m;

    .line 60
    .line 61
    :cond_4
    invoke-virtual {p1, v4}, Lcom/djchany/iptv/ui/SeriesDetailActivity;->p(LD1/m;)V

    .line 62
    .line 63
    .line 64
    :goto_0
    return-void

    .line 65
    :pswitch_0
    iget-object p1, p0, LE1/Z;->h:Lcom/djchany/iptv/ui/SeriesDetailActivity;

    .line 66
    .line 67
    iget v0, p1, Lcom/djchany/iptv/ui/SeriesDetailActivity;->E:I

    .line 68
    .line 69
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 70
    .line 71
    .line 72
    move-result-object v0

    .line 73
    const-string v1, "series"

    .line 74
    .line 75
    invoke-static {v1, v0}, Ly2/l;->o0(Ljava/lang/String;Ljava/lang/Integer;)Z

    .line 76
    .line 77
    .line 78
    move-result v0

    .line 79
    if-eqz v0, :cond_5

    .line 80
    .line 81
    const-string v0, "\u2605 Agregada a favoritos"

    .line 82
    .line 83
    goto :goto_1

    .line 84
    :cond_5
    const-string v0, "Quitada de favoritos"

    .line 85
    .line 86
    :goto_1
    invoke-static {p1, v0}, LE1/r0;->h(Landroid/content/Context;Ljava/lang/String;)V

    .line 87
    .line 88
    .line 89
    invoke-virtual {p1}, Lcom/djchany/iptv/ui/SeriesDetailActivity;->s()V

    .line 90
    .line 91
    .line 92
    return-void

    .line 93
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
