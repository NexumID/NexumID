.class public final LQ1/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LQ1/i;
.implements Ljava/io/Serializable;


# static fields
.field public static final g:LQ1/j;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, LQ1/j;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, LQ1/j;->g:LQ1/j;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;LY1/p;)Ljava/lang/Object;
    .locals 0

    .line 1
    return-object p1
.end method

.method public final f(LQ1/h;)LQ1/i;
    .locals 1

    .line 1
    const-string v0, "key"

    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public final hashCode()I
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    return v0
.end method

.method public final k(LQ1/i;)LQ1/i;
    .locals 1

    .line 1
    const-string v0, "context"

    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public final l(LQ1/h;)LQ1/g;
    .locals 1

    .line 1
    const-string v0, "key"

    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    .line 1
    const-string v0, "EmptyCoroutineContext"

    .line 2
    .line 3
    return-object v0
.end method
