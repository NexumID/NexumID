.class public final Lcom/djchany/iptv/ui/ActivationActivity;
.super Lh/l;
.source "SourceFile"


# static fields
.field public static final synthetic H:I


# instance fields
.field public E:Li2/f0;

.field public F:Landroid/widget/TextView;

.field public final G:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Lh/l;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 5
    .line 6
    .line 7
    move-result-wide v0

    .line 8
    iput-wide v0, p0, Lcom/djchany/iptv/ui/ActivationActivity;->G:J

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-super {p0, p1}, Lh/l;->onCreate(Landroid/os/Bundle;)V

    .line 3
    .line 4
    .line 5
    invoke-static {p0}, Ly2/l;->f(Lh/l;)V

    .line 6
    .line 7
    .line 8
    const p1, 0x7f0d001c

    .line 9
    .line 10
    .line 11
    invoke-virtual {p0, p1}, Lh/l;->setContentView(I)V

    .line 12
    .line 13
    .line 14
    const p1, 0x7f0a0155

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    check-cast p1, Landroid/widget/TextView;

    .line 22
    .line 23
    iput-object p1, p0, Lcom/djchany/iptv/ui/ActivationActivity;->F:Landroid/widget/TextView;

    .line 24
    .line 25
    invoke-static {}, LD1/j;->c()Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    const v1, 0x7f0a0136

    .line 30
    .line 31
    .line 32
    invoke-virtual {p0, v1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    check-cast v1, Landroid/widget/TextView;

    .line 37
    .line 38
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 39
    .line 40
    .line 41
    const v1, 0x7f0a004e

    .line 42
    .line 43
    .line 44
    invoke-virtual {p0, v1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 45
    .line 46
    .line 47
    move-result-object v1

    .line 48
    check-cast v1, Landroid/widget/Button;

    .line 49
    .line 50
    const v2, 0x7f0a0049

    .line 51
    .line 52
    .line 53
    invoke-virtual {p0, v2}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 54
    .line 55
    .line 56
    move-result-object v2

    .line 57
    check-cast v2, Landroid/widget/Button;

    .line 58
    .line 59
    invoke-static {}, Ly2/l;->N()Z

    .line 60
    .line 61
    .line 62
    move-result v3

    .line 63
    if-eqz v3, :cond_0

    .line 64
    .line 65
    const/4 v3, 0x0

    .line 66
    goto :goto_0

    .line 67
    :cond_0
    const/16 v3, 0x8

    .line 68
    .line 69
    :goto_0
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 70
    .line 71
    .line 72
    new-instance v3, LE1/a;

    .line 73
    .line 74
    invoke-direct {v3, p1, v0, p0}, LE1/a;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 75
    .line 76
    .line 77
    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 78
    .line 79
    .line 80
    new-instance p1, LE1/b;

    .line 81
    .line 82
    invoke-direct {p1, v0, p0}, LE1/b;-><init>(ILjava/lang/Object;)V

    .line 83
    .line 84
    .line 85
    invoke-virtual {v2, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 86
    .line 87
    .line 88
    const/4 p1, 0x2

    .line 89
    new-array p1, p1, [Landroid/widget/Button;

    .line 90
    .line 91
    aput-object v1, p1, v0

    .line 92
    .line 93
    const/4 v0, 0x1

    .line 94
    aput-object v2, p1, v0

    .line 95
    .line 96
    invoke-static {p1}, LN1/j;->s0([Ljava/lang/Object;)Ljava/util/List;

    .line 97
    .line 98
    .line 99
    move-result-object p1

    .line 100
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 101
    .line 102
    .line 103
    move-result-object p1

    .line 104
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 105
    .line 106
    .line 107
    move-result v0

    .line 108
    if-eqz v0, :cond_1

    .line 109
    .line 110
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 111
    .line 112
    .line 113
    move-result-object v0

    .line 114
    check-cast v0, Landroid/widget/Button;

    .line 115
    .line 116
    invoke-static {v0}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 117
    .line 118
    .line 119
    const v1, 0x3f851eb8    # 1.04f

    .line 120
    .line 121
    .line 122
    invoke-static {v0, v1}, LE1/r0;->c(Landroid/view/View;F)V

    .line 123
    .line 124
    .line 125
    goto :goto_1

    .line 126
    :cond_1
    invoke-virtual {v2}, Landroid/view/View;->requestFocus()Z

    .line 127
    .line 128
    .line 129
    return-void
.end method

.method public final onStart()V
    .locals 4

    .line 1
    invoke-super {p0}, Lh/l;->onStart()V

    .line 2
    .line 3
    .line 4
    invoke-static {p0}, Landroidx/lifecycle/H;->d(Landroidx/lifecycle/u;)Landroidx/lifecycle/p;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    new-instance v1, LE1/c;

    .line 9
    .line 10
    const/4 v2, 0x0

    .line 11
    invoke-direct {v1, p0, v2}, LE1/c;-><init>(Lcom/djchany/iptv/ui/ActivationActivity;LQ1/d;)V

    .line 12
    .line 13
    .line 14
    const/4 v3, 0x3

    .line 15
    invoke-static {v0, v2, v1, v3}, Li2/u;->l(Li2/r;Lj2/c;LY1/p;I)Li2/f0;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    iput-object v0, p0, Lcom/djchany/iptv/ui/ActivationActivity;->E:Li2/f0;

    .line 20
    .line 21
    return-void
.end method

.method public final onStop()V
    .locals 1

    .line 1
    invoke-super {p0}, Lh/l;->onStop()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/djchany/iptv/ui/ActivationActivity;->E:Li2/f0;

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    invoke-static {v0}, Li2/u;->b(Li2/S;)V

    .line 9
    .line 10
    .line 11
    :cond_0
    return-void
.end method
