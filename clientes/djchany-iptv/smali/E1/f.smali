.class public final synthetic LE1/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LY1/p;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Lcom/djchany/iptv/ui/BrowseActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/djchany/iptv/ui/BrowseActivity;I)V
    .locals 0

    .line 1
    iput p2, p0, LE1/f;->g:I

    iput-object p1, p0, LE1/f;->h:Lcom/djchany/iptv/ui/BrowseActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    .line 1
    const/4 v0, 0x0

    .line 2
    const-string v1, "c"

    .line 3
    .line 4
    const-string v2, "p"

    .line 5
    .line 6
    const/4 v3, 0x0

    .line 7
    sget-object v4, LM1/k;->a:LM1/k;

    .line 8
    .line 9
    iget-object v5, p0, LE1/f;->h:Lcom/djchany/iptv/ui/BrowseActivity;

    .line 10
    .line 11
    iget v6, p0, LE1/f;->g:I

    .line 12
    .line 13
    packed-switch v6, :pswitch_data_0

    .line 14
    .line 15
    .line 16
    check-cast p1, LD1/q;

    .line 17
    .line 18
    check-cast p2, Ljava/lang/Integer;

    .line 19
    .line 20
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    .line 21
    .line 22
    .line 23
    move-result p2

    .line 24
    sget-object v0, Lcom/djchany/iptv/ui/BrowseActivity;->T:Ljava/util/List;

    .line 25
    .line 26
    invoke-static {p1, v2}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {v5, p1, p2}, Lcom/djchany/iptv/ui/BrowseActivity;->o(LD1/q;I)V

    .line 30
    .line 31
    .line 32
    return-object v4

    .line 33
    :pswitch_0
    check-cast p1, LD1/q;

    .line 34
    .line 35
    check-cast p2, Ljava/lang/Integer;

    .line 36
    .line 37
    sget-object p2, Lcom/djchany/iptv/ui/BrowseActivity;->T:Ljava/util/List;

    .line 38
    .line 39
    invoke-static {p1, v2}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    iget-object p2, v5, Lcom/djchany/iptv/ui/BrowseActivity;->E:Ljava/lang/String;

    .line 43
    .line 44
    if-eqz p2, :cond_1

    .line 45
    .line 46
    const-string v0, "vod"

    .line 47
    .line 48
    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 49
    .line 50
    .line 51
    move-result p2

    .line 52
    const-string v0, "image"

    .line 53
    .line 54
    const-string v1, "name"

    .line 55
    .line 56
    const-string v2, "id"

    .line 57
    .line 58
    iget-object v3, p1, LD1/q;->c:Ljava/lang/String;

    .line 59
    .line 60
    iget-object v6, p1, LD1/q;->b:Ljava/lang/String;

    .line 61
    .line 62
    iget v7, p1, LD1/q;->a:I

    .line 63
    .line 64
    if-eqz p2, :cond_0

    .line 65
    .line 66
    new-instance p2, Landroid/content/Intent;

    .line 67
    .line 68
    const-class v8, Lcom/djchany/iptv/ui/VodDetailActivity;

    .line 69
    .line 70
    invoke-direct {p2, v5, v8}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 71
    .line 72
    .line 73
    invoke-virtual {p2, v2, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 74
    .line 75
    .line 76
    move-result-object p2

    .line 77
    invoke-virtual {p2, v1, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 78
    .line 79
    .line 80
    move-result-object p2

    .line 81
    invoke-virtual {p2, v0, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 82
    .line 83
    .line 84
    move-result-object p2

    .line 85
    iget-object p1, p1, LD1/q;->g:Ljava/lang/String;

    .line 86
    .line 87
    const-string v0, "ext"

    .line 88
    .line 89
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 90
    .line 91
    .line 92
    move-result-object p1

    .line 93
    invoke-virtual {v5, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 94
    .line 95
    .line 96
    goto :goto_0

    .line 97
    :cond_0
    invoke-static {v6, v1}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 98
    .line 99
    .line 100
    new-instance p1, Landroid/content/Intent;

    .line 101
    .line 102
    const-class p2, Lcom/djchany/iptv/ui/SeriesDetailActivity;

    .line 103
    .line 104
    invoke-direct {p1, v5, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 105
    .line 106
    .line 107
    invoke-virtual {p1, v2, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 108
    .line 109
    .line 110
    move-result-object p1

    .line 111
    invoke-virtual {p1, v1, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 112
    .line 113
    .line 114
    move-result-object p1

    .line 115
    invoke-virtual {p1, v0, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 116
    .line 117
    .line 118
    move-result-object p1

    .line 119
    invoke-virtual {v5, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 120
    .line 121
    .line 122
    :goto_0
    return-object v4

    .line 123
    :cond_1
    const-string p1, "type"

    .line 124
    .line 125
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 126
    .line 127
    .line 128
    throw v3

    .line 129
    :pswitch_1
    check-cast p1, LE1/g;

    .line 130
    .line 131
    check-cast p2, Ljava/lang/Integer;

    .line 132
    .line 133
    sget-object p2, Lcom/djchany/iptv/ui/BrowseActivity;->T:Ljava/util/List;

    .line 134
    .line 135
    invoke-static {p1, v1}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 136
    .line 137
    .line 138
    iget-object p1, p1, LE1/g;->a:Ljava/lang/String;

    .line 139
    .line 140
    invoke-virtual {v5, p1, v0}, Lcom/djchany/iptv/ui/BrowseActivity;->n(Ljava/lang/String;Z)V

    .line 141
    .line 142
    .line 143
    iget-object p1, v5, Lcom/djchany/iptv/ui/BrowseActivity;->G:Landroidx/recyclerview/widget/RecyclerView;

    .line 144
    .line 145
    if-eqz p1, :cond_2

    .line 146
    .line 147
    new-instance p2, LE/x;

    .line 148
    .line 149
    const/4 v0, 0x1

    .line 150
    invoke-direct {p2, v0, v5}, LE/x;-><init>(ILjava/lang/Object;)V

    .line 151
    .line 152
    .line 153
    invoke-virtual {p1, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 154
    .line 155
    .line 156
    return-object v4

    .line 157
    :cond_2
    const-string p1, "rvGrid"

    .line 158
    .line 159
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 160
    .line 161
    .line 162
    throw v3

    .line 163
    :pswitch_2
    check-cast p1, LE1/g;

    .line 164
    .line 165
    check-cast p2, Ljava/lang/Integer;

    .line 166
    .line 167
    sget-object p2, Lcom/djchany/iptv/ui/BrowseActivity;->T:Ljava/util/List;

    .line 168
    .line 169
    invoke-static {p1, v1}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 170
    .line 171
    .line 172
    iget-object p2, v5, Lcom/djchany/iptv/ui/BrowseActivity;->P:Ljava/lang/String;

    .line 173
    .line 174
    iget-object v1, p1, LE1/g;->a:Ljava/lang/String;

    .line 175
    .line 176
    invoke-virtual {v1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 177
    .line 178
    .line 179
    move-result p2

    .line 180
    if-nez p2, :cond_3

    .line 181
    .line 182
    iget-object p2, v5, Lcom/djchany/iptv/ui/BrowseActivity;->S:LM1/h;

    .line 183
    .line 184
    invoke-virtual {p2}, LM1/h;->getValue()Ljava/lang/Object;

    .line 185
    .line 186
    .line 187
    move-result-object p2

    .line 188
    check-cast p2, LE1/m;

    .line 189
    .line 190
    new-instance v1, LE1/j;

    .line 191
    .line 192
    invoke-direct {v1, v5, p1, v3, v0}, LE1/j;-><init>(Lh/l;Ljava/lang/Object;LQ1/d;I)V

    .line 193
    .line 194
    .line 195
    invoke-virtual {p2, v1}, LE1/m;->a(LY1/l;)V

    .line 196
    .line 197
    .line 198
    :cond_3
    return-object v4

    .line 199
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
