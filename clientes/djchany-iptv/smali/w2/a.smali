.class public abstract Lw2/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LD2/H;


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
    iput-object p1, p0, Lw2/a;->i:Lu2/p;

    .line 5
    .line 6
    new-instance v0, LD2/q;

    .line 7
    .line 8
    iget-object p1, p1, Lu2/p;->d:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast p1, LD2/B;

    .line 11
    .line 12
    iget-object p1, p1, LD2/B;->g:LD2/H;

    .line 13
    .line 14
    invoke-interface {p1}, LD2/H;->b()LD2/J;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    invoke-direct {v0, p1}, LD2/q;-><init>(LD2/J;)V

    .line 19
    .line 20
    .line 21
    iput-object v0, p0, Lw2/a;->g:LD2/q;

    .line 22
    .line 23
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 5

    .line 1
    iget-object v0, p0, Lw2/a;->i:Lu2/p;

    .line 2
    .line 3
    iget v1, v0, Lu2/p;->a:I

    .line 4
    .line 5
    const/4 v2, 0x6

    .line 6
    if-ne v1, v2, :cond_0

    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    const/4 v3, 0x5

    .line 10
    if-ne v1, v3, :cond_1

    .line 11
    .line 12
    iget-object v1, p0, Lw2/a;->g:LD2/q;

    .line 13
    .line 14
    iget-object v3, v1, LD2/q;->e:LD2/J;

    .line 15
    .line 16
    sget-object v4, LD2/J;->d:LD2/I;

    .line 17
    .line 18
    iput-object v4, v1, LD2/q;->e:LD2/J;

    .line 19
    .line 20
    invoke-virtual {v3}, LD2/J;->a()LD2/J;

    .line 21
    .line 22
    .line 23
    invoke-virtual {v3}, LD2/J;->b()LD2/J;

    .line 24
    .line 25
    .line 26
    iput v2, v0, Lu2/p;->a:I

    .line 27
    .line 28
    return-void

    .line 29
    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 30
    .line 31
    new-instance v2, Ljava/lang/StringBuilder;

    .line 32
    .line 33
    const-string v3, "state: "

    .line 34
    .line 35
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    iget v0, v0, Lu2/p;->a:I

    .line 39
    .line 40
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    throw v1
.end method

.method public final b()LD2/J;
    .locals 1

    .line 1
    iget-object v0, p0, Lw2/a;->g:LD2/q;

    .line 2
    .line 3
    return-object v0
.end method

.method public g(LD2/h;J)J
    .locals 2

    .line 1
    iget-object v0, p0, Lw2/a;->i:Lu2/p;

    .line 2
    .line 3
    const-string v1, "sink"

    .line 4
    .line 5
    invoke-static {p1, v1}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    :try_start_0
    iget-object v1, v0, Lu2/p;->d:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast v1, LD2/B;

    .line 11
    .line 12
    invoke-virtual {v1, p1, p2, p3}, LD2/B;->g(LD2/h;J)J

    .line 13
    .line 14
    .line 15
    move-result-wide p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 16
    return-wide p1

    .line 17
    :catch_0
    move-exception p1

    .line 18
    iget-object p2, v0, Lu2/p;->c:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast p2, Lu2/m;

    .line 21
    .line 22
    invoke-virtual {p2}, Lu2/m;->l()V

    .line 23
    .line 24
    .line 25
    invoke-virtual {p0}, Lw2/a;->a()V

    .line 26
    .line 27
    .line 28
    throw p1
.end method
