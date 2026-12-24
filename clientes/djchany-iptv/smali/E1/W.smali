.class public final LE1/W;
.super LS1/h;
.source "SourceFile"

# interfaces
.implements LY1/p;


# instance fields
.field public final synthetic k:Lcom/djchany/iptv/ui/SearchActivity;

.field public final synthetic l:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Lcom/djchany/iptv/ui/SearchActivity;Ljava/util/ArrayList;LQ1/d;)V
    .locals 0

    .line 1
    iput-object p1, p0, LE1/W;->k:Lcom/djchany/iptv/ui/SearchActivity;

    .line 2
    .line 3
    iput-object p2, p0, LE1/W;->l:Ljava/util/ArrayList;

    .line 4
    .line 5
    const/4 p1, 0x2

    .line 6
    invoke-direct {p0, p1, p3}, LS1/h;-><init>(ILQ1/d;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Li2/r;

    .line 2
    .line 3
    check-cast p2, LQ1/d;

    .line 4
    .line 5
    invoke-virtual {p0, p2, p1}, LE1/W;->k(LQ1/d;Ljava/lang/Object;)LQ1/d;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    check-cast p1, LE1/W;

    .line 10
    .line 11
    sget-object p2, LM1/k;->a:LM1/k;

    .line 12
    .line 13
    invoke-virtual {p1, p2}, LE1/W;->l(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    return-object p1
.end method

.method public final k(LQ1/d;Ljava/lang/Object;)LQ1/d;
    .locals 2

    .line 1
    new-instance p2, LE1/W;

    .line 2
    .line 3
    iget-object v0, p0, LE1/W;->l:Ljava/util/ArrayList;

    .line 4
    .line 5
    iget-object v1, p0, LE1/W;->k:Lcom/djchany/iptv/ui/SearchActivity;

    .line 6
    .line 7
    invoke-direct {p2, v1, v0, p1}, LE1/W;-><init>(Lcom/djchany/iptv/ui/SearchActivity;Ljava/util/ArrayList;LQ1/d;)V

    .line 8
    .line 9
    .line 10
    return-object p2
.end method

.method public final l(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    .line 1
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 2
    .line 3
    .line 4
    new-instance p1, LM1/i;

    .line 5
    .line 6
    iget-object v0, p0, LE1/W;->k:Lcom/djchany/iptv/ui/SearchActivity;

    .line 7
    .line 8
    iget-object v1, v0, Lcom/djchany/iptv/ui/SearchActivity;->L:Ljava/util/ArrayList;

    .line 9
    .line 10
    iget-object v2, p0, LE1/W;->l:Ljava/util/ArrayList;

    .line 11
    .line 12
    invoke-static {v2, v1}, LE1/X;->o(Ljava/util/ArrayList;Ljava/util/ArrayList;)Ljava/util/List;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    iget-object v3, v0, Lcom/djchany/iptv/ui/SearchActivity;->M:Ljava/util/ArrayList;

    .line 17
    .line 18
    invoke-static {v2, v3}, LE1/X;->o(Ljava/util/ArrayList;Ljava/util/ArrayList;)Ljava/util/List;

    .line 19
    .line 20
    .line 21
    move-result-object v3

    .line 22
    iget-object v0, v0, Lcom/djchany/iptv/ui/SearchActivity;->N:Ljava/util/ArrayList;

    .line 23
    .line 24
    invoke-static {v2, v0}, LE1/X;->o(Ljava/util/ArrayList;Ljava/util/ArrayList;)Ljava/util/List;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    invoke-direct {p1, v1, v3, v0}, LM1/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 29
    .line 30
    .line 31
    return-object p1
.end method
