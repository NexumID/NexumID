.class public final LE1/G;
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

.field public final synthetic q:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(LD1/n;Lcom/djchany/iptv/ui/LiveActivity;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/TextView;LQ1/d;)V
    .locals 0

    .line 1
    iput-object p1, p0, LE1/G;->l:LD1/n;

    .line 2
    .line 3
    iput-object p2, p0, LE1/G;->m:Lcom/djchany/iptv/ui/LiveActivity;

    .line 4
    .line 5
    iput-object p3, p0, LE1/G;->n:Landroid/widget/TextView;

    .line 6
    .line 7
    iput-object p4, p0, LE1/G;->o:Landroid/widget/ProgressBar;

    .line 8
    .line 9
    iput-object p5, p0, LE1/G;->p:Landroid/widget/TextView;

    .line 10
    .line 11
    iput-object p6, p0, LE1/G;->q:Landroid/widget/TextView;

    .line 12
    .line 13
    const/4 p1, 0x2

    .line 14
    invoke-direct {p0, p1, p7}, LS1/h;-><init>(ILQ1/d;)V

    .line 15
    .line 16
    .line 17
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
    invoke-virtual {p0, p2, p1}, LE1/G;->k(LQ1/d;Ljava/lang/Object;)LQ1/d;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    check-cast p1, LE1/G;

    .line 10
    .line 11
    sget-object p2, LM1/k;->a:LM1/k;

    .line 12
    .line 13
    invoke-virtual {p1, p2}, LE1/G;->l(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    return-object p1
.end method

.method public final k(LQ1/d;Ljava/lang/Object;)LQ1/d;
    .locals 8

    .line 1
    new-instance p2, LE1/G;

    .line 2
    .line 3
    iget-object v5, p0, LE1/G;->p:Landroid/widget/TextView;

    .line 4
    .line 5
    iget-object v6, p0, LE1/G;->q:Landroid/widget/TextView;

    .line 6
    .line 7
    iget-object v3, p0, LE1/G;->n:Landroid/widget/TextView;

    .line 8
    .line 9
    iget-object v4, p0, LE1/G;->o:Landroid/widget/ProgressBar;

    .line 10
    .line 11
    iget-object v1, p0, LE1/G;->l:LD1/n;

    .line 12
    .line 13
    iget-object v2, p0, LE1/G;->m:Lcom/djchany/iptv/ui/LiveActivity;

    .line 14
    .line 15
    move-object v0, p2

    .line 16
    move-object v7, p1

    .line 17
    invoke-direct/range {v0 .. v7}, LE1/G;-><init>(LD1/n;Lcom/djchany/iptv/ui/LiveActivity;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/TextView;LQ1/d;)V

    .line 18
    .line 19
    .line 20
    return-object p2
.end method

.method public final l(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    .line 1
    sget-object v0, LR1/a;->g:LR1/a;

    .line 2
    .line 3
    iget v1, p0, LE1/G;->k:I

    .line 4
    .line 5
    iget-object v2, p0, LE1/G;->l:LD1/n;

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
    iput v3, p0, LE1/G;->k:I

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
    iget-object v0, p0, LE1/G;->m:Lcom/djchany/iptv/ui/LiveActivity;

    .line 43
    .line 44
    iget-boolean v1, v0, Lcom/djchany/iptv/ui/LiveActivity;->c0:Z

    .line 45
    .line 46
    if-eqz v1, :cond_3

    .line 47
    .line 48
    :goto_1
    iget-object v0, v0, Lcom/djchany/iptv/ui/LiveActivity;->Z:LD1/n;

    .line 49
    .line 50
    goto :goto_2

    .line 51
    :cond_3
    iget-object v1, v0, Lcom/djchany/iptv/ui/LiveActivity;->a0:LD1/n;

    .line 52
    .line 53
    if-nez v1, :cond_4

    .line 54
    .line 55
    goto :goto_1

    .line 56
    :cond_4
    move-object v0, v1

    .line 57
    :goto_2
    sget-object v1, LM1/k;->a:LM1/k;

    .line 58
    .line 59
    if-eqz v0, :cond_7

    .line 60
    .line 61
    iget v2, v2, LD1/n;->a:I

    .line 62
    .line 63
    iget v0, v0, LD1/n;->a:I

    .line 64
    .line 65
    if-ne v0, v2, :cond_7

    .line 66
    .line 67
    sget-object v0, LD1/F;->a:LD1/F;

    .line 68
    .line 69
    invoke-static {p1}, LD1/F;->f(Ljava/util/List;)LM1/e;

    .line 70
    .line 71
    .line 72
    move-result-object v0

    .line 73
    iget-object v2, v0, LM1/e;->g:Ljava/lang/Object;

    .line 74
    .line 75
    check-cast v2, LD1/l;

    .line 76
    .line 77
    iget-object v0, v0, LM1/e;->h:Ljava/lang/Object;

    .line 78
    .line 79
    move-object v5, v0

    .line 80
    check-cast v5, LD1/l;

    .line 81
    .line 82
    iget-object v6, p0, LE1/G;->n:Landroid/widget/TextView;

    .line 83
    .line 84
    iget-object v7, p0, LE1/G;->o:Landroid/widget/ProgressBar;

    .line 85
    .line 86
    iget-object v8, p0, LE1/G;->p:Landroid/widget/TextView;

    .line 87
    .line 88
    iget-object v3, p0, LE1/G;->m:Lcom/djchany/iptv/ui/LiveActivity;

    .line 89
    .line 90
    move-object v4, v2

    .line 91
    invoke-static/range {v3 .. v8}, Lcom/djchany/iptv/ui/LiveActivity;->n(Lcom/djchany/iptv/ui/LiveActivity;LD1/l;LD1/l;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V

    .line 92
    .line 93
    .line 94
    if-eqz v2, :cond_5

    .line 95
    .line 96
    iget-object v0, v2, LD1/l;->b:Ljava/lang/String;

    .line 97
    .line 98
    if-eqz v0, :cond_5

    .line 99
    .line 100
    goto :goto_4

    .line 101
    :cond_5
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 102
    .line 103
    .line 104
    move-result p1

    .line 105
    if-eqz p1, :cond_6

    .line 106
    .line 107
    const-string p1, "Sin gu\u00eda de programaci\u00f3n"

    .line 108
    .line 109
    :goto_3
    move-object v0, p1

    .line 110
    goto :goto_4

    .line 111
    :cond_6
    const-string p1, ""

    .line 112
    .line 113
    goto :goto_3

    .line 114
    :goto_4
    iget-object p1, p0, LE1/G;->q:Landroid/widget/TextView;

    .line 115
    .line 116
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 117
    .line 118
    .line 119
    :cond_7
    return-object v1
.end method
