.class public final LE1/j;
.super LS1/h;
.source "SourceFile"

# interfaces
.implements LY1/l;


# instance fields
.field public final synthetic k:I

.field public final synthetic l:Lh/l;

.field public final synthetic m:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lh/l;Ljava/lang/Object;LQ1/d;I)V
    .locals 0

    .line 1
    iput p4, p0, LE1/j;->k:I

    iput-object p1, p0, LE1/j;->l:Lh/l;

    iput-object p2, p0, LE1/j;->m:Ljava/lang/Object;

    const/4 p1, 0x1

    invoke-direct {p0, p1, p3}, LS1/h;-><init>(ILQ1/d;)V

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    .line 1
    iget v0, p0, LE1/j;->k:I

    .line 2
    .line 3
    check-cast p1, LQ1/d;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    new-instance v0, LE1/j;

    .line 9
    .line 10
    iget-object v1, p0, LE1/j;->l:Lh/l;

    .line 11
    .line 12
    check-cast v1, Lcom/djchany/iptv/ui/SearchActivity;

    .line 13
    .line 14
    iget-object v2, p0, LE1/j;->m:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast v2, Landroid/text/Editable;

    .line 17
    .line 18
    const/4 v3, 0x3

    .line 19
    invoke-direct {v0, v1, v2, p1, v3}, LE1/j;-><init>(Lh/l;Ljava/lang/Object;LQ1/d;I)V

    .line 20
    .line 21
    .line 22
    sget-object p1, LM1/k;->a:LM1/k;

    .line 23
    .line 24
    invoke-virtual {v0, p1}, LE1/j;->l(Ljava/lang/Object;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    return-object p1

    .line 28
    :pswitch_0
    new-instance v0, LE1/j;

    .line 29
    .line 30
    iget-object v1, p0, LE1/j;->l:Lh/l;

    .line 31
    .line 32
    check-cast v1, Lcom/djchany/iptv/ui/LiveActivity;

    .line 33
    .line 34
    iget-object v2, p0, LE1/j;->m:Ljava/lang/Object;

    .line 35
    .line 36
    check-cast v2, LD1/n;

    .line 37
    .line 38
    const/4 v3, 0x2

    .line 39
    invoke-direct {v0, v1, v2, p1, v3}, LE1/j;-><init>(Lh/l;Ljava/lang/Object;LQ1/d;I)V

    .line 40
    .line 41
    .line 42
    sget-object p1, LM1/k;->a:LM1/k;

    .line 43
    .line 44
    invoke-virtual {v0, p1}, LE1/j;->l(Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    return-object p1

    .line 48
    :pswitch_1
    new-instance v0, LE1/j;

    .line 49
    .line 50
    iget-object v1, p0, LE1/j;->l:Lh/l;

    .line 51
    .line 52
    check-cast v1, Lcom/djchany/iptv/ui/LiveActivity;

    .line 53
    .line 54
    iget-object v2, p0, LE1/j;->m:Ljava/lang/Object;

    .line 55
    .line 56
    check-cast v2, LE1/C;

    .line 57
    .line 58
    const/4 v3, 0x1

    .line 59
    invoke-direct {v0, v1, v2, p1, v3}, LE1/j;-><init>(Lh/l;Ljava/lang/Object;LQ1/d;I)V

    .line 60
    .line 61
    .line 62
    sget-object p1, LM1/k;->a:LM1/k;

    .line 63
    .line 64
    invoke-virtual {v0, p1}, LE1/j;->l(Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    return-object p1

    .line 68
    :pswitch_2
    new-instance v0, LE1/j;

    .line 69
    .line 70
    iget-object v1, p0, LE1/j;->l:Lh/l;

    .line 71
    .line 72
    check-cast v1, Lcom/djchany/iptv/ui/BrowseActivity;

    .line 73
    .line 74
    iget-object v2, p0, LE1/j;->m:Ljava/lang/Object;

    .line 75
    .line 76
    check-cast v2, LE1/g;

    .line 77
    .line 78
    const/4 v3, 0x0

    .line 79
    invoke-direct {v0, v1, v2, p1, v3}, LE1/j;-><init>(Lh/l;Ljava/lang/Object;LQ1/d;I)V

    .line 80
    .line 81
    .line 82
    sget-object p1, LM1/k;->a:LM1/k;

    .line 83
    .line 84
    invoke-virtual {v0, p1}, LE1/j;->l(Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    .line 86
    .line 87
    return-object p1

    .line 88
    nop

    .line 89
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final l(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    .line 1
    sget-object v0, LM1/k;->a:LM1/k;

    .line 2
    .line 3
    iget-object v1, p0, LE1/j;->l:Lh/l;

    .line 4
    .line 5
    iget-object v2, p0, LE1/j;->m:Ljava/lang/Object;

    .line 6
    .line 7
    iget v3, p0, LE1/j;->k:I

    .line 8
    .line 9
    packed-switch v3, :pswitch_data_0

    .line 10
    .line 11
    .line 12
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    const/4 p1, 0x0

    .line 16
    check-cast v2, Landroid/text/Editable;

    .line 17
    .line 18
    if-eqz v2, :cond_0

    .line 19
    .line 20
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v2

    .line 24
    goto :goto_0

    .line 25
    :cond_0
    move-object v2, p1

    .line 26
    :goto_0
    if-nez v2, :cond_1

    .line 27
    .line 28
    const-string v2, ""

    .line 29
    .line 30
    :cond_1
    sget v3, Lcom/djchany/iptv/ui/SearchActivity;->O:I

    .line 31
    .line 32
    check-cast v1, Lcom/djchany/iptv/ui/SearchActivity;

    .line 33
    .line 34
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 35
    .line 36
    .line 37
    invoke-static {v2}, Lh2/g;->X0(Ljava/lang/String;)Ljava/lang/CharSequence;

    .line 38
    .line 39
    .line 40
    move-result-object v3

    .line 41
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v3

    .line 45
    invoke-static {v3}, LE1/r0;->f(Ljava/lang/String;)Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v3

    .line 49
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 50
    .line 51
    .line 52
    move-result v4

    .line 53
    const/4 v5, 0x2

    .line 54
    const-string v6, "tvStatus"

    .line 55
    .line 56
    if-ge v4, v5, :cond_3

    .line 57
    .line 58
    sget-object v2, LN1/r;->g:LN1/r;

    .line 59
    .line 60
    invoke-virtual {v1, v2, v2, v2}, Lcom/djchany/iptv/ui/SearchActivity;->q(Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    .line 61
    .line 62
    .line 63
    iget-object v1, v1, Lcom/djchany/iptv/ui/SearchActivity;->G:Landroid/widget/TextView;

    .line 64
    .line 65
    if-eqz v1, :cond_2

    .line 66
    .line 67
    const-string p1, "Escribe al menos 2 letras"

    .line 68
    .line 69
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 70
    .line 71
    .line 72
    goto :goto_1

    .line 73
    :cond_2
    invoke-static {v6}, LZ1/g;->h(Ljava/lang/String;)V

    .line 74
    .line 75
    .line 76
    throw p1

    .line 77
    :cond_3
    iget-object v4, v1, Lcom/djchany/iptv/ui/SearchActivity;->G:Landroid/widget/TextView;

    .line 78
    .line 79
    if-eqz v4, :cond_4

    .line 80
    .line 81
    const-string v5, "Buscando\u2026"

    .line 82
    .line 83
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 84
    .line 85
    .line 86
    invoke-static {v1}, Landroidx/lifecycle/H;->d(Landroidx/lifecycle/u;)Landroidx/lifecycle/p;

    .line 87
    .line 88
    .line 89
    move-result-object v4

    .line 90
    new-instance v5, LE1/X;

    .line 91
    .line 92
    invoke-direct {v5, v1, v3, v2, p1}, LE1/X;-><init>(Lcom/djchany/iptv/ui/SearchActivity;Ljava/lang/String;Ljava/lang/String;LQ1/d;)V

    .line 93
    .line 94
    .line 95
    const/4 v1, 0x3

    .line 96
    invoke-static {v4, p1, v5, v1}, Li2/u;->l(Li2/r;Lj2/c;LY1/p;I)Li2/f0;

    .line 97
    .line 98
    .line 99
    :goto_1
    return-object v0

    .line 100
    :cond_4
    invoke-static {v6}, LZ1/g;->h(Ljava/lang/String;)V

    .line 101
    .line 102
    .line 103
    throw p1

    .line 104
    :pswitch_0
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 105
    .line 106
    .line 107
    sget p1, Lcom/djchany/iptv/ui/LiveActivity;->n0:I

    .line 108
    .line 109
    check-cast v1, Lcom/djchany/iptv/ui/LiveActivity;

    .line 110
    .line 111
    check-cast v2, LD1/n;

    .line 112
    .line 113
    invoke-virtual {v1, v2}, Lcom/djchany/iptv/ui/LiveActivity;->A(LD1/n;)V

    .line 114
    .line 115
    .line 116
    return-object v0

    .line 117
    :pswitch_1
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 118
    .line 119
    .line 120
    check-cast v2, LE1/C;

    .line 121
    .line 122
    iget-object p1, v2, LE1/C;->a:Ljava/lang/String;

    .line 123
    .line 124
    sget v2, Lcom/djchany/iptv/ui/LiveActivity;->n0:I

    .line 125
    .line 126
    check-cast v1, Lcom/djchany/iptv/ui/LiveActivity;

    .line 127
    .line 128
    invoke-virtual {v1, p1}, Lcom/djchany/iptv/ui/LiveActivity;->z(Ljava/lang/String;)V

    .line 129
    .line 130
    .line 131
    return-object v0

    .line 132
    :pswitch_2
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 133
    .line 134
    .line 135
    check-cast v2, LE1/g;

    .line 136
    .line 137
    iget-object p1, v2, LE1/g;->a:Ljava/lang/String;

    .line 138
    .line 139
    sget-object v2, Lcom/djchany/iptv/ui/BrowseActivity;->T:Ljava/util/List;

    .line 140
    .line 141
    const/4 v2, 0x0

    .line 142
    check-cast v1, Lcom/djchany/iptv/ui/BrowseActivity;

    .line 143
    .line 144
    invoke-virtual {v1, p1, v2}, Lcom/djchany/iptv/ui/BrowseActivity;->n(Ljava/lang/String;Z)V

    .line 145
    .line 146
    .line 147
    return-object v0

    .line 148
    nop

    .line 149
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
