.class public final synthetic Lt0/y;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Lf0/i;


# direct methods
.method public synthetic constructor <init>(Lf0/i;IJ)V
    .locals 0

    .line 1
    const/4 p2, 0x1

    iput p2, p0, Lt0/y;->g:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt0/y;->h:Lf0/i;

    return-void
.end method

.method public synthetic constructor <init>(Lf0/i;JI)V
    .locals 0

    .line 2
    const/4 p2, 0x2

    iput p2, p0, Lt0/y;->g:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt0/y;->h:Lf0/i;

    return-void
.end method

.method public synthetic constructor <init>(Lf0/i;LV/o;Ld0/h;)V
    .locals 0

    .line 3
    const/4 p2, 0x5

    iput p2, p0, Lt0/y;->g:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt0/y;->h:Lf0/i;

    return-void
.end method

.method public synthetic constructor <init>(Lf0/i;Ljava/lang/Object;I)V
    .locals 0

    .line 4
    iput p3, p0, Lt0/y;->g:I

    iput-object p1, p0, Lt0/y;->h:Lf0/i;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lf0/i;Ljava/lang/String;JJ)V
    .locals 0

    .line 5
    const/4 p2, 0x0

    iput p2, p0, Lt0/y;->g:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt0/y;->h:Lf0/i;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 1
    iget-object v0, p0, Lt0/y;->h:Lf0/i;

    .line 2
    .line 3
    iget v1, p0, Lt0/y;->g:I

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    packed-switch v1, :pswitch_data_0

    .line 9
    .line 10
    .line 11
    sget v1, LY/x;->a:I

    .line 12
    .line 13
    iget-object v0, v0, Lf0/i;->c:Ld0/A;

    .line 14
    .line 15
    iget-object v0, v0, Ld0/A;->g:Ld0/D;

    .line 16
    .line 17
    iget-object v0, v0, Ld0/D;->r:Le0/e;

    .line 18
    .line 19
    invoke-virtual {v0}, Le0/e;->K()Le0/a;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    new-instance v2, LE/j;

    .line 24
    .line 25
    const/16 v3, 0x15

    .line 26
    .line 27
    invoke-direct {v2, v3}, LE/j;-><init>(I)V

    .line 28
    .line 29
    .line 30
    const/16 v3, 0x3fb

    .line 31
    .line 32
    invoke-virtual {v0, v1, v3, v2}, Le0/e;->L(Le0/a;ILY/h;)V

    .line 33
    .line 34
    .line 35
    return-void

    .line 36
    :pswitch_0
    sget v1, LY/x;->a:I

    .line 37
    .line 38
    iget-object v0, v0, Lf0/i;->c:Ld0/A;

    .line 39
    .line 40
    iget-object v0, v0, Ld0/A;->g:Ld0/D;

    .line 41
    .line 42
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 43
    .line 44
    .line 45
    iget-object v0, v0, Ld0/D;->r:Le0/e;

    .line 46
    .line 47
    invoke-virtual {v0}, Le0/e;->K()Le0/a;

    .line 48
    .line 49
    .line 50
    move-result-object v1

    .line 51
    new-instance v2, Le0/c;

    .line 52
    .line 53
    const/4 v3, 0x2

    .line 54
    invoke-direct {v2, v3}, Le0/c;-><init>(I)V

    .line 55
    .line 56
    .line 57
    const/16 v3, 0x3f9

    .line 58
    .line 59
    invoke-virtual {v0, v1, v3, v2}, Le0/e;->L(Le0/a;ILY/h;)V

    .line 60
    .line 61
    .line 62
    return-void

    .line 63
    :pswitch_1
    sget v1, LY/x;->a:I

    .line 64
    .line 65
    iget-object v0, v0, Lf0/i;->c:Ld0/A;

    .line 66
    .line 67
    iget-object v0, v0, Ld0/A;->g:Ld0/D;

    .line 68
    .line 69
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 70
    .line 71
    .line 72
    iget-object v0, v0, Ld0/D;->r:Le0/e;

    .line 73
    .line 74
    invoke-virtual {v0}, Le0/e;->K()Le0/a;

    .line 75
    .line 76
    .line 77
    move-result-object v1

    .line 78
    new-instance v2, Le0/c;

    .line 79
    .line 80
    const/4 v3, 0x5

    .line 81
    invoke-direct {v2, v3}, Le0/c;-><init>(I)V

    .line 82
    .line 83
    .line 84
    const/16 v3, 0x3f7

    .line 85
    .line 86
    invoke-virtual {v0, v1, v3, v2}, Le0/e;->L(Le0/a;ILY/h;)V

    .line 87
    .line 88
    .line 89
    return-void

    .line 90
    :pswitch_2
    sget v1, LY/x;->a:I

    .line 91
    .line 92
    iget-object v0, v0, Lf0/i;->c:Ld0/A;

    .line 93
    .line 94
    iget-object v0, v0, Ld0/A;->g:Ld0/D;

    .line 95
    .line 96
    iget-object v0, v0, Ld0/D;->r:Le0/e;

    .line 97
    .line 98
    invoke-virtual {v0}, Le0/e;->K()Le0/a;

    .line 99
    .line 100
    .line 101
    move-result-object v1

    .line 102
    new-instance v2, LE/j;

    .line 103
    .line 104
    const/16 v3, 0xe

    .line 105
    .line 106
    invoke-direct {v2, v3}, LE/j;-><init>(I)V

    .line 107
    .line 108
    .line 109
    const/16 v3, 0x406

    .line 110
    .line 111
    invoke-virtual {v0, v1, v3, v2}, Le0/e;->L(Le0/a;ILY/h;)V

    .line 112
    .line 113
    .line 114
    return-void

    .line 115
    :pswitch_3
    sget v1, LY/x;->a:I

    .line 116
    .line 117
    iget-object v0, v0, Lf0/i;->c:Ld0/A;

    .line 118
    .line 119
    iget-object v0, v0, Ld0/A;->g:Ld0/D;

    .line 120
    .line 121
    iget-object v0, v0, Ld0/D;->r:Le0/e;

    .line 122
    .line 123
    iget-object v1, v0, Le0/e;->j:Le0/d;

    .line 124
    .line 125
    iget-object v1, v1, Le0/d;->f:Ljava/lang/Object;

    .line 126
    .line 127
    check-cast v1, Ln0/A;

    .line 128
    .line 129
    invoke-virtual {v0, v1}, Le0/e;->I(Ln0/A;)Le0/a;

    .line 130
    .line 131
    .line 132
    move-result-object v1

    .line 133
    new-instance v2, LE/j;

    .line 134
    .line 135
    const/16 v3, 0x1d

    .line 136
    .line 137
    invoke-direct {v2, v3}, LE/j;-><init>(I)V

    .line 138
    .line 139
    .line 140
    const/16 v3, 0x3fd

    .line 141
    .line 142
    invoke-virtual {v0, v1, v3, v2}, Le0/e;->L(Le0/a;ILY/h;)V

    .line 143
    .line 144
    .line 145
    return-void

    .line 146
    :pswitch_4
    sget v1, LY/x;->a:I

    .line 147
    .line 148
    iget-object v0, v0, Lf0/i;->c:Ld0/A;

    .line 149
    .line 150
    iget-object v0, v0, Ld0/A;->g:Ld0/D;

    .line 151
    .line 152
    iget-object v0, v0, Ld0/D;->r:Le0/e;

    .line 153
    .line 154
    iget-object v1, v0, Le0/e;->j:Le0/d;

    .line 155
    .line 156
    iget-object v1, v1, Le0/d;->f:Ljava/lang/Object;

    .line 157
    .line 158
    check-cast v1, Ln0/A;

    .line 159
    .line 160
    invoke-virtual {v0, v1}, Le0/e;->I(Ln0/A;)Le0/a;

    .line 161
    .line 162
    .line 163
    move-result-object v1

    .line 164
    new-instance v2, LE/j;

    .line 165
    .line 166
    const/16 v3, 0x17

    .line 167
    .line 168
    invoke-direct {v2, v3}, LE/j;-><init>(I)V

    .line 169
    .line 170
    .line 171
    const/16 v3, 0x3fa

    .line 172
    .line 173
    invoke-virtual {v0, v1, v3, v2}, Le0/e;->L(Le0/a;ILY/h;)V

    .line 174
    .line 175
    .line 176
    return-void

    .line 177
    :pswitch_5
    sget v1, LY/x;->a:I

    .line 178
    .line 179
    iget-object v0, v0, Lf0/i;->c:Ld0/A;

    .line 180
    .line 181
    iget-object v0, v0, Ld0/A;->g:Ld0/D;

    .line 182
    .line 183
    iget-object v0, v0, Ld0/D;->r:Le0/e;

    .line 184
    .line 185
    invoke-virtual {v0}, Le0/e;->K()Le0/a;

    .line 186
    .line 187
    .line 188
    move-result-object v1

    .line 189
    new-instance v2, Le0/c;

    .line 190
    .line 191
    const/16 v3, 0x8

    .line 192
    .line 193
    invoke-direct {v2, v3}, Le0/c;-><init>(I)V

    .line 194
    .line 195
    .line 196
    const/16 v3, 0x3f8

    .line 197
    .line 198
    invoke-virtual {v0, v1, v3, v2}, Le0/e;->L(Le0/a;ILY/h;)V

    .line 199
    .line 200
    .line 201
    return-void

    .line 202
    nop

    .line 203
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
