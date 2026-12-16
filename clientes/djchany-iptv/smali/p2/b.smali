.class public final synthetic Lp2/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LY1/q;


# instance fields
.field public final synthetic g:Lp2/d;

.field public final synthetic h:Lp2/c;


# direct methods
.method public synthetic constructor <init>(Lp2/d;Lp2/c;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lp2/b;->g:Lp2/d;

    iput-object p2, p0, Lp2/b;->h:Lp2/c;

    return-void
.end method


# virtual methods
.method public final f(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/Throwable;

    .line 2
    .line 3
    check-cast p2, LM1/k;

    .line 4
    .line 5
    check-cast p3, LQ1/i;

    .line 6
    .line 7
    sget-object p1, Lp2/d;->h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 8
    .line 9
    iget-object p2, p0, Lp2/b;->h:Lp2/c;

    .line 10
    .line 11
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    .line 13
    .line 14
    iget-object p2, p0, Lp2/b;->g:Lp2/d;

    .line 15
    .line 16
    const/4 p3, 0x0

    .line 17
    invoke-virtual {p1, p2, p3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {p2, p3}, Lp2/d;->c(Ljava/lang/Object;)V

    .line 21
    .line 22
    .line 23
    sget-object p1, LM1/k;->a:LM1/k;

    .line 24
    .line 25
    return-object p1
.end method
