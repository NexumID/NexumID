.class public final Ln0/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ln0/F;
.implements Lg0/e;


# instance fields
.field public final g:Ljava/lang/Object;

.field public h:Lg0/d;

.field public i:Lg0/d;

.field public final synthetic j:Ln0/k;


# direct methods
.method public constructor <init>(Ln0/k;Ljava/lang/Object;)V
    .locals 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Ln0/i;->j:Ln0/k;

    .line 5
    .line 6
    new-instance v0, Lg0/d;

    .line 7
    .line 8
    iget-object v1, p1, Ln0/a;->c:Lg0/d;

    .line 9
    .line 10
    iget-object v1, v1, Lg0/d;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 11
    .line 12
    const/4 v2, 0x0

    .line 13
    const/4 v3, 0x0

    .line 14
    invoke-direct {v0, v1, v2, v3}, Lg0/d;-><init>(Ljava/util/concurrent/CopyOnWriteArrayList;ILn0/A;)V

    .line 15
    .line 16
    .line 17
    iput-object v0, p0, Ln0/i;->h:Lg0/d;

    .line 18
    .line 19
    new-instance v0, Lg0/d;

    .line 20
    .line 21
    iget-object p1, p1, Ln0/a;->d:Lg0/d;

    .line 22
    .line 23
    iget-object p1, p1, Lg0/d;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 24
    .line 25
    invoke-direct {v0, p1, v2, v3}, Lg0/d;-><init>(Ljava/util/concurrent/CopyOnWriteArrayList;ILn0/A;)V

    .line 26
    .line 27
    .line 28
    iput-object v0, p0, Ln0/i;->i:Lg0/d;

    .line 29
    .line 30
    iput-object p2, p0, Ln0/i;->g:Ljava/lang/Object;

    .line 31
    .line 32
    return-void
.end method


# virtual methods
.method public final C(ILn0/A;Ln0/w;)V
    .locals 1

    .line 1
    invoke-virtual {p0, p1, p2}, Ln0/i;->a(ILn0/A;)Z

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    iget-object p1, p0, Ln0/i;->h:Lg0/d;

    .line 8
    .line 9
    invoke-virtual {p0, p3, p2}, Ln0/i;->b(Ln0/w;Ln0/A;)Ln0/w;

    .line 10
    .line 11
    .line 12
    move-result-object p2

    .line 13
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    new-instance p3, Le0/b;

    .line 17
    .line 18
    const/4 v0, 0x2

    .line 19
    invoke-direct {p3, p1, v0, p2}, Le0/b;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {p1, p3}, Lg0/d;->a(LY/c;)V

    .line 23
    .line 24
    .line 25
    :cond_0
    return-void
.end method

.method public final D(ILn0/A;Ln0/r;Ln0/w;)V
    .locals 1

    .line 1
    invoke-virtual {p0, p1, p2}, Ln0/i;->a(ILn0/A;)Z

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    iget-object p1, p0, Ln0/i;->h:Lg0/d;

    .line 8
    .line 9
    invoke-virtual {p0, p4, p2}, Ln0/i;->b(Ln0/w;Ln0/A;)Ln0/w;

    .line 10
    .line 11
    .line 12
    move-result-object p2

    .line 13
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    new-instance p4, Ln0/C;

    .line 17
    .line 18
    const/4 v0, 0x1

    .line 19
    invoke-direct {p4, p1, p3, p2, v0}, Ln0/C;-><init>(Lg0/d;Ljava/lang/Object;Ln0/w;I)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {p1, p4}, Lg0/d;->a(LY/c;)V

    .line 23
    .line 24
    .line 25
    :cond_0
    return-void
.end method

.method public final a(ILn0/A;)Z
    .locals 3

    .line 1
    iget-object v0, p0, Ln0/i;->g:Ljava/lang/Object;

    .line 2
    .line 3
    iget-object v1, p0, Ln0/i;->j:Ln0/k;

    .line 4
    .line 5
    if-eqz p2, :cond_0

    .line 6
    .line 7
    invoke-virtual {v1, v0, p2}, Ln0/k;->s(Ljava/lang/Object;Ln0/A;)Ln0/A;

    .line 8
    .line 9
    .line 10
    move-result-object p2

    .line 11
    if-nez p2, :cond_1

    .line 12
    .line 13
    const/4 p1, 0x0

    .line 14
    return p1

    .line 15
    :cond_0
    const/4 p2, 0x0

    .line 16
    :cond_1
    invoke-virtual {v1, p1, v0}, Ln0/k;->u(ILjava/lang/Object;)I

    .line 17
    .line 18
    .line 19
    move-result p1

    .line 20
    iget-object v0, p0, Ln0/i;->h:Lg0/d;

    .line 21
    .line 22
    iget v2, v0, Lg0/d;->a:I

    .line 23
    .line 24
    if-ne v2, p1, :cond_2

    .line 25
    .line 26
    sget v2, LY/x;->a:I

    .line 27
    .line 28
    iget-object v0, v0, Lg0/d;->b:Ln0/A;

    .line 29
    .line 30
    invoke-static {v0, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    if-nez v0, :cond_3

    .line 35
    .line 36
    :cond_2
    new-instance v0, Lg0/d;

    .line 37
    .line 38
    iget-object v2, v1, Ln0/a;->c:Lg0/d;

    .line 39
    .line 40
    iget-object v2, v2, Lg0/d;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 41
    .line 42
    invoke-direct {v0, v2, p1, p2}, Lg0/d;-><init>(Ljava/util/concurrent/CopyOnWriteArrayList;ILn0/A;)V

    .line 43
    .line 44
    .line 45
    iput-object v0, p0, Ln0/i;->h:Lg0/d;

    .line 46
    .line 47
    :cond_3
    iget-object v0, p0, Ln0/i;->i:Lg0/d;

    .line 48
    .line 49
    iget v2, v0, Lg0/d;->a:I

    .line 50
    .line 51
    if-ne v2, p1, :cond_4

    .line 52
    .line 53
    sget v2, LY/x;->a:I

    .line 54
    .line 55
    iget-object v0, v0, Lg0/d;->b:Ln0/A;

    .line 56
    .line 57
    invoke-static {v0, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 58
    .line 59
    .line 60
    move-result v0

    .line 61
    if-nez v0, :cond_5

    .line 62
    .line 63
    :cond_4
    new-instance v0, Lg0/d;

    .line 64
    .line 65
    iget-object v1, v1, Ln0/a;->d:Lg0/d;

    .line 66
    .line 67
    iget-object v1, v1, Lg0/d;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 68
    .line 69
    invoke-direct {v0, v1, p1, p2}, Lg0/d;-><init>(Ljava/util/concurrent/CopyOnWriteArrayList;ILn0/A;)V

    .line 70
    .line 71
    .line 72
    iput-object v0, p0, Ln0/i;->i:Lg0/d;

    .line 73
    .line 74
    :cond_5
    const/4 p1, 0x1

    .line 75
    return p1
.end method

.method public final b(Ln0/w;Ln0/A;)Ln0/w;
    .locals 13

    .line 1
    iget-object p2, p0, Ln0/i;->j:Ln0/k;

    .line 2
    .line 3
    iget-object v0, p0, Ln0/i;->g:Ljava/lang/Object;

    .line 4
    .line 5
    iget-wide v1, p1, Ln0/w;->f:J

    .line 6
    .line 7
    invoke-virtual {p2, v1, v2, v0}, Ln0/k;->t(JLjava/lang/Object;)J

    .line 8
    .line 9
    .line 10
    move-result-wide v9

    .line 11
    iget-wide v3, p1, Ln0/w;->g:J

    .line 12
    .line 13
    invoke-virtual {p2, v3, v4, v0}, Ln0/k;->t(JLjava/lang/Object;)J

    .line 14
    .line 15
    .line 16
    move-result-wide v11

    .line 17
    cmp-long p2, v9, v1

    .line 18
    .line 19
    if-nez p2, :cond_0

    .line 20
    .line 21
    cmp-long p2, v11, v3

    .line 22
    .line 23
    if-nez p2, :cond_0

    .line 24
    .line 25
    return-object p1

    .line 26
    :cond_0
    new-instance p2, Ln0/w;

    .line 27
    .line 28
    iget v5, p1, Ln0/w;->b:I

    .line 29
    .line 30
    iget-object v6, p1, Ln0/w;->c:LV/o;

    .line 31
    .line 32
    iget v4, p1, Ln0/w;->a:I

    .line 33
    .line 34
    iget v7, p1, Ln0/w;->d:I

    .line 35
    .line 36
    iget-object v8, p1, Ln0/w;->e:Ljava/lang/Object;

    .line 37
    .line 38
    move-object v3, p2

    .line 39
    invoke-direct/range {v3 .. v12}, Ln0/w;-><init>(IILV/o;ILjava/lang/Object;JJ)V

    .line 40
    .line 41
    .line 42
    return-object p2
.end method

.method public final g(ILn0/A;Ln0/r;Ln0/w;)V
    .locals 1

    .line 1
    invoke-virtual {p0, p1, p2}, Ln0/i;->a(ILn0/A;)Z

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    iget-object p1, p0, Ln0/i;->h:Lg0/d;

    .line 8
    .line 9
    invoke-virtual {p0, p4, p2}, Ln0/i;->b(Ln0/w;Ln0/A;)Ln0/w;

    .line 10
    .line 11
    .line 12
    move-result-object p2

    .line 13
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    new-instance p4, Ln0/C;

    .line 17
    .line 18
    const/4 v0, 0x2

    .line 19
    invoke-direct {p4, p1, p3, p2, v0}, Ln0/C;-><init>(Lg0/d;Ljava/lang/Object;Ln0/w;I)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {p1, p4}, Lg0/d;->a(LY/c;)V

    .line 23
    .line 24
    .line 25
    :cond_0
    return-void
.end method

.method public final p(ILn0/A;Ln0/r;Ln0/w;Ljava/io/IOException;Z)V
    .locals 6

    .line 1
    invoke-virtual {p0, p1, p2}, Ln0/i;->a(ILn0/A;)Z

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    iget-object p1, p0, Ln0/i;->h:Lg0/d;

    .line 8
    .line 9
    invoke-virtual {p0, p4, p2}, Ln0/i;->b(Ln0/w;Ln0/A;)Ln0/w;

    .line 10
    .line 11
    .line 12
    move-result-object v3

    .line 13
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    new-instance p2, Ln0/D;

    .line 17
    .line 18
    move-object v0, p2

    .line 19
    move-object v1, p1

    .line 20
    move-object v2, p3

    .line 21
    move-object v4, p5

    .line 22
    move v5, p6

    .line 23
    invoke-direct/range {v0 .. v5}, Ln0/D;-><init>(Lg0/d;Ln0/r;Ln0/w;Ljava/io/IOException;Z)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {p1, p2}, Lg0/d;->a(LY/c;)V

    .line 27
    .line 28
    .line 29
    :cond_0
    return-void
.end method

.method public final x(ILn0/A;Ln0/r;Ln0/w;)V
    .locals 1

    .line 1
    invoke-virtual {p0, p1, p2}, Ln0/i;->a(ILn0/A;)Z

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    iget-object p1, p0, Ln0/i;->h:Lg0/d;

    .line 8
    .line 9
    invoke-virtual {p0, p4, p2}, Ln0/i;->b(Ln0/w;Ln0/A;)Ln0/w;

    .line 10
    .line 11
    .line 12
    move-result-object p2

    .line 13
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    new-instance p4, Ln0/C;

    .line 17
    .line 18
    const/4 v0, 0x0

    .line 19
    invoke-direct {p4, p1, p3, p2, v0}, Ln0/C;-><init>(Lg0/d;Ljava/lang/Object;Ln0/w;I)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {p1, p4}, Lg0/d;->a(LY/c;)V

    .line 23
    .line 24
    .line 25
    :cond_0
    return-void
.end method

.method public final z(ILn0/A;Ln0/w;)V
    .locals 2

    .line 1
    invoke-virtual {p0, p1, p2}, Ln0/i;->a(ILn0/A;)Z

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    iget-object p1, p0, Ln0/i;->h:Lg0/d;

    .line 8
    .line 9
    invoke-virtual {p0, p3, p2}, Ln0/i;->b(Ln0/w;Ln0/A;)Ln0/w;

    .line 10
    .line 11
    .line 12
    move-result-object p2

    .line 13
    iget-object p3, p1, Lg0/d;->b:Ln0/A;

    .line 14
    .line 15
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    .line 17
    .line 18
    new-instance v0, Ln0/C;

    .line 19
    .line 20
    const/4 v1, 0x3

    .line 21
    invoke-direct {v0, p1, p3, p2, v1}, Ln0/C;-><init>(Lg0/d;Ljava/lang/Object;Ln0/w;I)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {p1, v0}, Lg0/d;->a(LY/c;)V

    .line 25
    .line 26
    .line 27
    :cond_0
    return-void
.end method
