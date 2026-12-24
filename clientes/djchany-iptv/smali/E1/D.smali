.class public final LE1/D;
.super LS1/h;
.source "SourceFile"

# interfaces
.implements LY1/p;


# instance fields
.field public k:I

.field public final synthetic l:LD1/n;

.field public final synthetic m:Lcom/djchany/iptv/ui/LiveActivity;

.field public final synthetic n:Landroid/widget/TextView;

.field public final synthetic o:Landroid/widget/ProgressBar;

.field public final synthetic p:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(LD1/n;Lcom/djchany/iptv/ui/LiveActivity;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;LQ1/d;)V
    .locals 0

    .line 1
    iput-object p1, p0, LE1/D;->l:LD1/n;

    .line 2
    .line 3
    iput-object p2, p0, LE1/D;->m:Lcom/djchany/iptv/ui/LiveActivity;

    .line 4
    .line 5
    iput-object p3, p0, LE1/D;->n:Landroid/widget/TextView;

    .line 6
    .line 7
    iput-object p4, p0, LE1/D;->o:Landroid/widget/ProgressBar;

    .line 8
    .line 9
    iput-object p5, p0, LE1/D;->p:Landroid/widget/TextView;

    .line 10
    .line 11
    const/4 p1, 0x2

    .line 12
    invoke-direct {p0, p1, p6}, LS1/h;-><init>(ILQ1/d;)V

    .line 13
    .line 14
    .line 15
    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Li2/r;

    .line 2
    .line 3
    check-cast p2, LQ1/d;

    .line 4
    .line 5
    invoke-virtual {p0, p2, p1}, LE1/D;->k(LQ1/d;Ljava/lang/Object;)LQ1/d;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    check-cast p1, LE1/D;

    .line 10
    .line 11
    sget-object p2, LM1/k;->a:LM1/k;

    .line 12
    .line 13
    invoke-virtual {p1, p2}, LE1/D;->l(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    return-object p1
.end method

.method public final k(LQ1/d;Ljava/lang/Object;)LQ1/d;
    .locals 7

    .line 1
    new-instance p2, LE1/D;

    .line 2
    .line 3
    iget-object v4, p0, LE1/D;->o:Landroid/widget/ProgressBar;

    .line 4
    .line 5
    iget-object v5, p0, LE1/D;->p:Landroid/widget/TextView;

    .line 6
    .line 7
    iget-object v3, p0, LE1/D;->n:Landroid/widget/TextView;

    .line 8
    .line 9
    iget-object v1, p0, LE1/D;->l:LD1/n;

    .line 10
    .line 11
    iget-object v2, p0, LE1/D;->m:Lcom/djchany/iptv/ui/LiveActivity;

    .line 12
    .line 13
    move-object v0, p2

    .line 14
    move-object v6, p1

    .line 15
    invoke-direct/range {v0 .. v6}, LE1/D;-><init>(LD1/n;Lcom/djchany/iptv/ui/LiveActivity;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;LQ1/d;)V

    .line 16
    .line 17
    .line 18
    return-object p2
.end method

.method public final l(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    .line 1
    sget-object v0, LR1/a;->g:LR1/a;

    .line 2
    .line 3
    iget v1, p0, LE1/D;->k:I

    .line 4
    .line 5
    iget-object v2, p0, LE1/D;->l:LD1/n;

    .line 6
    .line 7
    const/4 v3, 0x1

    .line 8
    if-eqz v1, :cond_1

    .line 9
    .line 10
    if-ne v1, v3, :cond_0

    .line 11
    .line 12
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 17
    .line 18
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 19
    .line 20
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    throw p1

    .line 24
    :cond_1
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 25
    .line 26
    .line 27
    sget-object p1, LD1/F;->a:LD1/F;

    .line 28
    .line 29
    iget v1, v2, LD1/n;->a:I

    .line 30
    .line 31
    iput v3, p0, LE1/D;->k:I

    .line 32
    .line 33
    invoke-virtual {p1, v1, p0}, LD1/F;->b(ILS1/c;)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    if-ne p1, v0, :cond_2

    .line 38
    .line 39
    return-object v0

    .line 40
    :cond_2
    :goto_0
    check-cast p1, Ljava/util/List;

    .line 41
    .line 42
    iget-object v0, p0, LE1/D;->m:Lcom/djchany/iptv/ui/LiveActivity;

    .line 43
    .line 44
    iget-object v0, v0, Lcom/djchany/iptv/ui/LiveActivity;->Z:LD1/n;

    .line 45
    .line 46
    sget-object v1, LM1/k;->a:LM1/k;

    .line 47
    .line 48
    if-eqz v0, :cond_3

    .line 49
    .line 50
    iget v2, v2, LD1/n;->a:I

    .line 51
    .line 52
    iget v0, v0, LD1/n;->a:I

    .line 53
    .line 54
    if-ne v0, v2, :cond_3

    .line 55
    .line 56
    sget-object v0, LD1/F;->a:LD1/F;

    .line 57
    .line 58
    invoke-static {p1}, LD1/F;->f(Ljava/util/List;)LM1/e;

    .line 59
    .line 60
    .line 61
    move-result-object p1

    .line 62
    iget-object v0, p1, LM1/e;->g:Ljava/lang/Object;

    .line 63
    .line 64
    move-object v3, v0

    .line 65
    check-cast v3, LD1/l;

    .line 66
    .line 67
    iget-object p1, p1, LM1/e;->h:Ljava/lang/Object;

    .line 68
    .line 69
    move-object v4, p1

    .line 70
    check-cast v4, LD1/l;

    .line 71
    .line 72
    iget-object v5, p0, LE1/D;->n:Landroid/widget/TextView;

    .line 73
    .line 74
    iget-object v6, p0, LE1/D;->o:Landroid/widget/ProgressBar;

    .line 75
    .line 76
    iget-object v7, p0, LE1/D;->p:Landroid/widget/TextView;

    .line 77
    .line 78
    iget-object v2, p0, LE1/D;->m:Lcom/djchany/iptv/ui/LiveActivity;

    .line 79
    .line 80
    invoke-static/range {v2 .. v7}, Lcom/djchany/iptv/ui/LiveActivity;->n(Lcom/djchany/iptv/ui/LiveActivity;LD1/l;LD1/l;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V

    .line 81
    .line 82
    .line 83
    :cond_3
    return-object v1
.end method
