.class public final LB1/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lq2/e;
.implements LY1/l;


# instance fields
.field public final g:Lu2/j;

.field public final h:Li2/g;


# direct methods
.method public constructor <init>(Lu2/j;Li2/g;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, LB1/g;->g:Lu2/j;

    .line 5
    .line 6
    iput-object p2, p0, LB1/g;->h:Li2/g;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/Throwable;

    .line 2
    .line 3
    :try_start_0
    iget-object p1, p0, LB1/g;->g:Lu2/j;

    .line 4
    .line 5
    invoke-virtual {p1}, Lu2/j;->d()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 6
    .line 7
    .line 8
    :catchall_0
    sget-object p1, LM1/k;->a:LM1/k;

    .line 9
    .line 10
    return-object p1
.end method

.method public final g(Lq2/v;)V
    .locals 1

    .line 1
    iget-object v0, p0, LB1/g;->h:Li2/g;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Li2/g;->i(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final m(Lu2/j;Ljava/io/IOException;)V
    .locals 0

    .line 1
    iget-boolean p1, p1, Lu2/j;->s:Z

    .line 2
    .line 3
    if-nez p1, :cond_0

    .line 4
    .line 5
    iget-object p1, p0, LB1/g;->h:Li2/g;

    .line 6
    .line 7
    invoke-static {p2}, Ly2/l;->x(Ljava/lang/Throwable;)LM1/f;

    .line 8
    .line 9
    .line 10
    move-result-object p2

    .line 11
    invoke-virtual {p1, p2}, Li2/g;->i(Ljava/lang/Object;)V

    .line 12
    .line 13
    .line 14
    :cond_0
    return-void
.end method
