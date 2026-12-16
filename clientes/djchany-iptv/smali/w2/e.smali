.class public final Lw2/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LD2/F;


# instance fields
.field public final g:LD2/q;

.field public h:Z

.field public final synthetic i:Lu2/p;


# direct methods
.method public constructor <init>(Lu2/p;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lw2/e;->i:Lu2/p;

    .line 5
    .line 6
    new-instance v0, LD2/q;

    .line 7
    .line 8
    iget-object p1, p1, Lu2/p;->e:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast p1, LD2/A;

    .line 11
    .line 12
    iget-object p1, p1, LD2/A;->g:LD2/F;

    .line 13
    .line 14
    invoke-interface {p1}, LD2/F;->b()LD2/J;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    invoke-direct {v0, p1}, LD2/q;-><init>(LD2/J;)V

    .line 19
    .line 20
    .line 21
    iput-object v0, p0, Lw2/e;->g:LD2/q;

    .line 22
    .line 23
    return-void
.end method


# virtual methods
.method public final b()LD2/J;
    .locals 1

    .line 1
    iget-object v0, p0, Lw2/e;->g:LD2/q;

    .line 2
    .line 3
    return-object v0
.end method

.method public final close()V
    .locals 4

    .line 1
    iget-boolean v0, p0, Lw2/e;->h:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    const/4 v0, 0x1

    .line 7
    iput-boolean v0, p0, Lw2/e;->h:Z

    .line 8
    .line 9
    iget-object v0, p0, Lw2/e;->i:Lu2/p;

    .line 10
    .line 11
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    .line 13
    .line 14
    iget-object v1, p0, Lw2/e;->g:LD2/q;

    .line 15
    .line 16
    iget-object v2, v1, LD2/q;->e:LD2/J;

    .line 17
    .line 18
    sget-object v3, LD2/J;->d:LD2/I;

    .line 19
    .line 20
    iput-object v3, v1, LD2/q;->e:LD2/J;

    .line 21
    .line 22
    invoke-virtual {v2}, LD2/J;->a()LD2/J;

    .line 23
    .line 24
    .line 25
    invoke-virtual {v2}, LD2/J;->b()LD2/J;

    .line 26
    .line 27
    .line 28
    const/4 v1, 0x3

    .line 29
    iput v1, v0, Lu2/p;->a:I

    .line 30
    .line 31
    return-void
.end method

.method public final flush()V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lw2/e;->h:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    iget-object v0, p0, Lw2/e;->i:Lu2/p;

    .line 7
    .line 8
    iget-object v0, v0, Lu2/p;->e:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast v0, LD2/A;

    .line 11
    .line 12
    invoke-virtual {v0}, LD2/A;->flush()V

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method public final r(LD2/h;J)V
    .locals 5

    .line 1
    const-string v0, "source"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-boolean v0, p0, Lw2/e;->h:Z

    .line 7
    .line 8
    if-nez v0, :cond_1

    .line 9
    .line 10
    iget-wide v0, p1, LD2/h;->h:J

    .line 11
    .line 12
    sget-object v2, Lr2/b;->a:[B

    .line 13
    .line 14
    const-wide/16 v2, 0x0

    .line 15
    .line 16
    cmp-long v4, p2, v2

    .line 17
    .line 18
    if-ltz v4, :cond_0

    .line 19
    .line 20
    cmp-long v4, v2, v0

    .line 21
    .line 22
    if-gtz v4, :cond_0

    .line 23
    .line 24
    cmp-long v2, v0, p2

    .line 25
    .line 26
    if-ltz v2, :cond_0

    .line 27
    .line 28
    iget-object v0, p0, Lw2/e;->i:Lu2/p;

    .line 29
    .line 30
    iget-object v0, v0, Lu2/p;->e:Ljava/lang/Object;

    .line 31
    .line 32
    check-cast v0, LD2/A;

    .line 33
    .line 34
    invoke-virtual {v0, p1, p2, p3}, LD2/A;->r(LD2/h;J)V

    .line 35
    .line 36
    .line 37
    return-void

    .line 38
    :cond_0
    new-instance p1, Ljava/lang/ArrayIndexOutOfBoundsException;

    .line 39
    .line 40
    invoke-direct {p1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>()V

    .line 41
    .line 42
    .line 43
    throw p1

    .line 44
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 45
    .line 46
    const-string p2, "closed"

    .line 47
    .line 48
    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    throw p1
.end method
