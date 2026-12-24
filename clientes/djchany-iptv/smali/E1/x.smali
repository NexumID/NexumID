.class public final synthetic LE1/x;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LY1/p;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Lcom/djchany/iptv/ui/LiveActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/djchany/iptv/ui/LiveActivity;I)V
    .locals 0

    .line 1
    iput p2, p0, LE1/x;->g:I

    iput-object p1, p0, LE1/x;->h:Lcom/djchany/iptv/ui/LiveActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 1
    const-string v0, "c"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const-string v2, "ch"

    .line 5
    .line 6
    sget-object v3, LM1/k;->a:LM1/k;

    .line 7
    .line 8
    iget-object v4, p0, LE1/x;->h:Lcom/djchany/iptv/ui/LiveActivity;

    .line 9
    .line 10
    iget v5, p0, LE1/x;->g:I

    .line 11
    .line 12
    packed-switch v5, :pswitch_data_0

    .line 13
    .line 14
    .line 15
    check-cast p1, LD1/n;

    .line 16
    .line 17
    check-cast p2, Ljava/lang/Integer;

    .line 18
    .line 19
    sget p2, Lcom/djchany/iptv/ui/LiveActivity;->n0:I

    .line 20
    .line 21
    invoke-static {p1, v2}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {v4, p1}, Lcom/djchany/iptv/ui/LiveActivity;->D(LD1/n;)V

    .line 25
    .line 26
    .line 27
    return-object v3

    .line 28
    :pswitch_0
    check-cast p1, LD1/n;

    .line 29
    .line 30
    check-cast p2, Ljava/lang/Integer;

    .line 31
    .line 32
    sget p2, Lcom/djchany/iptv/ui/LiveActivity;->n0:I

    .line 33
    .line 34
    invoke-static {p1, v2}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    iget-object p2, v4, Lcom/djchany/iptv/ui/LiveActivity;->Z:LD1/n;

    .line 38
    .line 39
    if-eqz p2, :cond_0

    .line 40
    .line 41
    iget p2, p2, LD1/n;->a:I

    .line 42
    .line 43
    iget v0, p1, LD1/n;->a:I

    .line 44
    .line 45
    if-ne p2, v0, :cond_0

    .line 46
    .line 47
    invoke-virtual {v4}, Lcom/djchany/iptv/ui/LiveActivity;->s()V

    .line 48
    .line 49
    .line 50
    goto :goto_0

    .line 51
    :cond_0
    invoke-virtual {v4, p1}, Lcom/djchany/iptv/ui/LiveActivity;->w(LD1/n;)V

    .line 52
    .line 53
    .line 54
    :goto_0
    return-object v3

    .line 55
    :pswitch_1
    check-cast p1, LD1/n;

    .line 56
    .line 57
    check-cast p2, Ljava/lang/Integer;

    .line 58
    .line 59
    sget p2, Lcom/djchany/iptv/ui/LiveActivity;->n0:I

    .line 60
    .line 61
    invoke-static {p1, v2}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    iput-object p1, v4, Lcom/djchany/iptv/ui/LiveActivity;->a0:LD1/n;

    .line 65
    .line 66
    iget-object p2, v4, Lcom/djchany/iptv/ui/LiveActivity;->h0:LM1/h;

    .line 67
    .line 68
    invoke-virtual {p2}, LM1/h;->getValue()Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    move-result-object p2

    .line 72
    check-cast p2, LE1/m;

    .line 73
    .line 74
    new-instance v0, LE1/j;

    .line 75
    .line 76
    const/4 v2, 0x2

    .line 77
    invoke-direct {v0, v4, p1, v1, v2}, LE1/j;-><init>(Lh/l;Ljava/lang/Object;LQ1/d;I)V

    .line 78
    .line 79
    .line 80
    invoke-virtual {p2, v0}, LE1/m;->a(LY1/l;)V

    .line 81
    .line 82
    .line 83
    return-object v3

    .line 84
    :pswitch_2
    check-cast p1, LE1/C;

    .line 85
    .line 86
    check-cast p2, Ljava/lang/Integer;

    .line 87
    .line 88
    sget p2, Lcom/djchany/iptv/ui/LiveActivity;->n0:I

    .line 89
    .line 90
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 91
    .line 92
    .line 93
    iget-object p1, p1, LE1/C;->a:Ljava/lang/String;

    .line 94
    .line 95
    invoke-virtual {v4, p1}, Lcom/djchany/iptv/ui/LiveActivity;->z(Ljava/lang/String;)V

    .line 96
    .line 97
    .line 98
    invoke-static {}, Ly2/l;->N()Z

    .line 99
    .line 100
    .line 101
    move-result p1

    .line 102
    if-nez p1, :cond_2

    .line 103
    .line 104
    iget-object p1, v4, Lcom/djchany/iptv/ui/LiveActivity;->N:Landroidx/recyclerview/widget/RecyclerView;

    .line 105
    .line 106
    if-eqz p1, :cond_1

    .line 107
    .line 108
    new-instance p2, LE1/y;

    .line 109
    .line 110
    const/4 v0, 0x0

    .line 111
    invoke-direct {p2, v4, v0}, LE1/y;-><init>(Lcom/djchany/iptv/ui/LiveActivity;I)V

    .line 112
    .line 113
    .line 114
    invoke-virtual {p1, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 115
    .line 116
    .line 117
    goto :goto_1

    .line 118
    :cond_1
    const-string p1, "rvChannels"

    .line 119
    .line 120
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 121
    .line 122
    .line 123
    throw v1

    .line 124
    :cond_2
    :goto_1
    return-object v3

    .line 125
    :pswitch_3
    check-cast p1, LE1/C;

    .line 126
    .line 127
    check-cast p2, Ljava/lang/Integer;

    .line 128
    .line 129
    sget p2, Lcom/djchany/iptv/ui/LiveActivity;->n0:I

    .line 130
    .line 131
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 132
    .line 133
    .line 134
    iget-object p2, v4, Lcom/djchany/iptv/ui/LiveActivity;->X:Ljava/lang/String;

    .line 135
    .line 136
    iget-object v0, p1, LE1/C;->a:Ljava/lang/String;

    .line 137
    .line 138
    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 139
    .line 140
    .line 141
    move-result p2

    .line 142
    if-nez p2, :cond_3

    .line 143
    .line 144
    iget-object p2, v4, Lcom/djchany/iptv/ui/LiveActivity;->g0:LM1/h;

    .line 145
    .line 146
    invoke-virtual {p2}, LM1/h;->getValue()Ljava/lang/Object;

    .line 147
    .line 148
    .line 149
    move-result-object p2

    .line 150
    check-cast p2, LE1/m;

    .line 151
    .line 152
    new-instance v0, LE1/j;

    .line 153
    .line 154
    const/4 v2, 0x1

    .line 155
    invoke-direct {v0, v4, p1, v1, v2}, LE1/j;-><init>(Lh/l;Ljava/lang/Object;LQ1/d;I)V

    .line 156
    .line 157
    .line 158
    invoke-virtual {p2, v0}, LE1/m;->a(LY1/l;)V

    .line 159
    .line 160
    .line 161
    :cond_3
    return-object v3

    .line 162
    nop

    .line 163
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
