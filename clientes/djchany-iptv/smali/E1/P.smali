.class public final synthetic LE1/P;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LY1/p;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Lcom/djchany/iptv/ui/SearchActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/djchany/iptv/ui/SearchActivity;I)V
    .locals 0

    .line 1
    iput p2, p0, LE1/P;->g:I

    iput-object p1, p0, LE1/P;->h:Lcom/djchany/iptv/ui/SearchActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    .line 1
    const-string v0, "ch"

    .line 2
    .line 3
    const-string v1, "image"

    .line 4
    .line 5
    const-string v2, "id"

    .line 6
    .line 7
    const-string v3, "name"

    .line 8
    .line 9
    const-string v4, "ctx"

    .line 10
    .line 11
    const-string v5, "p"

    .line 12
    .line 13
    sget-object v6, LM1/k;->a:LM1/k;

    .line 14
    .line 15
    iget-object v7, p0, LE1/P;->h:Lcom/djchany/iptv/ui/SearchActivity;

    .line 16
    .line 17
    iget v8, p0, LE1/P;->g:I

    .line 18
    .line 19
    packed-switch v8, :pswitch_data_0

    .line 20
    .line 21
    .line 22
    check-cast p1, LD1/q;

    .line 23
    .line 24
    check-cast p2, Ljava/lang/Integer;

    .line 25
    .line 26
    sget p2, Lcom/djchany/iptv/ui/SearchActivity;->O:I

    .line 27
    .line 28
    invoke-static {p1, v5}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    iget p1, p1, LD1/q;->a:I

    .line 32
    .line 33
    const-string p2, "series"

    .line 34
    .line 35
    invoke-virtual {v7, p1, p2}, Lcom/djchany/iptv/ui/SearchActivity;->o(ILjava/lang/String;)V

    .line 36
    .line 37
    .line 38
    return-object v6

    .line 39
    :pswitch_0
    check-cast p1, LD1/q;

    .line 40
    .line 41
    check-cast p2, Ljava/lang/Integer;

    .line 42
    .line 43
    sget p2, Lcom/djchany/iptv/ui/SearchActivity;->O:I

    .line 44
    .line 45
    invoke-static {p1, v5}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    invoke-static {v7, v4}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    iget-object p2, p1, LD1/q;->b:Ljava/lang/String;

    .line 52
    .line 53
    invoke-static {p2, v3}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    new-instance v0, Landroid/content/Intent;

    .line 57
    .line 58
    const-class v4, Lcom/djchany/iptv/ui/SeriesDetailActivity;

    .line 59
    .line 60
    invoke-direct {v0, v7, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 61
    .line 62
    .line 63
    iget v4, p1, LD1/q;->a:I

    .line 64
    .line 65
    invoke-virtual {v0, v2, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    invoke-virtual {v0, v3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 70
    .line 71
    .line 72
    move-result-object p2

    .line 73
    iget-object p1, p1, LD1/q;->c:Ljava/lang/String;

    .line 74
    .line 75
    invoke-virtual {p2, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 76
    .line 77
    .line 78
    move-result-object p1

    .line 79
    invoke-virtual {v7, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 80
    .line 81
    .line 82
    return-object v6

    .line 83
    :pswitch_1
    check-cast p1, LD1/q;

    .line 84
    .line 85
    check-cast p2, Ljava/lang/Integer;

    .line 86
    .line 87
    sget p2, Lcom/djchany/iptv/ui/SearchActivity;->O:I

    .line 88
    .line 89
    invoke-static {p1, v5}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 90
    .line 91
    .line 92
    iget p1, p1, LD1/q;->a:I

    .line 93
    .line 94
    const-string p2, "vod"

    .line 95
    .line 96
    invoke-virtual {v7, p1, p2}, Lcom/djchany/iptv/ui/SearchActivity;->o(ILjava/lang/String;)V

    .line 97
    .line 98
    .line 99
    return-object v6

    .line 100
    :pswitch_2
    check-cast p1, LD1/q;

    .line 101
    .line 102
    check-cast p2, Ljava/lang/Integer;

    .line 103
    .line 104
    sget p2, Lcom/djchany/iptv/ui/SearchActivity;->O:I

    .line 105
    .line 106
    invoke-static {p1, v5}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 107
    .line 108
    .line 109
    invoke-static {v7, v4}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 110
    .line 111
    .line 112
    new-instance p2, Landroid/content/Intent;

    .line 113
    .line 114
    const-class v0, Lcom/djchany/iptv/ui/VodDetailActivity;

    .line 115
    .line 116
    invoke-direct {p2, v7, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 117
    .line 118
    .line 119
    iget v0, p1, LD1/q;->a:I

    .line 120
    .line 121
    invoke-virtual {p2, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 122
    .line 123
    .line 124
    move-result-object p2

    .line 125
    iget-object v0, p1, LD1/q;->b:Ljava/lang/String;

    .line 126
    .line 127
    invoke-virtual {p2, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 128
    .line 129
    .line 130
    move-result-object p2

    .line 131
    iget-object v0, p1, LD1/q;->c:Ljava/lang/String;

    .line 132
    .line 133
    invoke-virtual {p2, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 134
    .line 135
    .line 136
    move-result-object p2

    .line 137
    iget-object p1, p1, LD1/q;->g:Ljava/lang/String;

    .line 138
    .line 139
    const-string v0, "ext"

    .line 140
    .line 141
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 142
    .line 143
    .line 144
    move-result-object p1

    .line 145
    invoke-virtual {v7, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 146
    .line 147
    .line 148
    return-object v6

    .line 149
    :pswitch_3
    check-cast p1, LD1/n;

    .line 150
    .line 151
    check-cast p2, Ljava/lang/Integer;

    .line 152
    .line 153
    sget p2, Lcom/djchany/iptv/ui/SearchActivity;->O:I

    .line 154
    .line 155
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 156
    .line 157
    .line 158
    iget p1, p1, LD1/n;->a:I

    .line 159
    .line 160
    const-string p2, "live"

    .line 161
    .line 162
    invoke-virtual {v7, p1, p2}, Lcom/djchany/iptv/ui/SearchActivity;->o(ILjava/lang/String;)V

    .line 163
    .line 164
    .line 165
    return-object v6

    .line 166
    :pswitch_4
    check-cast p1, LD1/n;

    .line 167
    .line 168
    check-cast p2, Ljava/lang/Integer;

    .line 169
    .line 170
    sget p2, Lcom/djchany/iptv/ui/SearchActivity;->O:I

    .line 171
    .line 172
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 173
    .line 174
    .line 175
    invoke-static {v7, v4}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 176
    .line 177
    .line 178
    new-instance p2, Landroid/content/Intent;

    .line 179
    .line 180
    const-class v0, Lcom/djchany/iptv/ui/LiveActivity;

    .line 181
    .line 182
    invoke-direct {p2, v7, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 183
    .line 184
    .line 185
    const-string v0, "play_id"

    .line 186
    .line 187
    iget p1, p1, LD1/n;->a:I

    .line 188
    .line 189
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 190
    .line 191
    .line 192
    move-result-object p1

    .line 193
    invoke-virtual {v7, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 194
    .line 195
    .line 196
    return-object v6

    .line 197
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
