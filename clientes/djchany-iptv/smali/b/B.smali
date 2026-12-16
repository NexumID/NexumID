.class public final Lb/B;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/Runnable;

.field public final b:LN1/g;

.field public c:LR/m;

.field public final d:Landroid/window/OnBackInvokedCallback;

.field public e:Landroid/window/OnBackInvokedDispatcher;

.field public f:Z

.field public g:Z


# direct methods
.method public constructor <init>(Ljava/lang/Runnable;)V
    .locals 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lb/B;->a:Ljava/lang/Runnable;

    .line 5
    .line 6
    new-instance p1, LN1/g;

    .line 7
    .line 8
    invoke-direct {p1}, LN1/g;-><init>()V

    .line 9
    .line 10
    .line 11
    iput-object p1, p0, Lb/B;->b:LN1/g;

    .line 12
    .line 13
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 14
    .line 15
    const/16 v0, 0x21

    .line 16
    .line 17
    if-lt p1, v0, :cond_1

    .line 18
    .line 19
    const/16 v0, 0x22

    .line 20
    .line 21
    if-lt p1, v0, :cond_0

    .line 22
    .line 23
    sget-object p1, Lb/x;->a:Lb/x;

    .line 24
    .line 25
    new-instance v0, Lb/s;

    .line 26
    .line 27
    const/4 v1, 0x0

    .line 28
    invoke-direct {v0, p0, v1}, Lb/s;-><init>(Lb/B;I)V

    .line 29
    .line 30
    .line 31
    new-instance v1, Lb/s;

    .line 32
    .line 33
    const/4 v2, 0x1

    .line 34
    invoke-direct {v1, p0, v2}, Lb/s;-><init>(Lb/B;I)V

    .line 35
    .line 36
    .line 37
    new-instance v2, Lb/t;

    .line 38
    .line 39
    const/4 v3, 0x0

    .line 40
    invoke-direct {v2, p0, v3}, Lb/t;-><init>(Lb/B;I)V

    .line 41
    .line 42
    .line 43
    new-instance v3, Lb/t;

    .line 44
    .line 45
    const/4 v4, 0x1

    .line 46
    invoke-direct {v3, p0, v4}, Lb/t;-><init>(Lb/B;I)V

    .line 47
    .line 48
    .line 49
    invoke-virtual {p1, v0, v1, v2, v3}, Lb/x;->a(LY1/l;LY1/l;LY1/a;LY1/a;)Landroid/window/OnBackInvokedCallback;

    .line 50
    .line 51
    .line 52
    move-result-object p1

    .line 53
    goto :goto_0

    .line 54
    :cond_0
    sget-object p1, Lb/v;->a:Lb/v;

    .line 55
    .line 56
    new-instance v0, Lb/t;

    .line 57
    .line 58
    const/4 v1, 0x2

    .line 59
    invoke-direct {v0, p0, v1}, Lb/t;-><init>(Lb/B;I)V

    .line 60
    .line 61
    .line 62
    invoke-virtual {p1, v0}, Lb/v;->a(LY1/a;)Landroid/window/OnBackInvokedCallback;

    .line 63
    .line 64
    .line 65
    move-result-object p1

    .line 66
    :goto_0
    iput-object p1, p0, Lb/B;->d:Landroid/window/OnBackInvokedCallback;

    .line 67
    .line 68
    :cond_1
    return-void
.end method


# virtual methods
.method public final a(Landroidx/lifecycle/u;LR/m;)V
    .locals 9

    .line 1
    const-string v0, "onBackPressedCallback"

    .line 2
    .line 3
    invoke-static {p2, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    invoke-interface {p1}, Landroidx/lifecycle/u;->d()LB0/e;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    invoke-virtual {p1}, LB0/e;->c()Landroidx/lifecycle/n;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    sget-object v1, Landroidx/lifecycle/n;->g:Landroidx/lifecycle/n;

    .line 15
    .line 16
    if-ne v0, v1, :cond_0

    .line 17
    .line 18
    return-void

    .line 19
    :cond_0
    new-instance v0, Lb/y;

    .line 20
    .line 21
    invoke-direct {v0, p0, p1, p2}, Lb/y;-><init>(Lb/B;LB0/e;LR/m;)V

    .line 22
    .line 23
    .line 24
    iget-object p1, p2, LR/m;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 25
    .line 26
    invoke-virtual {p1, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    invoke-virtual {p0}, Lb/B;->e()V

    .line 30
    .line 31
    .line 32
    new-instance p1, Lb/A;

    .line 33
    .line 34
    const-class v4, Lb/B;

    .line 35
    .line 36
    const-string v5, "updateEnabledCallbacks"

    .line 37
    .line 38
    const/4 v2, 0x0

    .line 39
    const-string v6, "updateEnabledCallbacks()V"

    .line 40
    .line 41
    const/4 v7, 0x0

    .line 42
    const/4 v8, 0x0

    .line 43
    move-object v1, p1

    .line 44
    move-object v3, p0

    .line 45
    invoke-direct/range {v1 .. v8}, Lb/A;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V

    .line 46
    .line 47
    .line 48
    iput-object p1, p2, LR/m;->c:LZ1/f;

    .line 49
    .line 50
    return-void
.end method

.method public final b()V
    .locals 4

    .line 1
    iget-object v0, p0, Lb/B;->c:LR/m;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-nez v0, :cond_2

    .line 5
    .line 6
    iget-object v0, p0, Lb/B;->b:LN1/g;

    .line 7
    .line 8
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 9
    .line 10
    .line 11
    move-result v2

    .line 12
    invoke-interface {v0, v2}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    :cond_0
    invoke-interface {v0}, Ljava/util/ListIterator;->hasPrevious()Z

    .line 17
    .line 18
    .line 19
    move-result v2

    .line 20
    if-eqz v2, :cond_1

    .line 21
    .line 22
    invoke-interface {v0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object v2

    .line 26
    move-object v3, v2

    .line 27
    check-cast v3, LR/m;

    .line 28
    .line 29
    iget-boolean v3, v3, LR/m;->a:Z

    .line 30
    .line 31
    if-eqz v3, :cond_0

    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_1
    move-object v2, v1

    .line 35
    :goto_0
    check-cast v2, LR/m;

    .line 36
    .line 37
    :cond_2
    iput-object v1, p0, Lb/B;->c:LR/m;

    .line 38
    .line 39
    return-void
.end method

.method public final c()V
    .locals 7

    .line 1
    iget-object v0, p0, Lb/B;->c:LR/m;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-nez v0, :cond_2

    .line 5
    .line 6
    iget-object v0, p0, Lb/B;->b:LN1/g;

    .line 7
    .line 8
    invoke-virtual {v0}, LN1/g;->a()I

    .line 9
    .line 10
    .line 11
    move-result v2

    .line 12
    invoke-virtual {v0, v2}, Ljava/util/AbstractList;->listIterator(I)Ljava/util/ListIterator;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    :cond_0
    invoke-interface {v0}, Ljava/util/ListIterator;->hasPrevious()Z

    .line 17
    .line 18
    .line 19
    move-result v2

    .line 20
    if-eqz v2, :cond_1

    .line 21
    .line 22
    invoke-interface {v0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object v2

    .line 26
    move-object v3, v2

    .line 27
    check-cast v3, LR/m;

    .line 28
    .line 29
    iget-boolean v3, v3, LR/m;->a:Z

    .line 30
    .line 31
    if-eqz v3, :cond_0

    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_1
    move-object v2, v1

    .line 35
    :goto_0
    move-object v0, v2

    .line 36
    check-cast v0, LR/m;

    .line 37
    .line 38
    :cond_2
    iput-object v1, p0, Lb/B;->c:LR/m;

    .line 39
    .line 40
    if-eqz v0, :cond_8

    .line 41
    .line 42
    iget v1, v0, LR/m;->d:I

    .line 43
    .line 44
    packed-switch v1, :pswitch_data_0

    .line 45
    .line 46
    .line 47
    iget-object v1, v0, LR/m;->e:Ljava/lang/Object;

    .line 48
    .line 49
    check-cast v1, LE1/B;

    .line 50
    .line 51
    invoke-virtual {v1, v0}, LE1/B;->b(Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    goto/16 :goto_5

    .line 55
    .line 56
    :pswitch_0
    iget-object v0, v0, LR/m;->e:Ljava/lang/Object;

    .line 57
    .line 58
    check-cast v0, LR/s;

    .line 59
    .line 60
    const/4 v1, 0x1

    .line 61
    invoke-virtual {v0, v1}, LR/s;->e(Z)Z

    .line 62
    .line 63
    .line 64
    iget-object v2, v0, LR/s;->g:LR/m;

    .line 65
    .line 66
    iget-boolean v2, v2, LR/m;->a:Z

    .line 67
    .line 68
    if-eqz v2, :cond_7

    .line 69
    .line 70
    const/4 v2, 0x0

    .line 71
    invoke-virtual {v0, v2}, LR/s;->e(Z)Z

    .line 72
    .line 73
    .line 74
    invoke-virtual {v0, v1}, LR/s;->d(Z)V

    .line 75
    .line 76
    .line 77
    iget-object v2, v0, LR/s;->B:Ljava/util/ArrayList;

    .line 78
    .line 79
    iget-object v3, v0, LR/s;->C:Ljava/util/ArrayList;

    .line 80
    .line 81
    iget-object v4, v0, LR/s;->d:Ljava/util/ArrayList;

    .line 82
    .line 83
    if-eqz v4, :cond_4

    .line 84
    .line 85
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    .line 86
    .line 87
    .line 88
    move-result v4

    .line 89
    if-eqz v4, :cond_3

    .line 90
    .line 91
    goto :goto_1

    .line 92
    :cond_3
    iget-object v4, v0, LR/s;->d:Ljava/util/ArrayList;

    .line 93
    .line 94
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 95
    .line 96
    .line 97
    move-result v4

    .line 98
    sub-int/2addr v4, v1

    .line 99
    goto :goto_2

    .line 100
    :cond_4
    :goto_1
    const/4 v4, -0x1

    .line 101
    :goto_2
    if-gez v4, :cond_5

    .line 102
    .line 103
    goto :goto_4

    .line 104
    :cond_5
    iget-object v5, v0, LR/s;->d:Ljava/util/ArrayList;

    .line 105
    .line 106
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 107
    .line 108
    .line 109
    move-result v5

    .line 110
    sub-int/2addr v5, v1

    .line 111
    :goto_3
    if-lt v5, v4, :cond_6

    .line 112
    .line 113
    iget-object v6, v0, LR/s;->d:Ljava/util/ArrayList;

    .line 114
    .line 115
    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 116
    .line 117
    .line 118
    move-result-object v6

    .line 119
    check-cast v6, LR/a;

    .line 120
    .line 121
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 122
    .line 123
    .line 124
    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 125
    .line 126
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 127
    .line 128
    .line 129
    add-int/lit8 v5, v5, -0x1

    .line 130
    .line 131
    goto :goto_3

    .line 132
    :cond_6
    iput-boolean v1, v0, LR/s;->b:Z

    .line 133
    .line 134
    :try_start_0
    iget-object v1, v0, LR/s;->B:Ljava/util/ArrayList;

    .line 135
    .line 136
    iget-object v2, v0, LR/s;->C:Ljava/util/ArrayList;

    .line 137
    .line 138
    invoke-virtual {v0, v1, v2}, LR/s;->i(Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 139
    .line 140
    .line 141
    invoke-virtual {v0}, LR/s;->a()V

    .line 142
    .line 143
    .line 144
    :goto_4
    invoke-virtual {v0}, LR/s;->j()V

    .line 145
    .line 146
    .line 147
    iget-object v0, v0, LR/s;->c:LM/v;

    .line 148
    .line 149
    iget-object v0, v0, LM/v;->h:Ljava/lang/Object;

    .line 150
    .line 151
    check-cast v0, Ljava/util/HashMap;

    .line 152
    .line 153
    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 154
    .line 155
    .line 156
    move-result-object v0

    .line 157
    const/4 v1, 0x0

    .line 158
    invoke-static {v1}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    .line 159
    .line 160
    .line 161
    move-result-object v1

    .line 162
    invoke-interface {v0, v1}, Ljava/util/Collection;->removeAll(Ljava/util/Collection;)Z

    .line 163
    .line 164
    .line 165
    goto :goto_5

    .line 166
    :catchall_0
    move-exception v1

    .line 167
    invoke-virtual {v0}, LR/s;->a()V

    .line 168
    .line 169
    .line 170
    throw v1

    .line 171
    :cond_7
    iget-object v0, v0, LR/s;->f:Lb/B;

    .line 172
    .line 173
    invoke-virtual {v0}, Lb/B;->c()V

    .line 174
    .line 175
    .line 176
    :goto_5
    return-void

    .line 177
    :cond_8
    iget-object v0, p0, Lb/B;->a:Ljava/lang/Runnable;

    .line 178
    .line 179
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 180
    .line 181
    .line 182
    return-void

    .line 183
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final d(Z)V
    .locals 5

    .line 1
    iget-object v0, p0, Lb/B;->e:Landroid/window/OnBackInvokedDispatcher;

    .line 2
    .line 3
    iget-object v1, p0, Lb/B;->d:Landroid/window/OnBackInvokedCallback;

    .line 4
    .line 5
    if-eqz v0, :cond_1

    .line 6
    .line 7
    if-eqz v1, :cond_1

    .line 8
    .line 9
    sget-object v2, Lb/v;->a:Lb/v;

    .line 10
    .line 11
    const/4 v3, 0x0

    .line 12
    if-eqz p1, :cond_0

    .line 13
    .line 14
    iget-boolean v4, p0, Lb/B;->f:Z

    .line 15
    .line 16
    if-nez v4, :cond_0

    .line 17
    .line 18
    invoke-virtual {v2, v0, v3, v1}, Lb/v;->b(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 19
    .line 20
    .line 21
    const/4 p1, 0x1

    .line 22
    iput-boolean p1, p0, Lb/B;->f:Z

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_0
    if-nez p1, :cond_1

    .line 26
    .line 27
    iget-boolean p1, p0, Lb/B;->f:Z

    .line 28
    .line 29
    if-eqz p1, :cond_1

    .line 30
    .line 31
    invoke-virtual {v2, v0, v1}, Lb/v;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 32
    .line 33
    .line 34
    iput-boolean v3, p0, Lb/B;->f:Z

    .line 35
    .line 36
    :cond_1
    :goto_0
    return-void
.end method

.method public final e()V
    .locals 4

    .line 1
    iget-boolean v0, p0, Lb/B;->g:Z

    .line 2
    .line 3
    iget-object v1, p0, Lb/B;->b:LN1/g;

    .line 4
    .line 5
    instance-of v2, v1, Ljava/util/Collection;

    .line 6
    .line 7
    const/4 v3, 0x0

    .line 8
    if-eqz v2, :cond_0

    .line 9
    .line 10
    invoke-virtual {v1}, LN1/g;->isEmpty()Z

    .line 11
    .line 12
    .line 13
    move-result v2

    .line 14
    if-eqz v2, :cond_0

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    invoke-virtual {v1}, Ljava/util/AbstractList;->iterator()Ljava/util/Iterator;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 22
    .line 23
    .line 24
    move-result v2

    .line 25
    if-eqz v2, :cond_2

    .line 26
    .line 27
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    check-cast v2, LR/m;

    .line 32
    .line 33
    iget-boolean v2, v2, LR/m;->a:Z

    .line 34
    .line 35
    if-eqz v2, :cond_1

    .line 36
    .line 37
    const/4 v3, 0x1

    .line 38
    :cond_2
    :goto_0
    iput-boolean v3, p0, Lb/B;->g:Z

    .line 39
    .line 40
    if-eq v3, v0, :cond_3

    .line 41
    .line 42
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 43
    .line 44
    const/16 v1, 0x21

    .line 45
    .line 46
    if-lt v0, v1, :cond_3

    .line 47
    .line 48
    invoke-virtual {p0, v3}, Lb/B;->d(Z)V

    .line 49
    .line 50
    .line 51
    :cond_3
    return-void
.end method
