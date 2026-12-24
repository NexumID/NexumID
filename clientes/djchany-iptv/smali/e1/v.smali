.class public final Le1/v;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public constructor <init>(LE/i0;Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x3

    iput v0, p0, Le1/v;->a:I

    .line 2
    iput-object p1, p0, Le1/v;->b:Ljava/lang/Object;

    iput-object p2, p0, Le1/v;->c:Ljava/lang/Object;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Le1/w;Le1/r;I)V
    .locals 0

    .line 1
    iput p3, p0, Le1/v;->a:I

    iput-object p1, p0, Le1/v;->c:Ljava/lang/Object;

    iput-object p2, p0, Le1/v;->b:Ljava/lang/Object;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 1

    .line 1
    iget v0, p0, Le1/v;->a:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationCancel(Landroid/animation/Animator;)V

    .line 7
    .line 8
    .line 9
    return-void

    .line 10
    :pswitch_0
    iget-object p1, p0, Le1/v;->b:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast p1, LE/i0;

    .line 13
    .line 14
    invoke-interface {p1}, LE/i0;->c()V

    .line 15
    .line 16
    .line 17
    return-void

    .line 18
    nop

    .line 19
    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_0
    .end packed-switch
.end method

.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    .line 1
    iget p1, p0, Le1/v;->a:I

    .line 2
    .line 3
    packed-switch p1, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object p1, p0, Le1/v;->b:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast p1, LE/i0;

    .line 9
    .line 10
    invoke-interface {p1}, LE/i0;->b()V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :pswitch_0
    const/4 p1, 0x2

    .line 15
    iget-object v0, p0, Le1/v;->c:Ljava/lang/Object;

    .line 16
    .line 17
    check-cast v0, Le1/w;

    .line 18
    .line 19
    invoke-virtual {v0, p1}, Le1/w;->i(I)V

    .line 20
    .line 21
    .line 22
    iget-boolean p1, v0, Le1/w;->B:Z

    .line 23
    .line 24
    if-eqz p1, :cond_0

    .line 25
    .line 26
    iget-object p1, v0, Le1/w;->s:Le1/s;

    .line 27
    .line 28
    iget-object v1, p0, Le1/v;->b:Ljava/lang/Object;

    .line 29
    .line 30
    check-cast v1, Le1/r;

    .line 31
    .line 32
    invoke-virtual {v1, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 33
    .line 34
    .line 35
    const/4 p1, 0x0

    .line 36
    iput-boolean p1, v0, Le1/w;->B:Z

    .line 37
    .line 38
    :cond_0
    return-void

    .line 39
    :pswitch_1
    const/4 p1, 0x2

    .line 40
    iget-object v0, p0, Le1/v;->c:Ljava/lang/Object;

    .line 41
    .line 42
    check-cast v0, Le1/w;

    .line 43
    .line 44
    invoke-virtual {v0, p1}, Le1/w;->i(I)V

    .line 45
    .line 46
    .line 47
    iget-boolean p1, v0, Le1/w;->B:Z

    .line 48
    .line 49
    if-eqz p1, :cond_1

    .line 50
    .line 51
    iget-object p1, v0, Le1/w;->s:Le1/s;

    .line 52
    .line 53
    iget-object v1, p0, Le1/v;->b:Ljava/lang/Object;

    .line 54
    .line 55
    check-cast v1, Le1/r;

    .line 56
    .line 57
    invoke-virtual {v1, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 58
    .line 59
    .line 60
    const/4 p1, 0x0

    .line 61
    iput-boolean p1, v0, Le1/w;->B:Z

    .line 62
    .line 63
    :cond_1
    return-void

    .line 64
    :pswitch_2
    const/4 p1, 0x1

    .line 65
    iget-object v0, p0, Le1/v;->c:Ljava/lang/Object;

    .line 66
    .line 67
    check-cast v0, Le1/w;

    .line 68
    .line 69
    invoke-virtual {v0, p1}, Le1/w;->i(I)V

    .line 70
    .line 71
    .line 72
    iget-boolean p1, v0, Le1/w;->B:Z

    .line 73
    .line 74
    if-eqz p1, :cond_2

    .line 75
    .line 76
    iget-object p1, v0, Le1/w;->s:Le1/s;

    .line 77
    .line 78
    iget-object v1, p0, Le1/v;->b:Ljava/lang/Object;

    .line 79
    .line 80
    check-cast v1, Le1/r;

    .line 81
    .line 82
    invoke-virtual {v1, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 83
    .line 84
    .line 85
    const/4 p1, 0x0

    .line 86
    iput-boolean p1, v0, Le1/w;->B:Z

    .line 87
    .line 88
    :cond_2
    return-void

    .line 89
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    .line 1
    iget p1, p0, Le1/v;->a:I

    .line 2
    .line 3
    packed-switch p1, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object p1, p0, Le1/v;->b:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast p1, LE/i0;

    .line 9
    .line 10
    invoke-interface {p1}, LE/i0;->d()V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :pswitch_0
    iget-object p1, p0, Le1/v;->c:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast p1, Le1/w;

    .line 17
    .line 18
    const/4 v0, 0x3

    .line 19
    invoke-virtual {p1, v0}, Le1/w;->i(I)V

    .line 20
    .line 21
    .line 22
    return-void

    .line 23
    :pswitch_1
    iget-object p1, p0, Le1/v;->c:Ljava/lang/Object;

    .line 24
    .line 25
    check-cast p1, Le1/w;

    .line 26
    .line 27
    const/4 v0, 0x3

    .line 28
    invoke-virtual {p1, v0}, Le1/w;->i(I)V

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    :pswitch_2
    iget-object p1, p0, Le1/v;->c:Ljava/lang/Object;

    .line 33
    .line 34
    check-cast p1, Le1/w;

    .line 35
    .line 36
    const/4 v0, 0x3

    .line 37
    invoke-virtual {p1, v0}, Le1/w;->i(I)V

    .line 38
    .line 39
    .line 40
    return-void

    .line 41
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
