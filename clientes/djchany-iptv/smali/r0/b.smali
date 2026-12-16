.class public final synthetic Lr0/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic g:Lr0/c;

.field public final synthetic h:I

.field public final synthetic i:J

.field public final synthetic j:J


# direct methods
.method public synthetic constructor <init>(Lr0/c;IJJ)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lr0/b;->g:Lr0/c;

    iput p2, p0, Lr0/b;->h:I

    iput-wide p3, p0, Lr0/b;->i:J

    iput-wide p5, p0, Lr0/b;->j:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 10

    .line 1
    iget-object v0, p0, Lr0/b;->g:Lr0/c;

    .line 2
    .line 3
    iget-object v0, v0, Lr0/c;->b:Le0/e;

    .line 4
    .line 5
    iget-object v1, v0, Le0/e;->j:Le0/d;

    .line 6
    .line 7
    iget-object v2, v1, Le0/d;->c:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v2, LG1/G;

    .line 10
    .line 11
    invoke-virtual {v2}, Ljava/util/AbstractCollection;->isEmpty()Z

    .line 12
    .line 13
    .line 14
    move-result v2

    .line 15
    if-eqz v2, :cond_0

    .line 16
    .line 17
    const/4 v1, 0x0

    .line 18
    goto :goto_0

    .line 19
    :cond_0
    iget-object v1, v1, Le0/d;->c:Ljava/lang/Object;

    .line 20
    .line 21
    check-cast v1, LG1/G;

    .line 22
    .line 23
    invoke-static {v1}, LG1/q;->i(Ljava/lang/Iterable;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    check-cast v1, Ln0/A;

    .line 28
    .line 29
    :goto_0
    invoke-virtual {v0, v1}, Le0/e;->I(Ln0/A;)Le0/a;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    new-instance v9, LS0/k;

    .line 34
    .line 35
    iget-wide v5, p0, Lr0/b;->i:J

    .line 36
    .line 37
    iget-wide v7, p0, Lr0/b;->j:J

    .line 38
    .line 39
    iget v4, p0, Lr0/b;->h:I

    .line 40
    .line 41
    move-object v2, v9

    .line 42
    move-object v3, v1

    .line 43
    invoke-direct/range {v2 .. v8}, LS0/k;-><init>(Le0/a;IJJ)V

    .line 44
    .line 45
    .line 46
    const/16 v2, 0x3ee

    .line 47
    .line 48
    invoke-virtual {v0, v1, v2, v9}, Le0/e;->L(Le0/a;ILY/h;)V

    .line 49
    .line 50
    .line 51
    return-void
.end method
