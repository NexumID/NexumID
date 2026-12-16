.class public final LD0/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/o;
.implements Lv0/p;


# instance fields
.field public final synthetic g:I

.field public h:J

.field public i:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x3

    iput v0, p0, LD0/c;->g:I

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 10
    iput-wide v0, p0, LD0/c;->h:J

    return-void
.end method

.method public synthetic constructor <init>(IJLjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, LD0/c;->g:I

    iput-wide p2, p0, LD0/c;->h:J

    iput-object p4, p0, LD0/c;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(LD2/B;)V
    .locals 2

    const/4 v0, 0x4

    iput v0, p0, LD0/c;->g:I

    const-string v0, "source"

    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LD0/c;->i:Ljava/lang/Object;

    const-wide/32 v0, 0x40000

    .line 3
    iput-wide v0, p0, LD0/c;->h:J

    return-void
.end method

.method public constructor <init>(Lv0/k;J)V
    .locals 2

    const/4 v0, 0x1

    iput v0, p0, LD0/c;->g:I

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    iput-object p1, p0, LD0/c;->i:Ljava/lang/Object;

    .line 6
    iget-wide v0, p1, Lv0/k;->j:J

    cmp-long p1, v0, p2

    if-ltz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 7
    :goto_0
    invoke-static {p1}, LY/l;->d(Z)V

    .line 8
    iput-wide p2, p0, LD0/c;->h:J

    return-void
.end method


# virtual methods
.method public a()V
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    iget-object v1, p0, LD0/c;->i:Ljava/lang/Object;

    .line 3
    .line 4
    check-cast v1, Lv0/k;

    .line 5
    .line 6
    iput v0, v1, Lv0/k;->l:I

    .line 7
    .line 8
    return-void
.end method

.method public b(I)V
    .locals 1

    .line 1
    iget-object v0, p0, LD0/c;->i:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lv0/k;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Lv0/k;->b(I)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public c([BIIZ)Z
    .locals 1

    .line 1
    const/4 p2, 0x0

    .line 2
    iget-object v0, p0, LD0/c;->i:Ljava/lang/Object;

    .line 3
    .line 4
    check-cast v0, Lv0/k;

    .line 5
    .line 6
    invoke-virtual {v0, p1, p2, p3, p4}, Lv0/k;->c([BIIZ)Z

    .line 7
    .line 8
    .line 9
    move-result p1

    .line 10
    return p1
.end method

.method public e()J
    .locals 4

    .line 1
    iget-object v0, p0, LD0/c;->i:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lv0/k;

    .line 4
    .line 5
    iget-wide v0, v0, Lv0/k;->i:J

    .line 6
    .line 7
    iget-wide v2, p0, LD0/c;->h:J

    .line 8
    .line 9
    sub-long/2addr v0, v2

    .line 10
    return-wide v0
.end method

.method public g([BIIZ)Z
    .locals 1

    .line 1
    iget-object v0, p0, LD0/c;->i:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lv0/k;

    .line 4
    .line 5
    invoke-virtual {v0, p1, p2, p3, p4}, Lv0/k;->g([BIIZ)Z

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    return p1
.end method

.method public h()J
    .locals 4

    .line 1
    iget-object v0, p0, LD0/c;->i:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lv0/k;

    .line 4
    .line 5
    invoke-virtual {v0}, Lv0/k;->h()J

    .line 6
    .line 7
    .line 8
    move-result-wide v0

    .line 9
    iget-wide v2, p0, LD0/c;->h:J

    .line 10
    .line 11
    sub-long/2addr v0, v2

    .line 12
    return-wide v0
.end method

.method public k([BII)V
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    iget-object v1, p0, LD0/c;->i:Ljava/lang/Object;

    .line 3
    .line 4
    check-cast v1, Lv0/k;

    .line 5
    .line 6
    invoke-virtual {v1, p1, p2, p3, v0}, Lv0/k;->g([BIIZ)Z

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public l(I)V
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    iget-object v1, p0, LD0/c;->i:Ljava/lang/Object;

    .line 3
    .line 4
    check-cast v1, Lv0/k;

    .line 5
    .line 6
    invoke-virtual {v1, p1, v0}, Lv0/k;->o(IZ)Z

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public m([BII)I
    .locals 1

    .line 1
    iget-object v0, p0, LD0/c;->i:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lv0/k;

    .line 4
    .line 5
    invoke-virtual {v0, p1, p2, p3}, Lv0/k;->m([BII)I

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    return p1
.end method

.method public n()J
    .locals 4

    .line 1
    iget-object v0, p0, LD0/c;->i:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lv0/k;

    .line 4
    .line 5
    iget-wide v0, v0, Lv0/k;->j:J

    .line 6
    .line 7
    iget-wide v2, p0, LD0/c;->h:J

    .line 8
    .line 9
    sub-long/2addr v0, v2

    .line 10
    return-wide v0
.end method

.method public o()V
    .locals 1

    .line 1
    iget-object v0, p0, LD0/c;->i:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lv0/p;

    .line 4
    .line 5
    invoke-interface {v0}, Lv0/p;->o()V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public p(I)V
    .locals 4

    .line 1
    const/16 v0, 0x40

    .line 2
    .line 3
    if-lt p1, v0, :cond_0

    .line 4
    .line 5
    iget-object v1, p0, LD0/c;->i:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, LD0/c;

    .line 8
    .line 9
    if-eqz v1, :cond_1

    .line 10
    .line 11
    sub-int/2addr p1, v0

    .line 12
    invoke-virtual {v1, p1}, LD0/c;->p(I)V

    .line 13
    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    iget-wide v0, p0, LD0/c;->h:J

    .line 17
    .line 18
    const-wide/16 v2, 0x1

    .line 19
    .line 20
    shl-long/2addr v2, p1

    .line 21
    not-long v2, v2

    .line 22
    and-long/2addr v0, v2

    .line 23
    iput-wide v0, p0, LD0/c;->h:J

    .line 24
    .line 25
    :cond_1
    :goto_0
    return-void
.end method

.method public q(I)I
    .locals 6

    .line 1
    iget-object v0, p0, LD0/c;->i:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, LD0/c;

    .line 4
    .line 5
    const/16 v1, 0x40

    .line 6
    .line 7
    const-wide/16 v2, 0x1

    .line 8
    .line 9
    if-nez v0, :cond_1

    .line 10
    .line 11
    if-lt p1, v1, :cond_0

    .line 12
    .line 13
    iget-wide v0, p0, LD0/c;->h:J

    .line 14
    .line 15
    invoke-static {v0, v1}, Ljava/lang/Long;->bitCount(J)I

    .line 16
    .line 17
    .line 18
    move-result p1

    .line 19
    return p1

    .line 20
    :cond_0
    iget-wide v0, p0, LD0/c;->h:J

    .line 21
    .line 22
    shl-long v4, v2, p1

    .line 23
    .line 24
    sub-long/2addr v4, v2

    .line 25
    and-long/2addr v0, v4

    .line 26
    invoke-static {v0, v1}, Ljava/lang/Long;->bitCount(J)I

    .line 27
    .line 28
    .line 29
    move-result p1

    .line 30
    return p1

    .line 31
    :cond_1
    if-ge p1, v1, :cond_2

    .line 32
    .line 33
    iget-wide v0, p0, LD0/c;->h:J

    .line 34
    .line 35
    shl-long v4, v2, p1

    .line 36
    .line 37
    sub-long/2addr v4, v2

    .line 38
    and-long/2addr v0, v4

    .line 39
    invoke-static {v0, v1}, Ljava/lang/Long;->bitCount(J)I

    .line 40
    .line 41
    .line 42
    move-result p1

    .line 43
    return p1

    .line 44
    :cond_2
    sub-int/2addr p1, v1

    .line 45
    invoke-virtual {v0, p1}, LD0/c;->q(I)I

    .line 46
    .line 47
    .line 48
    move-result p1

    .line 49
    iget-wide v0, p0, LD0/c;->h:J

    .line 50
    .line 51
    invoke-static {v0, v1}, Ljava/lang/Long;->bitCount(J)I

    .line 52
    .line 53
    .line 54
    move-result v0

    .line 55
    add-int/2addr v0, p1

    .line 56
    return v0
.end method

.method public r()V
    .locals 1

    .line 1
    iget-object v0, p0, LD0/c;->i:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, LD0/c;

    .line 4
    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    new-instance v0, LD0/c;

    .line 8
    .line 9
    invoke-direct {v0}, LD0/c;-><init>()V

    .line 10
    .line 11
    .line 12
    iput-object v0, p0, LD0/c;->i:Ljava/lang/Object;

    .line 13
    .line 14
    :cond_0
    return-void
.end method

.method public readFully([BII)V
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    iget-object v1, p0, LD0/c;->i:Ljava/lang/Object;

    .line 3
    .line 4
    check-cast v1, Lv0/k;

    .line 5
    .line 6
    invoke-virtual {v1, p1, p2, p3, v0}, Lv0/k;->c([BIIZ)Z

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public s(II)Lv0/F;
    .locals 1

    .line 1
    iget-object v0, p0, LD0/c;->i:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lv0/p;

    .line 4
    .line 5
    invoke-interface {v0, p1, p2}, Lv0/p;->s(II)Lv0/F;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    return-object p1
.end method

.method public t(I)Z
    .locals 4

    .line 1
    const/16 v0, 0x40

    .line 2
    .line 3
    if-lt p1, v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0}, LD0/c;->r()V

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, LD0/c;->i:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast v1, LD0/c;

    .line 11
    .line 12
    sub-int/2addr p1, v0

    .line 13
    invoke-virtual {v1, p1}, LD0/c;->t(I)Z

    .line 14
    .line 15
    .line 16
    move-result p1

    .line 17
    return p1

    .line 18
    :cond_0
    iget-wide v0, p0, LD0/c;->h:J

    .line 19
    .line 20
    const-wide/16 v2, 0x1

    .line 21
    .line 22
    shl-long/2addr v2, p1

    .line 23
    and-long/2addr v0, v2

    .line 24
    const-wide/16 v2, 0x0

    .line 25
    .line 26
    cmp-long p1, v0, v2

    .line 27
    .line 28
    if-eqz p1, :cond_1

    .line 29
    .line 30
    const/4 p1, 0x1

    .line 31
    goto :goto_0

    .line 32
    :cond_1
    const/4 p1, 0x0

    .line 33
    :goto_0
    return p1
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 1
    iget v0, p0, LD0/c;->g:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    return-object v0

    .line 11
    :pswitch_0
    iget-object v0, p0, LD0/c;->i:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast v0, LD0/c;

    .line 14
    .line 15
    if-nez v0, :cond_0

    .line 16
    .line 17
    iget-wide v0, p0, LD0/c;->h:J

    .line 18
    .line 19
    invoke-static {v0, v1}, Ljava/lang/Long;->toBinaryString(J)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    goto :goto_0

    .line 24
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    .line 25
    .line 26
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 27
    .line 28
    .line 29
    iget-object v1, p0, LD0/c;->i:Ljava/lang/Object;

    .line 30
    .line 31
    check-cast v1, LD0/c;

    .line 32
    .line 33
    invoke-virtual {v1}, LD0/c;->toString()Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v1

    .line 37
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    const-string v1, "xx"

    .line 41
    .line 42
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 43
    .line 44
    .line 45
    iget-wide v1, p0, LD0/c;->h:J

    .line 46
    .line 47
    invoke-static {v1, v2}, Ljava/lang/Long;->toBinaryString(J)Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object v1

    .line 51
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object v0

    .line 58
    :goto_0
    return-object v0

    .line 59
    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_0
    .end packed-switch
.end method

.method public u(IZ)V
    .locals 10

    .line 1
    const/16 v0, 0x40

    .line 2
    .line 3
    if-lt p1, v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0}, LD0/c;->r()V

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, LD0/c;->i:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast v1, LD0/c;

    .line 11
    .line 12
    sub-int/2addr p1, v0

    .line 13
    invoke-virtual {v1, p1, p2}, LD0/c;->u(IZ)V

    .line 14
    .line 15
    .line 16
    goto :goto_2

    .line 17
    :cond_0
    iget-wide v0, p0, LD0/c;->h:J

    .line 18
    .line 19
    const-wide/high16 v2, -0x8000000000000000L

    .line 20
    .line 21
    and-long/2addr v2, v0

    .line 22
    const-wide/16 v4, 0x0

    .line 23
    .line 24
    const/4 v6, 0x0

    .line 25
    const/4 v7, 0x1

    .line 26
    cmp-long v8, v2, v4

    .line 27
    .line 28
    if-eqz v8, :cond_1

    .line 29
    .line 30
    const/4 v2, 0x1

    .line 31
    goto :goto_0

    .line 32
    :cond_1
    const/4 v2, 0x0

    .line 33
    :goto_0
    const-wide/16 v3, 0x1

    .line 34
    .line 35
    shl-long v8, v3, p1

    .line 36
    .line 37
    sub-long/2addr v8, v3

    .line 38
    and-long v3, v0, v8

    .line 39
    .line 40
    not-long v8, v8

    .line 41
    and-long/2addr v0, v8

    .line 42
    shl-long/2addr v0, v7

    .line 43
    or-long/2addr v0, v3

    .line 44
    iput-wide v0, p0, LD0/c;->h:J

    .line 45
    .line 46
    if-eqz p2, :cond_2

    .line 47
    .line 48
    invoke-virtual {p0, p1}, LD0/c;->z(I)V

    .line 49
    .line 50
    .line 51
    goto :goto_1

    .line 52
    :cond_2
    invoke-virtual {p0, p1}, LD0/c;->p(I)V

    .line 53
    .line 54
    .line 55
    :goto_1
    if-nez v2, :cond_3

    .line 56
    .line 57
    iget-object p1, p0, LD0/c;->i:Ljava/lang/Object;

    .line 58
    .line 59
    check-cast p1, LD0/c;

    .line 60
    .line 61
    if-eqz p1, :cond_4

    .line 62
    .line 63
    :cond_3
    invoke-virtual {p0}, LD0/c;->r()V

    .line 64
    .line 65
    .line 66
    iget-object p1, p0, LD0/c;->i:Ljava/lang/Object;

    .line 67
    .line 68
    check-cast p1, LD0/c;

    .line 69
    .line 70
    invoke-virtual {p1, v6, v2}, LD0/c;->u(IZ)V

    .line 71
    .line 72
    .line 73
    :cond_4
    :goto_2
    return-void
.end method

.method public v(Lv0/z;)V
    .locals 1

    .line 1
    new-instance v0, LD0/d;

    .line 2
    .line 3
    invoke-direct {v0, p0, p1, p1}, LD0/d;-><init>(LD0/c;Lv0/z;Lv0/z;)V

    .line 4
    .line 5
    .line 6
    iget-object p1, p0, LD0/c;->i:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast p1, Lv0/p;

    .line 9
    .line 10
    invoke-interface {p1, v0}, Lv0/p;->v(Lv0/z;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public w()Lq2/l;
    .locals 8

    .line 1
    new-instance v0, Lp0/c;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Lp0/c;-><init>(I)V

    .line 5
    .line 6
    .line 7
    :goto_0
    iget-object v1, p0, LD0/c;->i:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v1, LD2/B;

    .line 10
    .line 11
    iget-wide v2, p0, LD0/c;->h:J

    .line 12
    .line 13
    invoke-virtual {v1, v2, v3}, LD2/B;->v(J)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    iget-wide v2, p0, LD0/c;->h:J

    .line 18
    .line 19
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 20
    .line 21
    .line 22
    move-result v4

    .line 23
    int-to-long v4, v4

    .line 24
    sub-long/2addr v2, v4

    .line 25
    iput-wide v2, p0, LD0/c;->h:J

    .line 26
    .line 27
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 28
    .line 29
    .line 30
    move-result v2

    .line 31
    if-nez v2, :cond_0

    .line 32
    .line 33
    invoke-virtual {v0}, Lp0/c;->h()Lq2/l;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    return-object v0

    .line 38
    :cond_0
    const/4 v2, 0x4

    .line 39
    const/16 v3, 0x3a

    .line 40
    .line 41
    const/4 v4, 0x1

    .line 42
    const/4 v5, 0x0

    .line 43
    invoke-static {v1, v3, v4, v5, v2}, Lh2/g;->G0(Ljava/lang/CharSequence;CIZI)I

    .line 44
    .line 45
    .line 46
    move-result v2

    .line 47
    const/4 v6, -0x1

    .line 48
    const-string v7, "this as java.lang.String).substring(startIndex)"

    .line 49
    .line 50
    if-eq v2, v6, :cond_1

    .line 51
    .line 52
    invoke-virtual {v1, v5, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v3

    .line 56
    const-string v4, "this as java.lang.String\u2026ing(startIndex, endIndex)"

    .line 57
    .line 58
    invoke-static {v3, v4}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 59
    .line 60
    .line 61
    add-int/lit8 v2, v2, 0x1

    .line 62
    .line 63
    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v1

    .line 67
    invoke-static {v1, v7}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 68
    .line 69
    .line 70
    invoke-virtual {v0, v3, v1}, Lp0/c;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    .line 72
    .line 73
    goto :goto_0

    .line 74
    :cond_1
    invoke-virtual {v1, v5}, Ljava/lang/String;->charAt(I)C

    .line 75
    .line 76
    .line 77
    move-result v2

    .line 78
    const-string v5, ""

    .line 79
    .line 80
    if-ne v2, v3, :cond_2

    .line 81
    .line 82
    invoke-virtual {v1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 83
    .line 84
    .line 85
    move-result-object v1

    .line 86
    invoke-static {v1, v7}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 87
    .line 88
    .line 89
    invoke-virtual {v0, v5, v1}, Lp0/c;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    .line 91
    .line 92
    goto :goto_0

    .line 93
    :cond_2
    invoke-virtual {v0, v5, v1}, Lp0/c;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    .line 95
    .line 96
    goto :goto_0
.end method

.method public x(I)Z
    .locals 12

    .line 1
    const/16 v0, 0x40

    .line 2
    .line 3
    if-lt p1, v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0}, LD0/c;->r()V

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, LD0/c;->i:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast v1, LD0/c;

    .line 11
    .line 12
    sub-int/2addr p1, v0

    .line 13
    invoke-virtual {v1, p1}, LD0/c;->x(I)Z

    .line 14
    .line 15
    .line 16
    move-result p1

    .line 17
    return p1

    .line 18
    :cond_0
    const-wide/16 v0, 0x1

    .line 19
    .line 20
    shl-long v2, v0, p1

    .line 21
    .line 22
    iget-wide v4, p0, LD0/c;->h:J

    .line 23
    .line 24
    and-long v6, v4, v2

    .line 25
    .line 26
    const-wide/16 v8, 0x0

    .line 27
    .line 28
    const/4 p1, 0x1

    .line 29
    const/4 v10, 0x0

    .line 30
    cmp-long v11, v6, v8

    .line 31
    .line 32
    if-eqz v11, :cond_1

    .line 33
    .line 34
    const/4 v6, 0x1

    .line 35
    goto :goto_0

    .line 36
    :cond_1
    const/4 v6, 0x0

    .line 37
    :goto_0
    not-long v7, v2

    .line 38
    and-long/2addr v4, v7

    .line 39
    iput-wide v4, p0, LD0/c;->h:J

    .line 40
    .line 41
    sub-long/2addr v2, v0

    .line 42
    and-long v0, v4, v2

    .line 43
    .line 44
    not-long v2, v2

    .line 45
    and-long/2addr v2, v4

    .line 46
    invoke-static {v2, v3, p1}, Ljava/lang/Long;->rotateRight(JI)J

    .line 47
    .line 48
    .line 49
    move-result-wide v2

    .line 50
    or-long/2addr v0, v2

    .line 51
    iput-wide v0, p0, LD0/c;->h:J

    .line 52
    .line 53
    iget-object p1, p0, LD0/c;->i:Ljava/lang/Object;

    .line 54
    .line 55
    check-cast p1, LD0/c;

    .line 56
    .line 57
    if-eqz p1, :cond_3

    .line 58
    .line 59
    invoke-virtual {p1, v10}, LD0/c;->t(I)Z

    .line 60
    .line 61
    .line 62
    move-result p1

    .line 63
    if-eqz p1, :cond_2

    .line 64
    .line 65
    const/16 p1, 0x3f

    .line 66
    .line 67
    invoke-virtual {p0, p1}, LD0/c;->z(I)V

    .line 68
    .line 69
    .line 70
    :cond_2
    iget-object p1, p0, LD0/c;->i:Ljava/lang/Object;

    .line 71
    .line 72
    check-cast p1, LD0/c;

    .line 73
    .line 74
    invoke-virtual {p1, v10}, LD0/c;->x(I)Z

    .line 75
    .line 76
    .line 77
    :cond_3
    return v6
.end method

.method public y()V
    .locals 2

    .line 1
    const-wide/16 v0, 0x0

    .line 2
    .line 3
    iput-wide v0, p0, LD0/c;->h:J

    .line 4
    .line 5
    iget-object v0, p0, LD0/c;->i:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v0, LD0/c;

    .line 8
    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    invoke-virtual {v0}, LD0/c;->y()V

    .line 12
    .line 13
    .line 14
    :cond_0
    return-void
.end method

.method public z(I)V
    .locals 4

    .line 1
    const/16 v0, 0x40

    .line 2
    .line 3
    if-lt p1, v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0}, LD0/c;->r()V

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, LD0/c;->i:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast v1, LD0/c;

    .line 11
    .line 12
    sub-int/2addr p1, v0

    .line 13
    invoke-virtual {v1, p1}, LD0/c;->z(I)V

    .line 14
    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    iget-wide v0, p0, LD0/c;->h:J

    .line 18
    .line 19
    const-wide/16 v2, 0x1

    .line 20
    .line 21
    shl-long/2addr v2, p1

    .line 22
    or-long/2addr v0, v2

    .line 23
    iput-wide v0, p0, LD0/c;->h:J

    .line 24
    .line 25
    :goto_0
    return-void
.end method
