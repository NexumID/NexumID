.class public final Lh/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lc/b;


# instance fields
.field public final synthetic a:Lh/l;


# direct methods
.method public constructor <init>(Lh/l;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lh/k;->a:Lh/l;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final a(Lb/l;)V
    .locals 2

    .line 1
    iget-object p1, p0, Lh/k;->a:Lh/l;

    .line 2
    .line 3
    invoke-virtual {p1}, Lh/l;->g()Lh/r;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {v0}, Lh/r;->b()V

    .line 8
    .line 9
    .line 10
    iget-object p1, p1, Lb/l;->j:Ld0/b;

    .line 11
    .line 12
    iget-object p1, p1, Ld0/b;->c:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast p1, Li1/d;

    .line 15
    .line 16
    const-string v1, "androidx:appcompat"

    .line 17
    .line 18
    invoke-virtual {p1, v1}, Li1/d;->c(Ljava/lang/String;)Landroid/os/Bundle;

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0}, Lh/r;->d()V

    .line 22
    .line 23
    .line 24
    return-void
.end method
