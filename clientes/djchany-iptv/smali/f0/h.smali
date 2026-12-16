.class public final synthetic Lf0/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic g:Lf0/i;

.field public final synthetic h:Z


# direct methods
.method public synthetic constructor <init>(Lf0/i;Z)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf0/h;->g:Lf0/i;

    iput-boolean p2, p0, Lf0/h;->h:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 1
    iget-object v0, p0, Lf0/h;->g:Lf0/i;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    sget v1, LY/x;->a:I

    .line 7
    .line 8
    iget-object v0, v0, Lf0/i;->c:Ld0/A;

    .line 9
    .line 10
    iget-object v0, v0, Ld0/A;->g:Ld0/D;

    .line 11
    .line 12
    iget-boolean v1, v0, Ld0/D;->Z:Z

    .line 13
    .line 14
    iget-boolean v2, p0, Lf0/h;->h:Z

    .line 15
    .line 16
    if-ne v1, v2, :cond_0

    .line 17
    .line 18
    goto :goto_0

    .line 19
    :cond_0
    iput-boolean v2, v0, Ld0/D;->Z:Z

    .line 20
    .line 21
    new-instance v1, Ld0/x;

    .line 22
    .line 23
    const/4 v3, 0x1

    .line 24
    invoke-direct {v1, v3, v2}, Ld0/x;-><init>(IZ)V

    .line 25
    .line 26
    .line 27
    const/16 v2, 0x17

    .line 28
    .line 29
    iget-object v0, v0, Ld0/D;->l:LY/k;

    .line 30
    .line 31
    invoke-virtual {v0, v2, v1}, LY/k;->e(ILY/h;)V

    .line 32
    .line 33
    .line 34
    :goto_0
    return-void
.end method
