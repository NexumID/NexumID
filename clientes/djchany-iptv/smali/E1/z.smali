.class public final synthetic LE1/z;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:I

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(IILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p2, p0, LE1/z;->g:I

    iput-object p3, p0, LE1/z;->i:Ljava/lang/Object;

    iput p1, p0, LE1/z;->h:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ld0/I;IZ)V
    .locals 0

    .line 2
    const/4 p3, 0x2

    iput p3, p0, LE1/z;->g:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LE1/z;->i:Ljava/lang/Object;

    iput p2, p0, LE1/z;->h:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 1
    iget v0, p0, LE1/z;->g:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, LE1/z;->i:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v0, Ld0/I;

    .line 9
    .line 10
    iget-object v1, v0, Ld0/I;->g:[Ld0/f;

    .line 11
    .line 12
    iget v2, p0, LE1/z;->h:I

    .line 13
    .line 14
    aget-object v1, v1, v2

    .line 15
    .line 16
    iget v1, v1, Ld0/f;->h:I

    .line 17
    .line 18
    iget-object v0, v0, Ld0/I;->D:Le0/e;

    .line 19
    .line 20
    invoke-virtual {v0}, Le0/e;->K()Le0/a;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    new-instance v2, LE/j;

    .line 25
    .line 26
    const/16 v3, 0x1a

    .line 27
    .line 28
    invoke-direct {v2, v3}, LE/j;-><init>(I)V

    .line 29
    .line 30
    .line 31
    const/16 v3, 0x409

    .line 32
    .line 33
    invoke-virtual {v0, v1, v3, v2}, Le0/e;->L(Le0/a;ILY/h;)V

    .line 34
    .line 35
    .line 36
    return-void

    .line 37
    :pswitch_0
    iget-object v0, p0, LE1/z;->i:Ljava/lang/Object;

    .line 38
    .line 39
    check-cast v0, Ld0/d;

    .line 40
    .line 41
    iget-object v0, v0, Ld0/d;->b:Ld0/e;

    .line 42
    .line 43
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 44
    .line 45
    .line 46
    const/4 v1, 0x1

    .line 47
    iget v2, p0, LE1/z;->h:I

    .line 48
    .line 49
    const/4 v3, -0x3

    .line 50
    const/4 v4, -0x2

    .line 51
    if-eq v2, v3, :cond_3

    .line 52
    .line 53
    if-eq v2, v4, :cond_3

    .line 54
    .line 55
    const/4 v3, 0x2

    .line 56
    const/4 v4, -0x1

    .line 57
    if-eq v2, v4, :cond_1

    .line 58
    .line 59
    if-eq v2, v1, :cond_0

    .line 60
    .line 61
    const-string v0, "Unknown focus change type: "

    .line 62
    .line 63
    const-string v1, "AudioFocusManager"

    .line 64
    .line 65
    invoke-static {v2, v0, v1}, LE/h;->s(ILjava/lang/String;Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    goto :goto_0

    .line 69
    :cond_0
    invoke-virtual {v0, v3}, Ld0/e;->b(I)V

    .line 70
    .line 71
    .line 72
    iget-object v0, v0, Ld0/e;->c:Ld0/A;

    .line 73
    .line 74
    if-eqz v0, :cond_6

    .line 75
    .line 76
    iget-object v0, v0, Ld0/A;->g:Ld0/D;

    .line 77
    .line 78
    invoke-virtual {v0}, Ld0/D;->F()Z

    .line 79
    .line 80
    .line 81
    move-result v2

    .line 82
    invoke-virtual {v0, v1, v1, v2}, Ld0/D;->a0(IIZ)V

    .line 83
    .line 84
    .line 85
    goto :goto_0

    .line 86
    :cond_1
    iget-object v2, v0, Ld0/e;->c:Ld0/A;

    .line 87
    .line 88
    if-eqz v2, :cond_2

    .line 89
    .line 90
    iget-object v2, v2, Ld0/A;->g:Ld0/D;

    .line 91
    .line 92
    invoke-virtual {v2}, Ld0/D;->F()Z

    .line 93
    .line 94
    .line 95
    move-result v5

    .line 96
    invoke-virtual {v2, v4, v3, v5}, Ld0/D;->a0(IIZ)V

    .line 97
    .line 98
    .line 99
    :cond_2
    invoke-virtual {v0}, Ld0/e;->a()V

    .line 100
    .line 101
    .line 102
    invoke-virtual {v0, v1}, Ld0/e;->b(I)V

    .line 103
    .line 104
    .line 105
    goto :goto_0

    .line 106
    :cond_3
    if-eq v2, v4, :cond_4

    .line 107
    .line 108
    const/4 v1, 0x4

    .line 109
    invoke-virtual {v0, v1}, Ld0/e;->b(I)V

    .line 110
    .line 111
    .line 112
    goto :goto_0

    .line 113
    :cond_4
    iget-object v2, v0, Ld0/e;->c:Ld0/A;

    .line 114
    .line 115
    if-eqz v2, :cond_5

    .line 116
    .line 117
    iget-object v2, v2, Ld0/A;->g:Ld0/D;

    .line 118
    .line 119
    invoke-virtual {v2}, Ld0/D;->F()Z

    .line 120
    .line 121
    .line 122
    move-result v3

    .line 123
    const/4 v4, 0x0

    .line 124
    invoke-virtual {v2, v4, v1, v3}, Ld0/D;->a0(IIZ)V

    .line 125
    .line 126
    .line 127
    :cond_5
    const/4 v1, 0x3

    .line 128
    invoke-virtual {v0, v1}, Ld0/e;->b(I)V

    .line 129
    .line 130
    .line 131
    :cond_6
    :goto_0
    return-void

    .line 132
    :pswitch_1
    iget-object v0, p0, LE1/z;->i:Ljava/lang/Object;

    .line 133
    .line 134
    check-cast v0, Lcom/djchany/iptv/ui/LiveActivity;

    .line 135
    .line 136
    iget-object v1, v0, Lcom/djchany/iptv/ui/LiveActivity;->Y:Ljava/util/List;

    .line 137
    .line 138
    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    .line 139
    .line 140
    .line 141
    move-result v1

    .line 142
    const/4 v2, 0x0

    .line 143
    if-nez v1, :cond_8

    .line 144
    .line 145
    iget-object v0, v0, Lcom/djchany/iptv/ui/LiveActivity;->N:Landroidx/recyclerview/widget/RecyclerView;

    .line 146
    .line 147
    if-eqz v0, :cond_7

    .line 148
    .line 149
    const/4 v1, 0x0

    .line 150
    :goto_1
    invoke-static {v0, v1}, Landroid/support/v4/media/session/b;->t(Landroidx/recyclerview/widget/RecyclerView;I)V

    .line 151
    .line 152
    .line 153
    goto :goto_2

    .line 154
    :cond_7
    const-string v0, "rvChannels"

    .line 155
    .line 156
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 157
    .line 158
    .line 159
    throw v2

    .line 160
    :cond_8
    iget-object v0, v0, Lcom/djchany/iptv/ui/LiveActivity;->M:Landroidx/recyclerview/widget/RecyclerView;

    .line 161
    .line 162
    if-eqz v0, :cond_9

    .line 163
    .line 164
    iget v1, p0, LE1/z;->h:I

    .line 165
    .line 166
    goto :goto_1

    .line 167
    :goto_2
    return-void

    .line 168
    :cond_9
    const-string v0, "rvCats"

    .line 169
    .line 170
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 171
    .line 172
    .line 173
    throw v2

    .line 174
    nop

    .line 175
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
