.class public final LD2/z;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LD2/H;


# instance fields
.field public final g:LD2/j;

.field public final h:LD2/h;

.field public i:LD2/C;

.field public j:I

.field public k:Z

.field public l:J


# direct methods
.method public constructor <init>(LD2/j;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, LD2/z;->g:LD2/j;

    .line 5
    .line 6
    invoke-interface {p1}, LD2/j;->o()LD2/h;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    iput-object p1, p0, LD2/z;->h:LD2/h;

    .line 11
    .line 12
    iget-object p1, p1, LD2/h;->g:LD2/C;

    .line 13
    .line 14
    iput-object p1, p0, LD2/z;->i:LD2/C;

    .line 15
    .line 16
    if-eqz p1, :cond_0

    .line 17
    .line 18
    iget p1, p1, LD2/C;->b:I

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_0
    const/4 p1, -0x1

    .line 22
    :goto_0
    iput p1, p0, LD2/z;->j:I

    .line 23
    .line 24
    return-void
.end method


# virtual methods
.method public final b()LD2/J;
    .locals 1

    .line 1
    iget-object v0, p0, LD2/z;->g:LD2/j;

    .line 2
    .line 3
    invoke-interface {v0}, LD2/H;->b()LD2/J;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    return-object v0
.end method

.method public final close()V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, LD2/z;->k:Z

    .line 3
    .line 4
    return-void
.end method

.method public final g(LD2/h;J)J
    .locals 8

    .line 1
    const-string v0, "sink"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    const-wide/16 v0, 0x0

    .line 7
    .line 8
    cmp-long v2, p2, v0

    .line 9
    .line 10
    if-ltz v2, :cond_6

    .line 11
    .line 12
    iget-boolean v3, p0, LD2/z;->k:Z

    .line 13
    .line 14
    if-nez v3, :cond_5

    .line 15
    .line 16
    iget-object v3, p0, LD2/z;->i:LD2/C;

    .line 17
    .line 18
    iget-object v4, p0, LD2/z;->h:LD2/h;

    .line 19
    .line 20
    if-eqz v3, :cond_1

    .line 21
    .line 22
    iget-object v5, v4, LD2/h;->g:LD2/C;

    .line 23
    .line 24
    if-ne v3, v5, :cond_0

    .line 25
    .line 26
    iget v3, p0, LD2/z;->j:I

    .line 27
    .line 28
    invoke-static {v5}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 29
    .line 30
    .line 31
    iget v5, v5, LD2/C;->b:I

    .line 32
    .line 33
    if-ne v3, v5, :cond_0

    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 37
    .line 38
    const-string p2, "Peek source is invalid because upstream source was used"

    .line 39
    .line 40
    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    throw p1

    .line 44
    :cond_1
    :goto_0
    if-nez v2, :cond_2

    .line 45
    .line 46
    return-wide v0

    .line 47
    :cond_2
    iget-wide v0, p0, LD2/z;->l:J

    .line 48
    .line 49
    const-wide/16 v2, 0x1

    .line 50
    .line 51
    add-long/2addr v0, v2

    .line 52
    iget-object v2, p0, LD2/z;->g:LD2/j;

    .line 53
    .line 54
    invoke-interface {v2, v0, v1}, LD2/j;->e(J)Z

    .line 55
    .line 56
    .line 57
    move-result v0

    .line 58
    if-nez v0, :cond_3

    .line 59
    .line 60
    const-wide/16 p1, -0x1

    .line 61
    .line 62
    return-wide p1

    .line 63
    :cond_3
    iget-object v0, p0, LD2/z;->i:LD2/C;

    .line 64
    .line 65
    if-nez v0, :cond_4

    .line 66
    .line 67
    iget-object v0, v4, LD2/h;->g:LD2/C;

    .line 68
    .line 69
    if-eqz v0, :cond_4

    .line 70
    .line 71
    iput-object v0, p0, LD2/z;->i:LD2/C;

    .line 72
    .line 73
    iget v0, v0, LD2/C;->b:I

    .line 74
    .line 75
    iput v0, p0, LD2/z;->j:I

    .line 76
    .line 77
    :cond_4
    iget-wide v0, v4, LD2/h;->h:J

    .line 78
    .line 79
    iget-wide v2, p0, LD2/z;->l:J

    .line 80
    .line 81
    sub-long/2addr v0, v2

    .line 82
    invoke-static {p2, p3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    .line 83
    .line 84
    .line 85
    move-result-wide p2

    .line 86
    iget-object v2, p0, LD2/z;->h:LD2/h;

    .line 87
    .line 88
    iget-wide v4, p0, LD2/z;->l:J

    .line 89
    .line 90
    move-object v3, p1

    .line 91
    move-wide v6, p2

    .line 92
    invoke-virtual/range {v2 .. v7}, LD2/h;->c(LD2/h;JJ)V

    .line 93
    .line 94
    .line 95
    iget-wide v0, p0, LD2/z;->l:J

    .line 96
    .line 97
    add-long/2addr v0, p2

    .line 98
    iput-wide v0, p0, LD2/z;->l:J

    .line 99
    .line 100
    return-wide p2

    .line 101
    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 102
    .line 103
    const-string p2, "closed"

    .line 104
    .line 105
    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 106
    .line 107
    .line 108
    throw p1

    .line 109
    :cond_6
    const-string p1, "byteCount < 0: "

    .line 110
    .line 111
    invoke-static {p1, p2, p3}, LE/h;->m(Ljava/lang/String;J)Ljava/lang/String;

    .line 112
    .line 113
    .line 114
    move-result-object p1

    .line 115
    new-instance p2, Ljava/lang/IllegalArgumentException;

    .line 116
    .line 117
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object p1

    .line 121
    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 122
    .line 123
    .line 124
    throw p2
.end method
