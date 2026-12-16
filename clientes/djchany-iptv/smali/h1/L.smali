.class public final Lh1/L;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/util/ArrayList;

.field public b:Ljava/util/ArrayList;

.field public final c:Ljava/util/ArrayList;

.field public final d:Ljava/util/List;

.field public e:I

.field public f:I

.field public g:Lh1/K;

.field public final synthetic h:Landroidx/recyclerview/widget/RecyclerView;


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lh1/L;->h:Landroidx/recyclerview/widget/RecyclerView;

    .line 5
    .line 6
    new-instance p1, Ljava/util/ArrayList;

    .line 7
    .line 8
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 9
    .line 10
    .line 11
    iput-object p1, p0, Lh1/L;->a:Ljava/util/ArrayList;

    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    iput-object v0, p0, Lh1/L;->b:Ljava/util/ArrayList;

    .line 15
    .line 16
    new-instance v0, Ljava/util/ArrayList;

    .line 17
    .line 18
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 19
    .line 20
    .line 21
    iput-object v0, p0, Lh1/L;->c:Ljava/util/ArrayList;

    .line 22
    .line 23
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    iput-object p1, p0, Lh1/L;->d:Ljava/util/List;

    .line 28
    .line 29
    const/4 p1, 0x2

    .line 30
    iput p1, p0, Lh1/L;->e:I

    .line 31
    .line 32
    iput p1, p0, Lh1/L;->f:I

    .line 33
    .line 34
    return-void
.end method


# virtual methods
.method public final a(Lh1/U;Z)V
    .locals 5

    .line 1
    invoke-static {p1}, Landroidx/recyclerview/widget/RecyclerView;->i(Lh1/U;)V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lh1/L;->h:Landroidx/recyclerview/widget/RecyclerView;

    .line 5
    .line 6
    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView;->s0:Lh1/W;

    .line 7
    .line 8
    const/4 v2, 0x0

    .line 9
    iget-object v3, p1, Lh1/U;->a:Landroid/view/View;

    .line 10
    .line 11
    if-eqz v1, :cond_1

    .line 12
    .line 13
    iget-object v1, v1, Lh1/W;->e:Lh1/V;

    .line 14
    .line 15
    instance-of v4, v1, Lh1/V;

    .line 16
    .line 17
    if-eqz v4, :cond_0

    .line 18
    .line 19
    iget-object v1, v1, Lh1/V;->e:Ljava/util/WeakHashMap;

    .line 20
    .line 21
    invoke-virtual {v1, v3}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    check-cast v1, LE/b;

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_0
    move-object v1, v2

    .line 29
    :goto_0
    invoke-static {v3, v1}, LE/Y;->h(Landroid/view/View;LE/b;)V

    .line 30
    .line 31
    .line 32
    :cond_1
    if-eqz p2, :cond_4

    .line 33
    .line 34
    iget-object p2, v0, Landroidx/recyclerview/widget/RecyclerView;->u:Ljava/util/ArrayList;

    .line 35
    .line 36
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    .line 37
    .line 38
    .line 39
    move-result v1

    .line 40
    if-gtz v1, :cond_3

    .line 41
    .line 42
    iget-object p2, v0, Landroidx/recyclerview/widget/RecyclerView;->l0:Lh1/P;

    .line 43
    .line 44
    if-eqz p2, :cond_2

    .line 45
    .line 46
    iget-object p2, v0, Landroidx/recyclerview/widget/RecyclerView;->m:LB/c;

    .line 47
    .line 48
    invoke-virtual {p2, p1}, LB/c;->X(Lh1/U;)V

    .line 49
    .line 50
    .line 51
    :cond_2
    sget-boolean p2, Landroidx/recyclerview/widget/RecyclerView;->F0:Z

    .line 52
    .line 53
    if-eqz p2, :cond_4

    .line 54
    .line 55
    new-instance p2, Ljava/lang/StringBuilder;

    .line 56
    .line 57
    const-string v0, "dispatchViewRecycled: "

    .line 58
    .line 59
    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 63
    .line 64
    .line 65
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object p2

    .line 69
    const-string v0, "RecyclerView"

    .line 70
    .line 71
    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    .line 73
    .line 74
    goto :goto_1

    .line 75
    :cond_3
    const/4 p1, 0x0

    .line 76
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object p1

    .line 80
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 81
    .line 82
    .line 83
    new-instance p1, Ljava/lang/ClassCastException;

    .line 84
    .line 85
    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    .line 86
    .line 87
    .line 88
    throw p1

    .line 89
    :cond_4
    :goto_1
    iput-object v2, p1, Lh1/U;->r:Lh1/y;

    .line 90
    .line 91
    iput-object v2, p1, Lh1/U;->q:Landroidx/recyclerview/widget/RecyclerView;

    .line 92
    .line 93
    invoke-virtual {p0}, Lh1/L;->c()Lh1/K;

    .line 94
    .line 95
    .line 96
    move-result-object p2

    .line 97
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 98
    .line 99
    .line 100
    iget v0, p1, Lh1/U;->e:I

    .line 101
    .line 102
    invoke-virtual {p2, v0}, Lh1/K;->a(I)Lh1/J;

    .line 103
    .line 104
    .line 105
    move-result-object v1

    .line 106
    iget-object v1, v1, Lh1/J;->a:Ljava/util/ArrayList;

    .line 107
    .line 108
    iget-object p2, p2, Lh1/K;->a:Landroid/util/SparseArray;

    .line 109
    .line 110
    invoke-virtual {p2, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 111
    .line 112
    .line 113
    move-result-object p2

    .line 114
    check-cast p2, Lh1/J;

    .line 115
    .line 116
    iget p2, p2, Lh1/J;->b:I

    .line 117
    .line 118
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 119
    .line 120
    .line 121
    move-result v0

    .line 122
    if-gt p2, v0, :cond_5

    .line 123
    .line 124
    invoke-static {v3}, Ly2/l;->l(Landroid/view/View;)V

    .line 125
    .line 126
    .line 127
    goto :goto_3

    .line 128
    :cond_5
    sget-boolean p2, Landroidx/recyclerview/widget/RecyclerView;->E0:Z

    .line 129
    .line 130
    if-eqz p2, :cond_7

    .line 131
    .line 132
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 133
    .line 134
    .line 135
    move-result p2

    .line 136
    if-nez p2, :cond_6

    .line 137
    .line 138
    goto :goto_2

    .line 139
    :cond_6
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 140
    .line 141
    const-string p2, "this scrap item already exists"

    .line 142
    .line 143
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 144
    .line 145
    .line 146
    throw p1

    .line 147
    :cond_7
    :goto_2
    invoke-virtual {p1}, Lh1/U;->n()V

    .line 148
    .line 149
    .line 150
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 151
    .line 152
    .line 153
    :goto_3
    return-void
.end method

.method public final b(I)I
    .locals 4

    .line 1
    iget-object v0, p0, Lh1/L;->h:Landroidx/recyclerview/widget/RecyclerView;

    .line 2
    .line 3
    if-ltz p1, :cond_1

    .line 4
    .line 5
    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView;->l0:Lh1/P;

    .line 6
    .line 7
    invoke-virtual {v1}, Lh1/P;->b()I

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    if-ge p1, v1, :cond_1

    .line 12
    .line 13
    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView;->l0:Lh1/P;

    .line 14
    .line 15
    iget-boolean v1, v1, Lh1/P;->f:Z

    .line 16
    .line 17
    if-nez v1, :cond_0

    .line 18
    .line 19
    return p1

    .line 20
    :cond_0
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->k:LZ/s;

    .line 21
    .line 22
    const/4 v1, 0x0

    .line 23
    invoke-virtual {v0, p1, v1}, LZ/s;->h(II)I

    .line 24
    .line 25
    .line 26
    move-result p1

    .line 27
    return p1

    .line 28
    :cond_1
    new-instance v1, Ljava/lang/IndexOutOfBoundsException;

    .line 29
    .line 30
    new-instance v2, Ljava/lang/StringBuilder;

    .line 31
    .line 32
    const-string v3, "invalid position "

    .line 33
    .line 34
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    const-string p1, ". State item count is "

    .line 41
    .line 42
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 43
    .line 44
    .line 45
    iget-object p1, v0, Landroidx/recyclerview/widget/RecyclerView;->l0:Lh1/P;

    .line 46
    .line 47
    invoke-virtual {p1}, Lh1/P;->b()I

    .line 48
    .line 49
    .line 50
    move-result p1

    .line 51
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->y()Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object p1

    .line 58
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object p1

    .line 65
    invoke-direct {v1, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    throw v1
.end method

.method public final c()Lh1/K;
    .locals 2

    .line 1
    iget-object v0, p0, Lh1/L;->g:Lh1/K;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Lh1/K;

    .line 6
    .line 7
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    new-instance v1, Landroid/util/SparseArray;

    .line 11
    .line 12
    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    .line 13
    .line 14
    .line 15
    iput-object v1, v0, Lh1/K;->a:Landroid/util/SparseArray;

    .line 16
    .line 17
    const/4 v1, 0x0

    .line 18
    iput v1, v0, Lh1/K;->b:I

    .line 19
    .line 20
    new-instance v1, Ljava/util/IdentityHashMap;

    .line 21
    .line 22
    invoke-direct {v1}, Ljava/util/IdentityHashMap;-><init>()V

    .line 23
    .line 24
    .line 25
    invoke-static {v1}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    iput-object v1, v0, Lh1/K;->c:Ljava/util/Set;

    .line 30
    .line 31
    iput-object v0, p0, Lh1/L;->g:Lh1/K;

    .line 32
    .line 33
    invoke-virtual {p0}, Lh1/L;->d()V

    .line 34
    .line 35
    .line 36
    :cond_0
    iget-object v0, p0, Lh1/L;->g:Lh1/K;

    .line 37
    .line 38
    return-object v0
.end method

.method public final d()V
    .locals 3

    .line 1
    iget-object v0, p0, Lh1/L;->g:Lh1/K;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object v1, p0, Lh1/L;->h:Landroidx/recyclerview/widget/RecyclerView;

    .line 6
    .line 7
    iget-object v2, v1, Landroidx/recyclerview/widget/RecyclerView;->s:Lh1/y;

    .line 8
    .line 9
    if-eqz v2, :cond_0

    .line 10
    .line 11
    iget-boolean v1, v1, Landroidx/recyclerview/widget/RecyclerView;->y:Z

    .line 12
    .line 13
    if-eqz v1, :cond_0

    .line 14
    .line 15
    iget-object v0, v0, Lh1/K;->c:Ljava/util/Set;

    .line 16
    .line 17
    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    :cond_0
    return-void
.end method

.method public final e(Lh1/y;Z)V
    .locals 4

    .line 1
    iget-object v0, p0, Lh1/L;->g:Lh1/K;

    .line 2
    .line 3
    if-eqz v0, :cond_1

    .line 4
    .line 5
    iget-object v1, v0, Lh1/K;->c:Ljava/util/Set;

    .line 6
    .line 7
    invoke-interface {v1, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    invoke-interface {v1}, Ljava/util/Set;->size()I

    .line 11
    .line 12
    .line 13
    move-result p1

    .line 14
    if-nez p1, :cond_1

    .line 15
    .line 16
    if-nez p2, :cond_1

    .line 17
    .line 18
    const/4 p1, 0x0

    .line 19
    const/4 p2, 0x0

    .line 20
    :goto_0
    iget-object v1, v0, Lh1/K;->a:Landroid/util/SparseArray;

    .line 21
    .line 22
    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    .line 23
    .line 24
    .line 25
    move-result v2

    .line 26
    if-ge p2, v2, :cond_1

    .line 27
    .line 28
    invoke-virtual {v1, p2}, Landroid/util/SparseArray;->keyAt(I)I

    .line 29
    .line 30
    .line 31
    move-result v2

    .line 32
    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    check-cast v1, Lh1/J;

    .line 37
    .line 38
    iget-object v1, v1, Lh1/J;->a:Ljava/util/ArrayList;

    .line 39
    .line 40
    const/4 v2, 0x0

    .line 41
    :goto_1
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 42
    .line 43
    .line 44
    move-result v3

    .line 45
    if-ge v2, v3, :cond_0

    .line 46
    .line 47
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object v3

    .line 51
    check-cast v3, Lh1/U;

    .line 52
    .line 53
    iget-object v3, v3, Lh1/U;->a:Landroid/view/View;

    .line 54
    .line 55
    invoke-static {v3}, Ly2/l;->l(Landroid/view/View;)V

    .line 56
    .line 57
    .line 58
    add-int/lit8 v2, v2, 0x1

    .line 59
    .line 60
    goto :goto_1

    .line 61
    :cond_0
    add-int/lit8 p2, p2, 0x1

    .line 62
    .line 63
    goto :goto_0

    .line 64
    :cond_1
    return-void
.end method

.method public final f()V
    .locals 3

    .line 1
    iget-object v0, p0, Lh1/L;->c:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    add-int/lit8 v1, v1, -0x1

    .line 8
    .line 9
    :goto_0
    if-ltz v1, :cond_0

    .line 10
    .line 11
    invoke-virtual {p0, v1}, Lh1/L;->g(I)V

    .line 12
    .line 13
    .line 14
    add-int/lit8 v1, v1, -0x1

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 18
    .line 19
    .line 20
    sget-boolean v0, Landroidx/recyclerview/widget/RecyclerView;->K0:Z

    .line 21
    .line 22
    if-eqz v0, :cond_2

    .line 23
    .line 24
    iget-object v0, p0, Lh1/L;->h:Landroidx/recyclerview/widget/RecyclerView;

    .line 25
    .line 26
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->k0:Lh1/m;

    .line 27
    .line 28
    iget-object v1, v0, Lh1/m;->a:Ljava/lang/Object;

    .line 29
    .line 30
    check-cast v1, [I

    .line 31
    .line 32
    if-eqz v1, :cond_1

    .line 33
    .line 34
    const/4 v2, -0x1

    .line 35
    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([II)V

    .line 36
    .line 37
    .line 38
    :cond_1
    const/4 v1, 0x0

    .line 39
    iput v1, v0, Lh1/m;->d:I

    .line 40
    .line 41
    :cond_2
    return-void
.end method

.method public final g(I)V
    .locals 5

    .line 1
    sget-boolean v0, Landroidx/recyclerview/widget/RecyclerView;->F0:Z

    .line 2
    .line 3
    const-string v1, "RecyclerView"

    .line 4
    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    new-instance v0, Ljava/lang/StringBuilder;

    .line 8
    .line 9
    const-string v2, "Recycling cached view at index "

    .line 10
    .line 11
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 15
    .line 16
    .line 17
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    .line 23
    .line 24
    :cond_0
    iget-object v0, p0, Lh1/L;->c:Ljava/util/ArrayList;

    .line 25
    .line 26
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object v2

    .line 30
    check-cast v2, Lh1/U;

    .line 31
    .line 32
    sget-boolean v3, Landroidx/recyclerview/widget/RecyclerView;->F0:Z

    .line 33
    .line 34
    if-eqz v3, :cond_1

    .line 35
    .line 36
    new-instance v3, Ljava/lang/StringBuilder;

    .line 37
    .line 38
    const-string v4, "CachedViewHolder to be recycled: "

    .line 39
    .line 40
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 44
    .line 45
    .line 46
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object v3

    .line 50
    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 51
    .line 52
    .line 53
    :cond_1
    const/4 v1, 0x1

    .line 54
    invoke-virtual {p0, v2, v1}, Lh1/L;->a(Lh1/U;Z)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    return-void
.end method

.method public final h(Landroid/view/View;)V
    .locals 3

    .line 1
    invoke-static {p1}, Landroidx/recyclerview/widget/RecyclerView;->H(Landroid/view/View;)Lh1/U;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0}, Lh1/U;->k()Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    iget-object v2, p0, Lh1/L;->h:Landroidx/recyclerview/widget/RecyclerView;

    .line 10
    .line 11
    if-eqz v1, :cond_0

    .line 12
    .line 13
    const/4 v1, 0x0

    .line 14
    invoke-virtual {v2, p1, v1}, Landroidx/recyclerview/widget/RecyclerView;->removeDetachedView(Landroid/view/View;Z)V

    .line 15
    .line 16
    .line 17
    :cond_0
    invoke-virtual {v0}, Lh1/U;->j()Z

    .line 18
    .line 19
    .line 20
    move-result p1

    .line 21
    if-eqz p1, :cond_1

    .line 22
    .line 23
    iget-object p1, v0, Lh1/U;->m:Lh1/L;

    .line 24
    .line 25
    invoke-virtual {p1, v0}, Lh1/L;->l(Lh1/U;)V

    .line 26
    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_1
    invoke-virtual {v0}, Lh1/U;->q()Z

    .line 30
    .line 31
    .line 32
    move-result p1

    .line 33
    if-eqz p1, :cond_2

    .line 34
    .line 35
    iget p1, v0, Lh1/U;->i:I

    .line 36
    .line 37
    and-int/lit8 p1, p1, -0x21

    .line 38
    .line 39
    iput p1, v0, Lh1/U;->i:I

    .line 40
    .line 41
    :cond_2
    :goto_0
    invoke-virtual {p0, v0}, Lh1/L;->i(Lh1/U;)V

    .line 42
    .line 43
    .line 44
    iget-object p1, v2, Landroidx/recyclerview/widget/RecyclerView;->R:Lh1/C;

    .line 45
    .line 46
    if-eqz p1, :cond_3

    .line 47
    .line 48
    invoke-virtual {v0}, Lh1/U;->h()Z

    .line 49
    .line 50
    .line 51
    move-result p1

    .line 52
    if-nez p1, :cond_3

    .line 53
    .line 54
    iget-object p1, v2, Landroidx/recyclerview/widget/RecyclerView;->R:Lh1/C;

    .line 55
    .line 56
    invoke-virtual {p1, v0}, Lh1/C;->d(Lh1/U;)V

    .line 57
    .line 58
    .line 59
    :cond_3
    return-void
.end method

.method public final i(Lh1/U;)V
    .locals 12

    .line 1
    invoke-virtual {p1}, Lh1/U;->j()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    const/4 v2, 0x1

    .line 7
    iget-object v3, p0, Lh1/L;->h:Landroidx/recyclerview/widget/RecyclerView;

    .line 8
    .line 9
    iget-object v4, p1, Lh1/U;->a:Landroid/view/View;

    .line 10
    .line 11
    if-nez v0, :cond_11

    .line 12
    .line 13
    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    if-eqz v0, :cond_0

    .line 18
    .line 19
    goto/16 :goto_9

    .line 20
    .line 21
    :cond_0
    invoke-virtual {p1}, Lh1/U;->k()Z

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    if-nez v0, :cond_10

    .line 26
    .line 27
    invoke-virtual {p1}, Lh1/U;->p()Z

    .line 28
    .line 29
    .line 30
    move-result v0

    .line 31
    if-nez v0, :cond_f

    .line 32
    .line 33
    iget v0, p1, Lh1/U;->i:I

    .line 34
    .line 35
    and-int/lit8 v0, v0, 0x10

    .line 36
    .line 37
    if-nez v0, :cond_1

    .line 38
    .line 39
    sget-object v0, LE/Y;->a:Ljava/util/WeakHashMap;

    .line 40
    .line 41
    invoke-virtual {v4}, Landroid/view/View;->hasTransientState()Z

    .line 42
    .line 43
    .line 44
    move-result v0

    .line 45
    if-eqz v0, :cond_1

    .line 46
    .line 47
    const/4 v0, 0x1

    .line 48
    goto :goto_0

    .line 49
    :cond_1
    const/4 v0, 0x0

    .line 50
    :goto_0
    iget-object v5, v3, Landroidx/recyclerview/widget/RecyclerView;->s:Lh1/y;

    .line 51
    .line 52
    sget-boolean v5, Landroidx/recyclerview/widget/RecyclerView;->E0:Z

    .line 53
    .line 54
    iget-object v6, p0, Lh1/L;->c:Ljava/util/ArrayList;

    .line 55
    .line 56
    if-eqz v5, :cond_3

    .line 57
    .line 58
    invoke-virtual {v6, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 59
    .line 60
    .line 61
    move-result v5

    .line 62
    if-nez v5, :cond_2

    .line 63
    .line 64
    goto :goto_1

    .line 65
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 66
    .line 67
    new-instance v1, Ljava/lang/StringBuilder;

    .line 68
    .line 69
    const-string v2, "cached view received recycle internal? "

    .line 70
    .line 71
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 72
    .line 73
    .line 74
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 75
    .line 76
    .line 77
    invoke-static {v3, v1}, LE/h;->l(Landroidx/recyclerview/widget/RecyclerView;Ljava/lang/StringBuilder;)Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object p1

    .line 81
    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 82
    .line 83
    .line 84
    throw v0

    .line 85
    :cond_3
    :goto_1
    invoke-virtual {p1}, Lh1/U;->h()Z

    .line 86
    .line 87
    .line 88
    move-result v5

    .line 89
    if-eqz v5, :cond_d

    .line 90
    .line 91
    iget v5, p0, Lh1/L;->f:I

    .line 92
    .line 93
    if-lez v5, :cond_a

    .line 94
    .line 95
    const/16 v5, 0x20e

    .line 96
    .line 97
    invoke-virtual {p1, v5}, Lh1/U;->e(I)Z

    .line 98
    .line 99
    .line 100
    move-result v5

    .line 101
    if-nez v5, :cond_a

    .line 102
    .line 103
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    .line 104
    .line 105
    .line 106
    move-result v5

    .line 107
    iget v7, p0, Lh1/L;->f:I

    .line 108
    .line 109
    if-lt v5, v7, :cond_4

    .line 110
    .line 111
    if-lez v5, :cond_4

    .line 112
    .line 113
    invoke-virtual {p0, v1}, Lh1/L;->g(I)V

    .line 114
    .line 115
    .line 116
    add-int/lit8 v5, v5, -0x1

    .line 117
    .line 118
    :cond_4
    sget-boolean v7, Landroidx/recyclerview/widget/RecyclerView;->K0:Z

    .line 119
    .line 120
    if-eqz v7, :cond_9

    .line 121
    .line 122
    if-lez v5, :cond_9

    .line 123
    .line 124
    iget-object v7, v3, Landroidx/recyclerview/widget/RecyclerView;->k0:Lh1/m;

    .line 125
    .line 126
    iget v8, p1, Lh1/U;->c:I

    .line 127
    .line 128
    iget-object v9, v7, Lh1/m;->a:Ljava/lang/Object;

    .line 129
    .line 130
    check-cast v9, [I

    .line 131
    .line 132
    if-eqz v9, :cond_6

    .line 133
    .line 134
    iget v9, v7, Lh1/m;->d:I

    .line 135
    .line 136
    mul-int/lit8 v9, v9, 0x2

    .line 137
    .line 138
    const/4 v10, 0x0

    .line 139
    :goto_2
    if-ge v10, v9, :cond_6

    .line 140
    .line 141
    iget-object v11, v7, Lh1/m;->a:Ljava/lang/Object;

    .line 142
    .line 143
    check-cast v11, [I

    .line 144
    .line 145
    aget v11, v11, v10

    .line 146
    .line 147
    if-ne v11, v8, :cond_5

    .line 148
    .line 149
    goto :goto_5

    .line 150
    :cond_5
    add-int/lit8 v10, v10, 0x2

    .line 151
    .line 152
    goto :goto_2

    .line 153
    :cond_6
    sub-int/2addr v5, v2

    .line 154
    :goto_3
    if-ltz v5, :cond_8

    .line 155
    .line 156
    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 157
    .line 158
    .line 159
    move-result-object v7

    .line 160
    check-cast v7, Lh1/U;

    .line 161
    .line 162
    iget v7, v7, Lh1/U;->c:I

    .line 163
    .line 164
    iget-object v8, v3, Landroidx/recyclerview/widget/RecyclerView;->k0:Lh1/m;

    .line 165
    .line 166
    iget-object v9, v8, Lh1/m;->a:Ljava/lang/Object;

    .line 167
    .line 168
    check-cast v9, [I

    .line 169
    .line 170
    if-eqz v9, :cond_8

    .line 171
    .line 172
    iget v9, v8, Lh1/m;->d:I

    .line 173
    .line 174
    mul-int/lit8 v9, v9, 0x2

    .line 175
    .line 176
    const/4 v10, 0x0

    .line 177
    :goto_4
    if-ge v10, v9, :cond_8

    .line 178
    .line 179
    iget-object v11, v8, Lh1/m;->a:Ljava/lang/Object;

    .line 180
    .line 181
    check-cast v11, [I

    .line 182
    .line 183
    aget v11, v11, v10

    .line 184
    .line 185
    if-ne v11, v7, :cond_7

    .line 186
    .line 187
    add-int/lit8 v5, v5, -0x1

    .line 188
    .line 189
    goto :goto_3

    .line 190
    :cond_7
    add-int/lit8 v10, v10, 0x2

    .line 191
    .line 192
    goto :goto_4

    .line 193
    :cond_8
    add-int/2addr v5, v2

    .line 194
    :cond_9
    :goto_5
    invoke-virtual {v6, v5, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 195
    .line 196
    .line 197
    const/4 v5, 0x1

    .line 198
    goto :goto_6

    .line 199
    :cond_a
    const/4 v5, 0x0

    .line 200
    :goto_6
    if-nez v5, :cond_b

    .line 201
    .line 202
    invoke-virtual {p0, p1, v2}, Lh1/L;->a(Lh1/U;Z)V

    .line 203
    .line 204
    .line 205
    move v1, v5

    .line 206
    goto :goto_8

    .line 207
    :cond_b
    move v1, v5

    .line 208
    :cond_c
    :goto_7
    const/4 v2, 0x0

    .line 209
    goto :goto_8

    .line 210
    :cond_d
    sget-boolean v2, Landroidx/recyclerview/widget/RecyclerView;->F0:Z

    .line 211
    .line 212
    if-eqz v2, :cond_c

    .line 213
    .line 214
    new-instance v2, Ljava/lang/StringBuilder;

    .line 215
    .line 216
    const-string v5, "trying to recycle a non-recycleable holder. Hopefully, it will re-visit here. We are still removing it from animation lists"

    .line 217
    .line 218
    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 219
    .line 220
    .line 221
    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView;->y()Ljava/lang/String;

    .line 222
    .line 223
    .line 224
    move-result-object v5

    .line 225
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 226
    .line 227
    .line 228
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 229
    .line 230
    .line 231
    move-result-object v2

    .line 232
    const-string v5, "RecyclerView"

    .line 233
    .line 234
    invoke-static {v5, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 235
    .line 236
    .line 237
    goto :goto_7

    .line 238
    :goto_8
    iget-object v3, v3, Landroidx/recyclerview/widget/RecyclerView;->m:LB/c;

    .line 239
    .line 240
    invoke-virtual {v3, p1}, LB/c;->X(Lh1/U;)V

    .line 241
    .line 242
    .line 243
    if-nez v1, :cond_e

    .line 244
    .line 245
    if-nez v2, :cond_e

    .line 246
    .line 247
    if-eqz v0, :cond_e

    .line 248
    .line 249
    invoke-static {v4}, Ly2/l;->l(Landroid/view/View;)V

    .line 250
    .line 251
    .line 252
    const/4 v0, 0x0

    .line 253
    iput-object v0, p1, Lh1/U;->r:Lh1/y;

    .line 254
    .line 255
    iput-object v0, p1, Lh1/U;->q:Landroidx/recyclerview/widget/RecyclerView;

    .line 256
    .line 257
    :cond_e
    return-void

    .line 258
    :cond_f
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 259
    .line 260
    new-instance v0, Ljava/lang/StringBuilder;

    .line 261
    .line 262
    const-string v1, "Trying to recycle an ignored view holder. You should first call stopIgnoringView(view) before calling recycle."

    .line 263
    .line 264
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 265
    .line 266
    .line 267
    invoke-static {v3, v0}, LE/h;->l(Landroidx/recyclerview/widget/RecyclerView;Ljava/lang/StringBuilder;)Ljava/lang/String;

    .line 268
    .line 269
    .line 270
    move-result-object v0

    .line 271
    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 272
    .line 273
    .line 274
    throw p1

    .line 275
    :cond_10
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 276
    .line 277
    new-instance v1, Ljava/lang/StringBuilder;

    .line 278
    .line 279
    const-string v2, "Tmp detached view should be removed from RecyclerView before it can be recycled: "

    .line 280
    .line 281
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 282
    .line 283
    .line 284
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 285
    .line 286
    .line 287
    invoke-static {v3, v1}, LE/h;->l(Landroidx/recyclerview/widget/RecyclerView;Ljava/lang/StringBuilder;)Ljava/lang/String;

    .line 288
    .line 289
    .line 290
    move-result-object p1

    .line 291
    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 292
    .line 293
    .line 294
    throw v0

    .line 295
    :cond_11
    :goto_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 296
    .line 297
    new-instance v5, Ljava/lang/StringBuilder;

    .line 298
    .line 299
    const-string v6, "Scrapped or attached views may not be recycled. isScrap:"

    .line 300
    .line 301
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 302
    .line 303
    .line 304
    invoke-virtual {p1}, Lh1/U;->j()Z

    .line 305
    .line 306
    .line 307
    move-result p1

    .line 308
    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 309
    .line 310
    .line 311
    const-string p1, " isAttached:"

    .line 312
    .line 313
    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 314
    .line 315
    .line 316
    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 317
    .line 318
    .line 319
    move-result-object p1

    .line 320
    if-eqz p1, :cond_12

    .line 321
    .line 322
    const/4 v1, 0x1

    .line 323
    :cond_12
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 324
    .line 325
    .line 326
    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView;->y()Ljava/lang/String;

    .line 327
    .line 328
    .line 329
    move-result-object p1

    .line 330
    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 331
    .line 332
    .line 333
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 334
    .line 335
    .line 336
    move-result-object p1

    .line 337
    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 338
    .line 339
    .line 340
    throw v0
.end method

.method public final j(Landroid/view/View;)V
    .locals 3

    .line 1
    invoke-static {p1}, Landroidx/recyclerview/widget/RecyclerView;->H(Landroid/view/View;)Lh1/U;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    const/16 v0, 0xc

    .line 6
    .line 7
    invoke-virtual {p1, v0}, Lh1/U;->e(I)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    iget-object v1, p0, Lh1/L;->h:Landroidx/recyclerview/widget/RecyclerView;

    .line 12
    .line 13
    if-nez v0, :cond_2

    .line 14
    .line 15
    invoke-virtual {p1}, Lh1/U;->l()Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    if-eqz v0, :cond_2

    .line 20
    .line 21
    iget-object v0, v1, Landroidx/recyclerview/widget/RecyclerView;->R:Lh1/C;

    .line 22
    .line 23
    if-eqz v0, :cond_2

    .line 24
    .line 25
    invoke-virtual {p1}, Lh1/U;->d()Ljava/util/List;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    check-cast v0, Lh1/h;

    .line 30
    .line 31
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    .line 32
    .line 33
    .line 34
    move-result v2

    .line 35
    if-eqz v2, :cond_2

    .line 36
    .line 37
    iget-boolean v0, v0, Lh1/h;->g:Z

    .line 38
    .line 39
    if-eqz v0, :cond_2

    .line 40
    .line 41
    invoke-virtual {p1}, Lh1/U;->g()Z

    .line 42
    .line 43
    .line 44
    move-result v0

    .line 45
    if-eqz v0, :cond_0

    .line 46
    .line 47
    goto :goto_0

    .line 48
    :cond_0
    iget-object v0, p0, Lh1/L;->b:Ljava/util/ArrayList;

    .line 49
    .line 50
    if-nez v0, :cond_1

    .line 51
    .line 52
    new-instance v0, Ljava/util/ArrayList;

    .line 53
    .line 54
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 55
    .line 56
    .line 57
    iput-object v0, p0, Lh1/L;->b:Ljava/util/ArrayList;

    .line 58
    .line 59
    :cond_1
    iput-object p0, p1, Lh1/U;->m:Lh1/L;

    .line 60
    .line 61
    const/4 v0, 0x1

    .line 62
    iput-boolean v0, p1, Lh1/U;->n:Z

    .line 63
    .line 64
    iget-object v0, p0, Lh1/L;->b:Ljava/util/ArrayList;

    .line 65
    .line 66
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 67
    .line 68
    .line 69
    goto :goto_2

    .line 70
    :cond_2
    :goto_0
    invoke-virtual {p1}, Lh1/U;->g()Z

    .line 71
    .line 72
    .line 73
    move-result v0

    .line 74
    if-eqz v0, :cond_4

    .line 75
    .line 76
    invoke-virtual {p1}, Lh1/U;->i()Z

    .line 77
    .line 78
    .line 79
    move-result v0

    .line 80
    if-eqz v0, :cond_3

    .line 81
    .line 82
    goto :goto_1

    .line 83
    :cond_3
    iget-object p1, v1, Landroidx/recyclerview/widget/RecyclerView;->s:Lh1/y;

    .line 84
    .line 85
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 86
    .line 87
    .line 88
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 89
    .line 90
    new-instance v0, Ljava/lang/StringBuilder;

    .line 91
    .line 92
    const-string v2, "Called scrap view with an invalid view. Invalid views cannot be reused from scrap, they should rebound from recycler pool."

    .line 93
    .line 94
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 95
    .line 96
    .line 97
    invoke-static {v1, v0}, LE/h;->l(Landroidx/recyclerview/widget/RecyclerView;Ljava/lang/StringBuilder;)Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object v0

    .line 101
    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 102
    .line 103
    .line 104
    throw p1

    .line 105
    :cond_4
    :goto_1
    iput-object p0, p1, Lh1/U;->m:Lh1/L;

    .line 106
    .line 107
    const/4 v0, 0x0

    .line 108
    iput-boolean v0, p1, Lh1/U;->n:Z

    .line 109
    .line 110
    iget-object v0, p0, Lh1/L;->a:Ljava/util/ArrayList;

    .line 111
    .line 112
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 113
    .line 114
    .line 115
    :goto_2
    return-void
.end method

.method public final k(IJ)Lh1/U;
    .locals 24

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move/from16 v0, p1

    .line 4
    .line 5
    const/4 v2, -0x1

    .line 6
    const/4 v3, 0x1

    .line 7
    iget-object v4, v1, Lh1/L;->h:Landroidx/recyclerview/widget/RecyclerView;

    .line 8
    .line 9
    if-ltz v0, :cond_4b

    .line 10
    .line 11
    iget-object v5, v4, Landroidx/recyclerview/widget/RecyclerView;->l0:Lh1/P;

    .line 12
    .line 13
    invoke-virtual {v5}, Lh1/P;->b()I

    .line 14
    .line 15
    .line 16
    move-result v5

    .line 17
    if-ge v0, v5, :cond_4b

    .line 18
    .line 19
    iget-object v5, v4, Landroidx/recyclerview/widget/RecyclerView;->l0:Lh1/P;

    .line 20
    .line 21
    iget-boolean v6, v5, Lh1/P;->f:Z

    .line 22
    .line 23
    const/4 v7, 0x0

    .line 24
    const/4 v8, 0x0

    .line 25
    const/16 v9, 0x20

    .line 26
    .line 27
    if-eqz v6, :cond_4

    .line 28
    .line 29
    iget-object v6, v1, Lh1/L;->b:Ljava/util/ArrayList;

    .line 30
    .line 31
    if-eqz v6, :cond_3

    .line 32
    .line 33
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    .line 34
    .line 35
    .line 36
    move-result v6

    .line 37
    if-nez v6, :cond_0

    .line 38
    .line 39
    goto :goto_1

    .line 40
    :cond_0
    const/4 v10, 0x0

    .line 41
    :goto_0
    if-ge v10, v6, :cond_2

    .line 42
    .line 43
    iget-object v11, v1, Lh1/L;->b:Ljava/util/ArrayList;

    .line 44
    .line 45
    invoke-virtual {v11, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object v11

    .line 49
    check-cast v11, Lh1/U;

    .line 50
    .line 51
    invoke-virtual {v11}, Lh1/U;->q()Z

    .line 52
    .line 53
    .line 54
    move-result v12

    .line 55
    if-nez v12, :cond_1

    .line 56
    .line 57
    invoke-virtual {v11}, Lh1/U;->c()I

    .line 58
    .line 59
    .line 60
    move-result v12

    .line 61
    if-ne v12, v0, :cond_1

    .line 62
    .line 63
    invoke-virtual {v11, v9}, Lh1/U;->a(I)V

    .line 64
    .line 65
    .line 66
    goto :goto_2

    .line 67
    :cond_1
    add-int/2addr v10, v3

    .line 68
    goto :goto_0

    .line 69
    :cond_2
    iget-object v6, v4, Landroidx/recyclerview/widget/RecyclerView;->s:Lh1/y;

    .line 70
    .line 71
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 72
    .line 73
    .line 74
    :cond_3
    :goto_1
    move-object v11, v7

    .line 75
    :goto_2
    if-eqz v11, :cond_5

    .line 76
    .line 77
    const/4 v6, 0x1

    .line 78
    goto :goto_3

    .line 79
    :cond_4
    move-object v11, v7

    .line 80
    :cond_5
    const/4 v6, 0x0

    .line 81
    :goto_3
    const-string v10, "RecyclerView"

    .line 82
    .line 83
    if-nez v11, :cond_1d

    .line 84
    .line 85
    iget-object v11, v1, Lh1/L;->a:Ljava/util/ArrayList;

    .line 86
    .line 87
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    .line 88
    .line 89
    .line 90
    move-result v12

    .line 91
    const/4 v13, 0x0

    .line 92
    :goto_4
    if-ge v13, v12, :cond_8

    .line 93
    .line 94
    invoke-virtual {v11, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    move-result-object v14

    .line 98
    check-cast v14, Lh1/U;

    .line 99
    .line 100
    invoke-virtual {v14}, Lh1/U;->q()Z

    .line 101
    .line 102
    .line 103
    move-result v15

    .line 104
    if-nez v15, :cond_7

    .line 105
    .line 106
    invoke-virtual {v14}, Lh1/U;->c()I

    .line 107
    .line 108
    .line 109
    move-result v15

    .line 110
    if-ne v15, v0, :cond_7

    .line 111
    .line 112
    invoke-virtual {v14}, Lh1/U;->g()Z

    .line 113
    .line 114
    .line 115
    move-result v15

    .line 116
    if-nez v15, :cond_7

    .line 117
    .line 118
    iget-boolean v15, v5, Lh1/P;->f:Z

    .line 119
    .line 120
    if-nez v15, :cond_6

    .line 121
    .line 122
    invoke-virtual {v14}, Lh1/U;->i()Z

    .line 123
    .line 124
    .line 125
    move-result v15

    .line 126
    if-nez v15, :cond_7

    .line 127
    .line 128
    :cond_6
    invoke-virtual {v14, v9}, Lh1/U;->a(I)V

    .line 129
    .line 130
    .line 131
    move-object v11, v14

    .line 132
    goto/16 :goto_b

    .line 133
    .line 134
    :cond_7
    add-int/2addr v13, v3

    .line 135
    goto :goto_4

    .line 136
    :cond_8
    iget-object v9, v4, Landroidx/recyclerview/widget/RecyclerView;->l:LQ0/j;

    .line 137
    .line 138
    iget-object v9, v9, LQ0/j;->k:Ljava/lang/Cloneable;

    .line 139
    .line 140
    check-cast v9, Ljava/util/ArrayList;

    .line 141
    .line 142
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    .line 143
    .line 144
    .line 145
    move-result v11

    .line 146
    const/4 v12, 0x0

    .line 147
    :goto_5
    if-ge v12, v11, :cond_a

    .line 148
    .line 149
    invoke-virtual {v9, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 150
    .line 151
    .line 152
    move-result-object v13

    .line 153
    check-cast v13, Landroid/view/View;

    .line 154
    .line 155
    invoke-static {v13}, Landroidx/recyclerview/widget/RecyclerView;->H(Landroid/view/View;)Lh1/U;

    .line 156
    .line 157
    .line 158
    move-result-object v14

    .line 159
    invoke-virtual {v14}, Lh1/U;->c()I

    .line 160
    .line 161
    .line 162
    move-result v15

    .line 163
    if-ne v15, v0, :cond_9

    .line 164
    .line 165
    invoke-virtual {v14}, Lh1/U;->g()Z

    .line 166
    .line 167
    .line 168
    move-result v15

    .line 169
    if-nez v15, :cond_9

    .line 170
    .line 171
    invoke-virtual {v14}, Lh1/U;->i()Z

    .line 172
    .line 173
    .line 174
    move-result v14

    .line 175
    if-nez v14, :cond_9

    .line 176
    .line 177
    goto :goto_6

    .line 178
    :cond_9
    add-int/2addr v12, v3

    .line 179
    goto :goto_5

    .line 180
    :cond_a
    move-object v13, v7

    .line 181
    :goto_6
    if-eqz v13, :cond_10

    .line 182
    .line 183
    invoke-static {v13}, Landroidx/recyclerview/widget/RecyclerView;->H(Landroid/view/View;)Lh1/U;

    .line 184
    .line 185
    .line 186
    move-result-object v9

    .line 187
    iget-object v11, v4, Landroidx/recyclerview/widget/RecyclerView;->l:LQ0/j;

    .line 188
    .line 189
    iget-object v12, v11, LQ0/j;->i:Ljava/lang/Object;

    .line 190
    .line 191
    check-cast v12, Lh1/x;

    .line 192
    .line 193
    iget-object v12, v12, Lh1/x;->a:Landroidx/recyclerview/widget/RecyclerView;

    .line 194
    .line 195
    invoke-virtual {v12, v13}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    .line 196
    .line 197
    .line 198
    move-result v12

    .line 199
    if-ltz v12, :cond_f

    .line 200
    .line 201
    iget-object v14, v11, LQ0/j;->j:Ljava/lang/Object;

    .line 202
    .line 203
    check-cast v14, LD0/c;

    .line 204
    .line 205
    invoke-virtual {v14, v12}, LD0/c;->t(I)Z

    .line 206
    .line 207
    .line 208
    move-result v15

    .line 209
    if-eqz v15, :cond_e

    .line 210
    .line 211
    invoke-virtual {v14, v12}, LD0/c;->p(I)V

    .line 212
    .line 213
    .line 214
    invoke-virtual {v11, v13}, LQ0/j;->n(Landroid/view/View;)V

    .line 215
    .line 216
    .line 217
    iget-object v11, v4, Landroidx/recyclerview/widget/RecyclerView;->l:LQ0/j;

    .line 218
    .line 219
    iget-object v12, v11, LQ0/j;->i:Ljava/lang/Object;

    .line 220
    .line 221
    check-cast v12, Lh1/x;

    .line 222
    .line 223
    iget-object v12, v12, Lh1/x;->a:Landroidx/recyclerview/widget/RecyclerView;

    .line 224
    .line 225
    invoke-virtual {v12, v13}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    .line 226
    .line 227
    .line 228
    move-result v12

    .line 229
    if-ne v12, v2, :cond_b

    .line 230
    .line 231
    :goto_7
    const/4 v12, -0x1

    .line 232
    goto :goto_8

    .line 233
    :cond_b
    iget-object v11, v11, LQ0/j;->j:Ljava/lang/Object;

    .line 234
    .line 235
    check-cast v11, LD0/c;

    .line 236
    .line 237
    invoke-virtual {v11, v12}, LD0/c;->t(I)Z

    .line 238
    .line 239
    .line 240
    move-result v14

    .line 241
    if-eqz v14, :cond_c

    .line 242
    .line 243
    goto :goto_7

    .line 244
    :cond_c
    invoke-virtual {v11, v12}, LD0/c;->q(I)I

    .line 245
    .line 246
    .line 247
    move-result v11

    .line 248
    sub-int/2addr v12, v11

    .line 249
    :goto_8
    if-eq v12, v2, :cond_d

    .line 250
    .line 251
    iget-object v11, v4, Landroidx/recyclerview/widget/RecyclerView;->l:LQ0/j;

    .line 252
    .line 253
    invoke-virtual {v11, v12}, LQ0/j;->e(I)V

    .line 254
    .line 255
    .line 256
    invoke-virtual {v1, v13}, Lh1/L;->j(Landroid/view/View;)V

    .line 257
    .line 258
    .line 259
    const/16 v11, 0x2020

    .line 260
    .line 261
    invoke-virtual {v9, v11}, Lh1/U;->a(I)V

    .line 262
    .line 263
    .line 264
    move-object v11, v9

    .line 265
    goto/16 :goto_b

    .line 266
    .line 267
    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 268
    .line 269
    new-instance v2, Ljava/lang/StringBuilder;

    .line 270
    .line 271
    const-string v3, "layout index should not be -1 after unhiding a view:"

    .line 272
    .line 273
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 274
    .line 275
    .line 276
    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 277
    .line 278
    .line 279
    invoke-static {v4, v2}, LE/h;->l(Landroidx/recyclerview/widget/RecyclerView;Ljava/lang/StringBuilder;)Ljava/lang/String;

    .line 280
    .line 281
    .line 282
    move-result-object v2

    .line 283
    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 284
    .line 285
    .line 286
    throw v0

    .line 287
    :cond_e
    new-instance v0, Ljava/lang/RuntimeException;

    .line 288
    .line 289
    new-instance v2, Ljava/lang/StringBuilder;

    .line 290
    .line 291
    const-string v3, "trying to unhide a view that was not hidden"

    .line 292
    .line 293
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 294
    .line 295
    .line 296
    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 297
    .line 298
    .line 299
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 300
    .line 301
    .line 302
    move-result-object v2

    .line 303
    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 304
    .line 305
    .line 306
    throw v0

    .line 307
    :cond_f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 308
    .line 309
    new-instance v2, Ljava/lang/StringBuilder;

    .line 310
    .line 311
    const-string v3, "view is not a child, cannot hide "

    .line 312
    .line 313
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 314
    .line 315
    .line 316
    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 317
    .line 318
    .line 319
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 320
    .line 321
    .line 322
    move-result-object v2

    .line 323
    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 324
    .line 325
    .line 326
    throw v0

    .line 327
    :cond_10
    iget-object v9, v1, Lh1/L;->c:Ljava/util/ArrayList;

    .line 328
    .line 329
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    .line 330
    .line 331
    .line 332
    move-result v11

    .line 333
    const/4 v12, 0x0

    .line 334
    :goto_9
    if-ge v12, v11, :cond_14

    .line 335
    .line 336
    invoke-virtual {v9, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 337
    .line 338
    .line 339
    move-result-object v13

    .line 340
    check-cast v13, Lh1/U;

    .line 341
    .line 342
    invoke-virtual {v13}, Lh1/U;->g()Z

    .line 343
    .line 344
    .line 345
    move-result v14

    .line 346
    if-nez v14, :cond_13

    .line 347
    .line 348
    invoke-virtual {v13}, Lh1/U;->c()I

    .line 349
    .line 350
    .line 351
    move-result v14

    .line 352
    if-ne v14, v0, :cond_13

    .line 353
    .line 354
    iget-object v14, v13, Lh1/U;->a:Landroid/view/View;

    .line 355
    .line 356
    invoke-virtual {v14}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 357
    .line 358
    .line 359
    move-result-object v15

    .line 360
    if-eqz v15, :cond_11

    .line 361
    .line 362
    invoke-virtual {v14}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 363
    .line 364
    .line 365
    move-result-object v14

    .line 366
    iget-object v15, v13, Lh1/U;->q:Landroidx/recyclerview/widget/RecyclerView;

    .line 367
    .line 368
    if-eq v14, v15, :cond_11

    .line 369
    .line 370
    goto :goto_a

    .line 371
    :cond_11
    invoke-virtual {v9, v12}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 372
    .line 373
    .line 374
    sget-boolean v9, Landroidx/recyclerview/widget/RecyclerView;->F0:Z

    .line 375
    .line 376
    if-eqz v9, :cond_12

    .line 377
    .line 378
    new-instance v9, Ljava/lang/StringBuilder;

    .line 379
    .line 380
    const-string v11, "getScrapOrHiddenOrCachedHolderForPosition("

    .line 381
    .line 382
    invoke-direct {v9, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 383
    .line 384
    .line 385
    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 386
    .line 387
    .line 388
    const-string v11, ") found match in cache: "

    .line 389
    .line 390
    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 391
    .line 392
    .line 393
    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 394
    .line 395
    .line 396
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 397
    .line 398
    .line 399
    move-result-object v9

    .line 400
    invoke-static {v10, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 401
    .line 402
    .line 403
    :cond_12
    move-object v11, v13

    .line 404
    goto :goto_b

    .line 405
    :cond_13
    :goto_a
    add-int/2addr v12, v3

    .line 406
    goto :goto_9

    .line 407
    :cond_14
    move-object v11, v7

    .line 408
    :goto_b
    if-eqz v11, :cond_1d

    .line 409
    .line 410
    invoke-virtual {v11}, Lh1/U;->i()Z

    .line 411
    .line 412
    .line 413
    move-result v9

    .line 414
    if-eqz v9, :cond_17

    .line 415
    .line 416
    sget-boolean v9, Landroidx/recyclerview/widget/RecyclerView;->E0:Z

    .line 417
    .line 418
    if-eqz v9, :cond_16

    .line 419
    .line 420
    iget-boolean v9, v5, Lh1/P;->f:Z

    .line 421
    .line 422
    if-eqz v9, :cond_15

    .line 423
    .line 424
    goto :goto_c

    .line 425
    :cond_15
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 426
    .line 427
    new-instance v2, Ljava/lang/StringBuilder;

    .line 428
    .line 429
    const-string v3, "should not receive a removed view unless it is pre layout"

    .line 430
    .line 431
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 432
    .line 433
    .line 434
    invoke-static {v4, v2}, LE/h;->l(Landroidx/recyclerview/widget/RecyclerView;Ljava/lang/StringBuilder;)Ljava/lang/String;

    .line 435
    .line 436
    .line 437
    move-result-object v2

    .line 438
    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 439
    .line 440
    .line 441
    throw v0

    .line 442
    :cond_16
    :goto_c
    iget-boolean v9, v5, Lh1/P;->f:Z

    .line 443
    .line 444
    goto :goto_d

    .line 445
    :cond_17
    iget v9, v11, Lh1/U;->c:I

    .line 446
    .line 447
    if-ltz v9, :cond_1c

    .line 448
    .line 449
    iget-object v12, v4, Landroidx/recyclerview/widget/RecyclerView;->s:Lh1/y;

    .line 450
    .line 451
    invoke-virtual {v12}, Lh1/y;->a()I

    .line 452
    .line 453
    .line 454
    move-result v12

    .line 455
    if-ge v9, v12, :cond_1c

    .line 456
    .line 457
    iget-boolean v9, v5, Lh1/P;->f:Z

    .line 458
    .line 459
    if-nez v9, :cond_18

    .line 460
    .line 461
    iget-object v9, v4, Landroidx/recyclerview/widget/RecyclerView;->s:Lh1/y;

    .line 462
    .line 463
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 464
    .line 465
    .line 466
    iget v9, v11, Lh1/U;->e:I

    .line 467
    .line 468
    if-eqz v9, :cond_18

    .line 469
    .line 470
    const/4 v9, 0x0

    .line 471
    goto :goto_d

    .line 472
    :cond_18
    iget-object v9, v4, Landroidx/recyclerview/widget/RecyclerView;->s:Lh1/y;

    .line 473
    .line 474
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 475
    .line 476
    .line 477
    const/4 v9, 0x1

    .line 478
    :goto_d
    if-nez v9, :cond_1b

    .line 479
    .line 480
    const/4 v9, 0x4

    .line 481
    invoke-virtual {v11, v9}, Lh1/U;->a(I)V

    .line 482
    .line 483
    .line 484
    invoke-virtual {v11}, Lh1/U;->j()Z

    .line 485
    .line 486
    .line 487
    move-result v9

    .line 488
    if-eqz v9, :cond_19

    .line 489
    .line 490
    iget-object v9, v11, Lh1/U;->a:Landroid/view/View;

    .line 491
    .line 492
    invoke-virtual {v4, v9, v8}, Landroidx/recyclerview/widget/RecyclerView;->removeDetachedView(Landroid/view/View;Z)V

    .line 493
    .line 494
    .line 495
    iget-object v9, v11, Lh1/U;->m:Lh1/L;

    .line 496
    .line 497
    invoke-virtual {v9, v11}, Lh1/L;->l(Lh1/U;)V

    .line 498
    .line 499
    .line 500
    goto :goto_e

    .line 501
    :cond_19
    invoke-virtual {v11}, Lh1/U;->q()Z

    .line 502
    .line 503
    .line 504
    move-result v9

    .line 505
    if-eqz v9, :cond_1a

    .line 506
    .line 507
    iget v9, v11, Lh1/U;->i:I

    .line 508
    .line 509
    and-int/lit8 v9, v9, -0x21

    .line 510
    .line 511
    iput v9, v11, Lh1/U;->i:I

    .line 512
    .line 513
    :cond_1a
    :goto_e
    invoke-virtual {v1, v11}, Lh1/L;->i(Lh1/U;)V

    .line 514
    .line 515
    .line 516
    move-object v11, v7

    .line 517
    goto :goto_f

    .line 518
    :cond_1b
    const/4 v6, 0x1

    .line 519
    goto :goto_f

    .line 520
    :cond_1c
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    .line 521
    .line 522
    new-instance v2, Ljava/lang/StringBuilder;

    .line 523
    .line 524
    const-string v3, "Inconsistency detected. Invalid view holder adapter position"

    .line 525
    .line 526
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 527
    .line 528
    .line 529
    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 530
    .line 531
    .line 532
    invoke-static {v4, v2}, LE/h;->l(Landroidx/recyclerview/widget/RecyclerView;Ljava/lang/StringBuilder;)Ljava/lang/String;

    .line 533
    .line 534
    .line 535
    move-result-object v2

    .line 536
    invoke-direct {v0, v2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    .line 537
    .line 538
    .line 539
    throw v0

    .line 540
    :cond_1d
    :goto_f
    const-wide/16 v16, 0x0

    .line 541
    .line 542
    const-wide v18, 0x7fffffffffffffffL

    .line 543
    .line 544
    .line 545
    .line 546
    .line 547
    if-nez v11, :cond_2b

    .line 548
    .line 549
    iget-object v9, v4, Landroidx/recyclerview/widget/RecyclerView;->k:LZ/s;

    .line 550
    .line 551
    invoke-virtual {v9, v0, v8}, LZ/s;->h(II)I

    .line 552
    .line 553
    .line 554
    move-result v9

    .line 555
    if-ltz v9, :cond_2a

    .line 556
    .line 557
    iget-object v12, v4, Landroidx/recyclerview/widget/RecyclerView;->s:Lh1/y;

    .line 558
    .line 559
    invoke-virtual {v12}, Lh1/y;->a()I

    .line 560
    .line 561
    .line 562
    move-result v12

    .line 563
    if-ge v9, v12, :cond_2a

    .line 564
    .line 565
    iget-object v9, v4, Landroidx/recyclerview/widget/RecyclerView;->s:Lh1/y;

    .line 566
    .line 567
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 568
    .line 569
    .line 570
    iget-object v9, v4, Landroidx/recyclerview/widget/RecyclerView;->s:Lh1/y;

    .line 571
    .line 572
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 573
    .line 574
    .line 575
    if-nez v11, :cond_22

    .line 576
    .line 577
    sget-boolean v9, Landroidx/recyclerview/widget/RecyclerView;->F0:Z

    .line 578
    .line 579
    if-eqz v9, :cond_1e

    .line 580
    .line 581
    new-instance v9, Ljava/lang/StringBuilder;

    .line 582
    .line 583
    const-string v11, "tryGetViewHolderForPositionByDeadline("

    .line 584
    .line 585
    invoke-direct {v9, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 586
    .line 587
    .line 588
    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 589
    .line 590
    .line 591
    const-string v11, ") fetching from shared pool"

    .line 592
    .line 593
    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 594
    .line 595
    .line 596
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 597
    .line 598
    .line 599
    move-result-object v9

    .line 600
    invoke-static {v10, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 601
    .line 602
    .line 603
    :cond_1e
    invoke-virtual/range {p0 .. p0}, Lh1/L;->c()Lh1/K;

    .line 604
    .line 605
    .line 606
    move-result-object v9

    .line 607
    iget-object v9, v9, Lh1/K;->a:Landroid/util/SparseArray;

    .line 608
    .line 609
    invoke-virtual {v9, v8}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 610
    .line 611
    .line 612
    move-result-object v9

    .line 613
    check-cast v9, Lh1/J;

    .line 614
    .line 615
    if-eqz v9, :cond_21

    .line 616
    .line 617
    iget-object v9, v9, Lh1/J;->a:Ljava/util/ArrayList;

    .line 618
    .line 619
    invoke-virtual {v9}, Ljava/util/ArrayList;->isEmpty()Z

    .line 620
    .line 621
    .line 622
    move-result v11

    .line 623
    if-nez v11, :cond_21

    .line 624
    .line 625
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    .line 626
    .line 627
    .line 628
    move-result v11

    .line 629
    sub-int/2addr v11, v3

    .line 630
    :goto_10
    if-ltz v11, :cond_21

    .line 631
    .line 632
    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 633
    .line 634
    .line 635
    move-result-object v12

    .line 636
    check-cast v12, Lh1/U;

    .line 637
    .line 638
    iget-object v13, v12, Lh1/U;->a:Landroid/view/View;

    .line 639
    .line 640
    invoke-virtual {v13}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 641
    .line 642
    .line 643
    move-result-object v22

    .line 644
    if-eqz v22, :cond_1f

    .line 645
    .line 646
    invoke-virtual {v13}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 647
    .line 648
    .line 649
    move-result-object v13

    .line 650
    iget-object v12, v12, Lh1/U;->q:Landroidx/recyclerview/widget/RecyclerView;

    .line 651
    .line 652
    if-eq v13, v12, :cond_1f

    .line 653
    .line 654
    const/4 v12, 0x1

    .line 655
    goto :goto_11

    .line 656
    :cond_1f
    const/4 v12, 0x0

    .line 657
    :goto_11
    if-nez v12, :cond_20

    .line 658
    .line 659
    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 660
    .line 661
    .line 662
    move-result-object v2

    .line 663
    check-cast v2, Lh1/U;

    .line 664
    .line 665
    move-object v11, v2

    .line 666
    goto :goto_12

    .line 667
    :cond_20
    add-int/2addr v11, v2

    .line 668
    goto :goto_10

    .line 669
    :cond_21
    move-object v11, v7

    .line 670
    :goto_12
    if-eqz v11, :cond_22

    .line 671
    .line 672
    invoke-virtual {v11}, Lh1/U;->n()V

    .line 673
    .line 674
    .line 675
    sget-boolean v2, Landroidx/recyclerview/widget/RecyclerView;->E0:Z

    .line 676
    .line 677
    :cond_22
    if-nez v11, :cond_2b

    .line 678
    .line 679
    invoke-virtual {v4}, Landroidx/recyclerview/widget/RecyclerView;->getNanoTime()J

    .line 680
    .line 681
    .line 682
    move-result-wide v11

    .line 683
    cmp-long v2, p2, v18

    .line 684
    .line 685
    if-eqz v2, :cond_25

    .line 686
    .line 687
    iget-object v2, v1, Lh1/L;->g:Lh1/K;

    .line 688
    .line 689
    invoke-virtual {v2, v8}, Lh1/K;->a(I)Lh1/J;

    .line 690
    .line 691
    .line 692
    move-result-object v2

    .line 693
    iget-wide v14, v2, Lh1/J;->c:J

    .line 694
    .line 695
    cmp-long v2, v14, v16

    .line 696
    .line 697
    if-eqz v2, :cond_24

    .line 698
    .line 699
    add-long/2addr v14, v11

    .line 700
    cmp-long v2, v14, p2

    .line 701
    .line 702
    if-gez v2, :cond_23

    .line 703
    .line 704
    goto :goto_13

    .line 705
    :cond_23
    const/4 v2, 0x0

    .line 706
    goto :goto_14

    .line 707
    :cond_24
    :goto_13
    const/4 v2, 0x1

    .line 708
    :goto_14
    if-nez v2, :cond_25

    .line 709
    .line 710
    return-object v7

    .line 711
    :cond_25
    iget-object v2, v4, Landroidx/recyclerview/widget/RecyclerView;->s:Lh1/y;

    .line 712
    .line 713
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 714
    .line 715
    .line 716
    :try_start_0
    const-string v9, "RV CreateView"

    .line 717
    .line 718
    sget v13, LA/i;->a:I

    .line 719
    .line 720
    invoke-static {v9}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 721
    .line 722
    .line 723
    invoke-virtual {v2, v4}, Lh1/y;->c(Landroid/view/ViewGroup;)Lh1/U;

    .line 724
    .line 725
    .line 726
    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 727
    iget-object v9, v2, Lh1/U;->a:Landroid/view/View;

    .line 728
    .line 729
    :try_start_1
    invoke-virtual {v9}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 730
    .line 731
    .line 732
    move-result-object v13

    .line 733
    if-nez v13, :cond_29

    .line 734
    .line 735
    iput v8, v2, Lh1/U;->e:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 736
    .line 737
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 738
    .line 739
    .line 740
    sget-boolean v13, Landroidx/recyclerview/widget/RecyclerView;->K0:Z

    .line 741
    .line 742
    if-eqz v13, :cond_26

    .line 743
    .line 744
    invoke-static {v9}, Landroidx/recyclerview/widget/RecyclerView;->D(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView;

    .line 745
    .line 746
    .line 747
    move-result-object v9

    .line 748
    if-eqz v9, :cond_26

    .line 749
    .line 750
    new-instance v13, Ljava/lang/ref/WeakReference;

    .line 751
    .line 752
    invoke-direct {v13, v9}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 753
    .line 754
    .line 755
    iput-object v13, v2, Lh1/U;->b:Ljava/lang/ref/WeakReference;

    .line 756
    .line 757
    :cond_26
    invoke-virtual {v4}, Landroidx/recyclerview/widget/RecyclerView;->getNanoTime()J

    .line 758
    .line 759
    .line 760
    move-result-wide v13

    .line 761
    iget-object v9, v1, Lh1/L;->g:Lh1/K;

    .line 762
    .line 763
    sub-long/2addr v13, v11

    .line 764
    invoke-virtual {v9, v8}, Lh1/K;->a(I)Lh1/J;

    .line 765
    .line 766
    .line 767
    move-result-object v9

    .line 768
    iget-wide v11, v9, Lh1/J;->c:J

    .line 769
    .line 770
    cmp-long v15, v11, v16

    .line 771
    .line 772
    if-nez v15, :cond_27

    .line 773
    .line 774
    goto :goto_15

    .line 775
    :cond_27
    const-wide/16 v22, 0x4

    .line 776
    .line 777
    div-long v11, v11, v22

    .line 778
    .line 779
    const-wide/16 v20, 0x3

    .line 780
    .line 781
    mul-long v11, v11, v20

    .line 782
    .line 783
    div-long v13, v13, v22

    .line 784
    .line 785
    add-long/2addr v13, v11

    .line 786
    :goto_15
    iput-wide v13, v9, Lh1/J;->c:J

    .line 787
    .line 788
    sget-boolean v9, Landroidx/recyclerview/widget/RecyclerView;->F0:Z

    .line 789
    .line 790
    if-eqz v9, :cond_28

    .line 791
    .line 792
    const-string v9, "tryGetViewHolderForPositionByDeadline created new ViewHolder"

    .line 793
    .line 794
    invoke-static {v10, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 795
    .line 796
    .line 797
    :cond_28
    move-object v11, v2

    .line 798
    goto :goto_17

    .line 799
    :catchall_0
    move-exception v0

    .line 800
    goto :goto_16

    .line 801
    :cond_29
    :try_start_2
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 802
    .line 803
    const-string v2, "ViewHolder views must not be attached when created. Ensure that you are not passing \'true\' to the attachToRoot parameter of LayoutInflater.inflate(..., boolean attachToRoot)"

    .line 804
    .line 805
    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 806
    .line 807
    .line 808
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 809
    :goto_16
    sget v2, LA/i;->a:I

    .line 810
    .line 811
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 812
    .line 813
    .line 814
    throw v0

    .line 815
    :cond_2a
    new-instance v2, Ljava/lang/IndexOutOfBoundsException;

    .line 816
    .line 817
    new-instance v3, Ljava/lang/StringBuilder;

    .line 818
    .line 819
    const-string v6, "Inconsistency detected. Invalid item position "

    .line 820
    .line 821
    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 822
    .line 823
    .line 824
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 825
    .line 826
    .line 827
    const-string v0, "(offset:"

    .line 828
    .line 829
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 830
    .line 831
    .line 832
    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 833
    .line 834
    .line 835
    const-string v0, ").state:"

    .line 836
    .line 837
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 838
    .line 839
    .line 840
    invoke-virtual {v5}, Lh1/P;->b()I

    .line 841
    .line 842
    .line 843
    move-result v0

    .line 844
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 845
    .line 846
    .line 847
    invoke-virtual {v4}, Landroidx/recyclerview/widget/RecyclerView;->y()Ljava/lang/String;

    .line 848
    .line 849
    .line 850
    move-result-object v0

    .line 851
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 852
    .line 853
    .line 854
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 855
    .line 856
    .line 857
    move-result-object v0

    .line 858
    invoke-direct {v2, v0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    .line 859
    .line 860
    .line 861
    throw v2

    .line 862
    :cond_2b
    :goto_17
    if-eqz v6, :cond_2c

    .line 863
    .line 864
    iget-boolean v2, v5, Lh1/P;->f:Z

    .line 865
    .line 866
    if-nez v2, :cond_2c

    .line 867
    .line 868
    const/16 v2, 0x2000

    .line 869
    .line 870
    invoke-virtual {v11, v2}, Lh1/U;->e(I)Z

    .line 871
    .line 872
    .line 873
    move-result v2

    .line 874
    if-eqz v2, :cond_2c

    .line 875
    .line 876
    iget v2, v11, Lh1/U;->i:I

    .line 877
    .line 878
    and-int/lit16 v2, v2, -0x2001

    .line 879
    .line 880
    iput v2, v11, Lh1/U;->i:I

    .line 881
    .line 882
    iget-boolean v2, v5, Lh1/P;->i:Z

    .line 883
    .line 884
    if-eqz v2, :cond_2c

    .line 885
    .line 886
    invoke-static {v11}, Lh1/C;->b(Lh1/U;)V

    .line 887
    .line 888
    .line 889
    iget-object v2, v4, Landroidx/recyclerview/widget/RecyclerView;->R:Lh1/C;

    .line 890
    .line 891
    invoke-virtual {v11}, Lh1/U;->d()Ljava/util/List;

    .line 892
    .line 893
    .line 894
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 895
    .line 896
    .line 897
    new-instance v2, LE/t;

    .line 898
    .line 899
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 900
    .line 901
    .line 902
    invoke-virtual {v2, v11}, LE/t;->b(Lh1/U;)V

    .line 903
    .line 904
    .line 905
    invoke-virtual {v4, v11, v2}, Landroidx/recyclerview/widget/RecyclerView;->T(Lh1/U;LE/t;)V

    .line 906
    .line 907
    .line 908
    :cond_2c
    iget-boolean v2, v5, Lh1/P;->f:Z

    .line 909
    .line 910
    iget-object v9, v11, Lh1/U;->a:Landroid/view/View;

    .line 911
    .line 912
    if-eqz v2, :cond_2d

    .line 913
    .line 914
    invoke-virtual {v11}, Lh1/U;->f()Z

    .line 915
    .line 916
    .line 917
    move-result v2

    .line 918
    if-eqz v2, :cond_2d

    .line 919
    .line 920
    iput v0, v11, Lh1/U;->f:I

    .line 921
    .line 922
    goto/16 :goto_22

    .line 923
    .line 924
    :cond_2d
    invoke-virtual {v11}, Lh1/U;->f()Z

    .line 925
    .line 926
    .line 927
    move-result v2

    .line 928
    if-eqz v2, :cond_2f

    .line 929
    .line 930
    iget v2, v11, Lh1/U;->i:I

    .line 931
    .line 932
    and-int/lit8 v2, v2, 0x2

    .line 933
    .line 934
    if-eqz v2, :cond_2e

    .line 935
    .line 936
    const/4 v2, 0x1

    .line 937
    goto :goto_18

    .line 938
    :cond_2e
    const/4 v2, 0x0

    .line 939
    :goto_18
    if-nez v2, :cond_2f

    .line 940
    .line 941
    invoke-virtual {v11}, Lh1/U;->g()Z

    .line 942
    .line 943
    .line 944
    move-result v2

    .line 945
    if-eqz v2, :cond_47

    .line 946
    .line 947
    :cond_2f
    sget-boolean v2, Landroidx/recyclerview/widget/RecyclerView;->E0:Z

    .line 948
    .line 949
    if-eqz v2, :cond_31

    .line 950
    .line 951
    invoke-virtual {v11}, Lh1/U;->i()Z

    .line 952
    .line 953
    .line 954
    move-result v2

    .line 955
    if-nez v2, :cond_30

    .line 956
    .line 957
    goto :goto_19

    .line 958
    :cond_30
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 959
    .line 960
    new-instance v2, Ljava/lang/StringBuilder;

    .line 961
    .line 962
    const-string v3, "Removed holder should be bound and it should come here only in pre-layout. Holder: "

    .line 963
    .line 964
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 965
    .line 966
    .line 967
    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 968
    .line 969
    .line 970
    invoke-static {v4, v2}, LE/h;->l(Landroidx/recyclerview/widget/RecyclerView;Ljava/lang/StringBuilder;)Ljava/lang/String;

    .line 971
    .line 972
    .line 973
    move-result-object v2

    .line 974
    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 975
    .line 976
    .line 977
    throw v0

    .line 978
    :cond_31
    :goto_19
    iget-object v2, v4, Landroidx/recyclerview/widget/RecyclerView;->k:LZ/s;

    .line 979
    .line 980
    invoke-virtual {v2, v0, v8}, LZ/s;->h(II)I

    .line 981
    .line 982
    .line 983
    move-result v2

    .line 984
    iput-object v7, v11, Lh1/U;->r:Lh1/y;

    .line 985
    .line 986
    iput-object v4, v11, Lh1/U;->q:Landroidx/recyclerview/widget/RecyclerView;

    .line 987
    .line 988
    iget v10, v11, Lh1/U;->e:I

    .line 989
    .line 990
    invoke-virtual {v4}, Landroidx/recyclerview/widget/RecyclerView;->getNanoTime()J

    .line 991
    .line 992
    .line 993
    move-result-wide v12

    .line 994
    cmp-long v14, p2, v18

    .line 995
    .line 996
    if-eqz v14, :cond_32

    .line 997
    .line 998
    iget-object v14, v1, Lh1/L;->g:Lh1/K;

    .line 999
    .line 1000
    invoke-virtual {v14, v10}, Lh1/K;->a(I)Lh1/J;

    .line 1001
    .line 1002
    .line 1003
    move-result-object v10

    .line 1004
    iget-wide v14, v10, Lh1/J;->d:J

    .line 1005
    .line 1006
    cmp-long v10, v14, v16

    .line 1007
    .line 1008
    if-eqz v10, :cond_32

    .line 1009
    .line 1010
    add-long/2addr v14, v12

    .line 1011
    cmp-long v10, v14, p2

    .line 1012
    .line 1013
    if-gez v10, :cond_47

    .line 1014
    .line 1015
    :cond_32
    invoke-virtual {v11}, Lh1/U;->k()Z

    .line 1016
    .line 1017
    .line 1018
    move-result v10

    .line 1019
    if-eqz v10, :cond_33

    .line 1020
    .line 1021
    invoke-virtual {v4}, Landroid/view/ViewGroup;->getChildCount()I

    .line 1022
    .line 1023
    .line 1024
    move-result v10

    .line 1025
    invoke-virtual {v9}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 1026
    .line 1027
    .line 1028
    move-result-object v14

    .line 1029
    invoke-static {v4, v9, v10, v14}, Landroidx/recyclerview/widget/RecyclerView;->d(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 1030
    .line 1031
    .line 1032
    const/4 v10, 0x1

    .line 1033
    goto :goto_1a

    .line 1034
    :cond_33
    const/4 v10, 0x0

    .line 1035
    :goto_1a
    iget-object v14, v4, Landroidx/recyclerview/widget/RecyclerView;->s:Lh1/y;

    .line 1036
    .line 1037
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1038
    .line 1039
    .line 1040
    iget-object v15, v11, Lh1/U;->r:Lh1/y;

    .line 1041
    .line 1042
    if-nez v15, :cond_34

    .line 1043
    .line 1044
    const/4 v15, 0x1

    .line 1045
    goto :goto_1b

    .line 1046
    :cond_34
    const/4 v15, 0x0

    .line 1047
    :goto_1b
    if-eqz v15, :cond_35

    .line 1048
    .line 1049
    iput v2, v11, Lh1/U;->c:I

    .line 1050
    .line 1051
    iget v7, v11, Lh1/U;->i:I

    .line 1052
    .line 1053
    and-int/lit16 v7, v7, -0x208

    .line 1054
    .line 1055
    or-int/2addr v7, v3

    .line 1056
    iput v7, v11, Lh1/U;->i:I

    .line 1057
    .line 1058
    sget v7, LA/i;->a:I

    .line 1059
    .line 1060
    const-string v7, "RV OnBindView"

    .line 1061
    .line 1062
    invoke-static {v7}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 1063
    .line 1064
    .line 1065
    :cond_35
    iput-object v14, v11, Lh1/U;->r:Lh1/y;

    .line 1066
    .line 1067
    sget-boolean v7, Landroidx/recyclerview/widget/RecyclerView;->E0:Z

    .line 1068
    .line 1069
    if-eqz v7, :cond_39

    .line 1070
    .line 1071
    invoke-virtual {v9}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 1072
    .line 1073
    .line 1074
    move-result-object v7

    .line 1075
    if-nez v7, :cond_37

    .line 1076
    .line 1077
    sget-object v7, LE/Y;->a:Ljava/util/WeakHashMap;

    .line 1078
    .line 1079
    invoke-virtual {v9}, Landroid/view/View;->isAttachedToWindow()Z

    .line 1080
    .line 1081
    .line 1082
    move-result v7

    .line 1083
    invoke-virtual {v11}, Lh1/U;->k()Z

    .line 1084
    .line 1085
    .line 1086
    move-result v8

    .line 1087
    if-ne v7, v8, :cond_36

    .line 1088
    .line 1089
    goto :goto_1c

    .line 1090
    :cond_36
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 1091
    .line 1092
    new-instance v2, Ljava/lang/StringBuilder;

    .line 1093
    .line 1094
    const-string v3, "Temp-detached state out of sync with reality. holder.isTmpDetached(): "

    .line 1095
    .line 1096
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1097
    .line 1098
    .line 1099
    invoke-virtual {v11}, Lh1/U;->k()Z

    .line 1100
    .line 1101
    .line 1102
    move-result v3

    .line 1103
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 1104
    .line 1105
    .line 1106
    const-string v3, ", attached to window: "

    .line 1107
    .line 1108
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1109
    .line 1110
    .line 1111
    invoke-virtual {v9}, Landroid/view/View;->isAttachedToWindow()Z

    .line 1112
    .line 1113
    .line 1114
    move-result v3

    .line 1115
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 1116
    .line 1117
    .line 1118
    const-string v3, ", holder: "

    .line 1119
    .line 1120
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1121
    .line 1122
    .line 1123
    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1124
    .line 1125
    .line 1126
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1127
    .line 1128
    .line 1129
    move-result-object v2

    .line 1130
    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 1131
    .line 1132
    .line 1133
    throw v0

    .line 1134
    :cond_37
    :goto_1c
    invoke-virtual {v9}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 1135
    .line 1136
    .line 1137
    move-result-object v7

    .line 1138
    if-nez v7, :cond_39

    .line 1139
    .line 1140
    sget-object v7, LE/Y;->a:Ljava/util/WeakHashMap;

    .line 1141
    .line 1142
    invoke-virtual {v9}, Landroid/view/View;->isAttachedToWindow()Z

    .line 1143
    .line 1144
    .line 1145
    move-result v7

    .line 1146
    if-nez v7, :cond_38

    .line 1147
    .line 1148
    goto :goto_1d

    .line 1149
    :cond_38
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 1150
    .line 1151
    new-instance v2, Ljava/lang/StringBuilder;

    .line 1152
    .line 1153
    const-string v3, "Attempting to bind attached holder with no parent (AKA temp detached): "

    .line 1154
    .line 1155
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1156
    .line 1157
    .line 1158
    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1159
    .line 1160
    .line 1161
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1162
    .line 1163
    .line 1164
    move-result-object v2

    .line 1165
    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 1166
    .line 1167
    .line 1168
    throw v0

    .line 1169
    :cond_39
    :goto_1d
    invoke-virtual {v11}, Lh1/U;->d()Ljava/util/List;

    .line 1170
    .line 1171
    .line 1172
    invoke-virtual {v14, v11, v2}, Lh1/y;->b(Lh1/U;I)V

    .line 1173
    .line 1174
    .line 1175
    if-eqz v15, :cond_3c

    .line 1176
    .line 1177
    iget-object v2, v11, Lh1/U;->j:Ljava/util/ArrayList;

    .line 1178
    .line 1179
    if-eqz v2, :cond_3a

    .line 1180
    .line 1181
    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 1182
    .line 1183
    .line 1184
    :cond_3a
    iget v2, v11, Lh1/U;->i:I

    .line 1185
    .line 1186
    and-int/lit16 v2, v2, -0x401

    .line 1187
    .line 1188
    iput v2, v11, Lh1/U;->i:I

    .line 1189
    .line 1190
    invoke-virtual {v9}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 1191
    .line 1192
    .line 1193
    move-result-object v2

    .line 1194
    instance-of v7, v2, Lh1/G;

    .line 1195
    .line 1196
    if-eqz v7, :cond_3b

    .line 1197
    .line 1198
    check-cast v2, Lh1/G;

    .line 1199
    .line 1200
    iput-boolean v3, v2, Lh1/G;->c:Z

    .line 1201
    .line 1202
    :cond_3b
    sget v2, LA/i;->a:I

    .line 1203
    .line 1204
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 1205
    .line 1206
    .line 1207
    :cond_3c
    if-eqz v10, :cond_3d

    .line 1208
    .line 1209
    invoke-static {v4, v9}, Landroidx/recyclerview/widget/RecyclerView;->e(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;)V

    .line 1210
    .line 1211
    .line 1212
    :cond_3d
    invoke-virtual {v4}, Landroidx/recyclerview/widget/RecyclerView;->getNanoTime()J

    .line 1213
    .line 1214
    .line 1215
    move-result-wide v7

    .line 1216
    iget-object v2, v1, Lh1/L;->g:Lh1/K;

    .line 1217
    .line 1218
    iget v10, v11, Lh1/U;->e:I

    .line 1219
    .line 1220
    sub-long/2addr v7, v12

    .line 1221
    invoke-virtual {v2, v10}, Lh1/K;->a(I)Lh1/J;

    .line 1222
    .line 1223
    .line 1224
    move-result-object v2

    .line 1225
    iget-wide v12, v2, Lh1/J;->d:J

    .line 1226
    .line 1227
    cmp-long v10, v12, v16

    .line 1228
    .line 1229
    if-nez v10, :cond_3e

    .line 1230
    .line 1231
    goto :goto_1e

    .line 1232
    :cond_3e
    const-wide/16 v14, 0x4

    .line 1233
    .line 1234
    div-long/2addr v12, v14

    .line 1235
    const-wide/16 v16, 0x3

    .line 1236
    .line 1237
    mul-long v12, v12, v16

    .line 1238
    .line 1239
    div-long/2addr v7, v14

    .line 1240
    add-long/2addr v7, v12

    .line 1241
    :goto_1e
    iput-wide v7, v2, Lh1/J;->d:J

    .line 1242
    .line 1243
    iget-object v2, v4, Landroidx/recyclerview/widget/RecyclerView;->H:Landroid/view/accessibility/AccessibilityManager;

    .line 1244
    .line 1245
    if-eqz v2, :cond_3f

    .line 1246
    .line 1247
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    .line 1248
    .line 1249
    .line 1250
    move-result v2

    .line 1251
    if-eqz v2, :cond_3f

    .line 1252
    .line 1253
    const/4 v2, 0x1

    .line 1254
    goto :goto_1f

    .line 1255
    :cond_3f
    const/4 v2, 0x0

    .line 1256
    :goto_1f
    if-eqz v2, :cond_45

    .line 1257
    .line 1258
    sget-object v2, LE/Y;->a:Ljava/util/WeakHashMap;

    .line 1259
    .line 1260
    invoke-virtual {v9}, Landroid/view/View;->getImportantForAccessibility()I

    .line 1261
    .line 1262
    .line 1263
    move-result v2

    .line 1264
    if-nez v2, :cond_40

    .line 1265
    .line 1266
    invoke-virtual {v9, v3}, Landroid/view/View;->setImportantForAccessibility(I)V

    .line 1267
    .line 1268
    .line 1269
    :cond_40
    iget-object v2, v4, Landroidx/recyclerview/widget/RecyclerView;->s0:Lh1/W;

    .line 1270
    .line 1271
    if-nez v2, :cond_41

    .line 1272
    .line 1273
    goto :goto_21

    .line 1274
    :cond_41
    iget-object v2, v2, Lh1/W;->e:Lh1/V;

    .line 1275
    .line 1276
    instance-of v7, v2, Lh1/V;

    .line 1277
    .line 1278
    if-eqz v7, :cond_44

    .line 1279
    .line 1280
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1281
    .line 1282
    .line 1283
    invoke-static {v9}, LE/Y;->c(Landroid/view/View;)Landroid/view/View$AccessibilityDelegate;

    .line 1284
    .line 1285
    .line 1286
    move-result-object v7

    .line 1287
    if-nez v7, :cond_42

    .line 1288
    .line 1289
    const/4 v7, 0x0

    .line 1290
    goto :goto_20

    .line 1291
    :cond_42
    instance-of v8, v7, LE/a;

    .line 1292
    .line 1293
    if-eqz v8, :cond_43

    .line 1294
    .line 1295
    check-cast v7, LE/a;

    .line 1296
    .line 1297
    iget-object v7, v7, LE/a;->a:LE/b;

    .line 1298
    .line 1299
    goto :goto_20

    .line 1300
    :cond_43
    new-instance v8, LE/b;

    .line 1301
    .line 1302
    invoke-direct {v8, v7}, LE/b;-><init>(Landroid/view/View$AccessibilityDelegate;)V

    .line 1303
    .line 1304
    .line 1305
    move-object v7, v8

    .line 1306
    :goto_20
    if-eqz v7, :cond_44

    .line 1307
    .line 1308
    if-eq v7, v2, :cond_44

    .line 1309
    .line 1310
    iget-object v8, v2, Lh1/V;->e:Ljava/util/WeakHashMap;

    .line 1311
    .line 1312
    invoke-virtual {v8, v9, v7}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1313
    .line 1314
    .line 1315
    :cond_44
    invoke-static {v9, v2}, LE/Y;->h(Landroid/view/View;LE/b;)V

    .line 1316
    .line 1317
    .line 1318
    :cond_45
    :goto_21
    iget-boolean v2, v5, Lh1/P;->f:Z

    .line 1319
    .line 1320
    if-eqz v2, :cond_46

    .line 1321
    .line 1322
    iput v0, v11, Lh1/U;->f:I

    .line 1323
    .line 1324
    :cond_46
    const/4 v8, 0x1

    .line 1325
    :cond_47
    :goto_22
    invoke-virtual {v9}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 1326
    .line 1327
    .line 1328
    move-result-object v0

    .line 1329
    if-nez v0, :cond_48

    .line 1330
    .line 1331
    invoke-virtual {v4}, Landroidx/recyclerview/widget/RecyclerView;->generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 1332
    .line 1333
    .line 1334
    move-result-object v0

    .line 1335
    check-cast v0, Lh1/G;

    .line 1336
    .line 1337
    invoke-virtual {v9, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1338
    .line 1339
    .line 1340
    goto :goto_23

    .line 1341
    :cond_48
    invoke-virtual {v4, v0}, Landroidx/recyclerview/widget/RecyclerView;->checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z

    .line 1342
    .line 1343
    .line 1344
    move-result v2

    .line 1345
    if-nez v2, :cond_49

    .line 1346
    .line 1347
    invoke-virtual {v4, v0}, Landroidx/recyclerview/widget/RecyclerView;->generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;

    .line 1348
    .line 1349
    .line 1350
    move-result-object v0

    .line 1351
    check-cast v0, Lh1/G;

    .line 1352
    .line 1353
    invoke-virtual {v9, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1354
    .line 1355
    .line 1356
    goto :goto_23

    .line 1357
    :cond_49
    check-cast v0, Lh1/G;

    .line 1358
    .line 1359
    :goto_23
    iput-object v11, v0, Lh1/G;->a:Lh1/U;

    .line 1360
    .line 1361
    if-eqz v6, :cond_4a

    .line 1362
    .line 1363
    if-eqz v8, :cond_4a

    .line 1364
    .line 1365
    goto :goto_24

    .line 1366
    :cond_4a
    const/4 v3, 0x0

    .line 1367
    :goto_24
    iput-boolean v3, v0, Lh1/G;->d:Z

    .line 1368
    .line 1369
    return-object v11

    .line 1370
    :cond_4b
    new-instance v2, Ljava/lang/IndexOutOfBoundsException;

    .line 1371
    .line 1372
    new-instance v3, Ljava/lang/StringBuilder;

    .line 1373
    .line 1374
    const-string v5, "Invalid item position "

    .line 1375
    .line 1376
    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1377
    .line 1378
    .line 1379
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1380
    .line 1381
    .line 1382
    const-string v5, "("

    .line 1383
    .line 1384
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1385
    .line 1386
    .line 1387
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1388
    .line 1389
    .line 1390
    const-string v0, "). Item count:"

    .line 1391
    .line 1392
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1393
    .line 1394
    .line 1395
    iget-object v0, v4, Landroidx/recyclerview/widget/RecyclerView;->l0:Lh1/P;

    .line 1396
    .line 1397
    invoke-virtual {v0}, Lh1/P;->b()I

    .line 1398
    .line 1399
    .line 1400
    move-result v0

    .line 1401
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1402
    .line 1403
    .line 1404
    invoke-virtual {v4}, Landroidx/recyclerview/widget/RecyclerView;->y()Ljava/lang/String;

    .line 1405
    .line 1406
    .line 1407
    move-result-object v0

    .line 1408
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1409
    .line 1410
    .line 1411
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1412
    .line 1413
    .line 1414
    move-result-object v0

    .line 1415
    invoke-direct {v2, v0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    .line 1416
    .line 1417
    .line 1418
    throw v2
.end method

.method public final l(Lh1/U;)V
    .locals 1

    .line 1
    iget-boolean v0, p1, Lh1/U;->n:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object v0, p0, Lh1/L;->b:Ljava/util/ArrayList;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    goto :goto_0

    .line 11
    :cond_0
    iget-object v0, p0, Lh1/L;->a:Ljava/util/ArrayList;

    .line 12
    .line 13
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    :goto_0
    const/4 v0, 0x0

    .line 17
    iput-object v0, p1, Lh1/U;->m:Lh1/L;

    .line 18
    .line 19
    const/4 v0, 0x0

    .line 20
    iput-boolean v0, p1, Lh1/U;->n:Z

    .line 21
    .line 22
    iget v0, p1, Lh1/U;->i:I

    .line 23
    .line 24
    and-int/lit8 v0, v0, -0x21

    .line 25
    .line 26
    iput v0, p1, Lh1/U;->i:I

    .line 27
    .line 28
    return-void
.end method

.method public final m()V
    .locals 4

    .line 1
    iget-object v0, p0, Lh1/L;->h:Landroidx/recyclerview/widget/RecyclerView;

    .line 2
    .line 3
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->t:Lh1/F;

    .line 4
    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    iget v0, v0, Lh1/F;->i:I

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    const/4 v0, 0x0

    .line 11
    :goto_0
    iget v1, p0, Lh1/L;->e:I

    .line 12
    .line 13
    add-int/2addr v1, v0

    .line 14
    iput v1, p0, Lh1/L;->f:I

    .line 15
    .line 16
    iget-object v0, p0, Lh1/L;->c:Ljava/util/ArrayList;

    .line 17
    .line 18
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 19
    .line 20
    .line 21
    move-result v1

    .line 22
    add-int/lit8 v1, v1, -0x1

    .line 23
    .line 24
    :goto_1
    if-ltz v1, :cond_1

    .line 25
    .line 26
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 27
    .line 28
    .line 29
    move-result v2

    .line 30
    iget v3, p0, Lh1/L;->f:I

    .line 31
    .line 32
    if-le v2, v3, :cond_1

    .line 33
    .line 34
    invoke-virtual {p0, v1}, Lh1/L;->g(I)V

    .line 35
    .line 36
    .line 37
    add-int/lit8 v1, v1, -0x1

    .line 38
    .line 39
    goto :goto_1

    .line 40
    :cond_1
    return-void
.end method
