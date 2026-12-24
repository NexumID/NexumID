.class public final LE1/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic g:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, LE1/k;->g:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 6

    .line 1
    iget v0, p0, LE1/k;->g:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    check-cast p1, Lh1/n;

    .line 7
    .line 8
    check-cast p2, Lh1/n;

    .line 9
    .line 10
    iget-object v0, p1, Lh1/n;->d:Landroidx/recyclerview/widget/RecyclerView;

    .line 11
    .line 12
    const/4 v1, 0x0

    .line 13
    const/4 v2, 0x1

    .line 14
    if-nez v0, :cond_0

    .line 15
    .line 16
    const/4 v3, 0x1

    .line 17
    goto :goto_0

    .line 18
    :cond_0
    const/4 v3, 0x0

    .line 19
    :goto_0
    iget-object v4, p2, Lh1/n;->d:Landroidx/recyclerview/widget/RecyclerView;

    .line 20
    .line 21
    if-nez v4, :cond_1

    .line 22
    .line 23
    const/4 v4, 0x1

    .line 24
    goto :goto_1

    .line 25
    :cond_1
    const/4 v4, 0x0

    .line 26
    :goto_1
    const/4 v5, -0x1

    .line 27
    if-eq v3, v4, :cond_4

    .line 28
    .line 29
    if-nez v0, :cond_3

    .line 30
    .line 31
    :cond_2
    const/4 v1, 0x1

    .line 32
    goto :goto_3

    .line 33
    :cond_3
    :goto_2
    const/4 v1, -0x1

    .line 34
    goto :goto_3

    .line 35
    :cond_4
    iget-boolean v0, p1, Lh1/n;->a:Z

    .line 36
    .line 37
    iget-boolean v3, p2, Lh1/n;->a:Z

    .line 38
    .line 39
    if-eq v0, v3, :cond_5

    .line 40
    .line 41
    if-eqz v0, :cond_2

    .line 42
    .line 43
    goto :goto_2

    .line 44
    :cond_5
    iget v0, p2, Lh1/n;->b:I

    .line 45
    .line 46
    iget v2, p1, Lh1/n;->b:I

    .line 47
    .line 48
    sub-int/2addr v0, v2

    .line 49
    if-eqz v0, :cond_6

    .line 50
    .line 51
    move v1, v0

    .line 52
    goto :goto_3

    .line 53
    :cond_6
    iget p1, p1, Lh1/n;->c:I

    .line 54
    .line 55
    iget p2, p2, Lh1/n;->c:I

    .line 56
    .line 57
    sub-int/2addr p1, p2

    .line 58
    if-eqz p1, :cond_7

    .line 59
    .line 60
    move v1, p1

    .line 61
    :cond_7
    :goto_3
    return v1

    .line 62
    :pswitch_0
    check-cast p1, LE2/h;

    .line 63
    .line 64
    iget-object p1, p1, LE2/h;->a:LD2/y;

    .line 65
    .line 66
    check-cast p2, LE2/h;

    .line 67
    .line 68
    iget-object p2, p2, LE2/h;->a:LD2/y;

    .line 69
    .line 70
    invoke-static {p1, p2}, Landroid/support/v4/media/session/b;->l(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    .line 71
    .line 72
    .line 73
    move-result p1

    .line 74
    return p1

    .line 75
    :pswitch_1
    check-cast p2, LD1/q;

    .line 76
    .line 77
    iget-wide v0, p2, LD1/q;->e:D

    .line 78
    .line 79
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 80
    .line 81
    .line 82
    move-result-object p2

    .line 83
    check-cast p1, LD1/q;

    .line 84
    .line 85
    iget-wide v0, p1, LD1/q;->e:D

    .line 86
    .line 87
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 88
    .line 89
    .line 90
    move-result-object p1

    .line 91
    invoke-static {p2, p1}, Landroid/support/v4/media/session/b;->l(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    .line 92
    .line 93
    .line 94
    move-result p1

    .line 95
    return p1

    .line 96
    :pswitch_2
    check-cast p2, LD1/q;

    .line 97
    .line 98
    iget-wide v0, p2, LD1/q;->f:J

    .line 99
    .line 100
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 101
    .line 102
    .line 103
    move-result-object p2

    .line 104
    check-cast p1, LD1/q;

    .line 105
    .line 106
    iget-wide v0, p1, LD1/q;->f:J

    .line 107
    .line 108
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 109
    .line 110
    .line 111
    move-result-object p1

    .line 112
    invoke-static {p2, p1}, Landroid/support/v4/media/session/b;->l(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    .line 113
    .line 114
    .line 115
    move-result p1

    .line 116
    return p1

    .line 117
    :pswitch_3
    check-cast p2, LD1/q;

    .line 118
    .line 119
    iget-wide v0, p2, LD1/q;->f:J

    .line 120
    .line 121
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 122
    .line 123
    .line 124
    move-result-object p2

    .line 125
    check-cast p1, LD1/q;

    .line 126
    .line 127
    iget-wide v0, p1, LD1/q;->f:J

    .line 128
    .line 129
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 130
    .line 131
    .line 132
    move-result-object p1

    .line 133
    invoke-static {p2, p1}, Landroid/support/v4/media/session/b;->l(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    .line 134
    .line 135
    .line 136
    move-result p1

    .line 137
    return p1

    .line 138
    :pswitch_4
    check-cast p1, LD1/q;

    .line 139
    .line 140
    iget-object p1, p1, LD1/q;->b:Ljava/lang/String;

    .line 141
    .line 142
    invoke-static {p1}, LE1/r0;->f(Ljava/lang/String;)Ljava/lang/String;

    .line 143
    .line 144
    .line 145
    move-result-object p1

    .line 146
    check-cast p2, LD1/q;

    .line 147
    .line 148
    iget-object p2, p2, LD1/q;->b:Ljava/lang/String;

    .line 149
    .line 150
    invoke-static {p2}, LE1/r0;->f(Ljava/lang/String;)Ljava/lang/String;

    .line 151
    .line 152
    .line 153
    move-result-object p2

    .line 154
    invoke-static {p1, p2}, Landroid/support/v4/media/session/b;->l(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    .line 155
    .line 156
    .line 157
    move-result p1

    .line 158
    return p1

    .line 159
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
