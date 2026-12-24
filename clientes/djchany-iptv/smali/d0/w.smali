.class public final synthetic Ld0/w;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LY/i;
.implements LY/h;


# instance fields
.field public final synthetic g:Ld0/D;


# direct methods
.method public synthetic constructor <init>(Ld0/D;)V
    .locals 0

    .line 1
    iput-object p1, p0, Ld0/w;->g:Ld0/D;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public b(Ljava/lang/Object;)V
    .locals 1

    .line 1
    check-cast p1, LV/L;

    .line 2
    .line 3
    iget-object v0, p0, Ld0/w;->g:Ld0/D;

    .line 4
    .line 5
    iget-object v0, v0, Ld0/D;->N:LV/J;

    .line 6
    .line 7
    invoke-interface {p1, v0}, LV/L;->v(LV/J;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public c(Ljava/lang/Object;LV/m;)V
    .locals 1

    .line 1
    check-cast p1, LV/L;

    .line 2
    .line 3
    iget-object v0, p0, Ld0/w;->g:Ld0/D;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    new-instance v0, LV/K;

    .line 9
    .line 10
    invoke-direct {v0, p2}, LV/K;-><init>(LV/m;)V

    .line 11
    .line 12
    .line 13
    invoke-interface {p1, v0}, LV/L;->k(LV/K;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method
