.class public final Lm/h;
.super Lm/v;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnKeyListener;
.implements Landroid/widget/PopupWindow$OnDismissListener;


# instance fields
.field public A:Z

.field public B:Z

.field public C:Lm/y;

.field public D:Landroid/view/ViewTreeObserver;

.field public E:Lm/w;

.field public F:Z

.field public final h:Landroid/content/Context;

.field public final i:I

.field public final j:I

.field public final k:Z

.field public final l:Landroid/os/Handler;

.field public final m:Ljava/util/ArrayList;

.field public final n:Ljava/util/ArrayList;

.field public final o:Lm/d;

.field public final p:Lm/e;

.field public final q:Lh/M;

.field public r:I

.field public s:I

.field public t:Landroid/view/View;

.field public u:Landroid/view/View;

.field public v:I

.field public w:Z

.field public x:Z

.field public y:I

.field public z:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/View;IZ)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/ArrayList;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lm/h;->m:Ljava/util/ArrayList;

    .line 10
    .line 11
    new-instance v0, Ljava/util/ArrayList;

    .line 12
    .line 13
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, Lm/h;->n:Ljava/util/ArrayList;

    .line 17
    .line 18
    new-instance v0, Lm/d;

    .line 19
    .line 20
    const/4 v1, 0x0

    .line 21
    invoke-direct {v0, v1, p0}, Lm/d;-><init>(ILjava/lang/Object;)V

    .line 22
    .line 23
    .line 24
    iput-object v0, p0, Lm/h;->o:Lm/d;

    .line 25
    .line 26
    new-instance v0, Lm/e;

    .line 27
    .line 28
    invoke-direct {v0, p0, v1}, Lm/e;-><init>(Lm/v;I)V

    .line 29
    .line 30
    .line 31
    iput-object v0, p0, Lm/h;->p:Lm/e;

    .line 32
    .line 33
    new-instance v0, Lh/M;

    .line 34
    .line 35
    invoke-direct {v0, p0}, Lh/M;-><init>(Ljava/lang/Object;)V

    .line 36
    .line 37
    .line 38
    iput-object v0, p0, Lm/h;->q:Lh/M;

    .line 39
    .line 40
    const/4 v0, 0x0

    .line 41
    iput v0, p0, Lm/h;->r:I

    .line 42
    .line 43
    iput v0, p0, Lm/h;->s:I

    .line 44
    .line 45
    iput-object p1, p0, Lm/h;->h:Landroid/content/Context;

    .line 46
    .line 47
    iput-object p2, p0, Lm/h;->t:Landroid/view/View;

    .line 48
    .line 49
    iput p3, p0, Lm/h;->j:I

    .line 50
    .line 51
    iput-boolean p4, p0, Lm/h;->k:Z

    .line 52
    .line 53
    iput-boolean v0, p0, Lm/h;->A:Z

    .line 54
    .line 55
    invoke-virtual {p2}, Landroid/view/View;->getLayoutDirection()I

    .line 56
    .line 57
    .line 58
    move-result p2

    .line 59
    const/4 p3, 0x1

    .line 60
    if-ne p2, p3, :cond_0

    .line 61
    .line 62
    goto :goto_0

    .line 63
    :cond_0
    const/4 v0, 0x1

    .line 64
    :goto_0
    iput v0, p0, Lm/h;->v:I

    .line 65
    .line 66
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 67
    .line 68
    .line 69
    move-result-object p1

    .line 70
    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 71
    .line 72
    .line 73
    move-result-object p2

    .line 74
    iget p2, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 75
    .line 76
    div-int/lit8 p2, p2, 0x2

    .line 77
    .line 78
    const p3, 0x7f070017

    .line 79
    .line 80
    .line 81
    invoke-virtual {p1, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    .line 82
    .line 83
    .line 84
    move-result p1

    .line 85
    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    .line 86
    .line 87
    .line 88
    move-result p1

    .line 89
    iput p1, p0, Lm/h;->i:I

    .line 90
    .line 91
    new-instance p1, Landroid/os/Handler;

    .line 92
    .line 93
    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    .line 94
    .line 95
    .line 96
    iput-object p1, p0, Lm/h;->l:Landroid/os/Handler;

    .line 97
    .line 98
    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 3

    .line 1
    iget-object v0, p0, Lm/h;->n:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const/4 v2, 0x0

    .line 8
    if-lez v1, :cond_0

    .line 9
    .line 10
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    check-cast v0, Lm/g;

    .line 15
    .line 16
    iget-object v0, v0, Lm/g;->a:Ln/K0;

    .line 17
    .line 18
    iget-object v0, v0, Ln/F0;->E:Ln/z;

    .line 19
    .line 20
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    if-eqz v0, :cond_0

    .line 25
    .line 26
    const/4 v2, 0x1

    .line 27
    :cond_0
    return v2
.end method

.method public final c(Lm/n;Z)V
    .locals 6

    .line 1
    iget-object v0, p0, Lm/h;->n:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const/4 v2, 0x0

    .line 8
    const/4 v3, 0x0

    .line 9
    :goto_0
    if-ge v3, v1, :cond_1

    .line 10
    .line 11
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v4

    .line 15
    check-cast v4, Lm/g;

    .line 16
    .line 17
    iget-object v4, v4, Lm/g;->b:Lm/n;

    .line 18
    .line 19
    if-ne p1, v4, :cond_0

    .line 20
    .line 21
    goto :goto_1

    .line 22
    :cond_0
    add-int/lit8 v3, v3, 0x1

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_1
    const/4 v3, -0x1

    .line 26
    :goto_1
    if-gez v3, :cond_2

    .line 27
    .line 28
    return-void

    .line 29
    :cond_2
    add-int/lit8 v1, v3, 0x1

    .line 30
    .line 31
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 32
    .line 33
    .line 34
    move-result v4

    .line 35
    if-ge v1, v4, :cond_3

    .line 36
    .line 37
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    check-cast v1, Lm/g;

    .line 42
    .line 43
    iget-object v1, v1, Lm/g;->b:Lm/n;

    .line 44
    .line 45
    invoke-virtual {v1, v2}, Lm/n;->c(Z)V

    .line 46
    .line 47
    .line 48
    :cond_3
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object v1

    .line 52
    check-cast v1, Lm/g;

    .line 53
    .line 54
    iget-object v3, v1, Lm/g;->b:Lm/n;

    .line 55
    .line 56
    invoke-virtual {v3, p0}, Lm/n;->r(Lm/z;)V

    .line 57
    .line 58
    .line 59
    iget-boolean v3, p0, Lm/h;->F:Z

    .line 60
    .line 61
    iget-object v1, v1, Lm/g;->a:Ln/K0;

    .line 62
    .line 63
    const/4 v4, 0x0

    .line 64
    if-eqz v3, :cond_5

    .line 65
    .line 66
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 67
    .line 68
    const/16 v5, 0x17

    .line 69
    .line 70
    if-lt v3, v5, :cond_4

    .line 71
    .line 72
    iget-object v3, v1, Ln/F0;->E:Ln/z;

    .line 73
    .line 74
    invoke-static {v3, v4}, Ln/H0;->b(Landroid/widget/PopupWindow;Landroid/transition/Transition;)V

    .line 75
    .line 76
    .line 77
    :cond_4
    iget-object v3, v1, Ln/F0;->E:Ln/z;

    .line 78
    .line 79
    invoke-virtual {v3, v2}, Landroid/widget/PopupWindow;->setAnimationStyle(I)V

    .line 80
    .line 81
    .line 82
    :cond_5
    invoke-virtual {v1}, Ln/F0;->dismiss()V

    .line 83
    .line 84
    .line 85
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 86
    .line 87
    .line 88
    move-result v1

    .line 89
    const/4 v3, 0x1

    .line 90
    if-lez v1, :cond_6

    .line 91
    .line 92
    add-int/lit8 v5, v1, -0x1

    .line 93
    .line 94
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    move-result-object v5

    .line 98
    check-cast v5, Lm/g;

    .line 99
    .line 100
    iget v5, v5, Lm/g;->c:I

    .line 101
    .line 102
    iput v5, p0, Lm/h;->v:I

    .line 103
    .line 104
    goto :goto_3

    .line 105
    :cond_6
    iget-object v5, p0, Lm/h;->t:Landroid/view/View;

    .line 106
    .line 107
    invoke-virtual {v5}, Landroid/view/View;->getLayoutDirection()I

    .line 108
    .line 109
    .line 110
    move-result v5

    .line 111
    if-ne v5, v3, :cond_7

    .line 112
    .line 113
    const/4 v5, 0x0

    .line 114
    goto :goto_2

    .line 115
    :cond_7
    const/4 v5, 0x1

    .line 116
    :goto_2
    iput v5, p0, Lm/h;->v:I

    .line 117
    .line 118
    :goto_3
    if-nez v1, :cond_b

    .line 119
    .line 120
    invoke-virtual {p0}, Lm/h;->dismiss()V

    .line 121
    .line 122
    .line 123
    iget-object p2, p0, Lm/h;->C:Lm/y;

    .line 124
    .line 125
    if-eqz p2, :cond_8

    .line 126
    .line 127
    invoke-interface {p2, p1, v3}, Lm/y;->c(Lm/n;Z)V

    .line 128
    .line 129
    .line 130
    :cond_8
    iget-object p1, p0, Lm/h;->D:Landroid/view/ViewTreeObserver;

    .line 131
    .line 132
    if-eqz p1, :cond_a

    .line 133
    .line 134
    invoke-virtual {p1}, Landroid/view/ViewTreeObserver;->isAlive()Z

    .line 135
    .line 136
    .line 137
    move-result p1

    .line 138
    if-eqz p1, :cond_9

    .line 139
    .line 140
    iget-object p1, p0, Lm/h;->D:Landroid/view/ViewTreeObserver;

    .line 141
    .line 142
    iget-object p2, p0, Lm/h;->o:Lm/d;

    .line 143
    .line 144
    invoke-virtual {p1, p2}, Landroid/view/ViewTreeObserver;->removeGlobalOnLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 145
    .line 146
    .line 147
    :cond_9
    iput-object v4, p0, Lm/h;->D:Landroid/view/ViewTreeObserver;

    .line 148
    .line 149
    :cond_a
    iget-object p1, p0, Lm/h;->u:Landroid/view/View;

    .line 150
    .line 151
    iget-object p2, p0, Lm/h;->p:Lm/e;

    .line 152
    .line 153
    invoke-virtual {p1, p2}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 154
    .line 155
    .line 156
    iget-object p1, p0, Lm/h;->E:Lm/w;

    .line 157
    .line 158
    invoke-virtual {p1}, Lm/w;->onDismiss()V

    .line 159
    .line 160
    .line 161
    goto :goto_4

    .line 162
    :cond_b
    if-eqz p2, :cond_c

    .line 163
    .line 164
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 165
    .line 166
    .line 167
    move-result-object p1

    .line 168
    check-cast p1, Lm/g;

    .line 169
    .line 170
    iget-object p1, p1, Lm/g;->b:Lm/n;

    .line 171
    .line 172
    invoke-virtual {p1, v2}, Lm/n;->c(Z)V

    .line 173
    .line 174
    .line 175
    :cond_c
    :goto_4
    return-void
.end method

.method public final dismiss()V
    .locals 4

    .line 1
    iget-object v0, p0, Lm/h;->n:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-lez v1, :cond_1

    .line 8
    .line 9
    new-array v2, v1, [Lm/g;

    .line 10
    .line 11
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    check-cast v0, [Lm/g;

    .line 16
    .line 17
    add-int/lit8 v1, v1, -0x1

    .line 18
    .line 19
    :goto_0
    if-ltz v1, :cond_1

    .line 20
    .line 21
    aget-object v2, v0, v1

    .line 22
    .line 23
    iget-object v3, v2, Lm/g;->a:Ln/K0;

    .line 24
    .line 25
    iget-object v3, v3, Ln/F0;->E:Ln/z;

    .line 26
    .line 27
    invoke-virtual {v3}, Landroid/widget/PopupWindow;->isShowing()Z

    .line 28
    .line 29
    .line 30
    move-result v3

    .line 31
    if-eqz v3, :cond_0

    .line 32
    .line 33
    iget-object v2, v2, Lm/g;->a:Ln/K0;

    .line 34
    .line 35
    invoke-virtual {v2}, Ln/F0;->dismiss()V

    .line 36
    .line 37
    .line 38
    :cond_0
    add-int/lit8 v1, v1, -0x1

    .line 39
    .line 40
    goto :goto_0

    .line 41
    :cond_1
    return-void
.end method

.method public final e()V
    .locals 3

    .line 1
    invoke-virtual {p0}, Lm/h;->a()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    iget-object v0, p0, Lm/h;->m:Ljava/util/ArrayList;

    .line 9
    .line 10
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    if-eqz v2, :cond_1

    .line 19
    .line 20
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v2

    .line 24
    check-cast v2, Lm/n;

    .line 25
    .line 26
    invoke-virtual {p0, v2}, Lm/h;->v(Lm/n;)V

    .line 27
    .line 28
    .line 29
    goto :goto_0

    .line 30
    :cond_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 31
    .line 32
    .line 33
    iget-object v0, p0, Lm/h;->t:Landroid/view/View;

    .line 34
    .line 35
    iput-object v0, p0, Lm/h;->u:Landroid/view/View;

    .line 36
    .line 37
    if-eqz v0, :cond_4

    .line 38
    .line 39
    iget-object v1, p0, Lm/h;->D:Landroid/view/ViewTreeObserver;

    .line 40
    .line 41
    if-nez v1, :cond_2

    .line 42
    .line 43
    const/4 v1, 0x1

    .line 44
    goto :goto_1

    .line 45
    :cond_2
    const/4 v1, 0x0

    .line 46
    :goto_1
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    iput-object v0, p0, Lm/h;->D:Landroid/view/ViewTreeObserver;

    .line 51
    .line 52
    if-eqz v1, :cond_3

    .line 53
    .line 54
    iget-object v1, p0, Lm/h;->o:Lm/d;

    .line 55
    .line 56
    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 57
    .line 58
    .line 59
    :cond_3
    iget-object v0, p0, Lm/h;->u:Landroid/view/View;

    .line 60
    .line 61
    iget-object v1, p0, Lm/h;->p:Lm/e;

    .line 62
    .line 63
    invoke-virtual {v0, v1}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 64
    .line 65
    .line 66
    :cond_4
    return-void
.end method

.method public final f()Z
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    return v0
.end method

.method public final g(Lm/F;)Z
    .locals 4

    .line 1
    iget-object v0, p0, Lm/h;->n:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    const/4 v2, 0x1

    .line 12
    if-eqz v1, :cond_1

    .line 13
    .line 14
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    check-cast v1, Lm/g;

    .line 19
    .line 20
    iget-object v3, v1, Lm/g;->b:Lm/n;

    .line 21
    .line 22
    if-ne p1, v3, :cond_0

    .line 23
    .line 24
    iget-object p1, v1, Lm/g;->a:Ln/K0;

    .line 25
    .line 26
    iget-object p1, p1, Ln/F0;->i:Ln/s0;

    .line 27
    .line 28
    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    .line 29
    .line 30
    .line 31
    return v2

    .line 32
    :cond_1
    invoke-virtual {p1}, Lm/n;->hasVisibleItems()Z

    .line 33
    .line 34
    .line 35
    move-result v0

    .line 36
    if-eqz v0, :cond_3

    .line 37
    .line 38
    invoke-virtual {p0, p1}, Lm/h;->l(Lm/n;)V

    .line 39
    .line 40
    .line 41
    iget-object v0, p0, Lm/h;->C:Lm/y;

    .line 42
    .line 43
    if-eqz v0, :cond_2

    .line 44
    .line 45
    invoke-interface {v0, p1}, Lm/y;->l(Lm/n;)Z

    .line 46
    .line 47
    .line 48
    :cond_2
    return v2

    .line 49
    :cond_3
    const/4 p1, 0x0

    .line 50
    return p1
.end method

.method public final h()V
    .locals 3

    .line 1
    iget-object v0, p0, Lm/h;->n:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    if-eqz v1, :cond_1

    .line 12
    .line 13
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    check-cast v1, Lm/g;

    .line 18
    .line 19
    iget-object v1, v1, Lm/g;->a:Ln/K0;

    .line 20
    .line 21
    iget-object v1, v1, Ln/F0;->i:Ln/s0;

    .line 22
    .line 23
    invoke-virtual {v1}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    instance-of v2, v1, Landroid/widget/HeaderViewListAdapter;

    .line 28
    .line 29
    if-eqz v2, :cond_0

    .line 30
    .line 31
    check-cast v1, Landroid/widget/HeaderViewListAdapter;

    .line 32
    .line 33
    invoke-virtual {v1}, Landroid/widget/HeaderViewListAdapter;->getWrappedAdapter()Landroid/widget/ListAdapter;

    .line 34
    .line 35
    .line 36
    move-result-object v1

    .line 37
    check-cast v1, Lm/k;

    .line 38
    .line 39
    goto :goto_1

    .line 40
    :cond_0
    check-cast v1, Lm/k;

    .line 41
    .line 42
    :goto_1
    invoke-virtual {v1}, Lm/k;->notifyDataSetChanged()V

    .line 43
    .line 44
    .line 45
    goto :goto_0

    .line 46
    :cond_1
    return-void
.end method

.method public final i(Lm/y;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lm/h;->C:Lm/y;

    .line 2
    .line 3
    return-void
.end method

.method public final j()Ln/s0;
    .locals 2

    .line 1
    iget-object v0, p0, Lm/h;->n:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    const/4 v0, 0x0

    .line 10
    goto :goto_0

    .line 11
    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    add-int/lit8 v1, v1, -0x1

    .line 16
    .line 17
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    check-cast v0, Lm/g;

    .line 22
    .line 23
    iget-object v0, v0, Lm/g;->a:Ln/K0;

    .line 24
    .line 25
    iget-object v0, v0, Ln/F0;->i:Ln/s0;

    .line 26
    .line 27
    :goto_0
    return-object v0
.end method

.method public final l(Lm/n;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lm/h;->h:Landroid/content/Context;

    .line 2
    .line 3
    invoke-virtual {p1, p0, v0}, Lm/n;->b(Lm/z;Landroid/content/Context;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Lm/h;->a()Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    invoke-virtual {p0, p1}, Lm/h;->v(Lm/n;)V

    .line 13
    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    iget-object v0, p0, Lm/h;->m:Ljava/util/ArrayList;

    .line 17
    .line 18
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 19
    .line 20
    .line 21
    :goto_0
    return-void
.end method

.method public final n(Landroid/view/View;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lm/h;->t:Landroid/view/View;

    .line 2
    .line 3
    if-eq v0, p1, :cond_0

    .line 4
    .line 5
    iput-object p1, p0, Lm/h;->t:Landroid/view/View;

    .line 6
    .line 7
    iget v0, p0, Lm/h;->r:I

    .line 8
    .line 9
    invoke-virtual {p1}, Landroid/view/View;->getLayoutDirection()I

    .line 10
    .line 11
    .line 12
    move-result p1

    .line 13
    invoke-static {v0, p1}, Landroid/view/Gravity;->getAbsoluteGravity(II)I

    .line 14
    .line 15
    .line 16
    move-result p1

    .line 17
    iput p1, p0, Lm/h;->s:I

    .line 18
    .line 19
    :cond_0
    return-void
.end method

.method public final o(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lm/h;->A:Z

    .line 2
    .line 3
    return-void
.end method

.method public final onDismiss()V
    .locals 6

    .line 1
    iget-object v0, p0, Lm/h;->n:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const/4 v2, 0x0

    .line 8
    const/4 v3, 0x0

    .line 9
    :goto_0
    if-ge v3, v1, :cond_1

    .line 10
    .line 11
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v4

    .line 15
    check-cast v4, Lm/g;

    .line 16
    .line 17
    iget-object v5, v4, Lm/g;->a:Ln/K0;

    .line 18
    .line 19
    iget-object v5, v5, Ln/F0;->E:Ln/z;

    .line 20
    .line 21
    invoke-virtual {v5}, Landroid/widget/PopupWindow;->isShowing()Z

    .line 22
    .line 23
    .line 24
    move-result v5

    .line 25
    if-nez v5, :cond_0

    .line 26
    .line 27
    goto :goto_1

    .line 28
    :cond_0
    add-int/lit8 v3, v3, 0x1

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_1
    const/4 v4, 0x0

    .line 32
    :goto_1
    if-eqz v4, :cond_2

    .line 33
    .line 34
    iget-object v0, v4, Lm/g;->b:Lm/n;

    .line 35
    .line 36
    invoke-virtual {v0, v2}, Lm/n;->c(Z)V

    .line 37
    .line 38
    .line 39
    :cond_2
    return-void
.end method

.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 1
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    const/4 p3, 0x1

    .line 6
    if-ne p1, p3, :cond_0

    .line 7
    .line 8
    const/16 p1, 0x52

    .line 9
    .line 10
    if-ne p2, p1, :cond_0

    .line 11
    .line 12
    invoke-virtual {p0}, Lm/h;->dismiss()V

    .line 13
    .line 14
    .line 15
    return p3

    .line 16
    :cond_0
    const/4 p1, 0x0

    .line 17
    return p1
.end method

.method public final p(I)V
    .locals 1

    .line 1
    iget v0, p0, Lm/h;->r:I

    .line 2
    .line 3
    if-eq v0, p1, :cond_0

    .line 4
    .line 5
    iput p1, p0, Lm/h;->r:I

    .line 6
    .line 7
    iget-object v0, p0, Lm/h;->t:Landroid/view/View;

    .line 8
    .line 9
    invoke-virtual {v0}, Landroid/view/View;->getLayoutDirection()I

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    invoke-static {p1, v0}, Landroid/view/Gravity;->getAbsoluteGravity(II)I

    .line 14
    .line 15
    .line 16
    move-result p1

    .line 17
    iput p1, p0, Lm/h;->s:I

    .line 18
    .line 19
    :cond_0
    return-void
.end method

.method public final q(I)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lm/h;->w:Z

    .line 3
    .line 4
    iput p1, p0, Lm/h;->y:I

    .line 5
    .line 6
    return-void
.end method

.method public final r(Landroid/widget/PopupWindow$OnDismissListener;)V
    .locals 0

    .line 1
    check-cast p1, Lm/w;

    .line 2
    .line 3
    iput-object p1, p0, Lm/h;->E:Lm/w;

    .line 4
    .line 5
    return-void
.end method

.method public final s(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lm/h;->B:Z

    .line 2
    .line 3
    return-void
.end method

.method public final t(I)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lm/h;->x:Z

    .line 3
    .line 4
    iput p1, p0, Lm/h;->z:I

    .line 5
    .line 6
    return-void
.end method

.method public final v(Lm/n;)V
    .locals 18

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-object v3, v0, Lm/h;->h:Landroid/content/Context;

    .line 6
    .line 7
    invoke-static {v3}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    .line 8
    .line 9
    .line 10
    move-result-object v4

    .line 11
    new-instance v5, Lm/k;

    .line 12
    .line 13
    iget-boolean v6, v0, Lm/h;->k:Z

    .line 14
    .line 15
    const v7, 0x7f0d000b

    .line 16
    .line 17
    .line 18
    invoke-direct {v5, v1, v4, v6, v7}, Lm/k;-><init>(Lm/n;Landroid/view/LayoutInflater;ZI)V

    .line 19
    .line 20
    .line 21
    invoke-virtual/range {p0 .. p0}, Lm/h;->a()Z

    .line 22
    .line 23
    .line 24
    move-result v6

    .line 25
    const/4 v7, 0x1

    .line 26
    if-nez v6, :cond_0

    .line 27
    .line 28
    iget-boolean v6, v0, Lm/h;->A:Z

    .line 29
    .line 30
    if-eqz v6, :cond_0

    .line 31
    .line 32
    iput-boolean v7, v5, Lm/k;->c:Z

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lm/h;->a()Z

    .line 36
    .line 37
    .line 38
    move-result v6

    .line 39
    if-eqz v6, :cond_1

    .line 40
    .line 41
    invoke-static/range {p1 .. p1}, Lm/v;->u(Lm/n;)Z

    .line 42
    .line 43
    .line 44
    move-result v6

    .line 45
    iput-boolean v6, v5, Lm/k;->c:Z

    .line 46
    .line 47
    :cond_1
    :goto_0
    iget v6, v0, Lm/h;->i:I

    .line 48
    .line 49
    invoke-static {v5, v3, v6}, Lm/v;->m(Landroid/widget/ListAdapter;Landroid/content/Context;I)I

    .line 50
    .line 51
    .line 52
    move-result v6

    .line 53
    new-instance v8, Ln/K0;

    .line 54
    .line 55
    iget v9, v0, Lm/h;->j:I

    .line 56
    .line 57
    const/4 v10, 0x0

    .line 58
    invoke-direct {v8, v3, v10, v9}, Ln/F0;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 59
    .line 60
    .line 61
    iget-object v3, v8, Ln/F0;->E:Ln/z;

    .line 62
    .line 63
    iget-object v9, v0, Lm/h;->q:Lh/M;

    .line 64
    .line 65
    iput-object v9, v8, Ln/K0;->I:Lh/M;

    .line 66
    .line 67
    iput-object v0, v8, Ln/F0;->v:Landroid/widget/AdapterView$OnItemClickListener;

    .line 68
    .line 69
    invoke-virtual {v3, v0}, Landroid/widget/PopupWindow;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    .line 70
    .line 71
    .line 72
    iget-object v9, v0, Lm/h;->t:Landroid/view/View;

    .line 73
    .line 74
    iput-object v9, v8, Ln/F0;->u:Landroid/view/View;

    .line 75
    .line 76
    iget v9, v0, Lm/h;->s:I

    .line 77
    .line 78
    iput v9, v8, Ln/F0;->r:I

    .line 79
    .line 80
    iput-boolean v7, v8, Ln/F0;->D:Z

    .line 81
    .line 82
    invoke-virtual {v3, v7}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    .line 83
    .line 84
    .line 85
    const/4 v9, 0x2

    .line 86
    invoke-virtual {v3, v9}, Landroid/widget/PopupWindow;->setInputMethodMode(I)V

    .line 87
    .line 88
    .line 89
    invoke-virtual {v8, v5}, Ln/F0;->o(Landroid/widget/ListAdapter;)V

    .line 90
    .line 91
    .line 92
    invoke-virtual {v8, v6}, Ln/F0;->r(I)V

    .line 93
    .line 94
    .line 95
    iget v5, v0, Lm/h;->s:I

    .line 96
    .line 97
    iput v5, v8, Ln/F0;->r:I

    .line 98
    .line 99
    iget-object v5, v0, Lm/h;->n:Ljava/util/ArrayList;

    .line 100
    .line 101
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 102
    .line 103
    .line 104
    move-result v11

    .line 105
    if-lez v11, :cond_b

    .line 106
    .line 107
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 108
    .line 109
    .line 110
    move-result v11

    .line 111
    sub-int/2addr v11, v7

    .line 112
    invoke-virtual {v5, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 113
    .line 114
    .line 115
    move-result-object v11

    .line 116
    check-cast v11, Lm/g;

    .line 117
    .line 118
    iget-object v12, v11, Lm/g;->b:Lm/n;

    .line 119
    .line 120
    iget-object v13, v12, Lm/n;->f:Ljava/util/ArrayList;

    .line 121
    .line 122
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    .line 123
    .line 124
    .line 125
    move-result v13

    .line 126
    const/4 v14, 0x0

    .line 127
    :goto_1
    if-ge v14, v13, :cond_3

    .line 128
    .line 129
    invoke-virtual {v12, v14}, Lm/n;->getItem(I)Landroid/view/MenuItem;

    .line 130
    .line 131
    .line 132
    move-result-object v15

    .line 133
    invoke-interface {v15}, Landroid/view/MenuItem;->hasSubMenu()Z

    .line 134
    .line 135
    .line 136
    move-result v16

    .line 137
    if-eqz v16, :cond_2

    .line 138
    .line 139
    invoke-interface {v15}, Landroid/view/MenuItem;->getSubMenu()Landroid/view/SubMenu;

    .line 140
    .line 141
    .line 142
    move-result-object v9

    .line 143
    if-ne v1, v9, :cond_2

    .line 144
    .line 145
    goto :goto_2

    .line 146
    :cond_2
    add-int/2addr v14, v7

    .line 147
    const/4 v9, 0x2

    .line 148
    goto :goto_1

    .line 149
    :cond_3
    move-object v15, v10

    .line 150
    :goto_2
    if-nez v15, :cond_4

    .line 151
    .line 152
    move-object v2, v10

    .line 153
    goto :goto_7

    .line 154
    :cond_4
    iget-object v9, v11, Lm/g;->a:Ln/K0;

    .line 155
    .line 156
    iget-object v9, v9, Ln/F0;->i:Ln/s0;

    .line 157
    .line 158
    invoke-virtual {v9}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    .line 159
    .line 160
    .line 161
    move-result-object v12

    .line 162
    instance-of v13, v12, Landroid/widget/HeaderViewListAdapter;

    .line 163
    .line 164
    if-eqz v13, :cond_5

    .line 165
    .line 166
    check-cast v12, Landroid/widget/HeaderViewListAdapter;

    .line 167
    .line 168
    invoke-virtual {v12}, Landroid/widget/HeaderViewListAdapter;->getHeadersCount()I

    .line 169
    .line 170
    .line 171
    move-result v13

    .line 172
    invoke-virtual {v12}, Landroid/widget/HeaderViewListAdapter;->getWrappedAdapter()Landroid/widget/ListAdapter;

    .line 173
    .line 174
    .line 175
    move-result-object v12

    .line 176
    check-cast v12, Lm/k;

    .line 177
    .line 178
    goto :goto_3

    .line 179
    :cond_5
    check-cast v12, Lm/k;

    .line 180
    .line 181
    const/4 v13, 0x0

    .line 182
    :goto_3
    invoke-virtual {v12}, Lm/k;->getCount()I

    .line 183
    .line 184
    .line 185
    move-result v14

    .line 186
    const/4 v10, 0x0

    .line 187
    :goto_4
    if-ge v10, v14, :cond_7

    .line 188
    .line 189
    invoke-virtual {v12, v10}, Lm/k;->b(I)Lm/p;

    .line 190
    .line 191
    .line 192
    move-result-object v2

    .line 193
    if-ne v15, v2, :cond_6

    .line 194
    .line 195
    const/4 v2, -0x1

    .line 196
    goto :goto_5

    .line 197
    :cond_6
    add-int/2addr v10, v7

    .line 198
    goto :goto_4

    .line 199
    :cond_7
    const/4 v2, -0x1

    .line 200
    const/4 v10, -0x1

    .line 201
    :goto_5
    if-ne v10, v2, :cond_9

    .line 202
    .line 203
    :cond_8
    :goto_6
    const/4 v2, 0x0

    .line 204
    goto :goto_7

    .line 205
    :cond_9
    add-int/2addr v10, v13

    .line 206
    invoke-virtual {v9}, Landroid/widget/AdapterView;->getFirstVisiblePosition()I

    .line 207
    .line 208
    .line 209
    move-result v2

    .line 210
    sub-int/2addr v10, v2

    .line 211
    if-ltz v10, :cond_8

    .line 212
    .line 213
    invoke-virtual {v9}, Landroid/view/ViewGroup;->getChildCount()I

    .line 214
    .line 215
    .line 216
    move-result v2

    .line 217
    if-lt v10, v2, :cond_a

    .line 218
    .line 219
    goto :goto_6

    .line 220
    :cond_a
    invoke-virtual {v9, v10}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 221
    .line 222
    .line 223
    move-result-object v2

    .line 224
    goto :goto_7

    .line 225
    :cond_b
    const/4 v2, 0x0

    .line 226
    const/4 v11, 0x0

    .line 227
    :goto_7
    if-eqz v2, :cond_18

    .line 228
    .line 229
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 230
    .line 231
    const/16 v10, 0x1c

    .line 232
    .line 233
    if-gt v9, v10, :cond_c

    .line 234
    .line 235
    sget-object v9, Ln/K0;->J:Ljava/lang/reflect/Method;

    .line 236
    .line 237
    if-eqz v9, :cond_d

    .line 238
    .line 239
    :try_start_0
    new-array v10, v7, [Ljava/lang/Object;

    .line 240
    .line 241
    sget-object v12, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 242
    .line 243
    const/4 v13, 0x0

    .line 244
    aput-object v12, v10, v13

    .line 245
    .line 246
    invoke-virtual {v9, v3, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 247
    .line 248
    .line 249
    goto :goto_8

    .line 250
    :catch_0
    const-string v9, "MenuPopupWindow"

    .line 251
    .line 252
    const-string v10, "Could not invoke setTouchModal() on PopupWindow. Oh well."

    .line 253
    .line 254
    invoke-static {v9, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 255
    .line 256
    .line 257
    goto :goto_8

    .line 258
    :cond_c
    const/4 v9, 0x0

    .line 259
    invoke-static {v3, v9}, Ln/I0;->a(Landroid/widget/PopupWindow;Z)V

    .line 260
    .line 261
    .line 262
    :cond_d
    :goto_8
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 263
    .line 264
    const/16 v10, 0x17

    .line 265
    .line 266
    if-lt v9, v10, :cond_e

    .line 267
    .line 268
    const/4 v10, 0x0

    .line 269
    invoke-static {v3, v10}, Ln/H0;->a(Landroid/widget/PopupWindow;Landroid/transition/Transition;)V

    .line 270
    .line 271
    .line 272
    :cond_e
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 273
    .line 274
    .line 275
    move-result v3

    .line 276
    sub-int/2addr v3, v7

    .line 277
    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 278
    .line 279
    .line 280
    move-result-object v3

    .line 281
    check-cast v3, Lm/g;

    .line 282
    .line 283
    iget-object v3, v3, Lm/g;->a:Ln/K0;

    .line 284
    .line 285
    iget-object v3, v3, Ln/F0;->i:Ln/s0;

    .line 286
    .line 287
    const/4 v10, 0x2

    .line 288
    new-array v12, v10, [I

    .line 289
    .line 290
    invoke-virtual {v3, v12}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 291
    .line 292
    .line 293
    new-instance v10, Landroid/graphics/Rect;

    .line 294
    .line 295
    invoke-direct {v10}, Landroid/graphics/Rect;-><init>()V

    .line 296
    .line 297
    .line 298
    iget-object v13, v0, Lm/h;->u:Landroid/view/View;

    .line 299
    .line 300
    invoke-virtual {v13, v10}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 301
    .line 302
    .line 303
    iget v13, v0, Lm/h;->v:I

    .line 304
    .line 305
    if-ne v13, v7, :cond_11

    .line 306
    .line 307
    const/16 v17, 0x0

    .line 308
    .line 309
    aget v12, v12, v17

    .line 310
    .line 311
    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    .line 312
    .line 313
    .line 314
    move-result v3

    .line 315
    add-int/2addr v3, v12

    .line 316
    add-int/2addr v3, v6

    .line 317
    iget v10, v10, Landroid/graphics/Rect;->right:I

    .line 318
    .line 319
    if-le v3, v10, :cond_10

    .line 320
    .line 321
    :cond_f
    const/4 v3, 0x0

    .line 322
    goto :goto_a

    .line 323
    :cond_10
    :goto_9
    const/4 v3, 0x1

    .line 324
    goto :goto_a

    .line 325
    :cond_11
    const/16 v17, 0x0

    .line 326
    .line 327
    aget v3, v12, v17

    .line 328
    .line 329
    sub-int/2addr v3, v6

    .line 330
    if-gez v3, :cond_f

    .line 331
    .line 332
    goto :goto_9

    .line 333
    :goto_a
    if-ne v3, v7, :cond_12

    .line 334
    .line 335
    const/4 v13, 0x1

    .line 336
    goto :goto_b

    .line 337
    :cond_12
    const/4 v13, 0x0

    .line 338
    :goto_b
    iput v3, v0, Lm/h;->v:I

    .line 339
    .line 340
    const/16 v3, 0x1a

    .line 341
    .line 342
    const/4 v10, 0x5

    .line 343
    if-lt v9, v3, :cond_13

    .line 344
    .line 345
    iput-object v2, v8, Ln/F0;->u:Landroid/view/View;

    .line 346
    .line 347
    const/4 v3, 0x0

    .line 348
    const/4 v12, 0x0

    .line 349
    goto :goto_d

    .line 350
    :cond_13
    const/4 v3, 0x2

    .line 351
    new-array v9, v3, [I

    .line 352
    .line 353
    iget-object v12, v0, Lm/h;->t:Landroid/view/View;

    .line 354
    .line 355
    invoke-virtual {v12, v9}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 356
    .line 357
    .line 358
    new-array v3, v3, [I

    .line 359
    .line 360
    invoke-virtual {v2, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 361
    .line 362
    .line 363
    iget v12, v0, Lm/h;->s:I

    .line 364
    .line 365
    and-int/lit8 v12, v12, 0x7

    .line 366
    .line 367
    if-ne v12, v10, :cond_14

    .line 368
    .line 369
    const/4 v12, 0x0

    .line 370
    aget v14, v9, v12

    .line 371
    .line 372
    iget-object v15, v0, Lm/h;->t:Landroid/view/View;

    .line 373
    .line 374
    invoke-virtual {v15}, Landroid/view/View;->getWidth()I

    .line 375
    .line 376
    .line 377
    move-result v15

    .line 378
    add-int/2addr v15, v14

    .line 379
    aput v15, v9, v12

    .line 380
    .line 381
    aget v14, v3, v12

    .line 382
    .line 383
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    .line 384
    .line 385
    .line 386
    move-result v15

    .line 387
    add-int/2addr v15, v14

    .line 388
    aput v15, v3, v12

    .line 389
    .line 390
    goto :goto_c

    .line 391
    :cond_14
    const/4 v12, 0x0

    .line 392
    :goto_c
    aget v14, v3, v12

    .line 393
    .line 394
    aget v15, v9, v12

    .line 395
    .line 396
    sub-int v12, v14, v15

    .line 397
    .line 398
    aget v3, v3, v7

    .line 399
    .line 400
    aget v9, v9, v7

    .line 401
    .line 402
    sub-int/2addr v3, v9

    .line 403
    :goto_d
    iget v9, v0, Lm/h;->s:I

    .line 404
    .line 405
    and-int/2addr v9, v10

    .line 406
    if-ne v9, v10, :cond_16

    .line 407
    .line 408
    if-eqz v13, :cond_15

    .line 409
    .line 410
    add-int/2addr v12, v6

    .line 411
    goto :goto_e

    .line 412
    :cond_15
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    .line 413
    .line 414
    .line 415
    move-result v2

    .line 416
    sub-int/2addr v12, v2

    .line 417
    goto :goto_e

    .line 418
    :cond_16
    if-eqz v13, :cond_17

    .line 419
    .line 420
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    .line 421
    .line 422
    .line 423
    move-result v2

    .line 424
    add-int/2addr v12, v2

    .line 425
    goto :goto_e

    .line 426
    :cond_17
    sub-int/2addr v12, v6

    .line 427
    :goto_e
    iput v12, v8, Ln/F0;->l:I

    .line 428
    .line 429
    iput-boolean v7, v8, Ln/F0;->q:Z

    .line 430
    .line 431
    iput-boolean v7, v8, Ln/F0;->p:Z

    .line 432
    .line 433
    invoke-virtual {v8, v3}, Ln/F0;->n(I)V

    .line 434
    .line 435
    .line 436
    goto :goto_10

    .line 437
    :cond_18
    iget-boolean v2, v0, Lm/h;->w:Z

    .line 438
    .line 439
    if-eqz v2, :cond_19

    .line 440
    .line 441
    iget v2, v0, Lm/h;->y:I

    .line 442
    .line 443
    iput v2, v8, Ln/F0;->l:I

    .line 444
    .line 445
    :cond_19
    iget-boolean v2, v0, Lm/h;->x:Z

    .line 446
    .line 447
    if-eqz v2, :cond_1a

    .line 448
    .line 449
    iget v2, v0, Lm/h;->z:I

    .line 450
    .line 451
    invoke-virtual {v8, v2}, Ln/F0;->n(I)V

    .line 452
    .line 453
    .line 454
    :cond_1a
    iget-object v2, v0, Lm/v;->g:Landroid/graphics/Rect;

    .line 455
    .line 456
    if-eqz v2, :cond_1b

    .line 457
    .line 458
    new-instance v10, Landroid/graphics/Rect;

    .line 459
    .line 460
    invoke-direct {v10, v2}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 461
    .line 462
    .line 463
    goto :goto_f

    .line 464
    :cond_1b
    const/4 v10, 0x0

    .line 465
    :goto_f
    iput-object v10, v8, Ln/F0;->C:Landroid/graphics/Rect;

    .line 466
    .line 467
    :goto_10
    new-instance v2, Lm/g;

    .line 468
    .line 469
    iget v3, v0, Lm/h;->v:I

    .line 470
    .line 471
    invoke-direct {v2, v8, v1, v3}, Lm/g;-><init>(Ln/K0;Lm/n;I)V

    .line 472
    .line 473
    .line 474
    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 475
    .line 476
    .line 477
    invoke-virtual {v8}, Ln/F0;->e()V

    .line 478
    .line 479
    .line 480
    iget-object v2, v8, Ln/F0;->i:Ln/s0;

    .line 481
    .line 482
    invoke-virtual {v2, v0}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 483
    .line 484
    .line 485
    if-nez v11, :cond_1c

    .line 486
    .line 487
    iget-boolean v3, v0, Lm/h;->B:Z

    .line 488
    .line 489
    if-eqz v3, :cond_1c

    .line 490
    .line 491
    iget-object v3, v1, Lm/n;->m:Ljava/lang/CharSequence;

    .line 492
    .line 493
    if-eqz v3, :cond_1c

    .line 494
    .line 495
    const v3, 0x7f0d0012

    .line 496
    .line 497
    .line 498
    const/4 v5, 0x0

    .line 499
    invoke-virtual {v4, v3, v2, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 500
    .line 501
    .line 502
    move-result-object v3

    .line 503
    check-cast v3, Landroid/widget/FrameLayout;

    .line 504
    .line 505
    const v4, 0x1020016

    .line 506
    .line 507
    .line 508
    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 509
    .line 510
    .line 511
    move-result-object v4

    .line 512
    check-cast v4, Landroid/widget/TextView;

    .line 513
    .line 514
    invoke-virtual {v3, v5}, Landroid/view/View;->setEnabled(Z)V

    .line 515
    .line 516
    .line 517
    iget-object v1, v1, Lm/n;->m:Ljava/lang/CharSequence;

    .line 518
    .line 519
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 520
    .line 521
    .line 522
    const/4 v1, 0x0

    .line 523
    invoke-virtual {v2, v3, v1, v5}, Landroid/widget/ListView;->addHeaderView(Landroid/view/View;Ljava/lang/Object;Z)V

    .line 524
    .line 525
    .line 526
    invoke-virtual {v8}, Ln/F0;->e()V

    .line 527
    .line 528
    .line 529
    :cond_1c
    return-void
.end method
