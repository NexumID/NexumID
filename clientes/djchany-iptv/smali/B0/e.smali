.class public abstract LB0/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LV/N;


# instance fields
.field public final a:Ljava/lang/Object;


# direct methods
.method public constructor <init>(I)V
    .locals 1

    packed-switch p1, :pswitch_data_0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, LB0/e;->a:Ljava/lang/Object;

    return-void

    .line 3
    :pswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    new-instance p1, Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, LB0/e;->a:Ljava/lang/Object;

    return-void

    .line 5
    :pswitch_1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    new-instance p1, LV/S;

    invoke-direct {p1}, LV/S;-><init>()V

    iput-object p1, p0, LB0/e;->a:Ljava/lang/Object;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public constructor <init>(Lv0/F;)V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    iput-object p1, p0, LB0/e;->a:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public abstract a(Landroidx/lifecycle/t;)V
.end method

.method public b()J
    .locals 5

    .line 1
    move-object v0, p0

    .line 2
    check-cast v0, Ld0/D;

    .line 3
    .line 4
    invoke-virtual {v0}, Ld0/D;->B()LV/T;

    .line 5
    .line 6
    .line 7
    move-result-object v1

    .line 8
    invoke-virtual {v1}, LV/T;->p()Z

    .line 9
    .line 10
    .line 11
    move-result v2

    .line 12
    if-eqz v2, :cond_0

    .line 13
    .line 14
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 15
    .line 16
    .line 17
    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    invoke-virtual {v0}, Ld0/D;->x()I

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    const-wide/16 v2, 0x0

    .line 25
    .line 26
    iget-object v4, p0, LB0/e;->a:Ljava/lang/Object;

    .line 27
    .line 28
    check-cast v4, LV/S;

    .line 29
    .line 30
    invoke-virtual {v1, v0, v4, v2, v3}, LV/T;->m(ILV/S;J)LV/S;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    iget-wide v0, v0, LV/S;->m:J

    .line 35
    .line 36
    invoke-static {v0, v1}, LY/x;->W(J)J

    .line 37
    .line 38
    .line 39
    move-result-wide v0

    .line 40
    :goto_0
    return-wide v0
.end method

.method public abstract c()Landroidx/lifecycle/n;
.end method

.method public d()V
    .locals 1

    .line 1
    move-object v0, p0

    .line 2
    check-cast v0, Ld0/D;

    .line 3
    .line 4
    invoke-virtual {v0}, Ld0/D;->d0()V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method public e(I)Z
    .locals 1

    .line 1
    move-object v0, p0

    .line 2
    check-cast v0, Ld0/D;

    .line 3
    .line 4
    invoke-virtual {v0}, Ld0/D;->d0()V

    .line 5
    .line 6
    .line 7
    iget-object v0, v0, Ld0/D;->N:LV/J;

    .line 8
    .line 9
    iget-object v0, v0, LV/J;->a:LV/m;

    .line 10
    .line 11
    iget-object v0, v0, LV/m;->a:Landroid/util/SparseBooleanArray;

    .line 12
    .line 13
    invoke-virtual {v0, p1}, Landroid/util/SparseBooleanArray;->get(I)Z

    .line 14
    .line 15
    .line 16
    move-result p1

    .line 17
    return p1
.end method

.method public f()Z
    .locals 5

    .line 1
    move-object v0, p0

    .line 2
    check-cast v0, Ld0/D;

    .line 3
    .line 4
    invoke-virtual {v0}, Ld0/D;->B()LV/T;

    .line 5
    .line 6
    .line 7
    move-result-object v1

    .line 8
    invoke-virtual {v1}, LV/T;->p()Z

    .line 9
    .line 10
    .line 11
    move-result v2

    .line 12
    if-nez v2, :cond_0

    .line 13
    .line 14
    invoke-virtual {v0}, Ld0/D;->x()I

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    const-wide/16 v2, 0x0

    .line 19
    .line 20
    iget-object v4, p0, LB0/e;->a:Ljava/lang/Object;

    .line 21
    .line 22
    check-cast v4, LV/S;

    .line 23
    .line 24
    invoke-virtual {v1, v0, v4, v2, v3}, LV/T;->m(ILV/S;J)LV/S;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    iget-boolean v0, v0, LV/S;->i:Z

    .line 29
    .line 30
    if-eqz v0, :cond_0

    .line 31
    .line 32
    const/4 v0, 0x1

    .line 33
    goto :goto_0

    .line 34
    :cond_0
    const/4 v0, 0x0

    .line 35
    :goto_0
    return v0
.end method

.method public g()Z
    .locals 5

    .line 1
    move-object v0, p0

    .line 2
    check-cast v0, Ld0/D;

    .line 3
    .line 4
    invoke-virtual {v0}, Ld0/D;->B()LV/T;

    .line 5
    .line 6
    .line 7
    move-result-object v1

    .line 8
    invoke-virtual {v1}, LV/T;->p()Z

    .line 9
    .line 10
    .line 11
    move-result v2

    .line 12
    if-nez v2, :cond_0

    .line 13
    .line 14
    invoke-virtual {v0}, Ld0/D;->x()I

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    const-wide/16 v2, 0x0

    .line 19
    .line 20
    iget-object v4, p0, LB0/e;->a:Ljava/lang/Object;

    .line 21
    .line 22
    check-cast v4, LV/S;

    .line 23
    .line 24
    invoke-virtual {v1, v0, v4, v2, v3}, LV/T;->m(ILV/S;J)LV/S;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    invoke-virtual {v0}, LV/S;->a()Z

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    if-eqz v0, :cond_0

    .line 33
    .line 34
    const/4 v0, 0x1

    .line 35
    goto :goto_0

    .line 36
    :cond_0
    const/4 v0, 0x0

    .line 37
    :goto_0
    return v0
.end method

.method public h()Z
    .locals 5

    .line 1
    move-object v0, p0

    .line 2
    check-cast v0, Ld0/D;

    .line 3
    .line 4
    invoke-virtual {v0}, Ld0/D;->B()LV/T;

    .line 5
    .line 6
    .line 7
    move-result-object v1

    .line 8
    invoke-virtual {v1}, LV/T;->p()Z

    .line 9
    .line 10
    .line 11
    move-result v2

    .line 12
    if-nez v2, :cond_0

    .line 13
    .line 14
    invoke-virtual {v0}, Ld0/D;->x()I

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    const-wide/16 v2, 0x0

    .line 19
    .line 20
    iget-object v4, p0, LB0/e;->a:Ljava/lang/Object;

    .line 21
    .line 22
    check-cast v4, LV/S;

    .line 23
    .line 24
    invoke-virtual {v1, v0, v4, v2, v3}, LV/T;->m(ILV/S;J)LV/S;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    iget-boolean v0, v0, LV/S;->h:Z

    .line 29
    .line 30
    if-eqz v0, :cond_0

    .line 31
    .line 32
    const/4 v0, 0x1

    .line 33
    goto :goto_0

    .line 34
    :cond_0
    const/4 v0, 0x0

    .line 35
    :goto_0
    return v0
.end method

.method public i()V
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    move-object v1, p0

    .line 3
    check-cast v1, Ld0/D;

    .line 4
    .line 5
    invoke-virtual {v1, v0}, Ld0/D;->U(Z)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public j()V
    .locals 2

    .line 1
    const/4 v0, 0x1

    .line 2
    move-object v1, p0

    .line 3
    check-cast v1, Ld0/D;

    .line 4
    .line 5
    invoke-virtual {v1, v0}, Ld0/D;->U(Z)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public abstract k(Landroidx/lifecycle/t;)V
.end method

.method public abstract l(IJZ)V
.end method

.method public m()V
    .locals 10

    .line 1
    move-object v0, p0

    .line 2
    check-cast v0, Ld0/D;

    .line 3
    .line 4
    invoke-virtual {v0}, Ld0/D;->B()LV/T;

    .line 5
    .line 6
    .line 7
    move-result-object v1

    .line 8
    invoke-virtual {v1}, LV/T;->p()Z

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    if-nez v1, :cond_a

    .line 13
    .line 14
    invoke-virtual {v0}, Ld0/D;->J()Z

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    if-eqz v1, :cond_0

    .line 19
    .line 20
    goto/16 :goto_4

    .line 21
    .line 22
    :cond_0
    invoke-virtual {v0}, Ld0/D;->B()LV/T;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    invoke-virtual {v1}, LV/T;->p()Z

    .line 27
    .line 28
    .line 29
    move-result v2

    .line 30
    const/4 v3, -0x1

    .line 31
    const/4 v4, 0x1

    .line 32
    const/4 v5, 0x0

    .line 33
    if-eqz v2, :cond_1

    .line 34
    .line 35
    const/4 v1, -0x1

    .line 36
    goto :goto_0

    .line 37
    :cond_1
    invoke-virtual {v0}, Ld0/D;->x()I

    .line 38
    .line 39
    .line 40
    move-result v2

    .line 41
    invoke-virtual {v0}, Ld0/D;->d0()V

    .line 42
    .line 43
    .line 44
    iget v6, v0, Ld0/D;->F:I

    .line 45
    .line 46
    if-ne v6, v4, :cond_2

    .line 47
    .line 48
    const/4 v6, 0x0

    .line 49
    :cond_2
    invoke-virtual {v0}, Ld0/D;->d0()V

    .line 50
    .line 51
    .line 52
    iget-boolean v7, v0, Ld0/D;->G:Z

    .line 53
    .line 54
    invoke-virtual {v1, v2, v6, v7}, LV/T;->e(IIZ)I

    .line 55
    .line 56
    .line 57
    move-result v1

    .line 58
    :goto_0
    if-eq v1, v3, :cond_3

    .line 59
    .line 60
    const/4 v1, 0x1

    .line 61
    goto :goto_1

    .line 62
    :cond_3
    const/4 v1, 0x0

    .line 63
    :goto_1
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    .line 64
    .line 65
    .line 66
    .line 67
    .line 68
    if-eqz v1, :cond_8

    .line 69
    .line 70
    invoke-virtual {v0}, Ld0/D;->B()LV/T;

    .line 71
    .line 72
    .line 73
    move-result-object v1

    .line 74
    invoke-virtual {v1}, LV/T;->p()Z

    .line 75
    .line 76
    .line 77
    move-result v2

    .line 78
    if-eqz v2, :cond_4

    .line 79
    .line 80
    const/4 v1, -0x1

    .line 81
    goto :goto_2

    .line 82
    :cond_4
    invoke-virtual {v0}, Ld0/D;->x()I

    .line 83
    .line 84
    .line 85
    move-result v2

    .line 86
    invoke-virtual {v0}, Ld0/D;->d0()V

    .line 87
    .line 88
    .line 89
    iget v8, v0, Ld0/D;->F:I

    .line 90
    .line 91
    if-ne v8, v4, :cond_5

    .line 92
    .line 93
    const/4 v8, 0x0

    .line 94
    :cond_5
    invoke-virtual {v0}, Ld0/D;->d0()V

    .line 95
    .line 96
    .line 97
    iget-boolean v9, v0, Ld0/D;->G:Z

    .line 98
    .line 99
    invoke-virtual {v1, v2, v8, v9}, LV/T;->e(IIZ)I

    .line 100
    .line 101
    .line 102
    move-result v1

    .line 103
    :goto_2
    if-ne v1, v3, :cond_6

    .line 104
    .line 105
    invoke-virtual {p0}, LB0/e;->d()V

    .line 106
    .line 107
    .line 108
    goto :goto_3

    .line 109
    :cond_6
    invoke-virtual {v0}, Ld0/D;->x()I

    .line 110
    .line 111
    .line 112
    move-result v2

    .line 113
    if-ne v1, v2, :cond_7

    .line 114
    .line 115
    invoke-virtual {v0}, Ld0/D;->x()I

    .line 116
    .line 117
    .line 118
    move-result v0

    .line 119
    invoke-virtual {p0, v0, v6, v7, v4}, LB0/e;->l(IJZ)V

    .line 120
    .line 121
    .line 122
    goto :goto_3

    .line 123
    :cond_7
    invoke-virtual {p0, v1, v6, v7, v5}, LB0/e;->l(IJZ)V

    .line 124
    .line 125
    .line 126
    goto :goto_3

    .line 127
    :cond_8
    invoke-virtual {p0}, LB0/e;->g()Z

    .line 128
    .line 129
    .line 130
    move-result v1

    .line 131
    if-eqz v1, :cond_9

    .line 132
    .line 133
    invoke-virtual {p0}, LB0/e;->f()Z

    .line 134
    .line 135
    .line 136
    move-result v1

    .line 137
    if-eqz v1, :cond_9

    .line 138
    .line 139
    invoke-virtual {v0}, Ld0/D;->x()I

    .line 140
    .line 141
    .line 142
    move-result v0

    .line 143
    invoke-virtual {p0, v0, v6, v7, v5}, LB0/e;->l(IJZ)V

    .line 144
    .line 145
    .line 146
    goto :goto_3

    .line 147
    :cond_9
    invoke-virtual {p0}, LB0/e;->d()V

    .line 148
    .line 149
    .line 150
    :goto_3
    return-void

    .line 151
    :cond_a
    :goto_4
    invoke-virtual {p0}, LB0/e;->d()V

    .line 152
    .line 153
    .line 154
    return-void
.end method

.method public n(IJ)V
    .locals 5

    .line 1
    move-object p1, p0

    .line 2
    check-cast p1, Ld0/D;

    .line 3
    .line 4
    invoke-virtual {p1}, Ld0/D;->z()J

    .line 5
    .line 6
    .line 7
    move-result-wide v0

    .line 8
    add-long/2addr v0, p2

    .line 9
    invoke-virtual {p1}, Ld0/D;->E()J

    .line 10
    .line 11
    .line 12
    move-result-wide p2

    .line 13
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    .line 14
    .line 15
    .line 16
    .line 17
    .line 18
    cmp-long v4, p2, v2

    .line 19
    .line 20
    if-eqz v4, :cond_0

    .line 21
    .line 22
    invoke-static {v0, v1, p2, p3}, Ljava/lang/Math;->min(JJ)J

    .line 23
    .line 24
    .line 25
    move-result-wide v0

    .line 26
    :cond_0
    const-wide/16 p2, 0x0

    .line 27
    .line 28
    invoke-static {v0, v1, p2, p3}, Ljava/lang/Math;->max(JJ)J

    .line 29
    .line 30
    .line 31
    move-result-wide p2

    .line 32
    invoke-virtual {p1}, Ld0/D;->x()I

    .line 33
    .line 34
    .line 35
    move-result p1

    .line 36
    const/4 v0, 0x0

    .line 37
    invoke-virtual {p0, p1, p2, p3, v0}, LB0/e;->l(IJZ)V

    .line 38
    .line 39
    .line 40
    return-void
.end method

.method public o()V
    .locals 8

    .line 1
    move-object v0, p0

    .line 2
    check-cast v0, Ld0/D;

    .line 3
    .line 4
    invoke-virtual {v0}, Ld0/D;->B()LV/T;

    .line 5
    .line 6
    .line 7
    move-result-object v1

    .line 8
    invoke-virtual {v1}, LV/T;->p()Z

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    if-nez v1, :cond_7

    .line 13
    .line 14
    invoke-virtual {v0}, Ld0/D;->J()Z

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    if-eqz v1, :cond_0

    .line 19
    .line 20
    goto :goto_3

    .line 21
    :cond_0
    invoke-virtual {v0}, Ld0/D;->B()LV/T;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    invoke-virtual {v1}, LV/T;->p()Z

    .line 26
    .line 27
    .line 28
    move-result v2

    .line 29
    const/4 v3, 0x0

    .line 30
    const/4 v4, 0x1

    .line 31
    const/4 v5, -0x1

    .line 32
    if-eqz v2, :cond_1

    .line 33
    .line 34
    const/4 v1, -0x1

    .line 35
    goto :goto_0

    .line 36
    :cond_1
    invoke-virtual {v0}, Ld0/D;->x()I

    .line 37
    .line 38
    .line 39
    move-result v2

    .line 40
    invoke-virtual {v0}, Ld0/D;->d0()V

    .line 41
    .line 42
    .line 43
    iget v6, v0, Ld0/D;->F:I

    .line 44
    .line 45
    if-ne v6, v4, :cond_2

    .line 46
    .line 47
    const/4 v6, 0x0

    .line 48
    :cond_2
    invoke-virtual {v0}, Ld0/D;->d0()V

    .line 49
    .line 50
    .line 51
    iget-boolean v7, v0, Ld0/D;->G:Z

    .line 52
    .line 53
    invoke-virtual {v1, v2, v6, v7}, LV/T;->k(IIZ)I

    .line 54
    .line 55
    .line 56
    move-result v1

    .line 57
    :goto_0
    if-eq v1, v5, :cond_3

    .line 58
    .line 59
    goto :goto_1

    .line 60
    :cond_3
    const/4 v4, 0x0

    .line 61
    :goto_1
    invoke-virtual {p0}, LB0/e;->g()Z

    .line 62
    .line 63
    .line 64
    move-result v1

    .line 65
    const/4 v2, 0x7

    .line 66
    if-eqz v1, :cond_5

    .line 67
    .line 68
    invoke-virtual {p0}, LB0/e;->h()Z

    .line 69
    .line 70
    .line 71
    move-result v1

    .line 72
    if-nez v1, :cond_5

    .line 73
    .line 74
    if-eqz v4, :cond_4

    .line 75
    .line 76
    invoke-virtual {p0, v2}, LB0/e;->p(I)V

    .line 77
    .line 78
    .line 79
    goto :goto_2

    .line 80
    :cond_4
    invoke-virtual {p0}, LB0/e;->d()V

    .line 81
    .line 82
    .line 83
    goto :goto_2

    .line 84
    :cond_5
    if-eqz v4, :cond_6

    .line 85
    .line 86
    invoke-virtual {v0}, Ld0/D;->z()J

    .line 87
    .line 88
    .line 89
    move-result-wide v4

    .line 90
    invoke-virtual {v0}, Ld0/D;->d0()V

    .line 91
    .line 92
    .line 93
    iget-wide v6, v0, Ld0/D;->w:J

    .line 94
    .line 95
    cmp-long v1, v4, v6

    .line 96
    .line 97
    if-gtz v1, :cond_6

    .line 98
    .line 99
    invoke-virtual {p0, v2}, LB0/e;->p(I)V

    .line 100
    .line 101
    .line 102
    goto :goto_2

    .line 103
    :cond_6
    invoke-virtual {v0}, Ld0/D;->x()I

    .line 104
    .line 105
    .line 106
    move-result v0

    .line 107
    const-wide/16 v1, 0x0

    .line 108
    .line 109
    invoke-virtual {p0, v0, v1, v2, v3}, LB0/e;->l(IJZ)V

    .line 110
    .line 111
    .line 112
    :goto_2
    return-void

    .line 113
    :cond_7
    :goto_3
    invoke-virtual {p0}, LB0/e;->d()V

    .line 114
    .line 115
    .line 116
    return-void
.end method

.method public p(I)V
    .locals 7

    .line 1
    move-object p1, p0

    .line 2
    check-cast p1, Ld0/D;

    .line 3
    .line 4
    invoke-virtual {p1}, Ld0/D;->B()LV/T;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    invoke-virtual {v0}, LV/T;->p()Z

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    const/4 v2, 0x0

    .line 13
    const/4 v3, 0x1

    .line 14
    const/4 v4, -0x1

    .line 15
    if-eqz v1, :cond_0

    .line 16
    .line 17
    const/4 v0, -0x1

    .line 18
    goto :goto_0

    .line 19
    :cond_0
    invoke-virtual {p1}, Ld0/D;->x()I

    .line 20
    .line 21
    .line 22
    move-result v1

    .line 23
    invoke-virtual {p1}, Ld0/D;->d0()V

    .line 24
    .line 25
    .line 26
    iget v5, p1, Ld0/D;->F:I

    .line 27
    .line 28
    if-ne v5, v3, :cond_1

    .line 29
    .line 30
    const/4 v5, 0x0

    .line 31
    :cond_1
    invoke-virtual {p1}, Ld0/D;->d0()V

    .line 32
    .line 33
    .line 34
    iget-boolean v6, p1, Ld0/D;->G:Z

    .line 35
    .line 36
    invoke-virtual {v0, v1, v5, v6}, LV/T;->k(IIZ)I

    .line 37
    .line 38
    .line 39
    move-result v0

    .line 40
    :goto_0
    if-ne v0, v4, :cond_2

    .line 41
    .line 42
    invoke-virtual {p0}, LB0/e;->d()V

    .line 43
    .line 44
    .line 45
    return-void

    .line 46
    :cond_2
    invoke-virtual {p1}, Ld0/D;->x()I

    .line 47
    .line 48
    .line 49
    move-result v1

    .line 50
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    .line 51
    .line 52
    .line 53
    .line 54
    .line 55
    if-ne v0, v1, :cond_3

    .line 56
    .line 57
    invoke-virtual {p1}, Ld0/D;->x()I

    .line 58
    .line 59
    .line 60
    move-result p1

    .line 61
    invoke-virtual {p0, p1, v4, v5, v3}, LB0/e;->l(IJZ)V

    .line 62
    .line 63
    .line 64
    goto :goto_1

    .line 65
    :cond_3
    invoke-virtual {p0, v0, v4, v5, v2}, LB0/e;->l(IJZ)V

    .line 66
    .line 67
    .line 68
    :goto_1
    return-void
.end method
