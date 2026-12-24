.class public final synthetic LY/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:I

.field public final synthetic i:Ljava/lang/Object;

.field public final synthetic j:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;I)V
    .locals 0

    .line 1
    iput p4, p0, LY/g;->g:I

    iput-object p1, p0, LY/g;->i:Ljava/lang/Object;

    iput p2, p0, LY/g;->h:I

    iput-object p3, p0, LY/g;->j:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 1
    iget v0, p0, LY/g;->g:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, LY/g;->i:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v0, Lf1/a;

    .line 9
    .line 10
    iget-object v0, v0, Lf1/a;->b:Lf1/e;

    .line 11
    .line 12
    iget v1, p0, LY/g;->h:I

    .line 13
    .line 14
    iget-object v2, p0, LY/g;->j:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast v2, Ljava/io/Serializable;

    .line 17
    .line 18
    invoke-interface {v0, v1, v2}, Lf1/e;->n(ILjava/io/Serializable;)V

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    :pswitch_0
    iget-object v0, p0, LY/g;->i:Ljava/lang/Object;

    .line 23
    .line 24
    check-cast v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 25
    .line 26
    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 31
    .line 32
    .line 33
    move-result v1

    .line 34
    if-eqz v1, :cond_2

    .line 35
    .line 36
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v1

    .line 40
    check-cast v1, LY/j;

    .line 41
    .line 42
    iget-boolean v2, v1, LY/j;->d:Z

    .line 43
    .line 44
    if-nez v2, :cond_0

    .line 45
    .line 46
    const/4 v2, -0x1

    .line 47
    iget v3, p0, LY/g;->h:I

    .line 48
    .line 49
    if-eq v3, v2, :cond_1

    .line 50
    .line 51
    iget-object v2, v1, LY/j;->b:LV/l;

    .line 52
    .line 53
    invoke-virtual {v2, v3}, LV/l;->a(I)V

    .line 54
    .line 55
    .line 56
    :cond_1
    const/4 v2, 0x1

    .line 57
    iput-boolean v2, v1, LY/j;->c:Z

    .line 58
    .line 59
    iget-object v2, p0, LY/g;->j:Ljava/lang/Object;

    .line 60
    .line 61
    check-cast v2, LY/h;

    .line 62
    .line 63
    iget-object v1, v1, LY/j;->a:Ljava/lang/Object;

    .line 64
    .line 65
    invoke-interface {v2, v1}, LY/h;->b(Ljava/lang/Object;)V

    .line 66
    .line 67
    .line 68
    goto :goto_0

    .line 69
    :cond_2
    return-void

    .line 70
    nop

    .line 71
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
