.class public final Li2/k;
.super Li2/W;
.source "SourceFile"

# interfaces
.implements Li2/j;


# instance fields
.field public final k:Li2/a0;


# direct methods
.method public constructor <init>(Li2/a0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lm2/j;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Li2/k;->k:Li2/a0;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final c(Ljava/lang/Throwable;)Z
    .locals 1

    .line 1
    invoke-virtual {p0}, Li2/W;->j()Li2/a0;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p1}, Li2/a0;->s(Ljava/lang/Throwable;)Z

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    return p1
.end method

.method public final k()Z
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    return v0
.end method

.method public final l(Ljava/lang/Throwable;)V
    .locals 1

    .line 1
    invoke-virtual {p0}, Li2/W;->j()Li2/a0;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    iget-object v0, p0, Li2/k;->k:Li2/a0;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Li2/a0;->p(Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    return-void
.end method
