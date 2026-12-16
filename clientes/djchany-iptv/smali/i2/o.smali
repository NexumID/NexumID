.class public abstract Li2/o;
.super LQ1/a;
.source "SourceFile"

# interfaces
.implements LQ1/f;


# static fields
.field public static final h:Li2/n;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    new-instance v0, Li2/n;

    .line 2
    .line 3
    sget-object v1, LQ1/e;->g:LQ1/e;

    .line 4
    .line 5
    new-instance v2, LD1/b;

    .line 6
    .line 7
    const/4 v3, 0x7

    .line 8
    invoke-direct {v2, v3}, LD1/b;-><init>(I)V

    .line 9
    .line 10
    .line 11
    invoke-direct {v0, v1, v2}, Li2/n;-><init>(LQ1/h;LY1/l;)V

    .line 12
    .line 13
    .line 14
    sput-object v0, Li2/o;->h:Li2/n;

    .line 15
    .line 16
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    sget-object v0, LQ1/e;->g:LQ1/e;

    .line 2
    .line 3
    invoke-direct {p0, v0}, LQ1/a;-><init>(LQ1/h;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final f(LQ1/h;)LQ1/i;
    .locals 3

    .line 1
    const-string v0, "key"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    instance-of v0, p1, Li2/n;

    .line 7
    .line 8
    sget-object v1, LQ1/j;->g:LQ1/j;

    .line 9
    .line 10
    if-eqz v0, :cond_2

    .line 11
    .line 12
    check-cast p1, Li2/n;

    .line 13
    .line 14
    iget-object v0, p0, LQ1/a;->g:LQ1/h;

    .line 15
    .line 16
    if-eq v0, p1, :cond_0

    .line 17
    .line 18
    iget-object v2, p1, Li2/n;->h:LQ1/h;

    .line 19
    .line 20
    if-ne v2, v0, :cond_1

    .line 21
    .line 22
    :cond_0
    iget-object p1, p1, Li2/n;->g:LY1/l;

    .line 23
    .line 24
    invoke-interface {p1, p0}, LY1/l;->b(Ljava/lang/Object;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    check-cast p1, LQ1/g;

    .line 29
    .line 30
    if-eqz p1, :cond_1

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_1
    move-object v1, p0

    .line 34
    goto :goto_0

    .line 35
    :cond_2
    sget-object v0, LQ1/e;->g:LQ1/e;

    .line 36
    .line 37
    if-ne v0, p1, :cond_1

    .line 38
    .line 39
    :goto_0
    return-object v1
.end method

.method public abstract j(LQ1/i;Ljava/lang/Runnable;)V
.end method

.method public final l(LQ1/h;)LQ1/g;
    .locals 3

    .line 1
    const-string v0, "key"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    instance-of v0, p1, Li2/n;

    .line 7
    .line 8
    const/4 v1, 0x0

    .line 9
    if-eqz v0, :cond_1

    .line 10
    .line 11
    check-cast p1, Li2/n;

    .line 12
    .line 13
    iget-object v0, p0, LQ1/a;->g:LQ1/h;

    .line 14
    .line 15
    if-eq v0, p1, :cond_0

    .line 16
    .line 17
    iget-object v2, p1, Li2/n;->h:LQ1/h;

    .line 18
    .line 19
    if-ne v2, v0, :cond_2

    .line 20
    .line 21
    :cond_0
    iget-object p1, p1, Li2/n;->g:LY1/l;

    .line 22
    .line 23
    invoke-interface {p1, p0}, LY1/l;->b(Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    check-cast p1, LQ1/g;

    .line 28
    .line 29
    instance-of v0, p1, LQ1/g;

    .line 30
    .line 31
    if-eqz v0, :cond_2

    .line 32
    .line 33
    move-object v1, p1

    .line 34
    goto :goto_0

    .line 35
    :cond_1
    sget-object v0, LQ1/e;->g:LQ1/e;

    .line 36
    .line 37
    if-ne v0, p1, :cond_2

    .line 38
    .line 39
    move-object v1, p0

    .line 40
    :cond_2
    :goto_0
    return-object v1
.end method

.method public n(LQ1/i;)Z
    .locals 0

    .line 1
    instance-of p1, p0, Li2/k0;

    .line 2
    .line 3
    xor-int/lit8 p1, p1, 0x1

    .line 4
    .line 5
    return p1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 15
    .line 16
    .line 17
    const/16 v1, 0x40

    .line 18
    .line 19
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 20
    .line 21
    .line 22
    invoke-static {p0}, Li2/u;->f(Ljava/lang/Object;)Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 27
    .line 28
    .line 29
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    return-object v0
.end method

.method public u(ILjava/lang/String;)Li2/o;
    .locals 1

    .line 1
    invoke-static {p1}, Lm2/a;->a(I)V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lm2/g;

    .line 5
    .line 6
    invoke-direct {v0, p0, p1, p2}, Lm2/g;-><init>(Li2/o;ILjava/lang/String;)V

    .line 7
    .line 8
    .line 9
    return-object v0
.end method
