.class public final Lo2/d;
.super Li2/K;
.source "SourceFile"

# interfaces
.implements Ljava/util/concurrent/Executor;


# static fields
.field public static final i:Lo2/d;

.field public static final j:Li2/o;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 1
    new-instance v0, Lo2/d;

    .line 2
    .line 3
    invoke-direct {v0}, Li2/o;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lo2/d;->i:Lo2/d;

    .line 7
    .line 8
    sget-object v0, Lo2/l;->i:Lo2/l;

    .line 9
    .line 10
    sget v1, Lm2/t;->a:I

    .line 11
    .line 12
    const/16 v2, 0x40

    .line 13
    .line 14
    if-ge v2, v1, :cond_0

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    const/16 v1, 0x40

    .line 18
    .line 19
    :goto_0
    const/16 v2, 0xc

    .line 20
    .line 21
    const-string v3, "kotlinx.coroutines.io.parallelism"

    .line 22
    .line 23
    const/4 v4, 0x0

    .line 24
    invoke-static {v3, v1, v4, v4, v2}, Lm2/a;->h(Ljava/lang/String;IIII)I

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    const/4 v2, 0x0

    .line 29
    invoke-virtual {v0, v1, v2}, Lo2/l;->u(ILjava/lang/String;)Li2/o;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    sput-object v0, Lo2/d;->j:Li2/o;

    .line 34
    .line 35
    return-void
.end method


# virtual methods
.method public final close()V
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 2
    .line 3
    const-string v1, "Cannot be invoked on Dispatchers.IO"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    throw v0
.end method

.method public final execute(Ljava/lang/Runnable;)V
    .locals 1

    .line 1
    sget-object v0, LQ1/j;->g:LQ1/j;

    .line 2
    .line 3
    invoke-virtual {p0, v0, p1}, Lo2/d;->j(LQ1/i;Ljava/lang/Runnable;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final j(LQ1/i;Ljava/lang/Runnable;)V
    .locals 1

    .line 1
    sget-object v0, Lo2/d;->j:Li2/o;

    .line 2
    .line 3
    invoke-virtual {v0, p1, p2}, Li2/o;->j(LQ1/i;Ljava/lang/Runnable;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    .line 1
    const-string v0, "Dispatchers.IO"

    .line 2
    .line 3
    return-object v0
.end method

.method public final u(ILjava/lang/String;)Li2/o;
    .locals 1

    .line 1
    const/4 p1, 0x1

    .line 2
    sget-object v0, Lo2/l;->i:Lo2/l;

    .line 3
    .line 4
    invoke-virtual {v0, p1, p2}, Lo2/l;->u(ILjava/lang/String;)Li2/o;

    .line 5
    .line 6
    .line 7
    move-result-object p1

    .line 8
    return-object p1
.end method
