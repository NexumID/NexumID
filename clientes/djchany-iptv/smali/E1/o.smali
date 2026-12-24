.class public final synthetic LE1/o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LY1/p;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Lcom/djchany/iptv/ui/HomeActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/djchany/iptv/ui/HomeActivity;I)V
    .locals 0

    .line 1
    iput p2, p0, LE1/o;->g:I

    iput-object p1, p0, LE1/o;->h:Lcom/djchany/iptv/ui/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    const-string v1, "r"

    .line 4
    .line 5
    const-string v2, "ctx"

    .line 6
    .line 7
    sget-object v3, LM1/k;->a:LM1/k;

    .line 8
    .line 9
    iget-object v4, v0, LE1/o;->h:Lcom/djchany/iptv/ui/HomeActivity;

    .line 10
    .line 11
    iget v5, v0, LE1/o;->g:I

    .line 12
    .line 13
    packed-switch v5, :pswitch_data_0

    .line 14
    .line 15
    .line 16
    move-object/from16 v1, p1

    .line 17
    .line 18
    check-cast v1, LD1/n;

    .line 19
    .line 20
    move-object/from16 v5, p2

    .line 21
    .line 22
    check-cast v5, Ljava/lang/Integer;

    .line 23
    .line 24
    sget v5, Lcom/djchany/iptv/ui/HomeActivity;->I:I

    .line 25
    .line 26
    const-string v5, "ch"

    .line 27
    .line 28
    invoke-static {v1, v5}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    invoke-static {v4, v2}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    new-instance v2, Landroid/content/Intent;

    .line 35
    .line 36
    const-class v5, Lcom/djchany/iptv/ui/LiveActivity;

    .line 37
    .line 38
    invoke-direct {v2, v4, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 39
    .line 40
    .line 41
    const-string v5, "play_id"

    .line 42
    .line 43
    iget v1, v1, LD1/n;->a:I

    .line 44
    .line 45
    invoke-virtual {v2, v5, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 46
    .line 47
    .line 48
    move-result-object v1

    .line 49
    invoke-virtual {v4, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 50
    .line 51
    .line 52
    return-object v3

    .line 53
    :pswitch_0
    move-object/from16 v2, p1

    .line 54
    .line 55
    check-cast v2, LD1/t;

    .line 56
    .line 57
    move-object/from16 v5, p2

    .line 58
    .line 59
    check-cast v5, Ljava/lang/Integer;

    .line 60
    .line 61
    sget v5, Lcom/djchany/iptv/ui/HomeActivity;->I:I

    .line 62
    .line 63
    invoke-static {v2, v1}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 64
    .line 65
    .line 66
    const-string v1, "key"

    .line 67
    .line 68
    iget-object v2, v2, LD1/t;->a:Ljava/lang/String;

    .line 69
    .line 70
    invoke-static {v2, v1}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 71
    .line 72
    .line 73
    invoke-static {}, Ly2/l;->V()Lorg/json/JSONObject;

    .line 74
    .line 75
    .line 76
    move-result-object v1

    .line 77
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    invoke-static {v1}, Ly2/l;->Z(Lorg/json/JSONObject;)V

    .line 81
    .line 82
    .line 83
    const-string v1, "Quitado de \"Seguir viendo\""

    .line 84
    .line 85
    invoke-static {v4, v1}, LE1/r0;->h(Landroid/content/Context;Ljava/lang/String;)V

    .line 86
    .line 87
    .line 88
    invoke-virtual {v4}, Lcom/djchany/iptv/ui/HomeActivity;->o()V

    .line 89
    .line 90
    .line 91
    return-object v3

    .line 92
    :pswitch_1
    move-object/from16 v5, p1

    .line 93
    .line 94
    check-cast v5, LD1/t;

    .line 95
    .line 96
    move-object/from16 v6, p2

    .line 97
    .line 98
    check-cast v6, Ljava/lang/Integer;

    .line 99
    .line 100
    sget v6, Lcom/djchany/iptv/ui/HomeActivity;->I:I

    .line 101
    .line 102
    invoke-static {v5, v1}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 103
    .line 104
    .line 105
    iget-object v8, v5, LD1/t;->b:Ljava/lang/String;

    .line 106
    .line 107
    const-string v1, "ep"

    .line 108
    .line 109
    invoke-virtual {v8, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 110
    .line 111
    .line 112
    move-result v1

    .line 113
    if-eqz v1, :cond_1

    .line 114
    .line 115
    iget v1, v5, LD1/t;->j:I

    .line 116
    .line 117
    if-eqz v1, :cond_1

    .line 118
    .line 119
    iget-object v6, v5, LD1/t;->k:Ljava/lang/String;

    .line 120
    .line 121
    if-nez v6, :cond_0

    .line 122
    .line 123
    iget-object v6, v5, LD1/t;->e:Ljava/lang/String;

    .line 124
    .line 125
    :cond_0
    invoke-static {v4, v2}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 126
    .line 127
    .line 128
    const-string v2, "name"

    .line 129
    .line 130
    invoke-static {v6, v2}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 131
    .line 132
    .line 133
    new-instance v7, Landroid/content/Intent;

    .line 134
    .line 135
    const-class v8, Lcom/djchany/iptv/ui/SeriesDetailActivity;

    .line 136
    .line 137
    invoke-direct {v7, v4, v8}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 138
    .line 139
    .line 140
    const-string v8, "id"

    .line 141
    .line 142
    invoke-virtual {v7, v8, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 143
    .line 144
    .line 145
    move-result-object v1

    .line 146
    invoke-virtual {v1, v2, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 147
    .line 148
    .line 149
    move-result-object v1

    .line 150
    const-string v2, "image"

    .line 151
    .line 152
    iget-object v5, v5, LD1/t;->f:Ljava/lang/String;

    .line 153
    .line 154
    invoke-virtual {v1, v2, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 155
    .line 156
    .line 157
    move-result-object v1

    .line 158
    invoke-virtual {v4, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 159
    .line 160
    .line 161
    goto :goto_0

    .line 162
    :cond_1
    sget v1, Lcom/djchany/iptv/ui/PlayerActivity;->Q:I

    .line 163
    .line 164
    new-instance v1, LE1/N;

    .line 165
    .line 166
    iget v13, v5, LD1/t;->j:I

    .line 167
    .line 168
    iget-object v14, v5, LD1/t;->k:Ljava/lang/String;

    .line 169
    .line 170
    iget-object v9, v5, LD1/t;->c:Ljava/lang/String;

    .line 171
    .line 172
    iget-object v10, v5, LD1/t;->d:Ljava/lang/String;

    .line 173
    .line 174
    iget-object v11, v5, LD1/t;->e:Ljava/lang/String;

    .line 175
    .line 176
    iget-object v12, v5, LD1/t;->f:Ljava/lang/String;

    .line 177
    .line 178
    iget v15, v5, LD1/t;->l:I

    .line 179
    .line 180
    iget v2, v5, LD1/t;->m:I

    .line 181
    .line 182
    move-object v7, v1

    .line 183
    move/from16 v16, v2

    .line 184
    .line 185
    invoke-direct/range {v7 .. v16}, LE1/N;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;II)V

    .line 186
    .line 187
    .line 188
    invoke-static {v1}, Ly2/l;->O(Ljava/lang/Object;)Ljava/util/List;

    .line 189
    .line 190
    .line 191
    move-result-object v1

    .line 192
    const/4 v2, 0x0

    .line 193
    invoke-static {v4, v1, v2, v2}, Ly2/d;->J(Landroid/content/Context;Ljava/util/List;IZ)V

    .line 194
    .line 195
    .line 196
    :goto_0
    return-object v3

    .line 197
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
