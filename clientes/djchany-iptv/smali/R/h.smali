.class public final LR/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv/g;
.implements Lv/h;
.implements Lu/j;
.implements Lu/k;
.implements Landroidx/lifecycle/O;
.implements Landroidx/lifecycle/u;
.implements Ld/d;
.implements Li1/e;
.implements LE/n;


# instance fields
.field public final g:Lh/l;

.field public final h:Landroid/os/Handler;

.field public final i:LR/s;

.field public final synthetic j:Lh/l;


# direct methods
.method public constructor <init>(Lh/l;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, LR/h;->j:Lh/l;

    .line 5
    .line 6
    new-instance v0, Landroid/os/Handler;

    .line 7
    .line 8
    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    .line 9
    .line 10
    .line 11
    new-instance v1, LR/s;

    .line 12
    .line 13
    invoke-direct {v1}, LR/s;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v1, p0, LR/h;->i:LR/s;

    .line 17
    .line 18
    iput-object p1, p0, LR/h;->g:Lh/l;

    .line 19
    .line 20
    iput-object v0, p0, LR/h;->h:Landroid/os/Handler;

    .line 21
    .line 22
    return-void
.end method


# virtual methods
.method public final a()Li1/d;
    .locals 1

    .line 1
    iget-object v0, p0, LR/h;->j:Lh/l;

    .line 2
    .line 3
    iget-object v0, v0, Lb/l;->j:Ld0/b;

    .line 4
    .line 5
    iget-object v0, v0, Ld0/b;->c:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v0, Li1/d;

    .line 8
    .line 9
    return-object v0
.end method

.method public final c()Landroidx/lifecycle/N;
    .locals 1

    .line 1
    iget-object v0, p0, LR/h;->j:Lh/l;

    .line 2
    .line 3
    invoke-virtual {v0}, Lb/l;->c()Landroidx/lifecycle/N;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    return-object v0
.end method

.method public final d()LB0/e;
    .locals 1

    .line 1
    iget-object v0, p0, LR/h;->j:Lh/l;

    .line 2
    .line 3
    iget-object v0, v0, Lh/l;->z:Landroidx/lifecycle/w;

    .line 4
    .line 5
    return-object v0
.end method
