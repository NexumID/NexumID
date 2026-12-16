.class public final Lm2/o;
.super Li2/o;
.source "SourceFile"

# interfaces
.implements Li2/z;


# instance fields
.field public final synthetic i:Li2/z;

.field public final j:Li2/o;

.field public final k:Ljava/lang/String;


# direct methods
.method public constructor <init>(Li2/o;Ljava/lang/String;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Li2/o;-><init>()V

    .line 2
    .line 3
    .line 4
    instance-of v0, p1, Li2/z;

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    move-object v0, p1

    .line 9
    check-cast v0, Li2/z;

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    const/4 v0, 0x0

    .line 13
    :goto_0
    if-nez v0, :cond_1

    .line 14
    .line 15
    sget-object v0, Li2/w;->a:Li2/z;

    .line 16
    .line 17
    :cond_1
    iput-object v0, p0, Lm2/o;->i:Li2/z;

    .line 18
    .line 19
    iput-object p1, p0, Lm2/o;->j:Li2/o;

    .line 20
    .line 21
    iput-object p2, p0, Lm2/o;->k:Ljava/lang/String;

    .line 22
    .line 23
    return-void
.end method


# virtual methods
.method public final c(JLi2/g;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lm2/o;->i:Li2/z;

    .line 2
    .line 3
    invoke-interface {v0, p1, p2, p3}, Li2/z;->c(JLi2/g;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final j(LQ1/i;Ljava/lang/Runnable;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lm2/o;->j:Li2/o;

    .line 2
    .line 3
    invoke-virtual {v0, p1, p2}, Li2/o;->j(LQ1/i;Ljava/lang/Runnable;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final n(LQ1/i;)Z
    .locals 1

    .line 1
    iget-object v0, p0, Lm2/o;->j:Li2/o;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Li2/o;->n(LQ1/i;)Z

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    return p1
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lm2/o;->k:Ljava/lang/String;

    .line 2
    .line 3
    return-object v0
.end method
