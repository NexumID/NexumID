.class public final Ln0/G;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lq0/r;


# instance fields
.field public final a:Lq0/r;

.field public final b:LV/U;


# direct methods
.method public constructor <init>(Lq0/r;LV/U;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Ln0/G;->a:Lq0/r;

    .line 5
    .line 6
    iput-object p2, p0, Ln0/G;->b:LV/U;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    .line 1
    iget-object v0, p0, Ln0/G;->a:Lq0/r;

    .line 2
    .line 3
    invoke-interface {v0}, Lq0/r;->a()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    return v0
.end method

.method public final b(JLo0/a;Ljava/util/List;)Z
    .locals 1

    .line 1
    iget-object v0, p0, Ln0/G;->a:Lq0/r;

    .line 2
    .line 3
    invoke-interface {v0, p1, p2, p3, p4}, Lq0/r;->b(JLo0/a;Ljava/util/List;)Z

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    return p1
.end method

.method public final c()LV/U;
    .locals 1

    .line 1
    iget-object v0, p0, Ln0/G;->b:LV/U;

    .line 2
    .line 3
    return-object v0
.end method

.method public final d(Z)V
    .locals 1

    .line 1
    iget-object v0, p0, Ln0/G;->a:Lq0/r;

    .line 2
    .line 3
    invoke-interface {v0, p1}, Lq0/r;->d(Z)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final e()LV/o;
    .locals 2

    .line 1
    iget-object v0, p0, Ln0/G;->a:Lq0/r;

    .line 2
    .line 3
    invoke-interface {v0}, Lq0/r;->a()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    iget-object v1, p0, Ln0/G;->b:LV/U;

    .line 8
    .line 9
    iget-object v1, v1, LV/U;->d:[LV/o;

    .line 10
    .line 11
    aget-object v0, v1, v0

    .line 12
    .line 13
    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    .line 1
    const/4 v0, 0x1

    .line 2
    if-ne p0, p1, :cond_0

    .line 3
    .line 4
    return v0

    .line 5
    :cond_0
    instance-of v1, p1, Ln0/G;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    if-nez v1, :cond_1

    .line 9
    .line 10
    return v2

    .line 11
    :cond_1
    check-cast p1, Ln0/G;

    .line 12
    .line 13
    iget-object v1, p1, Ln0/G;->a:Lq0/r;

    .line 14
    .line 15
    iget-object v3, p0, Ln0/G;->a:Lq0/r;

    .line 16
    .line 17
    invoke-virtual {v3, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    move-result v1

    .line 21
    if-eqz v1, :cond_2

    .line 22
    .line 23
    iget-object v1, p0, Ln0/G;->b:LV/U;

    .line 24
    .line 25
    iget-object p1, p1, Ln0/G;->b:LV/U;

    .line 26
    .line 27
    invoke-virtual {v1, p1}, LV/U;->equals(Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    move-result p1

    .line 31
    if-eqz p1, :cond_2

    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_2
    const/4 v0, 0x0

    .line 35
    :goto_0
    return v0
.end method

.method public final f(IJ)Z
    .locals 1

    .line 1
    iget-object v0, p0, Ln0/G;->a:Lq0/r;

    .line 2
    .line 3
    invoke-interface {v0, p1, p2, p3}, Lq0/r;->f(IJ)Z

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    return p1
.end method

.method public final g()I
    .locals 1

    .line 1
    iget-object v0, p0, Ln0/G;->a:Lq0/r;

    .line 2
    .line 3
    invoke-interface {v0}, Lq0/r;->g()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    return v0
.end method

.method public final h(JJJLjava/util/List;[Lo0/c;)V
    .locals 10

    .line 1
    move-object v0, p0

    .line 2
    iget-object v1, v0, Ln0/G;->a:Lq0/r;

    .line 3
    .line 4
    move-wide v2, p1

    .line 5
    move-wide v4, p3

    .line 6
    move-wide v6, p5

    .line 7
    move-object/from16 v8, p7

    .line 8
    .line 9
    move-object/from16 v9, p8

    .line 10
    .line 11
    invoke-interface/range {v1 .. v9}, Lq0/r;->h(JJJLjava/util/List;[Lo0/c;)V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method public final hashCode()I
    .locals 2

    .line 1
    iget-object v0, p0, Ln0/G;->b:LV/U;

    .line 2
    .line 3
    invoke-virtual {v0}, LV/U;->hashCode()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    add-int/lit16 v0, v0, 0x20f

    .line 8
    .line 9
    mul-int/lit8 v0, v0, 0x1f

    .line 10
    .line 11
    iget-object v1, p0, Ln0/G;->a:Lq0/r;

    .line 12
    .line 13
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    add-int/2addr v1, v0

    .line 18
    return v1
.end method

.method public final i()I
    .locals 1

    .line 1
    iget-object v0, p0, Ln0/G;->a:Lq0/r;

    .line 2
    .line 3
    invoke-interface {v0}, Lq0/r;->i()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    return v0
.end method

.method public final j(I)LV/o;
    .locals 1

    .line 1
    iget-object v0, p0, Ln0/G;->a:Lq0/r;

    .line 2
    .line 3
    invoke-interface {v0, p1}, Lq0/r;->n(I)I

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    iget-object v0, p0, Ln0/G;->b:LV/U;

    .line 8
    .line 9
    iget-object v0, v0, LV/U;->d:[LV/o;

    .line 10
    .line 11
    aget-object p1, v0, p1

    .line 12
    .line 13
    return-object p1
.end method

.method public final k(IJ)Z
    .locals 1

    .line 1
    iget-object v0, p0, Ln0/G;->a:Lq0/r;

    .line 2
    .line 3
    invoke-interface {v0, p1, p2, p3}, Lq0/r;->k(IJ)Z

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    return p1
.end method

.method public final l()V
    .locals 1

    .line 1
    iget-object v0, p0, Ln0/G;->a:Lq0/r;

    .line 2
    .line 3
    invoke-interface {v0}, Lq0/r;->l()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final length()I
    .locals 1

    .line 1
    iget-object v0, p0, Ln0/G;->a:Lq0/r;

    .line 2
    .line 3
    invoke-interface {v0}, Lq0/r;->length()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    return v0
.end method

.method public final m(F)V
    .locals 1

    .line 1
    iget-object v0, p0, Ln0/G;->a:Lq0/r;

    .line 2
    .line 3
    invoke-interface {v0, p1}, Lq0/r;->m(F)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final n(I)I
    .locals 1

    .line 1
    iget-object v0, p0, Ln0/G;->a:Lq0/r;

    .line 2
    .line 3
    invoke-interface {v0, p1}, Lq0/r;->n(I)I

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    return p1
.end method

.method public final o()Ljava/lang/Object;
    .locals 1

    .line 1
    iget-object v0, p0, Ln0/G;->a:Lq0/r;

    .line 2
    .line 3
    invoke-interface {v0}, Lq0/r;->o()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    return-object v0
.end method

.method public final p()V
    .locals 1

    .line 1
    iget-object v0, p0, Ln0/G;->a:Lq0/r;

    .line 2
    .line 3
    invoke-interface {v0}, Lq0/r;->p()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final q(JLjava/util/List;)I
    .locals 1

    .line 1
    iget-object v0, p0, Ln0/G;->a:Lq0/r;

    .line 2
    .line 3
    invoke-interface {v0, p1, p2, p3}, Lq0/r;->q(JLjava/util/List;)I

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    return p1
.end method

.method public final r()V
    .locals 1

    .line 1
    iget-object v0, p0, Ln0/G;->a:Lq0/r;

    .line 2
    .line 3
    invoke-interface {v0}, Lq0/r;->r()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final s()V
    .locals 1

    .line 1
    iget-object v0, p0, Ln0/G;->a:Lq0/r;

    .line 2
    .line 3
    invoke-interface {v0}, Lq0/r;->s()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final t(I)I
    .locals 1

    .line 1
    iget-object v0, p0, Ln0/G;->a:Lq0/r;

    .line 2
    .line 3
    invoke-interface {v0, p1}, Lq0/r;->t(I)I

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    return p1
.end method
