.class public final synthetic LE1/w;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LY1/q;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Lcom/djchany/iptv/ui/LiveActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/djchany/iptv/ui/LiveActivity;I)V
    .locals 0

    .line 1
    iput p2, p0, LE1/w;->g:I

    iput-object p1, p0, LE1/w;->h:Lcom/djchany/iptv/ui/LiveActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final f(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 1
    sget-object v0, LM1/k;->a:LM1/k;

    .line 2
    .line 3
    iget-object v1, p0, LE1/w;->h:Lcom/djchany/iptv/ui/LiveActivity;

    .line 4
    .line 5
    const v2, 0x7f0a0141

    .line 6
    .line 7
    .line 8
    const-string v3, "v"

    .line 9
    .line 10
    iget v4, p0, LE1/w;->g:I

    .line 11
    .line 12
    check-cast p1, Landroid/view/View;

    .line 13
    .line 14
    packed-switch v4, :pswitch_data_0

    .line 15
    .line 16
    .line 17
    check-cast p2, LD1/n;

    .line 18
    .line 19
    check-cast p3, Ljava/lang/Integer;

    .line 20
    .line 21
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    .line 22
    .line 23
    .line 24
    move-result p3

    .line 25
    sget v4, Lcom/djchany/iptv/ui/LiveActivity;->n0:I

    .line 26
    .line 27
    invoke-static {p1, v3}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    const-string v3, "ch"

    .line 31
    .line 32
    invoke-static {p2, v3}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    const v3, 0x7f0a0145

    .line 36
    .line 37
    .line 38
    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 39
    .line 40
    .line 41
    move-result-object v3

    .line 42
    check-cast v3, Landroid/widget/TextView;

    .line 43
    .line 44
    const/4 v4, 0x1

    .line 45
    iget v5, p2, LD1/n;->b:I

    .line 46
    .line 47
    if-lez v5, :cond_0

    .line 48
    .line 49
    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object p3

    .line 53
    goto :goto_0

    .line 54
    :cond_0
    add-int/2addr p3, v4

    .line 55
    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object p3

    .line 59
    :goto_0
    invoke-virtual {v3, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 60
    .line 61
    .line 62
    const p3, 0x7f0a00b1

    .line 63
    .line 64
    .line 65
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 66
    .line 67
    .line 68
    move-result-object p3

    .line 69
    const-string v3, "findViewById(...)"

    .line 70
    .line 71
    invoke-static {p3, v3}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 72
    .line 73
    .line 74
    check-cast p3, Landroid/widget/ImageView;

    .line 75
    .line 76
    const v3, 0x7f0800c9

    .line 77
    .line 78
    .line 79
    iget-object v5, p2, LD1/n;->d:Ljava/lang/String;

    .line 80
    .line 81
    invoke-static {p3, v5, v3}, LE1/r0;->d(Landroid/widget/ImageView;Ljava/lang/String;I)V

    .line 82
    .line 83
    .line 84
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 85
    .line 86
    .line 87
    move-result-object p3

    .line 88
    check-cast p3, Landroid/widget/TextView;

    .line 89
    .line 90
    iget-object v2, p2, LD1/n;->c:Ljava/lang/String;

    .line 91
    .line 92
    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 93
    .line 94
    .line 95
    const p3, 0x7f0a013b

    .line 96
    .line 97
    .line 98
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 99
    .line 100
    .line 101
    move-result-object p3

    .line 102
    iget-object v2, v1, Lcom/djchany/iptv/ui/LiveActivity;->b0:Ljava/util/Set;

    .line 103
    .line 104
    iget p2, p2, LD1/n;->a:I

    .line 105
    .line 106
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 107
    .line 108
    .line 109
    move-result-object v3

    .line 110
    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 111
    .line 112
    .line 113
    move-result v2

    .line 114
    const/4 v3, 0x0

    .line 115
    if-eqz v2, :cond_1

    .line 116
    .line 117
    const/4 v2, 0x0

    .line 118
    goto :goto_1

    .line 119
    :cond_1
    const/16 v2, 0x8

    .line 120
    .line 121
    :goto_1
    invoke-virtual {p3, v2}, Landroid/view/View;->setVisibility(I)V

    .line 122
    .line 123
    .line 124
    iget-object p3, v1, Lcom/djchany/iptv/ui/LiveActivity;->Z:LD1/n;

    .line 125
    .line 126
    if-eqz p3, :cond_2

    .line 127
    .line 128
    iget p3, p3, LD1/n;->a:I

    .line 129
    .line 130
    if-ne p3, p2, :cond_2

    .line 131
    .line 132
    goto :goto_2

    .line 133
    :cond_2
    const/4 v4, 0x0

    .line 134
    :goto_2
    const p2, 0x7f0a00d9

    .line 135
    .line 136
    .line 137
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 138
    .line 139
    .line 140
    move-result-object p2

    .line 141
    if-eqz v4, :cond_3

    .line 142
    .line 143
    goto :goto_3

    .line 144
    :cond_3
    const/4 v3, 0x4

    .line 145
    :goto_3
    invoke-virtual {p2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 146
    .line 147
    .line 148
    invoke-virtual {p1, v4}, Landroid/view/View;->setActivated(Z)V

    .line 149
    .line 150
    .line 151
    return-object v0

    .line 152
    :pswitch_0
    check-cast p2, LE1/C;

    .line 153
    .line 154
    check-cast p3, Ljava/lang/Integer;

    .line 155
    .line 156
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 157
    .line 158
    .line 159
    sget p3, Lcom/djchany/iptv/ui/LiveActivity;->n0:I

    .line 160
    .line 161
    invoke-static {p1, v3}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 162
    .line 163
    .line 164
    const-string p3, "c"

    .line 165
    .line 166
    invoke-static {p2, p3}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 167
    .line 168
    .line 169
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 170
    .line 171
    .line 172
    move-result-object p3

    .line 173
    check-cast p3, Landroid/widget/TextView;

    .line 174
    .line 175
    iget-object v2, p2, LE1/C;->b:Ljava/lang/String;

    .line 176
    .line 177
    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 178
    .line 179
    .line 180
    const p3, 0x7f0a0137

    .line 181
    .line 182
    .line 183
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 184
    .line 185
    .line 186
    move-result-object p3

    .line 187
    check-cast p3, Landroid/widget/TextView;

    .line 188
    .line 189
    iget v2, p2, LE1/C;->c:I

    .line 190
    .line 191
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 192
    .line 193
    .line 194
    move-result-object v2

    .line 195
    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 196
    .line 197
    .line 198
    iget-object p3, v1, Lcom/djchany/iptv/ui/LiveActivity;->X:Ljava/lang/String;

    .line 199
    .line 200
    iget-object p2, p2, LE1/C;->a:Ljava/lang/String;

    .line 201
    .line 202
    invoke-virtual {p2, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 203
    .line 204
    .line 205
    move-result p2

    .line 206
    invoke-virtual {p1, p2}, Landroid/view/View;->setActivated(Z)V

    .line 207
    .line 208
    .line 209
    return-object v0

    .line 210
    nop

    .line 211
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
