.class public final Lx0/e;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lv0/F;

.field public final b:I

.field public final c:I

.field public final d:J

.field public final e:I

.field public f:I

.field public g:I

.field public h:I

.field public i:I

.field public j:I

.field public k:J

.field public l:[J

.field public m:[I


# direct methods
.method public constructor <init>(IIJILv0/F;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x2

    .line 5
    const/4 v1, 0x1

    .line 6
    if-eq p2, v1, :cond_1

    .line 7
    .line 8
    if-ne p2, v0, :cond_0

    .line 9
    .line 10
    goto :goto_0

    .line 11
    :cond_0
    const/4 v1, 0x0

    .line 12
    :cond_1
    :goto_0
    invoke-static {v1}, LY/l;->d(Z)V

    .line 13
    .line 14
    .line 15
    iput-wide p3, p0, Lx0/e;->d:J

    .line 16
    .line 17
    iput p5, p0, Lx0/e;->e:I

    .line 18
    .line 19
    iput-object p6, p0, Lx0/e;->a:Lv0/F;

    .line 20
    .line 21
    if-ne p2, v0, :cond_2

    .line 22
    .line 23
    const/high16 p3, 0x63640000

    .line 24
    .line 25
    goto :goto_1

    .line 26
    :cond_2
    const/high16 p3, 0x62770000

    .line 27
    .line 28
    :goto_1
    div-int/lit8 p4, p1, 0xa

    .line 29
    .line 30
    rem-int/lit8 p1, p1, 0xa

    .line 31
    .line 32
    add-int/lit8 p1, p1, 0x30

    .line 33
    .line 34
    shl-int/lit8 p1, p1, 0x8

    .line 35
    .line 36
    add-int/lit8 p4, p4, 0x30

    .line 37
    .line 38
    or-int/2addr p1, p4

    .line 39
    or-int/2addr p3, p1

    .line 40
    iput p3, p0, Lx0/e;->b:I

    .line 41
    .line 42
    if-ne p2, v0, :cond_3

    .line 43
    .line 44
    const/high16 p2, 0x62640000

    .line 45
    .line 46
    or-int/2addr p1, p2

    .line 47
    goto :goto_2

    .line 48
    :cond_3
    const/4 p1, -0x1

    .line 49
    :goto_2
    iput p1, p0, Lx0/e;->c:I

    .line 50
    .line 51
    const-wide/16 p1, -0x1

    .line 52
    .line 53
    iput-wide p1, p0, Lx0/e;->k:J

    .line 54
    .line 55
    const/16 p1, 0x200

    .line 56
    .line 57
    new-array p2, p1, [J

    .line 58
    .line 59
    iput-object p2, p0, Lx0/e;->l:[J

    .line 60
    .line 61
    new-array p1, p1, [I

    .line 62
    .line 63
    iput-object p1, p0, Lx0/e;->m:[I

    .line 64
    .line 65
    return-void
.end method


# virtual methods
.method public final a(I)Lv0/A;
    .locals 7

    .line 1
    new-instance v0, Lv0/A;

    .line 2
    .line 3
    iget-object v1, p0, Lx0/e;->m:[I

    .line 4
    .line 5
    aget v1, v1, p1

    .line 6
    .line 7
    int-to-long v1, v1

    .line 8
    iget-wide v3, p0, Lx0/e;->d:J

    .line 9
    .line 10
    const/4 v5, 0x1

    .line 11
    int-to-long v5, v5

    .line 12
    mul-long v3, v3, v5

    .line 13
    .line 14
    iget v5, p0, Lx0/e;->e:I

    .line 15
    .line 16
    int-to-long v5, v5

    .line 17
    div-long/2addr v3, v5

    .line 18
    mul-long v3, v3, v1

    .line 19
    .line 20
    iget-object v1, p0, Lx0/e;->l:[J

    .line 21
    .line 22
    aget-wide v5, v1, p1

    .line 23
    .line 24
    invoke-direct {v0, v3, v4, v5, v6}, Lv0/A;-><init>(JJ)V

    .line 25
    .line 26
    .line 27
    return-object v0
.end method

.method public final b(J)Lv0/y;
    .locals 5

    .line 1
    iget v0, p0, Lx0/e;->j:I

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance p1, Lv0/y;

    .line 6
    .line 7
    new-instance p2, Lv0/A;

    .line 8
    .line 9
    const-wide/16 v0, 0x0

    .line 10
    .line 11
    iget-wide v2, p0, Lx0/e;->k:J

    .line 12
    .line 13
    invoke-direct {p2, v0, v1, v2, v3}, Lv0/A;-><init>(JJ)V

    .line 14
    .line 15
    .line 16
    invoke-direct {p1, p2, p2}, Lv0/y;-><init>(Lv0/A;Lv0/A;)V

    .line 17
    .line 18
    .line 19
    return-object p1

    .line 20
    :cond_0
    iget-wide v0, p0, Lx0/e;->d:J

    .line 21
    .line 22
    const/4 v2, 0x1

    .line 23
    int-to-long v3, v2

    .line 24
    mul-long v0, v0, v3

    .line 25
    .line 26
    iget v3, p0, Lx0/e;->e:I

    .line 27
    .line 28
    int-to-long v3, v3

    .line 29
    div-long/2addr v0, v3

    .line 30
    div-long/2addr p1, v0

    .line 31
    long-to-int p2, p1

    .line 32
    iget-object p1, p0, Lx0/e;->m:[I

    .line 33
    .line 34
    invoke-static {p1, p2, v2, v2}, LY/x;->d([IIZZ)I

    .line 35
    .line 36
    .line 37
    move-result p1

    .line 38
    iget-object v0, p0, Lx0/e;->m:[I

    .line 39
    .line 40
    aget v0, v0, p1

    .line 41
    .line 42
    if-ne v0, p2, :cond_1

    .line 43
    .line 44
    new-instance p2, Lv0/y;

    .line 45
    .line 46
    invoke-virtual {p0, p1}, Lx0/e;->a(I)Lv0/A;

    .line 47
    .line 48
    .line 49
    move-result-object p1

    .line 50
    invoke-direct {p2, p1, p1}, Lv0/y;-><init>(Lv0/A;Lv0/A;)V

    .line 51
    .line 52
    .line 53
    return-object p2

    .line 54
    :cond_1
    invoke-virtual {p0, p1}, Lx0/e;->a(I)Lv0/A;

    .line 55
    .line 56
    .line 57
    move-result-object p2

    .line 58
    add-int/2addr p1, v2

    .line 59
    iget-object v0, p0, Lx0/e;->l:[J

    .line 60
    .line 61
    array-length v0, v0

    .line 62
    if-ge p1, v0, :cond_2

    .line 63
    .line 64
    new-instance v0, Lv0/y;

    .line 65
    .line 66
    invoke-virtual {p0, p1}, Lx0/e;->a(I)Lv0/A;

    .line 67
    .line 68
    .line 69
    move-result-object p1

    .line 70
    invoke-direct {v0, p2, p1}, Lv0/y;-><init>(Lv0/A;Lv0/A;)V

    .line 71
    .line 72
    .line 73
    return-object v0

    .line 74
    :cond_2
    new-instance p1, Lv0/y;

    .line 75
    .line 76
    invoke-direct {p1, p2, p2}, Lv0/y;-><init>(Lv0/A;Lv0/A;)V

    .line 77
    .line 78
    .line 79
    return-object p1
.end method
