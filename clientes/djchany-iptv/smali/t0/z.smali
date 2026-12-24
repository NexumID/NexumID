.class public final synthetic Lt0/z;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic g:Lf0/i;

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:J


# direct methods
.method public synthetic constructor <init>(Lf0/i;Ljava/lang/Object;J)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt0/z;->g:Lf0/i;

    iput-object p2, p0, Lt0/z;->h:Ljava/lang/Object;

    iput-wide p3, p0, Lt0/z;->i:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 1
    iget-object v0, p0, Lt0/z;->g:Lf0/i;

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
    iget-object v1, v0, Ld0/D;->r:Le0/e;

    .line 13
    .line 14
    invoke-virtual {v1}, Le0/e;->K()Le0/a;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    new-instance v3, LA0/a;

    .line 19
    .line 20
    iget-wide v4, p0, Lt0/z;->i:J

    .line 21
    .line 22
    iget-object v6, p0, Lt0/z;->h:Ljava/lang/Object;

    .line 23
    .line 24
    invoke-direct {v3, v2, v6, v4, v5}, LA0/a;-><init>(Le0/a;Ljava/lang/Object;J)V

    .line 25
    .line 26
    .line 27
    const/16 v4, 0x1a

    .line 28
    .line 29
    invoke-virtual {v1, v2, v4, v3}, Le0/e;->L(Le0/a;ILY/h;)V

    .line 30
    .line 31
    .line 32
    iget-object v1, v0, Ld0/D;->P:Ljava/lang/Object;

    .line 33
    .line 34
    if-ne v1, v6, :cond_0

    .line 35
    .line 36
    new-instance v1, LE/j;

    .line 37
    .line 38
    const/16 v2, 0xb

    .line 39
    .line 40
    invoke-direct {v1, v2}, LE/j;-><init>(I)V

    .line 41
    .line 42
    .line 43
    iget-object v0, v0, Ld0/D;->l:LY/k;

    .line 44
    .line 45
    invoke-virtual {v0, v4, v1}, LY/k;->e(ILY/h;)V

    .line 46
    .line 47
    .line 48
    :cond_0
    return-void
.end method
