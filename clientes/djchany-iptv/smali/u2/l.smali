.class public final Lu2/l;
.super LZ1/h;
.source "SourceFile"

# interfaces
.implements LY1/a;


# instance fields
.field public final synthetic h:Lq2/f;

.field public final synthetic i:Lq2/k;

.field public final synthetic j:Lq2/a;


# direct methods
.method public constructor <init>(Lq2/f;Lq2/k;Lq2/a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lu2/l;->h:Lq2/f;

    .line 2
    .line 3
    iput-object p2, p0, Lu2/l;->i:Lq2/k;

    .line 4
    .line 5
    iput-object p3, p0, Lu2/l;->j:Lq2/a;

    .line 6
    .line 7
    const/4 p1, 0x0

    .line 8
    invoke-direct {p0, p1}, LZ1/h;-><init>(I)V

    .line 9
    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .locals 3

    .line 1
    iget-object v0, p0, Lu2/l;->h:Lq2/f;

    .line 2
    .line 3
    iget-object v0, v0, Lq2/f;->b:Ly2/l;

    .line 4
    .line 5
    invoke-static {v0}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, Lu2/l;->i:Lq2/k;

    .line 9
    .line 10
    invoke-virtual {v1}, Lq2/k;->a()Ljava/util/List;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    iget-object v2, p0, Lu2/l;->j:Lq2/a;

    .line 15
    .line 16
    iget-object v2, v2, Lq2/a;->h:Lq2/n;

    .line 17
    .line 18
    iget-object v2, v2, Lq2/n;->d:Ljava/lang/String;

    .line 19
    .line 20
    invoke-virtual {v0, v1, v2}, Ly2/l;->u(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    return-object v0
.end method
