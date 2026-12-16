.class public final Le1/u;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Le1/u;->a:I

    iput-object p2, p0, Le1/u;->b:Ljava/lang/Object;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 1

    .line 1
    iget v0, p0, Le1/u;->a:I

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
    const/4 p1, 0x0

    .line 11
    iget-object v0, p0, Le1/u;->b:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast v0, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    .line 14
    .line 15
    iput-object p1, v0, Landroidx/appcompat/widget/ActionBarOverlayLayout;->C:Landroid/view/ViewPropertyAnimator;

    .line 16
    .line 17
    const/4 p1, 0x0

    .line 18
    iput-boolean p1, v0, Landroidx/appcompat/widget/ActionBarOverlayLayout;->p:Z

    .line 19
    .line 20
    return-void

    .line 21
    :pswitch_data_0
    .packed-switch 0x6
        :pswitch_0
    .end packed-switch
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    .line 1
    iget v0, p0, Le1/u;->a:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    :pswitch_0
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    .line 7
    .line 8
    .line 9
    return-void

    .line 10
    :pswitch_1
    const/4 p1, 0x0

    .line 11
    iget-object v0, p0, Le1/u;->b:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast v0, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    .line 14
    .line 15
    iput-object p1, v0, Landroidx/appcompat/widget/ActionBarOverlayLayout;->C:Landroid/view/ViewPropertyAnimator;

    .line 16
    .line 17
    const/4 p1, 0x0

    .line 18
    iput-boolean p1, v0, Landroidx/appcompat/widget/ActionBarOverlayLayout;->p:Z

    .line 19
    .line 20
    return-void

    .line 21
    :pswitch_2
    iget-object p1, p0, Le1/u;->b:Ljava/lang/Object;

    .line 22
    .line 23
    check-cast p1, Le1/w;

    .line 24
    .line 25
    iget-object p1, p1, Le1/w;->h:Landroid/view/ViewGroup;

    .line 26
    .line 27
    if-eqz p1, :cond_0

    .line 28
    .line 29
    const/4 v0, 0x4

    .line 30
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 31
    .line 32
    .line 33
    :cond_0
    return-void

    .line 34
    :pswitch_3
    iget-object p1, p0, Le1/u;->b:Ljava/lang/Object;

    .line 35
    .line 36
    check-cast p1, Le1/w;

    .line 37
    .line 38
    iget-object p1, p1, Le1/w;->f:Landroid/view/ViewGroup;

    .line 39
    .line 40
    if-eqz p1, :cond_1

    .line 41
    .line 42
    const/4 v0, 0x4

    .line 43
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 44
    .line 45
    .line 46
    :cond_1
    return-void

    .line 47
    :pswitch_4
    iget-object p1, p0, Le1/u;->b:Ljava/lang/Object;

    .line 48
    .line 49
    check-cast p1, Le1/w;

    .line 50
    .line 51
    const/4 v0, 0x0

    .line 52
    invoke-virtual {p1, v0}, Le1/w;->i(I)V

    .line 53
    .line 54
    .line 55
    return-void

    .line 56
    :pswitch_5
    iget-object p1, p0, Le1/u;->b:Ljava/lang/Object;

    .line 57
    .line 58
    check-cast p1, Le1/w;

    .line 59
    .line 60
    const/4 v0, 0x0

    .line 61
    invoke-virtual {p1, v0}, Le1/w;->i(I)V

    .line 62
    .line 63
    .line 64
    return-void

    .line 65
    :pswitch_6
    iget-object p1, p0, Le1/u;->b:Ljava/lang/Object;

    .line 66
    .line 67
    check-cast p1, Le1/w;

    .line 68
    .line 69
    iget-object v0, p1, Le1/w;->b:Landroid/view/View;

    .line 70
    .line 71
    const/4 v1, 0x4

    .line 72
    if-eqz v0, :cond_2

    .line 73
    .line 74
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 75
    .line 76
    .line 77
    :cond_2
    iget-object v0, p1, Le1/w;->c:Landroid/view/ViewGroup;

    .line 78
    .line 79
    if-eqz v0, :cond_3

    .line 80
    .line 81
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 82
    .line 83
    .line 84
    :cond_3
    iget-object p1, p1, Le1/w;->e:Landroid/view/ViewGroup;

    .line 85
    .line 86
    if-eqz p1, :cond_4

    .line 87
    .line 88
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 89
    .line 90
    .line 91
    :cond_4
    return-void

    .line 92
    nop

    .line 93
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 8

    .line 1
    const-wide/16 v0, 0xfa

    .line 2
    .line 3
    const/4 v2, 0x1

    .line 4
    const/4 v3, 0x2

    .line 5
    const/4 v4, 0x4

    .line 6
    const/4 v5, 0x0

    .line 7
    iget-object v6, p0, Le1/u;->b:Ljava/lang/Object;

    .line 8
    .line 9
    iget v7, p0, Le1/u;->a:I

    .line 10
    .line 11
    packed-switch v7, :pswitch_data_0

    .line 12
    .line 13
    .line 14
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationStart(Landroid/animation/Animator;)V

    .line 15
    .line 16
    .line 17
    return-void

    .line 18
    :pswitch_0
    check-cast v6, Le1/w;

    .line 19
    .line 20
    iget-object p1, v6, Le1/w;->f:Landroid/view/ViewGroup;

    .line 21
    .line 22
    if-eqz p1, :cond_0

    .line 23
    .line 24
    invoke-virtual {p1, v5}, Landroid/view/View;->setVisibility(I)V

    .line 25
    .line 26
    .line 27
    :cond_0
    return-void

    .line 28
    :pswitch_1
    check-cast v6, Le1/w;

    .line 29
    .line 30
    iget-object p1, v6, Le1/w;->h:Landroid/view/ViewGroup;

    .line 31
    .line 32
    if-eqz p1, :cond_1

    .line 33
    .line 34
    invoke-virtual {p1, v5}, Landroid/view/View;->setVisibility(I)V

    .line 35
    .line 36
    .line 37
    iget-object p1, v6, Le1/w;->h:Landroid/view/ViewGroup;

    .line 38
    .line 39
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    .line 40
    .line 41
    .line 42
    move-result v0

    .line 43
    int-to-float v0, v0

    .line 44
    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationX(F)V

    .line 45
    .line 46
    .line 47
    iget-object p1, v6, Le1/w;->h:Landroid/view/ViewGroup;

    .line 48
    .line 49
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    .line 50
    .line 51
    .line 52
    move-result v0

    .line 53
    invoke-virtual {p1, v0, v5}, Landroid/view/View;->scrollTo(II)V

    .line 54
    .line 55
    .line 56
    :cond_1
    return-void

    .line 57
    :pswitch_2
    check-cast v6, Le1/w;

    .line 58
    .line 59
    invoke-virtual {v6, v4}, Le1/w;->i(I)V

    .line 60
    .line 61
    .line 62
    return-void

    .line 63
    :pswitch_3
    check-cast v6, Le1/w;

    .line 64
    .line 65
    invoke-virtual {v6, v4}, Le1/w;->i(I)V

    .line 66
    .line 67
    .line 68
    return-void

    .line 69
    :pswitch_4
    check-cast v6, Le1/w;

    .line 70
    .line 71
    iget-object p1, v6, Le1/w;->b:Landroid/view/View;

    .line 72
    .line 73
    if-eqz p1, :cond_2

    .line 74
    .line 75
    invoke-virtual {p1, v5}, Landroid/view/View;->setVisibility(I)V

    .line 76
    .line 77
    .line 78
    :cond_2
    iget-object p1, v6, Le1/w;->c:Landroid/view/ViewGroup;

    .line 79
    .line 80
    if-eqz p1, :cond_3

    .line 81
    .line 82
    invoke-virtual {p1, v5}, Landroid/view/View;->setVisibility(I)V

    .line 83
    .line 84
    .line 85
    :cond_3
    iget-object p1, v6, Le1/w;->e:Landroid/view/ViewGroup;

    .line 86
    .line 87
    if-eqz p1, :cond_5

    .line 88
    .line 89
    iget-boolean v7, v6, Le1/w;->A:Z

    .line 90
    .line 91
    if-eqz v7, :cond_4

    .line 92
    .line 93
    const/4 v4, 0x0

    .line 94
    :cond_4
    invoke-virtual {p1, v4}, Landroid/view/View;->setVisibility(I)V

    .line 95
    .line 96
    .line 97
    :cond_5
    iget-object p1, v6, Le1/w;->j:Landroid/view/View;

    .line 98
    .line 99
    instance-of v4, p1, Le1/e;

    .line 100
    .line 101
    if-eqz v4, :cond_7

    .line 102
    .line 103
    iget-boolean v4, v6, Le1/w;->A:Z

    .line 104
    .line 105
    if-nez v4, :cond_7

    .line 106
    .line 107
    check-cast p1, Le1/e;

    .line 108
    .line 109
    iget-object v4, p1, Le1/e;->K:Landroid/animation/ValueAnimator;

    .line 110
    .line 111
    invoke-virtual {v4}, Landroid/animation/ValueAnimator;->isStarted()Z

    .line 112
    .line 113
    .line 114
    move-result v6

    .line 115
    if-eqz v6, :cond_6

    .line 116
    .line 117
    invoke-virtual {v4}, Landroid/animation/ValueAnimator;->cancel()V

    .line 118
    .line 119
    .line 120
    :cond_6
    iput-boolean v5, p1, Le1/e;->M:Z

    .line 121
    .line 122
    iget p1, p1, Le1/e;->L:F

    .line 123
    .line 124
    new-array v3, v3, [F

    .line 125
    .line 126
    aput p1, v3, v5

    .line 127
    .line 128
    const/high16 p1, 0x3f800000    # 1.0f

    .line 129
    .line 130
    aput p1, v3, v2

    .line 131
    .line 132
    invoke-virtual {v4, v3}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    .line 133
    .line 134
    .line 135
    invoke-virtual {v4, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 136
    .line 137
    .line 138
    invoke-virtual {v4}, Landroid/animation/ValueAnimator;->start()V

    .line 139
    .line 140
    .line 141
    :cond_7
    return-void

    .line 142
    :pswitch_5
    check-cast v6, Le1/w;

    .line 143
    .line 144
    iget-object p1, v6, Le1/w;->j:Landroid/view/View;

    .line 145
    .line 146
    instance-of v4, p1, Le1/e;

    .line 147
    .line 148
    if-eqz v4, :cond_9

    .line 149
    .line 150
    iget-boolean v4, v6, Le1/w;->A:Z

    .line 151
    .line 152
    if-nez v4, :cond_9

    .line 153
    .line 154
    check-cast p1, Le1/e;

    .line 155
    .line 156
    iget-object v4, p1, Le1/e;->K:Landroid/animation/ValueAnimator;

    .line 157
    .line 158
    invoke-virtual {v4}, Landroid/animation/ValueAnimator;->isStarted()Z

    .line 159
    .line 160
    .line 161
    move-result v6

    .line 162
    if-eqz v6, :cond_8

    .line 163
    .line 164
    invoke-virtual {v4}, Landroid/animation/ValueAnimator;->cancel()V

    .line 165
    .line 166
    .line 167
    :cond_8
    iget p1, p1, Le1/e;->L:F

    .line 168
    .line 169
    new-array v3, v3, [F

    .line 170
    .line 171
    aput p1, v3, v5

    .line 172
    .line 173
    const/4 p1, 0x0

    .line 174
    aput p1, v3, v2

    .line 175
    .line 176
    invoke-virtual {v4, v3}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    .line 177
    .line 178
    .line 179
    invoke-virtual {v4, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 180
    .line 181
    .line 182
    invoke-virtual {v4}, Landroid/animation/ValueAnimator;->start()V

    .line 183
    .line 184
    .line 185
    :cond_9
    return-void

    .line 186
    nop

    .line 187
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
