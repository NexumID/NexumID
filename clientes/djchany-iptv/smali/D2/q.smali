.class public final LD2/q;
.super LD2/J;
.source "SourceFile"


# instance fields
.field public e:LD2/J;


# direct methods
.method public constructor <init>(LD2/J;)V
    .locals 1

    .line 1
    const-string v0, "delegate"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object p1, p0, LD2/q;->e:LD2/J;

    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public final a()LD2/J;
    .locals 1

    .line 1
    iget-object v0, p0, LD2/q;->e:LD2/J;

    .line 2
    .line 3
    invoke-virtual {v0}, LD2/J;->a()LD2/J;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    return-object v0
.end method

.method public final b()LD2/J;
    .locals 1

    .line 1
    iget-object v0, p0, LD2/q;->e:LD2/J;

    .line 2
    .line 3
    invoke-virtual {v0}, LD2/J;->b()LD2/J;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    return-object v0
.end method

.method public final c()J
    .locals 2

    .line 1
    iget-object v0, p0, LD2/q;->e:LD2/J;

    .line 2
    .line 3
    invoke-virtual {v0}, LD2/J;->c()J

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    return-wide v0
.end method

.method public final d(J)LD2/J;
    .locals 1

    .line 1
    iget-object v0, p0, LD2/q;->e:LD2/J;

    .line 2
    .line 3
    invoke-virtual {v0, p1, p2}, LD2/J;->d(J)LD2/J;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    return-object p1
.end method

.method public final e()Z
    .locals 1

    .line 1
    iget-object v0, p0, LD2/q;->e:LD2/J;

    .line 2
    .line 3
    invoke-virtual {v0}, LD2/J;->e()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    return v0
.end method

.method public final f()V
    .locals 1

    .line 1
    iget-object v0, p0, LD2/q;->e:LD2/J;

    .line 2
    .line 3
    invoke-virtual {v0}, LD2/J;->f()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final g(JLjava/util/concurrent/TimeUnit;)LD2/J;
    .locals 1

    .line 1
    const-string v0, "unit"

    .line 2
    .line 3
    invoke-static {p3, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, LD2/q;->e:LD2/J;

    .line 7
    .line 8
    invoke-virtual {v0, p1, p2, p3}, LD2/J;->g(JLjava/util/concurrent/TimeUnit;)LD2/J;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    return-object p1
.end method
