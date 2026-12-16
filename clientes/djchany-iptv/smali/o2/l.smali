.class public final Lo2/l;
.super Li2/o;
.source "SourceFile"


# static fields
.field public static final i:Lo2/l;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lo2/l;

    .line 2
    .line 3
    invoke-direct {v0}, Li2/o;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lo2/l;->i:Lo2/l;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final j(LQ1/i;Ljava/lang/Runnable;)V
    .locals 2

    .line 1
    sget-object p1, Lo2/e;->j:Lo2/e;

    .line 2
    .line 3
    iget-object p1, p1, Lo2/h;->i:Lo2/c;

    .line 4
    .line 5
    const/4 v0, 0x1

    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-virtual {p1, p2, v0, v1}, Lo2/c;->c(Ljava/lang/Runnable;ZZ)V

    .line 8
    .line 9
    .line 10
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
    invoke-static {p1}, Lm2/a;->a(I)V

    .line 2
    .line 3
    .line 4
    sget v0, Lo2/k;->d:I

    .line 5
    .line 6
    if-lt p1, v0, :cond_1

    .line 7
    .line 8
    if-eqz p2, :cond_0

    .line 9
    .line 10
    new-instance p1, Lm2/o;

    .line 11
    .line 12
    invoke-direct {p1, p0, p2}, Lm2/o;-><init>(Li2/o;Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    move-object p1, p0

    .line 17
    :goto_0
    return-object p1

    .line 18
    :cond_1
    invoke-super {p0, p1, p2}, Li2/o;->u(ILjava/lang/String;)Li2/o;

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    return-object p1
.end method
