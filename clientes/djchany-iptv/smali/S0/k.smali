.class public final synthetic LS0/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LY/c;
.implements LY/h;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:J

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(LS0/l;JI)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LS0/k;->i:Ljava/lang/Object;

    iput-wide p2, p0, LS0/k;->h:J

    iput p4, p0, LS0/k;->g:I

    return-void
.end method

.method public synthetic constructor <init>(Le0/a;IJJ)V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LS0/k;->i:Ljava/lang/Object;

    iput p2, p0, LS0/k;->g:I

    iput-wide p3, p0, LS0/k;->h:J

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;)V
    .locals 11

    .line 1
    check-cast p1, LS0/a;

    .line 2
    .line 3
    iget-object v0, p0, LS0/k;->i:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v0, LS0/l;

    .line 6
    .line 7
    iget-object v1, v0, LS0/l;->h:LV/o;

    .line 8
    .line 9
    invoke-static {v1}, LY/l;->j(Ljava/lang/Object;)V

    .line 10
    .line 11
    .line 12
    iget-object v1, p1, LS0/a;->a:LG1/G;

    .line 13
    .line 14
    iget-wide v2, p1, LS0/a;->c:J

    .line 15
    .line 16
    new-instance v4, LE/j;

    .line 17
    .line 18
    const/4 v5, 0x6

    .line 19
    invoke-direct {v4, v5}, LE/j;-><init>(I)V

    .line 20
    .line 21
    .line 22
    new-instance v5, Ljava/util/ArrayList;

    .line 23
    .line 24
    invoke-interface {v1}, Ljava/util/Collection;->size()I

    .line 25
    .line 26
    .line 27
    move-result v6

    .line 28
    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 29
    .line 30
    .line 31
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 36
    .line 37
    .line 38
    move-result v6

    .line 39
    if-eqz v6, :cond_0

    .line 40
    .line 41
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    move-result-object v6

    .line 45
    invoke-virtual {v4, v6}, LE/j;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object v6

    .line 49
    check-cast v6, Landroid/os/Bundle;

    .line 50
    .line 51
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 52
    .line 53
    .line 54
    goto :goto_0

    .line 55
    :cond_0
    new-instance v1, Landroid/os/Bundle;

    .line 56
    .line 57
    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 58
    .line 59
    .line 60
    const-string v4, "c"

    .line 61
    .line 62
    invoke-virtual {v1, v4, v5}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 63
    .line 64
    .line 65
    const-string v4, "d"

    .line 66
    .line 67
    invoke-virtual {v1, v4, v2, v3}, Landroid/os/BaseBundle;->putLong(Ljava/lang/String;J)V

    .line 68
    .line 69
    .line 70
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    .line 71
    .line 72
    .line 73
    move-result-object v2

    .line 74
    invoke-virtual {v2, v1}, Landroid/os/Parcel;->writeBundle(Landroid/os/Bundle;)V

    .line 75
    .line 76
    .line 77
    invoke-virtual {v2}, Landroid/os/Parcel;->marshall()[B

    .line 78
    .line 79
    .line 80
    move-result-object v1

    .line 81
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 82
    .line 83
    .line 84
    iget-object v2, v0, LS0/l;->c:LY/q;

    .line 85
    .line 86
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 87
    .line 88
    .line 89
    array-length v3, v1

    .line 90
    invoke-virtual {v2, v1, v3}, LY/q;->E([BI)V

    .line 91
    .line 92
    .line 93
    iget-object v3, v0, LS0/l;->a:Lv0/F;

    .line 94
    .line 95
    array-length v4, v1

    .line 96
    invoke-interface {v3, v4, v2}, Lv0/F;->a(ILY/q;)V

    .line 97
    .line 98
    .line 99
    iget-wide v2, p0, LS0/k;->h:J

    .line 100
    .line 101
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    .line 102
    .line 103
    .line 104
    .line 105
    .line 106
    const-wide v6, 0x7fffffffffffffffL

    .line 107
    .line 108
    .line 109
    .line 110
    .line 111
    iget-wide v8, p1, LS0/a;->b:J

    .line 112
    .line 113
    cmp-long p1, v8, v4

    .line 114
    .line 115
    if-nez p1, :cond_2

    .line 116
    .line 117
    iget-object p1, v0, LS0/l;->h:LV/o;

    .line 118
    .line 119
    iget-wide v4, p1, LV/o;->s:J

    .line 120
    .line 121
    cmp-long p1, v4, v6

    .line 122
    .line 123
    if-nez p1, :cond_1

    .line 124
    .line 125
    const/4 p1, 0x1

    .line 126
    goto :goto_1

    .line 127
    :cond_1
    const/4 p1, 0x0

    .line 128
    :goto_1
    invoke-static {p1}, LY/l;->i(Z)V

    .line 129
    .line 130
    .line 131
    :goto_2
    move-wide v5, v2

    .line 132
    goto :goto_3

    .line 133
    :cond_2
    iget-object p1, v0, LS0/l;->h:LV/o;

    .line 134
    .line 135
    iget-wide v4, p1, LV/o;->s:J

    .line 136
    .line 137
    cmp-long p1, v4, v6

    .line 138
    .line 139
    if-nez p1, :cond_3

    .line 140
    .line 141
    add-long/2addr v2, v8

    .line 142
    goto :goto_2

    .line 143
    :cond_3
    add-long v2, v8, v4

    .line 144
    .line 145
    goto :goto_2

    .line 146
    :goto_3
    array-length v8, v1

    .line 147
    iget-object v4, v0, LS0/l;->a:Lv0/F;

    .line 148
    .line 149
    iget v7, p0, LS0/k;->g:I

    .line 150
    .line 151
    const/4 v9, 0x0

    .line 152
    const/4 v10, 0x0

    .line 153
    invoke-interface/range {v4 .. v10}, Lv0/F;->e(JIIILv0/E;)V

    .line 154
    .line 155
    .line 156
    return-void
.end method

.method public b(Ljava/lang/Object;)V
    .locals 10

    .line 1
    check-cast p1, Le0/j;

    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, LS0/k;->i:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v0, Le0/a;

    .line 9
    .line 10
    iget-object v1, v0, Le0/a;->d:Ln0/A;

    .line 11
    .line 12
    if-eqz v1, :cond_2

    .line 13
    .line 14
    iget-object v0, v0, Le0/a;->b:LV/T;

    .line 15
    .line 16
    iget-object v2, p1, Le0/j;->b:Le0/g;

    .line 17
    .line 18
    invoke-virtual {v2, v0, v1}, Le0/g;->d(LV/T;Ln0/A;)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    iget-object v1, p1, Le0/j;->h:Ljava/util/HashMap;

    .line 23
    .line 24
    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    check-cast v2, Ljava/lang/Long;

    .line 29
    .line 30
    iget-object p1, p1, Le0/j;->g:Ljava/util/HashMap;

    .line 31
    .line 32
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v3

    .line 36
    check-cast v3, Ljava/lang/Long;

    .line 37
    .line 38
    const-wide/16 v4, 0x0

    .line 39
    .line 40
    if-nez v2, :cond_0

    .line 41
    .line 42
    move-wide v6, v4

    .line 43
    goto :goto_0

    .line 44
    :cond_0
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    .line 45
    .line 46
    .line 47
    move-result-wide v6

    .line 48
    :goto_0
    iget-wide v8, p0, LS0/k;->h:J

    .line 49
    .line 50
    add-long/2addr v6, v8

    .line 51
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 52
    .line 53
    .line 54
    move-result-object v2

    .line 55
    invoke-virtual {v1, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    .line 57
    .line 58
    if-nez v3, :cond_1

    .line 59
    .line 60
    goto :goto_1

    .line 61
    :cond_1
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    .line 62
    .line 63
    .line 64
    move-result-wide v4

    .line 65
    :goto_1
    iget v1, p0, LS0/k;->g:I

    .line 66
    .line 67
    int-to-long v1, v1

    .line 68
    add-long/2addr v4, v1

    .line 69
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 70
    .line 71
    .line 72
    move-result-object v1

    .line 73
    invoke-virtual {p1, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    :cond_2
    return-void
.end method
