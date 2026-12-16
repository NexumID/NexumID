.class public final Lq0/l;
.super Lq0/n;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Comparable;


# instance fields
.field public final k:I

.field public final l:Z

.field public final m:Z

.field public final n:Z

.field public final o:I

.field public final p:I

.field public final q:I

.field public final r:I

.field public final s:Z


# direct methods
.method public constructor <init>(ILV/U;ILq0/j;ILjava/lang/String;)V
    .locals 4

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lq0/n;-><init>(ILV/U;I)V

    .line 2
    .line 3
    .line 4
    const/4 p1, 0x0

    .line 5
    invoke-static {p5, p1}, LE/h;->h(IZ)Z

    .line 6
    .line 7
    .line 8
    move-result p2

    .line 9
    iput-boolean p2, p0, Lq0/l;->l:Z

    .line 10
    .line 11
    iget-object p2, p0, Lq0/n;->j:LV/o;

    .line 12
    .line 13
    iget p2, p2, LV/o;->e:I

    .line 14
    .line 15
    iget p3, p4, LV/Y;->p:I

    .line 16
    .line 17
    not-int p3, p3

    .line 18
    and-int/2addr p2, p3

    .line 19
    and-int/lit8 p3, p2, 0x1

    .line 20
    .line 21
    const/4 v0, 0x1

    .line 22
    if-eqz p3, :cond_0

    .line 23
    .line 24
    const/4 p3, 0x1

    .line 25
    goto :goto_0

    .line 26
    :cond_0
    const/4 p3, 0x0

    .line 27
    :goto_0
    iput-boolean p3, p0, Lq0/l;->m:Z

    .line 28
    .line 29
    and-int/lit8 p2, p2, 0x2

    .line 30
    .line 31
    if-eqz p2, :cond_1

    .line 32
    .line 33
    const/4 p2, 0x1

    .line 34
    goto :goto_1

    .line 35
    :cond_1
    const/4 p2, 0x0

    .line 36
    :goto_1
    iput-boolean p2, p0, Lq0/l;->n:Z

    .line 37
    .line 38
    iget-object p2, p4, LV/Y;->n:LG1/Y;

    .line 39
    .line 40
    invoke-virtual {p2}, Ljava/util/AbstractCollection;->isEmpty()Z

    .line 41
    .line 42
    .line 43
    move-result p3

    .line 44
    if-eqz p3, :cond_2

    .line 45
    .line 46
    const-string p3, ""

    .line 47
    .line 48
    invoke-static {p3}, LG1/G;->o(Ljava/lang/Object;)LG1/Y;

    .line 49
    .line 50
    .line 51
    move-result-object p3

    .line 52
    goto :goto_2

    .line 53
    :cond_2
    move-object p3, p2

    .line 54
    :goto_2
    const/4 v1, 0x0

    .line 55
    :goto_3
    invoke-virtual {p3}, LG1/Y;->size()I

    .line 56
    .line 57
    .line 58
    move-result v2

    .line 59
    if-ge v1, v2, :cond_4

    .line 60
    .line 61
    iget-object v2, p0, Lq0/n;->j:LV/o;

    .line 62
    .line 63
    invoke-virtual {p3, v1}, LG1/Y;->get(I)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object v3

    .line 67
    check-cast v3, Ljava/lang/String;

    .line 68
    .line 69
    invoke-static {v2, v3, p1}, Lq0/p;->d(LV/o;Ljava/lang/String;Z)I

    .line 70
    .line 71
    .line 72
    move-result v2

    .line 73
    if-lez v2, :cond_3

    .line 74
    .line 75
    goto :goto_4

    .line 76
    :cond_3
    add-int/lit8 v1, v1, 0x1

    .line 77
    .line 78
    goto :goto_3

    .line 79
    :cond_4
    const v1, 0x7fffffff

    .line 80
    .line 81
    .line 82
    const/4 v2, 0x0

    .line 83
    :goto_4
    iput v1, p0, Lq0/l;->o:I

    .line 84
    .line 85
    iput v2, p0, Lq0/l;->p:I

    .line 86
    .line 87
    iget-object p3, p0, Lq0/n;->j:LV/o;

    .line 88
    .line 89
    iget p3, p3, LV/o;->f:I

    .line 90
    .line 91
    iget v1, p4, LV/Y;->o:I

    .line 92
    .line 93
    invoke-static {p3, v1}, Lq0/p;->b(II)I

    .line 94
    .line 95
    .line 96
    move-result p3

    .line 97
    iput p3, p0, Lq0/l;->q:I

    .line 98
    .line 99
    iget-object v1, p0, Lq0/n;->j:LV/o;

    .line 100
    .line 101
    iget v1, v1, LV/o;->f:I

    .line 102
    .line 103
    and-int/lit16 v1, v1, 0x440

    .line 104
    .line 105
    if-eqz v1, :cond_5

    .line 106
    .line 107
    const/4 v1, 0x1

    .line 108
    goto :goto_5

    .line 109
    :cond_5
    const/4 v1, 0x0

    .line 110
    :goto_5
    iput-boolean v1, p0, Lq0/l;->s:Z

    .line 111
    .line 112
    invoke-static {p6}, Lq0/p;->g(Ljava/lang/String;)Ljava/lang/String;

    .line 113
    .line 114
    .line 115
    move-result-object v1

    .line 116
    if-nez v1, :cond_6

    .line 117
    .line 118
    const/4 v1, 0x1

    .line 119
    goto :goto_6

    .line 120
    :cond_6
    const/4 v1, 0x0

    .line 121
    :goto_6
    iget-object v3, p0, Lq0/n;->j:LV/o;

    .line 122
    .line 123
    invoke-static {v3, p6, v1}, Lq0/p;->d(LV/o;Ljava/lang/String;Z)I

    .line 124
    .line 125
    .line 126
    move-result p6

    .line 127
    iput p6, p0, Lq0/l;->r:I

    .line 128
    .line 129
    if-gtz v2, :cond_9

    .line 130
    .line 131
    invoke-virtual {p2}, Ljava/util/AbstractCollection;->isEmpty()Z

    .line 132
    .line 133
    .line 134
    move-result p2

    .line 135
    if-eqz p2, :cond_7

    .line 136
    .line 137
    if-gtz p3, :cond_9

    .line 138
    .line 139
    :cond_7
    iget-boolean p2, p0, Lq0/l;->m:Z

    .line 140
    .line 141
    if-nez p2, :cond_9

    .line 142
    .line 143
    iget-boolean p2, p0, Lq0/l;->n:Z

    .line 144
    .line 145
    if-eqz p2, :cond_8

    .line 146
    .line 147
    if-lez p6, :cond_8

    .line 148
    .line 149
    goto :goto_7

    .line 150
    :cond_8
    const/4 p2, 0x0

    .line 151
    goto :goto_8

    .line 152
    :cond_9
    :goto_7
    const/4 p2, 0x1

    .line 153
    :goto_8
    iget-boolean p3, p4, Lq0/j;->x:Z

    .line 154
    .line 155
    invoke-static {p5, p3}, LE/h;->h(IZ)Z

    .line 156
    .line 157
    .line 158
    move-result p3

    .line 159
    if-eqz p3, :cond_a

    .line 160
    .line 161
    if-eqz p2, :cond_a

    .line 162
    .line 163
    const/4 p1, 0x1

    .line 164
    :cond_a
    iput p1, p0, Lq0/l;->k:I

    .line 165
    .line 166
    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    .line 1
    iget v0, p0, Lq0/l;->k:I

    .line 2
    .line 3
    return v0
.end method

.method public final bridge synthetic b(Lq0/n;)Z
    .locals 0

    .line 1
    check-cast p1, Lq0/l;

    .line 2
    .line 3
    const/4 p1, 0x0

    .line 4
    return p1
.end method

.method public final c(Lq0/l;)I
    .locals 7

    .line 1
    sget-object v0, LG1/y;->a:LG1/w;

    .line 2
    .line 3
    iget-boolean v1, p1, Lq0/l;->l:Z

    .line 4
    .line 5
    iget-boolean v2, p0, Lq0/l;->l:Z

    .line 6
    .line 7
    invoke-virtual {v0, v2, v1}, LG1/w;->c(ZZ)LG1/y;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    iget v1, p0, Lq0/l;->o:I

    .line 12
    .line 13
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    iget v2, p1, Lq0/l;->o:I

    .line 18
    .line 19
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 20
    .line 21
    .line 22
    move-result-object v2

    .line 23
    sget-object v3, LG1/W;->g:LG1/W;

    .line 24
    .line 25
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 26
    .line 27
    .line 28
    sget-object v4, LG1/f0;->g:LG1/f0;

    .line 29
    .line 30
    invoke-virtual {v0, v1, v2, v4}, LG1/y;->b(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/Comparator;)LG1/y;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    iget v1, p0, Lq0/l;->p:I

    .line 35
    .line 36
    iget v2, p1, Lq0/l;->p:I

    .line 37
    .line 38
    invoke-virtual {v0, v1, v2}, LG1/y;->a(II)LG1/y;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    iget v2, p0, Lq0/l;->q:I

    .line 43
    .line 44
    iget v5, p1, Lq0/l;->q:I

    .line 45
    .line 46
    invoke-virtual {v0, v2, v5}, LG1/y;->a(II)LG1/y;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    iget-boolean v5, p0, Lq0/l;->m:Z

    .line 51
    .line 52
    iget-boolean v6, p1, Lq0/l;->m:Z

    .line 53
    .line 54
    invoke-virtual {v0, v5, v6}, LG1/y;->c(ZZ)LG1/y;

    .line 55
    .line 56
    .line 57
    move-result-object v0

    .line 58
    iget-boolean v5, p0, Lq0/l;->n:Z

    .line 59
    .line 60
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 61
    .line 62
    .line 63
    move-result-object v5

    .line 64
    iget-boolean v6, p1, Lq0/l;->n:Z

    .line 65
    .line 66
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 67
    .line 68
    .line 69
    move-result-object v6

    .line 70
    if-nez v1, :cond_0

    .line 71
    .line 72
    goto :goto_0

    .line 73
    :cond_0
    move-object v3, v4

    .line 74
    :goto_0
    invoke-virtual {v0, v5, v6, v3}, LG1/y;->b(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/Comparator;)LG1/y;

    .line 75
    .line 76
    .line 77
    move-result-object v0

    .line 78
    iget v1, p0, Lq0/l;->r:I

    .line 79
    .line 80
    iget v3, p1, Lq0/l;->r:I

    .line 81
    .line 82
    invoke-virtual {v0, v1, v3}, LG1/y;->a(II)LG1/y;

    .line 83
    .line 84
    .line 85
    move-result-object v0

    .line 86
    if-nez v2, :cond_1

    .line 87
    .line 88
    iget-boolean v1, p0, Lq0/l;->s:Z

    .line 89
    .line 90
    iget-boolean p1, p1, Lq0/l;->s:Z

    .line 91
    .line 92
    invoke-virtual {v0, v1, p1}, LG1/y;->d(ZZ)LG1/y;

    .line 93
    .line 94
    .line 95
    move-result-object v0

    .line 96
    :cond_1
    invoke-virtual {v0}, LG1/y;->e()I

    .line 97
    .line 98
    .line 99
    move-result p1

    .line 100
    return p1
.end method

.method public final bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 1
    check-cast p1, Lq0/l;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lq0/l;->c(Lq0/l;)I

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    return p1
.end method
